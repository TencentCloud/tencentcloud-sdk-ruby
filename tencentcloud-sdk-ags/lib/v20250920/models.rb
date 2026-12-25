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
  module Ags
    module V20250920
      # API密钥简略信息
      class APIKeyInfo < TencentCloud::Common::AbstractModel
        # @param Name: <p>API密钥名称</p>
        # @type Name: String
        # @param KeyId: <p>API密钥ID</p>
        # @type KeyId: String
        # @param Status: <p>密钥状态。可以为API_KEY_STATUS_ACTIVE，或API_KEY_STATUS_INACTIVE</p>
        # @type Status: String
        # @param MaskedKey: <p>隐藏部分字符的API密钥，方便用户辨认</p>
        # @type MaskedKey: String
        # @param CreatedAt: <p>API密钥创建时间</p>
        # @type CreatedAt: String
        # @param LastUsedAt: <p>API密钥最后使用时间</p><p>参数格式：遵循RFC3339规范的UTC时间格式，例如2025-09-12T09:05:00Z</p><p>密钥从未使用过时不返回该字段；使用时间异步聚合更新，存在分钟级延迟。</p>
        # @type LastUsedAt: String

        attr_accessor :Name, :KeyId, :Status, :MaskedKey, :CreatedAt, :LastUsedAt

        def initialize(name=nil, keyid=nil, status=nil, maskedkey=nil, createdat=nil, lastusedat=nil)
          @Name = name
          @KeyId = keyid
          @Status = status
          @MaskedKey = maskedkey
          @CreatedAt = createdat
          @LastUsedAt = lastusedat
        end

        def deserialize(params)
          @Name = params['Name']
          @KeyId = params['KeyId']
          @Status = params['Status']
          @MaskedKey = params['MaskedKey']
          @CreatedAt = params['CreatedAt']
          @LastUsedAt = params['LastUsedAt']
        end
      end

      # 主账号配额总览
      class AccountQuotaOverview < TencentCloud::Common::AbstractModel
        # @param Quota: <p>主账号各资源维度的配额上限</p>
        # @type Quota: :class:`Tencentcloud::Ags.v20250920.models.QuotaResourceInfo`
        # @param Usage: <p>主账号各资源维度的当前用量</p>
        # @type Usage: :class:`Tencentcloud::Ags.v20250920.models.QuotaResourceInfo`

        attr_accessor :Quota, :Usage

        def initialize(quota=nil, usage=nil)
          @Quota = quota
          @Usage = usage
        end

        def deserialize(params)
          unless params['Quota'].nil?
            @Quota = QuotaResourceInfo.new
            @Quota.deserialize(params['Quota'])
          end
          unless params['Usage'].nil?
            @Usage = QuotaResourceInfo.new
            @Usage.deserialize(params['Usage'])
          end
        end
      end

      # AcquireDeploymentToken请求参数结构体
      class AcquireDeploymentTokenRequest < TencentCloud::Common::AbstractModel
        # @param DeploymentId: <p>目标 ACTIVE Deployment 的稳定 ID。</p>
        # @type DeploymentId: String

        attr_accessor :DeploymentId

        def initialize(deploymentid=nil)
          @DeploymentId = deploymentid
        end

        def deserialize(params)
          @DeploymentId = params['DeploymentId']
        end
      end

      # AcquireDeploymentToken返回参数结构体
      class AcquireDeploymentTokenResponse < TencentCloud::Common::AbstractModel
        # @param Token: <p>只用于目标 Deployment 数据面入口的短期 bearer Token，格式为 dpt_ 加非空、无 padding 的 Base64URL opaque 后缀。</p>
        # @type Token: String
        # @param ExpiresAt: <p>Token 的绝对过期时间，UTC、秒精度 RFC3339 格式。</p>
        # @type ExpiresAt: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Token, :ExpiresAt, :RequestId

        def initialize(token=nil, expiresat=nil, requestid=nil)
          @Token = token
          @ExpiresAt = expiresat
          @RequestId = requestid
        end

        def deserialize(params)
          @Token = params['Token']
          @ExpiresAt = params['ExpiresAt']
          @RequestId = params['RequestId']
        end
      end

      # AcquireSandboxInstanceToken请求参数结构体
      class AcquireSandboxInstanceTokenRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>沙箱实例ID，生成的访问Token将仅可用于访问此沙箱实例</p>
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # AcquireSandboxInstanceToken返回参数结构体
      class AcquireSandboxInstanceTokenResponse < TencentCloud::Common::AbstractModel
        # @param Token: <p>访问Token</p>
        # @type Token: String
        # @param ExpiresAt: <p>过期时间</p>
        # @type ExpiresAt: String
        # @param TrafficToken: <p>除管控面envd端口(49983)以外端口的访问Token</p>
        # @type TrafficToken: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Token, :ExpiresAt, :TrafficToken, :RequestId

        def initialize(token=nil, expiresat=nil, traffictoken=nil, requestid=nil)
          @Token = token
          @ExpiresAt = expiresat
          @TrafficToken = traffictoken
          @RequestId = requestid
        end

        def deserialize(params)
          @Token = params['Token']
          @ExpiresAt = params['ExpiresAt']
          @TrafficToken = params['TrafficToken']
          @RequestId = params['RequestId']
        end
      end

      # Deployment 对 Sandbox Instance 的亲和配置。
      class AffinityConfiguration < TencentCloud::Common::AbstractModel
        # @param Mode: <p>Affinity 模式。</p><p>枚举值：</p><ul><li>BEST_EFFORT：优先复用原 Instance，不可用时允许改选。</li><li>STRICT：只复用原 Instance，不可用时失败且不改选。</li><li>EXCLUSIVE：一个 Affinity ID 独占一个 Instance，不能迁移。</li></ul><p>缺失或空字符串表示关闭 Affinity。</p>
        # @type Mode: String
        # @param HeaderName: <p>请求和响应使用的 Affinity Header 名称。必须符合 HTTP field-name token 语法，长度为 1..128 个 ASCII 字节，且不能使用平台保留 Header。</p>
        # @type HeaderName: String

        attr_accessor :Mode, :HeaderName

        def initialize(mode=nil, headername=nil)
          @Mode = mode
          @HeaderName = headername
        end

        def deserialize(params)
          @Mode = params['Mode']
          @HeaderName = params['HeaderName']
        end
      end

      # 用于记录 Agent Bucket 的 Storage Source
      class AgentBucketStorageSource < TencentCloud::Common::AbstractModel
        # @param LibraryId: <p>用于传入 AgentBucket 的 LibraryID</p>
        # @type LibraryId: String
        # @param SpaceId: <p>用于传入 AgentBucket 的 spaceId</p>
        # @type SpaceId: String
        # @param AccessDomain: <p>用于传入 AgentBucket 的 AccessDomain</p>
        # @type AccessDomain: String

        attr_accessor :LibraryId, :SpaceId, :AccessDomain

        def initialize(libraryid=nil, spaceid=nil, accessdomain=nil)
          @LibraryId = libraryid
          @SpaceId = spaceid
          @AccessDomain = accessdomain
        end

        def deserialize(params)
          @LibraryId = params['LibraryId']
          @SpaceId = params['SpaceId']
          @AccessDomain = params['AccessDomain']
        end
      end

      # AgentCbs 配置
      class AgentCbsSource < TencentCloud::Common::AbstractModel
        # @param Capacity: <p>AgentCbs 数据盘容量</p>
        # @type Capacity: String

        attr_accessor :Capacity

        def initialize(capacity=nil)
          @Capacity = capacity
        end

        def deserialize(params)
          @Capacity = params['Capacity']
        end
      end

      # AgentCbs 配置
      class AgentCbsSpec < TencentCloud::Common::AbstractModel
        # @param Capacity: <p>AgentCBS 数据盘容量。</p><p>参数格式：无前导零的正整数加 Gi 后缀。</p><p>入参限制：容量须符合支持的容量档位；新建模板时不得超过账号在当前地域的生效上限。</p>
        # @type Capacity: String

        attr_accessor :Capacity

        def initialize(capacity=nil)
          @Capacity = capacity
        end

        def deserialize(params)
          @Capacity = params['Capacity']
        end
      end

      # AppendEvent请求参数结构体
      class AppendEventRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>会话所属空间 ID。</p>
        # @type SpaceId: String
        # @param UserId: <p>用户 ID。可通过调用方业务系统接口获取。</p>
        # @type UserId: String
        # @param SessionId: <p>会话 ID。可通过 CreateSession 或 DescribeSessions 接口获取。</p>
        # @type SessionId: String
        # @param Event: <p>事件内容。</p>
        # @type Event: :class:`Tencentcloud::Ags.v20250920.models.EventInfo`
        # @param AgentId: <p>Agent ID。可选。</p>
        # @type AgentId: String

        attr_accessor :SpaceId, :UserId, :SessionId, :Event, :AgentId
        extend Gem::Deprecate
        deprecate :AgentId, :none, 2026, 12
        deprecate :AgentId=, :none, 2026, 12

        def initialize(spaceid=nil, userid=nil, sessionid=nil, event=nil, agentid=nil)
          @SpaceId = spaceid
          @UserId = userid
          @SessionId = sessionid
          @Event = event
          @AgentId = agentid
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @UserId = params['UserId']
          @SessionId = params['SessionId']
          unless params['Event'].nil?
            @Event = EventInfo.new
            @Event.deserialize(params['Event'])
          end
          @AgentId = params['AgentId']
        end
      end

      # AppendEvent返回参数结构体
      class AppendEventResponse < TencentCloud::Common::AbstractModel
        # @param Event: <p>事件信息。</p>
        # @type Event: :class:`Tencentcloud::Ags.v20250920.models.EventInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Event, :RequestId

        def initialize(event=nil, requestid=nil)
          @Event = event
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Event'].nil?
            @Event = EventInfo.new
            @Event.deserialize(params['Event'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ApproveRegistryRecord请求参数结构体
      class ApproveRegistryRecordRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>父 Registry ID。</p>
        # @type RegistryId: String
        # @param RecordId: <p>Record ID。</p>
        # @type RecordId: String
        # @param VersionId: <p>Version ID。</p>
        # @type VersionId: String
        # @param Comment: <p>动作留言；非空。</p>
        # @type Comment: String

        attr_accessor :RegistryId, :RecordId, :VersionId, :Comment

        def initialize(registryid=nil, recordid=nil, versionid=nil, comment=nil)
          @RegistryId = registryid
          @RecordId = recordid
          @VersionId = versionid
          @Comment = comment
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          @RecordId = params['RecordId']
          @VersionId = params['VersionId']
          @Comment = params['Comment']
        end
      end

      # ApproveRegistryRecord返回参数结构体
      class ApproveRegistryRecordResponse < TencentCloud::Common::AbstractModel
        # @param Version: <p>更新后的 Version。</p>
        # @type Version: :class:`Tencentcloud::Ags.v20250920.models.CloudRecordVersion`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Version, :RequestId

        def initialize(version=nil, requestid=nil)
          @Version = version
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Version'].nil?
            @Version = CloudRecordVersion.new
            @Version.deserialize(params['Version'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 异步任务
      class AsyncTask < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>异步任务 ID。变配任务的 ID 由 ResizeSandboxInstance 接口返回。</p>
        # @type TaskId: String
        # @param TaskType: <p>异步任务类型。SANDBOX_INSTANCE_RESIZE 表示沙箱实例变配。</p>
        # @type TaskType: String
        # @param ResourceId: <p>任务关联的资源 ID。变配任务中为沙箱实例 ID。</p>
        # @type ResourceId: String
        # @param CreateTime: <p>任务创建时间，采用 RFC 3339 格式，使用 UTC 时间。</p>
        # @type CreateTime: String
        # @param FinishTime: <p>任务结束时间，采用 RFC 3339 格式，使用 UTC 时间。任务尚未结束时不返回。</p>
        # @type FinishTime: String
        # @param Error: <p>任务失败时返回的错误码和错误描述。</p>
        # @type Error: :class:`Tencentcloud::Ags.v20250920.models.AsyncTaskError`
        # @param Details: <p>与任务类型对应的执行详情。沙箱实例变配任务可查看 Resize 字段。</p>
        # @type Details: :class:`Tencentcloud::Ags.v20250920.models.AsyncTaskDetails`

        attr_accessor :TaskId, :TaskType, :ResourceId, :CreateTime, :FinishTime, :Error, :Details

        def initialize(taskid=nil, tasktype=nil, resourceid=nil, createtime=nil, finishtime=nil, error=nil, details=nil)
          @TaskId = taskid
          @TaskType = tasktype
          @ResourceId = resourceid
          @CreateTime = createtime
          @FinishTime = finishtime
          @Error = error
          @Details = details
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskType = params['TaskType']
          @ResourceId = params['ResourceId']
          @CreateTime = params['CreateTime']
          @FinishTime = params['FinishTime']
          unless params['Error'].nil?
            @Error = AsyncTaskError.new
            @Error.deserialize(params['Error'])
          end
          unless params['Details'].nil?
            @Details = AsyncTaskDetails.new
            @Details.deserialize(params['Details'])
          end
        end
      end

      # 异步任务详情
      class AsyncTaskDetails < TencentCloud::Common::AbstractModel
        # @param Resize: <p>沙箱实例变配任务详情，包含原规格、目标规格及是否保留内存。</p>
        # @type Resize: :class:`Tencentcloud::Ags.v20250920.models.AsyncTaskResizeDetails`

        attr_accessor :Resize

        def initialize(resize=nil)
          @Resize = resize
        end

        def deserialize(params)
          unless params['Resize'].nil?
            @Resize = AsyncTaskResizeDetails.new
            @Resize.deserialize(params['Resize'])
          end
        end
      end

      # 异步任务错误信息
      class AsyncTaskError < TencentCloud::Common::AbstractModel
        # @param Code: <p>任务失败的错误码。FailedOperation.ResizeRolledBack 表示变配失败，实例已回退至原规格。</p>
        # @type Code: String
        # @param Message: <p>任务失败的原因，可结合错误码判断是否需要检查实例状态后再重试。</p>
        # @type Message: String

        attr_accessor :Code, :Message

        def initialize(code=nil, message=nil)
          @Code = code
          @Message = message
        end

        def deserialize(params)
          @Code = params['Code']
          @Message = params['Message']
        end
      end

      # 变配异步任务详情
      class AsyncTaskResizeDetails < TencentCloud::Common::AbstractModel
        # @param PreserveMemory: <p>是否保留进程内存。当前仅支持 false，恢复后需重新启动业务进程。</p>
        # @type PreserveMemory: Boolean
        # @param SourceResources: <p>本次变配前的主容器规格。</p>
        # @type SourceResources: :class:`Tencentcloud::Ags.v20250920.models.ResizeResources`
        # @param TargetResources: <p>本次变配请求指定的主容器目标规格。</p>
        # @type TargetResources: :class:`Tencentcloud::Ags.v20250920.models.ResizeResources`

        attr_accessor :PreserveMemory, :SourceResources, :TargetResources

        def initialize(preservememory=nil, sourceresources=nil, targetresources=nil)
          @PreserveMemory = preservememory
          @SourceResources = sourceresources
          @TargetResources = targetresources
        end

        def deserialize(params)
          @PreserveMemory = params['PreserveMemory']
          unless params['SourceResources'].nil?
            @SourceResources = ResizeResources.new
            @SourceResources.deserialize(params['SourceResources'])
          end
          unless params['TargetResources'].nil?
            @TargetResources = ResizeResources.new
            @TargetResources.deserialize(params['TargetResources'])
          end
        end
      end

      # 沙箱工具日志推送CLS相关配置
      class CLSConfig < TencentCloud::Common::AbstractModel
        # @param TopicId: 沙箱工具日志推送所使用的CLS日志主题ID
        # @type TopicId: String

        attr_accessor :TopicId

        def initialize(topicid=nil)
          @TopicId = topicid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
        end
      end

      # CancelRegistryRecord请求参数结构体
      class CancelRegistryRecordRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>父 Registry ID。</p>
        # @type RegistryId: String
        # @param RecordId: <p>Record ID。</p>
        # @type RecordId: String
        # @param VersionId: <p>Version ID。</p>
        # @type VersionId: String
        # @param Comment: <p>动作留言；非空。</p>
        # @type Comment: String

        attr_accessor :RegistryId, :RecordId, :VersionId, :Comment

        def initialize(registryid=nil, recordid=nil, versionid=nil, comment=nil)
          @RegistryId = registryid
          @RecordId = recordid
          @VersionId = versionid
          @Comment = comment
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          @RecordId = params['RecordId']
          @VersionId = params['VersionId']
          @Comment = params['Comment']
        end
      end

      # CancelRegistryRecord返回参数结构体
      class CancelRegistryRecordResponse < TencentCloud::Common::AbstractModel
        # @param Version: <p>更新后的 Version。</p>
        # @type Version: :class:`Tencentcloud::Ags.v20250920.models.CloudRecordVersion`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Version, :RequestId

        def initialize(version=nil, requestid=nil)
          @Version = version
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Version'].nil?
            @Version = CloudRecordVersion.new
            @Version.deserialize(params['Version'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 可以添加到正在运行的容器中或从中移除的 POSIX POSIX capabilities。
      class Capabilities < TencentCloud::Common::AbstractModel
        # @param Add: <p>要添加的capabilities</p><p>取值参考：[&quot;SYS_ADMIN&quot;]</p>
        # @type Add: Array
        # @param Drop: <p>要移除的capabilities</p><p>取值参考：[&quot;ALL&quot;]</p>
        # @type Drop: Array

        attr_accessor :Add, :Drop

        def initialize(add=nil, drop=nil)
          @Add = add
          @Drop = drop
        end

        def deserialize(params)
          @Add = params['Add']
          @Drop = params['Drop']
        end
      end

      # CFS 存储源配置
      class CfsSource < TencentCloud::Common::AbstractModel
        # @param FileSystemId: CFS 文件系统 ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileSystemId: String
        # @param Path: 已固化的 CFS 路径，不包含模板变量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Path: String

        attr_accessor :FileSystemId, :Path

        def initialize(filesystemid=nil, path=nil)
          @FileSystemId = filesystemid
          @Path = path
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @Path = params['Path']
        end
      end

      # CFS 存储模板；PathPattern 表达派生规则
      class CfsSpec < TencentCloud::Common::AbstractModel
        # @param FileSystemId: <p>CFS 或 Agent CFS 文件系统 ID。</p><p>参数格式：以 cfs- 开头。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileSystemId: String
        # @param PathPattern: <p>CFS 文件系统内的路径模板。</p><p>参数格式：支持 ${reuse_key} 变量，派生时替换为实际复用键。</p><p>入参限制：新建存储模板时必须包含 ${reuse_key}。</p><p>历史固定路径模板仍兼容。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PathPattern: String

        attr_accessor :FileSystemId, :PathPattern

        def initialize(filesystemid=nil, pathpattern=nil)
          @FileSystemId = filesystemid
          @PathPattern = pathpattern
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @PathPattern = params['PathPattern']
        end
      end

      # 文件存储配置
      class CfsStorageSource < TencentCloud::Common::AbstractModel
        # @param FileSystemId: CFS资源ID
        # @type FileSystemId: String
        # @param Path: CFS挂载路径
        # @type Path: String

        attr_accessor :FileSystemId, :Path

        def initialize(filesystemid=nil, path=nil)
          @FileSystemId = filesystemid
          @Path = path
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @Path = params['Path']
        end
      end

      # Agent Record 内容来源。Type 判别 MANUAL 与 URL_IMPORT。
      class CloudAgentSourceInput < TencentCloud::Common::AbstractModel
        # @param Type: <p>来源类型。MANUAL：直接提交 Agent Descriptors JSON 文本；URL_IMPORT：从远端 Agent Card / AGUI 端点导入。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Descriptors: <p>Type=MANUAL 时必填；值为通用 JSON object 文本；A2A 标准校验或 AGUI/CUSTOM 规则由后端执行。（JSON 字符串形式）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Descriptors: String
        # @param EndpointURL: <p>A2A：Agent Card URL；AGUI：Runtime Endpoint URL。Type=URL_IMPORT 时必填，HTTPS。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndpointURL: String

        attr_accessor :Type, :Descriptors, :EndpointURL

        def initialize(type=nil, descriptors=nil, endpointurl=nil)
          @Type = type
          @Descriptors = descriptors
          @EndpointURL = endpointurl
        end

        def deserialize(params)
          @Type = params['Type']
          @Descriptors = params['Descriptors']
          @EndpointURL = params['EndpointURL']
        end
      end

      # 审计日志条目。记录 Registry / Record / Version 维度的动作。
      class CloudAuditLog < TencentCloud::Common::AbstractModel
        # @param AuditLogId: <p>审计日志 ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AuditLogId: String
        # @param RegistryId: <p>所属 Registry ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RegistryId: String
        # @param Actor: <p>动作发起者（主账号 UIN 或子账号 UIN）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Actor: String
        # @param Action: <p>Action 名称，等同 X-TC-Action。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Action: String
        # @param Details: <p>动作脱敏摘要对象；使用云 API 字段命名，字段随 Action 而变；不包含凭据、预签名 URL 或完整 Descriptor。（JSON 字符串形式）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Details: String
        # @param CreateTime: <p>动作发生时间。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param RecordId: <p>关联 Record ID；仅 Record / Version 相关动作。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RecordId: String
        # @param VersionId: <p>关联 Version ID；仅 Version 相关动作。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionId: String

        attr_accessor :AuditLogId, :RegistryId, :Actor, :Action, :Details, :CreateTime, :RecordId, :VersionId

        def initialize(auditlogid=nil, registryid=nil, actor=nil, action=nil, details=nil, createtime=nil, recordid=nil, versionid=nil)
          @AuditLogId = auditlogid
          @RegistryId = registryid
          @Actor = actor
          @Action = action
          @Details = details
          @CreateTime = createtime
          @RecordId = recordid
          @VersionId = versionid
        end

        def deserialize(params)
          @AuditLogId = params['AuditLogId']
          @RegistryId = params['RegistryId']
          @Actor = params['Actor']
          @Action = params['Action']
          @Details = params['Details']
          @CreateTime = params['CreateTime']
          @RecordId = params['RecordId']
          @VersionId = params['VersionId']
        end
      end

      # 通用文件来源。FILE 用于 Plugin 原始文件上传，SizeBytes 必填，SHA256 可选；VERSION 仅用于 UpdateRegistryRecord 复用同一 Record 的 READY 文件版本，仅填写 SourceVersionId。与其他来源互斥，不校验插件格式或语义。
      class CloudFileSourceInput < TencentCloud::Common::AbstractModel
        # @param Type: <p>通用文件来源类型，区分大小写。</p><p>枚举值：</p><ul><li>FILE： 创建 Plugin 文件版本，必须填写 SizeBytes，SHA256 可选；随后通过预签名 PUT 链接上传原始文件。</li><li>VERSION： 仅 UpdateRegistryRecord 支持，复用同一 Skill 或 Plugin Record 的 READY 文件版本，仅填写 SourceVersionId。</li></ul><p>Registry 不做 Plugin 文件内容格式或语义校验，由运行端解析加载。VERSION 不继承来源版本的 Metadata 和 SupportedHarnessVersions。</p>
        # @type Type: String
        # @param SizeBytes: <p>待上传 Plugin 文件的原始字节数。FILE 时必填，VERSION 时禁止填写。</p><p>取值范围：[1, 54525952]</p><p>单位：字节</p><p>上限 52 MiB，服务端校验实际上传文件的字节数；不推断文件格式。</p>
        # @type SizeBytes: Integer
        # @param SHA256: <p>期望的文件 SHA-256 摘要。FILE 时可选，VERSION 时禁止填写。</p><p>参数格式：64 位小写十六进制字符串。</p><p>提供时服务端计算实际文件摘要并比对；省略时仍计算摘要并在 READY 版本的 ContentSHA256 中返回。</p>
        # @type SHA256: String
        # @param SourceVersionId: <p>用于复用文件内容的来源 Version ID。</p><p>参数格式：rv- 前缀的 Version ID。</p><p>入参限制：VERSION 时必填，FILE 时禁止填写。只能在 UpdateRegistryRecord 中引用同一 Record 下未删除、内容 READY 且存在可用制品的 Skill 或 Plugin 文件版本。</p><p>只复用文件，不继承来源版本的 Metadata 和 SupportedHarnessVersions；不能跨 Record 或跨 Registry 复用。</p>
        # @type SourceVersionId: String

        attr_accessor :Type, :SizeBytes, :SHA256, :SourceVersionId

        def initialize(type=nil, sizebytes=nil, sha256=nil, sourceversionid=nil)
          @Type = type
          @SizeBytes = sizebytes
          @SHA256 = sha256
          @SourceVersionId = sourceversionid
        end

        def deserialize(params)
          @Type = params['Type']
          @SizeBytes = params['SizeBytes']
          @SHA256 = params['SHA256']
          @SourceVersionId = params['SourceVersionId']
        end
      end

      # 通用过滤条件。Name 为字段名，Values 为字段候选值；字段间 AND、Values 内 OR。
      class CloudFilter < TencentCloud::Common::AbstractModel
        # @param Name: <p>过滤字段名。DescribeRegistryList 支持 <code>name</code> / <code>search</code>（模糊搜索）与 <code>archived</code> / <code>status</code>（true / false / all）；DescribeRegistryRecordList 支持 <code>name</code> / <code>search</code>（模糊）、<code>descriptor-type</code>、<code>lifecycle-status</code>（精确）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Values: <p>过滤字段候选值列表；至少 1 项。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Values: Array

        attr_accessor :Name, :Values

        def initialize(name=nil, values=nil)
          @Name = name
          @Values = values
        end

        def deserialize(params)
          @Name = params['Name']
          @Values = params['Values']
        end
      end

      # MCP Record 内容来源。Type 判别 MANUAL 与 URL_IMPORT。
      class CloudMCPSourceInput < TencentCloud::Common::AbstractModel
        # @param Type: <p>来源类型。MANUAL：直接提交 MCP Descriptors JSON 文本；URL_IMPORT：从远端 MCP server.json URL 导入。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Descriptors: <p>Type=MANUAL 时必填；值为完整 MCP server.json 对象的 JSON 文本；完整 MCP 2025-12-11 标准校验由后端执行。（JSON 字符串形式）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Descriptors: String
        # @param EndpointURL: <p>远端 MCP server.json URL；HTTPS。Type=URL_IMPORT 时必填。Version 从远端 initialize.serverInfo.version 观测获得，无需请求参数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndpointURL: String

        attr_accessor :Type, :Descriptors, :EndpointURL

        def initialize(type=nil, descriptors=nil, endpointurl=nil)
          @Type = type
          @Descriptors = descriptors
          @EndpointURL = endpointurl
        end

        def deserialize(params)
          @Type = params['Type']
          @Descriptors = params['Descriptors']
          @EndpointURL = params['EndpointURL']
        end
      end

      # Registry Record 对象。Record 只保存元数据；协议描述符与内容状态请通过 Version 相关接口获取。
      class CloudRecord < TencentCloud::Common::AbstractModel
        # @param RecordId: <p>Record ID；格式 <code>rec-</code> + 8 位小写字母/数字。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RecordId: String
        # @param RegistryId: <p>所属 Registry ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RegistryId: String
        # @param Name: <p>Record 名称；同一 Registry 内可重复。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Description: <p>描述。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param DescriptorType: <p>协议描述符类型；创建后不可变。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DescriptorType: String
        # @param LifecycleStatus: <p>生命周期状态。ACTIVE：可用；DELETED：软删除墓碑，不再参与常规查询、下发或版本配额。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LifecycleStatus: String
        # @param CreateTime: <p>创建时间，ISO 8601 UTC。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: <p>最近一次更新时间。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param AppId: <p>所属租户 AppId。</p><p>普通模式返回，MARKETPLACE 模式不返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: Integer
        # @param CreatorUin: <p>创建者主账号 UIN。</p><p>普通模式返回，MARKETPLACE 模式不返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatorUin: String
        # @param CreatorSubAccountUin: <p>创建者子账号 UIN；主账号直接创建时为空。</p><p>普通模式返回，MARKETPLACE 模式不返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatorSubAccountUin: String
        # @param VersionCount: <p>Record 下未删除 Version 数量。</p><p>MARKETPLACE 模式仅统计市场可读版本。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionCount: Integer
        # @param LabelSet: <p>Record 下所有 Label Name（含未绑定 Label），包括系统 Label（stable / latest）和自定义 Label。仅名称，不含 VersionId、更新时间或操作者。</p><p>MARKETPLACE 模式仅统计市场可读版本。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelSet: Array

        attr_accessor :RecordId, :RegistryId, :Name, :Description, :DescriptorType, :LifecycleStatus, :CreateTime, :UpdateTime, :AppId, :CreatorUin, :CreatorSubAccountUin, :VersionCount, :LabelSet

        def initialize(recordid=nil, registryid=nil, name=nil, description=nil, descriptortype=nil, lifecyclestatus=nil, createtime=nil, updatetime=nil, appid=nil, creatoruin=nil, creatorsubaccountuin=nil, versioncount=nil, labelset=nil)
          @RecordId = recordid
          @RegistryId = registryid
          @Name = name
          @Description = description
          @DescriptorType = descriptortype
          @LifecycleStatus = lifecyclestatus
          @CreateTime = createtime
          @UpdateTime = updatetime
          @AppId = appid
          @CreatorUin = creatoruin
          @CreatorSubAccountUin = creatorsubaccountuin
          @VersionCount = versioncount
          @LabelSet = labelset
        end

        def deserialize(params)
          @RecordId = params['RecordId']
          @RegistryId = params['RegistryId']
          @Name = params['Name']
          @Description = params['Description']
          @DescriptorType = params['DescriptorType']
          @LifecycleStatus = params['LifecycleStatus']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @AppId = params['AppId']
          @CreatorUin = params['CreatorUin']
          @CreatorSubAccountUin = params['CreatorSubAccountUin']
          @VersionCount = params['VersionCount']
          @LabelSet = params['LabelSet']
        end
      end

      # Record Label 变更操作项。Operation=SET 时可携带 VersionId；DELETE 时禁止 VersionId。
      class CloudRecordLabelMutation < TencentCloud::Common::AbstractModel
        # @param Operation: <p>操作类型。SET：创建或移动 Label；DELETE：删除自定义 Label（stable/latest 保留 Label 禁止删除）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Operation: String
        # @param Name: <p>Label 名称，长度 1..63，格式 ^[a-z][a-z0-9._-]{0,62}$，按小写规范化。stable、latest 为系统保留 Label。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param VersionId: <p>目标 Version ID。SET 时可选：省略表示未绑定（自定义 Label 允许，stable 禁止）；DELETE 时禁止携带。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionId: String
        # @param Reason: <p>变更原因，最大 1024 字符，可选。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Reason: String

        attr_accessor :Operation, :Name, :VersionId, :Reason

        def initialize(operation=nil, name=nil, versionid=nil, reason=nil)
          @Operation = operation
          @Name = name
          @VersionId = versionid
          @Reason = reason
        end

        def deserialize(params)
          @Operation = params['Operation']
          @Name = params['Name']
          @VersionId = params['VersionId']
          @Reason = params['Reason']
        end
      end

      # Record 的版本信息，包含不可变描述符、来源配置与审批状态。DescribeRegistryRecordVersionList 另返回所属 Record 当前的 Name、Description、DescriptorType 展示投影；这些展示字段不属于版本快照，其他接口可不返回。
      class CloudRecordVersion < TencentCloud::Common::AbstractModel
        # @param VersionId: <p>Version ID；格式 <code>rv-</code> + 8 位小写字母/数字。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionId: String
        # @param RecordId: <p>所属 Record ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RecordId: String
        # @param Revision: <p>Version 递增序号（1 起）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Revision: Integer
        # @param Status: <p>Version 状态。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param ApprovalMode: <p>审批模式；创建时锁定，后续变更 Registry 审批模式不影响本 Version。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ApprovalMode: String
        # @param AppId: <p>所属租户 AppId。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: Integer
        # @param CreatorUin: <p>创建者主账号 UIN。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatorUin: String
        # @param CreateTime: <p>创建时间。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: <p>最近一次更新时间。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param VersionName: <p>Version 别名（可选）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionName: String
        # @param Descriptors: <p>协议描述符对象。（JSON 字符串形式）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Descriptors: String
        # @param SourceType: <p>内容来源。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceType: String
        # @param SourceConfig: <p>规范化来源配置对象。（JSON 字符串形式）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceConfig: String
        # @param ContentStatus: <p>内容状态。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContentStatus: String
        # @param ContentSHA256: <p>READY 内容 SHA-256。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContentSHA256: String
        # @param ContentSizeBytes: <p>READY 内容字节数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContentSizeBytes: Integer
        # @param ConfigSHA256: <p>配置内容规范化后的 SHA-256（用于幂等去重）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConfigSHA256: String
        # @param CreatorSubAccountUin: <p>创建者子账号 UIN。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatorSubAccountUin: String
        # @param ApprovalActions: <p>Version 历次审批动作。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ApprovalActions: Array
        # @param ContentReadyTime: <p>文件内容就绪时间，UTC RFC3339 格式。</p><p>仅 TAR_PACKAGE 或 FILE 来源且 ContentStatus=READY 的版本返回；其他来源或未就绪文件为空。Skill 沿用现有 TAR 内容校验机制，Plugin 仅确认文件大小和完整性。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContentReadyTime: String
        # @param ChangeLog: <p>本次 Version 的变更原因，最大 4096 字符；不可修改。Revision 1 或未填写时返回空字符串。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChangeLog: String
        # @param LabelSet: <p>当前绑定该 Version 的 Label Name 列表（例如 stable / latest 或自定义 Label 名称）。未绑定 Label 不在此返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelSet: Array
        # @param SupportedHarnessVersions: <p>该资产版本支持的 Harness 引擎与具体版本对象列表。</p><p>参数格式：元素为 HarnessVersionReference，包含必填的 HarnessEngine 和 HarnessEngineVersion，原样使用 DescribeHarnessEngineList 返回值；每个字段 1 至 128 字符，最多 128 项，按二元组区分大小写去重。不使用拼接标识、通配符或版本范围。</p><p>默认值：[]</p><p>随版本创建，不继承。省略或空列表表示未声明，不代表支持所有 Harness。旧字符串快照按未声明返回 []，不推断引擎，不匹配兼容筛选。supported_harness_engine 和 supported_harness_version 必须同时传入并精确匹配同一个对象；Managed Harness 按目标引擎与版本二元组校验。</p>
        # @type SupportedHarnessVersions: Array
        # @param Metadata: <p>版本元数据的 Name/Value 对象数组。</p><p>参数格式：每项仅包含必填的 Name、Value 两个字符串字段。Name 非空、小写且数组内唯一，不自动转换；重复 Name 即使 Value 相同也返回 InvalidParameter。Value 允许空字符串，保留大小写；不接受嵌套对象、数组或非字符串值。</p><p>默认值：空数组 []。创建新版本时省略或 [] 均为空，不继承；null、JSON 字符串和原生对象非法。响应按 Name 升序返回，旧 SQL NULL 归一为 []。服务内部使用 map[string]string，数据库 JSON 列保存对象。publisher 表示发布者展示名称；metadata.&lt;key&gt; 按完整小写名称精确筛选，规则不变。</p>
        # @type Metadata: Array
        # @param Name: <p>所属 Record 当前的名称。仅 DescribeRegistryRecordVersionList 在普通模式和市场模式中返回，用于卡片展示。</p><p>展示投影不保存到不可变版本快照；其他返回版本信息的接口可不包含此字段。</p>
        # @type Name: String
        # @param Description: <p>所属 Record 当前的描述。仅 DescribeRegistryRecordVersionList 在普通模式和市场模式中返回，允许为空字符串。</p><p>Record 描述更新后，列表查询同步反映新值，包括空字符串；固定 VersionId、Descriptors 和其他版本内容不变。其他返回版本信息的接口可不包含此字段。</p>
        # @type Description: String
        # @param DescriptorType: <p>所属 Record 的底层资产类型。仅 DescribeRegistryRecordVersionList 在普通模式和市场模式中返回，用于卡片展示及 descriptor_type 筛选。</p><p>取值包括 MCP、A2A、AGUI、CUSTOM、AGENT_SKILLS 和 PLUGIN。不新增 Kind 或 TOOL 类型；此展示投影不保存到版本快照，其他返回版本信息的接口可不包含此字段。</p>
        # @type DescriptorType: String

        attr_accessor :VersionId, :RecordId, :Revision, :Status, :ApprovalMode, :AppId, :CreatorUin, :CreateTime, :UpdateTime, :VersionName, :Descriptors, :SourceType, :SourceConfig, :ContentStatus, :ContentSHA256, :ContentSizeBytes, :ConfigSHA256, :CreatorSubAccountUin, :ApprovalActions, :ContentReadyTime, :ChangeLog, :LabelSet, :SupportedHarnessVersions, :Metadata, :Name, :Description, :DescriptorType

        def initialize(versionid=nil, recordid=nil, revision=nil, status=nil, approvalmode=nil, appid=nil, creatoruin=nil, createtime=nil, updatetime=nil, versionname=nil, descriptors=nil, sourcetype=nil, sourceconfig=nil, contentstatus=nil, contentsha256=nil, contentsizebytes=nil, configsha256=nil, creatorsubaccountuin=nil, approvalactions=nil, contentreadytime=nil, changelog=nil, labelset=nil, supportedharnessversions=nil, metadata=nil, name=nil, description=nil, descriptortype=nil)
          @VersionId = versionid
          @RecordId = recordid
          @Revision = revision
          @Status = status
          @ApprovalMode = approvalmode
          @AppId = appid
          @CreatorUin = creatoruin
          @CreateTime = createtime
          @UpdateTime = updatetime
          @VersionName = versionname
          @Descriptors = descriptors
          @SourceType = sourcetype
          @SourceConfig = sourceconfig
          @ContentStatus = contentstatus
          @ContentSHA256 = contentsha256
          @ContentSizeBytes = contentsizebytes
          @ConfigSHA256 = configsha256
          @CreatorSubAccountUin = creatorsubaccountuin
          @ApprovalActions = approvalactions
          @ContentReadyTime = contentreadytime
          @ChangeLog = changelog
          @LabelSet = labelset
          @SupportedHarnessVersions = supportedharnessversions
          @Metadata = metadata
          @Name = name
          @Description = description
          @DescriptorType = descriptortype
        end

        def deserialize(params)
          @VersionId = params['VersionId']
          @RecordId = params['RecordId']
          @Revision = params['Revision']
          @Status = params['Status']
          @ApprovalMode = params['ApprovalMode']
          @AppId = params['AppId']
          @CreatorUin = params['CreatorUin']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @VersionName = params['VersionName']
          @Descriptors = params['Descriptors']
          @SourceType = params['SourceType']
          @SourceConfig = params['SourceConfig']
          @ContentStatus = params['ContentStatus']
          @ContentSHA256 = params['ContentSHA256']
          @ContentSizeBytes = params['ContentSizeBytes']
          @ConfigSHA256 = params['ConfigSHA256']
          @CreatorSubAccountUin = params['CreatorSubAccountUin']
          unless params['ApprovalActions'].nil?
            @ApprovalActions = []
            params['ApprovalActions'].each do |i|
              cloudversionapprovalaction_tmp = CloudVersionApprovalAction.new
              cloudversionapprovalaction_tmp.deserialize(i)
              @ApprovalActions << cloudversionapprovalaction_tmp
            end
          end
          @ContentReadyTime = params['ContentReadyTime']
          @ChangeLog = params['ChangeLog']
          @LabelSet = params['LabelSet']
          unless params['SupportedHarnessVersions'].nil?
            @SupportedHarnessVersions = []
            params['SupportedHarnessVersions'].each do |i|
              harnessversionreference_tmp = HarnessVersionReference.new
              harnessversionreference_tmp.deserialize(i)
              @SupportedHarnessVersions << harnessversionreference_tmp
            end
          end
          unless params['Metadata'].nil?
            @Metadata = []
            params['Metadata'].each do |i|
              metadataentry_tmp = MetadataEntry.new
              metadataentry_tmp.deserialize(i)
              @Metadata << metadataentry_tmp
            end
          end
          @Name = params['Name']
          @Description = params['Description']
          @DescriptorType = params['DescriptorType']
        end
      end

      # Registry 对象。包含注册中心的基本信息与 Record 计数。
      class CloudRegistry < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>Registry ID；格式 <code>reg-</code> + 8 位小写字母/数字。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RegistryId: String
        # @param Name: <p>Registry 同一 AppId + Region 唯一名称。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Description: <p>描述。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param ApprovalMode: <p>审批模式；AUTO 自动通过，MANUAL 需人工审批；创建时确定，不可修改。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ApprovalMode: String
        # @param Region: <p>Registry 所在腾讯云地域，如 <code>ap-guangzhou</code>。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String
        # @param Status: <p>Registry 状态。ACTIVE / ARCHIVED。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param CreateTime: <p>创建时间，ISO 8601 UTC，如 <code>2026-08-11T10:00:00Z</code>。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: <p>最近一次更新时间，ISO 8601 UTC。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param RecordCount: <p>Registry 下 Record 总数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RecordCount: Integer
        # @param Tags: <p>权威读取的腾讯云自定义标签，按 Key、Value 稳定排序；无标签时固定返回空数组，不返回 null。</p>
        # @type Tags: Array
        # @param PublishedRecordCount: <p>Stable Label 已绑定的 Record 数量。Approved Version 数量和可对外消费的 Record 数量已不再等价。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublishedRecordCount: Integer
        # @param AppId: <p>所属租户 AppId。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: Integer
        # @param CreatorUin: <p>创建者主账号 UIN。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatorUin: String
        # @param CreatorSubAccountUin: <p>创建者子账号 UIN；主账号直接创建时为空字符串。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatorSubAccountUin: String

        attr_accessor :RegistryId, :Name, :Description, :ApprovalMode, :Region, :Status, :CreateTime, :UpdateTime, :RecordCount, :Tags, :PublishedRecordCount, :AppId, :CreatorUin, :CreatorSubAccountUin

        def initialize(registryid=nil, name=nil, description=nil, approvalmode=nil, region=nil, status=nil, createtime=nil, updatetime=nil, recordcount=nil, tags=nil, publishedrecordcount=nil, appid=nil, creatoruin=nil, creatorsubaccountuin=nil)
          @RegistryId = registryid
          @Name = name
          @Description = description
          @ApprovalMode = approvalmode
          @Region = region
          @Status = status
          @CreateTime = createtime
          @UpdateTime = updatetime
          @RecordCount = recordcount
          @Tags = tags
          @PublishedRecordCount = publishedrecordcount
          @AppId = appid
          @CreatorUin = creatoruin
          @CreatorSubAccountUin = creatorsubaccountuin
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          @Name = params['Name']
          @Description = params['Description']
          @ApprovalMode = params['ApprovalMode']
          @Region = params['Region']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @RecordCount = params['RecordCount']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              cloudtag_tmp = CloudTag.new
              cloudtag_tmp.deserialize(i)
              @Tags << cloudtag_tmp
            end
          end
          @PublishedRecordCount = params['PublishedRecordCount']
          @AppId = params['AppId']
          @CreatorUin = params['CreatorUin']
          @CreatorSubAccountUin = params['CreatorSubAccountUin']
        end
      end

      # AGENT_SKILLS 内容来源。Type 判别 MANUAL 与 TAR_PACKAGE 两种模式。
      class CloudSkillSourceInput < TencentCloud::Common::AbstractModel
        # @param Type: <p>来源类型。MANUAL：直接提交 SKILL.md 文本；TAR_PACKAGE：由服务端签发 COS PUT 预签名 URL，客户端上传后由服务端异步校验。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param SkillMd: <p>SKILL.md 原文；Type=MANUAL 时必填非空；Type=TAR_PACKAGE 时不得提供。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SkillMd: String

        attr_accessor :Type, :SkillMd

        def initialize(type=nil, skillmd=nil)
          @Type = type
          @SkillMd = skillmd
        end

        def deserialize(params)
          @Type = params['Type']
          @SkillMd = params['SkillMd']
        end
      end

      # 腾讯云自定义标签。
      class CloudTag < TencentCloud::Common::AbstractModel
        # @param Key: <p>自定义标签键；不可使用 qcs:、project 或项目预留前缀，且不可包含首尾空格。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Value: <p>自定义标签值，不可包含首尾空格。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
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

      # Version 一次审批动作条目。
      class CloudVersionApprovalAction < TencentCloud::Common::AbstractModel
        # @param ActionId: <p>动作 ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ActionId: String
        # @param ActionType: <p>动作类型。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ActionType: String
        # @param ActorType: <p>动作发起者类型。USER 用户；SYSTEM 系统自动通过。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ActorType: String
        # @param ActorUin: <p>发起者主账号 UIN。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ActorUin: String
        # @param ActorSubAccountUin: <p>发起者子账号 UIN。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ActorSubAccountUin: String
        # @param Comment: <p>动作留言。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Comment: String
        # @param CreateTime: <p>发生时间。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param RequestId: <p>对应云 API 请求的 RequestId。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RequestId: String

        attr_accessor :ActionId, :ActionType, :ActorType, :ActorUin, :ActorSubAccountUin, :Comment, :CreateTime, :RequestId

        def initialize(actionid=nil, actiontype=nil, actortype=nil, actoruin=nil, actorsubaccountuin=nil, comment=nil, createtime=nil, requestid=nil)
          @ActionId = actionid
          @ActionType = actiontype
          @ActorType = actortype
          @ActorUin = actoruin
          @ActorSubAccountUin = actorsubaccountuin
          @Comment = comment
          @CreateTime = createtime
          @RequestId = requestid
        end

        def deserialize(params)
          @ActionId = params['ActionId']
          @ActionType = params['ActionType']
          @ActorType = params['ActorType']
          @ActorUin = params['ActorUin']
          @ActorSubAccountUin = params['ActorSubAccountUin']
          @Comment = params['Comment']
          @CreateTime = params['CreateTime']
          @RequestId = params['RequestId']
        end
      end

      # 桌面电脑环境类沙箱配置
      class ComputerConfiguration < TencentCloud::Common::AbstractModel
        # @param WAAConfiguration: <p>waa沙箱工具配置</p>
        # @type WAAConfiguration: :class:`Tencentcloud::Ags.v20250920.models.WAAConfiguration`
        # @param OSWorldConfiguration: <p>配置内置 OSWorld</p>
        # @type OSWorldConfiguration: :class:`Tencentcloud::Ags.v20250920.models.OSWorldConfiguration`

        attr_accessor :WAAConfiguration, :OSWorldConfiguration

        def initialize(waaconfiguration=nil, osworldconfiguration=nil)
          @WAAConfiguration = waaconfiguration
          @OSWorldConfiguration = osworldconfiguration
        end

        def deserialize(params)
          unless params['WAAConfiguration'].nil?
            @WAAConfiguration = WAAConfiguration.new
            @WAAConfiguration.deserialize(params['WAAConfiguration'])
          end
          unless params['OSWorldConfiguration'].nil?
            @OSWorldConfiguration = OSWorldConfiguration.new
            @OSWorldConfiguration.deserialize(params['OSWorldConfiguration'])
          end
        end
      end

      # COS 存储源配置
      class CosSource < TencentCloud::Common::AbstractModel
        # @param Endpoint: COS 访问 Endpoint
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Endpoint: String
        # @param BucketName: COS Bucket 名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BucketName: String
        # @param BucketPath: 已固化的 COS Bucket 路径，不包含模板变量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BucketPath: String

        attr_accessor :Endpoint, :BucketName, :BucketPath

        def initialize(endpoint=nil, bucketname=nil, bucketpath=nil)
          @Endpoint = endpoint
          @BucketName = bucketname
          @BucketPath = bucketpath
        end

        def deserialize(params)
          @Endpoint = params['Endpoint']
          @BucketName = params['BucketName']
          @BucketPath = params['BucketPath']
        end
      end

      # COS 存储模板；BucketPathPattern 表达派生规则
      class CosSpec < TencentCloud::Common::AbstractModel
        # @param Endpoint: <p>COS 访问域名。</p><p>填写 default 时，系统生成默认访问域名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Endpoint: String
        # @param BucketName: <p>COS 存储桶名称。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BucketName: String
        # @param BucketPathPattern: <p>COS 存储桶内的路径模板。</p><p>参数格式：支持 ${reuse_key} 变量，派生时替换为实际复用键。</p><p>入参限制：新建存储模板时必须包含 ${reuse_key}。</p><p>历史固定路径模板仍兼容。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BucketPathPattern: String

        attr_accessor :Endpoint, :BucketName, :BucketPathPattern

        def initialize(endpoint=nil, bucketname=nil, bucketpathpattern=nil)
          @Endpoint = endpoint
          @BucketName = bucketname
          @BucketPathPattern = bucketpathpattern
        end

        def deserialize(params)
          @Endpoint = params['Endpoint']
          @BucketName = params['BucketName']
          @BucketPathPattern = params['BucketPathPattern']
        end
      end

      # 沙箱实例对象存储挂载配置
      class CosStorageSource < TencentCloud::Common::AbstractModel
        # @param Endpoint: 对象存储访问域名
        # @type Endpoint: String
        # @param BucketName: 对象存储桶名称
        # @type BucketName: String
        # @param BucketPath: 对象存储桶路径，必须为以/起始的绝对路径
        # @type BucketPath: String

        attr_accessor :Endpoint, :BucketName, :BucketPath

        def initialize(endpoint=nil, bucketname=nil, bucketpath=nil)
          @Endpoint = endpoint
          @BucketName = bucketname
          @BucketPath = bucketpath
        end

        def deserialize(params)
          @Endpoint = params['Endpoint']
          @BucketName = params['BucketName']
          @BucketPath = params['BucketPath']
        end
      end

      # CreateAPIKey请求参数结构体
      class CreateAPIKeyRequest < TencentCloud::Common::AbstractModel
        # @param Name: API密钥名称，方便用户记忆
        # @type Name: String

        attr_accessor :Name

        def initialize(name=nil)
          @Name = name
        end

        def deserialize(params)
          @Name = params['Name']
        end
      end

      # CreateAPIKey返回参数结构体
      class CreateAPIKeyResponse < TencentCloud::Common::AbstractModel
        # @param Name: 用户传入的API密钥名称，方便用户记忆
        # @type Name: String
        # @param APIKey: 生成的API密钥，仅返回此一次，后续无法获取
        # @type APIKey: String
        # @param KeyId: API密钥ID
        # @type KeyId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Name, :APIKey, :KeyId, :RequestId

        def initialize(name=nil, apikey=nil, keyid=nil, requestid=nil)
          @Name = name
          @APIKey = apikey
          @KeyId = keyid
          @RequestId = requestid
        end

        def deserialize(params)
          @Name = params['Name']
          @APIKey = params['APIKey']
          @KeyId = params['KeyId']
          @RequestId = params['RequestId']
        end
      end

      # CreateDeployment请求参数结构体
      class CreateDeploymentRequest < TencentCloud::Common::AbstractModel
        # @param DeploymentName: <p>唯一的 Deployment 名称，必须符合 DNS-1123 命名规范，创建后不可修改。</p>
        # @type DeploymentName: String
        # @param ToolId: <p>用于关联 Sandbox Tool 的标识，格式为 sdt- 加 8 位小写 base36 字符。</p>
        # @type ToolId: String
        # @param ScalingConfiguration: <p>伸缩配置；省略的成员由服务端补全默认值。</p>
        # @type ScalingConfiguration: :class:`Tencentcloud::Ags.v20250920.models.ScalingConfiguration`
        # @param LifecycleConfiguration: <p>空闲生命周期配置；省略的成员由服务端补全默认值。</p>
        # @type LifecycleConfiguration: :class:`Tencentcloud::Ags.v20250920.models.LifecycleConfiguration`
        # @param AffinityConfiguration: <p>Affinity 配置；省略或空 Mode 表示不启用。</p>
        # @type AffinityConfiguration: :class:`Tencentcloud::Ags.v20250920.models.AffinityConfiguration`
        # @param Tags: <p>标签</p>
        # @type Tags: Array

        attr_accessor :DeploymentName, :ToolId, :ScalingConfiguration, :LifecycleConfiguration, :AffinityConfiguration, :Tags

        def initialize(deploymentname=nil, toolid=nil, scalingconfiguration=nil, lifecycleconfiguration=nil, affinityconfiguration=nil, tags=nil)
          @DeploymentName = deploymentname
          @ToolId = toolid
          @ScalingConfiguration = scalingconfiguration
          @LifecycleConfiguration = lifecycleconfiguration
          @AffinityConfiguration = affinityconfiguration
          @Tags = tags
        end

        def deserialize(params)
          @DeploymentName = params['DeploymentName']
          @ToolId = params['ToolId']
          unless params['ScalingConfiguration'].nil?
            @ScalingConfiguration = ScalingConfiguration.new
            @ScalingConfiguration.deserialize(params['ScalingConfiguration'])
          end
          unless params['LifecycleConfiguration'].nil?
            @LifecycleConfiguration = LifecycleConfiguration.new
            @LifecycleConfiguration.deserialize(params['LifecycleConfiguration'])
          end
          unless params['AffinityConfiguration'].nil?
            @AffinityConfiguration = AffinityConfiguration.new
            @AffinityConfiguration.deserialize(params['AffinityConfiguration'])
          end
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

      # CreateDeployment返回参数结构体
      class CreateDeploymentResponse < TencentCloud::Common::AbstractModel
        # @param Deployment: <p>已创建并完成默认值物化的 Deployment。</p>
        # @type Deployment: :class:`Tencentcloud::Ags.v20250920.models.Deployment`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Deployment, :RequestId

        def initialize(deployment=nil, requestid=nil)
          @Deployment = deployment
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Deployment'].nil?
            @Deployment = Deployment.new
            @Deployment.deserialize(params['Deployment'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreatePreCacheImageCleanupPolicy请求参数结构体
      class CreatePreCacheImageCleanupPolicyRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>策略名</p>
        # @type Name: String
        # @param IdleTTL: <p>闲置过期时间</p><p>参数格式：正数 m/h/d</p>
        # @type IdleTTL: String
        # @param RegistryHost: <p>镜像仓库地址</p><p>入参限制：精准匹配，不传或空串表示不限，最多 255 字符</p>
        # @type RegistryHost: String
        # @param RepoPattern: <p>镜像仓库名</p><p>入参限制：正则匹配，最多 256 字符，编译后指令数不超过 128，账号全部启用策略合计不超过 1280；不传或空串表示全部 Repo</p>
        # @type RepoPattern: String
        # @param Enabled: <p>策略启用配置</p><p>枚举值：</p><ul><li>true： 启用策略</li><li>false： 禁用策略</li></ul><p>默认值：true</p>
        # @type Enabled: Boolean

        attr_accessor :Name, :IdleTTL, :RegistryHost, :RepoPattern, :Enabled

        def initialize(name=nil, idlettl=nil, registryhost=nil, repopattern=nil, enabled=nil)
          @Name = name
          @IdleTTL = idlettl
          @RegistryHost = registryhost
          @RepoPattern = repopattern
          @Enabled = enabled
        end

        def deserialize(params)
          @Name = params['Name']
          @IdleTTL = params['IdleTTL']
          @RegistryHost = params['RegistryHost']
          @RepoPattern = params['RepoPattern']
          @Enabled = params['Enabled']
        end
      end

      # CreatePreCacheImageCleanupPolicy返回参数结构体
      class CreatePreCacheImageCleanupPolicyResponse < TencentCloud::Common::AbstractModel
        # @param CleanupPolicy: <p>清理策略详情</p>
        # @type CleanupPolicy: :class:`Tencentcloud::Ags.v20250920.models.PreCacheImageCleanupPolicy`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CleanupPolicy, :RequestId

        def initialize(cleanuppolicy=nil, requestid=nil)
          @CleanupPolicy = cleanuppolicy
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CleanupPolicy'].nil?
            @CleanupPolicy = PreCacheImageCleanupPolicy.new
            @CleanupPolicy.deserialize(params['CleanupPolicy'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreatePreCacheImageTask请求参数结构体
      class CreatePreCacheImageTaskRequest < TencentCloud::Common::AbstractModel
        # @param Image: <p>镜像地址。仅支持 repository:tag、repository@sha256:&lt;64 位摘要&gt; 或 repository:tag@sha256:&lt;64 位摘要&gt;。</p>
        # @type Image: String
        # @param ImageRegistryType: <p>镜像仓库类型：<code>enterprise</code>、<code>personal</code>、<code>custom</code></p><p>枚举值：</p><ul><li>enterprise： tcr 企业容器镜像服务</li><li>personal： ccr 个人容器镜像服务</li></ul>
        # @type ImageRegistryType: String
        # @param ImageRegistryConfig: <p>镜像仓库配置</p>
        # @type ImageRegistryConfig: :class:`Tencentcloud::Ags.v20250920.models.ImageRegistryConfig`
        # @param PreCacheType: <p>镜像预热类型</p><p>枚举值：</p><ul><li>image： 镜像预热</li><li>image_volume： 镜像卷预热</li></ul><p>默认值：image</p>
        # @type PreCacheType: String
        # @param IdleTTL: <p>镜像或镜像卷的闲置清理设置。</p><p>枚举值：</p><ul><li>inherit： 继承账号配置的自动清理策略</li><li>0： 永不自动清理</li><li>正整数加 m/h/d： 空闲相应时间后自动清理</li></ul><p>默认值：inherit</p><p>新建资源时，未传此参数则继承账号策略。重复预热并复用已有资源时，未传此参数则保留原设置。</p>
        # @type IdleTTL: String

        attr_accessor :Image, :ImageRegistryType, :ImageRegistryConfig, :PreCacheType, :IdleTTL

        def initialize(image=nil, imageregistrytype=nil, imageregistryconfig=nil, precachetype=nil, idlettl=nil)
          @Image = image
          @ImageRegistryType = imageregistrytype
          @ImageRegistryConfig = imageregistryconfig
          @PreCacheType = precachetype
          @IdleTTL = idlettl
        end

        def deserialize(params)
          @Image = params['Image']
          @ImageRegistryType = params['ImageRegistryType']
          unless params['ImageRegistryConfig'].nil?
            @ImageRegistryConfig = ImageRegistryConfig.new
            @ImageRegistryConfig.deserialize(params['ImageRegistryConfig'])
          end
          @PreCacheType = params['PreCacheType']
          @IdleTTL = params['IdleTTL']
        end
      end

      # CreatePreCacheImageTask返回参数结构体
      class CreatePreCacheImageTaskResponse < TencentCloud::Common::AbstractModel
        # @param Image: <p>镜像地址</p>
        # @type Image: String
        # @param ImageDigest: <p>镜像 Digest</p>
        # @type ImageDigest: String
        # @param ImageRegistryType: <p>镜像仓库类型：<code>enterprise</code>、<code>personal</code>。</p>
        # @type ImageRegistryType: String
        # @param PreCacheImageId: <p>预热资源 ID。普通镜像以 pcimg- 开头，镜像卷以 pcvol- 开头。</p><p>使用此 ID 调用 DescribePreCacheImageTask 查询进度。查询镜像卷时，同时指定 PreCacheType 为 image_volume。</p>
        # @type PreCacheImageId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Image, :ImageDigest, :ImageRegistryType, :PreCacheImageId, :RequestId

        def initialize(image=nil, imagedigest=nil, imageregistrytype=nil, precacheimageid=nil, requestid=nil)
          @Image = image
          @ImageDigest = imagedigest
          @ImageRegistryType = imageregistrytype
          @PreCacheImageId = precacheimageid
          @RequestId = requestid
        end

        def deserialize(params)
          @Image = params['Image']
          @ImageDigest = params['ImageDigest']
          @ImageRegistryType = params['ImageRegistryType']
          @PreCacheImageId = params['PreCacheImageId']
          @RequestId = params['RequestId']
        end
      end

      # CreateRegistryRecord请求参数结构体
      class CreateRegistryRecordRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>所属 Registry ID。</p>
        # @type RegistryId: String
        # @param Name: <p>Record 名称，长度 1..255，同一租户、Registry 内按规范化 Name 唯一（大小写不敏感）；软删除后允许复用。</p>
        # @type Name: String
        # @param DescriptorType: <p>资产类型。取值包括 MCP、A2A、AGUI、CUSTOM、AGENT_SKILLS 和 PLUGIN。Record 创建后不可修改。PLUGIN 按通用文件资产保存，由运行端解析和加载。</p>
        # @type DescriptorType: String
        # @param Description: <p>Record 描述，最大 4096 字符，可选，默认空。</p>
        # @type Description: String
        # @param VersionName: <p>Revision 1 的展示名称，可选。</p>
        # @type VersionName: String
        # @param MCPSource: <p>DescriptorType=MCP 时必填，其他类型禁止。</p>
        # @type MCPSource: :class:`Tencentcloud::Ags.v20250920.models.CloudMCPSourceInput`
        # @param AgentSource: <p>DescriptorType=A2A 或 AGUI 时必填，其他类型禁止。</p>
        # @type AgentSource: :class:`Tencentcloud::Ags.v20250920.models.CloudAgentSourceInput`
        # @param SkillSource: <p>DescriptorType=AGENT_SKILLS 时必填，其他类型禁止。</p>
        # @type SkillSource: :class:`Tencentcloud::Ags.v20250920.models.CloudSkillSourceInput`
        # @param CustomDescriptors: <p>DescriptorType=CUSTOM 时必填，其他类型禁止。内容必须是 JSON object 字符串；服务端解析后写入 CloudRecordVersion.Descriptors，Version 的 SourceType 固定为 MANUAL、SourceConfig 固定为空对象。</p>
        # @type CustomDescriptors: String
        # @param FileSource: <p>Plugin 通用文件来源。DescriptorType=PLUGIN 时必填，其他类型禁止。</p><p>入参限制：Create 仅支持 Type=FILE；声明 SizeBytes 为 1..54525952 字节，可选 SHA256 为 64 位小写十六进制摘要。</p><p>Registry 保存原始文件，不校验插件内容格式或语义；由运行端解析和加载。Skill 继续使用原 SkillSource。</p>
        # @type FileSource: :class:`Tencentcloud::Ags.v20250920.models.CloudFileSourceInput`
        # @param SupportedHarnessVersions: <p>本版本支持的 HarnessVersionReference 对象列表；每项包含 HarnessEngine 和 HarnessEngineVersion，原样使用 DescribeHarnessEngineList 返回的选项。</p><p>入参限制：两个字段均必填，各为 1 至 128 字符的精确值，区分大小写，不含空白、通配符或版本范围；最多 128 项，按引擎与版本二元组去重。不接受旧字符串数组、null、缺少字段或额外字段。</p><p>省略或空数组表示未声明，不继承前一版本，不代表支持所有 Harness。兼容性按同一对象的引擎与版本共同判断。修改兼容声明需创建新 Version，文件资产可通过 FileSource.Type=VERSION 复用制品。</p>
        # @type SupportedHarnessVersions: Array
        # @param Metadata: <p>版本元数据的 Name/Value 对象数组。</p><p>参数格式：每项仅包含必填的 Name、Value 两个字符串字段。Name 非空、小写且数组内唯一，不自动转换；重复 Name 即使 Value 相同也返回 InvalidParameter。Value 允许空字符串，保留大小写；不接受嵌套对象、数组或非字符串值。</p><p>默认值：空数组 []。创建新版本时省略或 [] 均为空，不继承；null、JSON 字符串和原生对象非法。响应按 Name 升序返回，旧 SQL NULL 归一为 []。服务内部使用 map[string]string，数据库 JSON 列保存对象。publisher 表示发布者展示名称；metadata.&lt;key&gt; 按完整小写名称精确筛选，规则不变。</p>
        # @type Metadata: Array

        attr_accessor :RegistryId, :Name, :DescriptorType, :Description, :VersionName, :MCPSource, :AgentSource, :SkillSource, :CustomDescriptors, :FileSource, :SupportedHarnessVersions, :Metadata

        def initialize(registryid=nil, name=nil, descriptortype=nil, description=nil, versionname=nil, mcpsource=nil, agentsource=nil, skillsource=nil, customdescriptors=nil, filesource=nil, supportedharnessversions=nil, metadata=nil)
          @RegistryId = registryid
          @Name = name
          @DescriptorType = descriptortype
          @Description = description
          @VersionName = versionname
          @MCPSource = mcpsource
          @AgentSource = agentsource
          @SkillSource = skillsource
          @CustomDescriptors = customdescriptors
          @FileSource = filesource
          @SupportedHarnessVersions = supportedharnessversions
          @Metadata = metadata
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          @Name = params['Name']
          @DescriptorType = params['DescriptorType']
          @Description = params['Description']
          @VersionName = params['VersionName']
          unless params['MCPSource'].nil?
            @MCPSource = CloudMCPSourceInput.new
            @MCPSource.deserialize(params['MCPSource'])
          end
          unless params['AgentSource'].nil?
            @AgentSource = CloudAgentSourceInput.new
            @AgentSource.deserialize(params['AgentSource'])
          end
          unless params['SkillSource'].nil?
            @SkillSource = CloudSkillSourceInput.new
            @SkillSource.deserialize(params['SkillSource'])
          end
          @CustomDescriptors = params['CustomDescriptors']
          unless params['FileSource'].nil?
            @FileSource = CloudFileSourceInput.new
            @FileSource.deserialize(params['FileSource'])
          end
          unless params['SupportedHarnessVersions'].nil?
            @SupportedHarnessVersions = []
            params['SupportedHarnessVersions'].each do |i|
              harnessversionreference_tmp = HarnessVersionReference.new
              harnessversionreference_tmp.deserialize(i)
              @SupportedHarnessVersions << harnessversionreference_tmp
            end
          end
          unless params['Metadata'].nil?
            @Metadata = []
            params['Metadata'].each do |i|
              metadataentry_tmp = MetadataEntry.new
              metadataentry_tmp.deserialize(i)
              @Metadata << metadataentry_tmp
            end
          end
        end
      end

      # CreateRegistryRecord返回参数结构体
      class CreateRegistryRecordResponse < TencentCloud::Common::AbstractModel
        # @param RecordId: <p>新 Record ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RecordId: String
        # @param Record: <p>新建的 Record 详情。</p>
        # @type Record: :class:`Tencentcloud::Ags.v20250920.models.CloudRecord`
        # @param Version: <p>本次创建的 Revision 1 Version 详情。</p>
        # @type Version: :class:`Tencentcloud::Ags.v20250920.models.CloudRecordVersion`
        # @param UploadURL: <p>文件上传预签名 URL。使用文件上传方式创建 Skill 或 Plugin 版本时返回；Plugin 文件使用 application/octet-stream 上传。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UploadURL: String
        # @param ExpireTime: <p>文件上传链接的过期时间，使用文件上传方式创建 Skill 或 Plugin 版本时返回。</p><p>参数格式：ISO 8601 UTC，例如 2026-10-21T15:30:08Z。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpireTime: String
        # @param ContentStatus: <p>文件版本的内容状态，使用文件上传方式创建 Skill 或 Plugin 版本时返回。创建上传会话后通常为 UPLOADING；文件处理完成后为 READY，失败为 FAILED。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContentStatus: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RecordId, :Record, :Version, :UploadURL, :ExpireTime, :ContentStatus, :RequestId

        def initialize(recordid=nil, record=nil, version=nil, uploadurl=nil, expiretime=nil, contentstatus=nil, requestid=nil)
          @RecordId = recordid
          @Record = record
          @Version = version
          @UploadURL = uploadurl
          @ExpireTime = expiretime
          @ContentStatus = contentstatus
          @RequestId = requestid
        end

        def deserialize(params)
          @RecordId = params['RecordId']
          unless params['Record'].nil?
            @Record = CloudRecord.new
            @Record.deserialize(params['Record'])
          end
          unless params['Version'].nil?
            @Version = CloudRecordVersion.new
            @Version.deserialize(params['Version'])
          end
          @UploadURL = params['UploadURL']
          @ExpireTime = params['ExpireTime']
          @ContentStatus = params['ContentStatus']
          @RequestId = params['RequestId']
        end
      end

      # CreateRegistry请求参数结构体
      class CreateRegistryRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>同一 AppId + Region 唯一、长度 1–255</p>
        # @type Name: String
        # @param Description: <p>描述文本；最长 4096。</p>
        # @type Description: String
        # @param ApprovalMode: <p>审批模式；创建时确定，创建后不可修改；省略时默认为 AUTO，枚举值区分大小写。</p>
        # @type ApprovalMode: String
        # @param Tags: <p>创建时绑定的腾讯云自定义标签；Key 不可重复；最多 10 个。</p>
        # @type Tags: Array

        attr_accessor :Name, :Description, :ApprovalMode, :Tags

        def initialize(name=nil, description=nil, approvalmode=nil, tags=nil)
          @Name = name
          @Description = description
          @ApprovalMode = approvalmode
          @Tags = tags
        end

        def deserialize(params)
          @Name = params['Name']
          @Description = params['Description']
          @ApprovalMode = params['ApprovalMode']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              cloudtag_tmp = CloudTag.new
              cloudtag_tmp.deserialize(i)
              @Tags << cloudtag_tmp
            end
          end
        end
      end

      # CreateRegistry返回参数结构体
      class CreateRegistryResponse < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>创建成功的 Registry ID。</p>
        # @type RegistryId: String
        # @param Registry: <p>Registry 详细信息。</p>
        # @type Registry: :class:`Tencentcloud::Ags.v20250920.models.CloudRegistry`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RegistryId, :Registry, :RequestId

        def initialize(registryid=nil, registry=nil, requestid=nil)
          @RegistryId = registryid
          @Registry = registry
          @RequestId = requestid
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          unless params['Registry'].nil?
            @Registry = CloudRegistry.new
            @Registry.deserialize(params['Registry'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateSandboxSnapshot请求参数结构体
      class CreateSandboxSnapshotRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>待制作快照的沙箱实例 ID</p>
        # @type InstanceId: String
        # @param SnapshotName: <p>快照名称</p>
        # @type SnapshotName: String
        # @param Memory: <p>制作快照时是否包含内存状态</p>
        # @type Memory: Boolean
        # @param Tags: <p>云资源标签</p>
        # @type Tags: Array
        # @param ClientToken: <p>幂等 token</p>
        # @type ClientToken: String

        attr_accessor :InstanceId, :SnapshotName, :Memory, :Tags, :ClientToken

        def initialize(instanceid=nil, snapshotname=nil, memory=nil, tags=nil, clienttoken=nil)
          @InstanceId = instanceid
          @SnapshotName = snapshotname
          @Memory = memory
          @Tags = tags
          @ClientToken = clienttoken
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @SnapshotName = params['SnapshotName']
          @Memory = params['Memory']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @ClientToken = params['ClientToken']
        end
      end

      # CreateSandboxSnapshot返回参数结构体
      class CreateSandboxSnapshotResponse < TencentCloud::Common::AbstractModel
        # @param Snapshot: <p>沙箱快照</p>
        # @type Snapshot: :class:`Tencentcloud::Ags.v20250920.models.SandboxSnapshot`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Snapshot, :RequestId

        def initialize(snapshot=nil, requestid=nil)
          @Snapshot = snapshot
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Snapshot'].nil?
            @Snapshot = SandboxSnapshot.new
            @Snapshot.deserialize(params['Snapshot'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateSandboxTool请求参数结构体
      class CreateSandboxToolRequest < TencentCloud::Common::AbstractModel
        # @param ToolName: <p>沙箱工具名称，长度 1-50 字符，支持英文、数字、下划线和连接线。同一 AppId 下沙箱工具名称必须唯一</p>
        # @type ToolName: String
        # @param ToolType: <p>沙箱工具类型，目前支持：browser、code-interpreter、custom等</p><p>枚举值：</p><ul><li>browser： browser</li><li>code-interpreter： code-interpreter</li><li>mobile： mobile</li><li>osworld： osworld</li><li>custom： custom</li><li>swebench： swebench</li><li>aio： aio</li><li>android-world： android-world</li><li>waa： waa</li></ul>
        # @type ToolType: String
        # @param NetworkConfiguration: <p>网络配置</p>
        # @type NetworkConfiguration: :class:`Tencentcloud::Ags.v20250920.models.NetworkConfiguration`
        # @param Description: <p>沙箱工具描述，最大长度 200 字符</p>
        # @type Description: String
        # @param DefaultTimeout: <p>默认超时时间，支持格式：5m、300s、1h 等，不指定则使用系统默认值（5 分钟）。最大 24 小时</p>
        # @type DefaultTimeout: String
        # @param Tags: <p>标签规格，为沙箱工具绑定标签，支持多种资源类型的标签绑定</p>
        # @type Tags: Array
        # @param ClientToken: <p>幂等性 Token，长度不超过 64 字符</p>
        # @type ClientToken: String
        # @param RoleArn: <p>角色ARN</p>
        # @type RoleArn: String
        # @param StorageMounts: <p>沙箱工具存储配置</p>
        # @type StorageMounts: Array
        # @param CustomConfiguration: <p>沙箱工具自定义配置</p>
        # @type CustomConfiguration: :class:`Tencentcloud::Ags.v20250920.models.CustomConfiguration`
        # @param ComputerConfiguration: <p>桌面电脑环境类沙箱配置</p>
        # @type ComputerConfiguration: :class:`Tencentcloud::Ags.v20250920.models.ComputerConfiguration`
        # @param LogConfiguration: <p>沙箱工具日志推送相关配置</p>
        # @type LogConfiguration: :class:`Tencentcloud::Ags.v20250920.models.LogConfiguration`
        # @param Persistent: <p>常驻沙箱标识</p>
        # @type Persistent: Boolean

        attr_accessor :ToolName, :ToolType, :NetworkConfiguration, :Description, :DefaultTimeout, :Tags, :ClientToken, :RoleArn, :StorageMounts, :CustomConfiguration, :ComputerConfiguration, :LogConfiguration, :Persistent

        def initialize(toolname=nil, tooltype=nil, networkconfiguration=nil, description=nil, defaulttimeout=nil, tags=nil, clienttoken=nil, rolearn=nil, storagemounts=nil, customconfiguration=nil, computerconfiguration=nil, logconfiguration=nil, persistent=nil)
          @ToolName = toolname
          @ToolType = tooltype
          @NetworkConfiguration = networkconfiguration
          @Description = description
          @DefaultTimeout = defaulttimeout
          @Tags = tags
          @ClientToken = clienttoken
          @RoleArn = rolearn
          @StorageMounts = storagemounts
          @CustomConfiguration = customconfiguration
          @ComputerConfiguration = computerconfiguration
          @LogConfiguration = logconfiguration
          @Persistent = persistent
        end

        def deserialize(params)
          @ToolName = params['ToolName']
          @ToolType = params['ToolType']
          unless params['NetworkConfiguration'].nil?
            @NetworkConfiguration = NetworkConfiguration.new
            @NetworkConfiguration.deserialize(params['NetworkConfiguration'])
          end
          @Description = params['Description']
          @DefaultTimeout = params['DefaultTimeout']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @ClientToken = params['ClientToken']
          @RoleArn = params['RoleArn']
          unless params['StorageMounts'].nil?
            @StorageMounts = []
            params['StorageMounts'].each do |i|
              storagemount_tmp = StorageMount.new
              storagemount_tmp.deserialize(i)
              @StorageMounts << storagemount_tmp
            end
          end
          unless params['CustomConfiguration'].nil?
            @CustomConfiguration = CustomConfiguration.new
            @CustomConfiguration.deserialize(params['CustomConfiguration'])
          end
          unless params['ComputerConfiguration'].nil?
            @ComputerConfiguration = ComputerConfiguration.new
            @ComputerConfiguration.deserialize(params['ComputerConfiguration'])
          end
          unless params['LogConfiguration'].nil?
            @LogConfiguration = LogConfiguration.new
            @LogConfiguration.deserialize(params['LogConfiguration'])
          end
          @Persistent = params['Persistent']
        end
      end

      # CreateSandboxTool返回参数结构体
      class CreateSandboxToolResponse < TencentCloud::Common::AbstractModel
        # @param ToolId: <p>创建的沙箱工具 ID</p>
        # @type ToolId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ToolId, :RequestId

        def initialize(toolid=nil, requestid=nil)
          @ToolId = toolid
          @RequestId = requestid
        end

        def deserialize(params)
          @ToolId = params['ToolId']
          @RequestId = params['RequestId']
        end
      end

      # CreateSession请求参数结构体
      class CreateSessionRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>会话所属空间 ID。</p>
        # @type SpaceId: String
        # @param UserId: <p>用户 ID。可通过调用方业务系统接口获取。</p>
        # @type UserId: String
        # @param AgentId: <p>Agent ID。可选。</p>
        # @type AgentId: String
        # @param SessionId: <p>会话 ID。可通过 CreateSession 或 DescribeSessions 接口获取。</p>
        # @type SessionId: String
        # @param Title: <p>会话标题，最大长度 256 字符。</p>
        # @type Title: String
        # @param State: <p>初始会话状态。</p>
        # @type State: :class:`Tencentcloud::Ags.v20250920.models.SessionState`
        # @param Metadata: <p>创建会话时设置的初始元数据，以键值对数组形式表示。每个元素包含 Metadata 名称和对应值。</p><p>入参限制：本参数可选，最多支持 64 项。Name 不能为空或重复，最大长度为 253 字节；Value 最大长度为 1024 字节，允许为空字符串。Metadata 序列化后的总大小不能超过 64 KiB。</p>
        # @type Metadata: Array

        attr_accessor :SpaceId, :UserId, :AgentId, :SessionId, :Title, :State, :Metadata
        extend Gem::Deprecate
        deprecate :AgentId, :none, 2026, 12
        deprecate :AgentId=, :none, 2026, 12

        def initialize(spaceid=nil, userid=nil, agentid=nil, sessionid=nil, title=nil, state=nil, metadata=nil)
          @SpaceId = spaceid
          @UserId = userid
          @AgentId = agentid
          @SessionId = sessionid
          @Title = title
          @State = state
          @Metadata = metadata
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @UserId = params['UserId']
          @AgentId = params['AgentId']
          @SessionId = params['SessionId']
          @Title = params['Title']
          unless params['State'].nil?
            @State = SessionState.new
            @State.deserialize(params['State'])
          end
          unless params['Metadata'].nil?
            @Metadata = []
            params['Metadata'].each do |i|
              metadatavar_tmp = MetadataVar.new
              metadatavar_tmp.deserialize(i)
              @Metadata << metadatavar_tmp
            end
          end
        end
      end

      # CreateSession返回参数结构体
      class CreateSessionResponse < TencentCloud::Common::AbstractModel
        # @param Session: <p>会话信息。</p>
        # @type Session: :class:`Tencentcloud::Ags.v20250920.models.SessionInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Session, :RequestId

        def initialize(session=nil, requestid=nil)
          @Session = session
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Session'].nil?
            @Session = SessionInfo.new
            @Session.deserialize(params['Session'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateSessionSpace请求参数结构体
      class CreateSessionSpaceRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>会话空间名称，用于标识会话空间的业务用途。</p><p>入参限制：必填；去除首尾空白后不能为空；最大长度为 128 个字符。</p><p>建议名称包含业务和环境信息，便于识别和管理。</p>
        # @type Name: String
        # @param Description: <p>会话空间描述，用于补充说明会话空间的业务用途。</p><p>入参限制：选填；最大长度为 512 个字符。</p><p>未传入时创建为空描述。</p>
        # @type Description: String
        # @param Tags: <p>创建 SessionSpace 时为资源绑定标签。</p>
        # @type Tags: Array

        attr_accessor :Name, :Description, :Tags

        def initialize(name=nil, description=nil, tags=nil)
          @Name = name
          @Description = description
          @Tags = tags
        end

        def deserialize(params)
          @Name = params['Name']
          @Description = params['Description']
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

      # CreateSessionSpace返回参数结构体
      class CreateSessionSpaceResponse < TencentCloud::Common::AbstractModel
        # @param SessionSpace: <p>创建成功后的会话空间完整信息。</p><p>接口成功时一定返回；接口失败时返回 Error，不会返回该字段。</p>
        # @type SessionSpace: :class:`Tencentcloud::Ags.v20250920.models.SessionSpaceInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SessionSpace, :RequestId

        def initialize(sessionspace=nil, requestid=nil)
          @SessionSpace = sessionspace
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SessionSpace'].nil?
            @SessionSpace = SessionSpaceInfo.new
            @SessionSpace.deserialize(params['SessionSpace'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateVolume请求参数结构体
      class CreateVolumeRequest < TencentCloud::Common::AbstractModel
        # @param VolumeName: <p>数据卷名称</p>
        # @type VolumeName: String
        # @param AccessMode: <p>访问模式：ReadWriteOnce、ReadWriteMany 或 ReadOnlyMany</p><p>枚举值：</p><ul><li>ReadWriteOnce： 单实例独占读写</li><li>ReadWriteMany： 多实例共享读写</li><li>ReadOnlyMany： 多实例共享只读</li></ul>
        # @type AccessMode: String
        # @param StorageType: <p>存储类型，例如 Cos、Cfs、AgentBucket；StorageSpec 或 Storage 中对应类型的字段必须与该值一致；Volume 必填，模板派生 Volume 从 VolumeTemplate 继承</p><p>枚举值：</p><ul><li>Cos： 使用 Cos 作为 Volume 存储后端</li><li>Cfs： 使用 Cfs 作为存储后端</li></ul>
        # @type StorageType: String
        # @param Storage: <p>Volume 的真实存储信息</p>
        # @type Storage: :class:`Tencentcloud::Ags.v20250920.models.Storage`
        # @param Tags: <p>标签</p>
        # @type Tags: Array
        # @param ClientToken: <p>幂等 Token，最长 64 字符</p>
        # @type ClientToken: String
        # @param StorageRoleArn: <p>访问底层存储使用的角色 ARN （暂未使用，目前使用沙箱工具的角色ARN）</p>
        # @type StorageRoleArn: String

        attr_accessor :VolumeName, :AccessMode, :StorageType, :Storage, :Tags, :ClientToken, :StorageRoleArn

        def initialize(volumename=nil, accessmode=nil, storagetype=nil, storage=nil, tags=nil, clienttoken=nil, storagerolearn=nil)
          @VolumeName = volumename
          @AccessMode = accessmode
          @StorageType = storagetype
          @Storage = storage
          @Tags = tags
          @ClientToken = clienttoken
          @StorageRoleArn = storagerolearn
        end

        def deserialize(params)
          @VolumeName = params['VolumeName']
          @AccessMode = params['AccessMode']
          @StorageType = params['StorageType']
          unless params['Storage'].nil?
            @Storage = Storage.new
            @Storage.deserialize(params['Storage'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @ClientToken = params['ClientToken']
          @StorageRoleArn = params['StorageRoleArn']
        end
      end

      # CreateVolume返回参数结构体
      class CreateVolumeResponse < TencentCloud::Common::AbstractModel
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

      # CreateVolumeTemplate请求参数结构体
      class CreateVolumeTemplateRequest < TencentCloud::Common::AbstractModel
        # @param VolumeTemplateName: <p>volume 模板名称</p>
        # @type VolumeTemplateName: String
        # @param AccessMode: <p>访问模式：ReadWriteOnce、ReadWriteMany 或 ReadOnlyMany</p><p>枚举值：</p><ul><li>ReadWriteOnce： 单实例独占读写</li><li>ReadWriteMany： 多实例共享读写</li><li>ReadOnlyMany： 多实例共享只读</li></ul>
        # @type AccessMode: String
        # @param ReclaimPolicy: <p>回收策略：Retain 或 Delete</p><p>枚举值：</p><ul><li>Retain： 派生出的 Volume 在被沙箱使用后会保留</li><li>Delete： 派生出的 Volume 在沙箱删除后会跟随删除</li></ul>
        # @type ReclaimPolicy: String
        # @param StorageSpec: <p>模板存储规格；内部类型字段与 StorageType 一致</p>
        # @type StorageSpec: :class:`Tencentcloud::Ags.v20250920.models.StorageSpec`
        # @param StorageType: <p>存储类型，例如 Cos、Cfs、AgentBucket、AgentCBS；StorageSpec 或 Storage 中对应类型的字段必须与该值一致</p>
        # @type StorageType: String
        # @param VolumeNamePattern: <p>派生 Volume 名称模板，可包含 ${reuse_key}</p>
        # @type VolumeNamePattern: String
        # @param DefaultCapacity: <p>预留容量字段，COS/CFS 不生效</p>
        # @type DefaultCapacity: String
        # @param StorageRoleArn: <p>访问底层存储使用的角色 ARN</p>
        # @type StorageRoleArn: String
        # @param Tags: <p>资源标签</p>
        # @type Tags: Array
        # @param ClientToken: <p>幂等 Token，最长 64 字符</p>
        # @type ClientToken: String

        attr_accessor :VolumeTemplateName, :AccessMode, :ReclaimPolicy, :StorageSpec, :StorageType, :VolumeNamePattern, :DefaultCapacity, :StorageRoleArn, :Tags, :ClientToken

        def initialize(volumetemplatename=nil, accessmode=nil, reclaimpolicy=nil, storagespec=nil, storagetype=nil, volumenamepattern=nil, defaultcapacity=nil, storagerolearn=nil, tags=nil, clienttoken=nil)
          @VolumeTemplateName = volumetemplatename
          @AccessMode = accessmode
          @ReclaimPolicy = reclaimpolicy
          @StorageSpec = storagespec
          @StorageType = storagetype
          @VolumeNamePattern = volumenamepattern
          @DefaultCapacity = defaultcapacity
          @StorageRoleArn = storagerolearn
          @Tags = tags
          @ClientToken = clienttoken
        end

        def deserialize(params)
          @VolumeTemplateName = params['VolumeTemplateName']
          @AccessMode = params['AccessMode']
          @ReclaimPolicy = params['ReclaimPolicy']
          unless params['StorageSpec'].nil?
            @StorageSpec = StorageSpec.new
            @StorageSpec.deserialize(params['StorageSpec'])
          end
          @StorageType = params['StorageType']
          @VolumeNamePattern = params['VolumeNamePattern']
          @DefaultCapacity = params['DefaultCapacity']
          @StorageRoleArn = params['StorageRoleArn']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @ClientToken = params['ClientToken']
        end
      end

      # CreateVolumeTemplate返回参数结构体
      class CreateVolumeTemplateResponse < TencentCloud::Common::AbstractModel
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

      # 沙箱自定义配置
      class CustomConfiguration < TencentCloud::Common::AbstractModel
        # @param Image: <p>镜像地址</p>
        # @type Image: String
        # @param ImageRegistryType: <p>镜像仓库类型：<code>enterprise</code>、<code>personal</code>、<code>custom</code></p><p>枚举值：</p><ul><li>enterprise： tcr 企业容器镜像服务</li><li>personal： ccr 个人容器镜像服务</li></ul>
        # @type ImageRegistryType: String
        # @param Command: <p>启动命令</p>
        # @type Command: Array
        # @param Args: <p>启动参数</p>
        # @type Args: Array
        # @param Env: <p>环境变量</p>
        # @type Env: Array
        # @param Ports: <p>端口配置</p>
        # @type Ports: Array
        # @param Resources: <p>资源配置</p>
        # @type Resources: :class:`Tencentcloud::Ags.v20250920.models.ResourceConfiguration`
        # @param Probe: <p>探针配置</p>
        # @type Probe: :class:`Tencentcloud::Ags.v20250920.models.ProbeConfiguration`
        # @param DNSConfig: <p>沙箱 DNS 配置</p>
        # @type DNSConfig: :class:`Tencentcloud::Ags.v20250920.models.DNSConfig`
        # @param SecurityContext: <p>沙箱安全上下文</p>
        # @type SecurityContext: :class:`Tencentcloud::Ags.v20250920.models.SecurityContext`
        # @param LivenessProbe: <p>业务容器运行期间的存活探针</p><p>入参限制：仅支持 HTTP GET，必须指定 HttpGet 的路径和端口。</p><p>启动实例时，省略此项会继承工具配置，指定此项会整体替换工具的存活探针。更新工具仅影响后续新启动的实例。重启策略为 Never 时仅保存配置。</p>
        # @type LivenessProbe: :class:`Tencentcloud::Ags.v20250920.models.LivenessProbeConfiguration`
        # @param RestartPolicy: <p>业务容器重启策略</p><p>枚举值：</p><ul><li>Always： 存活探测连续失败达到阈值时，按重启配置自动重启业务容器。</li><li>Never： 不自动重启业务容器。当前仅保存存活探针配置，不执行业务存活探测。</li></ul><p>启动实例时，实例指定的策略优先，未指定时沿用工具策略。合并后若已指定 LivenessProbe 或 RestartConfig 且未指定策略，按 Always 处理。三项均未设置时沿用原有规则。</p>
        # @type RestartPolicy: String
        # @param RestartConfig: <p>业务容器自动重启的次数限制和退避配置</p><p>启动实例时，未指定的字段沿用工具配置。自动重启需要有效的存活探针。重启策略为 Never 时仅保存配置。</p>
        # @type RestartConfig: :class:`Tencentcloud::Ags.v20250920.models.RestartConfiguration`

        attr_accessor :Image, :ImageRegistryType, :Command, :Args, :Env, :Ports, :Resources, :Probe, :DNSConfig, :SecurityContext, :LivenessProbe, :RestartPolicy, :RestartConfig

        def initialize(image=nil, imageregistrytype=nil, command=nil, args=nil, env=nil, ports=nil, resources=nil, probe=nil, dnsconfig=nil, securitycontext=nil, livenessprobe=nil, restartpolicy=nil, restartconfig=nil)
          @Image = image
          @ImageRegistryType = imageregistrytype
          @Command = command
          @Args = args
          @Env = env
          @Ports = ports
          @Resources = resources
          @Probe = probe
          @DNSConfig = dnsconfig
          @SecurityContext = securitycontext
          @LivenessProbe = livenessprobe
          @RestartPolicy = restartpolicy
          @RestartConfig = restartconfig
        end

        def deserialize(params)
          @Image = params['Image']
          @ImageRegistryType = params['ImageRegistryType']
          @Command = params['Command']
          @Args = params['Args']
          unless params['Env'].nil?
            @Env = []
            params['Env'].each do |i|
              envvar_tmp = EnvVar.new
              envvar_tmp.deserialize(i)
              @Env << envvar_tmp
            end
          end
          unless params['Ports'].nil?
            @Ports = []
            params['Ports'].each do |i|
              portconfiguration_tmp = PortConfiguration.new
              portconfiguration_tmp.deserialize(i)
              @Ports << portconfiguration_tmp
            end
          end
          unless params['Resources'].nil?
            @Resources = ResourceConfiguration.new
            @Resources.deserialize(params['Resources'])
          end
          unless params['Probe'].nil?
            @Probe = ProbeConfiguration.new
            @Probe.deserialize(params['Probe'])
          end
          unless params['DNSConfig'].nil?
            @DNSConfig = DNSConfig.new
            @DNSConfig.deserialize(params['DNSConfig'])
          end
          unless params['SecurityContext'].nil?
            @SecurityContext = SecurityContext.new
            @SecurityContext.deserialize(params['SecurityContext'])
          end
          unless params['LivenessProbe'].nil?
            @LivenessProbe = LivenessProbeConfiguration.new
            @LivenessProbe.deserialize(params['LivenessProbe'])
          end
          @RestartPolicy = params['RestartPolicy']
          unless params['RestartConfig'].nil?
            @RestartConfig = RestartConfiguration.new
            @RestartConfig.deserialize(params['RestartConfig'])
          end
        end
      end

      # 沙箱自定义配置详细信息
      class CustomConfigurationDetail < TencentCloud::Common::AbstractModel
        # @param Image: <p>镜像地址</p>
        # @type Image: String
        # @param ImageRegistryType: <p>镜像仓库类型：<code>enterprise</code>、<code>personal</code>、<code>custom</code>。</p><p>枚举值：</p><ul><li>enterprise： TCR 企业容器镜像服务</li><li>personal： CCR 个人容器镜像服务</li></ul>
        # @type ImageRegistryType: String
        # @param ImageDigest: <p>镜像 Digest</p>
        # @type ImageDigest: String
        # @param Command: <p>启动命令</p>
        # @type Command: Array
        # @param Args: <p>启动参数</p>
        # @type Args: Array
        # @param Env: <p>环境变量</p>
        # @type Env: Array
        # @param Ports: <p>端口配置</p>
        # @type Ports: Array
        # @param Resources: <p>资源配置</p>
        # @type Resources: :class:`Tencentcloud::Ags.v20250920.models.ResourceConfiguration`
        # @param Probe: <p>探针配置</p>
        # @type Probe: :class:`Tencentcloud::Ags.v20250920.models.ProbeConfiguration`
        # @param DNSConfig: <p>沙箱 DNS 配置</p>
        # @type DNSConfig: :class:`Tencentcloud::Ags.v20250920.models.DNSConfig`
        # @param SecurityContext: <p>沙箱安全上下文</p>
        # @type SecurityContext: :class:`Tencentcloud::Ags.v20250920.models.SecurityContext`
        # @param LivenessProbe: <p>已保存的业务容器 HTTP 存活探针配置</p><p>未声明时省略此字段。重启策略为 Never 时，返回配置不代表正在执行存活探测。</p>
        # @type LivenessProbe: :class:`Tencentcloud::Ags.v20250920.models.LivenessProbeConfiguration`
        # @param RestartPolicy: <p>已保存的业务容器重启策略</p><p>枚举值：</p><ul><li>Always： 存活探测连续失败达到阈值时，按重启配置自动重启业务容器。</li><li>Never： 不自动重启业务容器。当前仅保存存活探针配置，不执行业务存活探测。</li></ul><p>未声明策略时可省略此字段。</p>
        # @type RestartPolicy: String
        # @param RestartConfig: <p>已保存的业务容器自动重启配置</p><p>未指定的子字段不返回。MaxRestarts 为 0 表示重启次数不限。</p>
        # @type RestartConfig: :class:`Tencentcloud::Ags.v20250920.models.RestartConfiguration`

        attr_accessor :Image, :ImageRegistryType, :ImageDigest, :Command, :Args, :Env, :Ports, :Resources, :Probe, :DNSConfig, :SecurityContext, :LivenessProbe, :RestartPolicy, :RestartConfig

        def initialize(image=nil, imageregistrytype=nil, imagedigest=nil, command=nil, args=nil, env=nil, ports=nil, resources=nil, probe=nil, dnsconfig=nil, securitycontext=nil, livenessprobe=nil, restartpolicy=nil, restartconfig=nil)
          @Image = image
          @ImageRegistryType = imageregistrytype
          @ImageDigest = imagedigest
          @Command = command
          @Args = args
          @Env = env
          @Ports = ports
          @Resources = resources
          @Probe = probe
          @DNSConfig = dnsconfig
          @SecurityContext = securitycontext
          @LivenessProbe = livenessprobe
          @RestartPolicy = restartpolicy
          @RestartConfig = restartconfig
        end

        def deserialize(params)
          @Image = params['Image']
          @ImageRegistryType = params['ImageRegistryType']
          @ImageDigest = params['ImageDigest']
          @Command = params['Command']
          @Args = params['Args']
          unless params['Env'].nil?
            @Env = []
            params['Env'].each do |i|
              envvar_tmp = EnvVar.new
              envvar_tmp.deserialize(i)
              @Env << envvar_tmp
            end
          end
          unless params['Ports'].nil?
            @Ports = []
            params['Ports'].each do |i|
              portconfiguration_tmp = PortConfiguration.new
              portconfiguration_tmp.deserialize(i)
              @Ports << portconfiguration_tmp
            end
          end
          unless params['Resources'].nil?
            @Resources = ResourceConfiguration.new
            @Resources.deserialize(params['Resources'])
          end
          unless params['Probe'].nil?
            @Probe = ProbeConfiguration.new
            @Probe.deserialize(params['Probe'])
          end
          unless params['DNSConfig'].nil?
            @DNSConfig = DNSConfig.new
            @DNSConfig.deserialize(params['DNSConfig'])
          end
          unless params['SecurityContext'].nil?
            @SecurityContext = SecurityContext.new
            @SecurityContext.deserialize(params['SecurityContext'])
          end
          unless params['LivenessProbe'].nil?
            @LivenessProbe = LivenessProbeConfiguration.new
            @LivenessProbe.deserialize(params['LivenessProbe'])
          end
          @RestartPolicy = params['RestartPolicy']
          unless params['RestartConfig'].nil?
            @RestartConfig = RestartConfiguration.new
            @RestartConfig.deserialize(params['RestartConfig'])
          end
        end
      end

      # 沙箱自定义 dns 配置
      class DNSConfig < TencentCloud::Common::AbstractModel
        # @param Servers: <p>DNS 服务器地址</p><p>参数格式：需要有效 IP 地址</p><p>默认值：10.0.0.1</p>
        # @type Servers: Array
        # @param Searches: <p>搜索域(对应 resolv.conf 的 search 指令)</p>
        # @type Searches: Array
        # @param Options: <p>配置项(对应  resolv.conf 选项)</p>
        # @type Options: Array

        attr_accessor :Servers, :Searches, :Options

        def initialize(servers=nil, searches=nil, options=nil)
          @Servers = servers
          @Searches = searches
          @Options = options
        end

        def deserialize(params)
          @Servers = params['Servers']
          @Searches = params['Searches']
          @Options = params['Options']
        end
      end

      # DeleteAPIKey请求参数结构体
      class DeleteAPIKeyRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: 需要删除的API密钥ID
        # @type KeyId: String

        attr_accessor :KeyId

        def initialize(keyid=nil)
          @KeyId = keyid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
        end
      end

      # DeleteAPIKey返回参数结构体
      class DeleteAPIKeyResponse < TencentCloud::Common::AbstractModel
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

      # DeleteDeployment请求参数结构体
      class DeleteDeploymentRequest < TencentCloud::Common::AbstractModel
        # @param DeploymentId: <p>待删除的 Deployment ID。</p>
        # @type DeploymentId: String

        attr_accessor :DeploymentId

        def initialize(deploymentid=nil)
          @DeploymentId = deploymentid
        end

        def deserialize(params)
          @DeploymentId = params['DeploymentId']
        end
      end

      # DeleteDeployment返回参数结构体
      class DeleteDeploymentResponse < TencentCloud::Common::AbstractModel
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

      # DeleteGPUResourceGroup请求参数结构体
      class DeleteGPUResourceGroupRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGroupId: 待删除的 GPU 资源组 ID，必填、非空，最多 64 字节。资源组必须属于当前租户，且已清空有效 GPU 实例、占用绑定和关联沙箱工具。
        # @type ResourceGroupId: String

        attr_accessor :ResourceGroupId

        def initialize(resourcegroupid=nil)
          @ResourceGroupId = resourcegroupid
        end

        def deserialize(params)
          @ResourceGroupId = params['ResourceGroupId']
        end
      end

      # DeleteGPUResourceGroup返回参数结构体
      class DeleteGPUResourceGroupResponse < TencentCloud::Common::AbstractModel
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

      # DeletePreCacheImageCleanupPolicy请求参数结构体
      class DeletePreCacheImageCleanupPolicyRequest < TencentCloud::Common::AbstractModel
        # @param CleanupPolicyId: <p>清理策略ID</p>
        # @type CleanupPolicyId: String

        attr_accessor :CleanupPolicyId

        def initialize(cleanuppolicyid=nil)
          @CleanupPolicyId = cleanuppolicyid
        end

        def deserialize(params)
          @CleanupPolicyId = params['CleanupPolicyId']
        end
      end

      # DeletePreCacheImageCleanupPolicy返回参数结构体
      class DeletePreCacheImageCleanupPolicyResponse < TencentCloud::Common::AbstractModel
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

      # DeletePreCacheImage请求参数结构体
      class DeletePreCacheImageRequest < TencentCloud::Common::AbstractModel
        # @param Image: <p>镜像地址</p>
        # @type Image: String
        # @param ImageDigest: <p>镜像摘要。按镜像参数定位时，请使用创建预热任务返回的 ImageDigest。</p>
        # @type ImageDigest: String
        # @param ImageRegistryType: <p>镜像仓库类型：<code>enterprise</code>、<code>personal</code>、<code>custom</code> 。</p><p>枚举值：</p><ul><li>enterprise： tcr 企业容器镜像服务</li><li>personal： ccr 个人容器镜像服务</li></ul>
        # @type ImageRegistryType: String
        # @param PreCacheImageId: <p>预热资源 ID。普通镜像以 pcimg- 开头，镜像卷以 pcvol- 开头。</p><p>按 ID 卸载镜像卷须同时指定 PreCacheType 为 image_volume。也可改用 Image、ImageDigest 和 ImageRegistryType 三个参数定位，两种方式互斥。</p>
        # @type PreCacheImageId: String
        # @param PreCacheType: <p>预热资源类型</p><p>枚举值：</p><ul><li>image： 普通镜像</li><li>image_volume： 镜像卷</li></ul><p>默认值：image</p><p>卸载镜像卷时请指定 image_volume。仅卸载当前账号的预热记录，保留底层镜像卷，资源被引用时不能卸载。</p>
        # @type PreCacheType: String

        attr_accessor :Image, :ImageDigest, :ImageRegistryType, :PreCacheImageId, :PreCacheType

        def initialize(image=nil, imagedigest=nil, imageregistrytype=nil, precacheimageid=nil, precachetype=nil)
          @Image = image
          @ImageDigest = imagedigest
          @ImageRegistryType = imageregistrytype
          @PreCacheImageId = precacheimageid
          @PreCacheType = precachetype
        end

        def deserialize(params)
          @Image = params['Image']
          @ImageDigest = params['ImageDigest']
          @ImageRegistryType = params['ImageRegistryType']
          @PreCacheImageId = params['PreCacheImageId']
          @PreCacheType = params['PreCacheType']
        end
      end

      # DeletePreCacheImage返回参数结构体
      class DeletePreCacheImageResponse < TencentCloud::Common::AbstractModel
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

      # DeleteRegistryRecord请求参数结构体
      class DeleteRegistryRecordRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>父 Registry ID。</p>
        # @type RegistryId: String
        # @param RecordId: <p>Record ID。</p>
        # @type RecordId: String
        # @param VersionId: <p>可选。传入时只删除 Record 下指定 Version（软删除）；省略时删除整个 Record。显式传入空字符串或 null 返回 InvalidParameter.VersionId，不得回退为删除整个 Record。</p>
        # @type VersionId: String
        # @param Reason: <p>删除原因，最大 1024 字符。删除单个 Version 时必填；删除整个 Record 时可选。</p>
        # @type Reason: String

        attr_accessor :RegistryId, :RecordId, :VersionId, :Reason

        def initialize(registryid=nil, recordid=nil, versionid=nil, reason=nil)
          @RegistryId = registryid
          @RecordId = recordid
          @VersionId = versionid
          @Reason = reason
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          @RecordId = params['RecordId']
          @VersionId = params['VersionId']
          @Reason = params['Reason']
        end
      end

      # DeleteRegistryRecord返回参数结构体
      class DeleteRegistryRecordResponse < TencentCloud::Common::AbstractModel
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

      # DeleteRegistry请求参数结构体
      class DeleteRegistryRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>Registry ID。</p>
        # @type RegistryId: String

        attr_accessor :RegistryId

        def initialize(registryid=nil)
          @RegistryId = registryid
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
        end
      end

      # DeleteRegistry返回参数结构体
      class DeleteRegistryResponse < TencentCloud::Common::AbstractModel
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

      # DeleteSandboxSnapshot请求参数结构体
      class DeleteSandboxSnapshotRequest < TencentCloud::Common::AbstractModel
        # @param SnapshotId: <p>待删除的沙箱快照 ID</p>
        # @type SnapshotId: String

        attr_accessor :SnapshotId

        def initialize(snapshotid=nil)
          @SnapshotId = snapshotid
        end

        def deserialize(params)
          @SnapshotId = params['SnapshotId']
        end
      end

      # DeleteSandboxSnapshot返回参数结构体
      class DeleteSandboxSnapshotResponse < TencentCloud::Common::AbstractModel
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

      # DeleteSandboxTool请求参数结构体
      class DeleteSandboxToolRequest < TencentCloud::Common::AbstractModel
        # @param ToolId: 沙箱工具ID
        # @type ToolId: String

        attr_accessor :ToolId

        def initialize(toolid=nil)
          @ToolId = toolid
        end

        def deserialize(params)
          @ToolId = params['ToolId']
        end
      end

      # DeleteSandboxTool返回参数结构体
      class DeleteSandboxToolResponse < TencentCloud::Common::AbstractModel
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

      # DeleteSession请求参数结构体
      class DeleteSessionRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>会话所属空间 ID。</p>
        # @type SpaceId: String
        # @param UserId: <p>用户 ID。可通过调用方业务系统接口获取。</p>
        # @type UserId: String
        # @param SessionId: <p>会话 ID。可通过 CreateSession 或 DescribeSessions 接口获取。</p>
        # @type SessionId: String
        # @param AgentId: <p>Agent ID。可选。</p>
        # @type AgentId: String

        attr_accessor :SpaceId, :UserId, :SessionId, :AgentId
        extend Gem::Deprecate
        deprecate :AgentId, :none, 2026, 12
        deprecate :AgentId=, :none, 2026, 12

        def initialize(spaceid=nil, userid=nil, sessionid=nil, agentid=nil)
          @SpaceId = spaceid
          @UserId = userid
          @SessionId = sessionid
          @AgentId = agentid
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @UserId = params['UserId']
          @SessionId = params['SessionId']
          @AgentId = params['AgentId']
        end
      end

      # DeleteSession返回参数结构体
      class DeleteSessionResponse < TencentCloud::Common::AbstractModel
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

      # DeleteSessionSpace请求参数结构体
      class DeleteSessionSpaceRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>需要删除的会话空间唯一标识。</p>
        # @type SpaceId: String

        attr_accessor :SpaceId

        def initialize(spaceid=nil)
          @SpaceId = spaceid
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
        end
      end

      # DeleteSessionSpace返回参数结构体
      class DeleteSessionSpaceResponse < TencentCloud::Common::AbstractModel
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

      # DeleteVolume请求参数结构体
      class DeleteVolumeRequest < TencentCloud::Common::AbstractModel
        # @param VolumeId: <p>稳定 Volume ID，格式 vol-xxxxxxxx</p>
        # @type VolumeId: String
        # @param VolumeName: <p>volume 名称</p><p> 和 VolumeId 二选一</p>
        # @type VolumeName: String

        attr_accessor :VolumeId, :VolumeName

        def initialize(volumeid=nil, volumename=nil)
          @VolumeId = volumeid
          @VolumeName = volumename
        end

        def deserialize(params)
          @VolumeId = params['VolumeId']
          @VolumeName = params['VolumeName']
        end
      end

      # DeleteVolume返回参数结构体
      class DeleteVolumeResponse < TencentCloud::Common::AbstractModel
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

      # DeleteVolumeTemplate请求参数结构体
      class DeleteVolumeTemplateRequest < TencentCloud::Common::AbstractModel
        # @param VolumeTemplateId: <p>稳定 VolumeTemplate ID，格式 volt-xxxxxxxx</p>
        # @type VolumeTemplateId: String
        # @param VolumeTemplateName: <p>Template 名称 </p><p>和 VolumeTemplateId 二选一</p>
        # @type VolumeTemplateName: String

        attr_accessor :VolumeTemplateId, :VolumeTemplateName

        def initialize(volumetemplateid=nil, volumetemplatename=nil)
          @VolumeTemplateId = volumetemplateid
          @VolumeTemplateName = volumetemplatename
        end

        def deserialize(params)
          @VolumeTemplateId = params['VolumeTemplateId']
          @VolumeTemplateName = params['VolumeTemplateName']
        end
      end

      # DeleteVolumeTemplate返回参数结构体
      class DeleteVolumeTemplateResponse < TencentCloud::Common::AbstractModel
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

      # Deployment 稳定访问入口定义
      class Deployment < TencentCloud::Common::AbstractModel
        # @param DeploymentId: <p>Deployment 稳定 ID，格式为 dpl- 加 8 位小写 base36 字符。</p>
        # @type DeploymentId: String
        # @param DeploymentName: <p>唯一且创建后不可修改的名称，必须符合 DNS-1123 命名规范。</p>
        # @type DeploymentName: String
        # @param ToolId: <p>用于关联 Sandbox Tool 的标识，格式为 sdt- 加 8 位小写 base36 字符。</p>
        # @type ToolId: String
        # @param ScalingConfiguration: <p>完整的活跃容量配置。</p>
        # @type ScalingConfiguration: :class:`Tencentcloud::Ags.v20250920.models.ScalingConfiguration`
        # @param LifecycleConfiguration: <p>完整的空闲生命周期配置。</p>
        # @type LifecycleConfiguration: :class:`Tencentcloud::Ags.v20250920.models.LifecycleConfiguration`
        # @param AffinityConfiguration: <p>可选 Affinity 配置；未启用时省略。</p>
        # @type AffinityConfiguration: :class:`Tencentcloud::Ags.v20250920.models.AffinityConfiguration`
        # @param Status: <p>Deployment 控制面状态。</p><p>枚举值：</p><ul><li>ACTIVE：入口可用。</li><li>DELETING：入口已关闭并正在异步删除。</li><li>DELETE_FAILED：最近一次异步删除失败，可再次调用 DeleteDeployment。</li></ul>
        # @type Status: String
        # @param StatusReason: <p>DELETE_FAILED 状态下 1..1024 个 UTF-8 字节的安全失败摘要，格式为 {Code}[.{SubCode}]: {Message}；其他状态省略。</p>
        # @type StatusReason: String
        # @param CreatedTime: <p>创建时间，UTC、秒精度 RFC3339 格式。</p>
        # @type CreatedTime: String
        # @param UpdatedTime: <p>最近一次成功公共配置写入或 Deployment 状态迁移时间，UTC、秒精度 RFC3339 格式。</p>
        # @type UpdatedTime: String
        # @param Tags: <p>标签</p>
        # @type Tags: Array

        attr_accessor :DeploymentId, :DeploymentName, :ToolId, :ScalingConfiguration, :LifecycleConfiguration, :AffinityConfiguration, :Status, :StatusReason, :CreatedTime, :UpdatedTime, :Tags

        def initialize(deploymentid=nil, deploymentname=nil, toolid=nil, scalingconfiguration=nil, lifecycleconfiguration=nil, affinityconfiguration=nil, status=nil, statusreason=nil, createdtime=nil, updatedtime=nil, tags=nil)
          @DeploymentId = deploymentid
          @DeploymentName = deploymentname
          @ToolId = toolid
          @ScalingConfiguration = scalingconfiguration
          @LifecycleConfiguration = lifecycleconfiguration
          @AffinityConfiguration = affinityconfiguration
          @Status = status
          @StatusReason = statusreason
          @CreatedTime = createdtime
          @UpdatedTime = updatedtime
          @Tags = tags
        end

        def deserialize(params)
          @DeploymentId = params['DeploymentId']
          @DeploymentName = params['DeploymentName']
          @ToolId = params['ToolId']
          unless params['ScalingConfiguration'].nil?
            @ScalingConfiguration = ScalingConfiguration.new
            @ScalingConfiguration.deserialize(params['ScalingConfiguration'])
          end
          unless params['LifecycleConfiguration'].nil?
            @LifecycleConfiguration = LifecycleConfiguration.new
            @LifecycleConfiguration.deserialize(params['LifecycleConfiguration'])
          end
          unless params['AffinityConfiguration'].nil?
            @AffinityConfiguration = AffinityConfiguration.new
            @AffinityConfiguration.deserialize(params['AffinityConfiguration'])
          end
          @Status = params['Status']
          @StatusReason = params['StatusReason']
          @CreatedTime = params['CreatedTime']
          @UpdatedTime = params['UpdatedTime']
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

      # DescribeAPIKeyList请求参数结构体
      class DescribeAPIKeyListRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeAPIKeyList返回参数结构体
      class DescribeAPIKeyListResponse < TencentCloud::Common::AbstractModel
        # @param APIKeySet: API密钥简略信息列表。
        # @type APIKeySet: Array
        # @param TotalCount: 列表中API密钥数量
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :APIKeySet, :TotalCount, :RequestId

        def initialize(apikeyset=nil, totalcount=nil, requestid=nil)
          @APIKeySet = apikeyset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['APIKeySet'].nil?
            @APIKeySet = []
            params['APIKeySet'].each do |i|
              apikeyinfo_tmp = APIKeyInfo.new
              apikeyinfo_tmp.deserialize(i)
              @APIKeySet << apikeyinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAsyncTask请求参数结构体
      class DescribeAsyncTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>异步任务 ID。查询变配结果时，传入 ResizeSandboxInstance 返回的 ResizeTaskId。未传入时须同时指定 TaskType 和 ResourceId。</p>
        # @type TaskId: String
        # @param TaskType: <p>异步任务类型。沙箱实例变配使用 SANDBOX_INSTANCE_RESIZE。按实例查询时须同时指定 ResourceId。</p>
        # @type TaskType: String
        # @param ResourceId: <p>任务关联的资源 ID。查询沙箱实例变配任务时填写实例 ID，并指定 TaskType。未指定 TaskId 时返回该实例最近一次变配任务。</p>
        # @type ResourceId: String

        attr_accessor :TaskId, :TaskType, :ResourceId

        def initialize(taskid=nil, tasktype=nil, resourceid=nil)
          @TaskId = taskid
          @TaskType = tasktype
          @ResourceId = resourceid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskType = params['TaskType']
          @ResourceId = params['ResourceId']
        end
      end

      # DescribeAsyncTask返回参数结构体
      class DescribeAsyncTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskStatus: <p>任务状态。NOT_FOUND 表示未找到匹配任务，PROCESSING 表示处理中，SUCCEEDED 表示成功，FAILED 表示失败。失败时可查看 AsyncTask.Error。</p>
        # @type TaskStatus: String
        # @param AsyncTask: <p>匹配的异步任务信息。TaskStatus 为 NOT_FOUND 时不返回此字段。</p>
        # @type AsyncTask: :class:`Tencentcloud::Ags.v20250920.models.AsyncTask`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskStatus, :AsyncTask, :RequestId

        def initialize(taskstatus=nil, asynctask=nil, requestid=nil)
          @TaskStatus = taskstatus
          @AsyncTask = asynctask
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskStatus = params['TaskStatus']
          unless params['AsyncTask'].nil?
            @AsyncTask = AsyncTask.new
            @AsyncTask.deserialize(params['AsyncTask'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeploymentList请求参数结构体
      class DescribeDeploymentListRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>分页偏移量，默认 0，必须大于等于 0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页返回数量，默认 20，范围 1..200。</p>
        # @type Limit: Integer
        # @param Filters: <p>查询过滤条件。</p><p>Filter.Name 枚举值：</p><ul><li>deployment-id：按 DeploymentId 精确匹配</li><li>deployment-name：按 DeploymentName 精确匹配</li><li>deployment-name-like：按 DeploymentName 进行普通文本包含匹配，%、_ 等字符没有通配语义</li><li>tool-id：按 ToolId 精确匹配</li><li>status：按 Deployment 状态精确匹配，支持 ACTIVE、DELETING、DELETE_FAILED</li></ul><p>所有匹配均区分大小写。不同 Filter 之间为 AND，同一 Filter 的 Values 之间为 OR。</p>
        # @type Filters: Array

        attr_accessor :Offset, :Limit, :Filters

        def initialize(offset=nil, limit=nil, filters=nil)
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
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

      # DescribeDeploymentList返回参数结构体
      class DescribeDeploymentListResponse < TencentCloud::Common::AbstractModel
        # @param DeploymentSet: <p>当前页完整 Deployment；无匹配时为空数组。</p>
        # @type DeploymentSet: Array
        # @param TotalCount: <p>应用 Filters 后、分页前的结果总数。</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DeploymentSet, :TotalCount, :RequestId

        def initialize(deploymentset=nil, totalcount=nil, requestid=nil)
          @DeploymentSet = deploymentset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DeploymentSet'].nil?
            @DeploymentSet = []
            params['DeploymentSet'].each do |i|
              deployment_tmp = Deployment.new
              deployment_tmp.deserialize(i)
              @DeploymentSet << deployment_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeployment请求参数结构体
      class DescribeDeploymentRequest < TencentCloud::Common::AbstractModel
        # @param DeploymentId: <p>待查询的 Deployment ID。</p>
        # @type DeploymentId: String

        attr_accessor :DeploymentId

        def initialize(deploymentid=nil)
          @DeploymentId = deploymentid
        end

        def deserialize(params)
          @DeploymentId = params['DeploymentId']
        end
      end

      # DescribeDeployment返回参数结构体
      class DescribeDeploymentResponse < TencentCloud::Common::AbstractModel
        # @param Deployment: <p>完整 Deployment。</p>
        # @type Deployment: :class:`Tencentcloud::Ags.v20250920.models.Deployment`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Deployment, :RequestId

        def initialize(deployment=nil, requestid=nil)
          @Deployment = deployment
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Deployment'].nil?
            @Deployment = Deployment.new
            @Deployment.deserialize(params['Deployment'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeEventCenterEvents请求参数结构体
      class DescribeEventCenterEventsRequest < TencentCloud::Common::AbstractModel
        # @param Filters: <p>事件筛选条件，用于按事件来源、对象、类型、级别及工具等信息查询事件。</p><p>入参限制：最多支持 12 个筛选条件，同名筛选条件不可重复；每个条件支持 1～20 个值，每个值非空且不超过 256 字节。</p><p>支持的筛选字段：Source、ObjectType、ObjectId、EventType、EventLevel、Reason、EventId、ToolId、ToolType、Message。</p>
        # @type Filters: Array
        # @param StartTime: <p>查询开始时间，包含该时间点。</p><p>参数格式：RFC3339 格式，例如 2026-10-23T13:28:00Z。</p><p>入参限制：必须早于 EndTime，且不能早于当前时间前 7 天。</p><p>默认值：不传时默认为 EndTime 前 1 小时。</p>
        # @type StartTime: String
        # @param EndTime: <p>查询结束时间，不包含该时间点。</p><p>参数格式：RFC3339 格式，例如 2026-10-23T14:28:00Z。</p><p>入参限制：必须晚于 StartTime，不应晚于当前时间。</p><p>默认值：不传时默认为当前时间。</p><p>查询范围为 [StartTime, EndTime)。</p>
        # @type EndTime: String
        # @param Offset: <p>分页偏移量。</p><p>取值范围：[0, 10000]</p><p>默认值：0</p><p>Raw 模式按去重后的事件分页，Aggregate 模式按聚合结果分页。</p>
        # @type Offset: Integer
        # @param Limit: <p>单次返回的最大结果条数。</p><p>取值范围：[1, 100]</p><p>默认值：10</p>
        # @type Limit: Integer
        # @param Order: <p>事件结果的时间排序方向。</p><p>枚举值：</p><ul><li>Asc： 按时间升序排列，较早的事件在前。</li><li>Desc： 按时间降序排列，较新的事件在前。默认值。</li></ul><p>默认值：Desc</p><p>Raw 模式按事件发生时间排序；Aggregate 模式按聚合结果最近发生时间排序。</p>
        # @type Order: String
        # @param Mode: <p>事件查询模式。</p><p>枚举值：</p><ul><li>Raw： 明细模式，返回去重后的事件明细。默认值。</li><li>Aggregate： 聚合模式，返回聚合结果及事件数量、首次和最近发生时间；生命周期事件仍逐条展示。</li></ul><p>默认值：Raw</p><p>Raw 返回去重后的事件明细；Aggregate 返回聚合结果。</p>
        # @type Mode: String

        attr_accessor :Filters, :StartTime, :EndTime, :Offset, :Limit, :Order, :Mode

        def initialize(filters=nil, starttime=nil, endtime=nil, offset=nil, limit=nil, order=nil, mode=nil)
          @Filters = filters
          @StartTime = starttime
          @EndTime = endtime
          @Offset = offset
          @Limit = limit
          @Order = order
          @Mode = mode
        end

        def deserialize(params)
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Order = params['Order']
          @Mode = params['Mode']
        end
      end

      # DescribeEventCenterEvents返回参数结构体
      class DescribeEventCenterEventsResponse < TencentCloud::Common::AbstractModel
        # @param Events: <p>本次查询返回的事件明细或聚合结果列表。无匹配结果时返回空数组。</p>
        # @type Events: Array
        # @param TotalCount: <p>符合查询条件的结果总数，不受 Offset 和 Limit 影响。Raw 模式为去重后的事件总数，Aggregate 模式为聚合结果总数。</p>
        # @type TotalCount: Integer
        # @param StartTime: <p>本次查询实际使用的开始时间，RFC3339 格式，包含该时间点。</p>
        # @type StartTime: String
        # @param EndTime: <p>本次查询实际使用的结束时间，RFC3339 格式，不包含该时间点。</p>
        # @type EndTime: String
        # @param Mode: <p>本次查询实际使用的模式。</p><p>枚举值：</p><ul><li>Raw： 明细模式。</li><li>Aggregate： 聚合模式。</li></ul>
        # @type Mode: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Events, :TotalCount, :StartTime, :EndTime, :Mode, :RequestId

        def initialize(events=nil, totalcount=nil, starttime=nil, endtime=nil, mode=nil, requestid=nil)
          @Events = events
          @TotalCount = totalcount
          @StartTime = starttime
          @EndTime = endtime
          @Mode = mode
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Events'].nil?
            @Events = []
            params['Events'].each do |i|
              eventitem_tmp = EventItem.new
              eventitem_tmp.deserialize(i)
              @Events << eventitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Mode = params['Mode']
          @RequestId = params['RequestId']
        end
      end

      # DescribeEvents请求参数结构体
      class DescribeEventsRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>会话所属空间 ID。</p>
        # @type SpaceId: String
        # @param UserId: <p>用户 ID。可通过调用方业务系统接口获取。</p>
        # @type UserId: String
        # @param SessionId: <p>会话 ID。可通过 CreateSession 或 DescribeSessions 接口获取。</p>
        # @type SessionId: String
        # @param AgentId: <p>Agent ID。可选。</p>
        # @type AgentId: String
        # @param Author: <p>事件作者。取值示例：user、assistant、tool。</p>
        # @type Author: String
        # @param AfterTimestamp: <p>起始时间，仅返回该时间之后的事件，使用 RFC3339 格式，最大长度 64 字符。</p>
        # @type AfterTimestamp: String
        # @param Offset: <p>分页偏移量，默认为 0。</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，默认为 50，最大值为 200。</p>
        # @type Limit: Integer

        attr_accessor :SpaceId, :UserId, :SessionId, :AgentId, :Author, :AfterTimestamp, :Offset, :Limit
        extend Gem::Deprecate
        deprecate :AgentId, :none, 2026, 12
        deprecate :AgentId=, :none, 2026, 12

        def initialize(spaceid=nil, userid=nil, sessionid=nil, agentid=nil, author=nil, aftertimestamp=nil, offset=nil, limit=nil)
          @SpaceId = spaceid
          @UserId = userid
          @SessionId = sessionid
          @AgentId = agentid
          @Author = author
          @AfterTimestamp = aftertimestamp
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @UserId = params['UserId']
          @SessionId = params['SessionId']
          @AgentId = params['AgentId']
          @Author = params['Author']
          @AfterTimestamp = params['AfterTimestamp']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeEvents返回参数结构体
      class DescribeEventsResponse < TencentCloud::Common::AbstractModel
        # @param Events: <p>事件列表。</p>
        # @type Events: Array
        # @param TotalCount: <p>符合条件的事件总数。</p>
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
              eventinfo_tmp = EventInfo.new
              eventinfo_tmp.deserialize(i)
              @Events << eventinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeGPUResourceGroups请求参数结构体
      class DescribeGPUResourceGroupsRequest < TencentCloud::Common::AbstractModel
        # @param Filters: 过滤条件，最多 10 项，Name 不可重复，每项 Values 为 1–10 个值。不同 Name 为 AND、同一 Values 为 OR。支持 resource-group-id（精确 ID）、resource-group-name（精确名称）、resource-group-name-like（普通文本子串，% 和 _ 不作为通配符）、gpu-type、gpu-num、cpu、memory。ID/GPUType 最多 64 字节，名称最多 128 字节；gpu-num 为正整数字符串，cpu/memory 为正数字符串，单位核/GiB。
        # @type Filters: Array
        # @param Offset: 分页偏移量，默认为 0，必须大于等于 0。
        # @type Offset: Integer
        # @param Limit: 每页条数，省略或传 0 时取 100；非零取值范围 1–500。
        # @type Limit: Integer

        attr_accessor :Filters, :Offset, :Limit

        def initialize(filters=nil, offset=nil, limit=nil)
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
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

      # DescribeGPUResourceGroups返回参数结构体
      class DescribeGPUResourceGroupsResponse < TencentCloud::Common::AbstractModel
        # @param ResourceGroups: 匹配的资源组列表；无匹配时为 []。
        # @type ResourceGroups: Array
        # @param TotalCount: 匹配的资源组总数，分页前计算。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResourceGroups, :TotalCount, :RequestId

        def initialize(resourcegroups=nil, totalcount=nil, requestid=nil)
          @ResourceGroups = resourcegroups
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResourceGroups'].nil?
            @ResourceGroups = []
            params['ResourceGroups'].each do |i|
              gpuresourcegroup_tmp = GPUResourceGroup.new
              gpuresourcegroup_tmp.deserialize(i)
              @ResourceGroups << gpuresourcegroup_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeGPUResourceSpecs请求参数结构体
      class DescribeGPUResourceSpecsRequest < TencentCloud::Common::AbstractModel
        # @param GPUType: <p>GPU 类型标识，例如 5090d；指定时必须同时提供 CPU、Memory、GPUNum。</p>
        # @type GPUType: String
        # @param CPU: <p>CPU 核数，必须为正数；与 GPUType、Memory、GPUNum 同时提供。</p>
        # @type CPU: Integer
        # @param Memory: <p>主机内存 GiB，必须为正数；与 GPUType、CPU、GPUNum 同时提供。</p>
        # @type Memory: Integer
        # @param GPUNum: <p>单台 GPU 卡数，必须为正整数；与 GPUType、CPU、Memory 同时提供。</p>
        # @type GPUNum: Integer
        # @param Offset: <p>分页偏移量，默认为 0，必须大于等于 0。</p>
        # @type Offset: Integer
        # @param Limit: <p>每页条数，省略或传 0 时取 100；非零取值范围 1–500。</p>
        # @type Limit: Integer

        attr_accessor :GPUType, :CPU, :Memory, :GPUNum, :Offset, :Limit

        def initialize(gputype=nil, cpu=nil, memory=nil, gpunum=nil, offset=nil, limit=nil)
          @GPUType = gputype
          @CPU = cpu
          @Memory = memory
          @GPUNum = gpunum
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @GPUType = params['GPUType']
          @CPU = params['CPU']
          @Memory = params['Memory']
          @GPUNum = params['GPUNum']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeGPUResourceSpecs返回参数结构体
      class DescribeGPUResourceSpecsResponse < TencentCloud::Common::AbstractModel
        # @param GPUResourceSpecSet: <p>可售规格与额度列表；无可售规格时为 []。</p>
        # @type GPUResourceSpecSet: Array
        # @param TotalCount: <p>筛选后、分页前的总数。</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :GPUResourceSpecSet, :TotalCount, :RequestId

        def initialize(gpuresourcespecset=nil, totalcount=nil, requestid=nil)
          @GPUResourceSpecSet = gpuresourcespecset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['GPUResourceSpecSet'].nil?
            @GPUResourceSpecSet = []
            params['GPUResourceSpecSet'].each do |i|
              gpuresourcespec_tmp = GPUResourceSpec.new
              gpuresourcespec_tmp.deserialize(i)
              @GPUResourceSpecSet << gpuresourcespec_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeGPUResources请求参数结构体
      class DescribeGPUResourcesRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGroupId: <p>按资源组 ID 过滤，可省略，最多 64 字节。</p>
        # @type ResourceGroupId: String
        # @param ResourceIds: <p>按GPU资源 ID 过滤，最多 500 个，每个为非空字符串且最多 64 字节；值之间为 OR，与其他条件为 AND。</p>
        # @type ResourceIds: Array
        # @param State: <p>按GPU状态过滤，可省略。大小写敏感：Delivering、Active、Isolated、Destroying。</p>
        # @type State: String
        # @param AllocationState: <p>按占用状态过滤，可省略。大小写敏感：Idle、Allocating、InUse、Returning、Unavailable。</p>
        # @type AllocationState: String
        # @param Offset: <p>分页偏移量，默认为 0，必须大于等于 0。</p>
        # @type Offset: Integer
        # @param Limit: <p>每页条数，省略或传 0 时取 100；非零取值范围 1–500。</p>
        # @type Limit: Integer

        attr_accessor :ResourceGroupId, :ResourceIds, :State, :AllocationState, :Offset, :Limit

        def initialize(resourcegroupid=nil, resourceids=nil, state=nil, allocationstate=nil, offset=nil, limit=nil)
          @ResourceGroupId = resourcegroupid
          @ResourceIds = resourceids
          @State = state
          @AllocationState = allocationstate
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @ResourceGroupId = params['ResourceGroupId']
          @ResourceIds = params['ResourceIds']
          @State = params['State']
          @AllocationState = params['AllocationState']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeGPUResources返回参数结构体
      class DescribeGPUResourcesResponse < TencentCloud::Common::AbstractModel
        # @param Resources: <p>GPU 资源列表；每台一条，无匹配时为 []。</p>
        # @type Resources: Array
        # @param TotalCount: <p>筛选后、分页前的总数。</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Resources, :TotalCount, :RequestId

        def initialize(resources=nil, totalcount=nil, requestid=nil)
          @Resources = resources
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Resources'].nil?
            @Resources = []
            params['Resources'].each do |i|
              gpuresource_tmp = GPUResource.new
              gpuresource_tmp.deserialize(i)
              @Resources << gpuresource_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribePreCacheImageCleanupPolicyList请求参数结构体
      class DescribePreCacheImageCleanupPolicyListRequest < TencentCloud::Common::AbstractModel
        # @param CleanupPolicyIds: <p>策略 ID 列表</p><p>入参限制：最多 100 个，每个 1～64 字符；指定时 Offset、Limit、Filters 不生效，不存在或已删除的 ID 被忽略</p>
        # @type CleanupPolicyIds: Array
        # @param Filters: <p>过滤器</p><p>入参限制：Filter={Name:String,Values:String[]}；最多 10 个 Filter，每个 Filter 的 Name 和 Values 必填，Values 最多 10 个、每个最多 255 字符</p>
        # @type Filters: Array
        # @param Offset: <p>偏移值</p><p>默认值：0</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量限制</p><p>取值范围：[1, 100]</p><p>默认值：20</p>
        # @type Limit: Integer

        attr_accessor :CleanupPolicyIds, :Filters, :Offset, :Limit

        def initialize(cleanuppolicyids=nil, filters=nil, offset=nil, limit=nil)
          @CleanupPolicyIds = cleanuppolicyids
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @CleanupPolicyIds = params['CleanupPolicyIds']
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

      # DescribePreCacheImageCleanupPolicyList返回参数结构体
      class DescribePreCacheImageCleanupPolicyListResponse < TencentCloud::Common::AbstractModel
        # @param CleanupPolicySet: <p>清理策略集合</p>
        # @type CleanupPolicySet: Array
        # @param TotalCount: <p>返回策略数</p><p>单位：个</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CleanupPolicySet, :TotalCount, :RequestId

        def initialize(cleanuppolicyset=nil, totalcount=nil, requestid=nil)
          @CleanupPolicySet = cleanuppolicyset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CleanupPolicySet'].nil?
            @CleanupPolicySet = []
            params['CleanupPolicySet'].each do |i|
              precacheimagecleanuppolicy_tmp = PreCacheImageCleanupPolicy.new
              precacheimagecleanuppolicy_tmp.deserialize(i)
              @CleanupPolicySet << precacheimagecleanuppolicy_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribePreCacheImageList请求参数结构体
      class DescribePreCacheImageListRequest < TencentCloud::Common::AbstractModel
        # @param Filters: <p>查询过滤条件。支持 pre-cache-image-id、image、image-digest、image-registry-type、status 和 source-type。</p><p>入参限制：最多传入 10 项。仅普通镜像支持 pre-cache-image-repository-id，镜像卷不支持该条件。</p><p>不同条件之间为“且”，同一条件的多个取值之间为“或”。image 按前缀匹配，不传 status 时返回所有状态。</p>
        # @type Filters: Array
        # @param MaxResults: <p>返回数据列数</p><p>取值范围：[1, 100]</p><p>默认值：20</p>
        # @type MaxResults: Integer
        # @param NextToken: <p>NextToken是每个页面唯一的分页令牌。使用返回的令牌再次调用以检索下一页。需要保持所有其他参数不变。</p>
        # @type NextToken: String
        # @param NeedTotalCount: <p>默认 false；仅控制是否返回精确总数</p>
        # @type NeedTotalCount: Boolean
        # @param Limit: <p>返回数量</p><p>取值范围：[1, 100]</p><p>默认值：20</p>
        # @type Limit: Integer
        # @param Offset: <p>普通分页的起始偏移量</p><p>默认值：0</p><p>取值为非负整数，查询镜像卷时最大为 20000。与 Limit 配合使用，不能与 MaxResults 或 NextToken 同时使用。</p>
        # @type Offset: Integer
        # @param PreCacheType: <p>预热资源类型</p><p>枚举值：</p><ul><li>image： 普通镜像</li><li>image_volume： 镜像卷</li></ul><p>默认值：image</p><p>查询镜像卷时请指定 image_volume。一次仅查询一种资源。</p>
        # @type PreCacheType: String

        attr_accessor :Filters, :MaxResults, :NextToken, :NeedTotalCount, :Limit, :Offset, :PreCacheType

        def initialize(filters=nil, maxresults=nil, nexttoken=nil, needtotalcount=nil, limit=nil, offset=nil, precachetype=nil)
          @Filters = filters
          @MaxResults = maxresults
          @NextToken = nexttoken
          @NeedTotalCount = needtotalcount
          @Limit = limit
          @Offset = offset
          @PreCacheType = precachetype
        end

        def deserialize(params)
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @MaxResults = params['MaxResults']
          @NextToken = params['NextToken']
          @NeedTotalCount = params['NeedTotalCount']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @PreCacheType = params['PreCacheType']
        end
      end

      # DescribePreCacheImageList返回参数结构体
      class DescribePreCacheImageListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>镜像预热总数</p>
        # @type TotalCount: Integer
        # @param PreCacheImageList: <p>镜像预热列表</p>
        # @type PreCacheImageList: Array
        # @param NextToken: <p>如果NextToken返回非空字符串 ，表示还有更多可用结果。 NextToken是每个页面唯一的分页令牌。使用返回的令牌再次调用以检索下一页。需要保持所有其他参数不变。</p>
        # @type NextToken: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :PreCacheImageList, :NextToken, :RequestId

        def initialize(totalcount=nil, precacheimagelist=nil, nexttoken=nil, requestid=nil)
          @TotalCount = totalcount
          @PreCacheImageList = precacheimagelist
          @NextToken = nexttoken
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['PreCacheImageList'].nil?
            @PreCacheImageList = []
            params['PreCacheImageList'].each do |i|
              precacheimage_tmp = PreCacheImage.new
              precacheimage_tmp.deserialize(i)
              @PreCacheImageList << precacheimage_tmp
            end
          end
          @NextToken = params['NextToken']
          @RequestId = params['RequestId']
        end
      end

      # DescribePreCacheImageTask请求参数结构体
      class DescribePreCacheImageTaskRequest < TencentCloud::Common::AbstractModel
        # @param Image: <p>镜像地址</p>
        # @type Image: String
        # @param ImageRegistryType: <p>镜像仓库类型：<code>enterprise</code>、<code>personal</code>、<code>custom</code> 。</p><p>枚举值：</p><ul><li>enterprise： tcr 企业容器镜像服务</li><li>personal： ccr 个人容器镜像服务</li></ul>
        # @type ImageRegistryType: String
        # @param ImageDigest: <p>镜像 Digest</p>
        # @type ImageDigest: String
        # @param PreCacheImageId: <p>预热资源 ID。普通镜像以 pcimg- 开头，镜像卷以 pcvol- 开头。</p><p>查询镜像卷时须指定 PreCacheType 为 image_volume。按 ID 查询时不可同时传入 Image、ImageDigest、ImageRegistryType、Scopes 或 ImageRegistryConfig。</p>
        # @type PreCacheImageId: String
        # @param PreCacheType: <p>镜像预热类型</p><p>枚举值：</p><ul><li>image： 镜像预热</li><li>image_volume： 镜像卷预热</li></ul><p>默认值：image</p>
        # @type PreCacheType: String

        attr_accessor :Image, :ImageRegistryType, :ImageDigest, :PreCacheImageId, :PreCacheType

        def initialize(image=nil, imageregistrytype=nil, imagedigest=nil, precacheimageid=nil, precachetype=nil)
          @Image = image
          @ImageRegistryType = imageregistrytype
          @ImageDigest = imagedigest
          @PreCacheImageId = precacheimageid
          @PreCacheType = precachetype
        end

        def deserialize(params)
          @Image = params['Image']
          @ImageRegistryType = params['ImageRegistryType']
          @ImageDigest = params['ImageDigest']
          @PreCacheImageId = params['PreCacheImageId']
          @PreCacheType = params['PreCacheType']
        end
      end

      # DescribePreCacheImageTask返回参数结构体
      class DescribePreCacheImageTaskResponse < TencentCloud::Common::AbstractModel
        # @param Image: <p>镜像地址</p>
        # @type Image: String
        # @param ImageDigest: <p>镜像 Digest</p>
        # @type ImageDigest: String
        # @param ImageRegistryType: <p>镜像仓库类型：<code>enterprise</code>、<code>personal</code>。</p>
        # @type ImageRegistryType: String
        # @param Status: <p>普通镜像或镜像卷的预热状态。</p><p>枚举值：</p><ul><li>Pending： 等待预热</li><li>Processing： 预热中</li><li>Success： 预热成功</li><li>Failed： 预热失败</li><li>Cancelled： 已取消</li><li>Deleted： 已删除或已卸载</li><li>Isolated： 已隔离，仅适用于普通镜像</li></ul>
        # @type Status: String
        # @param Message: <p>镜像预热状态描述</p>
        # @type Message: String
        # @param CreateTime: <p>镜像预热创建时间</p>
        # @type CreateTime: String
        # @param PreCacheImageId: <p>预热资源 ID。普通镜像以 pcimg- 开头，镜像卷以 pcvol- 开头。</p><p>命中已登记的预热资源时返回。仅按镜像参数查到尚未登记的结果时，不返回此字段。</p>
        # @type PreCacheImageId: String
        # @param SourceType: <p>镜像预热资源的来源类型，取值为 EXPLICIT、AUTO</p><p>枚举值：</p><ul><li>EXPLICIT： 手动创建</li><li>AUTO： 自动创建</li><li>TCR_AUTO： TCR自动预热</li></ul>
        # @type SourceType: String
        # @param CachedImageSizeBytes: <p>镜像预热存储大小</p><p>单位：Byte</p>
        # @type CachedImageSizeBytes: Integer
        # @param ReadyTime: <p>镜像预热完成时间</p>
        # @type ReadyTime: String
        # @param LastUsedTime: <p>该预热镜像最近一次被沙箱实例使用时间</p>
        # @type LastUsedTime: String
        # @param IdleTTL: <p>镜像预热闲置清理时间</p><p>枚举值：</p><ul><li>inherit： 继承账号配置的自动清理策略</li><li>0： 永不自动清理</li><li>正整数加 m/h/d： 空闲相应时间后自动清理</li></ul>
        # @type IdleTTL: String
        # @param ExpireTime: <p>预计过期清理时间</p>
        # @type ExpireTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Image, :ImageDigest, :ImageRegistryType, :Status, :Message, :CreateTime, :PreCacheImageId, :SourceType, :CachedImageSizeBytes, :ReadyTime, :LastUsedTime, :IdleTTL, :ExpireTime, :RequestId

        def initialize(image=nil, imagedigest=nil, imageregistrytype=nil, status=nil, message=nil, createtime=nil, precacheimageid=nil, sourcetype=nil, cachedimagesizebytes=nil, readytime=nil, lastusedtime=nil, idlettl=nil, expiretime=nil, requestid=nil)
          @Image = image
          @ImageDigest = imagedigest
          @ImageRegistryType = imageregistrytype
          @Status = status
          @Message = message
          @CreateTime = createtime
          @PreCacheImageId = precacheimageid
          @SourceType = sourcetype
          @CachedImageSizeBytes = cachedimagesizebytes
          @ReadyTime = readytime
          @LastUsedTime = lastusedtime
          @IdleTTL = idlettl
          @ExpireTime = expiretime
          @RequestId = requestid
        end

        def deserialize(params)
          @Image = params['Image']
          @ImageDigest = params['ImageDigest']
          @ImageRegistryType = params['ImageRegistryType']
          @Status = params['Status']
          @Message = params['Message']
          @CreateTime = params['CreateTime']
          @PreCacheImageId = params['PreCacheImageId']
          @SourceType = params['SourceType']
          @CachedImageSizeBytes = params['CachedImageSizeBytes']
          @ReadyTime = params['ReadyTime']
          @LastUsedTime = params['LastUsedTime']
          @IdleTTL = params['IdleTTL']
          @ExpireTime = params['ExpireTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeQuotaOverview请求参数结构体
      class DescribeQuotaOverviewRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>分页偏移量，从 0 开始，默认值为 0，必须大于等于 0。</p><p>单位：偏移量</p>
        # @type Offset: Integer
        # @param Limit: <p>每页返回的配额组数量</p><p>单位：个</p>
        # @type Limit: Integer
        # @param Filters: <p>配额组过滤条件</p>
        # @type Filters: Array

        attr_accessor :Offset, :Limit, :Filters

        def initialize(offset=nil, limit=nil, filters=nil)
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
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

      # DescribeQuotaOverview返回参数结构体
      class DescribeQuotaOverviewResponse < TencentCloud::Common::AbstractModel
        # @param AccountQuotaOverview: <p>主账号配额上限及全账号当前用量</p>
        # @type AccountQuotaOverview: :class:`Tencentcloud::Ags.v20250920.models.AccountQuotaOverview`
        # @param QuotaGroupSet: <p>当前分页下的配额组配额与用量列表。没有数据时返回空数组。</p>
        # @type QuotaGroupSet: Array
        # @param TotalCount: <p>满足过滤条件的配额组总数，不受当前分页大小影响。</p><p>单位：个</p>
        # @type TotalCount: Integer
        # @param DataTime: <p>本次查询完成时间，格式为 RFC3339</p>
        # @type DataTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AccountQuotaOverview, :QuotaGroupSet, :TotalCount, :DataTime, :RequestId

        def initialize(accountquotaoverview=nil, quotagroupset=nil, totalcount=nil, datatime=nil, requestid=nil)
          @AccountQuotaOverview = accountquotaoverview
          @QuotaGroupSet = quotagroupset
          @TotalCount = totalcount
          @DataTime = datatime
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AccountQuotaOverview'].nil?
            @AccountQuotaOverview = AccountQuotaOverview.new
            @AccountQuotaOverview.deserialize(params['AccountQuotaOverview'])
          end
          unless params['QuotaGroupSet'].nil?
            @QuotaGroupSet = []
            params['QuotaGroupSet'].each do |i|
              quotagroupoverview_tmp = QuotaGroupOverview.new
              quotagroupoverview_tmp.deserialize(i)
              @QuotaGroupSet << quotagroupoverview_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @DataTime = params['DataTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeRegistryAuditLogList请求参数结构体
      class DescribeRegistryAuditLogListRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>父 Registry ID。</p>
        # @type RegistryId: String
        # @param RecordId: <p>Record ID。</p>
        # @type RecordId: String
        # @param VersionId: <p>Version ID；仅过滤 Version 维度动作，可选。</p>
        # @type VersionId: String
        # @param ActionFilter: <p>Action 精确过滤（如 <code>record.version.create</code>），可选。</p>
        # @type ActionFilter: String
        # @param Actor: <p>发起者过滤（主账号 UIN 或子账号 UIN），可选。</p>
        # @type Actor: String
        # @param StartTime: <p>起始时间；ISO 8601，可选。</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间；ISO 8601，可选。</p>
        # @type EndTime: String
        # @param Offset: <p>分页起始偏移，默认 0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页条数，默认 20，最大 100。</p>
        # @type Limit: Integer

        attr_accessor :RegistryId, :RecordId, :VersionId, :ActionFilter, :Actor, :StartTime, :EndTime, :Offset, :Limit

        def initialize(registryid=nil, recordid=nil, versionid=nil, actionfilter=nil, actor=nil, starttime=nil, endtime=nil, offset=nil, limit=nil)
          @RegistryId = registryid
          @RecordId = recordid
          @VersionId = versionid
          @ActionFilter = actionfilter
          @Actor = actor
          @StartTime = starttime
          @EndTime = endtime
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          @RecordId = params['RecordId']
          @VersionId = params['VersionId']
          @ActionFilter = params['ActionFilter']
          @Actor = params['Actor']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeRegistryAuditLogList返回参数结构体
      class DescribeRegistryAuditLogListResponse < TencentCloud::Common::AbstractModel
        # @param AuditLogSet: <p>Record 维度的审计日志。</p>
        # @type AuditLogSet: Array
        # @param TotalCount: <p>符合条件的总数。</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AuditLogSet, :TotalCount, :RequestId

        def initialize(auditlogset=nil, totalcount=nil, requestid=nil)
          @AuditLogSet = auditlogset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AuditLogSet'].nil?
            @AuditLogSet = []
            params['AuditLogSet'].each do |i|
              cloudauditlog_tmp = CloudAuditLog.new
              cloudauditlog_tmp.deserialize(i)
              @AuditLogSet << cloudauditlog_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeRegistryList请求参数结构体
      class DescribeRegistryListRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>分页起始偏移，默认 0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页条数，默认 20，最大 100。</p>
        # @type Limit: Integer
        # @param Filters: <p>过滤条件。Name 支持：<code>name</code>/<code>search</code>（模糊）、<code>archived</code>/<code>status</code>（true/false/all）、<code>tag-key</code> 和 <code>tag:&lt;key&gt;</code>；最多 6 个标签过滤组，每个标签过滤组最多 10 个 Values，同 Key 多值为 OR，不同 Key 为 AND。</p>
        # @type Filters: Array

        attr_accessor :Offset, :Limit, :Filters

        def initialize(offset=nil, limit=nil, filters=nil)
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              cloudfilter_tmp = CloudFilter.new
              cloudfilter_tmp.deserialize(i)
              @Filters << cloudfilter_tmp
            end
          end
        end
      end

      # DescribeRegistryList返回参数结构体
      class DescribeRegistryListResponse < TencentCloud::Common::AbstractModel
        # @param RegistrySet: <p>Registry 对象数组。</p>
        # @type RegistrySet: Array
        # @param TotalCount: <p>符合条件的总数。</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RegistrySet, :TotalCount, :RequestId

        def initialize(registryset=nil, totalcount=nil, requestid=nil)
          @RegistrySet = registryset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RegistrySet'].nil?
            @RegistrySet = []
            params['RegistrySet'].each do |i|
              cloudregistry_tmp = CloudRegistry.new
              cloudregistry_tmp.deserialize(i)
              @RegistrySet << cloudregistry_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeRegistryRecordList请求参数结构体
      class DescribeRegistryRecordListRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>RegistryId 必填。大写常量 MARKETPLACE 表示服务端主 YAML marketplace.registry_ids 配置的工具市场；真实 reg-xxx 表示具体 Registry。省略、空字符串、null 或其他大小写均拒绝。市场读取要求已认证身份，只返回配置来源内未删除、已审批的可读版本，文件还须 READY 和有效制品；不回退私有目录。</p>
        # @type RegistryId: String
        # @param Offset: <p>分页起始偏移，默认 0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页条数，默认 20，最大 100。</p>
        # @type Limit: Integer
        # @param Filters: <p>过滤条件。支持 Filter.Name：<code>name</code>/<code>search</code>（按 Record Name 模糊搜索）；其他名称返回 <code>InvalidParameter.Filters.Name</code>。</p>
        # @type Filters: Array

        attr_accessor :RegistryId, :Offset, :Limit, :Filters

        def initialize(registryid=nil, offset=nil, limit=nil, filters=nil)
          @RegistryId = registryid
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              cloudfilter_tmp = CloudFilter.new
              cloudfilter_tmp.deserialize(i)
              @Filters << cloudfilter_tmp
            end
          end
        end
      end

      # DescribeRegistryRecordList返回参数结构体
      class DescribeRegistryRecordListResponse < TencentCloud::Common::AbstractModel
        # @param RecordSet: <p>Record 对象数组。</p>
        # @type RecordSet: Array
        # @param TotalCount: <p>符合条件的总数。</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RecordSet, :TotalCount, :RequestId

        def initialize(recordset=nil, totalcount=nil, requestid=nil)
          @RecordSet = recordset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RecordSet'].nil?
            @RecordSet = []
            params['RecordSet'].each do |i|
              cloudrecord_tmp = CloudRecord.new
              cloudrecord_tmp.deserialize(i)
              @RecordSet << cloudrecord_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeRegistryRecord请求参数结构体
      class DescribeRegistryRecordRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>RegistryId 必填。大写常量 MARKETPLACE 表示服务端主 YAML marketplace.registry_ids 配置的工具市场；真实 reg-xxx 表示具体 Registry。省略、空字符串、null 或其他大小写均拒绝。市场读取要求已认证身份，只返回配置来源内未删除、已审批的可读版本，文件还须 READY 和有效制品；不回退私有目录。</p>
        # @type RegistryId: String
        # @param RecordId: <p>Record ID。</p>
        # @type RecordId: String
        # @param VersionId: <p>Version ID，与 Label 互斥。指定时返回该 Version；均省略时等价于 Label=stable。</p>
        # @type VersionId: String
        # @param Label: <p>Label 名称，与 VersionId 互斥。指定时返回 Label 当前指向的 Version；均省略时等价于 stable。</p>
        # @type Label: String

        attr_accessor :RegistryId, :RecordId, :VersionId, :Label

        def initialize(registryid=nil, recordid=nil, versionid=nil, label=nil)
          @RegistryId = registryid
          @RecordId = recordid
          @VersionId = versionid
          @Label = label
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          @RecordId = params['RecordId']
          @VersionId = params['VersionId']
          @Label = params['Label']
        end
      end

      # DescribeRegistryRecord返回参数结构体
      class DescribeRegistryRecordResponse < TencentCloud::Common::AbstractModel
        # @param Record: <p>Record 元数据和全部 Label。</p>
        # @type Record: :class:`Tencentcloud::Ags.v20250920.models.CloudRecord`
        # @param Version: <p>根据 VersionId / Label 解析得到的完整 Version。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Version: :class:`Tencentcloud::Ags.v20250920.models.CloudRecordVersion`
        # @param ResolvedBy: <p>解析方式：DEFAULT_STABLE / LABEL / VERSION_ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResolvedBy: String
        # @param ResolvedLabel: <p>通过 Label 解析（ResolvedBy=LABEL 或 DEFAULT_STABLE）时返回该 Label 名称，例如 stable。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResolvedLabel: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Record, :Version, :ResolvedBy, :ResolvedLabel, :RequestId

        def initialize(record=nil, version=nil, resolvedby=nil, resolvedlabel=nil, requestid=nil)
          @Record = record
          @Version = version
          @ResolvedBy = resolvedby
          @ResolvedLabel = resolvedlabel
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Record'].nil?
            @Record = CloudRecord.new
            @Record.deserialize(params['Record'])
          end
          unless params['Version'].nil?
            @Version = CloudRecordVersion.new
            @Version.deserialize(params['Version'])
          end
          @ResolvedBy = params['ResolvedBy']
          @ResolvedLabel = params['ResolvedLabel']
          @RequestId = params['RequestId']
        end
      end

      # DescribeRegistryRecordVersionList请求参数结构体
      class DescribeRegistryRecordVersionListRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>父 Registry ID，与 RecordId 同时省略或为空字符串时使用市场查询；两者均非空时使用普通查询。</p><p>市场查询仅返回服务端 marketplace.registry_ids 配置来源的未删除资产的 APPROVED 版本；文件还需 READY 且制品可用。普通查询保持 AppID 隔离和原 CAM 权限，即使显式指定官方 Registry 也按普通权限处理。仅一个 ID 非空返回 InvalidParameter。</p>
        # @type RegistryId: String
        # @param RecordId: <p>Record ID。市场和普通 Registry 查询均可省略，提供时仅查询该 Record 的版本。</p><p>省略时查询 RegistryId 所选范围内的可读版本。查询各 Record 的稳定版本时显式传 Filters 的 label=stable。</p>
        # @type RecordId: String
        # @param Offset: <p>分页起始偏移，默认 0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页条数，默认 20，最大 100。</p>
        # @type Limit: Integer
        # @param Filters: <p>过滤条件。两种模式默认支持 label、search、descriptor_type、supported_harness_engine、supported_harness_version、metadata. 前缀、status、source_type；record_id 和 version_id 仅支持市场模式。</p><p>同 key 多值 OR，不同 key AND。supported_harness_engine 与 supported_harness_version 必须同时提供，分别对 HarnessEngine 和 HarnessEngineVersion 区分大小写精确匹配，并命中 SupportedHarnessVersions 中同一个对象；禁止跨元素组合，未声明兼容性时不匹配，只提供其中一个返回 InvalidParameter.Filters。search 仅允许单个关键词，匹配 Record 名称或描述；label 匹配当前绑定版本。metadata. 后完整小写文本作为顶层 key，按字符串值精确匹配，不解析嵌套路径。status 支持 PREPARING/PENDING_APPROVAL/APPROVED/REJECTED/CANCELED；source_type 支持 MANUAL/URL_IMPORT/TAR_PACKAGE/FILE。未知或重复 key、空 Values、非法值拒绝。无 Filters 不默认 stable，市场默认浏览显式传 label=stable；筛选不能扩大可读范围。</p>
        # @type Filters: Array

        attr_accessor :RegistryId, :RecordId, :Offset, :Limit, :Filters

        def initialize(registryid=nil, recordid=nil, offset=nil, limit=nil, filters=nil)
          @RegistryId = registryid
          @RecordId = recordid
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          @RecordId = params['RecordId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              cloudfilter_tmp = CloudFilter.new
              cloudfilter_tmp.deserialize(i)
              @Filters << cloudfilter_tmp
            end
          end
        end
      end

      # DescribeRegistryRecordVersionList返回参数结构体
      class DescribeRegistryRecordVersionListResponse < TencentCloud::Common::AbstractModel
        # @param VersionSet: <p>筛选和分页后的版本数组。普通模式指定 RecordId 时按 Revision 降序，普通跨 Record 查询与市场查询均按 CreateTime 降序、VersionId 升序。</p><p>市场模式只返回公开字段。支持此版本契约的后端返回 SupportedHarnessVersions 和 Metadata 数组，未设置时返回空数组。Metadata 的每项由字符串 Name 和 Value 组成。无匹配时返回空数组。</p>
        # @type VersionSet: Array
        # @param TotalCount: <p>符合条件的总数。</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VersionSet, :TotalCount, :RequestId

        def initialize(versionset=nil, totalcount=nil, requestid=nil)
          @VersionSet = versionset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['VersionSet'].nil?
            @VersionSet = []
            params['VersionSet'].each do |i|
              cloudrecordversion_tmp = CloudRecordVersion.new
              cloudrecordversion_tmp.deserialize(i)
              @VersionSet << cloudrecordversion_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeRegistry请求参数结构体
      class DescribeRegistryRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>Registry ID。</p>
        # @type RegistryId: String

        attr_accessor :RegistryId

        def initialize(registryid=nil)
          @RegistryId = registryid
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
        end
      end

      # DescribeRegistry返回参数结构体
      class DescribeRegistryResponse < TencentCloud::Common::AbstractModel
        # @param Registry: <p>Registry 详情。</p>
        # @type Registry: :class:`Tencentcloud::Ags.v20250920.models.CloudRegistry`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Registry, :RequestId

        def initialize(registry=nil, requestid=nil)
          @Registry = registry
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Registry'].nil?
            @Registry = CloudRegistry.new
            @Registry.deserialize(params['Registry'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSandboxInstanceList请求参数结构体
      class DescribeSandboxInstanceListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceIds: <p>沙箱实例ID列表，指定要查询的实例。如果为空则查询所有实例。最大支持100个ID</p>
        # @type InstanceIds: Array
        # @param ToolId: <p>沙箱工具ID，指定时查询该沙箱模板下的实例，为空则查询所有沙箱模板的实例</p>
        # @type ToolId: String
        # @param Offset: <p>偏移量，默认为0</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，默认为20，最大值为100</p>
        # @type Limit: Integer
        # @param Filters: <p>过滤条件</p>
        # @type Filters: Array
        # @param MaxResults: <p>每次调用返回的最大结果数。如果查询返回的时候有NextToken返回，您可以使用NextToken值获取更多页结果， 当NextToke返回空或者返回的结果数量小于MaxResults时，表示没有更多数据了。允许的最大页面大小为 100。</p>
        # @type MaxResults: Integer
        # @param NextToken: <p>如果NextToken返回非空字符串 ，表示还有更多可用结果。 NextToken是每个页面唯一的分页令牌。使用返回的令牌再次调用以检索下一页。需要保持所有其他参数不变。每个分页令牌在 24 小时后过期。</p>
        # @type NextToken: String
        # @param NeedTotalCount: <p>是否返回符合当前查询条件的沙箱实例总数，仅在使用 MaxResults/NextToken 分页时生效。设置为 true 时，首次请求（NextToken 为空）计算并返回精确的 TotalCount；后续使用 NextToken 翻页时返回首次请求计算的 TotalCount，分页期间该值保持不变。重新发起不带 NextToken 的请求时将重新计算。使用 NextToken 翻页时，本参数及其他查询参数必须与首次请求保持一致。默认值为 false，此时 TotalCount 返回 0。</p>
        # @type NeedTotalCount: Boolean

        attr_accessor :InstanceIds, :ToolId, :Offset, :Limit, :Filters, :MaxResults, :NextToken, :NeedTotalCount

        def initialize(instanceids=nil, toolid=nil, offset=nil, limit=nil, filters=nil, maxresults=nil, nexttoken=nil, needtotalcount=nil)
          @InstanceIds = instanceids
          @ToolId = toolid
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @MaxResults = maxresults
          @NextToken = nexttoken
          @NeedTotalCount = needtotalcount
        end

        def deserialize(params)
          @InstanceIds = params['InstanceIds']
          @ToolId = params['ToolId']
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
          @MaxResults = params['MaxResults']
          @NextToken = params['NextToken']
          @NeedTotalCount = params['NeedTotalCount']
        end
      end

      # DescribeSandboxInstanceList返回参数结构体
      class DescribeSandboxInstanceListResponse < TencentCloud::Common::AbstractModel
        # @param InstanceSet: <p>沙箱实例列表</p>
        # @type InstanceSet: Array
        # @param TotalCount: <p>符合条件的实例总数</p>
        # @type TotalCount: Integer
        # @param NextToken: <p>如果NextToken返回非空字符串 ，表示还有更多可用结果。 NextToken是每个页面唯一的分页令牌。使用返回的令牌再次调用以检索下一页。需要保持所有其他参数不变。每个分页令牌在 24 小时后过期。</p>
        # @type NextToken: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceSet, :TotalCount, :NextToken, :RequestId

        def initialize(instanceset=nil, totalcount=nil, nexttoken=nil, requestid=nil)
          @InstanceSet = instanceset
          @TotalCount = totalcount
          @NextToken = nexttoken
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InstanceSet'].nil?
            @InstanceSet = []
            params['InstanceSet'].each do |i|
              sandboxinstance_tmp = SandboxInstance.new
              sandboxinstance_tmp.deserialize(i)
              @InstanceSet << sandboxinstance_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @NextToken = params['NextToken']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSandboxInstances请求参数结构体
      class DescribeSandboxInstancesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceIds: <p>沙箱实例ID列表，指定要查询的实例。如果为空则查询所有实例。最大支持100个ID</p>
        # @type InstanceIds: Array

        attr_accessor :InstanceIds

        def initialize(instanceids=nil)
          @InstanceIds = instanceids
        end

        def deserialize(params)
          @InstanceIds = params['InstanceIds']
        end
      end

      # DescribeSandboxInstances返回参数结构体
      class DescribeSandboxInstancesResponse < TencentCloud::Common::AbstractModel
        # @param InstanceSet: <p>沙箱实例列表</p>
        # @type InstanceSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceSet, :RequestId

        def initialize(instanceset=nil, requestid=nil)
          @InstanceSet = instanceset
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InstanceSet'].nil?
            @InstanceSet = []
            params['InstanceSet'].each do |i|
              sandboxinstance_tmp = SandboxInstance.new
              sandboxinstance_tmp.deserialize(i)
              @InstanceSet << sandboxinstance_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSandboxSnapshotList请求参数结构体
      class DescribeSandboxSnapshotListRequest < TencentCloud::Common::AbstractModel
        # @param SnapshotIds: <p>待查询的沙箱快照 ID 列表</p>
        # @type SnapshotIds: Array
        # @param Filters: <p>过滤条件</p>
        # @type Filters: Array
        # @param Offset: <p>偏移量，与 NextToken 参数互斥</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量上限</p>
        # @type Limit: Integer
        # @param NextToken: <p>分页偏移 token，与 Offset 参数互斥</p>
        # @type NextToken: String
        # @param MaxResults: <p>每次调用返回的最大结果数。如果查询返回的时候有NextToken返回，您可以使用NextToken值获取更多页结果， 当NextToke返回空或者返回的结果数量小于MaxResults时，表示没有更多数据了。允许的最大页面大小为 100。</p>
        # @type MaxResults: Integer

        attr_accessor :SnapshotIds, :Filters, :Offset, :Limit, :NextToken, :MaxResults

        def initialize(snapshotids=nil, filters=nil, offset=nil, limit=nil, nexttoken=nil, maxresults=nil)
          @SnapshotIds = snapshotids
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @NextToken = nexttoken
          @MaxResults = maxresults
        end

        def deserialize(params)
          @SnapshotIds = params['SnapshotIds']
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
          @NextToken = params['NextToken']
          @MaxResults = params['MaxResults']
        end
      end

      # DescribeSandboxSnapshotList返回参数结构体
      class DescribeSandboxSnapshotListResponse < TencentCloud::Common::AbstractModel
        # @param SnapshotSet: <p>查询到的沙箱快照列表</p>
        # @type SnapshotSet: Array
        # @param TotalCount: <p>查询到的沙箱快照数量</p>
        # @type TotalCount: Integer
        # @param NextToken: <p>分页偏移 token，可用于下一次查询</p>
        # @type NextToken: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SnapshotSet, :TotalCount, :NextToken, :RequestId

        def initialize(snapshotset=nil, totalcount=nil, nexttoken=nil, requestid=nil)
          @SnapshotSet = snapshotset
          @TotalCount = totalcount
          @NextToken = nexttoken
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SnapshotSet'].nil?
            @SnapshotSet = []
            params['SnapshotSet'].each do |i|
              sandboxsnapshot_tmp = SandboxSnapshot.new
              sandboxsnapshot_tmp.deserialize(i)
              @SnapshotSet << sandboxsnapshot_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @NextToken = params['NextToken']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSandboxToolList请求参数结构体
      class DescribeSandboxToolListRequest < TencentCloud::Common::AbstractModel
        # @param ToolIds: 沙箱工具ID列表，指定要查询的工具。如果为空则查询所有工具。最大支持100个ID
        # @type ToolIds: Array
        # @param Offset: 偏移量，默认为0
        # @type Offset: Integer
        # @param Limit: 返回数量，默认为20，最大值为100
        # @type Limit: Integer
        # @param Filters: 过滤条件。支持 access-policy-id 按关联的访问策略 ID 反向查询；其他过滤条件沿用沙箱工具列表接口约定。
        # @type Filters: Array

        attr_accessor :ToolIds, :Offset, :Limit, :Filters

        def initialize(toolids=nil, offset=nil, limit=nil, filters=nil)
          @ToolIds = toolids
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @ToolIds = params['ToolIds']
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

      # DescribeSandboxToolList返回参数结构体
      class DescribeSandboxToolListResponse < TencentCloud::Common::AbstractModel
        # @param SandboxToolSet: 沙箱工具列表
        # @type SandboxToolSet: Array
        # @param TotalCount: 符合条件的沙箱工具总数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SandboxToolSet, :TotalCount, :RequestId

        def initialize(sandboxtoolset=nil, totalcount=nil, requestid=nil)
          @SandboxToolSet = sandboxtoolset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SandboxToolSet'].nil?
            @SandboxToolSet = []
            params['SandboxToolSet'].each do |i|
              sandboxtool_tmp = SandboxTool.new
              sandboxtool_tmp.deserialize(i)
              @SandboxToolSet << sandboxtool_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSession请求参数结构体
      class DescribeSessionRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>会话所属空间 ID。</p>
        # @type SpaceId: String
        # @param UserId: <p>用户 ID。可通过调用方业务系统接口获取。</p>
        # @type UserId: String
        # @param SessionId: <p>会话 ID。可通过 CreateSession 或 DescribeSessions 接口获取。</p>
        # @type SessionId: String
        # @param AgentId: <p>Agent ID。可选。</p>
        # @type AgentId: String
        # @param NumRecentEvents: <p>返回最近事件数量，默认为 0，最大值为 200。</p>
        # @type NumRecentEvents: Integer
        # @param AfterTimestamp: <p>事件起始时间，RFC3339 格式，最大长度 64 字符。</p>
        # @type AfterTimestamp: String

        attr_accessor :SpaceId, :UserId, :SessionId, :AgentId, :NumRecentEvents, :AfterTimestamp
        extend Gem::Deprecate
        deprecate :AgentId, :none, 2026, 12
        deprecate :AgentId=, :none, 2026, 12

        def initialize(spaceid=nil, userid=nil, sessionid=nil, agentid=nil, numrecentevents=nil, aftertimestamp=nil)
          @SpaceId = spaceid
          @UserId = userid
          @SessionId = sessionid
          @AgentId = agentid
          @NumRecentEvents = numrecentevents
          @AfterTimestamp = aftertimestamp
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @UserId = params['UserId']
          @SessionId = params['SessionId']
          @AgentId = params['AgentId']
          @NumRecentEvents = params['NumRecentEvents']
          @AfterTimestamp = params['AfterTimestamp']
        end
      end

      # DescribeSession返回参数结构体
      class DescribeSessionResponse < TencentCloud::Common::AbstractModel
        # @param Session: <p>会话信息。</p>
        # @type Session: :class:`Tencentcloud::Ags.v20250920.models.SessionInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Session, :RequestId

        def initialize(session=nil, requestid=nil)
          @Session = session
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Session'].nil?
            @Session = SessionInfo.new
            @Session.deserialize(params['Session'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSessionSpace请求参数结构体
      class DescribeSessionSpaceRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>需要查询的会话空间唯一标识。</p><p>入参限制：必填，不能为空。</p><p>可通过 CreateSessionSpace 或 DescribeSessionSpaces 获取，不应自行构造。</p>
        # @type SpaceId: String

        attr_accessor :SpaceId

        def initialize(spaceid=nil)
          @SpaceId = spaceid
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeSessionSpace返回参数结构体
      class DescribeSessionSpaceResponse < TencentCloud::Common::AbstractModel
        # @param SessionSpace: <p>查询到的会话空间信息。</p>
        # @type SessionSpace: :class:`Tencentcloud::Ags.v20250920.models.SessionSpaceInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SessionSpace, :RequestId

        def initialize(sessionspace=nil, requestid=nil)
          @SessionSpace = sessionspace
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SessionSpace'].nil?
            @SessionSpace = SessionSpaceInfo.new
            @SessionSpace.deserialize(params['SessionSpace'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSessionSpaces请求参数结构体
      class DescribeSessionSpacesRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>分页查询的起始偏移量。</p>
        # @type Offset: Integer
        # @param Limit: <p>单次分页查询返回的会话空间数量。</p>
        # @type Limit: Integer
        # @param Filters: <p>会话空间筛选条件列表，支持按空间 ID 精确匹配、名称精确或模糊匹配、描述模糊匹配。同一 Filter 内多个 Values 之间为 OR，不同 Filter 之间为 AND。不传或传空数组时不增加筛选限制。</p><p>入参限制：Filter.Name 支持 space-id、name、name-like、description-like，不可重复。name 与 name-like 不可同时提供。Values 不可为空数组，筛选值不可为空或纯空白。匹配区分大小写，包含匹配中的 %、_ 按普通字符处理，不具有通配含义。</p><p>例如 Name 为 name-like，Values 为 [&quot;客服&quot;,&quot;测试&quot;]，表示查询名称包含“客服”或“测试”的会话空间。</p>
        # @type Filters: Array

        attr_accessor :Offset, :Limit, :Filters

        def initialize(offset=nil, limit=nil, filters=nil)
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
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

      # DescribeSessionSpaces返回参数结构体
      class DescribeSessionSpacesResponse < TencentCloud::Common::AbstractModel
        # @param SessionSpaces: <p>会话空间列表。</p>
        # @type SessionSpaces: Array
        # @param TotalCount: <p>满足查询条件的会话空间总数。</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SessionSpaces, :TotalCount, :RequestId

        def initialize(sessionspaces=nil, totalcount=nil, requestid=nil)
          @SessionSpaces = sessionspaces
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SessionSpaces'].nil?
            @SessionSpaces = []
            params['SessionSpaces'].each do |i|
              sessionspaceinfo_tmp = SessionSpaceInfo.new
              sessionspaceinfo_tmp.deserialize(i)
              @SessionSpaces << sessionspaceinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSessions请求参数结构体
      class DescribeSessionsRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>查询的会话空间 ID。</p>
        # @type SpaceId: String
        # @param AgentIds: <p>Agent ID 列表，最多支持 100 个。</p>
        # @type AgentIds: Array
        # @param UserIds: <p>用户 ID 列表，最多支持 100 个。</p>
        # @type UserIds: Array
        # @param Offset: <p>分页偏移量，默认为 0。</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，默认为 20，最大值为 100。</p>
        # @type Limit: Integer
        # @param SessionIds: <p>会话 ID 列表，最多支持 100 个。</p>
        # @type SessionIds: Array
        # @param Filters: <p>会话筛选条件列表，支持 Metadata 精确匹配、标题精确匹配和标题模糊匹配。同一 Filter 内多个 Values 之间为 OR，不同 Filter 之间为 AND。不传或传空数组时不增加筛选限制。</p><p>入参限制：最多传入 10 个 Filter，每个 Filter 最多支持 100 个 Values。Filter.Name 不可重复，支持 metadata:MetadataKey、title、title-like；title 与 title-like 不可同时提供。标题筛选值不可为空或纯空白。匹配区分大小写，标题包含匹配中的 %、_ 按普通字符处理，不具有通配含义。</p><p>例如 Name 为 title-like，Values 为 [&quot;客服&quot;,&quot;测试&quot;]，表示查询标题包含“客服”或“测试”的会话。Name 为 metadata:env，Values 为 [&quot;dev&quot;,&quot;test&quot;]，表示按 Metadata env 的值精确筛选。标题条件与 Metadata、SessionIds、UserIds 筛选条件可组合使用，条件之间为 AND。筛选在分页前执行，TotalCount 为符合条件的会话总数。</p>
        # @type Filters: Array

        attr_accessor :SpaceId, :AgentIds, :UserIds, :Offset, :Limit, :SessionIds, :Filters
        extend Gem::Deprecate
        deprecate :AgentIds, :none, 2026, 12
        deprecate :AgentIds=, :none, 2026, 12

        def initialize(spaceid=nil, agentids=nil, userids=nil, offset=nil, limit=nil, sessionids=nil, filters=nil)
          @SpaceId = spaceid
          @AgentIds = agentids
          @UserIds = userids
          @Offset = offset
          @Limit = limit
          @SessionIds = sessionids
          @Filters = filters
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @AgentIds = params['AgentIds']
          @UserIds = params['UserIds']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @SessionIds = params['SessionIds']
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

      # DescribeSessions返回参数结构体
      class DescribeSessionsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>符合条件的会话总数。</p>
        # @type TotalCount: Integer
        # @param Sessions: <p>会话列表。</p>
        # @type Sessions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Sessions, :RequestId

        def initialize(totalcount=nil, sessions=nil, requestid=nil)
          @TotalCount = totalcount
          @Sessions = sessions
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Sessions'].nil?
            @Sessions = []
            params['Sessions'].each do |i|
              sessioninfo_tmp = SessionInfo.new
              sessioninfo_tmp.deserialize(i)
              @Sessions << sessioninfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeVolumeList请求参数结构体
      class DescribeVolumeListRequest < TencentCloud::Common::AbstractModel
        # @param VolumeIds: <p>数据卷 ID 精确过滤列表。</p><p>参数格式：数据卷 ID 以 vol- 开头，请使用创建或查询接口返回的完整 ID。</p><p>入参限制：最多 100 个 ID，单个 ID 最长 64 个字符。</p><p>VolumeIds 非空时优先按 ID 查询，VolumeNames 不参与过滤；Filters 仍然生效。</p>
        # @type VolumeIds: Array
        # @param VolumeNames: <p>数据卷名称精确过滤列表，名称在当前账号内解析。</p><p>入参限制：最多 100 个名称，单个名称最长 128 个字符。</p><p>仅在 VolumeIds 为空时按名称查询；Filters 仍然生效。</p>
        # @type VolumeNames: Array
        # @param Filters: <p>数据卷过滤条件。支持 volume-name（数据卷名称）、status（状态）、volume-template-id（来源存储模板 ID）、tag-key（标签键）、tag-value（标签值）及 tag:标签键（指定标签键的值）。</p><p>入参限制：最多 10 个过滤条件；每个条件的 Name 最长 64 个字符，Values 为 1～10 项，单项最长 256 个字符。status 支持 CREATING、ACTIVE、DELETING、DELETED、FAILED。</p><p>不同过滤名称之间为 AND；同名过滤条件的 Values 合并去重，值之间为 OR。标签过滤对独立数据卷使用自身标签，对模板派生数据卷使用模板标签。</p>
        # @type Filters: Array
        # @param Offset: <p>分页偏移量，从 0 开始。</p><p>默认值：0</p><p>取值须为非负整数。</p>
        # @type Offset: Integer
        # @param Limit: <p>单次返回的数据卷数量上限。</p><p>取值范围：[1, 100]</p><p>默认值：20</p><p>未传入或传入 0 时按默认值 20 处理。</p>
        # @type Limit: Integer

        attr_accessor :VolumeIds, :VolumeNames, :Filters, :Offset, :Limit

        def initialize(volumeids=nil, volumenames=nil, filters=nil, offset=nil, limit=nil)
          @VolumeIds = volumeids
          @VolumeNames = volumenames
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @VolumeIds = params['VolumeIds']
          @VolumeNames = params['VolumeNames']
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

      # DescribeVolumeList返回参数结构体
      class DescribeVolumeListResponse < TencentCloud::Common::AbstractModel
        # @param VolumeSet: <p>当前分页中符合过滤条件且调用者有权限访问的数据卷列表。</p><p>按创建时间降序排列；创建时间相同时按数据卷 ID 降序排列。无匹配数据时返回空列表。</p>
        # @type VolumeSet: Array
        # @param TotalCount: <p>符合过滤条件且调用者有权限访问的 Volume 总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VolumeSet, :TotalCount, :RequestId

        def initialize(volumeset=nil, totalcount=nil, requestid=nil)
          @VolumeSet = volumeset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['VolumeSet'].nil?
            @VolumeSet = []
            params['VolumeSet'].each do |i|
              volume_tmp = Volume.new
              volume_tmp.deserialize(i)
              @VolumeSet << volume_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeVolumeTemplateList请求参数结构体
      class DescribeVolumeTemplateListRequest < TencentCloud::Common::AbstractModel
        # @param VolumeTemplateIds: <p>VolumeTemplate ID 精确过滤列表，单次最多 100 个，格式为 volt-xxxxxxxx</p>
        # @type VolumeTemplateIds: Array
        # @param VolumeTemplateNames: <p>VolumeTemplate 名称精确过滤列表</p>
        # @type VolumeTemplateNames: Array
        # @param Filters: <p>通用过滤条件；不同 Filter 之间为 AND，同一 Filter 的 Values 之间为 OR</p>
        # @type Filters: Array
        # @param Offset: <p>分页偏移量，从 0 开始，默认值为 0</p>
        # @type Offset: Integer
        # @param Limit: <p>单次返回数量，默认值为 20，最大值为 100</p>
        # @type Limit: Integer

        attr_accessor :VolumeTemplateIds, :VolumeTemplateNames, :Filters, :Offset, :Limit

        def initialize(volumetemplateids=nil, volumetemplatenames=nil, filters=nil, offset=nil, limit=nil)
          @VolumeTemplateIds = volumetemplateids
          @VolumeTemplateNames = volumetemplatenames
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @VolumeTemplateIds = params['VolumeTemplateIds']
          @VolumeTemplateNames = params['VolumeTemplateNames']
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

      # DescribeVolumeTemplateList返回参数结构体
      class DescribeVolumeTemplateListResponse < TencentCloud::Common::AbstractModel
        # @param VolumeTemplateSet: <p>模板列表</p>
        # @type VolumeTemplateSet: Array
        # @param TotalCount: <p>符合过滤条件且调用者有权限访问的 VolumeTemplate 总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VolumeTemplateSet, :TotalCount, :RequestId

        def initialize(volumetemplateset=nil, totalcount=nil, requestid=nil)
          @VolumeTemplateSet = volumetemplateset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['VolumeTemplateSet'].nil?
            @VolumeTemplateSet = []
            params['VolumeTemplateSet'].each do |i|
              volumetemplate_tmp = VolumeTemplate.new
              volumetemplate_tmp.deserialize(i)
              @VolumeTemplateSet << volumetemplate_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # 环境变量
      class EnvVar < TencentCloud::Common::AbstractModel
        # @param Name: 环境变量名
        # @type Name: String
        # @param Value: 环境变量值
        # @type Value: String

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

      # Agent 状态切换事件信息
      class EventActionsInfo < TencentCloud::Common::AbstractModel
        # @param StateDelta: 状态增量，JSON 字符串，最大长度 8192 字符。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StateDelta: String

        attr_accessor :StateDelta

        def initialize(statedelta=nil)
          @StateDelta = statedelta
        end

        def deserialize(params)
          @StateDelta = params['StateDelta']
        end
      end

      # 事件内容信息
      class EventContentInfo < TencentCloud::Common::AbstractModel
        # @param Role: 角色，最大长度 64 字符。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Role: String
        # @param Parts: 内容片段列表。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Parts: Array

        attr_accessor :Role, :Parts

        def initialize(role=nil, parts=nil)
          @Role = role
          @Parts = parts
        end

        def deserialize(params)
          @Role = params['Role']
          unless params['Parts'].nil?
            @Parts = []
            params['Parts'].each do |i|
              eventpartinfo_tmp = EventPartInfo.new
              eventpartinfo_tmp.deserialize(i)
              @Parts << eventpartinfo_tmp
            end
          end
        end
      end

      # 事件信息
      class EventInfo < TencentCloud::Common::AbstractModel
        # @param EventId: <p>事件 ID。为空时由服务生成。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EventId: String
        # @param InvocationId: <p>调用 ID，最大长度 128 字符。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InvocationId: String
        # @param Author: <p>事件作者，最大长度 128 字符。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Author: String
        # @param Content: <p>事件内容。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Content: :class:`Tencentcloud::Ags.v20250920.models.EventContentInfo`
        # @param Actions: <p>事件动作信息。StateDelta 为 JSON 对象字符串</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Actions: :class:`Tencentcloud::Ags.v20250920.models.EventActionsInfo`
        # @param Metadata: <p>事件元数据。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Metadata: String
        # @param Extensions: <p>事件扩展信息 JSON 对象字符串，最大长度 8192 字符。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Extensions: String
        # @param ErrorCode: <p>错误码，最大长度 128 字符。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorCode: String
        # @param ErrorMessage: <p>错误信息，最大长度 2048 字符。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorMessage: String
        # @param Timestamp: <p>事件时间。</p>
        # @type Timestamp: String

        attr_accessor :EventId, :InvocationId, :Author, :Content, :Actions, :Metadata, :Extensions, :ErrorCode, :ErrorMessage, :Timestamp

        def initialize(eventid=nil, invocationid=nil, author=nil, content=nil, actions=nil, metadata=nil, extensions=nil, errorcode=nil, errormessage=nil, timestamp=nil)
          @EventId = eventid
          @InvocationId = invocationid
          @Author = author
          @Content = content
          @Actions = actions
          @Metadata = metadata
          @Extensions = extensions
          @ErrorCode = errorcode
          @ErrorMessage = errormessage
          @Timestamp = timestamp
        end

        def deserialize(params)
          @EventId = params['EventId']
          @InvocationId = params['InvocationId']
          @Author = params['Author']
          unless params['Content'].nil?
            @Content = EventContentInfo.new
            @Content.deserialize(params['Content'])
          end
          unless params['Actions'].nil?
            @Actions = EventActionsInfo.new
            @Actions.deserialize(params['Actions'])
          end
          @Metadata = params['Metadata']
          @Extensions = params['Extensions']
          @ErrorCode = params['ErrorCode']
          @ErrorMessage = params['ErrorMessage']
          @Timestamp = params['Timestamp']
        end
      end

      # 用于描述事件中心中的一条事件记录，包含事件标识、所属资源、事件类型、级别、发生时间、原因及业务扩展信息。
      class EventItem < TencentCloud::Common::AbstractModel
        # @param EventId: <p>事件唯一标识，用于区分事件及识别重复投递。聚合模式下为该聚合结果代表事件的标识。</p>
        # @type EventId: String
        # @param Source: <p>事件来源。</p>
        # @type Source: String
        # @param ObjectType: <p>事件关联的对象类型。</p>
        # @type ObjectType: String
        # @param ObjectId: <p>事件关联的对象 ID。</p>
        # @type ObjectId: String
        # @param EventLevel: <p>事件级别。Normal 表示正常事件，Warning 表示告警事件。</p>
        # @type EventLevel: String
        # @param EventType: <p>事件类型。</p>
        # @type EventType: String
        # @param Reason: <p>事件原因标识，无原因信息时不返回。例如 Manual 表示通过停止接口主动停止，包括人工、脚本或 SDK 调用，不代表一定由人工操作。</p>
        # @type Reason: String
        # @param Message: <p>事件的说明文本。建议使用 EventType 和 Reason 判断事件类型及原因，不依赖说明文本进行业务判断。</p>
        # @type Message: String
        # @param Extensions: <p>事件扩展信息，以 JSON 字符串返回。当前 Sandbox 事件包含 ToolId、ToolType，以及可选的 ToolName。调用方需解析 JSON 字符串后读取扩展字段。</p>
        # @type Extensions: String
        # @param OccurredAt: <p>事件发生时间，RFC3339 格式。仅 Raw 模式返回。</p>
        # @type OccurredAt: String
        # @param Count: <p>当前查询范围内，该聚合结果包含的去重事件数。仅 Aggregate 模式返回。当前生命周期事件逐条展示，该值为 1。</p>
        # @type Count: Integer
        # @param FirstOccurredAt: <p>当前查询范围内，该聚合结果中最早的事件发生时间，RFC3339 格式。仅 Aggregate 模式返回，不代表该对象历史上的首次事件时间。</p>
        # @type FirstOccurredAt: String
        # @param LastOccurredAt: <p>当前查询范围内，该聚合结果中最近的事件发生时间，RFC3339 格式。仅 Aggregate 模式返回，不代表该对象此后不会再发生事件。</p>
        # @type LastOccurredAt: String

        attr_accessor :EventId, :Source, :ObjectType, :ObjectId, :EventLevel, :EventType, :Reason, :Message, :Extensions, :OccurredAt, :Count, :FirstOccurredAt, :LastOccurredAt

        def initialize(eventid=nil, source=nil, objecttype=nil, objectid=nil, eventlevel=nil, eventtype=nil, reason=nil, message=nil, extensions=nil, occurredat=nil, count=nil, firstoccurredat=nil, lastoccurredat=nil)
          @EventId = eventid
          @Source = source
          @ObjectType = objecttype
          @ObjectId = objectid
          @EventLevel = eventlevel
          @EventType = eventtype
          @Reason = reason
          @Message = message
          @Extensions = extensions
          @OccurredAt = occurredat
          @Count = count
          @FirstOccurredAt = firstoccurredat
          @LastOccurredAt = lastoccurredat
        end

        def deserialize(params)
          @EventId = params['EventId']
          @Source = params['Source']
          @ObjectType = params['ObjectType']
          @ObjectId = params['ObjectId']
          @EventLevel = params['EventLevel']
          @EventType = params['EventType']
          @Reason = params['Reason']
          @Message = params['Message']
          @Extensions = params['Extensions']
          @OccurredAt = params['OccurredAt']
          @Count = params['Count']
          @FirstOccurredAt = params['FirstOccurredAt']
          @LastOccurredAt = params['LastOccurredAt']
        end
      end

      # 多模态内容片段信息
      class EventPartInfo < TencentCloud::Common::AbstractModel
        # @param Text: 文本内容，最大长度 8192 字符。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Text: String
        # @param Thought: 是否为思考内容。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Thought: Boolean
        # @param FunctionCall: 工具调用信息，JSON 字符串，最大长度 8192 字符。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FunctionCall: String
        # @param FunctionResponse: 工具返回信息，JSON 字符串，最大长度 8192 字符。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FunctionResponse: String
        # @param InlineData: 内联数据。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InlineData: :class:`Tencentcloud::Ags.v20250920.models.InlineDataInfo`

        attr_accessor :Text, :Thought, :FunctionCall, :FunctionResponse, :InlineData

        def initialize(text=nil, thought=nil, functioncall=nil, functionresponse=nil, inlinedata=nil)
          @Text = text
          @Thought = thought
          @FunctionCall = functioncall
          @FunctionResponse = functionresponse
          @InlineData = inlinedata
        end

        def deserialize(params)
          @Text = params['Text']
          @Thought = params['Thought']
          @FunctionCall = params['FunctionCall']
          @FunctionResponse = params['FunctionResponse']
          unless params['InlineData'].nil?
            @InlineData = InlineDataInfo.new
            @InlineData.deserialize(params['InlineData'])
          end
        end
      end

      # 过滤列表规则
      class Filter < TencentCloud::Common::AbstractModel
        # @param Name: 属性名称, 若存在多个Filter时，Filter间的关系为逻辑与（AND）关系。
        # @type Name: String
        # @param Values: 属性值, 若同一个Filter存在多个Values，同一Filter下Values间的关系为逻辑或（OR）关系。
        # @type Values: Array

        attr_accessor :Name, :Values

        def initialize(name=nil, values=nil)
          @Name = name
          @Values = values
        end

        def deserialize(params)
          @Name = params['Name']
          @Values = params['Values']
        end
      end

      # 已购买GPU资源详细信息
      class GPUResource < TencentCloud::Common::AbstractModel
        # @param ResourceId: <p>GPU 资源 ID，与沙箱 InstanceId、底层 VM ID 不同。</p>
        # @type ResourceId: String
        # @param ResourceGroupId: <p>所属 GPU 资源组 ID。</p>
        # @type ResourceGroupId: String
        # @param State: <p>GPU资源状态，大小写敏感：Delivering（准备中）、Active（已生效）、Isolated（已隔离）、Destroying（释放中）。不返回 Destroyed 和补偿完成的 Failed。</p>
        # @type State: String
        # @param AllocationState: <p>占用状态，大小写敏感：Idle（可领取）、Allocating（领取中）、InUse（使用中）、Returning（归还中）、Unavailable（暂不可用）。不能根据 InstanceId 是否存在判断是否空闲。</p>
        # @type AllocationState: String
        # @param InstanceId: <p>已绑定的最终 AGS 沙箱实例 ID；尚未绑定或未占用时可能不返回。</p>
        # @type InstanceId: String
        # @param ActiveAt: <p>生效时间，未生效时可能不返回。</p>
        # @type ActiveAt: String
        # @param ExpireAt: <p>到期时间，未生效时可能不返回。</p>
        # @type ExpireAt: String
        # @param RenewFlag: <p>续费标记：0 不自动续费，1 自动续费，2 不再续费。</p>
        # @type RenewFlag: Integer
        # @param StatusReason: <p>安全的状态原因标识；空串表示无额外原因，PhysicalUnavailable 表示物理状态不可用，BindingPending 表示绑定身份尚待确认。未知值应作状态确认中处理。</p>
        # @type StatusReason: String

        attr_accessor :ResourceId, :ResourceGroupId, :State, :AllocationState, :InstanceId, :ActiveAt, :ExpireAt, :RenewFlag, :StatusReason

        def initialize(resourceid=nil, resourcegroupid=nil, state=nil, allocationstate=nil, instanceid=nil, activeat=nil, expireat=nil, renewflag=nil, statusreason=nil)
          @ResourceId = resourceid
          @ResourceGroupId = resourcegroupid
          @State = state
          @AllocationState = allocationstate
          @InstanceId = instanceid
          @ActiveAt = activeat
          @ExpireAt = expireat
          @RenewFlag = renewflag
          @StatusReason = statusreason
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @ResourceGroupId = params['ResourceGroupId']
          @State = params['State']
          @AllocationState = params['AllocationState']
          @InstanceId = params['InstanceId']
          @ActiveAt = params['ActiveAt']
          @ExpireAt = params['ExpireAt']
          @RenewFlag = params['RenewFlag']
          @StatusReason = params['StatusReason']
        end
      end

      # GPU 资源组元数据及统计；资源组是管理集合，期限和续费标记逐台保存。
      class GPUResourceGroup < TencentCloud::Common::AbstractModel
        # @param ResourceGroupId: GPU 资源组 ID。
        # @type ResourceGroupId: String
        # @param Name: 资源组名称。
        # @type Name: String
        # @param Spec: 资源组固定规格；已下架规格的已购组仍可查询。
        # @type Spec: :class:`Tencentcloud::Ags.v20250920.models.GPUResourceGroupSpec`
        # @param Statistics: 当前资源统计。
        # @type Statistics: :class:`Tencentcloud::Ags.v20250920.models.GPUResourceGroupStatistics`

        attr_accessor :ResourceGroupId, :Name, :Spec, :Statistics

        def initialize(resourcegroupid=nil, name=nil, spec=nil, statistics=nil)
          @ResourceGroupId = resourcegroupid
          @Name = name
          @Spec = spec
          @Statistics = statistics
        end

        def deserialize(params)
          @ResourceGroupId = params['ResourceGroupId']
          @Name = params['Name']
          unless params['Spec'].nil?
            @Spec = GPUResourceGroupSpec.new
            @Spec.deserialize(params['Spec'])
          end
          unless params['Statistics'].nil?
            @Statistics = GPUResourceGroupStatistics.new
            @Statistics.deserialize(params['Statistics'])
          end
        end
      end

      # 已购买 GPU 资源组的固定规格及展示元数据。
      class GPUResourceGroupSpec < TencentCloud::Common::AbstractModel
        # @param GPUType: <p>GPU 类型标识，例如 5090d。</p>
        # @type GPUType: String
        # @param GPUTypeAlias: <p>GPU 类型展示名称；为空时使用 GPUType 展示。</p>
        # @type GPUTypeAlias: String
        # @param GPUMemoryGiB: <p>单台实例全部 GPU 的总显存，单位 GiB；不需要再乘 GPUNum。0 表示展示元数据未维护。</p>
        # @type GPUMemoryGiB: Integer
        # @param CPU: <p>单台实例 CPU 核数。</p>
        # @type CPU: Integer
        # @param Memory: <p>单台实例主机内存，单位 GiB；不是 GPU 显存。</p>
        # @type Memory: Integer
        # @param GPUNum: <p>单台实例的 GPU 卡数。</p>
        # @type GPUNum: Integer

        attr_accessor :GPUType, :GPUTypeAlias, :GPUMemoryGiB, :CPU, :Memory, :GPUNum

        def initialize(gputype=nil, gputypealias=nil, gpumemorygib=nil, cpu=nil, memory=nil, gpunum=nil)
          @GPUType = gputype
          @GPUTypeAlias = gputypealias
          @GPUMemoryGiB = gpumemorygib
          @CPU = cpu
          @Memory = memory
          @GPUNum = gpunum
        end

        def deserialize(params)
          @GPUType = params['GPUType']
          @GPUTypeAlias = params['GPUTypeAlias']
          @GPUMemoryGiB = params['GPUMemoryGiB']
          @CPU = params['CPU']
          @Memory = params['Memory']
          @GPUNum = params['GPUNum']
        end
      end

      # 组内当前资源统计。可用/占用是额外维度，不能与 StateCounts 相加。
      class GPUResourceGroupStatistics < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>组内当前资源总数，单位台；不含已销毁和补偿完成的失败资源。</p>
        # @type TotalCount: Integer
        # @param AvailableCount: <p>Active、无占用且物理状态当前可领取的资源数量，单位台。</p>
        # @type AvailableCount: Integer
        # @param AllocatedCount: <p>仍被占用或绑定的资源数量，含领取中、使用中及归还未完成，单位台。</p>
        # @type AllocatedCount: Integer
        # @param StateCounts: <p>资源状态计数，四项之和等于本组 TotalCount。</p>
        # @type StateCounts: :class:`Tencentcloud::Ags.v20250920.models.GPUResourceStateCount`

        attr_accessor :TotalCount, :AvailableCount, :AllocatedCount, :StateCounts

        def initialize(totalcount=nil, availablecount=nil, allocatedcount=nil, statecounts=nil)
          @TotalCount = totalcount
          @AvailableCount = availablecount
          @AllocatedCount = allocatedcount
          @StateCounts = statecounts
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @AvailableCount = params['AvailableCount']
          @AllocatedCount = params['AllocatedCount']
          unless params['StateCounts'].nil?
            @StateCounts = GPUResourceStateCount.new
            @StateCounts.deserialize(params['StateCounts'])
          end
        end
      end

      # 当前地域可售 GPU 规格与当前租户可购买额度。
      class GPUResourceSpec < TencentCloud::Common::AbstractModel
        # @param GPUType: <p>GPU 类型标识，例如 5090d。</p>
        # @type GPUType: String
        # @param GPUTypeAlias: <p>GPU 类型展示名称；为空时使用 GPUType 展示。</p>
        # @type GPUTypeAlias: String
        # @param GPUMemoryGiB: <p>单台实例全部 GPU 的总显存，单位 GiB；不需要再乘 GPUNum。0 表示展示元数据未维护。</p>
        # @type GPUMemoryGiB: Integer
        # @param CPU: <p>单台实例 CPU 核数。</p>
        # @type CPU: Integer
        # @param Memory: <p>单台实例主机内存，单位 GiB；不是 GPU 显存。</p>
        # @type Memory: Integer
        # @param GPUNum: <p>单台实例的 GPU 卡数。</p>
        # @type GPUNum: Integer
        # @param AvailableCount: <p>当前可购买数量，单位台，不是卡数；0 表示确认无额度，null 表示额度未知。实际购买时仍会重新校验。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AvailableCount: Integer

        attr_accessor :GPUType, :GPUTypeAlias, :GPUMemoryGiB, :CPU, :Memory, :GPUNum, :AvailableCount

        def initialize(gputype=nil, gputypealias=nil, gpumemorygib=nil, cpu=nil, memory=nil, gpunum=nil, availablecount=nil)
          @GPUType = gputype
          @GPUTypeAlias = gputypealias
          @GPUMemoryGiB = gpumemorygib
          @CPU = cpu
          @Memory = memory
          @GPUNum = gpunum
          @AvailableCount = availablecount
        end

        def deserialize(params)
          @GPUType = params['GPUType']
          @GPUTypeAlias = params['GPUTypeAlias']
          @GPUMemoryGiB = params['GPUMemoryGiB']
          @CPU = params['CPU']
          @Memory = params['Memory']
          @GPUNum = params['GPUNum']
          @AvailableCount = params['AvailableCount']
        end
      end

      # 资源状态计数；四项之和为组内 TotalCount，不含已销毁和补偿完成的失败资源。
      class GPUResourceStateCount < TencentCloud::Common::AbstractModel
        # @param Delivering: <p>准备中的资源数量，单位台。</p>
        # @type Delivering: Integer
        # @param Active: <p>已生效的资源数量，单位台；不等于当前可领取数量。</p>
        # @type Active: Integer
        # @param Isolated: <p>已隔离的资源数量，单位台。</p>
        # @type Isolated: Integer
        # @param Destroying: <p>正在释放的资源数量，单位台。</p>
        # @type Destroying: Integer

        attr_accessor :Delivering, :Active, :Isolated, :Destroying

        def initialize(delivering=nil, active=nil, isolated=nil, destroying=nil)
          @Delivering = delivering
          @Active = active
          @Isolated = isolated
          @Destroying = destroying
        end

        def deserialize(params)
          @Delivering = params['Delivering']
          @Active = params['Active']
          @Isolated = params['Isolated']
          @Destroying = params['Destroying']
        end
      end

      # GetSkillPackageDownloadURL请求参数结构体
      class GetSkillPackageDownloadURLRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>父 Registry ID。</p>
        # @type RegistryId: String
        # @param RecordId: <p>Record ID；必须 AGENT_SKILLS 且 ContentStatus=READY。</p>
        # @type RecordId: String
        # @param VersionId: <p>可选。指定要下载的 Version；与 Label 互斥；均省略时使用 Stable。</p>
        # @type VersionId: String
        # @param Label: <p>可选。指定要下载的 Label 目标；与 VersionId 互斥；均省略时使用 Stable。</p>
        # @type Label: String

        attr_accessor :RegistryId, :RecordId, :VersionId, :Label

        def initialize(registryid=nil, recordid=nil, versionid=nil, label=nil)
          @RegistryId = registryid
          @RecordId = recordid
          @VersionId = versionid
          @Label = label
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          @RecordId = params['RecordId']
          @VersionId = params['VersionId']
          @Label = params['Label']
        end
      end

      # GetSkillPackageDownloadURL返回参数结构体
      class GetSkillPackageDownloadURLResponse < TencentCloud::Common::AbstractModel
        # @param DownloadURL: <p>COS GET 预签名 URL；带 response-content-disposition；默认 TTL 5 分钟；bearer 凭证禁止持久化。</p>
        # @type DownloadURL: String
        # @param ExpireTime: <p>URL 过期时间。</p>
        # @type ExpireTime: String
        # @param SHA256: <p>服务端记录的 SHA-256；下载后应本地自检。</p>
        # @type SHA256: String
        # @param ResolvedVersionId: <p>解析出的 Version ID（Stable Version）。</p>
        # @type ResolvedVersionId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DownloadURL, :ExpireTime, :SHA256, :ResolvedVersionId, :RequestId

        def initialize(downloadurl=nil, expiretime=nil, sha256=nil, resolvedversionid=nil, requestid=nil)
          @DownloadURL = downloadurl
          @ExpireTime = expiretime
          @SHA256 = sha256
          @ResolvedVersionId = resolvedversionid
          @RequestId = requestid
        end

        def deserialize(params)
          @DownloadURL = params['DownloadURL']
          @ExpireTime = params['ExpireTime']
          @SHA256 = params['SHA256']
          @ResolvedVersionId = params['ResolvedVersionId']
          @RequestId = params['RequestId']
        end
      end

      # GetSkillPackageUploadURL请求参数结构体
      class GetSkillPackageUploadURLRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>父 Registry ID。</p>
        # @type RegistryId: String
        # @param RecordId: <p>Record ID。</p>
        # @type RecordId: String
        # @param VersionId: <p>Version ID；格式 <code>rv-</code> + 8 位小写字母/数字。</p>
        # @type VersionId: String

        attr_accessor :RegistryId, :RecordId, :VersionId

        def initialize(registryid=nil, recordid=nil, versionid=nil)
          @RegistryId = registryid
          @RecordId = recordid
          @VersionId = versionid
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          @RecordId = params['RecordId']
          @VersionId = params['VersionId']
        end
      end

      # GetSkillPackageUploadURL返回参数结构体
      class GetSkillPackageUploadURLResponse < TencentCloud::Common::AbstractModel
        # @param Version: <p>Version 详情（Revision 不变）。</p>
        # @type Version: :class:`Tencentcloud::Ags.v20250920.models.CloudRecordVersion`
        # @param UploadURL: <p>新的 COS PUT 预签名 URL。</p>
        # @type UploadURL: String
        # @param ContentStatus: <p>重试后的内容状态。</p>
        # @type ContentStatus: String
        # @param ExpireTime: <p>UploadURL 过期时间。</p>
        # @type ExpireTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Version, :UploadURL, :ContentStatus, :ExpireTime, :RequestId

        def initialize(version=nil, uploadurl=nil, contentstatus=nil, expiretime=nil, requestid=nil)
          @Version = version
          @UploadURL = uploadurl
          @ContentStatus = contentstatus
          @ExpireTime = expiretime
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Version'].nil?
            @Version = CloudRecordVersion.new
            @Version.deserialize(params['Version'])
          end
          @UploadURL = params['UploadURL']
          @ContentStatus = params['ContentStatus']
          @ExpireTime = params['ExpireTime']
          @RequestId = params['RequestId']
        end
      end

      # 资产版本支持的 Harness 引擎与具体版本。HarnessEngine 和 HarnessEngineVersion 原样使用 DescribeHarnessEngineList 返回的选项，两个字段共同确定兼容性。
      class HarnessVersionReference < TencentCloud::Common::AbstractModel
        # @param HarnessEngine: <p>Harness 引擎标识，原样使用 DescribeHarnessEngineList 返回的 HarnessEngine，例如 pi。</p><p>参数格式：必填，1 至 128 字符，区分大小写，不含空白、通配符或范围表达式。与同一对象的 HarnessEngineVersion 共同标识支持的版本。</p>
        # @type HarnessEngine: String
        # @param HarnessEngineVersion: <p>Harness 引擎的具体版本，原样使用 DescribeHarnessEngineList 返回的 HarnessEngineVersion，例如 1.3.0。</p><p>参数格式：必填，1 至 128 字符，区分大小写，不含空白、通配符或版本范围。必须与同一个对象的 HarnessEngine 精确匹配；不能只比较版本号，也不自行拼接标识。</p>
        # @type HarnessEngineVersion: String

        attr_accessor :HarnessEngine, :HarnessEngineVersion

        def initialize(harnessengine=nil, harnessengineversion=nil)
          @HarnessEngine = harnessengine
          @HarnessEngineVersion = harnessengineversion
        end

        def deserialize(params)
          @HarnessEngine = params['HarnessEngine']
          @HarnessEngineVersion = params['HarnessEngineVersion']
        end
      end

      # HTTP GET 探测动作配置
      class HttpGetAction < TencentCloud::Common::AbstractModel
        # @param Path: 路径
        # @type Path: String
        # @param Port: 端口
        # @type Port: Integer
        # @param Scheme: 协议
        # @type Scheme: String

        attr_accessor :Path, :Port, :Scheme

        def initialize(path=nil, port=nil, scheme=nil)
          @Path = path
          @Port = port
          @Scheme = scheme
        end

        def deserialize(params)
          @Path = params['Path']
          @Port = params['Port']
          @Scheme = params['Scheme']
        end
      end

      # 镜像仓库配置
      class ImageRegistryConfig < TencentCloud::Common::AbstractModel
        # @param CredentialId: <p>registry 凭证资源 ID，作为唯一 credential 字段</p>
        # @type CredentialId: String
        # @param NetworkConfig: <p>registry 只能通过用户 VPC 访问时传入</p>
        # @type NetworkConfig: :class:`Tencentcloud::Ags.v20250920.models.ImageRegistryNetworkConfig`

        attr_accessor :CredentialId, :NetworkConfig

        def initialize(credentialid=nil, networkconfig=nil)
          @CredentialId = credentialid
          @NetworkConfig = networkconfig
        end

        def deserialize(params)
          @CredentialId = params['CredentialId']
          unless params['NetworkConfig'].nil?
            @NetworkConfig = ImageRegistryNetworkConfig.new
            @NetworkConfig.deserialize(params['NetworkConfig'])
          end
        end
      end

      # 镜像仓库网络配置
      class ImageRegistryNetworkConfig < TencentCloud::Common::AbstractModel
        # @param VpcId: <p>镜像仓库所在vpc，ImageRegistryNetworkConfig 非空时必填</p>
        # @type VpcId: String
        # @param SubnetId: <p>镜像仓库所在subnet，ImageRegistryNetworkConfig 非空时必填</p>
        # @type SubnetId: String
        # @param SecurityGroupId: <p>可以访问镜像仓库的安全组，ImageRegistryNetworkConfig 非空时必填</p>
        # @type SecurityGroupId: String

        attr_accessor :VpcId, :SubnetId, :SecurityGroupId

        def initialize(vpcid=nil, subnetid=nil, securitygroupid=nil)
          @VpcId = vpcid
          @SubnetId = subnetid
          @SecurityGroupId = securitygroupid
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @SecurityGroupId = params['SecurityGroupId']
        end
      end

      # 镜像卷挂载源配置
      class ImageStorageSource < TencentCloud::Common::AbstractModel
        # @param Reference: <p>镜像地址</p>
        # @type Reference: String
        # @param ImageRegistryType: <p>镜像仓库类型：<code>enterprise</code>、<code>personal</code>。</p>
        # @type ImageRegistryType: String
        # @param SubPath: <p>镜像内部的路径</p>
        # @type SubPath: String
        # @param Digest: <p>镜像 Digest，请求时无需传入</p>
        # @type Digest: String

        attr_accessor :Reference, :ImageRegistryType, :SubPath, :Digest

        def initialize(reference=nil, imageregistrytype=nil, subpath=nil, digest=nil)
          @Reference = reference
          @ImageRegistryType = imageregistrytype
          @SubPath = subpath
          @Digest = digest
        end

        def deserialize(params)
          @Reference = params['Reference']
          @ImageRegistryType = params['ImageRegistryType']
          @SubPath = params['SubPath']
          @Digest = params['Digest']
        end
      end

      # WAA初始化脚本配置
      class InitScript < TencentCloud::Common::AbstractModel
        # @param Type: <p>脚本内容类型。可选值为 powershell、python。未配置时默认为 powershell。使用 python 时，镜像需预装 Python 3。</p><p>枚举值：</p><ul><li>powershell： 脚本内容为powershell，不填写即为默认powershell</li><li>python： 脚本内容为python</li></ul>
        # @type Type: String
        # @param Content: <p>UTF-8 编码的脚本正文，最大 32 KiB（32,768 字节），不能包含空字符（NUL）。启动实例时显式传入空字符串 &quot;&quot; 可禁用本次脚本。</p>
        # @type Content: String
        # @param TimeoutSeconds: <p>脚本执行的超时时间，单位为秒。取值为 1 至 300 的整数，未配置时默认为 300 秒。</p><p>取值范围：[1, 300]</p><p>单位：秒</p>
        # @type TimeoutSeconds: Integer

        attr_accessor :Type, :Content, :TimeoutSeconds

        def initialize(type=nil, content=nil, timeoutseconds=nil)
          @Type = type
          @Content = content
          @TimeoutSeconds = timeoutseconds
        end

        def deserialize(params)
          @Type = params['Type']
          @Content = params['Content']
          @TimeoutSeconds = params['TimeoutSeconds']
        end
      end

      # 文件内容数据信息
      class InlineDataInfo < TencentCloud::Common::AbstractModel
        # @param MimeType: 媒体类型，最大长度 128 字符。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MimeType: String
        # @param Data: Base64 编码数据，最大长度 8192 字符。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: String

        attr_accessor :MimeType, :Data

        def initialize(mimetype=nil, data=nil)
          @MimeType = mimetype
          @Data = data
        end

        def deserialize(params)
          @MimeType = params['MimeType']
          @Data = params['Data']
        end
      end

      # Deployment 管理的 Sandbox Instance 的空闲生命周期配置
      class LifecycleConfiguration < TencentCloud::Common::AbstractModel
        # @param IdleTimeoutSeconds: <p>Sandbox Instance 没有活跃 Deployment 请求或连接后进入 IdleAction 的秒数，必须大于等于 30。</p>
        # @type IdleTimeoutSeconds: Integer
        # @param IdleAction: <p>空闲处理动作。</p><p>枚举值：</p><ul><li>STOP：停止并释放 Sandbox Instance。</li><li>PAUSE：暂停并保留 Sandbox Instance 状态。</li></ul>
        # @type IdleAction: String

        attr_accessor :IdleTimeoutSeconds, :IdleAction

        def initialize(idletimeoutseconds=nil, idleaction=nil)
          @IdleTimeoutSeconds = idletimeoutseconds
          @IdleAction = idleaction
        end

        def deserialize(params)
          @IdleTimeoutSeconds = params['IdleTimeoutSeconds']
          @IdleAction = params['IdleAction']
        end
      end

      # 业务主容器存活探针。仅支持 HTTP GET，配置时必须指定 HttpGet 的路径和端口。配置 LivenessProbe、RestartPolicy 或 RestartConfig 中任一项时，若工具与实例配置合并后的重启策略为 Always（含默认值），必须提供有效的 LivenessProbe。Never 时仅保存探针配置，不执行存活探测。初始延迟、超时、周期以秒计，默认分别为 30、3、10。成功阈值固定为 1，失败阈值默认 3。
      class LivenessProbeConfiguration < TencentCloud::Common::AbstractModel
        # @param HttpGet: <p>HTTP GET 探测配置</p>
        # @type HttpGet: :class:`Tencentcloud::Ags.v20250920.models.HttpGetAction`
        # @param InitialDelaySeconds: <p>业务容器开始运行后，首次存活探测前的等待时间</p><p>取值范围：[1, 2147483647]</p><p>单位：秒</p><p>默认值：30</p>
        # @type InitialDelaySeconds: Integer
        # @param TimeoutSeconds: <p>单次 HTTP 存活探测的超时时间</p><p>取值范围：[1, 2147483647]</p><p>单位：秒</p><p>默认值：3</p><p>填写超过 5 秒的值时，实际按 5 秒执行。</p>
        # @type TimeoutSeconds: Integer
        # @param PeriodSeconds: <p>相邻两次存活探测的时间间隔</p><p>取值范围：[1, 2147483647]</p><p>单位：秒</p><p>默认值：10</p><p>填写小于 10 秒的值时，实际按 10 秒执行。</p>
        # @type PeriodSeconds: Integer
        # @param SuccessThreshold: <p>判定存活探测成功所需的连续成功次数，仅支持 1</p><p>默认值：1</p>
        # @type SuccessThreshold: Integer
        # @param FailureThreshold: <p>判定业务容器存活探测失败所需的连续失败次数</p><p>取值范围：[1, 2147483647]</p><p>默认值：3</p><p>填写 1 或 2 时按 3 次生效。达到阈值后，系统根据重启策略和重启次数上限决定是否重启业务容器。</p>
        # @type FailureThreshold: Integer

        attr_accessor :HttpGet, :InitialDelaySeconds, :TimeoutSeconds, :PeriodSeconds, :SuccessThreshold, :FailureThreshold

        def initialize(httpget=nil, initialdelayseconds=nil, timeoutseconds=nil, periodseconds=nil, successthreshold=nil, failurethreshold=nil)
          @HttpGet = httpget
          @InitialDelaySeconds = initialdelayseconds
          @TimeoutSeconds = timeoutseconds
          @PeriodSeconds = periodseconds
          @SuccessThreshold = successthreshold
          @FailureThreshold = failurethreshold
        end

        def deserialize(params)
          unless params['HttpGet'].nil?
            @HttpGet = HttpGetAction.new
            @HttpGet.deserialize(params['HttpGet'])
          end
          @InitialDelaySeconds = params['InitialDelaySeconds']
          @TimeoutSeconds = params['TimeoutSeconds']
          @PeriodSeconds = params['PeriodSeconds']
          @SuccessThreshold = params['SuccessThreshold']
          @FailureThreshold = params['FailureThreshold']
        end
      end

      # 沙箱工具日志采集相关配置
      class LogConfiguration < TencentCloud::Common::AbstractModel
        # @param CLSConfig: <p>日志推送CLS的配置。</p>
        # @type CLSConfig: :class:`Tencentcloud::Ags.v20250920.models.CLSConfig`
        # @param LogSources: <p>日志源配置</p>
        # @type LogSources: :class:`Tencentcloud::Ags.v20250920.models.LogSources`

        attr_accessor :CLSConfig, :LogSources

        def initialize(clsconfig=nil, logsources=nil)
          @CLSConfig = clsconfig
          @LogSources = logsources
        end

        def deserialize(params)
          unless params['CLSConfig'].nil?
            @CLSConfig = CLSConfig.new
            @CLSConfig.deserialize(params['CLSConfig'])
          end
          unless params['LogSources'].nil?
            @LogSources = LogSources.new
            @LogSources.deserialize(params['LogSources'])
          end
        end
      end

      # 日志源配置
      class LogSources < TencentCloud::Common::AbstractModel
        # @param Files: <p>需要采集的日志文件路径，必须是 /logs/ 目录下的文件，不支持子目录，最大支持 10 个文件。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Files: Array

        attr_accessor :Files

        def initialize(files=nil)
          @Files = files
        end

        def deserialize(params)
          @Files = params['Files']
        end
      end

      # 版本元数据的字符串名称和值。Name 必须非空、小写且在同一 Metadata 数组内唯一；重复名称不允许覆盖。
      class MetadataEntry < TencentCloud::Common::AbstractModel
        # @param Name: <p>元数据名称。</p><p>参数格式：非空小写字符串，同一 Metadata 数组内唯一，不自动转换大小写。重复名称返回 InvalidParameter，即使 Value 相同也拒绝。</p>
        # @type Name: String
        # @param Value: <p>元数据的字符串值。</p><p>参数格式：允许空字符串，保留大小写，不支持嵌套对象、数组、数字、布尔值或 null。publisher 的 Value 为发布者展示名称。</p>
        # @type Value: String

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

      # metadata 项
      class MetadataVar < TencentCloud::Common::AbstractModel
        # @param Name: <p>元数据名</p>
        # @type Name: String
        # @param Value: <p>元数据值</p>
        # @type Value: String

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

      # ModifyDeployment请求参数结构体
      class ModifyDeploymentRequest < TencentCloud::Common::AbstractModel
        # @param DeploymentId: <p>待修改的 Deployment ID。</p>
        # @type DeploymentId: String
        # @param ScalingConfiguration: <p>完整替换伸缩配置；提供时必须包含全部三个成员。</p>
        # @type ScalingConfiguration: :class:`Tencentcloud::Ags.v20250920.models.ScalingConfiguration`
        # @param LifecycleConfiguration: <p>完整替换生命周期配置；提供时必须包含全部两个成员。</p>
        # @type LifecycleConfiguration: :class:`Tencentcloud::Ags.v20250920.models.LifecycleConfiguration`
        # @param Tags: <p>标签</p>
        # @type Tags: Array

        attr_accessor :DeploymentId, :ScalingConfiguration, :LifecycleConfiguration, :Tags

        def initialize(deploymentid=nil, scalingconfiguration=nil, lifecycleconfiguration=nil, tags=nil)
          @DeploymentId = deploymentid
          @ScalingConfiguration = scalingconfiguration
          @LifecycleConfiguration = lifecycleconfiguration
          @Tags = tags
        end

        def deserialize(params)
          @DeploymentId = params['DeploymentId']
          unless params['ScalingConfiguration'].nil?
            @ScalingConfiguration = ScalingConfiguration.new
            @ScalingConfiguration.deserialize(params['ScalingConfiguration'])
          end
          unless params['LifecycleConfiguration'].nil?
            @LifecycleConfiguration = LifecycleConfiguration.new
            @LifecycleConfiguration.deserialize(params['LifecycleConfiguration'])
          end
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

      # ModifyDeployment返回参数结构体
      class ModifyDeploymentResponse < TencentCloud::Common::AbstractModel
        # @param Deployment: <p>修改后的完整 Deployment。</p>
        # @type Deployment: :class:`Tencentcloud::Ags.v20250920.models.Deployment`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Deployment, :RequestId

        def initialize(deployment=nil, requestid=nil)
          @Deployment = deployment
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Deployment'].nil?
            @Deployment = Deployment.new
            @Deployment.deserialize(params['Deployment'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyGPUResourceGroup请求参数结构体
      class ModifyGPUResourceGroupRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGroupId: GPU 资源组 ID，必填、非空，最多 64 字节。
        # @type ResourceGroupId: String
        # @param Name: 新的资源组名称；去除首尾空白后不能为空，最多 128 字节，UTF-8 中文通常占 3 字节。
        # @type Name: String

        attr_accessor :ResourceGroupId, :Name

        def initialize(resourcegroupid=nil, name=nil)
          @ResourceGroupId = resourcegroupid
          @Name = name
        end

        def deserialize(params)
          @ResourceGroupId = params['ResourceGroupId']
          @Name = params['Name']
        end
      end

      # ModifyGPUResourceGroup返回参数结构体
      class ModifyGPUResourceGroupResponse < TencentCloud::Common::AbstractModel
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

      # ModifySession请求参数结构体
      class ModifySessionRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>会话所属的 SessionSpace ID。</p>
        # @type SpaceId: String
        # @param UserId: <p>会话所属的用户 ID。</p>
        # @type UserId: String
        # @param SessionId: <p>待修改的会话 ID。</p>
        # @type SessionId: String
        # @param Title: <p>修改后的会话标题。</p><p>入参限制：本参数可选，最大长度为 255 个字符。</p><p>不传表示保持原会话标题不变，传空字符串表示清空会话标题。Title 与 Metadata 至少传入一项。</p>
        # @type Title: String
        # @param Metadata: <p>修改后的完整会话元数据，以键值对数组形式表示。</p><p>入参限制：本参数可选，最多支持 64 项。Name 不能为空或重复，最大长度为 253 字节；Value 最大长度为 1024 字节，允许为空字符串。Metadata 序列化后的总大小不能超过 64 KiB。</p><p>不传表示保持原 Metadata 不变；传空数组表示清空全部 Metadata；传非空数组表示使用传入内容全量覆盖原 Metadata。Metadata 与 Title 至少传入一项。</p>
        # @type Metadata: Array

        attr_accessor :SpaceId, :UserId, :SessionId, :Title, :Metadata

        def initialize(spaceid=nil, userid=nil, sessionid=nil, title=nil, metadata=nil)
          @SpaceId = spaceid
          @UserId = userid
          @SessionId = sessionid
          @Title = title
          @Metadata = metadata
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @UserId = params['UserId']
          @SessionId = params['SessionId']
          @Title = params['Title']
          unless params['Metadata'].nil?
            @Metadata = []
            params['Metadata'].each do |i|
              metadatavar_tmp = MetadataVar.new
              metadatavar_tmp.deserialize(i)
              @Metadata << metadatavar_tmp
            end
          end
        end
      end

      # ModifySession返回参数结构体
      class ModifySessionResponse < TencentCloud::Common::AbstractModel
        # @param Session: <p>修改后的完整会话信息。</p>
        # @type Session: :class:`Tencentcloud::Ags.v20250920.models.SessionInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Session, :RequestId

        def initialize(session=nil, requestid=nil)
          @Session = session
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Session'].nil?
            @Session = SessionInfo.new
            @Session.deserialize(params['Session'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifySessionSpace请求参数结构体
      class ModifySessionSpaceRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>需要修改的会话空间唯一标识。</p>
        # @type SpaceId: String
        # @param Name: <p>修改后的会话空间名称。</p>
        # @type Name: String
        # @param Description: <p>修改后的会话空间描述。</p>
        # @type Description: String

        attr_accessor :SpaceId, :Name, :Description

        def initialize(spaceid=nil, name=nil, description=nil)
          @SpaceId = spaceid
          @Name = name
          @Description = description
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @Name = params['Name']
          @Description = params['Description']
        end
      end

      # ModifySessionSpace返回参数结构体
      class ModifySessionSpaceResponse < TencentCloud::Common::AbstractModel
        # @param SessionSpace: <p>修改后的会话空间信息。</p>
        # @type SessionSpace: :class:`Tencentcloud::Ags.v20250920.models.SessionSpaceInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SessionSpace, :RequestId

        def initialize(sessionspace=nil, requestid=nil)
          @SessionSpace = sessionspace
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SessionSpace'].nil?
            @SessionSpace = SessionSpaceInfo.new
            @SessionSpace.deserialize(params['SessionSpace'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 沙箱实例存储挂载配置可选项，用于覆盖沙箱工具的存储配置的部分选项，并提供子路径挂载配置。
      class MountOption < TencentCloud::Common::AbstractModel
        # @param Name: 指定沙箱工具中的存储配置名称
        # @type Name: String
        # @param MountPath: 沙箱实例本地挂载路径（可选），默认继承工具中的存储配置
        # @type MountPath: String
        # @param SubPath: 沙箱实例存储挂载子路径（可选）
        # @type SubPath: String
        # @param ReadOnly: 沙箱实例存储挂载读写权限（可选），默认继承工具存储配置
        # @type ReadOnly: Boolean

        attr_accessor :Name, :MountPath, :SubPath, :ReadOnly

        def initialize(name=nil, mountpath=nil, subpath=nil, readonly=nil)
          @Name = name
          @MountPath = mountpath
          @SubPath = subpath
          @ReadOnly = readonly
        end

        def deserialize(params)
          @Name = params['Name']
          @MountPath = params['MountPath']
          @SubPath = params['SubPath']
          @ReadOnly = params['ReadOnly']
        end
      end

      # 沙箱网络配置
      class NetworkConfiguration < TencentCloud::Common::AbstractModel
        # @param NetworkMode: 网络模式（当前支持 PUBLIC, VPC, SANDBOX）
        # @type NetworkMode: String
        # @param VpcConfig: VPC网络相关配置
        # @type VpcConfig: :class:`Tencentcloud::Ags.v20250920.models.VPCConfig`

        attr_accessor :NetworkMode, :VpcConfig

        def initialize(networkmode=nil, vpcconfig=nil)
          @NetworkMode = networkmode
          @VpcConfig = vpcconfig
        end

        def deserialize(params)
          @NetworkMode = params['NetworkMode']
          unless params['VpcConfig'].nil?
            @VpcConfig = VPCConfig.new
            @VpcConfig.deserialize(params['VpcConfig'])
          end
        end
      end

      # OSWorld 内置版本配置
      class OSWorldConfiguration < TencentCloud::Common::AbstractModel
        # @param Version: <p>指定内置 OSWorld 版本</p><p>枚举值：</p><ul><li>osworld1： osworld v1</li><li>osworld2： osworld v2</li></ul><p>默认值：osworld1</p>
        # @type Version: String

        attr_accessor :Version

        def initialize(version=nil)
          @Version = version
        end

        def deserialize(params)
          @Version = params['Version']
        end
      end

      # PauseSandboxInstance请求参数结构体
      class PauseSandboxInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>沙箱实例ID</p>
        # @type InstanceId: String
        # @param Memory: <p>可选。带内存暂停，恢复后保留进程和内存状态。true=带内存；false=仅磁盘；不传=系统默认（当前默认 true，带内存）。</p>
        # @type Memory: Boolean

        attr_accessor :InstanceId, :Memory

        def initialize(instanceid=nil, memory=nil)
          @InstanceId = instanceid
          @Memory = memory
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Memory = params['Memory']
        end
      end

      # PauseSandboxInstance返回参数结构体
      class PauseSandboxInstanceResponse < TencentCloud::Common::AbstractModel
        # @param InstanceStatus: <p>目标沙箱实例当前的状态</p><p>枚举值：</p><ul><li>PAUSING： 正在暂停中</li><li>PAUSED： 已暂停</li><li>PAUSE_FAILED： 暂停失败</li></ul>
        # @type InstanceStatus: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceStatus, :RequestId

        def initialize(instancestatus=nil, requestid=nil)
          @InstanceStatus = instancestatus
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceStatus = params['InstanceStatus']
          @RequestId = params['RequestId']
        end
      end

      # 端口配置
      class PortConfiguration < TencentCloud::Common::AbstractModel
        # @param Name: 端口名
        # @type Name: String
        # @param Port: 端口
        # @type Port: Integer
        # @param Protocol: 协议
        # @type Protocol: String

        attr_accessor :Name, :Port, :Protocol

        def initialize(name=nil, port=nil, protocol=nil)
          @Name = name
          @Port = port
          @Protocol = protocol
        end

        def deserialize(params)
          @Name = params['Name']
          @Port = params['Port']
          @Protocol = params['Protocol']
        end
      end

      # 镜像预热产物
      class PreCacheImage < TencentCloud::Common::AbstractModel
        # @param Image: <p>镜像地址</p>
        # @type Image: String
        # @param ImageDigest: <p>镜像 Digest</p>
        # @type ImageDigest: String
        # @param ImageRegistryType: <p>镜像仓库类型：<code>enterprise</code>、<code>personal</code>、<code>custom</code> 。</p><p>枚举值：</p><ul><li>enterprise： tcr 企业容器镜像服务</li><li>personal： ccr 个人容器镜像服务</li></ul>
        # @type ImageRegistryType: String
        # @param Status: <p>镜像预热状态</p>
        # @type Status: String
        # @param CreateTime: <p>镜像预热创建时间</p>
        # @type CreateTime: String
        # @param PreCacheImageId: <p>镜像预热ID</p>
        # @type PreCacheImageId: String
        # @param SourceType: <p>镜像预热来源</p><p>枚举值：</p><ul><li>AUTO： Sandbox Tool / Instance 自动预热</li><li>EXPLICIT： 手动预热</li><li>TCR_AUTO： TCR自动预热</li></ul>
        # @type SourceType: String
        # @param CachedImageSizeBytes: <p>镜像预热存储大小</p><p>单位：Byte</p>
        # @type CachedImageSizeBytes: Integer
        # @param ReadyTime: <p>镜像预热完成时间</p>
        # @type ReadyTime: String
        # @param LastUsedTime: <p>该预热镜像最近一次被沙箱实例使用时间</p>
        # @type LastUsedTime: String
        # @param IdleTTL: <p>镜像预热闲置过期清理配置</p>
        # @type IdleTTL: String
        # @param ExpireTime: <p>预计镜像预热过期清理时间</p>
        # @type ExpireTime: String
        # @param PreCacheImageRepositoryId: <p>镜像仓库ID</p>
        # @type PreCacheImageRepositoryId: String

        attr_accessor :Image, :ImageDigest, :ImageRegistryType, :Status, :CreateTime, :PreCacheImageId, :SourceType, :CachedImageSizeBytes, :ReadyTime, :LastUsedTime, :IdleTTL, :ExpireTime, :PreCacheImageRepositoryId

        def initialize(image=nil, imagedigest=nil, imageregistrytype=nil, status=nil, createtime=nil, precacheimageid=nil, sourcetype=nil, cachedimagesizebytes=nil, readytime=nil, lastusedtime=nil, idlettl=nil, expiretime=nil, precacheimagerepositoryid=nil)
          @Image = image
          @ImageDigest = imagedigest
          @ImageRegistryType = imageregistrytype
          @Status = status
          @CreateTime = createtime
          @PreCacheImageId = precacheimageid
          @SourceType = sourcetype
          @CachedImageSizeBytes = cachedimagesizebytes
          @ReadyTime = readytime
          @LastUsedTime = lastusedtime
          @IdleTTL = idlettl
          @ExpireTime = expiretime
          @PreCacheImageRepositoryId = precacheimagerepositoryid
        end

        def deserialize(params)
          @Image = params['Image']
          @ImageDigest = params['ImageDigest']
          @ImageRegistryType = params['ImageRegistryType']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @PreCacheImageId = params['PreCacheImageId']
          @SourceType = params['SourceType']
          @CachedImageSizeBytes = params['CachedImageSizeBytes']
          @ReadyTime = params['ReadyTime']
          @LastUsedTime = params['LastUsedTime']
          @IdleTTL = params['IdleTTL']
          @ExpireTime = params['ExpireTime']
          @PreCacheImageRepositoryId = params['PreCacheImageRepositoryId']
        end
      end

      # 预热镜像自动清理策略
      class PreCacheImageCleanupPolicy < TencentCloud::Common::AbstractModel
        # @param CleanupPolicyId: <p>自动清理策略ID</p>
        # @type CleanupPolicyId: String
        # @param Name: <p>自动清理策略名</p>
        # @type Name: String
        # @param Enabled: <p>策略启用配置</p>
        # @type Enabled: Boolean
        # @param RegistryHost: <p>镜像仓库地址</p><p>精准匹配，空串表示不限域名</p>
        # @type RegistryHost: String
        # @param RepoPattern: <p>镜像仓库名</p><p>正则匹配，匹配 命名空间/仓库 完整路径，非锚定子串匹配，语法与 TCR 预热触发器一致；空串表示全部 Repo</p>
        # @type RepoPattern: String
        # @param IdleTTL: <p>闲置过期清理时间</p><p>规范化正数时长，例如 7d</p>
        # @type IdleTTL: String
        # @param CreateTime: <p>策略创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>策略最近更新时间</p>
        # @type UpdateTime: String

        attr_accessor :CleanupPolicyId, :Name, :Enabled, :RegistryHost, :RepoPattern, :IdleTTL, :CreateTime, :UpdateTime

        def initialize(cleanuppolicyid=nil, name=nil, enabled=nil, registryhost=nil, repopattern=nil, idlettl=nil, createtime=nil, updatetime=nil)
          @CleanupPolicyId = cleanuppolicyid
          @Name = name
          @Enabled = enabled
          @RegistryHost = registryhost
          @RepoPattern = repopattern
          @IdleTTL = idlettl
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @CleanupPolicyId = params['CleanupPolicyId']
          @Name = params['Name']
          @Enabled = params['Enabled']
          @RegistryHost = params['RegistryHost']
          @RepoPattern = params['RepoPattern']
          @IdleTTL = params['IdleTTL']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # PreviewRegistryRecord请求参数结构体
      class PreviewRegistryRecordRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>父 Registry ID。</p>
        # @type RegistryId: String
        # @param RecordId: <p>Record ID。</p>
        # @type RecordId: String
        # @param VersionId: <p>可选。指定要预览的目标 Version；与 Label 互斥；均省略时使用 Stable。</p>
        # @type VersionId: String
        # @param Label: <p>可选。指定要预览的目标 Label；与 VersionId 互斥；均省略时使用 Stable。</p>
        # @type Label: String

        attr_accessor :RegistryId, :RecordId, :VersionId, :Label

        def initialize(registryid=nil, recordid=nil, versionid=nil, label=nil)
          @RegistryId = registryid
          @RecordId = recordid
          @VersionId = versionid
          @Label = label
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          @RecordId = params['RecordId']
          @VersionId = params['VersionId']
          @Label = params['Label']
        end
      end

      # PreviewRegistryRecord返回参数结构体
      class PreviewRegistryRecordResponse < TencentCloud::Common::AbstractModel
        # @param PreviewResult: <p>只读元数据预览结果对象（JSON 字符串形式）。字段：StatusCode（远端 HTTP 状态码，必返）、Body（远端响应体截断字符串，必返）、HasUpdate（Boolean，必返；远端内容按 Sync 相同的规范化规则处理后是否与请求 Version 配置不同；Error 非空时固定返回 false，此时不表示远端没有变化）、Error（调用错误信息，可选）。</p>
        # @type PreviewResult: String
        # @param ResolvedVersionId: <p>实际预览的 Version ID（由 VersionId / Label 解析得到）。</p>
        # @type ResolvedVersionId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PreviewResult, :ResolvedVersionId, :RequestId

        def initialize(previewresult=nil, resolvedversionid=nil, requestid=nil)
          @PreviewResult = previewresult
          @ResolvedVersionId = resolvedversionid
          @RequestId = requestid
        end

        def deserialize(params)
          @PreviewResult = params['PreviewResult']
          @ResolvedVersionId = params['ResolvedVersionId']
          @RequestId = params['RequestId']
        end
      end

      # 健康检查探针配置
      class ProbeConfiguration < TencentCloud::Common::AbstractModel
        # @param HttpGet: HTTP GET 探测配置
        # @type HttpGet: :class:`Tencentcloud::Ags.v20250920.models.HttpGetAction`
        # @param ReadyTimeoutMs: 健康检查就绪超时
        # @type ReadyTimeoutMs: Integer
        # @param ProbeTimeoutMs: 健康检查单次探测超时
        # @type ProbeTimeoutMs: Integer
        # @param ProbePeriodMs: 健康检查间隔
        # @type ProbePeriodMs: Integer
        # @param SuccessThreshold: 健康检查成功阈值
        # @type SuccessThreshold: Integer
        # @param FailureThreshold: 健康检查失败阈值
        # @type FailureThreshold: Integer

        attr_accessor :HttpGet, :ReadyTimeoutMs, :ProbeTimeoutMs, :ProbePeriodMs, :SuccessThreshold, :FailureThreshold

        def initialize(httpget=nil, readytimeoutms=nil, probetimeoutms=nil, probeperiodms=nil, successthreshold=nil, failurethreshold=nil)
          @HttpGet = httpget
          @ReadyTimeoutMs = readytimeoutms
          @ProbeTimeoutMs = probetimeoutms
          @ProbePeriodMs = probeperiodms
          @SuccessThreshold = successthreshold
          @FailureThreshold = failurethreshold
        end

        def deserialize(params)
          unless params['HttpGet'].nil?
            @HttpGet = HttpGetAction.new
            @HttpGet.deserialize(params['HttpGet'])
          end
          @ReadyTimeoutMs = params['ReadyTimeoutMs']
          @ProbeTimeoutMs = params['ProbeTimeoutMs']
          @ProbePeriodMs = params['ProbePeriodMs']
          @SuccessThreshold = params['SuccessThreshold']
          @FailureThreshold = params['FailureThreshold']
        end
      end

      # 配额组资源信息
      class QuotaGroupOverview < TencentCloud::Common::AbstractModel
        # @param Tag: <p>配额组关联的标签键值</p>
        # @type Tag: :class:`Tencentcloud::Ags.v20250920.models.Tag`
        # @param Name: <p>配额组名称</p>
        # @type Name: String
        # @param Quota: <p>配额组各资源维度的配额上限</p>
        # @type Quota: :class:`Tencentcloud::Ags.v20250920.models.QuotaResourceInfo`
        # @param Usage: <p>配额组各资源维度的当前用量</p>
        # @type Usage: :class:`Tencentcloud::Ags.v20250920.models.QuotaResourceInfo`
        # @param CreateTime: <p>创建时间</p><p>参数格式：RFC3339 格式</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>最后更新时间</p><p>参数格式：RFC3339 格式</p>
        # @type UpdateTime: String

        attr_accessor :Tag, :Name, :Quota, :Usage, :CreateTime, :UpdateTime

        def initialize(tag=nil, name=nil, quota=nil, usage=nil, createtime=nil, updatetime=nil)
          @Tag = tag
          @Name = name
          @Quota = quota
          @Usage = usage
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          unless params['Tag'].nil?
            @Tag = Tag.new
            @Tag.deserialize(params['Tag'])
          end
          @Name = params['Name']
          unless params['Quota'].nil?
            @Quota = QuotaResourceInfo.new
            @Quota.deserialize(params['Quota'])
          end
          unless params['Usage'].nil?
            @Usage = QuotaResourceInfo.new
            @Usage.deserialize(params['Usage'])
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 主账号资源信息
      class QuotaResourceInfo < TencentCloud::Common::AbstractModel
        # @param SandboxTools: <p>沙箱工具配额或当前用量</p><p>单位：个</p>
        # @type SandboxTools: Integer
        # @param SandboxInstances: <p>沙箱实例配额或当前用量</p><p>单位：个</p>
        # @type SandboxInstances: Integer
        # @param PausedInstances: <p>暂停实例配额或当前用量</p><p>单位：个</p>
        # @type PausedInstances: Integer
        # @param CPUCores: <p>暂停实例配额或当前用量。目前只在主账号中返回</p><p>单位：核</p>
        # @type CPUCores: Float
        # @param MemoryGiB: <p>内存配额或当前用量</p><p>单位：GiB</p>
        # @type MemoryGiB: Float
        # @param PreCacheImageConcurrency: <p>最大镜像预热并发处理数量</p><p>单位：个</p>
        # @type PreCacheImageConcurrency: Integer

        attr_accessor :SandboxTools, :SandboxInstances, :PausedInstances, :CPUCores, :MemoryGiB, :PreCacheImageConcurrency

        def initialize(sandboxtools=nil, sandboxinstances=nil, pausedinstances=nil, cpucores=nil, memorygib=nil, precacheimageconcurrency=nil)
          @SandboxTools = sandboxtools
          @SandboxInstances = sandboxinstances
          @PausedInstances = pausedinstances
          @CPUCores = cpucores
          @MemoryGiB = memorygib
          @PreCacheImageConcurrency = precacheimageconcurrency
        end

        def deserialize(params)
          @SandboxTools = params['SandboxTools']
          @SandboxInstances = params['SandboxInstances']
          @PausedInstances = params['PausedInstances']
          @CPUCores = params['CPUCores']
          @MemoryGiB = params['MemoryGiB']
          @PreCacheImageConcurrency = params['PreCacheImageConcurrency']
        end
      end

      # RejectRegistryRecord请求参数结构体
      class RejectRegistryRecordRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>父 Registry ID。</p>
        # @type RegistryId: String
        # @param RecordId: <p>Record ID。</p>
        # @type RecordId: String
        # @param VersionId: <p>Version ID。</p>
        # @type VersionId: String
        # @param Comment: <p>动作留言；非空。</p>
        # @type Comment: String

        attr_accessor :RegistryId, :RecordId, :VersionId, :Comment

        def initialize(registryid=nil, recordid=nil, versionid=nil, comment=nil)
          @RegistryId = registryid
          @RecordId = recordid
          @VersionId = versionid
          @Comment = comment
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          @RecordId = params['RecordId']
          @VersionId = params['VersionId']
          @Comment = params['Comment']
        end
      end

      # RejectRegistryRecord返回参数结构体
      class RejectRegistryRecordResponse < TencentCloud::Common::AbstractModel
        # @param Version: <p>更新后的 Version。</p>
        # @type Version: :class:`Tencentcloud::Ags.v20250920.models.CloudRecordVersion`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Version, :RequestId

        def initialize(version=nil, requestid=nil)
          @Version = version
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Version'].nil?
            @Version = CloudRecordVersion.new
            @Version.deserialize(params['Version'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 自定义沙箱实例需要调整的 CPU 和内存规格配置。
      # - CPU 配置。例如 2 表示 2 核，2000m 表示 2000 毫核
      # - 内存配置。例如 4Gi 或 4096Mi
      class ResizeResources < TencentCloud::Common::AbstractModel
        # @param CPU: <p>沙箱实例主容器的 CPU 规格。可按核或毫核指定，例如 2 和 2000m 均表示 2 核。</p>
        # @type CPU: String
        # @param Memory: <p>沙箱实例主容器的内存规格。使用 Gi 或 Mi 指定，例如 4Gi 和 4096Mi 均表示 4 GiB。</p>
        # @type Memory: String

        attr_accessor :CPU, :Memory

        def initialize(cpu=nil, memory=nil)
          @CPU = cpu
          @Memory = memory
        end

        def deserialize(params)
          @CPU = params['CPU']
          @Memory = params['Memory']
        end
      end

      # ResizeSandboxInstance请求参数结构体
      class ResizeSandboxInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>待变配的自定义沙箱实例 ID。</p>
        # @type InstanceId: String
        # @param Resources: <p>主容器的目标规格。需同时指定 CPU 和内存。</p>
        # @type Resources: :class:`Tencentcloud::Ags.v20250920.models.ResizeResources`
        # @param PreserveMemory: <p>是否保留进程内存。当前仅支持传入 false，运行中的实例会重启，进程内存不会保留。</p>
        # @type PreserveMemory: Boolean
        # @param ClientToken: <p>用于保证请求幂等性的客户端令牌，区分大小写，最长 64 个字符。重试同一请求时请保持令牌和请求参数不变。</p>
        # @type ClientToken: String

        attr_accessor :InstanceId, :Resources, :PreserveMemory, :ClientToken

        def initialize(instanceid=nil, resources=nil, preservememory=nil, clienttoken=nil)
          @InstanceId = instanceid
          @Resources = resources
          @PreserveMemory = preservememory
          @ClientToken = clienttoken
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['Resources'].nil?
            @Resources = ResizeResources.new
            @Resources.deserialize(params['Resources'])
          end
          @PreserveMemory = params['PreserveMemory']
          @ClientToken = params['ClientToken']
        end
      end

      # ResizeSandboxInstance返回参数结构体
      class ResizeSandboxInstanceResponse < TencentCloud::Common::AbstractModel
        # @param ResizeTaskId: <p>变配任务 ID。返回该 ID 表示请求已受理。将其作为 TaskId 传给 DescribeAsyncTask 可查询执行结果。</p>
        # @type ResizeTaskId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResizeTaskId, :RequestId

        def initialize(resizetaskid=nil, requestid=nil)
          @ResizeTaskId = resizetaskid
          @RequestId = requestid
        end

        def deserialize(params)
          @ResizeTaskId = params['ResizeTaskId']
          @RequestId = params['RequestId']
        end
      end

      # 分辨率配置
      class Resolution < TencentCloud::Common::AbstractModel
        # @param Width: <p>桌面分辨率的宽度，单位为像素。取值范围为 640–4096，含边界。</p><p>单位：像素</p>
        # @type Width: Integer
        # @param Height: <p>桌面分辨率的高度，单位为像素。取值范围为 480–2160，含边界。</p><p>单位：像素</p>
        # @type Height: Integer

        attr_accessor :Width, :Height

        def initialize(width=nil, height=nil)
          @Width = width
          @Height = height
        end

        def deserialize(params)
          @Width = params['Width']
          @Height = params['Height']
        end
      end

      # 资源配置
      class ResourceConfiguration < TencentCloud::Common::AbstractModel
        # @param CPU: <p>cpu 资源量</p>
        # @type CPU: String
        # @param Memory: <p>内存资源量</p>
        # @type Memory: String
        # @param Storage: <p>自定义磁盘大小</p><p>枚举值：</p><ul><li>1Gi： 1Gi</li><li>5Gi： 5Gi</li><li>10Gi： 10Gi</li><li>20Gi： 20Gi</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Storage: String
        # @param GPUResourceGroupId: <p>关联的GPU资源组ID</p>
        # @type GPUResourceGroupId: String

        attr_accessor :CPU, :Memory, :Storage, :GPUResourceGroupId

        def initialize(cpu=nil, memory=nil, storage=nil, gpuresourcegroupid=nil)
          @CPU = cpu
          @Memory = memory
          @Storage = storage
          @GPUResourceGroupId = gpuresourcegroupid
        end

        def deserialize(params)
          @CPU = params['CPU']
          @Memory = params['Memory']
          @Storage = params['Storage']
          @GPUResourceGroupId = params['GPUResourceGroupId']
        end
      end

      # 沙箱自动重启配置，用于设置最大重启次数、重启计数重置间隔和最大基础退避间隔。各字段均为可选，启动实例时按字段覆盖工具配置；未指定的字段继承工具配置或使用服务默认策略。仅在重启策略允许自动重启时生效。
      class RestartConfiguration < TencentCloud::Common::AbstractModel
        # @param MaxRestarts: <p>业务容器连续异常时允许的最大自动重启次数</p><p>取值范围：[0, 2147483647]</p><p>默认值：5</p><p>0 表示不限次数。启动实例时优先继承工具配置。显式启用自动重启且实例和工具均未设置此项时，默认最多重启 5 次。每次判断是否重启前，若距上次记录的重启时间已达到 StableDurationSeconds，则先将重启计数清零。</p>
        # @type MaxRestarts: Integer
        # @param StableDurationSeconds: <p>自动重启计数的重置间隔</p><p>取值范围：[1, 2147483647]</p><p>单位：秒</p><p>判断是否重启时，若距上次记录的重启时间已达到该间隔，则先将重启计数清零。此间隔按经过的时间计算，不要求期间每次探测都成功。实例和工具均未设置时，使用运行节点的配置。</p>
        # @type StableDurationSeconds: Integer
        # @param MaxIntervalSeconds: <p>连续自动重启时基础退避间隔的上限</p><p>取值范围：[1, 2147483647]</p><p>单位：秒</p><p>该上限在加入随机抖动前生效，实际等待时间可能超过该值。初始退避间隔由运行节点配置决定，不受该上限限制。首次重启前若没有历史重启记录，无需等待退避间隔。实例和工具均未设置时，使用运行节点的配置。</p>
        # @type MaxIntervalSeconds: Integer

        attr_accessor :MaxRestarts, :StableDurationSeconds, :MaxIntervalSeconds

        def initialize(maxrestarts=nil, stabledurationseconds=nil, maxintervalseconds=nil)
          @MaxRestarts = maxrestarts
          @StableDurationSeconds = stabledurationseconds
          @MaxIntervalSeconds = maxintervalseconds
        end

        def deserialize(params)
          @MaxRestarts = params['MaxRestarts']
          @StableDurationSeconds = params['StableDurationSeconds']
          @MaxIntervalSeconds = params['MaxIntervalSeconds']
        end
      end

      # ResumeSandboxInstance请求参数结构体
      class ResumeSandboxInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>沙箱实例ID</p>
        # @type InstanceId: String
        # @param Timeout: <p>超时时间，超过这个时间就自动回收实例。支持格式：5m、300s、1h 等，默认 5m。最小 30s，最大 24h</p>
        # @type Timeout: String

        attr_accessor :InstanceId, :Timeout

        def initialize(instanceid=nil, timeout=nil)
          @InstanceId = instanceid
          @Timeout = timeout
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Timeout = params['Timeout']
        end
      end

      # ResumeSandboxInstance返回参数结构体
      class ResumeSandboxInstanceResponse < TencentCloud::Common::AbstractModel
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

      # 沙箱实例结构体信息
      class SandboxInstance < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>沙箱实例唯一标识符</p>
        # @type InstanceId: String
        # @param ToolId: <p>所属沙箱工具 ID</p>
        # @type ToolId: String
        # @param ToolName: <p>所属沙箱工具名称</p>
        # @type ToolName: String
        # @param Status: <p>实例状态：STARTING（启动中）、RUNNING（运行中）、STOPPING（停止中）、STOPPED（已停止）、STOP_FAILED（停止失败）、FAILED（失败状态）、RESIZING（规格配置更新中）</p><p>枚举值：</p><ul><li>STARTING： 启动中</li><li>RUNNING： 运行中</li><li>STOPPING： 停止中</li><li>STOPPED： 已停止</li><li>STOP_FAILED： 停止失败</li><li>FAILED： 失败状态</li><li>RESIZING： 规格配置更新中</li></ul>
        # @type Status: String
        # @param Persistent: <p>是否常驻实例</p>
        # @type Persistent: Boolean
        # @param TimeoutSeconds: <p>超时时间（秒），null 表示无超时设置</p>
        # @type TimeoutSeconds: Integer
        # @param ExpiresAt: <p>过期时间（ISO 8601 格式），null 表示无过期时间</p>
        # @type ExpiresAt: String
        # @param StopReason: <p>停止原因：manual（手动）、timeout（超时）、error（错误）、system（系统），仅在状态为 STOPPED、STOP_FAILED 或 FAILED 时有值。当 provider 停止失败时，状态为 STOP_FAILED，原因为 error</p>
        # @type StopReason: String
        # @param CreateTime: <p>创建时间（ISO 8601 格式）</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间（ISO 8601 格式）</p>
        # @type UpdateTime: String
        # @param MountOptions: <p>存储挂载选项</p>
        # @type MountOptions: Array
        # @param CustomConfiguration: <p>沙箱实例自定义配置</p>
        # @type CustomConfiguration: :class:`Tencentcloud::Ags.v20250920.models.CustomConfigurationDetail`
        # @param ComputerConfiguration: <p>桌面电脑环境类沙箱配置</p>
        # @type ComputerConfiguration: :class:`Tencentcloud::Ags.v20250920.models.ComputerConfiguration`
        # @param NetworkMode: <p>网络模式</p><p>枚举值：</p><ul><li>PUBLIC： 公网访问</li><li>SANDBOX： 无网络</li><li>INTERNAL_SERVICE： 腾讯云内部公共服务</li></ul><p>可以覆盖工具级别的网络配置。但如果一个工具本身就不支持 VPC 网络，那么即便在实例设置里选了 VPC 模式，也是无效的</p>
        # @type NetworkMode: String
        # @param Metadata: <p>沙箱实例元数据</p>
        # @type Metadata: Array
        # @param AuthMode: <p>沙箱访问认证模式</p><p>枚举值：</p><ul><li>DEFAULT： 默认，即 TOKEN 认证</li><li>TOKEN： Token认证，即所有端口访问都需携带TOKEN</li><li>NONE： 免认证，即所有端口访问无需携带TOKEN</li><li>PUBLIC： 公开模式，即ENVD管理端口（49983）访问需携带TOKEN，其他端口无需携带TOKEN</li></ul><p>默认值：DEFAULT</p>
        # @type AuthMode: String
        # @param SubAccountUin: <p>表示发起实例启动并取得该实例的账号 UIN</p>
        # @type SubAccountUin: String

        attr_accessor :InstanceId, :ToolId, :ToolName, :Status, :Persistent, :TimeoutSeconds, :ExpiresAt, :StopReason, :CreateTime, :UpdateTime, :MountOptions, :CustomConfiguration, :ComputerConfiguration, :NetworkMode, :Metadata, :AuthMode, :SubAccountUin

        def initialize(instanceid=nil, toolid=nil, toolname=nil, status=nil, persistent=nil, timeoutseconds=nil, expiresat=nil, stopreason=nil, createtime=nil, updatetime=nil, mountoptions=nil, customconfiguration=nil, computerconfiguration=nil, networkmode=nil, metadata=nil, authmode=nil, subaccountuin=nil)
          @InstanceId = instanceid
          @ToolId = toolid
          @ToolName = toolname
          @Status = status
          @Persistent = persistent
          @TimeoutSeconds = timeoutseconds
          @ExpiresAt = expiresat
          @StopReason = stopreason
          @CreateTime = createtime
          @UpdateTime = updatetime
          @MountOptions = mountoptions
          @CustomConfiguration = customconfiguration
          @ComputerConfiguration = computerconfiguration
          @NetworkMode = networkmode
          @Metadata = metadata
          @AuthMode = authmode
          @SubAccountUin = subaccountuin
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ToolId = params['ToolId']
          @ToolName = params['ToolName']
          @Status = params['Status']
          @Persistent = params['Persistent']
          @TimeoutSeconds = params['TimeoutSeconds']
          @ExpiresAt = params['ExpiresAt']
          @StopReason = params['StopReason']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          unless params['MountOptions'].nil?
            @MountOptions = []
            params['MountOptions'].each do |i|
              mountoption_tmp = MountOption.new
              mountoption_tmp.deserialize(i)
              @MountOptions << mountoption_tmp
            end
          end
          unless params['CustomConfiguration'].nil?
            @CustomConfiguration = CustomConfigurationDetail.new
            @CustomConfiguration.deserialize(params['CustomConfiguration'])
          end
          unless params['ComputerConfiguration'].nil?
            @ComputerConfiguration = ComputerConfiguration.new
            @ComputerConfiguration.deserialize(params['ComputerConfiguration'])
          end
          @NetworkMode = params['NetworkMode']
          unless params['Metadata'].nil?
            @Metadata = []
            params['Metadata'].each do |i|
              metadatavar_tmp = MetadataVar.new
              metadatavar_tmp.deserialize(i)
              @Metadata << metadatavar_tmp
            end
          end
          @AuthMode = params['AuthMode']
          @SubAccountUin = params['SubAccountUin']
        end
      end

      # 沙箱快照
      class SandboxSnapshot < TencentCloud::Common::AbstractModel
        # @param SnapshotId: <p>沙箱快照 ID</p>
        # @type SnapshotId: String
        # @param SnapshotName: <p>沙箱快照名称</p>
        # @type SnapshotName: String
        # @param SourceInstanceId: <p>源沙箱实例 ID，沙箱快照由其派生</p>
        # @type SourceInstanceId: String
        # @param MemoryIncluded: <p>制作快照时是否包含内存状态</p>
        # @type MemoryIncluded: Boolean
        # @param Status: <p>沙箱快照状态</p><p>枚举值：</p><ul><li>ACTIVE： 可用</li><li>DELETING： 删除中</li><li>DELETED： 已删除</li></ul>
        # @type Status: String
        # @param StatusReason: <p>用于说明沙箱快照处于该状态的原因</p>
        # @type StatusReason: String
        # @param Tags: <p>云资源标签</p>
        # @type Tags: Array
        # @param CreateTime: <p>创建时间</p><p>参数格式：ISO8601</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p><p>参数格式：ISO8601</p>
        # @type UpdateTime: String

        attr_accessor :SnapshotId, :SnapshotName, :SourceInstanceId, :MemoryIncluded, :Status, :StatusReason, :Tags, :CreateTime, :UpdateTime

        def initialize(snapshotid=nil, snapshotname=nil, sourceinstanceid=nil, memoryincluded=nil, status=nil, statusreason=nil, tags=nil, createtime=nil, updatetime=nil)
          @SnapshotId = snapshotid
          @SnapshotName = snapshotname
          @SourceInstanceId = sourceinstanceid
          @MemoryIncluded = memoryincluded
          @Status = status
          @StatusReason = statusreason
          @Tags = tags
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @SnapshotId = params['SnapshotId']
          @SnapshotName = params['SnapshotName']
          @SourceInstanceId = params['SourceInstanceId']
          @MemoryIncluded = params['MemoryIncluded']
          @Status = params['Status']
          @StatusReason = params['StatusReason']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 沙箱工具结构体
      class SandboxTool < TencentCloud::Common::AbstractModel
        # @param ToolId: <p>沙箱工具唯一标识符</p>
        # @type ToolId: String
        # @param ToolName: <p>沙箱工具名称，长度 1-50 字符，支持中英文、数字、下划线。同一 AppId 下沙箱工具名称必须唯一</p>
        # @type ToolName: String
        # @param ToolType: <p>沙箱工具类型，取值：browser（浏览器工具）、code-interpreter（代码解释器工具）、computer（计算机控制工具）、mobile（移动设备工具）</p>
        # @type ToolType: String
        # @param Status: <p>沙箱工具状态，取值：CREATING（创建中）、ACTIVE（可用）、DELETING（删除中）、FAILED（失败）</p>
        # @type Status: String
        # @param Description: <p>沙箱工具描述信息，最大长度 200 字符</p>
        # @type Description: String
        # @param Persistent: <p>是否常驻沙箱</p>
        # @type Persistent: Boolean
        # @param DefaultTimeoutSeconds: <p>默认超时时间，支持格式：5m、300s、1h 等，不指定则使用系统默认值（5 分钟）。最大 24 小时</p>
        # @type DefaultTimeoutSeconds: Integer
        # @param NetworkConfiguration: <p>网络配置</p>
        # @type NetworkConfiguration: :class:`Tencentcloud::Ags.v20250920.models.NetworkConfiguration`
        # @param Tags: <p>标签规格，包含资源标签绑定关系。用于为沙箱工具绑定标签，支持多种资源类型的标签绑定</p>
        # @type Tags: Array
        # @param CreateTime: <p>沙箱工具创建时间，格式：ISO8601</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>沙箱工具更新时间，格式：ISO8601</p>
        # @type UpdateTime: String
        # @param RoleArn: <p>沙箱工具绑定角色ARN</p>
        # @type RoleArn: String
        # @param StorageMounts: <p>沙箱工具中实例存储挂载配置</p>
        # @type StorageMounts: Array
        # @param CustomConfiguration: <p>沙箱工具自定义配置</p>
        # @type CustomConfiguration: :class:`Tencentcloud::Ags.v20250920.models.CustomConfigurationDetail`
        # @param LogConfiguration: <p>沙箱工具日志推送相关配置</p>
        # @type LogConfiguration: :class:`Tencentcloud::Ags.v20250920.models.LogConfiguration`
        # @param ComputerConfiguration: <p>桌面电脑环境类沙箱配置</p>
        # @type ComputerConfiguration: :class:`Tencentcloud::Ags.v20250920.models.ComputerConfiguration`
        # @param StatusReason: <p>用于说明沙箱工具处于该状态的原因</p>
        # @type StatusReason: String

        attr_accessor :ToolId, :ToolName, :ToolType, :Status, :Description, :Persistent, :DefaultTimeoutSeconds, :NetworkConfiguration, :Tags, :CreateTime, :UpdateTime, :RoleArn, :StorageMounts, :CustomConfiguration, :LogConfiguration, :ComputerConfiguration, :StatusReason

        def initialize(toolid=nil, toolname=nil, tooltype=nil, status=nil, description=nil, persistent=nil, defaulttimeoutseconds=nil, networkconfiguration=nil, tags=nil, createtime=nil, updatetime=nil, rolearn=nil, storagemounts=nil, customconfiguration=nil, logconfiguration=nil, computerconfiguration=nil, statusreason=nil)
          @ToolId = toolid
          @ToolName = toolname
          @ToolType = tooltype
          @Status = status
          @Description = description
          @Persistent = persistent
          @DefaultTimeoutSeconds = defaulttimeoutseconds
          @NetworkConfiguration = networkconfiguration
          @Tags = tags
          @CreateTime = createtime
          @UpdateTime = updatetime
          @RoleArn = rolearn
          @StorageMounts = storagemounts
          @CustomConfiguration = customconfiguration
          @LogConfiguration = logconfiguration
          @ComputerConfiguration = computerconfiguration
          @StatusReason = statusreason
        end

        def deserialize(params)
          @ToolId = params['ToolId']
          @ToolName = params['ToolName']
          @ToolType = params['ToolType']
          @Status = params['Status']
          @Description = params['Description']
          @Persistent = params['Persistent']
          @DefaultTimeoutSeconds = params['DefaultTimeoutSeconds']
          unless params['NetworkConfiguration'].nil?
            @NetworkConfiguration = NetworkConfiguration.new
            @NetworkConfiguration.deserialize(params['NetworkConfiguration'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @RoleArn = params['RoleArn']
          unless params['StorageMounts'].nil?
            @StorageMounts = []
            params['StorageMounts'].each do |i|
              storagemount_tmp = StorageMount.new
              storagemount_tmp.deserialize(i)
              @StorageMounts << storagemount_tmp
            end
          end
          unless params['CustomConfiguration'].nil?
            @CustomConfiguration = CustomConfigurationDetail.new
            @CustomConfiguration.deserialize(params['CustomConfiguration'])
          end
          unless params['LogConfiguration'].nil?
            @LogConfiguration = LogConfiguration.new
            @LogConfiguration.deserialize(params['LogConfiguration'])
          end
          unless params['ComputerConfiguration'].nil?
            @ComputerConfiguration = ComputerConfiguration.new
            @ComputerConfiguration.deserialize(params['ComputerConfiguration'])
          end
          @StatusReason = params['StatusReason']
        end
      end

      # Deployment 活跃容量配置
      class ScalingConfiguration < TencentCloud::Common::AbstractModel
        # @param MinInstanceCount: <p>活跃 Sandbox Instance 下限，必须大于等于 0。</p>
        # @type MinInstanceCount: Integer
        # @param MaxInstanceCount: <p>活跃 Sandbox Instance 上限，必须大于等于 1，并且不小于 MinInstanceCount。</p>
        # @type MaxInstanceCount: Integer
        # @param MaxInstanceRequestConcurrency: <p>每个活跃 Sandbox Instance 同时持有的 Deployment 请求或连接 Lease 上限，必须大于等于 1。</p>
        # @type MaxInstanceRequestConcurrency: Integer

        attr_accessor :MinInstanceCount, :MaxInstanceCount, :MaxInstanceRequestConcurrency

        def initialize(mininstancecount=nil, maxinstancecount=nil, maxinstancerequestconcurrency=nil)
          @MinInstanceCount = mininstancecount
          @MaxInstanceCount = maxinstancecount
          @MaxInstanceRequestConcurrency = maxinstancerequestconcurrency
        end

        def deserialize(params)
          @MinInstanceCount = params['MinInstanceCount']
          @MaxInstanceCount = params['MaxInstanceCount']
          @MaxInstanceRequestConcurrency = params['MaxInstanceRequestConcurrency']
        end
      end

      # SecurityContext 包含将应用于容器的安全配置。
      class SecurityContext < TencentCloud::Common::AbstractModel
        # @param Privileged: <p>是否开启特权</p><p>默认值：true</p>
        # @type Privileged: Boolean
        # @param Capabilities: <p>Capabilities 指的是可以添加到正在运行的容器中或从中移除的 POSIX capabilities。</p>
        # @type Capabilities: :class:`Tencentcloud::Ags.v20250920.models.Capabilities`

        attr_accessor :Privileged, :Capabilities

        def initialize(privileged=nil, capabilities=nil)
          @Privileged = privileged
          @Capabilities = capabilities
        end

        def deserialize(params)
          @Privileged = params['Privileged']
          unless params['Capabilities'].nil?
            @Capabilities = Capabilities.new
            @Capabilities.deserialize(params['Capabilities'])
          end
        end
      end

      # 会话信息
      class SessionInfo < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>会话 ID。</p>
        # @type SessionId: String
        # @param SpaceId: <p>会话所属空间 ID。</p>
        # @type SpaceId: String
        # @param State: <p>Session 快照状态</p>
        # @type State: :class:`Tencentcloud::Ags.v20250920.models.SessionState`
        # @param Metadata: <p>会话元数据，以键值对数组形式表示。每个元素包含 Metadata 名称和对应值，最多支持 64 项。</p>
        # @type Metadata: Array
        # @param AgentId: <p>Agent ID。</p>
        # @type AgentId: String
        # @param UserId: <p>用户 ID。</p>
        # @type UserId: String
        # @param Title: <p>会话标题。</p>
        # @type Title: String
        # @param EventCount: <p>事件数量。</p>
        # @type EventCount: Integer
        # @param CreateTime: <p>创建时间。</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间。</p>
        # @type UpdateTime: String

        attr_accessor :SessionId, :SpaceId, :State, :Metadata, :AgentId, :UserId, :Title, :EventCount, :CreateTime, :UpdateTime
        extend Gem::Deprecate
        deprecate :AgentId, :none, 2026, 12
        deprecate :AgentId=, :none, 2026, 12

        def initialize(sessionid=nil, spaceid=nil, state=nil, metadata=nil, agentid=nil, userid=nil, title=nil, eventcount=nil, createtime=nil, updatetime=nil)
          @SessionId = sessionid
          @SpaceId = spaceid
          @State = state
          @Metadata = metadata
          @AgentId = agentid
          @UserId = userid
          @Title = title
          @EventCount = eventcount
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @SpaceId = params['SpaceId']
          unless params['State'].nil?
            @State = SessionState.new
            @State.deserialize(params['State'])
          end
          unless params['Metadata'].nil?
            @Metadata = []
            params['Metadata'].each do |i|
              metadatavar_tmp = MetadataVar.new
              metadatavar_tmp.deserialize(i)
              @Metadata << metadatavar_tmp
            end
          end
          @AgentId = params['AgentId']
          @UserId = params['UserId']
          @Title = params['Title']
          @EventCount = params['EventCount']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 描述会话空间的完整信息。会话空间是用户状态、会话和事件的上级资源及隔离边界，同一个会话只能属于一个会话空间。
      class SessionSpaceInfo < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>会话空间唯一标识，由服务端生成，最大长度为 128 个字符。调用方不应自行构造或解析。</p>
        # @type SpaceId: String
        # @param Name: <p>会话空间名称，用于标识会话空间的业务用途，最大长度为 128 个字符。</p>
        # @type Name: String
        # @param Description: <p>会话空间描述，用于说明业务用途和使用范围，最大长度为 512 个字符。为空时该字段可能不返回</p>
        # @type Description: String
        # @param Status: <p>会话空间当前状态。</p><p>枚举值：</p><ul><li>Active： 正常可用</li><li>Deleting： 正在删除</li></ul>
        # @type Status: String
        # @param Default: <p>是否为系统默认会话空间。true 表示默认会话空间，false 表示普通会话空间。默认会话空间不允许删除。</p>
        # @type Default: Boolean
        # @param CreateTime: <p>会话空间创建时间，采用 ISO 8601/RFC 3339 格式。</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>会话空间最后更新时间，采用 ISO 8601/RFC 3339 格式。</p>
        # @type UpdateTime: String

        attr_accessor :SpaceId, :Name, :Description, :Status, :Default, :CreateTime, :UpdateTime

        def initialize(spaceid=nil, name=nil, description=nil, status=nil, default=nil, createtime=nil, updatetime=nil)
          @SpaceId = spaceid
          @Name = name
          @Description = description
          @Status = status
          @Default = default
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @Name = params['Name']
          @Description = params['Description']
          @Status = params['Status']
          @Default = params['Default']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # Session 快照状态
      class SessionState < TencentCloud::Common::AbstractModel
        # @param CustomState: <p>自定义状态 JSON 对象字符串</p>
        # @type CustomState: String

        attr_accessor :CustomState

        def initialize(customstate=nil)
          @CustomState = customstate
        end

        def deserialize(params)
          @CustomState = params['CustomState']
        end
      end

      # StartSandboxInstance请求参数结构体
      class StartSandboxInstanceRequest < TencentCloud::Common::AbstractModel
        # @param ToolId: <p>沙箱工具 ID，与 ToolName 至少有一个要填</p>
        # @type ToolId: String
        # @param ToolName: <p>沙箱工具名称，与 ToolId 至少有一个要填</p>
        # @type ToolName: String
        # @param SourceInstanceId: <p>待克隆的源沙箱 ID</p>
        # @type SourceInstanceId: String
        # @param SnapshotId: <p>待启动的沙箱快照 ID</p>
        # @type SnapshotId: String
        # @param Timeout: <p>超时时间，超过这个时间就自动回收实例。支持格式：5m、300s、1h 等，默认 5m。最小 30s，最大 24h</p>
        # @type Timeout: String
        # @param ClientToken: <p>幂等性 Token，长度不超过 64 字符</p>
        # @type ClientToken: String
        # @param MountOptions: <p>沙箱实例存储挂载配置</p>
        # @type MountOptions: Array
        # @param CustomConfiguration: <p>沙箱实例自定义配置</p>
        # @type CustomConfiguration: :class:`Tencentcloud::Ags.v20250920.models.CustomConfiguration`
        # @param AuthMode: <p>沙箱访问认证模式</p><p>枚举值：</p><ul><li>DEFAULT： 默认，即TOKEN认证</li><li>TOKEN： Token认证，即所有端口访问都需携带Token</li><li>NONE： 免认证，即所有端口访问无需携带Token</li><li>PUBLIC： 公开模式，即ENVD管理端口（49983）访问需携带Token，其他端口无需携带Token</li></ul><p>默认值：DEFAULT</p>
        # @type AuthMode: String
        # @param Metadata: <p>沙箱元数据</p>
        # @type Metadata: Array
        # @param StorageMounts: <p>启动沙箱实例时追加挂载规则，仅支持 volume、cfs、cos、image</p>
        # @type StorageMounts: Array
        # @param StartMode: <p>实例启动模式。DEFAULT：使用原有同步创建流程，为默认值；WAIT_UNTIL_HEALTHY：使用持久化后台创建流程，受理后可能返回 STARTING，需查询实例状态确认最终结果，当前仅支持WAA沙箱和GPU沙箱。</p>
        # @type StartMode: String
        # @param ComputerConfiguration: <p>桌面电脑环境类沙箱配置</p>
        # @type ComputerConfiguration: :class:`Tencentcloud::Ags.v20250920.models.ComputerConfiguration`
        # @param QuotaGroupId: <p>指定配额组</p>
        # @type QuotaGroupId: String

        attr_accessor :ToolId, :ToolName, :SourceInstanceId, :SnapshotId, :Timeout, :ClientToken, :MountOptions, :CustomConfiguration, :AuthMode, :Metadata, :StorageMounts, :StartMode, :ComputerConfiguration, :QuotaGroupId

        def initialize(toolid=nil, toolname=nil, sourceinstanceid=nil, snapshotid=nil, timeout=nil, clienttoken=nil, mountoptions=nil, customconfiguration=nil, authmode=nil, metadata=nil, storagemounts=nil, startmode=nil, computerconfiguration=nil, quotagroupid=nil)
          @ToolId = toolid
          @ToolName = toolname
          @SourceInstanceId = sourceinstanceid
          @SnapshotId = snapshotid
          @Timeout = timeout
          @ClientToken = clienttoken
          @MountOptions = mountoptions
          @CustomConfiguration = customconfiguration
          @AuthMode = authmode
          @Metadata = metadata
          @StorageMounts = storagemounts
          @StartMode = startmode
          @ComputerConfiguration = computerconfiguration
          @QuotaGroupId = quotagroupid
        end

        def deserialize(params)
          @ToolId = params['ToolId']
          @ToolName = params['ToolName']
          @SourceInstanceId = params['SourceInstanceId']
          @SnapshotId = params['SnapshotId']
          @Timeout = params['Timeout']
          @ClientToken = params['ClientToken']
          unless params['MountOptions'].nil?
            @MountOptions = []
            params['MountOptions'].each do |i|
              mountoption_tmp = MountOption.new
              mountoption_tmp.deserialize(i)
              @MountOptions << mountoption_tmp
            end
          end
          unless params['CustomConfiguration'].nil?
            @CustomConfiguration = CustomConfiguration.new
            @CustomConfiguration.deserialize(params['CustomConfiguration'])
          end
          @AuthMode = params['AuthMode']
          unless params['Metadata'].nil?
            @Metadata = []
            params['Metadata'].each do |i|
              metadatavar_tmp = MetadataVar.new
              metadatavar_tmp.deserialize(i)
              @Metadata << metadatavar_tmp
            end
          end
          unless params['StorageMounts'].nil?
            @StorageMounts = []
            params['StorageMounts'].each do |i|
              storagemount_tmp = StorageMount.new
              storagemount_tmp.deserialize(i)
              @StorageMounts << storagemount_tmp
            end
          end
          @StartMode = params['StartMode']
          unless params['ComputerConfiguration'].nil?
            @ComputerConfiguration = ComputerConfiguration.new
            @ComputerConfiguration.deserialize(params['ComputerConfiguration'])
          end
          @QuotaGroupId = params['QuotaGroupId']
        end
      end

      # StartSandboxInstance返回参数结构体
      class StartSandboxInstanceResponse < TencentCloud::Common::AbstractModel
        # @param Instance: <p>创建的沙箱实例完整信息</p>
        # @type Instance: :class:`Tencentcloud::Ags.v20250920.models.SandboxInstance`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Instance, :RequestId

        def initialize(instance=nil, requestid=nil)
          @Instance = instance
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Instance'].nil?
            @Instance = SandboxInstance.new
            @Instance.deserialize(params['Instance'])
          end
          @RequestId = params['RequestId']
        end
      end

      # StopSandboxInstance请求参数结构体
      class StopSandboxInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 沙箱实例ID
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # StopSandboxInstance返回参数结构体
      class StopSandboxInstanceResponse < TencentCloud::Common::AbstractModel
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

      # Volume 真实存储信息；Cos、Cfs 等类型字段必须且只能设置一个
      class Storage < TencentCloud::Common::AbstractModel
        # @param Cos: <p>真实 COS 存储来源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Cos: :class:`Tencentcloud::Ags.v20250920.models.CosSource`
        # @param Cfs: <p>真实 CFS 存储来源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Cfs: :class:`Tencentcloud::Ags.v20250920.models.CfsSource`
        # @param AgentCbs: <p>AgentCBS 配置</p>
        # @type AgentCbs: :class:`Tencentcloud::Ags.v20250920.models.AgentCbsSource`

        attr_accessor :Cos, :Cfs, :AgentCbs

        def initialize(cos=nil, cfs=nil, agentcbs=nil)
          @Cos = cos
          @Cfs = cfs
          @AgentCbs = agentcbs
        end

        def deserialize(params)
          unless params['Cos'].nil?
            @Cos = CosSource.new
            @Cos.deserialize(params['Cos'])
          end
          unless params['Cfs'].nil?
            @Cfs = CfsSource.new
            @Cfs.deserialize(params['Cfs'])
          end
          unless params['AgentCbs'].nil?
            @AgentCbs = AgentCbsSource.new
            @AgentCbs.deserialize(params['AgentCbs'])
          end
        end
      end

      # 沙箱工具中实例存储挂载配置
      class StorageMount < TencentCloud::Common::AbstractModel
        # @param Name: <p>存储挂载配置名称</p>
        # @type Name: String
        # @param StorageSource: <p>存储配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageSource: :class:`Tencentcloud::Ags.v20250920.models.StorageSource`
        # @param MountPath: <p>沙箱实例本地挂载路径</p>
        # @type MountPath: String
        # @param ReadOnly: <p>存储挂载读写权限配置，默认为false</p>
        # @type ReadOnly: Boolean
        # @param Volume: <p>Volume的引用</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Volume: :class:`Tencentcloud::Ags.v20250920.models.VolumeRef`
        # @param VolumeTemplate: <p>VolumeTemplate 的引用以及派生规则</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeTemplate: :class:`Tencentcloud::Ags.v20250920.models.VolumeTemplateRef`

        attr_accessor :Name, :StorageSource, :MountPath, :ReadOnly, :Volume, :VolumeTemplate

        def initialize(name=nil, storagesource=nil, mountpath=nil, readonly=nil, volume=nil, volumetemplate=nil)
          @Name = name
          @StorageSource = storagesource
          @MountPath = mountpath
          @ReadOnly = readonly
          @Volume = volume
          @VolumeTemplate = volumetemplate
        end

        def deserialize(params)
          @Name = params['Name']
          unless params['StorageSource'].nil?
            @StorageSource = StorageSource.new
            @StorageSource.deserialize(params['StorageSource'])
          end
          @MountPath = params['MountPath']
          @ReadOnly = params['ReadOnly']
          unless params['Volume'].nil?
            @Volume = VolumeRef.new
            @Volume.deserialize(params['Volume'])
          end
          unless params['VolumeTemplate'].nil?
            @VolumeTemplate = VolumeTemplateRef.new
            @VolumeTemplate.deserialize(params['VolumeTemplate'])
          end
        end
      end

      # 挂载存储配置
      class StorageSource < TencentCloud::Common::AbstractModel
        # @param Cos: <p>对象存储桶配置</p>
        # @type Cos: :class:`Tencentcloud::Ags.v20250920.models.CosStorageSource`
        # @param Image: <p>镜像卷配置</p>
        # @type Image: :class:`Tencentcloud::Ags.v20250920.models.ImageStorageSource`
        # @param Cfs: <p>文件存储配置</p>
        # @type Cfs: :class:`Tencentcloud::Ags.v20250920.models.CfsStorageSource`
        # @param AgentBucket: <p>AgentBucket 存储配置</p>
        # @type AgentBucket: :class:`Tencentcloud::Ags.v20250920.models.AgentBucketStorageSource`

        attr_accessor :Cos, :Image, :Cfs, :AgentBucket

        def initialize(cos=nil, image=nil, cfs=nil, agentbucket=nil)
          @Cos = cos
          @Image = image
          @Cfs = cfs
          @AgentBucket = agentbucket
        end

        def deserialize(params)
          unless params['Cos'].nil?
            @Cos = CosStorageSource.new
            @Cos.deserialize(params['Cos'])
          end
          unless params['Image'].nil?
            @Image = ImageStorageSource.new
            @Image.deserialize(params['Image'])
          end
          unless params['Cfs'].nil?
            @Cfs = CfsStorageSource.new
            @Cfs.deserialize(params['Cfs'])
          end
          unless params['AgentBucket'].nil?
            @AgentBucket = AgentBucketStorageSource.new
            @AgentBucket.deserialize(params['AgentBucket'])
          end
        end
      end

      # VolumeTemplate 存储规格；Cos、Cfs 等类型字段必须且只能设置一个
      class StorageSpec < TencentCloud::Common::AbstractModel
        # @param Cos: <p>COS 模板存储规格。</p><p>入参限制：StorageType 为 Cos 时使用，与 Cfs、AgentCbs 互斥。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Cos: :class:`Tencentcloud::Ags.v20250920.models.CosSpec`
        # @param Cfs: <p>CFS 模板存储规格。</p><p>入参限制：StorageType 为 Cfs 时使用，与 Cos、AgentCbs 互斥。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Cfs: :class:`Tencentcloud::Ags.v20250920.models.CfsSpec`
        # @param AgentCbs: <p>AgentCBS 模板存储规格。</p><p>入参限制：StorageType 为 AgentCbs 时使用，与 Cos、Cfs 互斥。</p>
        # @type AgentCbs: :class:`Tencentcloud::Ags.v20250920.models.AgentCbsSpec`

        attr_accessor :Cos, :Cfs, :AgentCbs

        def initialize(cos=nil, cfs=nil, agentcbs=nil)
          @Cos = cos
          @Cfs = cfs
          @AgentCbs = agentcbs
        end

        def deserialize(params)
          unless params['Cos'].nil?
            @Cos = CosSpec.new
            @Cos.deserialize(params['Cos'])
          end
          unless params['Cfs'].nil?
            @Cfs = CfsSpec.new
            @Cfs.deserialize(params['Cfs'])
          end
          unless params['AgentCbs'].nil?
            @AgentCbs = AgentCbsSpec.new
            @AgentCbs.deserialize(params['AgentCbs'])
          end
        end
      end

      # SyncRegistryRecord请求参数结构体
      class SyncRegistryRecordRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>父 Registry ID。</p>
        # @type RegistryId: String
        # @param RecordId: <p>Record ID。</p>
        # @type RecordId: String
        # @param VersionId: <p>可选。指定要同步的目标 Version；与 Label 互斥；均省略时使用 Stable。</p>
        # @type VersionId: String
        # @param Label: <p>可选。指定要同步的目标 Label；与 VersionId 互斥；均省略时使用 Stable。Label 在请求开始时只解析一次。</p>
        # @type Label: String
        # @param ChangeLog: <p>可选，最大 4096 字符。若同步创建新 Version，将写入新 Version 的 ChangeLog；省略时保存为空。</p>
        # @type ChangeLog: String

        attr_accessor :RegistryId, :RecordId, :VersionId, :Label, :ChangeLog

        def initialize(registryid=nil, recordid=nil, versionid=nil, label=nil, changelog=nil)
          @RegistryId = registryid
          @RecordId = recordid
          @VersionId = versionid
          @Label = label
          @ChangeLog = changelog
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          @RecordId = params['RecordId']
          @VersionId = params['VersionId']
          @Label = params['Label']
          @ChangeLog = params['ChangeLog']
        end
      end

      # SyncRegistryRecord返回参数结构体
      class SyncRegistryRecordResponse < TencentCloud::Common::AbstractModel
        # @param SyncStatus: <p>同步结果：UNCHANGED（远端无变化）/ VERSION_CREATED（远端有变化，已生成新 Version）/ FAILED（同步失败）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SyncStatus: String
        # @param ResolvedVersionId: <p>作为同步来源解析出的 Version ID（可能由 Label 解析而来）；不为空。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResolvedVersionId: String
        # @param CreatedVersion: <p>SyncStatus=VERSION_CREATED 时返回：本次新建的 Version。</p>
        # @type CreatedVersion: :class:`Tencentcloud::Ags.v20250920.models.CloudRecordVersion`
        # @param Record: <p>SyncStatus=VERSION_CREATED 时返回：同步后的最新 Record。</p>
        # @type Record: :class:`Tencentcloud::Ags.v20250920.models.CloudRecord`
        # @param LastSyncTime: <p>最后一次同步时间，ISO 8601 UTC。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastSyncTime: String
        # @param ErrorCode: <p>失败错误码；SyncStatus=FAILED 时返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorCode: String
        # @param ErrorMessage: <p>失败错误信息；SyncStatus=FAILED 时返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorMessage: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SyncStatus, :ResolvedVersionId, :CreatedVersion, :Record, :LastSyncTime, :ErrorCode, :ErrorMessage, :RequestId

        def initialize(syncstatus=nil, resolvedversionid=nil, createdversion=nil, record=nil, lastsynctime=nil, errorcode=nil, errormessage=nil, requestid=nil)
          @SyncStatus = syncstatus
          @ResolvedVersionId = resolvedversionid
          @CreatedVersion = createdversion
          @Record = record
          @LastSyncTime = lastsynctime
          @ErrorCode = errorcode
          @ErrorMessage = errormessage
          @RequestId = requestid
        end

        def deserialize(params)
          @SyncStatus = params['SyncStatus']
          @ResolvedVersionId = params['ResolvedVersionId']
          unless params['CreatedVersion'].nil?
            @CreatedVersion = CloudRecordVersion.new
            @CreatedVersion.deserialize(params['CreatedVersion'])
          end
          unless params['Record'].nil?
            @Record = CloudRecord.new
            @Record.deserialize(params['Record'])
          end
          @LastSyncTime = params['LastSyncTime']
          @ErrorCode = params['ErrorCode']
          @ErrorMessage = params['ErrorMessage']
          @RequestId = params['RequestId']
        end
      end

      # 标签
      class Tag < TencentCloud::Common::AbstractModel
        # @param Key: 标签键
        # @type Key: String
        # @param Value: 标签值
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

      # UpdatePreCacheImageCleanupPolicy请求参数结构体
      class UpdatePreCacheImageCleanupPolicyRequest < TencentCloud::Common::AbstractModel
        # @param CleanupPolicyId: <p>清理策略ID</p>
        # @type CleanupPolicyId: String
        # @param Name: <p>清理策略名</p>
        # @type Name: String
        # @param RegistryHost: <p>镜像仓库地址</p><p>入参限制：精准匹配，不传或空串表示不限，最多 255 字符</p>
        # @type RegistryHost: String
        # @param RepoPattern: <p>镜像仓库名</p><p>入参限制：正则匹配，最多 256 字符，编译后指令数不超过 128，账号全部启用策略合计不超过 1280。不传或空串表示全部 Repo。</p>
        # @type RepoPattern: String
        # @param IdleTTL: <p>闲置过期时间</p><p>参数格式：正数 m/h/d</p>
        # @type IdleTTL: String
        # @param Enabled: <p>策略启用配置</p><p>枚举值：</p><ul><li>true： 启用策略</li><li>false： 禁用策略</li></ul><p>默认值：true</p>
        # @type Enabled: Boolean

        attr_accessor :CleanupPolicyId, :Name, :RegistryHost, :RepoPattern, :IdleTTL, :Enabled

        def initialize(cleanuppolicyid=nil, name=nil, registryhost=nil, repopattern=nil, idlettl=nil, enabled=nil)
          @CleanupPolicyId = cleanuppolicyid
          @Name = name
          @RegistryHost = registryhost
          @RepoPattern = repopattern
          @IdleTTL = idlettl
          @Enabled = enabled
        end

        def deserialize(params)
          @CleanupPolicyId = params['CleanupPolicyId']
          @Name = params['Name']
          @RegistryHost = params['RegistryHost']
          @RepoPattern = params['RepoPattern']
          @IdleTTL = params['IdleTTL']
          @Enabled = params['Enabled']
        end
      end

      # UpdatePreCacheImageCleanupPolicy返回参数结构体
      class UpdatePreCacheImageCleanupPolicyResponse < TencentCloud::Common::AbstractModel
        # @param CleanupPolicy: <p>清理策略详情</p>
        # @type CleanupPolicy: :class:`Tencentcloud::Ags.v20250920.models.PreCacheImageCleanupPolicy`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CleanupPolicy, :RequestId

        def initialize(cleanuppolicy=nil, requestid=nil)
          @CleanupPolicy = cleanuppolicy
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CleanupPolicy'].nil?
            @CleanupPolicy = PreCacheImageCleanupPolicy.new
            @CleanupPolicy.deserialize(params['CleanupPolicy'])
          end
          @RequestId = params['RequestId']
        end
      end

      # UpdateRegistryRecord请求参数结构体
      class UpdateRegistryRecordRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>Registry ID。</p>
        # @type RegistryId: String
        # @param RecordId: <p>Record ID。</p>
        # @type RecordId: String
        # @param Description: <p>Record 描述，可选。Record 更新模式下允许，允许空字符串清空；Version 创建模式禁止。</p>
        # @type Description: String
        # @param VersionName: <p>新 Version 的展示名，可选。仅 Version 创建模式允许。</p>
        # @type VersionName: String
        # @param ChangeLog: <p>新 Version 的变更原因，最大 4096 字符，可选。仅 Version 创建模式允许。</p>
        # @type ChangeLog: String
        # @param MCPSource: <p>Version 创建模式：现有 Record 的 DescriptorType=MCP 时可提交。</p>
        # @type MCPSource: :class:`Tencentcloud::Ags.v20250920.models.CloudMCPSourceInput`
        # @param AgentSource: <p>Version 创建模式：现有 Record 的 DescriptorType=A2A 或 AGUI 时可提交。</p>
        # @type AgentSource: :class:`Tencentcloud::Ags.v20250920.models.CloudAgentSourceInput`
        # @param SkillSource: <p>Version 创建模式：现有 Record 的 DescriptorType=AGENT_SKILLS 时可提交。</p>
        # @type SkillSource: :class:`Tencentcloud::Ags.v20250920.models.CloudSkillSourceInput`
        # @param CustomDescriptors: <p>Version 创建模式：现有 Record 的 DescriptorType=CUSTOM 时可提交，必须是 JSON object 字符串。</p>
        # @type CustomDescriptors: String
        # @param LabelMutations: <p>Record 更新模式：Label 变更列表，最多 32 条，同一次请求中 Label Name 不可重复。</p>
        # @type LabelMutations: Array
        # @param FileSource: <p>Skill 或 Plugin 后续版本的文件来源。PLUGIN 可使用 FILE 上传新文件，或使用 VERSION 复用同一 Record 的 READY 制品；Skill 仅通过 VERSION 复用现有文件。与其他内容来源互斥。</p><p>VERSION 只提交 Type、SourceVersionId；Metadata 和 SupportedHarnessVersions 由本次请求单独声明，不继承来源版本。</p>
        # @type FileSource: :class:`Tencentcloud::Ags.v20250920.models.CloudFileSourceInput`
        # @param SupportedHarnessVersions: <p>资产版本支持的 Harness 引擎与具体版本列表。每个元素同时包含 HarnessEngine 和 HarnessEngineVersion，取值原样使用 DescribeHarnessEngineList 返回的选项。</p><p>入参限制：最多 128 个元素；两个字段均必填，长度 1～128，区分大小写，不允许空白、通配符或版本范围。按完整配对去重；不接受字符串数组或 null。</p><p>省略或空数组表示未声明兼容性，不表示兼容全部。仅随新 Version 写入，后续修改需创建新 Version。筛选时 supported_harness_engine 与 supported_harness_version 必须同时传入，并在同一元素中精确匹配。</p>
        # @type SupportedHarnessVersions: Array
        # @param Metadata: <p>版本元数据的 Name/Value 对象数组。</p><p>参数格式：每项仅包含必填的 Name、Value 两个字符串字段。Name 非空、小写且数组内唯一，不自动转换；重复 Name 即使 Value 相同也返回 InvalidParameter。Value 允许空字符串，保留大小写；不接受嵌套对象、数组或非字符串值。</p><p>默认值：空数组 []。创建新版本时省略或 [] 均为空，不继承；null、JSON 字符串和原生对象非法。响应按 Name 升序返回，旧 SQL NULL 归一为 []。服务内部使用 map[string]string，数据库 JSON 列保存对象。publisher 表示发布者展示名称；metadata.&lt;key&gt; 按完整小写名称精确筛选，规则不变。</p>
        # @type Metadata: Array

        attr_accessor :RegistryId, :RecordId, :Description, :VersionName, :ChangeLog, :MCPSource, :AgentSource, :SkillSource, :CustomDescriptors, :LabelMutations, :FileSource, :SupportedHarnessVersions, :Metadata

        def initialize(registryid=nil, recordid=nil, description=nil, versionname=nil, changelog=nil, mcpsource=nil, agentsource=nil, skillsource=nil, customdescriptors=nil, labelmutations=nil, filesource=nil, supportedharnessversions=nil, metadata=nil)
          @RegistryId = registryid
          @RecordId = recordid
          @Description = description
          @VersionName = versionname
          @ChangeLog = changelog
          @MCPSource = mcpsource
          @AgentSource = agentsource
          @SkillSource = skillsource
          @CustomDescriptors = customdescriptors
          @LabelMutations = labelmutations
          @FileSource = filesource
          @SupportedHarnessVersions = supportedharnessversions
          @Metadata = metadata
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          @RecordId = params['RecordId']
          @Description = params['Description']
          @VersionName = params['VersionName']
          @ChangeLog = params['ChangeLog']
          unless params['MCPSource'].nil?
            @MCPSource = CloudMCPSourceInput.new
            @MCPSource.deserialize(params['MCPSource'])
          end
          unless params['AgentSource'].nil?
            @AgentSource = CloudAgentSourceInput.new
            @AgentSource.deserialize(params['AgentSource'])
          end
          unless params['SkillSource'].nil?
            @SkillSource = CloudSkillSourceInput.new
            @SkillSource.deserialize(params['SkillSource'])
          end
          @CustomDescriptors = params['CustomDescriptors']
          unless params['LabelMutations'].nil?
            @LabelMutations = []
            params['LabelMutations'].each do |i|
              cloudrecordlabelmutation_tmp = CloudRecordLabelMutation.new
              cloudrecordlabelmutation_tmp.deserialize(i)
              @LabelMutations << cloudrecordlabelmutation_tmp
            end
          end
          unless params['FileSource'].nil?
            @FileSource = CloudFileSourceInput.new
            @FileSource.deserialize(params['FileSource'])
          end
          unless params['SupportedHarnessVersions'].nil?
            @SupportedHarnessVersions = []
            params['SupportedHarnessVersions'].each do |i|
              harnessversionreference_tmp = HarnessVersionReference.new
              harnessversionreference_tmp.deserialize(i)
              @SupportedHarnessVersions << harnessversionreference_tmp
            end
          end
          unless params['Metadata'].nil?
            @Metadata = []
            params['Metadata'].each do |i|
              metadataentry_tmp = MetadataEntry.new
              metadataentry_tmp.deserialize(i)
              @Metadata << metadataentry_tmp
            end
          end
        end
      end

      # UpdateRegistryRecord返回参数结构体
      class UpdateRegistryRecordResponse < TencentCloud::Common::AbstractModel
        # @param Record: <p>更新后的 Record。</p>
        # @type Record: :class:`Tencentcloud::Ags.v20250920.models.CloudRecord`
        # @param Version: <p>Version 创建模式返回：本次创建的新 Version。</p>
        # @type Version: :class:`Tencentcloud::Ags.v20250920.models.CloudRecordVersion`
        # @param UploadURL: <p>Version 创建模式且 SkillSource.Type=TAR_PACKAGE 时返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UploadURL: String
        # @param ExpireTime: <p>Version 创建模式且 SkillSource.Type=TAR_PACKAGE 时返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpireTime: String
        # @param ContentStatus: <p>Version 创建模式且 SkillSource.Type=TAR_PACKAGE 时返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContentStatus: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Record, :Version, :UploadURL, :ExpireTime, :ContentStatus, :RequestId

        def initialize(record=nil, version=nil, uploadurl=nil, expiretime=nil, contentstatus=nil, requestid=nil)
          @Record = record
          @Version = version
          @UploadURL = uploadurl
          @ExpireTime = expiretime
          @ContentStatus = contentstatus
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Record'].nil?
            @Record = CloudRecord.new
            @Record.deserialize(params['Record'])
          end
          unless params['Version'].nil?
            @Version = CloudRecordVersion.new
            @Version.deserialize(params['Version'])
          end
          @UploadURL = params['UploadURL']
          @ExpireTime = params['ExpireTime']
          @ContentStatus = params['ContentStatus']
          @RequestId = params['RequestId']
        end
      end

      # UpdateRegistry请求参数结构体
      class UpdateRegistryRequest < TencentCloud::Common::AbstractModel
        # @param RegistryId: <p>Registry ID。</p>
        # @type RegistryId: String
        # @param Description: <p>新的描述；必填；最长 4096。</p>
        # @type Description: String

        attr_accessor :RegistryId, :Description

        def initialize(registryid=nil, description=nil)
          @RegistryId = registryid
          @Description = description
        end

        def deserialize(params)
          @RegistryId = params['RegistryId']
          @Description = params['Description']
        end
      end

      # UpdateRegistry返回参数结构体
      class UpdateRegistryResponse < TencentCloud::Common::AbstractModel
        # @param Registry: <p>更新后的 Registry 详情。</p>
        # @type Registry: :class:`Tencentcloud::Ags.v20250920.models.CloudRegistry`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Registry, :RequestId

        def initialize(registry=nil, requestid=nil)
          @Registry = registry
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Registry'].nil?
            @Registry = CloudRegistry.new
            @Registry.deserialize(params['Registry'])
          end
          @RequestId = params['RequestId']
        end
      end

      # UpdateSandboxInstance请求参数结构体
      class UpdateSandboxInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>沙箱实例ID</p>
        # @type InstanceId: String
        # @param Timeout: 手动设置实例还需运行多久，如 5m、300s、1h。未传入时保持原设置；传入后从本次设置开始重新计时。仅正在运行、且未设置为永久运行的实例可修改。修改时不会缩短已获得的自动续期时间。
        # @type Timeout: String
        # @param Metadata: 实例元数据。
        # @type Metadata: Array

        attr_accessor :InstanceId, :Timeout, :Metadata

        def initialize(instanceid=nil, timeout=nil, metadata=nil)
          @InstanceId = instanceid
          @Timeout = timeout
          @Metadata = metadata
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Timeout = params['Timeout']
          unless params['Metadata'].nil?
            @Metadata = []
            params['Metadata'].each do |i|
              metadatavar_tmp = MetadataVar.new
              metadatavar_tmp.deserialize(i)
              @Metadata << metadatavar_tmp
            end
          end
        end
      end

      # UpdateSandboxInstance返回参数结构体
      class UpdateSandboxInstanceResponse < TencentCloud::Common::AbstractModel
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

      # UpdateSandboxTool请求参数结构体
      class UpdateSandboxToolRequest < TencentCloud::Common::AbstractModel
        # @param ToolId: <p>沙箱工具ID</p>
        # @type ToolId: String
        # @param Description: <p>沙箱工具描述，最大长度200字符</p>
        # @type Description: String
        # @param NetworkConfiguration: <p>网络配置</p>
        # @type NetworkConfiguration: :class:`Tencentcloud::Ags.v20250920.models.NetworkConfiguration`
        # @param Tags: <p>标签</p>
        # @type Tags: Array
        # @param CustomConfiguration: <p>沙箱工具自定义配置</p>
        # @type CustomConfiguration: :class:`Tencentcloud::Ags.v20250920.models.CustomConfiguration`
        # @param ComputerConfiguration: <p>桌面电脑环境类沙箱配置</p>
        # @type ComputerConfiguration: :class:`Tencentcloud::Ags.v20250920.models.ComputerConfiguration`
        # @param StorageMounts: <p>按挂载名称更新沙箱工具已有镜像卷的镜像来源和镜像内目录。</p><p>入参限制：每项须提供已有镜像卷的 Name，以及 StorageSource.Image 中的 Reference 和 ImageRegistryType。同一请求中的 Name 须唯一。Reference 须包含镜像标签或 SHA-256 摘要。</p><p>取值参考：[{&quot;Name&quot;:&quot;runtime&quot;,&quot;StorageSource&quot;:{&quot;Image&quot;:{&quot;Reference&quot;:&quot;ccr.ccs.tencentyun.com/example/runtime:v2&quot;,&quot;ImageRegistryType&quot;:&quot;personal&quot;,&quot;SubPath&quot;:&quot;assets&quot;}}}]</p><p>省略本参数或传空数组时保留原配置。SubPath 省略时保留原目录，传空字符串时使用镜像根目录，传非空路径时使用指定目录。工具沿用原有 MountPath 和 ReadOnly，镜像摘要由服务解析。</p>
        # @type StorageMounts: Array
        # @param LogConfiguration: 
        # @type LogConfiguration: :class:`Tencentcloud::Ags.v20250920.models.LogConfiguration`

        attr_accessor :ToolId, :Description, :NetworkConfiguration, :Tags, :CustomConfiguration, :ComputerConfiguration, :StorageMounts, :LogConfiguration

        def initialize(toolid=nil, description=nil, networkconfiguration=nil, tags=nil, customconfiguration=nil, computerconfiguration=nil, storagemounts=nil, logconfiguration=nil)
          @ToolId = toolid
          @Description = description
          @NetworkConfiguration = networkconfiguration
          @Tags = tags
          @CustomConfiguration = customconfiguration
          @ComputerConfiguration = computerconfiguration
          @StorageMounts = storagemounts
          @LogConfiguration = logconfiguration
        end

        def deserialize(params)
          @ToolId = params['ToolId']
          @Description = params['Description']
          unless params['NetworkConfiguration'].nil?
            @NetworkConfiguration = NetworkConfiguration.new
            @NetworkConfiguration.deserialize(params['NetworkConfiguration'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          unless params['CustomConfiguration'].nil?
            @CustomConfiguration = CustomConfiguration.new
            @CustomConfiguration.deserialize(params['CustomConfiguration'])
          end
          unless params['ComputerConfiguration'].nil?
            @ComputerConfiguration = ComputerConfiguration.new
            @ComputerConfiguration.deserialize(params['ComputerConfiguration'])
          end
          unless params['StorageMounts'].nil?
            @StorageMounts = []
            params['StorageMounts'].each do |i|
              storagemount_tmp = StorageMount.new
              storagemount_tmp.deserialize(i)
              @StorageMounts << storagemount_tmp
            end
          end
          unless params['LogConfiguration'].nil?
            @LogConfiguration = LogConfiguration.new
            @LogConfiguration.deserialize(params['LogConfiguration'])
          end
        end
      end

      # UpdateSandboxTool返回参数结构体
      class UpdateSandboxToolResponse < TencentCloud::Common::AbstractModel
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

      # UpdateVolume请求参数结构体
      class UpdateVolumeRequest < TencentCloud::Common::AbstractModel
        # @param VolumeId: <p>稳定 Volume ID，格式 vol-xxxxxxxx</p>
        # @type VolumeId: String
        # @param Tags: <p>标签</p>
        # @type Tags: Array
        # @param VolumeName: <p>volume 名称</p><p> 和 VolumeId 二选一</p>
        # @type VolumeName: String

        attr_accessor :VolumeId, :Tags, :VolumeName

        def initialize(volumeid=nil, tags=nil, volumename=nil)
          @VolumeId = volumeid
          @Tags = tags
          @VolumeName = volumename
        end

        def deserialize(params)
          @VolumeId = params['VolumeId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @VolumeName = params['VolumeName']
        end
      end

      # UpdateVolume返回参数结构体
      class UpdateVolumeResponse < TencentCloud::Common::AbstractModel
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

      # UpdateVolumeTemplate请求参数结构体
      class UpdateVolumeTemplateRequest < TencentCloud::Common::AbstractModel
        # @param VolumeTemplateId: <p>稳定 VolumeTemplate ID，格式 volt-xxxxxxxx</p>
        # @type VolumeTemplateId: String
        # @param Tags: <p>标签</p>
        # @type Tags: Array
        # @param DefaultCapacity: <p>默认容量</p>
        # @type DefaultCapacity: String
        # @param VolumeTemplateName: <p>Template 名称</p><p>和VolumeTemplateId 二选一</p>
        # @type VolumeTemplateName: String

        attr_accessor :VolumeTemplateId, :Tags, :DefaultCapacity, :VolumeTemplateName

        def initialize(volumetemplateid=nil, tags=nil, defaultcapacity=nil, volumetemplatename=nil)
          @VolumeTemplateId = volumetemplateid
          @Tags = tags
          @DefaultCapacity = defaultcapacity
          @VolumeTemplateName = volumetemplatename
        end

        def deserialize(params)
          @VolumeTemplateId = params['VolumeTemplateId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @DefaultCapacity = params['DefaultCapacity']
          @VolumeTemplateName = params['VolumeTemplateName']
        end
      end

      # UpdateVolumeTemplate返回参数结构体
      class UpdateVolumeTemplateResponse < TencentCloud::Common::AbstractModel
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

      # 沙箱工具VPC相关配置
      class VPCConfig < TencentCloud::Common::AbstractModel
        # @param SubnetIds: <p>VPC子网ID列表</p>
        # @type SubnetIds: Array
        # @param SecurityGroupIds: <p>安全组ID列表</p>
        # @type SecurityGroupIds: Array

        attr_accessor :SubnetIds, :SecurityGroupIds

        def initialize(subnetids=nil, securitygroupids=nil)
          @SubnetIds = subnetids
          @SecurityGroupIds = securitygroupids
        end

        def deserialize(params)
          @SubnetIds = params['SubnetIds']
          @SecurityGroupIds = params['SecurityGroupIds']
        end
      end

      # 沙箱存储
      class Volume < TencentCloud::Common::AbstractModel
        # @param VolumeId: <p>数据卷唯一标识。</p><p>参数格式：以 vol- 开头，后接 UUID 字符串。</p><p>请使用接口返回的完整 ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeId: String
        # @param VolumeName: <p>Volume 名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeName: String
        # @param AccessMode: <p>数据卷访问模式。</p><p>枚举值：</p><ul><li>ReadWriteOnce： 同一个数据卷同一时间仅允许一个沙箱实例读写挂载。</li><li>ReadWriteMany： 允许多个沙箱实例同时读写挂载同一个数据卷。</li><li>ReadOnlyMany： 允许多个沙箱实例同时只读挂载同一个数据卷。</li></ul><p>访问模式约束同一个数据卷的并发挂载能力。AgentCBS 数据卷使用 ReadWriteOnce。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccessMode: String
        # @param ReclaimPolicy: <p>数据卷回收策略。</p><p>枚举值：</p><ul><li>Retain： 沙箱实例停止后保留数据卷。</li><li>Delete： 沙箱实例停止后自动删除模板派生的 ReadWriteOnce 数据卷记录；不会删除 COS/CFS 底层数据。</li></ul><p>独立创建的数据卷使用 Retain；模板派生数据卷继承模板策略。ReadWriteMany 和 ReadOnlyMany 数据卷不会因单个实例停止而自动回收。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReclaimPolicy: String
        # @param Status: <p>数据卷生命周期状态。</p><p>枚举值：</p><ul><li>CREATING： 创建中。</li><li>ACTIVE： 可供引用和挂载。</li><li>DELETING： 删除中。</li><li>DELETED： 已删除。</li><li>FAILED： 创建失败。</li></ul><p>该字段不区分已挂载和未挂载；ReadWriteOnce 数据卷的当前挂载实例见 MountedInstanceId。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param StorageType: <p>数据卷存储类型。</p><p>枚举值：</p><ul><li>Cos： COS 对象存储。</li><li>Cfs： CFS 文件存储，包含 AgentCFS。</li><li>AgentCbs： AgentCBS 数据盘。</li></ul><p>Storage 中的对应成员与该值一致。AgentCFS 使用 Cfs 类型。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageType: String
        # @param Storage: <p>真实存储信息；内部类型字段与 StorageType 一致</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Storage: :class:`Tencentcloud::Ags.v20250920.models.Storage`
        # @param VolumeTemplateId: <p>派生数据卷的来源存储模板 ID。</p><p>参数格式：volt-xxxxxxxx。</p><p>仅模板派生的数据卷返回；独立创建的数据卷不返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeTemplateId: String
        # @param ReuseKey: <p>模板派生数据卷实际使用的复用键。</p><p>与来源模板共同标识派生卷的复用身份，独立创建的数据卷不返回。未显式指定复用键时，ReadWriteOnce 使用系统生成的唯一键，ReadWriteMany 和 ReadOnlyMany 使用 <code>__shared__</code>。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReuseKey: String
        # @param Capacity: <p>AgentCBS 数据盘容量。</p><p>参数格式：正整数后接 Gi，不包含前导零。</p><p>仅 AgentCbs 类型使用该字段；COS/CFS 数据卷不返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Capacity: String
        # @param Tags: <p>Standalone 自有标签；派生 Volume 投影模板标签</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param CreatedAt: <p>数据卷创建时间。</p><p>参数格式：UTC 时间，格式为 YYYY-MM-DDTHH:mm:ssZ。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedAt: String
        # @param UpdatedAt: <p>数据卷更新时间。</p><p>参数格式：UTC 时间，格式为 YYYY-MM-DDTHH:mm:ssZ。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdatedAt: String
        # @param StorageRoleArn: <p>数据卷预留的存储访问角色 ARN。</p><p>当前仅保存并返回该配置，不作为数据卷存储凭证来源；实际凭证仍使用 SandboxTool.RoleArn。未配置时不返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageRoleArn: String
        # @param MountedInstanceId: <p>当前挂载该 ReadWriteOnce 数据卷的沙箱实例 ID。</p><p>未挂载或访问模式不是 ReadWriteOnce 时不返回。</p>
        # @type MountedInstanceId: String

        attr_accessor :VolumeId, :VolumeName, :AccessMode, :ReclaimPolicy, :Status, :StorageType, :Storage, :VolumeTemplateId, :ReuseKey, :Capacity, :Tags, :CreatedAt, :UpdatedAt, :StorageRoleArn, :MountedInstanceId

        def initialize(volumeid=nil, volumename=nil, accessmode=nil, reclaimpolicy=nil, status=nil, storagetype=nil, storage=nil, volumetemplateid=nil, reusekey=nil, capacity=nil, tags=nil, createdat=nil, updatedat=nil, storagerolearn=nil, mountedinstanceid=nil)
          @VolumeId = volumeid
          @VolumeName = volumename
          @AccessMode = accessmode
          @ReclaimPolicy = reclaimpolicy
          @Status = status
          @StorageType = storagetype
          @Storage = storage
          @VolumeTemplateId = volumetemplateid
          @ReuseKey = reusekey
          @Capacity = capacity
          @Tags = tags
          @CreatedAt = createdat
          @UpdatedAt = updatedat
          @StorageRoleArn = storagerolearn
          @MountedInstanceId = mountedinstanceid
        end

        def deserialize(params)
          @VolumeId = params['VolumeId']
          @VolumeName = params['VolumeName']
          @AccessMode = params['AccessMode']
          @ReclaimPolicy = params['ReclaimPolicy']
          @Status = params['Status']
          @StorageType = params['StorageType']
          unless params['Storage'].nil?
            @Storage = Storage.new
            @Storage.deserialize(params['Storage'])
          end
          @VolumeTemplateId = params['VolumeTemplateId']
          @ReuseKey = params['ReuseKey']
          @Capacity = params['Capacity']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
          @StorageRoleArn = params['StorageRoleArn']
          @MountedInstanceId = params['MountedInstanceId']
        end
      end

      # 对 Volume 的引用，其中 Name 或 Id 之一必须不为空
      class VolumeRef < TencentCloud::Common::AbstractModel
        # @param VolumeName: <p>Volume 名称；服务端在当前认证 AppId 下解析为稳定 VolumeId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeName: String
        # @param VolumeId: <p>稳定 Volume ID，格式 vol-xxxxxxxx</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeId: String

        attr_accessor :VolumeName, :VolumeId

        def initialize(volumename=nil, volumeid=nil)
          @VolumeName = volumename
          @VolumeId = volumeid
        end

        def deserialize(params)
          @VolumeName = params['VolumeName']
          @VolumeId = params['VolumeId']
        end
      end

      # 沙箱存储模板
      class VolumeTemplate < TencentCloud::Common::AbstractModel
        # @param VolumeTemplateId: <p>存储模板 ID。</p><p>参数格式：volt-xxxxxxxx。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeTemplateId: String
        # @param VolumeTemplateName: <p>存储模板名称。</p><p>参数格式：仅支持小写字母、数字、连字符（-）和下划线（_），且必须以小写字母或数字开头。</p><p>入参限制：长度为 1～128 个字符；同一账号内未删除的模板名称不可重复。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeTemplateName: String
        # @param AccessMode: <p>派生数据卷的访问模式。</p><p>入参限制：AgentCBS 仅支持 ReadWriteOnce。</p><p>枚举值：</p><ul><li>ReadWriteOnce： 同一数据卷同一时间仅允许一个沙箱实例挂载，可读写。</li><li>ReadWriteMany： 支持多个沙箱实例读写。</li><li>ReadOnlyMany： 支持多个沙箱实例只读挂载。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccessMode: String
        # @param ReclaimPolicy: <p>派生数据卷的回收策略。</p><p>入参限制：AgentCBS 仅支持 Retain。</p><p>枚举值：</p><ul><li>Retain： 实例停止后保留数据卷。</li><li>Delete： 实例停止后回收其使用的派生 ReadWriteOnce 数据卷记录，不删除 COS/CFS 中的实际数据。</li></ul><p>ReadWriteMany 和 ReadOnlyMany 数据卷不随单个实例停止自动回收。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReclaimPolicy: String
        # @param Status: <p>存储模板状态。</p><p>枚举值：</p><ul><li>CREATING： 创建中。</li><li>ACTIVE： 可用。</li><li>DELETING： 删除中。</li><li>FAILED： 创建失败。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param StorageSpec: <p>存储模板的存储规格。</p><p>入参限制：Cos、Cfs、AgentCbs 必须且只能设置一个，并与 StorageType 对应。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageSpec: :class:`Tencentcloud::Ags.v20250920.models.StorageSpec`
        # @param StorageType: <p>存储类型。</p><p>入参限制：StorageSpec 中对应类型的字段必须与本字段一致。</p><p>枚举值：</p><ul><li>Cos： COS 对象存储。</li><li>Cfs： CFS 文件存储。</li><li>AgentCbs： AgentCBS 数据盘。</li></ul><p>Agent CFS 同样使用 Cfs 类型。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageType: String
        # @param VolumeNamePattern: <p>派生数据卷的名称模板。</p><p>参数格式：支持 ${reuse_key} 变量，不支持其他变量。新建模板的派生卷名称为“模板名称-替换复用键后的名称模板”。</p><p>入参限制：最长 256 个字符。新建存储模板时必须且只能包含一次 ${reuse_key}；最终派生的数据卷名称不得超过 128 个字符。</p><p>历史模板仍兼容原有命名规则。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeNamePattern: String
        # @param DefaultCapacity: <p>AgentCBS 模板的兼容容量字段。</p><p>参数格式：AgentCBS 容量使用无前导零的正整数加 Gi 后缀。</p><p>入参限制：创建 AgentCBS 模板时应使用 StorageSpec.AgentCbs.Capacity；同时填写本字段时，两者必须一致。</p><p>更新时可通过本字段调整模板容量，仅影响此后新生成的数据卷，复用已有数据卷时容量不变。COS/CFS 不使用本字段限制容量。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultCapacity: String
        # @param StorageRoleArn: <p>预留的存储访问角色 ARN。</p><p>入参限制：AgentCBS 不支持填写本字段。</p><p>当前不作为挂载鉴权角色的来源。COS 挂载使用沙箱工具的 RoleArn。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageRoleArn: String
        # @param Tags: <p>存储模板的资源标签。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param CreatedAt: <p>存储模板创建时间。</p><p>参数格式：采用 UTC 时间，格式为 YYYY-MM-DDTHH:mm:ssZ。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedAt: String
        # @param UpdatedAt: <p>存储模板更新时间。</p><p>参数格式：采用 UTC 时间，格式为 YYYY-MM-DDTHH:mm:ssZ。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdatedAt: String

        attr_accessor :VolumeTemplateId, :VolumeTemplateName, :AccessMode, :ReclaimPolicy, :Status, :StorageSpec, :StorageType, :VolumeNamePattern, :DefaultCapacity, :StorageRoleArn, :Tags, :CreatedAt, :UpdatedAt

        def initialize(volumetemplateid=nil, volumetemplatename=nil, accessmode=nil, reclaimpolicy=nil, status=nil, storagespec=nil, storagetype=nil, volumenamepattern=nil, defaultcapacity=nil, storagerolearn=nil, tags=nil, createdat=nil, updatedat=nil)
          @VolumeTemplateId = volumetemplateid
          @VolumeTemplateName = volumetemplatename
          @AccessMode = accessmode
          @ReclaimPolicy = reclaimpolicy
          @Status = status
          @StorageSpec = storagespec
          @StorageType = storagetype
          @VolumeNamePattern = volumenamepattern
          @DefaultCapacity = defaultcapacity
          @StorageRoleArn = storagerolearn
          @Tags = tags
          @CreatedAt = createdat
          @UpdatedAt = updatedat
        end

        def deserialize(params)
          @VolumeTemplateId = params['VolumeTemplateId']
          @VolumeTemplateName = params['VolumeTemplateName']
          @AccessMode = params['AccessMode']
          @ReclaimPolicy = params['ReclaimPolicy']
          @Status = params['Status']
          unless params['StorageSpec'].nil?
            @StorageSpec = StorageSpec.new
            @StorageSpec.deserialize(params['StorageSpec'])
          end
          @StorageType = params['StorageType']
          @VolumeNamePattern = params['VolumeNamePattern']
          @DefaultCapacity = params['DefaultCapacity']
          @StorageRoleArn = params['StorageRoleArn']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
        end
      end

      # 对 VolumeTemplate 的引用
      class VolumeTemplateRef < TencentCloud::Common::AbstractModel
        # @param VolumeTemplateName: <p>VolumeTemplate 名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeTemplateName: String
        # @param ReuseKey: <p>复用键，可为字面量或 ${metadata.xxx}</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReuseKey: String

        attr_accessor :VolumeTemplateName, :ReuseKey

        def initialize(volumetemplatename=nil, reusekey=nil)
          @VolumeTemplateName = volumetemplatename
          @ReuseKey = reusekey
        end

        def deserialize(params)
          @VolumeTemplateName = params['VolumeTemplateName']
          @ReuseKey = params['ReuseKey']
        end
      end

      # waa自定义配置项
      class WAAConfiguration < TencentCloud::Common::AbstractModel
        # @param ImageId: <p>自定义waa镜像ID</p>
        # @type ImageId: String
        # @param Resolution: <p>WAA 沙箱的桌面分辨率配置，单位为像素。</p>
        # @type Resolution: :class:`Tencentcloud::Ags.v20250920.models.Resolution`
        # @param InitScript: <p>WAA 沙箱实例的一次性初始化脚本，在实例交付前执行。</p>
        # @type InitScript: :class:`Tencentcloud::Ags.v20250920.models.InitScript`

        attr_accessor :ImageId, :Resolution, :InitScript

        def initialize(imageid=nil, resolution=nil, initscript=nil)
          @ImageId = imageid
          @Resolution = resolution
          @InitScript = initscript
        end

        def deserialize(params)
          @ImageId = params['ImageId']
          unless params['Resolution'].nil?
            @Resolution = Resolution.new
            @Resolution.deserialize(params['Resolution'])
          end
          unless params['InitScript'].nil?
            @InitScript = InitScript.new
            @InitScript.deserialize(params['InitScript'])
          end
        end
      end

    end
  end
end

