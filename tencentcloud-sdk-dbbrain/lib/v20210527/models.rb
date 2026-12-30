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
  module Dbbrain
    module V20210527
      # AddUserContact请求参数结构体
      class AddUserContactRequest < TencentCloud::Common::AbstractModel
        # @param Name: 联系人姓名，由中英文、数字、空格、!@#$%^&*()_+-=（）组成，不能以下划线开头，长度在20以内。
        # @type Name: String
        # @param ContactInfo: 邮箱地址，支持大小写字母、数字、下划线、连字符及@字符， 只能以数字或字母开头，邮箱地址不可重复。
        # @type ContactInfo: String
        # @param Product: 服务产品类型，固定值："mysql"。
        # @type Product: String

        attr_accessor :Name, :ContactInfo, :Product

        def initialize(name=nil, contactinfo=nil, product=nil)
          @Name = name
          @ContactInfo = contactinfo
          @Product = product
        end

        def deserialize(params)
          @Name = params['Name']
          @ContactInfo = params['ContactInfo']
          @Product = params['Product']
        end
      end

      # AddUserContact返回参数结构体
      class AddUserContactResponse < TencentCloud::Common::AbstractModel
        # @param Id: 添加成功的联系人id。
        # @type Id: Integer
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

      # mongodb慢查模板概览明细
      class Aggregation < TencentCloud::Common::AbstractModel
        # @param AvgExecTime: 平均执行时间（ms）。
        # @type AvgExecTime: Integer
        # @param AvgDocsExamined: 平均扫描行数。
        # @type AvgDocsExamined: Integer
        # @param SlowLogCount: 产生慢查次数（/天）。
        # @type SlowLogCount: Integer
        # @param SortCount: 内存排序次数。
        # @type SortCount: Integer
        # @param SlowLogs: 慢查模板概览。
        # @type SlowLogs: Array

        attr_accessor :AvgExecTime, :AvgDocsExamined, :SlowLogCount, :SortCount, :SlowLogs

        def initialize(avgexectime=nil, avgdocsexamined=nil, slowlogcount=nil, sortcount=nil, slowlogs=nil)
          @AvgExecTime = avgexectime
          @AvgDocsExamined = avgdocsexamined
          @SlowLogCount = slowlogcount
          @SortCount = sortcount
          @SlowLogs = slowlogs
        end

        def deserialize(params)
          @AvgExecTime = params['AvgExecTime']
          @AvgDocsExamined = params['AvgDocsExamined']
          @SlowLogCount = params['SlowLogCount']
          @SortCount = params['SortCount']
          @SlowLogs = params['SlowLogs']
        end
      end

      # 通知模板
      class AlarmProfileList < TencentCloud::Common::AbstractModel
        # @param IsWebHook: 0-不是 1-是
        # @type IsWebHook: Integer
        # @param ReceiveUinCount: 接收告警用户数量
        # @type ReceiveUinCount: Integer
        # @param Lang: 语言
        # @type Lang: String
        # @param TemplateType: 模板类型
        # @type TemplateType: String
        # @param Remark: 备注
        # @type Remark: String
        # @param ReceiveGroupCount: 接收组数量
        # @type ReceiveGroupCount: Integer
        # @param UpdateUin: 更新用户的uin
        # @type UpdateUin: Integer
        # @param ReceiveType: 接收类型
        # @type ReceiveType: Array
        # @param ReceiveInfo: 接收用户信息
        # @type ReceiveInfo: Array
        # @param UpdateTime: 更新时间，格式: "yyyy-MM-dd HH:mm:ss"
        # @type UpdateTime: String
        # @param TemplateName: 模板名
        # @type TemplateName: String
        # @param SendChannel: 发送渠道
        # @type SendChannel: Array
        # @param TemplateId: 模板id
        # @type TemplateId: Integer
        # @param WebHookCount: webhook数量
        # @type WebHookCount: Integer

        attr_accessor :IsWebHook, :ReceiveUinCount, :Lang, :TemplateType, :Remark, :ReceiveGroupCount, :UpdateUin, :ReceiveType, :ReceiveInfo, :UpdateTime, :TemplateName, :SendChannel, :TemplateId, :WebHookCount

        def initialize(iswebhook=nil, receiveuincount=nil, lang=nil, templatetype=nil, remark=nil, receivegroupcount=nil, updateuin=nil, receivetype=nil, receiveinfo=nil, updatetime=nil, templatename=nil, sendchannel=nil, templateid=nil, webhookcount=nil)
          @IsWebHook = iswebhook
          @ReceiveUinCount = receiveuincount
          @Lang = lang
          @TemplateType = templatetype
          @Remark = remark
          @ReceiveGroupCount = receivegroupcount
          @UpdateUin = updateuin
          @ReceiveType = receivetype
          @ReceiveInfo = receiveinfo
          @UpdateTime = updatetime
          @TemplateName = templatename
          @SendChannel = sendchannel
          @TemplateId = templateid
          @WebHookCount = webhookcount
        end

        def deserialize(params)
          @IsWebHook = params['IsWebHook']
          @ReceiveUinCount = params['ReceiveUinCount']
          @Lang = params['Lang']
          @TemplateType = params['TemplateType']
          @Remark = params['Remark']
          @ReceiveGroupCount = params['ReceiveGroupCount']
          @UpdateUin = params['UpdateUin']
          @ReceiveType = params['ReceiveType']
          unless params['ReceiveInfo'].nil?
            @ReceiveInfo = []
            params['ReceiveInfo'].each do |i|
              receiveinfo_tmp = ReceiveInfo.new
              receiveinfo_tmp.deserialize(i)
              @ReceiveInfo << receiveinfo_tmp
            end
          end
          @UpdateTime = params['UpdateTime']
          @TemplateName = params['TemplateName']
          @SendChannel = params['SendChannel']
          @TemplateId = params['TemplateId']
          @WebHookCount = params['WebHookCount']
        end
      end

      # 告警规则
      class AlarmsRules < TencentCloud::Common::AbstractModel
        # @param Interval: 间隔
        # @type Interval: Integer
        # @param Name: 告警名
        # @type Name: String
        # @param Metric: 指标
        # @type Metric: String
        # @param Operator: 操作符
        # @type Operator: String
        # @param Severity: 等级
        # fatal-致命
        # critical-严重
        # warning-告警
        # information-通知
        # @type Severity: String
        # @param Value: 指标值
        # @type Value: Float

        attr_accessor :Interval, :Name, :Metric, :Operator, :Severity, :Value

        def initialize(interval=nil, name=nil, metric=nil, operator=nil, severity=nil, value=nil)
          @Interval = interval
          @Name = name
          @Metric = metric
          @Operator = operator
          @Severity = severity
          @Value = value
        end

        def deserialize(params)
          @Interval = params['Interval']
          @Name = params['Name']
          @Metric = params['Metric']
          @Operator = params['Operator']
          @Severity = params['Severity']
          @Value = params['Value']
        end
      end

      # DB 层审计日志单条明细。字段由 DruidCommonUtil#changeLogsTdsqlDB 和 BusinessCodeUtils 固定输出。LogType=All 时额外追加 FlowTime。
      class AuditDBLogItem < TencentCloud::Common::AbstractModel
        # @param Timestamp: <p>SQL 执行时间点（格式化字符串，yyyy-MM-dd HH:mm:ss）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Timestamp: String
        # @param ClusterId: <p>集群 ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterId: String
        # @param AffectRows: <p>影响行数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AffectRows: Integer
        # @param CheckRows: <p>扫描行数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CheckRows: Integer
        # @param CpuTime: <p>CPU 耗时（微秒）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CpuTime: Integer
        # @param SetHost: <p>后端 Set Host（源字段 dbHost）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SetHost: String
        # @param DBName: <p>SQL 执行所在的数据库名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DBName: String
        # @param ErrCode: <p>SQL 执行返回的错误码，0 表示成功。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrCode: String
        # @param ExecTime: <p>SQL 执行耗时（微秒）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExecTime: Integer
        # @param Host: <p>客户端来源 IP。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Host: String
        # @param SetName: <p>Set 名称（源字段 instanceId）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SetName: String
        # @param IoWaitTime: <p>IO 等待时间（微秒）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IoWaitTime: Integer
        # @param LockWaitTime: <p>锁等待时间（微秒）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LockWaitTime: Integer
        # @param SqlStartTimeNs: <p>SQL 开始时间（纳秒级时间戳）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlStartTimeNs: Integer
        # @param QueryId: <p>查询 ID（用于关联查询）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueryId: String
        # @param QueryNo: <p>查询序号（同一事务内 SQL 的序列号）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueryNo: Integer
        # @param SentRows: <p>返回行数（扫描结果集行数）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SentRows: Integer
        # @param Sql: <p>执行的 SQL 语句原文。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Sql: String
        # @param SqlTemplateId: <p>SQL 模板 ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlTemplateId: String
        # @param SqlType: <p>SQL 类型（如 Select、Insert、Update、Delete 等）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlType: String
        # @param Tables: <p>涉及的表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tables: String
        # @param ThreadId: <p>线程 ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ThreadId: String
        # @param SqlStartTime: <p>SQL 开始时间（毫秒级时间戳）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlStartTime: Integer
        # @param TrxLivingTime: <p>事务存活时间（微秒）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrxLivingTime: Integer
        # @param User: <p>执行 SQL 的数据库用户名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type User: String
        # @param TrxId: <p>事务 ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrxId: String
        # @param InternalXId: <p>内部 XID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InternalXId: String
        # @param BusinessCode: <p>业务码（由业务侧 SQL 注释中 i/o/p 等 KV 提取）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BusinessCode: String
        # @param FlowTime: <p>网关流转耗时（毫秒），仅 LogType=All 时由 Gateway 日志关联后返回；LogType=DB 时该字段不下发。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FlowTime: Integer

        attr_accessor :Timestamp, :ClusterId, :AffectRows, :CheckRows, :CpuTime, :SetHost, :DBName, :ErrCode, :ExecTime, :Host, :SetName, :IoWaitTime, :LockWaitTime, :SqlStartTimeNs, :QueryId, :QueryNo, :SentRows, :Sql, :SqlTemplateId, :SqlType, :Tables, :ThreadId, :SqlStartTime, :TrxLivingTime, :User, :TrxId, :InternalXId, :BusinessCode, :FlowTime

        def initialize(timestamp=nil, clusterid=nil, affectrows=nil, checkrows=nil, cputime=nil, sethost=nil, dbname=nil, errcode=nil, exectime=nil, host=nil, setname=nil, iowaittime=nil, lockwaittime=nil, sqlstarttimens=nil, queryid=nil, queryno=nil, sentrows=nil, sql=nil, sqltemplateid=nil, sqltype=nil, tables=nil, threadid=nil, sqlstarttime=nil, trxlivingtime=nil, user=nil, trxid=nil, internalxid=nil, businesscode=nil, flowtime=nil)
          @Timestamp = timestamp
          @ClusterId = clusterid
          @AffectRows = affectrows
          @CheckRows = checkrows
          @CpuTime = cputime
          @SetHost = sethost
          @DBName = dbname
          @ErrCode = errcode
          @ExecTime = exectime
          @Host = host
          @SetName = setname
          @IoWaitTime = iowaittime
          @LockWaitTime = lockwaittime
          @SqlStartTimeNs = sqlstarttimens
          @QueryId = queryid
          @QueryNo = queryno
          @SentRows = sentrows
          @Sql = sql
          @SqlTemplateId = sqltemplateid
          @SqlType = sqltype
          @Tables = tables
          @ThreadId = threadid
          @SqlStartTime = sqlstarttime
          @TrxLivingTime = trxlivingtime
          @User = user
          @TrxId = trxid
          @InternalXId = internalxid
          @BusinessCode = businesscode
          @FlowTime = flowtime
        end

        def deserialize(params)
          @Timestamp = params['Timestamp']
          @ClusterId = params['ClusterId']
          @AffectRows = params['AffectRows']
          @CheckRows = params['CheckRows']
          @CpuTime = params['CpuTime']
          @SetHost = params['SetHost']
          @DBName = params['DBName']
          @ErrCode = params['ErrCode']
          @ExecTime = params['ExecTime']
          @Host = params['Host']
          @SetName = params['SetName']
          @IoWaitTime = params['IoWaitTime']
          @LockWaitTime = params['LockWaitTime']
          @SqlStartTimeNs = params['SqlStartTimeNs']
          @QueryId = params['QueryId']
          @QueryNo = params['QueryNo']
          @SentRows = params['SentRows']
          @Sql = params['Sql']
          @SqlTemplateId = params['SqlTemplateId']
          @SqlType = params['SqlType']
          @Tables = params['Tables']
          @ThreadId = params['ThreadId']
          @SqlStartTime = params['SqlStartTime']
          @TrxLivingTime = params['TrxLivingTime']
          @User = params['User']
          @TrxId = params['TrxId']
          @InternalXId = params['InternalXId']
          @BusinessCode = params['BusinessCode']
          @FlowTime = params['FlowTime']
        end
      end

      # 实例详细信息
      class AuditInstance < TencentCloud::Common::AbstractModel
        # @param AuditStatus: 审计状态，已开通审计为：YES，未开通审计为：ON。
        # @type AuditStatus: String
        # @param BillingAmount: 审计日志大小，为兼容老版本用。
        # @type BillingAmount: Integer
        # @param BillingConfirmed: 计费确认状态，0-未确认；1-已确认。
        # @type BillingConfirmed: Integer
        # @param ColdLogExpireDay: 低频存储时长。
        # @type ColdLogExpireDay: Integer
        # @param ColdLogSize: 低频日志存储量单位MB。
        # @type ColdLogSize: Integer
        # @param HotLogExpireDay: 高频日志存储天数。
        # @type HotLogExpireDay: Integer
        # @param HotLogSize: 高频日志存储量，单位MB。
        # @type HotLogSize: Integer
        # @param InstanceId: 实例Id。
        # @type InstanceId: String
        # @param LogExpireDay: 日志保存总天数，为高频存储时长+低频存储时长。
        # @type LogExpireDay: Integer
        # @param CreateTime: 实例创建时间。
        # @type CreateTime: String
        # @param InstanceInfo: 实例详细信息。
        # @type InstanceInfo: :class:`Tencentcloud::Dbbrain.v20210527.models.AuditInstanceInfo`

        attr_accessor :AuditStatus, :BillingAmount, :BillingConfirmed, :ColdLogExpireDay, :ColdLogSize, :HotLogExpireDay, :HotLogSize, :InstanceId, :LogExpireDay, :CreateTime, :InstanceInfo

        def initialize(auditstatus=nil, billingamount=nil, billingconfirmed=nil, coldlogexpireday=nil, coldlogsize=nil, hotlogexpireday=nil, hotlogsize=nil, instanceid=nil, logexpireday=nil, createtime=nil, instanceinfo=nil)
          @AuditStatus = auditstatus
          @BillingAmount = billingamount
          @BillingConfirmed = billingconfirmed
          @ColdLogExpireDay = coldlogexpireday
          @ColdLogSize = coldlogsize
          @HotLogExpireDay = hotlogexpireday
          @HotLogSize = hotlogsize
          @InstanceId = instanceid
          @LogExpireDay = logexpireday
          @CreateTime = createtime
          @InstanceInfo = instanceinfo
        end

        def deserialize(params)
          @AuditStatus = params['AuditStatus']
          @BillingAmount = params['BillingAmount']
          @BillingConfirmed = params['BillingConfirmed']
          @ColdLogExpireDay = params['ColdLogExpireDay']
          @ColdLogSize = params['ColdLogSize']
          @HotLogExpireDay = params['HotLogExpireDay']
          @HotLogSize = params['HotLogSize']
          @InstanceId = params['InstanceId']
          @LogExpireDay = params['LogExpireDay']
          @CreateTime = params['CreateTime']
          unless params['InstanceInfo'].nil?
            @InstanceInfo = AuditInstanceInfo.new
            @InstanceInfo.deserialize(params['InstanceInfo'])
          end
        end
      end

      # 实例列表查询条件
      class AuditInstanceFilter < TencentCloud::Common::AbstractModel
        # @param Name: 搜索条件名称
        # @type Name: String
        # @param Values: 要搜索的条件的值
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

      # 实例详情
      class AuditInstanceInfo < TencentCloud::Common::AbstractModel
        # @param AppId: appId。
        # @type AppId: Integer
        # @param AuditStatus: 审计状态，0-未开通审计；1-已开通审计。
        # @type AuditStatus: Integer
        # @param InstanceId: 实例Id。
        # @type InstanceId: String
        # @param InstanceName: 实例名称。
        # @type InstanceName: String
        # @param ProjectId: 项目Id。
        # @type ProjectId: Integer
        # @param Region: 实例所在地域。
        # @type Region: String
        # @param ResourceTags: 资源Tags。
        # @type ResourceTags: Array

        attr_accessor :AppId, :AuditStatus, :InstanceId, :InstanceName, :ProjectId, :Region, :ResourceTags

        def initialize(appid=nil, auditstatus=nil, instanceid=nil, instancename=nil, projectid=nil, region=nil, resourcetags=nil)
          @AppId = appid
          @AuditStatus = auditstatus
          @InstanceId = instanceid
          @InstanceName = instancename
          @ProjectId = projectid
          @Region = region
          @ResourceTags = resourcetags
        end

        def deserialize(params)
          @AppId = params['AppId']
          @AuditStatus = params['AuditStatus']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @ProjectId = params['ProjectId']
          @Region = params['Region']
          @ResourceTags = params['ResourceTags']
        end
      end

      # 审计日志文件
      class AuditLogFile < TencentCloud::Common::AbstractModel
        # @param AsyncRequestId: 审计日志文件生成异步任务ID。
        # @type AsyncRequestId: Integer
        # @param FileName: 审计日志文件名称。
        # @type FileName: String
        # @param CreateTime: 审计日志文件创建时间。格式为 : "2019-03-20 17:09:13"。
        # @type CreateTime: String
        # @param Status: 文件状态值。可能返回的值为：
        # "creating" - 生成中;
        # "failed" - 创建失败;
        # "success" - 已生成;
        # @type Status: String
        # @param FileSize: 文件大小，单位为 KB。
        # @type FileSize: Float
        # @param DownloadUrl: 审计日志下载地址。
        # @type DownloadUrl: String
        # @param ErrMsg: 错误信息。
        # @type ErrMsg: String
        # @param Progress: 文件生成进度。（单位：%）
        # @type Progress: Float
        # @param FinishTime: 文件生成成功时间。格式: "yyyy-MM-dd HH:mm:ss"
        # @type FinishTime: String

        attr_accessor :AsyncRequestId, :FileName, :CreateTime, :Status, :FileSize, :DownloadUrl, :ErrMsg, :Progress, :FinishTime

        def initialize(asyncrequestid=nil, filename=nil, createtime=nil, status=nil, filesize=nil, downloadurl=nil, errmsg=nil, progress=nil, finishtime=nil)
          @AsyncRequestId = asyncrequestid
          @FileName = filename
          @CreateTime = createtime
          @Status = status
          @FileSize = filesize
          @DownloadUrl = downloadurl
          @ErrMsg = errmsg
          @Progress = progress
          @FinishTime = finishtime
        end

        def deserialize(params)
          @AsyncRequestId = params['AsyncRequestId']
          @FileName = params['FileName']
          @CreateTime = params['CreateTime']
          @Status = params['Status']
          @FileSize = params['FileSize']
          @DownloadUrl = params['DownloadUrl']
          @ErrMsg = params['ErrMsg']
          @Progress = params['Progress']
          @FinishTime = params['FinishTime']
        end
      end

      # 过滤条件。可按设置的过滤条件过滤日志。
      class AuditLogFilter < TencentCloud::Common::AbstractModel
        # @param Host: 客户端地址。
        # @type Host: Array
        # @param DBName: 数据库名称。
        # @type DBName: Array
        # @param User: 用户名。
        # @type User: Array
        # @param SentRows: 返回行数。表示筛选返回行数大于该值的审计日志。
        # @type SentRows: Integer
        # @param AffectRows: 影响行数。表示筛选影响行数大于该值的审计日志。
        # @type AffectRows: Integer
        # @param ExecTime: 执行时间。单位为：µs。表示筛选执行时间大于该值的审计日志。
        # @type ExecTime: Integer

        attr_accessor :Host, :DBName, :User, :SentRows, :AffectRows, :ExecTime

        def initialize(host=nil, dbname=nil, user=nil, sentrows=nil, affectrows=nil, exectime=nil)
          @Host = host
          @DBName = dbname
          @User = user
          @SentRows = sentrows
          @AffectRows = affectrows
          @ExecTime = exectime
        end

        def deserialize(params)
          @Host = params['Host']
          @DBName = params['DBName']
          @User = params['User']
          @SentRows = params['SentRows']
          @AffectRows = params['AffectRows']
          @ExecTime = params['ExecTime']
        end
      end

      # 审计日志查询过滤条件集合。所有字段均可选。注意：MultiSql 、 ExcludeMultiSql 以 JSON 字符串承载二维数组（云 API 平台不支持二维数组），示例：[[a,b]] 表示 (a OR b)。
      class AuditLogQueryFilter < TencentCloud::Common::AbstractModel
        # @param SqlType: <p>SQL 类型列表，取值如 SELECT、INSERT、UPDATE、DELETE 等。</p>
        # @type SqlType: Array
        # @param ExecTime: <p>执行耗时范围（毫秒），长度为 2 的数组：[最小值, 最大值]。</p>
        # @type ExecTime: Array
        # @param IoWaitTime: <p>IO 等待耗时范围（毫秒），长度为 2 的数组。</p>
        # @type IoWaitTime: Array
        # @param CpuTime: <p>CPU 耗时范围（毫秒），长度为 2 的数组。</p>
        # @type CpuTime: Array
        # @param LockWaitTime: <p>锁等待耗时范围（毫秒），长度为 2 的数组。</p>
        # @type LockWaitTime: Array
        # @param ErrCode: <p>SQL 执行错误码，例如 0 表示成功。</p>
        # @type ErrCode: String
        # @param ErrInfo: <p>错误信息。</p>
        # @type ErrInfo: String
        # @param DBName: <p>数据库名列表。</p>
        # @type DBName: Array
        # @param User: <p>用户名列表。</p>
        # @type User: Array
        # @param Host: <p>来源 IP 列表。</p>
        # @type Host: Array
        # @param ThreadId: <p>线程 ID 列表。</p>
        # @type ThreadId: Array
        # @param ProxyHostList: <p>代理节点 Host 列表。</p>
        # @type ProxyHostList: Array
        # @param SetHostList: <p>后端 Set Host 列表。</p>
        # @type SetHostList: Array
        # @param SetIdList: <p>后端 Set ID 列表。</p>
        # @type SetIdList: Array
        # @param MultiSql: <p>多 SQL 关键词条件，JSON 字符串，内部为二维数组：第一级为 AND，第二级为 OR。注意云 API 平台不支持二维数组，此处用字符串承载，服务端自动解析。</p>
        # @type MultiSql: String
        # @param ExcludeMultiSql: <p>排除的多 SQL 关键词条件，JSON 字符串，结构同 MultiSql。</p>
        # @type ExcludeMultiSql: String
        # @param SqlTemplateId: <p>SQL 模板 ID。</p>
        # @type SqlTemplateId: String
        # @param SqlStartTime: <p>SQL 开始时间，示例：2026-10-10 11:05:06.002211</p><p>参数格式：YYYY-MM-DD hh:mm:ss.SSSSSS</p>
        # @type SqlStartTime: String
        # @param QueryId: <p>查询 ID，关联查询时使用（LogType=All 时必填）。</p>
        # @type QueryId: String

        attr_accessor :SqlType, :ExecTime, :IoWaitTime, :CpuTime, :LockWaitTime, :ErrCode, :ErrInfo, :DBName, :User, :Host, :ThreadId, :ProxyHostList, :SetHostList, :SetIdList, :MultiSql, :ExcludeMultiSql, :SqlTemplateId, :SqlStartTime, :QueryId

        def initialize(sqltype=nil, exectime=nil, iowaittime=nil, cputime=nil, lockwaittime=nil, errcode=nil, errinfo=nil, dbname=nil, user=nil, host=nil, threadid=nil, proxyhostlist=nil, sethostlist=nil, setidlist=nil, multisql=nil, excludemultisql=nil, sqltemplateid=nil, sqlstarttime=nil, queryid=nil)
          @SqlType = sqltype
          @ExecTime = exectime
          @IoWaitTime = iowaittime
          @CpuTime = cputime
          @LockWaitTime = lockwaittime
          @ErrCode = errcode
          @ErrInfo = errinfo
          @DBName = dbname
          @User = user
          @Host = host
          @ThreadId = threadid
          @ProxyHostList = proxyhostlist
          @SetHostList = sethostlist
          @SetIdList = setidlist
          @MultiSql = multisql
          @ExcludeMultiSql = excludemultisql
          @SqlTemplateId = sqltemplateid
          @SqlStartTime = sqlstarttime
          @QueryId = queryid
        end

        def deserialize(params)
          @SqlType = params['SqlType']
          @ExecTime = params['ExecTime']
          @IoWaitTime = params['IoWaitTime']
          @CpuTime = params['CpuTime']
          @LockWaitTime = params['LockWaitTime']
          @ErrCode = params['ErrCode']
          @ErrInfo = params['ErrInfo']
          @DBName = params['DBName']
          @User = params['User']
          @Host = params['Host']
          @ThreadId = params['ThreadId']
          @ProxyHostList = params['ProxyHostList']
          @SetHostList = params['SetHostList']
          @SetIdList = params['SetIdList']
          @MultiSql = params['MultiSql']
          @ExcludeMultiSql = params['ExcludeMultiSql']
          @SqlTemplateId = params['SqlTemplateId']
          @SqlStartTime = params['SqlStartTime']
          @QueryId = params['QueryId']
        end
      end

      # Proxy 层审计日志单条明细。字段由 DruidCommonUtil#changeLogsTdsqlProxy 和 BusinessCodeUtils 固定输出。
      class AuditProxyLogItem < TencentCloud::Common::AbstractModel
        # @param Timestamp: <p>SQL 执行时间点（格式化字符串，yyyy-MM-dd HH:mm:ss）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Timestamp: String
        # @param ClusterId: <p>集群 ID（dcdb/mariadb 集群标识，与 InstanceId 相同）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterId: String
        # @param AffectRows: <p>影响行数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AffectRows: Integer
        # @param Autocommit: <p>是否自动提交。1 表示开启，0 表示关闭。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Autocommit: String
        # @param ComType: <p>MySQL 网络协议命令类型（如 COM_QUERY、COM_CONNECT 等）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ComType: String
        # @param ConnTc: <p>新建连接耗时。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConnTc: Integer
        # @param DBHost: <p>后端 DB 实例地址（多个用英文逗号分隔）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DBHost: String
        # @param DBName: <p>SQL 执行所在的数据库名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DBName: String
        # @param ErrCode: <p>SQL 执行返回的错误码，0 表示成功。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrCode: String
        # @param ErrInfo: <p>错误信息。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrInfo: String
        # @param ExecTime: <p>SQL 执行耗时（微秒）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExecTime: Integer
        # @param HoldConns: <p>请求结束后仍占用的连接数（非事务请求通常为 0）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HoldConns: String
        # @param Host: <p>客户端来源 IP。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Host: String
        # @param Mc: <p>是否开启全局一致性读（0 否、1 是）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Mc: String
        # @param SqlStartTimeUs: <p>SQL 开始时间（微秒精度中的微秒部分）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlStartTimeUs: Integer
        # @param NewConnNum: <p>本次请求新建的连接数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NewConnNum: Integer
        # @param ProxyHost: <p>Proxy 代理节点地址。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProxyHost: String
        # @param ProxyId: <p>Proxy ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProxyId: String
        # @param QueryId: <p>查询 ID（用于关联查询）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueryId: String
        # @param SentRows: <p>返回行数（扫描结果集行数）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SentRows: Integer
        # @param Splited: <p>是否为 Proxy 改写后的查询：0 原始查询，1 改写后查询。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Splited: Integer
        # @param Sql: <p>执行的 SQL 语句原文。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Sql: String
        # @param SqlTemplate: <p>SQL 模板。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlTemplate: String
        # @param SqlTemplateId: <p>SQL 模板 ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlTemplateId: String
        # @param SqlType: <p>SQL 类型（如 Select、Insert、Create、Login、Set 等）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlType: String
        # @param Tables: <p>涉及的表（多表以英文逗号分隔）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tables: String
        # @param ThreadId: <p>线程 ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ThreadId: String
        # @param SqlStartTime: <p>SQL 开始时间（毫秒级时间戳）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlStartTime: Integer
        # @param User: <p>执行 SQL 的数据库用户名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type User: String
        # @param HostPort: <p>客户端连接的 HostPort。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HostPort: String
        # @param ProxyThread: <p>Proxy 节点处理线程 ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProxyThread: String
        # @param DbHostNum: <p>后端 DB Host 数量。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DbHostNum: String
        # @param BusinessCode: <p>业务码（由业务侧 SQL 注释中 i/o/p 等 KV 提取）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BusinessCode: String
        # @param BusinessTag: <p>业务标签（根据业务码后置补齐）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BusinessTag: String

        attr_accessor :Timestamp, :ClusterId, :AffectRows, :Autocommit, :ComType, :ConnTc, :DBHost, :DBName, :ErrCode, :ErrInfo, :ExecTime, :HoldConns, :Host, :Mc, :SqlStartTimeUs, :NewConnNum, :ProxyHost, :ProxyId, :QueryId, :SentRows, :Splited, :Sql, :SqlTemplate, :SqlTemplateId, :SqlType, :Tables, :ThreadId, :SqlStartTime, :User, :HostPort, :ProxyThread, :DbHostNum, :BusinessCode, :BusinessTag

        def initialize(timestamp=nil, clusterid=nil, affectrows=nil, autocommit=nil, comtype=nil, conntc=nil, dbhost=nil, dbname=nil, errcode=nil, errinfo=nil, exectime=nil, holdconns=nil, host=nil, mc=nil, sqlstarttimeus=nil, newconnnum=nil, proxyhost=nil, proxyid=nil, queryid=nil, sentrows=nil, splited=nil, sql=nil, sqltemplate=nil, sqltemplateid=nil, sqltype=nil, tables=nil, threadid=nil, sqlstarttime=nil, user=nil, hostport=nil, proxythread=nil, dbhostnum=nil, businesscode=nil, businesstag=nil)
          @Timestamp = timestamp
          @ClusterId = clusterid
          @AffectRows = affectrows
          @Autocommit = autocommit
          @ComType = comtype
          @ConnTc = conntc
          @DBHost = dbhost
          @DBName = dbname
          @ErrCode = errcode
          @ErrInfo = errinfo
          @ExecTime = exectime
          @HoldConns = holdconns
          @Host = host
          @Mc = mc
          @SqlStartTimeUs = sqlstarttimeus
          @NewConnNum = newconnnum
          @ProxyHost = proxyhost
          @ProxyId = proxyid
          @QueryId = queryid
          @SentRows = sentrows
          @Splited = splited
          @Sql = sql
          @SqlTemplate = sqltemplate
          @SqlTemplateId = sqltemplateid
          @SqlType = sqltype
          @Tables = tables
          @ThreadId = threadid
          @SqlStartTime = sqlstarttime
          @User = user
          @HostPort = hostport
          @ProxyThread = proxythread
          @DbHostNum = dbhostnum
          @BusinessCode = businesscode
          @BusinessTag = businesstag
        end

        def deserialize(params)
          @Timestamp = params['Timestamp']
          @ClusterId = params['ClusterId']
          @AffectRows = params['AffectRows']
          @Autocommit = params['Autocommit']
          @ComType = params['ComType']
          @ConnTc = params['ConnTc']
          @DBHost = params['DBHost']
          @DBName = params['DBName']
          @ErrCode = params['ErrCode']
          @ErrInfo = params['ErrInfo']
          @ExecTime = params['ExecTime']
          @HoldConns = params['HoldConns']
          @Host = params['Host']
          @Mc = params['Mc']
          @SqlStartTimeUs = params['SqlStartTimeUs']
          @NewConnNum = params['NewConnNum']
          @ProxyHost = params['ProxyHost']
          @ProxyId = params['ProxyId']
          @QueryId = params['QueryId']
          @SentRows = params['SentRows']
          @Splited = params['Splited']
          @Sql = params['Sql']
          @SqlTemplate = params['SqlTemplate']
          @SqlTemplateId = params['SqlTemplateId']
          @SqlType = params['SqlType']
          @Tables = params['Tables']
          @ThreadId = params['ThreadId']
          @SqlStartTime = params['SqlStartTime']
          @User = params['User']
          @HostPort = params['HostPort']
          @ProxyThread = params['ProxyThread']
          @DbHostNum = params['DbHostNum']
          @BusinessCode = params['BusinessCode']
          @BusinessTag = params['BusinessTag']
        end
      end

      # redis自治事件任务详情
      class AutonomyActionVo < TencentCloud::Common::AbstractModel
        # @param ActionId: 自治任务ID。
        # @type ActionId: Integer
        # @param EventId: 自治事件ID。
        # @type EventId: Integer
        # @param Type: 类型：支持RedisAutoScaleUp
        # @type Type: String
        # @param TriggerTime: 自治任务触发时间。格式: "yyyy-MM-dd HH:mm:ss"
        # @type TriggerTime: String
        # @param CreateTime: 自治任务创建时间。格式: "yyyy-MM-dd HH:mm:ss"
        # @type CreateTime: String
        # @param UpdateTime: 自治任务更新时间，格式: "yyyy-MM-dd HH:mm:ss"
        # @type UpdateTime: String
        # @param FinishTime: 自治任务完成时间。格式: "yyyy-MM-dd HH:mm:ss"
        # @type FinishTime: String
        # @param ExpireTime: 剩余时间，单位：秒。
        # @type ExpireTime: Integer
        # @param Reason: 触发原因。
        # @type Reason: String
        # @param Status: 自治任务状态：RUNNING，FINISHED，TERMINATED，CANCELLED
        # 其中：
        # RUNNING    - 运行中
        # FINISHED   - 已完成
        # TERMINATED - 已终止
        # CANCELLED  - 已取消
        # @type Status: String

        attr_accessor :ActionId, :EventId, :Type, :TriggerTime, :CreateTime, :UpdateTime, :FinishTime, :ExpireTime, :Reason, :Status

        def initialize(actionid=nil, eventid=nil, type=nil, triggertime=nil, createtime=nil, updatetime=nil, finishtime=nil, expiretime=nil, reason=nil, status=nil)
          @ActionId = actionid
          @EventId = eventid
          @Type = type
          @TriggerTime = triggertime
          @CreateTime = createtime
          @UpdateTime = updatetime
          @FinishTime = finishtime
          @ExpireTime = expiretime
          @Reason = reason
          @Status = status
        end

        def deserialize(params)
          @ActionId = params['ActionId']
          @EventId = params['EventId']
          @Type = params['Type']
          @TriggerTime = params['TriggerTime']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @FinishTime = params['FinishTime']
          @ExpireTime = params['ExpireTime']
          @Reason = params['Reason']
          @Status = params['Status']
        end
      end

      # 自治事件详情
      class AutonomyEventVo < TencentCloud::Common::AbstractModel
        # @param EventId: 自治事件ID。
        # @type EventId: Integer
        # @param Type: 自治事件类型：支持RunningAutoRecovery，RedisAutoScale
        # @type Type: String
        # @param Status: 自治事件状态：支持 RUNNING，FINISHED，TERMINATED
        # @type Status: String
        # @param Reason: 触发原因。
        # @type Reason: String
        # @param TriggerTime: 自治任务触发时间。
        # @type TriggerTime: Integer
        # @param LastTriggerTime: 自治任务最后触发时间。
        # @type LastTriggerTime: Integer
        # @param CreateTime: 自治任务创建时间。
        # @type CreateTime: Integer
        # @param UpdateTime: 自治任务更新时间。
        # @type UpdateTime: Integer
        # @param FinishTime: 自治任务完成时间；非结束状态的时候，该值无意义。
        # @type FinishTime: Integer

        attr_accessor :EventId, :Type, :Status, :Reason, :TriggerTime, :LastTriggerTime, :CreateTime, :UpdateTime, :FinishTime

        def initialize(eventid=nil, type=nil, status=nil, reason=nil, triggertime=nil, lasttriggertime=nil, createtime=nil, updatetime=nil, finishtime=nil)
          @EventId = eventid
          @Type = type
          @Status = status
          @Reason = reason
          @TriggerTime = triggertime
          @LastTriggerTime = lasttriggertime
          @CreateTime = createtime
          @UpdateTime = updatetime
          @FinishTime = finishtime
        end

        def deserialize(params)
          @EventId = params['EventId']
          @Type = params['Type']
          @Status = params['Status']
          @Reason = params['Reason']
          @TriggerTime = params['TriggerTime']
          @LastTriggerTime = params['LastTriggerTime']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @FinishTime = params['FinishTime']
        end
      end

      # 自治用户配置详情
      class AutonomyUserProfileInfo < TencentCloud::Common::AbstractModel
        # @param Enabled: 是否开启自治。枚举值：true，false。
        # 其中：
        # true - 开启
        # false - 关闭
        # @type Enabled: Boolean
        # @param Uin: 用户Uin。
        # @type Uin: String
        # @param MemoryUpperLimit: 内存上限。
        # @type MemoryUpperLimit: Integer
        # @param ThresholdRule: 指标阈值规则。
        # @type ThresholdRule: :class:`Tencentcloud::Dbbrain.v20210527.models.MetricThreshold`
        # @param EnabledItems: 自治功能类型。
        # @type EnabledItems: Array

        attr_accessor :Enabled, :Uin, :MemoryUpperLimit, :ThresholdRule, :EnabledItems

        def initialize(enabled=nil, uin=nil, memoryupperlimit=nil, thresholdrule=nil, enableditems=nil)
          @Enabled = enabled
          @Uin = uin
          @MemoryUpperLimit = memoryupperlimit
          @ThresholdRule = thresholdrule
          @EnabledItems = enableditems
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @Uin = params['Uin']
          @MemoryUpperLimit = params['MemoryUpperLimit']
          unless params['ThresholdRule'].nil?
            @ThresholdRule = MetricThreshold.new
            @ThresholdRule.deserialize(params['ThresholdRule'])
          end
          @EnabledItems = params['EnabledItems']
        end
      end

      # 阻塞树节点，表示一个被阻塞会话。若该会话又阻塞了其它会话，则通过children递归表达。
      class BlockingChainNode < TencentCloud::Common::AbstractModel
        # @param BlockedSessionId: <p>被阻塞会话 ID（对应 SQL Server sys.dm_exec_sessions.session_id，即 SPID）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedSessionId: Integer
        # @param BlockedTransactionId: <p>被阻塞会话事务ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedTransactionId: Integer
        # @param BlockedWaitTimeMs: <p>被阻塞会话等待时长（毫秒）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedWaitTimeMs: Integer
        # @param BlockedLockMode: <p>被阻塞会话正在等待的锁模式（SQL Server原生lock_mode枚举，常见取值：S、U、X、IS、IU、IX、SIU、SIX、UIX、Sch-S、Sch-M）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedLockMode: String
        # @param BlockedWaitResource: <p>被阻塞会话等待资源。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedWaitResource: String
        # @param BlockedLoginName: <p>被阻塞会话数据库用户。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedLoginName: String
        # @param BlockedHostName: <p>被阻塞会话客户端主机。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedHostName: String
        # @param BlockedClientApp: <p>被阻塞会话客户端应用名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedClientApp: String
        # @param BlockedStatus: <p>被阻塞会话运行时状态（SQL Server sys.dm_exec_sessions.status 文本），常见取值：running / sleeping / suspended / background。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedStatus: String
        # @param BlockedIsolationLevel: <p>被阻塞会话事务隔离级别（SQL Server 原生取值：read uncommitted / read committed / repeatable read / serializable / snapshot）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedIsolationLevel: String
        # @param BlockedTransactionName: <p>被阻塞会话当前显式事务名（XEvent transactionname）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedTransactionName: String
        # @param BlockedTranCount: <p>被阻塞会话当前显式事务嵌套层数（XEvent trancount）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedTranCount: Integer
        # @param BlockedLastTranStarted: <p>被阻塞会话显式事务 BEGIN TRAN 时刻（XEvent lasttranstarted，SQL Server 服务端本地时区的 ISO 8601 字符串，无时区后缀）。多语句事务场景下比 lastbatchstarted 更稳定。咨视值 1900-01-01T00:00:00 表示未知。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedLastTranStarted: String
        # @param BlockedInputBuffer: <p>被阻塞会话正在执行的 SQL 原文（对应 DBCC INPUTBUFFER 返回内容，单条最长 16KB，超长截断）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedInputBuffer: String
        # @param BlockedSqlTemplate: <p>被阻塞SQL归一化模板。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedSqlTemplate: String
        # @param BlockedSqlMd5: <p>被阻塞SQL模板MD5。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedSqlMd5: String
        # @param RootCause: <p>根因分类（继承自所属报告的rootCause）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RootCause: String
        # @param ReportTime: <p>本节点上报事件时间（__time），格式：yyyy-MM-dd HH:mm:ss。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReportTime: String
        # @param Children: <p>本节点又阻塞的下级会话（可能为空）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Children: Array

        attr_accessor :BlockedSessionId, :BlockedTransactionId, :BlockedWaitTimeMs, :BlockedLockMode, :BlockedWaitResource, :BlockedLoginName, :BlockedHostName, :BlockedClientApp, :BlockedStatus, :BlockedIsolationLevel, :BlockedTransactionName, :BlockedTranCount, :BlockedLastTranStarted, :BlockedInputBuffer, :BlockedSqlTemplate, :BlockedSqlMd5, :RootCause, :ReportTime, :Children

        def initialize(blockedsessionid=nil, blockedtransactionid=nil, blockedwaittimems=nil, blockedlockmode=nil, blockedwaitresource=nil, blockedloginname=nil, blockedhostname=nil, blockedclientapp=nil, blockedstatus=nil, blockedisolationlevel=nil, blockedtransactionname=nil, blockedtrancount=nil, blockedlasttranstarted=nil, blockedinputbuffer=nil, blockedsqltemplate=nil, blockedsqlmd5=nil, rootcause=nil, reporttime=nil, children=nil)
          @BlockedSessionId = blockedsessionid
          @BlockedTransactionId = blockedtransactionid
          @BlockedWaitTimeMs = blockedwaittimems
          @BlockedLockMode = blockedlockmode
          @BlockedWaitResource = blockedwaitresource
          @BlockedLoginName = blockedloginname
          @BlockedHostName = blockedhostname
          @BlockedClientApp = blockedclientapp
          @BlockedStatus = blockedstatus
          @BlockedIsolationLevel = blockedisolationlevel
          @BlockedTransactionName = blockedtransactionname
          @BlockedTranCount = blockedtrancount
          @BlockedLastTranStarted = blockedlasttranstarted
          @BlockedInputBuffer = blockedinputbuffer
          @BlockedSqlTemplate = blockedsqltemplate
          @BlockedSqlMd5 = blockedsqlmd5
          @RootCause = rootcause
          @ReportTime = reporttime
          @Children = children
        end

        def deserialize(params)
          @BlockedSessionId = params['BlockedSessionId']
          @BlockedTransactionId = params['BlockedTransactionId']
          @BlockedWaitTimeMs = params['BlockedWaitTimeMs']
          @BlockedLockMode = params['BlockedLockMode']
          @BlockedWaitResource = params['BlockedWaitResource']
          @BlockedLoginName = params['BlockedLoginName']
          @BlockedHostName = params['BlockedHostName']
          @BlockedClientApp = params['BlockedClientApp']
          @BlockedStatus = params['BlockedStatus']
          @BlockedIsolationLevel = params['BlockedIsolationLevel']
          @BlockedTransactionName = params['BlockedTransactionName']
          @BlockedTranCount = params['BlockedTranCount']
          @BlockedLastTranStarted = params['BlockedLastTranStarted']
          @BlockedInputBuffer = params['BlockedInputBuffer']
          @BlockedSqlTemplate = params['BlockedSqlTemplate']
          @BlockedSqlMd5 = params['BlockedSqlMd5']
          @RootCause = params['RootCause']
          @ReportTime = params['ReportTime']
          unless params['Children'].nil?
            @Children = []
            params['Children'].each do |i|
              blockingchainnode_tmp = BlockingChainNode.new
              blockingchainnode_tmp.deserialize(i)
              @Children << blockingchainnode_tmp
            end
          end
        end
      end

      # 阻塞树，一棵阻塞链的完整视图。一棵树的定义：同一(instanceId, monitorLoop)下，通过blocker/blocked边可达构成的一个连通分量。根节点是入度为0的会话（即从未被任何会话阻塞的头blocker）。一个monitorLoop可能对应多棵独立阻塞树。
      class BlockingChainTree < TencentCloud::Common::AbstractModel
        # @param MonitorLoop: <p>监控轮次ID（同一实例内唯一标识一次采集快照，同一快照可包含多棵独立阻塞树）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MonitorLoop: String
        # @param DatabaseName: <p>阻塞发生所在的数据库名称（整条链路隶属同一 database，放在树级返回一次即可）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseName: String
        # @param BlockingSessionId: <p>头阻塞会话ID（对应 SQL Server sys.dm_exec_sessions.session_id，即 SPID）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingSessionId: Integer
        # @param BlockingTransactionId: <p>头阻塞会话事务ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingTransactionId: Integer
        # @param BlockingLoginName: <p>头阻塞会话数据库用户。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingLoginName: String
        # @param BlockingHostName: <p>头阻塞会话客户端主机。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingHostName: String
        # @param BlockingClientApp: <p>头阻塞会话客户端应用名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingClientApp: String
        # @param BlockingStatus: <p>头阻塞会话运行时状态（SQL Server sys.dm_exec_sessions.status 文本），常见取值：running / sleeping / suspended / background。sleeping + BlockingTranCount&gt;0 是 C2_SLEEPING_UNCOMMITTED（休眠会话持未提交事务）的直接证据。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingStatus: String
        # @param BlockingIsolationLevel: <p>头阻塞会话事务隔离级别（SQL Server 原生取值：read uncommitted / read committed / repeatable read / serializable / snapshot）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingIsolationLevel: String
        # @param BlockingTranCount: <p>头阻塞会话当前显式事务嵌套层数（XEvent trancount）。&gt;0 表示持有显式事务；与 BlockingStatus=sleeping 组合是 C2_SLEEPING_UNCOMMITTED（休眠会话持未提交事务）的直接证据。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingTranCount: Integer
        # @param BlockingInputBuffer: <p>头阻塞会话正在执行的 SQL 原文（对应 DBCC INPUTBUFFER 返回内容，单条最长 16KB，超长截断）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingInputBuffer: String
        # @param BlockingSqlTemplate: <p>头阻塞SQL归一化模板。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingSqlTemplate: String
        # @param BlockingSqlMd5: <p>头阻塞SQL模板MD5。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingSqlMd5: String
        # @param BlockingWaitTimeMs: <p>头阻塞会话自身的等待时长（毫秒，来自XML blocking-process/process的waittime属性）。多数场景为0。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingWaitTimeMs: Integer
        # @param RootCause: <p>根因分类。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RootCause: String
        # @param RootCauseDesc: <p>根因分类的可读中文描述（服务端已完成中文化，前端可直接展示；与 RootCause 代号一一对应；未识别或空值统一返回“未识别”）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RootCauseDesc: String
        # @param StartTime: <p>该链路阻塞事件的起始时间（该树内__time最小值），格式：yyyy-MM-dd HH:mm:ss。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartTime: String
        # @param EndTime: <p>该链路阻塞事件的结束时间（该树内__time最大值），格式：yyyy-MM-dd HH:mm:ss。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: String
        # @param DurationMs: <p>该链路最长等待时长（毫秒），作为链路影响时长。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DurationMs: Integer
        # @param ChainLength: <p>该链路被阻塞会话数（等价于树节点数-1，即受影响会话数）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChainLength: Integer
        # @param ChainDepth: <p>树深度（根节点为0，最长路径的深度）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChainDepth: Integer
        # @param Details: <p>被阻塞节点子树（可能为空，也可能多叉或多层）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Details: Array

        attr_accessor :MonitorLoop, :DatabaseName, :BlockingSessionId, :BlockingTransactionId, :BlockingLoginName, :BlockingHostName, :BlockingClientApp, :BlockingStatus, :BlockingIsolationLevel, :BlockingTranCount, :BlockingInputBuffer, :BlockingSqlTemplate, :BlockingSqlMd5, :BlockingWaitTimeMs, :RootCause, :RootCauseDesc, :StartTime, :EndTime, :DurationMs, :ChainLength, :ChainDepth, :Details

        def initialize(monitorloop=nil, databasename=nil, blockingsessionid=nil, blockingtransactionid=nil, blockingloginname=nil, blockinghostname=nil, blockingclientapp=nil, blockingstatus=nil, blockingisolationlevel=nil, blockingtrancount=nil, blockinginputbuffer=nil, blockingsqltemplate=nil, blockingsqlmd5=nil, blockingwaittimems=nil, rootcause=nil, rootcausedesc=nil, starttime=nil, endtime=nil, durationms=nil, chainlength=nil, chaindepth=nil, details=nil)
          @MonitorLoop = monitorloop
          @DatabaseName = databasename
          @BlockingSessionId = blockingsessionid
          @BlockingTransactionId = blockingtransactionid
          @BlockingLoginName = blockingloginname
          @BlockingHostName = blockinghostname
          @BlockingClientApp = blockingclientapp
          @BlockingStatus = blockingstatus
          @BlockingIsolationLevel = blockingisolationlevel
          @BlockingTranCount = blockingtrancount
          @BlockingInputBuffer = blockinginputbuffer
          @BlockingSqlTemplate = blockingsqltemplate
          @BlockingSqlMd5 = blockingsqlmd5
          @BlockingWaitTimeMs = blockingwaittimems
          @RootCause = rootcause
          @RootCauseDesc = rootcausedesc
          @StartTime = starttime
          @EndTime = endtime
          @DurationMs = durationms
          @ChainLength = chainlength
          @ChainDepth = chaindepth
          @Details = details
        end

        def deserialize(params)
          @MonitorLoop = params['MonitorLoop']
          @DatabaseName = params['DatabaseName']
          @BlockingSessionId = params['BlockingSessionId']
          @BlockingTransactionId = params['BlockingTransactionId']
          @BlockingLoginName = params['BlockingLoginName']
          @BlockingHostName = params['BlockingHostName']
          @BlockingClientApp = params['BlockingClientApp']
          @BlockingStatus = params['BlockingStatus']
          @BlockingIsolationLevel = params['BlockingIsolationLevel']
          @BlockingTranCount = params['BlockingTranCount']
          @BlockingInputBuffer = params['BlockingInputBuffer']
          @BlockingSqlTemplate = params['BlockingSqlTemplate']
          @BlockingSqlMd5 = params['BlockingSqlMd5']
          @BlockingWaitTimeMs = params['BlockingWaitTimeMs']
          @RootCause = params['RootCause']
          @RootCauseDesc = params['RootCauseDesc']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @DurationMs = params['DurationMs']
          @ChainLength = params['ChainLength']
          @ChainDepth = params['ChainDepth']
          unless params['Details'].nil?
            @Details = []
            params['Details'].each do |i|
              blockingchainnode_tmp = BlockingChainNode.new
              blockingchainnode_tmp.deserialize(i)
              @Details << blockingchainnode_tmp
            end
          end
        end
      end

      # 阻塞日志扁平明细行：一次blocked_process_report（blocker→blocked边）在某一次monitorLoop内被lock monitor捕获的瞬时数据。
      class BlockingLogItem < TencentCloud::Common::AbstractModel
        # @param ReportTime: <p>本条明细行上报时间（事件时间，__time；时区UTC+8），格式：yyyy-MM-dd HH:mm:ss。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReportTime: String
        # @param MonitorLoop: <p>监控轮次ID（同一实例内唯一标识一次采集快照，可透传至DescribeBlockingLockTree下钻查看完整阻塞树）。文本承载数值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MonitorLoop: String
        # @param DurationMs: <p>被阻塞方的等待时长（毫秒）。来源：Kafka顶层Fields.duration÷1000（微秒→毫秒），来自SQL Server内核XEvent事件的duration字段。与BlockedWaitTimeMs来源不同但通常非常接近（非严格相等，两者为同一事件的两个独立快照）；仅为OrderBy=durationMs排序别名保留。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DurationMs: Integer
        # @param DatabaseName: <p>阻塞发生所在的数据库名称。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseName: String
        # @param DatabaseId: <p>阻塞发生所在的数据库 ID（Fields.database_id，对应 SQL Server sys.databases.database_id）。可配合 DatabaseName 使用：ID 稳定、Name 易读；Name 在重命名场景下会变化，ID 则不会。采样为空时该字段不返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseId: Integer
        # @param ObjectId: <p>阻塞锁资源归属的对象 ID（Fields.object_id，对应 SQL Server sys.objects.object_id）。标识具体的表/视图/存储过程等用户对象；可结合 sys.objects 元数据查询对象名。采样为空时该字段不返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ObjectId: Integer
        # @param IndexId: <p>阻塞锁资源归属的索引 ID（Fields.index_id，对应 SQL Server sys.indexes.index_id）。常见取值：0=堆（无聚集索引）、1=聚集索引、&gt;1=非聚集索引；&gt;250 通常为系统内部索引（如全文/XML/空间索引），诊断时按&quot;是否为用户索引&quot;判断即可。采样为空时该字段不返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexId: Integer
        # @param RootCause: <p>根因分类（与枚举BlockingRootCause一一对应）。取值：C1_LONG_QUERY=长查询正常运行阻塞；C2_SLEEPING_UNCOMMITTED=休眠会话且存在未提交事务；C3_CLIENT_NOT_FETCHING=客户端未取完结果行；C4_APP_DEADLOCK=应用层分布式死锁；C5_ROLLBACK=会话正在rollback；C6_ORPHAN_TRANSACTION=孤立事务；UNKNOWN=未识别。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RootCause: String
        # @param RootCauseDesc: <p>根因分类的可读中文描述（服务端已完成中文化，前端可直接展示；与RootCause代号一一对应，例如C1_LONG_QUERY→&quot;长查询正常运行阻塞，考虑优化SQL/索引&quot;，未识别或空值统一返回&quot;未识别&quot;）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RootCauseDesc: String
        # @param BlockingSessionId: <p>头阻塞会话 ID（对应 SQL Server sys.dm_exec_sessions.session_id，即 SPID）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingSessionId: Integer
        # @param BlockingLoginName: <p>头阻塞会话数据库用户。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingLoginName: String
        # @param BlockingHostName: <p>头阻塞会话客户端主机。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingHostName: String
        # @param BlockingClientApp: <p>头阻塞会话客户端应用名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingClientApp: String
        # @param BlockingStatus: <p>头阻塞会话运行时状态（SQL Server sys.dm_exec_sessions.status文本），常见取值：running / sleeping / suspended / background。sleeping+trancount&gt;0是C2_SLEEPING_UNCOMMITTED（休眠会话持未提交事务）的直接证据。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingStatus: String
        # @param BlockingIsolationLevel: <p>头阻塞会话事务隔离级别（SQL Server原生取值：read uncommitted / read committed / repeatable read / serializable / snapshot）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingIsolationLevel: String
        # @param BlockingTransactionName: <p>头阻塞会话当前显式事务名（XEvent transactionname，如user_transaction / implicit_transaction）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingTransactionName: String
        # @param BlockingTranCount: <p>头阻塞会话当前显式事务嵌套层数（XEvent trancount）。&gt;0表示持有显式事务；与BlockingStatus=sleeping组合是C2_SLEEPING_UNCOMMITTED（休眠会话持未提交事务）的直接证据。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingTranCount: Integer
        # @param BlockingLastTranStarted: <p>头阻塞会话显式事务BEGIN TRAN时刻（XEvent lasttranstarted，SQL Server服务端本地时区的ISO 8601字符串，无时区后缀）。该字段代表事务持锁开始时刻：ReportTime-BlockingLastTranStarted≈事务持锁时长，用于C1_LONG_QUERY / C6_ORPHAN_TRANSACTION根因复核；在多语句事务场景下比lastbatchstarted更稳定（不会被每个新batch刷新）。值为空表示XML未提供该属性（blocking-process侧常见）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingLastTranStarted: String
        # @param BlockingInputBuffer: <p>头阻塞会话正在执行的SQL原文（对应DBCC INPUTBUFFER返回内容，单条最长16KB，超长截断）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingInputBuffer: String
        # @param BlockingSqlTemplate: <p>头阻塞SQL归一化模板。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingSqlTemplate: String
        # @param BlockingSqlMd5: <p>头阻塞SQL模板MD5。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingSqlMd5: String
        # @param BlockingLockMode: <p>头阻塞会话持有或请求的锁模式（SQL Server原生lock_mode枚举；blocker通常不处于等锁状态，该字段多为空）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingLockMode: String
        # @param BlockingWaitTimeMs: <p>头阻塞会话自身的等待时长（毫秒）。多数场景为0。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockingWaitTimeMs: Integer
        # @param BlockedSessionId: <p>被阻塞会话 ID（对应 SQL Server sys.dm_exec_sessions.session_id，即 SPID）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedSessionId: Integer
        # @param BlockedTransactionId: <p>被阻塞会话事务ID（SQL Server transaction_id，bigint）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedTransactionId: Integer
        # @param BlockedWaitTimeMs: <p>被阻塞会话等待时长（毫秒）。来源：XML &lt;blocked-process&gt;&lt;process waittime&gt;属性（来自ys.dm_os_waiting_tasks.wait_duration_ms在report生成瞬间的快照）。与DurationMs来源不同但通常非常接近；仅为OrderBy=blockedWaitTimeMs排序别名保留。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedWaitTimeMs: Integer
        # @param BlockedLockMode: <p>被阻塞会话正在等待的锁模式（SQL Server原生lock_mode枚举，常见取值：S、U、X、IS、IU、IX、SIU、SIX、UIX、Sch-S、Sch-M）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedLockMode: String
        # @param BlockedWaitResource: <p>被阻塞会话等待资源。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedWaitResource: String
        # @param BlockedLoginName: <p>被阻塞会话数据库用户。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedLoginName: String
        # @param BlockedHostName: <p>被阻塞会话客户端主机。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedHostName: String
        # @param BlockedClientApp: <p>被阻塞会话客户端应用名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedClientApp: String
        # @param BlockedStatus: <p>被阻塞会话运行时状态（SQL Server sys.dm_exec_sessions.status文本），常见取值：running / sleeping / suspended / background。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedStatus: String
        # @param BlockedIsolationLevel: <p>被阻塞会话事务隔离级别（SQL Server原生取值：read uncommitted / read committed / repeatable read / serializable / snapshot）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedIsolationLevel: String
        # @param BlockedTransactionName: <p>被阻塞会话当前显式事务名（XEvent transactionname）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedTransactionName: String
        # @param BlockedTranCount: <p>被阻塞会话当前显式事务嵌套层数（XEvent trancount）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedTranCount: Integer
        # @param BlockedLastTranStarted: <p>被阻塞会话显式事务BEGIN TRAN时刻（XEvent lasttranstarted，SQL Server服务端本地时区的ISO 8601字符串，无时区后缀）。该字段代表事务开始时刻，在多语句事务场景下比lastbatchstarted更稳定。咨视值1900-01-01T00:00:00表示未知。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedLastTranStarted: String
        # @param BlockedInputBuffer: <p>被阻塞会话正在执行的SQL原文（对应DBCC INPUTBUFFER返回内容，单条最长16KB，超长截断）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedInputBuffer: String
        # @param BlockedSqlTemplate: <p>被阻塞SQL归一化模板。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedSqlTemplate: String
        # @param BlockedSqlMd5: <p>被阻塞SQL模板MD5。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedSqlMd5: String
        # @param BlockedProcessXml: <p>被阻塞方 blocked_process_report 原始 XML 文本（含完整执行计划、等待链、死锁明细等原始现场；字段体积较大，KB 级起步）。仅当请求参数 WithXml=true 时才返回；默认 false 时该字段省略，不出现在响应体中。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BlockedProcessXml: String

        attr_accessor :ReportTime, :MonitorLoop, :DurationMs, :DatabaseName, :DatabaseId, :ObjectId, :IndexId, :RootCause, :RootCauseDesc, :BlockingSessionId, :BlockingLoginName, :BlockingHostName, :BlockingClientApp, :BlockingStatus, :BlockingIsolationLevel, :BlockingTransactionName, :BlockingTranCount, :BlockingLastTranStarted, :BlockingInputBuffer, :BlockingSqlTemplate, :BlockingSqlMd5, :BlockingLockMode, :BlockingWaitTimeMs, :BlockedSessionId, :BlockedTransactionId, :BlockedWaitTimeMs, :BlockedLockMode, :BlockedWaitResource, :BlockedLoginName, :BlockedHostName, :BlockedClientApp, :BlockedStatus, :BlockedIsolationLevel, :BlockedTransactionName, :BlockedTranCount, :BlockedLastTranStarted, :BlockedInputBuffer, :BlockedSqlTemplate, :BlockedSqlMd5, :BlockedProcessXml

        def initialize(reporttime=nil, monitorloop=nil, durationms=nil, databasename=nil, databaseid=nil, objectid=nil, indexid=nil, rootcause=nil, rootcausedesc=nil, blockingsessionid=nil, blockingloginname=nil, blockinghostname=nil, blockingclientapp=nil, blockingstatus=nil, blockingisolationlevel=nil, blockingtransactionname=nil, blockingtrancount=nil, blockinglasttranstarted=nil, blockinginputbuffer=nil, blockingsqltemplate=nil, blockingsqlmd5=nil, blockinglockmode=nil, blockingwaittimems=nil, blockedsessionid=nil, blockedtransactionid=nil, blockedwaittimems=nil, blockedlockmode=nil, blockedwaitresource=nil, blockedloginname=nil, blockedhostname=nil, blockedclientapp=nil, blockedstatus=nil, blockedisolationlevel=nil, blockedtransactionname=nil, blockedtrancount=nil, blockedlasttranstarted=nil, blockedinputbuffer=nil, blockedsqltemplate=nil, blockedsqlmd5=nil, blockedprocessxml=nil)
          @ReportTime = reporttime
          @MonitorLoop = monitorloop
          @DurationMs = durationms
          @DatabaseName = databasename
          @DatabaseId = databaseid
          @ObjectId = objectid
          @IndexId = indexid
          @RootCause = rootcause
          @RootCauseDesc = rootcausedesc
          @BlockingSessionId = blockingsessionid
          @BlockingLoginName = blockingloginname
          @BlockingHostName = blockinghostname
          @BlockingClientApp = blockingclientapp
          @BlockingStatus = blockingstatus
          @BlockingIsolationLevel = blockingisolationlevel
          @BlockingTransactionName = blockingtransactionname
          @BlockingTranCount = blockingtrancount
          @BlockingLastTranStarted = blockinglasttranstarted
          @BlockingInputBuffer = blockinginputbuffer
          @BlockingSqlTemplate = blockingsqltemplate
          @BlockingSqlMd5 = blockingsqlmd5
          @BlockingLockMode = blockinglockmode
          @BlockingWaitTimeMs = blockingwaittimems
          @BlockedSessionId = blockedsessionid
          @BlockedTransactionId = blockedtransactionid
          @BlockedWaitTimeMs = blockedwaittimems
          @BlockedLockMode = blockedlockmode
          @BlockedWaitResource = blockedwaitresource
          @BlockedLoginName = blockedloginname
          @BlockedHostName = blockedhostname
          @BlockedClientApp = blockedclientapp
          @BlockedStatus = blockedstatus
          @BlockedIsolationLevel = blockedisolationlevel
          @BlockedTransactionName = blockedtransactionname
          @BlockedTranCount = blockedtrancount
          @BlockedLastTranStarted = blockedlasttranstarted
          @BlockedInputBuffer = blockedinputbuffer
          @BlockedSqlTemplate = blockedsqltemplate
          @BlockedSqlMd5 = blockedsqlmd5
          @BlockedProcessXml = blockedprocessxml
        end

        def deserialize(params)
          @ReportTime = params['ReportTime']
          @MonitorLoop = params['MonitorLoop']
          @DurationMs = params['DurationMs']
          @DatabaseName = params['DatabaseName']
          @DatabaseId = params['DatabaseId']
          @ObjectId = params['ObjectId']
          @IndexId = params['IndexId']
          @RootCause = params['RootCause']
          @RootCauseDesc = params['RootCauseDesc']
          @BlockingSessionId = params['BlockingSessionId']
          @BlockingLoginName = params['BlockingLoginName']
          @BlockingHostName = params['BlockingHostName']
          @BlockingClientApp = params['BlockingClientApp']
          @BlockingStatus = params['BlockingStatus']
          @BlockingIsolationLevel = params['BlockingIsolationLevel']
          @BlockingTransactionName = params['BlockingTransactionName']
          @BlockingTranCount = params['BlockingTranCount']
          @BlockingLastTranStarted = params['BlockingLastTranStarted']
          @BlockingInputBuffer = params['BlockingInputBuffer']
          @BlockingSqlTemplate = params['BlockingSqlTemplate']
          @BlockingSqlMd5 = params['BlockingSqlMd5']
          @BlockingLockMode = params['BlockingLockMode']
          @BlockingWaitTimeMs = params['BlockingWaitTimeMs']
          @BlockedSessionId = params['BlockedSessionId']
          @BlockedTransactionId = params['BlockedTransactionId']
          @BlockedWaitTimeMs = params['BlockedWaitTimeMs']
          @BlockedLockMode = params['BlockedLockMode']
          @BlockedWaitResource = params['BlockedWaitResource']
          @BlockedLoginName = params['BlockedLoginName']
          @BlockedHostName = params['BlockedHostName']
          @BlockedClientApp = params['BlockedClientApp']
          @BlockedStatus = params['BlockedStatus']
          @BlockedIsolationLevel = params['BlockedIsolationLevel']
          @BlockedTransactionName = params['BlockedTransactionName']
          @BlockedTranCount = params['BlockedTranCount']
          @BlockedLastTranStarted = params['BlockedLastTranStarted']
          @BlockedInputBuffer = params['BlockedInputBuffer']
          @BlockedSqlTemplate = params['BlockedSqlTemplate']
          @BlockedSqlMd5 = params['BlockedSqlMd5']
          @BlockedProcessXml = params['BlockedProcessXml']
        end
      end

      # 阻塞趋势时序点，表示某个粒度 bucket 的阻塞聚合统计。
      class BlockingTrendPoint < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>该 bucket 的实际聚合区间左端（含），格式：yyyy-MM-dd HH:mm:ss。聚合区间为前闭后开 [StartTime, EndTime)。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartTime: String
        # @param EndTime: <p>该 bucket 的实际聚合区间右端（不含），格式：yyyy-MM-dd HH:mm:ss。即 StartTime + GranularityMs。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: String
        # @param LockCount: <p>该 bucket 内的阻塞 report 行数（底层 blocked_process_report 事件数），无数据 bucket 返回 0。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LockCount: Integer
        # @param MonitorLoopCount: <p>该 bucket 内观测到的不同 monitorLoop 数量（lock monitor 扫描快照数），无数据 bucket 返回 0。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MonitorLoopCount: Integer

        attr_accessor :StartTime, :EndTime, :LockCount, :MonitorLoopCount

        def initialize(starttime=nil, endtime=nil, lockcount=nil, monitorloopcount=nil)
          @StartTime = starttime
          @EndTime = endtime
          @LockCount = lockcount
          @MonitorLoopCount = monitorloopcount
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @LockCount = params['LockCount']
          @MonitorLoopCount = params['MonitorLoopCount']
        end
      end

      # CancelDBAutonomyAction请求参数结构体
      class CancelDBAutonomyActionRequest < TencentCloud::Common::AbstractModel
        # @param ActionId: 自治任务ID。
        # @type ActionId: Integer
        # @param InstanceId: 实列ID。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值包括： "redis" - 云数据库 Redis。
        # @type Product: String

        attr_accessor :ActionId, :InstanceId, :Product

        def initialize(actionid=nil, instanceid=nil, product=nil)
          @ActionId = actionid
          @InstanceId = instanceid
          @Product = product
        end

        def deserialize(params)
          @ActionId = params['ActionId']
          @InstanceId = params['InstanceId']
          @Product = params['Product']
        end
      end

      # CancelDBAutonomyAction返回参数结构体
      class CancelDBAutonomyActionResponse < TencentCloud::Common::AbstractModel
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

      # CancelDBAutonomyEvent请求参数结构体
      class CancelDBAutonomyEventRequest < TencentCloud::Common::AbstractModel
        # @param EventId: 自治事件ID。
        # @type EventId: Integer
        # @param InstanceId: 实列ID。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值包括： "redis" - 云数据库 Redis。
        # @type Product: String

        attr_accessor :EventId, :InstanceId, :Product

        def initialize(eventid=nil, instanceid=nil, product=nil)
          @EventId = eventid
          @InstanceId = instanceid
          @Product = product
        end

        def deserialize(params)
          @EventId = params['EventId']
          @InstanceId = params['InstanceId']
          @Product = params['Product']
        end
      end

      # CancelDBAutonomyEvent返回参数结构体
      class CancelDBAutonomyEventResponse < TencentCloud::Common::AbstractModel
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

      # CancelKillTask请求参数结构体
      class CancelKillTaskRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值包括： "mysql" - 云数据库 MySQL， "cynosdb" - 云数据库 CynosDB  for MySQL，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :Product

        def initialize(instanceid=nil, product=nil)
          @InstanceId = instanceid
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
        end
      end

      # CancelKillTask返回参数结构体
      class CancelKillTaskResponse < TencentCloud::Common::AbstractModel
        # @param Status: kill会话任务终止成功返回1。
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :RequestId

        def initialize(status=nil, requestid=nil)
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # CancelRedisBigKeyAnalysisTasks请求参数结构体
      class CancelRedisBigKeyAnalysisTasksRequest < TencentCloud::Common::AbstractModel
        # @param AsyncRequestIds: 自治任务ID。
        # @type AsyncRequestIds: Array
        # @param InstanceId: 实列ID。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值包括： "redis" - 云数据库 Redis。
        # @type Product: String

        attr_accessor :AsyncRequestIds, :InstanceId, :Product

        def initialize(asyncrequestids=nil, instanceid=nil, product=nil)
          @AsyncRequestIds = asyncrequestids
          @InstanceId = instanceid
          @Product = product
        end

        def deserialize(params)
          @AsyncRequestIds = params['AsyncRequestIds']
          @InstanceId = params['InstanceId']
          @Product = params['Product']
        end
      end

      # CancelRedisBigKeyAnalysisTasks返回参数结构体
      class CancelRedisBigKeyAnalysisTasksResponse < TencentCloud::Common::AbstractModel
        # @param Status: 终止大Key任务结果；0-成功。
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :RequestId

        def initialize(status=nil, requestid=nil)
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # CloseAuditService请求参数结构体
      class CloseAuditServiceRequest < TencentCloud::Common::AbstractModel
        # @param Product: 服务产品类型，支持值包括： "dcdb" - 云数据库 Tdsql， "mariadb" - 云数据库 MariaDB。
        # @type Product: String
        # @param NodeRequestType: NodeRequestType主要标识数据库产品类型，与Product保持一致。如："dcdb" ,"mariadb"。
        # @type NodeRequestType: String
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String

        attr_accessor :Product, :NodeRequestType, :InstanceId

        def initialize(product=nil, noderequesttype=nil, instanceid=nil)
          @Product = product
          @NodeRequestType = noderequesttype
          @InstanceId = instanceid
        end

        def deserialize(params)
          @Product = params['Product']
          @NodeRequestType = params['NodeRequestType']
          @InstanceId = params['InstanceId']
        end
      end

      # CloseAuditService返回参数结构体
      class CloseAuditServiceResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 0-关闭审计成功，非0关闭审计失败。
        # @type TaskId: Integer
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

      # redis延迟分布区间详情
      class CmdCostGroup < TencentCloud::Common::AbstractModel
        # @param Percent: 该延迟区间内命令数占总命令数百分比
        # @type Percent: Float
        # @param CostUpperLimit: 延迟区间上界，单位ms
        # @type CostUpperLimit: String
        # @param CostLowerLimit: 延迟区间下界，单位ms
        # @type CostLowerLimit: String
        # @param Count: 该延迟区间内命令次数
        # @type Count: Integer

        attr_accessor :Percent, :CostUpperLimit, :CostLowerLimit, :Count

        def initialize(percent=nil, costupperlimit=nil, costlowerlimit=nil, count=nil)
          @Percent = percent
          @CostUpperLimit = costupperlimit
          @CostLowerLimit = costlowerlimit
          @Count = count
        end

        def deserialize(params)
          @Percent = params['Percent']
          @CostUpperLimit = params['CostUpperLimit']
          @CostLowerLimit = params['CostLowerLimit']
          @Count = params['Count']
        end
      end

      # redis命令延迟趋势
      class CmdPerfInfo < TencentCloud::Common::AbstractModel
        # @param Command: redis命令
        # @type Command: String
        # @param SeriesData: 监控数据
        # @type SeriesData: :class:`Tencentcloud::Dbbrain.v20210527.models.MonitorMetricSeriesData`

        attr_accessor :Command, :SeriesData

        def initialize(command=nil, seriesdata=nil)
          @Command = command
          @SeriesData = seriesdata
        end

        def deserialize(params)
          @Command = params['Command']
          unless params['SeriesData'].nil?
            @SeriesData = MonitorMetricSeriesData.new
            @SeriesData.deserialize(params['SeriesData'])
          end
        end
      end

      # 联系人contact描述。
      class ContactItem < TencentCloud::Common::AbstractModel
        # @param Id: 联系人id。
        # @type Id: Integer
        # @param Name: 联系人姓名。
        # @type Name: String
        # @param Mail: 联系人绑定的邮箱。
        # @type Mail: String

        attr_accessor :Id, :Name, :Mail

        def initialize(id=nil, name=nil, mail=nil)
          @Id = id
          @Name = name
          @Mail = mail
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Mail = params['Mail']
        end
      end

      # CreateAuditLogFile请求参数结构体
      class CreateAuditLogFileRequest < TencentCloud::Common::AbstractModel
        # @param Product: 服务产品类型，支持值包括： "dcdb" - 云数据库 Tdsql， "mariadb" - 云数据库 MariaDB for MariaDB。
        # @type Product: String
        # @param NodeRequestType: 与Product保持一致。如："dcdb" ,"mariadb"
        # @type NodeRequestType: String
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param StartTime: 开始时间，如“2025-03-17T00:00:00+00:00”。
        # @type StartTime: String
        # @param EndTime: 结束时间，如“2025-03-17T01:00:00+00:00”。
        # @type EndTime: String
        # @param Filter: 过滤条件。可按设置的过滤条件过滤日志。
        # @type Filter: :class:`Tencentcloud::Dbbrain.v20210527.models.AuditLogFilter`

        attr_accessor :Product, :NodeRequestType, :InstanceId, :StartTime, :EndTime, :Filter

        def initialize(product=nil, noderequesttype=nil, instanceid=nil, starttime=nil, endtime=nil, filter=nil)
          @Product = product
          @NodeRequestType = noderequesttype
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Filter = filter
        end

        def deserialize(params)
          @Product = params['Product']
          @NodeRequestType = params['NodeRequestType']
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          unless params['Filter'].nil?
            @Filter = AuditLogFilter.new
            @Filter.deserialize(params['Filter'])
          end
        end
      end

      # CreateAuditLogFile返回参数结构体
      class CreateAuditLogFileResponse < TencentCloud::Common::AbstractModel
        # @param AsyncRequestId: 审计日志文件下载的任务ID
        # @type AsyncRequestId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AsyncRequestId, :RequestId

        def initialize(asyncrequestid=nil, requestid=nil)
          @AsyncRequestId = asyncrequestid
          @RequestId = requestid
        end

        def deserialize(params)
          @AsyncRequestId = params['AsyncRequestId']
          @RequestId = params['RequestId']
        end
      end

      # CreateDBDiagReportTask请求参数结构体
      class CreateDBDiagReportTaskRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。可通过 <a href="https://cloud.tencent.com/document/api/1130/57798">DescribeDiagDBInstances</a> 接口获取。TDSQL MySQL数据库类型，实例ID应填写为“实例ID&amp;分片ID”的格式。</p>
        # @type InstanceId: String
        # @param StartTime: <p>开始时间，如“2020-11-08T14:00:00+08:00”。</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间，如“2020-11-09T14:00:00+08:00”。</p>
        # @type EndTime: String
        # @param SendMailFlag: <p>是否发送邮件: 0 - 否，1 - 是。</p>
        # @type SendMailFlag: Integer
        # @param ContactPerson: <p>接收邮件的联系人ID数组。</p>
        # @type ContactPerson: Array
        # @param ContactGroup: <p>接收邮件的联系组ID数组。</p>
        # @type ContactGroup: Array
        # @param Product: <p>服务产品类型，支持值：&quot;mysql&quot; - 云数据库 MySQL；&quot;cynosdb&quot; - 云数据库 TDSQL-C for MySQL，&quot;redis&quot; - 云数据库 Redis，&quot;mongodb&quot; - 云数据库 MongoDB，&quot;mariadb&quot; - 云数据库 MariaDB，&quot;dcdb&quot; - 云数据库 TDSQL MySQL，默认为&quot;mysql&quot;。</p>
        # @type Product: String

        attr_accessor :InstanceId, :StartTime, :EndTime, :SendMailFlag, :ContactPerson, :ContactGroup, :Product

        def initialize(instanceid=nil, starttime=nil, endtime=nil, sendmailflag=nil, contactperson=nil, contactgroup=nil, product=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @SendMailFlag = sendmailflag
          @ContactPerson = contactperson
          @ContactGroup = contactgroup
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @SendMailFlag = params['SendMailFlag']
          @ContactPerson = params['ContactPerson']
          @ContactGroup = params['ContactGroup']
          @Product = params['Product']
        end
      end

      # CreateDBDiagReportTask返回参数结构体
      class CreateDBDiagReportTaskResponse < TencentCloud::Common::AbstractModel
        # @param AsyncRequestId: <p>异步任务的请求 ID，可使用此 ID 查询异步任务的执行结果。</p>
        # @type AsyncRequestId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AsyncRequestId, :RequestId

        def initialize(asyncrequestid=nil, requestid=nil)
          @AsyncRequestId = asyncrequestid
          @RequestId = requestid
        end

        def deserialize(params)
          @AsyncRequestId = params['AsyncRequestId']
          @RequestId = params['RequestId']
        end
      end

      # CreateDBDiagReportUrl请求参数结构体
      class CreateDBDiagReportUrlRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # 示例值：cdb-dctw4edd
        # @type InstanceId: String
        # @param AsyncRequestId: 健康报告相应的任务ID，可通过[DescribeDBDiagReportTasks](https://cloud.tencent.com/document/product/1130/54873)查询。
        # @type AsyncRequestId: Integer
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL；"cynosdb" - 云数据库 TDSQL-C for MySQL，"redis" - 云数据库 Redis，"mongodb" - 云数据库 MongoDB，"mariadb" - 云数据库 MariaDB，"dcdb" - 云数据库 TDSQL MySQL，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :AsyncRequestId, :Product

        def initialize(instanceid=nil, asyncrequestid=nil, product=nil)
          @InstanceId = instanceid
          @AsyncRequestId = asyncrequestid
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @AsyncRequestId = params['AsyncRequestId']
          @Product = params['Product']
        end
      end

      # CreateDBDiagReportUrl返回参数结构体
      class CreateDBDiagReportUrlResponse < TencentCloud::Common::AbstractModel
        # @param ReportUrl: 健康报告浏览地址。
        # @type ReportUrl: String
        # @param ExpireTime: 健康报告浏览地址到期时间戳（秒）。
        # @type ExpireTime: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReportUrl, :ExpireTime, :RequestId

        def initialize(reporturl=nil, expiretime=nil, requestid=nil)
          @ReportUrl = reporturl
          @ExpireTime = expiretime
          @RequestId = requestid
        end

        def deserialize(params)
          @ReportUrl = params['ReportUrl']
          @ExpireTime = params['ExpireTime']
          @RequestId = params['RequestId']
        end
      end

      # CreateDBDiagReportUrls请求参数结构体
      class CreateDBDiagReportUrlsRequest < TencentCloud::Common::AbstractModel
        # @param Product: <p>服务产品类型，支持值包括：&quot;mysql&quot; - 云数据库 MySQL，&quot;redis&quot; - 云数据库 Redis，&quot;cynosdb&quot; - 云数据库 TDSQL-C for MySQL，&quot;mongodb&quot; - 云数据库 MongoDB，&quot;postgres&quot; - 云数据库 PostgreSQL。</p>
        # @type Product: String
        # @param AsyncRequestIds: <p>异步任务ID列表。</p>
        # @type AsyncRequestIds: Array

        attr_accessor :Product, :AsyncRequestIds

        def initialize(product=nil, asyncrequestids=nil)
          @Product = product
          @AsyncRequestIds = asyncrequestids
        end

        def deserialize(params)
          @Product = params['Product']
          @AsyncRequestIds = params['AsyncRequestIds']
        end
      end

      # CreateDBDiagReportUrls返回参数结构体
      class CreateDBDiagReportUrlsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>URL条目总数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param Items: <p>报告URL信息列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Items, :RequestId

        def initialize(totalcount=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              diagreporturlitem_tmp = DiagReportUrlItem.new
              diagreporturlitem_tmp.deserialize(i)
              @Items << diagreporturlitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateIgnoreDiagRecord请求参数结构体
      class CreateIgnoreDiagRecordRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID。</p>
        # @type InstanceId: String
        # @param Product: <p>服务产品类型，取值：mysql（云数据库 MySQL）、cynosdb（TDSQL-C MySQL 版）、dcdb（TDSQL MySQL 版）、mariadb（TDSQL MariaDB 版）、redis（云数据库 Redis）、mongodb（云数据库 MongoDB）、postgres（云数据库 PostgreSQL）。</p>
        # @type Product: String
        # @param DiagItem: <p>诊断项名称，用于指定需要忽略或取消忽略的诊断事件类型。</p>
        # @type DiagItem: String
        # @param Status: <p>忽略状态，取值：1（取消忽略），2（忽略）。</p>
        # @type Status: Integer

        attr_accessor :InstanceId, :Product, :DiagItem, :Status

        def initialize(instanceid=nil, product=nil, diagitem=nil, status=nil)
          @InstanceId = instanceid
          @Product = product
          @DiagItem = diagitem
          @Status = status
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @DiagItem = params['DiagItem']
          @Status = params['Status']
        end
      end

      # CreateIgnoreDiagRecord返回参数结构体
      class CreateIgnoreDiagRecordResponse < TencentCloud::Common::AbstractModel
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

      # CreateKillTask请求参数结构体
      class CreateKillTaskRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: kill会话任务的关联实例ID。
        # @type InstanceId: String
        # @param Duration: 任务持续时间，单位秒，手动关闭任务传-1。
        # @type Duration: Integer
        # @param Host: 任务过滤条件，客户端IP。
        # @type Host: String
        # @param DB: 任务过滤条件，数据库库名,多个","隔开。
        # @type DB: String
        # @param Command: 任务过滤条件，相关命令，多个","隔开。
        # @type Command: String
        # @param Info: 任务过滤条件，支持单条件前缀匹配。
        # @type Info: String
        # @param Infos: 任务过滤条件，支持多个关键字匹配，与Info参数互斥。
        # @type Infos: Array
        # @param User: 任务过滤条件，用户类型。
        # @type User: String
        # @param Time: 任务过滤条件，会话持续时长，单位秒。
        # @type Time: Integer
        # @param Product: 服务产品类型，支持值包括： "mysql" - 云数据库 MySQL， "cynosdb" - 云数据库 CynosDB  for MySQL，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :Duration, :Host, :DB, :Command, :Info, :Infos, :User, :Time, :Product

        def initialize(instanceid=nil, duration=nil, host=nil, db=nil, command=nil, info=nil, infos=nil, user=nil, time=nil, product=nil)
          @InstanceId = instanceid
          @Duration = duration
          @Host = host
          @DB = db
          @Command = command
          @Info = info
          @Infos = infos
          @User = user
          @Time = time
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Duration = params['Duration']
          @Host = params['Host']
          @DB = params['DB']
          @Command = params['Command']
          @Info = params['Info']
          @Infos = params['Infos']
          @User = params['User']
          @Time = params['Time']
          @Product = params['Product']
        end
      end

      # CreateKillTask返回参数结构体
      class CreateKillTaskResponse < TencentCloud::Common::AbstractModel
        # @param Status: kill会话任务创建成功返回1
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :RequestId

        def initialize(status=nil, requestid=nil)
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # CreateMailProfile请求参数结构体
      class CreateMailProfileRequest < TencentCloud::Common::AbstractModel
        # @param ProfileInfo: 邮件配置内容。
        # @type ProfileInfo: :class:`Tencentcloud::Dbbrain.v20210527.models.ProfileInfo`
        # @param ProfileLevel: 配置级别，支持值包括："User" - 用户级别，"Instance" - 实例级别，其中数据库巡检邮件配置为用户级别，定期生成邮件配置为实例级别。
        # @type ProfileLevel: String
        # @param ProfileName: 配置名称，需要保持唯一性，数据库巡检邮件配置名称自拟；定期生成邮件配置命名格式："scheduler_" + {instanceId}，如"scheduler_cdb-test"。
        # @type ProfileName: String
        # @param ProfileType: 配置类型，支持值包括："dbScan_mail_configuration" - 数据库巡检邮件配置，"scheduler_mail_configuration" - 定期生成邮件配置。
        # @type ProfileType: String
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL；"cynosdb" - 云数据库 TDSQL-C for MySQL，"redis" - 云数据库 Redis，"mongodb" - 云数据库 MongoDB，"mariadb" - 云数据库 MariaDB，"dcdb" - 云数据库 TDSQL MySQL，默认为"mysql"。
        # @type Product: String
        # @param BindInstanceIds: 配置绑定的实例ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。当配置级别为"Instance"时需要传入且只能为一个实例；当配置级别为“User”时，此参数不填。
        # @type BindInstanceIds: Array

        attr_accessor :ProfileInfo, :ProfileLevel, :ProfileName, :ProfileType, :Product, :BindInstanceIds

        def initialize(profileinfo=nil, profilelevel=nil, profilename=nil, profiletype=nil, product=nil, bindinstanceids=nil)
          @ProfileInfo = profileinfo
          @ProfileLevel = profilelevel
          @ProfileName = profilename
          @ProfileType = profiletype
          @Product = product
          @BindInstanceIds = bindinstanceids
        end

        def deserialize(params)
          unless params['ProfileInfo'].nil?
            @ProfileInfo = ProfileInfo.new
            @ProfileInfo.deserialize(params['ProfileInfo'])
          end
          @ProfileLevel = params['ProfileLevel']
          @ProfileName = params['ProfileName']
          @ProfileType = params['ProfileType']
          @Product = params['Product']
          @BindInstanceIds = params['BindInstanceIds']
        end
      end

      # CreateMailProfile返回参数结构体
      class CreateMailProfileResponse < TencentCloud::Common::AbstractModel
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

      # CreateMongoDBKillTask请求参数结构体
      class CreateMongoDBKillTaskRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: kill会话任务的关联实例ID。
        # @type InstanceId: String
        # @param Duration: 任务持续时间，单位秒，手动关闭任务传-1。
        # @type Duration: Integer
        # @param Product: 服务产品类型，支持值包括： "mysql" - 云数据库 MySQL， "cynosdb" - 云数据库 CynosDB  for MySQL，默认为"mysql"。
        # @type Product: String
        # @param Host: 任务过滤条件，客户端IP。
        # @type Host: String
        # @param DB: 命名空间
        # @type DB: Array
        # @param Type: update,insert,query,getmore,remove,killcursors,command,compressed,none
        # @type Type: String
        # @param Time: kill任务过滤条件，会话持续时长，单位秒。
        # @type Time: Integer

        attr_accessor :InstanceId, :Duration, :Product, :Host, :DB, :Type, :Time

        def initialize(instanceid=nil, duration=nil, product=nil, host=nil, db=nil, type=nil, time=nil)
          @InstanceId = instanceid
          @Duration = duration
          @Product = product
          @Host = host
          @DB = db
          @Type = type
          @Time = time
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Duration = params['Duration']
          @Product = params['Product']
          @Host = params['Host']
          @DB = params['DB']
          @Type = params['Type']
          @Time = params['Time']
        end
      end

      # CreateMongoDBKillTask返回参数结构体
      class CreateMongoDBKillTaskResponse < TencentCloud::Common::AbstractModel
        # @param Status: kill会话任务创建成功返回1
        # @type Status: Integer
        # @param ErrorMsg: 异常信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :ErrorMsg, :RequestId

        def initialize(status=nil, errormsg=nil, requestid=nil)
          @Status = status
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # CreateProxySessionKillTask请求参数结构体
      class CreateProxySessionKillTaskRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值包括： "redis" - 云数据库 Redis。
        # @type Product: String
        # @param InstanceProxyId: 实列代理ID。
        # @type InstanceProxyId: String

        attr_accessor :InstanceId, :Product, :InstanceProxyId

        def initialize(instanceid=nil, product=nil, instanceproxyid=nil)
          @InstanceId = instanceid
          @Product = product
          @InstanceProxyId = instanceproxyid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @InstanceProxyId = params['InstanceProxyId']
        end
      end

      # CreateProxySessionKillTask返回参数结构体
      class CreateProxySessionKillTaskResponse < TencentCloud::Common::AbstractModel
        # @param AsyncRequestId: 创建 kill 会话任务返回的异步任务 id
        # @type AsyncRequestId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AsyncRequestId, :RequestId

        def initialize(asyncrequestid=nil, requestid=nil)
          @AsyncRequestId = asyncrequestid
          @RequestId = requestid
        end

        def deserialize(params)
          @AsyncRequestId = params['AsyncRequestId']
          @RequestId = params['RequestId']
        end
      end

      # CreateRedisBigKeyAnalysisTask请求参数结构体
      class CreateRedisBigKeyAnalysisTaskRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。可通过 <a href="https://cloud.tencent.com/document/api/1130/57798">DescribeDiagDBInstances</a> 接口获取。</p>
        # @type InstanceId: String
        # @param Product: <p>服务产品类型，支持值包括 &quot;redis&quot; - 云数据库 Redis。</p>
        # @type Product: String
        # @param ShardIds: <p>分片节点序号列表。当列表为空时，选择所有分片节点。</p>
        # @type ShardIds: Array
        # @param KeyDelimiterList: <p>Top Key前缀的分隔符列表。<br>目前仅支持以下分割符：[&quot;,&quot;, &quot;;&quot;, &quot;:&quot;, &quot;_&quot;, &quot;-&quot;, &quot;+&quot;, &quot;@&quot;, &quot;=&quot;, &quot;|&quot;, &quot;#&quot;, &quot;.&quot;]，当列表为空时，默认选择所有分隔符。</p>
        # @type KeyDelimiterList: Array
        # @param BackupId: <p>历史备份文件ID</p>
        # @type BackupId: String

        attr_accessor :InstanceId, :Product, :ShardIds, :KeyDelimiterList, :BackupId

        def initialize(instanceid=nil, product=nil, shardids=nil, keydelimiterlist=nil, backupid=nil)
          @InstanceId = instanceid
          @Product = product
          @ShardIds = shardids
          @KeyDelimiterList = keydelimiterlist
          @BackupId = backupid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @ShardIds = params['ShardIds']
          @KeyDelimiterList = params['KeyDelimiterList']
          @BackupId = params['BackupId']
        end
      end

      # CreateRedisBigKeyAnalysisTask返回参数结构体
      class CreateRedisBigKeyAnalysisTaskResponse < TencentCloud::Common::AbstractModel
        # @param AsyncRequestId: <p>异步任务ID。</p>
        # @type AsyncRequestId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AsyncRequestId, :RequestId

        def initialize(asyncrequestid=nil, requestid=nil)
          @AsyncRequestId = asyncrequestid
          @RequestId = requestid
        end

        def deserialize(params)
          @AsyncRequestId = params['AsyncRequestId']
          @RequestId = params['RequestId']
        end
      end

      # CreateSchedulerMailProfile请求参数结构体
      class CreateSchedulerMailProfileRequest < TencentCloud::Common::AbstractModel
        # @param WeekConfiguration: 取值范围1-7，分别代表周一至周日。
        # @type WeekConfiguration: Array
        # @param ProfileInfo: 邮件配置内容。
        # @type ProfileInfo: :class:`Tencentcloud::Dbbrain.v20210527.models.ProfileInfo`
        # @param ProfileName: 配置名称，需要保持唯一性，定期生成邮件配置命名格式："scheduler_" + {instanceId}，如"scheduler_cdb-test"。
        # @type ProfileName: String
        # @param BindInstanceId: 配置订阅的实例ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type BindInstanceId: String
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL；"cynosdb" - 云数据库 TDSQL-C for MySQL，"redis" - 云数据库 Redis，"mongodb" - 云数据库 MongoDB，"mariadb" - 云数据库 MariaDB，"dcdb" - 云数据库 TDSQL MySQL，默认为"mysql"。
        # @type Product: String

        attr_accessor :WeekConfiguration, :ProfileInfo, :ProfileName, :BindInstanceId, :Product

        def initialize(weekconfiguration=nil, profileinfo=nil, profilename=nil, bindinstanceid=nil, product=nil)
          @WeekConfiguration = weekconfiguration
          @ProfileInfo = profileinfo
          @ProfileName = profilename
          @BindInstanceId = bindinstanceid
          @Product = product
        end

        def deserialize(params)
          @WeekConfiguration = params['WeekConfiguration']
          unless params['ProfileInfo'].nil?
            @ProfileInfo = ProfileInfo.new
            @ProfileInfo.deserialize(params['ProfileInfo'])
          end
          @ProfileName = params['ProfileName']
          @BindInstanceId = params['BindInstanceId']
          @Product = params['Product']
        end
      end

      # CreateSchedulerMailProfile返回参数结构体
      class CreateSchedulerMailProfileResponse < TencentCloud::Common::AbstractModel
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

      # CreateSecurityAuditLogExportTask请求参数结构体
      class CreateSecurityAuditLogExportTaskRequest < TencentCloud::Common::AbstractModel
        # @param SecAuditGroupId: 安全审计组Id。
        # @type SecAuditGroupId: String
        # @param StartTime: 导出日志开始时间，例如2020-12-28 00:00:00。
        # @type StartTime: String
        # @param EndTime: 导出日志结束时间，例如2020-12-28 01:00:00。
        # @type EndTime: String
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL。
        # @type Product: String
        # @param DangerLevels: 日志风险等级列表，支持值包括：0 无风险；1 低风险；2 中风险；3 高风险。
        # @type DangerLevels: Array

        attr_accessor :SecAuditGroupId, :StartTime, :EndTime, :Product, :DangerLevels

        def initialize(secauditgroupid=nil, starttime=nil, endtime=nil, product=nil, dangerlevels=nil)
          @SecAuditGroupId = secauditgroupid
          @StartTime = starttime
          @EndTime = endtime
          @Product = product
          @DangerLevels = dangerlevels
        end

        def deserialize(params)
          @SecAuditGroupId = params['SecAuditGroupId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Product = params['Product']
          @DangerLevels = params['DangerLevels']
        end
      end

      # CreateSecurityAuditLogExportTask返回参数结构体
      class CreateSecurityAuditLogExportTaskResponse < TencentCloud::Common::AbstractModel
        # @param AsyncRequestId: 日志导出任务Id。
        # @type AsyncRequestId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AsyncRequestId, :RequestId

        def initialize(asyncrequestid=nil, requestid=nil)
          @AsyncRequestId = asyncrequestid
          @RequestId = requestid
        end

        def deserialize(params)
          @AsyncRequestId = params['AsyncRequestId']
          @RequestId = params['RequestId']
        end
      end

      # CreateSqlFilter请求参数结构体
      class CreateSqlFilterRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param SqlType: SQL语句的类型，取值包括SELECT, UPDATE, DELETE, INSERT, REPLACE。
        # 其中：
        # SELECT   - 查询
        # UPDATE   - 更新
        # DELETE   - 删除
        # INSERT   - 插入
        # REPLACE  - 替换
        # @type SqlType: String
        # @param FilterKey: 关键字，用于筛选SQL语句，多个关键字用英文逗号分隔，逗号不能作为关键词，多个关键词之间的关系为“逻辑与”。
        # @type FilterKey: String
        # @param MaxConcurrency: 最大并发度，取值不能小于0，如果该值设为 0，则表示限制所有匹配的SQL执行。
        # @type MaxConcurrency: Integer
        # @param Duration: 限流时长，单位秒，支持-1和小于2147483647的正整数，-1表示永不过期。
        # @type Duration: Integer
        # @param SessionToken: 通过 [VerifyUserAccount](https://cloud.tencent.com/document/product/1130/72828) 获取有效期为5分钟的会话token，使用后会自动延长token有效期至五分钟后。
        # @type SessionToken: String
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL；"cynosdb" - 云数据库 TDSQL-C for MySQL，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :SqlType, :FilterKey, :MaxConcurrency, :Duration, :SessionToken, :Product

        def initialize(instanceid=nil, sqltype=nil, filterkey=nil, maxconcurrency=nil, duration=nil, sessiontoken=nil, product=nil)
          @InstanceId = instanceid
          @SqlType = sqltype
          @FilterKey = filterkey
          @MaxConcurrency = maxconcurrency
          @Duration = duration
          @SessionToken = sessiontoken
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @SqlType = params['SqlType']
          @FilterKey = params['FilterKey']
          @MaxConcurrency = params['MaxConcurrency']
          @Duration = params['Duration']
          @SessionToken = params['SessionToken']
          @Product = params['Product']
        end
      end

      # CreateSqlFilter返回参数结构体
      class CreateSqlFilterResponse < TencentCloud::Common::AbstractModel
        # @param FilterId: 限流任务ID。
        # @type FilterId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FilterId, :RequestId

        def initialize(filterid=nil, requestid=nil)
          @FilterId = filterid
          @RequestId = requestid
        end

        def deserialize(params)
          @FilterId = params['FilterId']
          @RequestId = params['RequestId']
        end
      end

      # CreateTableSpaceDataRefreshTaskV2请求参数结构体
      class CreateTableSpaceDataRefreshTaskV2Request < TencentCloud::Common::AbstractModel
        # @param Product: <p>服务产品类型，mysql, cynosdb, dcdb, mariadb, postgres, mongodb, tdstore, sqlserver</p>
        # @type Product: String
        # @param TableSchema: <p>数据库名（SchemaName）。与 TableName 同时传入时执行单库刷新（仅刷新指定表）。</p>
        # @type TableSchema: String
        # @param TableName: <p>表名（TableName）。与 TableSchema 同时传入时执行单库刷新；支持逗号分隔多个表名，</p>
        # @type TableName: String
        # @param ClusterId: <p>集群 ID（dcdb 产品场景使用，与 InstanceId 二选一）。</p>
        # @type ClusterId: String
        # @param InstanceId: <p>InstanceId（字段详细说明待补充）</p>
        # @type InstanceId: String

        attr_accessor :Product, :TableSchema, :TableName, :ClusterId, :InstanceId

        def initialize(product=nil, tableschema=nil, tablename=nil, clusterid=nil, instanceid=nil)
          @Product = product
          @TableSchema = tableschema
          @TableName = tablename
          @ClusterId = clusterid
          @InstanceId = instanceid
        end

        def deserialize(params)
          @Product = params['Product']
          @TableSchema = params['TableSchema']
          @TableName = params['TableName']
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
        end
      end

      # CreateTableSpaceDataRefreshTaskV2返回参数结构体
      class CreateTableSpaceDataRefreshTaskV2Response < TencentCloud::Common::AbstractModel
        # @param AsyncRequestId: <p>AsyncRequestId（字段详细说明待补充）</p>
        # @type AsyncRequestId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AsyncRequestId, :RequestId

        def initialize(asyncrequestid=nil, requestid=nil)
          @AsyncRequestId = asyncrequestid
          @RequestId = requestid
        end

        def deserialize(params)
          @AsyncRequestId = params['AsyncRequestId']
          @RequestId = params['RequestId']
        end
      end

      # CreateUserAutonomyProfile请求参数结构体
      class CreateUserAutonomyProfileRequest < TencentCloud::Common::AbstractModel
        # @param ProfileType: 配置类型，为需要配置的功能枚举值，目前包含以下枚举值：AutonomyGlobal（自治功能全局配置）、RedisAutoScaleUp（Redis自治扩容配置）
        # @type ProfileType: String
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值包括： "redis" - 云数据库 Redis。
        # @type Product: String
        # @param ProfileInfo: 自治功能相关配置，标准JSON字符串格式。
        # @type ProfileInfo: String

        attr_accessor :ProfileType, :InstanceId, :Product, :ProfileInfo

        def initialize(profiletype=nil, instanceid=nil, product=nil, profileinfo=nil)
          @ProfileType = profiletype
          @InstanceId = instanceid
          @Product = product
          @ProfileInfo = profileinfo
        end

        def deserialize(params)
          @ProfileType = params['ProfileType']
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @ProfileInfo = params['ProfileInfo']
        end
      end

      # CreateUserAutonomyProfile返回参数结构体
      class CreateUserAutonomyProfileResponse < TencentCloud::Common::AbstractModel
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

      # 死锁事件列表。按事件时间倒序排列（最近的死锁在前）。
      class DeadLockLogItem < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID，例如 mssql-ks3s56dj。</p>
        # @type InstanceId: String
        # @param TimestampSource: <p>时间字段来源。XML_EVENT 表示时间来自 xml_deadlock_report 的引擎打点；OBSERVED_LOG 表示时间来自 chain/lock 观测记录（partial 事件）。</p>
        # @type TimestampSource: String
        # @param PartialReasonCode: <p>降级原因码。IsPartial=true 时值为 XML_NOT_AVAILABLE；否则为空。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PartialReasonCode: String
        # @param VictimProcessIds: <p>被回滚的进程内部指针列表，例如 process260256c7468。与 Resources.Owners/Waiters.ProcessId 对齐，可用于死锁环节点定位。</p>
        # @type VictimProcessIds: Array
        # @param PayloadTruncated: <p>原始负载是否被上游截断。true 表示 XmlReport 或 chain/lock payload 有过截断，会影响诊断可信度。</p>
        # @type PayloadTruncated: Boolean
        # @param SourceUuids: <p>组成本事件的所有 XEvent 原始消息 UUID 列表（去重后按字典序排序），用于多源溯源、审计、补数。</p>
        # @type SourceUuids: Array
        # @param ObservedTransactionCount: <p>实际可归因（有 TransactionId）的事务数量。</p>
        # @type ObservedTransactionCount: Integer
        # @param EventTimestamp: <p>死锁发生时间。ISO-8601 带偏移格式，例如 2026-09-16T06:58:52.611+00:00。来源于 XEvent 原始 timestamp。</p>
        # @type EventTimestamp: String
        # @param GraphStatus: <p>死锁图完整性。COMPLETE 表示成功装配 xml_deadlock_report；MISSING 表示无 xml 只有 chain/lock 消息（对应 IsPartial=true）。</p>
        # @type GraphStatus: String
        # @param XmlIncluded: <p>本次响应中是否内联了原始死锁 XML。仅当请求参数 IncludeXml=true 且事件为 COMPLETE 时为 true。</p>
        # @type XmlIncluded: Boolean
        # @param ProcessCount: <p>参与死锁的进程总数。2 方死锁最常见，N 方死锁更严重。</p>
        # @type ProcessCount: Integer
        # @param Transactions: <p>参与死锁的事务列表（按 IsVictim=true 排前、TransactionId 升序）。每个事务下可能有多个 Session（例如并行执行 worker）。</p>
        # @type Transactions: Array
        # @param DeadlockId: <p>引擎内的死锁编号，例如 84。与 SQL Server 端 xml_deadlock_report 对齐。同实例短期内可辨识，重启后会复用。若上游数据缺失则为 null。</p>
        # @type DeadlockId: String
        # @param XmlReport: <p>原始 SQL Server 死锁图 XML 字符串（xml_deadlock_report 输出）。IncludeXml=false 或事件为 partial 时为 null。可用于前端直接绘制死锁环、AI 深度诊断，或落到对象存储做冷归档。</p>
        # @type XmlReport: String
        # @param OriginalXmlBytes: <p>原始 XML 字节数，用于采集侧健康度评估。partial 事件为 null。</p>
        # @type OriginalXmlBytes: Integer
        # @param VictimSessionIds: <p>被 SQL Server 选中回滚的会话 SPID 列表（去重）。DBA 复盘定位牺牲者的核心字段。</p>
        # @type VictimSessionIds: Array
        # @param IsPartial: <p>是否为降级 partial 事件。true 表示无 xml_deadlock_report，Transactions/Resources 只能从 chain/lock 消息尽力还原。AI 诊断前建议过滤 IsPartial=true 的记录。</p>
        # @type IsPartial: Boolean
        # @param DatabaseNames: <p>涉及的数据库名去重列表，用于分库聚合与影响范围判断。</p>
        # @type DatabaseNames: Array
        # @param EventId: <p>事件唯一 ID，格式为 xml:&lt;uuid&gt; 或 partial:&lt;uuid&gt;。前缀 xml 表示由 xml_deadlock_report 装配的完整事件；partial 表示只有 chain/lock 消息的降级事件。可作为幂等主键。</p>
        # @type EventId: String
        # @param DeadlockSignature: <p>死锁事件级签名（SHA-1 前 16 位）。基于参与死锁的所有锁资源三元组 (Kind, ObjectName, IndexName, Mode) 排序后计算，用于聚合相同锁冲突模式的死锁模板。partial 事件无 Resources 时为 null。</p>
        # @type DeadlockSignature: String
        # @param Resources: <p>死锁涉及的锁资源节点列表。每个资源节点有若干 Owners（持有边）与 Waiters（等待边），二者组合构成死锁环。partial 事件为空数组。</p>
        # @type Resources: Array
        # @param AssociationStatus: <p>XE 辅助事件（chain/lock）与 XML 图的关联状态。MATCHED 表示至少一个 chain/lock 消息已关联到该 xml；UNMATCHED 表示只有孤立 xml 或降级 partial 事件。</p>
        # @type AssociationStatus: String
        # @param TransactionCount: <p>参与死锁的事务总数（有 TransactionId 的会话按事务分组后的数量）。当存在无 TransactionId 的会话时为 null，通过 ObservedTransactionCount 与该字段的差值可以判断归因缺失情况。</p>
        # @type TransactionCount: Integer

        attr_accessor :InstanceId, :TimestampSource, :PartialReasonCode, :VictimProcessIds, :PayloadTruncated, :SourceUuids, :ObservedTransactionCount, :EventTimestamp, :GraphStatus, :XmlIncluded, :ProcessCount, :Transactions, :DeadlockId, :XmlReport, :OriginalXmlBytes, :VictimSessionIds, :IsPartial, :DatabaseNames, :EventId, :DeadlockSignature, :Resources, :AssociationStatus, :TransactionCount

        def initialize(instanceid=nil, timestampsource=nil, partialreasoncode=nil, victimprocessids=nil, payloadtruncated=nil, sourceuuids=nil, observedtransactioncount=nil, eventtimestamp=nil, graphstatus=nil, xmlincluded=nil, processcount=nil, transactions=nil, deadlockid=nil, xmlreport=nil, originalxmlbytes=nil, victimsessionids=nil, ispartial=nil, databasenames=nil, eventid=nil, deadlocksignature=nil, resources=nil, associationstatus=nil, transactioncount=nil)
          @InstanceId = instanceid
          @TimestampSource = timestampsource
          @PartialReasonCode = partialreasoncode
          @VictimProcessIds = victimprocessids
          @PayloadTruncated = payloadtruncated
          @SourceUuids = sourceuuids
          @ObservedTransactionCount = observedtransactioncount
          @EventTimestamp = eventtimestamp
          @GraphStatus = graphstatus
          @XmlIncluded = xmlincluded
          @ProcessCount = processcount
          @Transactions = transactions
          @DeadlockId = deadlockid
          @XmlReport = xmlreport
          @OriginalXmlBytes = originalxmlbytes
          @VictimSessionIds = victimsessionids
          @IsPartial = ispartial
          @DatabaseNames = databasenames
          @EventId = eventid
          @DeadlockSignature = deadlocksignature
          @Resources = resources
          @AssociationStatus = associationstatus
          @TransactionCount = transactioncount
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @TimestampSource = params['TimestampSource']
          @PartialReasonCode = params['PartialReasonCode']
          @VictimProcessIds = params['VictimProcessIds']
          @PayloadTruncated = params['PayloadTruncated']
          @SourceUuids = params['SourceUuids']
          @ObservedTransactionCount = params['ObservedTransactionCount']
          @EventTimestamp = params['EventTimestamp']
          @GraphStatus = params['GraphStatus']
          @XmlIncluded = params['XmlIncluded']
          @ProcessCount = params['ProcessCount']
          unless params['Transactions'].nil?
            @Transactions = []
            params['Transactions'].each do |i|
              deadlocktransaction_tmp = DeadlockTransaction.new
              deadlocktransaction_tmp.deserialize(i)
              @Transactions << deadlocktransaction_tmp
            end
          end
          @DeadlockId = params['DeadlockId']
          @XmlReport = params['XmlReport']
          @OriginalXmlBytes = params['OriginalXmlBytes']
          @VictimSessionIds = params['VictimSessionIds']
          @IsPartial = params['IsPartial']
          @DatabaseNames = params['DatabaseNames']
          @EventId = params['EventId']
          @DeadlockSignature = params['DeadlockSignature']
          unless params['Resources'].nil?
            @Resources = []
            params['Resources'].each do |i|
              deadlockresource_tmp = DeadlockResource.new
              deadlockresource_tmp.deserialize(i)
              @Resources << deadlockresource_tmp
            end
          end
          @AssociationStatus = params['AssociationStatus']
          @TransactionCount = params['TransactionCount']
        end
      end

      # SQL Server 执行栈中的单个帧。
      class DeadlockFrame < TencentCloud::Common::AbstractModel
        # @param Line: <p>帧对应的行号（存储过程内的行号）。</p>
        # @type Line: Integer
        # @param StatementStart: <p>语句在存储过程文本内的起始字节偏移。</p>
        # @type StatementStart: Integer
        # @param ProcName: <p>存储过程名。adhoc 表示动态 SQL、非存过。</p>
        # @type ProcName: String
        # @param SqlHandle: <p>SQL 句柄（0x 十六进制字节），用于拉取具体语句文本和关联执行计划。</p>
        # @type SqlHandle: String
        # @param StatementEnd: <p>语句在存储过程文本内的结束字节偏移。StatementStart/StatementEnd 组合用于精确切片。</p>
        # @type StatementEnd: Integer

        attr_accessor :Line, :StatementStart, :ProcName, :SqlHandle, :StatementEnd

        def initialize(line=nil, statementstart=nil, procname=nil, sqlhandle=nil, statementend=nil)
          @Line = line
          @StatementStart = statementstart
          @ProcName = procname
          @SqlHandle = sqlhandle
          @StatementEnd = statementend
        end

        def deserialize(params)
          @Line = params['Line']
          @StatementStart = params['StatementStart']
          @ProcName = params['ProcName']
          @SqlHandle = params['SqlHandle']
          @StatementEnd = params['StatementEnd']
        end
      end

      # 死锁涉及的锁资源节点。Owners（持有边）+ Waiters（等待边）与 Transactions[].Processes[] 关联，构成完整死锁环。
      class DeadlockResource < TencentCloud::Common::AbstractModel
        # @param IndexName: <p>锁资源对应的索引名。keylock/ridlock 尤为重要，可判断索引设计是否合理。</p>
        # @type IndexName: String
        # @param PartitionId: <p>分区 HoBT ID（从 Attributes.hobtid 抽出）。分区表死锁排查必需字段，可定位到具体物理分区。</p>
        # @type PartitionId: String
        # @param Waiters: <p>等待该锁资源的进程列表（死锁环的等待边）。</p>
        # @type Waiters: Array
        # @param Kind: <p>锁资源类型。常见值：keylock / pagelock / objectlock / ridlock / applicationlock / exchangeEvent 等。</p>
        # @type Kind: String
        # @param Mode: <p>锁模式。常见值：X（排他）/ U（更新）/ S（共享）/ IX / IU / RangeS-U / RangeX-X 等。</p>
        # @type Mode: String
        # @param AssociatedObjectId: <p>关联对象 ID（从 Attributes.associatedObjectId 抽出）。ObjectName 为空时可用于兜底定位对象。</p>
        # @type AssociatedObjectId: String
        # @param Id: <p>SQL Server 引擎内的锁资源指针，例如 lock26054644a80。环内节点唯一标识，串联 Owners/Waiters。</p>
        # @type Id: String
        # @param ObjectName: <p>锁资源对应的数据库对象名，格式 &#39;数据库.架构.表&#39;，例如 tempdb.dbo.dl_a。applicationlock 无此字段。</p>
        # @type ObjectName: String
        # @param Owners: <p>持有该锁资源的进程列表（死锁环的持有边）。</p>
        # @type Owners: Array

        attr_accessor :IndexName, :PartitionId, :Waiters, :Kind, :Mode, :AssociatedObjectId, :Id, :ObjectName, :Owners

        def initialize(indexname=nil, partitionid=nil, waiters=nil, kind=nil, mode=nil, associatedobjectid=nil, id=nil, objectname=nil, owners=nil)
          @IndexName = indexname
          @PartitionId = partitionid
          @Waiters = waiters
          @Kind = kind
          @Mode = mode
          @AssociatedObjectId = associatedobjectid
          @Id = id
          @ObjectName = objectname
          @Owners = owners
        end

        def deserialize(params)
          @IndexName = params['IndexName']
          @PartitionId = params['PartitionId']
          unless params['Waiters'].nil?
            @Waiters = []
            params['Waiters'].each do |i|
              waiteritem_tmp = WaiterItem.new
              waiteritem_tmp.deserialize(i)
              @Waiters << waiteritem_tmp
            end
          end
          @Kind = params['Kind']
          @Mode = params['Mode']
          @AssociatedObjectId = params['AssociatedObjectId']
          @Id = params['Id']
          @ObjectName = params['ObjectName']
          unless params['Owners'].nil?
            @Owners = []
            params['Owners'].each do |i|
              owneritem_tmp = OwnerItem.new
              owneritem_tmp.deserialize(i)
              @Owners << owneritem_tmp
            end
          end
        end
      end

      # 参与死锁的单个进程/会话。
      class DeadlockSession < TencentCloud::Common::AbstractModel
        # @param SqlFingerprint: <p>SQL 归一化后的指纹（SHA-1 前 16 位）。去掉字面量、注释、参数名、空白差异后计算，抗字面量差异，用于聚合相同 SQL 模板。SqlText 为空时为 null。</p>
        # @type SqlFingerprint: String
        # @param LoginName: <p>SQL Server 登录账号，用于权限归因。可判断是 SQLAgent、业务账号还是 DBA 账号。</p>
        # @type LoginName: String
        # @param Frames: <p>会话执行栈帧列表（xml 的 executionStack.frame），用于定位到存储过程内的具体语句区间。partial 事件为空数组。</p>
        # @type Frames: Array
        # @param IsolationLevel: <p>事务隔离级别，例如 &#39;read committed (2)&#39;、&#39;repeatable read (3)&#39;、&#39;serializable (4)&#39; 等。显著影响锁形态和死锁模式。</p>
        # @type IsolationLevel: String
        # @param ProcessStatus: <p>进程状态。常见值：suspended（挂起等锁）/ running / background。判断是否运行中被检测终止。</p>
        # @type ProcessStatus: String
        # @param ClientApp: <p>客户端应用名（xml 的 clientapp）。判断连接来源，例如 SQLAgent Job、ORM、SSMS、业务服务名等。</p>
        # @type ClientApp: String
        # @param Priority: <p>会话的 DEADLOCK_PRIORITY 设置。-10 表示主动降级为牺牲者候选；10 表示优先级更高。可解释为何这一方成为牺牲品。</p>
        # @type Priority: Integer
        # @param DatabaseName: <p>会话当前活跃的数据库名（xml 的 currentdbname）。</p>
        # @type DatabaseName: String
        # @param LockHold: <p>本进程当前持有的锁资源描述列表（死锁环的持有边）。格式同 LockRequest 但结尾为 &#39;holding&#39;。partial 事件为空数组。</p>
        # @type LockHold: Array
        # @param SqlText: <p>会话最近执行的 SQL 文本（xml 的 InputBuf）。是 AI 诊断的主输入与 SqlFingerprint 的来源。</p>
        # @type SqlText: String
        # @param Host: <p>客户端主机的 IP 地址（点分十进制，来自 message.ip）。判断是否来自同一台机器、批处理源。</p>
        # @type Host: String
        # @param DatabaseId: <p>会话当前活跃的数据库 ID（xml 的 currentdb）。</p>
        # @type DatabaseId: Integer
        # @param IsVictim: <p>本事务是否为牺牲事务。true 表示 SQL Server 已回滚该事务；false 表示正常提交；null 表示 XML 缺 VictimProcessIds 无法判定。</p>
        # @type IsVictim: Boolean
        # @param WaitTimeMs: <p>等锁时长，单位毫秒。判断死锁检测延迟、事务超时的辅助指标。</p>
        # @type WaitTimeMs: Integer
        # @param LastTransStarted: <p>事务开始时间（xml 里的 lasttranstarted，本地时间字符串，如 2026-09-16T14:58:23.840）。用于分析长事务、锁持有时长。</p>
        # @type LastTransStarted: String
        # @param ExecutionContextId: <p>该边对应进程的并行执行子线程 ID。</p>
        # @type ExecutionContextId: Integer
        # @param ProcessId: <p>SQL Server 引擎内的进程指针，例如 process260256c7468。与 Resources.Owners/Waiters.ProcessId 拼接死锁环。partial 事件为 null。</p>
        # @type ProcessId: String
        # @param ClientAppNormalized: <p>归一化后的客户端应用名。去掉 SQLAgent 的 JobId（16-64 位十六进制串）、Step 号、GUID、末尾进程号等易变部分，用于按应用类别聚合。</p>
        # @type ClientAppNormalized: String
        # @param LockRequest: <p>本进程正在等待的锁资源描述列表（死锁环的等待边）。每条形如 &#39;keylock on tempdb.dbo.dl_a mode X waiting&#39;。applicationlock 会展示原始资源名（如 &#39;lock_a&#39;）。partial 事件为空数组。</p>
        # @type LockRequest: Array
        # @param SessionId: <p>SQL Server 会话 ID。日志排查主键。</p>
        # @type SessionId: Integer

        attr_accessor :SqlFingerprint, :LoginName, :Frames, :IsolationLevel, :ProcessStatus, :ClientApp, :Priority, :DatabaseName, :LockHold, :SqlText, :Host, :DatabaseId, :IsVictim, :WaitTimeMs, :LastTransStarted, :ExecutionContextId, :ProcessId, :ClientAppNormalized, :LockRequest, :SessionId

        def initialize(sqlfingerprint=nil, loginname=nil, frames=nil, isolationlevel=nil, processstatus=nil, clientapp=nil, priority=nil, databasename=nil, lockhold=nil, sqltext=nil, host=nil, databaseid=nil, isvictim=nil, waittimems=nil, lasttransstarted=nil, executioncontextid=nil, processid=nil, clientappnormalized=nil, lockrequest=nil, sessionid=nil)
          @SqlFingerprint = sqlfingerprint
          @LoginName = loginname
          @Frames = frames
          @IsolationLevel = isolationlevel
          @ProcessStatus = processstatus
          @ClientApp = clientapp
          @Priority = priority
          @DatabaseName = databasename
          @LockHold = lockhold
          @SqlText = sqltext
          @Host = host
          @DatabaseId = databaseid
          @IsVictim = isvictim
          @WaitTimeMs = waittimems
          @LastTransStarted = lasttransstarted
          @ExecutionContextId = executioncontextid
          @ProcessId = processid
          @ClientAppNormalized = clientappnormalized
          @LockRequest = lockrequest
          @SessionId = sessionid
        end

        def deserialize(params)
          @SqlFingerprint = params['SqlFingerprint']
          @LoginName = params['LoginName']
          unless params['Frames'].nil?
            @Frames = []
            params['Frames'].each do |i|
              deadlockframe_tmp = DeadlockFrame.new
              deadlockframe_tmp.deserialize(i)
              @Frames << deadlockframe_tmp
            end
          end
          @IsolationLevel = params['IsolationLevel']
          @ProcessStatus = params['ProcessStatus']
          @ClientApp = params['ClientApp']
          @Priority = params['Priority']
          @DatabaseName = params['DatabaseName']
          @LockHold = params['LockHold']
          @SqlText = params['SqlText']
          @Host = params['Host']
          @DatabaseId = params['DatabaseId']
          @IsVictim = params['IsVictim']
          @WaitTimeMs = params['WaitTimeMs']
          @LastTransStarted = params['LastTransStarted']
          @ExecutionContextId = params['ExecutionContextId']
          @ProcessId = params['ProcessId']
          @ClientAppNormalized = params['ClientAppNormalized']
          @LockRequest = params['LockRequest']
          @SessionId = params['SessionId']
        end
      end

      # 参与死锁的单个事务。
      class DeadlockTransaction < TencentCloud::Common::AbstractModel
        # @param Status: <p>事务最终状态。Rollback（被回滚，对应 IsVictim=true）/ Normal（正常，对应 IsVictim=false）/ Unknown（无 victim 信息）。</p>
        # @type Status: String
        # @param TransactionId: <p>SQL Server 引擎内的事务 ID。同实例短期内唯一。与 Auxiliary 记录里的 transaction_id 对齐。</p>
        # @type TransactionId: String
        # @param IsVictim: <p>本事务是否为牺牲事务。true 表示 SQL Server 已回滚该事务；false 表示正常提交；null 表示 XML 缺 VictimProcessIds 无法判定。</p>
        # @type IsVictim: Boolean
        # @param Sessions: <p>该事务下的进程/会话列表。并行计划下同一事务可能包含多个 worker（SessionId 相同 ExecutionContextId 不同）。</p>
        # @type Sessions: Array

        attr_accessor :Status, :TransactionId, :IsVictim, :Sessions

        def initialize(status=nil, transactionid=nil, isvictim=nil, sessions=nil)
          @Status = status
          @TransactionId = transactionid
          @IsVictim = isvictim
          @Sessions = sessions
        end

        def deserialize(params)
          @Status = params['Status']
          @TransactionId = params['TransactionId']
          @IsVictim = params['IsVictim']
          unless params['Sessions'].nil?
            @Sessions = []
            params['Sessions'].each do |i|
              deadlocksession_tmp = DeadlockSession.new
              deadlocksession_tmp.deserialize(i)
              @Sessions << deadlocksession_tmp
            end
          end
        end
      end

      # DeleteAuditLogFile请求参数结构体
      class DeleteAuditLogFileRequest < TencentCloud::Common::AbstractModel
        # @param Product: 服务产品类型，支持值包括： "dcdb" - 云数据库 Tdsql， "mariadb" - 云数据库 MariaDB for MariaDB， "mysql" - 云数据库 MySQL， "cynosdb" - 云数据库 CynosDB for MySQL， "postgres" - 云数据库 PostgreSQL。
        # @type Product: String
        # @param NodeRequestType: NodeRequestType主要标识数据库产品类型，与Product保持一致。该字段规则如下： 当product为"dcdb"则输入"dcdb"， 当product为"mariadb"则输入"mariadb"， 当product为"mysql"则输入"mysql"， 当product为"cynosdb"则输入"mysql"， 当product为"postgres"则输入"postgres"。
        # @type NodeRequestType: String
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param AsyncRequestId: 审计日志文件生成异步任务ID。可通过[查询审计日志文件](https://cloud.tencent.com/document/product/1130/90371)获得。
        # @type AsyncRequestId: Integer

        attr_accessor :Product, :NodeRequestType, :InstanceId, :AsyncRequestId

        def initialize(product=nil, noderequesttype=nil, instanceid=nil, asyncrequestid=nil)
          @Product = product
          @NodeRequestType = noderequesttype
          @InstanceId = instanceid
          @AsyncRequestId = asyncrequestid
        end

        def deserialize(params)
          @Product = params['Product']
          @NodeRequestType = params['NodeRequestType']
          @InstanceId = params['InstanceId']
          @AsyncRequestId = params['AsyncRequestId']
        end
      end

      # DeleteAuditLogFile返回参数结构体
      class DeleteAuditLogFileResponse < TencentCloud::Common::AbstractModel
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

      # DeleteDBDiagReportTasks请求参数结构体
      class DeleteDBDiagReportTasksRequest < TencentCloud::Common::AbstractModel
        # @param AsyncRequestIds: 需要删除的任务id列表。可通过[查询健康报告生成任务列表](https://cloud.tencent.com/document/product/1130/57805)获取
        # @type AsyncRequestIds: Array
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL；"cynosdb" - 云数据库 TDSQL-C for MySQL，"dbbrain-mysql" - 自建 MySQL，"redis" - 云数据库 Redis，默认为"mysql"。
        # @type Product: String

        attr_accessor :AsyncRequestIds, :InstanceId, :Product

        def initialize(asyncrequestids=nil, instanceid=nil, product=nil)
          @AsyncRequestIds = asyncrequestids
          @InstanceId = instanceid
          @Product = product
        end

        def deserialize(params)
          @AsyncRequestIds = params['AsyncRequestIds']
          @InstanceId = params['InstanceId']
          @Product = params['Product']
        end
      end

      # DeleteDBDiagReportTasks返回参数结构体
      class DeleteDBDiagReportTasksResponse < TencentCloud::Common::AbstractModel
        # @param Status: 任务删除状态, 0-删除成功
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :RequestId

        def initialize(status=nil, requestid=nil)
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # DeleteRedisBigKeyAnalysisTasks请求参数结构体
      class DeleteRedisBigKeyAnalysisTasksRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID。
        # @type InstanceId: String
        # @param AsyncRequestIds: 待删除的异步任务ID列表。
        # @type AsyncRequestIds: Array
        # @param Product: 服务产品类型，支持值包括 "redis" - 云数据库 Redis。
        # @type Product: String

        attr_accessor :InstanceId, :AsyncRequestIds, :Product

        def initialize(instanceid=nil, asyncrequestids=nil, product=nil)
          @InstanceId = instanceid
          @AsyncRequestIds = asyncrequestids
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @AsyncRequestIds = params['AsyncRequestIds']
          @Product = params['Product']
        end
      end

      # DeleteRedisBigKeyAnalysisTasks返回参数结构体
      class DeleteRedisBigKeyAnalysisTasksResponse < TencentCloud::Common::AbstractModel
        # @param Status: 状态值，为0时代表正常处理。
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :RequestId

        def initialize(status=nil, requestid=nil)
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # DeleteSecurityAuditLogExportTasks请求参数结构体
      class DeleteSecurityAuditLogExportTasksRequest < TencentCloud::Common::AbstractModel
        # @param SecAuditGroupId: 安全审计组Id。
        # @type SecAuditGroupId: String
        # @param AsyncRequestIds: 日志导出任务Id列表，接口会忽略不存在或已删除的任务Id。
        # @type AsyncRequestIds: Array
        # @param Product: 服务产品类型，支持值： "mysql" - 云数据库 MySQL。
        # @type Product: String

        attr_accessor :SecAuditGroupId, :AsyncRequestIds, :Product

        def initialize(secauditgroupid=nil, asyncrequestids=nil, product=nil)
          @SecAuditGroupId = secauditgroupid
          @AsyncRequestIds = asyncrequestids
          @Product = product
        end

        def deserialize(params)
          @SecAuditGroupId = params['SecAuditGroupId']
          @AsyncRequestIds = params['AsyncRequestIds']
          @Product = params['Product']
        end
      end

      # DeleteSecurityAuditLogExportTasks返回参数结构体
      class DeleteSecurityAuditLogExportTasksResponse < TencentCloud::Common::AbstractModel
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

      # DeleteSqlFilters请求参数结构体
      class DeleteSqlFiltersRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param FilterIds: 限流任务ID列表。通过接口[创建实例SQL限流任务](https://cloud.tencent.com/document/product/1130/72835)获得。
        # @type FilterIds: Array
        # @param SessionToken: 通过 [VerifyUserAccount](https://cloud.tencent.com/document/product/1130/72828) 获取有效期为5分钟的会话token，使用后会自动延长token有效期至五分钟后。
        # @type SessionToken: String
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL；"cynosdb" - 云数据库 TDSQL-C for MySQL，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :FilterIds, :SessionToken, :Product

        def initialize(instanceid=nil, filterids=nil, sessiontoken=nil, product=nil)
          @InstanceId = instanceid
          @FilterIds = filterids
          @SessionToken = sessiontoken
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @FilterIds = params['FilterIds']
          @SessionToken = params['SessionToken']
          @Product = params['Product']
        end
      end

      # DeleteSqlFilters返回参数结构体
      class DeleteSqlFiltersResponse < TencentCloud::Common::AbstractModel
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

      # DescribeAlarmTemplate请求参数结构体
      class DescribeAlarmTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateNameRegexp: 搜索字段
        # @type TemplateNameRegexp: String
        # @param Limit: 返回限制长度，最大值: 50，默认值: 50
        # @type Limit: Integer
        # @param Offset: 偏置，最大值: 无限制，默认值: 0
        # @type Offset: Integer
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL；"cynosdb" - 云数据库 TDSQL-C for MySQL
        # @type Product: String

        attr_accessor :TemplateNameRegexp, :Limit, :Offset, :Product

        def initialize(templatenameregexp=nil, limit=nil, offset=nil, product=nil)
          @TemplateNameRegexp = templatenameregexp
          @Limit = limit
          @Offset = offset
          @Product = product
        end

        def deserialize(params)
          @TemplateNameRegexp = params['TemplateNameRegexp']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Product = params['Product']
        end
      end

      # DescribeAlarmTemplate返回参数结构体
      class DescribeAlarmTemplateResponse < TencentCloud::Common::AbstractModel
        # @param ProfileList: 模板列表
        # @type ProfileList: Array
        # @param TotalCount: 模板总数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ProfileList, :TotalCount, :RequestId

        def initialize(profilelist=nil, totalcount=nil, requestid=nil)
          @ProfileList = profilelist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ProfileList'].nil?
            @ProfileList = []
            params['ProfileList'].each do |i|
              alarmprofilelist_tmp = AlarmProfileList.new
              alarmprofilelist_tmp.deserialize(i)
              @ProfileList << alarmprofilelist_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAllUserContact请求参数结构体
      class DescribeAllUserContactRequest < TencentCloud::Common::AbstractModel
        # @param Product: 服务产品类型，固定值：mysql。
        # @type Product: String
        # @param Names: 联系人名数组，支持模糊搜索。
        # @type Names: Array

        attr_accessor :Product, :Names

        def initialize(product=nil, names=nil)
          @Product = product
          @Names = names
        end

        def deserialize(params)
          @Product = params['Product']
          @Names = params['Names']
        end
      end

      # DescribeAllUserContact返回参数结构体
      class DescribeAllUserContactResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 联系人的总数量。
        # @type TotalCount: Integer
        # @param Contacts: 联系人的信息。
        # @type Contacts: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Contacts, :RequestId

        def initialize(totalcount=nil, contacts=nil, requestid=nil)
          @TotalCount = totalcount
          @Contacts = contacts
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Contacts'].nil?
            @Contacts = []
            params['Contacts'].each do |i|
              contactitem_tmp = ContactItem.new
              contactitem_tmp.deserialize(i)
              @Contacts << contactitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAllUserGroup请求参数结构体
      class DescribeAllUserGroupRequest < TencentCloud::Common::AbstractModel
        # @param Product: 服务产品类型，固定值：mysql。
        # @type Product: String
        # @param Names: 联系组名称数组，支持模糊搜索。
        # @type Names: Array

        attr_accessor :Product, :Names

        def initialize(product=nil, names=nil)
          @Product = product
          @Names = names
        end

        def deserialize(params)
          @Product = params['Product']
          @Names = params['Names']
        end
      end

      # DescribeAllUserGroup返回参数结构体
      class DescribeAllUserGroupResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 组总数。
        # @type TotalCount: Integer
        # @param Groups: 组信息。
        # @type Groups: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Groups, :RequestId

        def initialize(totalcount=nil, groups=nil, requestid=nil)
          @TotalCount = totalcount
          @Groups = groups
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Groups'].nil?
            @Groups = []
            params['Groups'].each do |i|
              groupitem_tmp = GroupItem.new
              groupitem_tmp.deserialize(i)
              @Groups << groupitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuditInstanceList请求参数结构体
      class DescribeAuditInstanceListRequest < TencentCloud::Common::AbstractModel
        # @param Product: 服务产品类型，支持值包括： "dcdb" - 云数据库 Tdsql， "mariadb" - 云数据库 MariaDB。
        # @type Product: String
        # @param NodeRequestType: NodeRequestType主要标识数据库产品类型，与Product保持一致。如："dcdb" ,"mariadb"。
        # @type NodeRequestType: String
        # @param AuditSwitch: 审计状态标识，0-未开通审计；1-已开通审计，默认为0。
        # @type AuditSwitch: Integer
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer
        # @param Limit: 查询数目，默认为20，最大为100。
        # @type Limit: Integer
        # @param Filters: 查询实例的搜索条件。Name包括：InstanceId， InstanceName。
        # @type Filters: Array

        attr_accessor :Product, :NodeRequestType, :AuditSwitch, :Offset, :Limit, :Filters

        def initialize(product=nil, noderequesttype=nil, auditswitch=nil, offset=nil, limit=nil, filters=nil)
          @Product = product
          @NodeRequestType = noderequesttype
          @AuditSwitch = auditswitch
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @Product = params['Product']
          @NodeRequestType = params['NodeRequestType']
          @AuditSwitch = params['AuditSwitch']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              auditinstancefilter_tmp = AuditInstanceFilter.new
              auditinstancefilter_tmp.deserialize(i)
              @Filters << auditinstancefilter_tmp
            end
          end
        end
      end

      # DescribeAuditInstanceList返回参数结构体
      class DescribeAuditInstanceListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合条件的实例个数。
        # @type TotalCount: Integer
        # @param Items: 实例详情。
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Items, :RequestId

        def initialize(totalcount=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              auditinstance_tmp = AuditInstance.new
              auditinstance_tmp.deserialize(i)
              @Items << auditinstance_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuditLogFiles请求参数结构体
      class DescribeAuditLogFilesRequest < TencentCloud::Common::AbstractModel
        # @param Product: 服务产品类型，支持值包括： "dcdb" - 云数据库 Tdsql， "mariadb" - 云数据库 MariaDB for MariaDB， "mysql" - 云数据库 MySQL， "cynosdb" - 云数据库 CynosDB for MySQL， "postgres" - 云数据库 PostgreSQL
        # @type Product: String
        # @param NodeRequestType: 该字段规则如下： 当product为"dcdb"则输入"dcdb"， 当product为"mariadb"则输入"mariadb"， 当product为"mysql"则输入"mysql"， 当product为"cynosdb"则输入"mysql"， 当product为"postgres"则输入"postgres"。
        # @type NodeRequestType: String
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer
        # @param Limit: 查询数目，默认为20，最大为100。
        # @type Limit: Integer

        attr_accessor :Product, :NodeRequestType, :InstanceId, :Offset, :Limit

        def initialize(product=nil, noderequesttype=nil, instanceid=nil, offset=nil, limit=nil)
          @Product = product
          @NodeRequestType = noderequesttype
          @InstanceId = instanceid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @Product = params['Product']
          @NodeRequestType = params['NodeRequestType']
          @InstanceId = params['InstanceId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeAuditLogFiles返回参数结构体
      class DescribeAuditLogFilesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合条件的审计日志文件个数。
        # @type TotalCount: Integer
        # @param Items: 审计日志文件详情。
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Items, :RequestId

        def initialize(totalcount=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              auditlogfile_tmp = AuditLogFile.new
              auditlogfile_tmp.deserialize(i)
              @Items << auditlogfile_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBlockingLockTree请求参数结构体
      class DescribeBlockingLockTreeRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID。</p>
        # @type InstanceId: String
        # @param Product: <p>服务产品类型，固定为sqlserver。</p>
        # @type Product: String
        # @param MonitorLoop: <p>lock monitor 扫描轮次 ID（可从 DescribeBlockingTimeRange 返回的 MonitorLoops 列表选择，也可从 DescribeBlockingLogs / DescribeBlockingTrees 返回的 MonitorLoop 字段获取）。与 BlockingTime 二选一，MonitorLoop 优先。</p>
        # @type MonitorLoop: String
        # @param BlockingTime: <p>阻塞时间点，格式：yyyy-MM-dd HH:mm:ss。当 MonitorLoop 为空时使用该字段定位：后端会在该时间点±1分钟范围内寻找最接近的 MonitorLoop 并下钻其阻塞树。与 MonitorLoop 二选一。BlockingTime 必须在最近 30 天内，否则返回 InvalidParameterValue。</p>
        # @type BlockingTime: String

        attr_accessor :InstanceId, :Product, :MonitorLoop, :BlockingTime

        def initialize(instanceid=nil, product=nil, monitorloop=nil, blockingtime=nil)
          @InstanceId = instanceid
          @Product = product
          @MonitorLoop = monitorloop
          @BlockingTime = blockingtime
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @MonitorLoop = params['MonitorLoop']
          @BlockingTime = params['BlockingTime']
        end
      end

      # DescribeBlockingLockTree返回参数结构体
      class DescribeBlockingLockTreeResponse < TencentCloud::Common::AbstractModel
        # @param Items: <p>阻塞树列表（同一 MonitorLoop 下可能存在多棵独立阻塞树，按链路影响时长倒序）。若按 BlockingTime 定位时未找到附近 MonitorLoop，返回空列表。</p>
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Items, :RequestId

        def initialize(items=nil, requestid=nil)
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              blockingchaintree_tmp = BlockingChainTree.new
              blockingchaintree_tmp.deserialize(i)
              @Items << blockingchaintree_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBlockingLogs请求参数结构体
      class DescribeBlockingLogsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID。</p>
        # @type InstanceId: String
        # @param Product: <p>服务产品类型，固定为sqlserver。</p>
        # @type Product: String
        # @param StartTime: <p>查询起始时间（服务端时区 UTC+8），格式：yyyy-MM-dd HH:mm:ss。必须在最近 30 天内，否则返回 InvalidParameterValue。</p>
        # @type StartTime: String
        # @param EndTime: <p>查询结束时间（服务端时区 UTC+8），格式：yyyy-MM-dd HH:mm:ss，需大于 StartTime。单次查询跨度必须 ≤ 1 天（24 小时），否则返回 InvalidParameterValue。大跨度趋势场景请改用 DescribeBlockingTrend。</p>
        # @type EndTime: String
        # @param RootCause: <p>根因过滤（可选），支持：C1_LONG_QUERY=长事务查询持锁；C2_SLEEP_UNCOMMITTED=sleeping会话持未提交事务；C3_LOCK_ESCALATION=锁升级；C4_HIGH_CONCURRENCY=高并发争用；C5_INDEX_MISS=索引缺失导致大范围锁；C6_ORPHAN_TRAN=孤儿事务。</p>
        # @type RootCause: String
        # @param BlockingSqlMd5: <p>头SQL（blocker）MD5过滤（可选）。</p>
        # @type BlockingSqlMd5: String
        # @param BlockedSqlMd5: <p>被阻塞SQL（blocked）MD5过滤（可选）。</p>
        # @type BlockedSqlMd5: String
        # @param DatabaseNames: <p>数据库名列表过滤（可选），按阻塞事件所在数据库名过滤；列表内任意匹配即命中，最多50项。多库实例场景下推荐用本字段定位阻塞所在库。</p>
        # @type DatabaseNames: Array
        # @param BlockingSessionIds: <p>头阻塞会话 ID（SPID）列表过滤（可选），列表内任意匹配即命中，最多50项。</p>
        # @type BlockingSessionIds: Array
        # @param BlockedSessionIds: <p>被阻塞会话 ID（SPID）列表过滤（可选），列表内任意匹配即命中，最多50项。</p>
        # @type BlockedSessionIds: Array
        # @param BlockingLoginNames: <p>头阻塞登录名列表过滤（可选），列表内任意匹配即命中，最多50项。</p>
        # @type BlockingLoginNames: Array
        # @param BlockedLoginNames: <p>被阻塞登录名列表过滤（可选），列表内任意匹配即命中，最多50项。</p>
        # @type BlockedLoginNames: Array
        # @param BlockingHostNames: <p>头阻塞客户端主机列表过滤（可选），列表内任意匹配即命中，最多50项。</p>
        # @type BlockingHostNames: Array
        # @param BlockedHostNames: <p>被阻塞客户端主机列表过滤（可选），列表内任意匹配即命中，最多50项。</p>
        # @type BlockedHostNames: Array
        # @param BlockingClientApps: <p>头阻塞客户端应用列表过滤（可选），列表内任意匹配即命中，最多50项。</p>
        # @type BlockingClientApps: Array
        # @param BlockedClientApps: <p>被阻塞客户端应用列表过滤（可选），列表内任意匹配即命中，最多50项。</p>
        # @type BlockedClientApps: Array
        # @param BlockedLockModes: <p>被阻塞方等待锁模式列表过滤（可选），SQL Server原生lock_mode枚举，常见取值（非穷尽）：S、U、X、IS、IU、IX、SIU、SIX、UIX、Sch-S、Sch-M；serializable隔离级别下还可能出现RangeS-S / RangeS-U / RangeX-X / RangeI-N系列。列表内任意匹配即命中，最多50项。</p>
        # @type BlockedLockModes: Array
        # @param DurationMsMin: <p>被阻塞方等待时长下限（毫秒，含），用于筛选慢阻塞（可选）。</p>
        # @type DurationMsMin: Integer
        # @param DurationMsMax: <p>被阻塞方等待时长上限（毫秒，含），用于筛选阻塞时长不超过某值的记录（可选）。</p>
        # @type DurationMsMax: Integer
        # @param OrderBy: <p>排序字段（可选），支持reportTime（按明细行上报时间，默认）/ durationMs（按链路阻塞时长）/ blockedWaitTimeMs（按被阻塞方等待时长）/ blockingWaitTimeMs（按头阻塞自身等待时长）。</p>
        # @type OrderBy: String
        # @param OrderDirection: <p>排序方向（可选），支持desc（默认，倒序）/ asc（正序）。</p>
        # @type OrderDirection: String
        # @param Limit: <p>返回条数上限，默认20，最大100。</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移量，默认 0。</p>
        # @type Offset: Integer
        # @param WithXml: <p>是否返回原始 blocked_process_report XML（可选，默认 false 不返回）。该字段体积较大（KB 级起步，含完整执行计划/等待链/死锁明细等原始上下文），常规列表展示不需要，仅在需要查看完整 XML 现场（如线下诊断、离线分析）时将本参数置为 true 按需拉取。</p>
        # @type WithXml: Boolean

        attr_accessor :InstanceId, :Product, :StartTime, :EndTime, :RootCause, :BlockingSqlMd5, :BlockedSqlMd5, :DatabaseNames, :BlockingSessionIds, :BlockedSessionIds, :BlockingLoginNames, :BlockedLoginNames, :BlockingHostNames, :BlockedHostNames, :BlockingClientApps, :BlockedClientApps, :BlockedLockModes, :DurationMsMin, :DurationMsMax, :OrderBy, :OrderDirection, :Limit, :Offset, :WithXml

        def initialize(instanceid=nil, product=nil, starttime=nil, endtime=nil, rootcause=nil, blockingsqlmd5=nil, blockedsqlmd5=nil, databasenames=nil, blockingsessionids=nil, blockedsessionids=nil, blockingloginnames=nil, blockedloginnames=nil, blockinghostnames=nil, blockedhostnames=nil, blockingclientapps=nil, blockedclientapps=nil, blockedlockmodes=nil, durationmsmin=nil, durationmsmax=nil, orderby=nil, orderdirection=nil, limit=nil, offset=nil, withxml=nil)
          @InstanceId = instanceid
          @Product = product
          @StartTime = starttime
          @EndTime = endtime
          @RootCause = rootcause
          @BlockingSqlMd5 = blockingsqlmd5
          @BlockedSqlMd5 = blockedsqlmd5
          @DatabaseNames = databasenames
          @BlockingSessionIds = blockingsessionids
          @BlockedSessionIds = blockedsessionids
          @BlockingLoginNames = blockingloginnames
          @BlockedLoginNames = blockedloginnames
          @BlockingHostNames = blockinghostnames
          @BlockedHostNames = blockedhostnames
          @BlockingClientApps = blockingclientapps
          @BlockedClientApps = blockedclientapps
          @BlockedLockModes = blockedlockmodes
          @DurationMsMin = durationmsmin
          @DurationMsMax = durationmsmax
          @OrderBy = orderby
          @OrderDirection = orderdirection
          @Limit = limit
          @Offset = offset
          @WithXml = withxml
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @RootCause = params['RootCause']
          @BlockingSqlMd5 = params['BlockingSqlMd5']
          @BlockedSqlMd5 = params['BlockedSqlMd5']
          @DatabaseNames = params['DatabaseNames']
          @BlockingSessionIds = params['BlockingSessionIds']
          @BlockedSessionIds = params['BlockedSessionIds']
          @BlockingLoginNames = params['BlockingLoginNames']
          @BlockedLoginNames = params['BlockedLoginNames']
          @BlockingHostNames = params['BlockingHostNames']
          @BlockedHostNames = params['BlockedHostNames']
          @BlockingClientApps = params['BlockingClientApps']
          @BlockedClientApps = params['BlockedClientApps']
          @BlockedLockModes = params['BlockedLockModes']
          @DurationMsMin = params['DurationMsMin']
          @DurationMsMax = params['DurationMsMax']
          @OrderBy = params['OrderBy']
          @OrderDirection = params['OrderDirection']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @WithXml = params['WithXml']
        end
      end

      # DescribeBlockingLogs返回参数结构体
      class DescribeBlockingLogsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>满足条件的阻塞明细总条数。</p>
        # @type TotalCount: Integer
        # @param Items: <p>阻塞明细行列表（按OrderBy / OrderDirection排序）。</p>
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Items, :RequestId

        def initialize(totalcount=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              blockinglogitem_tmp = BlockingLogItem.new
              blockinglogitem_tmp.deserialize(i)
              @Items << blockinglogitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBlockingTrend请求参数结构体
      class DescribeBlockingTrendRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID。</p>
        # @type InstanceId: String
        # @param Product: <p>服务产品类型，固定为sqlserver。</p>
        # @type Product: String
        # @param StartTime: <p>查询起始时间（服务端时区 UTC+8），格式：yyyy-MM-dd HH:mm:ss。必须在最近 30 天内，否则返回 InvalidParameterValue。</p>
        # @type StartTime: String
        # @param EndTime: <p>查询结束时间（服务端时区 UTC+8），格式：yyyy-MM-dd HH:mm:ss，需大于 StartTime。单次查询跨度必须 ≤ 7 天（Trend 走 Druid 原生聚合，跨度比明细类接口更宽泛），否则返回 InvalidParameterValue。</p>
        # @type EndTime: String

        attr_accessor :InstanceId, :Product, :StartTime, :EndTime

        def initialize(instanceid=nil, product=nil, starttime=nil, endtime=nil)
          @InstanceId = instanceid
          @Product = product
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # DescribeBlockingTrend返回参数结构体
      class DescribeBlockingTrendResponse < TencentCloud::Common::AbstractModel
        # @param Granularity: <p>使用的粒度名称，取值：SECONDS / MINUTES / FIVE_MINUTES / TEN_MINUTES / FIFTEEN_MINUTES / THIRTY_MINUTES / HOUR。时间窗口 ≤ 1 分钟时自动采用 SECONDS（1 秒）粒度。</p>
        # @type Granularity: String
        # @param GranularityMs: <p>粒度对应的毫秒值（SECONDS=1000，MINUTES=60000，... HOUR=3600000）。</p>
        # @type GranularityMs: Integer
        # @param DataPoints: <p>阻塞趋势时序点列表（按 ReportTime 升序，稠密时序：窗口内每个 bucket 都返回一个点，无数据 bucket 补零）。</p>
        # @type DataPoints: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Granularity, :GranularityMs, :DataPoints, :RequestId

        def initialize(granularity=nil, granularityms=nil, datapoints=nil, requestid=nil)
          @Granularity = granularity
          @GranularityMs = granularityms
          @DataPoints = datapoints
          @RequestId = requestid
        end

        def deserialize(params)
          @Granularity = params['Granularity']
          @GranularityMs = params['GranularityMs']
          unless params['DataPoints'].nil?
            @DataPoints = []
            params['DataPoints'].each do |i|
              blockingtrendpoint_tmp = BlockingTrendPoint.new
              blockingtrendpoint_tmp.deserialize(i)
              @DataPoints << blockingtrendpoint_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDBAuditLogTopSqls请求参数结构体
      class DescribeDBAuditLogTopSqlsRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>开始时间，如“2019-09-10 12:13:14”。</p>
        # @type StartTime: String
        # @param EndTime: <p>截止时间，如“2019-09-11 10:13:14”，截止时间与开始时间的间隔小于7天。</p>
        # @type EndTime: String
        # @param Product: <p>服务产品类型，支持值包括： &quot;mysql&quot; - 云数据库 MySQL， &quot;cynosdb&quot; - 云数据库 CynosDB  for MySQL，默认为&quot;mysql&quot;。</p>
        # @type Product: String
        # @param InstanceId: <p>实例 ID 。</p>
        # @type InstanceId: String
        # @param OrderBy: <p>排序键，目前支持 QueryTime,ExecTimes,RowsSent,LockTime以及RowsExamined 等排序键，默认为QueryTime。</p>
        # @type OrderBy: String
        # @param OrderByDirection: <p>排序方式，支持ASC（升序）以及DESC（降序），默认为DESC。</p>
        # @type OrderByDirection: String
        # @param Limit: <p>返回数量，默认为20，最大值为100。</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移量，默认为0。</p>
        # @type Offset: Integer
        # @param TableName: <p>表名</p>
        # @type TableName: String
        # @param Hosts: <p>Hosts名</p>
        # @type Hosts: Array
        # @param SqlCodes: <p>sql codes</p>
        # @type SqlCodes: Array
        # @param SqlSample: <p>sql语句</p>
        # @type SqlSample: String
        # @param Users: <p>用户名列表</p>
        # @type Users: Array

        attr_accessor :StartTime, :EndTime, :Product, :InstanceId, :OrderBy, :OrderByDirection, :Limit, :Offset, :TableName, :Hosts, :SqlCodes, :SqlSample, :Users

        def initialize(starttime=nil, endtime=nil, product=nil, instanceid=nil, orderby=nil, orderbydirection=nil, limit=nil, offset=nil, tablename=nil, hosts=nil, sqlcodes=nil, sqlsample=nil, users=nil)
          @StartTime = starttime
          @EndTime = endtime
          @Product = product
          @InstanceId = instanceid
          @OrderBy = orderby
          @OrderByDirection = orderbydirection
          @Limit = limit
          @Offset = offset
          @TableName = tablename
          @Hosts = hosts
          @SqlCodes = sqlcodes
          @SqlSample = sqlsample
          @Users = users
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Product = params['Product']
          @InstanceId = params['InstanceId']
          @OrderBy = params['OrderBy']
          @OrderByDirection = params['OrderByDirection']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @TableName = params['TableName']
          @Hosts = params['Hosts']
          @SqlCodes = params['SqlCodes']
          @SqlSample = params['SqlSample']
          @Users = params['Users']
        end
      end

      # DescribeDBAuditLogTopSqls返回参数结构体
      class DescribeDBAuditLogTopSqlsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>符合条件的记录总数。</p>
        # @type TotalCount: Integer
        # @param TopSqls: <p>top sql 列表</p>
        # @type TopSqls: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :TopSqls, :RequestId

        def initialize(totalcount=nil, topsqls=nil, requestid=nil)
          @TotalCount = totalcount
          @TopSqls = topsqls
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['TopSqls'].nil?
            @TopSqls = []
            params['TopSqls'].each do |i|
              topsqltpl_tmp = TopSqlTpl.new
              topsqltpl_tmp.deserialize(i)
              @TopSqls << topsqltpl_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDBAuditLogs请求参数结构体
      class DescribeDBAuditLogsRequest < TencentCloud::Common::AbstractModel
        # @param Product: <p>服务产品类型。当前  云 API 仅支持：dcdb、mariadb（cdb、cynosdb 已切至中台）。</p>
        # @type Product: String
        # @param StartTime: <p>开始时间，格式 yyyy-MM-dd HH:mm:ss。</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间，格式 yyyy-MM-dd HH:mm:ss。</p>
        # @type EndTime: String
        # @param InstanceId: <p>实例 ID，必填。dcdb、mariadb 场景以实例维度查询审计日志。</p>
        # @type InstanceId: String
        # @param LogType: <p>日志类型：Proxy 代理日志，DB 数据库日志，All 全部。</p>
        # @type LogType: String
        # @param SortBy: <p>排序字段，默认 Timestamp。</p>
        # @type SortBy: String
        # @param OrderBy: <p>排序方式：ASC 升序，DESC 降序。默认 DESC。</p>
        # @type OrderBy: String
        # @param Offset: <p>偏移量，默认 0。</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，默认 20，最大 100。</p>
        # @type Limit: Integer
        # @param SqlStartTime: <p>SQL 开始时间（毫秒级时间戳），根据 QueryId 关联查询时使用。</p>
        # @type SqlStartTime: Integer
        # @param Filter: <p>审计日志查询过滤条件集合。</p>
        # @type Filter: :class:`Tencentcloud::Dbbrain.v20210527.models.AuditLogQueryFilter`
        # @param ClusterId: <p>集群 ID，dcdb 产品以集群维度查询审计日志</p>
        # @type ClusterId: String

        attr_accessor :Product, :StartTime, :EndTime, :InstanceId, :LogType, :SortBy, :OrderBy, :Offset, :Limit, :SqlStartTime, :Filter, :ClusterId

        def initialize(product=nil, starttime=nil, endtime=nil, instanceid=nil, logtype=nil, sortby=nil, orderby=nil, offset=nil, limit=nil, sqlstarttime=nil, filter=nil, clusterid=nil)
          @Product = product
          @StartTime = starttime
          @EndTime = endtime
          @InstanceId = instanceid
          @LogType = logtype
          @SortBy = sortby
          @OrderBy = orderby
          @Offset = offset
          @Limit = limit
          @SqlStartTime = sqlstarttime
          @Filter = filter
          @ClusterId = clusterid
        end

        def deserialize(params)
          @Product = params['Product']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @InstanceId = params['InstanceId']
          @LogType = params['LogType']
          @SortBy = params['SortBy']
          @OrderBy = params['OrderBy']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @SqlStartTime = params['SqlStartTime']
          unless params['Filter'].nil?
            @Filter = AuditLogQueryFilter.new
            @Filter.deserialize(params['Filter'])
          end
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeDBAuditLogs返回参数结构体
      class DescribeDBAuditLogsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>满足条件的总条数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param FilteredRecords: <p>过滤后记录数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FilteredRecords: Integer
        # @param ProxyLogs: <p>Proxy 层审计日志列表。LogType=Proxy 或 All 时返回，字段结构参见 AuditProxyLogItem。</p>
        # @type ProxyLogs: Array
        # @param DBLogs: <p>DB 层审计日志列表。LogType=DB 或 All 时返回，字段结构参见 AuditDBLogItem。</p>
        # @type DBLogs: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :FilteredRecords, :ProxyLogs, :DBLogs, :RequestId

        def initialize(totalcount=nil, filteredrecords=nil, proxylogs=nil, dblogs=nil, requestid=nil)
          @TotalCount = totalcount
          @FilteredRecords = filteredrecords
          @ProxyLogs = proxylogs
          @DBLogs = dblogs
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @FilteredRecords = params['FilteredRecords']
          unless params['ProxyLogs'].nil?
            @ProxyLogs = []
            params['ProxyLogs'].each do |i|
              auditproxylogitem_tmp = AuditProxyLogItem.new
              auditproxylogitem_tmp.deserialize(i)
              @ProxyLogs << auditproxylogitem_tmp
            end
          end
          unless params['DBLogs'].nil?
            @DBLogs = []
            params['DBLogs'].each do |i|
              auditdblogitem_tmp = AuditDBLogItem.new
              auditdblogitem_tmp.deserialize(i)
              @DBLogs << auditdblogitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDBAutonomyAction请求参数结构体
      class DescribeDBAutonomyActionRequest < TencentCloud::Common::AbstractModel
        # @param ActionId: 自治任务ID。可通过 [DescribeDBAutonomyActions](https://cloud.tencent.com/document/product/1130/116974) 接口获取。
        # @type ActionId: Integer
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值包括： "redis" - 云数据库 Redis。
        # @type Product: String

        attr_accessor :ActionId, :InstanceId, :Product

        def initialize(actionid=nil, instanceid=nil, product=nil)
          @ActionId = actionid
          @InstanceId = instanceid
          @Product = product
        end

        def deserialize(params)
          @ActionId = params['ActionId']
          @InstanceId = params['InstanceId']
          @Product = params['Product']
        end
      end

      # DescribeDBAutonomyAction返回参数结构体
      class DescribeDBAutonomyActionResponse < TencentCloud::Common::AbstractModel
        # @param ActionId: 自治任务ID。
        # @type ActionId: Integer
        # @param EventId: 自治事件ID。
        # @type EventId: Integer
        # @param TaskId: 任务ID。
        # @type TaskId: Integer
        # @param Type: 类型：支持RedisAutoScaleUp
        # @type Type: String
        # @param TriggerTime: 自治任务触发时间。格式: "yyyy-MM-dd HH:mm:ss"
        # @type TriggerTime: String
        # @param CreateTime: 自治任务创建时间。格式: "yyyy-MM-dd HH:mm:ss"
        # @type CreateTime: String
        # @param UpdateTime: 自治任务更新时间。格式: "yyyy-MM-dd HH:mm:ss"
        # @type UpdateTime: String
        # @param FinishTime: 自治任务完成时间。格式: "yyyy-MM-dd HH:mm:ss"
        # @type FinishTime: String
        # @param ExpireTime: 剩余时间，单位：秒。
        # @type ExpireTime: Integer
        # @param Reason: 触发原因。
        # @type Reason: String
        # @param Status: 自治任务状态：支持 RUNNING，FINISHED，TERMINATED，CANCELLED
        # 其中：
        # RUNNING    - 运行中
        # FINISHED   - 已完成
        # TERMINATED - 已终止
        # CANCELLED  - 已取消
        # @type Status: String
        # @param Info: 任务相关的图表等信息。
        # @type Info: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ActionId, :EventId, :TaskId, :Type, :TriggerTime, :CreateTime, :UpdateTime, :FinishTime, :ExpireTime, :Reason, :Status, :Info, :RequestId

        def initialize(actionid=nil, eventid=nil, taskid=nil, type=nil, triggertime=nil, createtime=nil, updatetime=nil, finishtime=nil, expiretime=nil, reason=nil, status=nil, info=nil, requestid=nil)
          @ActionId = actionid
          @EventId = eventid
          @TaskId = taskid
          @Type = type
          @TriggerTime = triggertime
          @CreateTime = createtime
          @UpdateTime = updatetime
          @FinishTime = finishtime
          @ExpireTime = expiretime
          @Reason = reason
          @Status = status
          @Info = info
          @RequestId = requestid
        end

        def deserialize(params)
          @ActionId = params['ActionId']
          @EventId = params['EventId']
          @TaskId = params['TaskId']
          @Type = params['Type']
          @TriggerTime = params['TriggerTime']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @FinishTime = params['FinishTime']
          @ExpireTime = params['ExpireTime']
          @Reason = params['Reason']
          @Status = params['Status']
          @Info = params['Info']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDBAutonomyActions请求参数结构体
      class DescribeDBAutonomyActionsRequest < TencentCloud::Common::AbstractModel
        # @param EventId: 事件ID。可通过 [DescribeDBDiagHistory](https://cloud.tencent.com/document/product/1130/39559) 接口获取。
        # @type EventId: Integer
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值包括： "redis" - 云数据库 Redis。
        # @type Product: String

        attr_accessor :EventId, :InstanceId, :Product

        def initialize(eventid=nil, instanceid=nil, product=nil)
          @EventId = eventid
          @InstanceId = instanceid
          @Product = product
        end

        def deserialize(params)
          @EventId = params['EventId']
          @InstanceId = params['InstanceId']
          @Product = params['Product']
        end
      end

      # DescribeDBAutonomyActions返回参数结构体
      class DescribeDBAutonomyActionsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 自治事件总数。
        # @type TotalCount: Integer
        # @param Actions: 自治事件列表。
        # @type Actions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Actions, :RequestId

        def initialize(totalcount=nil, actions=nil, requestid=nil)
          @TotalCount = totalcount
          @Actions = actions
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Actions'].nil?
            @Actions = []
            params['Actions'].each do |i|
              autonomyactionvo_tmp = AutonomyActionVo.new
              autonomyactionvo_tmp.deserialize(i)
              @Actions << autonomyactionvo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDBAutonomyEvents请求参数结构体
      class DescribeDBAutonomyEventsRequest < TencentCloud::Common::AbstractModel
        # @param Product: 服务产品类型，支持值包括： "redis" - 云数据库 Redis。
        # @type Product: String
        # @param InstanceId: 实列ID。
        # @type InstanceId: String
        # @param StartTime: 开始时间。
        # @type StartTime: String
        # @param EndTime: 结束时间。
        # @type EndTime: String
        # @param Offset: 分页参数，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页参数，默认值为20。
        # @type Limit: Integer

        attr_accessor :Product, :InstanceId, :StartTime, :EndTime, :Offset, :Limit

        def initialize(product=nil, instanceid=nil, starttime=nil, endtime=nil, offset=nil, limit=nil)
          @Product = product
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @Product = params['Product']
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeDBAutonomyEvents返回参数结构体
      class DescribeDBAutonomyEventsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 自治事件列表总数。
        # @type TotalCount: Integer
        # @param Events: 自治事件列表。
        # @type Events: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Events, :RequestId

        def initialize(totalcount=nil, events=nil, requestid=nil)
          @TotalCount = totalcount
          @Events = events
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Events'].nil?
            @Events = []
            params['Events'].each do |i|
              autonomyeventvo_tmp = AutonomyEventVo.new
              autonomyeventvo_tmp.deserialize(i)
              @Events << autonomyeventvo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDBDiagEvent请求参数结构体
      class DescribeDBDiagEventRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。

        # 查询TDSQL MySQL分布式实例:Instanceld：填写集群ID&Shard实例ID，如：dcdbt-157xxxk&shard-qxxxx
        # @type InstanceId: String
        # @param EventId: 事件 ID 。通过“获取实例诊断历史[DescribeDBDiagHistory](https://cloud.tencent.com/document/product/1130/39559) ”获取。
        # @type EventId: Integer
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL；"mariadb"-mariadb;"cynosdb"-TDSQL-C for MySQL ;"dcdb"-TDSQL MySQL ;"redis" - 云数据库 Redis，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :EventId, :Product

        def initialize(instanceid=nil, eventid=nil, product=nil)
          @InstanceId = instanceid
          @EventId = eventid
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @EventId = params['EventId']
          @Product = params['Product']
        end
      end

      # DescribeDBDiagEvent返回参数结构体
      class DescribeDBDiagEventResponse < TencentCloud::Common::AbstractModel
        # @param DiagItem: 诊断项。
        # @type DiagItem: String
        # @param DiagType: 诊断类型。支持值包括"高危账号","自增键耗尽","连接性检查","CPU利用率","死锁","全表扫描","高并发/压力请求","预编译语句过多","内存利用率","Metadata lock","磁盘超限","内存超限","只读锁","只读实例剔除","行锁","活跃会话","慢SQL","数据库快照","磁盘空间利用率","执行计划变化","主从切换","Table open cache命中率低","大表","事务未提交","事务导致复制延迟"等。
        # @type DiagType: String
        # @param EventId: 事件 ID 。
        # @type EventId: Integer
        # @param Explanation: 诊断事件详情，若无附加解释信息则输出为空。
        # @type Explanation: String
        # @param Outline: 诊断概要。
        # @type Outline: String
        # @param Problem: 诊断出的问题。
        # @type Problem: String
        # @param Severity: 严重程度。严重程度分为5级，按影响程度从高至低分别为：1：致命，2：严重，3：告警，4：提示，5：健康。
        # @type Severity: Integer
        # @param StartTime: 开始时间。格式: "yyyy-MM-dd HH:mm:ss"
        # @type StartTime: String
        # @param Suggestions: 诊断建议，若无建议则输出为空。
        # @type Suggestions: String
        # @param Metric: 保留字段。
        # @type Metric: String
        # @param EndTime: 结束时间。格式: "yyyy-MM-dd HH:mm:ss"
        # @type EndTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DiagItem, :DiagType, :EventId, :Explanation, :Outline, :Problem, :Severity, :StartTime, :Suggestions, :Metric, :EndTime, :RequestId

        def initialize(diagitem=nil, diagtype=nil, eventid=nil, explanation=nil, outline=nil, problem=nil, severity=nil, starttime=nil, suggestions=nil, metric=nil, endtime=nil, requestid=nil)
          @DiagItem = diagitem
          @DiagType = diagtype
          @EventId = eventid
          @Explanation = explanation
          @Outline = outline
          @Problem = problem
          @Severity = severity
          @StartTime = starttime
          @Suggestions = suggestions
          @Metric = metric
          @EndTime = endtime
          @RequestId = requestid
        end

        def deserialize(params)
          @DiagItem = params['DiagItem']
          @DiagType = params['DiagType']
          @EventId = params['EventId']
          @Explanation = params['Explanation']
          @Outline = params['Outline']
          @Problem = params['Problem']
          @Severity = params['Severity']
          @StartTime = params['StartTime']
          @Suggestions = params['Suggestions']
          @Metric = params['Metric']
          @EndTime = params['EndTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDBDiagEvents请求参数结构体
      class DescribeDBDiagEventsRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>开始时间，如“2021-05-27 00:00:00”，支持的最早查询时间为当前时间的前30天。</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间，如“2021-05-27 01:00:00”，支持的最早查询时间为当前时间的前30天。</p>
        # @type EndTime: String
        # @param Severities: <p>风险等级列表，取值按影响程度从高至低分别为：1 - 致命、2 -严重、3 - 告警、4 - 提示、5 -健康。</p>
        # @type Severities: Array
        # @param DiagItems: <p>诊断项列表，对于MySQL支持Connectivity,IUDSlow,SlowSql,SlowQueries,WaitRowLock,TrxNotCommit,DDLWaitMDL,IUDWaitMDL,QueryWaitMDL,DeadLock,ReadLock,SqlWaitMDL,FlushWaitLock,HighActiveSession,HighRequest,ManyPrepareStatement,SpaceUsage,MemoryUsage,CpuUsage,DbHealthCheck,LowTableOpenCacheHit,RiskAccount,BigTable,ReplIOError,ReplROResources,ReplSqlError,ReplDelayByDDL,ReplDelayByTrx,ReplDelayByRLock,AutoIncrement,AutoIncrementOverflowV2,BinlogDumpNonGtid,ReplDelay,Switch,BackendInstanceMigration,RoRemove,OutOfStorage,OutOfMemory,CpuUsagePeak,MemoryUsagePeak,SpaceUsagePeak,SqlJoinColumnTypeInconsistent,HighLatencyInTimeWindow</p>
        # @type DiagItems: Array
        # @param InstanceIds: <p>实例ID列表。可通过 <a href="https://cloud.tencent.com/document/api/1130/57798">DescribeDiagDBInstances</a> 接口获取。<br>查询TDSQL MySQL分布式实例:Instanceld：填写集群ID&amp;Shard实例ID，如：dcdbt-157xxxk&amp;shard-qxxxx</p>
        # @type InstanceIds: Array
        # @param Product: <p>服务产品类型，支持值包括：&quot;mysql&quot; - 云数据库 MySQL，&quot;mongodb&quot;- 云数据库MongoDB, &quot;postgres&quot;-云数据库postgres,云数据库&quot;redis&quot; - 云数据库 Redis，&quot;mariadb&quot;-数据库mariadb，&quot;cynosdb&quot;-数据库 TDSQL-C, &quot;dcdb&quot;-数据库TDSQL MySQL    默认为&quot;mysql&quot;。</p>
        # @type Product: String
        # @param Offset: <p>偏移量，默认0。</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，默认20，最大值为50。</p>
        # @type Limit: Integer

        attr_accessor :StartTime, :EndTime, :Severities, :DiagItems, :InstanceIds, :Product, :Offset, :Limit

        def initialize(starttime=nil, endtime=nil, severities=nil, diagitems=nil, instanceids=nil, product=nil, offset=nil, limit=nil)
          @StartTime = starttime
          @EndTime = endtime
          @Severities = severities
          @DiagItems = diagitems
          @InstanceIds = instanceids
          @Product = product
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Severities = params['Severities']
          @DiagItems = params['DiagItems']
          @InstanceIds = params['InstanceIds']
          @Product = params['Product']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeDBDiagEvents返回参数结构体
      class DescribeDBDiagEventsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>诊断事件的总数目。</p>
        # @type TotalCount: Integer
        # @param Items: <p>诊断事件的列表。</p>
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Items, :RequestId

        def initialize(totalcount=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              diaghistoryeventitem_tmp = DiagHistoryEventItem.new
              diaghistoryeventitem_tmp.deserialize(i)
              @Items << diaghistoryeventitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDBDiagHistory请求参数结构体
      class DescribeDBDiagHistoryRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。

        # 查询TDSQL MySQL分布式实例:Instanceld：填写集群ID&Shard实例ID，如：dcdbt-157xxxk&shard-qxxxx
        # @type InstanceId: String
        # @param StartTime: 开始时间，如“2019-09-10 12:13:14”。结束时间与开始时间的间隔最大可为2天。
        # @type StartTime: String
        # @param EndTime: 结束时间，如“2019-09-11 12:13:14”，结束时间与开始时间的间隔最大可为2天。
        # @type EndTime: String
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL；"mariadb"-mariadb;"cynosdb"-TDSQL-C for MySQL ;"dcdb"-TDSQL MySQL ;"redis" - 云数据库 Redis，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :StartTime, :EndTime, :Product

        def initialize(instanceid=nil, starttime=nil, endtime=nil, product=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Product = params['Product']
        end
      end

      # DescribeDBDiagHistory返回参数结构体
      class DescribeDBDiagHistoryResponse < TencentCloud::Common::AbstractModel
        # @param Events: 事件描述。
        # @type Events: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Events, :RequestId

        def initialize(events=nil, requestid=nil)
          @Events = events
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Events'].nil?
            @Events = []
            params['Events'].each do |i|
              diaghistoryeventitem_tmp = DiagHistoryEventItem.new
              diaghistoryeventitem_tmp.deserialize(i)
              @Events << diaghistoryeventitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDBDiagReportContent请求参数结构体
      class DescribeDBDiagReportContentRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例名
        # @type InstanceId: String
        # @param AsyncRequestId: 异步任务ID
        # @type AsyncRequestId: Integer
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL，"redis" - 云数据库 Redis，"mongodb" - 云数据库 MongoDB，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :AsyncRequestId, :Product

        def initialize(instanceid=nil, asyncrequestid=nil, product=nil)
          @InstanceId = instanceid
          @AsyncRequestId = asyncrequestid
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @AsyncRequestId = params['AsyncRequestId']
          @Product = params['Product']
        end
      end

      # DescribeDBDiagReportContent返回参数结构体
      class DescribeDBDiagReportContentResponse < TencentCloud::Common::AbstractModel
        # @param Report: 报告内容。
        # @type Report: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Report, :RequestId

        def initialize(report=nil, requestid=nil)
          @Report = report
          @RequestId = requestid
        end

        def deserialize(params)
          @Report = params['Report']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDBDiagReportTasks请求参数结构体
      class DescribeDBDiagReportTasksRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>第一个任务的开始时间，用于范围查询，时间格式如：2019-09-10 12:13:14。</p>
        # @type StartTime: String
        # @param EndTime: <p>最后一个任务的开始时间，用于范围查询，时间格式如：2019-09-10 12:13:14。</p>
        # @type EndTime: String
        # @param InstanceIds: <p>实例ID数组，用于筛选指定实例的任务列表。。可通过 <a href="https://cloud.tencent.com/document/api/1130/57798">DescribeDiagDBInstances</a> 接口获取。</p>
        # @type InstanceIds: Array
        # @param Sources: <p>任务的触发来源，支持的取值包括：&quot;DAILY_INSPECTION&quot; - 实例巡检；&quot;SCHEDULED&quot; - 计划任务；&quot;MANUAL&quot; - 手动触发。</p>
        # @type Sources: Array
        # @param HealthLevels: <p>报告的健康等级，支持的取值包括：&quot;HEALTH&quot; - 健康；&quot;SUB_HEALTH&quot; - 亚健康；&quot;RISK&quot; - 危险；&quot;HIGH_RISK&quot; - 高危。</p>
        # @type HealthLevels: String
        # @param TaskStatuses: <p>任务的状态，支持的取值包括：&quot;created&quot; - 新建；&quot;chosen&quot; - 待执行； &quot;running&quot; - 执行中；&quot;failed&quot; - 失败；&quot;finished&quot; - 已完成。</p>
        # @type TaskStatuses: String
        # @param Offset: <p>偏移量，默认0。</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，默认20，最大值为100。</p>
        # @type Limit: Integer
        # @param Product: <p>服务产品类型，支持值：&quot;mysql&quot; - 云数据库 MySQL；&quot;cynosdb&quot; - 云数据库 TDSQL-C for MySQL，&quot;redis&quot; - 云数据库 Redis，默认为&quot;mysql&quot;。</p>
        # @type Product: String
        # @param TagFilters: <p>根据任务所属实例的标签信息进行过滤</p>
        # @type TagFilters: Array

        attr_accessor :StartTime, :EndTime, :InstanceIds, :Sources, :HealthLevels, :TaskStatuses, :Offset, :Limit, :Product, :TagFilters

        def initialize(starttime=nil, endtime=nil, instanceids=nil, sources=nil, healthlevels=nil, taskstatuses=nil, offset=nil, limit=nil, product=nil, tagfilters=nil)
          @StartTime = starttime
          @EndTime = endtime
          @InstanceIds = instanceids
          @Sources = sources
          @HealthLevels = healthlevels
          @TaskStatuses = taskstatuses
          @Offset = offset
          @Limit = limit
          @Product = product
          @TagFilters = tagfilters
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @InstanceIds = params['InstanceIds']
          @Sources = params['Sources']
          @HealthLevels = params['HealthLevels']
          @TaskStatuses = params['TaskStatuses']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Product = params['Product']
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfiltergroup_tmp = TagFilterGroup.new
              tagfiltergroup_tmp.deserialize(i)
              @TagFilters << tagfiltergroup_tmp
            end
          end
        end
      end

      # DescribeDBDiagReportTasks返回参数结构体
      class DescribeDBDiagReportTasksResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>任务总数目。</p>
        # @type TotalCount: Integer
        # @param Tasks: <p>任务列表。</p>
        # @type Tasks: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Tasks, :RequestId

        def initialize(totalcount=nil, tasks=nil, requestid=nil)
          @TotalCount = totalcount
          @Tasks = tasks
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              healthreporttask_tmp = HealthReportTask.new
              healthreporttask_tmp.deserialize(i)
              @Tasks << healthreporttask_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDBInstances请求参数结构体
      class DescribeDBInstancesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceIds: <p>实例ID列表，最多支持100个。支持多种数据库产品的实例ID，系统会根据实例ID前缀自动识别产品类型。</p>
        # @type InstanceIds: Array

        attr_accessor :InstanceIds

        def initialize(instanceids=nil)
          @InstanceIds = instanceids
        end

        def deserialize(params)
          @InstanceIds = params['InstanceIds']
        end
      end

      # DescribeDBInstances返回参数结构体
      class DescribeDBInstancesResponse < TencentCloud::Common::AbstractModel
        # @param Items: <p>实例列表。</p>
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Items, :RequestId

        def initialize(items=nil, requestid=nil)
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              instanceitem_tmp = InstanceItem.new
              instanceitem_tmp.deserialize(i)
              @Items << instanceitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDBPerfTimeSeries请求参数结构体
      class DescribeDBPerfTimeSeriesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 需要获取性能趋势的实例ID。
        # @type InstanceId: String
        # @param StartTime: 开始时间。
        # @type StartTime: String
        # @param EndTime: 结束时间。
        # @type EndTime: String
        # @param Metric: 指标名称，多个指标之间用逗号分隔。
        # @type Metric: String
        # @param Product: 服务产品类型，支持值包括： "mysql" - 云数据库 MySQL， "cynosdb" - 云数据库 TDSQL-C for MySQL，"redis" - 云数据库 Redis，"mongodb" - 云数据库 MongoDB
        # @type Product: String
        # @param ClusterId: 需要获取性能趋势的集群ID。
        # @type ClusterId: String
        # @param Period: 性能数据统计粒度。
        # @type Period: Integer
        # @param InstanceNodeId: 实列节点ID。
        # @type InstanceNodeId: String
        # @param InstanceProxyId: 实列代理ID。
        # @type InstanceProxyId: String
        # @param ProxyId: 代理节点ID。
        # @type ProxyId: String

        attr_accessor :InstanceId, :StartTime, :EndTime, :Metric, :Product, :ClusterId, :Period, :InstanceNodeId, :InstanceProxyId, :ProxyId

        def initialize(instanceid=nil, starttime=nil, endtime=nil, metric=nil, product=nil, clusterid=nil, period=nil, instancenodeid=nil, instanceproxyid=nil, proxyid=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Metric = metric
          @Product = product
          @ClusterId = clusterid
          @Period = period
          @InstanceNodeId = instancenodeid
          @InstanceProxyId = instanceproxyid
          @ProxyId = proxyid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Metric = params['Metric']
          @Product = params['Product']
          @ClusterId = params['ClusterId']
          @Period = params['Period']
          @InstanceNodeId = params['InstanceNodeId']
          @InstanceProxyId = params['InstanceProxyId']
          @ProxyId = params['ProxyId']
        end
      end

      # DescribeDBPerfTimeSeries返回参数结构体
      class DescribeDBPerfTimeSeriesResponse < TencentCloud::Common::AbstractModel
        # @param Data: 实列性能数据。
        # @type Data: :class:`Tencentcloud::Dbbrain.v20210527.models.MonitorMetricSeriesData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = MonitorMetricSeriesData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDBSpaceStatus请求参数结构体
      class DescribeDBSpaceStatusRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。可通过 <a href="https://cloud.tencent.com/document/api/1130/57798">DescribeDiagDBInstances</a> 接口获取。(备注，dcdb的InstanceId 要求使用 <code>ClusterId&amp;InstanceId</code>代替)</p>
        # @type InstanceId: String
        # @param RangeDays: <p>时间段天数，截止日期为当日，默认为7天。</p>
        # @type RangeDays: Integer
        # @param Product: <p>服务产品类型，支持值包括： &quot;mysql&quot; - 云数据库 MySQL， &quot;cynosdb&quot; - 云数据库 CynosDB  for MySQL，&quot;mongodb&quot; - 云数据库 MongoDB，&quot;dcdb&quot; -（TDSQL MySQL 版）、&quot;mariadb&quot; -（TDSQL MariaDB 版）、&quot;tdstore&quot; - 云数据库TDSQL Boundless，默认为&quot;mysql&quot;。</p>
        # @type Product: String

        attr_accessor :InstanceId, :RangeDays, :Product

        def initialize(instanceid=nil, rangedays=nil, product=nil)
          @InstanceId = instanceid
          @RangeDays = rangedays
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @RangeDays = params['RangeDays']
          @Product = params['Product']
        end
      end

      # DescribeDBSpaceStatus返回参数结构体
      class DescribeDBSpaceStatusResponse < TencentCloud::Common::AbstractModel
        # @param Growth: <p>磁盘增长量(MB)。</p>
        # @type Growth: Integer
        # @param Remain: <p>磁盘剩余(MB)。</p>
        # @type Remain: Integer
        # @param Total: <p>磁盘总量(MB)。</p>
        # @type Total: Integer
        # @param AvailableDays: <p>预计可用天数。</p>
        # @type AvailableDays: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Growth, :Remain, :Total, :AvailableDays, :RequestId

        def initialize(growth=nil, remain=nil, total=nil, availabledays=nil, requestid=nil)
          @Growth = growth
          @Remain = remain
          @Total = total
          @AvailableDays = availabledays
          @RequestId = requestid
        end

        def deserialize(params)
          @Growth = params['Growth']
          @Remain = params['Remain']
          @Total = params['Total']
          @AvailableDays = params['AvailableDays']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDatabaseAutonomyStatus请求参数结构体
      class DescribeDatabaseAutonomyStatusRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。</p>
        # @type InstanceId: String
        # @param Product: <p>服务产品类型。取值：mongodb（云数据库 MongoDB）。</p>
        # @type Product: String
        # @param Type: <p>自治功能类型。取值：AutoIndexAdvice（索引推荐）。</p>
        # @type Type: String

        attr_accessor :InstanceId, :Product, :Type

        def initialize(instanceid=nil, product=nil, type=nil)
          @InstanceId = instanceid
          @Product = product
          @Type = type
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @Type = params['Type']
        end
      end

      # DescribeDatabaseAutonomyStatus返回参数结构体
      class DescribeDatabaseAutonomyStatusResponse < TencentCloud::Common::AbstractModel
        # @param Status: <p>自治功能开关状态。取值：0（关闭）、1（开启）。</p>
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :RequestId

        def initialize(status=nil, requestid=nil)
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDatabaseObjectV2请求参数结构体
      class DescribeDatabaseObjectV2Request < TencentCloud::Common::AbstractModel
        # @param Product: <p>服务产品类型。取值：sqlserver（云数据库 Sqlserver）。</p>
        # @type Product: String
        # @param ObjectType: <p>查询对象类型。</p><p>枚举值：</p><ul><li>TableDDL： 建表+索引DDL</li><li>TableStatistics： 表空间统计</li></ul>
        # @type ObjectType: String
        # @param InstanceId: <p>实例 ID。SQLServer: mssql-xxxx。</p>
        # @type InstanceId: String
        # @param TableSchema: <p>库名（catalog）。TableStatistics 时必填；TableDDL 时可选。</p>
        # @type TableSchema: String
        # @param TableName: <p>当产品为sqlserver时，表名/视图名，支持 schema.table 格式，未带 schema 默认 dbo</p>
        # @type TableName: String

        attr_accessor :Product, :ObjectType, :InstanceId, :TableSchema, :TableName

        def initialize(product=nil, objecttype=nil, instanceid=nil, tableschema=nil, tablename=nil)
          @Product = product
          @ObjectType = objecttype
          @InstanceId = instanceid
          @TableSchema = tableschema
          @TableName = tablename
        end

        def deserialize(params)
          @Product = params['Product']
          @ObjectType = params['ObjectType']
          @InstanceId = params['InstanceId']
          @TableSchema = params['TableSchema']
          @TableName = params['TableName']
        end
      end

      # DescribeDatabaseObjectV2返回参数结构体
      class DescribeDatabaseObjectV2Response < TencentCloud::Common::AbstractModel
        # @param IndexDDLs: <p>索引 DDL 列表，每项为一条 CREATE INDEX 语句，无索引时为空数组。</p>
        # @type IndexDDLs: Array
        # @param TableDDL: <p>建表 DDL 语句，对象不存在时为空串。</p>
        # @type TableDDL: String
        # @param TableName: <p>表名。</p>
        # @type TableName: String
        # @param TableSchema: <p>库名。</p>
        # @type TableSchema: String
        # @param TableStatistics: <p>表空间统计。</p>
        # @type TableStatistics: :class:`Tencentcloud::Dbbrain.v20210527.models.TableStatistics`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :IndexDDLs, :TableDDL, :TableName, :TableSchema, :TableStatistics, :RequestId

        def initialize(indexddls=nil, tableddl=nil, tablename=nil, tableschema=nil, tablestatistics=nil, requestid=nil)
          @IndexDDLs = indexddls
          @TableDDL = tableddl
          @TableName = tablename
          @TableSchema = tableschema
          @TableStatistics = tablestatistics
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['IndexDDLs'].nil?
            @IndexDDLs = []
            params['IndexDDLs'].each do |i|
              indexddlinfo_tmp = IndexDDLInfo.new
              indexddlinfo_tmp.deserialize(i)
              @IndexDDLs << indexddlinfo_tmp
            end
          end
          @TableDDL = params['TableDDL']
          @TableName = params['TableName']
          @TableSchema = params['TableSchema']
          unless params['TableStatistics'].nil?
            @TableStatistics = TableStatistics.new
            @TableStatistics.deserialize(params['TableStatistics'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeadLockLogs请求参数结构体
      class DescribeDeadLockLogsRequest < TencentCloud::Common::AbstractModel
        # @param Product: <p>服务产品类型。取值：sqlserver（云数据库 Sqlserver）。</p>
        # @type Product: String
        # @param InstanceId: <p>实例 ID。SQLServer: mssql-xxxx。</p>
        # @type InstanceId: String
        # @param StartTime: <p>查询开始时间，格式 yyyy-MM-dd HH:mm:ss，按 UTC+8 解析；也兼容带偏移的 ISO-8601（如 2026-09-16T00:00:00+08:00）。半开区间左闭。</p><p>参数格式：2026-09-16 00:00:00</p>
        # @type StartTime: String
        # @param EndTime: <p>查询结束时间，格式同 StartTime。EndTime 必须大于 StartTime，且总查询窗口不超过 24 小时。半开区间右开。</p><p>参数格式：2026-09-16 23:59:59</p>
        # @type EndTime: String
        # @param Offset: <p>分页偏移量，非负整数，默认 0。当 Offset&gt;0 时必须同时传入 ResultVersion，否则报 INVALID_PARAMETER。</p>
        # @type Offset: Integer
        # @param Limit: <p>单页返回死锁事件数量，范围 [1, 100]。默认 20。</p>
        # @type Limit: Integer
        # @param IncludeXml: <p>是否在响应中包含原始死锁图 XML（XmlReport）。默认 false，避免响应体过大。仅在需要绘制完整死锁环时置 true。</p>
        # @type IncludeXml: Boolean
        # @param ResultVersion: <p>结果集版本号，最大 128 字符。首次查询无需传入；翻页时必须透传首次响应中的 ResultVersion，服务端会校验结果集是否发生变化，变化时返回 RESULT_CHANGED 提示重新拉取首页。</p>
        # @type ResultVersion: String

        attr_accessor :Product, :InstanceId, :StartTime, :EndTime, :Offset, :Limit, :IncludeXml, :ResultVersion

        def initialize(product=nil, instanceid=nil, starttime=nil, endtime=nil, offset=nil, limit=nil, includexml=nil, resultversion=nil)
          @Product = product
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Offset = offset
          @Limit = limit
          @IncludeXml = includexml
          @ResultVersion = resultversion
        end

        def deserialize(params)
          @Product = params['Product']
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @IncludeXml = params['IncludeXml']
          @ResultVersion = params['ResultVersion']
        end
      end

      # DescribeDeadLockLogs返回参数结构体
      class DescribeDeadLockLogsResponse < TencentCloud::Common::AbstractModel
        # @param HasMore: <p>是否还有更多分页。true 表示 Offset+Limit &lt; TotalCount，客户端可用 Offset+Limit 与本次 ResultVersion 继续翻页。</p>
        # @type HasMore: Boolean
        # @param TotalCount: <p>当前查询窗口内可用的死锁事件总数（去重、关联、时间窗口过滤后）。</p>
        # @type TotalCount: Integer
        # @param ResultVersion: <p>结果集版本号（SHA-256 十六进制）。同一批数据在同一查询条件下保持不变；数据发生变化时版本变化。翻页必须透传。</p>
        # @type ResultVersion: String
        # @param Items: <p>死锁事件列表。按事件时间倒序排列（最近的死锁在前）。</p>
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :HasMore, :TotalCount, :ResultVersion, :Items, :RequestId

        def initialize(hasmore=nil, totalcount=nil, resultversion=nil, items=nil, requestid=nil)
          @HasMore = hasmore
          @TotalCount = totalcount
          @ResultVersion = resultversion
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @HasMore = params['HasMore']
          @TotalCount = params['TotalCount']
          @ResultVersion = params['ResultVersion']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              deadlocklogitem_tmp = DeadLockLogItem.new
              deadlocklogitem_tmp.deserialize(i)
              @Items << deadlocklogitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDiagDBInstances请求参数结构体
      class DescribeDiagDBInstancesRequest < TencentCloud::Common::AbstractModel
        # @param IsSupported: 是否是DBbrain支持的实例，固定传 true。
        # @type IsSupported: Boolean
        # @param Product: 服务产品类型，支持值包括："mysql" - 云数据库 MySQL，"cynosdb" - 云数据库 TDSQL-C for MySQL，"dbbrain-mysql" - 自建 MySQL，"redis" - 云数据库 Redis，默认为"mysql"。
        # @type Product: String
        # @param Offset: 分页参数，偏移量。
        # @type Offset: Integer
        # @param Limit: 分页参数，分页值，最大值为100。
        # @type Limit: Integer
        # @param InstanceNames: 根据实例名称条件查询。
        # @type InstanceNames: Array
        # @param InstanceIds: 根据实例ID条件查询。
        # @type InstanceIds: Array
        # @param Regions: 根据地域条件查询。
        # @type Regions: Array

        attr_accessor :IsSupported, :Product, :Offset, :Limit, :InstanceNames, :InstanceIds, :Regions

        def initialize(issupported=nil, product=nil, offset=nil, limit=nil, instancenames=nil, instanceids=nil, regions=nil)
          @IsSupported = issupported
          @Product = product
          @Offset = offset
          @Limit = limit
          @InstanceNames = instancenames
          @InstanceIds = instanceids
          @Regions = regions
        end

        def deserialize(params)
          @IsSupported = params['IsSupported']
          @Product = params['Product']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @InstanceNames = params['InstanceNames']
          @InstanceIds = params['InstanceIds']
          @Regions = params['Regions']
        end
      end

      # DescribeDiagDBInstances返回参数结构体
      class DescribeDiagDBInstancesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 实例总数。
        # @type TotalCount: Integer
        # @param DbScanStatus: 全实例巡检状态：0：开启全实例巡检；1：未开启全实例巡检。
        # @type DbScanStatus: Integer
        # @param Items: 实例相关信息。
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :DbScanStatus, :Items, :RequestId

        def initialize(totalcount=nil, dbscanstatus=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @DbScanStatus = dbscanstatus
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @DbScanStatus = params['DbScanStatus']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              instanceinfo_tmp = InstanceInfo.new
              instanceinfo_tmp.deserialize(i)
              @Items << instanceinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeHealthScore请求参数结构体
      class DescribeHealthScoreRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>需要获取健康得分的实例ID。可通过 <a href="https://cloud.tencent.com/document/api/1130/57798">DescribeDiagDBInstances</a> 接口获取。如果是dcdb(TDSQL MySQL)，请使用 <code>{ClusterId}&amp;{InstanceId}</code> 拼接结果代替入参</p>
        # @type InstanceId: String
        # @param Time: <p>获取健康得分的时间，时间格式如：2019-09-10 12:13:14。</p>
        # @type Time: String
        # @param Product: <p>服务产品类型，支持值包括：&quot;mysql&quot; - 云数据库 MySQL，&quot;cynosdb&quot; - 云数据库 TDSQL-C for MySQL，&quot;dcdb&quot; - 云数据库 TDSQL MySQL，&quot;mariadb&quot; - 云数据库 MariaDB，&quot;tdstore&quot; - 云数据库 TDSQL TDStore 版，&quot;mongodb&quot; - 云数据库 MongoDB，&quot;sqlserver&quot; - 云数据库 SQL Server，&quot;postgres&quot; - 云数据库 PostgreSQL，&quot;redis&quot; - 云数据库 Redis，默认为&quot;mysql&quot;。</p>
        # @type Product: String

        attr_accessor :InstanceId, :Time, :Product

        def initialize(instanceid=nil, time=nil, product=nil)
          @InstanceId = instanceid
          @Time = time
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Time = params['Time']
          @Product = params['Product']
        end
      end

      # DescribeHealthScore返回参数结构体
      class DescribeHealthScoreResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>健康得分以及异常扣分项。</p>
        # @type Data: :class:`Tencentcloud::Dbbrain.v20210527.models.HealthScoreInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = HealthScoreInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeHealthScoreTimeSeries请求参数结构体
      class DescribeHealthScoreTimeSeriesRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 开始时间，如“2021-05-27 00:00:00”，支持的最早查询时间为当前时间的前30天。
        # @type StartTime: String
        # @param EndTime: 结束时间，如“2021-05-27 01:00:00”，支持的最早查询时间为当前时间的前30天。
        # @type EndTime: String
        # @param InstanceId: 实例ID列表。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值包括："mysql" - 云数据库 MySQL，"redis" - 云数据库 Redis，"mariadb"-数据库mariadb    默认为"mysql"。
        # @type Product: String

        attr_accessor :StartTime, :EndTime, :InstanceId, :Product

        def initialize(starttime=nil, endtime=nil, instanceid=nil, product=nil)
          @StartTime = starttime
          @EndTime = endtime
          @InstanceId = instanceid
          @Product = product
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @InstanceId = params['InstanceId']
          @Product = params['Product']
        end
      end

      # DescribeHealthScoreTimeSeries返回参数结构体
      class DescribeHealthScoreTimeSeriesResponse < TencentCloud::Common::AbstractModel
        # @param Data: 健康得分趋势数据
        # @type Data: :class:`Tencentcloud::Dbbrain.v20210527.models.HealthScoreTimeSeriesData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = HealthScoreTimeSeriesData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeIndexRecommendAggregationSlowLogs请求参数结构体
      class DescribeIndexRecommendAggregationSlowLogsRequest < TencentCloud::Common::AbstractModel
        # @param Product: 服务产品类型，支持值包括："mongodb" - 云数据库 。
        # @type Product: String
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Db: 数据库名称。
        # @type Db: String
        # @param Collection: 表名。
        # @type Collection: String
        # @param Signs: 签名。这个值是 [DescribeIndexRecommendInfo](https://cloud.tencent.com/document/product/1130/98911) 接口返回
        # @type Signs: Array

        attr_accessor :Product, :InstanceId, :Db, :Collection, :Signs

        def initialize(product=nil, instanceid=nil, db=nil, collection=nil, signs=nil)
          @Product = product
          @InstanceId = instanceid
          @Db = db
          @Collection = collection
          @Signs = signs
        end

        def deserialize(params)
          @Product = params['Product']
          @InstanceId = params['InstanceId']
          @Db = params['Db']
          @Collection = params['Collection']
          @Signs = params['Signs']
        end
      end

      # DescribeIndexRecommendAggregationSlowLogs返回参数结构体
      class DescribeIndexRecommendAggregationSlowLogsResponse < TencentCloud::Common::AbstractModel
        # @param Aggregation: 查询实例慢查询聚合结果。
        # @type Aggregation: :class:`Tencentcloud::Dbbrain.v20210527.models.Aggregation`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Aggregation, :RequestId

        def initialize(aggregation=nil, requestid=nil)
          @Aggregation = aggregation
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Aggregation'].nil?
            @Aggregation = Aggregation.new
            @Aggregation.deserialize(params['Aggregation'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeIndexRecommendInfo请求参数结构体
      class DescribeIndexRecommendInfoRequest < TencentCloud::Common::AbstractModel
        # @param Product: 服务产品类型，支持值包括："mongodb" - 云数据库 。
        # @type Product: String
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String

        attr_accessor :Product, :InstanceId

        def initialize(product=nil, instanceid=nil)
          @Product = product
          @InstanceId = instanceid
        end

        def deserialize(params)
          @Product = params['Product']
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeIndexRecommendInfo返回参数结构体
      class DescribeIndexRecommendInfoResponse < TencentCloud::Common::AbstractModel
        # @param CollectionNum: 索引推荐的集合数量。
        # @type CollectionNum: Integer
        # @param IndexNum: 索引推荐的索引数量。
        # @type IndexNum: Integer
        # @param Items: 索引项。
        # @type Items: Array
        # @param Level: 优化级别，1-4，优先级从高到低。
        # @type Level: Integer
        # @param Optimized: 历史优化数。
        # @type Optimized: Integer
        # @param OptimizedCount: 累计优化条数。
        # @type OptimizedCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CollectionNum, :IndexNum, :Items, :Level, :Optimized, :OptimizedCount, :RequestId

        def initialize(collectionnum=nil, indexnum=nil, items=nil, level=nil, optimized=nil, optimizedcount=nil, requestid=nil)
          @CollectionNum = collectionnum
          @IndexNum = indexnum
          @Items = items
          @Level = level
          @Optimized = optimized
          @OptimizedCount = optimizedcount
          @RequestId = requestid
        end

        def deserialize(params)
          @CollectionNum = params['CollectionNum']
          @IndexNum = params['IndexNum']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              mongodbindex_tmp = MongoDBIndex.new
              mongodbindex_tmp.deserialize(i)
              @Items << mongodbindex_tmp
            end
          end
          @Level = params['Level']
          @Optimized = params['Optimized']
          @OptimizedCount = params['OptimizedCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeInterfaceEncryptKeyV2请求参数结构体
      class DescribeInterfaceEncryptKeyV2Request < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeInterfaceEncryptKeyV2返回参数结构体
      class DescribeInterfaceEncryptKeyV2Response < TencentCloud::Common::AbstractModel
        # @param PublicKey: <p>RSA 公钥，Base64 编码格式，用于前端加密敏感数据。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublicKey: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PublicKey, :RequestId

        def initialize(publickey=nil, requestid=nil)
          @PublicKey = publickey
          @RequestId = requestid
        end

        def deserialize(params)
          @PublicKey = params['PublicKey']
          @RequestId = params['RequestId']
        end
      end

      # DescribeMailProfile请求参数结构体
      class DescribeMailProfileRequest < TencentCloud::Common::AbstractModel
        # @param ProfileType: 配置类型，支持值包括："dbScan_mail_configuration" - 数据库巡检邮件配置，"scheduler_mail_configuration" - 定期生成邮件配置。
        # @type ProfileType: String
        # @param Product: 服务产品类型，支持值包括： "mysql" - 云数据库 MySQL， "cynosdb" - 云数据库 TDSQL-C for MySQL，默认为"mysql"。
        # @type Product: String
        # @param Offset: 分页偏移量。
        # @type Offset: Integer
        # @param Limit: 分页单位，最大支持50。
        # @type Limit: Integer
        # @param ProfileName: 根据邮件配置名称查询，定期发送的邮件配置名称遵循："scheduler_"+{instanceId}的规则。
        # @type ProfileName: String

        attr_accessor :ProfileType, :Product, :Offset, :Limit, :ProfileName

        def initialize(profiletype=nil, product=nil, offset=nil, limit=nil, profilename=nil)
          @ProfileType = profiletype
          @Product = product
          @Offset = offset
          @Limit = limit
          @ProfileName = profilename
        end

        def deserialize(params)
          @ProfileType = params['ProfileType']
          @Product = params['Product']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @ProfileName = params['ProfileName']
        end
      end

      # DescribeMailProfile返回参数结构体
      class DescribeMailProfileResponse < TencentCloud::Common::AbstractModel
        # @param ProfileList: 邮件配置详情。
        # @type ProfileList: Array
        # @param TotalCount: 邮件配置总数。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ProfileList, :TotalCount, :RequestId

        def initialize(profilelist=nil, totalcount=nil, requestid=nil)
          @ProfileList = profilelist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ProfileList'].nil?
            @ProfileList = []
            params['ProfileList'].each do |i|
              userprofile_tmp = UserProfile.new
              userprofile_tmp.deserialize(i)
              @ProfileList << userprofile_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeMetricTopProxies请求参数结构体
      class DescribeMetricTopProxiesRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 开始时间，如“2021-05-27 00:00:00”，支持的最早查询时间为当前时间的前30天。
        # @type StartTime: String
        # @param EndTime: 结束时间，如“2021-05-27 01:00:00”，支持的最早查询时间为当前时间的前30天。
        # @type EndTime: String
        # @param InstanceId: 实例ID列表。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值包括："mysql" - 云数据库 MySQL，"redis" - 云数据库 Redis，"mariadb"-数据库mariadb    默认为"mysql"。
        # @type Product: String
        # @param Metric: 指标 eg: cpu_util, connections
        # @type Metric: String
        # @param Limit: 默认前20条
        # @type Limit: Integer

        attr_accessor :StartTime, :EndTime, :InstanceId, :Product, :Metric, :Limit

        def initialize(starttime=nil, endtime=nil, instanceid=nil, product=nil, metric=nil, limit=nil)
          @StartTime = starttime
          @EndTime = endtime
          @InstanceId = instanceid
          @Product = product
          @Metric = metric
          @Limit = limit
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @Metric = params['Metric']
          @Limit = params['Limit']
        end
      end

      # DescribeMetricTopProxies返回参数结构体
      class DescribeMetricTopProxiesResponse < TencentCloud::Common::AbstractModel
        # @param Data: 命令列表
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
              redismetrictopproxiesdata_tmp = RedisMetricTopProxiesData.new
              redismetrictopproxiesdata_tmp.deserialize(i)
              @Data << redismetrictopproxiesdata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMongoDBProcessList请求参数结构体
      class DescribeMongoDBProcessListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。可通过 <a href="https://cloud.tencent.com/document/api/1130/57798">DescribeDiagDBInstances</a> 接口获取。</p>
        # @type InstanceId: String
        # @param Product: <p>服务产品类型，支持值：mongodb</p>
        # @type Product: String
        # @param ID: <p>线程的ID，用于筛选线程列表。</p>
        # @type ID: Integer
        # @param Host: <p>线程的操作主机地址，用于筛选线程列表。</p>
        # @type Host: String
        # @param DB: <p>线程的操作数据库，用于筛选线程列表,如果是多个 使用 &#39;,&#39;  分割</p>
        # @type DB: String
        # @param Type: <p>命令类型 ,如果是多个 使用 &#39;,&#39;  分割</p>
        # @type Type: String
        # @param Time: <p>线程的操作时长最小值，单位秒，用于筛选操作时长大于该值的线程列表。</p>
        # @type Time: Integer
        # @param Limit: <p>返回数量，默认20。</p>
        # @type Limit: Integer

        attr_accessor :InstanceId, :Product, :ID, :Host, :DB, :Type, :Time, :Limit

        def initialize(instanceid=nil, product=nil, id=nil, host=nil, db=nil, type=nil, time=nil, limit=nil)
          @InstanceId = instanceid
          @Product = product
          @ID = id
          @Host = host
          @DB = db
          @Type = type
          @Time = time
          @Limit = limit
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @ID = params['ID']
          @Host = params['Host']
          @DB = params['DB']
          @Type = params['Type']
          @Time = params['Time']
          @Limit = params['Limit']
        end
      end

      # DescribeMongoDBProcessList返回参数结构体
      class DescribeMongoDBProcessListResponse < TencentCloud::Common::AbstractModel
        # @param ProcessList: <p>数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessList: :class:`Tencentcloud::Dbbrain.v20210527.models.MongoDBProcessList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ProcessList, :RequestId

        def initialize(processlist=nil, requestid=nil)
          @ProcessList = processlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ProcessList'].nil?
            @ProcessList = MongoDBProcessList.new
            @ProcessList.deserialize(params['ProcessList'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMySqlProcessList请求参数结构体
      class DescribeMySqlProcessListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。可通过 <a href="https://cloud.tencent.com/document/api/1130/57798">DescribeDiagDBInstances</a> 接口获取。<strong>其中 dcdb(即TDSQL MySQL) 的查询入参InstanceId特殊，需要使用 ClusterId + &amp; + InstanceId 来组合代替， 如：<code>tdsqlshard-s1230&amp;shard-abcd</code></strong></p>
        # @type InstanceId: String
        # @param ID: <p>线程的ID，用于筛选线程列表。</p>
        # @type ID: Integer
        # @param User: <p>线程的操作账号名，用于筛选线程列表。</p>
        # @type User: String
        # @param Host: <p>线程的操作主机地址，用于筛选线程列表。</p>
        # @type Host: String
        # @param DB: <p>线程的操作数据库，用于筛选线程列表。</p>
        # @type DB: String
        # @param State: <p>线程的操作状态。包含以下枚举值：Sending data​-线程正在处理查询结果， ​Sorting result​-线程正在对查询结果进行排序​，Creating tmp table​-线程正在创建临时表，Altering table​-线程正在执行表结构变更，Updating-线程执行更新中。</p>
        # @type State: String
        # @param Command: <p>线程的执行类型。包含以下枚举值：Sleep-线程处于空闲状态，Query-线程正在执行一个查询，Connect-从服务器连接到主服务器，Execute-线程正在执行预处理语句。</p>
        # @type Command: String
        # @param Time: <p>线程的操作时长最小值，单位秒，用于筛选操作时长大于该值的线程列表。</p>
        # @type Time: Integer
        # @param Info: <p>线程的操作语句，用于筛选线程列表。</p>
        # @type Info: String
        # @param Limit: <p>返回数量，默认20。</p>
        # @type Limit: Integer
        # @param Product: <p>服务产品类型，支持值：&quot;mysql&quot; - 云数据库 MySQL；&quot;mariadb&quot;-mariadb;&quot;cynosdb&quot;-TDSQL-C for MySQL ;&quot;dcdb&quot;-TDSQL MySQL 默认为&quot;mysql&quot;。</p>
        # @type Product: String
        # @param StatDimensions: <p>会话统计的维度信息,可以多个维度。</p>
        # @type StatDimensions: Array

        attr_accessor :InstanceId, :ID, :User, :Host, :DB, :State, :Command, :Time, :Info, :Limit, :Product, :StatDimensions

        def initialize(instanceid=nil, id=nil, user=nil, host=nil, db=nil, state=nil, command=nil, time=nil, info=nil, limit=nil, product=nil, statdimensions=nil)
          @InstanceId = instanceid
          @ID = id
          @User = user
          @Host = host
          @DB = db
          @State = state
          @Command = command
          @Time = time
          @Info = info
          @Limit = limit
          @Product = product
          @StatDimensions = statdimensions
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ID = params['ID']
          @User = params['User']
          @Host = params['Host']
          @DB = params['DB']
          @State = params['State']
          @Command = params['Command']
          @Time = params['Time']
          @Info = params['Info']
          @Limit = params['Limit']
          @Product = params['Product']
          unless params['StatDimensions'].nil?
            @StatDimensions = []
            params['StatDimensions'].each do |i|
              statdimension_tmp = StatDimension.new
              statdimension_tmp.deserialize(i)
              @StatDimensions << statdimension_tmp
            end
          end
        end
      end

      # DescribeMySqlProcessList返回参数结构体
      class DescribeMySqlProcessListResponse < TencentCloud::Common::AbstractModel
        # @param ProcessList: <p>实时线程列表。</p>
        # @type ProcessList: Array
        # @param Statistics: <p>sql会话统计信息。如果请求参数中包含StatDimensions，该参数则可能返回，否则不返回。</p>
        # @type Statistics: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ProcessList, :Statistics, :RequestId

        def initialize(processlist=nil, statistics=nil, requestid=nil)
          @ProcessList = processlist
          @Statistics = statistics
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ProcessList'].nil?
            @ProcessList = []
            params['ProcessList'].each do |i|
              mysqlprocess_tmp = MySqlProcess.new
              mysqlprocess_tmp.deserialize(i)
              @ProcessList << mysqlprocess_tmp
            end
          end
          unless params['Statistics'].nil?
            @Statistics = []
            params['Statistics'].each do |i|
              statisticinfo_tmp = StatisticInfo.new
              statisticinfo_tmp.deserialize(i)
              @Statistics << statisticinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeNoPrimaryKeyTables请求参数结构体
      class DescribeNoPrimaryKeyTablesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Date: 查询日期，如2021-05-27，最早为30天前的日期。
        # @type Date: String
        # @param Limit: 查询数目，默认为20，最大为100。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :Date, :Limit, :Offset, :Product

        def initialize(instanceid=nil, date=nil, limit=nil, offset=nil, product=nil)
          @InstanceId = instanceid
          @Date = date
          @Limit = limit
          @Offset = offset
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Date = params['Date']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Product = params['Product']
        end
      end

      # DescribeNoPrimaryKeyTables返回参数结构体
      class DescribeNoPrimaryKeyTablesResponse < TencentCloud::Common::AbstractModel
        # @param NoPrimaryKeyTableCount: 无主键表总数。
        # @type NoPrimaryKeyTableCount: Integer
        # @param NoPrimaryKeyTableCountDiff: 与昨日扫描无主键表的差值，正数为增加，负数为减少，0为无变化。
        # @type NoPrimaryKeyTableCountDiff: Integer
        # @param NoPrimaryKeyTableRecordCount: 记录的无主键表总数（不超过无主键表总数），可用于分页查询。
        # @type NoPrimaryKeyTableRecordCount: Integer
        # @param NoPrimaryKeyTables: 无主键表列表。
        # @type NoPrimaryKeyTables: Array
        # @param Timestamp: 采集时间戳（秒）。
        # @type Timestamp: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NoPrimaryKeyTableCount, :NoPrimaryKeyTableCountDiff, :NoPrimaryKeyTableRecordCount, :NoPrimaryKeyTables, :Timestamp, :RequestId

        def initialize(noprimarykeytablecount=nil, noprimarykeytablecountdiff=nil, noprimarykeytablerecordcount=nil, noprimarykeytables=nil, timestamp=nil, requestid=nil)
          @NoPrimaryKeyTableCount = noprimarykeytablecount
          @NoPrimaryKeyTableCountDiff = noprimarykeytablecountdiff
          @NoPrimaryKeyTableRecordCount = noprimarykeytablerecordcount
          @NoPrimaryKeyTables = noprimarykeytables
          @Timestamp = timestamp
          @RequestId = requestid
        end

        def deserialize(params)
          @NoPrimaryKeyTableCount = params['NoPrimaryKeyTableCount']
          @NoPrimaryKeyTableCountDiff = params['NoPrimaryKeyTableCountDiff']
          @NoPrimaryKeyTableRecordCount = params['NoPrimaryKeyTableRecordCount']
          unless params['NoPrimaryKeyTables'].nil?
            @NoPrimaryKeyTables = []
            params['NoPrimaryKeyTables'].each do |i|
              table_tmp = Table.new
              table_tmp.deserialize(i)
              @NoPrimaryKeyTables << table_tmp
            end
          end
          @Timestamp = params['Timestamp']
          @RequestId = params['RequestId']
        end
      end

      # MongoDB 产品会话查询特有参数。
      class DescribeProcessListMongodbParams < TencentCloud::Common::AbstractModel
        # @param Id: <p>线程的ID，用于筛选线程列表。</p>
        # @type Id: Integer
        # @param Host: <p>线程的操作主机地址，用于筛选线程列表。</p>
        # @type Host: String
        # @param Db: <p>线程的操作数据库，用于筛选线程列表，如果是多个使用 &#39;,&#39; 分割。</p>
        # @type Db: String
        # @param Command: <p>命令过滤条件（本地扩展参数，非 v1 官方入参）。</p>
        # @type Command: String
        # @param Time: <p>线程的操作时长最小值，单位秒，用于筛选操作时长大于该值的线程列表。</p>
        # @type Time: Integer
        # @param Type: <p>命令类型，如果是多个使用 &#39;,&#39; 分割。</p>
        # @type Type: String

        attr_accessor :Id, :Host, :Db, :Command, :Time, :Type

        def initialize(id=nil, host=nil, db=nil, command=nil, time=nil, type=nil)
          @Id = id
          @Host = host
          @Db = db
          @Command = command
          @Time = time
          @Type = type
        end

        def deserialize(params)
          @Id = params['Id']
          @Host = params['Host']
          @Db = params['Db']
          @Command = params['Command']
          @Time = params['Time']
          @Type = params['Type']
        end
      end

      # MySQL 系列产品（mysql/cynosdb/tdstore/dcdb/mariadb）会话查询特有参数。
      class DescribeProcessListMysqlParams < TencentCloud::Common::AbstractModel
        # @param User: <p>用户名过滤条件。</p>
        # @type User: String
        # @param Host: <p>主机地址过滤条件。</p>
        # @type Host: String
        # @param Db: <p>数据库名过滤条件。</p>
        # @type Db: String
        # @param Command: <p>命令过滤条件，支持 &quot;Not Sleep&quot; 表示非睡眠连接。</p>
        # @type Command: String
        # @param Time: <p>执行时间阈值（秒）过滤条件。</p>
        # @type Time: Integer
        # @param Id: <p>会话ID过滤条件。</p>
        # @type Id: Integer
        # @param State: <p>会话状态过滤条件。</p>
        # @type State: String
        # @param Info: <p>SQL信息过滤条件。</p>
        # @type Info: String
        # @param StatDimensions: <p>会话统计维度，目前仅支持 SqlTag。示例：[{&quot;Dimension&quot;:&quot;SqlTag&quot;,&quot;Data&quot;:[&quot;p=position&quot;,&quot;c=idCard&quot;]}]。</p>
        # @type StatDimensions: Array

        attr_accessor :User, :Host, :Db, :Command, :Time, :Id, :State, :Info, :StatDimensions

        def initialize(user=nil, host=nil, db=nil, command=nil, time=nil, id=nil, state=nil, info=nil, statdimensions=nil)
          @User = user
          @Host = host
          @Db = db
          @Command = command
          @Time = time
          @Id = id
          @State = state
          @Info = info
          @StatDimensions = statdimensions
        end

        def deserialize(params)
          @User = params['User']
          @Host = params['Host']
          @Db = params['Db']
          @Command = params['Command']
          @Time = params['Time']
          @Id = params['Id']
          @State = params['State']
          @Info = params['Info']
          unless params['StatDimensions'].nil?
            @StatDimensions = []
            params['StatDimensions'].each do |i|
              statdimension_tmp = StatDimension.new
              statdimension_tmp.deserialize(i)
              @StatDimensions << statdimension_tmp
            end
          end
        end
      end

      # PostgreSQL 产品会话查询特有参数。
      class DescribeProcessListPostgresParams < TencentCloud::Common::AbstractModel
        # @param State: <p>会话状态过滤条件。</p>
        # @type State: String
        # @param Pid: <p>进程ID过滤条件。</p>
        # @type Pid: Integer
        # @param Host: <p>主机地址过滤条件。</p>
        # @type Host: String
        # @param DbName: <p>数据库名过滤条件。</p>
        # @type DbName: String
        # @param UserName: <p>用户名过滤条件。</p>
        # @type UserName: String
        # @param Info: <p>SQL信息过滤条件。</p>
        # @type Info: String
        # @param AppName: <p>应用名过滤条件。</p>
        # @type AppName: String
        # @param StatementStart: <p>语句开始时间过滤条件。</p>
        # @type StatementStart: String

        attr_accessor :State, :Pid, :Host, :DbName, :UserName, :Info, :AppName, :StatementStart

        def initialize(state=nil, pid=nil, host=nil, dbname=nil, username=nil, info=nil, appname=nil, statementstart=nil)
          @State = state
          @Pid = pid
          @Host = host
          @DbName = dbname
          @UserName = username
          @Info = info
          @AppName = appname
          @StatementStart = statementstart
        end

        def deserialize(params)
          @State = params['State']
          @Pid = params['Pid']
          @Host = params['Host']
          @DbName = params['DbName']
          @UserName = params['UserName']
          @Info = params['Info']
          @AppName = params['AppName']
          @StatementStart = params['StatementStart']
        end
      end

      # Redis 产品会话查询特有参数。
      class DescribeProcessListRedisParams < TencentCloud::Common::AbstractModel
        # @param Offset: <p>偏移量，默认为0。</p>
        # @type Offset: Integer

        attr_accessor :Offset

        def initialize(offset=nil)
          @Offset = offset
        end

        def deserialize(params)
          @Offset = params['Offset']
        end
      end

      # SQL Server 产品会话查询特有参数。列名与 PAAS ExecuteDBBrainQuery SqlNo=2 模板 Filter 白名单对齐（id/user/host/db/command/state/time/info）。
      class DescribeProcessListSqlServerParams < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>会话ID过滤条件。</p>
        # @type SessionId: Integer
        # @param HostName: <p>主机名过滤条件，模糊匹配。</p>
        # @type HostName: String
        # @param LoginName: <p>登录名过滤条件。</p>
        # @type LoginName: String
        # @param DbName: <p>数据库名过滤条件。</p>
        # @type DbName: String
        # @param Status: <p>会话状态过滤条件，如 running / sleeping / suspended。</p>
        # @type Status: String
        # @param Command: <p>命令类型过滤条件，支持 &quot;Not Sleep&quot; 表示非睡眠连接。</p>
        # @type Command: String
        # @param SqlText: <p>SQL 文本模糊过滤条件。</p>
        # @type SqlText: String
        # @param Time: <p>执行时长阈值（秒）过滤条件，仅返回执行时长不小于该值的会话。</p>
        # @type Time: Integer

        attr_accessor :SessionId, :HostName, :LoginName, :DbName, :Status, :Command, :SqlText, :Time

        def initialize(sessionid=nil, hostname=nil, loginname=nil, dbname=nil, status=nil, command=nil, sqltext=nil, time=nil)
          @SessionId = sessionid
          @HostName = hostname
          @LoginName = loginname
          @DbName = dbname
          @Status = status
          @Command = command
          @SqlText = sqltext
          @Time = time
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @HostName = params['HostName']
          @LoginName = params['LoginName']
          @DbName = params['DbName']
          @Status = params['Status']
          @Command = params['Command']
          @SqlText = params['SqlText']
          @Time = params['Time']
        end
      end

      # DescribeProcessListV2请求参数结构体
      class DescribeProcessListV2Request < TencentCloud::Common::AbstractModel
        # @param Product: <p>服务产品类型，支持值包括：mysql（云数据库 MySQL）、cynosdb（云原生数据库 CynosDB）、tdstore（TDSQL TDStore）、postgres（云数据库 PostgreSQL）、mongodb（云数据库 MongoDB）、redis（云数据库 Redis）。</p>
        # @type Product: String
        # @param InstanceId: <p>实例ID。</p>
        # @type InstanceId: String
        # @param InstanceNodeId: <p>实例节点ID。</p>
        # @type InstanceNodeId: String
        # @param NodeIds: <p>节点ID列表。</p>
        # @type NodeIds: Array
        # @param Limit: <p>查询数目，默认为20。</p>
        # @type Limit: Integer
        # @param Statistics: <p>是否返回统计信息。</p>
        # @type Statistics: Boolean
        # @param Mysql: <p>MySQL系列产品(mysql, cynosdb, dcdb, mariadb, tdstore, dbbrain-mysql)特有参数。</p>
        # @type Mysql: :class:`Tencentcloud::Dbbrain.v20210527.models.DescribeProcessListMysqlParams`
        # @param Mongodb: <p>MongoDB特有参数。</p>
        # @type Mongodb: :class:`Tencentcloud::Dbbrain.v20210527.models.DescribeProcessListMongodbParams`
        # @param Postgres: <p>PostgreSQL特有参数。</p>
        # @type Postgres: :class:`Tencentcloud::Dbbrain.v20210527.models.DescribeProcessListPostgresParams`
        # @param Redis: <p>Redis特有参数。</p>
        # @type Redis: :class:`Tencentcloud::Dbbrain.v20210527.models.DescribeProcessListRedisParams`
        # @param Sqlserver: <p>SQL Server特有参数。</p>
        # @type Sqlserver: :class:`Tencentcloud::Dbbrain.v20210527.models.DescribeProcessListSqlServerParams`

        attr_accessor :Product, :InstanceId, :InstanceNodeId, :NodeIds, :Limit, :Statistics, :Mysql, :Mongodb, :Postgres, :Redis, :Sqlserver

        def initialize(product=nil, instanceid=nil, instancenodeid=nil, nodeids=nil, limit=nil, statistics=nil, mysql=nil, mongodb=nil, postgres=nil, redis=nil, sqlserver=nil)
          @Product = product
          @InstanceId = instanceid
          @InstanceNodeId = instancenodeid
          @NodeIds = nodeids
          @Limit = limit
          @Statistics = statistics
          @Mysql = mysql
          @Mongodb = mongodb
          @Postgres = postgres
          @Redis = redis
          @Sqlserver = sqlserver
        end

        def deserialize(params)
          @Product = params['Product']
          @InstanceId = params['InstanceId']
          @InstanceNodeId = params['InstanceNodeId']
          @NodeIds = params['NodeIds']
          @Limit = params['Limit']
          @Statistics = params['Statistics']
          unless params['Mysql'].nil?
            @Mysql = DescribeProcessListMysqlParams.new
            @Mysql.deserialize(params['Mysql'])
          end
          unless params['Mongodb'].nil?
            @Mongodb = DescribeProcessListMongodbParams.new
            @Mongodb.deserialize(params['Mongodb'])
          end
          unless params['Postgres'].nil?
            @Postgres = DescribeProcessListPostgresParams.new
            @Postgres.deserialize(params['Postgres'])
          end
          unless params['Redis'].nil?
            @Redis = DescribeProcessListRedisParams.new
            @Redis.deserialize(params['Redis'])
          end
          unless params['Sqlserver'].nil?
            @Sqlserver = DescribeProcessListSqlServerParams.new
            @Sqlserver.deserialize(params['Sqlserver'])
          end
        end
      end

      # DescribeProcessListV2返回参数结构体
      class DescribeProcessListV2Response < TencentCloud::Common::AbstractModel
        # @param MysqlResult: <p>MySQL系列产品（mysql/cynosdb/tdstore/dcdb/mariadb）的会话列表结果。当产品为 mysql/cynosdb/tdstore/dcdb/mariadb 时返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MysqlResult: :class:`Tencentcloud::Dbbrain.v20210527.models.MysqlProcessResult`
        # @param MongodbResult: <p>MongoDB产品的会话列表结果。当产品为 mongodb 时返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MongodbResult: :class:`Tencentcloud::Dbbrain.v20210527.models.MongodbProcessResult`
        # @param PostgresResult: <p>PostgreSQL产品的会话列表结果。当产品为 postgres 时返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PostgresResult: :class:`Tencentcloud::Dbbrain.v20210527.models.PostgresProcessResult`
        # @param RedisResult: <p>Redis产品的会话列表结果。当产品为 redis 时返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RedisResult: :class:`Tencentcloud::Dbbrain.v20210527.models.RedisProcessResult`
        # @param SqlserverResult: <p>SQL Server产品的会话列表结果。当产品为 sqlserver 时返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlserverResult: :class:`Tencentcloud::Dbbrain.v20210527.models.SqlServerProcessResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MysqlResult, :MongodbResult, :PostgresResult, :RedisResult, :SqlserverResult, :RequestId

        def initialize(mysqlresult=nil, mongodbresult=nil, postgresresult=nil, redisresult=nil, sqlserverresult=nil, requestid=nil)
          @MysqlResult = mysqlresult
          @MongodbResult = mongodbresult
          @PostgresResult = postgresresult
          @RedisResult = redisresult
          @SqlserverResult = sqlserverresult
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MysqlResult'].nil?
            @MysqlResult = MysqlProcessResult.new
            @MysqlResult.deserialize(params['MysqlResult'])
          end
          unless params['MongodbResult'].nil?
            @MongodbResult = MongodbProcessResult.new
            @MongodbResult.deserialize(params['MongodbResult'])
          end
          unless params['PostgresResult'].nil?
            @PostgresResult = PostgresProcessResult.new
            @PostgresResult.deserialize(params['PostgresResult'])
          end
          unless params['RedisResult'].nil?
            @RedisResult = RedisProcessResult.new
            @RedisResult.deserialize(params['RedisResult'])
          end
          unless params['SqlserverResult'].nil?
            @SqlserverResult = SqlServerProcessResult.new
            @SqlserverResult.deserialize(params['SqlserverResult'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeProxyProcessStatistics请求参数结构体
      class DescribeProxyProcessStatisticsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param InstanceProxyId: 该实例下需要查询的某一个 ProxyID 。
        # @type InstanceProxyId: String
        # @param Limit: 返回数量。
        # @type Limit: Integer
        # @param Product: 服务产品类型，支持值包括： "redis" - 云数据库 Redis。
        # @type Product: String
        # @param Offset: 偏移量，默认0。
        # @type Offset: Integer
        # @param SortBy: 按照某字段排序。支持值包括："AllConn"，"ActiveConn"，"Ip"。
        # 其中：

        # - AllConn ：表示总连接数（活跃连接 + 非活跃连接）
        # - ActiveConn：表示活跃连接数
        # - Ip：表示 IP 地址
        # @type SortBy: String
        # @param OrderDirection: 排序方向。支持值包括："DESC"，"ASC"。
        # 其中：

        # - DESC：降序
        # - ASC：升序
        # @type OrderDirection: String

        attr_accessor :InstanceId, :InstanceProxyId, :Limit, :Product, :Offset, :SortBy, :OrderDirection

        def initialize(instanceid=nil, instanceproxyid=nil, limit=nil, product=nil, offset=nil, sortby=nil, orderdirection=nil)
          @InstanceId = instanceid
          @InstanceProxyId = instanceproxyid
          @Limit = limit
          @Product = product
          @Offset = offset
          @SortBy = sortby
          @OrderDirection = orderdirection
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceProxyId = params['InstanceProxyId']
          @Limit = params['Limit']
          @Product = params['Product']
          @Offset = params['Offset']
          @SortBy = params['SortBy']
          @OrderDirection = params['OrderDirection']
        end
      end

      # DescribeProxyProcessStatistics返回参数结构体
      class DescribeProxyProcessStatisticsResponse < TencentCloud::Common::AbstractModel
        # @param ProcessStatistics: 实时会话统计详情。
        # @type ProcessStatistics: :class:`Tencentcloud::Dbbrain.v20210527.models.ProcessStatistic`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ProcessStatistics, :RequestId

        def initialize(processstatistics=nil, requestid=nil)
          @ProcessStatistics = processstatistics
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ProcessStatistics'].nil?
            @ProcessStatistics = ProcessStatistic.new
            @ProcessStatistics.deserialize(params['ProcessStatistics'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeProxySessionKillTasks请求参数结构体
      class DescribeProxySessionKillTasksRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID。
        # @type InstanceId: String
        # @param AsyncRequestIds: kill 会话异步任务 ID,  接口 CreateProxySessionKillTask 调用成功后获取。
        # @type AsyncRequestIds: Array
        # @param Product: 服务产品类型，支持值包括： "redis" - 云数据库 Redis。
        # @type Product: String

        attr_accessor :InstanceId, :AsyncRequestIds, :Product

        def initialize(instanceid=nil, asyncrequestids=nil, product=nil)
          @InstanceId = instanceid
          @AsyncRequestIds = asyncrequestids
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @AsyncRequestIds = params['AsyncRequestIds']
          @Product = params['Product']
        end
      end

      # DescribeProxySessionKillTasks返回参数结构体
      class DescribeProxySessionKillTasksResponse < TencentCloud::Common::AbstractModel
        # @param Tasks: kill 任务的详情。
        # @type Tasks: Array
        # @param TotalCount: 任务总数。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Tasks, :TotalCount, :RequestId

        def initialize(tasks=nil, totalcount=nil, requestid=nil)
          @Tasks = tasks
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              taskinfo_tmp = TaskInfo.new
              taskinfo_tmp.deserialize(i)
              @Tasks << taskinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeRedisBigKeyAnalysisTasks请求参数结构体
      class DescribeRedisBigKeyAnalysisTasksRequest < TencentCloud::Common::AbstractModel
        # @param Product: 服务产品类型，支持值包括 "redis" - 云数据库 Redis。
        # @type Product: String
        # @param InstanceId: 实例ID。
        # @type InstanceId: String
        # @param Limit: 查询数目，默认为20，最大值为100。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer

        attr_accessor :Product, :InstanceId, :Limit, :Offset

        def initialize(product=nil, instanceid=nil, limit=nil, offset=nil)
          @Product = product
          @InstanceId = instanceid
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @Product = params['Product']
          @InstanceId = params['InstanceId']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeRedisBigKeyAnalysisTasks返回参数结构体
      class DescribeRedisBigKeyAnalysisTasksResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 任务总数。
        # @type TotalCount: Integer
        # @param Tasks: 任务列表。
        # @type Tasks: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Tasks, :RequestId

        def initialize(totalcount=nil, tasks=nil, requestid=nil)
          @TotalCount = totalcount
          @Tasks = tasks
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              redisbigkeytask_tmp = RedisBigKeyTask.new
              redisbigkeytask_tmp.deserialize(i)
              @Tasks << redisbigkeytask_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRedisCmdPerfTimeSeries请求参数结构体
      class DescribeRedisCmdPerfTimeSeriesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Product: 服务产品类型，仅仅支持值 "redis" - 云数据库 Redis。
        # @type Product: String
        # @param StartTime: 开始时间，如“2025-03-17T00:00:00+00:00”。0天 < 当前服务器时间 - 开始时间 <= 10天。
        # @type StartTime: String
        # @param EndTime: 结束时间，如“2025-03-17T01:00:00+00:00”，0天 < 结束时间 - 开始时间 <= 10天。
        # @type EndTime: String
        # @param CommandList: 需要分析的redis命令
        # @type CommandList: Array
        # @param Metric: 监控指标，包括：qps,latency_p99,latency_avg,latency_max，以逗号分隔
        # 其中：
        # qps          - 每秒查询率
        # latency_p99  - 99分位延迟
        # latency_avg  - 平均延迟
        # latency_max  - 最大延迟
        # @type Metric: String
        # @param Period: Period，监控指标时间粒度，单位秒，若不提供则根据开始时间和结束时间取默认值
        # @type Period: Integer

        attr_accessor :InstanceId, :Product, :StartTime, :EndTime, :CommandList, :Metric, :Period

        def initialize(instanceid=nil, product=nil, starttime=nil, endtime=nil, commandlist=nil, metric=nil, period=nil)
          @InstanceId = instanceid
          @Product = product
          @StartTime = starttime
          @EndTime = endtime
          @CommandList = commandlist
          @Metric = metric
          @Period = period
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @CommandList = params['CommandList']
          @Metric = params['Metric']
          @Period = params['Period']
        end
      end

      # DescribeRedisCmdPerfTimeSeries返回参数结构体
      class DescribeRedisCmdPerfTimeSeriesResponse < TencentCloud::Common::AbstractModel
        # @param CmdPerfList: redis命令延迟趋势
        # @type CmdPerfList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CmdPerfList, :RequestId

        def initialize(cmdperflist=nil, requestid=nil)
          @CmdPerfList = cmdperflist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CmdPerfList'].nil?
            @CmdPerfList = []
            params['CmdPerfList'].each do |i|
              cmdperfinfo_tmp = CmdPerfInfo.new
              cmdperfinfo_tmp.deserialize(i)
              @CmdPerfList << cmdperfinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRedisCommandCostStatistics请求参数结构体
      class DescribeRedisCommandCostStatisticsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param StartTime: 开始时间，如“2025-03-17T00:00:00+00:00”。0天 < 当前服务器时间 - 开始时间 <= 10天。
        # @type StartTime: String
        # @param EndTime: 结束时间，如“2025-03-17T01:00:00+00:00”，0天 < 结束时间 - 开始时间 <= 10天。
        # @type EndTime: String
        # @param Product: 服务产品类型，仅仅支持值 "redis" - 云数据库 Redis。
        # @type Product: String

        attr_accessor :InstanceId, :StartTime, :EndTime, :Product

        def initialize(instanceid=nil, starttime=nil, endtime=nil, product=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Product = params['Product']
        end
      end

      # DescribeRedisCommandCostStatistics返回参数结构体
      class DescribeRedisCommandCostStatisticsResponse < TencentCloud::Common::AbstractModel
        # @param CmdCostGroups: redis延迟分布区间
        # @type CmdCostGroups: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CmdCostGroups, :RequestId

        def initialize(cmdcostgroups=nil, requestid=nil)
          @CmdCostGroups = cmdcostgroups
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CmdCostGroups'].nil?
            @CmdCostGroups = []
            params['CmdCostGroups'].each do |i|
              cmdcostgroup_tmp = CmdCostGroup.new
              cmdcostgroup_tmp.deserialize(i)
              @CmdCostGroups << cmdcostgroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRedisCommandOverview请求参数结构体
      class DescribeRedisCommandOverviewRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param StartTime: 开始时间，如“2025-03-17T00:00:00+00:00”。0天 < 当前服务器时间 - 开始时间 <= 10天。
        # @type StartTime: String
        # @param EndTime: 结束时间，如“2025-03-17T01:00:00+00:00”，0天 < 结束时间 - 开始时间 <= 10天。
        # @type EndTime: String
        # @param Product: 服务产品类型，仅仅支持值 "redis" - 云数据库 Redis。
        # @type Product: String

        attr_accessor :InstanceId, :StartTime, :EndTime, :Product

        def initialize(instanceid=nil, starttime=nil, endtime=nil, product=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Product = params['Product']
        end
      end

      # DescribeRedisCommandOverview返回参数结构体
      class DescribeRedisCommandOverviewResponse < TencentCloud::Common::AbstractModel
        # @param CmdList: redis访问命令统计
        # @type CmdList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CmdList, :RequestId

        def initialize(cmdlist=nil, requestid=nil)
          @CmdList = cmdlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CmdList'].nil?
            @CmdList = []
            params['CmdList'].each do |i|
              rediscmdinfo_tmp = RedisCmdInfo.new
              rediscmdinfo_tmp.deserialize(i)
              @CmdList << rediscmdinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRedisProcessList请求参数结构体
      class DescribeRedisProcessListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值包括 "redis" - 云数据库 Redis。
        # @type Product: String
        # @param Limit: 查询的Proxy节点数量上限，默认值为20，最大值为50。
        # @type Limit: Integer
        # @param Offset: Proxy节点的偏移量，默认值为0。
        # @type Offset: Integer

        attr_accessor :InstanceId, :Product, :Limit, :Offset

        def initialize(instanceid=nil, product=nil, limit=nil, offset=nil)
          @InstanceId = instanceid
          @Product = product
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeRedisProcessList返回参数结构体
      class DescribeRedisProcessListResponse < TencentCloud::Common::AbstractModel
        # @param ProxyCount: 该实例的Proxy节点数量，可用于分页查询。
        # @type ProxyCount: Integer
        # @param Processes: 实时会话详情列表。
        # @type Processes: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ProxyCount, :Processes, :RequestId

        def initialize(proxycount=nil, processes=nil, requestid=nil)
          @ProxyCount = proxycount
          @Processes = processes
          @RequestId = requestid
        end

        def deserialize(params)
          @ProxyCount = params['ProxyCount']
          unless params['Processes'].nil?
            @Processes = []
            params['Processes'].each do |i|
              process_tmp = Process.new
              process_tmp.deserialize(i)
              @Processes << process_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRedisSlowLogTopSqls请求参数结构体
      class DescribeRedisSlowLogTopSqlsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID 。
        # @type InstanceId: String
        # @param StartTime: 开始时间，如“2019-09-10 12:13:14”。
        # @type StartTime: String
        # @param EndTime: 截止时间，如“2019-09-11 10:13:14”，截止时间与开始时间的间隔小于7天。
        # @type EndTime: String
        # @param Product: 服务产品类型，支持值： "redis" - 云数据库 Redis。
        # @type Product: String
        # @param InstanceProxyId: Redis Proxy节点ID。
        # @type InstanceProxyId: String
        # @param SortBy: 排序键，支持ExecTimes,QueryTime,QueryTimeMax,QueryTimeAvg等排序键，默认为QueryTime。
        # @type SortBy: String
        # @param OrderBy: 排序方式，支持ASC（升序）以及DESC（降序），默认为DESC。
        # @type OrderBy: String
        # @param Limit: 返回数量，默认为20，最大值为100。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer

        attr_accessor :InstanceId, :StartTime, :EndTime, :Product, :InstanceProxyId, :SortBy, :OrderBy, :Limit, :Offset

        def initialize(instanceid=nil, starttime=nil, endtime=nil, product=nil, instanceproxyid=nil, sortby=nil, orderby=nil, limit=nil, offset=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Product = product
          @InstanceProxyId = instanceproxyid
          @SortBy = sortby
          @OrderBy = orderby
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Product = params['Product']
          @InstanceProxyId = params['InstanceProxyId']
          @SortBy = params['SortBy']
          @OrderBy = params['OrderBy']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeRedisSlowLogTopSqls返回参数结构体
      class DescribeRedisSlowLogTopSqlsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合条件的记录总数。
        # @type TotalCount: Integer
        # @param Rows: 慢日志 top sql 列表。
        # @type Rows: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Rows, :RequestId

        def initialize(totalcount=nil, rows=nil, requestid=nil)
          @TotalCount = totalcount
          @Rows = rows
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Rows'].nil?
            @Rows = []
            params['Rows'].each do |i|
              slowlogagg_tmp = SlowLogAgg.new
              slowlogagg_tmp.deserialize(i)
              @Rows << slowlogagg_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRedisTopBigKeys请求参数结构体
      class DescribeRedisTopBigKeysRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值包括 "redis" - 云数据库 Redis。
        # @type Product: String
        # @param Date: 查询某个日期最新的任务，如2021-05-27，最早可为前30天的日期。该参数与AsyncRequestId参数不可同时为空。
        # @type Date: String
        # @param SortBy: 排序字段，取值包括Capacity - 内存，ItemCount - 元素数量，默认为Capacity。
        # @type SortBy: String
        # @param KeyType: key类型筛选条件，默认为不进行筛选，取值包括string, list, set, hash, sortedset, stream。
        # @type KeyType: String
        # @param Limit: 查询数目，默认为20，最大值为100。
        # @type Limit: Integer
        # @param AsyncRequestId: 异步任务ID。当为空时，选择最近任务的ID。
        # @type AsyncRequestId: Integer
        # @param ShardIds: 分片节点序号列表。当列表为空时，选择所有分片节点。
        # @type ShardIds: Array
        # @param UnExpireKey: 是否仅查询未设置过期时间的大Key。
        # 当为true时，仅查询未设置过期时间的大Key，默认为false。
        # @type UnExpireKey: Boolean

        attr_accessor :InstanceId, :Product, :Date, :SortBy, :KeyType, :Limit, :AsyncRequestId, :ShardIds, :UnExpireKey

        def initialize(instanceid=nil, product=nil, date=nil, sortby=nil, keytype=nil, limit=nil, asyncrequestid=nil, shardids=nil, unexpirekey=nil)
          @InstanceId = instanceid
          @Product = product
          @Date = date
          @SortBy = sortby
          @KeyType = keytype
          @Limit = limit
          @AsyncRequestId = asyncrequestid
          @ShardIds = shardids
          @UnExpireKey = unexpirekey
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @Date = params['Date']
          @SortBy = params['SortBy']
          @KeyType = params['KeyType']
          @Limit = params['Limit']
          @AsyncRequestId = params['AsyncRequestId']
          @ShardIds = params['ShardIds']
          @UnExpireKey = params['UnExpireKey']
        end
      end

      # DescribeRedisTopBigKeys返回参数结构体
      class DescribeRedisTopBigKeysResponse < TencentCloud::Common::AbstractModel
        # @param TopKeys: top key列表。
        # @type TopKeys: Array
        # @param Timestamp: 采集时间戳（秒）。
        # @type Timestamp: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TopKeys, :Timestamp, :RequestId

        def initialize(topkeys=nil, timestamp=nil, requestid=nil)
          @TopKeys = topkeys
          @Timestamp = timestamp
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TopKeys'].nil?
            @TopKeys = []
            params['TopKeys'].each do |i|
              rediskeyspacedata_tmp = RedisKeySpaceData.new
              rediskeyspacedata_tmp.deserialize(i)
              @TopKeys << rediskeyspacedata_tmp
            end
          end
          @Timestamp = params['Timestamp']
          @RequestId = params['RequestId']
        end
      end

      # DescribeRedisTopCostCommands请求参数结构体
      class DescribeRedisTopCostCommandsRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 开始时间，如“2021-05-27 00:00:00”，支持的最早查询时间为当前时间的前30天。
        # @type StartTime: String
        # @param EndTime: 结束时间，如“2021-05-27 01:00:00”，支持的最早查询时间为当前时间的前30天。
        # @type EndTime: String
        # @param InstanceId: 实例ID列表。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值包括："mysql" - 云数据库 MySQL，"redis" - 云数据库 Redis，"mariadb"-数据库mariadb    默认为"mysql"。
        # @type Product: String
        # @param Limit: 默认前20条
        # @type Limit: Integer

        attr_accessor :StartTime, :EndTime, :InstanceId, :Product, :Limit

        def initialize(starttime=nil, endtime=nil, instanceid=nil, product=nil, limit=nil)
          @StartTime = starttime
          @EndTime = endtime
          @InstanceId = instanceid
          @Product = product
          @Limit = limit
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @Limit = params['Limit']
        end
      end

      # DescribeRedisTopCostCommands返回参数结构体
      class DescribeRedisTopCostCommandsResponse < TencentCloud::Common::AbstractModel
        # @param TopCostCmdList: 命令列表
        # @type TopCostCmdList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TopCostCmdList, :RequestId

        def initialize(topcostcmdlist=nil, requestid=nil)
          @TopCostCmdList = topcostcmdlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TopCostCmdList'].nil?
            @TopCostCmdList = []
            params['TopCostCmdList'].each do |i|
              rediscostcmd_tmp = RedisCostCmd.new
              rediscostcmd_tmp.deserialize(i)
              @TopCostCmdList << rediscostcmd_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRedisTopHotKeys请求参数结构体
      class DescribeRedisTopHotKeysRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param StartTime: 开始时间，如“2024-09-22T00:00:00+00:00”。0天 < 当前服务器时间 - 开始时间 <= 10天。
        # @type StartTime: String
        # @param EndTime: 结束时间，如“2024-09-22T01:00:00+00:00”，0天 < 结束时间 - 开始时间 <= 10天。
        # @type EndTime: String
        # @param Product: 服务产品类型，仅仅支持值 "redis" - 云数据库 Redis。
        # @type Product: String
        # @param InstanceNodeIds: Redis 节点数组。
        # @type InstanceNodeIds: Array
        # @param Limit: top 数目，默认为20，最大值为100。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer

        attr_accessor :InstanceId, :StartTime, :EndTime, :Product, :InstanceNodeIds, :Limit, :Offset

        def initialize(instanceid=nil, starttime=nil, endtime=nil, product=nil, instancenodeids=nil, limit=nil, offset=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Product = product
          @InstanceNodeIds = instancenodeids
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Product = params['Product']
          @InstanceNodeIds = params['InstanceNodeIds']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeRedisTopHotKeys返回参数结构体
      class DescribeRedisTopHotKeysResponse < TencentCloud::Common::AbstractModel
        # @param TopHotKeys: 热Key分析结果
        # @type TopHotKeys: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TopHotKeys, :RequestId

        def initialize(tophotkeys=nil, requestid=nil)
          @TopHotKeys = tophotkeys
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TopHotKeys'].nil?
            @TopHotKeys = []
            params['TopHotKeys'].each do |i|
              tophotkeys_tmp = TopHotKeys.new
              tophotkeys_tmp.deserialize(i)
              @TopHotKeys << tophotkeys_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRedisTopKeyPrefixList请求参数结构体
      class DescribeRedisTopKeyPrefixListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID。
        # @type InstanceId: String
        # @param Date: 查询日期，如2021-05-27，最早可为前30天的日期。
        # @type Date: String
        # @param Product: 服务产品类型，支持值包括 "redis" - 云数据库 Redis。
        # @type Product: String
        # @param Limit: 查询数目，默认为20，最大值为500。
        # @type Limit: Integer
        # @param ShardIds: 分片ID数组。
        # @type ShardIds: Array

        attr_accessor :InstanceId, :Date, :Product, :Limit, :ShardIds

        def initialize(instanceid=nil, date=nil, product=nil, limit=nil, shardids=nil)
          @InstanceId = instanceid
          @Date = date
          @Product = product
          @Limit = limit
          @ShardIds = shardids
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Date = params['Date']
          @Product = params['Product']
          @Limit = params['Limit']
          @ShardIds = params['ShardIds']
        end
      end

      # DescribeRedisTopKeyPrefixList返回参数结构体
      class DescribeRedisTopKeyPrefixListResponse < TencentCloud::Common::AbstractModel
        # @param Items: top key前缀列表。
        # @type Items: Array
        # @param Timestamp: 采集时间戳（秒）。
        # @type Timestamp: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Items, :Timestamp, :RequestId

        def initialize(items=nil, timestamp=nil, requestid=nil)
          @Items = items
          @Timestamp = timestamp
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              redisprekeyspacedata_tmp = RedisPreKeySpaceData.new
              redisprekeyspacedata_tmp.deserialize(i)
              @Items << redisprekeyspacedata_tmp
            end
          end
          @Timestamp = params['Timestamp']
          @RequestId = params['RequestId']
        end
      end

      # DescribeRedisUnExpiredKeyStatistics请求参数结构体
      class DescribeRedisUnExpiredKeyStatisticsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过接口获取。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值包括 "redis" - 云数据库 Redis。
        # @type Product: String
        # @param Date: 查询某个日期最新的任务，如2021-05-27，最早可为前30天的日期。该参数与AsyncRequestId参数不可同时为空。
        # @type Date: String
        # @param AsyncRequestId: 异步任务ID。当为空时，选择最近任务的ID。
        # @type AsyncRequestId: Integer
        # @param ShardIds: 分片节点序号列表。当列表为空时，选择所有分片节点。
        # @type ShardIds: Array

        attr_accessor :InstanceId, :Product, :Date, :AsyncRequestId, :ShardIds

        def initialize(instanceid=nil, product=nil, date=nil, asyncrequestid=nil, shardids=nil)
          @InstanceId = instanceid
          @Product = product
          @Date = date
          @AsyncRequestId = asyncrequestid
          @ShardIds = shardids
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @Date = params['Date']
          @AsyncRequestId = params['AsyncRequestId']
          @ShardIds = params['ShardIds']
        end
      end

      # DescribeRedisUnExpiredKeyStatistics返回参数结构体
      class DescribeRedisUnExpiredKeyStatisticsResponse < TencentCloud::Common::AbstractModel
        # @param SeriesData: 全量Key的聚合分布信息列表。
        # @type SeriesData: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SeriesData, :RequestId

        def initialize(seriesdata=nil, requestid=nil)
          @SeriesData = seriesdata
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SeriesData'].nil?
            @SeriesData = []
            params['SeriesData'].each do |i|
              redisglobalkeyinfo_tmp = RedisGlobalKeyInfo.new
              redisglobalkeyinfo_tmp.deserialize(i)
              @SeriesData << redisglobalkeyinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSecurityAuditLogDownloadUrls请求参数结构体
      class DescribeSecurityAuditLogDownloadUrlsRequest < TencentCloud::Common::AbstractModel
        # @param SecAuditGroupId: 安全审计组Id。
        # @type SecAuditGroupId: String
        # @param AsyncRequestId: 异步任务Id。
        # @type AsyncRequestId: Integer
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL。
        # @type Product: String

        attr_accessor :SecAuditGroupId, :AsyncRequestId, :Product

        def initialize(secauditgroupid=nil, asyncrequestid=nil, product=nil)
          @SecAuditGroupId = secauditgroupid
          @AsyncRequestId = asyncrequestid
          @Product = product
        end

        def deserialize(params)
          @SecAuditGroupId = params['SecAuditGroupId']
          @AsyncRequestId = params['AsyncRequestId']
          @Product = params['Product']
        end
      end

      # DescribeSecurityAuditLogDownloadUrls返回参数结构体
      class DescribeSecurityAuditLogDownloadUrlsResponse < TencentCloud::Common::AbstractModel
        # @param Urls: 导出结果的COS链接列表。当结果集很大时，可能会切分为多个url下载。
        # @type Urls: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Urls, :RequestId

        def initialize(urls=nil, requestid=nil)
          @Urls = urls
          @RequestId = requestid
        end

        def deserialize(params)
          @Urls = params['Urls']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSecurityAuditLogExportTasks请求参数结构体
      class DescribeSecurityAuditLogExportTasksRequest < TencentCloud::Common::AbstractModel
        # @param SecAuditGroupId: 安全审计组Id。
        # @type SecAuditGroupId: String
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL。
        # @type Product: String
        # @param AsyncRequestIds: 日志导出任务Id列表。
        # @type AsyncRequestIds: Array
        # @param Offset: 偏移量，默认0。
        # @type Offset: Integer
        # @param Limit: 返回数量，默认20，最大值为100。
        # @type Limit: Integer

        attr_accessor :SecAuditGroupId, :Product, :AsyncRequestIds, :Offset, :Limit

        def initialize(secauditgroupid=nil, product=nil, asyncrequestids=nil, offset=nil, limit=nil)
          @SecAuditGroupId = secauditgroupid
          @Product = product
          @AsyncRequestIds = asyncrequestids
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @SecAuditGroupId = params['SecAuditGroupId']
          @Product = params['Product']
          @AsyncRequestIds = params['AsyncRequestIds']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeSecurityAuditLogExportTasks返回参数结构体
      class DescribeSecurityAuditLogExportTasksResponse < TencentCloud::Common::AbstractModel
        # @param Tasks: 安全审计日志导出任务列表。
        # @type Tasks: Array
        # @param TotalCount: 安全审计日志导出任务总数。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Tasks, :TotalCount, :RequestId

        def initialize(tasks=nil, totalcount=nil, requestid=nil)
          @Tasks = tasks
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              seclogexporttaskinfo_tmp = SecLogExportTaskInfo.new
              seclogexporttaskinfo_tmp.deserialize(i)
              @Tasks << seclogexporttaskinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSlowLogQueryTimeStats请求参数结构体
      class DescribeSlowLogQueryTimeStatsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。可通过 <a href="https://cloud.tencent.com/document/api/1130/57798">DescribeDiagDBInstances</a> 接口获取。</p>
        # @type InstanceId: String
        # @param StartTime: <p>开始时间，如“2019-09-10 12:13:14”，截止时间与开始时间的间隔小于7天。</p>
        # @type StartTime: String
        # @param EndTime: <p>截止时间，如“2019-09-11 10:13:14”，截止时间与开始时间的间隔小于7天。</p>
        # @type EndTime: String
        # @param Product: <p>&quot;mysql&quot; - 云数据库 MySQL， &quot;cynosdb&quot; - 云数据库 TDSQL-C for MySQL，&quot;redis&quot; - 云数据库 Redis，&quot;mongodb&quot; - 云数据库 MongoDB，&quot;sqlserver&quot; - 云数据库 SQL Server，默认为&quot;mysql&quot;。</p>
        # @type Product: String
        # @param InstanceProxyId: <p>Proxy节点ID。</p>
        # @type InstanceProxyId: String
        # @param InstanceNodeId: <p>实例节点ID。</p>
        # @type InstanceNodeId: String
        # @param Type: <p>查询类型，目前支持值：mongod，mongos。<br>其中：<br>mongod - MongoDB的数据存储节点<br>mongos - MongoDB的路由节点</p>
        # @type Type: String

        attr_accessor :InstanceId, :StartTime, :EndTime, :Product, :InstanceProxyId, :InstanceNodeId, :Type

        def initialize(instanceid=nil, starttime=nil, endtime=nil, product=nil, instanceproxyid=nil, instancenodeid=nil, type=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Product = product
          @InstanceProxyId = instanceproxyid
          @InstanceNodeId = instancenodeid
          @Type = type
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Product = params['Product']
          @InstanceProxyId = params['InstanceProxyId']
          @InstanceNodeId = params['InstanceNodeId']
          @Type = params['Type']
        end
      end

      # DescribeSlowLogQueryTimeStats返回参数结构体
      class DescribeSlowLogQueryTimeStatsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>符合条件的记录总数。</p>
        # @type TotalCount: Integer
        # @param Items: <p>慢日志 top sql 列表。</p>
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Items, :RequestId

        def initialize(totalcount=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              sqlcostdistribution_tmp = SqlCostDistribution.new
              sqlcostdistribution_tmp.deserialize(i)
              @Items << sqlcostdistribution_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSlowLogTimeSeriesStats请求参数结构体
      class DescribeSlowLogTimeSeriesStatsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID 。
        # @type InstanceId: String
        # @param StartTime: 开始时间，如“2019-09-10 12:13:14”。
        # @type StartTime: String
        # @param EndTime: 结束时间，如“2019-09-10 12:13:14”，结束时间与开始时间的间隔最大可为7天。
        # @type EndTime: String
        # @param Product: 服务产品类型，支持值包括： "mysql" - 云数据库 MySQL， "cynosdb" - 云数据库 CynosDB  for MySQL，"redis" - 云数据库 Redis，"mongodb" - 云数据库 MongoDB，默认为"mysql"。
        # @type Product: String
        # @param InstanceProxyId: Proxy节点ID。
        # @type InstanceProxyId: String
        # @param InstanceNodeId: 实列节点ID。
        # @type InstanceNodeId: String
        # @param Type: 查询类型，目前支持值：mongod，mongos。
        # @type Type: String

        attr_accessor :InstanceId, :StartTime, :EndTime, :Product, :InstanceProxyId, :InstanceNodeId, :Type

        def initialize(instanceid=nil, starttime=nil, endtime=nil, product=nil, instanceproxyid=nil, instancenodeid=nil, type=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Product = product
          @InstanceProxyId = instanceproxyid
          @InstanceNodeId = instancenodeid
          @Type = type
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Product = params['Product']
          @InstanceProxyId = params['InstanceProxyId']
          @InstanceNodeId = params['InstanceNodeId']
          @Type = params['Type']
        end
      end

      # DescribeSlowLogTimeSeriesStats返回参数结构体
      class DescribeSlowLogTimeSeriesStatsResponse < TencentCloud::Common::AbstractModel
        # @param Period: 柱间单位时间间隔，单位为秒。
        # @type Period: Integer
        # @param TimeSeries: 单位时间间隔内慢日志数量统计。
        # @type TimeSeries: Array
        # @param SeriesData: 单位时间间隔内的实例 cpu 利用率监控数据。
        # @type SeriesData: :class:`Tencentcloud::Dbbrain.v20210527.models.MonitorMetricSeriesData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Period, :TimeSeries, :SeriesData, :RequestId

        def initialize(period=nil, timeseries=nil, seriesdata=nil, requestid=nil)
          @Period = period
          @TimeSeries = timeseries
          @SeriesData = seriesdata
          @RequestId = requestid
        end

        def deserialize(params)
          @Period = params['Period']
          unless params['TimeSeries'].nil?
            @TimeSeries = []
            params['TimeSeries'].each do |i|
              timeslice_tmp = TimeSlice.new
              timeslice_tmp.deserialize(i)
              @TimeSeries << timeslice_tmp
            end
          end
          unless params['SeriesData'].nil?
            @SeriesData = MonitorMetricSeriesData.new
            @SeriesData.deserialize(params['SeriesData'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSlowLogTopSqls请求参数结构体
      class DescribeSlowLogTopSqlsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。可通过 <a href="https://cloud.tencent.com/document/api/1130/57798">DescribeDiagDBInstances</a> 接口获取。</p>
        # @type InstanceId: String
        # @param StartTime: <p>开始时间，如“2019-09-10 12:13:14”。</p>
        # @type StartTime: String
        # @param EndTime: <p>截止时间，如“2019-09-11 10:13:14”，截止时间与开始时间的间隔小于7天。</p>
        # @type EndTime: String
        # @param SortBy: <p>排序键，目前支持 QueryTime,ExecTimes,RowsSent,LockTime以及RowsExamined 等排序键，默认为QueryTime。<br>其中：<br>QueryTime-查询耗时<br>ExecTimes-执行次数<br>RowsSent-返回行数<br>LockTime-锁等待时间<br>RowsExamined-扫描行数</p>
        # @type SortBy: String
        # @param OrderBy: <p>排序方式，支持ASC（升序）以及DESC（降序），默认为DESC。</p>
        # @type OrderBy: String
        # @param Limit: <p>返回数量，默认为20，最大值为100。</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移量，默认为0。</p>
        # @type Offset: Integer
        # @param SchemaList: <p>数据库名称数组。</p>
        # @type SchemaList: Array
        # @param Product: <p>服务产品类型，支持值包括： &quot;mysql&quot; - 云数据库 MySQL， &quot;cynosdb&quot; - 云数据库 CynosDB  for MySQL， &quot;tdstore&quot; - 云数据库TDSQL Boundless，&quot;sqlserver&quot; - 云数据库 SQL Server，默认为&quot;mysql&quot;。</p>
        # @type Product: String

        attr_accessor :InstanceId, :StartTime, :EndTime, :SortBy, :OrderBy, :Limit, :Offset, :SchemaList, :Product

        def initialize(instanceid=nil, starttime=nil, endtime=nil, sortby=nil, orderby=nil, limit=nil, offset=nil, schemalist=nil, product=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @SortBy = sortby
          @OrderBy = orderby
          @Limit = limit
          @Offset = offset
          @SchemaList = schemalist
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @SortBy = params['SortBy']
          @OrderBy = params['OrderBy']
          @Limit = params['Limit']
          @Offset = params['Offset']
          unless params['SchemaList'].nil?
            @SchemaList = []
            params['SchemaList'].each do |i|
              schemaitem_tmp = SchemaItem.new
              schemaitem_tmp.deserialize(i)
              @SchemaList << schemaitem_tmp
            end
          end
          @Product = params['Product']
        end
      end

      # DescribeSlowLogTopSqls返回参数结构体
      class DescribeSlowLogTopSqlsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>符合条件的记录总数。</p>
        # @type TotalCount: Integer
        # @param Rows: <p>慢日志 top sql 列表</p>
        # @type Rows: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Rows, :RequestId

        def initialize(totalcount=nil, rows=nil, requestid=nil)
          @TotalCount = totalcount
          @Rows = rows
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Rows'].nil?
            @Rows = []
            params['Rows'].each do |i|
              slowlogtopsqlitem_tmp = SlowLogTopSqlItem.new
              slowlogtopsqlitem_tmp.deserialize(i)
              @Rows << slowlogtopsqlitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSlowLogUserHostStats请求参数结构体
      class DescribeSlowLogUserHostStatsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。可通过 <a href="https://cloud.tencent.com/document/api/1130/57798">DescribeDiagDBInstances</a> 接口获取。</p>
        # @type InstanceId: String
        # @param StartTime: <p>查询范围的开始时间，格式: &quot;yyyy-MM-dd&#39;T&#39;HH:mm:ssXXX&quot;。</p>
        # @type StartTime: String
        # @param EndTime: <p>查询范围的结束时间，格式: &quot;yyyy-MM-dd&#39;T&#39;HH:mm:ssXXX&quot;。</p>
        # @type EndTime: String
        # @param Product: <p>服务产品类型，支持值：&quot;mysql&quot; - 云数据库 MySQL；&quot;cynosdb&quot; - 云数据库 TDSQL-C for MySQL，&quot;sqlserver&quot; - 云数据库 SQL Server，默认为&quot;mysql&quot;。</p>
        # @type Product: String
        # @param Md5: <p>SQL模板的MD5值</p>
        # @type Md5: String
        # @param InstanceProxyId: <p>仅Redis产品使用；实例Proxy ID。</p>
        # @type InstanceProxyId: String
        # @param Cmd: <p>仅Redis产品使用；命令。</p>
        # @type Cmd: String

        attr_accessor :InstanceId, :StartTime, :EndTime, :Product, :Md5, :InstanceProxyId, :Cmd

        def initialize(instanceid=nil, starttime=nil, endtime=nil, product=nil, md5=nil, instanceproxyid=nil, cmd=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Product = product
          @Md5 = md5
          @InstanceProxyId = instanceproxyid
          @Cmd = cmd
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Product = params['Product']
          @Md5 = params['Md5']
          @InstanceProxyId = params['InstanceProxyId']
          @Cmd = params['Cmd']
        end
      end

      # DescribeSlowLogUserHostStats返回参数结构体
      class DescribeSlowLogUserHostStatsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>来源地址数目。</p>
        # @type TotalCount: Integer
        # @param Items: <p>各来源地址的慢日志占比详情列表。</p>
        # @type Items: Array
        # @param UserNameItems: <p>各来源用户名的慢日志占比详情列表。</p>
        # @type UserNameItems: Array
        # @param UserTotalCount: <p>来源用户数目。</p>
        # @type UserTotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Items, :UserNameItems, :UserTotalCount, :RequestId

        def initialize(totalcount=nil, items=nil, usernameitems=nil, usertotalcount=nil, requestid=nil)
          @TotalCount = totalcount
          @Items = items
          @UserNameItems = usernameitems
          @UserTotalCount = usertotalcount
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              slowloghost_tmp = SlowLogHost.new
              slowloghost_tmp.deserialize(i)
              @Items << slowloghost_tmp
            end
          end
          unless params['UserNameItems'].nil?
            @UserNameItems = []
            params['UserNameItems'].each do |i|
              slowloguser_tmp = SlowLogUser.new
              slowloguser_tmp.deserialize(i)
              @UserNameItems << slowloguser_tmp
            end
          end
          @UserTotalCount = params['UserTotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSlowLogs请求参数结构体
      class DescribeSlowLogsRequest < TencentCloud::Common::AbstractModel
        # @param Product: <p>服务产品类型，支持值包括： &quot;mysql&quot; - 云数据库 MySQL， &quot;cynosdb&quot; - 云数据库 CynosDB for MySQL，&quot;tdstore&quot; - 云数据库TDSQL Boundless，&quot;sqlserver&quot; - 云数据库 SQL Server， 默认为&quot;mysql&quot;。</p>
        # @type Product: String
        # @param InstanceId: <p>实例 ID。可通过 <a href="https://cloud.tencent.com/document/api/1130/57798">DescribeDiagDBInstances</a> 接口获取。</p>
        # @type InstanceId: String
        # @param Md5: <p>sql 模板的 md5 值，可通过 <a href="https://cloud.tencent.com/document/product/1130/57784">DescribeSlowLogTopSqls</a> 接口获取。</p>
        # @type Md5: String
        # @param StartTime: <p>开始时间，如“2019-09-10 12:13:14”。</p>
        # @type StartTime: String
        # @param EndTime: <p>截止时间，如“2019-09-11 10:13:14”，截止时间与开始时间的间隔小于7天。</p>
        # @type EndTime: String
        # @param Offset: <p>偏移量，默认为0。</p>
        # @type Offset: Integer
        # @param Limit: <p>查询数目，默认为20，最大为100。</p>
        # @type Limit: Integer
        # @param DB: <p>数据库列表</p>
        # @type DB: Array
        # @param Key: <p>关键字</p>
        # @type Key: Array
        # @param User: <p>用户</p>
        # @type User: Array
        # @param Ip: <p>IP 来源</p>
        # @type Ip: Array
        # @param Time: <p>耗时区间,耗时区间的左右边界分别对应数组的第0个元素和第一个元素</p>
        # @type Time: Array

        attr_accessor :Product, :InstanceId, :Md5, :StartTime, :EndTime, :Offset, :Limit, :DB, :Key, :User, :Ip, :Time

        def initialize(product=nil, instanceid=nil, md5=nil, starttime=nil, endtime=nil, offset=nil, limit=nil, db=nil, key=nil, user=nil, ip=nil, time=nil)
          @Product = product
          @InstanceId = instanceid
          @Md5 = md5
          @StartTime = starttime
          @EndTime = endtime
          @Offset = offset
          @Limit = limit
          @DB = db
          @Key = key
          @User = user
          @Ip = ip
          @Time = time
        end

        def deserialize(params)
          @Product = params['Product']
          @InstanceId = params['InstanceId']
          @Md5 = params['Md5']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @DB = params['DB']
          @Key = params['Key']
          @User = params['User']
          @Ip = params['Ip']
          @Time = params['Time']
        end
      end

      # DescribeSlowLogs返回参数结构体
      class DescribeSlowLogsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>符合条件的记录总数。</p>
        # @type TotalCount: Integer
        # @param Rows: <p>慢日志明细</p>
        # @type Rows: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Rows, :RequestId

        def initialize(totalcount=nil, rows=nil, requestid=nil)
          @TotalCount = totalcount
          @Rows = rows
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Rows'].nil?
            @Rows = []
            params['Rows'].each do |i|
              slowloginfoitem_tmp = SlowLogInfoItem.new
              slowloginfoitem_tmp.deserialize(i)
              @Rows << slowloginfoitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSqlExplainV2请求参数结构体
      class DescribeSqlExplainV2Request < TencentCloud::Common::AbstractModel
        # @param Product: <p>服务产品类型。取值：mysql（云数据库 MySQL）、cynosdb（TDSQL-C MySQL 版）、dcdb（TDSQL MySQL 版）、mariadb（TDSQL MariaDB 版）、tdstore、 sqlserver。</p>
        # @type Product: String
        # @param SqlText: <p>待分析的 SQL 语句。仅支持单条 SELECT 语句；若以 EXPLAIN 开头会自动剥离 EXPLAIN 前缀后分析。最大 4096 字符。</p>
        # @type SqlText: String
        # @param InstanceId: <p>实例 ID。MySQL: cdb-xxxxxxx，TDSQL-C: cynosdbmysql-ins-xxxxxxx，MariaDB: tdsql-xxxxx，TDSQL-MySQL： '集群id&amp;分片id',如果TDSQL-MySQL数据库类型同时传入了集群id则instanceId字段只需要传入分片id。最大 64 字符。与 ClusterId 至少需传入其一。</p>
        # @type InstanceId: String
        # @param Schema: <p>数据库名。可选，但建议填写；为空时按当前 SQL 上下文执行,会使用默认数据库兜底执行，如果SqlText采用的全限定名的库表字段，则当前schema可以不填写。最大 64 字符。</p>
        # @type Schema: String
        # @param ClusterId: <p>集群 ID。仅 TDSQL-MySQL时使用，与 InstanceId 至少需传入其一。最大 64 字符。</p>
        # @type ClusterId: String
        # @param Visual: <p>是否输出可视化执行树</p><p>默认值：false</p>
        # @type Visual: Boolean

        attr_accessor :Product, :SqlText, :InstanceId, :Schema, :ClusterId, :Visual

        def initialize(product=nil, sqltext=nil, instanceid=nil, schema=nil, clusterid=nil, visual=nil)
          @Product = product
          @SqlText = sqltext
          @InstanceId = instanceid
          @Schema = schema
          @ClusterId = clusterid
          @Visual = visual
        end

        def deserialize(params)
          @Product = params['Product']
          @SqlText = params['SqlText']
          @InstanceId = params['InstanceId']
          @Schema = params['Schema']
          @ClusterId = params['ClusterId']
          @Visual = params['Visual']
        end
      end

      # DescribeSqlExplainV2返回参数结构体
      class DescribeSqlExplainV2Response < TencentCloud::Common::AbstractModel
        # @param Schema: <p>数据库名，回显请求中的 Schema。</p>
        # @type Schema: String
        # @param SqlText: <p>SQL 文本，回显请求中的 SqlText。</p>
        # @type SqlText: String
        # @param Tables: <p>SQL 涉及的表名列表。</p>
        # @type Tables: Array
        # @param Explain: <p>执行计划详细信息。由数据库 EXPLAIN 输出透传，内容为 JSON 字符串，包含 Meta（列定义）与 Data（执行计划行）两部分；Format=JSON 时为 EXPLAIN FORMAT=JSON 的原始结果。</p>
        # @type Explain: :class:`Tencentcloud::Dbbrain.v20210527.models.SqlExplainResultV2`
        # @param FieldDesc: <p>执行计划字段说明列表。仅当请求 Visual=true 或走 SqlTemplateKey 路径时返回，用于前端展示字段中文释义。</p>
        # @type FieldDesc: Array
        # @param VisualExplain: <p>可视化执行计划树，当Visual=true时返回</p>
        # @type VisualExplain: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Schema, :SqlText, :Tables, :Explain, :FieldDesc, :VisualExplain, :RequestId

        def initialize(schema=nil, sqltext=nil, tables=nil, explain=nil, fielddesc=nil, visualexplain=nil, requestid=nil)
          @Schema = schema
          @SqlText = sqltext
          @Tables = tables
          @Explain = explain
          @FieldDesc = fielddesc
          @VisualExplain = visualexplain
          @RequestId = requestid
        end

        def deserialize(params)
          @Schema = params['Schema']
          @SqlText = params['SqlText']
          unless params['Tables'].nil?
            @Tables = []
            params['Tables'].each do |i|
              sqlexplaintablerefv2_tmp = SqlExplainTableRefV2.new
              sqlexplaintablerefv2_tmp.deserialize(i)
              @Tables << sqlexplaintablerefv2_tmp
            end
          end
          unless params['Explain'].nil?
            @Explain = SqlExplainResultV2.new
            @Explain.deserialize(params['Explain'])
          end
          unless params['FieldDesc'].nil?
            @FieldDesc = []
            params['FieldDesc'].each do |i|
              sqlexplainfielddescv2_tmp = SqlExplainFieldDescV2.new
              sqlexplainfielddescv2_tmp.deserialize(i)
              @FieldDesc << sqlexplainfielddescv2_tmp
            end
          end
          @VisualExplain = params['VisualExplain']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSqlFilters请求参数结构体
      class DescribeSqlFiltersRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param FilterIds: 任务ID列表，用于筛选任务列表。
        # @type FilterIds: Array
        # @param Statuses: 任务状态列表，用于筛选任务列表，取值包括RUNNING - 运行中, FINISHED - 已完成, TERMINATED - 已终止。
        # @type Statuses: Array
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer
        # @param Limit: 返回数量，默认为20，最大值为100。
        # @type Limit: Integer
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL；"cynosdb" - 云数据库 TDSQL-C for MySQL，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :FilterIds, :Statuses, :Offset, :Limit, :Product

        def initialize(instanceid=nil, filterids=nil, statuses=nil, offset=nil, limit=nil, product=nil)
          @InstanceId = instanceid
          @FilterIds = filterids
          @Statuses = statuses
          @Offset = offset
          @Limit = limit
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @FilterIds = params['FilterIds']
          @Statuses = params['Statuses']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Product = params['Product']
        end
      end

      # DescribeSqlFilters返回参数结构体
      class DescribeSqlFiltersResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 限流任务总数目。
        # @type TotalCount: Integer
        # @param Items: 限流任务列表。
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Items, :RequestId

        def initialize(totalcount=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              sqlfilter_tmp = SQLFilter.new
              sqlfilter_tmp.deserialize(i)
              @Items << sqlfilter_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSqlTemplate请求参数结构体
      class DescribeSqlTemplateRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Schema: 数据库名。
        # @type Schema: String
        # @param SqlText: SQL语句。
        # @type SqlText: String
        # @param Product: 服务产品类型，支持值包括： "mysql" - 云数据库 MySQL， "cynosdb" - 云数据库 CynosDB  for MySQL，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :Schema, :SqlText, :Product

        def initialize(instanceid=nil, schema=nil, sqltext=nil, product=nil)
          @InstanceId = instanceid
          @Schema = schema
          @SqlText = sqltext
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Schema = params['Schema']
          @SqlText = params['SqlText']
          @Product = params['Product']
        end
      end

      # DescribeSqlTemplate返回参数结构体
      class DescribeSqlTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Schema: 数据库名。
        # @type Schema: String
        # @param SqlText: SQL语句。
        # @type SqlText: String
        # @param SqlType: SQL类型。
        # @type SqlType: String
        # @param SqlTemplate: SQL模板内容。
        # @type SqlTemplate: String
        # @param SqlId: SQL模板ID。
        # @type SqlId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Schema, :SqlText, :SqlType, :SqlTemplate, :SqlId, :RequestId

        def initialize(schema=nil, sqltext=nil, sqltype=nil, sqltemplate=nil, sqlid=nil, requestid=nil)
          @Schema = schema
          @SqlText = sqltext
          @SqlType = sqltype
          @SqlTemplate = sqltemplate
          @SqlId = sqlid
          @RequestId = requestid
        end

        def deserialize(params)
          @Schema = params['Schema']
          @SqlText = params['SqlText']
          @SqlType = params['SqlType']
          @SqlTemplate = params['SqlTemplate']
          @SqlId = params['SqlId']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTableSpaceDataRefreshTasksV2请求参数结构体
      class DescribeTableSpaceDataRefreshTasksV2Request < TencentCloud::Common::AbstractModel
        # @param Product: <p>服务产品类型，mysql, cynosdb, dcdb, mariadb, postgres, mongodb, tdstore, sqlserver</p>
        # @type Product: String
        # @param ClusterId: <p>集群 ID（dcdb 产品场景使用，与 InstanceId 二选一）。</p>
        # @type ClusterId: String
        # @param InstanceId: <p>实例 ID，可选；为空时按用户维度查询。</p>
        # @type InstanceId: String
        # @param AsyncRequestIds: <p>AsyncRequestIds（字段详细说明待补充）</p>
        # @type AsyncRequestIds: Array
        # @param TaskStatuses: <p>TaskStatuses（字段详细说明待补充）</p>
        # @type TaskStatuses: Array
        # @param StartTime: <p>任务创建时间起始（含），格式 yyyy-MM-dd HH:mm:ss。</p>
        # @type StartTime: String
        # @param EndTime: <p>任务创建时间结束（含），格式 yyyy-MM-dd HH:mm:ss。</p>
        # @type EndTime: String
        # @param OrderBy: <p>默认 CreateTime。</p>
        # @type OrderBy: String
        # @param OrderDirection: <p>默认 DESC。</p>
        # @type OrderDirection: String
        # @param Offset: <p>查询开始位置（偏移量），默认 0。</p>
        # @type Offset: Integer
        # @param Limit: <p>列表查询数量，默认 10。</p>
        # @type Limit: Integer

        attr_accessor :Product, :ClusterId, :InstanceId, :AsyncRequestIds, :TaskStatuses, :StartTime, :EndTime, :OrderBy, :OrderDirection, :Offset, :Limit

        def initialize(product=nil, clusterid=nil, instanceid=nil, asyncrequestids=nil, taskstatuses=nil, starttime=nil, endtime=nil, orderby=nil, orderdirection=nil, offset=nil, limit=nil)
          @Product = product
          @ClusterId = clusterid
          @InstanceId = instanceid
          @AsyncRequestIds = asyncrequestids
          @TaskStatuses = taskstatuses
          @StartTime = starttime
          @EndTime = endtime
          @OrderBy = orderby
          @OrderDirection = orderdirection
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @Product = params['Product']
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
          @AsyncRequestIds = params['AsyncRequestIds']
          @TaskStatuses = params['TaskStatuses']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @OrderBy = params['OrderBy']
          @OrderDirection = params['OrderDirection']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeTableSpaceDataRefreshTasksV2返回参数结构体
      class DescribeTableSpaceDataRefreshTasksV2Response < TencentCloud::Common::AbstractModel
        # @param Tasks: <p>任务列表。</p>
        # @type Tasks: Array
        # @param TotalCount: <p>查询结果总数量。</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Tasks, :TotalCount, :RequestId

        def initialize(tasks=nil, totalcount=nil, requestid=nil)
          @Tasks = tasks
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              tablespacedatarefreshtaskstaskinfo_tmp = TableSpaceDataRefreshTasksTaskInfo.new
              tablespacedatarefreshtaskstaskinfo_tmp.deserialize(i)
              @Tasks << tablespacedatarefreshtaskstaskinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTableSpaceDataV2请求参数结构体
      class DescribeTableSpaceDataV2Request < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID。</p>
        # @type InstanceId: String
        # @param Product: <p>服务产品类型（用于云 API 平台路由到对应产品后端）。取值：mysql / cynosdb / mariadb / postgres / mongodb / sqlserver 等。</p>
        # @type Product: String
        # @param TableSchema: <p>数据库名（PG 系产品的 schema 名；MongoDB 为 database 名；MySQL / CynosDB / SqlServer 为库名）。PostgreSQL / MySQL / CynosDB / SqlServer 必传；MongoDB 可不传（底层使用 optString(&quot;&quot;), 不传时按空库名查询）。</p>
        # @type TableSchema: String
        # @param TableName: <p>表名（MongoDB 场景下为 collection 名，如 oplog.rs）。PostgreSQL / MySQL / CynosDB / SqlServer 必传；MongoDB 可不传（底层对该字段为空时直接返回空列表而非报错）。</p>
        # @type TableName: String
        # @param TableCatalog: <p>表所在的 Catalog（数据库目录）名。PostgreSQL / TBase 等 PG 系产品必传（例如 postgres），用于唯一定位 (catalog, schema, name) 三元组；MySQL / CynosDB / MongoDB / SqlServer 等非 PG 系产品可不传。</p>
        # @type TableCatalog: String
        # @param Date: <p>查询日期，格式：yyyy-MM-dd。MySQL / CynosDB / PostgreSQL / SqlServer 可选（默认当天）；MongoDB 本接口不读取该字段（底层通过 dbbrain.collInfo 直接查询实时集合空间，不区分日期）。</p>
        # @type Date: String
        # @param SortBy: <p>排序字段。本接口（单表/单集合明细查询）均为可选：MySQL / CynosDB 可选，默认按 total_length 排序；PostgreSQL 可选，默认按 relation_size 排序；SqlServer 本接口不消费该字段的值；MongoDB 本接口完全不读取该字段。如需在 Top 表/库场景使用排序，请改用 DescribeTopSpaceTablesV2 / DescribeTopSpaceSchemasV2 接口。</p>
        # @type SortBy: String
        # @param Limit: <p>返回条数上限，默认 20，最大 100。MySQL / CynosDB / PostgreSQL 本接口会读取该参数控制明细条数；MongoDB 本接口不读取该字段（底层按入参 TableName 精确匹配返回集合明细，不受 Limit 控制）；SqlServer 本接口会校验但不消费其值。</p>
        # @type Limit: Integer
        # @param Regex: <p>MongoDB 专用——表名/集合名是否按正则模糊匹配。默认 true。其他产品忽略该字段。</p>
        # @type Regex: Boolean

        attr_accessor :InstanceId, :Product, :TableSchema, :TableName, :TableCatalog, :Date, :SortBy, :Limit, :Regex

        def initialize(instanceid=nil, product=nil, tableschema=nil, tablename=nil, tablecatalog=nil, date=nil, sortby=nil, limit=nil, regex=nil)
          @InstanceId = instanceid
          @Product = product
          @TableSchema = tableschema
          @TableName = tablename
          @TableCatalog = tablecatalog
          @Date = date
          @SortBy = sortby
          @Limit = limit
          @Regex = regex
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @TableSchema = params['TableSchema']
          @TableName = params['TableName']
          @TableCatalog = params['TableCatalog']
          @Date = params['Date']
          @SortBy = params['SortBy']
          @Limit = params['Limit']
          @Regex = params['Regex']
        end
      end

      # DescribeTableSpaceDataV2返回参数结构体
      class DescribeTableSpaceDataV2Response < TencentCloud::Common::AbstractModel
        # @param MysqlTableSpaceData: <p>MySQL 系列产品表空间数据。当产品为 mysql/cynosdb/tdsql/dcdb/mariadb 时返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MysqlTableSpaceData: :class:`Tencentcloud::Dbbrain.v20210527.models.MysqlSpaceObjectItem`
        # @param PostgresTableSpaceData: <p>PostgreSQL 产品表空间数据。当产品为 postgres 时返回。字段语义与 MySQL 不同：使用 RelationSize / TableSize / IndexSize / TotalRelationSize / TableBloat 等 PG 特有指标。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PostgresTableSpaceData: :class:`Tencentcloud::Dbbrain.v20210527.models.PostgresSpaceObjectItem`
        # @param MongodbTableSpaceData: <p>MongoDB 产品表空间数据。当产品为 mongodb 时返回。包含集合级明细数组 SpaceSchemas 以及外层采集时间戳 Timestamp（秒级）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MongodbTableSpaceData: :class:`Tencentcloud::Dbbrain.v20210527.models.MongodbSpaceObjectItem`
        # @param SqlServerTableSpaceData: <p>SQL Server 产品表空间数据。当产品为 sqlserver 时返回。字段结构与 MysqlSpaceObjectItem 同构，无 FragRatio / PhysicalFileSize。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlServerTableSpaceData: :class:`Tencentcloud::Dbbrain.v20210527.models.SqlServerSpaceObjectItem`
        # @param Timestamp: <p>数据采集时间戳（秒）。可能为空（部分产品分支/异常场景下不保证返回），调用方请做空值兼容。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Timestamp: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MysqlTableSpaceData, :PostgresTableSpaceData, :MongodbTableSpaceData, :SqlServerTableSpaceData, :Timestamp, :RequestId

        def initialize(mysqltablespacedata=nil, postgrestablespacedata=nil, mongodbtablespacedata=nil, sqlservertablespacedata=nil, timestamp=nil, requestid=nil)
          @MysqlTableSpaceData = mysqltablespacedata
          @PostgresTableSpaceData = postgrestablespacedata
          @MongodbTableSpaceData = mongodbtablespacedata
          @SqlServerTableSpaceData = sqlservertablespacedata
          @Timestamp = timestamp
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MysqlTableSpaceData'].nil?
            @MysqlTableSpaceData = MysqlSpaceObjectItem.new
            @MysqlTableSpaceData.deserialize(params['MysqlTableSpaceData'])
          end
          unless params['PostgresTableSpaceData'].nil?
            @PostgresTableSpaceData = PostgresSpaceObjectItem.new
            @PostgresTableSpaceData.deserialize(params['PostgresTableSpaceData'])
          end
          unless params['MongodbTableSpaceData'].nil?
            @MongodbTableSpaceData = MongodbSpaceObjectItem.new
            @MongodbTableSpaceData.deserialize(params['MongodbTableSpaceData'])
          end
          unless params['SqlServerTableSpaceData'].nil?
            @SqlServerTableSpaceData = SqlServerSpaceObjectItem.new
            @SqlServerTableSpaceData.deserialize(params['SqlServerTableSpaceData'])
          end
          @Timestamp = params['Timestamp']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTopSpaceSchemaTimeSeries请求参数结构体
      class DescribeTopSpaceSchemaTimeSeriesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID。
        # @type InstanceId: String
        # @param Limit: 返回的Top库数量，最大值为100，默认为20。
        # @type Limit: Integer
        # @param SortBy: 筛选Top库所用的排序字段，可选字段包含DataLength、IndexLength、TotalLength、DataFree、FragRatio、TableRows、PhysicalFileSize（仅云数据库 MySQL实例支持），云数据库 MySQL实例默认为 PhysicalFileSize，其他产品实例默认为TotalLength。
        # @type SortBy: String
        # @param StartDate: 开始日期，如“2021-01-01”，最早为当日的前第29天，默认为截止日期的前第6天。
        # @type StartDate: String
        # @param EndDate: 截止日期，如“2021-01-01”，最早为当日的前第29天，默认为当日。
        # @type EndDate: String
        # @param Product: 服务产品类型，支持值包括： "mysql" - 云数据库 MySQL， "cynosdb" - 云数据库 CynosDB  for MySQL，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :Limit, :SortBy, :StartDate, :EndDate, :Product

        def initialize(instanceid=nil, limit=nil, sortby=nil, startdate=nil, enddate=nil, product=nil)
          @InstanceId = instanceid
          @Limit = limit
          @SortBy = sortby
          @StartDate = startdate
          @EndDate = enddate
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Limit = params['Limit']
          @SortBy = params['SortBy']
          @StartDate = params['StartDate']
          @EndDate = params['EndDate']
          @Product = params['Product']
        end
      end

      # DescribeTopSpaceSchemaTimeSeries返回参数结构体
      class DescribeTopSpaceSchemaTimeSeriesResponse < TencentCloud::Common::AbstractModel
        # @param TopSpaceSchemaTimeSeries: 返回的Top库空间统计信息的时序数据列表。
        # @type TopSpaceSchemaTimeSeries: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TopSpaceSchemaTimeSeries, :RequestId

        def initialize(topspaceschematimeseries=nil, requestid=nil)
          @TopSpaceSchemaTimeSeries = topspaceschematimeseries
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TopSpaceSchemaTimeSeries'].nil?
            @TopSpaceSchemaTimeSeries = []
            params['TopSpaceSchemaTimeSeries'].each do |i|
              schemaspacetimeseries_tmp = SchemaSpaceTimeSeries.new
              schemaspacetimeseries_tmp.deserialize(i)
              @TopSpaceSchemaTimeSeries << schemaspacetimeseries_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTopSpaceSchemas请求参数结构体
      class DescribeTopSpaceSchemasRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Limit: 返回的Top库数量，最大值为100，默认为20。
        # @type Limit: Integer
        # @param SortBy: 筛选Top库所用的排序字段，可选字段包含DataLength、IndexLength、TotalLength、DataFree、FragRatio、TableRows、PhysicalFileSize（仅云数据库 MySQL实例支持），云数据库 MySQL实例默认为 PhysicalFileSize，其他产品实例默认为TotalLength。
        # 其中：
        # DataLength       - 数据长度
        # IndexLength      - 索引长度
        # TotalLength      - 总长度
        # DataFree         - 空闲空间
        # FragRatio        - 碎片率
        # TableRows        - 表行数
        # PhysicalFileSize - 物理文件大小
        # @type SortBy: String
        # @param Product: 服务产品类型，支持值包括： "mysql" - 云数据库 MySQL， "cynosdb" - 云数据库 CynosDB  for MySQL，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :Limit, :SortBy, :Product

        def initialize(instanceid=nil, limit=nil, sortby=nil, product=nil)
          @InstanceId = instanceid
          @Limit = limit
          @SortBy = sortby
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Limit = params['Limit']
          @SortBy = params['SortBy']
          @Product = params['Product']
        end
      end

      # DescribeTopSpaceSchemas返回参数结构体
      class DescribeTopSpaceSchemasResponse < TencentCloud::Common::AbstractModel
        # @param TopSpaceSchemas: 返回的Top库空间统计信息列表。
        # @type TopSpaceSchemas: Array
        # @param Timestamp: 采集库空间数据的时间戳（秒）。
        # @type Timestamp: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TopSpaceSchemas, :Timestamp, :RequestId

        def initialize(topspaceschemas=nil, timestamp=nil, requestid=nil)
          @TopSpaceSchemas = topspaceschemas
          @Timestamp = timestamp
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TopSpaceSchemas'].nil?
            @TopSpaceSchemas = []
            params['TopSpaceSchemas'].each do |i|
              schemaspacedata_tmp = SchemaSpaceData.new
              schemaspacedata_tmp.deserialize(i)
              @TopSpaceSchemas << schemaspacedata_tmp
            end
          end
          @Timestamp = params['Timestamp']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTopSpaceSchemasV2请求参数结构体
      class DescribeTopSpaceSchemasV2Request < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID。</p>
        # @type InstanceId: String
        # @param Product: <p>服务产品类型，支持值包括：mysql（云数据库 MySQL）、cynosdb（TDSQL-C MySQL 版）、mongodb（云数据库 MongoDB）、postgres（云数据库 PostgreSQL）、dcdb（TDSQL MySQL 版）、tdsql（TDSQL）、mariadb（云数据库 MariaDB）。</p>
        # @type Product: String
        # @param Date: <p>查询日期，格式：yyyy-MM-dd。默认当天。</p>
        # @type Date: String
        # @param SortBy: <p>排序字段。MySQL/PG/TDSQL 系列支持：DataLength/IndexLength/TotalLength/DataFree/FragRatio/TableRows，默认 DataLength。MongoDB 支持：StorageSize/Size/AvgObjSize/Count/TotalIndexSize/DataFree，默认 StorageSize。</p>
        # @type SortBy: String
        # @param Limit: <p>返回数量，默认20，最大100。</p>
        # @type Limit: Integer

        attr_accessor :InstanceId, :Product, :Date, :SortBy, :Limit

        def initialize(instanceid=nil, product=nil, date=nil, sortby=nil, limit=nil)
          @InstanceId = instanceid
          @Product = product
          @Date = date
          @SortBy = sortby
          @Limit = limit
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @Date = params['Date']
          @SortBy = params['SortBy']
          @Limit = params['Limit']
        end
      end

      # DescribeTopSpaceSchemasV2返回参数结构体
      class DescribeTopSpaceSchemasV2Response < TencentCloud::Common::AbstractModel
        # @param MysqlObjects: <p>MySQL/PG/TDSQL 系列产品库级空间对象列表。当产品为 mysql/cynosdb/tdsql/dcdb/mariadb/postgres 时返回。库级返回项中不包含 TableName/Engine 字段。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MysqlObjects: Array
        # @param PostgresObjects: <p>PostgreSQL 产品库级空间对象列表。当产品为 postgres 时返回。字段语义与 MySQL 不同：使用 RelationSize / TableSize / IndexSize / TotalRelationSize / TableBloat 等 PG 特有指标。库级返回项中不包含 TableSchema/TableName 字段。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PostgresObjects: Array
        # @param MongodbObjects: <p>MongoDB 产品库级空间对象列表。当产品为 mongodb 时返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MongodbObjects: Array
        # @param SqlServerObjects: <p>SQL Server 产品库级空间对象列表。当产品为 sqlserver 时返回。字段结构与 MysqlSpaceObjectItem 同构，库级查询额外返回 LogLength（日志空间，MB）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlServerObjects: Array
        # @param Timestamp: <p>数据采集时间戳（秒）。</p>
        # @type Timestamp: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MysqlObjects, :PostgresObjects, :MongodbObjects, :SqlServerObjects, :Timestamp, :RequestId

        def initialize(mysqlobjects=nil, postgresobjects=nil, mongodbobjects=nil, sqlserverobjects=nil, timestamp=nil, requestid=nil)
          @MysqlObjects = mysqlobjects
          @PostgresObjects = postgresobjects
          @MongodbObjects = mongodbobjects
          @SqlServerObjects = sqlserverobjects
          @Timestamp = timestamp
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MysqlObjects'].nil?
            @MysqlObjects = []
            params['MysqlObjects'].each do |i|
              mysqlspaceobjectitem_tmp = MysqlSpaceObjectItem.new
              mysqlspaceobjectitem_tmp.deserialize(i)
              @MysqlObjects << mysqlspaceobjectitem_tmp
            end
          end
          unless params['PostgresObjects'].nil?
            @PostgresObjects = []
            params['PostgresObjects'].each do |i|
              postgresspaceobjectitem_tmp = PostgresSpaceObjectItem.new
              postgresspaceobjectitem_tmp.deserialize(i)
              @PostgresObjects << postgresspaceobjectitem_tmp
            end
          end
          unless params['MongodbObjects'].nil?
            @MongodbObjects = []
            params['MongodbObjects'].each do |i|
              mongodbschemaspaceitem_tmp = MongoDBSchemaSpaceItem.new
              mongodbschemaspaceitem_tmp.deserialize(i)
              @MongodbObjects << mongodbschemaspaceitem_tmp
            end
          end
          unless params['SqlServerObjects'].nil?
            @SqlServerObjects = []
            params['SqlServerObjects'].each do |i|
              sqlserverspaceobjectitem_tmp = SqlServerSpaceObjectItem.new
              sqlserverspaceobjectitem_tmp.deserialize(i)
              @SqlServerObjects << sqlserverspaceobjectitem_tmp
            end
          end
          @Timestamp = params['Timestamp']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTopSpaceTableTimeSeries请求参数结构体
      class DescribeTopSpaceTableTimeSeriesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID 。
        # @type InstanceId: String
        # @param Limit: 返回的Top表数量，最大值为100，默认为20。
        # @type Limit: Integer
        # @param SortBy: 筛选Top表所用的排序字段，可选字段包含DataLength、IndexLength、TotalLength、DataFree、FragRatio、TableRows、PhysicalFileSize，默认为 PhysicalFileSize。
        # @type SortBy: String
        # @param StartDate: 开始日期，如“2021-01-01”，最早为当日的前第29天，默认为截止日期的前第6天。
        # @type StartDate: String
        # @param EndDate: 截止日期，如“2021-01-01”，最早为当日的前第29天，默认为当日。
        # @type EndDate: String
        # @param Product: 服务产品类型，支持值包括： "mysql" - 云数据库 MySQL， "cynosdb" - 云数据库 CynosDB  for MySQL，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :Limit, :SortBy, :StartDate, :EndDate, :Product

        def initialize(instanceid=nil, limit=nil, sortby=nil, startdate=nil, enddate=nil, product=nil)
          @InstanceId = instanceid
          @Limit = limit
          @SortBy = sortby
          @StartDate = startdate
          @EndDate = enddate
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Limit = params['Limit']
          @SortBy = params['SortBy']
          @StartDate = params['StartDate']
          @EndDate = params['EndDate']
          @Product = params['Product']
        end
      end

      # DescribeTopSpaceTableTimeSeries返回参数结构体
      class DescribeTopSpaceTableTimeSeriesResponse < TencentCloud::Common::AbstractModel
        # @param TopSpaceTableTimeSeries: 返回的Top表空间统计信息的时序数据列表。
        # @type TopSpaceTableTimeSeries: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TopSpaceTableTimeSeries, :RequestId

        def initialize(topspacetabletimeseries=nil, requestid=nil)
          @TopSpaceTableTimeSeries = topspacetabletimeseries
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TopSpaceTableTimeSeries'].nil?
            @TopSpaceTableTimeSeries = []
            params['TopSpaceTableTimeSeries'].each do |i|
              tablespacetimeseries_tmp = TableSpaceTimeSeries.new
              tablespacetimeseries_tmp.deserialize(i)
              @TopSpaceTableTimeSeries << tablespacetimeseries_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTopSpaceTables请求参数结构体
      class DescribeTopSpaceTablesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Limit: 返回的Top表数量，最大值为100，默认为20。
        # @type Limit: Integer
        # @param SortBy: 筛选Top表所用的排序字段，可选字段包含DataLength、IndexLength、TotalLength、DataFree、FragRatio、TableRows、PhysicalFileSize（仅云数据库 MySQL实例支持），云数据库 MySQL实例默认为 PhysicalFileSize，其他产品实例默认为TotalLength。
        # 其中：
        # DataLength       - 数据长度
        # IndexLength      - 索引长度
        # TotalLength      - 总长度
        # DataFree         - 空闲空间
        # FragRatio        - 碎片率
        # TableRows        - 表行数
        # PhysicalFileSize - 物理文件大小
        # @type SortBy: String
        # @param Product: 服务产品类型，支持值包括： "mysql" - 云数据库 MySQL， "cynosdb" - 云数据库 CynosDB  for MySQL，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :Limit, :SortBy, :Product

        def initialize(instanceid=nil, limit=nil, sortby=nil, product=nil)
          @InstanceId = instanceid
          @Limit = limit
          @SortBy = sortby
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Limit = params['Limit']
          @SortBy = params['SortBy']
          @Product = params['Product']
        end
      end

      # DescribeTopSpaceTables返回参数结构体
      class DescribeTopSpaceTablesResponse < TencentCloud::Common::AbstractModel
        # @param TopSpaceTables: 返回的Top表空间统计信息列表。
        # @type TopSpaceTables: Array
        # @param Timestamp: 采集表空间数据的时间戳（秒）。
        # @type Timestamp: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TopSpaceTables, :Timestamp, :RequestId

        def initialize(topspacetables=nil, timestamp=nil, requestid=nil)
          @TopSpaceTables = topspacetables
          @Timestamp = timestamp
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TopSpaceTables'].nil?
            @TopSpaceTables = []
            params['TopSpaceTables'].each do |i|
              tablespacedata_tmp = TableSpaceData.new
              tablespacedata_tmp.deserialize(i)
              @TopSpaceTables << tablespacedata_tmp
            end
          end
          @Timestamp = params['Timestamp']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTopSpaceTablesV2请求参数结构体
      class DescribeTopSpaceTablesV2Request < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID。</p>
        # @type InstanceId: String
        # @param Product: <p>服务产品类型，支持值包括：mysql（云数据库 MySQL）、cynosdb（TDSQL-C MySQL 版）、mongodb（云数据库 MongoDB）、postgres（云数据库 PostgreSQL）、dcdb（TDSQL MySQL 版）、tdsql（TDSQL）、mariadb（云数据库 MariaDB）。</p>
        # @type Product: String
        # @param Date: <p>查询日期，格式：yyyy-MM-dd。默认当天。</p>
        # @type Date: String
        # @param SortBy: <p>排序字段。MySQL/PG/TDSQL 系列支持：PhysicalFileSize/DataLength/IndexLength/TotalLength/DataFree/FragRatio/TableRows，默认 PhysicalFileSize。MongoDB 支持：Collection.CollectionSize/Collection.StorageSize/Collection.Size/Collection.AvgObjSize/Collection.Count/Collection.TotalIndexSize，默认 Collection.CollectionSize。</p>
        # @type SortBy: String
        # @param Limit: <p>返回数量，默认20，最大100。</p>
        # @type Limit: Integer

        attr_accessor :InstanceId, :Product, :Date, :SortBy, :Limit

        def initialize(instanceid=nil, product=nil, date=nil, sortby=nil, limit=nil)
          @InstanceId = instanceid
          @Product = product
          @Date = date
          @SortBy = sortby
          @Limit = limit
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @Date = params['Date']
          @SortBy = params['SortBy']
          @Limit = params['Limit']
        end
      end

      # DescribeTopSpaceTablesV2返回参数结构体
      class DescribeTopSpaceTablesV2Response < TencentCloud::Common::AbstractModel
        # @param MysqlObjects: <p>MySQL/PG/TDSQL 系列产品表级空间对象列表。当产品为 mysql/cynosdb/tdsql/dcdb/mariadb/postgres 时返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MysqlObjects: Array
        # @param PostgresObjects: <p>PostgreSQL 产品表级空间对象列表。当产品为 postgres 时返回。字段语义与 MySQL 不同：使用 RelationSize / TableSize / IndexSize / TotalRelationSize / TableBloat 等 PG 特有指标。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PostgresObjects: Array
        # @param MongodbObjects: <p>MongoDB 产品表级（集合级）空间对象列表。当产品为 mongodb 时返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MongodbObjects: Array
        # @param SqlServerObjects: <p>SQL Server 产品表级空间对象列表。当产品为 sqlserver 时返回。字段结构与 MysqlSpaceObjectItem 同构（TableName 为库内限定名 schema.table）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlServerObjects: Array
        # @param Timestamp: <p>数据采集时间戳（秒）。</p>
        # @type Timestamp: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MysqlObjects, :PostgresObjects, :MongodbObjects, :SqlServerObjects, :Timestamp, :RequestId

        def initialize(mysqlobjects=nil, postgresobjects=nil, mongodbobjects=nil, sqlserverobjects=nil, timestamp=nil, requestid=nil)
          @MysqlObjects = mysqlobjects
          @PostgresObjects = postgresobjects
          @MongodbObjects = mongodbobjects
          @SqlServerObjects = sqlserverobjects
          @Timestamp = timestamp
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MysqlObjects'].nil?
            @MysqlObjects = []
            params['MysqlObjects'].each do |i|
              mysqlspaceobjectitem_tmp = MysqlSpaceObjectItem.new
              mysqlspaceobjectitem_tmp.deserialize(i)
              @MysqlObjects << mysqlspaceobjectitem_tmp
            end
          end
          unless params['PostgresObjects'].nil?
            @PostgresObjects = []
            params['PostgresObjects'].each do |i|
              postgresspaceobjectitem_tmp = PostgresSpaceObjectItem.new
              postgresspaceobjectitem_tmp.deserialize(i)
              @PostgresObjects << postgresspaceobjectitem_tmp
            end
          end
          unless params['MongodbObjects'].nil?
            @MongodbObjects = []
            params['MongodbObjects'].each do |i|
              mongodbtablespaceitem_tmp = MongoDBTableSpaceItem.new
              mongodbtablespaceitem_tmp.deserialize(i)
              @MongodbObjects << mongodbtablespaceitem_tmp
            end
          end
          unless params['SqlServerObjects'].nil?
            @SqlServerObjects = []
            params['SqlServerObjects'].each do |i|
              sqlserverspaceobjectitem_tmp = SqlServerSpaceObjectItem.new
              sqlserverspaceobjectitem_tmp.deserialize(i)
              @SqlServerObjects << sqlserverspaceobjectitem_tmp
            end
          end
          @Timestamp = params['Timestamp']
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserAutonomyProfile请求参数结构体
      class DescribeUserAutonomyProfileRequest < TencentCloud::Common::AbstractModel
        # @param ProfileType: 配置类型，为需要配置的功能枚举值，目前包含一下枚举值：AutonomyGlobal（自治功能全局配置）、RedisAutoScaleUp（Redis自治扩容配置）。
        # @type ProfileType: String
        # @param InstanceId: 实列ID。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值包括： "redis" - 云数据库 Redis。
        # @type Product: String

        attr_accessor :ProfileType, :InstanceId, :Product

        def initialize(profiletype=nil, instanceid=nil, product=nil)
          @ProfileType = profiletype
          @InstanceId = instanceid
          @Product = product
        end

        def deserialize(params)
          @ProfileType = params['ProfileType']
          @InstanceId = params['InstanceId']
          @Product = params['Product']
        end
      end

      # DescribeUserAutonomyProfile返回参数结构体
      class DescribeUserAutonomyProfileResponse < TencentCloud::Common::AbstractModel
        # @param ProfileType: 配置类型，为需要配置的功能枚举值，目前包含一下枚举值：AutonomyGlobal（自治功能全局配置）、RedisAutoScaleUp（Redis自治扩容配置）。
        # @type ProfileType: String
        # @param UpdateTime: 更新时间。
        # @type UpdateTime: String
        # @param ProfileInfo: 自治用户配置。
        # @type ProfileInfo: :class:`Tencentcloud::Dbbrain.v20210527.models.AutonomyUserProfileInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ProfileType, :UpdateTime, :ProfileInfo, :RequestId

        def initialize(profiletype=nil, updatetime=nil, profileinfo=nil, requestid=nil)
          @ProfileType = profiletype
          @UpdateTime = updatetime
          @ProfileInfo = profileinfo
          @RequestId = requestid
        end

        def deserialize(params)
          @ProfileType = params['ProfileType']
          @UpdateTime = params['UpdateTime']
          unless params['ProfileInfo'].nil?
            @ProfileInfo = AutonomyUserProfileInfo.new
            @ProfileInfo.deserialize(params['ProfileInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserSqlAdvice请求参数结构体
      class DescribeUserSqlAdviceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。可通过 <a href="https://cloud.tencent.com/document/api/1130/57798">DescribeDiagDBInstances</a> 接口获取。</p>
        # @type InstanceId: String
        # @param SqlText: <p>SQL语句。</p>
        # @type SqlText: String
        # @param Schema: <p>库名。</p>
        # @type Schema: String
        # @param Product: <p>服务产品类型，支持值&quot;dcdb&quot; - 云数据库TDSQL MySQL；&quot;mysql&quot; - 云数据库 MySQL；&quot;cynosdb&quot; - 云数据库 TDSQL-C for MySQL；&quot;dbbrain-mysql&quot; - 自建 MySQL，默认为&quot;mysql&quot;。</p>
        # @type Product: String

        attr_accessor :InstanceId, :SqlText, :Schema, :Product

        def initialize(instanceid=nil, sqltext=nil, schema=nil, product=nil)
          @InstanceId = instanceid
          @SqlText = sqltext
          @Schema = schema
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @SqlText = params['SqlText']
          @Schema = params['Schema']
          @Product = params['Product']
        end
      end

      # DescribeUserSqlAdvice返回参数结构体
      class DescribeUserSqlAdviceResponse < TencentCloud::Common::AbstractModel
        # @param Advices: <p>SQL优化建议，可解析为JSON数组，无需优化时输出为空。</p>
        # @type Advices: String
        # @param Comments: <p>SQL优化建议备注，可解析为String数组，无需优化时输出为空。</p>
        # @type Comments: String
        # @param SqlText: <p>SQL语句。</p>
        # @type SqlText: String
        # @param Schema: <p>库名。</p>
        # @type Schema: String
        # @param Tables: <p>相关表的DDL信息，可解析为JSON数组。</p>
        # @type Tables: String
        # @param SqlPlan: <p>SQL执行计划，可解析为JSON，无需优化时输出为空。</p>
        # @type SqlPlan: String
        # @param Cost: <p>SQL优化后的成本节约详情，可解析为JSON，无需优化时输出为空。</p>
        # @type Cost: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Advices, :Comments, :SqlText, :Schema, :Tables, :SqlPlan, :Cost, :RequestId

        def initialize(advices=nil, comments=nil, sqltext=nil, schema=nil, tables=nil, sqlplan=nil, cost=nil, requestid=nil)
          @Advices = advices
          @Comments = comments
          @SqlText = sqltext
          @Schema = schema
          @Tables = tables
          @SqlPlan = sqlplan
          @Cost = cost
          @RequestId = requestid
        end

        def deserialize(params)
          @Advices = params['Advices']
          @Comments = params['Comments']
          @SqlText = params['SqlText']
          @Schema = params['Schema']
          @Tables = params['Tables']
          @SqlPlan = params['SqlPlan']
          @Cost = params['Cost']
          @RequestId = params['RequestId']
        end
      end

      # 实例诊断历史事件
      class DiagHistoryEventItem < TencentCloud::Common::AbstractModel
        # @param DiagType: 诊断类型。支持值包括"高危账号","自增键耗尽","连接性检查","CPU利用率","死锁","全表扫描","高并发/压力请求","预编译语句过多","内存利用率","Metadata lock","磁盘超限","内存超限","只读锁","只读实例剔除","行锁","活跃会话","慢SQL","数据库快照","磁盘空间利用率","执行计划变化","主从切换","Table open cache命中率低","大表","事务未提交","事务导致复制延迟"等。
        # @type DiagType: String
        # @param EndTime: 结束时间。
        # @type EndTime: String
        # @param StartTime: 开始时间。
        # @type StartTime: String
        # @param EventId: 事件唯一ID 。
        # @type EventId: Integer
        # @param Severity: 严重程度。严重程度分为5级，按影响程度从高至低分别为：1：致命，2：严重，3：告警，4：提示，5：健康。
        # @type Severity: Integer
        # @param Outline: 诊断概要。
        # @type Outline: String
        # @param DiagItem: 诊断项说明。
        # @type DiagItem: String
        # @param InstanceId: 实例 ID 。
        # @type InstanceId: String
        # @param Metric: 保留字段。
        # @type Metric: String
        # @param Region: 地域。
        # @type Region: String
        # @param ClusterId: 集群ID。
        # @type ClusterId: String
        # @param ClusterName: 集群名称。
        # @type ClusterName: String
        # @param Vip: vip地址。
        # @type Vip: String
        # @param Vport: vip端口。
        # @type Vport: Integer

        attr_accessor :DiagType, :EndTime, :StartTime, :EventId, :Severity, :Outline, :DiagItem, :InstanceId, :Metric, :Region, :ClusterId, :ClusterName, :Vip, :Vport

        def initialize(diagtype=nil, endtime=nil, starttime=nil, eventid=nil, severity=nil, outline=nil, diagitem=nil, instanceid=nil, metric=nil, region=nil, clusterid=nil, clustername=nil, vip=nil, vport=nil)
          @DiagType = diagtype
          @EndTime = endtime
          @StartTime = starttime
          @EventId = eventid
          @Severity = severity
          @Outline = outline
          @DiagItem = diagitem
          @InstanceId = instanceid
          @Metric = metric
          @Region = region
          @ClusterId = clusterid
          @ClusterName = clustername
          @Vip = vip
          @Vport = vport
        end

        def deserialize(params)
          @DiagType = params['DiagType']
          @EndTime = params['EndTime']
          @StartTime = params['StartTime']
          @EventId = params['EventId']
          @Severity = params['Severity']
          @Outline = params['Outline']
          @DiagItem = params['DiagItem']
          @InstanceId = params['InstanceId']
          @Metric = params['Metric']
          @Region = params['Region']
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @Vip = params['Vip']
          @Vport = params['Vport']
        end
      end

      # 健康报告URL信息
      class DiagReportUrlItem < TencentCloud::Common::AbstractModel
        # @param AsyncRequestId: 异步任务ID。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AsyncRequestId: Integer
        # @param ReportUrl: 报告下载地址。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReportUrl: String
        # @param ExpireTime: 链接过期时间，Unix时间戳（秒），-1表示永不过期。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpireTime: Integer

        attr_accessor :AsyncRequestId, :ReportUrl, :ExpireTime

        def initialize(asyncrequestid=nil, reporturl=nil, expiretime=nil)
          @AsyncRequestId = asyncrequestid
          @ReportUrl = reporturl
          @ExpireTime = expiretime
        end

        def deserialize(params)
          @AsyncRequestId = params['AsyncRequestId']
          @ReportUrl = params['ReportUrl']
          @ExpireTime = params['ExpireTime']
        end
      end

      # 异常事件信息。
      class EventInfo < TencentCloud::Common::AbstractModel
        # @param EventId: 事件 ID 。
        # @type EventId: Integer
        # @param DiagType: 诊断类型。包含以下值：内存利用率，CPU利用率，磁盘空间利用率，复制，复制IO线程中断。
        # @type DiagType: String
        # @param StartTime: 开始时间。格式: "yyyy-MM-dd'T'HH:mm:ssXXX"
        # @type StartTime: String
        # @param EndTime: 结束时间。格式: "yyyy-MM-dd'T'HH:mm:ssXXX"
        # @type EndTime: String
        # @param Outline: 概要。
        # @type Outline: String
        # @param Severity: 严重程度。严重程度分为5级，按影响程度从高至低分别为：1：致命，2：严重，3：告警，4：提示，5：健康。
        # @type Severity: Integer
        # @param ScoreLost: 扣分。
        # @type ScoreLost: Integer
        # @param Metric: 保留字段。
        # @type Metric: String
        # @param Count: 告警数目。
        # @type Count: Integer

        attr_accessor :EventId, :DiagType, :StartTime, :EndTime, :Outline, :Severity, :ScoreLost, :Metric, :Count

        def initialize(eventid=nil, diagtype=nil, starttime=nil, endtime=nil, outline=nil, severity=nil, scorelost=nil, metric=nil, count=nil)
          @EventId = eventid
          @DiagType = diagtype
          @StartTime = starttime
          @EndTime = endtime
          @Outline = outline
          @Severity = severity
          @ScoreLost = scorelost
          @Metric = metric
          @Count = count
        end

        def deserialize(params)
          @EventId = params['EventId']
          @DiagType = params['DiagType']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Outline = params['Outline']
          @Severity = params['Severity']
          @ScoreLost = params['ScoreLost']
          @Metric = params['Metric']
          @Count = params['Count']
        end
      end

      # 描述组信息。
      class GroupItem < TencentCloud::Common::AbstractModel
        # @param Id: 组id。
        # @type Id: Integer
        # @param Name: 组名称。
        # @type Name: String
        # @param MemberCount: 组成员数量。
        # @type MemberCount: Integer

        attr_accessor :Id, :Name, :MemberCount

        def initialize(id=nil, name=nil, membercount=nil)
          @Id = id
          @Name = name
          @MemberCount = membercount
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @MemberCount = params['MemberCount']
        end
      end

      # 健康报告任务详情。
      class HealthReportTask < TencentCloud::Common::AbstractModel
        # @param AsyncRequestId: <p>异步任务请求 ID。</p>
        # @type AsyncRequestId: Integer
        # @param Source: <p>任务的触发来源，支持的取值包括：&quot;DAILY_INSPECTION&quot; - 实例巡检；&quot;SCHEDULED&quot; - 定时生成；&quot;MANUAL&quot; - 手动触发。</p>
        # @type Source: String
        # @param Progress: <p>任务完成进度，单位%。</p>
        # @type Progress: Integer
        # @param CreateTime: <p>任务创建时间，如“2025-09-30 12:13:14”。</p>
        # @type CreateTime: String
        # @param StartTime: <p>任务开始执行时间，如“2025-09-30 13:13:14”。</p>
        # @type StartTime: String
        # @param EndTime: <p>任务完成执行时间，如“2025-09-30 14:13:14”。</p>
        # @type EndTime: String
        # @param InstanceInfo: <p>任务所属实例的基础信息。</p>
        # @type InstanceInfo: :class:`Tencentcloud::Dbbrain.v20210527.models.InstanceBasicInfo`
        # @param HealthStatus: <p>健康报告中的健康信息。</p>
        # @type HealthStatus: :class:`Tencentcloud::Dbbrain.v20210527.models.HealthStatus`
        # @param Tags: <p>任务所属实例的标签信息</p>
        # @type Tags: Array

        attr_accessor :AsyncRequestId, :Source, :Progress, :CreateTime, :StartTime, :EndTime, :InstanceInfo, :HealthStatus, :Tags

        def initialize(asyncrequestid=nil, source=nil, progress=nil, createtime=nil, starttime=nil, endtime=nil, instanceinfo=nil, healthstatus=nil, tags=nil)
          @AsyncRequestId = asyncrequestid
          @Source = source
          @Progress = progress
          @CreateTime = createtime
          @StartTime = starttime
          @EndTime = endtime
          @InstanceInfo = instanceinfo
          @HealthStatus = healthstatus
          @Tags = tags
        end

        def deserialize(params)
          @AsyncRequestId = params['AsyncRequestId']
          @Source = params['Source']
          @Progress = params['Progress']
          @CreateTime = params['CreateTime']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          unless params['InstanceInfo'].nil?
            @InstanceInfo = InstanceBasicInfo.new
            @InstanceInfo.deserialize(params['InstanceInfo'])
          end
          unless params['HealthStatus'].nil?
            @HealthStatus = HealthStatus.new
            @HealthStatus.deserialize(params['HealthStatus'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @Tags << taginfo_tmp
            end
          end
        end
      end

      # 获取健康得分返回的详情。
      class HealthScoreInfo < TencentCloud::Common::AbstractModel
        # @param IssueTypes: 异常详情。
        # @type IssueTypes: Array
        # @param EventsTotalCount: 异常事件总数。
        # @type EventsTotalCount: Integer
        # @param HealthScore: 健康得分。
        # @type HealthScore: Integer
        # @param HealthLevel: 健康等级, 如："HEALTH", "SUB_HEALTH", "RISK", "HIGH_RISK"。
        # 其中：
        # HEALTH - 健康
        # SUB_HEALTH - 亚健康
        # RISK - 危险
        # HIGH_RISK - 高危
        # @type HealthLevel: String

        attr_accessor :IssueTypes, :EventsTotalCount, :HealthScore, :HealthLevel

        def initialize(issuetypes=nil, eventstotalcount=nil, healthscore=nil, healthlevel=nil)
          @IssueTypes = issuetypes
          @EventsTotalCount = eventstotalcount
          @HealthScore = healthscore
          @HealthLevel = healthlevel
        end

        def deserialize(params)
          unless params['IssueTypes'].nil?
            @IssueTypes = []
            params['IssueTypes'].each do |i|
              issuetypeinfo_tmp = IssueTypeInfo.new
              issuetypeinfo_tmp.deserialize(i)
              @IssueTypes << issuetypeinfo_tmp
            end
          end
          @EventsTotalCount = params['EventsTotalCount']
          @HealthScore = params['HealthScore']
          @HealthLevel = params['HealthLevel']
        end
      end

      # 健康得分趋势
      class HealthScoreTimeSeriesData < TencentCloud::Common::AbstractModel
        # @param Avg: 平均得分
        # @type Avg: Float
        # @param HealthStatus: 健康状态
        # 1-health
        # 2-warning
        # 3-critical
        # @type HealthStatus: Integer
        # @param Metric: 指标名称
        # @type Metric: String
        # @param Series: 得分序列
        # @type Series: Array
        # @param Timestamp: 时间序列，单位：毫秒数
        # @type Timestamp: Array
        # @param Unit: 单位
        # @type Unit: String

        attr_accessor :Avg, :HealthStatus, :Metric, :Series, :Timestamp, :Unit

        def initialize(avg=nil, healthstatus=nil, metric=nil, series=nil, timestamp=nil, unit=nil)
          @Avg = avg
          @HealthStatus = healthstatus
          @Metric = metric
          @Series = series
          @Timestamp = timestamp
          @Unit = unit
        end

        def deserialize(params)
          @Avg = params['Avg']
          @HealthStatus = params['HealthStatus']
          @Metric = params['Metric']
          @Series = params['Series']
          @Timestamp = params['Timestamp']
          @Unit = params['Unit']
        end
      end

      # 实例健康详情。
      class HealthStatus < TencentCloud::Common::AbstractModel
        # @param HealthScore: 健康分数，满分100。
        # @type HealthScore: Integer
        # @param HealthLevel: 健康等级，取值包括："HEALTH" - 健康；"SUB_HEALTH" - 亚健康；"RISK"- 危险；"HIGH_RISK" - 高危。
        # @type HealthLevel: String
        # @param ScoreLost: 总扣分分数。
        # @type ScoreLost: Integer
        # @param ScoreDetails: 扣分详情。
        # @type ScoreDetails: Array
        # @param HealthLevelVersion: 健康等级版本，默认为"V1"
        # @type HealthLevelVersion: String

        attr_accessor :HealthScore, :HealthLevel, :ScoreLost, :ScoreDetails, :HealthLevelVersion

        def initialize(healthscore=nil, healthlevel=nil, scorelost=nil, scoredetails=nil, healthlevelversion=nil)
          @HealthScore = healthscore
          @HealthLevel = healthlevel
          @ScoreLost = scorelost
          @ScoreDetails = scoredetails
          @HealthLevelVersion = healthlevelversion
        end

        def deserialize(params)
          @HealthScore = params['HealthScore']
          @HealthLevel = params['HealthLevel']
          @ScoreLost = params['ScoreLost']
          unless params['ScoreDetails'].nil?
            @ScoreDetails = []
            params['ScoreDetails'].each do |i|
              scoredetail_tmp = ScoreDetail.new
              scoredetail_tmp.deserialize(i)
              @ScoreDetails << scoredetail_tmp
            end
          end
          @HealthLevelVersion = params['HealthLevelVersion']
        end
      end

      # 索引详细信息
      class IndexDDLInfo < TencentCloud::Common::AbstractModel
        # @param IndexName: <p>索引名称。</p>
        # @type IndexName: String
        # @param DDL: <p>创建索引语句。</p>
        # @type DDL: String

        attr_accessor :IndexName, :DDL

        def initialize(indexname=nil, ddl=nil)
          @IndexName = indexname
          @DDL = ddl
        end

        def deserialize(params)
          @IndexName = params['IndexName']
          @DDL = params['DDL']
        end
      end

      # 推荐的索引
      class IndexesToBuild < TencentCloud::Common::AbstractModel
        # @param Id: 索引id，唯一标识一个索引。
        # @type Id: Integer
        # @param IndexCommand: 创建索引命令。
        # @type IndexCommand: String
        # @param IndexStr: 索引字符串。
        # @type IndexStr: String
        # @param Level: 优化级别，1-4，优先级从高到低。
        # @type Level: Integer
        # @param Score: 索引得分。
        # @type Score: Integer
        # @param Signs: 签名。
        # @type Signs: Array
        # @param Status: 0-待创建；1-创建中。
        # @type Status: Integer

        attr_accessor :Id, :IndexCommand, :IndexStr, :Level, :Score, :Signs, :Status

        def initialize(id=nil, indexcommand=nil, indexstr=nil, level=nil, score=nil, signs=nil, status=nil)
          @Id = id
          @IndexCommand = indexcommand
          @IndexStr = indexstr
          @Level = level
          @Score = score
          @Signs = signs
          @Status = status
        end

        def deserialize(params)
          @Id = params['Id']
          @IndexCommand = params['IndexCommand']
          @IndexStr = params['IndexStr']
          @Level = params['Level']
          @Score = params['Score']
          @Signs = params['Signs']
          @Status = params['Status']
        end
      end

      # 无效索引
      class IndexesToDrop < TencentCloud::Common::AbstractModel
        # @param IndexStr: 索引字符串。
        # @type IndexStr: String
        # @param Score: 索引得分。
        # @type Score: Integer
        # @param Reason: 无效原因。
        # @type Reason: String
        # @param IndexCommand: 删除索引命令。
        # @type IndexCommand: String
        # @param IndexName: 索引名。
        # @type IndexName: String

        attr_accessor :IndexStr, :Score, :Reason, :IndexCommand, :IndexName

        def initialize(indexstr=nil, score=nil, reason=nil, indexcommand=nil, indexname=nil)
          @IndexStr = indexstr
          @Score = score
          @Reason = reason
          @IndexCommand = indexcommand
          @IndexName = indexname
        end

        def deserialize(params)
          @IndexStr = params['IndexStr']
          @Score = params['Score']
          @Reason = params['Reason']
          @IndexCommand = params['IndexCommand']
          @IndexName = params['IndexName']
        end
      end

      # 实例基础信息。
      class InstanceBasicInfo < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID。
        # @type InstanceId: String
        # @param InstanceName: 实例名称。
        # @type InstanceName: String
        # @param Vip: 实例内网IP。
        # @type Vip: String
        # @param Vport: 实例内网Port。
        # @type Vport: Integer
        # @param Product: 实例产品。
        # @type Product: String
        # @param EngineVersion: 实例引擎版本。
        # @type EngineVersion: String
        # @param Cpu: CPU数量，对于Redis为0。
        # @type Cpu: Integer
        # @param DeployMode: 实例部署模式。MySQL 实例类型取值包括"STANDARD"-标准类型,"CUSTOM"-普通类型, "EXCLUSIVE"-独占类型, "CUSTOMER_AGENT"-用户代理类型, "CUSTOMER_DIRECT"-用户直连类型,
        # "CLOUD_NATIVE_CLUSTER_EXCLUSIVE"-云原生独占集群, "CLOUD_NATIVE_CLUSTER"-云原生集群。
        # @type DeployMode: String
        # @param InstanceConf: 实例内存配置。
        # @type InstanceConf: :class:`Tencentcloud::Dbbrain.v20210527.models.RedisInstanceConf`
        # @param IsSupported: DBbrain是否支持该实例。
        # @type IsSupported: Boolean
        # @param Memory: 实例内存，单位MB。
        # @type Memory: Integer
        # @param Region: 实例地域。
        # @type Region: String
        # @param UniqSubnetId: 实例子网统一ID，对于redis为空字符串。
        # @type UniqSubnetId: String
        # @param UniqVpcId: 实例私有网络统一ID，对于redis为空字符串。
        # @type UniqVpcId: String
        # @param Volume: 实例磁盘容量，对于Redis为0。
        # @type Volume: Integer

        attr_accessor :InstanceId, :InstanceName, :Vip, :Vport, :Product, :EngineVersion, :Cpu, :DeployMode, :InstanceConf, :IsSupported, :Memory, :Region, :UniqSubnetId, :UniqVpcId, :Volume

        def initialize(instanceid=nil, instancename=nil, vip=nil, vport=nil, product=nil, engineversion=nil, cpu=nil, deploymode=nil, instanceconf=nil, issupported=nil, memory=nil, region=nil, uniqsubnetid=nil, uniqvpcid=nil, volume=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @Vip = vip
          @Vport = vport
          @Product = product
          @EngineVersion = engineversion
          @Cpu = cpu
          @DeployMode = deploymode
          @InstanceConf = instanceconf
          @IsSupported = issupported
          @Memory = memory
          @Region = region
          @UniqSubnetId = uniqsubnetid
          @UniqVpcId = uniqvpcid
          @Volume = volume
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Vip = params['Vip']
          @Vport = params['Vport']
          @Product = params['Product']
          @EngineVersion = params['EngineVersion']
          @Cpu = params['Cpu']
          @DeployMode = params['DeployMode']
          unless params['InstanceConf'].nil?
            @InstanceConf = RedisInstanceConf.new
            @InstanceConf.deserialize(params['InstanceConf'])
          end
          @IsSupported = params['IsSupported']
          @Memory = params['Memory']
          @Region = params['Region']
          @UniqSubnetId = params['UniqSubnetId']
          @UniqVpcId = params['UniqVpcId']
          @Volume = params['Volume']
        end
      end

      # 实例配置。
      class InstanceConfs < TencentCloud::Common::AbstractModel
        # @param DailyInspection: 数据库巡检开关, Yes/No。
        # @type DailyInspection: String
        # @param OverviewDisplay: 实例概览开关，Yes/No。
        # @type OverviewDisplay: String
        # @param KeyDelimiters: redis大key分析的自定义分割符，仅redis使用
        # @type KeyDelimiters: Array
        # @param ShardNum: 分片节点数量。
        # @type ShardNum: String
        # @param AnalysisTopKey: 是否开启大key周期性分析，仅redis产品有效。
        # @type AnalysisTopKey: String

        attr_accessor :DailyInspection, :OverviewDisplay, :KeyDelimiters, :ShardNum, :AnalysisTopKey

        def initialize(dailyinspection=nil, overviewdisplay=nil, keydelimiters=nil, shardnum=nil, analysistopkey=nil)
          @DailyInspection = dailyinspection
          @OverviewDisplay = overviewdisplay
          @KeyDelimiters = keydelimiters
          @ShardNum = shardnum
          @AnalysisTopKey = analysistopkey
        end

        def deserialize(params)
          @DailyInspection = params['DailyInspection']
          @OverviewDisplay = params['OverviewDisplay']
          @KeyDelimiters = params['KeyDelimiters']
          @ShardNum = params['ShardNum']
          @AnalysisTopKey = params['AnalysisTopKey']
        end
      end

      # 实例id
      class InstanceID < TencentCloud::Common::AbstractModel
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

      # 查询实例列表，返回实例的相关信息的对象。
      class InstanceInfo < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID。
        # @type InstanceId: String
        # @param InstanceName: 实例名称。
        # @type InstanceName: String
        # @param Region: 实例所属地域。
        # @type Region: String
        # @param HealthScore: 健康得分。
        # @type HealthScore: Integer
        # @param Product: 所属产品。
        # @type Product: String
        # @param EventCount: 异常事件数量。
        # @type EventCount: Integer
        # @param InstanceType: 实例类型：1:MASTER；2:DR，3：RO，4:SDR。
        # @type InstanceType: Integer
        # @param Cpu: 核心数。
        # @type Cpu: Integer
        # @param Memory: 内存，单位MB。
        # @type Memory: Integer
        # @param Volume: 硬盘存储，单位GB。
        # @type Volume: Integer
        # @param EngineVersion: 数据库版本。
        # @type EngineVersion: String
        # @param Vip: 内网地址。
        # @type Vip: String
        # @param Vport: 内网端口。
        # @type Vport: Integer
        # @param Source: 接入来源。
        # @type Source: String
        # @param GroupId: 分组ID。
        # @type GroupId: String
        # @param GroupName: 分组组名。
        # @type GroupName: String
        # @param Status: 实例状态：0：发货中；1：运行正常；4：销毁中；5：隔离中。
        # @type Status: Integer
        # @param UniqSubnetId: 子网统一ID。
        # @type UniqSubnetId: String
        # @param DeployMode: cdb类型。
        # @type DeployMode: String
        # @param InitFlag: cdb实例初始化标志：0：未初始化；1：已初始化。
        # @type InitFlag: Integer
        # @param TaskStatus: 任务状态。
        # @type TaskStatus: Integer
        # @param UniqVpcId: 私有网络统一ID。
        # @type UniqVpcId: String
        # @param InstanceConf: 实例巡检/概览的状态。
        # @type InstanceConf: :class:`Tencentcloud::Dbbrain.v20210527.models.InstanceConfs`
        # @param DeadlineTime: 资源到期时间。
        # @type DeadlineTime: String
        # @param IsSupported: 是否是DBbrain支持的实例。
        # @type IsSupported: Boolean
        # @param SecAuditStatus: 实例安全审计日志开启状态：ON： 安全审计开启；OFF： 未开启安全审计。
        # @type SecAuditStatus: String
        # @param AuditPolicyStatus: 实例审计日志开启状态，ALL_AUDIT： 开启全审计；RULE_AUDIT： 开启规则审计；UNBOUND： 未开启审计。
        # @type AuditPolicyStatus: String
        # @param AuditRunningStatus: 实例审计日志运行状态：normal： 运行中； paused： 欠费暂停。
        # @type AuditRunningStatus: String
        # @param InternalVip: 内网vip。
        # @type InternalVip: String
        # @param InternalVport: 内网port。
        # @type InternalVport: Integer
        # @param CreateTime: 创建时间。
        # @type CreateTime: String
        # @param ClusterId: 所属集群ID（仅对集群数据库产品该字段非空，如TDSQL-C）。
        # @type ClusterId: String
        # @param ClusterName: 所属集群名称（仅对集群数据库产品该字段非空，如TDSQL-C）。
        # @type ClusterName: String
        # @param AgentStatus: 自建MySQL的Agent状态，"not_deployed" - 未部署，"deploying" - 部署中，"connected" - 连接正常，"deploy_failed" - 连接失败，"monitoring" - 连接正常，"stopped" - 暂停连接，"connect_failed" - 连接失败，unknown - 未知。
        # @type AgentStatus: String
        # @param InstanceStatus: 自建MySQL的实例状态，"not_attached" - 未连接，"attached" - 连接正常，"failed" - 连接失败，"stopped" - 停止监控，unknown- 未知。
        # @type InstanceStatus: String

        attr_accessor :InstanceId, :InstanceName, :Region, :HealthScore, :Product, :EventCount, :InstanceType, :Cpu, :Memory, :Volume, :EngineVersion, :Vip, :Vport, :Source, :GroupId, :GroupName, :Status, :UniqSubnetId, :DeployMode, :InitFlag, :TaskStatus, :UniqVpcId, :InstanceConf, :DeadlineTime, :IsSupported, :SecAuditStatus, :AuditPolicyStatus, :AuditRunningStatus, :InternalVip, :InternalVport, :CreateTime, :ClusterId, :ClusterName, :AgentStatus, :InstanceStatus

        def initialize(instanceid=nil, instancename=nil, region=nil, healthscore=nil, product=nil, eventcount=nil, instancetype=nil, cpu=nil, memory=nil, volume=nil, engineversion=nil, vip=nil, vport=nil, source=nil, groupid=nil, groupname=nil, status=nil, uniqsubnetid=nil, deploymode=nil, initflag=nil, taskstatus=nil, uniqvpcid=nil, instanceconf=nil, deadlinetime=nil, issupported=nil, secauditstatus=nil, auditpolicystatus=nil, auditrunningstatus=nil, internalvip=nil, internalvport=nil, createtime=nil, clusterid=nil, clustername=nil, agentstatus=nil, instancestatus=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @Region = region
          @HealthScore = healthscore
          @Product = product
          @EventCount = eventcount
          @InstanceType = instancetype
          @Cpu = cpu
          @Memory = memory
          @Volume = volume
          @EngineVersion = engineversion
          @Vip = vip
          @Vport = vport
          @Source = source
          @GroupId = groupid
          @GroupName = groupname
          @Status = status
          @UniqSubnetId = uniqsubnetid
          @DeployMode = deploymode
          @InitFlag = initflag
          @TaskStatus = taskstatus
          @UniqVpcId = uniqvpcid
          @InstanceConf = instanceconf
          @DeadlineTime = deadlinetime
          @IsSupported = issupported
          @SecAuditStatus = secauditstatus
          @AuditPolicyStatus = auditpolicystatus
          @AuditRunningStatus = auditrunningstatus
          @InternalVip = internalvip
          @InternalVport = internalvport
          @CreateTime = createtime
          @ClusterId = clusterid
          @ClusterName = clustername
          @AgentStatus = agentstatus
          @InstanceStatus = instancestatus
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Region = params['Region']
          @HealthScore = params['HealthScore']
          @Product = params['Product']
          @EventCount = params['EventCount']
          @InstanceType = params['InstanceType']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @Volume = params['Volume']
          @EngineVersion = params['EngineVersion']
          @Vip = params['Vip']
          @Vport = params['Vport']
          @Source = params['Source']
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          @Status = params['Status']
          @UniqSubnetId = params['UniqSubnetId']
          @DeployMode = params['DeployMode']
          @InitFlag = params['InitFlag']
          @TaskStatus = params['TaskStatus']
          @UniqVpcId = params['UniqVpcId']
          unless params['InstanceConf'].nil?
            @InstanceConf = InstanceConfs.new
            @InstanceConf.deserialize(params['InstanceConf'])
          end
          @DeadlineTime = params['DeadlineTime']
          @IsSupported = params['IsSupported']
          @SecAuditStatus = params['SecAuditStatus']
          @AuditPolicyStatus = params['AuditPolicyStatus']
          @AuditRunningStatus = params['AuditRunningStatus']
          @InternalVip = params['InternalVip']
          @InternalVport = params['InternalVport']
          @CreateTime = params['CreateTime']
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @AgentStatus = params['AgentStatus']
          @InstanceStatus = params['InstanceStatus']
        end
      end

      # 数据库实例基本信息
      class InstanceItem < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID。</p>
        # @type InstanceId: String
        # @param Product: <p>数据库类型，如 mysql、cynosdb、mariadb、dcdb、mongodb、postgres、redis、dbbrain-mysql、tdstore。</p>
        # @type Product: String
        # @param Region: <p>地域英文ID。</p>
        # @type Region: String
        # @param ClusterId: <p>集群ID，仅集群类产品返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterId: String
        # @param EngineVersion: <p>引擎版本。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EngineVersion: String
        # @param Status: <p>实例状态，1表示运行中。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param CreateTime: <p>实例创建时间。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param DeadlineTime: <p>实例到期时间。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeadlineTime: String

        attr_accessor :InstanceId, :Product, :Region, :ClusterId, :EngineVersion, :Status, :CreateTime, :DeadlineTime

        def initialize(instanceid=nil, product=nil, region=nil, clusterid=nil, engineversion=nil, status=nil, createtime=nil, deadlinetime=nil)
          @InstanceId = instanceid
          @Product = product
          @Region = region
          @ClusterId = clusterid
          @EngineVersion = engineversion
          @Status = status
          @CreateTime = createtime
          @DeadlineTime = deadlinetime
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @Region = params['Region']
          @ClusterId = params['ClusterId']
          @EngineVersion = params['EngineVersion']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @DeadlineTime = params['DeadlineTime']
        end
      end

      # 指标信息。
      class IssueTypeInfo < TencentCloud::Common::AbstractModel
        # @param IssueType: 指标分类：AVAILABILITY：可用性，MAINTAINABILITY：可维护性，PERFORMANCE，性能，RELIABILITY可靠性。
        # @type IssueType: String
        # @param Events: 异常事件。
        # @type Events: Array
        # @param TotalCount: 异常事件总数。
        # @type TotalCount: Integer

        attr_accessor :IssueType, :Events, :TotalCount

        def initialize(issuetype=nil, events=nil, totalcount=nil)
          @IssueType = issuetype
          @Events = events
          @TotalCount = totalcount
        end

        def deserialize(params)
          @IssueType = params['IssueType']
          unless params['Events'].nil?
            @Events = []
            params['Events'].each do |i|
              eventinfo_tmp = EventInfo.new
              eventinfo_tmp.deserialize(i)
              @Events << eventinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # KillMySqlThreads请求参数结构体
      class KillMySqlThreadsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Stage: kill会话任务的阶段，取值包括："Prepare"-准备阶段，"Commit"-提交阶段。
        # @type Stage: String
        # @param Threads: 需要kill的sql会话ID列表，通过接口[查询实时线程列表](https://cloud.tencent.com/document/product/1130/57824)
        # 此参数用于Prepare阶段。
        # @type Threads: Array
        # @param SqlExecId: 执行ID，此参数用于Commit阶段。
        # @type SqlExecId: String
        # @param Product: 服务产品类型，支持值包括： "mysql" - 云数据库 MySQL， "cynosdb" - 云数据库 CynosDB  for MySQL，默认为"mysql"。
        # @type Product: String
        # @param RecordHistory: 默认是true，会记录下kill的记录；该参数为true, 则在kill操作前校验目标会话是否存在，存在则继续kill，否则取消kill。为了加快kill速度，可设置为false。
        # @type RecordHistory: Boolean

        attr_accessor :InstanceId, :Stage, :Threads, :SqlExecId, :Product, :RecordHistory

        def initialize(instanceid=nil, stage=nil, threads=nil, sqlexecid=nil, product=nil, recordhistory=nil)
          @InstanceId = instanceid
          @Stage = stage
          @Threads = threads
          @SqlExecId = sqlexecid
          @Product = product
          @RecordHistory = recordhistory
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Stage = params['Stage']
          @Threads = params['Threads']
          @SqlExecId = params['SqlExecId']
          @Product = params['Product']
          @RecordHistory = params['RecordHistory']
        end
      end

      # KillMySqlThreads返回参数结构体
      class KillMySqlThreadsResponse < TencentCloud::Common::AbstractModel
        # @param Threads: kill完成的sql会话ID列表。
        # @type Threads: Array
        # @param SqlExecId: 执行ID， Prepare阶段的任务输出，用于Commit阶段中指定执行kill操作的会话ID。
        # @type SqlExecId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Threads, :SqlExecId, :RequestId

        def initialize(threads=nil, sqlexecid=nil, requestid=nil)
          @Threads = threads
          @SqlExecId = sqlexecid
          @RequestId = requestid
        end

        def deserialize(params)
          @Threads = params['Threads']
          @SqlExecId = params['SqlExecId']
          @RequestId = params['RequestId']
        end
      end

      # 邮件发送配置
      class MailConfiguration < TencentCloud::Common::AbstractModel
        # @param SendMail: 是否开启邮件发送: 0, 否; 1, 是。
        # @type SendMail: Integer
        # @param Region: 地域配置, 如["ap-guangzhou", "ap-shanghai"]。巡检的邮件发送模板，配置需要发送巡检邮件的地域；订阅的邮件发送模板，配置当前订阅实例的所属地域。
        # @type Region: Array
        # @param HealthStatus: 包含的健康等级，包括值：HEALTH-健康，SUB_HEALTH-亚健康，RISK-风险，HIGH_RISK-高危。
        # @type HealthStatus: Array
        # @param ContactPerson: 联系人id, 联系人/联系组不能都为空。
        # @type ContactPerson: Array
        # @param ContactGroup: 联系组id, 联系人/联系组不能都为空。
        # @type ContactGroup: Array

        attr_accessor :SendMail, :Region, :HealthStatus, :ContactPerson, :ContactGroup

        def initialize(sendmail=nil, region=nil, healthstatus=nil, contactperson=nil, contactgroup=nil)
          @SendMail = sendmail
          @Region = region
          @HealthStatus = healthstatus
          @ContactPerson = contactperson
          @ContactGroup = contactgroup
        end

        def deserialize(params)
          @SendMail = params['SendMail']
          @Region = params['Region']
          @HealthStatus = params['HealthStatus']
          @ContactPerson = params['ContactPerson']
          @ContactGroup = params['ContactGroup']
        end
      end

      # 自治指标阈值
      class MetricThreshold < TencentCloud::Common::AbstractModel
        # @param Metric: 指标。
        # @type Metric: String
        # @param Threshold: 阈值。
        # @type Threshold: Integer
        # @param Duration: 时间间隔。
        # @type Duration: Integer

        attr_accessor :Metric, :Threshold, :Duration

        def initialize(metric=nil, threshold=nil, duration=nil)
          @Metric = metric
          @Threshold = threshold
          @Duration = duration
        end

        def deserialize(params)
          @Metric = params['Metric']
          @Threshold = params['Threshold']
          @Duration = params['Duration']
        end
      end

      # ModifyAlarmPolicy请求参数结构体
      class ModifyAlarmPolicyRequest < TencentCloud::Common::AbstractModel
        # @param ApplyType: 策略类型，固定值：instance， instance-代表实例类型策略
        # @type ApplyType: String
        # @param Enable: 策略是否开启，0-代表开启，1-代表关闭
        # @type Enable: Integer
        # @param InstanceIds: 实例id列表，可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceIds: Array
        # @param NewProfileLevel: User-动态关联该用户所有实例
        # Instance-关联实例列表的实例
        # @type NewProfileLevel: String
        # @param NewProfileName: 新策略名，包含中文英文数字，长度在60个字符以内，不能以“_”开头。
        # @type NewProfileName: String
        # @param ProfileName: 旧策略名，包含中文英文数字，长度在60个字符以内，不能以“_”开头。
        # @type ProfileName: String
        # @param ProfileType: 策略类型，固定值：alarm_policy
        # @type ProfileType: String
        # @param Remark: 备注
        # @type Remark: String
        # @param RuleType: 规则类型 0-快速，1-自定义 若值为0，则QuickRule不能为空，若值为1，则Rules 不能为空
        # @type RuleType: Integer
        # @param TemplateInfo: 接受模板
        # @type TemplateInfo: Array
        # @param QuickRule: 快速规则  支持包括fatal-致命, critical-严重,
        # warning-告警,
        # information-通知，与Rules互斥
        # @type QuickRule: String
        # @param Rules: 自定义规则，与QuickRule互斥。
        # @type Rules: Array

        attr_accessor :ApplyType, :Enable, :InstanceIds, :NewProfileLevel, :NewProfileName, :ProfileName, :ProfileType, :Remark, :RuleType, :TemplateInfo, :QuickRule, :Rules

        def initialize(applytype=nil, enable=nil, instanceids=nil, newprofilelevel=nil, newprofilename=nil, profilename=nil, profiletype=nil, remark=nil, ruletype=nil, templateinfo=nil, quickrule=nil, rules=nil)
          @ApplyType = applytype
          @Enable = enable
          @InstanceIds = instanceids
          @NewProfileLevel = newprofilelevel
          @NewProfileName = newprofilename
          @ProfileName = profilename
          @ProfileType = profiletype
          @Remark = remark
          @RuleType = ruletype
          @TemplateInfo = templateinfo
          @QuickRule = quickrule
          @Rules = rules
        end

        def deserialize(params)
          @ApplyType = params['ApplyType']
          @Enable = params['Enable']
          unless params['InstanceIds'].nil?
            @InstanceIds = []
            params['InstanceIds'].each do |i|
              instanceid_tmp = InstanceID.new
              instanceid_tmp.deserialize(i)
              @InstanceIds << instanceid_tmp
            end
          end
          @NewProfileLevel = params['NewProfileLevel']
          @NewProfileName = params['NewProfileName']
          @ProfileName = params['ProfileName']
          @ProfileType = params['ProfileType']
          @Remark = params['Remark']
          @RuleType = params['RuleType']
          unless params['TemplateInfo'].nil?
            @TemplateInfo = []
            params['TemplateInfo'].each do |i|
              templateinfo_tmp = TemplateInfo.new
              templateinfo_tmp.deserialize(i)
              @TemplateInfo << templateinfo_tmp
            end
          end
          @QuickRule = params['QuickRule']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              alarmsrules_tmp = AlarmsRules.new
              alarmsrules_tmp.deserialize(i)
              @Rules << alarmsrules_tmp
            end
          end
        end
      end

      # ModifyAlarmPolicy返回参数结构体
      class ModifyAlarmPolicyResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAuditService请求参数结构体
      class ModifyAuditServiceRequest < TencentCloud::Common::AbstractModel
        # @param Product: 服务产品类型，支持值包括： "dcdb" - 云数据库 Tdsql， "mariadb" - 云数据库 MariaDB。
        # @type Product: String
        # @param NodeRequestType: 与Product保持一致。如："dcdb" ,"mariadb"。
        # @type NodeRequestType: String
        # @param InstanceId: 实例ID。
        # @type InstanceId: String
        # @param LogExpireDay: 日志保存总时长，只能是7,30,90,180,365,1095,1825。
        # @type LogExpireDay: Integer
        # @param HotLogExpireDay: 高频日志保存时长，只能是7,30,90,180,365,1095,1825。
        # @type HotLogExpireDay: Integer

        attr_accessor :Product, :NodeRequestType, :InstanceId, :LogExpireDay, :HotLogExpireDay

        def initialize(product=nil, noderequesttype=nil, instanceid=nil, logexpireday=nil, hotlogexpireday=nil)
          @Product = product
          @NodeRequestType = noderequesttype
          @InstanceId = instanceid
          @LogExpireDay = logexpireday
          @HotLogExpireDay = hotlogexpireday
        end

        def deserialize(params)
          @Product = params['Product']
          @NodeRequestType = params['NodeRequestType']
          @InstanceId = params['InstanceId']
          @LogExpireDay = params['LogExpireDay']
          @HotLogExpireDay = params['HotLogExpireDay']
        end
      end

      # ModifyAuditService返回参数结构体
      class ModifyAuditServiceResponse < TencentCloud::Common::AbstractModel
        # @param Success: 审计配置修改结果，0-修改成功,非0-修改失败。
        # @type Success: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Success, :RequestId

        def initialize(success=nil, requestid=nil)
          @Success = success
          @RequestId = requestid
        end

        def deserialize(params)
          @Success = params['Success']
          @RequestId = params['RequestId']
        end
      end

      # ModifyDiagDBInstanceConf请求参数结构体
      class ModifyDiagDBInstanceConfRequest < TencentCloud::Common::AbstractModel
        # @param InstanceConfs: 实例配置，包括巡检、概览开关等。
        # @type InstanceConfs: :class:`Tencentcloud::Dbbrain.v20210527.models.InstanceConfs`
        # @param Regions: 生效实例地域，固定为"All"，代表全地域。
        # @type Regions: String
        # @param Product: 服务产品类型，支持值包括： "mysql" - 云数据库 MySQL， "cynosdb" - 云数据库 CynosDB  for MySQL，"redis" - 云数据库 Redis。
        # @type Product: String
        # @param InstanceIds: 指定更改巡检状态的实例ID。
        # 可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceIds: Array

        attr_accessor :InstanceConfs, :Regions, :Product, :InstanceIds

        def initialize(instanceconfs=nil, regions=nil, product=nil, instanceids=nil)
          @InstanceConfs = instanceconfs
          @Regions = regions
          @Product = product
          @InstanceIds = instanceids
        end

        def deserialize(params)
          unless params['InstanceConfs'].nil?
            @InstanceConfs = InstanceConfs.new
            @InstanceConfs.deserialize(params['InstanceConfs'])
          end
          @Regions = params['Regions']
          @Product = params['Product']
          @InstanceIds = params['InstanceIds']
        end
      end

      # ModifyDiagDBInstanceConf返回参数结构体
      class ModifyDiagDBInstanceConfResponse < TencentCloud::Common::AbstractModel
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

      # ModifySqlFilters请求参数结构体
      class ModifySqlFiltersRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param FilterIds: SQL限流任务ID列表。可通过接口[查询实例SQL限流任务列表
        # ](https://cloud.tencent.com/document/product/1130/72831)获得。
        # @type FilterIds: Array
        # @param Status: 限流任务状态，仅支持传参TERMINATED - 终止。
        # @type Status: String
        # @param SessionToken: 通过 [VerifyUserAccount](https://cloud.tencent.com/document/product/1130/72828) 获取有效期为5分钟的会话token，使用后会自动延长token有效期至五分钟后。
        # @type SessionToken: String
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL；"cynosdb" - 云数据库 TDSQL-C for MySQL，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :FilterIds, :Status, :SessionToken, :Product

        def initialize(instanceid=nil, filterids=nil, status=nil, sessiontoken=nil, product=nil)
          @InstanceId = instanceid
          @FilterIds = filterids
          @Status = status
          @SessionToken = sessiontoken
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @FilterIds = params['FilterIds']
          @Status = params['Status']
          @SessionToken = params['SessionToken']
          @Product = params['Product']
        end
      end

      # ModifySqlFilters返回参数结构体
      class ModifySqlFiltersResponse < TencentCloud::Common::AbstractModel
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

      # ModifyUserAutonomyProfile请求参数结构体
      class ModifyUserAutonomyProfileRequest < TencentCloud::Common::AbstractModel
        # @param ProfileType: 配置类型，为需要配置的功能枚举值，目前包含一下枚举值：AutonomyGlobal（自治功能全局配置）、RedisAutoScaleUp（Redis自治扩容配置）
        # @type ProfileType: String
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Product: 服务产品类型，支持值包括： "redis" - 云数据库 Redis。
        # @type Product: String
        # @param NewProfileInfo: 自治功能相关配置，标准JSON字符串格式。
        # @type NewProfileInfo: String

        attr_accessor :ProfileType, :InstanceId, :Product, :NewProfileInfo

        def initialize(profiletype=nil, instanceid=nil, product=nil, newprofileinfo=nil)
          @ProfileType = profiletype
          @InstanceId = instanceid
          @Product = product
          @NewProfileInfo = newprofileinfo
        end

        def deserialize(params)
          @ProfileType = params['ProfileType']
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @NewProfileInfo = params['NewProfileInfo']
        end
      end

      # ModifyUserAutonomyProfile返回参数结构体
      class ModifyUserAutonomyProfileResponse < TencentCloud::Common::AbstractModel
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

      # MongoDB 集合级空间使用明细，包含集合的存储、索引、碎片等各维度指标。
      class MongoCollectionDetail < TencentCloud::Common::AbstractModel
        # @param CollStats: 集合命名空间，格式为 db.collection。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CollStats: String
        # @param CollectionSize: 集合逻辑大小（字节，未压缩）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CollectionSize: Integer
        # @param DataFree: 集合已分配但未使用的空间（字节）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataFree: Integer
        # @param SpaceRatio: 空间利用率（百分比字符串）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SpaceRatio: String
        # @param FragRatio: 碎片率（百分比字符串）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FragRatio: String
        # @param Size: 集合数据大小（字节）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Size: Integer
        # @param TotalIndexSize: 所有索引占用大小（字节）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalIndexSize: Integer
        # @param AvgObjSize: 平均文档大小（字节）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AvgObjSize: Integer
        # @param StorageSize: 集合实际占用存储大小（字节，压缩后）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageSize: Integer
        # @param Count: 文档数量。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Count: Integer
        # @param CompressionRatio: 压缩率（百分比字符串）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CompressionRatio: String
        # @param FileReuseBytes: 可复用文件空间（字节）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileReuseBytes: Integer

        attr_accessor :CollStats, :CollectionSize, :DataFree, :SpaceRatio, :FragRatio, :Size, :TotalIndexSize, :AvgObjSize, :StorageSize, :Count, :CompressionRatio, :FileReuseBytes

        def initialize(collstats=nil, collectionsize=nil, datafree=nil, spaceratio=nil, fragratio=nil, size=nil, totalindexsize=nil, avgobjsize=nil, storagesize=nil, count=nil, compressionratio=nil, filereusebytes=nil)
          @CollStats = collstats
          @CollectionSize = collectionsize
          @DataFree = datafree
          @SpaceRatio = spaceratio
          @FragRatio = fragratio
          @Size = size
          @TotalIndexSize = totalindexsize
          @AvgObjSize = avgobjsize
          @StorageSize = storagesize
          @Count = count
          @CompressionRatio = compressionratio
          @FileReuseBytes = filereusebytes
        end

        def deserialize(params)
          @CollStats = params['CollStats']
          @CollectionSize = params['CollectionSize']
          @DataFree = params['DataFree']
          @SpaceRatio = params['SpaceRatio']
          @FragRatio = params['FragRatio']
          @Size = params['Size']
          @TotalIndexSize = params['TotalIndexSize']
          @AvgObjSize = params['AvgObjSize']
          @StorageSize = params['StorageSize']
          @Count = params['Count']
          @CompressionRatio = params['CompressionRatio']
          @FileReuseBytes = params['FileReuseBytes']
        end
      end

      # Mongodb索引项
      class MongoDBIndex < TencentCloud::Common::AbstractModel
        # @param ClusterId: 实例id。
        # @type ClusterId: String
        # @param Collection: 表名。
        # @type Collection: String
        # @param Db: 库名。
        # @type Db: String
        # @param Level: 优化级别，1-4，优先级从高到低。
        # @type Level: Integer
        # @param Score: 得分。
        # @type Score: Integer
        # @param IndexesToBuild: 推荐索引列表。
        # @type IndexesToBuild: Array
        # @param IndexesToDrop: 无效索引列表。
        # @type IndexesToDrop: Array

        attr_accessor :ClusterId, :Collection, :Db, :Level, :Score, :IndexesToBuild, :IndexesToDrop

        def initialize(clusterid=nil, collection=nil, db=nil, level=nil, score=nil, indexestobuild=nil, indexestodrop=nil)
          @ClusterId = clusterid
          @Collection = collection
          @Db = db
          @Level = level
          @Score = score
          @IndexesToBuild = indexestobuild
          @IndexesToDrop = indexestodrop
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Collection = params['Collection']
          @Db = params['Db']
          @Level = params['Level']
          @Score = params['Score']
          unless params['IndexesToBuild'].nil?
            @IndexesToBuild = []
            params['IndexesToBuild'].each do |i|
              indexestobuild_tmp = IndexesToBuild.new
              indexestobuild_tmp.deserialize(i)
              @IndexesToBuild << indexestobuild_tmp
            end
          end
          unless params['IndexesToDrop'].nil?
            @IndexesToDrop = []
            params['IndexesToDrop'].each do |i|
              indexestodrop_tmp = IndexesToDrop.new
              indexestodrop_tmp.deserialize(i)
              @IndexesToDrop << indexestodrop_tmp
            end
          end
        end
      end

      # mongodb会话详情
      class MongoDBProcessItem < TencentCloud::Common::AbstractModel
        # @param IsInternalIp: 是否内部IP
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsInternalIp: Boolean
        # @param Type: 语句类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Command: 语句详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Command: String
        # @param InstanceNodeId: 节点ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceNodeId: String
        # @param Host: 客户端ip
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Host: String
        # @param Time: 运行时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Time: Float
        # @param ID: 会话ID

        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ID: Integer
        # @param ShardName: 分片名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ShardName: String
        # @param User: 用户
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type User: String
        # @param DB: 数据库
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DB: String

        attr_accessor :IsInternalIp, :Type, :Command, :InstanceNodeId, :Host, :Time, :ID, :ShardName, :User, :DB

        def initialize(isinternalip=nil, type=nil, command=nil, instancenodeid=nil, host=nil, time=nil, id=nil, shardname=nil, user=nil, db=nil)
          @IsInternalIp = isinternalip
          @Type = type
          @Command = command
          @InstanceNodeId = instancenodeid
          @Host = host
          @Time = time
          @ID = id
          @ShardName = shardname
          @User = user
          @DB = db
        end

        def deserialize(params)
          @IsInternalIp = params['IsInternalIp']
          @Type = params['Type']
          @Command = params['Command']
          @InstanceNodeId = params['InstanceNodeId']
          @Host = params['Host']
          @Time = params['Time']
          @ID = params['ID']
          @ShardName = params['ShardName']
          @User = params['User']
          @DB = params['DB']
        end
      end

      # mongodb 会话列表 返回数据结构
      class MongoDBProcessList < TencentCloud::Common::AbstractModel
        # @param Names: 列名字段
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Names: Array
        # @param Data: 接口返回数据详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array

        attr_accessor :Names, :Data

        def initialize(names=nil, data=nil)
          @Names = names
          @Data = data
        end

        def deserialize(params)
          @Names = params['Names']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              mongodbprocessitem_tmp = MongoDBProcessItem.new
              mongodbprocessitem_tmp.deserialize(i)
              @Data << mongodbprocessitem_tmp
            end
          end
        end
      end

      # MongoDB 产品库级空间对象项，描述单个数据库的空间使用统计信息。
      class MongoDBSchemaSpaceItem < TencentCloud::Common::AbstractModel
        # @param Db: <p>数据库名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Db: String
        # @param Timestamp: <p>数据采集时间戳（毫秒）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Timestamp: Integer
        # @param SizeOnDisk: <p>磁盘占用大小（字节）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SizeOnDisk: Integer
        # @param Size: <p>库级数据大小（字节）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Size: Integer
        # @param AvgObjSize: <p>库级平均文档大小（字节）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AvgObjSize: Integer
        # @param Count: <p>库级文档数量。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Count: Integer
        # @param StorageSize: <p>库级存储大小（字节）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageSize: Integer
        # @param TotalIndexSize: <p>库级索引总大小（字节）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalIndexSize: Integer
        # @param DataFree: <p>库级已分配未使用空间（字节）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataFree: Integer
        # @param FragRatio: <p>库级碎片率（百分比字符串）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FragRatio: String
        # @param FileReuseBytes: <p>库级可复用文件空间（字节）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileReuseBytes: Integer
        # @param DatabaseRatio: <p>库空间占比（百分比字符串）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseRatio: String

        attr_accessor :Db, :Timestamp, :SizeOnDisk, :Size, :AvgObjSize, :Count, :StorageSize, :TotalIndexSize, :DataFree, :FragRatio, :FileReuseBytes, :DatabaseRatio

        def initialize(db=nil, timestamp=nil, sizeondisk=nil, size=nil, avgobjsize=nil, count=nil, storagesize=nil, totalindexsize=nil, datafree=nil, fragratio=nil, filereusebytes=nil, databaseratio=nil)
          @Db = db
          @Timestamp = timestamp
          @SizeOnDisk = sizeondisk
          @Size = size
          @AvgObjSize = avgobjsize
          @Count = count
          @StorageSize = storagesize
          @TotalIndexSize = totalindexsize
          @DataFree = datafree
          @FragRatio = fragratio
          @FileReuseBytes = filereusebytes
          @DatabaseRatio = databaseratio
        end

        def deserialize(params)
          @Db = params['Db']
          @Timestamp = params['Timestamp']
          @SizeOnDisk = params['SizeOnDisk']
          @Size = params['Size']
          @AvgObjSize = params['AvgObjSize']
          @Count = params['Count']
          @StorageSize = params['StorageSize']
          @TotalIndexSize = params['TotalIndexSize']
          @DataFree = params['DataFree']
          @FragRatio = params['FragRatio']
          @FileReuseBytes = params['FileReuseBytes']
          @DatabaseRatio = params['DatabaseRatio']
        end
      end

      # MongoDB 产品表级（集合级）空间对象项，描述单个集合的空间使用统计信息。
      class MongoDBTableSpaceItem < TencentCloud::Common::AbstractModel
        # @param AppId: 应用 Id（AppId）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: Integer
        # @param InstanceId: 实例 Id。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceId: String
        # @param Db: 数据库名。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Db: String
        # @param Timestamp: 数据采集时间戳（毫秒）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Timestamp: Integer
        # @param SizeOnDisk: 磁盘占用大小（字节）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SizeOnDisk: Integer
        # @param Collection: 集合级空间使用明细。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Collection: :class:`Tencentcloud::Dbbrain.v20210527.models.MongoCollectionDetail`

        attr_accessor :AppId, :InstanceId, :Db, :Timestamp, :SizeOnDisk, :Collection

        def initialize(appid=nil, instanceid=nil, db=nil, timestamp=nil, sizeondisk=nil, collection=nil)
          @AppId = appid
          @InstanceId = instanceid
          @Db = db
          @Timestamp = timestamp
          @SizeOnDisk = sizeondisk
          @Collection = collection
        end

        def deserialize(params)
          @AppId = params['AppId']
          @InstanceId = params['InstanceId']
          @Db = params['Db']
          @Timestamp = params['Timestamp']
          @SizeOnDisk = params['SizeOnDisk']
          unless params['Collection'].nil?
            @Collection = MongoCollectionDetail.new
            @Collection.deserialize(params['Collection'])
          end
        end
      end

      # MongoDB 产品的会话列表结果。
      class MongodbProcessResult < TencentCloud::Common::AbstractModel
        # @param ProcessList: <p>会话列表数据。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessList: :class:`Tencentcloud::Dbbrain.v20210527.models.MongoDBProcessList`

        attr_accessor :ProcessList

        def initialize(processlist=nil)
          @ProcessList = processlist
        end

        def deserialize(params)
          unless params['ProcessList'].nil?
            @ProcessList = MongoDBProcessList.new
            @ProcessList.deserialize(params['ProcessList'])
          end
        end
      end

      # MongoDB 产品表空间数据对象。对应 V1 底层返回的顶层包装结构，包含集合级空间明细数组 SpaceSchemas 与外层采集时间戳 Timestamp。
      class MongodbSpaceObjectItem < TencentCloud::Common::AbstractModel
        # @param SpaceSchemas: <p>集合级空间明细数组。每项含顶层标识字段（AppId/InstanceId/Db/Timestamp/SizeOnDisk）与嵌套 Collection 明细。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SpaceSchemas: Array
        # @param Timestamp: <p>数据采集时间戳（秒）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Timestamp: Integer

        attr_accessor :SpaceSchemas, :Timestamp

        def initialize(spaceschemas=nil, timestamp=nil)
          @SpaceSchemas = spaceschemas
          @Timestamp = timestamp
        end

        def deserialize(params)
          unless params['SpaceSchemas'].nil?
            @SpaceSchemas = []
            params['SpaceSchemas'].each do |i|
              mongodbtablespaceitem_tmp = MongoDBTableSpaceItem.new
              mongodbtablespaceitem_tmp.deserialize(i)
              @SpaceSchemas << mongodbtablespaceitem_tmp
            end
          end
          @Timestamp = params['Timestamp']
        end
      end

      # 监控数据（浮点型）
      class MonitorFloatMetric < TencentCloud::Common::AbstractModel
        # @param Metric: 指标名称。
        # @type Metric: String
        # @param Unit: 指标单位。
        # @type Unit: String
        # @param Values: 指标值。
        # @type Values: Array

        attr_accessor :Metric, :Unit, :Values

        def initialize(metric=nil, unit=nil, values=nil)
          @Metric = metric
          @Unit = unit
          @Values = values
        end

        def deserialize(params)
          @Metric = params['Metric']
          @Unit = params['Unit']
          @Values = params['Values']
        end
      end

      # 单位时间间隔内的监控指标数据（浮点型）
      class MonitorFloatMetricSeriesData < TencentCloud::Common::AbstractModel
        # @param Series: 监控指标。
        # @type Series: Array
        # @param Timestamp: 监控指标对应的时间戳。
        # @type Timestamp: Array

        attr_accessor :Series, :Timestamp

        def initialize(series=nil, timestamp=nil)
          @Series = series
          @Timestamp = timestamp
        end

        def deserialize(params)
          unless params['Series'].nil?
            @Series = []
            params['Series'].each do |i|
              monitorfloatmetric_tmp = MonitorFloatMetric.new
              monitorfloatmetric_tmp.deserialize(i)
              @Series << monitorfloatmetric_tmp
            end
          end
          @Timestamp = params['Timestamp']
        end
      end

      # 监控数据
      class MonitorMetric < TencentCloud::Common::AbstractModel
        # @param Metric: 指标名称。
        # @type Metric: String
        # @param Unit: 指标单位。
        # @type Unit: String
        # @param Values: 指标值。
        # @type Values: Array

        attr_accessor :Metric, :Unit, :Values

        def initialize(metric=nil, unit=nil, values=nil)
          @Metric = metric
          @Unit = unit
          @Values = values
        end

        def deserialize(params)
          @Metric = params['Metric']
          @Unit = params['Unit']
          @Values = params['Values']
        end
      end

      # 单位时间间隔内的监控指标数据
      class MonitorMetricSeriesData < TencentCloud::Common::AbstractModel
        # @param Series: 监控指标。
        # @type Series: Array
        # @param Timestamp: 监控指标对应的时间戳。（精度：秒）
        # @type Timestamp: Array

        attr_accessor :Series, :Timestamp

        def initialize(series=nil, timestamp=nil)
          @Series = series
          @Timestamp = timestamp
        end

        def deserialize(params)
          unless params['Series'].nil?
            @Series = []
            params['Series'].each do |i|
              monitormetric_tmp = MonitorMetric.new
              monitormetric_tmp.deserialize(i)
              @Series << monitormetric_tmp
            end
          end
          @Timestamp = params['Timestamp']
        end
      end

      # 关系型数据库线程
      class MySqlProcess < TencentCloud::Common::AbstractModel
        # @param ID: 线程ID。
        # @type ID: String
        # @param User: 线程的操作账号名。
        # @type User: String
        # @param Host: 线程的操作主机地址。
        # @type Host: String
        # @param DB: 线程的操作数据库。
        # @type DB: String
        # @param State: 线程的操作状态。包含以下枚举值：Sending data​-线程正在处理查询结果， ​Sorting result​-线程正在对查询结果进行排序​，Creating tmp table​-线程正在创建临时表，Altering table​-线程正在执行表结构变更，Updating-线程执行更新中。
        # @type State: String
        # @param Command: 线程的执行类型。包含以下枚举值：Sleep-线程处于空闲状态，Query-线程正在执行一个查询，Connect-从服务器连接到主服务器，Execute-线程正在执行预处理语句。
        # @type Command: String
        # @param Time: 线程的操作时长，单位秒。
        # @type Time: String
        # @param Info: 线程的操作语句。
        # @type Info: String
        # @param SqlType: sql类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlType: String

        attr_accessor :ID, :User, :Host, :DB, :State, :Command, :Time, :Info, :SqlType

        def initialize(id=nil, user=nil, host=nil, db=nil, state=nil, command=nil, time=nil, info=nil, sqltype=nil)
          @ID = id
          @User = user
          @Host = host
          @DB = db
          @State = state
          @Command = command
          @Time = time
          @Info = info
          @SqlType = sqltype
        end

        def deserialize(params)
          @ID = params['ID']
          @User = params['User']
          @Host = params['Host']
          @DB = params['DB']
          @State = params['State']
          @Command = params['Command']
          @Time = params['Time']
          @Info = params['Info']
          @SqlType = params['SqlType']
        end
      end

      # MySQL 系列产品单个会话项。
      class MySqlProcessItem < TencentCloud::Common::AbstractModel
        # @param ID: <p>线程ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ID: String
        # @param User: <p>线程的操作账号名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type User: String
        # @param Host: <p>线程的操作主机地址。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Host: String
        # @param DB: <p>线程的操作数据库。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DB: String
        # @param State: <p>线程的操作状态。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type State: String
        # @param Command: <p>线程的执行类型。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Command: String
        # @param Time: <p>线程的操作时长，单位秒。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Time: String
        # @param Info: <p>线程的操作语句。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Info: String
        # @param SqlType: <p>SQL 类型。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlType: String
        # @param NodeId: <p>节点ID（仅 TDStore 产品返回）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeId: String

        attr_accessor :ID, :User, :Host, :DB, :State, :Command, :Time, :Info, :SqlType, :NodeId

        def initialize(id=nil, user=nil, host=nil, db=nil, state=nil, command=nil, time=nil, info=nil, sqltype=nil, nodeid=nil)
          @ID = id
          @User = user
          @Host = host
          @DB = db
          @State = state
          @Command = command
          @Time = time
          @Info = info
          @SqlType = sqltype
          @NodeId = nodeid
        end

        def deserialize(params)
          @ID = params['ID']
          @User = params['User']
          @Host = params['Host']
          @DB = params['DB']
          @State = params['State']
          @Command = params['Command']
          @Time = params['Time']
          @Info = params['Info']
          @SqlType = params['SqlType']
          @NodeId = params['NodeId']
        end
      end

      # MySQL 系列产品（mysql/cynosdb/tdstore/dcdb/mariadb）的会话列表结果。
      class MysqlProcessResult < TencentCloud::Common::AbstractModel
        # @param ProcessList: <p>实时线程列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessList: Array
        # @param Statistics: <p>SQL 会话统计信息。仅当请求参数中包含 StatDimensions 时可能返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Statistics: Array
        # @param ProcessStatistics: <p>会话统计信息（仅在请求中 Statistics=true 时返回）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessStatistics: :class:`Tencentcloud::Dbbrain.v20210527.models.ProcessStatistics`

        attr_accessor :ProcessList, :Statistics, :ProcessStatistics

        def initialize(processlist=nil, statistics=nil, processstatistics=nil)
          @ProcessList = processlist
          @Statistics = statistics
          @ProcessStatistics = processstatistics
        end

        def deserialize(params)
          unless params['ProcessList'].nil?
            @ProcessList = []
            params['ProcessList'].each do |i|
              mysqlprocessitem_tmp = MySqlProcessItem.new
              mysqlprocessitem_tmp.deserialize(i)
              @ProcessList << mysqlprocessitem_tmp
            end
          end
          unless params['Statistics'].nil?
            @Statistics = []
            params['Statistics'].each do |i|
              processstatisticinfo_tmp = ProcessStatisticInfo.new
              processstatisticinfo_tmp.deserialize(i)
              @Statistics << processstatisticinfo_tmp
            end
          end
          unless params['ProcessStatistics'].nil?
            @ProcessStatistics = ProcessStatistics.new
            @ProcessStatistics.deserialize(params['ProcessStatistics'])
          end
        end
      end

      # MySQL 系列产品空间对象项（单表明细）。
      class MysqlSpaceObjectItem < TencentCloud::Common::AbstractModel
        # @param TableSchema: <p>数据库名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableSchema: String
        # @param TableName: <p>表名（Level=TABLE时返回）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableName: String
        # @param Engine: <p>存储引擎（Level=TABLE时返回）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Engine: String
        # @param TableStatus: <p>表状态（仅单表查询 DescribeTableSpaceDataV2 返回；取值：-1 表示库表最新一次采集不到或实例超限不拉取，0 正在拉取，1 拉取完成；该字段仅针对实例级别）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableStatus: Integer
        # @param TableRows: <p>行数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableRows: Integer
        # @param TotalLength: <p>总使用空间（MB）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalLength: Float
        # @param DataLength: <p>数据空间（MB）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataLength: Float
        # @param IndexLength: <p>索引空间（MB）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexLength: Float
        # @param DataFree: <p>碎片空间（MB）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataFree: Float
        # @param FragRatio: <p>碎片率（%）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FragRatio: Float
        # @param PhysicalFileSize: <p>物理文件大小（MB）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PhysicalFileSize: Float

        attr_accessor :TableSchema, :TableName, :Engine, :TableStatus, :TableRows, :TotalLength, :DataLength, :IndexLength, :DataFree, :FragRatio, :PhysicalFileSize

        def initialize(tableschema=nil, tablename=nil, engine=nil, tablestatus=nil, tablerows=nil, totallength=nil, datalength=nil, indexlength=nil, datafree=nil, fragratio=nil, physicalfilesize=nil)
          @TableSchema = tableschema
          @TableName = tablename
          @Engine = engine
          @TableStatus = tablestatus
          @TableRows = tablerows
          @TotalLength = totallength
          @DataLength = datalength
          @IndexLength = indexlength
          @DataFree = datafree
          @FragRatio = fragratio
          @PhysicalFileSize = physicalfilesize
        end

        def deserialize(params)
          @TableSchema = params['TableSchema']
          @TableName = params['TableName']
          @Engine = params['Engine']
          @TableStatus = params['TableStatus']
          @TableRows = params['TableRows']
          @TotalLength = params['TotalLength']
          @DataLength = params['DataLength']
          @IndexLength = params['IndexLength']
          @DataFree = params['DataFree']
          @FragRatio = params['FragRatio']
          @PhysicalFileSize = params['PhysicalFileSize']
        end
      end

      # 节点维度的会话统计项（仅 TDStore 产品返回）。
      class NodeStatItem < TencentCloud::Common::AbstractModel
        # @param NodeId: <p>节点ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeId: String
        # @param Count: <p>总数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Count: Integer
        # @param Running: <p>活跃数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Running: Integer

        attr_accessor :NodeId, :Count, :Running

        def initialize(nodeid=nil, count=nil, running=nil)
          @NodeId = nodeid
          @Count = count
          @Running = running
        end

        def deserialize(params)
          @NodeId = params['NodeId']
          @Count = params['Count']
          @Running = params['Running']
        end
      end

      # OpenAuditService请求参数结构体
      class OpenAuditServiceRequest < TencentCloud::Common::AbstractModel
        # @param Product: 服务产品类型，支持值包括： "dcdb" - 云数据库 Tdsql， "mariadb" - 云数据库 MariaDB。
        # @type Product: String
        # @param NodeRequestType: 与Product保持一致。如："dcdb" ,"mariadb"。
        # @type NodeRequestType: String
        # @param InstanceId: 实例ID。
        # @type InstanceId: String
        # @param LogExpireDay: 日志保存总时长，只能是7,30,90,180,365,1095,1825。
        # @type LogExpireDay: Integer
        # @param HotLogExpireDay: 高频日志保存时长，只能是7,30,90,180,365,1095,1825。
        # @type HotLogExpireDay: Integer

        attr_accessor :Product, :NodeRequestType, :InstanceId, :LogExpireDay, :HotLogExpireDay

        def initialize(product=nil, noderequesttype=nil, instanceid=nil, logexpireday=nil, hotlogexpireday=nil)
          @Product = product
          @NodeRequestType = noderequesttype
          @InstanceId = instanceid
          @LogExpireDay = logexpireday
          @HotLogExpireDay = hotlogexpireday
        end

        def deserialize(params)
          @Product = params['Product']
          @NodeRequestType = params['NodeRequestType']
          @InstanceId = params['InstanceId']
          @LogExpireDay = params['LogExpireDay']
          @HotLogExpireDay = params['HotLogExpireDay']
        end
      end

      # OpenAuditService返回参数结构体
      class OpenAuditServiceResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: taskId 为0表示开通审计成功，否则开通失败
        # @type TaskId: Integer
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

      # 持有该锁资源的进程列表（死锁环的持有边）。
      class OwnerItem < TencentCloud::Common::AbstractModel
        # @param Mode: <p>锁模式。常见值：X（排他）/ U（更新）/ S（共享）/ IX / IU / RangeS-U / RangeX-X 等。</p>
        # @type Mode: String
        # @param ExecutionContextId: <p>该边对应进程的并行执行子线程 ID。</p>
        # @type ExecutionContextId: Integer
        # @param ProcessId: <p>SQL Server 引擎内的进程指针，例如 process260256c7468。与 Resources.Owners/Waiters.ProcessId 拼接死锁环。partial 事件为 null。</p>
        # @type ProcessId: String
        # @param SessionId: <p>SQL Server 会话 ID。日志排查主键。</p>
        # @type SessionId: Integer

        attr_accessor :Mode, :ExecutionContextId, :ProcessId, :SessionId

        def initialize(mode=nil, executioncontextid=nil, processid=nil, sessionid=nil)
          @Mode = mode
          @ExecutionContextId = executioncontextid
          @ProcessId = processid
          @SessionId = sessionid
        end

        def deserialize(params)
          @Mode = params['Mode']
          @ExecutionContextId = params['ExecutionContextId']
          @ProcessId = params['ProcessId']
          @SessionId = params['SessionId']
        end
      end

      # PostgreSQL 单个会话详情，列名全大写（对齐 v1 handler upperNames）。
      class PostgresProcessItem < TencentCloud::Common::AbstractModel
        # @param PID: <p>进程ID（后端进程 pid）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PID: String
        # @param Host: <p>客户端 IP。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Host: String
        # @param ClientPort: <p>客户端端口。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClientPort: String
        # @param DB: <p>数据库名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DB: String
        # @param User: <p>用户名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type User: String
        # @param Info: <p>SQL 语句。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Info: String
        # @param AppName: <p>应用名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppName: String
        # @param StatementStart: <p>语句开始时间。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StatementStart: String
        # @param State: <p>会话状态。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type State: String
        # @param SqlId: <p>SQL ID（模板 ID）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlId: String
        # @param TimeSec: <p>运行时间，单位秒。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeSec: String

        attr_accessor :PID, :Host, :ClientPort, :DB, :User, :Info, :AppName, :StatementStart, :State, :SqlId, :TimeSec

        def initialize(pid=nil, host=nil, clientport=nil, db=nil, user=nil, info=nil, appname=nil, statementstart=nil, state=nil, sqlid=nil, timesec=nil)
          @PID = pid
          @Host = host
          @ClientPort = clientport
          @DB = db
          @User = user
          @Info = info
          @AppName = appname
          @StatementStart = statementstart
          @State = state
          @SqlId = sqlid
          @TimeSec = timesec
        end

        def deserialize(params)
          @PID = params['PID']
          @Host = params['Host']
          @ClientPort = params['ClientPort']
          @DB = params['DB']
          @User = params['User']
          @Info = params['Info']
          @AppName = params['AppName']
          @StatementStart = params['StatementStart']
          @State = params['State']
          @SqlId = params['SqlId']
          @TimeSec = params['TimeSec']
        end
      end

      # PostgreSQL 会话列表数据结构：{"Names":[...], "Data":[{...}, ...]}。
      class PostgresProcessList < TencentCloud::Common::AbstractModel
        # @param Names: <p>列名字段。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Names: Array
        # @param Data: <p>接口返回数据详情。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array

        attr_accessor :Names, :Data

        def initialize(names=nil, data=nil)
          @Names = names
          @Data = data
        end

        def deserialize(params)
          @Names = params['Names']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              postgresprocessitem_tmp = PostgresProcessItem.new
              postgresprocessitem_tmp.deserialize(i)
              @Data << postgresprocessitem_tmp
            end
          end
        end
      end

      # PostgreSQL 产品的会话列表结果。
      class PostgresProcessResult < TencentCloud::Common::AbstractModel
        # @param ProcessList: <p>会话列表数据。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessList: :class:`Tencentcloud::Dbbrain.v20210527.models.PostgresProcessList`
        # @param ProcessStatistics: <p>会话统计信息（仅在请求中 Statistics=true 时返回）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessStatistics: :class:`Tencentcloud::Dbbrain.v20210527.models.ProcessStatistics`

        attr_accessor :ProcessList, :ProcessStatistics

        def initialize(processlist=nil, processstatistics=nil)
          @ProcessList = processlist
          @ProcessStatistics = processstatistics
        end

        def deserialize(params)
          unless params['ProcessList'].nil?
            @ProcessList = PostgresProcessList.new
            @ProcessList.deserialize(params['ProcessList'])
          end
          unless params['ProcessStatistics'].nil?
            @ProcessStatistics = ProcessStatistics.new
            @ProcessStatistics.deserialize(params['ProcessStatistics'])
          end
        end
      end

      # PostgreSQL 产品空间对象项（单表明细）。字段语义与 MySQL 不同：使用 pg_relation_size / pg_total_relation_size 等 PG 特有指标。
      class PostgresSpaceObjectItem < TencentCloud::Common::AbstractModel
        # @param TableCatalog: <p>数据库名（PostgreSQL 顶层 catalog）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableCatalog: String
        # @param TableSchema: <p>Schema 名（Level=TABLE 时返回）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableSchema: String
        # @param TableName: <p>表名（Level=TABLE 时返回）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableName: String
        # @param TableStatus: <p>表状态（仅单表查询 DescribeTableSpaceDataV2 返回；取值：-1 表示库表最新一次采集不到或实例超限不拉取，0 正在拉取，1 拉取完成；该字段仅针对实例级别）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableStatus: Integer
        # @param RelationSize: <p>表本身大小（MB），对应 pg_relation_size。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RelationSize: Float
        # @param TableSize: <p>表数据大小（MB），含 TOAST 但不含索引，对应 pg_table_size。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableSize: Float
        # @param IndexSize: <p>索引大小（MB），对应 pg_indexes_size。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexSize: Float
        # @param TotalRelationSize: <p>总大小（MB），含数据、索引、TOAST，对应 pg_total_relation_size。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalRelationSize: Float
        # @param TableBloat: <p>表膨胀率（PostgreSQL 特有指标）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableBloat: Float
        # @param TableRows: <p>表行数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableRows: Integer

        attr_accessor :TableCatalog, :TableSchema, :TableName, :TableStatus, :RelationSize, :TableSize, :IndexSize, :TotalRelationSize, :TableBloat, :TableRows

        def initialize(tablecatalog=nil, tableschema=nil, tablename=nil, tablestatus=nil, relationsize=nil, tablesize=nil, indexsize=nil, totalrelationsize=nil, tablebloat=nil, tablerows=nil)
          @TableCatalog = tablecatalog
          @TableSchema = tableschema
          @TableName = tablename
          @TableStatus = tablestatus
          @RelationSize = relationsize
          @TableSize = tablesize
          @IndexSize = indexsize
          @TotalRelationSize = totalrelationsize
          @TableBloat = tablebloat
          @TableRows = tablerows
        end

        def deserialize(params)
          @TableCatalog = params['TableCatalog']
          @TableSchema = params['TableSchema']
          @TableName = params['TableName']
          @TableStatus = params['TableStatus']
          @RelationSize = params['RelationSize']
          @TableSize = params['TableSize']
          @IndexSize = params['IndexSize']
          @TotalRelationSize = params['TotalRelationSize']
          @TableBloat = params['TableBloat']
          @TableRows = params['TableRows']
        end
      end

      # 实时会话详情。
      class Process < TencentCloud::Common::AbstractModel
        # @param Id: 会话 ID。
        # @type Id: Integer
        # @param Address: 访问来源，IP 地址和端口号。
        # 格式：IP:Port
        # @type Address: String
        # @param FileDescriptor: 文件描述符。
        # @type FileDescriptor: Integer
        # @param Name: 会话名称，使用 CLIENT SETNAME 命令设置。
        # @type Name: String
        # @param LastCommand: 最后一次执行的命令。
        # @type LastCommand: String
        # @param Age: 会话存活时间，单位：秒。
        # @type Age: Integer
        # @param Idle: 最后一次执行命令后空闲的时间，单位：秒。
        # @type Idle: Integer
        # @param ProxyId: 会话所属的 Proxy节点 ID。
        # @type ProxyId: String

        attr_accessor :Id, :Address, :FileDescriptor, :Name, :LastCommand, :Age, :Idle, :ProxyId

        def initialize(id=nil, address=nil, filedescriptor=nil, name=nil, lastcommand=nil, age=nil, idle=nil, proxyid=nil)
          @Id = id
          @Address = address
          @FileDescriptor = filedescriptor
          @Name = name
          @LastCommand = lastcommand
          @Age = age
          @Idle = idle
          @ProxyId = proxyid
        end

        def deserialize(params)
          @Id = params['Id']
          @Address = params['Address']
          @FileDescriptor = params['FileDescriptor']
          @Name = params['Name']
          @LastCommand = params['LastCommand']
          @Age = params['Age']
          @Idle = params['Idle']
          @ProxyId = params['ProxyId']
        end
      end

      # 实时会话统计详情。
      class ProcessStatistic < TencentCloud::Common::AbstractModel
        # @param Items: 会话详情数组。
        # @type Items: Array
        # @param AllConnSum: 总连接数。
        # @type AllConnSum: Integer
        # @param ActiveConnSum: 总活跃连接数。
        # @type ActiveConnSum: Integer

        attr_accessor :Items, :AllConnSum, :ActiveConnSum

        def initialize(items=nil, allconnsum=nil, activeconnsum=nil)
          @Items = items
          @AllConnSum = allconnsum
          @ActiveConnSum = activeconnsum
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              sessionitem_tmp = SessionItem.new
              sessionitem_tmp.deserialize(i)
              @Items << sessionitem_tmp
            end
          end
          @AllConnSum = params['AllConnSum']
          @ActiveConnSum = params['ActiveConnSum']
        end
      end

      # 会话统计信息（按指定维度聚合，维度值由 Dimension 字段标识，如 SqlTag）。
      class ProcessStatisticInfo < TencentCloud::Common::AbstractModel
        # @param Dimension: <p>统计分析的维度，如 SqlTag。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Dimension: String
        # @param Data: <p>统计分析的维度下的统计数据详情。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array

        attr_accessor :Dimension, :Data

        def initialize(dimension=nil, data=nil)
          @Dimension = dimension
          @Data = data
        end

        def deserialize(params)
          @Dimension = params['Dimension']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              statisticdatainfo_tmp = StatisticDataInfo.new
              statisticdatainfo_tmp.deserialize(i)
              @Data << statisticdatainfo_tmp
            end
          end
        end
      end

      # 会话统计信息（仅在请求 Statistics=true 时返回）。按 User/Host/DB/SqlTpl/Node 维度返回。
      class ProcessStatistics < TencentCloud::Common::AbstractModel
        # @param UserStatistics: <p>按用户维度的统计列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserStatistics: Array
        # @param HostStatistics: <p>按主机维度的统计列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HostStatistics: Array
        # @param DBStatistics: <p>按数据库维度的统计列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DBStatistics: Array
        # @param SqlTplStatistics: <p>按SQL模板维度的统计列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlTplStatistics: Array
        # @param NodeStatistics: <p>按节点维度的统计列表（仅TDStore产品返回）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeStatistics: Array

        attr_accessor :UserStatistics, :HostStatistics, :DBStatistics, :SqlTplStatistics, :NodeStatistics

        def initialize(userstatistics=nil, hoststatistics=nil, dbstatistics=nil, sqltplstatistics=nil, nodestatistics=nil)
          @UserStatistics = userstatistics
          @HostStatistics = hoststatistics
          @DBStatistics = dbstatistics
          @SqlTplStatistics = sqltplstatistics
          @NodeStatistics = nodestatistics
        end

        def deserialize(params)
          unless params['UserStatistics'].nil?
            @UserStatistics = []
            params['UserStatistics'].each do |i|
              statitem_tmp = StatItem.new
              statitem_tmp.deserialize(i)
              @UserStatistics << statitem_tmp
            end
          end
          unless params['HostStatistics'].nil?
            @HostStatistics = []
            params['HostStatistics'].each do |i|
              statitem_tmp = StatItem.new
              statitem_tmp.deserialize(i)
              @HostStatistics << statitem_tmp
            end
          end
          unless params['DBStatistics'].nil?
            @DBStatistics = []
            params['DBStatistics'].each do |i|
              statitem_tmp = StatItem.new
              statitem_tmp.deserialize(i)
              @DBStatistics << statitem_tmp
            end
          end
          unless params['SqlTplStatistics'].nil?
            @SqlTplStatistics = []
            params['SqlTplStatistics'].each do |i|
              sqltplstatitem_tmp = SqlTplStatItem.new
              sqltplstatitem_tmp.deserialize(i)
              @SqlTplStatistics << sqltplstatitem_tmp
            end
          end
          unless params['NodeStatistics'].nil?
            @NodeStatistics = []
            params['NodeStatistics'].each do |i|
              nodestatitem_tmp = NodeStatItem.new
              nodestatitem_tmp.deserialize(i)
              @NodeStatistics << nodestatitem_tmp
            end
          end
        end
      end

      # 用户配置的信息
      class ProfileInfo < TencentCloud::Common::AbstractModel
        # @param Language: 语言类型, 包含“zh”-中文，“en”-英文。
        # @type Language: String
        # @param MailConfiguration: 邮件模板的内容。
        # @type MailConfiguration: :class:`Tencentcloud::Dbbrain.v20210527.models.MailConfiguration`

        attr_accessor :Language, :MailConfiguration

        def initialize(language=nil, mailconfiguration=nil)
          @Language = language
          @MailConfiguration = mailconfiguration
        end

        def deserialize(params)
          @Language = params['Language']
          unless params['MailConfiguration'].nil?
            @MailConfiguration = MailConfiguration.new
            @MailConfiguration.deserialize(params['MailConfiguration'])
          end
        end
      end

      # 接收组信息
      class ReceiveInfo < TencentCloud::Common::AbstractModel
        # @param ReceiveGroup: 接收组
        # @type ReceiveGroup: Array
        # @param EndReceiveTime: 最后接收时间，格式: "HH:mm:ss"
        # @type EndReceiveTime: String
        # @param ReceiveName: 接收名
        # @type ReceiveName: String
        # @param SendChannel: 推送渠道
        # @type SendChannel: Array
        # @param StartReceiveTime: 开始时间，格式: "HH:mm:ss"
        # @type StartReceiveTime: String
        # @param ReceiveUin: 接收用户列表
        # @type ReceiveUin: Array

        attr_accessor :ReceiveGroup, :EndReceiveTime, :ReceiveName, :SendChannel, :StartReceiveTime, :ReceiveUin

        def initialize(receivegroup=nil, endreceivetime=nil, receivename=nil, sendchannel=nil, startreceivetime=nil, receiveuin=nil)
          @ReceiveGroup = receivegroup
          @EndReceiveTime = endreceivetime
          @ReceiveName = receivename
          @SendChannel = sendchannel
          @StartReceiveTime = startreceivetime
          @ReceiveUin = receiveuin
        end

        def deserialize(params)
          @ReceiveGroup = params['ReceiveGroup']
          @EndReceiveTime = params['EndReceiveTime']
          @ReceiveName = params['ReceiveName']
          @SendChannel = params['SendChannel']
          @StartReceiveTime = params['StartReceiveTime']
          unless params['ReceiveUin'].nil?
            @ReceiveUin = []
            params['ReceiveUin'].each do |i|
              receiveuin_tmp = ReceiveUin.new
              receiveuin_tmp.deserialize(i)
              @ReceiveUin << receiveuin_tmp
            end
          end
        end
      end

      # 接收用户
      class ReceiveUin < TencentCloud::Common::AbstractModel
        # @param UinName: 用户名
        # @type UinName: String
        # @param Uin: 用户id
        # @type Uin: String

        attr_accessor :UinName, :Uin

        def initialize(uinname=nil, uin=nil)
          @UinName = uinname
          @Uin = uin
        end

        def deserialize(params)
          @UinName = params['UinName']
          @Uin = params['Uin']
        end
      end

      # Redis大Key分析任务详情。
      class RedisBigKeyTask < TencentCloud::Common::AbstractModel
        # @param AsyncRequestId: 异步任务请求 ID。
        # @type AsyncRequestId: Integer
        # @param CreateTime: 任务创建时间。
        # @type CreateTime: String
        # @param StartTime: 任务开始时间。
        # @type StartTime: String
        # @param EndTime: 任务结束时间。
        # @type EndTime: String
        # @param TaskStatus: 任务状态。
        # @type TaskStatus: String
        # @param Progress: 任务执行进度。
        # @type Progress: Integer
        # @param ShardIds: 任务包含的分片节点序号列表。
        # @type ShardIds: Array

        attr_accessor :AsyncRequestId, :CreateTime, :StartTime, :EndTime, :TaskStatus, :Progress, :ShardIds

        def initialize(asyncrequestid=nil, createtime=nil, starttime=nil, endtime=nil, taskstatus=nil, progress=nil, shardids=nil)
          @AsyncRequestId = asyncrequestid
          @CreateTime = createtime
          @StartTime = starttime
          @EndTime = endtime
          @TaskStatus = taskstatus
          @Progress = progress
          @ShardIds = shardids
        end

        def deserialize(params)
          @AsyncRequestId = params['AsyncRequestId']
          @CreateTime = params['CreateTime']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @TaskStatus = params['TaskStatus']
          @Progress = params['Progress']
          @ShardIds = params['ShardIds']
        end
      end

      # redis访问命令详情
      class RedisCmdInfo < TencentCloud::Common::AbstractModel
        # @param Cmd: redis命令
        # @type Cmd: String
        # @param Count: 命令次数
        # @type Count: Integer

        attr_accessor :Cmd, :Count

        def initialize(cmd=nil, count=nil)
          @Cmd = cmd
          @Count = count
        end

        def deserialize(params)
          @Cmd = params['Cmd']
          @Count = params['Count']
        end
      end

      # redis命令cost详情
      class RedisCostCmd < TencentCloud::Common::AbstractModel
        # @param Cmd: 命令
        # @type Cmd: String
        # @param MaxCost: 最大cost
        # @type MaxCost: Integer

        attr_accessor :Cmd, :MaxCost

        def initialize(cmd=nil, maxcost=nil)
          @Cmd = cmd
          @MaxCost = maxcost
        end

        def deserialize(params)
          @Cmd = params['Cmd']
          @MaxCost = params['MaxCost']
        end
      end

      # Redis全量Key的聚合信息。
      class RedisGlobalKeyInfo < TencentCloud::Common::AbstractModel
        # @param Capacity: 占用内存大小，单位Byte。
        # @type Capacity: Integer
        # @param Count: Key个数。
        # @type Count: Integer
        # @param RangeMax: 剩余过期时间范围的结束时间，当小于0时，代表已过期时间，单位：小时。当RangeMin与RangeMax同时为空时，代表未设置过期时间。当RangeMax为空时，代表剩余过期时间大于等于RangeMin小时。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RangeMax: Integer
        # @param RangeMin: 剩余过期时间范围的起始时间，当小于0时，代表已过期时间，单位：小时。当RangeMin与RangeMax同时为空时，代表未设置过期时间。当RangeMin为空时，代表已过期。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RangeMin: Integer

        attr_accessor :Capacity, :Count, :RangeMax, :RangeMin

        def initialize(capacity=nil, count=nil, rangemax=nil, rangemin=nil)
          @Capacity = capacity
          @Count = count
          @RangeMax = rangemax
          @RangeMin = rangemin
        end

        def deserialize(params)
          @Capacity = params['Capacity']
          @Count = params['Count']
          @RangeMax = params['RangeMax']
          @RangeMin = params['RangeMin']
        end
      end

      # Redis实例内存配置参数
      class RedisInstanceConf < TencentCloud::Common::AbstractModel
        # @param ReplicasNum: 副本数量
        # @type ReplicasNum: String
        # @param ShardNum: 分片数量
        # @type ShardNum: String
        # @param ShardSize: 分片内存大小，单位MB
        # @type ShardSize: String

        attr_accessor :ReplicasNum, :ShardNum, :ShardSize

        def initialize(replicasnum=nil, shardnum=nil, shardsize=nil)
          @ReplicasNum = replicasnum
          @ShardNum = shardnum
          @ShardSize = shardsize
        end

        def deserialize(params)
          @ReplicasNum = params['ReplicasNum']
          @ShardNum = params['ShardNum']
          @ShardSize = params['ShardSize']
        end
      end

      # redis key的内存占用等信息。
      class RedisKeySpaceData < TencentCloud::Common::AbstractModel
        # @param Key: key名。
        # @type Key: String
        # @param Type: key类型。
        # @type Type: String
        # @param Encoding: key编码方式。包括 int、string、linkedlist、hashtable、skiplist、zipmap、ziplist、intset、quicklist、listpack。
        # @type Encoding: String
        # @param ExpireTime: key过期时间戳（毫秒），0代表未设置过期时间。
        # @type ExpireTime: Integer
        # @param Length: key内存大小，单位Byte。
        # @type Length: Integer
        # @param ItemCount: 元素个数。
        # @type ItemCount: Integer
        # @param MaxElementSize: 最大元素长度。
        # @type MaxElementSize: Integer
        # @param AveElementSize: 平均元素长度。
        # @type AveElementSize: Integer
        # @param ShardId: 所属分片序号。
        # @type ShardId: String
        # @param Db: key所属数据库编号。
        # @type Db: Integer

        attr_accessor :Key, :Type, :Encoding, :ExpireTime, :Length, :ItemCount, :MaxElementSize, :AveElementSize, :ShardId, :Db

        def initialize(key=nil, type=nil, encoding=nil, expiretime=nil, length=nil, itemcount=nil, maxelementsize=nil, aveelementsize=nil, shardid=nil, db=nil)
          @Key = key
          @Type = type
          @Encoding = encoding
          @ExpireTime = expiretime
          @Length = length
          @ItemCount = itemcount
          @MaxElementSize = maxelementsize
          @AveElementSize = aveelementsize
          @ShardId = shardid
          @Db = db
        end

        def deserialize(params)
          @Key = params['Key']
          @Type = params['Type']
          @Encoding = params['Encoding']
          @ExpireTime = params['ExpireTime']
          @Length = params['Length']
          @ItemCount = params['ItemCount']
          @MaxElementSize = params['MaxElementSize']
          @AveElementSize = params['AveElementSize']
          @ShardId = params['ShardId']
          @Db = params['Db']
        end
      end

      # Redis  DescribeMetricTopProxies 接口返回数据
      class RedisMetricTopProxiesData < TencentCloud::Common::AbstractModel
        # @param Host: host
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Host: String
        # @param InstanceProxyId: Proxy Id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceProxyId: String
        # @param Port: 端口
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Port: Integer
        # @param Value: 最新的值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: Float
        # @param Timestamp: 时间（秒）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Timestamp: Array
        # @param Series: 序列数据
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Series: Array

        attr_accessor :Host, :InstanceProxyId, :Port, :Value, :Timestamp, :Series

        def initialize(host=nil, instanceproxyid=nil, port=nil, value=nil, timestamp=nil, series=nil)
          @Host = host
          @InstanceProxyId = instanceproxyid
          @Port = port
          @Value = value
          @Timestamp = timestamp
          @Series = series
        end

        def deserialize(params)
          @Host = params['Host']
          @InstanceProxyId = params['InstanceProxyId']
          @Port = params['Port']
          @Value = params['Value']
          @Timestamp = params['Timestamp']
          unless params['Series'].nil?
            @Series = []
            params['Series'].each do |i|
              monitorfloatmetric_tmp = MonitorFloatMetric.new
              monitorfloatmetric_tmp.deserialize(i)
              @Series << monitorfloatmetric_tmp
            end
          end
        end
      end

      # redis key前缀空间信息
      class RedisPreKeySpaceData < TencentCloud::Common::AbstractModel
        # @param AveElementSize: 平均元素长度。
        # @type AveElementSize: Integer
        # @param Length: 总占用内存（Byte）。
        # @type Length: Integer
        # @param KeyPreIndex: key前缀。
        # @type KeyPreIndex: String
        # @param ItemCount: 元素数量。
        # @type ItemCount: Integer
        # @param Count: key个数。
        # @type Count: Integer
        # @param MaxElementSize: 最大元素长度。
        # @type MaxElementSize: Integer

        attr_accessor :AveElementSize, :Length, :KeyPreIndex, :ItemCount, :Count, :MaxElementSize

        def initialize(aveelementsize=nil, length=nil, keypreindex=nil, itemcount=nil, count=nil, maxelementsize=nil)
          @AveElementSize = aveelementsize
          @Length = length
          @KeyPreIndex = keypreindex
          @ItemCount = itemcount
          @Count = count
          @MaxElementSize = maxelementsize
        end

        def deserialize(params)
          @AveElementSize = params['AveElementSize']
          @Length = params['Length']
          @KeyPreIndex = params['KeyPreIndex']
          @ItemCount = params['ItemCount']
          @Count = params['Count']
          @MaxElementSize = params['MaxElementSize']
        end
      end

      # Redis 单个会话详情。ProxyId 与 NodeId 二选一：proxy 模式下返回 ProxyId，直连模式下返回 NodeId。
      class RedisProcessItem < TencentCloud::Common::AbstractModel
        # @param Id: <p>会话 ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: Integer
        # @param Address: <p>访问来源，IP 地址和端口号。格式：IP:Port。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Address: String
        # @param FileDescriptor: <p>文件描述符。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileDescriptor: Integer
        # @param Name: <p>会话名称，使用 CLIENT SETNAME 命令设置。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param LastCommand: <p>最后一次执行的命令。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastCommand: String
        # @param Age: <p>会话存活时间，单位：秒。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Age: Integer
        # @param Idle: <p>最后一次执行命令后空闲的时间，单位：秒。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Idle: Integer
        # @param ProxyId: <p>会话所属的 Proxy 节点 ID（仅在 proxy 模式下返回）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProxyId: String
        # @param NodeId: <p>会话所属的 Node 节点 ID（仅在直连模式下返回）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeId: String

        attr_accessor :Id, :Address, :FileDescriptor, :Name, :LastCommand, :Age, :Idle, :ProxyId, :NodeId

        def initialize(id=nil, address=nil, filedescriptor=nil, name=nil, lastcommand=nil, age=nil, idle=nil, proxyid=nil, nodeid=nil)
          @Id = id
          @Address = address
          @FileDescriptor = filedescriptor
          @Name = name
          @LastCommand = lastcommand
          @Age = age
          @Idle = idle
          @ProxyId = proxyid
          @NodeId = nodeid
        end

        def deserialize(params)
          @Id = params['Id']
          @Address = params['Address']
          @FileDescriptor = params['FileDescriptor']
          @Name = params['Name']
          @LastCommand = params['LastCommand']
          @Age = params['Age']
          @Idle = params['Idle']
          @ProxyId = params['ProxyId']
          @NodeId = params['NodeId']
        end
      end

      # Redis 产品的会话列表结果。Proxy 模式返回 Processes + ProxyCount；直连模式返回 Processes + NodeCount。
      class RedisProcessResult < TencentCloud::Common::AbstractModel
        # @param Processes: <p>实时会话详情列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Processes: Array
        # @param ProxyCount: <p>该实例的 Proxy 节点数量，可用于分页查询（仅在 proxy 模式下返回）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProxyCount: Integer
        # @param NodeCount: <p>该实例的 Node 节点数量，可用于分页查询（仅在直连模式下返回）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeCount: Integer

        attr_accessor :Processes, :ProxyCount, :NodeCount

        def initialize(processes=nil, proxycount=nil, nodecount=nil)
          @Processes = processes
          @ProxyCount = proxycount
          @NodeCount = nodecount
        end

        def deserialize(params)
          unless params['Processes'].nil?
            @Processes = []
            params['Processes'].each do |i|
              redisprocessitem_tmp = RedisProcessItem.new
              redisprocessitem_tmp.deserialize(i)
              @Processes << redisprocessitem_tmp
            end
          end
          @ProxyCount = params['ProxyCount']
          @NodeCount = params['NodeCount']
        end
      end

      # 实例SQL限流任务。
      class SQLFilter < TencentCloud::Common::AbstractModel
        # @param Id: 任务ID。
        # @type Id: Integer
        # @param Status: 任务状态，取值包括RUNNING - 运行中, FINISHED - 已完成, TERMINATED - 已终止。
        # @type Status: String
        # @param SqlType: SQL类型，取值包括SELECT, UPDATE, DELETE, INSERT, REPLACE。
        # @type SqlType: String
        # @param OriginKeys: 筛选SQL的关键词，多个关键词用英文逗号拼接。
        # @type OriginKeys: String
        # @param OriginRule: 筛选SQL的规则。
        # @type OriginRule: String
        # @param RejectedSqlCount: 已拒绝SQL数目。
        # @type RejectedSqlCount: Integer
        # @param CurrentConcurrency: 当前并发数。
        # @type CurrentConcurrency: Integer
        # @param MaxConcurrency: 最大并发数。
        # @type MaxConcurrency: Integer
        # @param CreateTime: 任务创建时间。
        # @type CreateTime: String
        # @param CurrentTime: 当前时间。
        # @type CurrentTime: String
        # @param ExpireTime: 限流过期时间。
        # @type ExpireTime: String

        attr_accessor :Id, :Status, :SqlType, :OriginKeys, :OriginRule, :RejectedSqlCount, :CurrentConcurrency, :MaxConcurrency, :CreateTime, :CurrentTime, :ExpireTime

        def initialize(id=nil, status=nil, sqltype=nil, originkeys=nil, originrule=nil, rejectedsqlcount=nil, currentconcurrency=nil, maxconcurrency=nil, createtime=nil, currenttime=nil, expiretime=nil)
          @Id = id
          @Status = status
          @SqlType = sqltype
          @OriginKeys = originkeys
          @OriginRule = originrule
          @RejectedSqlCount = rejectedsqlcount
          @CurrentConcurrency = currentconcurrency
          @MaxConcurrency = maxconcurrency
          @CreateTime = createtime
          @CurrentTime = currenttime
          @ExpireTime = expiretime
        end

        def deserialize(params)
          @Id = params['Id']
          @Status = params['Status']
          @SqlType = params['SqlType']
          @OriginKeys = params['OriginKeys']
          @OriginRule = params['OriginRule']
          @RejectedSqlCount = params['RejectedSqlCount']
          @CurrentConcurrency = params['CurrentConcurrency']
          @MaxConcurrency = params['MaxConcurrency']
          @CreateTime = params['CreateTime']
          @CurrentTime = params['CurrentTime']
          @ExpireTime = params['ExpireTime']
        end
      end

      # SchemaItem数组
      class SchemaItem < TencentCloud::Common::AbstractModel
        # @param Schema: 数据库名称
        # @type Schema: String

        attr_accessor :Schema

        def initialize(schema=nil)
          @Schema = schema
        end

        def deserialize(params)
          @Schema = params['Schema']
        end
      end

      # 库空间统计数据。
      class SchemaSpaceData < TencentCloud::Common::AbstractModel
        # @param TableSchema: 库名。
        # @type TableSchema: String
        # @param DataLength: 数据空间（MB）。
        # @type DataLength: Float
        # @param IndexLength: 索引空间（MB）。
        # @type IndexLength: Float
        # @param DataFree: 碎片空间（MB）。
        # @type DataFree: Float
        # @param TotalLength: 总使用空间（MB）。
        # @type TotalLength: Float
        # @param FragRatio: 碎片率（%）。
        # @type FragRatio: Float
        # @param TableRows: 行数。
        # @type TableRows: Integer
        # @param PhysicalFileSize: 库中所有表对应的独立物理文件大小加和（MB）。
        # @type PhysicalFileSize: Float

        attr_accessor :TableSchema, :DataLength, :IndexLength, :DataFree, :TotalLength, :FragRatio, :TableRows, :PhysicalFileSize

        def initialize(tableschema=nil, datalength=nil, indexlength=nil, datafree=nil, totallength=nil, fragratio=nil, tablerows=nil, physicalfilesize=nil)
          @TableSchema = tableschema
          @DataLength = datalength
          @IndexLength = indexlength
          @DataFree = datafree
          @TotalLength = totallength
          @FragRatio = fragratio
          @TableRows = tablerows
          @PhysicalFileSize = physicalfilesize
        end

        def deserialize(params)
          @TableSchema = params['TableSchema']
          @DataLength = params['DataLength']
          @IndexLength = params['IndexLength']
          @DataFree = params['DataFree']
          @TotalLength = params['TotalLength']
          @FragRatio = params['FragRatio']
          @TableRows = params['TableRows']
          @PhysicalFileSize = params['PhysicalFileSize']
        end
      end

      # 库空间时序数据
      class SchemaSpaceTimeSeries < TencentCloud::Common::AbstractModel
        # @param TableSchema: 库名
        # @type TableSchema: String
        # @param SeriesData: 单位时间间隔内的空间指标数据。
        # @type SeriesData: :class:`Tencentcloud::Dbbrain.v20210527.models.MonitorMetricSeriesData`

        attr_accessor :TableSchema, :SeriesData

        def initialize(tableschema=nil, seriesdata=nil)
          @TableSchema = tableschema
          @SeriesData = seriesdata
        end

        def deserialize(params)
          @TableSchema = params['TableSchema']
          unless params['SeriesData'].nil?
            @SeriesData = MonitorMetricSeriesData.new
            @SeriesData.deserialize(params['SeriesData'])
          end
        end
      end

      # 扣分详情。
      class ScoreDetail < TencentCloud::Common::AbstractModel
        # @param IssueType: 扣分项分类，取值包括：可用性、可维护性、性能及可靠性。
        # @type IssueType: String
        # @param ScoreLost: 扣分总分。
        # @type ScoreLost: Integer
        # @param ScoreLostMax: 扣分总分上限。
        # @type ScoreLostMax: Integer
        # @param Items: 扣分项列表。
        # @type Items: Array

        attr_accessor :IssueType, :ScoreLost, :ScoreLostMax, :Items

        def initialize(issuetype=nil, scorelost=nil, scorelostmax=nil, items=nil)
          @IssueType = issuetype
          @ScoreLost = scorelost
          @ScoreLostMax = scorelostmax
          @Items = items
        end

        def deserialize(params)
          @IssueType = params['IssueType']
          @ScoreLost = params['ScoreLost']
          @ScoreLostMax = params['ScoreLostMax']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              scoreitem_tmp = ScoreItem.new
              scoreitem_tmp.deserialize(i)
              @Items << scoreitem_tmp
            end
          end
        end
      end

      # 诊断扣分项。
      class ScoreItem < TencentCloud::Common::AbstractModel
        # @param DiagItem: 异常诊断项名称。
        # @type DiagItem: String
        # @param IssueType: 诊断项分类，取值包括：可用性、可维护性、性能及可靠性。
        # @type IssueType: String
        # @param TopSeverity: 健康等级，取值包括：信息、提示、告警、严重、致命。
        # @type TopSeverity: String
        # @param Count: 该异常诊断项出现次数。
        # @type Count: Integer
        # @param ScoreLost: 扣分分数。
        # @type ScoreLost: Integer

        attr_accessor :DiagItem, :IssueType, :TopSeverity, :Count, :ScoreLost

        def initialize(diagitem=nil, issuetype=nil, topseverity=nil, count=nil, scorelost=nil)
          @DiagItem = diagitem
          @IssueType = issuetype
          @TopSeverity = topseverity
          @Count = count
          @ScoreLost = scorelost
        end

        def deserialize(params)
          @DiagItem = params['DiagItem']
          @IssueType = params['IssueType']
          @TopSeverity = params['TopSeverity']
          @Count = params['Count']
          @ScoreLost = params['ScoreLost']
        end
      end

      # 安全审计日志导出任务信息
      class SecLogExportTaskInfo < TencentCloud::Common::AbstractModel
        # @param AsyncRequestId: 异步任务Id。
        # @type AsyncRequestId: Integer
        # @param StartTime: 任务开始时间。
        # @type StartTime: String
        # @param EndTime: 任务结束时间。
        # @type EndTime: String
        # @param CreateTime: 任务创建时间。
        # @type CreateTime: String
        # @param Status: 任务状态。
        # @type Status: String
        # @param Progress: 任务执行进度。
        # @type Progress: Integer
        # @param LogStartTime: 导出日志开始时间。
        # @type LogStartTime: String
        # @param LogEndTime: 导出日志结束时间。
        # @type LogEndTime: String
        # @param TotalSize: 日志文件总大小，单位KB。
        # @type TotalSize: Integer
        # @param DangerLevels: 风险等级列表。0 无风险；1 低风险；2 中风险；3 高风险。
        # @type DangerLevels: Array

        attr_accessor :AsyncRequestId, :StartTime, :EndTime, :CreateTime, :Status, :Progress, :LogStartTime, :LogEndTime, :TotalSize, :DangerLevels

        def initialize(asyncrequestid=nil, starttime=nil, endtime=nil, createtime=nil, status=nil, progress=nil, logstarttime=nil, logendtime=nil, totalsize=nil, dangerlevels=nil)
          @AsyncRequestId = asyncrequestid
          @StartTime = starttime
          @EndTime = endtime
          @CreateTime = createtime
          @Status = status
          @Progress = progress
          @LogStartTime = logstarttime
          @LogEndTime = logendtime
          @TotalSize = totalsize
          @DangerLevels = dangerlevels
        end

        def deserialize(params)
          @AsyncRequestId = params['AsyncRequestId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @CreateTime = params['CreateTime']
          @Status = params['Status']
          @Progress = params['Progress']
          @LogStartTime = params['LogStartTime']
          @LogEndTime = params['LogEndTime']
          @TotalSize = params['TotalSize']
          @DangerLevels = params['DangerLevels']
        end
      end

      # 实时会话访问来源详情。
      class SessionItem < TencentCloud::Common::AbstractModel
        # @param Ip: <p>访问来源。</p>
        # @type Ip: String
        # @param ActiveConn: <p>当前访问来源活跃连接数</p>
        # @type ActiveConn: String
        # @param AllConn: <p>当前访问来源总连接数</p>
        # @type AllConn: Integer
        # @param IsInternalIp: <p>是否为内网ip</p>
        # @type IsInternalIp: Boolean

        attr_accessor :Ip, :ActiveConn, :AllConn, :IsInternalIp

        def initialize(ip=nil, activeconn=nil, allconn=nil, isinternalip=nil)
          @Ip = ip
          @ActiveConn = activeconn
          @AllConn = allconn
          @IsInternalIp = isinternalip
        end

        def deserialize(params)
          @Ip = params['Ip']
          @ActiveConn = params['ActiveConn']
          @AllConn = params['AllConn']
          @IsInternalIp = params['IsInternalIp']
        end
      end

      # redis top慢日志聚合详情。
      class SlowLogAgg < TencentCloud::Common::AbstractModel
        # @param Cmd: 命令模板。
        # @type Cmd: String
        # @param Detail: 命令详情。
        # @type Detail: String
        # @param ExecTimes: 执行次数。
        # @type ExecTimes: Integer
        # @param QueryTime: 总耗时。单位：s
        # @type QueryTime: Float
        # @param QueryTimeAvg: 平均执行时间。单位：s
        # @type QueryTimeAvg: Float
        # @param QueryTimeMax: 最大执行时间。单位：s
        # @type QueryTimeMax: Float
        # @param QueryTimeMin: 最小执行时间。单位：s
        # @type QueryTimeMin: Float
        # @param QueryTimeRatio: 总耗时占比。单位：%
        # @type QueryTimeRatio: Float

        attr_accessor :Cmd, :Detail, :ExecTimes, :QueryTime, :QueryTimeAvg, :QueryTimeMax, :QueryTimeMin, :QueryTimeRatio

        def initialize(cmd=nil, detail=nil, exectimes=nil, querytime=nil, querytimeavg=nil, querytimemax=nil, querytimemin=nil, querytimeratio=nil)
          @Cmd = cmd
          @Detail = detail
          @ExecTimes = exectimes
          @QueryTime = querytime
          @QueryTimeAvg = querytimeavg
          @QueryTimeMax = querytimemax
          @QueryTimeMin = querytimemin
          @QueryTimeRatio = querytimeratio
        end

        def deserialize(params)
          @Cmd = params['Cmd']
          @Detail = params['Detail']
          @ExecTimes = params['ExecTimes']
          @QueryTime = params['QueryTime']
          @QueryTimeAvg = params['QueryTimeAvg']
          @QueryTimeMax = params['QueryTimeMax']
          @QueryTimeMin = params['QueryTimeMin']
          @QueryTimeRatio = params['QueryTimeRatio']
        end
      end

      # 慢日志来源地址详情。
      class SlowLogHost < TencentCloud::Common::AbstractModel
        # @param UserHost: 来源地址。
        # @type UserHost: String
        # @param Ratio: 该来源地址的慢日志数目占总数目的比例，单位%。
        # @type Ratio: Float
        # @param Count: 该来源地址的慢日志数目。
        # @type Count: Integer

        attr_accessor :UserHost, :Ratio, :Count

        def initialize(userhost=nil, ratio=nil, count=nil)
          @UserHost = userhost
          @Ratio = ratio
          @Count = count
        end

        def deserialize(params)
          @UserHost = params['UserHost']
          @Ratio = params['Ratio']
          @Count = params['Count']
        end
      end

      # 慢日志详细信息
      class SlowLogInfoItem < TencentCloud::Common::AbstractModel
        # @param Timestamp: <p>慢日志记录时间，当product=mysql时，如果数据库版本&lt;=8.0.14 记录的是慢sql完成时间，否则记录的是开始执行时间，格式: &quot;yyyy-MM-dd HH:mm:ss&quot;</p>
        # @type Timestamp: String
        # @param SqlText: <p>sql语句</p>
        # @type SqlText: String
        # @param Database: <p>数据库</p>
        # @type Database: String
        # @param UserName: <p>User来源</p>
        # @type UserName: String
        # @param UserHost: <p>IP来源</p>
        # @type UserHost: String
        # @param QueryTime: <p>执行时间,单位秒</p>
        # @type QueryTime: Float
        # @param LockTime: <p>锁时间,单位秒</p>
        # @type LockTime: Float
        # @param RowsExamined: <p>扫描行数</p>
        # @type RowsExamined: Integer
        # @param RowsSent: <p>返回行数</p>
        # @type RowsSent: Integer
        # @param InstanceId: 
        # @type InstanceId: String
        # @param ClientAppName: 
        # @type ClientAppName: String
        # @param ClientHostName: 
        # @type ClientHostName: String

        attr_accessor :Timestamp, :SqlText, :Database, :UserName, :UserHost, :QueryTime, :LockTime, :RowsExamined, :RowsSent, :InstanceId, :ClientAppName, :ClientHostName

        def initialize(timestamp=nil, sqltext=nil, database=nil, username=nil, userhost=nil, querytime=nil, locktime=nil, rowsexamined=nil, rowssent=nil, instanceid=nil, clientappname=nil, clienthostname=nil)
          @Timestamp = timestamp
          @SqlText = sqltext
          @Database = database
          @UserName = username
          @UserHost = userhost
          @QueryTime = querytime
          @LockTime = locktime
          @RowsExamined = rowsexamined
          @RowsSent = rowssent
          @InstanceId = instanceid
          @ClientAppName = clientappname
          @ClientHostName = clienthostname
        end

        def deserialize(params)
          @Timestamp = params['Timestamp']
          @SqlText = params['SqlText']
          @Database = params['Database']
          @UserName = params['UserName']
          @UserHost = params['UserHost']
          @QueryTime = params['QueryTime']
          @LockTime = params['LockTime']
          @RowsExamined = params['RowsExamined']
          @RowsSent = params['RowsSent']
          @InstanceId = params['InstanceId']
          @ClientAppName = params['ClientAppName']
          @ClientHostName = params['ClientHostName']
        end
      end

      # 慢日志TopSql
      class SlowLogTopSqlItem < TencentCloud::Common::AbstractModel
        # @param LockTime: sql总锁等待时间，单位秒
        # @type LockTime: Float
        # @param LockTimeMax: 最大锁等待时间，单位秒
        # @type LockTimeMax: Float
        # @param LockTimeMin: 最小锁等待时间，单位秒
        # @type LockTimeMin: Float
        # @param RowsExamined: 总扫描行数
        # @type RowsExamined: Integer
        # @param RowsExaminedMax: 最大扫描行数
        # @type RowsExaminedMax: Integer
        # @param RowsExaminedMin: 最小扫描行数
        # @type RowsExaminedMin: Integer
        # @param QueryTime: 总耗时，单位秒
        # @type QueryTime: Float
        # @param QueryTimeMax: 最大执行时间，单位秒
        # @type QueryTimeMax: Float
        # @param QueryTimeMin: 最小执行时间，单位秒
        # @type QueryTimeMin: Float
        # @param RowsSent: 总返回行数
        # @type RowsSent: Integer
        # @param RowsSentMax: 最大返回行数
        # @type RowsSentMax: Integer
        # @param RowsSentMin: 最小返回行数
        # @type RowsSentMin: Integer
        # @param ExecTimes: 执行次数
        # @type ExecTimes: Integer
        # @param SqlTemplate: sql模板
        # @type SqlTemplate: String
        # @param SqlText: 带参数SQL（随机）
        # @type SqlText: String
        # @param Schema: 数据库名
        # @type Schema: String
        # @param QueryTimeRatio: 总耗时占比，单位%
        # @type QueryTimeRatio: Float
        # @param LockTimeRatio: sql总锁等待时间占比，单位%
        # @type LockTimeRatio: Float
        # @param RowsExaminedRatio: 总扫描行数占比，单位%
        # @type RowsExaminedRatio: Float
        # @param RowsSentRatio: 总返回行数占比，单位%
        # @type RowsSentRatio: Float
        # @param QueryTimeAvg: 平均执行时间，单位秒
        # @type QueryTimeAvg: Float
        # @param RowsSentAvg: 平均返回行数
        # @type RowsSentAvg: Float
        # @param LockTimeAvg: 平均锁等待时间，单位秒
        # @type LockTimeAvg: Float
        # @param RowsExaminedAvg: 平均扫描行数
        # @type RowsExaminedAvg: Float
        # @param Md5: SQL模板的MD5值
        # @type Md5: String
        # @param SqlType: 
        # @type SqlType: String
        # @param InstanceId: 
        # @type InstanceId: String

        attr_accessor :LockTime, :LockTimeMax, :LockTimeMin, :RowsExamined, :RowsExaminedMax, :RowsExaminedMin, :QueryTime, :QueryTimeMax, :QueryTimeMin, :RowsSent, :RowsSentMax, :RowsSentMin, :ExecTimes, :SqlTemplate, :SqlText, :Schema, :QueryTimeRatio, :LockTimeRatio, :RowsExaminedRatio, :RowsSentRatio, :QueryTimeAvg, :RowsSentAvg, :LockTimeAvg, :RowsExaminedAvg, :Md5, :SqlType, :InstanceId

        def initialize(locktime=nil, locktimemax=nil, locktimemin=nil, rowsexamined=nil, rowsexaminedmax=nil, rowsexaminedmin=nil, querytime=nil, querytimemax=nil, querytimemin=nil, rowssent=nil, rowssentmax=nil, rowssentmin=nil, exectimes=nil, sqltemplate=nil, sqltext=nil, schema=nil, querytimeratio=nil, locktimeratio=nil, rowsexaminedratio=nil, rowssentratio=nil, querytimeavg=nil, rowssentavg=nil, locktimeavg=nil, rowsexaminedavg=nil, md5=nil, sqltype=nil, instanceid=nil)
          @LockTime = locktime
          @LockTimeMax = locktimemax
          @LockTimeMin = locktimemin
          @RowsExamined = rowsexamined
          @RowsExaminedMax = rowsexaminedmax
          @RowsExaminedMin = rowsexaminedmin
          @QueryTime = querytime
          @QueryTimeMax = querytimemax
          @QueryTimeMin = querytimemin
          @RowsSent = rowssent
          @RowsSentMax = rowssentmax
          @RowsSentMin = rowssentmin
          @ExecTimes = exectimes
          @SqlTemplate = sqltemplate
          @SqlText = sqltext
          @Schema = schema
          @QueryTimeRatio = querytimeratio
          @LockTimeRatio = locktimeratio
          @RowsExaminedRatio = rowsexaminedratio
          @RowsSentRatio = rowssentratio
          @QueryTimeAvg = querytimeavg
          @RowsSentAvg = rowssentavg
          @LockTimeAvg = locktimeavg
          @RowsExaminedAvg = rowsexaminedavg
          @Md5 = md5
          @SqlType = sqltype
          @InstanceId = instanceid
        end

        def deserialize(params)
          @LockTime = params['LockTime']
          @LockTimeMax = params['LockTimeMax']
          @LockTimeMin = params['LockTimeMin']
          @RowsExamined = params['RowsExamined']
          @RowsExaminedMax = params['RowsExaminedMax']
          @RowsExaminedMin = params['RowsExaminedMin']
          @QueryTime = params['QueryTime']
          @QueryTimeMax = params['QueryTimeMax']
          @QueryTimeMin = params['QueryTimeMin']
          @RowsSent = params['RowsSent']
          @RowsSentMax = params['RowsSentMax']
          @RowsSentMin = params['RowsSentMin']
          @ExecTimes = params['ExecTimes']
          @SqlTemplate = params['SqlTemplate']
          @SqlText = params['SqlText']
          @Schema = params['Schema']
          @QueryTimeRatio = params['QueryTimeRatio']
          @LockTimeRatio = params['LockTimeRatio']
          @RowsExaminedRatio = params['RowsExaminedRatio']
          @RowsSentRatio = params['RowsSentRatio']
          @QueryTimeAvg = params['QueryTimeAvg']
          @RowsSentAvg = params['RowsSentAvg']
          @LockTimeAvg = params['LockTimeAvg']
          @RowsExaminedAvg = params['RowsExaminedAvg']
          @Md5 = params['Md5']
          @SqlType = params['SqlType']
          @InstanceId = params['InstanceId']
        end
      end

      # 慢日志来源用户详情。
      class SlowLogUser < TencentCloud::Common::AbstractModel
        # @param UserName: 来源用户名。
        # @type UserName: String
        # @param Ratio: 该来源用户名的慢日志数目占总数目的比例，单位%。
        # @type Ratio: Float
        # @param Count: 该来源用户名的慢日志数目。
        # @type Count: Integer

        attr_accessor :UserName, :Ratio, :Count

        def initialize(username=nil, ratio=nil, count=nil)
          @UserName = username
          @Ratio = ratio
          @Count = count
        end

        def deserialize(params)
          @UserName = params['UserName']
          @Ratio = params['Ratio']
          @Count = params['Count']
        end
      end

      # 分段耗时 SQL 分布
      class SqlCostDistribution < TencentCloud::Common::AbstractModel
        # @param Count: sql条数。
        # @type Count: Integer
        # @param From: 分段耗时下边界，单位是秒。
        # @type From: Float
        # @param To: 分段耗时上边界，单位是秒。
        # @type To: Float
        # @param Ratio: 耗时占比。单位（%）
        # @type Ratio: Float

        attr_accessor :Count, :From, :To, :Ratio

        def initialize(count=nil, from=nil, to=nil, ratio=nil)
          @Count = count
          @From = from
          @To = to
          @Ratio = ratio
        end

        def deserialize(params)
          @Count = params['Count']
          @From = params['From']
          @To = params['To']
          @Ratio = params['Ratio']
        end
      end

      # 执行计划字段说明项。提供 EXPLAIN / VisualExplain 输出中各字段的中文释义，便于前端在展示可视化执行计划时进行翻译。
      class SqlExplainFieldDescV2 < TencentCloud::Common::AbstractModel
        # @param Field: <p>字段英文名，与 Explain / VisualExplain 中出现的字段一致，例如 access_type、key、rows。</p>
        # @type Field: String
        # @param Desc: <p>字段中文释义。</p>
        # @type Desc: String

        attr_accessor :Field, :Desc

        def initialize(field=nil, desc=nil)
          @Field = field
          @Desc = desc
        end

        def deserialize(params)
          @Field = params['Field']
          @Desc = params['Desc']
        end
      end

      # EXPLAIN 输出结果。Names 为 EXPLAIN 列名顺序，Data 为按行展开的执行计划数据。
      class SqlExplainResultV2 < TencentCloud::Common::AbstractModel
        # @param Names: <p>EXPLAIN 列名顺序，与 Data 中每一行的字段一一对应。</p>
        # @type Names: Array
        # @param Data: <p>执行计划行列表。</p>
        # @type Data: Array

        attr_accessor :Names, :Data

        def initialize(names=nil, data=nil)
          @Names = names
          @Data = data
        end

        def deserialize(params)
          @Names = params['Names']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              sqlexplainrowv2_tmp = SqlExplainRowV2.new
              sqlexplainrowv2_tmp.deserialize(i)
              @Data << sqlexplainrowv2_tmp
            end
          end
        end
      end

      # EXPLAIN TRADITIONAL 格式的执行计划行（共 12 列），字段语义与 MySQL 原生 EXPLAIN 输出一致。
      class SqlExplainRowV2 < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # SQL 涉及的表信息。包含库名与表名，用于在前端展示 SQL 涉及的表清单。
      class SqlExplainTableRefV2 < TencentCloud::Common::AbstractModel
        # @param TableName: <p>表名。</p>
        # @type TableName: String
        # @param TableSchema: <p>表所在的数据库名。</p>
        # @type TableSchema: String

        attr_accessor :TableName, :TableSchema

        def initialize(tablename=nil, tableschema=nil)
          @TableName = tablename
          @TableSchema = tableschema
        end

        def deserialize(params)
          @TableName = params['TableName']
          @TableSchema = params['TableSchema']
        end
      end

      # SQL Server 单个会话详情，字段与前端会话列表页面保持精简 8 列结构，来源于 sys.dm_exec_sessions + sys.dm_exec_requests + sys.dm_exec_sql_text。
      class SqlServerProcessItem < TencentCloud::Common::AbstractModel
        # @param ID: <p>会话ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ID: String
        # @param User: <p>登录用户名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type User: String
        # @param Host: <p>客户端主机名或 IP。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Host: String
        # @param DB: <p>所在数据库。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DB: String
        # @param Command: <p>命令类型。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Command: String
        # @param State: <p>会话状态，如 running / sleeping / suspended。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type State: String
        # @param TimeSec: <p>运行时间，单位秒。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeSec: String
        # @param Info: <p>当前执行的 SQL 文本。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Info: String

        attr_accessor :ID, :User, :Host, :DB, :Command, :State, :TimeSec, :Info

        def initialize(id=nil, user=nil, host=nil, db=nil, command=nil, state=nil, timesec=nil, info=nil)
          @ID = id
          @User = user
          @Host = host
          @DB = db
          @Command = command
          @State = state
          @TimeSec = timesec
          @Info = info
        end

        def deserialize(params)
          @ID = params['ID']
          @User = params['User']
          @Host = params['Host']
          @DB = params['DB']
          @Command = params['Command']
          @State = params['State']
          @TimeSec = params['TimeSec']
          @Info = params['Info']
        end
      end

      # SQL Server 会话列表数据结构：{"Names":[...], "Data":[{...}, ...]}。
      class SqlServerProcessList < TencentCloud::Common::AbstractModel
        # @param Names: <p>列名字段。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Names: Array
        # @param Data: <p>接口返回数据详情。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array

        attr_accessor :Names, :Data

        def initialize(names=nil, data=nil)
          @Names = names
          @Data = data
        end

        def deserialize(params)
          @Names = params['Names']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              sqlserverprocessitem_tmp = SqlServerProcessItem.new
              sqlserverprocessitem_tmp.deserialize(i)
              @Data << sqlserverprocessitem_tmp
            end
          end
        end
      end

      # SQL Server 产品的会话列表结果。
      class SqlServerProcessResult < TencentCloud::Common::AbstractModel
        # @param ProcessList: <p>会话列表数据。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessList: :class:`Tencentcloud::Dbbrain.v20210527.models.SqlServerProcessList`
        # @param ProcessStatistics: <p>会话统计信息（仅在请求中 Statistics=true 时返回）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessStatistics: :class:`Tencentcloud::Dbbrain.v20210527.models.ProcessStatistics`

        attr_accessor :ProcessList, :ProcessStatistics

        def initialize(processlist=nil, processstatistics=nil)
          @ProcessList = processlist
          @ProcessStatistics = processstatistics
        end

        def deserialize(params)
          unless params['ProcessList'].nil?
            @ProcessList = SqlServerProcessList.new
            @ProcessList.deserialize(params['ProcessList'])
          end
          unless params['ProcessStatistics'].nil?
            @ProcessStatistics = ProcessStatistics.new
            @ProcessStatistics.deserialize(params['ProcessStatistics'])
          end
        end
      end

      # SQL Server 产品空间对象项。字段结构与 MysqlSpaceObjectItem 同构，无 FragRatio / PhysicalFileSize。库级查询额外返回 LogLength（日志空间，MB），恒等式：DataLength + LogLength = TotalLength。
      class SqlServerSpaceObjectItem < TencentCloud::Common::AbstractModel
        # @param TableSchema: 数据库名。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableSchema: String
        # @param TableName: 表名（Level=TABLE 时返回），库内限定名 schema.table。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableName: String
        # @param Engine: 存储引擎标识（Level=TABLE 时返回），固定为 SqlServer。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Engine: String
        # @param TableStatus: 表状态（仅单表查询返回；取值：-1 库表最新一次采集不到或实例超限不拉取，0 正在拉取，1 拉取完成；该字段仅针对实例级别）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableStatus: Integer
        # @param TableRows: 行数。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableRows: Integer
        # @param TotalLength: 总使用空间（MB）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalLength: Float
        # @param DataLength: 数据空间（MB）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataLength: Float
        # @param IndexLength: 索引空间（MB）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexLength: Float
        # @param LogLength: 日志空间（MB），SQL Server 库级查询独有指标；恒等式：DataLength + LogLength = TotalLength。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogLength: Float
        # @param DataFree: 碎片空间（MB），对应保留空洞 reserved-used。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataFree: Float

        attr_accessor :TableSchema, :TableName, :Engine, :TableStatus, :TableRows, :TotalLength, :DataLength, :IndexLength, :LogLength, :DataFree

        def initialize(tableschema=nil, tablename=nil, engine=nil, tablestatus=nil, tablerows=nil, totallength=nil, datalength=nil, indexlength=nil, loglength=nil, datafree=nil)
          @TableSchema = tableschema
          @TableName = tablename
          @Engine = engine
          @TableStatus = tablestatus
          @TableRows = tablerows
          @TotalLength = totallength
          @DataLength = datalength
          @IndexLength = indexlength
          @LogLength = loglength
          @DataFree = datafree
        end

        def deserialize(params)
          @TableSchema = params['TableSchema']
          @TableName = params['TableName']
          @Engine = params['Engine']
          @TableStatus = params['TableStatus']
          @TableRows = params['TableRows']
          @TotalLength = params['TotalLength']
          @DataLength = params['DataLength']
          @IndexLength = params['IndexLength']
          @LogLength = params['LogLength']
          @DataFree = params['DataFree']
        end
      end

      # SQL 模板维度的会话统计项。
      class SqlTplStatItem < TencentCloud::Common::AbstractModel
        # @param SqlTpl: <p>SQL模板。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlTpl: String
        # @param SqlType: <p>SQL类型。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlType: String
        # @param SqlExample: <p>SQL示例。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlExample: String
        # @param SchemaExample: <p>Schema示例。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SchemaExample: String
        # @param Count: <p>总数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Count: Integer
        # @param Running: <p>活跃数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Running: Integer
        # @param TimeSum: <p>总执行时间。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeSum: Integer
        # @param TimeMax: <p>最大执行时间。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeMax: Integer
        # @param TimeAvg: <p>平均执行时间。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeAvg: Integer

        attr_accessor :SqlTpl, :SqlType, :SqlExample, :SchemaExample, :Count, :Running, :TimeSum, :TimeMax, :TimeAvg

        def initialize(sqltpl=nil, sqltype=nil, sqlexample=nil, schemaexample=nil, count=nil, running=nil, timesum=nil, timemax=nil, timeavg=nil)
          @SqlTpl = sqltpl
          @SqlType = sqltype
          @SqlExample = sqlexample
          @SchemaExample = schemaexample
          @Count = count
          @Running = running
          @TimeSum = timesum
          @TimeMax = timemax
          @TimeAvg = timeavg
        end

        def deserialize(params)
          @SqlTpl = params['SqlTpl']
          @SqlType = params['SqlType']
          @SqlExample = params['SqlExample']
          @SchemaExample = params['SchemaExample']
          @Count = params['Count']
          @Running = params['Running']
          @TimeSum = params['TimeSum']
          @TimeMax = params['TimeMax']
          @TimeAvg = params['TimeAvg']
        end
      end

      # 会话统计维度定义。
      class StatDimension < TencentCloud::Common::AbstractModel
        # @param Dimension: <p>维度名称，目前仅支持：SqlTag。</p>
        # @type Dimension: String
        # @param Data: <p>SQL 标签过滤与统计信息。示例：[&quot;p=position&quot;,&quot;c=idCard&quot;]。</p>
        # @type Data: Array

        attr_accessor :Dimension, :Data

        def initialize(dimension=nil, data=nil)
          @Dimension = dimension
          @Data = data
        end

        def deserialize(params)
          @Dimension = params['Dimension']
          @Data = params['Data']
        end
      end

      # 会话统计基础项，按 User/Host/DB 维度使用。
      class StatItem < TencentCloud::Common::AbstractModel
        # @param User: <p>用户名（按用户维度统计时返回）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type User: String
        # @param Host: <p>主机地址（按主机维度统计时返回）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Host: String
        # @param DB: <p>数据库名（按数据库维度统计时返回）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DB: String
        # @param Count: <p>总数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Count: Integer
        # @param Running: <p>活跃数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Running: Integer
        # @param TimeSum: <p>总执行时间。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeSum: Integer
        # @param TimeAvg: <p>平均执行时间。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeAvg: Integer

        attr_accessor :User, :Host, :DB, :Count, :Running, :TimeSum, :TimeAvg

        def initialize(user=nil, host=nil, db=nil, count=nil, running=nil, timesum=nil, timeavg=nil)
          @User = user
          @Host = host
          @DB = db
          @Count = count
          @Running = running
          @TimeSum = timesum
          @TimeAvg = timeavg
        end

        def deserialize(params)
          @User = params['User']
          @Host = params['Host']
          @DB = params['DB']
          @Count = params['Count']
          @Running = params['Running']
          @TimeSum = params['TimeSum']
          @TimeAvg = params['TimeAvg']
        end
      end

      # 统计分析维度下的统计数据详情。
      class StatisticDataInfo < TencentCloud::Common::AbstractModel
        # @param Name: 统计维度的值。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param TimeAvg: 平均时间。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeAvg: Float
        # @param TimeSum: 总时间。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeSum: Float
        # @param Count: 数量。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Count: Integer

        attr_accessor :Name, :TimeAvg, :TimeSum, :Count

        def initialize(name=nil, timeavg=nil, timesum=nil, count=nil)
          @Name = name
          @TimeAvg = timeavg
          @TimeSum = timesum
          @Count = count
        end

        def deserialize(params)
          @Name = params['Name']
          @TimeAvg = params['TimeAvg']
          @TimeSum = params['TimeSum']
          @Count = params['Count']
        end
      end

      # sql会话统计信息
      class StatisticInfo < TencentCloud::Common::AbstractModel
        # @param Dimension: 统计分析的维度。
        # @type Dimension: String
        # @param Data: 统计分析的维度下的统计数据详情。
        # @type Data: Array

        attr_accessor :Dimension, :Data

        def initialize(dimension=nil, data=nil)
          @Dimension = dimension
          @Data = data
        end

        def deserialize(params)
          @Dimension = params['Dimension']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              statisticdatainfo_tmp = StatisticDataInfo.new
              statisticdatainfo_tmp.deserialize(i)
              @Data << statisticdatainfo_tmp
            end
          end
        end
      end

      # 表结构。
      class Table < TencentCloud::Common::AbstractModel
        # @param TableSchema: 库名。
        # @type TableSchema: String
        # @param TableName: 表名。
        # @type TableName: String
        # @param Engine: 库表的存储引擎。
        # @type Engine: String
        # @param TableRows: 行数。
        # @type TableRows: Integer
        # @param TotalLength: 总使用空间（MB）。
        # @type TotalLength: Float

        attr_accessor :TableSchema, :TableName, :Engine, :TableRows, :TotalLength

        def initialize(tableschema=nil, tablename=nil, engine=nil, tablerows=nil, totallength=nil)
          @TableSchema = tableschema
          @TableName = tablename
          @Engine = engine
          @TableRows = tablerows
          @TotalLength = totallength
        end

        def deserialize(params)
          @TableSchema = params['TableSchema']
          @TableName = params['TableName']
          @Engine = params['Engine']
          @TableRows = params['TableRows']
          @TotalLength = params['TotalLength']
        end
      end

      # 库表空间统计数据。
      class TableSpaceData < TencentCloud::Common::AbstractModel
        # @param TableName: 表名。
        # @type TableName: String
        # @param TableSchema: 库名。
        # @type TableSchema: String
        # @param Engine: 库表的存储引擎。
        # @type Engine: String
        # @param DataLength: 数据空间（MB）。
        # @type DataLength: Float
        # @param IndexLength: 索引空间（MB）。
        # @type IndexLength: Float
        # @param DataFree: 碎片空间（MB）。
        # @type DataFree: Float
        # @param TotalLength: 总使用空间（MB）。
        # @type TotalLength: Float
        # @param FragRatio: 碎片率（%）。
        # @type FragRatio: Float
        # @param TableRows: 行数。
        # @type TableRows: Integer
        # @param PhysicalFileSize: 表对应的独立物理文件大小（MB）。
        # @type PhysicalFileSize: Float

        attr_accessor :TableName, :TableSchema, :Engine, :DataLength, :IndexLength, :DataFree, :TotalLength, :FragRatio, :TableRows, :PhysicalFileSize

        def initialize(tablename=nil, tableschema=nil, engine=nil, datalength=nil, indexlength=nil, datafree=nil, totallength=nil, fragratio=nil, tablerows=nil, physicalfilesize=nil)
          @TableName = tablename
          @TableSchema = tableschema
          @Engine = engine
          @DataLength = datalength
          @IndexLength = indexlength
          @DataFree = datafree
          @TotalLength = totallength
          @FragRatio = fragratio
          @TableRows = tablerows
          @PhysicalFileSize = physicalfilesize
        end

        def deserialize(params)
          @TableName = params['TableName']
          @TableSchema = params['TableSchema']
          @Engine = params['Engine']
          @DataLength = params['DataLength']
          @IndexLength = params['IndexLength']
          @DataFree = params['DataFree']
          @TotalLength = params['TotalLength']
          @FragRatio = params['FragRatio']
          @TableRows = params['TableRows']
          @PhysicalFileSize = params['PhysicalFileSize']
        end
      end

      # TaskInfo
      class TableSpaceDataRefreshTasksTaskInfo < TencentCloud::Common::AbstractModel
        # @param AsyncRequestId: <p>AsyncRequestId（字段详细说明待补充）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AsyncRequestId: Integer
        # @param InstanceId: <p>InstanceId（字段详细说明待补充）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceId: String
        # @param TaskStatus: <p>TaskStatus（字段详细说明待补充）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskStatus: String
        # @param InternalTaskStatus: <p>底层 task_item 状态，仅 mysql TableSpace 会基于该字段做 TaskStatus 兜底。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InternalTaskStatus: String
        # @param Progress: <p>Progress（字段详细说明待补充）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Progress: Integer
        # @param CreateTime: <p>格式：yyyy-MM-dd HH:mm:ss。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param StartTime: <p>格式：yyyy-MM-dd HH:mm:ss。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartTime: String
        # @param EndTime: <p>格式：yyyy-MM-dd HH:mm:ss。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: String
        # @param Item: <p>Item（字段详细说明待补充）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Item: String

        attr_accessor :AsyncRequestId, :InstanceId, :TaskStatus, :InternalTaskStatus, :Progress, :CreateTime, :StartTime, :EndTime, :Item

        def initialize(asyncrequestid=nil, instanceid=nil, taskstatus=nil, internaltaskstatus=nil, progress=nil, createtime=nil, starttime=nil, endtime=nil, item=nil)
          @AsyncRequestId = asyncrequestid
          @InstanceId = instanceid
          @TaskStatus = taskstatus
          @InternalTaskStatus = internaltaskstatus
          @Progress = progress
          @CreateTime = createtime
          @StartTime = starttime
          @EndTime = endtime
          @Item = item
        end

        def deserialize(params)
          @AsyncRequestId = params['AsyncRequestId']
          @InstanceId = params['InstanceId']
          @TaskStatus = params['TaskStatus']
          @InternalTaskStatus = params['InternalTaskStatus']
          @Progress = params['Progress']
          @CreateTime = params['CreateTime']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Item = params['Item']
        end
      end

      # 库表空间时序数据
      class TableSpaceTimeSeries < TencentCloud::Common::AbstractModel
        # @param TableName: 表名。
        # @type TableName: String
        # @param TableSchema: 库名。
        # @type TableSchema: String
        # @param Engine: 库表的存储引擎。
        # @type Engine: String
        # @param SeriesData: 单位时间间隔内的空间指标数据。
        # @type SeriesData: :class:`Tencentcloud::Dbbrain.v20210527.models.MonitorFloatMetricSeriesData`

        attr_accessor :TableName, :TableSchema, :Engine, :SeriesData

        def initialize(tablename=nil, tableschema=nil, engine=nil, seriesdata=nil)
          @TableName = tablename
          @TableSchema = tableschema
          @Engine = engine
          @SeriesData = seriesdata
        end

        def deserialize(params)
          @TableName = params['TableName']
          @TableSchema = params['TableSchema']
          @Engine = params['Engine']
          unless params['SeriesData'].nil?
            @SeriesData = MonitorFloatMetricSeriesData.new
            @SeriesData.deserialize(params['SeriesData'])
          end
        end
      end

      # 表统计信息明细
      class TableStatistics < TencentCloud::Common::AbstractModel
        # @param TableName: <p>表名。</p>
        # @type TableName: String
        # @param TableSchema: <p>Schema 名。</p>
        # @type TableSchema: String
        # @param DatabaseName: <p>库名（catalog）。</p>
        # @type DatabaseName: String
        # @param Engine: <p>存储引擎。</p>
        # @type Engine: String
        # @param DataLength: <p>数据空间。</p><p>单位：MB</p>
        # @type DataLength: Float
        # @param IndexLength: <p>索引空间。</p><p>单位：MB</p>
        # @type IndexLength: Float
        # @param TotalLength: <p>总分配空间。</p><p>单位：MB</p>
        # @type TotalLength: Float
        # @param UsedLength: <p>已用空间。</p><p>单位：MB</p>
        # @type UsedLength: Float
        # @param DataFree: <p>碎片空间。</p><p>单位：MB</p>
        # @type DataFree: Float
        # @param TableRows: <p>行数。</p>
        # @type TableRows: Integer
        # @param FragRatio: <p>碎片率（%）。</p>
        # @type FragRatio: Float
        # @param PhysicalFileSize: <p>物理文件大小。</p><p>单位：MB</p>
        # @type PhysicalFileSize: Float

        attr_accessor :TableName, :TableSchema, :DatabaseName, :Engine, :DataLength, :IndexLength, :TotalLength, :UsedLength, :DataFree, :TableRows, :FragRatio, :PhysicalFileSize

        def initialize(tablename=nil, tableschema=nil, databasename=nil, engine=nil, datalength=nil, indexlength=nil, totallength=nil, usedlength=nil, datafree=nil, tablerows=nil, fragratio=nil, physicalfilesize=nil)
          @TableName = tablename
          @TableSchema = tableschema
          @DatabaseName = databasename
          @Engine = engine
          @DataLength = datalength
          @IndexLength = indexlength
          @TotalLength = totallength
          @UsedLength = usedlength
          @DataFree = datafree
          @TableRows = tablerows
          @FragRatio = fragratio
          @PhysicalFileSize = physicalfilesize
        end

        def deserialize(params)
          @TableName = params['TableName']
          @TableSchema = params['TableSchema']
          @DatabaseName = params['DatabaseName']
          @Engine = params['Engine']
          @DataLength = params['DataLength']
          @IndexLength = params['IndexLength']
          @TotalLength = params['TotalLength']
          @UsedLength = params['UsedLength']
          @DataFree = params['DataFree']
          @TableRows = params['TableRows']
          @FragRatio = params['FragRatio']
          @PhysicalFileSize = params['PhysicalFileSize']
        end
      end

      # 标签过滤组。组内 TagPairs 之间为 OR 关系；不同 TagFilterGroup 之间为 AND 关系。
      class TagFilterGroup < TencentCloud::Common::AbstractModel
        # @param TagPairs: <p>过滤条件-标签组</p>
        # @type TagPairs: Array

        attr_accessor :TagPairs

        def initialize(tagpairs=nil)
          @TagPairs = tagpairs
        end

        def deserialize(params)
          unless params['TagPairs'].nil?
            @TagPairs = []
            params['TagPairs'].each do |i|
              tagpair_tmp = TagPair.new
              tagpair_tmp.deserialize(i)
              @TagPairs << tagpair_tmp
            end
          end
        end
      end

      # 实例标签信息
      class TagInfo < TencentCloud::Common::AbstractModel
        # @param TagKey: <p>实例标签key</p>
        # @type TagKey: String
        # @param TagValue: <p>实例标签value</p>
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

      # 标签键值对过滤条件。
      class TagPair < TencentCloud::Common::AbstractModel
        # @param TagKey: <p>过滤条件-标签key</p>
        # @type TagKey: String
        # @param TagValue: <p>过滤条件标签-value</p>
        # @type TagValue: Array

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

      # 展示 redis kill 会话任务状态。
      class TaskInfo < TencentCloud::Common::AbstractModel
        # @param AsyncRequestId: 异步任务 ID。
        # @type AsyncRequestId: Integer
        # @param InstProxyList: 当前实例所有 proxy 列表。
        # @type InstProxyList: Array
        # @param InstProxyCount: 当前实例所有 proxy 数量。
        # @type InstProxyCount: Integer
        # @param CreateTime: 任务创建时间。
        # @type CreateTime: String
        # @param StartTime: 任务启动时间。
        # @type StartTime: String
        # @param TaskStatus: 任务的状态，支持的取值包括："created" - 新建；"chosen" - 待执行； "running" - 执行中；"failed" - 失败；"finished" - 已完成。
        # @type TaskStatus: String
        # @param FinishedProxyList: 完成 kill 任务的 proxyId。
        # @type FinishedProxyList: Array
        # @param FailedProxyList: kill 任务实行失败的 proxyId。
        # @type FailedProxyList: Array
        # @param EndTime: 任务结束时间。
        # @type EndTime: String
        # @param Progress: 任务执行进度。
        # @type Progress: Integer
        # @param InstanceId: 实例 ID。
        # @type InstanceId: String

        attr_accessor :AsyncRequestId, :InstProxyList, :InstProxyCount, :CreateTime, :StartTime, :TaskStatus, :FinishedProxyList, :FailedProxyList, :EndTime, :Progress, :InstanceId

        def initialize(asyncrequestid=nil, instproxylist=nil, instproxycount=nil, createtime=nil, starttime=nil, taskstatus=nil, finishedproxylist=nil, failedproxylist=nil, endtime=nil, progress=nil, instanceid=nil)
          @AsyncRequestId = asyncrequestid
          @InstProxyList = instproxylist
          @InstProxyCount = instproxycount
          @CreateTime = createtime
          @StartTime = starttime
          @TaskStatus = taskstatus
          @FinishedProxyList = finishedproxylist
          @FailedProxyList = failedproxylist
          @EndTime = endtime
          @Progress = progress
          @InstanceId = instanceid
        end

        def deserialize(params)
          @AsyncRequestId = params['AsyncRequestId']
          @InstProxyList = params['InstProxyList']
          @InstProxyCount = params['InstProxyCount']
          @CreateTime = params['CreateTime']
          @StartTime = params['StartTime']
          @TaskStatus = params['TaskStatus']
          @FinishedProxyList = params['FinishedProxyList']
          @FailedProxyList = params['FailedProxyList']
          @EndTime = params['EndTime']
          @Progress = params['Progress']
          @InstanceId = params['InstanceId']
        end
      end

      # 通知模板
      class TemplateInfo < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板id,通过接口[通知模板查询](https://cloud.tencent.com/document/product/1130/97726)获得。
        # @type TemplateId: String
        # @param TemplateName: 模板名,通过接口[通知模板查询](https://cloud.tencent.com/document/product/1130/97726)获得。
        # @type TemplateName: String

        attr_accessor :TemplateId, :TemplateName

        def initialize(templateid=nil, templatename=nil)
          @TemplateId = templateid
          @TemplateName = templatename
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
        end
      end

      # 单位时间间隔内的慢日志统计
      class TimeSlice < TencentCloud::Common::AbstractModel
        # @param Count: 总数
        # @type Count: Integer
        # @param Timestamp: 统计开始时间
        # @type Timestamp: Integer

        attr_accessor :Count, :Timestamp

        def initialize(count=nil, timestamp=nil)
          @Count = count
          @Timestamp = timestamp
        end

        def deserialize(params)
          @Count = params['Count']
          @Timestamp = params['Timestamp']
        end
      end

      # 热key分析返回信息
      class TopHotKeys < TencentCloud::Common::AbstractModel
        # @param Count: 访问频次。
        # @type Count: Integer
        # @param Db: 热Key所属数据库。
        # @type Db: String
        # @param InstanceNodeId: Redis节点。
        # @type InstanceNodeId: String
        # @param Key: 热Key。
        # @type Key: String
        # @param Type: 数据类型。
        # @type Type: String

        attr_accessor :Count, :Db, :InstanceNodeId, :Key, :Type

        def initialize(count=nil, db=nil, instancenodeid=nil, key=nil, type=nil)
          @Count = count
          @Db = db
          @InstanceNodeId = instancenodeid
          @Key = key
          @Type = type
        end

        def deserialize(params)
          @Count = params['Count']
          @Db = params['Db']
          @InstanceNodeId = params['InstanceNodeId']
          @Key = params['Key']
          @Type = params['Type']
        end
      end

      # 审计日志TopSql
      class TopSqlTpl < TencentCloud::Common::AbstractModel
        # @param ExecTimes: <p>执行次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExecTimes: Integer
        # @param SqlTemplateId: <p>SQL模板Id，数据类型Long。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlTemplateId: String
        # @param AffectRowsMin: <p>最小影响行数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AffectRowsMin: Integer
        # @param SqlTemplate: <p>sql模板</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlTemplate: String
        # @param TableName: <p>表名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableName: String
        # @param AffectRowsMax: <p>最大影响行数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AffectRowsMax: Integer
        # @param SqlType: <p>sql类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlType: String
        # @param AffectRows: <p>影响行数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AffectRows: Integer
        # @param DB: <p>DB名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DB: String
        # @param LockWaitTimeMin: <p>最小锁等待时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LockWaitTimeMin: Float
        # @param CpuTime: <p>cpu时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CpuTime: Float
        # @param IoWaitTimeMax: <p>最大io等待时间，单位秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IoWaitTimeMax: Float
        # @param LockWaitTimeMax: <p>最大锁等待时间，单位秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LockWaitTimeMax: Float
        # @param CheckRowsMin: <p>最小检查行数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CheckRowsMin: Integer
        # @param CheckRows: <p>检查行数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CheckRows: Integer
        # @param CpuTimeMax: <p>最大cpu时间，单位秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CpuTimeMax: Float
        # @param IoWaitTimeMin: <p>最小io等待时间，单位秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IoWaitTimeMin: Float
        # @param LatencyMax: <p>最大执行时间，单位秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LatencyMax: Float
        # @param IoWaitTime: <p>io等待时间，单位秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IoWaitTime: Float
        # @param CheckRowsMax: <p>最大检查行数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CheckRowsMax: Integer
        # @param CpuTimeMin: <p>最小cpu时间，单位秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CpuTimeMin: Float
        # @param SqlText: <p>sql详情</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlText: String
        # @param LockWaitTime: <p>锁等待时间，单位秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LockWaitTime: Float
        # @param LatencyMin: <p>最小执行时间，单位秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LatencyMin: Float
        # @param Latency: <p>执行时间，单位秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Latency: Float
        # @param QueryTimeRatio: <p>queryTime 占比，单位%</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueryTimeRatio: String
        # @param CheckRowsAvg: <p>平均扫描行数</p>
        # @type CheckRowsAvg: Integer
        # @param CpuTimeAvg: <p>平均cpu时间</p>
        # @type CpuTimeAvg: Float
        # @param IoWaitTimeAvg: <p>平均io等待时间</p>
        # @type IoWaitTimeAvg: Float
        # @param LatencyAvg: <p>平均执行时间</p>
        # @type LatencyAvg: Float
        # @param LockWaitTimeAvg: <p>平均锁等待时长</p>
        # @type LockWaitTimeAvg: Float
        # @param SentRows: <p>发送行数</p>
        # @type SentRows: Integer
        # @param SentRowsAvg: <p>平均发送行数</p>
        # @type SentRowsAvg: Integer
        # @param AffectRowsAvg: <p>平均影响行数</p>
        # @type AffectRowsAvg: Integer

        attr_accessor :ExecTimes, :SqlTemplateId, :AffectRowsMin, :SqlTemplate, :TableName, :AffectRowsMax, :SqlType, :AffectRows, :DB, :LockWaitTimeMin, :CpuTime, :IoWaitTimeMax, :LockWaitTimeMax, :CheckRowsMin, :CheckRows, :CpuTimeMax, :IoWaitTimeMin, :LatencyMax, :IoWaitTime, :CheckRowsMax, :CpuTimeMin, :SqlText, :LockWaitTime, :LatencyMin, :Latency, :QueryTimeRatio, :CheckRowsAvg, :CpuTimeAvg, :IoWaitTimeAvg, :LatencyAvg, :LockWaitTimeAvg, :SentRows, :SentRowsAvg, :AffectRowsAvg

        def initialize(exectimes=nil, sqltemplateid=nil, affectrowsmin=nil, sqltemplate=nil, tablename=nil, affectrowsmax=nil, sqltype=nil, affectrows=nil, db=nil, lockwaittimemin=nil, cputime=nil, iowaittimemax=nil, lockwaittimemax=nil, checkrowsmin=nil, checkrows=nil, cputimemax=nil, iowaittimemin=nil, latencymax=nil, iowaittime=nil, checkrowsmax=nil, cputimemin=nil, sqltext=nil, lockwaittime=nil, latencymin=nil, latency=nil, querytimeratio=nil, checkrowsavg=nil, cputimeavg=nil, iowaittimeavg=nil, latencyavg=nil, lockwaittimeavg=nil, sentrows=nil, sentrowsavg=nil, affectrowsavg=nil)
          @ExecTimes = exectimes
          @SqlTemplateId = sqltemplateid
          @AffectRowsMin = affectrowsmin
          @SqlTemplate = sqltemplate
          @TableName = tablename
          @AffectRowsMax = affectrowsmax
          @SqlType = sqltype
          @AffectRows = affectrows
          @DB = db
          @LockWaitTimeMin = lockwaittimemin
          @CpuTime = cputime
          @IoWaitTimeMax = iowaittimemax
          @LockWaitTimeMax = lockwaittimemax
          @CheckRowsMin = checkrowsmin
          @CheckRows = checkrows
          @CpuTimeMax = cputimemax
          @IoWaitTimeMin = iowaittimemin
          @LatencyMax = latencymax
          @IoWaitTime = iowaittime
          @CheckRowsMax = checkrowsmax
          @CpuTimeMin = cputimemin
          @SqlText = sqltext
          @LockWaitTime = lockwaittime
          @LatencyMin = latencymin
          @Latency = latency
          @QueryTimeRatio = querytimeratio
          @CheckRowsAvg = checkrowsavg
          @CpuTimeAvg = cputimeavg
          @IoWaitTimeAvg = iowaittimeavg
          @LatencyAvg = latencyavg
          @LockWaitTimeAvg = lockwaittimeavg
          @SentRows = sentrows
          @SentRowsAvg = sentrowsavg
          @AffectRowsAvg = affectrowsavg
        end

        def deserialize(params)
          @ExecTimes = params['ExecTimes']
          @SqlTemplateId = params['SqlTemplateId']
          @AffectRowsMin = params['AffectRowsMin']
          @SqlTemplate = params['SqlTemplate']
          @TableName = params['TableName']
          @AffectRowsMax = params['AffectRowsMax']
          @SqlType = params['SqlType']
          @AffectRows = params['AffectRows']
          @DB = params['DB']
          @LockWaitTimeMin = params['LockWaitTimeMin']
          @CpuTime = params['CpuTime']
          @IoWaitTimeMax = params['IoWaitTimeMax']
          @LockWaitTimeMax = params['LockWaitTimeMax']
          @CheckRowsMin = params['CheckRowsMin']
          @CheckRows = params['CheckRows']
          @CpuTimeMax = params['CpuTimeMax']
          @IoWaitTimeMin = params['IoWaitTimeMin']
          @LatencyMax = params['LatencyMax']
          @IoWaitTime = params['IoWaitTime']
          @CheckRowsMax = params['CheckRowsMax']
          @CpuTimeMin = params['CpuTimeMin']
          @SqlText = params['SqlText']
          @LockWaitTime = params['LockWaitTime']
          @LatencyMin = params['LatencyMin']
          @Latency = params['Latency']
          @QueryTimeRatio = params['QueryTimeRatio']
          @CheckRowsAvg = params['CheckRowsAvg']
          @CpuTimeAvg = params['CpuTimeAvg']
          @IoWaitTimeAvg = params['IoWaitTimeAvg']
          @LatencyAvg = params['LatencyAvg']
          @LockWaitTimeAvg = params['LockWaitTimeAvg']
          @SentRows = params['SentRows']
          @SentRowsAvg = params['SentRowsAvg']
          @AffectRowsAvg = params['AffectRowsAvg']
        end
      end

      # UpdateAgentSwitch请求参数结构体
      class UpdateAgentSwitchRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: Agent标识。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type AgentId: String
        # @param Switch: 停止或重连Agent，支持值包括："on" - 重连Agent， "off" - 停止Agent。
        # @type Switch: String
        # @param Product: 服务产品类型，仅支持 "dbbrain-mysql" - 自建MySQL。
        # @type Product: String

        attr_accessor :AgentId, :Switch, :Product

        def initialize(agentid=nil, switch=nil, product=nil)
          @AgentId = agentid
          @Switch = switch
          @Product = product
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @Switch = params['Switch']
          @Product = params['Product']
        end
      end

      # UpdateAgentSwitch返回参数结构体
      class UpdateAgentSwitchResponse < TencentCloud::Common::AbstractModel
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

      # UpdateDatabaseAutonomyStatus请求参数结构体
      class UpdateDatabaseAutonomyStatusRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。</p>
        # @type InstanceId: String
        # @param Product: <p>服务产品类型。取值：mongodb（云数据库 MongoDB）。</p>
        # @type Product: String
        # @param Type: <p>自治功能类型。取值：AutoIndexAdvice（索引推荐）。</p>
        # @type Type: String
        # @param Status: <p>开关状态。取值：0（关闭）、1（开启）。</p>
        # @type Status: Integer

        attr_accessor :InstanceId, :Product, :Type, :Status

        def initialize(instanceid=nil, product=nil, type=nil, status=nil)
          @InstanceId = instanceid
          @Product = product
          @Type = type
          @Status = status
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Product = params['Product']
          @Type = params['Type']
          @Status = params['Status']
        end
      end

      # UpdateDatabaseAutonomyStatus返回参数结构体
      class UpdateDatabaseAutonomyStatusResponse < TencentCloud::Common::AbstractModel
        # @param Status: <p>操作结果状态。取值：1（操作成功）。</p>
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :RequestId

        def initialize(status=nil, requestid=nil)
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # UpdateMonitorSwitch请求参数结构体
      class UpdateMonitorSwitchRequest < TencentCloud::Common::AbstractModel
        # @param Switch: 停止或重连Agent实例，支持值包括："on" - 重连实例， "off" - 停止实例。
        # @type Switch: String
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param Product: 服务产品类型，仅支持 "dbbrain-mysql" - 自建MySQL。
        # @type Product: String

        attr_accessor :Switch, :InstanceId, :Product

        def initialize(switch=nil, instanceid=nil, product=nil)
          @Switch = switch
          @InstanceId = instanceid
          @Product = product
        end

        def deserialize(params)
          @Switch = params['Switch']
          @InstanceId = params['InstanceId']
          @Product = params['Product']
        end
      end

      # UpdateMonitorSwitch返回参数结构体
      class UpdateMonitorSwitchResponse < TencentCloud::Common::AbstractModel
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

      # 用户配置的相关信息，包括邮件配置。
      class UserProfile < TencentCloud::Common::AbstractModel
        # @param ProfileId: 配置的id。
        # @type ProfileId: String
        # @param ProfileType: 配置类型，支持值包括："dbScan_mail_configuration" - 数据库巡检邮件配置，"scheduler_mail_configuration" - 定期生成邮件配置。
        # @type ProfileType: String
        # @param ProfileLevel: 配置级别，支持值包括："User" - 用户级别，"Instance" - 实例级别，其中数据库巡检邮件配置为用户级别，定期生成邮件配置为实例级别。
        # @type ProfileLevel: String
        # @param ProfileName: 配置名称。
        # @type ProfileName: String
        # @param ProfileInfo: 配置详情。
        # @type ProfileInfo: :class:`Tencentcloud::Dbbrain.v20210527.models.ProfileInfo`

        attr_accessor :ProfileId, :ProfileType, :ProfileLevel, :ProfileName, :ProfileInfo

        def initialize(profileid=nil, profiletype=nil, profilelevel=nil, profilename=nil, profileinfo=nil)
          @ProfileId = profileid
          @ProfileType = profiletype
          @ProfileLevel = profilelevel
          @ProfileName = profilename
          @ProfileInfo = profileinfo
        end

        def deserialize(params)
          @ProfileId = params['ProfileId']
          @ProfileType = params['ProfileType']
          @ProfileLevel = params['ProfileLevel']
          @ProfileName = params['ProfileName']
          unless params['ProfileInfo'].nil?
            @ProfileInfo = ProfileInfo.new
            @ProfileInfo.deserialize(params['ProfileInfo'])
          end
        end
      end

      # VerifyUserAccount请求参数结构体
      class VerifyUserAccountRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。可通过 [DescribeDiagDBInstances](https://cloud.tencent.com/document/api/1130/57798) 接口获取。
        # @type InstanceId: String
        # @param User: 数据库账号名。
        # @type User: String
        # @param Password: 数据库账号密码。
        # @type Password: String
        # @param Product: 服务产品类型，支持值："mysql" - 云数据库 MySQL；"cynosdb" - 云数据库 TDSQL-C for MySQL，默认为"mysql"。
        # @type Product: String

        attr_accessor :InstanceId, :User, :Password, :Product

        def initialize(instanceid=nil, user=nil, password=nil, product=nil)
          @InstanceId = instanceid
          @User = user
          @Password = password
          @Product = product
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @User = params['User']
          @Password = params['Password']
          @Product = params['Product']
        end
      end

      # VerifyUserAccount返回参数结构体
      class VerifyUserAccountResponse < TencentCloud::Common::AbstractModel
        # @param SessionToken: 会话token，有效期为5分钟。
        # @type SessionToken: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SessionToken, :RequestId

        def initialize(sessiontoken=nil, requestid=nil)
          @SessionToken = sessiontoken
          @RequestId = requestid
        end

        def deserialize(params)
          @SessionToken = params['SessionToken']
          @RequestId = params['RequestId']
        end
      end

      # 等待该锁资源的进程列表（死锁环的等待边）。
      class WaiterItem < TencentCloud::Common::AbstractModel
        # @param Mode: <p>该边持有或申请的锁模式。</p>
        # @type Mode: String
        # @param ExecutionContextId: <p>并行执行子线程 ID。0 表示主线程；大于 0 表示并行计划的 worker。SessionId + ExecutionContextId 组合可唯一区分并行执行下的 worker。</p>
        # @type ExecutionContextId: Integer
        # @param ProcessId: <p>进程内部指针，对应 Transactions[].Processes[].ProcessId。</p>
        # @type ProcessId: String
        # @param SessionId: <p>该边对应进程的 SPID，便于前端直接展示无需回查。</p>
        # @type SessionId: Integer
        # @param RequestType: <p>仅 Waiters 边有值。常见值：wait（普通等待）/ convert（锁转换，如从 S 升级到 X）。owner 边无此字段。</p>
        # @type RequestType: String

        attr_accessor :Mode, :ExecutionContextId, :ProcessId, :SessionId, :RequestType

        def initialize(mode=nil, executioncontextid=nil, processid=nil, sessionid=nil, requesttype=nil)
          @Mode = mode
          @ExecutionContextId = executioncontextid
          @ProcessId = processid
          @SessionId = sessionid
          @RequestType = requesttype
        end

        def deserialize(params)
          @Mode = params['Mode']
          @ExecutionContextId = params['ExecutionContextId']
          @ProcessId = params['ProcessId']
          @SessionId = params['SessionId']
          @RequestType = params['RequestType']
        end
      end

    end
  end
end

