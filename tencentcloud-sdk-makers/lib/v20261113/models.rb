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
  module Makers
    module V20261113
      # Agent 时序图表
      class AgentMetricChart < TencentCloud::Common::AbstractModel
        # @param Key: <p>图表标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Title: <p>图表标题</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Title: String
        # @param Unit: <p>单位</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Unit: String
        # @param IsMultiLine: <p>是否多条曲线</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsMultiLine: Boolean
        # @param Series: <p>时序数据点列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Series: Array

        attr_accessor :Key, :Title, :Unit, :IsMultiLine, :Series

        def initialize(key=nil, title=nil, unit=nil, ismultiline=nil, series=nil)
          @Key = key
          @Title = title
          @Unit = unit
          @IsMultiLine = ismultiline
          @Series = series
        end

        def deserialize(params)
          @Key = params['Key']
          @Title = params['Title']
          @Unit = params['Unit']
          @IsMultiLine = params['IsMultiLine']
          unless params['Series'].nil?
            @Series = []
            params['Series'].each do |i|
              agentmetricpoint_tmp = AgentMetricPoint.new
              agentmetricpoint_tmp.deserialize(i)
              @Series << agentmetricpoint_tmp
            end
          end
        end
      end

      # Agent 图表数据点
      class AgentMetricPoint < TencentCloud::Common::AbstractModel
        # @param Name: <p>Unix 秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: Integer
        # @param Data: <p>指标值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Float
        # @param Type: <p>多曲线场景下的序列名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String

        attr_accessor :Name, :Data, :Type

        def initialize(name=nil, data=nil, type=nil)
          @Name = name
          @Data = data
          @Type = type
        end

        def deserialize(params)
          @Name = params['Name']
          @Data = params['Data']
          @Type = params['Type']
        end
      end

      # Agent 概览指标卡
      class AgentOverviewItem < TencentCloud::Common::AbstractModel
        # @param Key: <p>指标标识，如 agent_call、model_call、model_error_rate、model_avg_latency、token_total、avg_token_per_model</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Label: <p>指标展示名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Label: String
        # @param Value: <p>指标数值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: Float
        # @param Unit: <p>单位，如 %、s</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Unit: String
        # @param Yoy: <p>环比/同比变化百分比</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Yoy: Float
        # @param DeltaSemantic: <p>变化语义：higherIsBetter 或 lowerIsBetter</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeltaSemantic: String

        attr_accessor :Key, :Label, :Value, :Unit, :Yoy, :DeltaSemantic

        def initialize(key=nil, label=nil, value=nil, unit=nil, yoy=nil, deltasemantic=nil)
          @Key = key
          @Label = label
          @Value = value
          @Unit = unit
          @Yoy = yoy
          @DeltaSemantic = deltasemantic
        end

        def deserialize(params)
          @Key = params['Key']
          @Label = params['Label']
          @Value = params['Value']
          @Unit = params['Unit']
          @Yoy = params['Yoy']
          @DeltaSemantic = params['DeltaSemantic']
        end
      end

      # 站点下单个 Agent 项目的调用明细
      class AgentZoneProjectMetric < TencentCloud::Common::AbstractModel
        # @param ProjectId: <p>项目 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectId: String
        # @param ProjectName: <p>项目名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectName: String
        # @param AgentCall: <p>Agent 调用次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentCall: Integer
        # @param ModelCall: <p>模型调用次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelCall: Integer

        attr_accessor :ProjectId, :ProjectName, :AgentCall, :ModelCall

        def initialize(projectid=nil, projectname=nil, agentcall=nil, modelcall=nil)
          @ProjectId = projectid
          @ProjectName = projectname
          @AgentCall = agentcall
          @ModelCall = modelcall
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @ProjectName = params['ProjectName']
          @AgentCall = params['AgentCall']
          @ModelCall = params['ModelCall']
        end
      end

      # 分析查询过滤条件
      class AnalysisFilter < TencentCloud::Common::AbstractModel
        # @param Key: <p>过滤字段名，如 domain、host、functionName</p>
        # @type Key: String
        # @param Operator: <p>运算符：equals、notEquals、include、notInclude、startWith、notStartWith、endWith、notEndWith</p>
        # @type Operator: String
        # @param Value: <p>过滤值列表</p>
        # @type Value: Array

        attr_accessor :Key, :Operator, :Value

        def initialize(key=nil, operator=nil, value=nil)
          @Key = key
          @Operator = operator
          @Value = value
        end

        def deserialize(params)
          @Key = params['Key']
          @Operator = params['Operator']
          @Value = params['Value']
        end
      end

      # BindDatabase请求参数结构体
      class BindDatabaseRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>工作空间 ID，必须属于当前账号。</p><p>Makers 站点 ID。站点守卫用来确认站点属于当前账号</p>
        # @type ZoneId: String
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID，数据库必须处于 READY 状态。</p><p>库 ID。只有 READY 可以绑</p>
        # @type DatabaseId: String
        # @param ProjectId: <p>项目 ID。</p><p>项目 ID。与库须在同一站点</p>
        # @type ProjectId: String
        # @param Alias: <p>环境变量前缀，以字母开头，仅含字母、数字和下划线，最长 63 个字符；同一项目内唯一。 默认为 MY_PG。</p><p>环境变量前缀，默认 MY_PG。^[A-Za-z][A-Za-z0-9_]{0,62}$，同一项目内唯一</p>
        # @type Alias: String

        attr_accessor :ZoneId, :DatabaseId, :ProjectId, :Alias

        def initialize(zoneid=nil, databaseid=nil, projectid=nil, _alias=nil)
          @ZoneId = zoneid
          @DatabaseId = databaseid
          @ProjectId = projectid
          @Alias = _alias
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @DatabaseId = params['DatabaseId']
          @ProjectId = params['ProjectId']
          @Alias = params['Alias']
        end
      end

      # BindDatabase返回参数结构体
      class BindDatabaseResponse < TencentCloud::Common::AbstractModel
        # @param BindingId: <p>绑定记录 ID，以 pgbind- 开头。</p><p>绑定记录 ID，pgbind- 开头</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BindingId: String
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID。</p><p>库 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseId: String
        # @param ProjectId: <p>项目 ID。</p><p>项目 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectId: String
        # @param Alias: <p>绑定的环境变量前缀。</p><p>别名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Alias: String
        # @param CreatedOn: <p>创建时间。</p><p>创建时间，ISO 8601</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedOn: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BindingId, :DatabaseId, :ProjectId, :Alias, :CreatedOn, :RequestId

        def initialize(bindingid=nil, databaseid=nil, projectid=nil, _alias=nil, createdon=nil, requestid=nil)
          @BindingId = bindingid
          @DatabaseId = databaseid
          @ProjectId = projectid
          @Alias = _alias
          @CreatedOn = createdon
          @RequestId = requestid
        end

        def deserialize(params)
          @BindingId = params['BindingId']
          @DatabaseId = params['DatabaseId']
          @ProjectId = params['ProjectId']
          @Alias = params['Alias']
          @CreatedOn = params['CreatedOn']
          @RequestId = params['RequestId']
        end
      end

      # BindKVNamespaceToProject请求参数结构体
      class BindKVNamespaceToProjectRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>站点 ID，须显式指定，至少包含一个非空白字符</p>
        # @type ZoneId: String
        # @param NamespaceId: <p>该站点下的 KV 命名空间 ID，至少包含一个非空白字符</p>
        # @type NamespaceId: String
        # @param ProjectId: <p>同一站点下的项目 ID，至少包含一个非空白字符</p>
        # @type ProjectId: String
        # @param VarName: <p>绑定变量名，1–63 位字母、数字或下划线，不能以数字开头；精确名称 MAKERS_KV_CACHE 为缓存保留名（区分大小写）</p>
        # @type VarName: String

        attr_accessor :ZoneId, :NamespaceId, :ProjectId, :VarName

        def initialize(zoneid=nil, namespaceid=nil, projectid=nil, varname=nil)
          @ZoneId = zoneid
          @NamespaceId = namespaceid
          @ProjectId = projectid
          @VarName = varname
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @NamespaceId = params['NamespaceId']
          @ProjectId = params['ProjectId']
          @VarName = params['VarName']
        end
      end

      # BindKVNamespaceToProject返回参数结构体
      class BindKVNamespaceToProjectResponse < TencentCloud::Common::AbstractModel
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

      # Blob 存储容量快照点
      class BlobStoragePoint < TencentCloud::Common::AbstractModel
        # @param SnapshotTime: <p>快照时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SnapshotTime: String
        # @param TotalSizeBytes: <p>存储总大小（字节）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalSizeBytes: Integer
        # @param ObjectCount: <p>对象总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ObjectCount: Integer

        attr_accessor :SnapshotTime, :TotalSizeBytes, :ObjectCount

        def initialize(snapshottime=nil, totalsizebytes=nil, objectcount=nil)
          @SnapshotTime = snapshottime
          @TotalSizeBytes = totalsizebytes
          @ObjectCount = objectcount
        end

        def deserialize(params)
          @SnapshotTime = params['SnapshotTime']
          @TotalSizeBytes = params['TotalSizeBytes']
          @ObjectCount = params['ObjectCount']
        end
      end

      # Blob 请求与流量时序点
      class BlobTimeSeriesItem < TencentCloud::Common::AbstractModel
        # @param TimeBucket: <p>时间桶标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeBucket: String
        # @param SimpleOps: <p>简单操作（读）次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SimpleOps: Integer
        # @param ComplexOps: <p>复杂操作（写）次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ComplexOps: Integer
        # @param EgressBytes: <p>外网出流量（字节）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EgressBytes: Integer
        # @param IngressBytes: <p>入流量（字节）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IngressBytes: Integer

        attr_accessor :TimeBucket, :SimpleOps, :ComplexOps, :EgressBytes, :IngressBytes

        def initialize(timebucket=nil, simpleops=nil, complexops=nil, egressbytes=nil, ingressbytes=nil)
          @TimeBucket = timebucket
          @SimpleOps = simpleops
          @ComplexOps = complexops
          @EgressBytes = egressbytes
          @IngressBytes = ingressbytes
        end

        def deserialize(params)
          @TimeBucket = params['TimeBucket']
          @SimpleOps = params['SimpleOps']
          @ComplexOps = params['ComplexOps']
          @EgressBytes = params['EgressBytes']
          @IngressBytes = params['IngressBytes']
        end
      end

      # BlockProject请求参数结构体
      class BlockProjectRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param Status: <p>操作类型，目前支持 Ban表示封禁项目， Normal表示解封项目。</p><p>枚举值：</p><ul><li>Ban： 表示封禁项目</li><li>Normal： 表示解封项目</li></ul>
        # @type Status: String

        attr_accessor :ZoneId, :ProjectId, :Status

        def initialize(zoneid=nil, projectid=nil, status=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @Status = status
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          @Status = params['Status']
        end
      end

      # BlockProject返回参数结构体
      class BlockProjectResponse < TencentCloud::Common::AbstractModel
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

      # CancelDeployment请求参数结构体
      class CancelDeploymentRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param DeploymentId: <p>部署 ID。只能取消 Pending 或 Process 状态的部署</p>
        # @type DeploymentId: String

        attr_accessor :ZoneId, :ProjectId, :DeploymentId

        def initialize(zoneid=nil, projectid=nil, deploymentid=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @DeploymentId = deploymentid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          @DeploymentId = params['DeploymentId']
        end
      end

      # CancelDeployment返回参数结构体
      class CancelDeploymentResponse < TencentCloud::Common::AbstractModel
        # @param DeploymentId: <p>已取消的部署 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeploymentId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DeploymentId, :RequestId

        def initialize(deploymentid=nil, requestid=nil)
          @DeploymentId = deploymentid
          @RequestId = requestid
        end

        def deserialize(params)
          @DeploymentId = params['DeploymentId']
          @RequestId = params['RequestId']
        end
      end

      # 云函数与 Agent 错误率时序点
      class CloudFunctionErrorRatePoint < TencentCloud::Common::AbstractModel
        # @param Ts: <p>桶起点 UTC 毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Ts: Integer
        # @param ErrorCount: <p>错误请求数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorCount: Integer
        # @param TotalCount: <p>总请求数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param ErrorRate: <p>错误率（0~1）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorRate: Float

        attr_accessor :Ts, :ErrorCount, :TotalCount, :ErrorRate

        def initialize(ts=nil, errorcount=nil, totalcount=nil, errorrate=nil)
          @Ts = ts
          @ErrorCount = errorcount
          @TotalCount = totalcount
          @ErrorRate = errorrate
        end

        def deserialize(params)
          @Ts = params['Ts']
          @ErrorCount = params['ErrorCount']
          @TotalCount = params['TotalCount']
          @ErrorRate = params['ErrorRate']
        end
      end

      # 云函数与 Agent 最大值与均值时序点
      class CloudFunctionMaxAvgPoint < TencentCloud::Common::AbstractModel
        # @param Ts: <p>桶起点 UTC 毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Ts: Integer
        # @param Max: <p>区间峰值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Max: Float
        # @param Avg: <p>区间均值，无调用时为 null</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Avg: Float

        attr_accessor :Ts, :Max, :Avg

        def initialize(ts=nil, max=nil, avg=nil)
          @Ts = ts
          @Max = max
          @Avg = avg
        end

        def deserialize(params)
          @Ts = params['Ts']
          @Max = params['Max']
          @Avg = params['Avg']
        end
      end

      # 云函数与 Agent 资源使用量时序点
      class CloudFunctionMemDurationPoint < TencentCloud::Common::AbstractModel
        # @param Ts: <p>桶起点 UTC 毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Ts: Integer
        # @param Sum: <p>资源使用量（MB·ms）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Sum: Float
        # @param GbSeconds: <p>计费口径 GB·s</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GbSeconds: Float

        attr_accessor :Ts, :Sum, :GbSeconds

        def initialize(ts=nil, sum=nil, gbseconds=nil)
          @Ts = ts
          @Sum = sum
          @GbSeconds = gbseconds
        end

        def deserialize(params)
          @Ts = params['Ts']
          @Sum = params['Sum']
          @GbSeconds = params['GbSeconds']
        end
      end

      # 云函数与 Agent 时序指标响应体
      class CloudFunctionMetricsData < TencentCloud::Common::AbstractModel
        # @param Interval: <p>聚合粒度：5min、hour、day</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Interval: String
        # @param Site: <p>站点大区：mainland、intl</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Site: String
        # @param ProjectType: <p>项目类型回显：cloud_function 或 agent，未传为 null</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectType: String
        # @param Scope: <p>查询作用域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Scope: :class:`Tencentcloud::Makers.v20261113.models.CloudFunctionMetricsScope`
        # @param StartTime: <p>对齐后的查询起始 UTC 毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartTime: Integer
        # @param EndTime: <p>对齐后的查询结束 UTC 毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: Integer
        # @param Series: <p>各指标时序数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Series: :class:`Tencentcloud::Makers.v20261113.models.CloudFunctionMetricsSeries`

        attr_accessor :Interval, :Site, :ProjectType, :Scope, :StartTime, :EndTime, :Series

        def initialize(interval=nil, site=nil, projecttype=nil, scope=nil, starttime=nil, endtime=nil, series=nil)
          @Interval = interval
          @Site = site
          @ProjectType = projecttype
          @Scope = scope
          @StartTime = starttime
          @EndTime = endtime
          @Series = series
        end

        def deserialize(params)
          @Interval = params['Interval']
          @Site = params['Site']
          @ProjectType = params['ProjectType']
          unless params['Scope'].nil?
            @Scope = CloudFunctionMetricsScope.new
            @Scope.deserialize(params['Scope'])
          end
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          unless params['Series'].nil?
            @Series = CloudFunctionMetricsSeries.new
            @Series.deserialize(params['Series'])
          end
        end
      end

      # 云函数与 Agent 时序指标查询作用域
      class CloudFunctionMetricsScope < TencentCloud::Common::AbstractModel
        # @param AppId: <p>账号 AppId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: String
        # @param ZoneId: <p>站点 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectId: String

        attr_accessor :AppId, :ZoneId, :ProjectId

        def initialize(appid=nil, zoneid=nil, projectid=nil)
          @AppId = appid
          @ZoneId = zoneid
          @ProjectId = projectid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
        end
      end

      # 云函数与 Agent 各指标时序集合（按 Metrics 参数按需返回）
      class CloudFunctionMetricsSeries < TencentCloud::Common::AbstractModel
        # @param RequestCount: <p>调用次数时序</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RequestCount: Array
        # @param Duration: <p>执行时长（ms）时序</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Duration: Array
        # @param MemUsage: <p>内存占用时序</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MemUsage: Array
        # @param MemDuration: <p>资源使用量时序</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MemDuration: Array
        # @param StatusCode: <p>状态码分布时序</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StatusCode: Array
        # @param PathTop: <p>请求路径 Top 列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PathTop: Array
        # @param ErrorRate: <p>错误率时序</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorRate: Array

        attr_accessor :RequestCount, :Duration, :MemUsage, :MemDuration, :StatusCode, :PathTop, :ErrorRate

        def initialize(requestcount=nil, duration=nil, memusage=nil, memduration=nil, statuscode=nil, pathtop=nil, errorrate=nil)
          @RequestCount = requestcount
          @Duration = duration
          @MemUsage = memusage
          @MemDuration = memduration
          @StatusCode = statuscode
          @PathTop = pathtop
          @ErrorRate = errorrate
        end

        def deserialize(params)
          unless params['RequestCount'].nil?
            @RequestCount = []
            params['RequestCount'].each do |i|
              cloudfunctionrequestcountpoint_tmp = CloudFunctionRequestCountPoint.new
              cloudfunctionrequestcountpoint_tmp.deserialize(i)
              @RequestCount << cloudfunctionrequestcountpoint_tmp
            end
          end
          unless params['Duration'].nil?
            @Duration = []
            params['Duration'].each do |i|
              cloudfunctionmaxavgpoint_tmp = CloudFunctionMaxAvgPoint.new
              cloudfunctionmaxavgpoint_tmp.deserialize(i)
              @Duration << cloudfunctionmaxavgpoint_tmp
            end
          end
          unless params['MemUsage'].nil?
            @MemUsage = []
            params['MemUsage'].each do |i|
              cloudfunctionmaxavgpoint_tmp = CloudFunctionMaxAvgPoint.new
              cloudfunctionmaxavgpoint_tmp.deserialize(i)
              @MemUsage << cloudfunctionmaxavgpoint_tmp
            end
          end
          unless params['MemDuration'].nil?
            @MemDuration = []
            params['MemDuration'].each do |i|
              cloudfunctionmemdurationpoint_tmp = CloudFunctionMemDurationPoint.new
              cloudfunctionmemdurationpoint_tmp.deserialize(i)
              @MemDuration << cloudfunctionmemdurationpoint_tmp
            end
          end
          unless params['StatusCode'].nil?
            @StatusCode = []
            params['StatusCode'].each do |i|
              cloudfunctionstatuscodepoint_tmp = CloudFunctionStatusCodePoint.new
              cloudfunctionstatuscodepoint_tmp.deserialize(i)
              @StatusCode << cloudfunctionstatuscodepoint_tmp
            end
          end
          unless params['PathTop'].nil?
            @PathTop = []
            params['PathTop'].each do |i|
              cloudfunctionpathtopitem_tmp = CloudFunctionPathTopItem.new
              cloudfunctionpathtopitem_tmp.deserialize(i)
              @PathTop << cloudfunctionpathtopitem_tmp
            end
          end
          unless params['ErrorRate'].nil?
            @ErrorRate = []
            params['ErrorRate'].each do |i|
              cloudfunctionerrorratepoint_tmp = CloudFunctionErrorRatePoint.new
              cloudfunctionerrorratepoint_tmp.deserialize(i)
              @ErrorRate << cloudfunctionerrorratepoint_tmp
            end
          end
        end
      end

      # 云函数与 Agent 请求路径 Top 项
      class CloudFunctionPathTopItem < TencentCloud::Common::AbstractModel
        # @param Path: <p>请求路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Path: String
        # @param Calls: <p>调用次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Calls: Integer

        attr_accessor :Path, :Calls

        def initialize(path=nil, calls=nil)
          @Path = path
          @Calls = calls
        end

        def deserialize(params)
          @Path = params['Path']
          @Calls = params['Calls']
        end
      end

      # 按项目聚合云函数与 Agent 请求数响应体
      class CloudFunctionProjectRequestCountData < TencentCloud::Common::AbstractModel
        # @param Site: <p>站点大区：mainland、intl</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Site: String
        # @param Scope: <p>查询作用域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Scope: :class:`Tencentcloud::Makers.v20261113.models.CloudFunctionProjectRequestCountScope`
        # @param StartTime: <p>对齐后的查询起始 UTC 毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartTime: Integer
        # @param EndTime: <p>对齐后的查询结束 UTC 毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: Integer
        # @param Items: <p>按请求数倒序的项目列表，最多 1000 条</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array

        attr_accessor :Site, :Scope, :StartTime, :EndTime, :Items

        def initialize(site=nil, scope=nil, starttime=nil, endtime=nil, items=nil)
          @Site = site
          @Scope = scope
          @StartTime = starttime
          @EndTime = endtime
          @Items = items
        end

        def deserialize(params)
          @Site = params['Site']
          unless params['Scope'].nil?
            @Scope = CloudFunctionProjectRequestCountScope.new
            @Scope.deserialize(params['Scope'])
          end
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              cloudfunctionprojectrequestcountitem_tmp = CloudFunctionProjectRequestCountItem.new
              cloudfunctionprojectrequestcountitem_tmp.deserialize(i)
              @Items << cloudfunctionprojectrequestcountitem_tmp
            end
          end
        end
      end

      # 单个项目的云函数与 Agent 请求数汇总
      class CloudFunctionProjectRequestCountItem < TencentCloud::Common::AbstractModel
        # @param ProjectId: <p>项目 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectId: String
        # @param RequestCount: <p>时间范围内总请求数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RequestCount: Integer

        attr_accessor :ProjectId, :RequestCount

        def initialize(projectid=nil, requestcount=nil)
          @ProjectId = projectid
          @RequestCount = requestcount
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @RequestCount = params['RequestCount']
        end
      end

      # 按项目聚合云函数与 Agent 请求数查询作用域
      class CloudFunctionProjectRequestCountScope < TencentCloud::Common::AbstractModel
        # @param AppId: <p>账号 AppId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: String
        # @param ZoneId: <p>站点 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ZoneId: String
        # @param ProjectType: <p>项目类型：cloud_function 或 agent</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectType: String

        attr_accessor :AppId, :ZoneId, :ProjectType

        def initialize(appid=nil, zoneid=nil, projecttype=nil)
          @AppId = appid
          @ZoneId = zoneid
          @ProjectType = projecttype
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ZoneId = params['ZoneId']
          @ProjectType = params['ProjectType']
        end
      end

      # 云函数与 Agent 请求数时序点
      class CloudFunctionRequestCountPoint < TencentCloud::Common::AbstractModel
        # @param Ts: <p>桶起点 UTC 毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Ts: Integer
        # @param Value: <p>调用次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: Integer

        attr_accessor :Ts, :Value

        def initialize(ts=nil, value=nil)
          @Ts = ts
          @Value = value
        end

        def deserialize(params)
          @Ts = params['Ts']
          @Value = params['Value']
        end
      end

      # 云函数与 Agent 应用层状态码分布时序点
      class CloudFunctionStatusCodePoint < TencentCloud::Common::AbstractModel
        # @param Ts: <p>桶起点 UTC 毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Ts: Integer
        # @param Code2xx: <p>2xx 次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Code2xx: Integer
        # @param Code3xx: <p>3xx 次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Code3xx: Integer
        # @param Code4xx: <p>4xx 次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Code4xx: Integer
        # @param Code5xx: <p>5xx 次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Code5xx: Integer

        attr_accessor :Ts, :Code2xx, :Code3xx, :Code4xx, :Code5xx

        def initialize(ts=nil, code2xx=nil, code3xx=nil, code4xx=nil, code5xx=nil)
          @Ts = ts
          @Code2xx = code2xx
          @Code3xx = code3xx
          @Code4xx = code4xx
          @Code5xx = code5xx
        end

        def deserialize(params)
          @Ts = params['Ts']
          @Code2xx = params['Code2xx']
          @Code3xx = params['Code3xx']
          @Code4xx = params['Code4xx']
          @Code5xx = params['Code5xx']
        end
      end

      # COS 临时密钥
      class CosCredentials < TencentCloud::Common::AbstractModel
        # @param TmpSecretId: <p>临时 SecretId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TmpSecretId: String
        # @param TmpSecretKey: <p>临时 SecretKey</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TmpSecretKey: String
        # @param Token: <p>临时 Token</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Token: String

        attr_accessor :TmpSecretId, :TmpSecretKey, :Token

        def initialize(tmpsecretid=nil, tmpsecretkey=nil, token=nil)
          @TmpSecretId = tmpsecretid
          @TmpSecretKey = tmpsecretkey
          @Token = token
        end

        def deserialize(params)
          @TmpSecretId = params['TmpSecretId']
          @TmpSecretKey = params['TmpSecretKey']
          @Token = params['Token']
        end
      end

      # CreateDatabase请求参数结构体
      class CreateDatabaseRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>工作空间 ID，必须属于当前账号。</p><p>Makers 站点 ID。站点守卫用来确认站点属于当前账号</p>
        # @type ZoneId: String
        # @param Name: <p>库名 1–31 字符，小写字母开头，仅含小写字母、数字或下划线，不允许保留字。</p><p>数据库名称。最长 31，^[a-z][a-z0-9_]{0,30}$，且不能是保留字</p>
        # @type Name: String
        # @param DatabaseRegion: <p>数据库地域：ap-guangzhou 或 ap-singapore。不能用公共参数 Region 替代。</p><p>库所在地域。ap-guangzhou、ap-singapore</p>
        # @type DatabaseRegion: String
        # @param ProjectId: <p>要绑定的项目 ID。省略则不绑定。</p><p>项目 ID。缺省不绑定；传入则库 READY 后绑定，别名缺省为 Name</p>
        # @type ProjectId: String
        # @param Alias: <p>绑定别名，只在指定 ProjectId 时生效；默认为 Name，同一项目内唯一。</p><p>只在同时传入 ProjectId 时生效。缺省为 Name。^[A-Za-z][A-Za-z0-9_]{0,62}$，同一项目内唯一</p>
        # @type Alias: String
        # @param DisplayName: <p>展示名，最长 128，默认等于 Name。</p><p>展示名。最长 128，默认等于 Name</p>
        # @type DisplayName: String

        attr_accessor :ZoneId, :Name, :DatabaseRegion, :ProjectId, :Alias, :DisplayName

        def initialize(zoneid=nil, name=nil, databaseregion=nil, projectid=nil, _alias=nil, displayname=nil)
          @ZoneId = zoneid
          @Name = name
          @DatabaseRegion = databaseregion
          @ProjectId = projectid
          @Alias = _alias
          @DisplayName = displayname
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @Name = params['Name']
          @DatabaseRegion = params['DatabaseRegion']
          @ProjectId = params['ProjectId']
          @Alias = params['Alias']
          @DisplayName = params['DisplayName']
        end
      end

      # CreateDatabase返回参数结构体
      class CreateDatabaseResponse < TencentCloud::Common::AbstractModel
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID。</p><p>平台托管 PostgreSQL 的库 ID，makers- 加 8 位小写字母或数字</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseId: String
        # @param Name: <p>数据库名称。</p><p>数据库名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param DisplayName: <p>数据库展示名称。</p><p>展示名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DisplayName: String
        # @param Plan: <p>生效套餐，配额按此套餐计算。</p><p>按站点推导的套餐。plan-free、plan-makers-pro、plan-makers-business。库数上限按这个套餐算</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Plan: String
        # @param Region: <p>数据库所在地域，不是公共请求接入地域。</p><p>库所在地域。ap-guangzhou、ap-singapore。这是库地域，不是公共参数 Region</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String
        # @param ZoneId: <p>数据库归属工作空间。</p><p>库归属站点</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ZoneId: String
        # @param Status: <p>库状态：CREATING、READY、MIGRATING、DELETING、DELETED 或 FAILED。</p><p>库状态。CREATING、READY、MIGRATING、DELETING、DELETED、FAILED</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param FailureCode: <p>建库失败码，例如 ProvisionFailed；成功时为 null。</p><p>失败码。成功时为空</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailureCode: String
        # @param StorageOverLimit: <p>是否因存储超限被设为只读；读取失败时为 false。</p><p>存储达到配额、库已被设为只读时为 true。查询失败按 false</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageOverLimit: Boolean
        # @param DataApiHost: <p>Data API 主机名；不可用时不返回。</p><p>Data API 主机名。未知地域时不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataApiHost: String
        # @param DataApiUrl: <p>Data API 地址；不可用时不返回。</p><p>Data API 地址，https://{DataApiHost}/rest/v1。未知地域时不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataApiUrl: String
        # @param PublishableKey: <p>Data API 可公开密钥，以 pk_ 开头；没有时不返回。</p><p>Data API 可公开密钥，pk_ 开头。台账里没有时不返回。sk_ 只在 RevealDatabaseCredential 下发</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublishableKey: String
        # @param CreatedOn: <p>创建时间。</p><p>创建时间，ISO 8601</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedOn: String
        # @param ModifiedOn: <p>最后修改时间。</p><p>最后修改时间，ISO 8601</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifiedOn: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DatabaseId, :Name, :DisplayName, :Plan, :Region, :ZoneId, :Status, :FailureCode, :StorageOverLimit, :DataApiHost, :DataApiUrl, :PublishableKey, :CreatedOn, :ModifiedOn, :RequestId

        def initialize(databaseid=nil, name=nil, displayname=nil, plan=nil, region=nil, zoneid=nil, status=nil, failurecode=nil, storageoverlimit=nil, dataapihost=nil, dataapiurl=nil, publishablekey=nil, createdon=nil, modifiedon=nil, requestid=nil)
          @DatabaseId = databaseid
          @Name = name
          @DisplayName = displayname
          @Plan = plan
          @Region = region
          @ZoneId = zoneid
          @Status = status
          @FailureCode = failurecode
          @StorageOverLimit = storageoverlimit
          @DataApiHost = dataapihost
          @DataApiUrl = dataapiurl
          @PublishableKey = publishablekey
          @CreatedOn = createdon
          @ModifiedOn = modifiedon
          @RequestId = requestid
        end

        def deserialize(params)
          @DatabaseId = params['DatabaseId']
          @Name = params['Name']
          @DisplayName = params['DisplayName']
          @Plan = params['Plan']
          @Region = params['Region']
          @ZoneId = params['ZoneId']
          @Status = params['Status']
          @FailureCode = params['FailureCode']
          @StorageOverLimit = params['StorageOverLimit']
          @DataApiHost = params['DataApiHost']
          @DataApiUrl = params['DataApiUrl']
          @PublishableKey = params['PublishableKey']
          @CreatedOn = params['CreatedOn']
          @ModifiedOn = params['ModifiedOn']
          @RequestId = params['RequestId']
        end
      end

      # CreateDeployment请求参数结构体
      class CreateDeploymentRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param ViaMeta: <p>触发来源。Github、ReDeploy、Api、Webhook、Upload、Coding、Gitee、Gitlab</p>
        # @type ViaMeta: String
        # @param Env: <p>环境 slug。Production、Preview 或自定义环境</p>
        # @type Env: String
        # @param Provider: <p>代码来源。上传制品传 Upload</p>
        # @type Provider: String
        # @param DistType: <p>制品类型。Zip 或 Folder</p>
        # @type DistType: String
        # @param TempBucketPath: <p>已上传制品在临时桶中的对象路径</p>
        # @type TempBucketPath: String
        # @param RepoBranch: <p>构建分支</p>
        # @type RepoBranch: String
        # @param RepoCommitHash: <p>提交哈希</p>
        # @type RepoCommitHash: String
        # @param RepoCommitMsg: <p>提交说明</p>
        # @type RepoCommitMsg: String
        # @param BuildFrom: <p>构建来源</p>
        # @type BuildFrom: String
        # @param TemplateId: <p>模板 ID</p>
        # @type TemplateId: String
        # @param CiSpec: <p>构建规格。当前服务端仍从 edgeone.json 读取，此字段先保留</p>
        # @type CiSpec: String

        attr_accessor :ZoneId, :ProjectId, :ViaMeta, :Env, :Provider, :DistType, :TempBucketPath, :RepoBranch, :RepoCommitHash, :RepoCommitMsg, :BuildFrom, :TemplateId, :CiSpec

        def initialize(zoneid=nil, projectid=nil, viameta=nil, env=nil, provider=nil, disttype=nil, tempbucketpath=nil, repobranch=nil, repocommithash=nil, repocommitmsg=nil, buildfrom=nil, templateid=nil, cispec=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @ViaMeta = viameta
          @Env = env
          @Provider = provider
          @DistType = disttype
          @TempBucketPath = tempbucketpath
          @RepoBranch = repobranch
          @RepoCommitHash = repocommithash
          @RepoCommitMsg = repocommitmsg
          @BuildFrom = buildfrom
          @TemplateId = templateid
          @CiSpec = cispec
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          @ViaMeta = params['ViaMeta']
          @Env = params['Env']
          @Provider = params['Provider']
          @DistType = params['DistType']
          @TempBucketPath = params['TempBucketPath']
          @RepoBranch = params['RepoBranch']
          @RepoCommitHash = params['RepoCommitHash']
          @RepoCommitMsg = params['RepoCommitMsg']
          @BuildFrom = params['BuildFrom']
          @TemplateId = params['TemplateId']
          @CiSpec = params['CiSpec']
        end
      end

      # CreateDeployment返回参数结构体
      class CreateDeploymentResponse < TencentCloud::Common::AbstractModel
        # @param DeploymentId: <p>部署 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeploymentId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DeploymentId, :RequestId

        def initialize(deploymentid=nil, requestid=nil)
          @DeploymentId = deploymentid
          @RequestId = requestid
        end

        def deserialize(params)
          @DeploymentId = params['DeploymentId']
          @RequestId = params['RequestId']
        end
      end

      # CreateEnvironment请求参数结构体
      class CreateEnvironmentRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param Name: <p>环境名称，2~32 个字符</p>
        # @type Name: String
        # @param Slug: <p>环境标识，2~32 个字符，仅支持字母、数字和中划线，且必须以字母或数字开头和结尾；项目内唯一（不区分大小写）。不传时由 Name 自动生成</p>
        # @type Slug: String
        # @param Branches: <p>关联的 Git 分支规则列表，支持 glob 通配符，单条最长 255 个字符；不能与项目内其他环境的分支规则重叠。不传默认为空</p>
        # @type Branches: Array
        # @param AutoDeploy: <p>推送关联分支时是否自动部署，默认 false</p>
        # @type AutoDeploy: Boolean
        # @param EnvVars: <p>环境专属环境变量，创建后作用域固定为当前环境</p>
        # @type EnvVars: Array

        attr_accessor :ZoneId, :ProjectId, :Name, :Slug, :Branches, :AutoDeploy, :EnvVars

        def initialize(zoneid=nil, projectid=nil, name=nil, slug=nil, branches=nil, autodeploy=nil, envvars=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @Name = name
          @Slug = slug
          @Branches = branches
          @AutoDeploy = autodeploy
          @EnvVars = envvars
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          @Name = params['Name']
          @Slug = params['Slug']
          @Branches = params['Branches']
          @AutoDeploy = params['AutoDeploy']
          unless params['EnvVars'].nil?
            @EnvVars = []
            params['EnvVars'].each do |i|
              environmentvariableinput_tmp = EnvironmentVariableInput.new
              environmentvariableinput_tmp.deserialize(i)
              @EnvVars << environmentvariableinput_tmp
            end
          end
        end
      end

      # CreateEnvironment返回参数结构体
      class CreateEnvironmentResponse < TencentCloud::Common::AbstractModel
        # @param Slug: <p>创建成功的环境标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Slug: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Slug, :RequestId

        def initialize(slug=nil, requestid=nil)
          @Slug = slug
          @RequestId = requestid
        end

        def deserialize(params)
          @Slug = params['Slug']
          @RequestId = params['RequestId']
        end
      end

      # CreateEventSubscriptions请求参数结构体
      class CreateEventSubscriptionsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param EventTypes: <p>订阅的事件类型列表，至少 1 个。取值：deployment.created（部署创建）、deployment.building（部署构建中）、deployment.succeeded（部署成功）、deployment.failed（部署失败）、deployment.promoted（部署发布）、project.created（项目创建）、project.deleted（项目删除）、project.updated（项目更新）、domain.added（域名添加）、domain.verified（域名验证通过）、domain.ssl.issued（域名证书签发）</p>
        # @type EventTypes: Array
        # @param NotificationType: <p>通知方式。取值：webhook（Webhook 推送）、internal（站内信）</p>
        # @type NotificationType: String
        # @param ProjectIds: <p>订阅的项目 ID 列表，单个 ID 长度 6~64。不传表示订阅站点下全部项目（含后续新建项目）</p>
        # @type ProjectIds: Array
        # @param TargetUrl: <p>Webhook 推送地址，必须以 http:// 或 https:// 开头，最长 500 个字符。NotificationType 为 webhook 时必填</p>
        # @type TargetUrl: String
        # @param WebhookToken: <p>Webhook 鉴权 Token，长度 8~128，推送时携带供接收方校验来源。不传时自动生成并在出参中返回</p>
        # @type WebhookToken: String
        # @param IsActive: <p>是否启用订阅，默认 true</p>
        # @type IsActive: Boolean

        attr_accessor :ZoneId, :EventTypes, :NotificationType, :ProjectIds, :TargetUrl, :WebhookToken, :IsActive

        def initialize(zoneid=nil, eventtypes=nil, notificationtype=nil, projectids=nil, targeturl=nil, webhooktoken=nil, isactive=nil)
          @ZoneId = zoneid
          @EventTypes = eventtypes
          @NotificationType = notificationtype
          @ProjectIds = projectids
          @TargetUrl = targeturl
          @WebhookToken = webhooktoken
          @IsActive = isactive
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @EventTypes = params['EventTypes']
          @NotificationType = params['NotificationType']
          @ProjectIds = params['ProjectIds']
          @TargetUrl = params['TargetUrl']
          @WebhookToken = params['WebhookToken']
          @IsActive = params['IsActive']
        end
      end

      # CreateEventSubscriptions返回参数结构体
      class CreateEventSubscriptionsResponse < TencentCloud::Common::AbstractModel
        # @param SubscriptionId: <p>订阅 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubscriptionId: String
        # @param WebhookToken: <p>Webhook 鉴权 Token。请妥善保存，查询接口不会再返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WebhookToken: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SubscriptionId, :WebhookToken, :RequestId

        def initialize(subscriptionid=nil, webhooktoken=nil, requestid=nil)
          @SubscriptionId = subscriptionid
          @WebhookToken = webhooktoken
          @RequestId = requestid
        end

        def deserialize(params)
          @SubscriptionId = params['SubscriptionId']
          @WebhookToken = params['WebhookToken']
          @RequestId = params['RequestId']
        end
      end

      # CreateKVNamespace请求参数结构体
      class CreateKVNamespaceRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>站点 ID，须显式指定，至少包含一个非空白字符</p>
        # @type ZoneId: String
        # @param Name: <p>命名空间名称，1–50 位 ASCII 字母、数字、下划线或短横线；短横线不能位于首尾，也不能连续</p>
        # @type Name: String

        attr_accessor :ZoneId, :Name

        def initialize(zoneid=nil, name=nil)
          @ZoneId = zoneid
          @Name = name
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @Name = params['Name']
        end
      end

      # CreateKVNamespace返回参数结构体
      class CreateKVNamespaceResponse < TencentCloud::Common::AbstractModel
        # @param NamespaceId: <p>新创建命名空间的 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NamespaceId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NamespaceId, :RequestId

        def initialize(namespaceid=nil, requestid=nil)
          @NamespaceId = namespaceid
          @RequestId = requestid
        end

        def deserialize(params)
          @NamespaceId = params['NamespaceId']
          @RequestId = params['RequestId']
        end
      end

      # CreateProject请求参数结构体
      class CreateProjectRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param Name: <p>项目名称</p>
        # @type Name: String
        # @param Channel: <p>创建来源。Template、Custom、CLI、Guest</p>
        # @type Channel: String
        # @param Provider: <p>代码来源。Upload、Github、Gitee、Gitlab、Coding</p>
        # @type Provider: String
        # @param Source: <p>接入方标识</p>
        # @type Source: String
        # @param Area: <p>加速区域。mainland、overseas、global</p>
        # @type Area: String
        # @param NodeJsVersion: <p>Node.js 版本。14.21.3、16.20.2、18.20.4、20.18.0、22.11.0、22.17.1、22.21.1、24.5.0、24.11.0、24.18.0</p>
        # @type NodeJsVersion: String
        # @param RootDir: <p>项目根目录</p>
        # @type RootDir: String
        # @param OutputDir: <p>构建产物目录</p>
        # @type OutputDir: String
        # @param BuildCmd: <p>构建命令</p>
        # @type BuildCmd: String
        # @param InstallCmd: <p>安装命令</p>
        # @type InstallCmd: String
        # @param Framework: <p>框架</p>
        # @type Framework: String
        # @param TemplateId: <p>模板 ID</p>
        # @type TemplateId: String
        # @param RepoUrl: <p>仓库地址</p>
        # @type RepoUrl: String
        # @param RepoOwner: <p>仓库所有者</p>
        # @type RepoOwner: String
        # @param RepoName: <p>仓库名称</p>
        # @type RepoName: String
        # @param RepoBranch: <p>生产分支</p>
        # @type RepoBranch: String
        # @param EnvVars: <p>初始环境变量</p>
        # @type EnvVars: Array
        # @param Namespace: <p>Coding 命名空间。Provider 为 Coding 时使用</p>
        # @type Namespace: String
        # @param CodingProjectId: <p>Coding 项目 ID。Provider 为 Coding 时使用</p>
        # @type CodingProjectId: Integer
        # @param BuildMachine: <p>构建规格</p><p>枚举值：</p><ul><li>standard： 4C6G，默认档，所有套餐可用</li><li>enhanced： 8C14G，专业版及以上可用；低配套餐声明时按 standard 处理并提示升级</li></ul>
        # @type BuildMachine: String

        attr_accessor :ZoneId, :Name, :Channel, :Provider, :Source, :Area, :NodeJsVersion, :RootDir, :OutputDir, :BuildCmd, :InstallCmd, :Framework, :TemplateId, :RepoUrl, :RepoOwner, :RepoName, :RepoBranch, :EnvVars, :Namespace, :CodingProjectId, :BuildMachine

        def initialize(zoneid=nil, name=nil, channel=nil, provider=nil, source=nil, area=nil, nodejsversion=nil, rootdir=nil, outputdir=nil, buildcmd=nil, installcmd=nil, framework=nil, templateid=nil, repourl=nil, repoowner=nil, reponame=nil, repobranch=nil, envvars=nil, namespace=nil, codingprojectid=nil, buildmachine=nil)
          @ZoneId = zoneid
          @Name = name
          @Channel = channel
          @Provider = provider
          @Source = source
          @Area = area
          @NodeJsVersion = nodejsversion
          @RootDir = rootdir
          @OutputDir = outputdir
          @BuildCmd = buildcmd
          @InstallCmd = installcmd
          @Framework = framework
          @TemplateId = templateid
          @RepoUrl = repourl
          @RepoOwner = repoowner
          @RepoName = reponame
          @RepoBranch = repobranch
          @EnvVars = envvars
          @Namespace = namespace
          @CodingProjectId = codingprojectid
          @BuildMachine = buildmachine
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @Name = params['Name']
          @Channel = params['Channel']
          @Provider = params['Provider']
          @Source = params['Source']
          @Area = params['Area']
          @NodeJsVersion = params['NodeJsVersion']
          @RootDir = params['RootDir']
          @OutputDir = params['OutputDir']
          @BuildCmd = params['BuildCmd']
          @InstallCmd = params['InstallCmd']
          @Framework = params['Framework']
          @TemplateId = params['TemplateId']
          @RepoUrl = params['RepoUrl']
          @RepoOwner = params['RepoOwner']
          @RepoName = params['RepoName']
          @RepoBranch = params['RepoBranch']
          unless params['EnvVars'].nil?
            @EnvVars = []
            params['EnvVars'].each do |i|
              envvar_tmp = EnvVar.new
              envvar_tmp.deserialize(i)
              @EnvVars << envvar_tmp
            end
          end
          @Namespace = params['Namespace']
          @CodingProjectId = params['CodingProjectId']
          @BuildMachine = params['BuildMachine']
        end
      end

      # CreateProject返回参数结构体
      class CreateProjectResponse < TencentCloud::Common::AbstractModel
        # @param ProjectId: <p>项目 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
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

      # CreateTenantToken请求参数结构体
      class CreateTenantTokenRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param Name: <p>Token 名称，1 到 128 个字符</p>
        # @type Name: String
        # @param TenantId: <p>租户 ID，最长 64 个字符。子 Token 只能访问用同一 TenantId 创建的项目</p>
        # @type TenantId: String
        # @param Expired: <p>有效期，从签发时起算</p><p>取值范围：[10, 315360000]</p><p>单位：秒</p>
        # @type Expired: Integer

        attr_accessor :ZoneId, :Name, :TenantId, :Expired

        def initialize(zoneid=nil, name=nil, tenantid=nil, expired=nil)
          @ZoneId = zoneid
          @Name = name
          @TenantId = tenantid
          @Expired = expired
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @Name = params['Name']
          @TenantId = params['TenantId']
          @Expired = params['Expired']
        end
      end

      # CreateTenantToken返回参数结构体
      class CreateTenantTokenResponse < TencentCloud::Common::AbstractModel
        # @param TokenData: <p>签发的子 Token</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TokenData: :class:`Tencentcloud::Makers.v20261113.models.TenantTokenData`
        # @param AppId: <p>账号 AppId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: Integer
        # @param Uin: <p>主账号 Uin</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Uin: String
        # @param SubAccountUin: <p>调用方子账号 Uin</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubAccountUin: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TokenData, :AppId, :Uin, :SubAccountUin, :RequestId

        def initialize(tokendata=nil, appid=nil, uin=nil, subaccountuin=nil, requestid=nil)
          @TokenData = tokendata
          @AppId = appid
          @Uin = uin
          @SubAccountUin = subaccountuin
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TokenData'].nil?
            @TokenData = TenantTokenData.new
            @TokenData.deserialize(params['TokenData'])
          end
          @AppId = params['AppId']
          @Uin = params['Uin']
          @SubAccountUin = params['SubAccountUin']
          @RequestId = params['RequestId']
        end
      end

      # CreateZoneCustomDomain请求参数结构体
      class CreateZoneCustomDomainRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param Domain: <p>自定义域名</p>
        # @type Domain: String
        # @param Env: <p>环境 slug。不传时由后端决定</p>
        # @type Env: String

        attr_accessor :ZoneId, :ProjectId, :Domain, :Env

        def initialize(zoneid=nil, projectid=nil, domain=nil, env=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @Domain = domain
          @Env = env
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          @Domain = params['Domain']
          @Env = params['Env']
        end
      end

      # CreateZoneCustomDomain返回参数结构体
      class CreateZoneCustomDomainResponse < TencentCloud::Common::AbstractModel
        # @param Domain: <p>域名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Domain: String
        # @param Id: <p>域名配置 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Domain, :Id, :RequestId

        def initialize(domain=nil, id=nil, requestid=nil)
          @Domain = domain
          @Id = id
          @RequestId = requestid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Id = params['Id']
          @RequestId = params['RequestId']
        end
      end

      # 绑定自定义域名时的域名项
      class CustomDomainInput < TencentCloud::Common::AbstractModel
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param CertificateId: <p>证书 ID</p>
        # @type CertificateId: String
        # @param Status: <p>校验状态。Verify、Pass、Fail</p>
        # @type Status: String
        # @param NoCertificate: <p>是否不申请证书</p>
        # @type NoCertificate: Boolean

        attr_accessor :Domain, :CertificateId, :Status, :NoCertificate

        def initialize(domain=nil, certificateid=nil, status=nil, nocertificate=nil)
          @Domain = domain
          @CertificateId = certificateid
          @Status = status
          @NoCertificate = nocertificate
        end

        def deserialize(params)
          @Domain = params['Domain']
          @CertificateId = params['CertificateId']
          @Status = params['Status']
          @NoCertificate = params['NoCertificate']
        end
      end

      # 自定义域名
      class CustomDomainItem < TencentCloud::Common::AbstractModel
        # @param Domain: <p>域名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Domain: String

        attr_accessor :Domain

        def initialize(domain=nil)
          @Domain = domain
        end

        def deserialize(params)
          @Domain = params['Domain']
        end
      end

      # 平台托管 PostgreSQL 数据库
      class Database < TencentCloud::Common::AbstractModel
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID，makers- 加 8 位小写字母或数字</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseId: String
        # @param Name: <p>数据库名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param DisplayName: <p>展示名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DisplayName: String
        # @param Plan: <p>按站点推导的套餐。plan-free、plan-makers-pro、plan-makers-business。库数上限按这个套餐算</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Plan: String
        # @param Region: <p>库所在地域。ap-guangzhou、ap-singapore。这是库地域，不是公共参数 Region</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String
        # @param ZoneId: <p>库归属站点</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ZoneId: String
        # @param Status: <p>库状态。CREATING、READY、MIGRATING、DELETING、DELETED、FAILED</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param FailureCode: <p>失败码。成功时为空</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailureCode: String
        # @param StorageOverLimit: <p>存储达到配额、库已被设为只读时为 true。查询失败按 false</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageOverLimit: Boolean
        # @param DataApiHost: <p>Data API 主机名。未知地域时不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataApiHost: String
        # @param DataApiUrl: <p>Data API 地址，https://{DataApiHost}/rest/v1。未知地域时不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataApiUrl: String
        # @param PublishableKey: <p>Data API 可公开密钥，pk_ 开头。台账里没有时不返回。sk_ 只在 RevealDatabaseCredential 下发</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublishableKey: String
        # @param CreatedOn: <p>创建时间，ISO 8601</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedOn: String
        # @param ModifiedOn: <p>最后修改时间，ISO 8601</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifiedOn: String

        attr_accessor :DatabaseId, :Name, :DisplayName, :Plan, :Region, :ZoneId, :Status, :FailureCode, :StorageOverLimit, :DataApiHost, :DataApiUrl, :PublishableKey, :CreatedOn, :ModifiedOn

        def initialize(databaseid=nil, name=nil, displayname=nil, plan=nil, region=nil, zoneid=nil, status=nil, failurecode=nil, storageoverlimit=nil, dataapihost=nil, dataapiurl=nil, publishablekey=nil, createdon=nil, modifiedon=nil)
          @DatabaseId = databaseid
          @Name = name
          @DisplayName = displayname
          @Plan = plan
          @Region = region
          @ZoneId = zoneid
          @Status = status
          @FailureCode = failurecode
          @StorageOverLimit = storageoverlimit
          @DataApiHost = dataapihost
          @DataApiUrl = dataapiurl
          @PublishableKey = publishablekey
          @CreatedOn = createdon
          @ModifiedOn = modifiedon
        end

        def deserialize(params)
          @DatabaseId = params['DatabaseId']
          @Name = params['Name']
          @DisplayName = params['DisplayName']
          @Plan = params['Plan']
          @Region = params['Region']
          @ZoneId = params['ZoneId']
          @Status = params['Status']
          @FailureCode = params['FailureCode']
          @StorageOverLimit = params['StorageOverLimit']
          @DataApiHost = params['DataApiHost']
          @DataApiUrl = params['DataApiUrl']
          @PublishableKey = params['PublishableKey']
          @CreatedOn = params['CreatedOn']
          @ModifiedOn = params['ModifiedOn']
        end
      end

      # 数据库已绑定的项目
      class DatabaseBinding < TencentCloud::Common::AbstractModel
        # @param BindingId: <p>绑定记录 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BindingId: String
        # @param ProjectId: <p>项目 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectId: String
        # @param Alias: <p>环境变量前缀</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Alias: String
        # @param CreatedOn: <p>绑定时间，ISO 8601</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedOn: String

        attr_accessor :BindingId, :ProjectId, :Alias, :CreatedOn

        def initialize(bindingid=nil, projectid=nil, _alias=nil, createdon=nil)
          @BindingId = bindingid
          @ProjectId = projectid
          @Alias = _alias
          @CreatedOn = createdon
        end

        def deserialize(params)
          @BindingId = params['BindingId']
          @ProjectId = params['ProjectId']
          @Alias = params['Alias']
          @CreatedOn = params['CreatedOn']
        end
      end

      # 数据库列表过滤条件
      class DatabaseFilter < TencentCloud::Common::AbstractModel
        # @param Name: <p>库名前缀匹配，LIKE 通配符已转义。最长 64</p>
        # @type Name: String
        # @param Status: <p>精确匹配。CREATING、READY、MIGRATING、DELETING、FAILED。不接受 DELETED</p>
        # @type Status: String
        # @param Region: <p>库地域精确匹配。ap-guangzhou、ap-singapore</p>
        # @type Region: String
        # @param ZoneId: <p>站点精确匹配。最长 64</p>
        # @type ZoneId: String

        attr_accessor :Name, :Status, :Region, :ZoneId

        def initialize(name=nil, status=nil, region=nil, zoneid=nil)
          @Name = name
          @Status = status
          @Region = region
          @ZoneId = zoneid
        end

        def deserialize(params)
          @Name = params['Name']
          @Status = params['Status']
          @Region = params['Region']
          @ZoneId = params['ZoneId']
        end
      end

      # public 下的表或视图
      class DatabaseTable < TencentCloud::Common::AbstractModel
        # @param Name: <p>表名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Type: <p>BASE TABLE、VIEW 等</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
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

      # DeleteDatabase请求参数结构体
      class DeleteDatabaseRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>工作空间 ID，必须属于当前账号。</p><p>Makers 站点 ID。站点守卫用来确认站点属于当前账号</p>
        # @type ZoneId: String
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID。</p><p>库 ID</p>
        # @type DatabaseId: String

        attr_accessor :ZoneId, :DatabaseId

        def initialize(zoneid=nil, databaseid=nil)
          @ZoneId = zoneid
          @DatabaseId = databaseid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @DatabaseId = params['DatabaseId']
        end
      end

      # DeleteDatabase返回参数结构体
      class DeleteDatabaseResponse < TencentCloud::Common::AbstractModel
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID。</p><p>库 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseId: String
        # @param Status: <p>成功时为 DELETED。</p><p>成功为 DELETED</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DatabaseId, :Status, :RequestId

        def initialize(databaseid=nil, status=nil, requestid=nil)
          @DatabaseId = databaseid
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @DatabaseId = params['DatabaseId']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # DeleteEnvironment请求参数结构体
      class DeleteEnvironmentRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param Slug: <p>要删除的环境标识（不区分大小写）</p>
        # @type Slug: String

        attr_accessor :ZoneId, :ProjectId, :Slug

        def initialize(zoneid=nil, projectid=nil, slug=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @Slug = slug
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          @Slug = params['Slug']
        end
      end

      # DeleteEnvironment返回参数结构体
      class DeleteEnvironmentResponse < TencentCloud::Common::AbstractModel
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

      # DeleteEventSubscriptions请求参数结构体
      class DeleteEventSubscriptionsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param SubscriptionIds: <p>要删除的订阅 ID 列表，每项为数字字符串，最多 100 个</p>
        # @type SubscriptionIds: Array

        attr_accessor :ZoneId, :SubscriptionIds

        def initialize(zoneid=nil, subscriptionids=nil)
          @ZoneId = zoneid
          @SubscriptionIds = subscriptionids
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @SubscriptionIds = params['SubscriptionIds']
        end
      end

      # DeleteEventSubscriptions返回参数结构体
      class DeleteEventSubscriptionsResponse < TencentCloud::Common::AbstractModel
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

      # DeleteKVNamespace请求参数结构体
      class DeleteKVNamespaceRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>站点 ID，须显式指定，至少包含一个非空白字符</p>
        # @type ZoneId: String
        # @param NamespaceId: <p>该站点下的 KV 命名空间 ID，至少包含一个非空白字符</p>
        # @type NamespaceId: String

        attr_accessor :ZoneId, :NamespaceId

        def initialize(zoneid=nil, namespaceid=nil)
          @ZoneId = zoneid
          @NamespaceId = namespaceid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @NamespaceId = params['NamespaceId']
        end
      end

      # DeleteKVNamespace返回参数结构体
      class DeleteKVNamespaceResponse < TencentCloud::Common::AbstractModel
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

      # DeleteKVRecord请求参数结构体
      class DeleteKVRecordRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>站点 ID，须显式指定，至少包含一个非空白字符</p>
        # @type ZoneId: String
        # @param NamespaceId: <p>该站点下的 KV 命名空间 ID，至少包含一个非空白字符</p>
        # @type NamespaceId: String
        # @param Key: <p>UTF-8 文本，1–512 字节；保留空格，不允许 C0/C1 控制字符（含 DEL）或未配对的 UTF-16 代理项</p>
        # @type Key: String

        attr_accessor :ZoneId, :NamespaceId, :Key

        def initialize(zoneid=nil, namespaceid=nil, key=nil)
          @ZoneId = zoneid
          @NamespaceId = namespaceid
          @Key = key
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @NamespaceId = params['NamespaceId']
          @Key = params['Key']
        end
      end

      # DeleteKVRecord返回参数结构体
      class DeleteKVRecordResponse < TencentCloud::Common::AbstractModel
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

      # DeletePlatformMiddleware请求参数结构体
      class DeletePlatformMiddlewareRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>工作空间ID。</p>
        # @type ZoneId: String

        attr_accessor :ZoneId

        def initialize(zoneid=nil)
          @ZoneId = zoneid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
        end
      end

      # DeletePlatformMiddleware返回参数结构体
      class DeletePlatformMiddlewareResponse < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>工作空间ID。</p>
        # @type ZoneId: String
        # @param Published: <p>中间件生效状态。false为中间件已下线。</p>
        # @type Published: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ZoneId, :Published, :RequestId

        def initialize(zoneid=nil, published=nil, requestid=nil)
          @ZoneId = zoneid
          @Published = published
          @RequestId = requestid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @Published = params['Published']
          @RequestId = params['RequestId']
        end
      end

      # DeleteProjectCustomDomains请求参数结构体
      class DeleteProjectCustomDomainsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param CustomDomains: <p>要解绑的域名</p>
        # @type CustomDomains: Array

        attr_accessor :ZoneId, :ProjectId, :CustomDomains

        def initialize(zoneid=nil, projectid=nil, customdomains=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @CustomDomains = customdomains
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          @CustomDomains = params['CustomDomains']
        end
      end

      # DeleteProjectCustomDomains返回参数结构体
      class DeleteProjectCustomDomainsResponse < TencentCloud::Common::AbstractModel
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

      # DeleteProjectEnvs请求参数结构体
      class DeleteProjectEnvsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param EnvVars: <p>要删除的环境变量。传 Key（或 Id），Value 必填但不参与匹配</p>
        # @type EnvVars: Array

        attr_accessor :ZoneId, :ProjectId, :EnvVars

        def initialize(zoneid=nil, projectid=nil, envvars=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @EnvVars = envvars
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          unless params['EnvVars'].nil?
            @EnvVars = []
            params['EnvVars'].each do |i|
              envvar_tmp = EnvVar.new
              envvar_tmp.deserialize(i)
              @EnvVars << envvar_tmp
            end
          end
        end
      end

      # DeleteProjectEnvs返回参数结构体
      class DeleteProjectEnvsResponse < TencentCloud::Common::AbstractModel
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
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String

        attr_accessor :ZoneId, :ProjectId

        def initialize(zoneid=nil, projectid=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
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

      # DeleteTokens请求参数结构体
      class DeleteTokensRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param TokenIds: <p>要删除的 Token ID 列表</p>
        # @type TokenIds: Array
        # @param TenantId: <p>租户 ID。传了就作废该租户下的全部子 Token</p>
        # @type TenantId: String

        attr_accessor :ZoneId, :TokenIds, :TenantId

        def initialize(zoneid=nil, tokenids=nil, tenantid=nil)
          @ZoneId = zoneid
          @TokenIds = tokenids
          @TenantId = tenantid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @TokenIds = params['TokenIds']
          @TenantId = params['TenantId']
        end
      end

      # DeleteTokens返回参数结构体
      class DeleteTokensResponse < TencentCloud::Common::AbstractModel
        # @param DeleteCount: <p>删除的 Token 数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeleteCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DeleteCount, :RequestId

        def initialize(deletecount=nil, requestid=nil)
          @DeleteCount = deletecount
          @RequestId = requestid
        end

        def deserialize(params)
          @DeleteCount = params['DeleteCount']
          @RequestId = params['RequestId']
        end
      end

      # 部署记录
      class Deployment < TencentCloud::Common::AbstractModel
        # @param DeploymentId: <p>部署 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeploymentId: String
        # @param ProjectId: <p>项目 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectId: String
        # @param Status: <p>Success、Failed、Process、Invalid、Pending、Timeout、Cancelled</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param OriginalStatus: <p>部署被移除前的原始状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OriginalStatus: String
        # @param Code: <p>构建退出码，0 表示成功</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Code: Integer
        # @param BuildCost: <p>构建耗时，单位毫秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BuildCost: String
        # @param ViaMeta: <p>触发来源。Github、ReDeploy、Api、Coding、Gitee、Upload、Gitlab</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ViaMeta: String
        # @param Env: <p>环境 slug</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Env: String
        # @param RepoBranch: <p>分支</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RepoBranch: String
        # @param RepoCommitHash: <p>提交哈希</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RepoCommitHash: String
        # @param RepoCommitMsg: <p>提交说明</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RepoCommitMsg: String
        # @param PreviewUrl: <p>本次部署的访问地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PreviewUrl: String
        # @param ProjectUrl: <p>项目默认域名地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectUrl: String
        # @param UsedInProd: <p>是否为当前生产版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UsedInProd: Boolean
        # @param CoverUrl: <p>封面地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CoverUrl: String
        # @param MetaData: <p>路由配置，JSON 字符串</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetaData: String
        # @param DplRepoUrl: <p>本次部署使用的仓库地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DplRepoUrl: String
        # @param CreatedOn: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedOn: String
        # @param ModifiedOn: <p>更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifiedOn: String

        attr_accessor :DeploymentId, :ProjectId, :Status, :OriginalStatus, :Code, :BuildCost, :ViaMeta, :Env, :RepoBranch, :RepoCommitHash, :RepoCommitMsg, :PreviewUrl, :ProjectUrl, :UsedInProd, :CoverUrl, :MetaData, :DplRepoUrl, :CreatedOn, :ModifiedOn

        def initialize(deploymentid=nil, projectid=nil, status=nil, originalstatus=nil, code=nil, buildcost=nil, viameta=nil, env=nil, repobranch=nil, repocommithash=nil, repocommitmsg=nil, previewurl=nil, projecturl=nil, usedinprod=nil, coverurl=nil, metadata=nil, dplrepourl=nil, createdon=nil, modifiedon=nil)
          @DeploymentId = deploymentid
          @ProjectId = projectid
          @Status = status
          @OriginalStatus = originalstatus
          @Code = code
          @BuildCost = buildcost
          @ViaMeta = viameta
          @Env = env
          @RepoBranch = repobranch
          @RepoCommitHash = repocommithash
          @RepoCommitMsg = repocommitmsg
          @PreviewUrl = previewurl
          @ProjectUrl = projecturl
          @UsedInProd = usedinprod
          @CoverUrl = coverurl
          @MetaData = metadata
          @DplRepoUrl = dplrepourl
          @CreatedOn = createdon
          @ModifiedOn = modifiedon
        end

        def deserialize(params)
          @DeploymentId = params['DeploymentId']
          @ProjectId = params['ProjectId']
          @Status = params['Status']
          @OriginalStatus = params['OriginalStatus']
          @Code = params['Code']
          @BuildCost = params['BuildCost']
          @ViaMeta = params['ViaMeta']
          @Env = params['Env']
          @RepoBranch = params['RepoBranch']
          @RepoCommitHash = params['RepoCommitHash']
          @RepoCommitMsg = params['RepoCommitMsg']
          @PreviewUrl = params['PreviewUrl']
          @ProjectUrl = params['ProjectUrl']
          @UsedInProd = params['UsedInProd']
          @CoverUrl = params['CoverUrl']
          @MetaData = params['MetaData']
          @DplRepoUrl = params['DplRepoUrl']
          @CreatedOn = params['CreatedOn']
          @ModifiedOn = params['ModifiedOn']
        end
      end

      # 部署列表过滤条件
      class DeploymentFilter < TencentCloud::Common::AbstractModel
        # @param Name: <p>过滤字段。ProjectId、DeploymentId、Name、Status、StartTime、EndTime、RepoBranch</p>
        # @type Name: String
        # @param Values: <p>过滤值</p>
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

      # DescribeAgentMetricsByZone请求参数结构体
      class DescribeAgentMetricsByZoneRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param StartTime: <p>开始时间，Unix 秒（与 EndTime 配合；不传时按 TimeRange 生效）</p>
        # @type StartTime: Integer
        # @param EndTime: <p>结束时间，Unix 秒</p>
        # @type EndTime: Integer
        # @param TimeRange: <p>快捷时间范围：15min、30min、1hour、6hour、24hour、3day、7day、14day、30day，默认 24hour</p>
        # @type TimeRange: String
        # @param Environment: <p>环境过滤：all、production、preview，默认 all</p>
        # @type Environment: String
        # @param Offset: <p>页号（从 0 起，跳过条数 = Offset × Limit），仅作用于 Projects 明细</p>
        # @type Offset: Integer
        # @param Limit: <p>每页项目数上限（1~100，默认 10），仅作用于 Projects 明细</p>
        # @type Limit: Integer

        attr_accessor :ZoneId, :StartTime, :EndTime, :TimeRange, :Environment, :Offset, :Limit

        def initialize(zoneid=nil, starttime=nil, endtime=nil, timerange=nil, environment=nil, offset=nil, limit=nil)
          @ZoneId = zoneid
          @StartTime = starttime
          @EndTime = endtime
          @TimeRange = timerange
          @Environment = environment
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @TimeRange = params['TimeRange']
          @Environment = params['Environment']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeAgentMetricsByZone返回参数结构体
      class DescribeAgentMetricsByZoneResponse < TencentCloud::Common::AbstractModel
        # @param Overview: <p>概览 KPI 指标列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Overview: Array
        # @param Charts: <p>时序图表列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Charts: Array
        # @param Total: <p>站点下全量 Agent 项目数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: Integer
        # @param Projects: <p>当前页按项目拆分的明细列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Projects: Array
        # @param HitLimit: <p>是否触达 APM 单次返回上限</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HitLimit: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Overview, :Charts, :Total, :Projects, :HitLimit, :RequestId

        def initialize(overview=nil, charts=nil, total=nil, projects=nil, hitlimit=nil, requestid=nil)
          @Overview = overview
          @Charts = charts
          @Total = total
          @Projects = projects
          @HitLimit = hitlimit
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Overview'].nil?
            @Overview = []
            params['Overview'].each do |i|
              agentoverviewitem_tmp = AgentOverviewItem.new
              agentoverviewitem_tmp.deserialize(i)
              @Overview << agentoverviewitem_tmp
            end
          end
          unless params['Charts'].nil?
            @Charts = []
            params['Charts'].each do |i|
              agentmetricchart_tmp = AgentMetricChart.new
              agentmetricchart_tmp.deserialize(i)
              @Charts << agentmetricchart_tmp
            end
          end
          @Total = params['Total']
          unless params['Projects'].nil?
            @Projects = []
            params['Projects'].each do |i|
              agentzoneprojectmetric_tmp = AgentZoneProjectMetric.new
              agentzoneprojectmetric_tmp.deserialize(i)
              @Projects << agentzoneprojectmetric_tmp
            end
          end
          @HitLimit = params['HitLimit']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBlobStats请求参数结构体
      class DescribeBlobStatsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param Granularity: <p>聚合粒度：5min、1hour、1day</p>
        # @type Granularity: String
        # @param StartTime: <p>UTC 开始时间，格式 YYYY-MM-DD HH:mm:ss</p>
        # @type StartTime: String
        # @param EndTime: <p>UTC 结束时间，格式 YYYY-MM-DD HH:mm:ss</p>
        # @type EndTime: String
        # @param ProjectId: <p>项目 ID，不传则按站点汇总</p>
        # @type ProjectId: String
        # @param TimezoneOffset: <p>时区偏移（分钟，UTC 以东为正，如 UTC+8 为 480）</p>
        # @type TimezoneOffset: Integer

        attr_accessor :ZoneId, :Granularity, :StartTime, :EndTime, :ProjectId, :TimezoneOffset

        def initialize(zoneid=nil, granularity=nil, starttime=nil, endtime=nil, projectid=nil, timezoneoffset=nil)
          @ZoneId = zoneid
          @Granularity = granularity
          @StartTime = starttime
          @EndTime = endtime
          @ProjectId = projectid
          @TimezoneOffset = timezoneoffset
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @Granularity = params['Granularity']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @ProjectId = params['ProjectId']
          @TimezoneOffset = params['TimezoneOffset']
        end
      end

      # DescribeBlobStats返回参数结构体
      class DescribeBlobStatsResponse < TencentCloud::Common::AbstractModel
        # @param TimeSeries: <p>请求与流量时序列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeSeries: Array
        # @param Storage: <p>存储容量快照曲线</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Storage: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TimeSeries, :Storage, :RequestId

        def initialize(timeseries=nil, storage=nil, requestid=nil)
          @TimeSeries = timeseries
          @Storage = storage
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TimeSeries'].nil?
            @TimeSeries = []
            params['TimeSeries'].each do |i|
              blobtimeseriesitem_tmp = BlobTimeSeriesItem.new
              blobtimeseriesitem_tmp.deserialize(i)
              @TimeSeries << blobtimeseriesitem_tmp
            end
          end
          unless params['Storage'].nil?
            @Storage = []
            params['Storage'].each do |i|
              blobstoragepoint_tmp = BlobStoragePoint.new
              blobstoragepoint_tmp.deserialize(i)
              @Storage << blobstoragepoint_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudFunctionMetrics请求参数结构体
      class DescribeCloudFunctionMetricsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param StartTime: <p>开始时间，带显式时区的严格 ISO 8601（Z 或 ±HH:mm）</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间，格式同 StartTime</p>
        # @type EndTime: String
        # @param Interval: <p>聚合粒度：5min（跨度 ≤ 3 天）、hour（≤ 8 天）、day（≤ 32 天）</p>
        # @type Interval: String
        # @param Metrics: <p>非空指标列表：request_count、duration、mem_usage、mem_duration、status_code、path_top、error_rate</p>
        # @type Metrics: Array
        # @param ProjectId: <p>项目 ID，按单项目过滤</p>
        # @type ProjectId: String
        # @param ProjectType: <p>项目类型：cloud_function、agent</p>
        # @type ProjectType: String
        # @param Env: <p>部署环境 slug（大小写敏感）：Production、Preview</p>
        # @type Env: String

        attr_accessor :ZoneId, :StartTime, :EndTime, :Interval, :Metrics, :ProjectId, :ProjectType, :Env

        def initialize(zoneid=nil, starttime=nil, endtime=nil, interval=nil, metrics=nil, projectid=nil, projecttype=nil, env=nil)
          @ZoneId = zoneid
          @StartTime = starttime
          @EndTime = endtime
          @Interval = interval
          @Metrics = metrics
          @ProjectId = projectid
          @ProjectType = projecttype
          @Env = env
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Interval = params['Interval']
          @Metrics = params['Metrics']
          @ProjectId = params['ProjectId']
          @ProjectType = params['ProjectType']
          @Env = params['Env']
        end
      end

      # DescribeCloudFunctionMetrics返回参数结构体
      class DescribeCloudFunctionMetricsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>时序指标数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Makers.v20261113.models.CloudFunctionMetricsData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CloudFunctionMetricsData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudFunctionProjectRequestCount请求参数结构体
      class DescribeCloudFunctionProjectRequestCountRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param StartTime: <p>开始时间，带显式时区的严格 ISO 8601；跨度上限 32 天</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间，格式同 StartTime</p>
        # @type EndTime: String
        # @param ProjectType: <p>项目类型：cloud_function、agent</p>
        # @type ProjectType: String

        attr_accessor :ZoneId, :StartTime, :EndTime, :ProjectType

        def initialize(zoneid=nil, starttime=nil, endtime=nil, projecttype=nil)
          @ZoneId = zoneid
          @StartTime = starttime
          @EndTime = endtime
          @ProjectType = projecttype
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @ProjectType = params['ProjectType']
        end
      end

      # DescribeCloudFunctionProjectRequestCount返回参数结构体
      class DescribeCloudFunctionProjectRequestCountResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>项目请求数聚合结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Makers.v20261113.models.CloudFunctionProjectRequestCountData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CloudFunctionProjectRequestCountData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCosTempToken请求参数结构体
      class DescribeCosTempTokenRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectName: <p>项目名称。临时路径按它拼接</p>
        # @type ProjectName: String
        # @param ProjectId: <p>项目 ID。不传 ProjectName 时用来反查项目名</p>
        # @type ProjectId: String

        attr_accessor :ZoneId, :ProjectName, :ProjectId

        def initialize(zoneid=nil, projectname=nil, projectid=nil)
          @ZoneId = zoneid
          @ProjectName = projectname
          @ProjectId = projectid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectName = params['ProjectName']
          @ProjectId = params['ProjectId']
        end
      end

      # DescribeCosTempToken返回参数结构体
      class DescribeCosTempTokenResponse < TencentCloud::Common::AbstractModel
        # @param Bucket: <p>COS 桶</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Bucket: String
        # @param Region: <p>COS 地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String
        # @param TargetPath: <p>上传路径，格式 appId/projectName/时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetPath: String
        # @param ExpiredTime: <p>临时密钥过期时间，Unix 秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpiredTime: Integer
        # @param Expiration: <p>临时密钥过期时间，ISO 8601</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Expiration: String
        # @param Credentials: <p>临时密钥</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Credentials: :class:`Tencentcloud::Makers.v20261113.models.CosCredentials`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Bucket, :Region, :TargetPath, :ExpiredTime, :Expiration, :Credentials, :RequestId

        def initialize(bucket=nil, region=nil, targetpath=nil, expiredtime=nil, expiration=nil, credentials=nil, requestid=nil)
          @Bucket = bucket
          @Region = region
          @TargetPath = targetpath
          @ExpiredTime = expiredtime
          @Expiration = expiration
          @Credentials = credentials
          @RequestId = requestid
        end

        def deserialize(params)
          @Bucket = params['Bucket']
          @Region = params['Region']
          @TargetPath = params['TargetPath']
          @ExpiredTime = params['ExpiredTime']
          @Expiration = params['Expiration']
          unless params['Credentials'].nil?
            @Credentials = CosCredentials.new
            @Credentials.deserialize(params['Credentials'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDatabaseBindings请求参数结构体
      class DescribeDatabaseBindingsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID。站点守卫用来确认站点属于当前账号</p>
        # @type ZoneId: String
        # @param DatabaseId: <p>库 ID</p>
        # @type DatabaseId: String

        attr_accessor :ZoneId, :DatabaseId

        def initialize(zoneid=nil, databaseid=nil)
          @ZoneId = zoneid
          @DatabaseId = databaseid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @DatabaseId = params['DatabaseId']
        end
      end

      # DescribeDatabaseBindings返回参数结构体
      class DescribeDatabaseBindingsResponse < TencentCloud::Common::AbstractModel
        # @param Bindings: <p>绑定列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Bindings: Array
        # @param TotalCount: <p>总条数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Bindings, :TotalCount, :RequestId

        def initialize(bindings=nil, totalcount=nil, requestid=nil)
          @Bindings = bindings
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Bindings'].nil?
            @Bindings = []
            params['Bindings'].each do |i|
              databasebinding_tmp = DatabaseBinding.new
              databasebinding_tmp.deserialize(i)
              @Bindings << databasebinding_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDatabaseDetail请求参数结构体
      class DescribeDatabaseDetailRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>工作空间 ID，必须属于当前账号。</p><p>Makers 站点 ID。站点守卫用来确认站点属于当前账号</p>
        # @type ZoneId: String
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID。</p><p>库 ID，makers- 加 8 位小写字母或数字</p>
        # @type DatabaseId: String

        attr_accessor :ZoneId, :DatabaseId

        def initialize(zoneid=nil, databaseid=nil)
          @ZoneId = zoneid
          @DatabaseId = databaseid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @DatabaseId = params['DatabaseId']
        end
      end

      # DescribeDatabaseDetail返回参数结构体
      class DescribeDatabaseDetailResponse < TencentCloud::Common::AbstractModel
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID。</p><p>平台托管 PostgreSQL 的库 ID，makers- 加 8 位小写字母或数字</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseId: String
        # @param Name: <p>数据库名称。</p><p>数据库名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param DisplayName: <p>数据库展示名称。</p><p>展示名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DisplayName: String
        # @param Plan: <p>生效套餐，配额按此套餐计算。</p><p>按站点推导的套餐。plan-free、plan-makers-pro、plan-makers-business。库数上限按这个套餐算</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Plan: String
        # @param Region: <p>数据库所在地域，不是公共请求接入地域。</p><p>库所在地域。ap-guangzhou、ap-singapore。这是库地域，不是公共参数 Region</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String
        # @param ZoneId: <p>数据库归属工作空间。</p><p>库归属站点</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ZoneId: String
        # @param Status: <p>库状态：CREATING、READY、MIGRATING、DELETING、DELETED 或 FAILED。</p><p>库状态。CREATING、READY、MIGRATING、DELETING、DELETED、FAILED</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param FailureCode: <p>建库失败码，例如 ProvisionFailed；成功时为 null。</p><p>失败码。成功时为空</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailureCode: String
        # @param StorageOverLimit: <p>是否因存储超限被设为只读；读取失败时为 false。</p><p>存储达到配额、库已被设为只读时为 true。查询失败按 false</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageOverLimit: Boolean
        # @param DataApiHost: <p>Data API 主机名；不可用时不返回。</p><p>Data API 主机名。未知地域时不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataApiHost: String
        # @param DataApiUrl: <p>Data API 地址；不可用时不返回。</p><p>Data API 地址，https://{DataApiHost}/rest/v1。未知地域时不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataApiUrl: String
        # @param PublishableKey: <p>Data API 可公开密钥，以 pk_ 开头；没有时不返回。</p><p>Data API 可公开密钥，pk_ 开头。台账里没有时不返回。sk_ 只在 RevealDatabaseCredential 下发</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublishableKey: String
        # @param CreatedOn: <p>创建时间。</p><p>创建时间，ISO 8601</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedOn: String
        # @param ModifiedOn: <p>最后修改时间。</p><p>最后修改时间，ISO 8601</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifiedOn: String
        # @param StorageUsedBytes: <p>数据库实际磁盘用量（字节）；仅 READY 且读到用量时返回，缺省不等于 0。</p>
        # @type StorageUsedBytes: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DatabaseId, :Name, :DisplayName, :Plan, :Region, :ZoneId, :Status, :FailureCode, :StorageOverLimit, :DataApiHost, :DataApiUrl, :PublishableKey, :CreatedOn, :ModifiedOn, :StorageUsedBytes, :RequestId

        def initialize(databaseid=nil, name=nil, displayname=nil, plan=nil, region=nil, zoneid=nil, status=nil, failurecode=nil, storageoverlimit=nil, dataapihost=nil, dataapiurl=nil, publishablekey=nil, createdon=nil, modifiedon=nil, storageusedbytes=nil, requestid=nil)
          @DatabaseId = databaseid
          @Name = name
          @DisplayName = displayname
          @Plan = plan
          @Region = region
          @ZoneId = zoneid
          @Status = status
          @FailureCode = failurecode
          @StorageOverLimit = storageoverlimit
          @DataApiHost = dataapihost
          @DataApiUrl = dataapiurl
          @PublishableKey = publishablekey
          @CreatedOn = createdon
          @ModifiedOn = modifiedon
          @StorageUsedBytes = storageusedbytes
          @RequestId = requestid
        end

        def deserialize(params)
          @DatabaseId = params['DatabaseId']
          @Name = params['Name']
          @DisplayName = params['DisplayName']
          @Plan = params['Plan']
          @Region = params['Region']
          @ZoneId = params['ZoneId']
          @Status = params['Status']
          @FailureCode = params['FailureCode']
          @StorageOverLimit = params['StorageOverLimit']
          @DataApiHost = params['DataApiHost']
          @DataApiUrl = params['DataApiUrl']
          @PublishableKey = params['PublishableKey']
          @CreatedOn = params['CreatedOn']
          @ModifiedOn = params['ModifiedOn']
          @StorageUsedBytes = params['StorageUsedBytes']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDatabaseObjects请求参数结构体
      class DescribeDatabaseObjectsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID。站点守卫用来确认站点属于当前账号</p>
        # @type ZoneId: String
        # @param DatabaseId: <p>库 ID。库必须 READY</p>
        # @type DatabaseId: String

        attr_accessor :ZoneId, :DatabaseId

        def initialize(zoneid=nil, databaseid=nil)
          @ZoneId = zoneid
          @DatabaseId = databaseid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @DatabaseId = params['DatabaseId']
        end
      end

      # DescribeDatabaseObjects返回参数结构体
      class DescribeDatabaseObjectsResponse < TencentCloud::Common::AbstractModel
        # @param DatabaseId: <p>库 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseId: String
        # @param Tables: <p>public 下的表和视图</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tables: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DatabaseId, :Tables, :RequestId

        def initialize(databaseid=nil, tables=nil, requestid=nil)
          @DatabaseId = databaseid
          @Tables = tables
          @RequestId = requestid
        end

        def deserialize(params)
          @DatabaseId = params['DatabaseId']
          unless params['Tables'].nil?
            @Tables = []
            params['Tables'].each do |i|
              databasetable_tmp = DatabaseTable.new
              databasetable_tmp.deserialize(i)
              @Tables << databasetable_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDatabaseQuota请求参数结构体
      class DescribeDatabaseQuotaRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID。站点守卫用来确认站点属于当前账号</p>
        # @type ZoneId: String

        attr_accessor :ZoneId

        def initialize(zoneid=nil)
          @ZoneId = zoneid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
        end
      end

      # DescribeDatabaseQuota返回参数结构体
      class DescribeDatabaseQuotaResponse < TencentCloud::Common::AbstractModel
        # @param Plan: <p>回显入参套餐。缺省 plan-free</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Plan: String
        # @param Limit: <p>该套餐的库数上限。白名单 AppId 为 9007199254740991，表示不封顶</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Limit: Integer
        # @param Used: <p>该 AppId 下未删除的库数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Used: Integer
        # @param StorageQuotaMb: <p>套餐单库存储上限（MB）</p><p>默认值：100</p><p>Free 100、Pro 8192、Business 153600。</p>
        # @type StorageQuotaMb: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Plan, :Limit, :Used, :StorageQuotaMb, :RequestId

        def initialize(plan=nil, limit=nil, used=nil, storagequotamb=nil, requestid=nil)
          @Plan = plan
          @Limit = limit
          @Used = used
          @StorageQuotaMb = storagequotamb
          @RequestId = requestid
        end

        def deserialize(params)
          @Plan = params['Plan']
          @Limit = params['Limit']
          @Used = params['Used']
          @StorageQuotaMb = params['StorageQuotaMb']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDatabases请求参数结构体
      class DescribeDatabasesRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID。站点守卫用来确认站点属于当前账号</p>
        # @type ZoneId: String
        # @param PageNumber: <p>页码，从 1 起。不传 PageSize 时被忽略</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页条数，1~100。不传则返回全部</p>
        # @type PageSize: Integer
        # @param Filters: <p>过滤条件。一个对象</p>
        # @type Filters: :class:`Tencentcloud::Makers.v20261113.models.DatabaseFilter`

        attr_accessor :ZoneId, :PageNumber, :PageSize, :Filters

        def initialize(zoneid=nil, pagenumber=nil, pagesize=nil, filters=nil)
          @ZoneId = zoneid
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Filters = filters
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          unless params['Filters'].nil?
            @Filters = DatabaseFilter.new
            @Filters.deserialize(params['Filters'])
          end
        end
      end

      # DescribeDatabases返回参数结构体
      class DescribeDatabasesResponse < TencentCloud::Common::AbstractModel
        # @param Databases: <p>数据库列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Databases: Array
        # @param TotalCount: <p>过滤后的总条数，忽略分页</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Databases, :TotalCount, :RequestId

        def initialize(databases=nil, totalcount=nil, requestid=nil)
          @Databases = databases
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Databases'].nil?
            @Databases = []
            params['Databases'].each do |i|
              database_tmp = Database.new
              database_tmp.deserialize(i)
              @Databases << database_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeploymentLog请求参数结构体
      class DescribeDeploymentLogRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param DeploymentId: <p>部署 ID</p>
        # @type DeploymentId: String

        attr_accessor :ZoneId, :ProjectId, :DeploymentId

        def initialize(zoneid=nil, projectid=nil, deploymentid=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @DeploymentId = deploymentid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          @DeploymentId = params['DeploymentId']
        end
      end

      # DescribeDeploymentLog返回参数结构体
      class DescribeDeploymentLogResponse < TencentCloud::Common::AbstractModel
        # @param LogUrl: <p>构建日志地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LogUrl, :RequestId

        def initialize(logurl=nil, requestid=nil)
          @LogUrl = logurl
          @RequestId = requestid
        end

        def deserialize(params)
          @LogUrl = params['LogUrl']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeployments请求参数结构体
      class DescribeDeploymentsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param DeploymentIds: <p>按部署 ID 查询</p>
        # @type DeploymentIds: Array
        # @param Filters: <p>过滤条件</p>
        # @type Filters: Array
        # @param Offset: <p>偏移</p>
        # @type Offset: Integer
        # @param Limit: <p>每页数量，最大 100</p>
        # @type Limit: Integer
        # @param OrderBy: <p>CreatedOn 或 ModifiedOn</p>
        # @type OrderBy: String
        # @param OrderType: <p>Asc 或 Desc</p>
        # @type OrderType: String
        # @param StartTime: <p>开始时间</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间</p>
        # @type EndTime: String

        attr_accessor :ZoneId, :ProjectId, :DeploymentIds, :Filters, :Offset, :Limit, :OrderBy, :OrderType, :StartTime, :EndTime

        def initialize(zoneid=nil, projectid=nil, deploymentids=nil, filters=nil, offset=nil, limit=nil, orderby=nil, ordertype=nil, starttime=nil, endtime=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @DeploymentIds = deploymentids
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @OrderBy = orderby
          @OrderType = ordertype
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          @DeploymentIds = params['DeploymentIds']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              deploymentfilter_tmp = DeploymentFilter.new
              deploymentfilter_tmp.deserialize(i)
              @Filters << deploymentfilter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
          @OrderBy = params['OrderBy']
          @OrderType = params['OrderType']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # DescribeDeployments返回参数结构体
      class DescribeDeploymentsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param Deployments: <p>部署列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Deployments: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Deployments, :RequestId

        def initialize(totalcount=nil, deployments=nil, requestid=nil)
          @TotalCount = totalcount
          @Deployments = deployments
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Deployments'].nil?
            @Deployments = []
            params['Deployments'].each do |i|
              deployment_tmp = Deployment.new
              deployment_tmp.deserialize(i)
              @Deployments << deployment_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeEnvironments请求参数结构体
      class DescribeEnvironmentsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String

        attr_accessor :ZoneId, :ProjectId

        def initialize(zoneid=nil, projectid=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
        end
      end

      # DescribeEnvironments返回参数结构体
      class DescribeEnvironmentsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param Environments: <p>环境列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Environments: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Environments, :RequestId

        def initialize(totalcount=nil, environments=nil, requestid=nil)
          @TotalCount = totalcount
          @Environments = environments
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Environments'].nil?
            @Environments = []
            params['Environments'].each do |i|
              environment_tmp = Environment.new
              environment_tmp.deserialize(i)
              @Environments << environment_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeEventSubscriptions请求参数结构体
      class DescribeEventSubscriptionsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param PageNumber: <p>页码，从 1 开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页条数，取值 1~100</p>
        # @type PageSize: Integer
        # @param ProjectId: <p>按项目 ID 筛选，返回订阅了该项目或订阅了全部项目的记录</p>
        # @type ProjectId: String
        # @param EventType: <p>按事件类型筛选，返回包含该事件类型的订阅。取值同 CreateEventSubscriptions 的 EventTypes</p>
        # @type EventType: String
        # @param NotificationType: <p>按通知方式筛选。取值：webhook（Webhook 推送）、internal（站内信）</p>
        # @type NotificationType: String
        # @param IsActive: <p>按启用状态筛选</p>
        # @type IsActive: Boolean

        attr_accessor :ZoneId, :PageNumber, :PageSize, :ProjectId, :EventType, :NotificationType, :IsActive

        def initialize(zoneid=nil, pagenumber=nil, pagesize=nil, projectid=nil, eventtype=nil, notificationtype=nil, isactive=nil)
          @ZoneId = zoneid
          @PageNumber = pagenumber
          @PageSize = pagesize
          @ProjectId = projectid
          @EventType = eventtype
          @NotificationType = notificationtype
          @IsActive = isactive
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @ProjectId = params['ProjectId']
          @EventType = params['EventType']
          @NotificationType = params['NotificationType']
          @IsActive = params['IsActive']
        end
      end

      # DescribeEventSubscriptions返回参数结构体
      class DescribeEventSubscriptionsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>符合条件的订阅总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param SubscriptionList: <p>订阅列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubscriptionList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SubscriptionList, :RequestId

        def initialize(totalcount=nil, subscriptionlist=nil, requestid=nil)
          @TotalCount = totalcount
          @SubscriptionList = subscriptionlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['SubscriptionList'].nil?
            @SubscriptionList = []
            params['SubscriptionList'].each do |i|
              eventsubscription_tmp = EventSubscription.new
              eventsubscription_tmp.deserialize(i)
              @SubscriptionList << eventsubscription_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeKVBindings请求参数结构体
      class DescribeKVBindingsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>站点 ID，须显式指定，至少包含一个非空白字符</p>
        # @type ZoneId: String
        # @param NamespaceId: <p>精确筛选命名空间 ID，至少包含一个非空白字符</p>
        # @type NamespaceId: String
        # @param ProjectId: <p>精确筛选本站项目 ID，至少包含一个非空白字符</p>
        # @type ProjectId: String
        # @param Offset: <p>从第几行开始返回（从 0 计，不是页码）。仅接受非负安全整数，默认 0</p>
        # @type Offset: Integer
        # @param Limit: <p>每页最多返回的行数，取值为 1–100 的整数，默认 20</p>
        # @type Limit: Integer

        attr_accessor :ZoneId, :NamespaceId, :ProjectId, :Offset, :Limit

        def initialize(zoneid=nil, namespaceid=nil, projectid=nil, offset=nil, limit=nil)
          @ZoneId = zoneid
          @NamespaceId = namespaceid
          @ProjectId = projectid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @NamespaceId = params['NamespaceId']
          @ProjectId = params['ProjectId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeKVBindings返回参数结构体
      class DescribeKVBindingsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>同时满足所有过滤条件的总行数，不受 Offset 和 Limit 影响</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param Bindings: <p>本页的绑定列表；本页无结果时为空数组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Bindings: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Bindings, :RequestId

        def initialize(totalcount=nil, bindings=nil, requestid=nil)
          @TotalCount = totalcount
          @Bindings = bindings
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Bindings'].nil?
            @Bindings = []
            params['Bindings'].each do |i|
              kvbindingitem_tmp = KVBindingItem.new
              kvbindingitem_tmp.deserialize(i)
              @Bindings << kvbindingitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeKVKeys请求参数结构体
      class DescribeKVKeysRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>站点 ID，须显式指定，至少包含一个非空白字符</p>
        # @type ZoneId: String
        # @param NamespaceId: <p>该站点下的 KV 命名空间 ID，至少包含一个非空白字符</p>
        # @type NamespaceId: String
        # @param Prefix: <p>按键前缀过滤，不过滤时省略。提供时为 1–512 字节 UTF-8 文本，保留空格，不允许 C0/C1 控制字符（含 DEL）或未配对的 UTF-16 代理项</p>
        # @type Prefix: String
        # @param Cursor: <p>不透明分页游标，1–4096 字节 UTF-8 文本，不允许未配对的 UTF-16 代理项。首页省略；后续页原样传入上页非空的 NextCursor，不要传空字符串</p>
        # @type Cursor: String
        # @param Limit: <p>每页最多返回的键数；省略时为 20；范围 1–1000</p>
        # @type Limit: Integer

        attr_accessor :ZoneId, :NamespaceId, :Prefix, :Cursor, :Limit

        def initialize(zoneid=nil, namespaceid=nil, prefix=nil, cursor=nil, limit=nil)
          @ZoneId = zoneid
          @NamespaceId = namespaceid
          @Prefix = prefix
          @Cursor = cursor
          @Limit = limit
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @NamespaceId = params['NamespaceId']
          @Prefix = params['Prefix']
          @Cursor = params['Cursor']
          @Limit = params['Limit']
        end
      end

      # DescribeKVKeys返回参数结构体
      class DescribeKVKeysResponse < TencentCloud::Common::AbstractModel
        # @param Keys: <p>匹配的键名列表，不含值；没有匹配项时为空数组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Keys: Array
        # @param NextCursor: <p>还有下一页时，作为下次请求的 Cursor 原样传入；末页为空字符串</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NextCursor: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Keys, :NextCursor, :RequestId

        def initialize(keys=nil, nextcursor=nil, requestid=nil)
          @Keys = keys
          @NextCursor = nextcursor
          @RequestId = requestid
        end

        def deserialize(params)
          @Keys = params['Keys']
          @NextCursor = params['NextCursor']
          @RequestId = params['RequestId']
        end
      end

      # DescribeKVNamespaces请求参数结构体
      class DescribeKVNamespacesRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>站点 ID，须显式指定，至少包含一个非空白字符</p>
        # @type ZoneId: String
        # @param NamespaceId: <p>精确筛选命名空间 ID，至少包含一个非空白字符</p>
        # @type NamespaceId: String
        # @param Name: <p>按名称精确相等过滤，不支持 LIKE 模糊匹配。限 1–63 个 ASCII 字母、数字、下划线或短横线</p>
        # @type Name: String
        # @param Offset: <p>从第几行开始返回（从 0 计，不是页码）。仅接受非负安全整数，默认 0</p>
        # @type Offset: Integer
        # @param Limit: <p>每页最多返回的行数，取值为 1–100 的整数，默认 20</p>
        # @type Limit: Integer

        attr_accessor :ZoneId, :NamespaceId, :Name, :Offset, :Limit

        def initialize(zoneid=nil, namespaceid=nil, name=nil, offset=nil, limit=nil)
          @ZoneId = zoneid
          @NamespaceId = namespaceid
          @Name = name
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @NamespaceId = params['NamespaceId']
          @Name = params['Name']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeKVNamespaces返回参数结构体
      class DescribeKVNamespacesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>同时满足所有过滤条件的总行数，不受 Offset 和 Limit 影响</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param Namespaces: <p>本页的命名空间列表；本页无结果时为空数组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Namespaces: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Namespaces, :RequestId

        def initialize(totalcount=nil, namespaces=nil, requestid=nil)
          @TotalCount = totalcount
          @Namespaces = namespaces
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Namespaces'].nil?
            @Namespaces = []
            params['Namespaces'].each do |i|
              kvnamespaceitem_tmp = KVNamespaceItem.new
              kvnamespaceitem_tmp.deserialize(i)
              @Namespaces << kvnamespaceitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeKVRecord请求参数结构体
      class DescribeKVRecordRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>站点 ID，须显式指定，至少包含一个非空白字符</p>
        # @type ZoneId: String
        # @param NamespaceId: <p>该站点下的 KV 命名空间 ID，至少包含一个非空白字符</p>
        # @type NamespaceId: String
        # @param Key: <p>UTF-8 文本，1–512 字节；保留空格，不允许 C0/C1 控制字符（含 DEL）或未配对的 UTF-16 代理项</p>
        # @type Key: String

        attr_accessor :ZoneId, :NamespaceId, :Key

        def initialize(zoneid=nil, namespaceid=nil, key=nil)
          @ZoneId = zoneid
          @NamespaceId = namespaceid
          @Key = key
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @NamespaceId = params['NamespaceId']
          @Key = params['Key']
        end
      end

      # DescribeKVRecord返回参数结构体
      class DescribeKVRecordResponse < TencentCloud::Common::AbstractModel
        # @param Found: <p>键存在时为 true；仅在已确认该键不存在时为 false</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Found: Boolean
        # @param Value: <p>键存在时为文本，空文本也算命中；仅在已确认缺键时为 null</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Found, :Value, :RequestId

        def initialize(found=nil, value=nil, requestid=nil)
          @Found = found
          @Value = value
          @RequestId = requestid
        end

        def deserialize(params)
          @Found = params['Found']
          @Value = params['Value']
          @RequestId = params['RequestId']
        end
      end

      # DescribePlatformMiddlewareEnvs请求参数结构体
      class DescribePlatformMiddlewareEnvsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: 站点 ID，须显式指定，至少包含一个非空白字符。
        # @type ZoneId: String

        attr_accessor :ZoneId

        def initialize(zoneid=nil)
          @ZoneId = zoneid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
        end
      end

      # DescribePlatformMiddlewareEnvs返回参数结构体
      class DescribePlatformMiddlewareEnvsResponse < TencentCloud::Common::AbstractModel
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

      # DescribePlatformMiddlewareKvBinds请求参数结构体
      class DescribePlatformMiddlewareKvBindsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: 站点 ID，须显式指定，至少包含一个非空白字符。
        # @type ZoneId: String

        attr_accessor :ZoneId

        def initialize(zoneid=nil)
          @ZoneId = zoneid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
        end
      end

      # DescribePlatformMiddlewareKvBinds返回参数结构体
      class DescribePlatformMiddlewareKvBindsResponse < TencentCloud::Common::AbstractModel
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

      # DescribePlatformMiddleware请求参数结构体
      class DescribePlatformMiddlewareRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>工作空间ID。</p>
        # @type ZoneId: String

        attr_accessor :ZoneId

        def initialize(zoneid=nil)
          @ZoneId = zoneid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
        end
      end

      # DescribePlatformMiddleware返回参数结构体
      class DescribePlatformMiddlewareResponse < TencentCloud::Common::AbstractModel
        # @param Scripts: <p>中间件列表。</p>
        # @type Scripts: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Scripts, :RequestId

        def initialize(scripts=nil, requestid=nil)
          @Scripts = scripts
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Scripts'].nil?
            @Scripts = []
            params['Scripts'].each do |i|
              middlewarescript_tmp = MiddlewareScript.new
              middlewarescript_tmp.deserialize(i)
              @Scripts << middlewarescript_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePlatformMiddlewareToken请求参数结构体
      class DescribePlatformMiddlewareTokenRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>工作空间ID。</p>
        # @type ZoneId: String
        # @param FileName: <p>中间件文件名。</p>
        # @type FileName: String

        attr_accessor :ZoneId, :FileName

        def initialize(zoneid=nil, filename=nil)
          @ZoneId = zoneid
          @FileName = filename
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @FileName = params['FileName']
        end
      end

      # DescribePlatformMiddlewareToken返回参数结构体
      class DescribePlatformMiddlewareTokenResponse < TencentCloud::Common::AbstractModel
        # @param Bucket: <p>腾讯云 COS 桶。</p>
        # @type Bucket: String
        # @param Region: <p>腾讯云 COS 地域。</p>
        # @type Region: String
        # @param SourceKey: <p>实际上传路径，调用ModifyPlatformMiddleware时传入。</p>
        # @type SourceKey: String
        # @param TmpSecretId: <p>腾讯云 COS 桶临时密钥ID。</p>
        # @type TmpSecretId: String
        # @param TmpSecretKey: <p>腾讯云 COS 桶临时密钥Key。</p>
        # @type TmpSecretKey: String
        # @param SessionToken: <p>腾讯云 COS Token。</p>
        # @type SessionToken: String
        # @param ExpiredTime: <p>临时秘钥过期时间戳。</p><p>单位：秒</p>
        # @type ExpiredTime: Integer
        # @param MaxFileSizeBytes: <p>可上传最大文件大小。</p><p>单位：字节</p>
        # @type MaxFileSizeBytes: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Bucket, :Region, :SourceKey, :TmpSecretId, :TmpSecretKey, :SessionToken, :ExpiredTime, :MaxFileSizeBytes, :RequestId

        def initialize(bucket=nil, region=nil, sourcekey=nil, tmpsecretid=nil, tmpsecretkey=nil, sessiontoken=nil, expiredtime=nil, maxfilesizebytes=nil, requestid=nil)
          @Bucket = bucket
          @Region = region
          @SourceKey = sourcekey
          @TmpSecretId = tmpsecretid
          @TmpSecretKey = tmpsecretkey
          @SessionToken = sessiontoken
          @ExpiredTime = expiredtime
          @MaxFileSizeBytes = maxfilesizebytes
          @RequestId = requestid
        end

        def deserialize(params)
          @Bucket = params['Bucket']
          @Region = params['Region']
          @SourceKey = params['SourceKey']
          @TmpSecretId = params['TmpSecretId']
          @TmpSecretKey = params['TmpSecretKey']
          @SessionToken = params['SessionToken']
          @ExpiredTime = params['ExpiredTime']
          @MaxFileSizeBytes = params['MaxFileSizeBytes']
          @RequestId = params['RequestId']
        end
      end

      # DescribeProjectDatabases请求参数结构体
      class DescribeProjectDatabasesRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>工作空间 ID，必须属于当前账号。</p><p>Makers 站点 ID。站点守卫用来确认站点属于当前账号</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID。</p><p>项目 ID</p>
        # @type ProjectId: String

        attr_accessor :ZoneId, :ProjectId

        def initialize(zoneid=nil, projectid=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
        end
      end

      # DescribeProjectDatabases返回参数结构体
      class DescribeProjectDatabasesResponse < TencentCloud::Common::AbstractModel
        # @param Databases: <p>项目绑定的未删除数据库。</p><p>已绑定的库</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Databases: Array
        # @param TotalCount: <p>匹配的总条数。</p><p>总条数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Databases, :TotalCount, :RequestId

        def initialize(databases=nil, totalcount=nil, requestid=nil)
          @Databases = databases
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Databases'].nil?
            @Databases = []
            params['Databases'].each do |i|
              projectdatabase_tmp = ProjectDatabase.new
              projectdatabase_tmp.deserialize(i)
              @Databases << projectdatabase_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeProjectEnvs请求参数结构体
      class DescribeProjectEnvsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param Env: <p>只返回该环境 slug 的变量</p>
        # @type Env: String

        attr_accessor :ZoneId, :ProjectId, :Env

        def initialize(zoneid=nil, projectid=nil, env=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @Env = env
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          @Env = params['Env']
        end
      end

      # DescribeProjectEnvs返回参数结构体
      class DescribeProjectEnvsResponse < TencentCloud::Common::AbstractModel
        # @param EnvVars: <p>环境变量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnvVars: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EnvVars, :RequestId

        def initialize(envvars=nil, requestid=nil)
          @EnvVars = envvars
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['EnvVars'].nil?
            @EnvVars = []
            params['EnvVars'].each do |i|
              envvar_tmp = EnvVar.new
              envvar_tmp.deserialize(i)
              @EnvVars << envvar_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeProjects请求参数结构体
      class DescribeProjectsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param Offset: <p>页码偏移，从 0 开始。后端跳过 Offset * Limit 条</p>
        # @type Offset: Integer
        # @param Limit: <p>每页数量，最大 100</p>
        # @type Limit: Integer
        # @param Filters: <p>过滤条件。Name 取值 ProjectId、Name、Status、Provider</p>
        # @type Filters: Array
        # @param ProjectIds: <p>按项目 ID 查询</p>
        # @type ProjectIds: Array
        # @param OrderBy: <p>排序字段。CreatedOn、ModifiedOn。默认 CreatedOn</p>
        # @type OrderBy: String
        # @param OrderType: <p>排序方向。Asc、Desc、ASC、DESC。默认 DESC</p>
        # @type OrderType: String
        # @param Source: <p>来源。drop 时只返回 Upload 项目</p>
        # @type Source: String
        # @param Query: <p>按项目名称模糊搜索</p>
        # @type Query: String

        attr_accessor :ZoneId, :Offset, :Limit, :Filters, :ProjectIds, :OrderBy, :OrderType, :Source, :Query

        def initialize(zoneid=nil, offset=nil, limit=nil, filters=nil, projectids=nil, orderby=nil, ordertype=nil, source=nil, query=nil)
          @ZoneId = zoneid
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @ProjectIds = projectids
          @OrderBy = orderby
          @OrderType = ordertype
          @Source = source
          @Query = query
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              projectfilter_tmp = ProjectFilter.new
              projectfilter_tmp.deserialize(i)
              @Filters << projectfilter_tmp
            end
          end
          @ProjectIds = params['ProjectIds']
          @OrderBy = params['OrderBy']
          @OrderType = params['OrderType']
          @Source = params['Source']
          @Query = params['Query']
        end
      end

      # DescribeProjects返回参数结构体
      class DescribeProjectsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param Projects: <p>项目列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Projects: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Projects, :RequestId

        def initialize(totalcount=nil, projects=nil, requestid=nil)
          @TotalCount = totalcount
          @Projects = projects
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Projects'].nil?
            @Projects = []
            params['Projects'].each do |i|
              project_tmp = Project.new
              project_tmp.deserialize(i)
              @Projects << project_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTimingFunctionAnalysisData请求参数结构体
      class DescribeTimingFunctionAnalysisDataRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param StartTime: <p>开始时间，ISO 8601 带时区</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间，ISO 8601 带时区</p>
        # @type EndTime: String
        # @param Interval: <p>时间粒度：min、5min、hour、day</p>
        # @type Interval: String
        # @param MetricNames: <p>指标名列表：function_requestCount、function_cpuCostTime、function_wallClockTime 及 p50/p90/p99 分位指标</p>
        # @type MetricNames: Array
        # @param Filters: <p>过滤条件列表</p>
        # @type Filters: Array
        # @param Area: <p>统计地域：global、mainland、overseas</p>
        # @type Area: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param Env: <p>部署环境 slug</p>
        # @type Env: String
        # @param Hosts: <p>指定域名列表</p>
        # @type Hosts: Array

        attr_accessor :ZoneId, :StartTime, :EndTime, :Interval, :MetricNames, :Filters, :Area, :ProjectId, :Env, :Hosts

        def initialize(zoneid=nil, starttime=nil, endtime=nil, interval=nil, metricnames=nil, filters=nil, area=nil, projectid=nil, env=nil, hosts=nil)
          @ZoneId = zoneid
          @StartTime = starttime
          @EndTime = endtime
          @Interval = interval
          @MetricNames = metricnames
          @Filters = filters
          @Area = area
          @ProjectId = projectid
          @Env = env
          @Hosts = hosts
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Interval = params['Interval']
          @MetricNames = params['MetricNames']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              analysisfilter_tmp = AnalysisFilter.new
              analysisfilter_tmp.deserialize(i)
              @Filters << analysisfilter_tmp
            end
          end
          @Area = params['Area']
          @ProjectId = params['ProjectId']
          @Env = params['Env']
          @Hosts = params['Hosts']
        end
      end

      # DescribeTimingFunctionAnalysisData返回参数结构体
      class DescribeTimingFunctionAnalysisDataResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>边缘函数时序数据列表</p>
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
              l7analysisdataitem_tmp = L7AnalysisDataItem.new
              l7analysisdataitem_tmp.deserialize(i)
              @Data << l7analysisdataitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTimingFunctionRequestCountData请求参数结构体
      class DescribeTimingFunctionRequestCountDataRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param StartTime: <p>开始时间，ISO 8601 带时区</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间，ISO 8601 带时区</p>
        # @type EndTime: String
        # @param Interval: <p>时间粒度：min、5min、hour、day</p>
        # @type Interval: String
        # @param Area: <p>统计地域：global、mainland、overseas</p>
        # @type Area: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param Env: <p>部署环境 slug</p>
        # @type Env: String
        # @param Hosts: <p>指定域名列表</p>
        # @type Hosts: Array

        attr_accessor :ZoneId, :StartTime, :EndTime, :Interval, :Area, :ProjectId, :Env, :Hosts

        def initialize(zoneid=nil, starttime=nil, endtime=nil, interval=nil, area=nil, projectid=nil, env=nil, hosts=nil)
          @ZoneId = zoneid
          @StartTime = starttime
          @EndTime = endtime
          @Interval = interval
          @Area = area
          @ProjectId = projectid
          @Env = env
          @Hosts = hosts
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Interval = params['Interval']
          @Area = params['Area']
          @ProjectId = params['ProjectId']
          @Env = params['Env']
          @Hosts = params['Hosts']
        end
      end

      # DescribeTimingFunctionRequestCountData返回参数结构体
      class DescribeTimingFunctionRequestCountDataResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>总请求数/执行成功/执行异常三条曲线</p>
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
              groupedtypevalueitem_tmp = GroupedTypeValueItem.new
              groupedtypevalueitem_tmp.deserialize(i)
              @Data << groupedtypevalueitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTimingL7StatusCategoryData请求参数结构体
      class DescribeTimingL7StatusCategoryDataRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param StartTime: <p>开始时间，ISO 8601 带时区</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间，ISO 8601 带时区</p>
        # @type EndTime: String
        # @param Interval: <p>时间粒度：min、5min、hour、day</p>
        # @type Interval: String
        # @param Filters: <p>过滤条件列表</p>
        # @type Filters: Array
        # @param Area: <p>统计地域：global、mainland、overseas</p>
        # @type Area: String
        # @param ProjectId: <p>项目 ID，按单项目过滤</p>
        # @type ProjectId: String
        # @param Env: <p>部署环境 slug</p>
        # @type Env: String
        # @param Hosts: <p>指定域名列表（优先于 ProjectId 自动查域名）</p>
        # @type Hosts: Array

        attr_accessor :ZoneId, :StartTime, :EndTime, :Interval, :Filters, :Area, :ProjectId, :Env, :Hosts

        def initialize(zoneid=nil, starttime=nil, endtime=nil, interval=nil, filters=nil, area=nil, projectid=nil, env=nil, hosts=nil)
          @ZoneId = zoneid
          @StartTime = starttime
          @EndTime = endtime
          @Interval = interval
          @Filters = filters
          @Area = area
          @ProjectId = projectid
          @Env = env
          @Hosts = hosts
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Interval = params['Interval']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              analysisfilter_tmp = AnalysisFilter.new
              analysisfilter_tmp.deserialize(i)
              @Filters << analysisfilter_tmp
            end
          end
          @Area = params['Area']
          @ProjectId = params['ProjectId']
          @Env = params['Env']
          @Hosts = params['Hosts']
        end
      end

      # DescribeTimingL7StatusCategoryData返回参数结构体
      class DescribeTimingL7StatusCategoryDataResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>按状态码分类的 5 条时序曲线</p>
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
              groupedtypevalueitem_tmp = GroupedTypeValueItem.new
              groupedtypevalueitem_tmp.deserialize(i)
              @Data << groupedtypevalueitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeZoneCustomDomains请求参数结构体
      class DescribeZoneCustomDomainsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param CustomDomains: <p>只查询这些域名。不传则返回项目下的域名</p>
        # @type CustomDomains: Array

        attr_accessor :ZoneId, :ProjectId, :CustomDomains

        def initialize(zoneid=nil, projectid=nil, customdomains=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @CustomDomains = customdomains
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          unless params['CustomDomains'].nil?
            @CustomDomains = []
            params['CustomDomains'].each do |i|
              customdomaininput_tmp = CustomDomainInput.new
              customdomaininput_tmp.deserialize(i)
              @CustomDomains << customdomaininput_tmp
            end
          end
        end
      end

      # DescribeZoneCustomDomains返回参数结构体
      class DescribeZoneCustomDomainsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param PagesDomains: <p>域名列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PagesDomains: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :PagesDomains, :RequestId

        def initialize(totalcount=nil, pagesdomains=nil, requestid=nil)
          @TotalCount = totalcount
          @PagesDomains = pagesdomains
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['PagesDomains'].nil?
            @PagesDomains = []
            params['PagesDomains'].each do |i|
              zonedomain_tmp = ZoneDomain.new
              zonedomain_tmp.deserialize(i)
              @PagesDomains << zonedomain_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeZoneL7AnalysisData请求参数结构体
      class DescribeZoneL7AnalysisDataRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param StartTime: <p>开始时间，ISO 8601 带时区，如 2026-12-08T15:00:00+08:00；跨度上限 32 天</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间，ISO 8601 带时区</p>
        # @type EndTime: String
        # @param Interval: <p>时间粒度：min、5min、hour、day</p>
        # @type Interval: String
        # @param MetricNames: <p>指标名列表，如 l7Flow_flux、l7Flow_request、l7Flow_bandwidth</p>
        # @type MetricNames: Array

        attr_accessor :ZoneId, :StartTime, :EndTime, :Interval, :MetricNames

        def initialize(zoneid=nil, starttime=nil, endtime=nil, interval=nil, metricnames=nil)
          @ZoneId = zoneid
          @StartTime = starttime
          @EndTime = endtime
          @Interval = interval
          @MetricNames = metricnames
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Interval = params['Interval']
          @MetricNames = params['MetricNames']
        end
      end

      # DescribeZoneL7AnalysisData返回参数结构体
      class DescribeZoneL7AnalysisDataResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>L7 访问时序数据列表</p>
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
              l7analysisdataitem_tmp = L7AnalysisDataItem.new
              l7analysisdataitem_tmp.deserialize(i)
              @Data << l7analysisdataitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DNS 归属校验记录
      class DnsVerification < TencentCloud::Common::AbstractModel
        # @param RecordType: <p>记录类型，TXT</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RecordType: String
        # @param Subdomain: <p>主机记录</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Subdomain: String
        # @param RecordValue: <p>记录值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RecordValue: String

        attr_accessor :RecordType, :Subdomain, :RecordValue

        def initialize(recordtype=nil, subdomain=nil, recordvalue=nil)
          @RecordType = recordtype
          @Subdomain = subdomain
          @RecordValue = recordvalue
        end

        def deserialize(params)
          @RecordType = params['RecordType']
          @Subdomain = params['Subdomain']
          @RecordValue = params['RecordValue']
        end
      end

      # 环境变量。Env 缺省或空数组表示全局，写入时展开为项目当前全部环境
      class EnvVar < TencentCloud::Common::AbstractModel
        # @param Key: <p>变量名，最长 255</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Value: <p>变量值，最长 1000</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: String
        # @param Id: <p>变量 ID。创建时不传</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: Integer
        # @param Comment: <p>备注，最长 255</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Comment: String
        # @param Env: <p>生效环境 slug，例如 Production、Preview。同 Key 的多行环境不能重叠</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Env: Array

        attr_accessor :Key, :Value, :Id, :Comment, :Env

        def initialize(key=nil, value=nil, id=nil, comment=nil, env=nil)
          @Key = key
          @Value = value
          @Id = id
          @Comment = comment
          @Env = env
        end

        def deserialize(params)
          @Key = params['Key']
          @Value = params['Value']
          @Id = params['Id']
          @Comment = params['Comment']
          @Env = params['Env']
        end
      end

      # 环境
      class Environment < TencentCloud::Common::AbstractModel
        # @param Slug: <p>环境标识，创建后不可改</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Slug: String
        # @param Name: <p>环境名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Type: <p>Production、Preview、Custom</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Branches: <p>关联分支，支持通配</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Branches: Array
        # @param AutoDeploy: <p>是否自动部署。Production 恒为 true</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoDeploy: Boolean
        # @param CustomDomains: <p>绑定的自定义域名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomDomains: Array
        # @param EnvVars: <p>环境变量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnvVars: Array
        # @param CreatedOn: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedOn: String
        # @param ModifiedOn: <p>更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifiedOn: String

        attr_accessor :Slug, :Name, :Type, :Branches, :AutoDeploy, :CustomDomains, :EnvVars, :CreatedOn, :ModifiedOn

        def initialize(slug=nil, name=nil, type=nil, branches=nil, autodeploy=nil, customdomains=nil, envvars=nil, createdon=nil, modifiedon=nil)
          @Slug = slug
          @Name = name
          @Type = type
          @Branches = branches
          @AutoDeploy = autodeploy
          @CustomDomains = customdomains
          @EnvVars = envvars
          @CreatedOn = createdon
          @ModifiedOn = modifiedon
        end

        def deserialize(params)
          @Slug = params['Slug']
          @Name = params['Name']
          @Type = params['Type']
          @Branches = params['Branches']
          @AutoDeploy = params['AutoDeploy']
          @CustomDomains = params['CustomDomains']
          unless params['EnvVars'].nil?
            @EnvVars = []
            params['EnvVars'].each do |i|
              environmentenvvar_tmp = EnvironmentEnvVar.new
              environmentenvvar_tmp.deserialize(i)
              @EnvVars << environmentenvvar_tmp
            end
          end
          @CreatedOn = params['CreatedOn']
          @ModifiedOn = params['ModifiedOn']
        end
      end

      # 环境上的变量
      class EnvironmentEnvVar < TencentCloud::Common::AbstractModel
        # @param Id: <p>变量 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: Integer
        # @param Key: <p>变量名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Value: <p>变量值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: String
        # @param Comment: <p>备注</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Comment: String
        # @param Env: <p>生效环境 slug</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Env: Array

        attr_accessor :Id, :Key, :Value, :Comment, :Env

        def initialize(id=nil, key=nil, value=nil, comment=nil, env=nil)
          @Id = id
          @Key = key
          @Value = value
          @Comment = comment
          @Env = env
        end

        def deserialize(params)
          @Id = params['Id']
          @Key = params['Key']
          @Value = params['Value']
          @Comment = params['Comment']
          @Env = params['Env']
        end
      end

      # 环境专属环境变量
      class EnvironmentVariableInput < TencentCloud::Common::AbstractModel
        # @param Id: <p>环境变量 ID。仅 ModifyEnvironment 使用：传入已有变量的 ID 表示按 ID 修改该变量（可改 Key）；CreateEnvironment 忽略此字段</p>
        # @type Id: Integer
        # @param Key: <p>变量名，最长 255 个字符，同一请求内不可重复</p>
        # @type Key: String
        # @param Value: <p>变量值，最长 1000 个字符</p>
        # @type Value: String
        # @param Comment: <p>备注，最长 255 个字符</p>
        # @type Comment: String

        attr_accessor :Id, :Key, :Value, :Comment

        def initialize(id=nil, key=nil, value=nil, comment=nil)
          @Id = id
          @Key = key
          @Value = value
          @Comment = comment
        end

        def deserialize(params)
          @Id = params['Id']
          @Key = params['Key']
          @Value = params['Value']
          @Comment = params['Comment']
        end
      end

      # 事件订阅详情
      class EventSubscription < TencentCloud::Common::AbstractModel
        # @param SubscriptionId: <p>订阅 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubscriptionId: String
        # @param ZoneId: <p>站点 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ZoneId: String
        # @param ProjectIds: <p>订阅的项目 ID 列表；为 null 表示订阅站点下全部项目</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectIds: Array
        # @param EventTypes: <p>订阅的事件类型列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EventTypes: Array
        # @param NotificationType: <p>通知方式：webhook（Webhook 推送）、internal（站内信）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NotificationType: String
        # @param TargetUrl: <p>Webhook 推送地址；非 webhook 方式为 null</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetUrl: String
        # @param IsActive: <p>是否启用</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsActive: Boolean
        # @param CreatedAt: <p>创建时间，ISO 8601 格式（UTC）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedAt: String
        # @param UpdatedAt: <p>更新时间，ISO 8601 格式（UTC）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdatedAt: String

        attr_accessor :SubscriptionId, :ZoneId, :ProjectIds, :EventTypes, :NotificationType, :TargetUrl, :IsActive, :CreatedAt, :UpdatedAt

        def initialize(subscriptionid=nil, zoneid=nil, projectids=nil, eventtypes=nil, notificationtype=nil, targeturl=nil, isactive=nil, createdat=nil, updatedat=nil)
          @SubscriptionId = subscriptionid
          @ZoneId = zoneid
          @ProjectIds = projectids
          @EventTypes = eventtypes
          @NotificationType = notificationtype
          @TargetUrl = targeturl
          @IsActive = isactive
          @CreatedAt = createdat
          @UpdatedAt = updatedat
        end

        def deserialize(params)
          @SubscriptionId = params['SubscriptionId']
          @ZoneId = params['ZoneId']
          @ProjectIds = params['ProjectIds']
          @EventTypes = params['EventTypes']
          @NotificationType = params['NotificationType']
          @TargetUrl = params['TargetUrl']
          @IsActive = params['IsActive']
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
        end
      end

      # ExecuteDatabaseStatement请求参数结构体
      class ExecuteDatabaseStatementRequest < TencentCloud::Common::AbstractModel
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID，数据库必须处于 READY 状态。</p>
        # @type DatabaseId: String
        # @param Scope: <p>仅支持 ADMIN，兼容历史小写 admin。</p>
        # @type Scope: String
        # @param SQL: <p>待执行 SQL，最长 10000 字符；控制台代执行，每条 15 秒、最多返回 200 行。</p>
        # @type SQL: String
        # @param Parameters: <p>绑定参数，JSON 数组字符串。使用时仅允许一条 SQL。</p>
        # @type Parameters: String
        # @param ZoneId: <p>工作空间 ID，必须属于当前账号。</p>
        # @type ZoneId: String

        attr_accessor :DatabaseId, :Scope, :SQL, :Parameters, :ZoneId

        def initialize(databaseid=nil, scope=nil, sql=nil, parameters=nil, zoneid=nil)
          @DatabaseId = databaseid
          @Scope = scope
          @SQL = sql
          @Parameters = parameters
          @ZoneId = zoneid
        end

        def deserialize(params)
          @DatabaseId = params['DatabaseId']
          @Scope = params['Scope']
          @SQL = params['SQL']
          @Parameters = params['Parameters']
          @ZoneId = params['ZoneId']
        end
      end

      # ExecuteDatabaseStatement返回参数结构体
      class ExecuteDatabaseStatementResponse < TencentCloud::Common::AbstractModel
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID。</p>
        # @type DatabaseId: String
        # @param Scope: <p>实际执行范围，回显 ADMIN。</p>
        # @type Scope: String
        # @param Command: <p>最后一条语句的 PostgreSQL 命令标签。</p>
        # @type Command: String
        # @param RowCount: <p>最后一条语句影响或返回的行数。</p>
        # @type RowCount: Integer
        # @param Rows: <p>最后一条语句的行结果，JSON 数组字符串。</p>
        # @type Rows: String
        # @param Truncated: <p>最后一条语句的结果是否截断。</p>
        # @type Truncated: Boolean
        # @param Results: <p>逐条结果的 JSON 数组字符串；解码后的 Rows 是数组。</p>
        # @type Results: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DatabaseId, :Scope, :Command, :RowCount, :Rows, :Truncated, :Results, :RequestId

        def initialize(databaseid=nil, scope=nil, command=nil, rowcount=nil, rows=nil, truncated=nil, results=nil, requestid=nil)
          @DatabaseId = databaseid
          @Scope = scope
          @Command = command
          @RowCount = rowcount
          @Rows = rows
          @Truncated = truncated
          @Results = results
          @RequestId = requestid
        end

        def deserialize(params)
          @DatabaseId = params['DatabaseId']
          @Scope = params['Scope']
          @Command = params['Command']
          @RowCount = params['RowCount']
          @Rows = params['Rows']
          @Truncated = params['Truncated']
          @Results = params['Results']
          @RequestId = params['RequestId']
        end
      end

      # 文件归属校验信息
      class FileVerification < TencentCloud::Common::AbstractModel
        # @param Path: <p>校验文件路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Path: String
        # @param Content: <p>校验文件内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Content: String

        attr_accessor :Path, :Content

        def initialize(path=nil, content=nil)
          @Path = path
          @Content = content
        end

        def deserialize(params)
          @Path = params['Path']
          @Content = params['Content']
        end
      end

      # 强制 HTTPS 跳转
      class ForceRedirectConfig < TencentCloud::Common::AbstractModel
        # @param Switch: on 或 off
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Switch: String
        # @param RedirectStatusCode: 301、302、307、308
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RedirectStatusCode: Integer

        attr_accessor :Switch, :RedirectStatusCode

        def initialize(switch=nil, redirectstatuscode=nil)
          @Switch = switch
          @RedirectStatusCode = redirectstatuscode
        end

        def deserialize(params)
          @Switch = params['Switch']
          @RedirectStatusCode = params['RedirectStatusCode']
        end
      end

      # 分组时序曲线（如状态码分类或执行状态）
      class GroupedTypeValueItem < TencentCloud::Common::AbstractModel
        # @param Type: <p>分组标识，如 1XX~5XX 或 total/ok/exception</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Legend: <p>曲线图例名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Legend: String
        # @param TypeValue: <p>该分组下的指标时序列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TypeValue: Array

        attr_accessor :Type, :Legend, :TypeValue

        def initialize(type=nil, legend=nil, typevalue=nil)
          @Type = type
          @Legend = legend
          @TypeValue = typevalue
        end

        def deserialize(params)
          @Type = params['Type']
          @Legend = params['Legend']
          unless params['TypeValue'].nil?
            @TypeValue = []
            params['TypeValue'].each do |i|
              metrictypevalue_tmp = MetricTypeValue.new
              metrictypevalue_tmp.deserialize(i)
              @TypeValue << metrictypevalue_tmp
            end
          end
        end
      end

      # HSTS 配置
      class HstsConfig < TencentCloud::Common::AbstractModel
        # @param Switch: on 或 off
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Switch: String
        # @param MaxAge: 有效期，秒
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxAge: Integer
        # @param IncludeSubDomains: on 或 off
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IncludeSubDomains: String
        # @param Preload: on 或 off
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Preload: String

        attr_accessor :Switch, :MaxAge, :IncludeSubDomains, :Preload

        def initialize(switch=nil, maxage=nil, includesubdomains=nil, preload=nil)
          @Switch = switch
          @MaxAge = maxage
          @IncludeSubDomains = includesubdomains
          @Preload = preload
        end

        def deserialize(params)
          @Switch = params['Switch']
          @MaxAge = params['MaxAge']
          @IncludeSubDomains = params['IncludeSubDomains']
          @Preload = params['Preload']
        end
      end

      # KV 命名空间与项目的绑定关系
      class KVBindingItem < TencentCloud::Common::AbstractModel
        # @param NamespaceId: <p>命名空间 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NamespaceId: String
        # @param ProjectId: <p>项目 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectId: String
        # @param VarName: <p>项目中绑定此命名空间的变量名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VarName: String

        attr_accessor :NamespaceId, :ProjectId, :VarName

        def initialize(namespaceid=nil, projectid=nil, varname=nil)
          @NamespaceId = namespaceid
          @ProjectId = projectid
          @VarName = varname
        end

        def deserialize(params)
          @NamespaceId = params['NamespaceId']
          @ProjectId = params['ProjectId']
          @VarName = params['VarName']
        end
      end

      # KV 命名空间元数据
      class KVNamespaceItem < TencentCloud::Common::AbstractModel
        # @param NamespaceId: <p>命名空间 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NamespaceId: String
        # @param Name: <p>命名空间名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String

        attr_accessor :NamespaceId, :Name

        def initialize(namespaceid=nil, name=nil)
          @NamespaceId = namespaceid
          @Name = name
        end

        def deserialize(params)
          @NamespaceId = params['NamespaceId']
          @Name = params['Name']
        end
      end

      # L7 或边缘函数时序数据块
      class L7AnalysisDataItem < TencentCloud::Common::AbstractModel
        # @param TypeValue: <p>各指标时序数据列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TypeValue: Array

        attr_accessor :TypeValue

        def initialize(typevalue=nil)
          @TypeValue = typevalue
        end

        def deserialize(params)
          unless params['TypeValue'].nil?
            @TypeValue = []
            params['TypeValue'].each do |i|
              metrictypevalue_tmp = MetricTypeValue.new
              metrictypevalue_tmp.deserialize(i)
              @TypeValue << metrictypevalue_tmp
            end
          end
        end
      end

      # 单指标时序与汇总统计
      class MetricTypeValue < TencentCloud::Common::AbstractModel
        # @param MetricName: <p>指标名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetricName: String
        # @param Sum: <p>区间累计值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Sum: Float
        # @param Max: <p>区间最大值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Max: Float
        # @param Avg: <p>区间均值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Avg: Float
        # @param Detail: <p>时序明细点</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Detail: Array

        attr_accessor :MetricName, :Sum, :Max, :Avg, :Detail

        def initialize(metricname=nil, sum=nil, max=nil, avg=nil, detail=nil)
          @MetricName = metricname
          @Sum = sum
          @Max = max
          @Avg = avg
          @Detail = detail
        end

        def deserialize(params)
          @MetricName = params['MetricName']
          @Sum = params['Sum']
          @Max = params['Max']
          @Avg = params['Avg']
          unless params['Detail'].nil?
            @Detail = []
            params['Detail'].each do |i|
              timingdetail_tmp = TimingDetail.new
              timingdetail_tmp.deserialize(i)
              @Detail << timingdetail_tmp
            end
          end
        end
      end

      # 平台中间件
      class MiddlewareScript < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>工作空间ID。</p>
        # @type ZoneId: String
        # @param FileName: <p>中间件文件名。</p>
        # @type FileName: String
        # @param FileSize: <p>中间件文件大小。</p>
        # @type FileSize: Integer
        # @param ModifiedOn: <p>最后一次上传时间。</p>
        # @type ModifiedOn: String
        # @param Published: <p>中间件生效状态。</p>
        # @type Published: Boolean

        attr_accessor :ZoneId, :FileName, :FileSize, :ModifiedOn, :Published

        def initialize(zoneid=nil, filename=nil, filesize=nil, modifiedon=nil, published=nil)
          @ZoneId = zoneid
          @FileName = filename
          @FileSize = filesize
          @ModifiedOn = modifiedon
          @Published = published
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @FileName = params['FileName']
          @FileSize = params['FileSize']
          @ModifiedOn = params['ModifiedOn']
          @Published = params['Published']
        end
      end

      # ModifyDatabaseBinding请求参数结构体
      class ModifyDatabaseBindingRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>工作空间 ID，必须属于当前账号。</p><p>Makers 站点 ID。站点守卫用来确认站点属于当前账号</p>
        # @type ZoneId: String
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID。</p><p>库 ID</p>
        # @type DatabaseId: String
        # @param ProjectId: <p>项目 ID。</p><p>项目 ID</p>
        # @type ProjectId: String
        # @param Alias: <p>环境变量前缀，以字母开头，仅含字母、数字和下划线，最长 63 个字符；同一项目内唯一。</p><p>新的环境变量前缀。^[A-Za-z][A-Za-z0-9_]{0,62}$，同一项目内唯一</p>
        # @type Alias: String

        attr_accessor :ZoneId, :DatabaseId, :ProjectId, :Alias

        def initialize(zoneid=nil, databaseid=nil, projectid=nil, _alias=nil)
          @ZoneId = zoneid
          @DatabaseId = databaseid
          @ProjectId = projectid
          @Alias = _alias
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @DatabaseId = params['DatabaseId']
          @ProjectId = params['ProjectId']
          @Alias = params['Alias']
        end
      end

      # ModifyDatabaseBinding返回参数结构体
      class ModifyDatabaseBindingResponse < TencentCloud::Common::AbstractModel
        # @param BindingId: <p>绑定记录 ID，以 pgbind- 开头。</p><p>绑定记录 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BindingId: String
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID。</p><p>库 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseId: String
        # @param ProjectId: <p>项目 ID。</p><p>项目 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectId: String
        # @param Alias: <p>绑定的环境变量前缀。</p><p>别名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Alias: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BindingId, :DatabaseId, :ProjectId, :Alias, :RequestId

        def initialize(bindingid=nil, databaseid=nil, projectid=nil, _alias=nil, requestid=nil)
          @BindingId = bindingid
          @DatabaseId = databaseid
          @ProjectId = projectid
          @Alias = _alias
          @RequestId = requestid
        end

        def deserialize(params)
          @BindingId = params['BindingId']
          @DatabaseId = params['DatabaseId']
          @ProjectId = params['ProjectId']
          @Alias = params['Alias']
          @RequestId = params['RequestId']
        end
      end

      # ModifyDomainHttpConfig请求参数结构体
      class ModifyDomainHttpConfigRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param Domain: <p>要修改 HTTP 配置的域名</p>
        # @type Domain: String
        # @param Ipv6: <p>IPv6 开关</p>
        # @type Ipv6: :class:`Tencentcloud::Makers.v20261113.models.SwitchConfig`
        # @param Http2: <p>HTTP/2 开关</p>
        # @type Http2: :class:`Tencentcloud::Makers.v20261113.models.SwitchConfig`
        # @param OcspStapling: <p>OCSP 装订开关</p>
        # @type OcspStapling: :class:`Tencentcloud::Makers.v20261113.models.SwitchConfig`
        # @param ForceRedirect: <p>强制 HTTPS 跳转</p>
        # @type ForceRedirect: :class:`Tencentcloud::Makers.v20261113.models.ForceRedirectConfig`
        # @param Hsts: <p>HSTS 配置</p>
        # @type Hsts: :class:`Tencentcloud::Makers.v20261113.models.HstsConfig`

        attr_accessor :ZoneId, :Domain, :Ipv6, :Http2, :OcspStapling, :ForceRedirect, :Hsts

        def initialize(zoneid=nil, domain=nil, ipv6=nil, http2=nil, ocspstapling=nil, forceredirect=nil, hsts=nil)
          @ZoneId = zoneid
          @Domain = domain
          @Ipv6 = ipv6
          @Http2 = http2
          @OcspStapling = ocspstapling
          @ForceRedirect = forceredirect
          @Hsts = hsts
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @Domain = params['Domain']
          unless params['Ipv6'].nil?
            @Ipv6 = SwitchConfig.new
            @Ipv6.deserialize(params['Ipv6'])
          end
          unless params['Http2'].nil?
            @Http2 = SwitchConfig.new
            @Http2.deserialize(params['Http2'])
          end
          unless params['OcspStapling'].nil?
            @OcspStapling = SwitchConfig.new
            @OcspStapling.deserialize(params['OcspStapling'])
          end
          unless params['ForceRedirect'].nil?
            @ForceRedirect = ForceRedirectConfig.new
            @ForceRedirect.deserialize(params['ForceRedirect'])
          end
          unless params['Hsts'].nil?
            @Hsts = HstsConfig.new
            @Hsts.deserialize(params['Hsts'])
          end
        end
      end

      # ModifyDomainHttpConfig返回参数结构体
      class ModifyDomainHttpConfigResponse < TencentCloud::Common::AbstractModel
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

      # ModifyEnvironment请求参数结构体
      class ModifyEnvironmentRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param Slug: <p>要修改的环境标识（不区分大小写），内置环境为 Production、Preview</p>
        # @type Slug: String
        # @param Name: <p>环境名称，2~32 个字符；内置环境不允许修改</p>
        # @type Name: String
        # @param Branches: <p>关联的 Git 分支规则列表，支持 glob 通配符，单条最长 255 个字符；传入即整体替换，不能与项目内其他环境重叠</p>
        # @type Branches: Array
        # @param AutoDeploy: <p>推送关联分支时是否自动部署；对 Production 环境不生效</p>
        # @type AutoDeploy: Boolean
        # @param EnvVars: <p>环境专属环境变量。不传则保持不变；传入（包括空数组）则全量替换：未出现在列表中的变量会被删除，新 Key 会新增</p>
        # @type EnvVars: Array

        attr_accessor :ZoneId, :ProjectId, :Slug, :Name, :Branches, :AutoDeploy, :EnvVars

        def initialize(zoneid=nil, projectid=nil, slug=nil, name=nil, branches=nil, autodeploy=nil, envvars=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @Slug = slug
          @Name = name
          @Branches = branches
          @AutoDeploy = autodeploy
          @EnvVars = envvars
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          @Slug = params['Slug']
          @Name = params['Name']
          @Branches = params['Branches']
          @AutoDeploy = params['AutoDeploy']
          unless params['EnvVars'].nil?
            @EnvVars = []
            params['EnvVars'].each do |i|
              environmentvariableinput_tmp = EnvironmentVariableInput.new
              environmentvariableinput_tmp.deserialize(i)
              @EnvVars << environmentvariableinput_tmp
            end
          end
        end
      end

      # ModifyEnvironment返回参数结构体
      class ModifyEnvironmentResponse < TencentCloud::Common::AbstractModel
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

      # ModifyEventSubscriptions请求参数结构体
      class ModifyEventSubscriptionsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param SubscriptionId: <p>要修改的订阅 ID，即 CreateEventSubscriptions / DescribeEventSubscriptions 返回的 SubscriptionId</p>
        # @type SubscriptionId: String
        # @param ProjectIds: <p>订阅的项目 ID 列表，单个 ID 长度 6~64。传入即整体替换，不传则保持不变</p>
        # @type ProjectIds: Array
        # @param EventTypes: <p>订阅的事件类型列表，传入时至少 1 个，整体替换；不传则保持不变。取值：deployment.created（部署创建）、deployment.building（部署构建中）、deployment.succeeded（部署成功）、deployment.failed（部署失败）、deployment.promoted（部署发布）、project.created（项目创建）、project.deleted（项目删除）、project.updated（项目更新）、domain.added（域名添加）、domain.verified（域名验证通过）、domain.ssl.issued（域名证书签发）</p>
        # @type EventTypes: Array
        # @param TargetUrl: <p>Webhook 推送地址，最长 500 个字符；不传则保持不变</p>
        # @type TargetUrl: String
        # @param WebhookToken: <p>Webhook 鉴权 Token，长度 8~128；不传则保持不变</p>
        # @type WebhookToken: String
        # @param IsActive: <p>是否启用订阅；不传则保持不变</p>
        # @type IsActive: Boolean

        attr_accessor :ZoneId, :SubscriptionId, :ProjectIds, :EventTypes, :TargetUrl, :WebhookToken, :IsActive

        def initialize(zoneid=nil, subscriptionid=nil, projectids=nil, eventtypes=nil, targeturl=nil, webhooktoken=nil, isactive=nil)
          @ZoneId = zoneid
          @SubscriptionId = subscriptionid
          @ProjectIds = projectids
          @EventTypes = eventtypes
          @TargetUrl = targeturl
          @WebhookToken = webhooktoken
          @IsActive = isactive
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @SubscriptionId = params['SubscriptionId']
          @ProjectIds = params['ProjectIds']
          @EventTypes = params['EventTypes']
          @TargetUrl = params['TargetUrl']
          @WebhookToken = params['WebhookToken']
          @IsActive = params['IsActive']
        end
      end

      # ModifyEventSubscriptions返回参数结构体
      class ModifyEventSubscriptionsResponse < TencentCloud::Common::AbstractModel
        # @param SubscriptionId: <p>被修改的订阅 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubscriptionId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SubscriptionId, :RequestId

        def initialize(subscriptionid=nil, requestid=nil)
          @SubscriptionId = subscriptionid
          @RequestId = requestid
        end

        def deserialize(params)
          @SubscriptionId = params['SubscriptionId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyPlatformMiddlewareEnvs请求参数结构体
      class ModifyPlatformMiddlewareEnvsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: 站点 ID，须显式指定，至少包含一个非空白字符。
        # @type ZoneId: String
        # @param Envs: 完整目标环境变量列表，最多 64 项；传空数组清空全部变量。
        # @type Envs: Array

        attr_accessor :ZoneId, :Envs

        def initialize(zoneid=nil, envs=nil)
          @ZoneId = zoneid
          @Envs = envs
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          unless params['Envs'].nil?
            @Envs = []
            params['Envs'].each do |i|
              platformmiddlewareenvitem_tmp = PlatformMiddlewareEnvItem.new
              platformmiddlewareenvitem_tmp.deserialize(i)
              @Envs << platformmiddlewareenvitem_tmp
            end
          end
        end
      end

      # ModifyPlatformMiddlewareEnvs返回参数结构体
      class ModifyPlatformMiddlewareEnvsResponse < TencentCloud::Common::AbstractModel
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

      # ModifyPlatformMiddlewareKvBinds请求参数结构体
      class ModifyPlatformMiddlewareKvBindsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>站点 ID，须显式指定，至少包含一个非空白字符。</p>
        # @type ZoneId: String
        # @param Binds: <p>完整目标绑定列表；传空数组清空全部绑定。</p>
        # @type Binds: Array

        attr_accessor :ZoneId, :Binds

        def initialize(zoneid=nil, binds=nil)
          @ZoneId = zoneid
          @Binds = binds
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          unless params['Binds'].nil?
            @Binds = []
            params['Binds'].each do |i|
              platformmiddlewarekvbinditem_tmp = PlatformMiddlewareKvBindItem.new
              platformmiddlewarekvbinditem_tmp.deserialize(i)
              @Binds << platformmiddlewarekvbinditem_tmp
            end
          end
        end
      end

      # ModifyPlatformMiddlewareKvBinds返回参数结构体
      class ModifyPlatformMiddlewareKvBindsResponse < TencentCloud::Common::AbstractModel
        # @param Binds: <p>完整绑定列表。</p>
        # @type Binds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Binds, :RequestId

        def initialize(binds=nil, requestid=nil)
          @Binds = binds
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Binds'].nil?
            @Binds = []
            params['Binds'].each do |i|
              platformmiddlewarekvbind_tmp = PlatformMiddlewareKvBind.new
              platformmiddlewarekvbind_tmp.deserialize(i)
              @Binds << platformmiddlewarekvbind_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyPlatformMiddleware请求参数结构体
      class ModifyPlatformMiddlewareRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>工作空间ID。</p>
        # @type ZoneId: String
        # @param FileName: <p>上传的中间件文件名。</p>
        # @type FileName: String
        # @param SourceKey: <p>DescribePlatformMiddlewareToken 返回的 SourceKey。<br>调用此接口前请务必先使用上述接口查询COS临时秘钥后再将中间件内容传至平台COS桶。</p>
        # @type SourceKey: String

        attr_accessor :ZoneId, :FileName, :SourceKey

        def initialize(zoneid=nil, filename=nil, sourcekey=nil)
          @ZoneId = zoneid
          @FileName = filename
          @SourceKey = sourcekey
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @FileName = params['FileName']
          @SourceKey = params['SourceKey']
        end
      end

      # ModifyPlatformMiddleware返回参数结构体
      class ModifyPlatformMiddlewareResponse < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>工作空间ID。</p>
        # @type ZoneId: String
        # @param FileName: <p>上传的中间件文件名。</p>
        # @type FileName: String
        # @param FileSize: <p>文件大小。</p>
        # @type FileSize: Integer
        # @param ModifiedOn: <p>最后一次上传时间。</p>
        # @type ModifiedOn: String
        # @param Published: <p>平台中间件生效状态。</p><p>枚举值：</p><ul><li>true： 已生效</li><li>false： 未生效</li></ul>
        # @type Published: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ZoneId, :FileName, :FileSize, :ModifiedOn, :Published, :RequestId

        def initialize(zoneid=nil, filename=nil, filesize=nil, modifiedon=nil, published=nil, requestid=nil)
          @ZoneId = zoneid
          @FileName = filename
          @FileSize = filesize
          @ModifiedOn = modifiedon
          @Published = published
          @RequestId = requestid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @FileName = params['FileName']
          @FileSize = params['FileSize']
          @ModifiedOn = params['ModifiedOn']
          @Published = params['Published']
          @RequestId = params['RequestId']
        end
      end

      # ModifyProjectEnvs请求参数结构体
      class ModifyProjectEnvsRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param EnvVars: <p>要写入的环境变量</p>
        # @type EnvVars: Array

        attr_accessor :ZoneId, :ProjectId, :EnvVars

        def initialize(zoneid=nil, projectid=nil, envvars=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @EnvVars = envvars
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          unless params['EnvVars'].nil?
            @EnvVars = []
            params['EnvVars'].each do |i|
              envvar_tmp = EnvVar.new
              envvar_tmp.deserialize(i)
              @EnvVars << envvar_tmp
            end
          end
        end
      end

      # ModifyProjectEnvs返回参数结构体
      class ModifyProjectEnvsResponse < TencentCloud::Common::AbstractModel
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

      # ModifyProject请求参数结构体
      class ModifyProjectRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param Name: <p>项目名称</p>
        # @type Name: String
        # @param RootDir: <p>项目根目录</p>
        # @type RootDir: String
        # @param OutputDir: <p>构建产物目录</p>
        # @type OutputDir: String
        # @param BuildCmd: <p>构建命令</p>
        # @type BuildCmd: String
        # @param InstallCmd: <p>安装命令</p>
        # @type InstallCmd: String
        # @param Framework: <p>框架</p>
        # @type Framework: String
        # @param CoverUrl: <p>封面地址</p>
        # @type CoverUrl: String
        # @param NodeJsVersion: <p>Node.js 版本</p>
        # @type NodeJsVersion: String
        # @param BuildMachine: <p>构建规格</p><p>枚举值：</p><ul><li>standard： 4C6G，默认档，所有套餐可用</li><li>enhanced： 8C14G，专业版及以上可用；低配套餐声明时按 standard 处理并提示升级</li></ul>
        # @type BuildMachine: String

        attr_accessor :ZoneId, :ProjectId, :Name, :RootDir, :OutputDir, :BuildCmd, :InstallCmd, :Framework, :CoverUrl, :NodeJsVersion, :BuildMachine

        def initialize(zoneid=nil, projectid=nil, name=nil, rootdir=nil, outputdir=nil, buildcmd=nil, installcmd=nil, framework=nil, coverurl=nil, nodejsversion=nil, buildmachine=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @Name = name
          @RootDir = rootdir
          @OutputDir = outputdir
          @BuildCmd = buildcmd
          @InstallCmd = installcmd
          @Framework = framework
          @CoverUrl = coverurl
          @NodeJsVersion = nodejsversion
          @BuildMachine = buildmachine
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          @Name = params['Name']
          @RootDir = params['RootDir']
          @OutputDir = params['OutputDir']
          @BuildCmd = params['BuildCmd']
          @InstallCmd = params['InstallCmd']
          @Framework = params['Framework']
          @CoverUrl = params['CoverUrl']
          @NodeJsVersion = params['NodeJsVersion']
          @BuildMachine = params['BuildMachine']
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

      # ModifyZoneCustomDomainEnv请求参数结构体
      class ModifyZoneCustomDomainEnvRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param Env: <p>目标环境 slug</p>
        # @type Env: String

        attr_accessor :ZoneId, :ProjectId, :Domain, :Env

        def initialize(zoneid=nil, projectid=nil, domain=nil, env=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @Domain = domain
          @Env = env
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          @Domain = params['Domain']
          @Env = params['Env']
        end
      end

      # ModifyZoneCustomDomainEnv返回参数结构体
      class ModifyZoneCustomDomainEnvResponse < TencentCloud::Common::AbstractModel
        # @param Domain: <p>域名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Domain: String
        # @param Env: <p>切换后的环境 slug</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Env: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Domain, :Env, :RequestId

        def initialize(domain=nil, env=nil, requestid=nil)
          @Domain = domain
          @Env = env
          @RequestId = requestid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Env = params['Env']
          @RequestId = params['RequestId']
        end
      end

      # NS 归属校验信息。Makers 目前恒为 null
      class NsVerification < TencentCloud::Common::AbstractModel
        # @param NameServers: <p>NS 服务器</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NameServers: Array

        attr_accessor :NameServers

        def initialize(nameservers=nil)
          @NameServers = nameservers
        end

        def deserialize(params)
          @NameServers = params['NameServers']
        end
      end

      # 域名归属校验信息
      class OwnershipVerification < TencentCloud::Common::AbstractModel
        # @param DnsVerification: <p>DNS 校验</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DnsVerification: :class:`Tencentcloud::Makers.v20261113.models.DnsVerification`
        # @param FileVerification: <p>文件校验</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileVerification: :class:`Tencentcloud::Makers.v20261113.models.FileVerification`
        # @param NsVerification: <p>NS 校验</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NsVerification: :class:`Tencentcloud::Makers.v20261113.models.NsVerification`

        attr_accessor :DnsVerification, :FileVerification, :NsVerification

        def initialize(dnsverification=nil, fileverification=nil, nsverification=nil)
          @DnsVerification = dnsverification
          @FileVerification = fileverification
          @NsVerification = nsverification
        end

        def deserialize(params)
          unless params['DnsVerification'].nil?
            @DnsVerification = DnsVerification.new
            @DnsVerification.deserialize(params['DnsVerification'])
          end
          unless params['FileVerification'].nil?
            @FileVerification = FileVerification.new
            @FileVerification.deserialize(params['FileVerification'])
          end
          unless params['NsVerification'].nil?
            @NsVerification = NsVerification.new
            @NsVerification.deserialize(params['NsVerification'])
          end
        end
      end

      # 平台请求中间件环境变量的保存项
      class PlatformMiddlewareEnvItem < TencentCloud::Common::AbstractModel
        # @param Key: <p>变量名，1–63 位字母、数字、下划线，且不能以数字开头。</p>
        # @type Key: String
        # @param Value: <p>变量值。明文必填且非空；加密变量新建时必填，更新时可省略或留空以沿用原密文。单个值最多 5 KB（UTF-8 字节）。</p>
        # @type Value: String
        # @param IsSecret: <p>是否加密存储。创建后不可修改，需删除后按新类型重建。</p>
        # @type IsSecret: Boolean
        # @param SourceKey: <p>加密变量改名时填原来的变量名，用于沿用原密文。</p>
        # @type SourceKey: String

        attr_accessor :Key, :Value, :IsSecret, :SourceKey

        def initialize(key=nil, value=nil, issecret=nil, sourcekey=nil)
          @Key = key
          @Value = value
          @IsSecret = issecret
          @SourceKey = sourcekey
        end

        def deserialize(params)
          @Key = params['Key']
          @Value = params['Value']
          @IsSecret = params['IsSecret']
          @SourceKey = params['SourceKey']
        end
      end

      # 平台请求中间件的 KV 命名空间绑定
      class PlatformMiddlewareKvBind < TencentCloud::Common::AbstractModel
        # @param Id: <p>绑定记录 ID。</p>
        # @type Id: String
        # @param ZoneId: <p>所属站点 ID。</p>
        # @type ZoneId: String
        # @param NamespaceId: <p>命名空间 ID，与其它 KV 接口里的 OeKvNsId 相同。</p>
        # @type NamespaceId: String
        # @param VarName: <p>脚本里使用的全局变量名。</p>
        # @type VarName: String
        # @param Namespace: <p>命名空间名称。</p>
        # @type Namespace: String
        # @param CreatedOn: <p>创建时间。</p>
        # @type CreatedOn: String
        # @param ModifiedOn: <p>最近修改时间。</p>
        # @type ModifiedOn: String

        attr_accessor :Id, :ZoneId, :NamespaceId, :VarName, :Namespace, :CreatedOn, :ModifiedOn

        def initialize(id=nil, zoneid=nil, namespaceid=nil, varname=nil, namespace=nil, createdon=nil, modifiedon=nil)
          @Id = id
          @ZoneId = zoneid
          @NamespaceId = namespaceid
          @VarName = varname
          @Namespace = namespace
          @CreatedOn = createdon
          @ModifiedOn = modifiedon
        end

        def deserialize(params)
          @Id = params['Id']
          @ZoneId = params['ZoneId']
          @NamespaceId = params['NamespaceId']
          @VarName = params['VarName']
          @Namespace = params['Namespace']
          @CreatedOn = params['CreatedOn']
          @ModifiedOn = params['ModifiedOn']
        end
      end

      # 平台请求中间件 KV 绑定的保存项
      class PlatformMiddlewareKvBindItem < TencentCloud::Common::AbstractModel
        # @param NamespaceId: <p>本站点 KV 命名空间 ID，用于指定请求中间件 KV 绑定关联的命名空间。</p>
        # @type NamespaceId: String
        # @param VarName: <p>脚本里使用的全局变量名，不能为 MAKERS_KV_CACHE。</p>
        # @type VarName: String

        attr_accessor :NamespaceId, :VarName

        def initialize(namespaceid=nil, varname=nil)
          @NamespaceId = namespaceid
          @VarName = varname
        end

        def deserialize(params)
          @NamespaceId = params['NamespaceId']
          @VarName = params['VarName']
        end
      end

      # 项目。字段与 DescribeProjects 的实际返回一致
      class Project < TencentCloud::Common::AbstractModel
        # @param ProjectId: <p>项目 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectId: String
        # @param Name: <p>项目名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Status: <p>项目状态。Normal、Ban、Unlink、Process、Pending、Offline</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param ZoneId: <p>站点 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ZoneId: String
        # @param Area: <p>加速区域。mainland、overseas、global</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Area: String
        # @param Provider: <p>代码来源。Github、Gitee、Coding、Upload、Gitlab、Bitbucket、Cnb</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Provider: String
        # @param Channel: <p>创建来源。Template、Custom、CLI、Guest</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Channel: String
        # @param PresetDomain: <p>预设域名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PresetDomain: String
        # @param PresetDomainStatus: <p>预设域名状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PresetDomainStatus: String
        # @param RootDir: <p>项目根目录</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RootDir: String
        # @param OutputDir: <p>构建产物目录</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OutputDir: String
        # @param BuildCmd: <p>构建命令</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BuildCmd: String
        # @param InstallCmd: <p>安装命令</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstallCmd: String
        # @param Framework: <p>框架</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Framework: String
        # @param NodejsVersion: <p>Node.js 版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodejsVersion: String
        # @param RepoUrl: <p>仓库地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RepoUrl: String
        # @param RepoOwner: <p>仓库所有者</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RepoOwner: String
        # @param RepoName: <p>仓库名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RepoName: String
        # @param RepoBranch: <p>生产分支</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RepoBranch: String
        # @param RepoPreBranches: <p>预览分支</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RepoPreBranches: Array
        # @param Regions: <p>部署地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Regions: :class:`Tencentcloud::Makers.v20261113.models.Regions`
        # @param EnvVars: <p>环境变量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnvVars: Array
        # @param CustomDomains: <p>自定义域名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomDomains: Array
        # @param Deployment: <p>最近一次部署</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Deployment: :class:`Tencentcloud::Makers.v20261113.models.ProjectDeployment`
        # @param IsAgent: <p>是否 Agent 项目。1 是，0 否</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsAgent: Integer
        # @param AgentFramework: <p>Agent 框架。非 Agent 项目为空</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentFramework: String
        # @param IsTld: <p>是否命中用户级泛域名。1 是，0 否</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsTld: Integer
        # @param CreatedOn: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedOn: String
        # @param ModifiedOn: <p>更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifiedOn: String
        # @param BuildMachine: <p>构建规格客户契约</p><p>枚举值：</p><ul><li>standard： 4C6G，默认档，所有套餐可用</li><li>enhanced： 8C14G，专业版及以上可用；低配套餐声明时按 standard 处理并提示升级</li></ul><p>默认值：standard</p>
        # @type BuildMachine: String

        attr_accessor :ProjectId, :Name, :Status, :ZoneId, :Area, :Provider, :Channel, :PresetDomain, :PresetDomainStatus, :RootDir, :OutputDir, :BuildCmd, :InstallCmd, :Framework, :NodejsVersion, :RepoUrl, :RepoOwner, :RepoName, :RepoBranch, :RepoPreBranches, :Regions, :EnvVars, :CustomDomains, :Deployment, :IsAgent, :AgentFramework, :IsTld, :CreatedOn, :ModifiedOn, :BuildMachine

        def initialize(projectid=nil, name=nil, status=nil, zoneid=nil, area=nil, provider=nil, channel=nil, presetdomain=nil, presetdomainstatus=nil, rootdir=nil, outputdir=nil, buildcmd=nil, installcmd=nil, framework=nil, nodejsversion=nil, repourl=nil, repoowner=nil, reponame=nil, repobranch=nil, repoprebranches=nil, regions=nil, envvars=nil, customdomains=nil, deployment=nil, isagent=nil, agentframework=nil, istld=nil, createdon=nil, modifiedon=nil, buildmachine=nil)
          @ProjectId = projectid
          @Name = name
          @Status = status
          @ZoneId = zoneid
          @Area = area
          @Provider = provider
          @Channel = channel
          @PresetDomain = presetdomain
          @PresetDomainStatus = presetdomainstatus
          @RootDir = rootdir
          @OutputDir = outputdir
          @BuildCmd = buildcmd
          @InstallCmd = installcmd
          @Framework = framework
          @NodejsVersion = nodejsversion
          @RepoUrl = repourl
          @RepoOwner = repoowner
          @RepoName = reponame
          @RepoBranch = repobranch
          @RepoPreBranches = repoprebranches
          @Regions = regions
          @EnvVars = envvars
          @CustomDomains = customdomains
          @Deployment = deployment
          @IsAgent = isagent
          @AgentFramework = agentframework
          @IsTld = istld
          @CreatedOn = createdon
          @ModifiedOn = modifiedon
          @BuildMachine = buildmachine
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @Name = params['Name']
          @Status = params['Status']
          @ZoneId = params['ZoneId']
          @Area = params['Area']
          @Provider = params['Provider']
          @Channel = params['Channel']
          @PresetDomain = params['PresetDomain']
          @PresetDomainStatus = params['PresetDomainStatus']
          @RootDir = params['RootDir']
          @OutputDir = params['OutputDir']
          @BuildCmd = params['BuildCmd']
          @InstallCmd = params['InstallCmd']
          @Framework = params['Framework']
          @NodejsVersion = params['NodejsVersion']
          @RepoUrl = params['RepoUrl']
          @RepoOwner = params['RepoOwner']
          @RepoName = params['RepoName']
          @RepoBranch = params['RepoBranch']
          @RepoPreBranches = params['RepoPreBranches']
          unless params['Regions'].nil?
            @Regions = Regions.new
            @Regions.deserialize(params['Regions'])
          end
          unless params['EnvVars'].nil?
            @EnvVars = []
            params['EnvVars'].each do |i|
              projectenvvar_tmp = ProjectEnvVar.new
              projectenvvar_tmp.deserialize(i)
              @EnvVars << projectenvvar_tmp
            end
          end
          unless params['CustomDomains'].nil?
            @CustomDomains = []
            params['CustomDomains'].each do |i|
              customdomainitem_tmp = CustomDomainItem.new
              customdomainitem_tmp.deserialize(i)
              @CustomDomains << customdomainitem_tmp
            end
          end
          unless params['Deployment'].nil?
            @Deployment = ProjectDeployment.new
            @Deployment.deserialize(params['Deployment'])
          end
          @IsAgent = params['IsAgent']
          @AgentFramework = params['AgentFramework']
          @IsTld = params['IsTld']
          @CreatedOn = params['CreatedOn']
          @ModifiedOn = params['ModifiedOn']
          @BuildMachine = params['BuildMachine']
        end
      end

      # 项目已绑定的数据库
      class ProjectDatabase < TencentCloud::Common::AbstractModel
        # @param BindingId: <p>绑定记录 ID，pgbind- 开头</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BindingId: String
        # @param DatabaseId: <p>库 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseId: String
        # @param Name: <p>数据库名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param DisplayName: <p>展示名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DisplayName: String
        # @param Status: <p>库状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param StorageOverLimit: <p>存储是否已超限被设为只读</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageOverLimit: Boolean
        # @param Alias: <p>环境变量前缀</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Alias: String
        # @param DataApiUrl: <p>Data API 地址。没有时不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataApiUrl: String

        attr_accessor :BindingId, :DatabaseId, :Name, :DisplayName, :Status, :StorageOverLimit, :Alias, :DataApiUrl

        def initialize(bindingid=nil, databaseid=nil, name=nil, displayname=nil, status=nil, storageoverlimit=nil, _alias=nil, dataapiurl=nil)
          @BindingId = bindingid
          @DatabaseId = databaseid
          @Name = name
          @DisplayName = displayname
          @Status = status
          @StorageOverLimit = storageoverlimit
          @Alias = _alias
          @DataApiUrl = dataapiurl
        end

        def deserialize(params)
          @BindingId = params['BindingId']
          @DatabaseId = params['DatabaseId']
          @Name = params['Name']
          @DisplayName = params['DisplayName']
          @Status = params['Status']
          @StorageOverLimit = params['StorageOverLimit']
          @Alias = params['Alias']
          @DataApiUrl = params['DataApiUrl']
        end
      end

      # 项目最近一次部署
      class ProjectDeployment < TencentCloud::Common::AbstractModel
        # @param DeploymentId: <p>部署 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeploymentId: String
        # @param ProjectId: <p>项目 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectId: String
        # @param Status: <p>部署状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param BuildCost: <p>构建耗时，单位毫秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BuildCost: String
        # @param ViaMeta: <p>触发来源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ViaMeta: String
        # @param Env: <p>环境 slug</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Env: String
        # @param RepoBranch: <p>分支</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RepoBranch: String
        # @param RepoCommitHash: <p>提交哈希</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RepoCommitHash: String
        # @param RepoCommitMsg: <p>提交说明</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RepoCommitMsg: String
        # @param PreviewUrl: <p>预览地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PreviewUrl: String
        # @param CoverUrl: <p>封面地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CoverUrl: String
        # @param CreatedOn: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedOn: String
        # @param ModifiedOn: <p>更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifiedOn: String
        # @param DplRepoUrl: <p>本次部署使用的仓库地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DplRepoUrl: String

        attr_accessor :DeploymentId, :ProjectId, :Status, :BuildCost, :ViaMeta, :Env, :RepoBranch, :RepoCommitHash, :RepoCommitMsg, :PreviewUrl, :CoverUrl, :CreatedOn, :ModifiedOn, :DplRepoUrl

        def initialize(deploymentid=nil, projectid=nil, status=nil, buildcost=nil, viameta=nil, env=nil, repobranch=nil, repocommithash=nil, repocommitmsg=nil, previewurl=nil, coverurl=nil, createdon=nil, modifiedon=nil, dplrepourl=nil)
          @DeploymentId = deploymentid
          @ProjectId = projectid
          @Status = status
          @BuildCost = buildcost
          @ViaMeta = viameta
          @Env = env
          @RepoBranch = repobranch
          @RepoCommitHash = repocommithash
          @RepoCommitMsg = repocommitmsg
          @PreviewUrl = previewurl
          @CoverUrl = coverurl
          @CreatedOn = createdon
          @ModifiedOn = modifiedon
          @DplRepoUrl = dplrepourl
        end

        def deserialize(params)
          @DeploymentId = params['DeploymentId']
          @ProjectId = params['ProjectId']
          @Status = params['Status']
          @BuildCost = params['BuildCost']
          @ViaMeta = params['ViaMeta']
          @Env = params['Env']
          @RepoBranch = params['RepoBranch']
          @RepoCommitHash = params['RepoCommitHash']
          @RepoCommitMsg = params['RepoCommitMsg']
          @PreviewUrl = params['PreviewUrl']
          @CoverUrl = params['CoverUrl']
          @CreatedOn = params['CreatedOn']
          @ModifiedOn = params['ModifiedOn']
          @DplRepoUrl = params['DplRepoUrl']
        end
      end

      # 项目列表里返回的环境变量，只有键和值
      class ProjectEnvVar < TencentCloud::Common::AbstractModel
        # @param Key: <p>变量名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Value: <p>变量值</p>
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

      # 项目列表过滤条件。同一条件的 Values 之间为或
      class ProjectFilter < TencentCloud::Common::AbstractModel
        # @param Name: <p>过滤字段。ProjectId、Name、Status、Provider</p>
        # @type Name: String
        # @param Values: <p>过滤值</p>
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

      # PutKVRecord请求参数结构体
      class PutKVRecordRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>站点 ID，须显式指定，至少包含一个非空白字符</p>
        # @type ZoneId: String
        # @param NamespaceId: <p>该站点下的 KV 命名空间 ID，至少包含一个非空白字符</p>
        # @type NamespaceId: String
        # @param Key: <p>UTF-8 文本，1–512 字节；保留空格，不允许 C0/C1 控制字符（含 DEL）或未配对的 UTF-16 代理项</p>
        # @type Key: String
        # @param Value: <p>非空 UTF-8 文本，1–1048576 字节（1 MiB）；不允许未配对的 UTF-16 代理项。直接提交文本，不做 Base64 编码</p>
        # @type Value: String

        attr_accessor :ZoneId, :NamespaceId, :Key, :Value

        def initialize(zoneid=nil, namespaceid=nil, key=nil, value=nil)
          @ZoneId = zoneid
          @NamespaceId = namespaceid
          @Key = key
          @Value = value
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @NamespaceId = params['NamespaceId']
          @Key = params['Key']
          @Value = params['Value']
        end
      end

      # PutKVRecord返回参数结构体
      class PutKVRecordResponse < TencentCloud::Common::AbstractModel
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

      # 项目部署地域
      class Regions < TencentCloud::Common::AbstractModel
        # @param Mainland: <p>中国大陆地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Mainland: Array
        # @param Overseas: <p>海外地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Overseas: Array

        attr_accessor :Mainland, :Overseas

        def initialize(mainland=nil, overseas=nil)
          @Mainland = mainland
          @Overseas = overseas
        end

        def deserialize(params)
          @Mainland = params['Mainland']
          @Overseas = params['Overseas']
        end
      end

      # RevealDatabaseCredential请求参数结构体
      class RevealDatabaseCredentialRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>工作空间 ID，必须属于当前账号。</p><p>Makers 站点 ID。站点守卫用来确认站点属于当前账号</p>
        # @type ZoneId: String
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID，数据库必须处于 READY 状态。</p><p>库 ID。库必须 READY</p>
        # @type DatabaseId: String
        # @param Scope: <p>凭据范围，仅接受 authenticator；缺省也是 authenticator。</p><p>只接受 authenticator。不传等同 authenticator</p>
        # @type Scope: String

        attr_accessor :ZoneId, :DatabaseId, :Scope

        def initialize(zoneid=nil, databaseid=nil, scope=nil)
          @ZoneId = zoneid
          @DatabaseId = databaseid
          @Scope = scope
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @DatabaseId = params['DatabaseId']
          @Scope = params['Scope']
        end
      end

      # RevealDatabaseCredential返回参数结构体
      class RevealDatabaseCredentialResponse < TencentCloud::Common::AbstractModel
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID。</p><p>库 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseId: String
        # @param Scope: <p>固定为 authenticator。</p><p>固定 authenticator</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Scope: String
        # @param PublishableKey: <p>Data API 可公开密钥，以 pk_ 开头；没有时不返回。</p><p>pk_ 开头。台账里没有时不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublishableKey: String
        # @param SecretKey: <p>只在服务端使用，以 sk_ 开头；没有时不返回。</p><p>sk_ 开头。只能放服务端。台账里没有时不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecretKey: String
        # @param DataApiHost: <p>Data API 主机名；不可用时不返回。</p><p>Data API 主机名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataApiHost: String
        # @param DataApiUrl: <p>Data API 地址；不可用时不返回。</p><p>https://{DataApiHost}/rest/v1</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataApiUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DatabaseId, :Scope, :PublishableKey, :SecretKey, :DataApiHost, :DataApiUrl, :RequestId

        def initialize(databaseid=nil, scope=nil, publishablekey=nil, secretkey=nil, dataapihost=nil, dataapiurl=nil, requestid=nil)
          @DatabaseId = databaseid
          @Scope = scope
          @PublishableKey = publishablekey
          @SecretKey = secretkey
          @DataApiHost = dataapihost
          @DataApiUrl = dataapiurl
          @RequestId = requestid
        end

        def deserialize(params)
          @DatabaseId = params['DatabaseId']
          @Scope = params['Scope']
          @PublishableKey = params['PublishableKey']
          @SecretKey = params['SecretKey']
          @DataApiHost = params['DataApiHost']
          @DataApiUrl = params['DataApiUrl']
          @RequestId = params['RequestId']
        end
      end

      # RevertDeployment请求参数结构体
      class RevertDeploymentRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>Makers 站点 ID</p>
        # @type ZoneId: String
        # @param ProjectId: <p>项目 ID</p>
        # @type ProjectId: String
        # @param DeploymentId: <p>目标部署 ID。必须是 Env 为 Production、Status 为 Success 的部署</p>
        # @type DeploymentId: String

        attr_accessor :ZoneId, :ProjectId, :DeploymentId

        def initialize(zoneid=nil, projectid=nil, deploymentid=nil)
          @ZoneId = zoneid
          @ProjectId = projectid
          @DeploymentId = deploymentid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ProjectId = params['ProjectId']
          @DeploymentId = params['DeploymentId']
        end
      end

      # RevertDeployment返回参数结构体
      class RevertDeploymentResponse < TencentCloud::Common::AbstractModel
        # @param DeploymentId: <p>切换后的生产部署 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeploymentId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DeploymentId, :RequestId

        def initialize(deploymentid=nil, requestid=nil)
          @DeploymentId = deploymentid
          @RequestId = requestid
        end

        def deserialize(params)
          @DeploymentId = params['DeploymentId']
          @RequestId = params['RequestId']
        end
      end

      # RotateDatabaseCredential请求参数结构体
      class RotateDatabaseCredentialRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>工作空间 ID，必须属于当前账号。</p>
        # @type ZoneId: String
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID。库必须处于 READY 状态。</p>
        # @type DatabaseId: String
        # @param CredentialType: <p>PUBLISHABLE_KEY：只轮换 PublishableKey；SECRET_KEY：只轮换 SecretKey；ALL：同时轮换两把。无默认值。</p>
        # @type CredentialType: String

        attr_accessor :ZoneId, :DatabaseId, :CredentialType

        def initialize(zoneid=nil, databaseid=nil, credentialtype=nil)
          @ZoneId = zoneid
          @DatabaseId = databaseid
          @CredentialType = credentialtype
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @DatabaseId = params['DatabaseId']
          @CredentialType = params['CredentialType']
        end
      end

      # RotateDatabaseCredential返回参数结构体
      class RotateDatabaseCredentialResponse < TencentCloud::Common::AbstractModel
        # @param DatabaseId: <p>已轮换密钥的数据库 ID。</p>
        # @type DatabaseId: String
        # @param CredentialType: <p>本次轮换的范围，与请求值一致。</p>
        # @type CredentialType: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DatabaseId, :CredentialType, :RequestId

        def initialize(databaseid=nil, credentialtype=nil, requestid=nil)
          @DatabaseId = databaseid
          @CredentialType = credentialtype
          @RequestId = requestid
        end

        def deserialize(params)
          @DatabaseId = params['DatabaseId']
          @CredentialType = params['CredentialType']
          @RequestId = params['RequestId']
        end
      end

      # 开关配置
      class SwitchConfig < TencentCloud::Common::AbstractModel
        # @param Switch: on 或 off
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Switch: String

        attr_accessor :Switch

        def initialize(switch=nil)
          @Switch = switch
        end

        def deserialize(params)
          @Switch = params['Switch']
        end
      end

      # 子 API Token
      class TenantTokenData < TencentCloud::Common::AbstractModel
        # @param TokenId: <p>Token ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TokenId: String
        # @param Token: <p>Token 明文。沙箱里的 CLI 用它调 Token 网关</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Token: String
        # @param Name: <p>Token 名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Type: <p>Token 类型，恒为 tenant</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Active: <p>最近活跃时间，Unix 秒。从未使用时为空</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Active: Integer
        # @param Expired: <p>过期时间，Unix 秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Expired: Integer
        # @param CreatedOn: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedOn: String

        attr_accessor :TokenId, :Token, :Name, :Type, :Active, :Expired, :CreatedOn

        def initialize(tokenid=nil, token=nil, name=nil, type=nil, active=nil, expired=nil, createdon=nil)
          @TokenId = tokenid
          @Token = token
          @Name = name
          @Type = type
          @Active = active
          @Expired = expired
          @CreatedOn = createdon
        end

        def deserialize(params)
          @TokenId = params['TokenId']
          @Token = params['Token']
          @Name = params['Name']
          @Type = params['Type']
          @Active = params['Active']
          @Expired = params['Expired']
          @CreatedOn = params['CreatedOn']
        end
      end

      # 时序数据点
      class TimingDetail < TencentCloud::Common::AbstractModel
        # @param Timestamp: <p>Unix 秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Timestamp: Integer
        # @param Value: <p>该时间点指标值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: Float

        attr_accessor :Timestamp, :Value

        def initialize(timestamp=nil, value=nil)
          @Timestamp = timestamp
          @Value = value
        end

        def deserialize(params)
          @Timestamp = params['Timestamp']
          @Value = params['Value']
        end
      end

      # UnbindDatabase请求参数结构体
      class UnbindDatabaseRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>工作空间 ID，必须属于当前账号。</p><p>Makers 站点 ID。站点守卫用来确认站点属于当前账号</p>
        # @type ZoneId: String
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID。</p><p>库 ID</p>
        # @type DatabaseId: String
        # @param ProjectId: <p>项目 ID。</p><p>项目 ID</p>
        # @type ProjectId: String

        attr_accessor :ZoneId, :DatabaseId, :ProjectId

        def initialize(zoneid=nil, databaseid=nil, projectid=nil)
          @ZoneId = zoneid
          @DatabaseId = databaseid
          @ProjectId = projectid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @DatabaseId = params['DatabaseId']
          @ProjectId = params['ProjectId']
        end
      end

      # UnbindDatabase返回参数结构体
      class UnbindDatabaseResponse < TencentCloud::Common::AbstractModel
        # @param BindingId: <p>绑定记录 ID，以 pgbind- 开头。</p><p>绑定记录 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BindingId: String
        # @param DatabaseId: <p>平台托管 PostgreSQL 的库 ID。</p><p>库 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseId: String
        # @param ProjectId: <p>项目 ID。</p><p>项目 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BindingId, :DatabaseId, :ProjectId, :RequestId

        def initialize(bindingid=nil, databaseid=nil, projectid=nil, requestid=nil)
          @BindingId = bindingid
          @DatabaseId = databaseid
          @ProjectId = projectid
          @RequestId = requestid
        end

        def deserialize(params)
          @BindingId = params['BindingId']
          @DatabaseId = params['DatabaseId']
          @ProjectId = params['ProjectId']
          @RequestId = params['RequestId']
        end
      end

      # UnbindKVNamespaceFromProject请求参数结构体
      class UnbindKVNamespaceFromProjectRequest < TencentCloud::Common::AbstractModel
        # @param ZoneId: <p>站点 ID，须显式指定，至少包含一个非空白字符</p>
        # @type ZoneId: String
        # @param NamespaceId: <p>该站点下的 KV 命名空间 ID，至少包含一个非空白字符</p>
        # @type NamespaceId: String
        # @param ProjectId: <p>同一站点下的项目 ID，至少包含一个非空白字符</p>
        # @type ProjectId: String

        attr_accessor :ZoneId, :NamespaceId, :ProjectId

        def initialize(zoneid=nil, namespaceid=nil, projectid=nil)
          @ZoneId = zoneid
          @NamespaceId = namespaceid
          @ProjectId = projectid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @NamespaceId = params['NamespaceId']
          @ProjectId = params['ProjectId']
        end
      end

      # UnbindKVNamespaceFromProject返回参数结构体
      class UnbindKVNamespaceFromProjectResponse < TencentCloud::Common::AbstractModel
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

      # 站点下的自定义域名
      class ZoneDomain < TencentCloud::Common::AbstractModel
        # @param Type: <p>Custom 或 Preset</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Domain: <p>域名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Domain: String
        # @param Status: <p>域名状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param Env: <p>绑定的环境 slug，默认 Production</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Env: String
        # @param ZoneId: <p>站点 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ZoneId: String
        # @param Area: <p>加速区域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Area: String
        # @param Cname: <p>CNAME</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Cname: String
        # @param MainDomain: <p>主域名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MainDomain: String
        # @param Ipv6: <p>IPv6</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Ipv6: :class:`Tencentcloud::Makers.v20261113.models.SwitchConfig`
        # @param Http2: <p>HTTP/2</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Http2: :class:`Tencentcloud::Makers.v20261113.models.SwitchConfig`
        # @param OcspStapling: <p>OCSP</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OcspStapling: :class:`Tencentcloud::Makers.v20261113.models.SwitchConfig`
        # @param ForceRedirect: <p>强制 HTTPS</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ForceRedirect: :class:`Tencentcloud::Makers.v20261113.models.ForceRedirectConfig`
        # @param Hsts: <p>HSTS</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Hsts: :class:`Tencentcloud::Makers.v20261113.models.HstsConfig`
        # @param OwnershipVerification: <p>归属校验</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnershipVerification: :class:`Tencentcloud::Makers.v20261113.models.OwnershipVerification`

        attr_accessor :Type, :Domain, :Status, :Env, :ZoneId, :Area, :Cname, :MainDomain, :Ipv6, :Http2, :OcspStapling, :ForceRedirect, :Hsts, :OwnershipVerification

        def initialize(type=nil, domain=nil, status=nil, env=nil, zoneid=nil, area=nil, cname=nil, maindomain=nil, ipv6=nil, http2=nil, ocspstapling=nil, forceredirect=nil, hsts=nil, ownershipverification=nil)
          @Type = type
          @Domain = domain
          @Status = status
          @Env = env
          @ZoneId = zoneid
          @Area = area
          @Cname = cname
          @MainDomain = maindomain
          @Ipv6 = ipv6
          @Http2 = http2
          @OcspStapling = ocspstapling
          @ForceRedirect = forceredirect
          @Hsts = hsts
          @OwnershipVerification = ownershipverification
        end

        def deserialize(params)
          @Type = params['Type']
          @Domain = params['Domain']
          @Status = params['Status']
          @Env = params['Env']
          @ZoneId = params['ZoneId']
          @Area = params['Area']
          @Cname = params['Cname']
          @MainDomain = params['MainDomain']
          unless params['Ipv6'].nil?
            @Ipv6 = SwitchConfig.new
            @Ipv6.deserialize(params['Ipv6'])
          end
          unless params['Http2'].nil?
            @Http2 = SwitchConfig.new
            @Http2.deserialize(params['Http2'])
          end
          unless params['OcspStapling'].nil?
            @OcspStapling = SwitchConfig.new
            @OcspStapling.deserialize(params['OcspStapling'])
          end
          unless params['ForceRedirect'].nil?
            @ForceRedirect = ForceRedirectConfig.new
            @ForceRedirect.deserialize(params['ForceRedirect'])
          end
          unless params['Hsts'].nil?
            @Hsts = HstsConfig.new
            @Hsts.deserialize(params['Hsts'])
          end
          unless params['OwnershipVerification'].nil?
            @OwnershipVerification = OwnershipVerification.new
            @OwnershipVerification.deserialize(params['OwnershipVerification'])
          end
        end
      end

    end
  end
end

