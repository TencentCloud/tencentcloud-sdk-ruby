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
  module Trro
    module V20220325
      # 标注上下文
      class AnnotationContext < TencentCloud::Common::AbstractModel
        # @param TaskGoal: <p>任务目标（整段视频的总目标）</p>
        # @type TaskGoal: String
        # @param KeyObjects: <p>关键物体列表</p>
        # @type KeyObjects: Array
        # @param AtomicVerbs: <p>原子动词参考列表</p>
        # @type AtomicVerbs: Array

        attr_accessor :TaskGoal, :KeyObjects, :AtomicVerbs

        def initialize(taskgoal=nil, keyobjects=nil, atomicverbs=nil)
          @TaskGoal = taskgoal
          @KeyObjects = keyobjects
          @AtomicVerbs = atomicverbs
        end

        def deserialize(params)
          @TaskGoal = params['TaskGoal']
          @KeyObjects = params['KeyObjects']
          @AtomicVerbs = params['AtomicVerbs']
        end
      end

      # BatchDeleteDevices请求参数结构体
      class BatchDeleteDevicesRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 目标删除设备所属项目ID
        # @type ProjectId: String
        # @param DeviceIds: 目标删除设备的设备ID数组
        # @type DeviceIds: Array

        attr_accessor :ProjectId, :DeviceIds

        def initialize(projectid=nil, deviceids=nil)
          @ProjectId = projectid
          @DeviceIds = deviceids
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @DeviceIds = params['DeviceIds']
        end
      end

      # BatchDeleteDevices返回参数结构体
      class BatchDeleteDevicesResponse < TencentCloud::Common::AbstractModel
        # @param FailedDeviceIds: 删除失败的设备ID列表
        # @type FailedDeviceIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FailedDeviceIds, :RequestId

        def initialize(faileddeviceids=nil, requestid=nil)
          @FailedDeviceIds = faileddeviceids
          @RequestId = requestid
        end

        def deserialize(params)
          @FailedDeviceIds = params['FailedDeviceIds']
          @RequestId = params['RequestId']
        end
      end

      # BatchDeletePolicy请求参数结构体
      class BatchDeletePolicyRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 删除权限配置的项目ID
        # @type ProjectId: String
        # @param RemoteDeviceIds: 删除权限配置的远端设备ID列表
        # @type RemoteDeviceIds: Array
        # @param PolicyMode: 删除权限配置的权限模式, black为黑名单，white为白名单
        # @type PolicyMode: String

        attr_accessor :ProjectId, :RemoteDeviceIds, :PolicyMode

        def initialize(projectid=nil, remotedeviceids=nil, policymode=nil)
          @ProjectId = projectid
          @RemoteDeviceIds = remotedeviceids
          @PolicyMode = policymode
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @RemoteDeviceIds = params['RemoteDeviceIds']
          @PolicyMode = params['PolicyMode']
        end
      end

      # BatchDeletePolicy返回参数结构体
      class BatchDeletePolicyResponse < TencentCloud::Common::AbstractModel
        # @param FailedRemoteDeviceIds: 删除权限配置失败的远端设备ID列表
        # @type FailedRemoteDeviceIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FailedRemoteDeviceIds, :RequestId

        def initialize(failedremotedeviceids=nil, requestid=nil)
          @FailedRemoteDeviceIds = failedremotedeviceids
          @RequestId = requestid
        end

        def deserialize(params)
          @FailedRemoteDeviceIds = params['FailedRemoteDeviceIds']
          @RequestId = params['RequestId']
        end
      end

      # 批量输入源
      class BatchS3SourceInfo < TencentCloud::Common::AbstractModel
        # @param Bucket: <p>存储桶名称</p>
        # @type Bucket: String
        # @param Endpoint: <p>存储服务地址</p>
        # @type Endpoint: String
        # @param Region: <p>存储区域</p>
        # @type Region: String
        # @param Prefix: <p>视频目录前缀，如 video/，仅列举视频文件</p>
        # @type Prefix: String
        # @param Secret: <p>访问凭证，需对该桶有读取权限</p>
        # @type Secret: :class:`Tencentcloud::Trro.v20220325.models.SecretInfo`
        # @param Filter: <p>文件名正则过滤规则，仅文件名匹配的文件会处理，不传不过滤</p>
        # @type Filter: String
        # @param IsCos: <p>是否腾讯云 COS：1 是，0 否。使用腾讯云 COS 时必须传 1</p><p>取值范围：[0, 1]</p>
        # @type IsCos: Integer

        attr_accessor :Bucket, :Endpoint, :Region, :Prefix, :Secret, :Filter, :IsCos

        def initialize(bucket=nil, endpoint=nil, region=nil, prefix=nil, secret=nil, filter=nil, iscos=nil)
          @Bucket = bucket
          @Endpoint = endpoint
          @Region = region
          @Prefix = prefix
          @Secret = secret
          @Filter = filter
          @IsCos = iscos
        end

        def deserialize(params)
          @Bucket = params['Bucket']
          @Endpoint = params['Endpoint']
          @Region = params['Region']
          @Prefix = params['Prefix']
          unless params['Secret'].nil?
            @Secret = SecretInfo.new
            @Secret.deserialize(params['Secret'])
          end
          @Filter = params['Filter']
          @IsCos = params['IsCos']
        end
      end

      # BoundLicenses请求参数结构体
      class BoundLicensesRequest < TencentCloud::Common::AbstractModel
        # @param Count: license数量
        # @type Count: Integer
        # @param DeviceId: 设备id
        # @type DeviceId: String
        # @param ProjectId: 项目ID
        # @type ProjectId: String

        attr_accessor :Count, :DeviceId, :ProjectId

        def initialize(count=nil, deviceid=nil, projectid=nil)
          @Count = count
          @DeviceId = deviceid
          @ProjectId = projectid
        end

        def deserialize(params)
          @Count = params['Count']
          @DeviceId = params['DeviceId']
          @ProjectId = params['ProjectId']
        end
      end

      # BoundLicenses返回参数结构体
      class BoundLicensesResponse < TencentCloud::Common::AbstractModel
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

      # 回调配置
      class CallbackInfo < TencentCloud::Common::AbstractModel
        # @param Url: <p>回调地址</p>
        # @type Url: String
        # @param Secret: <p>回调签名密钥，用于回调请求的签名校验</p>
        # @type Secret: String

        attr_accessor :Url, :Secret

        def initialize(url=nil, secret=nil)
          @Url = url
          @Secret = secret
        end

        def deserialize(params)
          @Url = params['Url']
          @Secret = params['Secret']
        end
      end

      # 云端录制文件上传到云存储的参数（对象存储cos）
      class CloudStorage < TencentCloud::Common::AbstractModel
        # @param Vendor: 腾讯云对象存储COS以及第三方云存储账号信息
        # 0：腾讯云对象存储 COS
        # 1：AWS
        # 【注意】目前第三方云存储仅支持AWS，更多第三方云存储陆续支持中
        # 示例值：0
        # @type Vendor: Integer
        # @param Region: 腾讯云对象存储的[地域信息]（https://cloud.tencent.com/document/product/436/6224#.E5.9C.B0.E5.9F.9F）。
        # 示例值：cn-shanghai-1

        # AWS S3[地域信息]（https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-regions-availability-zones.html#concepts-regions）
        # 示例值：ap-shanghai(cos, 具体参考云存储厂商支持的地域)
        # @type Region: String
        # @param Bucket: 云存储桶名称。
        # @type Bucket: String
        # @param AccessKey: 云存储的access_key账号信息。
        # 若存储至腾讯云对象存储COS，请前往https://console.cloud.tencent.com/cam/capi 查看或创建，对应链接中密钥字段的SecretId值。
        # @type AccessKey: String
        # @param SecretKey: 云存储的secret_key账号信息。
        # 若存储至腾讯云对象存储COS，请前往https://console.cloud.tencent.com/cam/capi 查看或创建，对应链接中密钥字段的SecretKey值。
        # @type SecretKey: String
        # @param FileNamePrefix: 云存储bucket 的指定位置，由字符串数组组成。合法的字符串范围az,AZ,0~9,'_'和'-'，举个例子，录制文件xxx.m3u8在 ["prefix1", "prefix2"]作用下，会变成prefix1/prefix2/TaskId/xxx.m3u8。
        # @type FileNamePrefix: Array

        attr_accessor :Vendor, :Region, :Bucket, :AccessKey, :SecretKey, :FileNamePrefix

        def initialize(vendor=nil, region=nil, bucket=nil, accesskey=nil, secretkey=nil, filenameprefix=nil)
          @Vendor = vendor
          @Region = region
          @Bucket = bucket
          @AccessKey = accesskey
          @SecretKey = secretkey
          @FileNamePrefix = filenameprefix
        end

        def deserialize(params)
          @Vendor = params['Vendor']
          @Region = params['Region']
          @Bucket = params['Bucket']
          @AccessKey = params['AccessKey']
          @SecretKey = params['SecretKey']
          @FileNamePrefix = params['FileNamePrefix']
        end
      end

      # CreateBatchVideoAnnotationJob请求参数结构体
      class CreateBatchVideoAnnotationJobRequest < TencentCloud::Common::AbstractModel
        # @param InputStorage: <p>批量输入源信息（目录前缀）</p>
        # @type InputStorage: :class:`Tencentcloud::Trro.v20220325.models.BatchS3SourceInfo`
        # @param AnnotationType: <p>标注模式（当前仅开放精标注）</p><p>枚举值：</p><ul><li>3： 精标注</li><li>2： 粗标注</li></ul>
        # @type AnnotationType: Integer
        # @param AnnotationContext: <p>标注上下文信息</p>
        # @type AnnotationContext: :class:`Tencentcloud::Trro.v20220325.models.AnnotationContext`
        # @param ProcessParams: <p>标注处理参数，预留字段，当前无效</p>
        # @type ProcessParams: :class:`Tencentcloud::Trro.v20220325.models.ProcessParams`
        # @param OutputStorage: <p>批量结果输出存储信息，不传则不投递</p>
        # @type OutputStorage: :class:`Tencentcloud::Trro.v20220325.models.OutputStorage`
        # @param CallbackInfo: <p>回调信息，配置后当任务下子处理项状态从处理中变为其他状态时，服务端会向回调地址发送请求（退避重试三次，不保证回调一定送达，需保证目标地址接收服务有效），建议接收方做好幂等处理。回调请求格式如下：<br><strong>请求头</strong></p><table><thead><tr><th>名称</th><th>值</th></tr></thead><tbody><tr><td>X-Annotation-Signature</td><td>hex(HMAC-SHA256(请求体原始字节, CallbackInfo.Secret))</td></tr></tbody></table><p><strong>请求体</strong>（application/json）</p><table><thead><tr><th>参数名</th><th>类型</th><th>必选</th><th>描述</th></tr></thead><tbody><tr><td>JobId</td><td>string</td><td>是</td><td>任务 ID</td></tr><tr><td>TaskId</td><td>string</td><td>是</td><td>处理项 ID</td></tr><tr><td>FileName</td><td>string</td><td>是</td><td>视频文件名</td></tr><tr><td>Status</td><td>int</td><td>是</td><td>触发本次回调的处理项状态：3 超时，4 异常，5 待确认，6 成功</td></tr><tr><td>StatusChangedAt</td><td>int</td><td>是</td><td>状态变更时间，Unix 时间戳（秒）</td></tr><tr><td>RawResult</td><td>string</td><td>否</td><td>当前生效的结果 JSON 原文：成功=标注产物；待确认=原始标注；确认后=确认版内容。超时/异常无内容</td></tr></tbody></table>
        # @type CallbackInfo: :class:`Tencentcloud::Trro.v20220325.models.CallbackInfo`
        # @param ExtraSources: <p>伴生输入文件列表，全批共用一份。与主视频同桶同凭证，Path 相对每个处理项各自的主视频目录解析，支持 ${FileName} 占位符。最多 8 条；HTTP 源（InputType=2）不支持。</p>
        # @type ExtraSources: Array

        attr_accessor :InputStorage, :AnnotationType, :AnnotationContext, :ProcessParams, :OutputStorage, :CallbackInfo, :ExtraSources

        def initialize(inputstorage=nil, annotationtype=nil, annotationcontext=nil, processparams=nil, outputstorage=nil, callbackinfo=nil, extrasources=nil)
          @InputStorage = inputstorage
          @AnnotationType = annotationtype
          @AnnotationContext = annotationcontext
          @ProcessParams = processparams
          @OutputStorage = outputstorage
          @CallbackInfo = callbackinfo
          @ExtraSources = extrasources
        end

        def deserialize(params)
          unless params['InputStorage'].nil?
            @InputStorage = BatchS3SourceInfo.new
            @InputStorage.deserialize(params['InputStorage'])
          end
          @AnnotationType = params['AnnotationType']
          unless params['AnnotationContext'].nil?
            @AnnotationContext = AnnotationContext.new
            @AnnotationContext.deserialize(params['AnnotationContext'])
          end
          unless params['ProcessParams'].nil?
            @ProcessParams = ProcessParams.new
            @ProcessParams.deserialize(params['ProcessParams'])
          end
          unless params['OutputStorage'].nil?
            @OutputStorage = OutputStorage.new
            @OutputStorage.deserialize(params['OutputStorage'])
          end
          unless params['CallbackInfo'].nil?
            @CallbackInfo = CallbackInfo.new
            @CallbackInfo.deserialize(params['CallbackInfo'])
          end
          unless params['ExtraSources'].nil?
            @ExtraSources = []
            params['ExtraSources'].each do |i|
              extrasourceinfo_tmp = ExtraSourceInfo.new
              extrasourceinfo_tmp.deserialize(i)
              @ExtraSources << extrasourceinfo_tmp
            end
          end
        end
      end

      # CreateBatchVideoAnnotationJob返回参数结构体
      class CreateBatchVideoAnnotationJobResponse < TencentCloud::Common::AbstractModel
        # @param JobId: <p>任务 ID</p>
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

      # CreateCloudRecording请求参数结构体
      class CreateCloudRecordingRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 项目id
        # @type ProjectId: String
        # @param DeviceId: 设备id
        # @type DeviceId: String
        # @param VideoStreamId: 视频流号
        # @type VideoStreamId: Integer
        # @param CloudStorage: 腾讯云对象存储COS以及第三方云存储的账号信息
        # @type CloudStorage: :class:`Tencentcloud::Trro.v20220325.models.CloudStorage`
        # @param MaxMediaFileDuration: 如果是aac或者mp4文件格式，超过长度限制后，系统会自动拆分视频文件。单位：分钟。默认为1440min（24h），取值范围为1-1440。【单文件限制最大为2G，满足文件大小 >2G 或录制时长度 > 24h任意一个条件，文件都会自动切分】 Hls 格式录制此参数不生效。
        # @type MaxMediaFileDuration: Integer
        # @param OutputFormat: 输出文件的格式（存储至COS等第三方存储时有效）。0：输出文件为hls格式。1：输出文件格式为hls+mp4。2：输出文件格式为hls+aac 。3：(默认)输出文件格式为mp4。4：输出文件格式为aac。
        # @type OutputFormat: Integer
        # @param MaxIdleTime: 房间内持续没有主播的状态超过MaxIdleTime的时长，自动停止录制，单位：秒。默认值为 30 秒，该值需大于等于 5秒，且小于等于 86400秒(24小时)。 示例值：30
        # @type MaxIdleTime: Integer

        attr_accessor :ProjectId, :DeviceId, :VideoStreamId, :CloudStorage, :MaxMediaFileDuration, :OutputFormat, :MaxIdleTime

        def initialize(projectid=nil, deviceid=nil, videostreamid=nil, cloudstorage=nil, maxmediafileduration=nil, outputformat=nil, maxidletime=nil)
          @ProjectId = projectid
          @DeviceId = deviceid
          @VideoStreamId = videostreamid
          @CloudStorage = cloudstorage
          @MaxMediaFileDuration = maxmediafileduration
          @OutputFormat = outputformat
          @MaxIdleTime = maxidletime
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @DeviceId = params['DeviceId']
          @VideoStreamId = params['VideoStreamId']
          unless params['CloudStorage'].nil?
            @CloudStorage = CloudStorage.new
            @CloudStorage.deserialize(params['CloudStorage'])
          end
          @MaxMediaFileDuration = params['MaxMediaFileDuration']
          @OutputFormat = params['OutputFormat']
          @MaxIdleTime = params['MaxIdleTime']
        end
      end

      # CreateCloudRecording返回参数结构体
      class CreateCloudRecordingResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 云录制服务分配的任务 ID。任务 ID 是对一次录制生命周期过程的唯一标识，结束录制时会失去意义。任务 ID需要业务保存下来，作为下次针对这个录制任务操作的参数。
        # @type TaskId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskId, :RequestId

        def initialize(taskid=nil, requestid=nil)
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # CreateDevice请求参数结构体
      class CreateDeviceRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: <p>创建设备所归属的项目ID</p>
        # @type ProjectId: String
        # @param DeviceId: <p>创建设备ID，项目内需要唯一，由小写英文字母、数字和下划线构成，长度不超过32</p>
        # @type DeviceId: String
        # @param DeviceName: <p>创建设备名称，长度小于24, 可包含中文、数字、英文字母和下划线</p>
        # @type DeviceName: String
        # @param DeviceType: <p>设备类型</p><p>枚举值：</p><ul><li>field： 现场设备（受控设备）</li><li>remote： 远端设备（操控设备）</li></ul>
        # @type DeviceType: String
        # @param DeviceToken: <p>设备认证口令，由大小写英文字母和数字构成，须为16位</p>
        # @type DeviceToken: String

        attr_accessor :ProjectId, :DeviceId, :DeviceName, :DeviceType, :DeviceToken

        def initialize(projectid=nil, deviceid=nil, devicename=nil, devicetype=nil, devicetoken=nil)
          @ProjectId = projectid
          @DeviceId = deviceid
          @DeviceName = devicename
          @DeviceType = devicetype
          @DeviceToken = devicetoken
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @DeviceId = params['DeviceId']
          @DeviceName = params['DeviceName']
          @DeviceType = params['DeviceType']
          @DeviceToken = params['DeviceToken']
        end
      end

      # CreateDevice返回参数结构体
      class CreateDeviceResponse < TencentCloud::Common::AbstractModel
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

      # CreateProject请求参数结构体
      class CreateProjectRequest < TencentCloud::Common::AbstractModel
        # @param ProjectName: 项目名称，长度不超过24个字符
        # @type ProjectName: String
        # @param ProjectDescription: 项目描述，长度不超过120个字符，不填默认为空
        # @type ProjectDescription: String
        # @param PolicyMode: 权限模式，black为黑名单，white为白名单，不填默认为black
        # @type PolicyMode: String

        attr_accessor :ProjectName, :ProjectDescription, :PolicyMode

        def initialize(projectname=nil, projectdescription=nil, policymode=nil)
          @ProjectName = projectname
          @ProjectDescription = projectdescription
          @PolicyMode = policymode
        end

        def deserialize(params)
          @ProjectName = params['ProjectName']
          @ProjectDescription = params['ProjectDescription']
          @PolicyMode = params['PolicyMode']
        end
      end

      # CreateProject返回参数结构体
      class CreateProjectResponse < TencentCloud::Common::AbstractModel
        # @param ProjectId: 项目ID，长度为16位
        # @type ProjectId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ProjectId, :RequestId

        def initialize(projectid=nil, requestid=nil)
          @ProjectId = projectid
          @RequestId = requestid
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @RequestId = params['RequestId']
        end
      end

      # CreateVideoAnnotationJob请求参数结构体
      class CreateVideoAnnotationJobRequest < TencentCloud::Common::AbstractModel
        # @param InputType: <p>输入源类型：1 S3 兼容存储，2 HTTP URL</p><p>枚举值：</p><ul><li>1： S3 兼容存储</li><li>2： HTTP URL</li></ul>
        # @type InputType: Integer
        # @param AnnotationType: <p>标注模式（当前仅开放精标注）</p><p>枚举值：</p><ul><li>3： 精标注</li></ul>
        # @type AnnotationType: Integer
        # @param S3SourceInfo: <p>S3 存储输入源信息，InputType=1 时必填</p>
        # @type S3SourceInfo: :class:`Tencentcloud::Trro.v20220325.models.S3SourceInfo`
        # @param HttpUrl: <p>视频 HTTP URL。InputType=2 时必填。格式如 https://example.com/video.mp4</p>
        # @type HttpUrl: String
        # @param AnnotationContext: <p>标注上下文信息</p>
        # @type AnnotationContext: :class:`Tencentcloud::Trro.v20220325.models.AnnotationContext`
        # @param ProcessParams: <p>标注处理参数，预留字段，当前无效</p>
        # @type ProcessParams: :class:`Tencentcloud::Trro.v20220325.models.ProcessParams`
        # @param OutputInfo: <p>结果输出信息</p>
        # @type OutputInfo: :class:`Tencentcloud::Trro.v20220325.models.OutputInfo`
        # @param CallbackInfo: <p>回调信息，配置后当处理项状态从处理中变为其他状态时，服务端会向回调地址发送请求（退避重试三次，不保证回调一定送达，需保证目标地址接收服务有效），建议接收方做好幂等处理。回调请求格式如下：<br><strong>请求头</strong></p><table><thead><tr><th>名称</th><th>值</th></tr></thead><tbody><tr><td>X-Annotation-Signature</td><td>hex(HMAC-SHA256(请求体原始字节, CallbackInfo.Secret))</td></tr></tbody></table><p><strong>请求体</strong>（application/json）</p><table><thead><tr><th>参数名</th><th>类型</th><th>必选</th><th>描述</th></tr></thead><tbody><tr><td>JobId</td><td>string</td><td>是</td><td>任务 ID</td></tr><tr><td>TaskId</td><td>string</td><td>是</td><td>处理项 ID</td></tr><tr><td>FileName</td><td>string</td><td>是</td><td>视频文件名</td></tr><tr><td>Status</td><td>int</td><td>是</td><td>触发本次回调的处理项状态：3 超时，4 异常，5 待确认，6 成功</td></tr><tr><td>StatusChangedAt</td><td>int</td><td>是</td><td>状态变更时间，Unix 时间戳（秒）</td></tr><tr><td>RawResult</td><td>string</td><td>否</td><td>当前生效的结果 JSON 原文：成功=标注产物；待确认=原始标注；确认后=确认版内容。超时/异常无内容</td></tr></tbody></table>
        # @type CallbackInfo: :class:`Tencentcloud::Trro.v20220325.models.CallbackInfo`
        # @param ExtraSources: <p>伴生输入文件列表。与主视频同桶同凭证，每个元素包含 Name（文件引用名）与 Path（相对主视频所在目录的 COS 路径）。最多 8 条；HTTP 源（InputType=2）不支持。</p>
        # @type ExtraSources: Array

        attr_accessor :InputType, :AnnotationType, :S3SourceInfo, :HttpUrl, :AnnotationContext, :ProcessParams, :OutputInfo, :CallbackInfo, :ExtraSources

        def initialize(inputtype=nil, annotationtype=nil, s3sourceinfo=nil, httpurl=nil, annotationcontext=nil, processparams=nil, outputinfo=nil, callbackinfo=nil, extrasources=nil)
          @InputType = inputtype
          @AnnotationType = annotationtype
          @S3SourceInfo = s3sourceinfo
          @HttpUrl = httpurl
          @AnnotationContext = annotationcontext
          @ProcessParams = processparams
          @OutputInfo = outputinfo
          @CallbackInfo = callbackinfo
          @ExtraSources = extrasources
        end

        def deserialize(params)
          @InputType = params['InputType']
          @AnnotationType = params['AnnotationType']
          unless params['S3SourceInfo'].nil?
            @S3SourceInfo = S3SourceInfo.new
            @S3SourceInfo.deserialize(params['S3SourceInfo'])
          end
          @HttpUrl = params['HttpUrl']
          unless params['AnnotationContext'].nil?
            @AnnotationContext = AnnotationContext.new
            @AnnotationContext.deserialize(params['AnnotationContext'])
          end
          unless params['ProcessParams'].nil?
            @ProcessParams = ProcessParams.new
            @ProcessParams.deserialize(params['ProcessParams'])
          end
          unless params['OutputInfo'].nil?
            @OutputInfo = OutputInfo.new
            @OutputInfo.deserialize(params['OutputInfo'])
          end
          unless params['CallbackInfo'].nil?
            @CallbackInfo = CallbackInfo.new
            @CallbackInfo.deserialize(params['CallbackInfo'])
          end
          unless params['ExtraSources'].nil?
            @ExtraSources = []
            params['ExtraSources'].each do |i|
              extrasourceinfo_tmp = ExtraSourceInfo.new
              extrasourceinfo_tmp.deserialize(i)
              @ExtraSources << extrasourceinfo_tmp
            end
          end
        end
      end

      # CreateVideoAnnotationJob返回参数结构体
      class CreateVideoAnnotationJobResponse < TencentCloud::Common::AbstractModel
        # @param JobId: <p>任务 ID</p>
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

      # DeleteAnnotationJob请求参数结构体
      class DeleteAnnotationJobRequest < TencentCloud::Common::AbstractModel
        # @param JobId: <p>任务 ID</p>
        # @type JobId: String

        attr_accessor :JobId

        def initialize(jobid=nil)
          @JobId = jobid
        end

        def deserialize(params)
          @JobId = params['JobId']
        end
      end

      # DeleteAnnotationJob返回参数结构体
      class DeleteAnnotationJobResponse < TencentCloud::Common::AbstractModel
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

      # DeleteAnnotationTask请求参数结构体
      class DeleteAnnotationTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>处理项 ID</p>
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DeleteAnnotationTask返回参数结构体
      class DeleteAnnotationTaskResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudRecording请求参数结构体
      class DeleteCloudRecordingRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 录制任务的唯一Id，在启动录制成功后会返回。
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DeleteCloudRecording返回参数结构体
      class DeleteCloudRecordingResponse < TencentCloud::Common::AbstractModel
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

      # DeleteProject请求参数结构体
      class DeleteProjectRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 项目ID
        # @type ProjectId: String

        attr_accessor :ProjectId

        def initialize(projectid=nil)
          @ProjectId = projectid
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
        end
      end

      # DeleteProject返回参数结构体
      class DeleteProjectResponse < TencentCloud::Common::AbstractModel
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

      # DescribeAnnotationJobs请求参数结构体
      class DescribeAnnotationJobsRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>分页偏移，默认 0</p>
        # @type Offset: Integer
        # @param Limit: <p>每页数量，默认 20，最大 100</p><p>取值范围：[10, 100]</p>
        # @type Limit: Integer
        # @param Status: <p>按任务状态过滤：1 处理中，2 异常，3 成功。不传查全部</p><p>枚举值：</p><ul><li>1： 处理中</li><li>2： 异常</li><li>3： 成功</li></ul>
        # @type Status: Integer
        # @param InputPath: <p>按输入路径前缀过滤，不传不过滤</p>
        # @type InputPath: String
        # @param JobIds: <p>任务 ID 列表</p>
        # @type JobIds: Array

        attr_accessor :Offset, :Limit, :Status, :InputPath, :JobIds

        def initialize(offset=nil, limit=nil, status=nil, inputpath=nil, jobids=nil)
          @Offset = offset
          @Limit = limit
          @Status = status
          @InputPath = inputpath
          @JobIds = jobids
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Status = params['Status']
          @InputPath = params['InputPath']
          @JobIds = params['JobIds']
        end
      end

      # DescribeAnnotationJobs返回参数结构体
      class DescribeAnnotationJobsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>符合条件的任务总数</p>
        # @type TotalCount: Integer
        # @param Offset: <p>分页偏移</p>
        # @type Offset: Integer
        # @param Limit: <p>每页数量</p>
        # @type Limit: Integer
        # @param Jobs: <p>任务列表</p>
        # @type Jobs: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Offset, :Limit, :Jobs, :RequestId

        def initialize(totalcount=nil, offset=nil, limit=nil, jobs=nil, requestid=nil)
          @TotalCount = totalcount
          @Offset = offset
          @Limit = limit
          @Jobs = jobs
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Jobs'].nil?
            @Jobs = []
            params['Jobs'].each do |i|
              job_tmp = Job.new
              job_tmp.deserialize(i)
              @Jobs << job_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAnnotationResults请求参数结构体
      class DescribeAnnotationResultsRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>处理项 ID</p>
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DescribeAnnotationResults返回参数结构体
      class DescribeAnnotationResultsResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>处理项 ID</p>
        # @type TaskId: String
        # @param FileName: <p>视频文件名</p>
        # @type FileName: String
        # @param Status: <p>处理项状态：1 未处理，2 处理中，3 超时，4 异常，5待确认，6 成功</p><p>枚举值：</p><ul><li>1： 未处理</li><li>2： 处理中</li><li>3： 超时</li><li>4： 异常</li><li>5： 待确认</li><li>6： 成功</li></ul>
        # @type Status: Integer
        # @param ErrorMsg: <p>失败原因，成功为空</p>
        # @type ErrorMsg: String
        # @param Result: <p>任务成功时返回 JSON 字符串，有两种形态：  标注结果内容：ego_semantic(默认模式)、ego_semantic_custom直接返回标注结果本身，无需额外下载； 结果文件预签名访问清单，按 url 下载，有效期 1 小时。</p>
        # @type Result: String
        # @param ResultSize: <p>标注结果字节数</p>
        # @type ResultSize: Integer
        # @param CreateTime: <p>创建时间，Unix 时间戳（秒）</p>
        # @type CreateTime: String
        # @param FinishTime: <p>完成时间，Unix 时间戳（秒），进行中为 0</p>
        # @type FinishTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskId, :FileName, :Status, :ErrorMsg, :Result, :ResultSize, :CreateTime, :FinishTime, :RequestId

        def initialize(taskid=nil, filename=nil, status=nil, errormsg=nil, result=nil, resultsize=nil, createtime=nil, finishtime=nil, requestid=nil)
          @TaskId = taskid
          @FileName = filename
          @Status = status
          @ErrorMsg = errormsg
          @Result = result
          @ResultSize = resultsize
          @CreateTime = createtime
          @FinishTime = finishtime
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @FileName = params['FileName']
          @Status = params['Status']
          @ErrorMsg = params['ErrorMsg']
          @Result = params['Result']
          @ResultSize = params['ResultSize']
          @CreateTime = params['CreateTime']
          @FinishTime = params['FinishTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAnnotationTasks请求参数结构体
      class DescribeAnnotationTasksRequest < TencentCloud::Common::AbstractModel
        # @param JobId: <p>任务 ID</p>
        # @type JobId: String
        # @param Offset: <p>分页偏移，默认 0</p>
        # @type Offset: Integer
        # @param Limit: <p>每页数量，默认 20，最大 100</p><p>取值范围：[10, 100]</p>
        # @type Limit: Integer
        # @param FileName: <p>按文件名前缀过滤，不传不过滤</p>
        # @type FileName: String
        # @param Status: <p>按处理项状态过滤：1 未处理，2 处理中，3 超时，4 异常，5待确认，6 成功。不传查全部</p><p>枚举值：</p><ul><li>1： 未处理</li><li>2： 处理中</li><li>3： 超时</li><li>4： 异常</li><li>5： 待确认</li><li>6： 成功</li></ul>
        # @type Status: Integer

        attr_accessor :JobId, :Offset, :Limit, :FileName, :Status

        def initialize(jobid=nil, offset=nil, limit=nil, filename=nil, status=nil)
          @JobId = jobid
          @Offset = offset
          @Limit = limit
          @FileName = filename
          @Status = status
        end

        def deserialize(params)
          @JobId = params['JobId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @FileName = params['FileName']
          @Status = params['Status']
        end
      end

      # DescribeAnnotationTasks返回参数结构体
      class DescribeAnnotationTasksResponse < TencentCloud::Common::AbstractModel
        # @param JobId: <p>任务 ID</p>
        # @type JobId: String
        # @param TotalCount: <p>处理项总数</p>
        # @type TotalCount: Integer
        # @param Offset: <p>分页偏移</p>
        # @type Offset: Integer
        # @param Limit: <p>每页数量</p>
        # @type Limit: Integer
        # @param Tasks: <p>处理项列表</p>
        # @type Tasks: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :JobId, :TotalCount, :Offset, :Limit, :Tasks, :RequestId

        def initialize(jobid=nil, totalcount=nil, offset=nil, limit=nil, tasks=nil, requestid=nil)
          @JobId = jobid
          @TotalCount = totalcount
          @Offset = offset
          @Limit = limit
          @Tasks = tasks
          @RequestId = requestid
        end

        def deserialize(params)
          @JobId = params['JobId']
          @TotalCount = params['TotalCount']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              task_tmp = Task.new
              task_tmp.deserialize(i)
              @Tasks << task_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeviceInfo请求参数结构体
      class DescribeDeviceInfoRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 目标设备所属项目ID
        # @type ProjectId: String
        # @param DeviceId: 目标设备ID
        # @type DeviceId: String

        attr_accessor :ProjectId, :DeviceId

        def initialize(projectid=nil, deviceid=nil)
          @ProjectId = projectid
          @DeviceId = deviceid
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @DeviceId = params['DeviceId']
        end
      end

      # DescribeDeviceInfo返回参数结构体
      class DescribeDeviceInfoResponse < TencentCloud::Common::AbstractModel
        # @param DeviceName: 设备名称
        # @type DeviceName: String
        # @param DeviceType: 设备类型，field为现场设备（被控方），remote为远端设备（操控方）
        # @type DeviceType: String
        # @param DeviceStatus: 设备状态，offline为离线，ready为在线准备，connected为会话中
        # @type DeviceStatus: String
        # @param LastReportTime: 设备状态最后更新时间
        # @type LastReportTime: String
        # @param ModifyTime: 设备信息最后修改时间
        # @type ModifyTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DeviceName, :DeviceType, :DeviceStatus, :LastReportTime, :ModifyTime, :RequestId

        def initialize(devicename=nil, devicetype=nil, devicestatus=nil, lastreporttime=nil, modifytime=nil, requestid=nil)
          @DeviceName = devicename
          @DeviceType = devicetype
          @DeviceStatus = devicestatus
          @LastReportTime = lastreporttime
          @ModifyTime = modifytime
          @RequestId = requestid
        end

        def deserialize(params)
          @DeviceName = params['DeviceName']
          @DeviceType = params['DeviceType']
          @DeviceStatus = params['DeviceStatus']
          @LastReportTime = params['LastReportTime']
          @ModifyTime = params['ModifyTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeviceList请求参数结构体
      class DescribeDeviceListRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: <p>设备所属项目ID</p>
        # @type ProjectId: String
        # @param DeviceType: <p>设备类型筛选，不填默认为全部设备类型</p>
        # @type DeviceType: String
        # @param SearchWords: <p>对设备ID或Name按关键字进行模糊匹配，不填则不进行模糊匹配</p>
        # @type SearchWords: String
        # @param PageSize: <p>每页返回的最大设备数，不填默认为10</p>
        # @type PageSize: Integer
        # @param PageNumber: <p>当前页码，不填默认为1（首页）</p>
        # @type PageNumber: Integer
        # @param DeviceStatus: <p>设备状态筛选，不填默认为不过滤。取值：[&quot;ready&quot;,&quot;connected&quot;,&quot;online&quot;]，online代表ready或connected</p>
        # @type DeviceStatus: String
        # @param RegisterType: <p>标识查询项目下的设备注册类型，默认不包含免注册登录设备。 若存在免注册登录设备，该参数传&quot;1&quot;</p><p>枚举值：</p><ul><li>0： 项目不包含免注册登录设备</li><li>1： 项目包含免注册登录设备</li></ul><p>默认值：0</p>
        # @type RegisterType: Integer

        attr_accessor :ProjectId, :DeviceType, :SearchWords, :PageSize, :PageNumber, :DeviceStatus, :RegisterType

        def initialize(projectid=nil, devicetype=nil, searchwords=nil, pagesize=nil, pagenumber=nil, devicestatus=nil, registertype=nil)
          @ProjectId = projectid
          @DeviceType = devicetype
          @SearchWords = searchwords
          @PageSize = pagesize
          @PageNumber = pagenumber
          @DeviceStatus = devicestatus
          @RegisterType = registertype
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @DeviceType = params['DeviceType']
          @SearchWords = params['SearchWords']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
          @DeviceStatus = params['DeviceStatus']
          @RegisterType = params['RegisterType']
        end
      end

      # DescribeDeviceList返回参数结构体
      class DescribeDeviceListResponse < TencentCloud::Common::AbstractModel
        # @param Devices: <p>设备信息列表</p>
        # @type Devices: Array
        # @param Total: <p>设备总数</p>
        # @type Total: Integer
        # @param Num: <p>本次返回的设备数</p>
        # @type Num: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Devices, :Total, :Num, :RequestId

        def initialize(devices=nil, total=nil, num=nil, requestid=nil)
          @Devices = devices
          @Total = total
          @Num = num
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Devices'].nil?
            @Devices = []
            params['Devices'].each do |i|
              deviceinfo_tmp = DeviceInfo.new
              deviceinfo_tmp.deserialize(i)
              @Devices << deviceinfo_tmp
            end
          end
          @Total = params['Total']
          @Num = params['Num']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeviceSessionDetails请求参数结构体
      class DescribeDeviceSessionDetailsRequest < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>会话ID</p>
        # @type SessionId: String
        # @param StartTime: <p>查询指标开始时间</p><p>单位：秒</p>
        # @type StartTime: Integer
        # @param EndTime: <p>查询指标结束时间</p><p>单位：秒</p>
        # @type EndTime: Integer

        attr_accessor :SessionId, :StartTime, :EndTime

        def initialize(sessionid=nil, starttime=nil, endtime=nil)
          @SessionId = sessionid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # DescribeDeviceSessionDetails返回参数结构体
      class DescribeDeviceSessionDetailsResponse < TencentCloud::Common::AbstractModel
        # @param Details: <p>按设备区分的会话详细数据</p>
        # @type Details: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Details, :RequestId

        def initialize(details=nil, requestid=nil)
          @Details = details
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Details'].nil?
            @Details = []
            params['Details'].each do |i|
              sessiondevicedetail_tmp = SessionDeviceDetail.new
              sessiondevicedetail_tmp.deserialize(i)
              @Details << sessiondevicedetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeviceSessionList请求参数结构体
      class DescribeDeviceSessionListRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: <p>项目ID</p>
        # @type ProjectId: String
        # @param PageNumber: <p>页码，从1开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页个数</p>
        # @type PageSize: Integer
        # @param DeviceId: <p>设备ID</p>
        # @type DeviceId: String
        # @param StartTime: <p>开始时间</p>
        # @type StartTime: Integer
        # @param EndTime: <p>结束时间</p>
        # @type EndTime: Integer

        attr_accessor :ProjectId, :PageNumber, :PageSize, :DeviceId, :StartTime, :EndTime

        def initialize(projectid=nil, pagenumber=nil, pagesize=nil, deviceid=nil, starttime=nil, endtime=nil)
          @ProjectId = projectid
          @PageNumber = pagenumber
          @PageSize = pagesize
          @DeviceId = deviceid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @DeviceId = params['DeviceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # DescribeDeviceSessionList返回参数结构体
      class DescribeDeviceSessionListResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>总个数</p>
        # @type Total: Integer
        # @param DeviceSessionList: <p>会话列表</p>
        # @type DeviceSessionList: Array
        # @param Num: <p>本页数量</p>
        # @type Num: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :DeviceSessionList, :Num, :RequestId

        def initialize(total=nil, devicesessionlist=nil, num=nil, requestid=nil)
          @Total = total
          @DeviceSessionList = devicesessionlist
          @Num = num
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['DeviceSessionList'].nil?
            @DeviceSessionList = []
            params['DeviceSessionList'].each do |i|
              sessioninfo_tmp = SessionInfo.new
              sessioninfo_tmp.deserialize(i)
              @DeviceSessionList << sessioninfo_tmp
            end
          end
          @Num = params['Num']
          @RequestId = params['RequestId']
        end
      end

      # DescribePolicy请求参数结构体
      class DescribePolicyRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 查看权限的项目ID
        # @type ProjectId: String
        # @param PolicyMode: 查看的权限模式，black为黑名单，white为白名单，不填默认为当前项目生效的权限模式
        # @type PolicyMode: String
        # @param SearchMode: 模糊匹配模式，remoteMatch为远端设备ID匹配，fieldMatch为现场ID匹配，不填默认为remoteMatch
        # @type SearchMode: String
        # @param SearchWords: 模糊匹配关键字，不填默认不进行模糊匹配
        # @type SearchWords: String
        # @param PageSize: 每页返回的最大数量，不填默认为10
        # @type PageSize: Integer
        # @param PageNumber: 当前页码，不填默认为1（首页）
        # @type PageNumber: Integer

        attr_accessor :ProjectId, :PolicyMode, :SearchMode, :SearchWords, :PageSize, :PageNumber

        def initialize(projectid=nil, policymode=nil, searchmode=nil, searchwords=nil, pagesize=nil, pagenumber=nil)
          @ProjectId = projectid
          @PolicyMode = policymode
          @SearchMode = searchmode
          @SearchWords = searchwords
          @PageSize = pagesize
          @PageNumber = pagenumber
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @PolicyMode = params['PolicyMode']
          @SearchMode = params['SearchMode']
          @SearchWords = params['SearchWords']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
        end
      end

      # DescribePolicy返回参数结构体
      class DescribePolicyResponse < TencentCloud::Common::AbstractModel
        # @param PolicyMode: 权限模式
        # @type PolicyMode: String
        # @param PolicyEnabled: 返回的权限模式是否为当前生效的权限模式
        # @type PolicyEnabled: Boolean
        # @param PolicyInfo: 权限信息列表
        # @type PolicyInfo: Array
        # @param Num: 本次返回的权限信息数量
        # @type Num: Integer
        # @param Total: 权限信息总数
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PolicyMode, :PolicyEnabled, :PolicyInfo, :Num, :Total, :RequestId

        def initialize(policymode=nil, policyenabled=nil, policyinfo=nil, num=nil, total=nil, requestid=nil)
          @PolicyMode = policymode
          @PolicyEnabled = policyenabled
          @PolicyInfo = policyinfo
          @Num = num
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          @PolicyMode = params['PolicyMode']
          @PolicyEnabled = params['PolicyEnabled']
          unless params['PolicyInfo'].nil?
            @PolicyInfo = []
            params['PolicyInfo'].each do |i|
              policyinfo_tmp = PolicyInfo.new
              policyinfo_tmp.deserialize(i)
              @PolicyInfo << policyinfo_tmp
            end
          end
          @Num = params['Num']
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeProjectInfo请求参数结构体
      class DescribeProjectInfoRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 目标项目ID，必填参数
        # @type ProjectId: String

        attr_accessor :ProjectId

        def initialize(projectid=nil)
          @ProjectId = projectid
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
        end
      end

      # DescribeProjectInfo返回参数结构体
      class DescribeProjectInfoResponse < TencentCloud::Common::AbstractModel
        # @param ProjectName: 项目名称
        # @type ProjectName: String
        # @param ProjectDescription: 项目描述
        # @type ProjectDescription: String
        # @param PolicyMode: 项目权限模式，black为黑名单，white为白名单
        # @type PolicyMode: String
        # @param ModifyTime: 项目信息修改时间
        # @type ModifyTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ProjectName, :ProjectDescription, :PolicyMode, :ModifyTime, :RequestId

        def initialize(projectname=nil, projectdescription=nil, policymode=nil, modifytime=nil, requestid=nil)
          @ProjectName = projectname
          @ProjectDescription = projectdescription
          @PolicyMode = policymode
          @ModifyTime = modifytime
          @RequestId = requestid
        end

        def deserialize(params)
          @ProjectName = params['ProjectName']
          @ProjectDescription = params['ProjectDescription']
          @PolicyMode = params['PolicyMode']
          @ModifyTime = params['ModifyTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeProjectList请求参数结构体
      class DescribeProjectListRequest < TencentCloud::Common::AbstractModel
        # @param PageSize: <p>每页返回的最大项目数量，不填默认为10</p>
        # @type PageSize: Integer
        # @param PageNumber: <p>当前页码，不填默认为1（首页）</p>
        # @type PageNumber: Integer

        attr_accessor :PageSize, :PageNumber

        def initialize(pagesize=nil, pagenumber=nil)
          @PageSize = pagesize
          @PageNumber = pagenumber
        end

        def deserialize(params)
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
        end
      end

      # DescribeProjectList返回参数结构体
      class DescribeProjectListResponse < TencentCloud::Common::AbstractModel
        # @param Projects: <p>项目信息数组</p>
        # @type Projects: Array
        # @param Total: <p>项目总数</p>
        # @type Total: Integer
        # @param Num: <p>本次返回的项目数</p>
        # @type Num: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Projects, :Total, :Num, :RequestId

        def initialize(projects=nil, total=nil, num=nil, requestid=nil)
          @Projects = projects
          @Total = total
          @Num = num
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Projects'].nil?
            @Projects = []
            params['Projects'].each do |i|
              projectinfo_tmp = ProjectInfo.new
              projectinfo_tmp.deserialize(i)
              @Projects << projectinfo_tmp
            end
          end
          @Total = params['Total']
          @Num = params['Num']
          @RequestId = params['RequestId']
        end
      end

      # DescribeRecentSessionList请求参数结构体
      class DescribeRecentSessionListRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: <p>项目ID</p>
        # @type ProjectId: String
        # @param PageNumber: <p>页码，从1开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页个数</p>
        # @type PageSize: Integer
        # @param DeviceId: <p>设备ID，支持过滤远端设备或现场设备</p>
        # @type DeviceId: String
        # @param StartTime: <p>时间范围的起始时间。时间范围最大为最近两小时，若不传或超出范围，则起始时间按两小时前计算</p>
        # @type StartTime: Integer
        # @param EndTime: <p>时间范围的结束时间。时间范围最大为最近两小时，若不传或超出范围，则结束时间按当前时间计算</p>
        # @type EndTime: Integer

        attr_accessor :ProjectId, :PageNumber, :PageSize, :DeviceId, :StartTime, :EndTime

        def initialize(projectid=nil, pagenumber=nil, pagesize=nil, deviceid=nil, starttime=nil, endtime=nil)
          @ProjectId = projectid
          @PageNumber = pagenumber
          @PageSize = pagesize
          @DeviceId = deviceid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @DeviceId = params['DeviceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # DescribeRecentSessionList返回参数结构体
      class DescribeRecentSessionListResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>总个数</p>
        # @type Total: Integer
        # @param RecentSessionList: <p>会话列表</p>
        # @type RecentSessionList: Array
        # @param Num: <p>本页数量</p>
        # @type Num: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :RecentSessionList, :Num, :RequestId

        def initialize(total=nil, recentsessionlist=nil, num=nil, requestid=nil)
          @Total = total
          @RecentSessionList = recentsessionlist
          @Num = num
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['RecentSessionList'].nil?
            @RecentSessionList = []
            params['RecentSessionList'].each do |i|
              recentsessioninfo_tmp = RecentSessionInfo.new
              recentsessioninfo_tmp.deserialize(i)
              @RecentSessionList << recentsessioninfo_tmp
            end
          end
          @Num = params['Num']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSessionStatisticsByInterval请求参数结构体
      class DescribeSessionStatisticsByIntervalRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: <p>项目ID</p>
        # @type ProjectId: String
        # @param StatisticInterval: <p>统计时间间隔：hour|day|month</p>
        # @type StatisticInterval: String
        # @param DeviceId: <p>设备ID</p>
        # @type DeviceId: String
        # @param StartTime: <p>起始时间，单位：秒</p>
        # @type StartTime: Integer
        # @param EndTime: <p>结束时间，单位：秒</p>
        # @type EndTime: Integer

        attr_accessor :ProjectId, :StatisticInterval, :DeviceId, :StartTime, :EndTime

        def initialize(projectid=nil, statisticinterval=nil, deviceid=nil, starttime=nil, endtime=nil)
          @ProjectId = projectid
          @StatisticInterval = statisticinterval
          @DeviceId = deviceid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @StatisticInterval = params['StatisticInterval']
          @DeviceId = params['DeviceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # DescribeSessionStatisticsByInterval返回参数结构体
      class DescribeSessionStatisticsByIntervalResponse < TencentCloud::Common::AbstractModel
        # @param SessionStatistics: <p>各时间段的会话统计数据</p>
        # @type SessionStatistics: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SessionStatistics, :RequestId

        def initialize(sessionstatistics=nil, requestid=nil)
          @SessionStatistics = sessionstatistics
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SessionStatistics'].nil?
            @SessionStatistics = []
            params['SessionStatistics'].each do |i|
              sessionintervalstatistic_tmp = SessionIntervalStatistic.new
              sessionintervalstatistic_tmp.deserialize(i)
              @SessionStatistics << sessionintervalstatistic_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSessionStatistics请求参数结构体
      class DescribeSessionStatisticsRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: <p>项目ID</p>
        # @type ProjectId: String
        # @param DeviceId: <p>设备ID</p>
        # @type DeviceId: String
        # @param StartTime: <p>起始时间，单位：秒</p>
        # @type StartTime: Integer
        # @param EndTime: <p>结束时间，单位：秒</p>
        # @type EndTime: Integer

        attr_accessor :ProjectId, :DeviceId, :StartTime, :EndTime

        def initialize(projectid=nil, deviceid=nil, starttime=nil, endtime=nil)
          @ProjectId = projectid
          @DeviceId = deviceid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @DeviceId = params['DeviceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # DescribeSessionStatistics返回参数结构体
      class DescribeSessionStatisticsResponse < TencentCloud::Common::AbstractModel
        # @param SessionNum: <p>会话数量</p>
        # @type SessionNum: Integer
        # @param TotalDuration: <p>通话时长，单位：分钟</p>
        # @type TotalDuration: Integer
        # @param ActiveFieldDeviceNum: <p>活跃现场设备数</p>
        # @type ActiveFieldDeviceNum: Integer
        # @param ActiveRemoteDeviceNum: <p>活跃远端设备数</p>
        # @type ActiveRemoteDeviceNum: Integer
        # @param NotBadSessionRatio: <p>优良会话占比，单位：%</p>
        # @type NotBadSessionRatio: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SessionNum, :TotalDuration, :ActiveFieldDeviceNum, :ActiveRemoteDeviceNum, :NotBadSessionRatio, :RequestId

        def initialize(sessionnum=nil, totalduration=nil, activefielddevicenum=nil, activeremotedevicenum=nil, notbadsessionratio=nil, requestid=nil)
          @SessionNum = sessionnum
          @TotalDuration = totalduration
          @ActiveFieldDeviceNum = activefielddevicenum
          @ActiveRemoteDeviceNum = activeremotedevicenum
          @NotBadSessionRatio = notbadsessionratio
          @RequestId = requestid
        end

        def deserialize(params)
          @SessionNum = params['SessionNum']
          @TotalDuration = params['TotalDuration']
          @ActiveFieldDeviceNum = params['ActiveFieldDeviceNum']
          @ActiveRemoteDeviceNum = params['ActiveRemoteDeviceNum']
          @NotBadSessionRatio = params['NotBadSessionRatio']
          @RequestId = params['RequestId']
        end
      end

      # 查询用户设备的授权绑定情况
      class Device < TencentCloud::Common::AbstractModel
        # @param DeviceId: 设备ID
        # @type DeviceId: String
        # @param DeviceName: 设备名称
        # @type DeviceName: String
        # @param LicenseCount: 已经绑定license数量
        # @type LicenseCount: Integer
        # @param RemainDay: 剩余天数：天
        # @type RemainDay: Integer
        # @param ExpireTime: 过期时间：s
        # @type ExpireTime: String
        # @param Duration: 服务时长：s
        # @type Duration: String
        # @param LicenseIds: 已经绑定licenseId列表
        # @type LicenseIds: Array
        # @param MonthlyRemainTime: 每月license的限定时长
        # @type MonthlyRemainTime: Integer
        # @param LimitedTime: 月封顶时长（分钟)
        # @type LimitedTime: Integer

        attr_accessor :DeviceId, :DeviceName, :LicenseCount, :RemainDay, :ExpireTime, :Duration, :LicenseIds, :MonthlyRemainTime, :LimitedTime

        def initialize(deviceid=nil, devicename=nil, licensecount=nil, remainday=nil, expiretime=nil, duration=nil, licenseids=nil, monthlyremaintime=nil, limitedtime=nil)
          @DeviceId = deviceid
          @DeviceName = devicename
          @LicenseCount = licensecount
          @RemainDay = remainday
          @ExpireTime = expiretime
          @Duration = duration
          @LicenseIds = licenseids
          @MonthlyRemainTime = monthlyremaintime
          @LimitedTime = limitedtime
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @DeviceName = params['DeviceName']
          @LicenseCount = params['LicenseCount']
          @RemainDay = params['RemainDay']
          @ExpireTime = params['ExpireTime']
          @Duration = params['Duration']
          @LicenseIds = params['LicenseIds']
          @MonthlyRemainTime = params['MonthlyRemainTime']
          @LimitedTime = params['LimitedTime']
        end
      end

      # 设备信息
      class DeviceInfo < TencentCloud::Common::AbstractModel
        # @param DeviceId: 设备ID
        # @type DeviceId: String
        # @param DeviceName: 设备名称
        # @type DeviceName: String
        # @param DeviceStatus: 设备状态，offline为离线，ready为在线准备，connected为会话中
        # @type DeviceStatus: String
        # @param DeviceType: 设备类型，field为现场设备（受控方），remote为远端设备（操控方）
        # @type DeviceType: String
        # @param ModifyTime: 设备信息最近修改时间
        # @type ModifyTime: String
        # @param LastReportTime: 设备状态最近更新时间
        # @type LastReportTime: String
        # @param ProjectId: 设备所属项目Id
        # @type ProjectId: String

        attr_accessor :DeviceId, :DeviceName, :DeviceStatus, :DeviceType, :ModifyTime, :LastReportTime, :ProjectId

        def initialize(deviceid=nil, devicename=nil, devicestatus=nil, devicetype=nil, modifytime=nil, lastreporttime=nil, projectid=nil)
          @DeviceId = deviceid
          @DeviceName = devicename
          @DeviceStatus = devicestatus
          @DeviceType = devicetype
          @ModifyTime = modifytime
          @LastReportTime = lastreporttime
          @ProjectId = projectid
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @DeviceName = params['DeviceName']
          @DeviceStatus = params['DeviceStatus']
          @DeviceType = params['DeviceType']
          @ModifyTime = params['ModifyTime']
          @LastReportTime = params['LastReportTime']
          @ProjectId = params['ProjectId']
        end
      end

      # 会话时长明细
      class DurationDetails < TencentCloud::Common::AbstractModel
        # @param SessionTime: 会话时间
        # @type SessionTime: String
        # @param Voice: 语音:min
        # @type Voice: Integer
        # @param SD: 标清:min
        # @type SD: Integer
        # @param HD: 高清:min
        # @type HD: Integer
        # @param FHD: 超高清:min
        # @type FHD: Integer
        # @param TwoK: 2k:min
        # @type TwoK: Integer
        # @param FourK: 4k:min
        # @type FourK: Integer
        # @param Online: 在线时长:min
        # @type Online: Integer
        # @param MultiSD: 多网标清:min
        # @type MultiSD: Integer
        # @param MultiHD: 多网高清:min
        # @type MultiHD: Integer
        # @param MultiFHD: 多网超高清:min
        # @type MultiFHD: Integer
        # @param MultiTwoK: 多网2k:min
        # @type MultiTwoK: Integer
        # @param MultiFourK: 多网4k:min
        # @type MultiFourK: Integer
        # @param MultiOnline: 多网在线时长:min
        # @type MultiOnline: Integer
        # @param DeductDuration: 抵扣时长:min
        # @type DeductDuration: Integer

        attr_accessor :SessionTime, :Voice, :SD, :HD, :FHD, :TwoK, :FourK, :Online, :MultiSD, :MultiHD, :MultiFHD, :MultiTwoK, :MultiFourK, :MultiOnline, :DeductDuration

        def initialize(sessiontime=nil, voice=nil, sd=nil, hd=nil, fhd=nil, twok=nil, fourk=nil, online=nil, multisd=nil, multihd=nil, multifhd=nil, multitwok=nil, multifourk=nil, multionline=nil, deductduration=nil)
          @SessionTime = sessiontime
          @Voice = voice
          @SD = sd
          @HD = hd
          @FHD = fhd
          @TwoK = twok
          @FourK = fourk
          @Online = online
          @MultiSD = multisd
          @MultiHD = multihd
          @MultiFHD = multifhd
          @MultiTwoK = multitwok
          @MultiFourK = multifourk
          @MultiOnline = multionline
          @DeductDuration = deductduration
        end

        def deserialize(params)
          @SessionTime = params['SessionTime']
          @Voice = params['Voice']
          @SD = params['SD']
          @HD = params['HD']
          @FHD = params['FHD']
          @TwoK = params['TwoK']
          @FourK = params['FourK']
          @Online = params['Online']
          @MultiSD = params['MultiSD']
          @MultiHD = params['MultiHD']
          @MultiFHD = params['MultiFHD']
          @MultiTwoK = params['MultiTwoK']
          @MultiFourK = params['MultiFourK']
          @MultiOnline = params['MultiOnline']
          @DeductDuration = params['DeductDuration']
        end
      end

      # 伴生输入文件登记（多输入）。与主视频同桶同凭证，Name 为文件引用名，Path 为相对主视频所在目录的 COS 路径。
      class ExtraSourceInfo < TencentCloud::Common::AbstractModel
        # @param Name: <p>伴生文件的引用名。只允许 [A-Za-z0-9._-] 路径段，可含子目录（深度 ≤3 层）；不能以 / 开头，不能包含 ..；同一请求内不重复</p>
        # @type Name: String
        # @param Path: <p>伴生文件相对主视频所在目录（含文件名）的 COS 相对路径。必须为相对路径（不能以 / 开头），长度 ≤128 字节，允许 ../ 上溯最多 2 层；批量接口支持 ${FileName} 占位符（替换为该处理项主视频文件名，不含扩展名</p>
        # @type Path: String

        attr_accessor :Name, :Path

        def initialize(name=nil, path=nil)
          @Name = name
          @Path = path
        end

        def deserialize(params)
          @Name = params['Name']
          @Path = params['Path']
        end
      end

      # GetDeviceLicense请求参数结构体
      class GetDeviceLicenseRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 目标设备所属项目ID
        # @type ProjectId: String
        # @param DeviceId: 目标设备ID
        # @type DeviceId: String

        attr_accessor :ProjectId, :DeviceId

        def initialize(projectid=nil, deviceid=nil)
          @ProjectId = projectid
          @DeviceId = deviceid
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @DeviceId = params['DeviceId']
        end
      end

      # GetDeviceLicense返回参数结构体
      class GetDeviceLicenseResponse < TencentCloud::Common::AbstractModel
        # @param AvailableCount: 指定设备已经绑定的可用license数量
        # @type AvailableCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AvailableCount, :RequestId

        def initialize(availablecount=nil, requestid=nil)
          @AvailableCount = availablecount
          @RequestId = requestid
        end

        def deserialize(params)
          @AvailableCount = params['AvailableCount']
          @RequestId = params['RequestId']
        end
      end

      # GetDevices请求参数结构体
      class GetDevicesRequest < TencentCloud::Common::AbstractModel
        # @param PageNum: 页码
        # @type PageNum: Integer
        # @param PageSize: 页面数量
        # @type PageSize: Integer
        # @param ProjectId: 项目 ID
        # @type ProjectId: String
        # @param DeviceId: 设备ID
        # @type DeviceId: String

        attr_accessor :PageNum, :PageSize, :ProjectId, :DeviceId

        def initialize(pagenum=nil, pagesize=nil, projectid=nil, deviceid=nil)
          @PageNum = pagenum
          @PageSize = pagesize
          @ProjectId = projectid
          @DeviceId = deviceid
        end

        def deserialize(params)
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @ProjectId = params['ProjectId']
          @DeviceId = params['DeviceId']
        end
      end

      # GetDevices返回参数结构体
      class GetDevicesResponse < TencentCloud::Common::AbstractModel
        # @param Devices: 设备授权列表
        # @type Devices: Array
        # @param TotalCount: 列表数量
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Devices, :TotalCount, :RequestId

        def initialize(devices=nil, totalcount=nil, requestid=nil)
          @Devices = devices
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Devices'].nil?
            @Devices = []
            params['Devices'].each do |i|
              device_tmp = Device.new
              device_tmp.deserialize(i)
              @Devices << device_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # GetDurationDetails请求参数结构体
      class GetDurationDetailsRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 开始时间
        # @type StartTime: Integer
        # @param EndTime: 结束时间
        # @type EndTime: Integer
        # @param PageNum: 页码
        # @type PageNum: Integer
        # @param PageSize: 页面数量
        # @type PageSize: Integer
        # @param ProjectId: 项目id
        # @type ProjectId: String
        # @param DeviceId: 设备ID，不传查全部设备
        # @type DeviceId: String

        attr_accessor :StartTime, :EndTime, :PageNum, :PageSize, :ProjectId, :DeviceId

        def initialize(starttime=nil, endtime=nil, pagenum=nil, pagesize=nil, projectid=nil, deviceid=nil)
          @StartTime = starttime
          @EndTime = endtime
          @PageNum = pagenum
          @PageSize = pagesize
          @ProjectId = projectid
          @DeviceId = deviceid
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @ProjectId = params['ProjectId']
          @DeviceId = params['DeviceId']
        end
      end

      # GetDurationDetails返回参数结构体
      class GetDurationDetailsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 列表总数
        # @type TotalCount: Integer
        # @param DurationDetails: 时长明细列表
        # @type DurationDetails: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :DurationDetails, :RequestId

        def initialize(totalcount=nil, durationdetails=nil, requestid=nil)
          @TotalCount = totalcount
          @DurationDetails = durationdetails
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DurationDetails'].nil?
            @DurationDetails = []
            params['DurationDetails'].each do |i|
              durationdetails_tmp = DurationDetails.new
              durationdetails_tmp.deserialize(i)
              @DurationDetails << durationdetails_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # GetLicenseStat请求参数结构体
      class GetLicenseStatRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # GetLicenseStat返回参数结构体
      class GetLicenseStatResponse < TencentCloud::Common::AbstractModel
        # @param Valid: 有效授权
        # @type Valid: Integer
        # @param Bound: 已绑定授权
        # @type Bound: Integer
        # @param UnBound: 未绑定授权
        # @type UnBound: Integer
        # @param Expire: 过期授权
        # @type Expire: Integer
        # @param MonthlyExpire: 当月用量超时授权个数
        # @type MonthlyExpire: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Valid, :Bound, :UnBound, :Expire, :MonthlyExpire, :RequestId

        def initialize(valid=nil, bound=nil, unbound=nil, expire=nil, monthlyexpire=nil, requestid=nil)
          @Valid = valid
          @Bound = bound
          @UnBound = unbound
          @Expire = expire
          @MonthlyExpire = monthlyexpire
          @RequestId = requestid
        end

        def deserialize(params)
          @Valid = params['Valid']
          @Bound = params['Bound']
          @UnBound = params['UnBound']
          @Expire = params['Expire']
          @MonthlyExpire = params['MonthlyExpire']
          @RequestId = params['RequestId']
        end
      end

      # GetLicenses请求参数结构体
      class GetLicensesRequest < TencentCloud::Common::AbstractModel
        # @param PageNum: <p>页码</p>
        # @type PageNum: Integer
        # @param PageSize: <p>页面数量</p>
        # @type PageSize: Integer
        # @param ProjectId: <p>项目id</p>
        # @type ProjectId: String
        # @param DeviceId: <p>设备id</p>
        # @type DeviceId: String
        # @param Status: <p>license状态：0:未绑定；1:已绑定；2:已停服；3:已退费</p>
        # @type Status: Integer

        attr_accessor :PageNum, :PageSize, :ProjectId, :DeviceId, :Status

        def initialize(pagenum=nil, pagesize=nil, projectid=nil, deviceid=nil, status=nil)
          @PageNum = pagenum
          @PageSize = pagesize
          @ProjectId = projectid
          @DeviceId = deviceid
          @Status = status
        end

        def deserialize(params)
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @ProjectId = params['ProjectId']
          @DeviceId = params['DeviceId']
          @Status = params['Status']
        end
      end

      # GetLicenses返回参数结构体
      class GetLicensesResponse < TencentCloud::Common::AbstractModel
        # @param Licenses: <p>license列表</p>
        # @type Licenses: Array
        # @param TotalCount: <p>license列表项数量</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Licenses, :TotalCount, :RequestId

        def initialize(licenses=nil, totalcount=nil, requestid=nil)
          @Licenses = licenses
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Licenses'].nil?
            @Licenses = []
            params['Licenses'].each do |i|
              license_tmp = License.new
              license_tmp.deserialize(i)
              @Licenses << license_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # GetTotalDuration请求参数结构体
      class GetTotalDurationRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>开始时间</p>
        # @type StartTime: Integer
        # @param EndTime: <p>结束时间</p>
        # @type EndTime: Integer
        # @param ProjectId: <p>项目id</p>
        # @type ProjectId: String
        # @param DeviceId: <p>设备id，不传查全部</p>
        # @type DeviceId: String

        attr_accessor :StartTime, :EndTime, :ProjectId, :DeviceId

        def initialize(starttime=nil, endtime=nil, projectid=nil, deviceid=nil)
          @StartTime = starttime
          @EndTime = endtime
          @ProjectId = projectid
          @DeviceId = deviceid
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @ProjectId = params['ProjectId']
          @DeviceId = params['DeviceId']
        end
      end

      # GetTotalDuration返回参数结构体
      class GetTotalDurationResponse < TencentCloud::Common::AbstractModel
        # @param Voice: <p>语音:min</p>
        # @type Voice: Integer
        # @param SD: <p>标清:min</p>
        # @type SD: Integer
        # @param HD: <p>高清:min</p>
        # @type HD: Integer
        # @param FHD: <p>超高清:min</p>
        # @type FHD: Integer
        # @param TwoK: <p>2k:min</p>
        # @type TwoK: Integer
        # @param FourK: <p>4k:min</p>
        # @type FourK: Integer
        # @param Online: <p>在线时长:min</p>
        # @type Online: Integer
        # @param MultiSD: <p>多网标清:min</p>
        # @type MultiSD: Integer
        # @param MultiHD: <p>多网高清:min</p>
        # @type MultiHD: Integer
        # @param MultiFHD: <p>多网超高清:min</p>
        # @type MultiFHD: Integer
        # @param MultiTwoK: <p>多网2k:min</p>
        # @type MultiTwoK: Integer
        # @param MultiFourK: <p>多网4k:min</p>
        # @type MultiFourK: Integer
        # @param MultiOnline: <p>多网在线时长:min</p>
        # @type MultiOnline: Integer
        # @param DeductDuration: <p>总抵扣时长:min</p>
        # @type DeductDuration: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Voice, :SD, :HD, :FHD, :TwoK, :FourK, :Online, :MultiSD, :MultiHD, :MultiFHD, :MultiTwoK, :MultiFourK, :MultiOnline, :DeductDuration, :RequestId

        def initialize(voice=nil, sd=nil, hd=nil, fhd=nil, twok=nil, fourk=nil, online=nil, multisd=nil, multihd=nil, multifhd=nil, multitwok=nil, multifourk=nil, multionline=nil, deductduration=nil, requestid=nil)
          @Voice = voice
          @SD = sd
          @HD = hd
          @FHD = fhd
          @TwoK = twok
          @FourK = fourk
          @Online = online
          @MultiSD = multisd
          @MultiHD = multihd
          @MultiFHD = multifhd
          @MultiTwoK = multitwok
          @MultiFourK = multifourk
          @MultiOnline = multionline
          @DeductDuration = deductduration
          @RequestId = requestid
        end

        def deserialize(params)
          @Voice = params['Voice']
          @SD = params['SD']
          @HD = params['HD']
          @FHD = params['FHD']
          @TwoK = params['TwoK']
          @FourK = params['FourK']
          @Online = params['Online']
          @MultiSD = params['MultiSD']
          @MultiHD = params['MultiHD']
          @MultiFHD = params['MultiFHD']
          @MultiTwoK = params['MultiTwoK']
          @MultiFourK = params['MultiFourK']
          @MultiOnline = params['MultiOnline']
          @DeductDuration = params['DeductDuration']
          @RequestId = params['RequestId']
        end
      end

      # 任务信息
      class Job < TencentCloud::Common::AbstractModel
        # @param JobId: <p>任务 ID</p>
        # @type JobId: String
        # @param JobType: <p>任务类型：1 单视频，2 批量</p><p>枚举值：</p><ul><li>1： 单视频</li><li>2： 批量</li></ul>
        # @type JobType: Integer
        # @param AnnotationType: <p>标注模式：3 精标注</p><p>枚举值：</p><ul><li>3： 精标注</li></ul>
        # @type AnnotationType: Integer
        # @param Status: <p>任务状态：1 处理中，2 异常，3 成功</p><p>枚举值：</p><ul><li>1： 处理中</li><li>2： 异常</li><li>3： 成功</li></ul>
        # @type Status: Integer
        # @param IngestStatus: <p>文件列举状态：0 列举中，1 全部加载，2 超过数量上限截断（仅批量任务）</p><p>枚举值：</p><ul><li>0： 列举中</li><li>1： 全部加载</li><li>2： 超过数量上限截断（仅批量任务）</li></ul>
        # @type IngestStatus: Integer
        # @param InputPath: <p>输入路径（S3源为桶名/对象路径：批量任务为目录前缀，单文件为文件完整路径；HTTP源为完整URL）</p>
        # @type InputPath: String
        # @param TotalNumber: <p>处理项总数</p>
        # @type TotalNumber: Integer
        # @param CreateTime: <p>创建时间，Unix 时间戳（秒）</p>
        # @type CreateTime: String
        # @param FinishTime: <p>完成时间，Unix 时间戳（秒），未完成为 0</p>
        # @type FinishTime: String
        # @param TaskStatusCount: <p>任务下各状态处理项的数量分布，JSON 格式字符串</p>
        # @type TaskStatusCount: String

        attr_accessor :JobId, :JobType, :AnnotationType, :Status, :IngestStatus, :InputPath, :TotalNumber, :CreateTime, :FinishTime, :TaskStatusCount

        def initialize(jobid=nil, jobtype=nil, annotationtype=nil, status=nil, ingeststatus=nil, inputpath=nil, totalnumber=nil, createtime=nil, finishtime=nil, taskstatuscount=nil)
          @JobId = jobid
          @JobType = jobtype
          @AnnotationType = annotationtype
          @Status = status
          @IngestStatus = ingeststatus
          @InputPath = inputpath
          @TotalNumber = totalnumber
          @CreateTime = createtime
          @FinishTime = finishtime
          @TaskStatusCount = taskstatuscount
        end

        def deserialize(params)
          @JobId = params['JobId']
          @JobType = params['JobType']
          @AnnotationType = params['AnnotationType']
          @Status = params['Status']
          @IngestStatus = params['IngestStatus']
          @InputPath = params['InputPath']
          @TotalNumber = params['TotalNumber']
          @CreateTime = params['CreateTime']
          @FinishTime = params['FinishTime']
          @TaskStatusCount = params['TaskStatusCount']
        end
      end

      # 按授权查看的license列表
      class License < TencentCloud::Common::AbstractModel
        # @param Count: 该类型的license个数
        # @type Count: Integer
        # @param Status: license状态：0:未绑定；1:已绑定；2:已停服；3:已退费
        # @type Status: Integer
        # @param ExpireTime: 到期时间戳：s
        # @type ExpireTime: String
        # @param Duration: 服务时长：s
        # @type Duration: String
        # @param RemainDay: 剩余天数：天
        # @type RemainDay: Integer
        # @param LicenseIds: 该类型的licenseId列表
        # @type LicenseIds: Array

        attr_accessor :Count, :Status, :ExpireTime, :Duration, :RemainDay, :LicenseIds

        def initialize(count=nil, status=nil, expiretime=nil, duration=nil, remainday=nil, licenseids=nil)
          @Count = count
          @Status = status
          @ExpireTime = expiretime
          @Duration = duration
          @RemainDay = remainday
          @LicenseIds = licenseids
        end

        def deserialize(params)
          @Count = params['Count']
          @Status = params['Status']
          @ExpireTime = params['ExpireTime']
          @Duration = params['Duration']
          @RemainDay = params['RemainDay']
          @LicenseIds = params['LicenseIds']
        end
      end

      # ModifyCallbackUrl请求参数结构体
      class ModifyCallbackUrlRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 项目id
        # @type ProjectId: String
        # @param CallbackUrl: 回调URL
        # @type CallbackUrl: String
        # @param SignKey: 回调签名密钥，用于校验回调信息的完整性
        # @type SignKey: String

        attr_accessor :ProjectId, :CallbackUrl, :SignKey

        def initialize(projectid=nil, callbackurl=nil, signkey=nil)
          @ProjectId = projectid
          @CallbackUrl = callbackurl
          @SignKey = signkey
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @CallbackUrl = params['CallbackUrl']
          @SignKey = params['SignKey']
        end
      end

      # ModifyCallbackUrl返回参数结构体
      class ModifyCallbackUrlResponse < TencentCloud::Common::AbstractModel
        # @param Code: 响应码，0：成功，其他：失败
        # @type Code: Integer
        # @param Msg: 响应消息，ok:成功，其他：失败
        # @type Msg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Code, :Msg, :RequestId

        def initialize(code=nil, msg=nil, requestid=nil)
          @Code = code
          @Msg = msg
          @RequestId = requestid
        end

        def deserialize(params)
          @Code = params['Code']
          @Msg = params['Msg']
          @RequestId = params['RequestId']
        end
      end

      # ModifyDevice请求参数结构体
      class ModifyDeviceRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 要修改设备归属项目的项目ID
        # @type ProjectId: String
        # @param DeviceId: 要修改设备的设备ID
        # @type DeviceId: String
        # @param DeviceName: 修改后的设备名称，不填则不修改
        # @type DeviceName: String
        # @param DeviceToken: 修改后的设备认证口令，不填则不修改
        # @type DeviceToken: String

        attr_accessor :ProjectId, :DeviceId, :DeviceName, :DeviceToken

        def initialize(projectid=nil, deviceid=nil, devicename=nil, devicetoken=nil)
          @ProjectId = projectid
          @DeviceId = deviceid
          @DeviceName = devicename
          @DeviceToken = devicetoken
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @DeviceId = params['DeviceId']
          @DeviceName = params['DeviceName']
          @DeviceToken = params['DeviceToken']
        end
      end

      # ModifyDevice返回参数结构体
      class ModifyDeviceResponse < TencentCloud::Common::AbstractModel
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

      # ModifyPolicy请求参数结构体
      class ModifyPolicyRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: <p>修改权限配置的项目ID</p>
        # @type ProjectId: String
        # @param RemoteDeviceId: <p>修改权限配置的远端设备ID</p>
        # @type RemoteDeviceId: String
        # @param FieldDeviceIds: <p>权限修改涉及的现场设备ID数组</p>
        # @type FieldDeviceIds: Array
        # @param PolicyMode: <p>修改的目标权限模式，black为黑名单，white为白名单</p>
        # @type PolicyMode: String
        # @param ModifyMode: <p>修改模式</p><p>枚举值：</p><ul><li>add： 新增（添加现场设备关联）</li><li>remove： 删除（解除现场设备关联）</li><li>set： 更新（更新现场设备关联）</li></ul>
        # @type ModifyMode: String

        attr_accessor :ProjectId, :RemoteDeviceId, :FieldDeviceIds, :PolicyMode, :ModifyMode

        def initialize(projectid=nil, remotedeviceid=nil, fielddeviceids=nil, policymode=nil, modifymode=nil)
          @ProjectId = projectid
          @RemoteDeviceId = remotedeviceid
          @FieldDeviceIds = fielddeviceids
          @PolicyMode = policymode
          @ModifyMode = modifymode
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @RemoteDeviceId = params['RemoteDeviceId']
          @FieldDeviceIds = params['FieldDeviceIds']
          @PolicyMode = params['PolicyMode']
          @ModifyMode = params['ModifyMode']
        end
      end

      # ModifyPolicy返回参数结构体
      class ModifyPolicyResponse < TencentCloud::Common::AbstractModel
        # @param FailedInsertIds: <p>添加关联失败的现场设备ID列表</p>
        # @type FailedInsertIds: Array
        # @param FailedDeleteIds: <p>解除关联失败的现场设备ID列表</p>
        # @type FailedDeleteIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FailedInsertIds, :FailedDeleteIds, :RequestId

        def initialize(failedinsertids=nil, faileddeleteids=nil, requestid=nil)
          @FailedInsertIds = failedinsertids
          @FailedDeleteIds = faileddeleteids
          @RequestId = requestid
        end

        def deserialize(params)
          @FailedInsertIds = params['FailedInsertIds']
          @FailedDeleteIds = params['FailedDeleteIds']
          @RequestId = params['RequestId']
        end
      end

      # ModifyProject请求参数结构体
      class ModifyProjectRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: <p>项目ID</p>
        # @type ProjectId: String
        # @param ProjectName: <p>修改后的项目名称，不填则不修改</p>
        # @type ProjectName: String
        # @param ProjectDescription: <p>修改后的项目描述，不填则不修改</p>
        # @type ProjectDescription: String
        # @param PolicyMode: <p>修改后的权限模式，black为黑名单，white为白名单,不填则不修改</p>
        # @type PolicyMode: String

        attr_accessor :ProjectId, :ProjectName, :ProjectDescription, :PolicyMode

        def initialize(projectid=nil, projectname=nil, projectdescription=nil, policymode=nil)
          @ProjectId = projectid
          @ProjectName = projectname
          @ProjectDescription = projectdescription
          @PolicyMode = policymode
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @ProjectName = params['ProjectName']
          @ProjectDescription = params['ProjectDescription']
          @PolicyMode = params['PolicyMode']
        end
      end

      # ModifyProject返回参数结构体
      class ModifyProjectResponse < TencentCloud::Common::AbstractModel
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

      # ModifyProjectSecMode请求参数结构体
      class ModifyProjectSecModeRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 项目ID
        # @type ProjectId: String
        # @param Mode: 安全模式
        # 0：关闭项目共享密钥
        # 1：开启项目共享密钥
        # @type Mode: Integer
        # @param Key: 项目密钥 32位 小写英文+数字；  项目密钥模式必填
        # @type Key: String
        # @param AutoRegister: 自动注册方式
        # 0：关闭自动注册
        # 1：仅允许现场设备自动注册
        # 2：仅允许远端设备自动注册
        # 3：允许现场和远端设备均自动注册
        # @type AutoRegister: Integer
        # @param FieldListEnable: 是否允许远端获取现场设备列表（getGwList）
        # 0：不允许
        # 1：允许
        # @type FieldListEnable: Integer

        attr_accessor :ProjectId, :Mode, :Key, :AutoRegister, :FieldListEnable

        def initialize(projectid=nil, mode=nil, key=nil, autoregister=nil, fieldlistenable=nil)
          @ProjectId = projectid
          @Mode = mode
          @Key = key
          @AutoRegister = autoregister
          @FieldListEnable = fieldlistenable
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @Mode = params['Mode']
          @Key = params['Key']
          @AutoRegister = params['AutoRegister']
          @FieldListEnable = params['FieldListEnable']
        end
      end

      # ModifyProjectSecMode返回参数结构体
      class ModifyProjectSecModeResponse < TencentCloud::Common::AbstractModel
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

      # 多网的网卡状态信息
      class MultiNet < TencentCloud::Common::AbstractModel
        # @param NetId: 网卡序号
        # @type NetId: Integer
        # @param NetIp: 网卡IP
        # @type NetIp: String
        # @param Rtt: 时延，单位ms
        # @type Rtt: Array
        # @param Lost: 丢包率，单位%
        # @type Lost: Array
        # @param SendBps: 发送bps，单位kbps
        # @type SendBps: Array
        # @param RecvBps: 接收bps，单位kbps
        # @type RecvBps: Array

        attr_accessor :NetId, :NetIp, :Rtt, :Lost, :SendBps, :RecvBps

        def initialize(netid=nil, netip=nil, rtt=nil, lost=nil, sendbps=nil, recvbps=nil)
          @NetId = netid
          @NetIp = netip
          @Rtt = rtt
          @Lost = lost
          @SendBps = sendbps
          @RecvBps = recvbps
        end

        def deserialize(params)
          @NetId = params['NetId']
          @NetIp = params['NetIp']
          @Rtt = params['Rtt']
          @Lost = params['Lost']
          @SendBps = params['SendBps']
          @RecvBps = params['RecvBps']
        end
      end

      # 单文件结果投递
      class OutputInfo < TencentCloud::Common::AbstractModel
        # @param Bucket: <p>存储桶名称</p>
        # @type Bucket: String
        # @param Endpoint: <p>存储服务地址</p>
        # @type Endpoint: String
        # @param Region: <p>存储区域</p>
        # @type Region: String
        # @param Key: <p>输出文件路径，如 output/result.json</p>
        # @type Key: String
        # @param Secret: <p>访问凭证，需对该桶有写入权限</p>
        # @type Secret: :class:`Tencentcloud::Trro.v20220325.models.SecretInfo`

        attr_accessor :Bucket, :Endpoint, :Region, :Key, :Secret

        def initialize(bucket=nil, endpoint=nil, region=nil, key=nil, secret=nil)
          @Bucket = bucket
          @Endpoint = endpoint
          @Region = region
          @Key = key
          @Secret = secret
        end

        def deserialize(params)
          @Bucket = params['Bucket']
          @Endpoint = params['Endpoint']
          @Region = params['Region']
          @Key = params['Key']
          unless params['Secret'].nil?
            @Secret = SecretInfo.new
            @Secret.deserialize(params['Secret'])
          end
        end
      end

      # 批量结果投递
      class OutputStorage < TencentCloud::Common::AbstractModel
        # @param Bucket: <p>存储桶名称</p>
        # @type Bucket: String
        # @param Endpoint: <p>存储服务地址</p>
        # @type Endpoint: String
        # @param Region: <p>存储区域</p>
        # @type Region: String
        # @param Secret: <p>访问凭证，需对该桶有写权限</p>
        # @type Secret: :class:`Tencentcloud::Trro.v20220325.models.SecretInfo`
        # @param Prefix: <p>输出目录前缀，不传写入桶根目录</p>
        # @type Prefix: String
        # @param NameRule: <p>输出文件名规则，支持变量 $FileName、$FileType、$TaskId、$YYYY、$mm、$dd、$HH、$MM、$SS，须至少含一个变量，默认 $FileName_$TaskId.json</p>
        # @type NameRule: String

        attr_accessor :Bucket, :Endpoint, :Region, :Secret, :Prefix, :NameRule

        def initialize(bucket=nil, endpoint=nil, region=nil, secret=nil, prefix=nil, namerule=nil)
          @Bucket = bucket
          @Endpoint = endpoint
          @Region = region
          @Secret = secret
          @Prefix = prefix
          @NameRule = namerule
        end

        def deserialize(params)
          @Bucket = params['Bucket']
          @Endpoint = params['Endpoint']
          @Region = params['Region']
          unless params['Secret'].nil?
            @Secret = SecretInfo.new
            @Secret.deserialize(params['Secret'])
          end
          @Prefix = params['Prefix']
          @NameRule = params['NameRule']
        end
      end

      # 权限信息
      class PolicyInfo < TencentCloud::Common::AbstractModel
        # @param RemoteDeviceId: 远端设备ID
        # @type RemoteDeviceId: String
        # @param FieldDeviceIds: 关联的现场设备ID
        # @type FieldDeviceIds: Array
        # @param ModifyTime: 最近添加时间
        # @type ModifyTime: String

        attr_accessor :RemoteDeviceId, :FieldDeviceIds, :ModifyTime

        def initialize(remotedeviceid=nil, fielddeviceids=nil, modifytime=nil)
          @RemoteDeviceId = remotedeviceid
          @FieldDeviceIds = fielddeviceids
          @ModifyTime = modifytime
        end

        def deserialize(params)
          @RemoteDeviceId = params['RemoteDeviceId']
          @FieldDeviceIds = params['FieldDeviceIds']
          @ModifyTime = params['ModifyTime']
        end
      end

      # 标注处理参数
      class ProcessParams < TencentCloud::Common::AbstractModel
        # @param Mode: <p>标注处理模式，预留字段</p>
        # @type Mode: String
        # @param Edition: <p>标注档位</p>
        # @type Edition: String
        # @param OutputList: <p>产出类型清单，取值由标注模式定义</p>
        # @type OutputList: Array
        # @param ExtraParams: <p>通用扩展参数，json格式字符串</p>
        # @type ExtraParams: String

        attr_accessor :Mode, :Edition, :OutputList, :ExtraParams

        def initialize(mode=nil, edition=nil, outputlist=nil, extraparams=nil)
          @Mode = mode
          @Edition = edition
          @OutputList = outputlist
          @ExtraParams = extraparams
        end

        def deserialize(params)
          @Mode = params['Mode']
          @Edition = params['Edition']
          @OutputList = params['OutputList']
          @ExtraParams = params['ExtraParams']
        end
      end

      # 项目信息
      class ProjectInfo < TencentCloud::Common::AbstractModel
        # @param ProjectId: 项目ID
        # @type ProjectId: String
        # @param ProjectName: 项目名称
        # @type ProjectName: String
        # @param ProjectDescription: 项目描述
        # @type ProjectDescription: String
        # @param PolicyMode: 项目权限模式，black为黑名单，white为白名单
        # @type PolicyMode: String
        # @param ModifyTime: 项目信息修改时间
        # @type ModifyTime: String

        attr_accessor :ProjectId, :ProjectName, :ProjectDescription, :PolicyMode, :ModifyTime

        def initialize(projectid=nil, projectname=nil, projectdescription=nil, policymode=nil, modifytime=nil)
          @ProjectId = projectid
          @ProjectName = projectname
          @ProjectDescription = projectdescription
          @PolicyMode = policymode
          @ModifyTime = modifytime
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @ProjectName = params['ProjectName']
          @ProjectDescription = params['ProjectDescription']
          @PolicyMode = params['PolicyMode']
          @ModifyTime = params['ModifyTime']
        end
      end

      # 转推参数，一个任务最多支持10个推流URL。
      class PublishParams < TencentCloud::Common::AbstractModel
        # @param PublishUrl: 腾讯云直播推流地址url
        # @type PublishUrl: String
        # @param IsTencentUrl: 是否是腾讯云CDN，0为转推非腾讯云CDN，1为转推腾讯CDN，不携带该参数默认为1。
        # @type IsTencentUrl: Integer

        attr_accessor :PublishUrl, :IsTencentUrl

        def initialize(publishurl=nil, istencenturl=nil)
          @PublishUrl = publishurl
          @IsTencentUrl = istencenturl
        end

        def deserialize(params)
          @PublishUrl = params['PublishUrl']
          @IsTencentUrl = params['IsTencentUrl']
        end
      end

      # 最新会话信息
      class RecentSessionInfo < TencentCloud::Common::AbstractModel
        # @param SessionId: 会话ID
        # @type SessionId: String
        # @param RemoteDeviceId: 远端设备ID
        # @type RemoteDeviceId: String
        # @param FieldDeviceId: 现场设备ID
        # @type FieldDeviceId: String
        # @param Resolution: 分辨率
        # @type Resolution: String
        # @param StartTime: 会话开始时间
        # @type StartTime: Integer
        # @param LatestUpdateTime: 最后更新时间
        # @type LatestUpdateTime: Integer

        attr_accessor :SessionId, :RemoteDeviceId, :FieldDeviceId, :Resolution, :StartTime, :LatestUpdateTime

        def initialize(sessionid=nil, remotedeviceid=nil, fielddeviceid=nil, resolution=nil, starttime=nil, latestupdatetime=nil)
          @SessionId = sessionid
          @RemoteDeviceId = remotedeviceid
          @FieldDeviceId = fielddeviceid
          @Resolution = resolution
          @StartTime = starttime
          @LatestUpdateTime = latestupdatetime
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @RemoteDeviceId = params['RemoteDeviceId']
          @FieldDeviceId = params['FieldDeviceId']
          @Resolution = params['Resolution']
          @StartTime = params['StartTime']
          @LatestUpdateTime = params['LatestUpdateTime']
        end
      end

      # RetryAnnotationTask请求参数结构体
      class RetryAnnotationTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>处理项 ID</p><p>取值参考：</p><ul><li><a href="https://cloud.tencent.com/document/api/1584/137347">CreateVideoAnnotationJob</a></li><li><a href="https://cloud.tencent.com/document/api/1584/137348">CreateBatchVideoAnnotationJob</a></li></ul><p>仅超时（3）或异常（4）状态可重试</p>
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # RetryAnnotationTask返回参数结构体
      class RetryAnnotationTaskResponse < TencentCloud::Common::AbstractModel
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

      # 单文件 COS 输入源
      class S3SourceInfo < TencentCloud::Common::AbstractModel
        # @param Bucket: <p>存储桶名称</p>
        # @type Bucket: String
        # @param Endpoint: <p>存储服务地址</p>
        # @type Endpoint: String
        # @param Region: <p>存储区域</p>
        # @type Region: String
        # @param Key: <p>视频文件路径</p>
        # @type Key: String
        # @param Secret: <p>访问凭证，需对该桶有读取权限</p>
        # @type Secret: :class:`Tencentcloud::Trro.v20220325.models.SecretInfo`
        # @param IsCos: <p>是否腾讯云 COS：1 是，0 否。使用腾讯云 COS 时必须传 1</p><p>取值范围：[0, 1]</p>
        # @type IsCos: Integer

        attr_accessor :Bucket, :Endpoint, :Region, :Key, :Secret, :IsCos

        def initialize(bucket=nil, endpoint=nil, region=nil, key=nil, secret=nil, iscos=nil)
          @Bucket = bucket
          @Endpoint = endpoint
          @Region = region
          @Key = key
          @Secret = secret
          @IsCos = iscos
        end

        def deserialize(params)
          @Bucket = params['Bucket']
          @Endpoint = params['Endpoint']
          @Region = params['Region']
          @Key = params['Key']
          unless params['Secret'].nil?
            @Secret = SecretInfo.new
            @Secret.deserialize(params['Secret'])
          end
          @IsCos = params['IsCos']
        end
      end

      # 访问凭证
      class SecretInfo < TencentCloud::Common::AbstractModel
        # @param SecretId: <p>密钥 ID</p>
        # @type SecretId: String
        # @param SecretKey: <p>密钥 Key</p>
        # @type SecretKey: String

        attr_accessor :SecretId, :SecretKey

        def initialize(secretid=nil, secretkey=nil)
          @SecretId = secretid
          @SecretKey = secretkey
        end

        def deserialize(params)
          @SecretId = params['SecretId']
          @SecretKey = params['SecretKey']
        end
      end

      # 会话数据详单（按设备区分）
      class SessionDeviceDetail < TencentCloud::Common::AbstractModel
        # @param DeviceType: <p>设备类型：field或remote</p>
        # @type DeviceType: String
        # @param StartTime: <p>起始点位时间，单位：秒</p>
        # @type StartTime: Integer
        # @param EndTime: <p>结束点位时间，单位：秒</p>
        # @type EndTime: Integer
        # @param SessionId: <p>会话ID</p>
        # @type SessionId: String
        # @param Rate: <p>码率，单位：kbps</p>
        # @type Rate: Array
        # @param Fps: <p>帧率</p>
        # @type Fps: Array
        # @param Lost: <p>丢包率，单位：%</p>
        # @type Lost: Array
        # @param NetworkLatency: <p>网络时延，单位：ms</p>
        # @type NetworkLatency: Array
        # @param VideoLatency: <p>视频时延，单位：ms</p>
        # @type VideoLatency: Array
        # @param CpuUsed: <p>CPU使用率，单位：%</p>
        # @type CpuUsed: Array
        # @param MemUsed: <p>内存使用率，单位：%</p>
        # @type MemUsed: Array
        # @param TimeOffset: <p>时间偏移量，单位：秒</p>
        # @type TimeOffset: Array
        # @param ProjectId: <p>项目ID</p>
        # @type ProjectId: String
        # @param DeviceId: <p>设备ID</p>
        # @type DeviceId: String
        # @param Ver: <p>sdk版本</p>
        # @type Ver: String
        # @param SdkMode: <p>模式(p2p/server)</p>
        # @type SdkMode: String
        # @param DecodeCost: <p>解码耗时，单位：ms</p>
        # @type DecodeCost: Array
        # @param RenderConst: <p>【已废弃，使用RenderCost】</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RenderConst: Array
        # @param K100: <p>卡顿k100</p>
        # @type K100: Array
        # @param K150: <p>卡顿k150</p>
        # @type K150: Array
        # @param NACK: <p>nack请求数</p>
        # @type NACK: Array
        # @param BitRateEstimate: <p>服务端调控码率,单位：kbps</p>
        # @type BitRateEstimate: Array
        # @param Width: <p>宽度</p>
        # @type Width: Integer
        # @param Height: <p>高度</p>
        # @type Height: Integer
        # @param EncodeCost: <p>编码耗时，单位：ms</p>
        # @type EncodeCost: Array
        # @param CaptureCost: <p>采集耗时，单位：ms</p>
        # @type CaptureCost: Array
        # @param RenderCost: <p>渲染耗时，单位：ms</p>
        # @type RenderCost: Array
        # @param ConfigWidth: <p>配置宽度</p>
        # @type ConfigWidth: Integer
        # @param ConfigHeight: <p>配置高度</p>
        # @type ConfigHeight: Integer
        # @param FrameDelta: <p>平均帧间隔</p>
        # @type FrameDelta: Array
        # @param MaxFrameDelta: <p>最大帧间隔</p>
        # @type MaxFrameDelta: Array
        # @param TotalBitrateEstimate: <p>总码率评估,单位：kbps</p>
        # @type TotalBitrateEstimate: Array
        # @param Lag100Duration: <p>帧间隔大于100ms的卡顿时长</p>
        # @type Lag100Duration: Array
        # @param Lag150Duration: <p>帧间隔大于150ms的卡顿时长</p>
        # @type Lag150Duration: Array
        # @param MultiMode: <p>是否开启多网：0 单网，1 多网</p>
        # @type MultiMode: Integer
        # @param MultiNet: <p>多网卡信息</p>
        # @type MultiNet: Array
        # @param ControlLatency: <p>现场设备和远端设备消息通道往返延迟</p><p>单位：毫秒ms</p>
        # @type ControlLatency: Array

        attr_accessor :DeviceType, :StartTime, :EndTime, :SessionId, :Rate, :Fps, :Lost, :NetworkLatency, :VideoLatency, :CpuUsed, :MemUsed, :TimeOffset, :ProjectId, :DeviceId, :Ver, :SdkMode, :DecodeCost, :RenderConst, :K100, :K150, :NACK, :BitRateEstimate, :Width, :Height, :EncodeCost, :CaptureCost, :RenderCost, :ConfigWidth, :ConfigHeight, :FrameDelta, :MaxFrameDelta, :TotalBitrateEstimate, :Lag100Duration, :Lag150Duration, :MultiMode, :MultiNet, :ControlLatency
        extend Gem::Deprecate
        deprecate :RenderConst, :none, 2026, 12
        deprecate :RenderConst=, :none, 2026, 12

        def initialize(devicetype=nil, starttime=nil, endtime=nil, sessionid=nil, rate=nil, fps=nil, lost=nil, networklatency=nil, videolatency=nil, cpuused=nil, memused=nil, timeoffset=nil, projectid=nil, deviceid=nil, ver=nil, sdkmode=nil, decodecost=nil, renderconst=nil, k100=nil, k150=nil, nack=nil, bitrateestimate=nil, width=nil, height=nil, encodecost=nil, capturecost=nil, rendercost=nil, configwidth=nil, configheight=nil, framedelta=nil, maxframedelta=nil, totalbitrateestimate=nil, lag100duration=nil, lag150duration=nil, multimode=nil, multinet=nil, controllatency=nil)
          @DeviceType = devicetype
          @StartTime = starttime
          @EndTime = endtime
          @SessionId = sessionid
          @Rate = rate
          @Fps = fps
          @Lost = lost
          @NetworkLatency = networklatency
          @VideoLatency = videolatency
          @CpuUsed = cpuused
          @MemUsed = memused
          @TimeOffset = timeoffset
          @ProjectId = projectid
          @DeviceId = deviceid
          @Ver = ver
          @SdkMode = sdkmode
          @DecodeCost = decodecost
          @RenderConst = renderconst
          @K100 = k100
          @K150 = k150
          @NACK = nack
          @BitRateEstimate = bitrateestimate
          @Width = width
          @Height = height
          @EncodeCost = encodecost
          @CaptureCost = capturecost
          @RenderCost = rendercost
          @ConfigWidth = configwidth
          @ConfigHeight = configheight
          @FrameDelta = framedelta
          @MaxFrameDelta = maxframedelta
          @TotalBitrateEstimate = totalbitrateestimate
          @Lag100Duration = lag100duration
          @Lag150Duration = lag150duration
          @MultiMode = multimode
          @MultiNet = multinet
          @ControlLatency = controllatency
        end

        def deserialize(params)
          @DeviceType = params['DeviceType']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @SessionId = params['SessionId']
          @Rate = params['Rate']
          @Fps = params['Fps']
          @Lost = params['Lost']
          @NetworkLatency = params['NetworkLatency']
          @VideoLatency = params['VideoLatency']
          @CpuUsed = params['CpuUsed']
          @MemUsed = params['MemUsed']
          @TimeOffset = params['TimeOffset']
          @ProjectId = params['ProjectId']
          @DeviceId = params['DeviceId']
          @Ver = params['Ver']
          @SdkMode = params['SdkMode']
          @DecodeCost = params['DecodeCost']
          @RenderConst = params['RenderConst']
          @K100 = params['K100']
          @K150 = params['K150']
          @NACK = params['NACK']
          @BitRateEstimate = params['BitRateEstimate']
          @Width = params['Width']
          @Height = params['Height']
          @EncodeCost = params['EncodeCost']
          @CaptureCost = params['CaptureCost']
          @RenderCost = params['RenderCost']
          @ConfigWidth = params['ConfigWidth']
          @ConfigHeight = params['ConfigHeight']
          @FrameDelta = params['FrameDelta']
          @MaxFrameDelta = params['MaxFrameDelta']
          @TotalBitrateEstimate = params['TotalBitrateEstimate']
          @Lag100Duration = params['Lag100Duration']
          @Lag150Duration = params['Lag150Duration']
          @MultiMode = params['MultiMode']
          unless params['MultiNet'].nil?
            @MultiNet = []
            params['MultiNet'].each do |i|
              multinet_tmp = MultiNet.new
              multinet_tmp.deserialize(i)
              @MultiNet << multinet_tmp
            end
          end
          @ControlLatency = params['ControlLatency']
        end
      end

      # 会话信息
      class SessionInfo < TencentCloud::Common::AbstractModel
        # @param SessionId: 会话ID
        # @type SessionId: String
        # @param RemoteDeviceId: 远端设备ID
        # @type RemoteDeviceId: String
        # @param FieldDeviceId: 现场设备ID
        # @type FieldDeviceId: String
        # @param Resolution: 分辨率
        # @type Resolution: String
        # @param StartTime: 会话开始时间
        # @type StartTime: Integer
        # @param EndTime: 会话结束时间
        # @type EndTime: Integer
        # @param Quality: 通话质量：good|normal|bad，对应优良差
        # @type Quality: String

        attr_accessor :SessionId, :RemoteDeviceId, :FieldDeviceId, :Resolution, :StartTime, :EndTime, :Quality

        def initialize(sessionid=nil, remotedeviceid=nil, fielddeviceid=nil, resolution=nil, starttime=nil, endtime=nil, quality=nil)
          @SessionId = sessionid
          @RemoteDeviceId = remotedeviceid
          @FieldDeviceId = fielddeviceid
          @Resolution = resolution
          @StartTime = starttime
          @EndTime = endtime
          @Quality = quality
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @RemoteDeviceId = params['RemoteDeviceId']
          @FieldDeviceId = params['FieldDeviceId']
          @Resolution = params['Resolution']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Quality = params['Quality']
        end
      end

      # 单位时间间隔的会话统计数据
      class SessionIntervalStatistic < TencentCloud::Common::AbstractModel
        # @param ActiveFieldDeviceNum: 活跃现场设备数
        # @type ActiveFieldDeviceNum: Integer
        # @param ActiveRemoteDeviceNum: 活跃远端设备数
        # @type ActiveRemoteDeviceNum: Integer
        # @param SessionNum: 会话数量
        # @type SessionNum: Integer
        # @param TotalDuration: 会话时长，单位：分钟
        # @type TotalDuration: Integer
        # @param StartTime: 时间戳，单位：秒
        # @type StartTime: Integer
        # @param EndTime: 时间戳，单位：秒
        # @type EndTime: Integer
        # @param NotBadSessionRatio: 优良会话占比，单位：%
        # @type NotBadSessionRatio: Integer

        attr_accessor :ActiveFieldDeviceNum, :ActiveRemoteDeviceNum, :SessionNum, :TotalDuration, :StartTime, :EndTime, :NotBadSessionRatio

        def initialize(activefielddevicenum=nil, activeremotedevicenum=nil, sessionnum=nil, totalduration=nil, starttime=nil, endtime=nil, notbadsessionratio=nil)
          @ActiveFieldDeviceNum = activefielddevicenum
          @ActiveRemoteDeviceNum = activeremotedevicenum
          @SessionNum = sessionnum
          @TotalDuration = totalduration
          @StartTime = starttime
          @EndTime = endtime
          @NotBadSessionRatio = notbadsessionratio
        end

        def deserialize(params)
          @ActiveFieldDeviceNum = params['ActiveFieldDeviceNum']
          @ActiveRemoteDeviceNum = params['ActiveRemoteDeviceNum']
          @SessionNum = params['SessionNum']
          @TotalDuration = params['TotalDuration']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @NotBadSessionRatio = params['NotBadSessionRatio']
        end
      end

      # StartPublishLiveStream请求参数结构体
      class StartPublishLiveStreamRequest < TencentCloud::Common::AbstractModel
        # @param WithTranscoding: 是否转码，0表示无需转码，1表示需要转码。是否收取转码费是由WithTranscoding参数决定的，WithTranscoding为0，表示旁路转推，不会收取转码费用，WithTranscoding为1，表示混流转推，会收取转码费用。 示例值：1
        # @type WithTranscoding: Integer
        # @param MaxIdleTime: 所有参与混流转推的主播持续离开TRTC房间或切换成观众超过MaxIdleTime的时长，自动停止转推，单位：秒。默认值为 30 秒，该值需大于等于 5秒，且小于等于 86400秒(24小时)。
        # @type MaxIdleTime: Integer
        # @param VideoParams: 转推视频参数
        # @type VideoParams: :class:`Tencentcloud::Trro.v20220325.models.VideoParams`
        # @param PublishParams: 转推的URL参数，一个任务最多支持10个推流URL
        # @type PublishParams: Array

        attr_accessor :WithTranscoding, :MaxIdleTime, :VideoParams, :PublishParams

        def initialize(withtranscoding=nil, maxidletime=nil, videoparams=nil, publishparams=nil)
          @WithTranscoding = withtranscoding
          @MaxIdleTime = maxidletime
          @VideoParams = videoparams
          @PublishParams = publishparams
        end

        def deserialize(params)
          @WithTranscoding = params['WithTranscoding']
          @MaxIdleTime = params['MaxIdleTime']
          unless params['VideoParams'].nil?
            @VideoParams = VideoParams.new
            @VideoParams.deserialize(params['VideoParams'])
          end
          unless params['PublishParams'].nil?
            @PublishParams = []
            params['PublishParams'].each do |i|
              publishparams_tmp = PublishParams.new
              publishparams_tmp.deserialize(i)
              @PublishParams << publishparams_tmp
            end
          end
        end
      end

      # StartPublishLiveStream返回参数结构体
      class StartPublishLiveStreamResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 用于唯一标识转推任务，由腾讯云服务端生成，后续停止请求需要携带TaskiD参数。
        # @type TaskId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskId, :RequestId

        def initialize(taskid=nil, requestid=nil)
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # StopPublishLiveStream请求参数结构体
      class StopPublishLiveStreamRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 唯一标识转推任务。
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # StopPublishLiveStream返回参数结构体
      class StopPublishLiveStreamResponse < TencentCloud::Common::AbstractModel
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

      # 处理项信息
      class Task < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>处理项 ID</p>
        # @type TaskId: String
        # @param FileName: <p>视频文件名</p>
        # @type FileName: String
        # @param Status: <p>处理项状态：1 未处理，2 处理中，3 超时，4 异常，5待确认，6 成功</p><p>枚举值：</p><ul><li>1： 未处理</li><li>2： 处理中</li><li>3： 超时</li><li>4： 异常</li><li>5： 待确认</li><li>6： 成功</li></ul>
        # @type Status: Integer
        # @param InputPath: <p>视频完整路径（S3源为桶名/文件key；HTTP源为完整URL）</p>
        # @type InputPath: String
        # @param ErrorMsg: <p>失败原因，成功为空</p>
        # @type ErrorMsg: String
        # @param CreateTime: <p>创建时间，Unix 时间戳（秒）</p>
        # @type CreateTime: String
        # @param FinishTime: <p>完成时间，Unix 时间戳（秒），进行中为 0</p>
        # @type FinishTime: String

        attr_accessor :TaskId, :FileName, :Status, :InputPath, :ErrorMsg, :CreateTime, :FinishTime

        def initialize(taskid=nil, filename=nil, status=nil, inputpath=nil, errormsg=nil, createtime=nil, finishtime=nil)
          @TaskId = taskid
          @FileName = filename
          @Status = status
          @InputPath = inputpath
          @ErrorMsg = errormsg
          @CreateTime = createtime
          @FinishTime = finishtime
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @FileName = params['FileName']
          @Status = params['Status']
          @InputPath = params['InputPath']
          @ErrorMsg = params['ErrorMsg']
          @CreateTime = params['CreateTime']
          @FinishTime = params['FinishTime']
        end
      end

      # 原视频流参数列表
      class VideoList < TencentCloud::Common::AbstractModel
        # @param ProjectId: 项目id
        # @type ProjectId: String
        # @param DeviceId: 设备id
        # @type DeviceId: String
        # @param VideoStreamId: 流id
        # @type VideoStreamId: Integer
        # @param Width: 子画面在输出时的宽度，单位为像素值，不填默认为0。
        # @type Width: Integer
        # @param Height: 子画面在输出时的高度，单位为像素值，不填默认为0。
        # @type Height: Integer

        attr_accessor :ProjectId, :DeviceId, :VideoStreamId, :Width, :Height

        def initialize(projectid=nil, deviceid=nil, videostreamid=nil, width=nil, height=nil)
          @ProjectId = projectid
          @DeviceId = deviceid
          @VideoStreamId = videostreamid
          @Width = width
          @Height = height
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @DeviceId = params['DeviceId']
          @VideoStreamId = params['VideoStreamId']
          @Width = params['Width']
          @Height = params['Height']
        end
      end

      # 转推视频参数
      class VideoParams < TencentCloud::Common::AbstractModel
        # @param Width: 输出流宽，音视频输出时必填。取值范围[0,1920]，单位为像素值。
        # @type Width: Integer
        # @param Height: 输出流高，音视频输出时必填。取值范围[0,1080]，单位为像素值。
        # @type Height: Integer
        # @param Fps: 输出流帧率，音视频输出时必填。取值范围[1,60]，表示混流的输出帧率可选范围为1到60fps。
        # @type Fps: Integer
        # @param BitRate: 输出流码率，音视频输出时必填。取值范围[1,10000]，单位为kbps。
        # @type BitRate: Integer
        # @param Gop: 输出流gop，音视频输出时必填。取值范围[1,5]，单位为秒。
        # @type Gop: Integer
        # @param VideoList: 转推视频流列表
        # @type VideoList: Array

        attr_accessor :Width, :Height, :Fps, :BitRate, :Gop, :VideoList

        def initialize(width=nil, height=nil, fps=nil, bitrate=nil, gop=nil, videolist=nil)
          @Width = width
          @Height = height
          @Fps = fps
          @BitRate = bitrate
          @Gop = gop
          @VideoList = videolist
        end

        def deserialize(params)
          @Width = params['Width']
          @Height = params['Height']
          @Fps = params['Fps']
          @BitRate = params['BitRate']
          @Gop = params['Gop']
          unless params['VideoList'].nil?
            @VideoList = []
            params['VideoList'].each do |i|
              videolist_tmp = VideoList.new
              videolist_tmp.deserialize(i)
              @VideoList << videolist_tmp
            end
          end
        end
      end

    end
  end
end

