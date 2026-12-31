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
  module Tokenhub
    module V20260322
      # API 密钥详情
      class ApiKeyDetail < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: <p>API 密钥 ID。</p>
        # @type ApiKeyId: String
        # @param Name: <p>名称。</p>
        # @type Name: String
        # @param ApiKey: <p>API 密钥值。接口返回脱敏值</p>
        # @type ApiKey: String
        # @param Remark: <p>备注。</p>
        # @type Remark: String
        # @param Platform: <p>平台类型。当前支持填值：maas</p>
        # @type Platform: String
        # @param Uin: <p>主账号。</p>
        # @type Uin: String
        # @param SubUin: <p>子账号。</p>
        # @type SubUin: String
        # @param Status: <p>状态。取值：enable（启用）、disable（禁用）。</p>
        # @type Status: String
        # @param BindType: <p>绑定类型。取值：all（全部模型和服务）、model_all_endpoint_custom（全部模型+自定义服务）、model_custom_endpoint_all（自定义模型+全部服务）、model_custom_endpoint_custom（自定义模型+自定义服务）。</p>
        # @type BindType: String
        # @param CreateTime: <p>创建时间。格式：YYYY-MM-DD HH:mm:ss。</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间。格式：YYYY-MM-DD HH:mm:ss。</p>
        # @type UpdateTime: String
        # @param AppId: <p>应用 ID。</p>
        # @type AppId: String
        # @param Editable: <p>是否可编辑。true 表示可编辑，false 表示不可编辑。</p>
        # @type Editable: Boolean
        # @param BindingItems: <p>绑定资源列表，区分 endpoint 和 model 类型。</p>
        # @type BindingItems: Array
        # @param IpWhitelist: <p>IP 白名单列表。支持 IPv4 和 CIDR 格式。空数组表示不限制 IP。</p>
        # @type IpWhitelist: Array
        # @param Creator: <p>当Platform为maas时该字段为空</p>
        # @type Creator: String
        # @param QuotaSet: <p>Token 限额信息多维度列表。未配置限额时不返回该字段。</p>
        # @type QuotaSet: Array
        # @param QuotaStatus: <p>Token 限额状态。空字符串表示未配置任何限额包；active 表示已配置且当前可用；inactive 表示已配置但额度耗尽</p>
        # @type QuotaStatus: String
        # @param WorkspaceId: <p>所属企业空间 ID。</p>
        # @type WorkspaceId: String

        attr_accessor :ApiKeyId, :Name, :ApiKey, :Remark, :Platform, :Uin, :SubUin, :Status, :BindType, :CreateTime, :UpdateTime, :AppId, :Editable, :BindingItems, :IpWhitelist, :Creator, :QuotaSet, :QuotaStatus, :WorkspaceId

        def initialize(apikeyid=nil, name=nil, apikey=nil, remark=nil, platform=nil, uin=nil, subuin=nil, status=nil, bindtype=nil, createtime=nil, updatetime=nil, appid=nil, editable=nil, bindingitems=nil, ipwhitelist=nil, creator=nil, quotaset=nil, quotastatus=nil, workspaceid=nil)
          @ApiKeyId = apikeyid
          @Name = name
          @ApiKey = apikey
          @Remark = remark
          @Platform = platform
          @Uin = uin
          @SubUin = subuin
          @Status = status
          @BindType = bindtype
          @CreateTime = createtime
          @UpdateTime = updatetime
          @AppId = appid
          @Editable = editable
          @BindingItems = bindingitems
          @IpWhitelist = ipwhitelist
          @Creator = creator
          @QuotaSet = quotaset
          @QuotaStatus = quotastatus
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
          @Name = params['Name']
          @ApiKey = params['ApiKey']
          @Remark = params['Remark']
          @Platform = params['Platform']
          @Uin = params['Uin']
          @SubUin = params['SubUin']
          @Status = params['Status']
          @BindType = params['BindType']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @AppId = params['AppId']
          @Editable = params['Editable']
          unless params['BindingItems'].nil?
            @BindingItems = []
            params['BindingItems'].each do |i|
              bindingitem_tmp = BindingItem.new
              bindingitem_tmp.deserialize(i)
              @BindingItems << bindingitem_tmp
            end
          end
          @IpWhitelist = params['IpWhitelist']
          @Creator = params['Creator']
          unless params['QuotaSet'].nil?
            @QuotaSet = []
            params['QuotaSet'].each do |i|
              quotainfo_tmp = QuotaInfo.new
              quotainfo_tmp.deserialize(i)
              @QuotaSet << quotainfo_tmp
            end
          end
          @QuotaStatus = params['QuotaStatus']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # 批量创建失败项
      class BatchCreateFailedItem < TencentCloud::Common::AbstractModel
        # @param Index: 失败项的序号（从 1 开始，对应后缀编号）。
        # @type Index: Integer
        # @param Name: 失败项的名称。
        # @type Name: String
        # @param Reason: 失败原因。
        # @type Reason: String

        attr_accessor :Index, :Name, :Reason

        def initialize(index=nil, name=nil, reason=nil)
          @Index = index
          @Name = name
          @Reason = reason
        end

        def deserialize(params)
          @Index = params['Index']
          @Name = params['Name']
          @Reason = params['Reason']
        end
      end

      # 绑定资源项
      class BindingItem < TencentCloud::Common::AbstractModel
        # @param ResourceId: <p>资源 ID（模型 ID 或服务 ID）。</p>
        # @type ResourceId: String
        # @param ResourceType: <p>资源类型。取值：endpoint（推理服务）、model（模型）。推荐绑定endpoint，绑定model即将下线。已绑定model的apikey仍可使用，但控制台回显将不会展示模型绑定列表。</p><p>枚举值：</p><ul><li>endpoint： 绑定到endpoint（默认推理服务或自定义推理服务）</li></ul>
        # @type ResourceType: String
        # @param Status: <p>资源状态</p>
        # @type Status: String

        attr_accessor :ResourceId, :ResourceType, :Status

        def initialize(resourceid=nil, resourcetype=nil, status=nil)
          @ResourceId = resourceid
          @ResourceType = resourcetype
          @Status = status
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @ResourceType = params['ResourceType']
          @Status = params['Status']
        end
      end

      # CreateApiKey请求参数结构体
      class CreateApiKeyRequest < TencentCloud::Common::AbstractModel
        # @param ApiKeyName: <p>API 密钥名称，创建后不可修改。</p>
        # @type ApiKeyName: String
        # @param Platform: <p>平台类型。取值：maas</p>
        # @type Platform: String
        # @param BindType: <p>绑定类型。取值：all（全部模型和接入点）、model_custom_endpoint_custom（自定义模型+自定义接入点）。</p><p>枚举值：</p><ul><li>all： 全部模型和接入点</li><li>model_custom_endpoint_custom： 自定义模型+自定义接入点</li></ul>
        # @type BindType: String
        # @param Remark: <p>备注信息</p>
        # @type Remark: String
        # @param Status: <p>初始状态。取值：enable（启用）、disable（禁用）。不传默认 enable。</p>
        # @type Status: String
        # @param Bindings: <p>资源绑定列表（model 和 endpoint 混合），每项需显式指定 ResourceType。BindType 为 all 时不填；BindType 为model_custom_endpoint_custom时必填。</p>
        # @type Bindings: Array
        # @param IpWhitelist: <p>IP 白名单列表。支持 IPv4（如 1.2.3.4）和 CIDR（如 10.0.0.0/24）格式，IPv6暂不支持。最多 50 个条目，不支持重复。不传或传空数组表示不限制 IP。</p>
        # @type IpWhitelist: Array
        # @param Quotas: <p>Token 限额配置多维度列表。可选，不传表示不开启限额。</p>
        # @type Quotas: Array

        attr_accessor :ApiKeyName, :Platform, :BindType, :Remark, :Status, :Bindings, :IpWhitelist, :Quotas

        def initialize(apikeyname=nil, platform=nil, bindtype=nil, remark=nil, status=nil, bindings=nil, ipwhitelist=nil, quotas=nil)
          @ApiKeyName = apikeyname
          @Platform = platform
          @BindType = bindtype
          @Remark = remark
          @Status = status
          @Bindings = bindings
          @IpWhitelist = ipwhitelist
          @Quotas = quotas
        end

        def deserialize(params)
          @ApiKeyName = params['ApiKeyName']
          @Platform = params['Platform']
          @BindType = params['BindType']
          @Remark = params['Remark']
          @Status = params['Status']
          unless params['Bindings'].nil?
            @Bindings = []
            params['Bindings'].each do |i|
              bindingitem_tmp = BindingItem.new
              bindingitem_tmp.deserialize(i)
              @Bindings << bindingitem_tmp
            end
          end
          @IpWhitelist = params['IpWhitelist']
          unless params['Quotas'].nil?
            @Quotas = []
            params['Quotas'].each do |i|
              quotacreateitem_tmp = QuotaCreateItem.new
              quotacreateitem_tmp.deserialize(i)
              @Quotas << quotacreateitem_tmp
            end
          end
        end
      end

      # CreateApiKey返回参数结构体
      class CreateApiKeyResponse < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: <p>apikey id</p>
        # @type ApiKeyId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ApiKeyId, :RequestId

        def initialize(apikeyid=nil, requestid=nil)
          @ApiKeyId = apikeyid
          @RequestId = requestid
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
          @RequestId = params['RequestId']
        end
      end

      # 批量创建成功项
      class CreateApiKeysResultItem < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: APIKey ID。
        # @type ApiKeyId: String

        attr_accessor :ApiKeyId

        def initialize(apikeyid=nil)
          @ApiKeyId = apikeyid
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
        end
      end

      # CreateEndpoint请求参数结构体
      class CreateEndpointRequest < TencentCloud::Common::AbstractModel
        # @param EndpointName: <p>服务名称。最大 64 字符。</p>
        # @type EndpointName: String
        # @param ModelId: <p>模型 ID。可通过 DescribeModelList 接口获取。</p>
        # @type ModelId: String
        # @param ServiceType: <p>服务类型。取值：TEXT_GENERATION（文本生成）、IMAGE_GENERATION（图片生成）、VIDEO_GENERATION（视频生成）。</p>
        # @type ServiceType: String
        # @param ChargeType: <p>计费方式。取值：FREE（免费体验）、TOKEN（按 Token 计费）、TPM（TPM 保障）、COMPUTE_UNIT（按算力单元计费）。</p>
        # @type ChargeType: String
        # @param RPM: <p>RPM（每分钟请求数）限流上限。可选。必须大于 0，且不能超过用户在该模型上的 RPM 上限。不传则使用默认值（60）。</p>
        # @type RPM: Integer
        # @param TPM: <p>TPM（每分钟 Token 数）限流上限，单位为 tokens/min。可选。必须大于 0，且不能超过用户在该模型上的 TPM 上限。设置后会同时作用于输入 TPM 和输出 TPM。不传则使用默认值（0 表示不限流）。</p>
        # @type TPM: Integer
        # @param AutoAdjustQuota: <p>自动调整配额</p>
        # @type AutoAdjustQuota: Integer
        # @param EndpointId: <p>自定义推理服务 id</p>
        # @type EndpointId: String

        attr_accessor :EndpointName, :ModelId, :ServiceType, :ChargeType, :RPM, :TPM, :AutoAdjustQuota, :EndpointId

        def initialize(endpointname=nil, modelid=nil, servicetype=nil, chargetype=nil, rpm=nil, tpm=nil, autoadjustquota=nil, endpointid=nil)
          @EndpointName = endpointname
          @ModelId = modelid
          @ServiceType = servicetype
          @ChargeType = chargetype
          @RPM = rpm
          @TPM = tpm
          @AutoAdjustQuota = autoadjustquota
          @EndpointId = endpointid
        end

        def deserialize(params)
          @EndpointName = params['EndpointName']
          @ModelId = params['ModelId']
          @ServiceType = params['ServiceType']
          @ChargeType = params['ChargeType']
          @RPM = params['RPM']
          @TPM = params['TPM']
          @AutoAdjustQuota = params['AutoAdjustQuota']
          @EndpointId = params['EndpointId']
        end
      end

      # CreateEndpoint返回参数结构体
      class CreateEndpointResponse < TencentCloud::Common::AbstractModel
        # @param EndpointId: <p>推理服务 ID。</p>
        # @type EndpointId: String
        # @param Endpoint: <p>推理服务详情信息。</p>
        # @type Endpoint: :class:`Tencentcloud::Tokenhub.v20260322.models.EndpointCreateDetail`
        # @param StopReason: <p>停止原因。当推理服务状态为已停止时返回。取值：FREE_QUOTA_EXHAUSTED（免费额度已用尽）、NO_FREE_PACKAGE（无可用免费包）、INSUFFICIENT_BALANCE（余额不足）、BILLING_ISOLATED（账户欠费隔离）、INTERNAL_ERROR（内部错误）。</p>
        # @type StopReason: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EndpointId, :Endpoint, :StopReason, :RequestId

        def initialize(endpointid=nil, endpoint=nil, stopreason=nil, requestid=nil)
          @EndpointId = endpointid
          @Endpoint = endpoint
          @StopReason = stopreason
          @RequestId = requestid
        end

        def deserialize(params)
          @EndpointId = params['EndpointId']
          unless params['Endpoint'].nil?
            @Endpoint = EndpointCreateDetail.new
            @Endpoint.deserialize(params['Endpoint'])
          end
          @StopReason = params['StopReason']
          @RequestId = params['RequestId']
        end
      end

      # CreateGlossaryEntries请求参数结构体
      class CreateGlossaryEntriesRequest < TencentCloud::Common::AbstractModel
        # @param GlossaryId: 术语库 ID。可通过 DescribeGlossaries 接口获取。
        # @type GlossaryId: String
        # @param Entries: 术语条目列表。单次最多 100 个。
        # @type Entries: Array

        attr_accessor :GlossaryId, :Entries

        def initialize(glossaryid=nil, entries=nil)
          @GlossaryId = glossaryid
          @Entries = entries
        end

        def deserialize(params)
          @GlossaryId = params['GlossaryId']
          unless params['Entries'].nil?
            @Entries = []
            params['Entries'].each do |i|
              glossaryentryinput_tmp = GlossaryEntryInput.new
              glossaryentryinput_tmp.deserialize(i)
              @Entries << glossaryentryinput_tmp
            end
          end
        end
      end

      # CreateGlossaryEntries返回参数结构体
      class CreateGlossaryEntriesResponse < TencentCloud::Common::AbstractModel
        # @param Entries: 创建成功的术语条目列表。
        # @type Entries: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Entries, :RequestId

        def initialize(entries=nil, requestid=nil)
          @Entries = entries
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Entries'].nil?
            @Entries = []
            params['Entries'].each do |i|
              glossaryentryitem_tmp = GlossaryEntryItem.new
              glossaryentryitem_tmp.deserialize(i)
              @Entries << glossaryentryitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateGlossary请求参数结构体
      class CreateGlossaryRequest < TencentCloud::Common::AbstractModel
        # @param Name: 术语库名称。最大 50 字符。
        # @type Name: String
        # @param Source: 源语言代码。最大 16 字符。例如：zh（中文）、en（英文）。
        # @type Source: String
        # @param Target: 目标语言代码。最大 16 字符。例如：zh（中文）、en（英文）。
        # @type Target: String
        # @param Description: 术语库描述。最大 255 字符。
        # @type Description: String

        attr_accessor :Name, :Source, :Target, :Description

        def initialize(name=nil, source=nil, target=nil, description=nil)
          @Name = name
          @Source = source
          @Target = target
          @Description = description
        end

        def deserialize(params)
          @Name = params['Name']
          @Source = params['Source']
          @Target = params['Target']
          @Description = params['Description']
        end
      end

      # CreateGlossary返回参数结构体
      class CreateGlossaryResponse < TencentCloud::Common::AbstractModel
        # @param GlossaryId: 术语库 ID。
        # @type GlossaryId: String
        # @param Name: 术语库名称。
        # @type Name: String
        # @param CreatedAt: 创建时间。Unix 时间戳（毫秒）。
        # @type CreatedAt: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :GlossaryId, :Name, :CreatedAt, :RequestId

        def initialize(glossaryid=nil, name=nil, createdat=nil, requestid=nil)
          @GlossaryId = glossaryid
          @Name = name
          @CreatedAt = createdat
          @RequestId = requestid
        end

        def deserialize(params)
          @GlossaryId = params['GlossaryId']
          @Name = params['Name']
          @CreatedAt = params['CreatedAt']
          @RequestId = params['RequestId']
        end
      end

      # CreateLogUsageDetailExport请求参数结构体
      class CreateLogUsageDetailExportRequest < TencentCloud::Common::AbstractModel
        # @param From: <p>起始时间，RFC3339 格式（例如：2026-10-01T00:00:00+08:00）。最大 32 字符。必填。</p>
        # @type From: String
        # @param To: <p>结束时间，RFC3339 格式（例如：2026-10-02T00:00:00+08:00）。最大 32 字符。必填，且必须晚于 From。</p>
        # @type To: String
        # @param ServiceType: <p>服务类型。必填。取值：</p><ul><li>tokenhub：TokenHub 按量付费</li><li>token_plan_personal_common：TokenPlan 个人版</li><li>token_plan_personal_hy：TokenPlan 个人版（混元）</li><li>token_plan_enterprise：TokenPlan 企业版</li></ul>
        # @type ServiceType: String
        # @param Sort: <p>排序方向。取值：</p><ul><li>asc：按时间升序</li><li>desc：按时间降序（默认）</li></ul>
        # @type Sort: String
        # @param ServiceId: <p>在线推理服务 ID（endpoint id）。选填，仅 tokenhub 场景生效。可通过 DescribeEndpointList 接口获取。</p>
        # @type ServiceId: String
        # @param TeamId: <p>套餐 ID。选填，仅 token_plan_enterprise 场景生效。可通过 DescribeTokenPlanList 接口获取。</p>
        # @type TeamId: String
        # @param ApiKeyId: <p>APIKey ID 精确过滤。选填。可通过 DescribeApiKeyList 或 DescribeTokenPlanApiKeyList 接口获取。</p>
        # @type ApiKeyId: String
        # @param Status: <p>HTTP 状态码过滤（如 200、429）。选填，仅 tokenhub 场景生效。取值为三位数字字符串。</p>
        # @type Status: String
        # @param Keyword: <p>模糊搜索关键字（匹配 request_id / api_key_id 等）。选填。支持字母、数字、点、下划线和中划线，最大 128 字符。</p>
        # @type Keyword: String
        # @param ModelType: <p>模型分类过滤。选填。取值：llm / embedding / multimodal / vision / speech。</p>
        # @type ModelType: String
        # @param ModelId: <p>模型 ID 精确过滤（如 glm-4.5-turbo）。选填。可通过 DescribeModelList 接口获取。</p>
        # @type ModelId: String

        attr_accessor :From, :To, :ServiceType, :Sort, :ServiceId, :TeamId, :ApiKeyId, :Status, :Keyword, :ModelType, :ModelId

        def initialize(from=nil, to=nil, servicetype=nil, sort=nil, serviceid=nil, teamid=nil, apikeyid=nil, status=nil, keyword=nil, modeltype=nil, modelid=nil)
          @From = from
          @To = to
          @ServiceType = servicetype
          @Sort = sort
          @ServiceId = serviceid
          @TeamId = teamid
          @ApiKeyId = apikeyid
          @Status = status
          @Keyword = keyword
          @ModelType = modeltype
          @ModelId = modelid
        end

        def deserialize(params)
          @From = params['From']
          @To = params['To']
          @ServiceType = params['ServiceType']
          @Sort = params['Sort']
          @ServiceId = params['ServiceId']
          @TeamId = params['TeamId']
          @ApiKeyId = params['ApiKeyId']
          @Status = params['Status']
          @Keyword = params['Keyword']
          @ModelType = params['ModelType']
          @ModelId = params['ModelId']
        end
      end

      # CreateLogUsageDetailExport返回参数结构体
      class CreateLogUsageDetailExportResponse < TencentCloud::Common::AbstractModel
        # @param ExportId: <p>导出任务 ID。</p>
        # @type ExportId: String
        # @param Status: <p>任务状态。取值：</p><ul><li>pending：排队中，等待后台推进</li><li>exporting：CLS 导出中</li><li>merging：CLS 已完成，正在回填结算状态并生成文件</li><li>completed：已完成，DownloadUrl 可用</li><li>failed：失败</li><li>expired：已过期</li></ul>
        # @type Status: String
        # @param EffectiveFrom: <p>实际生效的起始时间，RFC3339 格式。若请求的 From 早于日志保留期，会被裁剪到此值，此时 Truncated 为 true。</p>
        # @type EffectiveFrom: String
        # @param RetentionDays: <p>日志主题当前保留天数。由 CLS 主题配置动态读取，非固定值。</p>
        # @type RetentionDays: Integer
        # @param Truncated: <p>是否因超出日志保留期被裁剪。为 true 表示请求的起始时间早于保留期，仅导出了保留期内的数据。</p>
        # @type Truncated: Boolean
        # @param EstimatedRows: <p>预估导出条数。预检为强制步骤，创建前必定执行；本字段为预检得到的精确行数。</p>
        # @type EstimatedRows: Integer
        # @param ShardCount: <p>实际创建的分片数。CLS 单任务有 5000 万条上限，数据量较大时会自动分片。</p>
        # @type ShardCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ExportId, :Status, :EffectiveFrom, :RetentionDays, :Truncated, :EstimatedRows, :ShardCount, :RequestId

        def initialize(exportid=nil, status=nil, effectivefrom=nil, retentiondays=nil, truncated=nil, estimatedrows=nil, shardcount=nil, requestid=nil)
          @ExportId = exportid
          @Status = status
          @EffectiveFrom = effectivefrom
          @RetentionDays = retentiondays
          @Truncated = truncated
          @EstimatedRows = estimatedrows
          @ShardCount = shardcount
          @RequestId = requestid
        end

        def deserialize(params)
          @ExportId = params['ExportId']
          @Status = params['Status']
          @EffectiveFrom = params['EffectiveFrom']
          @RetentionDays = params['RetentionDays']
          @Truncated = params['Truncated']
          @EstimatedRows = params['EstimatedRows']
          @ShardCount = params['ShardCount']
          @RequestId = params['RequestId']
        end
      end

      # CreateTokenPlanApiKeys请求参数结构体
      class CreateTokenPlanApiKeysRequest < TencentCloud::Common::AbstractModel
        # @param TeamId: <p>套餐 ID。可通过DescribeTokenPlanList接口获取。</p>
        # @type TeamId: String
        # @param ApiKeyName: <p>API Key 名称，最大 128 字符。如果创建 API Key 的数量超过1个，实际名称格式为 {ApiKeyName}-{序号}（如 mykey-1, mykey-2）。</p>
        # @type ApiKeyName: String
        # @param Count: <p>创建数量。取值范围：1 ~ 10。</p>
        # @type Count: Integer
        # @param AllowedModels: <p>可用模型列表。如果套餐类型为企业版专业套餐，该字段必传！可以指定模型，也可以传入“all”，传入 “all“表示可以使用套餐支持的所有模型，如果要指定具体模型，传入 Model ID，“all“和具体的 Model ID 不能同时传入。如果套餐类型为企业版轻享套餐，则无论是否传入该字段，以及该字段传入什么值，都会被强制覆盖为[&quot;auto&quot;]。</p>
        # @type AllowedModels: Array
        # @param ExclusiveQuota: <p>独占额度。不传则为0，代表该 API Key 不被分配任何独占配额。单位说明如下：</p><ul><li>套餐类型为专业，单位取值为积分；</li><li>套餐类型为轻享套餐，单位取值为 token。</li></ul>
        # @type ExclusiveQuota: Integer
        # @param TotalQuota: <p>总额度上限。-1 表示不限，必须为 -1 或 &gt;= API Key 当前的 ExclusiveQuota（独占额度）。不传表示不设置上限。单位说明如下：</p><ul><li>套餐类型为专业，单位取值为积分；</li><li>套餐类型为轻享套餐，单位取值为 token。</li></ul>
        # @type TotalQuota: Integer
        # @param TPM: <p>TPM（Tokens Per Minute）限制。不传使用套餐级别 TPM。必须 &gt;= 0 且 &lt;= 套餐 TPM。</p>
        # @type TPM: Integer
        # @param IpWhitelist: <p>IP 白名单列表。支持 IPv4 单地址（如 1.2.3.4）和 IPv4 CIDR（如 10.0.0.0/24）格式。最多 50 个条目，不允许重复；不支持 IPv6 与 IP 范围。不传或传空数组表示不限制。批量创建时所有 APIKey 共用同一份白名单。</p>
        # @type IpWhitelist: Array
        # @param OverageEnabled: <p>是否开启超额按量计费。默认值为 false。开启后，若 APIKey 用量达到总额度上限，并且使用的模型已开启按量计费，将自动切换至按量计费模式，该部分将按所用模型的按量计费定价额外计费；未开启时用量达上限后调用报错。</p>
        # @type OverageEnabled: Boolean

        attr_accessor :TeamId, :ApiKeyName, :Count, :AllowedModels, :ExclusiveQuota, :TotalQuota, :TPM, :IpWhitelist, :OverageEnabled

        def initialize(teamid=nil, apikeyname=nil, count=nil, allowedmodels=nil, exclusivequota=nil, totalquota=nil, tpm=nil, ipwhitelist=nil, overageenabled=nil)
          @TeamId = teamid
          @ApiKeyName = apikeyname
          @Count = count
          @AllowedModels = allowedmodels
          @ExclusiveQuota = exclusivequota
          @TotalQuota = totalquota
          @TPM = tpm
          @IpWhitelist = ipwhitelist
          @OverageEnabled = overageenabled
        end

        def deserialize(params)
          @TeamId = params['TeamId']
          @ApiKeyName = params['ApiKeyName']
          @Count = params['Count']
          @AllowedModels = params['AllowedModels']
          @ExclusiveQuota = params['ExclusiveQuota']
          @TotalQuota = params['TotalQuota']
          @TPM = params['TPM']
          @IpWhitelist = params['IpWhitelist']
          @OverageEnabled = params['OverageEnabled']
        end
      end

      # CreateTokenPlanApiKeys返回参数结构体
      class CreateTokenPlanApiKeysResponse < TencentCloud::Common::AbstractModel
        # @param Items: <p>成功创建的项列表。</p>
        # @type Items: Array
        # @param FailedItems: <p>创建失败的项列表。</p>
        # @type FailedItems: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Items, :FailedItems, :RequestId

        def initialize(items=nil, faileditems=nil, requestid=nil)
          @Items = items
          @FailedItems = faileditems
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              createapikeysresultitem_tmp = CreateApiKeysResultItem.new
              createapikeysresultitem_tmp.deserialize(i)
              @Items << createapikeysresultitem_tmp
            end
          end
          unless params['FailedItems'].nil?
            @FailedItems = []
            params['FailedItems'].each do |i|
              batchcreatefaileditem_tmp = BatchCreateFailedItem.new
              batchcreatefaileditem_tmp.deserialize(i)
              @FailedItems << batchcreatefaileditem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateTokenPlanTeamOrderAndBuy请求参数结构体
      class CreateTokenPlanTeamOrderAndBuyRequest < TencentCloud::Common::AbstractModel
        # @param ProductType: <p>套餐类型。取值：enterprise（企业版专业套餐）、enterprise-auto（企业版轻享套餐）。</p>
        # @type ProductType: String
        # @param TeamName: <p>套餐名称。只能包含中文、字母、数字、下划线、连字符，以中文或者字母开头，以中文或字母或数字结尾，2~50个字符</p>
        # @type TeamName: String
        # @param TimeSpan: <p>购买时长。单位：月。必须大于 0，支持1个月～12个月。</p>
        # @type TimeSpan: Integer
        # @param CreditOrToken: <p>购买的套餐规格。套餐类型为专业套餐（enterprise），单位取值为积分；轻享套餐（enterprise-auto），单位取值为 tokens。</p>
        # @type CreditOrToken: Integer
        # @param EnableAutoRenew: <p>是否开启自动续费。默认不开启。</p>
        # @type EnableAutoRenew: Boolean
        # @param TeamId: <p>已有套餐 ID（非空时走过期续费，空时走新购）</p>
        # @type TeamId: String

        attr_accessor :ProductType, :TeamName, :TimeSpan, :CreditOrToken, :EnableAutoRenew, :TeamId

        def initialize(producttype=nil, teamname=nil, timespan=nil, creditortoken=nil, enableautorenew=nil, teamid=nil)
          @ProductType = producttype
          @TeamName = teamname
          @TimeSpan = timespan
          @CreditOrToken = creditortoken
          @EnableAutoRenew = enableautorenew
          @TeamId = teamid
        end

        def deserialize(params)
          @ProductType = params['ProductType']
          @TeamName = params['TeamName']
          @TimeSpan = params['TimeSpan']
          @CreditOrToken = params['CreditOrToken']
          @EnableAutoRenew = params['EnableAutoRenew']
          @TeamId = params['TeamId']
        end
      end

      # CreateTokenPlanTeamOrderAndBuy返回参数结构体
      class CreateTokenPlanTeamOrderAndBuyResponse < TencentCloud::Common::AbstractModel
        # @param BigOrderId: <p>腾讯云订单 ID。用于关联一次购买操作下的所有子订单。</p>
        # @type BigOrderId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BigOrderId, :RequestId

        def initialize(bigorderid=nil, requestid=nil)
          @BigOrderId = bigorderid
          @RequestId = requestid
        end

        def deserialize(params)
          @BigOrderId = params['BigOrderId']
          @RequestId = params['RequestId']
        end
      end

      # DeleteApiKey请求参数结构体
      class DeleteApiKeyRequest < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: <p>API 密钥 ID。</p>
        # @type ApiKeyId: String
        # @param Platform: <p>平台类型。取值：maas。</p>
        # @type Platform: String

        attr_accessor :ApiKeyId, :Platform

        def initialize(apikeyid=nil, platform=nil)
          @ApiKeyId = apikeyid
          @Platform = platform
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
          @Platform = params['Platform']
        end
      end

      # DeleteApiKey返回参数结构体
      class DeleteApiKeyResponse < TencentCloud::Common::AbstractModel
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

      # DeleteEndpoint请求参数结构体
      class DeleteEndpointRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DeleteEndpoint返回参数结构体
      class DeleteEndpointResponse < TencentCloud::Common::AbstractModel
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

      # DeleteGlossaryEntries请求参数结构体
      class DeleteGlossaryEntriesRequest < TencentCloud::Common::AbstractModel
        # @param GlossaryId: 术语库 ID。可通过 DescribeGlossaries 接口获取。
        # @type GlossaryId: String
        # @param Entries: 待删除的术语条目列表。单次最多 200 个。
        # @type Entries: Array

        attr_accessor :GlossaryId, :Entries

        def initialize(glossaryid=nil, entries=nil)
          @GlossaryId = glossaryid
          @Entries = entries
        end

        def deserialize(params)
          @GlossaryId = params['GlossaryId']
          unless params['Entries'].nil?
            @Entries = []
            params['Entries'].each do |i|
              deleteglossaryentryinput_tmp = DeleteGlossaryEntryInput.new
              deleteglossaryentryinput_tmp.deserialize(i)
              @Entries << deleteglossaryentryinput_tmp
            end
          end
        end
      end

      # DeleteGlossaryEntries返回参数结构体
      class DeleteGlossaryEntriesResponse < TencentCloud::Common::AbstractModel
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

      # 删除术语条目项
      class DeleteGlossaryEntryInput < TencentCloud::Common::AbstractModel
        # @param EntryId: 术语条目 ID。可通过 DescribeGlossaryEntries 接口获取。
        # @type EntryId: String

        attr_accessor :EntryId

        def initialize(entryid=nil)
          @EntryId = entryid
        end

        def deserialize(params)
          @EntryId = params['EntryId']
        end
      end

      # DeleteGlossary请求参数结构体
      class DeleteGlossaryRequest < TencentCloud::Common::AbstractModel
        # @param GlossaryId: 术语库 ID。可通过 DescribeGlossaries 接口获取。
        # @type GlossaryId: String

        attr_accessor :GlossaryId

        def initialize(glossaryid=nil)
          @GlossaryId = glossaryid
        end

        def deserialize(params)
          @GlossaryId = params['GlossaryId']
        end
      end

      # DeleteGlossary返回参数结构体
      class DeleteGlossaryResponse < TencentCloud::Common::AbstractModel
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

      # DeleteTokenPlanApiKey请求参数结构体
      class DeleteTokenPlanApiKeyRequest < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: API Key ID。可通过DescribeTokenPlanApiKeyList接口获取。
        # @type ApiKeyId: String

        attr_accessor :ApiKeyId

        def initialize(apikeyid=nil)
          @ApiKeyId = apikeyid
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
        end
      end

      # DeleteTokenPlanApiKey返回参数结构体
      class DeleteTokenPlanApiKeyResponse < TencentCloud::Common::AbstractModel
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

      # DescribeApiKeyList请求参数结构体
      class DescribeApiKeyListRequest < TencentCloud::Common::AbstractModel
        # @param Platform: <p>平台类型。当前支持填值：maas</p>
        # @type Platform: String
        # @param Limit: <p>返回数量，默认为 20，最大值为 100。</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移量，默认为 0。</p>
        # @type Offset: Integer
        # @param Filters: <p>过滤条件列表。支持的过滤字段：apikeyId（API 密钥 ID）、apiKeyName（名称）、platform（平台类型）、status（状态）、bindType（绑定类型）。</p>
        # @type Filters: Array
        # @param Sorts: <p>排序条件列表。支持的排序字段：apiKeyName</p>
        # @type Sorts: Array

        attr_accessor :Platform, :Limit, :Offset, :Filters, :Sorts

        def initialize(platform=nil, limit=nil, offset=nil, filters=nil, sorts=nil)
          @Platform = platform
          @Limit = limit
          @Offset = offset
          @Filters = filters
          @Sorts = sorts
        end

        def deserialize(params)
          @Platform = params['Platform']
          @Limit = params['Limit']
          @Offset = params['Offset']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              requestfilter_tmp = RequestFilter.new
              requestfilter_tmp.deserialize(i)
              @Filters << requestfilter_tmp
            end
          end
          unless params['Sorts'].nil?
            @Sorts = []
            params['Sorts'].each do |i|
              requestsort_tmp = RequestSort.new
              requestsort_tmp.deserialize(i)
              @Sorts << requestsort_tmp
            end
          end
        end
      end

      # DescribeApiKeyList返回参数结构体
      class DescribeApiKeyListResponse < TencentCloud::Common::AbstractModel
        # @param ApiKeySet: <p>API 密钥列表。</p>
        # @type ApiKeySet: Array
        # @param TotalCount: <p>符合条件的 API 密钥总数。</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ApiKeySet, :TotalCount, :RequestId

        def initialize(apikeyset=nil, totalcount=nil, requestid=nil)
          @ApiKeySet = apikeyset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ApiKeySet'].nil?
            @ApiKeySet = []
            params['ApiKeySet'].each do |i|
              apikeydetail_tmp = ApiKeyDetail.new
              apikeydetail_tmp.deserialize(i)
              @ApiKeySet << apikeydetail_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeApiKey请求参数结构体
      class DescribeApiKeyRequest < TencentCloud::Common::AbstractModel
        # @param Platform: <p>平台类型。当前支持填值：maas</p>
        # @type Platform: String
        # @param ApiKeyId: <p>API 密钥 ID，与 ApiKey 至少需传入其一，优先使用 ApiKeyId。</p>
        # @type ApiKeyId: String
        # @param ApiKey: <p>API 密钥明文，与 ApiKeyId 至少需传入其一。</p>
        # @type ApiKey: String

        attr_accessor :Platform, :ApiKeyId, :ApiKey

        def initialize(platform=nil, apikeyid=nil, apikey=nil)
          @Platform = platform
          @ApiKeyId = apikeyid
          @ApiKey = apikey
        end

        def deserialize(params)
          @Platform = params['Platform']
          @ApiKeyId = params['ApiKeyId']
          @ApiKey = params['ApiKey']
        end
      end

      # DescribeApiKey返回参数结构体
      class DescribeApiKeyResponse < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: <p>API 密钥 ID。</p>
        # @type ApiKeyId: String
        # @param Name: <p>名称。</p>
        # @type Name: String
        # @param ApiKey: <p>API 密钥值（明文）。</p>
        # @type ApiKey: String
        # @param Remark: <p>备注。</p>
        # @type Remark: String
        # @param Platform: <p>平台类型。枚举：maas</p>
        # @type Platform: String
        # @param Uin: <p>主账号。</p>
        # @type Uin: String
        # @param SubUin: <p>子账号。</p>
        # @type SubUin: String
        # @param Status: <p>状态。取值：enable（启用）、disable（禁用）。</p>
        # @type Status: String
        # @param BindType: <p>绑定类型。取值：all（全部模型和接入点）、model_all_endpoint_custom（全部模型+自定义接入点）、model_custom_endpoint_all（自定义模型+全部接入点）、model_custom_endpoint_custom（自定义模型+自定义接入点）。</p>
        # @type BindType: String
        # @param CreateTime: <p>创建时间。格式：YYYY-MM-DD HH:mm:ss。</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间。格式：YYYY-MM-DD HH:mm:ss。</p>
        # @type UpdateTime: String
        # @param AppId: <p>应用 ID。</p>
        # @type AppId: String
        # @param Editable: <p>是否可编辑。true 表示可编辑，false 表示不可编辑。</p>
        # @type Editable: Boolean
        # @param BindingItems: <p>绑定资源列表，区分 endpoint 和 model 类型。</p>
        # @type BindingItems: Array
        # @param IpWhitelist: <p>IP 白名单列表。支持 IPv4和 CIDR 格式。空数组表示不限制 IP。</p>
        # @type IpWhitelist: Array
        # @param Creator: <p>当Platform为maas时该字段为空</p>
        # @type Creator: String
        # @param QuotaSet: <p>Token 限额多维度信息。未配置限额时不返回该字段。</p>
        # @type QuotaSet: Array
        # @param QuotaStatus: <p>Token 限额状态。空字符串表示未配置任何限额包；active 表示已配置且当前可用；inactive 表示已配置但额度耗尽</p>
        # @type QuotaStatus: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ApiKeyId, :Name, :ApiKey, :Remark, :Platform, :Uin, :SubUin, :Status, :BindType, :CreateTime, :UpdateTime, :AppId, :Editable, :BindingItems, :IpWhitelist, :Creator, :QuotaSet, :QuotaStatus, :RequestId

        def initialize(apikeyid=nil, name=nil, apikey=nil, remark=nil, platform=nil, uin=nil, subuin=nil, status=nil, bindtype=nil, createtime=nil, updatetime=nil, appid=nil, editable=nil, bindingitems=nil, ipwhitelist=nil, creator=nil, quotaset=nil, quotastatus=nil, requestid=nil)
          @ApiKeyId = apikeyid
          @Name = name
          @ApiKey = apikey
          @Remark = remark
          @Platform = platform
          @Uin = uin
          @SubUin = subuin
          @Status = status
          @BindType = bindtype
          @CreateTime = createtime
          @UpdateTime = updatetime
          @AppId = appid
          @Editable = editable
          @BindingItems = bindingitems
          @IpWhitelist = ipwhitelist
          @Creator = creator
          @QuotaSet = quotaset
          @QuotaStatus = quotastatus
          @RequestId = requestid
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
          @Name = params['Name']
          @ApiKey = params['ApiKey']
          @Remark = params['Remark']
          @Platform = params['Platform']
          @Uin = params['Uin']
          @SubUin = params['SubUin']
          @Status = params['Status']
          @BindType = params['BindType']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @AppId = params['AppId']
          @Editable = params['Editable']
          unless params['BindingItems'].nil?
            @BindingItems = []
            params['BindingItems'].each do |i|
              bindingitem_tmp = BindingItem.new
              bindingitem_tmp.deserialize(i)
              @BindingItems << bindingitem_tmp
            end
          end
          @IpWhitelist = params['IpWhitelist']
          @Creator = params['Creator']
          unless params['QuotaSet'].nil?
            @QuotaSet = []
            params['QuotaSet'].each do |i|
              quotainfo_tmp = QuotaInfo.new
              quotainfo_tmp.deserialize(i)
              @QuotaSet << quotainfo_tmp
            end
          end
          @QuotaStatus = params['QuotaStatus']
          @RequestId = params['RequestId']
        end
      end

      # DescribeEndpoint请求参数结构体
      class DescribeEndpointRequest < TencentCloud::Common::AbstractModel
        # @param EndpointId: <p>推理服务 ID。可通过 DescribeEndpointList 接口获取。</p>
        # @type EndpointId: String

        attr_accessor :EndpointId

        def initialize(endpointid=nil)
          @EndpointId = endpointid
        end

        def deserialize(params)
          @EndpointId = params['EndpointId']
        end
      end

      # DescribeEndpoint返回参数结构体
      class DescribeEndpointResponse < TencentCloud::Common::AbstractModel
        # @param Endpoint: <p>推理服务详情。</p>
        # @type Endpoint: :class:`Tencentcloud::Tokenhub.v20260322.models.EndpointDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Endpoint, :RequestId

        def initialize(endpoint=nil, requestid=nil)
          @Endpoint = endpoint
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Endpoint'].nil?
            @Endpoint = EndpointDetail.new
            @Endpoint.deserialize(params['Endpoint'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeGlossaries请求参数结构体
      class DescribeGlossariesRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 返回数量。默认为 20，最大值为 100。
        # @type Limit: Integer
        # @param Offset: 偏移量。默认为 0。
        # @type Offset: Integer
        # @param Filters: 过滤条件列表。支持的过滤字段：GlossaryId（术语库 ID）、Name（名称）、Source（源语言代码）、Target（目标语言代码）。
        # @type Filters: Array
        # @param Sorts: 排序条件列表。支持的排序字段：CreatedTime（创建时间）、UpdatedTime（更新时间）。
        # @type Sorts: Array

        attr_accessor :Limit, :Offset, :Filters, :Sorts

        def initialize(limit=nil, offset=nil, filters=nil, sorts=nil)
          @Limit = limit
          @Offset = offset
          @Filters = filters
          @Sorts = sorts
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              requestfilter_tmp = RequestFilter.new
              requestfilter_tmp.deserialize(i)
              @Filters << requestfilter_tmp
            end
          end
          unless params['Sorts'].nil?
            @Sorts = []
            params['Sorts'].each do |i|
              requestsort_tmp = RequestSort.new
              requestsort_tmp.deserialize(i)
              @Sorts << requestsort_tmp
            end
          end
        end
      end

      # DescribeGlossaries返回参数结构体
      class DescribeGlossariesResponse < TencentCloud::Common::AbstractModel
        # @param Items: 术语库列表。
        # @type Items: Array
        # @param TotalCount: 符合条件的术语库总数。
        # @type TotalCount: Integer
        # @param Current: 当前页码。
        # @type Current: Integer
        # @param PageSize: 每页大小。
        # @type PageSize: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Items, :TotalCount, :Current, :PageSize, :RequestId

        def initialize(items=nil, totalcount=nil, current=nil, pagesize=nil, requestid=nil)
          @Items = items
          @TotalCount = totalcount
          @Current = current
          @PageSize = pagesize
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              glossaryitem_tmp = GlossaryItem.new
              glossaryitem_tmp.deserialize(i)
              @Items << glossaryitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @Current = params['Current']
          @PageSize = params['PageSize']
          @RequestId = params['RequestId']
        end
      end

      # DescribeGlossaryEntries请求参数结构体
      class DescribeGlossaryEntriesRequest < TencentCloud::Common::AbstractModel
        # @param GlossaryId: 术语库 ID。可通过 DescribeGlossaries 接口获取。
        # @type GlossaryId: String
        # @param Page: 页码。默认为 1。
        # @type Page: Integer
        # @param PageSize: 每页大小。默认为 20，最大值为 200。
        # @type PageSize: Integer

        attr_accessor :GlossaryId, :Page, :PageSize

        def initialize(glossaryid=nil, page=nil, pagesize=nil)
          @GlossaryId = glossaryid
          @Page = page
          @PageSize = pagesize
        end

        def deserialize(params)
          @GlossaryId = params['GlossaryId']
          @Page = params['Page']
          @PageSize = params['PageSize']
        end
      end

      # DescribeGlossaryEntries返回参数结构体
      class DescribeGlossaryEntriesResponse < TencentCloud::Common::AbstractModel
        # @param Entries: 术语条目列表。
        # @type Entries: Array
        # @param Total: 符合条件的术语条目总数。
        # @type Total: Integer
        # @param Page: 当前页码。
        # @type Page: Integer
        # @param PageSize: 每页大小。
        # @type PageSize: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Entries, :Total, :Page, :PageSize, :RequestId

        def initialize(entries=nil, total=nil, page=nil, pagesize=nil, requestid=nil)
          @Entries = entries
          @Total = total
          @Page = page
          @PageSize = pagesize
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Entries'].nil?
            @Entries = []
            params['Entries'].each do |i|
              glossaryentryitem_tmp = GlossaryEntryItem.new
              glossaryentryitem_tmp.deserialize(i)
              @Entries << glossaryentryitem_tmp
            end
          end
          @Total = params['Total']
          @Page = params['Page']
          @PageSize = params['PageSize']
          @RequestId = params['RequestId']
        end
      end

      # DescribeModelCapabilityList请求参数结构体
      class DescribeModelCapabilityListRequest < TencentCloud::Common::AbstractModel
        # @param Source: <p>API 来源。取值：Model（模型广场）、ApiKey（推理服务）。默认值为 Model。</p>
        # @type Source: String
        # @param ModelId: <p>模型 ID，不传则查询所有能力，传入则查询指定模型的能力。可通过 DescribeModelList 接口获取。</p>
        # @type ModelId: String
        # @param Limit: <p>返回数量，默认为 20，最大值为 100。</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移量，默认为 0。</p>
        # @type Offset: Integer
        # @param Filters: <p>过滤条件列表。支持的过滤字段：CapabilityName。</p>
        # @type Filters: Array
        # @param Sorts: <p>排序条件列表。</p>
        # @type Sorts: Array

        attr_accessor :Source, :ModelId, :Limit, :Offset, :Filters, :Sorts

        def initialize(source=nil, modelid=nil, limit=nil, offset=nil, filters=nil, sorts=nil)
          @Source = source
          @ModelId = modelid
          @Limit = limit
          @Offset = offset
          @Filters = filters
          @Sorts = sorts
        end

        def deserialize(params)
          @Source = params['Source']
          @ModelId = params['ModelId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              requestfilter_tmp = RequestFilter.new
              requestfilter_tmp.deserialize(i)
              @Filters << requestfilter_tmp
            end
          end
          unless params['Sorts'].nil?
            @Sorts = []
            params['Sorts'].each do |i|
              requestsort_tmp = RequestSort.new
              requestsort_tmp.deserialize(i)
              @Sorts << requestsort_tmp
            end
          end
        end
      end

      # DescribeModelCapabilityList返回参数结构体
      class DescribeModelCapabilityListResponse < TencentCloud::Common::AbstractModel
        # @param CapabilitySet: <p>能力列表。</p>
        # @type CapabilitySet: Array
        # @param TotalCount: <p>符合条件的能力总数。</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CapabilitySet, :TotalCount, :RequestId

        def initialize(capabilityset=nil, totalcount=nil, requestid=nil)
          @CapabilitySet = capabilityset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CapabilitySet'].nil?
            @CapabilitySet = []
            params['CapabilitySet'].each do |i|
              modelcapability_tmp = ModelCapability.new
              modelcapability_tmp.deserialize(i)
              @CapabilitySet << modelcapability_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeModelEndpointList请求参数结构体
      class DescribeModelEndpointListRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>偏移量，从 0 开始，默认为 0。</p>
        # @type Offset: Integer
        # @param Limit: <p>每页返回数量，默认为 20，最大值为 100。</p>
        # @type Limit: Integer
        # @param Filters: <p>过滤条件列表。支持的过滤字段：Status（状态，取值 ACTIVE/INACTIVE）、ChargeType（计费方式，取值 FREE/TOKEN）、RequestSource（创建来源，取值 MC/GW）、ModelName（模型名称）、ModelId（模型 ID）、PaymentEnabled（是否已开启后付费，取值 true/false）。</p>
        # @type Filters: Array
        # @param Sorts: <p>排序条件列表。支持的排序字段：CreatedTime、UpdatedTime。不传时使用默认排序规则。</p>
        # @type Sorts: Array

        attr_accessor :Offset, :Limit, :Filters, :Sorts

        def initialize(offset=nil, limit=nil, filters=nil, sorts=nil)
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @Sorts = sorts
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              requestfilter_tmp = RequestFilter.new
              requestfilter_tmp.deserialize(i)
              @Filters << requestfilter_tmp
            end
          end
          unless params['Sorts'].nil?
            @Sorts = []
            params['Sorts'].each do |i|
              requestsort_tmp = RequestSort.new
              requestsort_tmp.deserialize(i)
              @Sorts << requestsort_tmp
            end
          end
        end
      end

      # DescribeModelEndpointList返回参数结构体
      class DescribeModelEndpointListResponse < TencentCloud::Common::AbstractModel
        # @param ModelEndpointSet: <p>模型接入点列表。</p>
        # @type ModelEndpointSet: Array
        # @param TotalCount: <p>符合条件的总数。</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ModelEndpointSet, :TotalCount, :RequestId

        def initialize(modelendpointset=nil, totalcount=nil, requestid=nil)
          @ModelEndpointSet = modelendpointset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ModelEndpointSet'].nil?
            @ModelEndpointSet = []
            params['ModelEndpointSet'].each do |i|
              modelendpointview_tmp = ModelEndpointView.new
              modelendpointview_tmp.deserialize(i)
              @ModelEndpointSet << modelendpointview_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeModelList请求参数结构体
      class DescribeModelListRequest < TencentCloud::Common::AbstractModel
        # @param ModelIds: <p>模型 ID 列表。最多支持 10 个，不支持重复。</p>
        # @type ModelIds: Array
        # @param ModelNames: <p>模型名称列表。最多支持 10 个，不支持重复。</p>
        # @type ModelNames: Array
        # @param ModelTypes: <p>模型类型列表，筛选指定类型的模型。最多支持 10 个，不支持重复。取值：Text（文本）、Vision（视觉）、Multimodal（多模态）、Speech（语音）、Embedding（向量）。</p>
        # @type ModelTypes: Array
        # @param Tags: <p>模型标签</p>
        # @type Tags: Array
        # @param Limit: <p>返回数量，默认为 20，最大值为 100。</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移量，默认为 0。</p>
        # @type Offset: Integer

        attr_accessor :ModelIds, :ModelNames, :ModelTypes, :Tags, :Limit, :Offset

        def initialize(modelids=nil, modelnames=nil, modeltypes=nil, tags=nil, limit=nil, offset=nil)
          @ModelIds = modelids
          @ModelNames = modelnames
          @ModelTypes = modeltypes
          @Tags = tags
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @ModelIds = params['ModelIds']
          @ModelNames = params['ModelNames']
          @ModelTypes = params['ModelTypes']
          @Tags = params['Tags']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeModelList返回参数结构体
      class DescribeModelListResponse < TencentCloud::Common::AbstractModel
        # @param ModelSet: <p>模型列表。</p>
        # @type ModelSet: Array
        # @param TotalCount: <p>符合条件的模型总数。</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ModelSet, :TotalCount, :RequestId

        def initialize(modelset=nil, totalcount=nil, requestid=nil)
          @ModelSet = modelset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ModelSet'].nil?
            @ModelSet = []
            params['ModelSet'].each do |i|
              model_tmp = Model.new
              model_tmp.deserialize(i)
              @ModelSet << model_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeModelQuota请求参数结构体
      class DescribeModelQuotaRequest < TencentCloud::Common::AbstractModel
        # @param ModelId: <p>模型 ID。可通过 DescribeModelList 获取。</p>
        # @type ModelId: String

        attr_accessor :ModelId

        def initialize(modelid=nil)
          @ModelId = modelid
        end

        def deserialize(params)
          @ModelId = params['ModelId']
        end
      end

      # DescribeModelQuota返回参数结构体
      class DescribeModelQuotaResponse < TencentCloud::Common::AbstractModel
        # @param ModelId: <p>模型 ID。</p>
        # @type ModelId: String
        # @param TPMLimit: <p>TPM 限制（Tokens Per Minute）。模型无配额配置时不返回此字段。</p>
        # @type TPMLimit: Integer
        # @param RPMLimit: <p>RPM 限制（Request Per Minute）。模型无配额配置时不返回此字段。</p>
        # @type RPMLimit: Integer
        # @param TPMInputQuotaLimit: <p>TPM 保障包 input 配额</p>
        # @type TPMInputQuotaLimit: Integer
        # @param TPMOutputQuotaLimit: <p>TPM 保障包 output 配额</p>
        # @type TPMOutputQuotaLimit: Integer
        # @param TPMInputReserveLimit: <p>TPM 预留 input 配额</p>
        # @type TPMInputReserveLimit: Integer
        # @param TPMOutputReserveLimit: <p>TPM 预留 output 配额</p>
        # @type TPMOutputReserveLimit: Integer
        # @param TPMInputReservePostPaidLimit: <p>TPM 预留后付费 input 配额</p>
        # @type TPMInputReservePostPaidLimit: Integer
        # @param TPMOutputReservePostPaidLimit: <p>TPM 预留后付费 output 配额</p>
        # @type TPMOutputReservePostPaidLimit: Integer
        # @param FlexEnabled: <p>是否开通 Flex 低优模式</p>
        # @type FlexEnabled: Boolean
        # @param FlexTpmLimit: <p>当前用户该模型生效的 Flex TPM 额度</p>
        # @type FlexTpmLimit: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ModelId, :TPMLimit, :RPMLimit, :TPMInputQuotaLimit, :TPMOutputQuotaLimit, :TPMInputReserveLimit, :TPMOutputReserveLimit, :TPMInputReservePostPaidLimit, :TPMOutputReservePostPaidLimit, :FlexEnabled, :FlexTpmLimit, :RequestId

        def initialize(modelid=nil, tpmlimit=nil, rpmlimit=nil, tpminputquotalimit=nil, tpmoutputquotalimit=nil, tpminputreservelimit=nil, tpmoutputreservelimit=nil, tpminputreservepostpaidlimit=nil, tpmoutputreservepostpaidlimit=nil, flexenabled=nil, flextpmlimit=nil, requestid=nil)
          @ModelId = modelid
          @TPMLimit = tpmlimit
          @RPMLimit = rpmlimit
          @TPMInputQuotaLimit = tpminputquotalimit
          @TPMOutputQuotaLimit = tpmoutputquotalimit
          @TPMInputReserveLimit = tpminputreservelimit
          @TPMOutputReserveLimit = tpmoutputreservelimit
          @TPMInputReservePostPaidLimit = tpminputreservepostpaidlimit
          @TPMOutputReservePostPaidLimit = tpmoutputreservepostpaidlimit
          @FlexEnabled = flexenabled
          @FlexTpmLimit = flextpmlimit
          @RequestId = requestid
        end

        def deserialize(params)
          @ModelId = params['ModelId']
          @TPMLimit = params['TPMLimit']
          @RPMLimit = params['RPMLimit']
          @TPMInputQuotaLimit = params['TPMInputQuotaLimit']
          @TPMOutputQuotaLimit = params['TPMOutputQuotaLimit']
          @TPMInputReserveLimit = params['TPMInputReserveLimit']
          @TPMOutputReserveLimit = params['TPMOutputReserveLimit']
          @TPMInputReservePostPaidLimit = params['TPMInputReservePostPaidLimit']
          @TPMOutputReservePostPaidLimit = params['TPMOutputReservePostPaidLimit']
          @FlexEnabled = params['FlexEnabled']
          @FlexTpmLimit = params['FlexTpmLimit']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTokenPlanApiKeyList请求参数结构体
      class DescribeTokenPlanApiKeyListRequest < TencentCloud::Common::AbstractModel
        # @param TeamId: 套餐 ID。可通过DescribeTokenPlanList接口获取。
        # @type TeamId: String
        # @param Offset: 分页查询偏移量，默认为 0。
        # @type Offset: Integer
        # @param Limit: 分页查询返回数量，默认为 20，最大值为 100。
        # @type Limit: Integer
        # @param Filters: 分页查询过滤条件列表。支持的过滤字段：ApiKeyId （API Key ID）、Name （API Key 名称）、Status （API Key是否可用）、StopReason （API Key停用原因）、UseStatus （API Key用户侧开关）。
        # @type Filters: Array
        # @param Sorts: 分页查询排序条件列表。支持的排序字段：CreatedAt（创建时间）、UpdatedAt（更新时间）。默认按 CreatedAt 降序。
        # @type Sorts: Array

        attr_accessor :TeamId, :Offset, :Limit, :Filters, :Sorts

        def initialize(teamid=nil, offset=nil, limit=nil, filters=nil, sorts=nil)
          @TeamId = teamid
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @Sorts = sorts
        end

        def deserialize(params)
          @TeamId = params['TeamId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              requestfilter_tmp = RequestFilter.new
              requestfilter_tmp.deserialize(i)
              @Filters << requestfilter_tmp
            end
          end
          unless params['Sorts'].nil?
            @Sorts = []
            params['Sorts'].each do |i|
              requestsort_tmp = RequestSort.new
              requestsort_tmp.deserialize(i)
              @Sorts << requestsort_tmp
            end
          end
        end
      end

      # DescribeTokenPlanApiKeyList返回参数结构体
      class DescribeTokenPlanApiKeyListResponse < TencentCloud::Common::AbstractModel
        # @param ApiKeySet: API Key 列表。
        # @type ApiKeySet: Array
        # @param TotalCount: API Key总数量。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ApiKeySet, :TotalCount, :RequestId

        def initialize(apikeyset=nil, totalcount=nil, requestid=nil)
          @ApiKeySet = apikeyset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ApiKeySet'].nil?
            @ApiKeySet = []
            params['ApiKeySet'].each do |i|
              tokenplanapikeylistitem_tmp = TokenPlanApiKeyListItem.new
              tokenplanapikeylistitem_tmp.deserialize(i)
              @ApiKeySet << tokenplanapikeylistitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTokenPlanApiKey请求参数结构体
      class DescribeTokenPlanApiKeyRequest < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: API Key ID。可通过DescribeTokenPlanApiKeyList接口获取。
        # @type ApiKeyId: String

        attr_accessor :ApiKeyId

        def initialize(apikeyid=nil)
          @ApiKeyId = apikeyid
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
        end
      end

      # DescribeTokenPlanApiKey返回参数结构体
      class DescribeTokenPlanApiKeyResponse < TencentCloud::Common::AbstractModel
        # @param ApiKey: API Key 详情信息。
        # @type ApiKey: :class:`Tencentcloud::Tokenhub.v20260322.models.TokenPlanApiKeyInfo`
        # @param Balance: API Key 额度及用量信息。
        # @type Balance: :class:`Tencentcloud::Tokenhub.v20260322.models.SubPackageBalance`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ApiKey, :Balance, :RequestId

        def initialize(apikey=nil, balance=nil, requestid=nil)
          @ApiKey = apikey
          @Balance = balance
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ApiKey'].nil?
            @ApiKey = TokenPlanApiKeyInfo.new
            @ApiKey.deserialize(params['ApiKey'])
          end
          unless params['Balance'].nil?
            @Balance = SubPackageBalance.new
            @Balance.deserialize(params['Balance'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTokenPlanApiKeySecret请求参数结构体
      class DescribeTokenPlanApiKeySecretRequest < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: API Key ID。可通过DescribeTokenPlanApiKeyList接口获取。
        # @type ApiKeyId: String

        attr_accessor :ApiKeyId

        def initialize(apikeyid=nil)
          @ApiKeyId = apikeyid
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
        end
      end

      # DescribeTokenPlanApiKeySecret返回参数结构体
      class DescribeTokenPlanApiKeySecretResponse < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: APIKey ID。
        # @type ApiKeyId: String
        # @param ApiKey: APIKey 密钥值（明文）。请妥善保管。
        # @type ApiKey: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ApiKeyId, :ApiKey, :RequestId

        def initialize(apikeyid=nil, apikey=nil, requestid=nil)
          @ApiKeyId = apikeyid
          @ApiKey = apikey
          @RequestId = requestid
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
          @ApiKey = params['ApiKey']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTokenPlanApiKeyUsageDetail请求参数结构体
      class DescribeTokenPlanApiKeyUsageDetailRequest < TencentCloud::Common::AbstractModel
        # @param TeamId: 套餐 ID。可通过DescribeTokenPlanList接口获取。
        # @type TeamId: String
        # @param From: 起始时间，RFC3339 格式。不传默认为结束时间前 15 分钟。
        # @type From: String
        # @param To: 结束时间，RFC3339 格式。不传默认为当前时间。
        # @type To: String
        # @param Sort: 排序方式。取值：asc（升序）、desc（降序），默认为 desc。
        # @type Sort: String
        # @param Limit: 返回条数，默认为 20，最大值为 100。
        # @type Limit: Integer
        # @param Context: 翻页上下文，首次查询不传，后续传入上次返回的 Context，直到 ListOver 为 true。
        # @type Context: String
        # @param ApiKeyId: 按 API Key ID 精确过滤。最大 128 字符。与 ApiKeyName 至少需传入其一，都传时以 ApiKeyId 为准。可通过 DescribeTokenPlanApiKeyList 接口获取。
        # @type ApiKeyId: String
        # @param ApiKeyName: 按 API Key 名称模糊过滤。最大 64 字符。与 ApiKeyId 至少需传入其一，都传时以 ApiKeyId 为准。
        # @type ApiKeyName: String
        # @param ModelName: 按模型 ID (Model ID) 精确过滤。需要按模型名称过滤时传入该字段。
        # @type ModelName: String

        attr_accessor :TeamId, :From, :To, :Sort, :Limit, :Context, :ApiKeyId, :ApiKeyName, :ModelName

        def initialize(teamid=nil, from=nil, to=nil, sort=nil, limit=nil, context=nil, apikeyid=nil, apikeyname=nil, modelname=nil)
          @TeamId = teamid
          @From = from
          @To = to
          @Sort = sort
          @Limit = limit
          @Context = context
          @ApiKeyId = apikeyid
          @ApiKeyName = apikeyname
          @ModelName = modelname
        end

        def deserialize(params)
          @TeamId = params['TeamId']
          @From = params['From']
          @To = params['To']
          @Sort = params['Sort']
          @Limit = params['Limit']
          @Context = params['Context']
          @ApiKeyId = params['ApiKeyId']
          @ApiKeyName = params['ApiKeyName']
          @ModelName = params['ModelName']
        end
      end

      # DescribeTokenPlanApiKeyUsageDetail返回参数结构体
      class DescribeTokenPlanApiKeyUsageDetailResponse < TencentCloud::Common::AbstractModel
        # @param Context: 翻页上下文，传入下一次请求的 Context 参数继续翻页。
        # @type Context: String
        # @param ListOver: 是否已到末尾，为 true 时无需继续翻页。
        # @type ListOver: Boolean
        # @param List: 调用明细列表。
        # @type List: Array
        # @param ProductType: 	 套餐类型。取值：enterprise（企业版专业套餐）、enterprise-auto（企业版轻享套餐）
        # @type ProductType: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Context, :ListOver, :List, :ProductType, :RequestId

        def initialize(context=nil, listover=nil, list=nil, producttype=nil, requestid=nil)
          @Context = context
          @ListOver = listover
          @List = list
          @ProductType = producttype
          @RequestId = requestid
        end

        def deserialize(params)
          @Context = params['Context']
          @ListOver = params['ListOver']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              usagedetailitem_tmp = UsageDetailItem.new
              usagedetailitem_tmp.deserialize(i)
              @List << usagedetailitem_tmp
            end
          end
          @ProductType = params['ProductType']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTokenPlanList请求参数结构体
      class DescribeTokenPlanListRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 分页查询偏移量，默认为 0。
        # @type Offset: Integer
        # @param Limit: 分页查询返回数量，默认为 20，最大值为 100。
        # @type Limit: Integer
        # @param Filters: 分页查询过滤条件列表。支持的过滤字段：TeamId（套餐 ID）、Name（套餐名称）、StopReason（关停原因）、ProductType（套餐类型）。
        # @type Filters: Array
        # @param Sorts: 排序条件列表。支持的排序字段：CreatedAt（创建时间）、UpdatedAt（更新时间）。默认按 CreatedAt 降序。
        # @type Sorts: Array

        attr_accessor :Offset, :Limit, :Filters, :Sorts

        def initialize(offset=nil, limit=nil, filters=nil, sorts=nil)
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @Sorts = sorts
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              requestfilter_tmp = RequestFilter.new
              requestfilter_tmp.deserialize(i)
              @Filters << requestfilter_tmp
            end
          end
          unless params['Sorts'].nil?
            @Sorts = []
            params['Sorts'].each do |i|
              requestsort_tmp = RequestSort.new
              requestsort_tmp.deserialize(i)
              @Sorts << requestsort_tmp
            end
          end
        end
      end

      # DescribeTokenPlanList返回参数结构体
      class DescribeTokenPlanListResponse < TencentCloud::Common::AbstractModel
        # @param TokenPlanSet: 套餐列表。
        # @type TokenPlanSet: Array
        # @param TotalCount: 套餐总数量。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TokenPlanSet, :TotalCount, :RequestId

        def initialize(tokenplanset=nil, totalcount=nil, requestid=nil)
          @TokenPlanSet = tokenplanset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TokenPlanSet'].nil?
            @TokenPlanSet = []
            params['TokenPlanSet'].each do |i|
              tokenplanlistitem_tmp = TokenPlanListItem.new
              tokenplanlistitem_tmp.deserialize(i)
              @TokenPlanSet << tokenplanlistitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTokenPlanPersonalPackage请求参数结构体
      class DescribeTokenPlanPersonalPackageRequest < TencentCloud::Common::AbstractModel
        # @param ProductType: <p>产品类型。取值：personal（个人版）、personal-hunyuan（个人版混元）。</p>
        # @type ProductType: String

        attr_accessor :ProductType

        def initialize(producttype=nil)
          @ProductType = producttype
        end

        def deserialize(params)
          @ProductType = params['ProductType']
        end
      end

      # DescribeTokenPlanPersonalPackage返回参数结构体
      class DescribeTokenPlanPersonalPackageResponse < TencentCloud::Common::AbstractModel
        # @param ProductType: <p>产品类型。</p>
        # @type ProductType: String
        # @param PackageStatus: <p>套餐状态。取值：active（生效中）、processing（处理中）、failed（创建失败）、isolated（隔离/欠费）、destroyed（已销毁）、used_up（额度用尽）、stopped（已停止）、unpurchased（未购买）。</p>
        # @type PackageStatus: String
        # @param ResourceId: <p>计费资源ID</p>
        # @type ResourceId: String
        # @param TotalCredits: <p>总额度，计量单位：积分（Credits）。</p>
        # @type TotalCredits: String
        # @param TotalUsed: <p>已使用额度，计量单位：积分（Credits）。</p>
        # @type TotalUsed: String
        # @param CycleCredits: <p>单周期额度，计量单位：积分（Credits）。</p>
        # @type CycleCredits: String
        # @param TotalCycles: <p>总周期数。</p>
        # @type TotalCycles: Integer
        # @param CurrentCycle: <p>当前周期序号。</p>
        # @type CurrentCycle: Integer
        # @param RemainCycles: <p>剩余周期数。</p>
        # @type RemainCycles: Integer
        # @param StartTime: <p>套餐生效时间，ISO 8601 格式。</p>
        # @type StartTime: String
        # @param ExpireTime: <p>套餐过期时间，ISO 8601 格式。</p>
        # @type ExpireTime: String
        # @param PeriodEndDate: <p>当前周期到期日，ISO 8601 格式。</p>
        # @type PeriodEndDate: String
        # @param AutoRenewFlag: <p>自动续费标识。取值：0（未开启）、1（已开启）。</p>
        # @type AutoRenewFlag: Integer
        # @param OutputToken: <p>输出token数</p><p>单位：tokens</p>
        # @type OutputToken: Integer
        # @param InputToken: <p>输入token数</p><p>单位：token</p>
        # @type InputToken: Integer
        # @param CacheToken: <p>缓存命中token数</p><p>单位：token</p>
        # @type CacheToken: Integer
        # @param CacheWrite5mToken: <p>写缓存（5 分钟 TTL）Token 用量</p>
        # @type CacheWrite5mToken: Integer
        # @param CacheWrite1hToken: <p>写缓存（1 小时 TTL）Token 用量</p>
        # @type CacheWrite1hToken: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ProductType, :PackageStatus, :ResourceId, :TotalCredits, :TotalUsed, :CycleCredits, :TotalCycles, :CurrentCycle, :RemainCycles, :StartTime, :ExpireTime, :PeriodEndDate, :AutoRenewFlag, :OutputToken, :InputToken, :CacheToken, :CacheWrite5mToken, :CacheWrite1hToken, :RequestId

        def initialize(producttype=nil, packagestatus=nil, resourceid=nil, totalcredits=nil, totalused=nil, cyclecredits=nil, totalcycles=nil, currentcycle=nil, remaincycles=nil, starttime=nil, expiretime=nil, periodenddate=nil, autorenewflag=nil, outputtoken=nil, inputtoken=nil, cachetoken=nil, cachewrite5mtoken=nil, cachewrite1htoken=nil, requestid=nil)
          @ProductType = producttype
          @PackageStatus = packagestatus
          @ResourceId = resourceid
          @TotalCredits = totalcredits
          @TotalUsed = totalused
          @CycleCredits = cyclecredits
          @TotalCycles = totalcycles
          @CurrentCycle = currentcycle
          @RemainCycles = remaincycles
          @StartTime = starttime
          @ExpireTime = expiretime
          @PeriodEndDate = periodenddate
          @AutoRenewFlag = autorenewflag
          @OutputToken = outputtoken
          @InputToken = inputtoken
          @CacheToken = cachetoken
          @CacheWrite5mToken = cachewrite5mtoken
          @CacheWrite1hToken = cachewrite1htoken
          @RequestId = requestid
        end

        def deserialize(params)
          @ProductType = params['ProductType']
          @PackageStatus = params['PackageStatus']
          @ResourceId = params['ResourceId']
          @TotalCredits = params['TotalCredits']
          @TotalUsed = params['TotalUsed']
          @CycleCredits = params['CycleCredits']
          @TotalCycles = params['TotalCycles']
          @CurrentCycle = params['CurrentCycle']
          @RemainCycles = params['RemainCycles']
          @StartTime = params['StartTime']
          @ExpireTime = params['ExpireTime']
          @PeriodEndDate = params['PeriodEndDate']
          @AutoRenewFlag = params['AutoRenewFlag']
          @OutputToken = params['OutputToken']
          @InputToken = params['InputToken']
          @CacheToken = params['CacheToken']
          @CacheWrite5mToken = params['CacheWrite5mToken']
          @CacheWrite1hToken = params['CacheWrite1hToken']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTokenPlan请求参数结构体
      class DescribeTokenPlanRequest < TencentCloud::Common::AbstractModel
        # @param TeamId: <p>套餐 ID。可通过 DescribeTokenPlanList 接口获取。</p>
        # @type TeamId: String

        attr_accessor :TeamId

        def initialize(teamid=nil)
          @TeamId = teamid
        end

        def deserialize(params)
          @TeamId = params['TeamId']
        end
      end

      # DescribeTokenPlan返回参数结构体
      class DescribeTokenPlanResponse < TencentCloud::Common::AbstractModel
        # @param TeamId: <p>套餐 ID。</p>
        # @type TeamId: String
        # @param Name: <p>套餐名称。</p>
        # @type Name: String
        # @param AppId: <p>主账号 APP ID。</p>
        # @type AppId: String
        # @param Uin: <p>主账号 UIN。</p>
        # @type Uin: String
        # @param Status: <p>状态。取值：enable（启用）、disable（停用）。</p>
        # @type Status: String
        # @param StopReason: <p>关停原因。取值：NORMAL（套餐正常）、ISOLATED（隔离/欠费）、FROZEN（冻结）、EXHAUSTED（额度耗尽）、DESTROYED（已销毁）。</p>
        # @type StopReason: String
        # @param ApiKeyMax: <p>可创建APIKey 上限。</p>
        # @type ApiKeyMax: Integer
        # @param PrepayResourceID: <p>云计费预付费资源包 ID。</p>
        # @type PrepayResourceID: String
        # @param Creator: <p>创建人，子账号创建的套餐将展示子账号UIN。</p>
        # @type Creator: String
        # @param CreatedAt: <p>创建时间。</p>
        # @type CreatedAt: String
        # @param UpdatedAt: <p>更新时间。</p>
        # @type UpdatedAt: String
        # @param PackageInfo: <p>套餐包基本信息</p>
        # @type PackageInfo: :class:`Tencentcloud::Tokenhub.v20260322.models.TokenPlanPackageInfo`
        # @param AutoRenewFlag: <p>自动续费标识。取值：0（手动续费）、1（自动续费）、2（明确不自动续费）。未绑定预付费资源时不返回。</p>
        # @type AutoRenewFlag: Integer
        # @param DowngradeSpec: <p>降配预检信息</p>
        # @type DowngradeSpec: :class:`Tencentcloud::Tokenhub.v20260322.models.TokenPlanDowngradeSpec`
        # @param ApiKeyCount: <p>当前已创建的 API Key 数量</p>
        # @type ApiKeyCount: Integer
        # @param TokenSummary: <p>当前周期 Token 用量明细</p>
        # @type TokenSummary: :class:`Tencentcloud::Tokenhub.v20260322.models.TokenSummary`
        # @param ProductType: <p>套餐类型。取值：enterprise（企业版专业套餐）、enterprise-auto（企业版轻享套餐）</p>
        # @type ProductType: String
        # @param SpecRuleStatus: <p>套餐规格规则状态。取值：locked（已锁定，用 SpecChargeMin／SpecChargeStep 选档）、legacy（未记录规则，沿用账号配置）、error（读取失败，不得回退账号配置）。</p><p>枚举值：</p><ul><li>locked： 已锁定，用 SpecChargeMin／SpecChargeStep 选档</li><li>legacy： 未记录规则，沿用账号配置</li><li>error： 读取失败，不得回退账号配置</li></ul>
        # @type SpecRuleStatus: String
        # @param SpecChargeMin: <p>套餐购买时可锁定的最低规格，即该套餐可购买的最低积分额度。后续运营调整客户配置不影响本套餐。仅当 SpecRuleStatus 为 locked 时返回。</p><p>单位：积分</p>
        # @type SpecChargeMin: Integer
        # @param SpecChargeStep: <p>套餐购买时刻锁定的递增步长，即相邻两个合法档位之间的积分差值。后续运营调整客户配置不影响本套餐。仅当 SpecRuleStatus 为 locked 时返回。</p><p>单位：积分</p>
        # @type SpecChargeStep: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TeamId, :Name, :AppId, :Uin, :Status, :StopReason, :ApiKeyMax, :PrepayResourceID, :Creator, :CreatedAt, :UpdatedAt, :PackageInfo, :AutoRenewFlag, :DowngradeSpec, :ApiKeyCount, :TokenSummary, :ProductType, :SpecRuleStatus, :SpecChargeMin, :SpecChargeStep, :RequestId

        def initialize(teamid=nil, name=nil, appid=nil, uin=nil, status=nil, stopreason=nil, apikeymax=nil, prepayresourceid=nil, creator=nil, createdat=nil, updatedat=nil, packageinfo=nil, autorenewflag=nil, downgradespec=nil, apikeycount=nil, tokensummary=nil, producttype=nil, specrulestatus=nil, specchargemin=nil, specchargestep=nil, requestid=nil)
          @TeamId = teamid
          @Name = name
          @AppId = appid
          @Uin = uin
          @Status = status
          @StopReason = stopreason
          @ApiKeyMax = apikeymax
          @PrepayResourceID = prepayresourceid
          @Creator = creator
          @CreatedAt = createdat
          @UpdatedAt = updatedat
          @PackageInfo = packageinfo
          @AutoRenewFlag = autorenewflag
          @DowngradeSpec = downgradespec
          @ApiKeyCount = apikeycount
          @TokenSummary = tokensummary
          @ProductType = producttype
          @SpecRuleStatus = specrulestatus
          @SpecChargeMin = specchargemin
          @SpecChargeStep = specchargestep
          @RequestId = requestid
        end

        def deserialize(params)
          @TeamId = params['TeamId']
          @Name = params['Name']
          @AppId = params['AppId']
          @Uin = params['Uin']
          @Status = params['Status']
          @StopReason = params['StopReason']
          @ApiKeyMax = params['ApiKeyMax']
          @PrepayResourceID = params['PrepayResourceID']
          @Creator = params['Creator']
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
          unless params['PackageInfo'].nil?
            @PackageInfo = TokenPlanPackageInfo.new
            @PackageInfo.deserialize(params['PackageInfo'])
          end
          @AutoRenewFlag = params['AutoRenewFlag']
          unless params['DowngradeSpec'].nil?
            @DowngradeSpec = TokenPlanDowngradeSpec.new
            @DowngradeSpec.deserialize(params['DowngradeSpec'])
          end
          @ApiKeyCount = params['ApiKeyCount']
          unless params['TokenSummary'].nil?
            @TokenSummary = TokenSummary.new
            @TokenSummary.deserialize(params['TokenSummary'])
          end
          @ProductType = params['ProductType']
          @SpecRuleStatus = params['SpecRuleStatus']
          @SpecChargeMin = params['SpecChargeMin']
          @SpecChargeStep = params['SpecChargeStep']
          @RequestId = params['RequestId']
        end
      end

      # DescribeUsageRankList请求参数结构体
      class DescribeUsageRankListRequest < TencentCloud::Common::AbstractModel
        # @param Dimension: <p>统计维度。取值：apikey（按 APIKey 统计）、endpoint（按接入点统计）、model（按模型统计）。</p>
        # @type Dimension: String
        # @param StartTime: <p>起始时间（闭区间），RFC3339 格式。</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间（开区间），RFC3339 格式。与 StartTime 的跨度最大 90 天。</p>
        # @type EndTime: String
        # @param MetricType: <p>指标族切换字段。</p><ul><li>tokens（默认）：Token 用量消耗（statistics=sum），支持 Dimension = apikey/endpoint/model</li><li>search：联网搜索调用次数（statistics=sum），仅支持 Dimension = model</li><li>apikey_usage: APIKey 锚定用量统计（某 APIKey 下按模型或接入点展开）（statistics=sum），支持 Dimension = endpoint/model</li><li>其他值返回 InvalidParameter。</li></ul>
        # @type MetricType: String
        # @param Anchor: <p>锚定对象，用于缩小统计范围「在哪个具体对象之内」，MetricType 为 apikey_usage 时必填。<br>各 MetricType 是否支持/如何使用 Anchor，见 MetricType 字段说明。</p>
        # @type Anchor: String
        # @param Target: <p>维度过滤值。空字符串表示查询全部对象，非空时仅查询指定单个对象（如指定 APIKey ID）。最大 256 字符。</p>
        # @type Target: String
        # @param Period: <p>统计粒度（秒）。取值：60、300、3600、86400。必须不小于跨度对应下限：跨度 ≤ 1 天 → 60；1 ~ 5 天 → 300；5 ~ 10 天 → 3600；&gt; 10 天 → 86400。仅 ShowAll=false 时使用。</p>
        # @type Period: Integer
        # @param Offset: <p>翻页起点，从 0 起，默认 0。ShowAll=true 时忽略。页大小固定为 10。</p>
        # @type Offset: Integer
        # @param ShowAll: <p>是否返回全量结果。</p><ul><li>false（默认）：按 Offset 分页返回 TopList（每页 10 条），每个对象包含<br>Series 时序点用于绘制曲线。</li><li>true：忽略 Offset，返回全量对象列表，不返回 Series（CSV 导出场景）。</li></ul>
        # @type ShowAll: Boolean
        # @param SortKey: <p>排序指标键（可选），具体值见响应 MetricKeys。为空时按 <code>MetricKeys[0]</code> 降序排序（tokens/apikey_usage 族为 TotalToken，search 族为 SearchRequestCount）。非法值返回 InvalidParameter。</p>
        # @type SortKey: String

        attr_accessor :Dimension, :StartTime, :EndTime, :MetricType, :Anchor, :Target, :Period, :Offset, :ShowAll, :SortKey

        def initialize(dimension=nil, starttime=nil, endtime=nil, metrictype=nil, anchor=nil, target=nil, period=nil, offset=nil, showall=nil, sortkey=nil)
          @Dimension = dimension
          @StartTime = starttime
          @EndTime = endtime
          @MetricType = metrictype
          @Anchor = anchor
          @Target = target
          @Period = period
          @Offset = offset
          @ShowAll = showall
          @SortKey = sortkey
        end

        def deserialize(params)
          @Dimension = params['Dimension']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @MetricType = params['MetricType']
          @Anchor = params['Anchor']
          @Target = params['Target']
          @Period = params['Period']
          @Offset = params['Offset']
          @ShowAll = params['ShowAll']
          @SortKey = params['SortKey']
        end
      end

      # DescribeUsageRankList返回参数结构体
      class DescribeUsageRankListResponse < TencentCloud::Common::AbstractModel
        # @param Dimension: <p>回填请求的统计维度。</p>
        # @type Dimension: String
        # @param MetricType: <p>回填请求的指标族：取值同入参 MetricType（tokens / search / apikey_usage）</p><p>枚举值：</p><ul><li>tokens： tokens</li></ul>
        # @type MetricType: String
        # @param MetricKeys: <p>本次响应中 Stats / Series / PageStats / TotalStats 实际包含的 metric key 列表，按MetricType 区分：<br>tokens=[TotalToken, InputTotalToken, OutputTotalToken, CacheTotalToken]<br>search=[SearchRequestCount,SearchCount]<br>apikey_usage=[TotalToken, InputTotalToken, OutputTotalToken, CacheTotalToken, RequestCount, RequestFailCount]</p>
        # @type MetricKeys: Array
        # @param ViewName: <p>视图（数据来源）</p>
        # @type ViewName: String
        # @param Period: <p>回填请求的统计粒度（秒）。ShowAll=true 时为 0。</p>
        # @type Period: Integer
        # @param StartTime: <p>回填请求的起始时间。</p>
        # @type StartTime: String
        # @param EndTime: <p>回填请求的结束时间。</p>
        # @type EndTime: String
        # @param Total: <p>全量对象数。</p>
        # @type Total: Integer
        # @param Offset: <p>回填请求的翻页起点。ShowAll=true 时为 0。</p>
        # @type Offset: Integer
        # @param Limit: <p>页大小，恒为 10。ShowAll=true 时为 Total。</p>
        # @type Limit: Integer
        # @param Timestamps: <p>Series 数组对应的时间戳序列（Unix 秒）。ShowAll=true 时为空数组。</p>
        # @type Timestamps: Array
        # @param TopList: <p>对象排行列表，按 SortKey 降序排序。ShowAll=false 时为当前页 10 个对象（含 Series）；ShowAll=true 时为全量对象（不含 Series，用于 CSV 导出）。</p>
        # @type TopList: Array
        # @param PageStats: <p>分页统计结果</p>
        # @type PageStats: :class:`Tencentcloud::Tokenhub.v20260322.models.UsageStats`
        # @param TotalStats: <p>总统计结果</p>
        # @type TotalStats: :class:`Tencentcloud::Tokenhub.v20260322.models.UsageStats`
        # @param SortKey: <p>排序指标键</p>
        # @type SortKey: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Dimension, :MetricType, :MetricKeys, :ViewName, :Period, :StartTime, :EndTime, :Total, :Offset, :Limit, :Timestamps, :TopList, :PageStats, :TotalStats, :SortKey, :RequestId

        def initialize(dimension=nil, metrictype=nil, metrickeys=nil, viewname=nil, period=nil, starttime=nil, endtime=nil, total=nil, offset=nil, limit=nil, timestamps=nil, toplist=nil, pagestats=nil, totalstats=nil, sortkey=nil, requestid=nil)
          @Dimension = dimension
          @MetricType = metrictype
          @MetricKeys = metrickeys
          @ViewName = viewname
          @Period = period
          @StartTime = starttime
          @EndTime = endtime
          @Total = total
          @Offset = offset
          @Limit = limit
          @Timestamps = timestamps
          @TopList = toplist
          @PageStats = pagestats
          @TotalStats = totalstats
          @SortKey = sortkey
          @RequestId = requestid
        end

        def deserialize(params)
          @Dimension = params['Dimension']
          @MetricType = params['MetricType']
          @MetricKeys = params['MetricKeys']
          @ViewName = params['ViewName']
          @Period = params['Period']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Total = params['Total']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Timestamps = params['Timestamps']
          unless params['TopList'].nil?
            @TopList = []
            params['TopList'].each do |i|
              usagerankitem_tmp = UsageRankItem.new
              usagerankitem_tmp.deserialize(i)
              @TopList << usagerankitem_tmp
            end
          end
          unless params['PageStats'].nil?
            @PageStats = UsageStats.new
            @PageStats.deserialize(params['PageStats'])
          end
          unless params['TotalStats'].nil?
            @TotalStats = UsageStats.new
            @TotalStats.deserialize(params['TotalStats'])
          end
          @SortKey = params['SortKey']
          @RequestId = params['RequestId']
        end
      end

      # 创建推理服务返回的详情信息
      class EndpointCreateDetail < TencentCloud::Common::AbstractModel
        # @param PreResourceId: <p>预付费包 id</p>
        # @type PreResourceId: String

        attr_accessor :PreResourceId

        def initialize(preresourceid=nil)
          @PreResourceId = preresourceid
        end

        def deserialize(params)
          @PreResourceId = params['PreResourceId']
        end
      end

      # 推理服务详情
      class EndpointDetail < TencentCloud::Common::AbstractModel
        # @param EndpointId: <p>推理服务 ID。</p>
        # @type EndpointId: String
        # @param WorkspaceId: <p>所属企业空间 ID。</p>
        # @type WorkspaceId: String
        # @param OriginEndpointId: <p>跨空间展开时的原始推理服务 ID；未展开时与 EndpointId 相同。</p>
        # @type OriginEndpointId: String
        # @param EndpointName: <p>服务名称。</p>
        # @type EndpointName: String
        # @param ModelName: <p>模型名称。</p>
        # @type ModelName: String
        # @param ModelId: <p>模型 ID。</p>
        # @type ModelId: String
        # @param Status: <p>状态。取值：ACTIVE（使用中）、INACTIVE（停止中）。</p>
        # @type Status: String
        # @param ServiceType: <p>服务类型。取值：TEXT_GENERATION（文本生成）、IMAGE_GENERATION（图片生成）、VIDEO_GENERATION（视频生成）。</p>
        # @type ServiceType: String
        # @param ChargeType: <p>计费方式。取值：FREE（免费体验）、TOKEN（按 Token 计费）</p><p>枚举值：</p><ul><li>FREE： 免费体验</li><li>TOKEN： 按 Token 计费</li></ul>
        # @type ChargeType: String
        # @param PaymentEnabled: <p>是否开启付费计费。true 表示已开启付费资源包，false 表示仅使用免费额度。</p>
        # @type PaymentEnabled: Boolean
        # @param ChargeDetail: <p>计费详情信息，JSON 格式字符串。不同 ChargeType 对应不同的 JSON 结构：</p><ul><li>免费额度信息（所有类型均可能包含）：{&quot;FreeQuota&quot;: {&quot;TotalQuota&quot;: 200, &quot;UsedQuota&quot;: 56, &quot;UsagePercent&quot;: 28, &quot;ExpireTime&quot;: &quot;2026-06-15T00:00:00Z&quot;}}</li><li>TPM 类型额外包含：{&quot;Tpm&quot;: {&quot;TpmInputLimit&quot;: 1000, &quot;TpmOutputLimit&quot;: 1000}}</li><li>其他类型：预留扩展。</li></ul>
        # @type ChargeDetail: String
        # @param StopReason: <p>停止原因。当状态为 INACTIVE 时返回。取值：FREE_QUOTA_EXHAUSTED（免费额度已用尽）、NO_FREE_PACKAGE（无可用免费包）、INSUFFICIENT_BALANCE（余额不足，格式为 INSUFFICIENT_BALANCE:&lt;待支付资源ID&gt;）、BILLING_ISOLATED（账户欠费隔离）、INTERNAL_ERROR（内部错误）。当值为 INSUFFICIENT_BALANCE 时，冒号后附带待支付的 TPM 包资源 ID，前端可据此引导用户前往对应订单页完成支付。</p>
        # @type StopReason: String
        # @param TPM: <p>TPM（每分钟 Token 限流）。当推理服务未单独设置时，回退为关联模型的默认 TPM 值。</p>
        # @type TPM: Integer
        # @param AutoAdjustQuota: <p>自动调整配额</p>
        # @type AutoAdjustQuota: Integer
        # @param RPM: <p>RPM（每分钟请求数限流）。当推理服务未单独设置时，回退为关联模型的默认 RPM 值。</p>
        # @type RPM: Integer
        # @param ModelStatus: <p>模型状态</p><p>枚举值：</p><ul><li>online： 在线</li><li>pre-offline： 预下线</li><li>discontinued： 停止新购</li><li>maintenance： 维护</li><li>offline： 下线</li></ul>
        # @type ModelStatus: String
        # @param NightDiscountEnabled: <p>是否参与夜间折扣。true 表示该接入点参与夜间时段折扣计费，false 表示不参与。</p>
        # @type NightDiscountEnabled: Boolean

        attr_accessor :EndpointId, :WorkspaceId, :OriginEndpointId, :EndpointName, :ModelName, :ModelId, :Status, :ServiceType, :ChargeType, :PaymentEnabled, :ChargeDetail, :StopReason, :TPM, :AutoAdjustQuota, :RPM, :ModelStatus, :NightDiscountEnabled

        def initialize(endpointid=nil, workspaceid=nil, originendpointid=nil, endpointname=nil, modelname=nil, modelid=nil, status=nil, servicetype=nil, chargetype=nil, paymentenabled=nil, chargedetail=nil, stopreason=nil, tpm=nil, autoadjustquota=nil, rpm=nil, modelstatus=nil, nightdiscountenabled=nil)
          @EndpointId = endpointid
          @WorkspaceId = workspaceid
          @OriginEndpointId = originendpointid
          @EndpointName = endpointname
          @ModelName = modelname
          @ModelId = modelid
          @Status = status
          @ServiceType = servicetype
          @ChargeType = chargetype
          @PaymentEnabled = paymentenabled
          @ChargeDetail = chargedetail
          @StopReason = stopreason
          @TPM = tpm
          @AutoAdjustQuota = autoadjustquota
          @RPM = rpm
          @ModelStatus = modelstatus
          @NightDiscountEnabled = nightdiscountenabled
        end

        def deserialize(params)
          @EndpointId = params['EndpointId']
          @WorkspaceId = params['WorkspaceId']
          @OriginEndpointId = params['OriginEndpointId']
          @EndpointName = params['EndpointName']
          @ModelName = params['ModelName']
          @ModelId = params['ModelId']
          @Status = params['Status']
          @ServiceType = params['ServiceType']
          @ChargeType = params['ChargeType']
          @PaymentEnabled = params['PaymentEnabled']
          @ChargeDetail = params['ChargeDetail']
          @StopReason = params['StopReason']
          @TPM = params['TPM']
          @AutoAdjustQuota = params['AutoAdjustQuota']
          @RPM = params['RPM']
          @ModelStatus = params['ModelStatus']
          @NightDiscountEnabled = params['NightDiscountEnabled']
        end
      end

      # 新建术语条目项
      class GlossaryEntryInput < TencentCloud::Common::AbstractModel
        # @param SourceTerm: 源语言术语。最大 1000 字符。
        # @type SourceTerm: String
        # @param TargetTerm: 目标语言术语。最大 1000 字符。
        # @type TargetTerm: String

        attr_accessor :SourceTerm, :TargetTerm

        def initialize(sourceterm=nil, targetterm=nil)
          @SourceTerm = sourceterm
          @TargetTerm = targetterm
        end

        def deserialize(params)
          @SourceTerm = params['SourceTerm']
          @TargetTerm = params['TargetTerm']
        end
      end

      # 术语条目详情
      class GlossaryEntryItem < TencentCloud::Common::AbstractModel
        # @param EntryId: 术语条目 ID。
        # @type EntryId: String
        # @param SourceTerm: 源语言术语。
        # @type SourceTerm: String
        # @param TargetTerm: 目标语言术语。
        # @type TargetTerm: String
        # @param UpdatedAt: 更新时间。Unix 时间戳（毫秒）。
        # @type UpdatedAt: Integer

        attr_accessor :EntryId, :SourceTerm, :TargetTerm, :UpdatedAt

        def initialize(entryid=nil, sourceterm=nil, targetterm=nil, updatedat=nil)
          @EntryId = entryid
          @SourceTerm = sourceterm
          @TargetTerm = targetterm
          @UpdatedAt = updatedat
        end

        def deserialize(params)
          @EntryId = params['EntryId']
          @SourceTerm = params['SourceTerm']
          @TargetTerm = params['TargetTerm']
          @UpdatedAt = params['UpdatedAt']
        end
      end

      # 术语库详情
      class GlossaryItem < TencentCloud::Common::AbstractModel
        # @param GlossaryId: 术语库 ID。
        # @type GlossaryId: String
        # @param Name: 术语库名称。
        # @type Name: String
        # @param Description: 术语库描述。
        # @type Description: String
        # @param Source: 源语言代码。
        # @type Source: String
        # @param Target: 目标语言代码。
        # @type Target: String
        # @param CreatedTime: 创建时间。
        # @type CreatedTime: String
        # @param UpdatedTime: 更新时间。
        # @type UpdatedTime: String

        attr_accessor :GlossaryId, :Name, :Description, :Source, :Target, :CreatedTime, :UpdatedTime

        def initialize(glossaryid=nil, name=nil, description=nil, source=nil, target=nil, createdtime=nil, updatedtime=nil)
          @GlossaryId = glossaryid
          @Name = name
          @Description = description
          @Source = source
          @Target = target
          @CreatedTime = createdtime
          @UpdatedTime = updatedtime
        end

        def deserialize(params)
          @GlossaryId = params['GlossaryId']
          @Name = params['Name']
          @Description = params['Description']
          @Source = params['Source']
          @Target = params['Target']
          @CreatedTime = params['CreatedTime']
          @UpdatedTime = params['UpdatedTime']
        end
      end

      # 模型信息
      class Model < TencentCloud::Common::AbstractModel
        # @param ModelName: <p>模型名称</p>
        # @type ModelName: String
        # @param ModelId: <p>模型 ID。</p>
        # @type ModelId: String
        # @param ExtraModelIds: <p>模型id别名列表</p>
        # @type ExtraModelIds: Array
        # @param DisplayName: <p>模型显示名称。</p>
        # @type DisplayName: String
        # @param Description: <p>模型描述。</p>
        # @type Description: String
        # @param Summary: <p>模型概要。</p>
        # @type Summary: String
        # @param ModelType: <p>模型类型。取值：Text（文本）、Vision（视觉）、Multimodal（多模态）、Speech（语音）、Embedding（向量）、Tool（多媒体工具）。</p><p>枚举值：</p><ul><li>Text： 语言模型</li><li>Vision： 视觉模型</li><li>Multimodal： 多模态模型</li><li>Speech： 语音模型</li><li>Embedding： 向量模型</li><li>Tool： 多媒体工具</li></ul>
        # @type ModelType: String
        # @param Brand: <p>模型品牌。</p>
        # @type Brand: String
        # @param ModelImage: <p>模型图标。</p>
        # @type ModelImage: :class:`Tencentcloud::Tokenhub.v20260322.models.ModelImage`
        # @param Provider: <p>模型供应商。</p>
        # @type Provider: String
        # @param ProviderIntroduction: <p>markdown 原生内容的模型提供方详情</p>
        # @type ProviderIntroduction: String
        # @param Status: <p>模型状态。取值：online（上线）、pre-offline（预下线）、discontinued（停止新购）、maintenance（维护中）、offline（已下线）</p><p>枚举值：</p><ul><li>online ： 上线</li><li>pre-offline： 预下线</li><li>discontinued： 停止新购</li><li>maintenance： 维护中</li><li>offline： 下线</li></ul>
        # @type Status: String
        # @param Tags: <p>标签列表。</p>
        # @type Tags: Array
        # @param ModelChargingInfo: <p>计费信息列表。</p>
        # @type ModelChargingInfo: Array
        # @param ModelSpec: <p>模型规格。</p>
        # @type ModelSpec: :class:`Tencentcloud::Tokenhub.v20260322.models.ModelSpec`
        # @param ReleaseAt: <p>发布时间。</p>
        # @type ReleaseAt: String
        # @param RecommendWeight: <p>推荐顺序，值越小排序越靠前。</p>
        # @type RecommendWeight: Integer
        # @param ModelAccessInfo: <p>模型访问信息。包含模型在各站点和地域的可用性配置。为空时表示未配置地域信息，模型不可用。</p>
        # @type ModelAccessInfo: :class:`Tencentcloud::Tokenhub.v20260322.models.ModelAccessInfo`
        # @param FreeTrialInfo: <p>体验包信息。</p>
        # @type FreeTrialInfo: :class:`Tencentcloud::Tokenhub.v20260322.models.ModelFreeTrialInfo`
        # @param OfflineAt: <p>模型下线时间，Status=pre-offline 时，会配置模型下线时间</p>
        # @type OfflineAt: String
        # @param DiscontinuedAt: <p>停止新购时间</p>
        # @type DiscontinuedAt: String

        attr_accessor :ModelName, :ModelId, :ExtraModelIds, :DisplayName, :Description, :Summary, :ModelType, :Brand, :ModelImage, :Provider, :ProviderIntroduction, :Status, :Tags, :ModelChargingInfo, :ModelSpec, :ReleaseAt, :RecommendWeight, :ModelAccessInfo, :FreeTrialInfo, :OfflineAt, :DiscontinuedAt

        def initialize(modelname=nil, modelid=nil, extramodelids=nil, displayname=nil, description=nil, summary=nil, modeltype=nil, brand=nil, modelimage=nil, provider=nil, providerintroduction=nil, status=nil, tags=nil, modelcharginginfo=nil, modelspec=nil, releaseat=nil, recommendweight=nil, modelaccessinfo=nil, freetrialinfo=nil, offlineat=nil, discontinuedat=nil)
          @ModelName = modelname
          @ModelId = modelid
          @ExtraModelIds = extramodelids
          @DisplayName = displayname
          @Description = description
          @Summary = summary
          @ModelType = modeltype
          @Brand = brand
          @ModelImage = modelimage
          @Provider = provider
          @ProviderIntroduction = providerintroduction
          @Status = status
          @Tags = tags
          @ModelChargingInfo = modelcharginginfo
          @ModelSpec = modelspec
          @ReleaseAt = releaseat
          @RecommendWeight = recommendweight
          @ModelAccessInfo = modelaccessinfo
          @FreeTrialInfo = freetrialinfo
          @OfflineAt = offlineat
          @DiscontinuedAt = discontinuedat
        end

        def deserialize(params)
          @ModelName = params['ModelName']
          @ModelId = params['ModelId']
          @ExtraModelIds = params['ExtraModelIds']
          @DisplayName = params['DisplayName']
          @Description = params['Description']
          @Summary = params['Summary']
          @ModelType = params['ModelType']
          @Brand = params['Brand']
          unless params['ModelImage'].nil?
            @ModelImage = ModelImage.new
            @ModelImage.deserialize(params['ModelImage'])
          end
          @Provider = params['Provider']
          @ProviderIntroduction = params['ProviderIntroduction']
          @Status = params['Status']
          @Tags = params['Tags']
          unless params['ModelChargingInfo'].nil?
            @ModelChargingInfo = []
            params['ModelChargingInfo'].each do |i|
              modelcharginginfo_tmp = ModelChargingInfo.new
              modelcharginginfo_tmp.deserialize(i)
              @ModelChargingInfo << modelcharginginfo_tmp
            end
          end
          unless params['ModelSpec'].nil?
            @ModelSpec = ModelSpec.new
            @ModelSpec.deserialize(params['ModelSpec'])
          end
          @ReleaseAt = params['ReleaseAt']
          @RecommendWeight = params['RecommendWeight']
          unless params['ModelAccessInfo'].nil?
            @ModelAccessInfo = ModelAccessInfo.new
            @ModelAccessInfo.deserialize(params['ModelAccessInfo'])
          end
          unless params['FreeTrialInfo'].nil?
            @FreeTrialInfo = ModelFreeTrialInfo.new
            @FreeTrialInfo.deserialize(params['FreeTrialInfo'])
          end
          @OfflineAt = params['OfflineAt']
          @DiscontinuedAt = params['DiscontinuedAt']
        end
      end

      # 模型访问信息
      class ModelAccessInfo < TencentCloud::Common::AbstractModel
        # @param ModelSiteRegions: 各站点的地域可用性列表。为空时表示未配置地域信息，模型不可用。
        # @type ModelSiteRegions: Array

        attr_accessor :ModelSiteRegions

        def initialize(modelsiteregions=nil)
          @ModelSiteRegions = modelsiteregions
        end

        def deserialize(params)
          unless params['ModelSiteRegions'].nil?
            @ModelSiteRegions = []
            params['ModelSiteRegions'].each do |i|
              modelsiteregion_tmp = ModelSiteRegion.new
              modelsiteregion_tmp.deserialize(i)
              @ModelSiteRegions << modelsiteregion_tmp
            end
          end
        end
      end

      # 模型能力信息
      class ModelCapability < TencentCloud::Common::AbstractModel
        # @param CapabilityName: <p>能力标识。</p><p>枚举值：</p><ul><li>DeepThink： 深度思考</li><li>StructOutput： 结构化输出</li><li>WebSearch： 联网搜索</li><li>FunctionCall： Function Calling</li><li>InputText： 文本输入</li><li>InputImage： 图片输入</li><li>InputVideo： 视频输入</li><li>InputAudio： 音频输入</li><li>Input3DModelFile： 3D模型文件输入</li><li>InputFile： 文件输入</li><li>OutputText： 文本输出</li><li>OutputImage： 图片输出</li><li>OutputVideo： 视频输出</li><li>OutputAudio： 音频输出</li><li>Output3DModelFile： 3D模型文件输出</li><li>CompletionsAPI： Completions API</li><li>AnthropicAPI： Anthropic API</li><li>ResponsesAPI： Response API</li></ul>
        # @type CapabilityName: String
        # @param CapabilityValue: <p>能力值。</p><p>枚举值：</p><ul><li>true： 支持</li></ul>
        # @type CapabilityValue: String
        # @param DisplayName: <p>能力显示名称。</p>
        # @type DisplayName: String
        # @param Description: <p>能力描述。</p>
        # @type Description: String

        attr_accessor :CapabilityName, :CapabilityValue, :DisplayName, :Description

        def initialize(capabilityname=nil, capabilityvalue=nil, displayname=nil, description=nil)
          @CapabilityName = capabilityname
          @CapabilityValue = capabilityvalue
          @DisplayName = displayname
          @Description = description
        end

        def deserialize(params)
          @CapabilityName = params['CapabilityName']
          @CapabilityValue = params['CapabilityValue']
          @DisplayName = params['DisplayName']
          @Description = params['Description']
        end
      end

      # 模型计费信息
      class ModelChargingInfo < TencentCloud::Common::AbstractModel
        # @param Type: 计费类型。取值：Uniform（统一计费）、Tiered（阶梯计费）。
        # @type Type: String
        # @param Name: 计费名称，阶梯计费时表示区间标识，统一计费为空。
        # @type Name: String
        # @param Scenario: 计费场景，用于区分同一产品不同功能的计费。
        # @type Scenario: String
        # @param ChargingItems: 计费条目列表，顺序即前端展示顺序。
        # @type ChargingItems: Array
        # @param ChargeUnit: 计费单位。取值：TOKEN（词元）、COUNT（次）、CREDIT（积分）、PICTURE（张）。
        # @type ChargeUnit: String
        # @param Reference: 计费参考链接。
        # @type Reference: String

        attr_accessor :Type, :Name, :Scenario, :ChargingItems, :ChargeUnit, :Reference

        def initialize(type=nil, name=nil, scenario=nil, chargingitems=nil, chargeunit=nil, reference=nil)
          @Type = type
          @Name = name
          @Scenario = scenario
          @ChargingItems = chargingitems
          @ChargeUnit = chargeunit
          @Reference = reference
        end

        def deserialize(params)
          @Type = params['Type']
          @Name = params['Name']
          @Scenario = params['Scenario']
          unless params['ChargingItems'].nil?
            @ChargingItems = []
            params['ChargingItems'].each do |i|
              modelchargingitem_tmp = ModelChargingItem.new
              modelchargingitem_tmp.deserialize(i)
              @ChargingItems << modelchargingitem_tmp
            end
          end
          @ChargeUnit = params['ChargeUnit']
          @Reference = params['Reference']
        end
      end

      # 计费条目
      class ModelChargingItem < TencentCloud::Common::AbstractModel
        # @param PriceName: <p>价格维度标识。取值：Input（输入）、Output（输出）、Cache（缓存命中）、Thinking（思考）、BatchInput（批量输入）、BatchOutput（批量输出）、BatchCache（批量缓存命中）、ImageInput（输入图片）、ImageOutput（输出图片）、Search（搜索调用）。</p>
        # @type PriceName: String
        # @param DisplayName: <p>价格维度展示名，后端直接提供当前语言文本（如 输入、Input），前端无需翻译。</p>
        # @type DisplayName: String
        # @param Price: <p>价格数值。</p>
        # @type Price: String
        # @param PriceUnit: <p>价格单位，后端直接提供当前语言文本（如 元/百万tokens、元/张、积分/次）。</p>
        # @type PriceUnit: String
        # @param PeakPrice: <p>高峰价格，为空表示无高峰定价</p>
        # @type PeakPrice: String
        # @param Specification: <p>规格描述，例如视觉/语音类模型有值（如 有参考视频 540P、图生视频 首帧 720P、动作控制 1080P、有声-未指定音色），其他模型为空。</p>
        # @type Specification: String
        # @param Usage: <p>Token 用量描述，例如视觉/语音类模型有值（如 第1秒 62,500 Tokens，后续每秒 15,625 Tokens），其他模型为空。</p>
        # @type Usage: String
        # @param ReferencePrice: <p>参考费用/预估费用描述，例如视觉/语音类模型有值（如 第1秒 0.625 元，后续每秒 0.15625 元），其他模型为空。</p>
        # @type ReferencePrice: String

        attr_accessor :PriceName, :DisplayName, :Price, :PriceUnit, :PeakPrice, :Specification, :Usage, :ReferencePrice

        def initialize(pricename=nil, displayname=nil, price=nil, priceunit=nil, peakprice=nil, specification=nil, usage=nil, referenceprice=nil)
          @PriceName = pricename
          @DisplayName = displayname
          @Price = price
          @PriceUnit = priceunit
          @PeakPrice = peakprice
          @Specification = specification
          @Usage = usage
          @ReferencePrice = referenceprice
        end

        def deserialize(params)
          @PriceName = params['PriceName']
          @DisplayName = params['DisplayName']
          @Price = params['Price']
          @PriceUnit = params['PriceUnit']
          @PeakPrice = params['PeakPrice']
          @Specification = params['Specification']
          @Usage = params['Usage']
          @ReferencePrice = params['ReferencePrice']
        end
      end

      # 模型接入点概览信息
      class ModelEndpointView < TencentCloud::Common::AbstractModel
        # @param EndpointId: <p>推理服务 ID。网关默认创建的 id 与模型 id 相同；控制台自定义推理服务以 ep- 开头。</p>
        # @type EndpointId: String
        # @param EndpointName: <p>推理服务名称。未激活时与 ModelId 相同。</p>
        # @type EndpointName: String
        # @param ModelId: <p>模型 ID。</p>
        # @type ModelId: String
        # @param ExtraModelIds: <p>模型id别名列表</p>
        # @type ExtraModelIds: Array
        # @param ModelName: <p>模型名称。</p>
        # @type ModelName: String
        # @param Status: <p>状态。取值：ACTIVE（运行中）、INACTIVE（已停止）。</p>
        # @type Status: String
        # @param ModelStatus: <p>模型状态</p><p>枚举值：</p><ul><li>online： 在线</li><li>pre-offline： 预下线</li><li>discontinued： 停止新购</li><li>maintenance： 维护中</li><li>offline： 下线</li></ul>
        # @type ModelStatus: String
        # @param ModelChargeUnit: <p>模型计费单位（模型维度属性，区别于计费方式 ChargeType）。取值：TOKEN（词元）、COUNT（次）、CREDIT（积分）、PICTURE（张）。未激活时为空。</p>
        # @type ModelChargeUnit: String
        # @param ServiceType: <p>服务类型。固定为 TEXT_GENERATION（文本生成）。</p>
        # @type ServiceType: String
        # @param ChargeType: <p>计费方式。取值：FREE（免费体验）、TOKEN（按 Token 计费）。未激活时为空。</p>
        # @type ChargeType: String
        # @param PaymentEnabled: <p>是否已开启后付费。true 表示已开启，false 表示未开启。未激活时为 false。</p>
        # @type PaymentEnabled: Boolean
        # @param ChargeDetail: <p>计费详情信息，JSON 格式字符串，包含免费额度用量等信息。未激活时为空。</p>
        # @type ChargeDetail: String
        # @param StopReason: <p>停止原因。当状态为 INACTIVE 时返回。取值：FREE_QUOTA_EXHAUSTED（免费额度已用尽）、NO_FREE_PACKAGE（无可用免费包）、INSUFFICIENT_BALANCE（余额不足）、BILLING_ISOLATED（账户欠费隔离）、INTERNAL_ERROR（内部错误）。</p>
        # @type StopReason: String
        # @param RPM: <p>推理服务的 rpm 限制，没设置就按模型维度 rpm 限制展示</p>
        # @type RPM: Integer
        # @param TPM: <p>推理服务的tpm 限制，没设置就按模型维度 tpm 限制展示</p>
        # @type TPM: Integer
        # @param ModelImage: <p>模型图标。</p>
        # @type ModelImage: :class:`Tencentcloud::Tokenhub.v20260322.models.ModelImage`
        # @param OfflineAt: <p>模型下线时间，Status=pre-offline 时，会配置模型下线时间</p>
        # @type OfflineAt: String
        # @param DiscontinuedAt: <p>停止新购时间</p>
        # @type DiscontinuedAt: String
        # @param NightDiscountEnabled: <p>是否参与夜间折扣。true 表示该接入点参与夜间时段折扣计费，false 表示不参与。</p>
        # @type NightDiscountEnabled: Boolean

        attr_accessor :EndpointId, :EndpointName, :ModelId, :ExtraModelIds, :ModelName, :Status, :ModelStatus, :ModelChargeUnit, :ServiceType, :ChargeType, :PaymentEnabled, :ChargeDetail, :StopReason, :RPM, :TPM, :ModelImage, :OfflineAt, :DiscontinuedAt, :NightDiscountEnabled

        def initialize(endpointid=nil, endpointname=nil, modelid=nil, extramodelids=nil, modelname=nil, status=nil, modelstatus=nil, modelchargeunit=nil, servicetype=nil, chargetype=nil, paymentenabled=nil, chargedetail=nil, stopreason=nil, rpm=nil, tpm=nil, modelimage=nil, offlineat=nil, discontinuedat=nil, nightdiscountenabled=nil)
          @EndpointId = endpointid
          @EndpointName = endpointname
          @ModelId = modelid
          @ExtraModelIds = extramodelids
          @ModelName = modelname
          @Status = status
          @ModelStatus = modelstatus
          @ModelChargeUnit = modelchargeunit
          @ServiceType = servicetype
          @ChargeType = chargetype
          @PaymentEnabled = paymentenabled
          @ChargeDetail = chargedetail
          @StopReason = stopreason
          @RPM = rpm
          @TPM = tpm
          @ModelImage = modelimage
          @OfflineAt = offlineat
          @DiscontinuedAt = discontinuedat
          @NightDiscountEnabled = nightdiscountenabled
        end

        def deserialize(params)
          @EndpointId = params['EndpointId']
          @EndpointName = params['EndpointName']
          @ModelId = params['ModelId']
          @ExtraModelIds = params['ExtraModelIds']
          @ModelName = params['ModelName']
          @Status = params['Status']
          @ModelStatus = params['ModelStatus']
          @ModelChargeUnit = params['ModelChargeUnit']
          @ServiceType = params['ServiceType']
          @ChargeType = params['ChargeType']
          @PaymentEnabled = params['PaymentEnabled']
          @ChargeDetail = params['ChargeDetail']
          @StopReason = params['StopReason']
          @RPM = params['RPM']
          @TPM = params['TPM']
          unless params['ModelImage'].nil?
            @ModelImage = ModelImage.new
            @ModelImage.deserialize(params['ModelImage'])
          end
          @OfflineAt = params['OfflineAt']
          @DiscontinuedAt = params['DiscontinuedAt']
          @NightDiscountEnabled = params['NightDiscountEnabled']
        end
      end

      # 模型体验包信息
      class ModelFreeTrialInfo < TencentCloud::Common::AbstractModel
        # @param RecommendWeight: 推荐顺序，值越小排序越靠前。为空表示使用模型默认权重。
        # @type RecommendWeight: Integer
        # @param CapacitySize: 体验包容量大小。
        # @type CapacitySize: Integer
        # @param Unit: 容量单位。取值：token。
        # @type Unit: String
        # @param ValidityDays: 有效期天数（如90天）。为空表示不限期。
        # @type ValidityDays: Integer

        attr_accessor :RecommendWeight, :CapacitySize, :Unit, :ValidityDays

        def initialize(recommendweight=nil, capacitysize=nil, unit=nil, validitydays=nil)
          @RecommendWeight = recommendweight
          @CapacitySize = capacitysize
          @Unit = unit
          @ValidityDays = validitydays
        end

        def deserialize(params)
          @RecommendWeight = params['RecommendWeight']
          @CapacitySize = params['CapacitySize']
          @Unit = params['Unit']
          @ValidityDays = params['ValidityDays']
        end
      end

      # 模型图标信息
      class ModelImage < TencentCloud::Common::AbstractModel
        # @param Url: 图标 URL。
        # @type Url: String

        attr_accessor :Url

        def initialize(url=nil)
          @Url = url
        end

        def deserialize(params)
          @Url = params['Url']
        end
      end

      # 模型上线的站点、地域信息
      class ModelSiteRegion < TencentCloud::Common::AbstractModel
        # @param Site: 站点标识。取值：domestic（国内站）、international（国际站）。
        # @type Site: String
        # @param Regions: 该站点下可用的地域列表，遵循腾讯云标准地域编码（如 ap-guangzhou、ap-beijing、ap-singapore、na-siliconvalley 等）。为空数组时表示该站点无可用地域。
        # @type Regions: Array

        attr_accessor :Site, :Regions

        def initialize(site=nil, regions=nil)
          @Site = site
          @Regions = regions
        end

        def deserialize(params)
          @Site = params['Site']
          @Regions = params['Regions']
        end
      end

      # 模型规格信息
      class ModelSpec < TencentCloud::Common::AbstractModel
        # @param TPM: 每分钟处理 Token 数（Tokens Per Minute）。
        # @type TPM: String
        # @param QPM: 每分钟请求数（Queries Per Minute）。
        # @type QPM: String
        # @param MaxInputToken: 最大输入 Token 长度。
        # @type MaxInputToken: String
        # @param MaxOutputToken: 最大输出 Token 长度。
        # @type MaxOutputToken: String
        # @param ContextLength: 上下文窗口长度。
        # @type ContextLength: String
        # @param Concurrency: 并发数。
        # @type Concurrency: String
        # @param InputDescription: 输入要求描述。
        # @type InputDescription: String

        attr_accessor :TPM, :QPM, :MaxInputToken, :MaxOutputToken, :ContextLength, :Concurrency, :InputDescription

        def initialize(tpm=nil, qpm=nil, maxinputtoken=nil, maxoutputtoken=nil, contextlength=nil, concurrency=nil, inputdescription=nil)
          @TPM = tpm
          @QPM = qpm
          @MaxInputToken = maxinputtoken
          @MaxOutputToken = maxoutputtoken
          @ContextLength = contextlength
          @Concurrency = concurrency
          @InputDescription = inputdescription
        end

        def deserialize(params)
          @TPM = params['TPM']
          @QPM = params['QPM']
          @MaxInputToken = params['MaxInputToken']
          @MaxOutputToken = params['MaxOutputToken']
          @ContextLength = params['ContextLength']
          @Concurrency = params['Concurrency']
          @InputDescription = params['InputDescription']
        end
      end

      # ModifyApiKeyBindings请求参数结构体
      class ModifyApiKeyBindingsRequest < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: <p>API 密钥 ID。</p>
        # @type ApiKeyId: String
        # @param Platform: <p>平台类型。取值：maas。</p>
        # @type Platform: String
        # @param BindType: <p>绑定类型。取值：all（全部模型和接入点）、model_custom_endpoint_custom（自定义模型+自定义接入点）。</p><p>枚举值：</p><ul><li>model_custom_endpoint_custom： 自定义模型+自定义接入点</li></ul>
        # @type BindType: String
        # @param Bindings: <p>修改后的apikey的模型或服务绑定列表</p>
        # @type Bindings: Array

        attr_accessor :ApiKeyId, :Platform, :BindType, :Bindings

        def initialize(apikeyid=nil, platform=nil, bindtype=nil, bindings=nil)
          @ApiKeyId = apikeyid
          @Platform = platform
          @BindType = bindtype
          @Bindings = bindings
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
          @Platform = params['Platform']
          @BindType = params['BindType']
          unless params['Bindings'].nil?
            @Bindings = []
            params['Bindings'].each do |i|
              bindingitem_tmp = BindingItem.new
              bindingitem_tmp.deserialize(i)
              @Bindings << bindingitem_tmp
            end
          end
        end
      end

      # ModifyApiKeyBindings返回参数结构体
      class ModifyApiKeyBindingsResponse < TencentCloud::Common::AbstractModel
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

      # ModifyApiKeyInfo请求参数结构体
      class ModifyApiKeyInfoRequest < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: <p>API 密钥 ID。</p>
        # @type ApiKeyId: String
        # @param Platform: <p>平台类型。取值：maas。</p>
        # @type Platform: String
        # @param ApiKeyName: <p>API 密钥名称。最大 128 字符。不传表示不修改。</p>
        # @type ApiKeyName: String
        # @param Remark: <p>备注。</p>
        # @type Remark: String
        # @param IpWhitelist: <p>IP 白名单列表。支持 IPv4（如 1.2.3.4）、CIDR（如 10.0.0.0/24）格式，IPv6暂不支持。最多 50 个，不支持重复。传入空数组表示清空白名单（不限制 IP）。不传表示不修改。</p>
        # @type IpWhitelist: Array
        # @param QuotasDesired: <p>【修改限额推荐使用QuotaDesired参数】Token 限额期望状态。可选，不传表示不修改，传入空数组表示清空。和 Quotas（Token限额配置）字段互斥，不支持同时传入</p>
        # @type QuotasDesired: Array

        attr_accessor :ApiKeyId, :Platform, :ApiKeyName, :Remark, :IpWhitelist, :QuotasDesired

        def initialize(apikeyid=nil, platform=nil, apikeyname=nil, remark=nil, ipwhitelist=nil, quotasdesired=nil)
          @ApiKeyId = apikeyid
          @Platform = platform
          @ApiKeyName = apikeyname
          @Remark = remark
          @IpWhitelist = ipwhitelist
          @QuotasDesired = quotasdesired
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
          @Platform = params['Platform']
          @ApiKeyName = params['ApiKeyName']
          @Remark = params['Remark']
          @IpWhitelist = params['IpWhitelist']
          unless params['QuotasDesired'].nil?
            @QuotasDesired = []
            params['QuotasDesired'].each do |i|
              quotasdesired_tmp = QuotasDesired.new
              quotasdesired_tmp.deserialize(i)
              @QuotasDesired << quotasdesired_tmp
            end
          end
        end
      end

      # ModifyApiKeyInfo返回参数结构体
      class ModifyApiKeyInfoResponse < TencentCloud::Common::AbstractModel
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

      # ModifyApiKeyStatus请求参数结构体
      class ModifyApiKeyStatusRequest < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: <p>API 密钥 ID。</p>
        # @type ApiKeyId: String
        # @param Platform: <p>平台类型。取值：maas。</p>
        # @type Platform: String
        # @param Status: <p>状态。取值：enable（启用）、disable（禁用）。</p>
        # @type Status: String

        attr_accessor :ApiKeyId, :Platform, :Status

        def initialize(apikeyid=nil, platform=nil, status=nil)
          @ApiKeyId = apikeyid
          @Platform = platform
          @Status = status
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
          @Platform = params['Platform']
          @Status = params['Status']
        end
      end

      # ModifyApiKeyStatus返回参数结构体
      class ModifyApiKeyStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyEndpoint请求参数结构体
      class ModifyEndpointRequest < TencentCloud::Common::AbstractModel
        # @param AutoAdjustQuota: <p>自动调整配额</p>
        # @type AutoAdjustQuota: Integer

        attr_accessor :AutoAdjustQuota

        def initialize(autoadjustquota=nil)
          @AutoAdjustQuota = autoadjustquota
        end

        def deserialize(params)
          @AutoAdjustQuota = params['AutoAdjustQuota']
        end
      end

      # ModifyEndpoint返回参数结构体
      class ModifyEndpointResponse < TencentCloud::Common::AbstractModel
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

      # ModifyGlossaryEntries请求参数结构体
      class ModifyGlossaryEntriesRequest < TencentCloud::Common::AbstractModel
        # @param GlossaryId: 术语库 ID。可通过 DescribeGlossaries 接口获取。
        # @type GlossaryId: String
        # @param Entries: 术语条目列表。单次最多 200 个。
        # @type Entries: Array

        attr_accessor :GlossaryId, :Entries

        def initialize(glossaryid=nil, entries=nil)
          @GlossaryId = glossaryid
          @Entries = entries
        end

        def deserialize(params)
          @GlossaryId = params['GlossaryId']
          unless params['Entries'].nil?
            @Entries = []
            params['Entries'].each do |i|
              modifyglossaryentryinput_tmp = ModifyGlossaryEntryInput.new
              modifyglossaryentryinput_tmp.deserialize(i)
              @Entries << modifyglossaryentryinput_tmp
            end
          end
        end
      end

      # ModifyGlossaryEntries返回参数结构体
      class ModifyGlossaryEntriesResponse < TencentCloud::Common::AbstractModel
        # @param Entries: 修改后的术语条目列表。
        # @type Entries: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Entries, :RequestId

        def initialize(entries=nil, requestid=nil)
          @Entries = entries
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Entries'].nil?
            @Entries = []
            params['Entries'].each do |i|
              glossaryentryitem_tmp = GlossaryEntryItem.new
              glossaryentryitem_tmp.deserialize(i)
              @Entries << glossaryentryitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改术语条目项
      class ModifyGlossaryEntryInput < TencentCloud::Common::AbstractModel
        # @param EntryId: 术语条目 ID。可通过 DescribeGlossaryEntries 接口获取。
        # @type EntryId: String
        # @param SourceTerm: 源语言术语。最大 1000 字符。不传则保持不变。
        # @type SourceTerm: String
        # @param TargetTerm: 目标语言术语。最大 1000 字符。不传则保持不变。
        # @type TargetTerm: String

        attr_accessor :EntryId, :SourceTerm, :TargetTerm

        def initialize(entryid=nil, sourceterm=nil, targetterm=nil)
          @EntryId = entryid
          @SourceTerm = sourceterm
          @TargetTerm = targetterm
        end

        def deserialize(params)
          @EntryId = params['EntryId']
          @SourceTerm = params['SourceTerm']
          @TargetTerm = params['TargetTerm']
        end
      end

      # ModifyTokenPlanApiKey请求参数结构体
      class ModifyTokenPlanApiKeyRequest < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: <p>API Key ID。</p>
        # @type ApiKeyId: String
        # @param AllowedModels: <p>可用模型列表。不传则不修改。</p><ul><li><p>如果套餐类型为企业版专业套餐：<br>1）传入“all“ ：使用套餐支持的所有模型<br>2）传入 Model ID：指定具体模型。“all“和具体的 Model ID 不能同时传入。</p></li><li><p>如果套餐类型为企业版轻享套餐，不允许传该参数。</p></li></ul>
        # @type AllowedModels: Array
        # @param ExclusiveQuota: <p>独占额度，不传则不修改。单位说明：</p><ul><li>套餐类型为专业套餐，单位取值为积分；</li><li>套餐类型为轻享套餐，单位取值为 token。</li></ul>
        # @type ExclusiveQuota: Integer
        # @param TotalQuota: <p>总额度上限。-1 表示不限，必须为 -1 或 &gt;= API Key 当前的 ExclusiveQuota（独占额度），不传则不修改。单位说明如下：</p><ul><li>套餐类型为专业套餐，单位取值为积分；</li><li>套餐类型为轻享套餐，单位取值为 token。</li></ul>
        # @type TotalQuota: Integer
        # @param UseStatus: <p>是否启用该 API Key。取值：enable（启用）、disable（停用），不传则不修改。</p>
        # @type UseStatus: String
        # @param TPM: <p>TPM（Tokens Per Minute）限制。不传则不修改。必须 &gt;= 0 且 &lt;= 套餐 TPM。</p>
        # @type TPM: Integer
        # @param IpWhitelist: <p>IP 白名单列表。不传则不修改；传空数组表示清空（不限制 IP）；传非空数组表示覆盖。支持 IPv4 单地址（如 1.2.3.4）和 IPv4 CIDR（如 10.0.0.0/24）格式，最多 50 个条目，不允许重复；不支持 IPv6 与 IP 范围。</p>
        # @type IpWhitelist: Array

        attr_accessor :ApiKeyId, :AllowedModels, :ExclusiveQuota, :TotalQuota, :UseStatus, :TPM, :IpWhitelist

        def initialize(apikeyid=nil, allowedmodels=nil, exclusivequota=nil, totalquota=nil, usestatus=nil, tpm=nil, ipwhitelist=nil)
          @ApiKeyId = apikeyid
          @AllowedModels = allowedmodels
          @ExclusiveQuota = exclusivequota
          @TotalQuota = totalquota
          @UseStatus = usestatus
          @TPM = tpm
          @IpWhitelist = ipwhitelist
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
          @AllowedModels = params['AllowedModels']
          @ExclusiveQuota = params['ExclusiveQuota']
          @TotalQuota = params['TotalQuota']
          @UseStatus = params['UseStatus']
          @TPM = params['TPM']
          @IpWhitelist = params['IpWhitelist']
        end
      end

      # ModifyTokenPlanApiKey返回参数结构体
      class ModifyTokenPlanApiKeyResponse < TencentCloud::Common::AbstractModel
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

      # ModifyTokenPlanApiKeySecret请求参数结构体
      class ModifyTokenPlanApiKeySecretRequest < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: API Key ID。可通过DescribeTokenPlanApiKeyList接口获取。
        # @type ApiKeyId: String

        attr_accessor :ApiKeyId

        def initialize(apikeyid=nil)
          @ApiKeyId = apikeyid
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
        end
      end

      # ModifyTokenPlanApiKeySecret返回参数结构体
      class ModifyTokenPlanApiKeySecretResponse < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: API Key ID。
        # @type ApiKeyId: String
        # @param KeyVersion: 重置后的密钥版本号。
        # @type KeyVersion: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ApiKeyId, :KeyVersion, :RequestId

        def initialize(apikeyid=nil, keyversion=nil, requestid=nil)
          @ApiKeyId = apikeyid
          @KeyVersion = keyversion
          @RequestId = requestid
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
          @KeyVersion = params['KeyVersion']
          @RequestId = params['RequestId']
        end
      end

      # Token 限额配置项（创建 API 密钥时用）
      class QuotaCreateItem < TencentCloud::Common::AbstractModel
        # @param CycleUnit: <p>限额周期。取值：d（按日）、m（按月）、lifetime（总额度，不重置）。</p>
        # @type CycleUnit: String
        # @param CycleCredits: <p>维度当期限额总量（Token 数），不能大于10万亿。使用字符串避免大数精度丢失。</p>
        # @type CycleCredits: String
        # @param MonthStartDay: <p>月度限额起始日。CycleUnit 为 m 时可选，1~31，默认 1。小月（如 2 月）由下游自动取该月最后一天。</p>
        # @type MonthStartDay: Integer

        attr_accessor :CycleUnit, :CycleCredits, :MonthStartDay

        def initialize(cycleunit=nil, cyclecredits=nil, monthstartday=nil)
          @CycleUnit = cycleunit
          @CycleCredits = cyclecredits
          @MonthStartDay = monthstartday
        end

        def deserialize(params)
          @CycleUnit = params['CycleUnit']
          @CycleCredits = params['CycleCredits']
          @MonthStartDay = params['MonthStartDay']
        end
      end

      # Token 限额信息
      class QuotaInfo < TencentCloud::Common::AbstractModel
        # @param PkgId: <p>限额包 ID。</p>
        # @type PkgId: String
        # @param Status: <p>限额包状态。取值：1（正常）、3（已耗尽）、4（已销毁）。</p>
        # @type Status: Integer
        # @param CycleUnit: <p>限额周期。取值：d（按日）、m（按月）、lifetime（总额度，不重置）。</p>
        # @type CycleUnit: String
        # @param CycleCredits: <p>维度当期限额总量（Token 数）。使用字符串避免大数精度丢失。</p>
        # @type CycleCredits: String
        # @param CycleUsed: <p>维度当期已使用量（Token 数）。使用字符串避免大数精度丢失。</p>
        # @type CycleUsed: String
        # @param StartTime: <p>限额生效起始时间。</p>
        # @type StartTime: String
        # @param ExpireTime: <p>限额过期时间。</p>
        # @type ExpireTime: String
        # @param MonthStartDay: <p>月度重置日，1–31；仅月度周期返回。</p>
        # @type MonthStartDay: Integer

        attr_accessor :PkgId, :Status, :CycleUnit, :CycleCredits, :CycleUsed, :StartTime, :ExpireTime, :MonthStartDay

        def initialize(pkgid=nil, status=nil, cycleunit=nil, cyclecredits=nil, cycleused=nil, starttime=nil, expiretime=nil, monthstartday=nil)
          @PkgId = pkgid
          @Status = status
          @CycleUnit = cycleunit
          @CycleCredits = cyclecredits
          @CycleUsed = cycleused
          @StartTime = starttime
          @ExpireTime = expiretime
          @MonthStartDay = monthstartday
        end

        def deserialize(params)
          @PkgId = params['PkgId']
          @Status = params['Status']
          @CycleUnit = params['CycleUnit']
          @CycleCredits = params['CycleCredits']
          @CycleUsed = params['CycleUsed']
          @StartTime = params['StartTime']
          @ExpireTime = params['ExpireTime']
          @MonthStartDay = params['MonthStartDay']
        end
      end

      # Token 限额期望状态
      class QuotasDesired < TencentCloud::Common::AbstractModel
        # @param CycleUnit: <p>限额周期，必填。取值：d（按日）、m（按月）、lifetime（总额度）。</p>
        # @type CycleUnit: String
        # @param CycleCredits: <p>单周期额度（Token 数），必填，不能大于10万亿。使用字符串避免大数精度丢失。同维度若与现网不同视为升配/降配。</p>
        # @type CycleCredits: String
        # @param MonthStartDay: <p>月度限额起始日。CycleUnit=m 时可选，1~31，默认 1。小月（如 2 月）由下游自动取该月最后一天。已有月度限额包时，更新月起始日视为周期窗口切换，会 delete 旧包后 add 新包，累计额度会重置</p>
        # @type MonthStartDay: Integer

        attr_accessor :CycleUnit, :CycleCredits, :MonthStartDay

        def initialize(cycleunit=nil, cyclecredits=nil, monthstartday=nil)
          @CycleUnit = cycleunit
          @CycleCredits = cyclecredits
          @MonthStartDay = monthstartday
        end

        def deserialize(params)
          @CycleUnit = params['CycleUnit']
          @CycleCredits = params['CycleCredits']
          @MonthStartDay = params['MonthStartDay']
        end
      end

      # RenewTokenPlanTeamOrder请求参数结构体
      class RenewTokenPlanTeamOrderRequest < TencentCloud::Common::AbstractModel
        # @param TeamId: 套餐 ID。可通过 DescribeTokenPlanList 接口获取。
        # @type TeamId: String
        # @param TimeSpan: 续费时长。单位：月。必须大于 0。
        # @type TimeSpan: Integer

        attr_accessor :TeamId, :TimeSpan

        def initialize(teamid=nil, timespan=nil)
          @TeamId = teamid
          @TimeSpan = timespan
        end

        def deserialize(params)
          @TeamId = params['TeamId']
          @TimeSpan = params['TimeSpan']
        end
      end

      # RenewTokenPlanTeamOrder返回参数结构体
      class RenewTokenPlanTeamOrderResponse < TencentCloud::Common::AbstractModel
        # @param BigOrderId: 腾讯云订单 ID。用于关联一次续费操作下的所有子订单。
        # @type BigOrderId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BigOrderId, :RequestId

        def initialize(bigorderid=nil, requestid=nil)
          @BigOrderId = bigorderid
          @RequestId = requestid
        end

        def deserialize(params)
          @BigOrderId = params['BigOrderId']
          @RequestId = params['RequestId']
        end
      end

      # <p>过滤条件</p>
      class RequestFilter < TencentCloud::Common::AbstractModel
        # @param Name: <p>过滤字段名称。</p>
        # @type Name: String
        # @param Op: <p>过滤操作符。取值：EXACT（精确匹配）、FUZZY（模糊匹配）、NOT（排除匹配）。</p>
        # @type Op: String
        # @param Values: <p>过滤值列表。最多支持 10 个。</p>
        # @type Values: Array

        attr_accessor :Name, :Op, :Values

        def initialize(name=nil, op=nil, values=nil)
          @Name = name
          @Op = op
          @Values = values
        end

        def deserialize(params)
          @Name = params['Name']
          @Op = params['Op']
          @Values = params['Values']
        end
      end

      # <p>排序条件</p>
      class RequestSort < TencentCloud::Common::AbstractModel
        # @param Name: <p>排序字段名称。</p>
        # @type Name: String
        # @param Order: <p>排序方向。取值：ASC（升序）、DESC（降序）。</p>
        # @type Order: String

        attr_accessor :Name, :Order

        def initialize(name=nil, order=nil)
          @Name = name
          @Order = order
        end

        def deserialize(params)
          @Name = params['Name']
          @Order = params['Order']
        end
      end

      # API Key 额度及用量信息
      class SubPackageBalance < TencentCloud::Common::AbstractModel
        # @param ExclusiveQuota: <p>独占额度。单位说明如下：</p><ul><li>套餐类型为专业套餐，单位取值为积分；</li><li>套餐类型为轻享套餐，单位取值为 token。</li></ul>
        # @type ExclusiveQuota: String
        # @param ExclusiveUsed: <p>独占额度已用量。单位说明如下：</p><ul><li>套餐类型为专业套餐，单位取值为积分；</li><li>套餐类型为轻享套餐，单位取值为 token。</li></ul>
        # @type ExclusiveUsed: String
        # @param ExclusiveRemain: <p>独占额度剩余量。单位说明如下：</p><ul><li>套餐类型为专业套餐，单位取值为积分；</li><li>套餐类型为轻享套餐，单位取值为 token。</li></ul>
        # @type ExclusiveRemain: String
        # @param SharedQuota: <p>共享额度上限，-1 表示不限。单位说明如下：</p><ul><li>套餐类型为专业套餐，单位取值为积分；</li><li>套餐类型为轻享套餐，单位取值为 token。</li></ul>
        # @type SharedQuota: String
        # @param SharedUsed: <p>共享额度已用量。单位说明如下：</p><ul><li>套餐类型为专业套餐，单位取值为积分；</li><li>套餐类型为轻享套餐，单位取值为 token。</li></ul>
        # @type SharedUsed: String
        # @param SharedRemain: <p>共享额度剩余量。单位说明如下：</p><ul><li>套餐类型为专业套餐，单位取值为积分；</li><li>套餐类型为轻享套餐，单位取值为 token。</li></ul>
        # @type SharedRemain: String
        # @param TotalUsed: <p>当前周期已用总量 exclusive_used + shared_used + overflow_used</p>
        # @type TotalUsed: String
        # @param Status: <p>API Key 额度包状态。取值：0（正常）、1（耗尽）。</p>
        # @type Status: Integer

        attr_accessor :ExclusiveQuota, :ExclusiveUsed, :ExclusiveRemain, :SharedQuota, :SharedUsed, :SharedRemain, :TotalUsed, :Status

        def initialize(exclusivequota=nil, exclusiveused=nil, exclusiveremain=nil, sharedquota=nil, sharedused=nil, sharedremain=nil, totalused=nil, status=nil)
          @ExclusiveQuota = exclusivequota
          @ExclusiveUsed = exclusiveused
          @ExclusiveRemain = exclusiveremain
          @SharedQuota = sharedquota
          @SharedUsed = sharedused
          @SharedRemain = sharedremain
          @TotalUsed = totalused
          @Status = status
        end

        def deserialize(params)
          @ExclusiveQuota = params['ExclusiveQuota']
          @ExclusiveUsed = params['ExclusiveUsed']
          @ExclusiveRemain = params['ExclusiveRemain']
          @SharedQuota = params['SharedQuota']
          @SharedUsed = params['SharedUsed']
          @SharedRemain = params['SharedRemain']
          @TotalUsed = params['TotalUsed']
          @Status = params['Status']
        end
      end

      # Token Plan 企业版 API Key 详情
      class TokenPlanApiKeyInfo < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: <p>API Key ID。</p>
        # @type ApiKeyId: String
        # @param ApiKey: <p>API Key 密钥值（脱敏）。</p>
        # @type ApiKey: String
        # @param Name: <p>API Key 名称。</p>
        # @type Name: String
        # @param TeamId: <p>所属套餐 ID。</p>
        # @type TeamId: String
        # @param AppId: <p>账号APP ID。</p>
        # @type AppId: String
        # @param Uin: <p>主账号 UIN。</p>
        # @type Uin: String
        # @param AllowedModels: <p>API Key 可用模型列表（JSON 数组字符串）。</p>
        # @type AllowedModels: String
        # @param Status: <p>API Key 是否可用。取值：enable（启用）、disable（停用）。</p>
        # @type Status: String
        # @param StopReason: <p>API Key 停用原因。取值：NORMAL（正常，默认值），QUOTA_EXHAUSTED（API Key额度包耗尽），ABNORMAL（异常，需人工介入）</p>
        # @type StopReason: String
        # @param UseStatus: <p>用户侧开关。取值：enable（启用）、disable（停用）。</p>
        # @type UseStatus: String
        # @param KeyVersion: <p>密钥版本号。</p>
        # @type KeyVersion: Integer
        # @param LastRotatedAt: <p>最近一次重置时间。（ISO 8601）</p>
        # @type LastRotatedAt: String
        # @param Creator: <p>创建人，如果是子账号创建，则该值为子账号UIN。</p>
        # @type Creator: String
        # @param CreatedAt: <p>创建时间。</p>
        # @type CreatedAt: String
        # @param UpdatedAt: <p>更新时间。</p>
        # @type UpdatedAt: String
        # @param TPM: <p>TPM 限制（Tokens Per Minute）。</p>
        # @type TPM: Integer
        # @param ProductType: <p>套餐类型。取值：enterprise（企业版专业套餐）、enterprise-auto（企业版轻享套餐）</p>
        # @type ProductType: String
        # @param IpWhitelist: <p>IP 白名单列表。支持 IPv4 单地址与 IPv4 CIDR 格式，空数组表示不限制。</p>
        # @type IpWhitelist: Array
        # @param OverageEnabled: <p>是否开启超额按量计费。开启后，若 APIKey 用量达到总额度上限，并且使用的模型已开启按量计费，将自动切换至按量计费模式；未开启时用量达上限后调用报错。</p>
        # @type OverageEnabled: Boolean

        attr_accessor :ApiKeyId, :ApiKey, :Name, :TeamId, :AppId, :Uin, :AllowedModels, :Status, :StopReason, :UseStatus, :KeyVersion, :LastRotatedAt, :Creator, :CreatedAt, :UpdatedAt, :TPM, :ProductType, :IpWhitelist, :OverageEnabled

        def initialize(apikeyid=nil, apikey=nil, name=nil, teamid=nil, appid=nil, uin=nil, allowedmodels=nil, status=nil, stopreason=nil, usestatus=nil, keyversion=nil, lastrotatedat=nil, creator=nil, createdat=nil, updatedat=nil, tpm=nil, producttype=nil, ipwhitelist=nil, overageenabled=nil)
          @ApiKeyId = apikeyid
          @ApiKey = apikey
          @Name = name
          @TeamId = teamid
          @AppId = appid
          @Uin = uin
          @AllowedModels = allowedmodels
          @Status = status
          @StopReason = stopreason
          @UseStatus = usestatus
          @KeyVersion = keyversion
          @LastRotatedAt = lastrotatedat
          @Creator = creator
          @CreatedAt = createdat
          @UpdatedAt = updatedat
          @TPM = tpm
          @ProductType = producttype
          @IpWhitelist = ipwhitelist
          @OverageEnabled = overageenabled
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
          @ApiKey = params['ApiKey']
          @Name = params['Name']
          @TeamId = params['TeamId']
          @AppId = params['AppId']
          @Uin = params['Uin']
          @AllowedModels = params['AllowedModels']
          @Status = params['Status']
          @StopReason = params['StopReason']
          @UseStatus = params['UseStatus']
          @KeyVersion = params['KeyVersion']
          @LastRotatedAt = params['LastRotatedAt']
          @Creator = params['Creator']
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
          @TPM = params['TPM']
          @ProductType = params['ProductType']
          @IpWhitelist = params['IpWhitelist']
          @OverageEnabled = params['OverageEnabled']
        end
      end

      # Token Plan API Key 列表项
      class TokenPlanApiKeyListItem < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: <p>API Key ID。</p>
        # @type ApiKeyId: String
        # @param ApiKey: <p>API Key 密钥值（脱敏）。</p>
        # @type ApiKey: String
        # @param Name: <p>API Key 名称。</p>
        # @type Name: String
        # @param TeamId: <p>所属套餐 ID。</p>
        # @type TeamId: String
        # @param AppId: <p>账号APP ID。</p>
        # @type AppId: String
        # @param Uin: <p>主账号 UIN。最大 128 字符。</p>
        # @type Uin: String
        # @param AllowedModels: <p>API Key 可用模型列表（JSON 数组字符串）。</p>
        # @type AllowedModels: String
        # @param Status: <p>API Key 是否可用。取值：enable（启用）、disable（停用）。</p>
        # @type Status: String
        # @param StopReason: <p>API Key 停用原因。取值：NORMAL（正常，默认值），QUOTA_EXHAUSTED（API Key额度包耗尽），ABNORMAL（异常，需人工介入）</p>
        # @type StopReason: String
        # @param UseStatus: <p>用户侧开关。取值：enable（启用）、disable（停用）。</p>
        # @type UseStatus: String
        # @param KeyVersion: <p>密钥版本号。</p>
        # @type KeyVersion: Integer
        # @param LastRotatedAt: <p>最近一次重置时间。（ISO 8601）</p>
        # @type LastRotatedAt: String
        # @param Creator: <p>创建人，如果是子账号创建，则该值为子账号UIN。</p>
        # @type Creator: String
        # @param CreatedAt: <p>创建时间。</p>
        # @type CreatedAt: String
        # @param UpdatedAt: <p>更新时间。</p>
        # @type UpdatedAt: String
        # @param Balance: <p>API Key 额度用量信息</p>
        # @type Balance: :class:`Tencentcloud::Tokenhub.v20260322.models.SubPackageBalance`
        # @param ProductType: <p>套餐类型。取值：enterprise（企业版专业套餐）、enterprise-auto（企业版轻享套餐）。</p>
        # @type ProductType: String
        # @param IpWhitelist: <p>IP 白名单列表。支持 IPv4 单地址与 IPv4 CIDR 格式，空数组表示不限制。</p>
        # @type IpWhitelist: Array
        # @param OverageEnabled: <p>是否开启超额按量计费。开启后，若 APIKey 用量达到总额度上限，并且使用的模型已开启按量计费，将自动切换至按量计费模式；未开启时用量达上限后调用报错。</p>
        # @type OverageEnabled: Boolean

        attr_accessor :ApiKeyId, :ApiKey, :Name, :TeamId, :AppId, :Uin, :AllowedModels, :Status, :StopReason, :UseStatus, :KeyVersion, :LastRotatedAt, :Creator, :CreatedAt, :UpdatedAt, :Balance, :ProductType, :IpWhitelist, :OverageEnabled

        def initialize(apikeyid=nil, apikey=nil, name=nil, teamid=nil, appid=nil, uin=nil, allowedmodels=nil, status=nil, stopreason=nil, usestatus=nil, keyversion=nil, lastrotatedat=nil, creator=nil, createdat=nil, updatedat=nil, balance=nil, producttype=nil, ipwhitelist=nil, overageenabled=nil)
          @ApiKeyId = apikeyid
          @ApiKey = apikey
          @Name = name
          @TeamId = teamid
          @AppId = appid
          @Uin = uin
          @AllowedModels = allowedmodels
          @Status = status
          @StopReason = stopreason
          @UseStatus = usestatus
          @KeyVersion = keyversion
          @LastRotatedAt = lastrotatedat
          @Creator = creator
          @CreatedAt = createdat
          @UpdatedAt = updatedat
          @Balance = balance
          @ProductType = producttype
          @IpWhitelist = ipwhitelist
          @OverageEnabled = overageenabled
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
          @ApiKey = params['ApiKey']
          @Name = params['Name']
          @TeamId = params['TeamId']
          @AppId = params['AppId']
          @Uin = params['Uin']
          @AllowedModels = params['AllowedModels']
          @Status = params['Status']
          @StopReason = params['StopReason']
          @UseStatus = params['UseStatus']
          @KeyVersion = params['KeyVersion']
          @LastRotatedAt = params['LastRotatedAt']
          @Creator = params['Creator']
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
          unless params['Balance'].nil?
            @Balance = SubPackageBalance.new
            @Balance.deserialize(params['Balance'])
          end
          @ProductType = params['ProductType']
          @IpWhitelist = params['IpWhitelist']
          @OverageEnabled = params['OverageEnabled']
        end
      end

      # Token Plan企业版降配预检信息
      class TokenPlanDowngradeSpec < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>是否可降配</p>
        # @type Enabled: Boolean
        # @param MinDowngradeSpec: <p>最低可降配（步长归整后）的套餐规格，不可降配时为 0。套餐类型为专业套餐（enterprise），单位取值为积分；轻享套餐（enterprise-auto），单位取值为 tokens。</p>
        # @type MinDowngradeSpec: Integer
        # @param Message: <p>降配预检结果原因说明</p>
        # @type Message: String
        # @param ReasonCodes: <p>不可降配原因码列表</p>
        # @type ReasonCodes: Array

        attr_accessor :Enabled, :MinDowngradeSpec, :Message, :ReasonCodes

        def initialize(enabled=nil, mindowngradespec=nil, message=nil, reasoncodes=nil)
          @Enabled = enabled
          @MinDowngradeSpec = mindowngradespec
          @Message = message
          @ReasonCodes = reasoncodes
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @MinDowngradeSpec = params['MinDowngradeSpec']
          @Message = params['Message']
          @ReasonCodes = params['ReasonCodes']
        end
      end

      # Token Plan 套餐列表项
      class TokenPlanListItem < TencentCloud::Common::AbstractModel
        # @param TeamId: <p>套餐 ID。</p>
        # @type TeamId: String
        # @param ProductType: <p>套餐类型。取值：enterprise（企业版专业套餐）、enterprise-auto（企业版轻享套餐）</p>
        # @type ProductType: String
        # @param Name: <p>套餐名称。最大 128 字符。</p>
        # @type Name: String
        # @param AppId: <p>账号 APP ID。</p>
        # @type AppId: String
        # @param Uin: <p>主账号 UIN。</p>
        # @type Uin: String
        # @param Status: <p>套餐状态。取值：enable（启用）、disable（停用）。</p>
        # @type Status: String
        # @param StopReason: <p>套餐关停原因。取值：NORMAL（正常）、ISOLATED（隔离/欠费）、FROZEN（冻结）、EXHAUSTED（额度耗尽）、DESTROYED（已销毁）</p>
        # @type StopReason: String
        # @param ApiKeyMax: <p>可创建 API Key 上限。</p>
        # @type ApiKeyMax: Integer
        # @param ApiKeyCount: <p>当前已创建的 APIKey 数量</p>
        # @type ApiKeyCount: Integer
        # @param PrepayResourceID: <p>云计费预付费资源包 ID。</p>
        # @type PrepayResourceID: String
        # @param Creator: <p>创建人。若为子账号创建的套餐，则该值为子账号UIN。</p>
        # @type Creator: String
        # @param CreatedAt: <p>创建时间。</p>
        # @type CreatedAt: String
        # @param UpdatedAt: <p>更新时间。</p>
        # @type UpdatedAt: String
        # @param PackageInfo: <p>套餐包基本信息。</p>
        # @type PackageInfo: :class:`Tencentcloud::Tokenhub.v20260322.models.TokenPlanPackageInfo`
        # @param AutoRenewFlag: <p>是否开启自动续费。取值：0（未开启），1（开启）</p>
        # @type AutoRenewFlag: Integer

        attr_accessor :TeamId, :ProductType, :Name, :AppId, :Uin, :Status, :StopReason, :ApiKeyMax, :ApiKeyCount, :PrepayResourceID, :Creator, :CreatedAt, :UpdatedAt, :PackageInfo, :AutoRenewFlag

        def initialize(teamid=nil, producttype=nil, name=nil, appid=nil, uin=nil, status=nil, stopreason=nil, apikeymax=nil, apikeycount=nil, prepayresourceid=nil, creator=nil, createdat=nil, updatedat=nil, packageinfo=nil, autorenewflag=nil)
          @TeamId = teamid
          @ProductType = producttype
          @Name = name
          @AppId = appid
          @Uin = uin
          @Status = status
          @StopReason = stopreason
          @ApiKeyMax = apikeymax
          @ApiKeyCount = apikeycount
          @PrepayResourceID = prepayresourceid
          @Creator = creator
          @CreatedAt = createdat
          @UpdatedAt = updatedat
          @PackageInfo = packageinfo
          @AutoRenewFlag = autorenewflag
        end

        def deserialize(params)
          @TeamId = params['TeamId']
          @ProductType = params['ProductType']
          @Name = params['Name']
          @AppId = params['AppId']
          @Uin = params['Uin']
          @Status = params['Status']
          @StopReason = params['StopReason']
          @ApiKeyMax = params['ApiKeyMax']
          @ApiKeyCount = params['ApiKeyCount']
          @PrepayResourceID = params['PrepayResourceID']
          @Creator = params['Creator']
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
          unless params['PackageInfo'].nil?
            @PackageInfo = TokenPlanPackageInfo.new
            @PackageInfo.deserialize(params['PackageInfo'])
          end
          @AutoRenewFlag = params['AutoRenewFlag']
        end
      end

      # 主额度包信息
      class TokenPlanPackageInfo < TencentCloud::Common::AbstractModel
        # @param TotalQuota: 总额度。根据套餐类型区分单位：credits（企业版专业套餐），tokens（企业版auto套餐）
        # @type TotalQuota: String
        # @param TotalUsed: 总已使用额度。根据套餐类型区分单位：credits（企业版专业套餐），tokens（企业版auto套餐）
        # @type TotalUsed: String
        # @param TotalCycles: 总周期数。
        # @type TotalCycles: Integer
        # @param CycleUnit: 周期单位。取值：month（月）
        # @type CycleUnit: String
        # @param StartTime: 套餐包生效时间。
        # @type StartTime: String
        # @param ExpireTime: 套餐包到期时间。
        # @type ExpireTime: String
        # @param ExclusiveAllocated: 独占池已分配额度。根据套餐类型区分单位：credits（企业版专业套餐），tokens（企业版auto套餐）
        # @type ExclusiveAllocated: String
        # @param ExclusiveUsed: 独占池已用额度。根据套餐类型区分单位：credits（企业版专业套餐），tokens（企业版auto套餐）
        # @type ExclusiveUsed: String
        # @param SharedPool: 共享池总额度。根据套餐类型区分单位：credits（企业版专业套餐），tokens（企业版auto套餐）
        # @type SharedPool: String
        # @param SharedUsed: 共享已用额度。根据套餐类型区分单位：credits（企业版专业套餐），tokens（企业版auto套餐）
        # @type SharedUsed: String
        # @param CycleQuota: 当期额度。根据套餐类型区分单位：credits（企业版专业套餐），tokens（企业版auto套餐）
        # @type CycleQuota: String
        # @param CurrentCycle: 当前周期。
        # @type CurrentCycle: Integer
        # @param RemainCycles: 剩余周期。
        # @type RemainCycles: Integer

        attr_accessor :TotalQuota, :TotalUsed, :TotalCycles, :CycleUnit, :StartTime, :ExpireTime, :ExclusiveAllocated, :ExclusiveUsed, :SharedPool, :SharedUsed, :CycleQuota, :CurrentCycle, :RemainCycles

        def initialize(totalquota=nil, totalused=nil, totalcycles=nil, cycleunit=nil, starttime=nil, expiretime=nil, exclusiveallocated=nil, exclusiveused=nil, sharedpool=nil, sharedused=nil, cyclequota=nil, currentcycle=nil, remaincycles=nil)
          @TotalQuota = totalquota
          @TotalUsed = totalused
          @TotalCycles = totalcycles
          @CycleUnit = cycleunit
          @StartTime = starttime
          @ExpireTime = expiretime
          @ExclusiveAllocated = exclusiveallocated
          @ExclusiveUsed = exclusiveused
          @SharedPool = sharedpool
          @SharedUsed = sharedused
          @CycleQuota = cyclequota
          @CurrentCycle = currentcycle
          @RemainCycles = remaincycles
        end

        def deserialize(params)
          @TotalQuota = params['TotalQuota']
          @TotalUsed = params['TotalUsed']
          @TotalCycles = params['TotalCycles']
          @CycleUnit = params['CycleUnit']
          @StartTime = params['StartTime']
          @ExpireTime = params['ExpireTime']
          @ExclusiveAllocated = params['ExclusiveAllocated']
          @ExclusiveUsed = params['ExclusiveUsed']
          @SharedPool = params['SharedPool']
          @SharedUsed = params['SharedUsed']
          @CycleQuota = params['CycleQuota']
          @CurrentCycle = params['CurrentCycle']
          @RemainCycles = params['RemainCycles']
        end
      end

      # 主包Token总结
      class TokenSummary < TencentCloud::Common::AbstractModel
        # @param CycleSeq: 套餐包当前计费周期序号
        # @type CycleSeq: Integer
        # @param CycleStartTime: 套餐包计费周期开始时间（RFC3339）
        # @type CycleStartTime: String
        # @param CycleEndTime: 套餐包当前计费周期结束时间（RFC3339）
        # @type CycleEndTime: String
        # @param BillingItems: 按计费项分组的 token 汇总列表
        # @type BillingItems: Array

        attr_accessor :CycleSeq, :CycleStartTime, :CycleEndTime, :BillingItems

        def initialize(cycleseq=nil, cyclestarttime=nil, cycleendtime=nil, billingitems=nil)
          @CycleSeq = cycleseq
          @CycleStartTime = cyclestarttime
          @CycleEndTime = cycleendtime
          @BillingItems = billingitems
        end

        def deserialize(params)
          @CycleSeq = params['CycleSeq']
          @CycleStartTime = params['CycleStartTime']
          @CycleEndTime = params['CycleEndTime']
          unless params['BillingItems'].nil?
            @BillingItems = []
            params['BillingItems'].each do |i|
              tokensummarybillingitem_tmp = TokenSummaryBillingItem.new
              tokensummarybillingitem_tmp.deserialize(i)
              @BillingItems << tokensummarybillingitem_tmp
            end
          end
        end
      end

      # Token 汇总计费项
      class TokenSummaryBillingItem < TencentCloud::Common::AbstractModel
        # @param BillingItem: 计费项。取值：input（输入 Token）、output（输出 Token）、cache（缓存 Token）、call_count（调用次数）。
        # @type BillingItem: String
        # @param TotalQty: 该计费项在周期内的原始用量汇总，单位：tokens。
        # @type TotalQty: Integer

        attr_accessor :BillingItem, :TotalQty

        def initialize(billingitem=nil, totalqty=nil)
          @BillingItem = billingitem
          @TotalQty = totalqty
        end

        def deserialize(params)
          @BillingItem = params['BillingItem']
          @TotalQty = params['TotalQty']
        end
      end

      # UpgradeTokenPlanTeamOrder请求参数结构体
      class UpgradeTokenPlanTeamOrderRequest < TencentCloud::Common::AbstractModel
        # @param TeamId: 套餐 ID。可通过 DescribeTokenPlanList 接口获取。
        # @type TeamId: String
        # @param NewCreditOrToken: 升配后的新规格额度。套餐类型为 enterprise 时表示积分额度，套餐类型为 enterprise-auto 时表示 Token 数。必须大于当前额度。
        # @type NewCreditOrToken: Integer

        attr_accessor :TeamId, :NewCreditOrToken

        def initialize(teamid=nil, newcreditortoken=nil)
          @TeamId = teamid
          @NewCreditOrToken = newcreditortoken
        end

        def deserialize(params)
          @TeamId = params['TeamId']
          @NewCreditOrToken = params['NewCreditOrToken']
        end
      end

      # UpgradeTokenPlanTeamOrder返回参数结构体
      class UpgradeTokenPlanTeamOrderResponse < TencentCloud::Common::AbstractModel
        # @param BigOrderId: 腾讯云订单 ID。用于关联一次升配操作下的所有子订单。
        # @type BigOrderId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BigOrderId, :RequestId

        def initialize(bigorderid=nil, requestid=nil)
          @BigOrderId = bigorderid
          @RequestId = requestid
        end

        def deserialize(params)
          @BigOrderId = params['BigOrderId']
          @RequestId = params['RequestId']
        end
      end

      # Token Plan 企业版套餐调用明细项（字段与 CLS 日志对齐）
      class UsageDetailItem < TencentCloud::Common::AbstractModel
        # @param Uin: <p>主账号 UIN。</p>
        # @type Uin: String
        # @param ModelName: <p>模型名称。</p>
        # @type ModelName: String
        # @param ApiKeyId: <p>APIKey ID。</p>
        # @type ApiKeyId: String
        # @param ApiKeyName: <p>APIKey 名称。</p>
        # @type ApiKeyName: String
        # @param RequestId: <p>请求 ID。</p>
        # @type RequestId: String
        # @param RequestTime: <p>请求时间（RFC3339 格式）。</p>
        # @type RequestTime: String
        # @param InputToken: <p>输入 token 数。</p>
        # @type InputToken: Integer
        # @param CacheToken: <p>缓存 token 数。</p>
        # @type CacheToken: Integer
        # @param OutputToken: <p>输出 token 数。</p>
        # @type OutputToken: Integer
        # @param TotalToken: <p>总 token 数。</p>
        # @type TotalToken: Integer
        # @param InputQuota: <p>未命中缓存输入消耗额度。单位说明如下：</p><ul><li>套餐类型为专业套餐（enterprise），单位取值为积分；</li><li>套餐类型轻享套餐（enterprise-auto），单位取值为 token。</li></ul>
        # @type InputQuota: String
        # @param CacheQuota: <p>缓存消耗额度。单位说明如下：</p><ul><li>套餐类型为专业套餐（enterprise），单位取值为积分；</li><li>套餐类型轻享套餐（enterprise-auto），单位取值为 token。</li></ul>
        # @type CacheQuota: String
        # @param OutputQuota: <p>输出消耗额度。单位说明如下：</p><ul><li>套餐类型为专业套餐（enterprise），单位取值为积分；</li><li>套餐类型轻享套餐（enterprise-auto），单位取值为 token。</li></ul>
        # @type OutputQuota: String
        # @param TotalQuota: <p>总消耗额度。单位说明如下：</p><ul><li>套餐类型为专业套餐（enterprise），单位取值为积分；</li><li>套餐类型轻享套餐（enterprise-auto），单位取值为 token。</li></ul>
        # @type TotalQuota: String
        # @param Protocol: <p>协议类型，如 /plan/v3/chat/completions</p>
        # @type Protocol: String
        # @param SessionId: <p>客户端会话标识（X-Session-ID 原值，≤256 字节）</p>
        # @type SessionId: String
        # @param CacheWrite5mQuota: <p>写缓存（5 分钟 TTL）积分</p>
        # @type CacheWrite5mQuota: String
        # @param CacheWrite1hQuota: <p>写缓存（1 小时 TTL）积分</p>
        # @type CacheWrite1hQuota: String
        # @param CacheWrite5mToken: <p>写缓存（5 分钟 TTL）token 数。</p>
        # @type CacheWrite5mToken: Integer
        # @param CacheWrite1hToken: <p>写缓存（1 小时 TTL）token 数。</p>
        # @type CacheWrite1hToken: Integer

        attr_accessor :Uin, :ModelName, :ApiKeyId, :ApiKeyName, :RequestId, :RequestTime, :InputToken, :CacheToken, :OutputToken, :TotalToken, :InputQuota, :CacheQuota, :OutputQuota, :TotalQuota, :Protocol, :SessionId, :CacheWrite5mQuota, :CacheWrite1hQuota, :CacheWrite5mToken, :CacheWrite1hToken

        def initialize(uin=nil, modelname=nil, apikeyid=nil, apikeyname=nil, requestid=nil, requesttime=nil, inputtoken=nil, cachetoken=nil, outputtoken=nil, totaltoken=nil, inputquota=nil, cachequota=nil, outputquota=nil, totalquota=nil, protocol=nil, sessionid=nil, cachewrite5mquota=nil, cachewrite1hquota=nil, cachewrite5mtoken=nil, cachewrite1htoken=nil)
          @Uin = uin
          @ModelName = modelname
          @ApiKeyId = apikeyid
          @ApiKeyName = apikeyname
          @RequestId = requestid
          @RequestTime = requesttime
          @InputToken = inputtoken
          @CacheToken = cachetoken
          @OutputToken = outputtoken
          @TotalToken = totaltoken
          @InputQuota = inputquota
          @CacheQuota = cachequota
          @OutputQuota = outputquota
          @TotalQuota = totalquota
          @Protocol = protocol
          @SessionId = sessionid
          @CacheWrite5mQuota = cachewrite5mquota
          @CacheWrite1hQuota = cachewrite1hquota
          @CacheWrite5mToken = cachewrite5mtoken
          @CacheWrite1hToken = cachewrite1htoken
        end

        def deserialize(params)
          @Uin = params['Uin']
          @ModelName = params['ModelName']
          @ApiKeyId = params['ApiKeyId']
          @ApiKeyName = params['ApiKeyName']
          @RequestId = params['RequestId']
          @RequestTime = params['RequestTime']
          @InputToken = params['InputToken']
          @CacheToken = params['CacheToken']
          @OutputToken = params['OutputToken']
          @TotalToken = params['TotalToken']
          @InputQuota = params['InputQuota']
          @CacheQuota = params['CacheQuota']
          @OutputQuota = params['OutputQuota']
          @TotalQuota = params['TotalQuota']
          @Protocol = params['Protocol']
          @SessionId = params['SessionId']
          @CacheWrite5mQuota = params['CacheWrite5mQuota']
          @CacheWrite1hQuota = params['CacheWrite1hQuota']
          @CacheWrite5mToken = params['CacheWrite5mToken']
          @CacheWrite1hToken = params['CacheWrite1hToken']
        end
      end

      # 排行列表中的单个对象用量项，含对象标识、时间周期内的统计值（Stats）和时间周期内的时序点列表（Series，仅 ShowAll=false 时返回）。
      class UsageRankItem < TencentCloud::Common::AbstractModel
        # @param Rank: 全局排名（从 1 起）。分页场景下仍为全量排序中的位次，非页内序号
        # @type Rank: Integer
        # @param Key: 对象标识。apikey 维度为 APIKey ID；endpoint 维度为接入点；model 维度为模型名。
        # @type Key: String
        # @param Name: 对象展示名。apikey 维度返回 APIKey 名称（已删除的 APIKey 仍保留原名）；
        # endpoint / model 维度等于 Key。
        # @type Name: String
        # @param Stats: 时间周期内的统计值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Stats: :class:`Tencentcloud::Tokenhub.v20260322.models.UsageStats`
        # @param Series: 时间周期内的时序点列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Series: :class:`Tencentcloud::Tokenhub.v20260322.models.UsageSeries`

        attr_accessor :Rank, :Key, :Name, :Stats, :Series

        def initialize(rank=nil, key=nil, name=nil, stats=nil, series=nil)
          @Rank = rank
          @Key = key
          @Name = name
          @Stats = stats
          @Series = series
        end

        def deserialize(params)
          @Rank = params['Rank']
          @Key = params['Key']
          @Name = params['Name']
          unless params['Stats'].nil?
            @Stats = UsageStats.new
            @Stats.deserialize(params['Stats'])
          end
          unless params['Series'].nil?
            @Series = UsageSeries.new
            @Series.deserialize(params['Series'])
          end
        end
      end

      # 用量时间周期内的时序点列表（按 metric key 索引）。为 JSON 数组的字符串形式,数组长度与响应 Timestamps 一致，无数据点处为 null。具体包含哪些 key 由响应 MetricKeys 决定。
      class UsageSeries < TencentCloud::Common::AbstractModel
        # @param TotalToken: <p>[tokens / apikey_usage 族]总 token 数用量时间周期内的 JSON 字符串形式，如 <code>&quot;[12,null,15]&quot;</code>。</p>
        # @type TotalToken: String
        # @param InputTotalToken: <p>[tokens / apikey_usage 族]输入 token 数用量时间周期内的 JSON 字符串形式，如 <code>&quot;[7,null,9]&quot;</code>。</p>
        # @type InputTotalToken: String
        # @param OutputTotalToken: <p>[tokens / apikey_usage 族]输出 token 数用量时间周期内的 JSON 字符串形式，如 <code>&quot;[5,null,6]&quot;</code>。</p>
        # @type OutputTotalToken: String
        # @param CacheTotalToken: <p>[tokens / apikey_usage 族]读缓存 token 数用量时间周期内的 JSON 字符串形式，如<code>&quot;[5,null,6]&quot;</code>。</p>
        # @type CacheTotalToken: String
        # @param SearchRequestCount: <p>[search 族] 搜索请求数用量时间周期内的 JSON 字符串形式，如<code>&quot;[5,null,6]&quot;</code>。</p>
        # @type SearchRequestCount: String
        # @param SearchCount: <p>[search 族] 搜索引擎调用次数用量时间周期内的 JSON 字符串形式，如<code>&quot;[5,null,6]&quot;</code>。</p>
        # @type SearchCount: String
        # @param RequestCount: <p>[apikey_usage 族] 请求次数在时间周期内的 JSON 字符串形式，如 <code>&quot;[12,null,15]&quot;</code>。</p>
        # @type RequestCount: String
        # @param RequestFailCount: <p>[apikey_usage 族] 请求失败次数在时间周期内的 JSON 字符串形式，如 &quot;[12,null,15]&quot;。</p>
        # @type RequestFailCount: String

        attr_accessor :TotalToken, :InputTotalToken, :OutputTotalToken, :CacheTotalToken, :SearchRequestCount, :SearchCount, :RequestCount, :RequestFailCount

        def initialize(totaltoken=nil, inputtotaltoken=nil, outputtotaltoken=nil, cachetotaltoken=nil, searchrequestcount=nil, searchcount=nil, requestcount=nil, requestfailcount=nil)
          @TotalToken = totaltoken
          @InputTotalToken = inputtotaltoken
          @OutputTotalToken = outputtotaltoken
          @CacheTotalToken = cachetotaltoken
          @SearchRequestCount = searchrequestcount
          @SearchCount = searchcount
          @RequestCount = requestcount
          @RequestFailCount = requestfailcount
        end

        def deserialize(params)
          @TotalToken = params['TotalToken']
          @InputTotalToken = params['InputTotalToken']
          @OutputTotalToken = params['OutputTotalToken']
          @CacheTotalToken = params['CacheTotalToken']
          @SearchRequestCount = params['SearchRequestCount']
          @SearchCount = params['SearchCount']
          @RequestCount = params['RequestCount']
          @RequestFailCount = params['RequestFailCount']
        end
      end

      # 时间周期内的统计聚合值，按 MetricKeys 实际返回取值，参见响应顶层 `MetricKeys` 字段。
      class UsageStats < TencentCloud::Common::AbstractModel
        # @param TotalToken: <p>[tokens / apikey_usage 族] 时间周期内的累计总 token 数。</p>
        # @type TotalToken: Integer
        # @param InputTotalToken: <p>[tokens / apikey_usage 族] 时间周期内的累计输入 token 数。</p>
        # @type InputTotalToken: Integer
        # @param OutputTotalToken: <p>[tokens / apikey_usage 族] 时间周期内的累计输出 token 数。</p>
        # @type OutputTotalToken: Integer
        # @param CacheTotalToken: <p>[tokens / apikey_usage 族] 时间周期内的累计读缓存 token 数（命中缓存部分）注意：CacheTotalToken 是 InputTotalToken 的子集（已包含在内）。</p>
        # @type CacheTotalToken: Integer
        # @param SearchRequestCount: <p>[search 族] 时间周期内的累计联网搜索请求数</p>
        # @type SearchRequestCount: Integer
        # @param SearchCount: <p>[search 族] 时间周期内的累计搜索引擎调用次数</p>
        # @type SearchCount: Integer
        # @param RequestCount: <p>[apikey_usage 族] 时间周期内的累计请求次数</p>
        # @type RequestCount: Integer
        # @param RequestFailCount: <p>[apikey_usage 族] 时间周期内的累计请求失败次数</p>
        # @type RequestFailCount: Integer

        attr_accessor :TotalToken, :InputTotalToken, :OutputTotalToken, :CacheTotalToken, :SearchRequestCount, :SearchCount, :RequestCount, :RequestFailCount

        def initialize(totaltoken=nil, inputtotaltoken=nil, outputtotaltoken=nil, cachetotaltoken=nil, searchrequestcount=nil, searchcount=nil, requestcount=nil, requestfailcount=nil)
          @TotalToken = totaltoken
          @InputTotalToken = inputtotaltoken
          @OutputTotalToken = outputtotaltoken
          @CacheTotalToken = cachetotaltoken
          @SearchRequestCount = searchrequestcount
          @SearchCount = searchcount
          @RequestCount = requestcount
          @RequestFailCount = requestfailcount
        end

        def deserialize(params)
          @TotalToken = params['TotalToken']
          @InputTotalToken = params['InputTotalToken']
          @OutputTotalToken = params['OutputTotalToken']
          @CacheTotalToken = params['CacheTotalToken']
          @SearchRequestCount = params['SearchRequestCount']
          @SearchCount = params['SearchCount']
          @RequestCount = params['RequestCount']
          @RequestFailCount = params['RequestFailCount']
        end
      end

    end
  end
end

