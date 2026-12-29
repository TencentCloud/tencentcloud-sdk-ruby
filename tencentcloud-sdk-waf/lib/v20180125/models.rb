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
  module Waf
    module V20180125
      # DescribeAccessFastAnalysis接口的出参
      class AccessFieldValueRatioInfo < TencentCloud::Common::AbstractModel
        # @param Count: 日志条数
        # @type Count: Integer
        # @param Ratio: 对应的Value值的百分比
        # @type Ratio: Float
        # @param Value: 字段对应的值
        # @type Value: String

        attr_accessor :Count, :Ratio, :Value

        def initialize(count=nil, ratio=nil, value=nil)
          @Count = count
          @Ratio = ratio
          @Value = value
        end

        def deserialize(params)
          @Count = params['Count']
          @Ratio = params['Ratio']
          @Value = params['Value']
        end
      end

      # DescribeAccessIndex
      class AccessFullTextInfo < TencentCloud::Common::AbstractModel
        # @param CaseSensitive: 是否大小写敏感
        # @type CaseSensitive: Boolean
        # @param Tokenizer: 全文索引的分词符，字符串中每个字符代表一个分词符
        # @type Tokenizer: String
        # @param ContainZH: 是否包含中文
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContainZH: Boolean

        attr_accessor :CaseSensitive, :Tokenizer, :ContainZH

        def initialize(casesensitive=nil, tokenizer=nil, containzh=nil)
          @CaseSensitive = casesensitive
          @Tokenizer = tokenizer
          @ContainZH = containzh
        end

        def deserialize(params)
          @CaseSensitive = params['CaseSensitive']
          @Tokenizer = params['Tokenizer']
          @ContainZH = params['ContainZH']
        end
      end

      # 用于接口DescribeAccessHistogram 的出参
      class AccessHistogramItem < TencentCloud::Common::AbstractModel
        # @param BTime: 时间，单位ms
        # @type BTime: Integer
        # @param Count: 日志条数
        # @type Count: Integer
        # @param BeginTime: 时间，单位ms
        # @type BeginTime: Integer

        attr_accessor :BTime, :Count, :BeginTime
        extend Gem::Deprecate
        deprecate :BTime, :none, 2026, 12
        deprecate :BTime=, :none, 2026, 12

        def initialize(btime=nil, count=nil, begintime=nil)
          @BTime = btime
          @Count = count
          @BeginTime = begintime
        end

        def deserialize(params)
          @BTime = params['BTime']
          @Count = params['Count']
          @BeginTime = params['BeginTime']
        end
      end

      # 用于 DescribeAccessIndex 的出参
      class AccessKeyValueInfo < TencentCloud::Common::AbstractModel
        # @param Key: 需要配置键值或者元字段索引的字段
        # @type Key: String
        # @param Value: 字段的索引描述信息
        # @type Value: :class:`Tencentcloud::Waf.v20180125.models.AccessValueInfo`

        attr_accessor :Key, :Value

        def initialize(key=nil, value=nil)
          @Key = key
          @Value = value
        end

        def deserialize(params)
          @Key = params['Key']
          unless params['Value'].nil?
            @Value = AccessValueInfo.new
            @Value.deserialize(params['Value'])
          end
        end
      end

      # 单条日志数据描述
      class AccessLogInfo < TencentCloud::Common::AbstractModel
        # @param Time: 日志时间，单位ms
        # @type Time: Integer
        # @param TopicId: 日志主题ID
        # @type TopicId: String
        # @param TopicName: 日志主题名称
        # @type TopicName: String
        # @param Source: 日志来源IP
        # @type Source: String
        # @param FileName: 日志文件名称
        # @type FileName: String
        # @param PkgId: 日志上报请求包的ID
        # @type PkgId: String
        # @param PkgLogId: 请求包内日志的ID
        # @type PkgLogId: String
        # @param LogJson: 日志内容的Json序列化字符串
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogJson: String

        attr_accessor :Time, :TopicId, :TopicName, :Source, :FileName, :PkgId, :PkgLogId, :LogJson

        def initialize(time=nil, topicid=nil, topicname=nil, source=nil, filename=nil, pkgid=nil, pkglogid=nil, logjson=nil)
          @Time = time
          @TopicId = topicid
          @TopicName = topicname
          @Source = source
          @FileName = filename
          @PkgId = pkgid
          @PkgLogId = pkglogid
          @LogJson = logjson
        end

        def deserialize(params)
          @Time = params['Time']
          @TopicId = params['TopicId']
          @TopicName = params['TopicName']
          @Source = params['Source']
          @FileName = params['FileName']
          @PkgId = params['PkgId']
          @PkgLogId = params['PkgLogId']
          @LogJson = params['LogJson']
        end
      end

      # 日志KeyValue对
      class AccessLogItem < TencentCloud::Common::AbstractModel
        # @param Key: 日记Key
        # @type Key: String
        # @param Value: 日志Value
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

      # 日志KeyValue对数组，用于搜索访问日志
      class AccessLogItems < TencentCloud::Common::AbstractModel
        # @param Data: 分析结果返回的KV数据对
        # @type Data: Array

        attr_accessor :Data

        def initialize(data=nil)
          @Data = data
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              accesslogitem_tmp = AccessLogItem.new
              accesslogitem_tmp.deserialize(i)
              @Data << accesslogitem_tmp
            end
          end
        end
      end

      # DescribeAccessIndex接口的出参数
      class AccessRuleInfo < TencentCloud::Common::AbstractModel
        # @param FullText: 全文索引配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FullText: :class:`Tencentcloud::Waf.v20180125.models.AccessFullTextInfo`
        # @param KeyValue: 键值索引配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KeyValue: :class:`Tencentcloud::Waf.v20180125.models.AccessRuleKeyValueInfo`
        # @param Tag: 元字段索引配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tag: :class:`Tencentcloud::Waf.v20180125.models.AccessRuleTagInfo`

        attr_accessor :FullText, :KeyValue, :Tag

        def initialize(fulltext=nil, keyvalue=nil, tag=nil)
          @FullText = fulltext
          @KeyValue = keyvalue
          @Tag = tag
        end

        def deserialize(params)
          unless params['FullText'].nil?
            @FullText = AccessFullTextInfo.new
            @FullText.deserialize(params['FullText'])
          end
          unless params['KeyValue'].nil?
            @KeyValue = AccessRuleKeyValueInfo.new
            @KeyValue.deserialize(params['KeyValue'])
          end
          unless params['Tag'].nil?
            @Tag = AccessRuleTagInfo.new
            @Tag.deserialize(params['Tag'])
          end
        end
      end

      # DescribeAccessIndex接口的出参
      class AccessRuleKeyValueInfo < TencentCloud::Common::AbstractModel
        # @param CaseSensitive: 是否大小写敏感
        # @type CaseSensitive: Boolean
        # @param KeyValues: 需要建立索引的键值对信息；最大只能配置100个键值对
        # @type KeyValues: Array

        attr_accessor :CaseSensitive, :KeyValues

        def initialize(casesensitive=nil, keyvalues=nil)
          @CaseSensitive = casesensitive
          @KeyValues = keyvalues
        end

        def deserialize(params)
          @CaseSensitive = params['CaseSensitive']
          unless params['KeyValues'].nil?
            @KeyValues = []
            params['KeyValues'].each do |i|
              accesskeyvalueinfo_tmp = AccessKeyValueInfo.new
              accesskeyvalueinfo_tmp.deserialize(i)
              @KeyValues << accesskeyvalueinfo_tmp
            end
          end
        end
      end

      # DescribeAccessIndex接口的出参
      class AccessRuleTagInfo < TencentCloud::Common::AbstractModel
        # @param CaseSensitive: 是否大小写敏感
        # @type CaseSensitive: Boolean
        # @param KeyValues: 标签索引配置中的字段信息
        # @type KeyValues: Array

        attr_accessor :CaseSensitive, :KeyValues

        def initialize(casesensitive=nil, keyvalues=nil)
          @CaseSensitive = casesensitive
          @KeyValues = keyvalues
        end

        def deserialize(params)
          @CaseSensitive = params['CaseSensitive']
          unless params['KeyValues'].nil?
            @KeyValues = []
            params['KeyValues'].each do |i|
              accesskeyvalueinfo_tmp = AccessKeyValueInfo.new
              accesskeyvalueinfo_tmp.deserialize(i)
              @KeyValues << accesskeyvalueinfo_tmp
            end
          end
        end
      end

      # 用于DescribeAccessIndex接口的出参
      class AccessValueInfo < TencentCloud::Common::AbstractModel
        # @param Type: 字段类型，目前支持的类型有：long、text、double
        # @type Type: String
        # @param Tokenizer: 字段的分词符，只有当字段类型为text时才有意义；输入字符串中的每个字符代表一个分词符
        # @type Tokenizer: String
        # @param SqlFlag: 字段是否开启分析功能
        # @type SqlFlag: Boolean
        # @param ContainZH: 是否包含中文
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContainZH: Boolean

        attr_accessor :Type, :Tokenizer, :SqlFlag, :ContainZH

        def initialize(type=nil, tokenizer=nil, sqlflag=nil, containzh=nil)
          @Type = type
          @Tokenizer = tokenizer
          @SqlFlag = sqlflag
          @ContainZH = containzh
        end

        def deserialize(params)
          @Type = params['Type']
          @Tokenizer = params['Tokenizer']
          @SqlFlag = params['SqlFlag']
          @ContainZH = params['ContainZH']
        end
      end

      # AddAntiFakeUrl请求参数结构体
      class AddAntiFakeUrlRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Name: 名称
        # @type Name: String
        # @param Uri: 需要防护的 URL 路径
        # @type Uri: String

        attr_accessor :Domain, :Name, :Uri

        def initialize(domain=nil, name=nil, uri=nil)
          @Domain = domain
          @Name = name
          @Uri = uri
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Name = params['Name']
          @Uri = params['Uri']
        end
      end

      # AddAntiFakeUrl返回参数结构体
      class AddAntiFakeUrlResponse < TencentCloud::Common::AbstractModel
        # @param Result: 结果
        # @type Result: String
        # @param Id: 规则ID
        # @type Id: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Id, :RequestId

        def initialize(result=nil, id=nil, requestid=nil)
          @Result = result
          @Id = id
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Id = params['Id']
          @RequestId = params['RequestId']
        end
      end

      # AddAntiInfoLeakRules请求参数结构体
      class AddAntiInfoLeakRulesRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Name: 规则名称
        # @type Name: String
        # @param ActionType: 动作，0（告警）、1（替换）、2（仅显示前四位）、3（仅显示后四位）、4（阻断）
        # @type ActionType: Integer
        # @param Strategies: 策略详情
        # @type Strategies: Array
        # @param Uri: 网址
        # @type Uri: String

        attr_accessor :Domain, :Name, :ActionType, :Strategies, :Uri

        def initialize(domain=nil, name=nil, actiontype=nil, strategies=nil, uri=nil)
          @Domain = domain
          @Name = name
          @ActionType = actiontype
          @Strategies = strategies
          @Uri = uri
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Name = params['Name']
          @ActionType = params['ActionType']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              strategyforantiinfoleak_tmp = StrategyForAntiInfoLeak.new
              strategyforantiinfoleak_tmp.deserialize(i)
              @Strategies << strategyforantiinfoleak_tmp
            end
          end
          @Uri = params['Uri']
        end
      end

      # AddAntiInfoLeakRules返回参数结构体
      class AddAntiInfoLeakRulesResponse < TencentCloud::Common::AbstractModel
        # @param RuleId: 规则ID
        # @type RuleId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleId, :RequestId

        def initialize(ruleid=nil, requestid=nil)
          @RuleId = ruleid
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @RequestId = params['RequestId']
        end
      end

      # AddAreaBanAreas请求参数结构体
      class AddAreaBanAreasRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要修改的域名
        # @type Domain: String
        # @param Areas: 需要新增的封禁地域
        # @type Areas: Array
        # @param Edition: waf版本信息，sparta-waf或者clb-waf，其他无效，请一定填写
        # @type Edition: String
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`

        attr_accessor :Domain, :Areas, :Edition, :JobType, :JobDateTime

        def initialize(domain=nil, areas=nil, edition=nil, jobtype=nil, jobdatetime=nil)
          @Domain = domain
          @Areas = areas
          @Edition = edition
          @JobType = jobtype
          @JobDateTime = jobdatetime
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Areas = params['Areas']
          @Edition = params['Edition']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
        end
      end

      # AddAreaBanAreas返回参数结构体
      class AddAreaBanAreasResponse < TencentCloud::Common::AbstractModel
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

      # AddAttackWhiteRule请求参数结构体
      class AddAttackWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Status: 规则状态，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Rules: 匹配规则项列表
        # @type Rules: Array
        # @param RuleId: 规则序号
        # @type RuleId: Integer
        # @param SignatureId: 规则Id
        # @type SignatureId: String
        # @param SignatureIds: 加白的规则ID列表
        # @type SignatureIds: Array
        # @param TypeIds: 加白的大类规则ID
        # @type TypeIds: Array
        # @param Mode: 0:按照特定规则ID加白, 1:按照规则类型加白
        # @type Mode: Integer
        # @param Name: 规则名
        # @type Name: String

        attr_accessor :Domain, :Status, :Rules, :RuleId, :SignatureId, :SignatureIds, :TypeIds, :Mode, :Name

        def initialize(domain=nil, status=nil, rules=nil, ruleid=nil, signatureid=nil, signatureids=nil, typeids=nil, mode=nil, name=nil)
          @Domain = domain
          @Status = status
          @Rules = rules
          @RuleId = ruleid
          @SignatureId = signatureid
          @SignatureIds = signatureids
          @TypeIds = typeids
          @Mode = mode
          @Name = name
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Status = params['Status']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              userwhiteruleitem_tmp = UserWhiteRuleItem.new
              userwhiteruleitem_tmp.deserialize(i)
              @Rules << userwhiteruleitem_tmp
            end
          end
          @RuleId = params['RuleId']
          @SignatureId = params['SignatureId']
          @SignatureIds = params['SignatureIds']
          @TypeIds = params['TypeIds']
          @Mode = params['Mode']
          @Name = params['Name']
        end
      end

      # AddAttackWhiteRule返回参数结构体
      class AddAttackWhiteRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleId: 规则总数
        # @type RuleId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleId, :RequestId

        def initialize(ruleid=nil, requestid=nil)
          @RuleId = ruleid
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @RequestId = params['RequestId']
        end
      end

      # AddBatchCustomRule请求参数结构体
      class AddBatchCustomRuleRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>规则名称</p>
        # @type Name: String
        # @param ExpireTime: <p>如果没有设置JobDateTime字段则用此字段，0表示永久生效，其它表示定时生效的截止时间（单位为秒）</p>
        # @type ExpireTime: Integer
        # @param SortId: <p>优先级</p>
        # @type SortId: Integer
        # @param ActionType: <p>动作类型，1代表阻断，2代表人机识别，3代表观察，4代表重定向</p>
        # @type ActionType: Integer
        # @param Redirect: <p>重定向地址</p>
        # @type Redirect: String
        # @param Bypass: <p>加白模块</p>
        # @type Bypass: String
        # @param Remark: <p>备注</p>
        # @type Remark: String
        # @param EventId: <p>事件Id</p>
        # @type EventId: String
        # @param Domains: <p>域名列表</p>
        # @type Domains: Array
        # @param Strategies: <p>策略详情列表</p>
        # @type Strategies: Array
        # @param JobType: <p>规则执行的方式，TimedJob为定时执行，CronJob为周期执行</p>
        # @type JobType: String
        # @param JobDateTime: <p>定时任务配置</p>
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param LogicalOp: <p>匹配条件的逻辑关系，支持and、or，分别表示多个逻辑匹配条件是与、或的关系</p>
        # @type LogicalOp: String
        # @param PageId: <p>页面ID</p>
        # @type PageId: String
        # @param ActionRatio: <p>动作灰度比例</p>
        # @type ActionRatio: Integer
        # @param GroupIds: <p>绑定的防护组ID</p>
        # @type GroupIds: Array
        # @param Preview: 自定义规则预览开关
        # 枚举值：
        # 0：关闭预览
        # 1：开启预览
        # 默认值：0
        # 开启后仅记录规则命中并继续匹配后续规则，不执行本规则配置的防护动作。仅支持自定义规则，启用时动作灰度比例须为100；不支持精准白名单和小程序规则。仅支持CNAME接入或云原生清洗接入，启用预览前须开启规则。
        # @type Preview: Integer

        attr_accessor :Name, :ExpireTime, :SortId, :ActionType, :Redirect, :Bypass, :Remark, :EventId, :Domains, :Strategies, :JobType, :JobDateTime, :LogicalOp, :PageId, :ActionRatio, :GroupIds, :Preview

        def initialize(name=nil, expiretime=nil, sortid=nil, actiontype=nil, redirect=nil, bypass=nil, remark=nil, eventid=nil, domains=nil, strategies=nil, jobtype=nil, jobdatetime=nil, logicalop=nil, pageid=nil, actionratio=nil, groupids=nil, preview=nil)
          @Name = name
          @ExpireTime = expiretime
          @SortId = sortid
          @ActionType = actiontype
          @Redirect = redirect
          @Bypass = bypass
          @Remark = remark
          @EventId = eventid
          @Domains = domains
          @Strategies = strategies
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @LogicalOp = logicalop
          @PageId = pageid
          @ActionRatio = actionratio
          @GroupIds = groupids
          @Preview = preview
        end

        def deserialize(params)
          @Name = params['Name']
          @ExpireTime = params['ExpireTime']
          @SortId = params['SortId']
          @ActionType = params['ActionType']
          @Redirect = params['Redirect']
          @Bypass = params['Bypass']
          @Remark = params['Remark']
          @EventId = params['EventId']
          @Domains = params['Domains']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @Strategies << strategy_tmp
            end
          end
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @LogicalOp = params['LogicalOp']
          @PageId = params['PageId']
          @ActionRatio = params['ActionRatio']
          @GroupIds = params['GroupIds']
          @Preview = params['Preview']
        end
      end

      # AddBatchCustomRule返回参数结构体
      class AddBatchCustomRuleResponse < TencentCloud::Common::AbstractModel
        # @param Res: <p>操作成功</p>
        # @type Res: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Res, :RequestId

        def initialize(res=nil, requestid=nil)
          @Res = res
          @RequestId = requestid
        end

        def deserialize(params)
          @Res = params['Res']
          @RequestId = params['RequestId']
        end
      end

      # AddBatchCustomWhiteRule请求参数结构体
      class AddBatchCustomWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param Name: 规则名称
        # @type Name: String
        # @param SortId: 优先级
        # @type SortId: Integer
        # @param Strategies: 策略详情
        # @type Strategies: Array
        # @param Bypass: 加白的模块，owasp：Web防护-规则引擎、ai：Web防护-AI引擎、ip_auto_deny：IP封禁、geoip：访问控制-地域封禁、acl：访问控制-自定义规则、cc：CC防护、antileakage：信息防泄漏防护、bwip：IP黑白名单、botrpc：BOT防护、api：API安全、applet：小程序防护
        # @type Bypass: Array
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param Domains: 域名列表，如果绑定的是批量域名，和GroupIds参数二选一
        # @type Domains: Array
        # @param GroupIds: 防护对象组ID列表，如果绑定的是防护对象组，和Domains参数二选一
        # @type GroupIds: Array
        # @param LogicalOp: 匹配条件的逻辑关系，支持and、or，分别表示多个逻辑匹配条件是与、或的关系
        # @type LogicalOp: String

        attr_accessor :Name, :SortId, :Strategies, :Bypass, :JobType, :JobDateTime, :Domains, :GroupIds, :LogicalOp

        def initialize(name=nil, sortid=nil, strategies=nil, bypass=nil, jobtype=nil, jobdatetime=nil, domains=nil, groupids=nil, logicalop=nil)
          @Name = name
          @SortId = sortid
          @Strategies = strategies
          @Bypass = bypass
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @Domains = domains
          @GroupIds = groupids
          @LogicalOp = logicalop
        end

        def deserialize(params)
          @Name = params['Name']
          @SortId = params['SortId']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @Strategies << strategy_tmp
            end
          end
          @Bypass = params['Bypass']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @Domains = params['Domains']
          @GroupIds = params['GroupIds']
          @LogicalOp = params['LogicalOp']
        end
      end

      # AddBatchCustomWhiteRule返回参数结构体
      class AddBatchCustomWhiteRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleId: 添加成功的规则ID
        # @type RuleId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleId, :RequestId

        def initialize(ruleid=nil, requestid=nil)
          @RuleId = ruleid
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @RequestId = params['RequestId']
        end
      end

      # AddBlockPage请求参数结构体
      class AddBlockPageRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>展示的名称，长度不能超过30个字符</p>
        # @type Name: String
        # @param Status: <p>HTTP状态码，可选的为2XX、4XX、624（CLB-WAF类型的域名只允许应用状态码为624的自定义拦截页面）</p>
        # @type Status: Integer
        # @param ContentType: <p>HTTP返回的Content-Type，可选的为application/json、application/html、text/html</p>
        # @type ContentType: String
        # @param Html: <p>自定义页面的HTML代码，长度不能超过10240个字符</p>
        # @type Html: String
        # @param CustomHeaders: <p>自定义头部信息</p>
        # @type CustomHeaders: Array
        # @param Id: <p>记录ID，新增传空；编辑则传对应ID接口</p>
        # @type Id: String
        # @param Desc: <p>页面描述</p>
        # @type Desc: String
        # @param Tags: <p>标签信息</p>
        # @type Tags: Array

        attr_accessor :Name, :Status, :ContentType, :Html, :CustomHeaders, :Id, :Desc, :Tags

        def initialize(name=nil, status=nil, contenttype=nil, html=nil, customheaders=nil, id=nil, desc=nil, tags=nil)
          @Name = name
          @Status = status
          @ContentType = contenttype
          @Html = html
          @CustomHeaders = customheaders
          @Id = id
          @Desc = desc
          @Tags = tags
        end

        def deserialize(params)
          @Name = params['Name']
          @Status = params['Status']
          @ContentType = params['ContentType']
          @Html = params['Html']
          unless params['CustomHeaders'].nil?
            @CustomHeaders = []
            params['CustomHeaders'].each do |i|
              customheader_tmp = CustomHeader.new
              customheader_tmp.deserialize(i)
              @CustomHeaders << customheader_tmp
            end
          end
          @Id = params['Id']
          @Desc = params['Desc']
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

      # AddBlockPage返回参数结构体
      class AddBlockPageResponse < TencentCloud::Common::AbstractModel
        # @param Id: <p>页面id</p>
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

      # AddBypassAllRule请求参数结构体
      class AddBypassAllRuleRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # AddBypassAllRule返回参数结构体
      class AddBypassAllRuleResponse < TencentCloud::Common::AbstractModel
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

      # AddCustomRule请求参数结构体
      class AddCustomRuleRequest < TencentCloud::Common::AbstractModel
        # @param Name: 规则名称
        # 入参限制：1-128个字符，不允许特殊字符
        # @type Name: String
        # @param SortId: 优先级，0-100的整数，数字越小，代表这条规则的执行优先级越高
        # 默认值：0
        # @type SortId: String
        # @param Strategies: 策略详情
        # @type Strategies: Array
        # @param Domain: 需要添加策略的域名
        # @type Domain: String
        # @param ActionType: 动作类型
        # 取值说明：1-阻断，2-人机识别（滑块），3-观察，4-重定向，5-JS校验，6-人机识别（无感验证-拦截），7-人机识别（无感验证-观察），8-语音验证码
        # 入参限制：必填，取值范围为1-8
        # 约束条件：当ActionType为4（重定向）时，Redirect参数不能为空
        # @type ActionType: String
        # @param Redirect: 如果动作是重定向，则表示重定向的地址；其他情况可以为空
        # @type Redirect: String
        # @param ExpireTime: 过期时间，单位为秒级时间戳，例如1677254399表示过期时间为2023-02-24 23:59:59
        # 取值说明：0表示永不过期
        # 默认值：0（解析失败时也默认为0）
        # @type ExpireTime: String
        # @param Edition: WAF实例类型，sparta-waf表示SAAS型WAF，clb-waf表示负载均衡型WAF
        # @type Edition: String
        # @param Bypass: 放行时是否继续执行其它检查逻辑，继续执行地域封禁防护：geoip、继续执行CC策略防护：cc、继续执行WEB应用防护：owasp、继续执行AI引擎防护：ai、继续执行信息防泄漏防护：antileakage。如果多个勾选那么以,串接。默认是"geoip,cc,owasp,ai,antileakage"
        # @type Bypass: String
        # @param EventId: 添加规则的来源，默认为空
        # @type EventId: String
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 规则执行的时间
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param Source: 规则来源，判断是不是小程序的
        # @type Source: String
        # @param Label: 规则标签，小程序规则用，标识是内置规则还是自定义规则
        # @type Label: String
        # @param Status: 规则开关状态，0表示关闭，1表示开启，小程序风控规则传该值
        # @type Status: Integer
        # @param PageId: 拦截页面id
        # @type PageId: String
        # @param LogicalOp: 匹配条件的逻辑关系，支持and、or，分别表示多个逻辑匹配条件是与、或的关系
        # 默认值：and
        # 入参限制：不区分大小写，仅支持and或or
        # @type LogicalOp: String
        # @param ActionRatio: 动作灰度比例，即规则命中后执行动作的流量百分比
        # 取值范围：1-100
        # 默认值：100（全量生效）
        # @type ActionRatio: Integer
        # @param Preview: 自定义规则预览开关
        # 枚举值：
        # 0：关闭预览
        # 1：开启预览
        # 默认值：0
        # 开启后仅记录规则命中并继续匹配后续规则，不执行本规则配置的防护动作。仅支持自定义规则，启用时动作灰度比例须为100；不支持精准白名单和小程序规则。仅支持CNAME接入或云原生清洗接入，启用预览前须开启规则。
        # @type Preview: Integer

        attr_accessor :Name, :SortId, :Strategies, :Domain, :ActionType, :Redirect, :ExpireTime, :Edition, :Bypass, :EventId, :JobType, :JobDateTime, :Source, :Label, :Status, :PageId, :LogicalOp, :ActionRatio, :Preview
        extend Gem::Deprecate
        deprecate :Bypass, :none, 2026, 12
        deprecate :Bypass=, :none, 2026, 12

        def initialize(name=nil, sortid=nil, strategies=nil, domain=nil, actiontype=nil, redirect=nil, expiretime=nil, edition=nil, bypass=nil, eventid=nil, jobtype=nil, jobdatetime=nil, source=nil, label=nil, status=nil, pageid=nil, logicalop=nil, actionratio=nil, preview=nil)
          @Name = name
          @SortId = sortid
          @Strategies = strategies
          @Domain = domain
          @ActionType = actiontype
          @Redirect = redirect
          @ExpireTime = expiretime
          @Edition = edition
          @Bypass = bypass
          @EventId = eventid
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @Source = source
          @Label = label
          @Status = status
          @PageId = pageid
          @LogicalOp = logicalop
          @ActionRatio = actionratio
          @Preview = preview
        end

        def deserialize(params)
          @Name = params['Name']
          @SortId = params['SortId']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @Strategies << strategy_tmp
            end
          end
          @Domain = params['Domain']
          @ActionType = params['ActionType']
          @Redirect = params['Redirect']
          @ExpireTime = params['ExpireTime']
          @Edition = params['Edition']
          @Bypass = params['Bypass']
          @EventId = params['EventId']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @Source = params['Source']
          @Label = params['Label']
          @Status = params['Status']
          @PageId = params['PageId']
          @LogicalOp = params['LogicalOp']
          @ActionRatio = params['ActionRatio']
          @Preview = params['Preview']
        end
      end

      # AddCustomRule返回参数结构体
      class AddCustomRuleResponse < TencentCloud::Common::AbstractModel
        # @param Success: 操作的状态码，如果所有的资源操作成功则返回的是成功的状态码，如果有资源操作失败则需要解析Message的内容来查看哪个资源失败
        # @type Success: :class:`Tencentcloud::Waf.v20180125.models.ResponseCode`
        # @param RuleId: 添加成功的规则ID
        # @type RuleId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Success, :RuleId, :RequestId

        def initialize(success=nil, ruleid=nil, requestid=nil)
          @Success = success
          @RuleId = ruleid
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Success'].nil?
            @Success = ResponseCode.new
            @Success.deserialize(params['Success'])
          end
          @RuleId = params['RuleId']
          @RequestId = params['RequestId']
        end
      end

      # AddCustomWhiteRule请求参数结构体
      class AddCustomWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param Name: 规则名称
        # @type Name: String
        # @param SortId: 优先级
        # @type SortId: String
        # @param Strategies: 策略详情
        # @type Strategies: Array
        # @param Domain: 需要添加策略的域名
        # @type Domain: String
        # @param Bypass: 放行的模块，多个模块之间用逗号连接。支持的模块：acl（自定义规则）、owasp（规则引擎）、webshell（恶意文件检测）、geoip（地域封禁）、bwip（IP黑白名单）、cc、botrpc（BOT防护）、antileakage（信息防泄露）、api（API安全）、ai（AI引擎）、ip_auto_deny（IP封禁）、applet（小程序流量风控）
        # @type Bypass: String
        # @param ExpireTime: 如果没有设置JobDateTime字段则用此字段，0表示永久生效，其它表示定时生效的截止时间（单位为秒）
        # @type ExpireTime: String
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param LogicalOp: 匹配条件的逻辑关系，支持and、or，分别表示多个逻辑匹配条件是与、或的关系
        # @type LogicalOp: String

        attr_accessor :Name, :SortId, :Strategies, :Domain, :Bypass, :ExpireTime, :JobType, :JobDateTime, :LogicalOp

        def initialize(name=nil, sortid=nil, strategies=nil, domain=nil, bypass=nil, expiretime=nil, jobtype=nil, jobdatetime=nil, logicalop=nil)
          @Name = name
          @SortId = sortid
          @Strategies = strategies
          @Domain = domain
          @Bypass = bypass
          @ExpireTime = expiretime
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @LogicalOp = logicalop
        end

        def deserialize(params)
          @Name = params['Name']
          @SortId = params['SortId']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @Strategies << strategy_tmp
            end
          end
          @Domain = params['Domain']
          @Bypass = params['Bypass']
          @ExpireTime = params['ExpireTime']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @LogicalOp = params['LogicalOp']
        end
      end

      # AddCustomWhiteRule返回参数结构体
      class AddCustomWhiteRuleResponse < TencentCloud::Common::AbstractModel
        # @param Success: 操作的状态码，如果所有的资源操作成功则返回的是成功的状态码，如果有资源操作失败则需要解析Message的内容来查看哪个资源失败
        # @type Success: :class:`Tencentcloud::Waf.v20180125.models.ResponseCode`
        # @param RuleId: 添加成功的规则ID
        # @type RuleId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Success, :RuleId, :RequestId

        def initialize(success=nil, ruleid=nil, requestid=nil)
          @Success = success
          @RuleId = ruleid
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Success'].nil?
            @Success = ResponseCode.new
            @Success.deserialize(params['Success'])
          end
          @RuleId = params['RuleId']
          @RequestId = params['RequestId']
        end
      end

      # AddDomainWhiteRule请求参数结构体
      class AddDomainWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要添加的域名
        # @type Domain: String
        # @param Rules: 需要添加的规则
        # @type Rules: Array
        # @param Url: 需要添加的规则url
        # @type Url: String
        # @param Function: 规则的方法
        # @type Function: String
        # @param Status: 规则的开关，0表示规则关闭，1表示规则打开
        # @type Status: Integer

        attr_accessor :Domain, :Rules, :Url, :Function, :Status

        def initialize(domain=nil, rules=nil, url=nil, function=nil, status=nil)
          @Domain = domain
          @Rules = rules
          @Url = url
          @Function = function
          @Status = status
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Rules = params['Rules']
          @Url = params['Url']
          @Function = params['Function']
          @Status = params['Status']
        end
      end

      # AddDomainWhiteRule返回参数结构体
      class AddDomainWhiteRuleResponse < TencentCloud::Common::AbstractModel
        # @param Id: 规则id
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

      # AddLLMSdkAccess请求参数结构体
      class AddLLMSdkAccessRequest < TencentCloud::Common::AbstractModel
        # @param Name: 要接入的应用名称
        # @type Name: String
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param Remark: 备注
        # @type Remark: String

        attr_accessor :Name, :InstanceId, :Remark

        def initialize(name=nil, instanceid=nil, remark=nil)
          @Name = name
          @InstanceId = instanceid
          @Remark = remark
        end

        def deserialize(params)
          @Name = params['Name']
          @InstanceId = params['InstanceId']
          @Remark = params['Remark']
        end
      end

      # AddLLMSdkAccess返回参数结构体
      class AddLLMSdkAccessResponse < TencentCloud::Common::AbstractModel
        # @param Domain: 服务id
        # @type Domain: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Domain, :RequestId

        def initialize(domain=nil, requestid=nil)
          @Domain = domain
          @RequestId = requestid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @RequestId = params['RequestId']
        end
      end

      # AddResponsePage请求参数结构体
      class AddResponsePageRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>展示的名称，长度不能超过30个字符</p>
        # @type Name: String
        # @param Status: <p>HTTP状态码，可选的为5XX</p>
        # @type Status: Integer
        # @param ContentType: <p>HTTP返回的Content-Type，可选的为application/json、application/html、text/html</p>
        # @type ContentType: String
        # @param Html: <p>自定义页面的HTML代码，长度不能超过10240个字符</p>
        # @type Html: String
        # @param CustomHeaders: <p>自定义头部信息</p>
        # @type CustomHeaders: Array
        # @param Id: <p>记录ID，新增传空；编辑则传对应ID接口</p>
        # @type Id: String
        # @param Desc: <p>页面描述</p>
        # @type Desc: String
        # @param Tags: <p>标签信息</p>
        # @type Tags: Array

        attr_accessor :Name, :Status, :ContentType, :Html, :CustomHeaders, :Id, :Desc, :Tags

        def initialize(name=nil, status=nil, contenttype=nil, html=nil, customheaders=nil, id=nil, desc=nil, tags=nil)
          @Name = name
          @Status = status
          @ContentType = contenttype
          @Html = html
          @CustomHeaders = customheaders
          @Id = id
          @Desc = desc
          @Tags = tags
        end

        def deserialize(params)
          @Name = params['Name']
          @Status = params['Status']
          @ContentType = params['ContentType']
          @Html = params['Html']
          unless params['CustomHeaders'].nil?
            @CustomHeaders = []
            params['CustomHeaders'].each do |i|
              customheader_tmp = CustomHeader.new
              customheader_tmp.deserialize(i)
              @CustomHeaders << customheader_tmp
            end
          end
          @Id = params['Id']
          @Desc = params['Desc']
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

      # AddResponsePage返回参数结构体
      class AddResponsePageResponse < TencentCloud::Common::AbstractModel
        # @param Id: <p>页面id</p>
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

      # AddSpartaProtection请求参数结构体
      class AddSpartaProtectionRequest < TencentCloud::Common::AbstractModel
        # @param Domain: <p>需要防护的域名</p>
        # @type Domain: String
        # @param CertType: <p>证书类型。<br>0：仅配置HTTP监听端口，没有证书<br>1：证书来源为自有证书<br>2：证书来源为托管证书</p>
        # @type CertType: Integer
        # @param IsCdn: <p>waf前是否部署有七层代理服务。<br>0：没有部署代理服务<br>1：有部署代理服务，waf将使用XFF获取客户端IP<br>2：有部署代理服务，waf将使用remote_addr获取客户端IP<br>3：有部署代理服务，waf将使用ip_headers中的自定义header获取客户端IP</p>
        # @type IsCdn: Integer
        # @param UpstreamType: <p>回源类型。<br>0：通过IP回源<br>1：通过域名回源</p>
        # @type UpstreamType: Integer
        # @param IsWebsocket: <p>是否开启WebSocket支持。<br>0：关闭<br>1：开启</p>
        # @type IsWebsocket: Integer
        # @param LoadBalance: <p>回源负载均衡策略。<br>0：轮询<br>1：IP hash<br>2：加权轮询</p>
        # @type LoadBalance: String
        # @param Ports: <p>服务端口列表配置。<br>NginxServerId：新增域名时填&#39;0&#39;<br>Port：监听端口号<br>Protocol：端口协议<br>UpstreamPort：与Port相同<br>UpstreamProtocol：与Protocol相同</p>
        # @type Ports: Array
        # @param IsKeepAlive: <p>必填项，是否开启长连接。<br>0： 短连接<br>1： 长连接</p>
        # @type IsKeepAlive: String
        # @param InstanceID: <p>必填项，域名所属实例id</p>
        # @type InstanceID: String
        # @param HttpsRewrite: <p>是否开启HTTP强制跳转到HTTPS。0：不强制跳转1：开启强制跳转</p>
        # @type HttpsRewrite: Integer
        # @param IsHttp2: <p>是否开启HTTP2，需要开启HTTPS协议支持。0：关闭1：开启</p>
        # @type IsHttp2: Integer
        # @param ActiveCheck: <p>是否开启主动健康检测。0：不开启1：开启</p>
        # @type ActiveCheck: Integer
        # @param CipherTemplate: <p>加密套件模板。0：不支持选择，使用默认模板  1：通用型模板 2：安全型模板3：自定义模板</p>
        # @type CipherTemplate: Integer
        # @param Cert: <p>CertType为1时，需要填充此参数，表示自有证书的证书链</p>
        # @type Cert: String
        # @param PrivateKey: <p>CertType为1时，需要填充此参数，表示自有证书的私钥</p>
        # @type PrivateKey: String
        # @param SSLId: <p>CertType为2时，需要填充此参数，表示腾讯云SSL平台托管的证书id</p>
        # @type SSLId: String
        # @param ResourceId: <p>Waf的资源ID。</p>
        # @type ResourceId: String
        # @param IpHeaders: <p>IsCdn为3时，需要填此参数，表示自定义header</p>
        # @type IpHeaders: Array
        # @param UpstreamScheme: <p>服务配置有HTTPS端口时，HTTPS的回源协议。<br>http：使用http协议回源，和HttpsUpstreamPort配合使用<br>https：使用https协议回源</p>
        # @type UpstreamScheme: String
        # @param HttpsUpstreamPort: <p>HTTPS回源端口,仅UpstreamScheme为http时需要填当前字段</p>
        # @type HttpsUpstreamPort: String
        # @param IsGray: <p>是否开启灰度，0表示不开启灰度。</p>
        # @type IsGray: Integer
        # @param GrayAreas: <p>灰度的地区</p>
        # @type GrayAreas: Array
        # @param UpstreamDomain: <p>域名回源时的回源域名。UpstreamType为1时，需要填充此字段</p>
        # @type UpstreamDomain: String
        # @param SrcList: <p>IP回源时的回源IP列表。UpstreamType为0时，需要填充此字段</p>
        # @type SrcList: Array
        # @param Edition: <p>WAF实例类型。<br>sparta-waf：SAAS型WAF<br>clb-waf：负载均衡型WAF<br>cdn-waf：CDN上的Web防护能力</p>
        # @type Edition: String
        # @param Anycast: <p>目前填0即可。anycast IP类型开关： 0 普通IP 1 Anycast IP</p>
        # @type Anycast: Integer
        # @param Weights: <p>回源IP列表各IP的权重，和SrcList一一对应。当且仅当UpstreamType为0，并且SrcList有多个IP，并且LoadBalance为2时需要填写，否则填 []</p>
        # @type Weights: Array
        # @param TLSVersion: <p>TLS版本信息</p>
        # @type TLSVersion: Integer
        # @param Ciphers: <p>自定义的加密套件列表。CipherTemplate为3时需要填此字段，表示自定义的加密套件，值通过DescribeCiphersDetail接口获取。</p>
        # @type Ciphers: Array
        # @param ProxyConnectTimeout: <p>WAF与源站的连接超时，默认10s。</p>
        # @type ProxyConnectTimeout: Integer
        # @param ProxyReadTimeout: <p>WAF与源站的读超时时间，默认300s。</p>
        # @type ProxyReadTimeout: Integer
        # @param ProxySendTimeout: <p>WAF与源站的写超时时间，默认300s。</p>
        # @type ProxySendTimeout: Integer
        # @param SniType: <p>WAF回源时的SNI类型。<br>0：关闭SNI，不配置client_hello中的server_name<br>1：开启SNI，client_hello中的server_name为防护域名<br>2：开启SNI，SNI为域名回源时的源站域名<br>3：开启SNI，SNI为自定义域名</p>
        # @type SniType: Integer
        # @param SniHost: <p>SniType为3时，需要填此参数，表示自定义的SNI；</p>
        # @type SniHost: String
        # @param XFFReset: <p>是否开启XFF重置。0：关闭 1：开启</p>
        # @type XFFReset: Integer
        # @param Note: <p>域名备注信息</p>
        # @type Note: String
        # @param UpstreamHost: <p>自定义回源Host。默认为空字符串，表示使用防护域名作为回源Host。</p>
        # @type UpstreamHost: String
        # @param ProxyBuffer: <p>是否开启缓存。 0：关闭 1：开启</p>
        # @type ProxyBuffer: Integer
        # @param ProbeStatus: <p>是否开启拨测。 0: 禁用拨测  1: 启用拨测。默认启用拨测</p>
        # @type ProbeStatus: Integer
        # @param GmType: <p>国密选项。0：不开启国密 1：在原有TLS选项的基础上追加支持国密 2：开启国密并仅支持国密客户端访问</p>
        # @type GmType: Integer
        # @param GmCertType: <p>国密证书类型。0：无国密证书 1：证书来源为自有国密证书 2：证书来源为托管国密证书</p>
        # @type GmCertType: Integer
        # @param GmCert: <p>GmCertType为1时，需要填充此参数，表示自有国密证书的证书链</p>
        # @type GmCert: String
        # @param GmPrivateKey: <p>GmCertType为1时，需要填充此参数，表示自有国密证书的私钥</p>
        # @type GmPrivateKey: String
        # @param GmEncCert: <p>GmCertType为1时，需要填充此参数，表示自有国密证书的加密证书</p>
        # @type GmEncCert: String
        # @param GmEncPrivateKey: <p>GmCertType为1时，需要填充此参数，表示自有国密证书的加密证书的私钥</p>
        # @type GmEncPrivateKey: String
        # @param GmSSLId: <p>GmCertType为2时，需要填充此参数，表示腾讯云SSL平台托管的证书id</p>
        # @type GmSSLId: String
        # @param UpstreamPolicy: <p>回源策略。<br>枚举值：<br>0：负载均衡回源（默认值）<br>1：分流回源<br>2：五元组精准回源，每个服务端口通过 UpstreamIps 单独配置回源 IP。仅高级版及以上可用，且仅支持 IP 回源</p>
        # @type UpstreamPolicy: Integer
        # @param UpstreamRules: <p>分流回源时生效，分流回源的规则。</p>
        # @type UpstreamRules: Array
        # @param UseCase: <p>业务场景。0：默认值，表示常规业务场景 1：大模型业务场景</p>
        # @type UseCase: Integer
        # @param Gzip: <p>gzip开关。0：关闭 1：默认值，打开。</p>
        # @type Gzip: Integer
        # @param Tags: <p>标签信息</p>
        # @type Tags: Array

        attr_accessor :Domain, :CertType, :IsCdn, :UpstreamType, :IsWebsocket, :LoadBalance, :Ports, :IsKeepAlive, :InstanceID, :HttpsRewrite, :IsHttp2, :ActiveCheck, :CipherTemplate, :Cert, :PrivateKey, :SSLId, :ResourceId, :IpHeaders, :UpstreamScheme, :HttpsUpstreamPort, :IsGray, :GrayAreas, :UpstreamDomain, :SrcList, :Edition, :Anycast, :Weights, :TLSVersion, :Ciphers, :ProxyConnectTimeout, :ProxyReadTimeout, :ProxySendTimeout, :SniType, :SniHost, :XFFReset, :Note, :UpstreamHost, :ProxyBuffer, :ProbeStatus, :GmType, :GmCertType, :GmCert, :GmPrivateKey, :GmEncCert, :GmEncPrivateKey, :GmSSLId, :UpstreamPolicy, :UpstreamRules, :UseCase, :Gzip, :Tags
        extend Gem::Deprecate
        deprecate :ResourceId, :none, 2026, 12
        deprecate :ResourceId=, :none, 2026, 12
        deprecate :HttpsUpstreamPort, :none, 2026, 12
        deprecate :HttpsUpstreamPort=, :none, 2026, 12
        deprecate :IsGray, :none, 2026, 12
        deprecate :IsGray=, :none, 2026, 12
        deprecate :GrayAreas, :none, 2026, 12
        deprecate :GrayAreas=, :none, 2026, 12
        deprecate :Edition, :none, 2026, 12
        deprecate :Edition=, :none, 2026, 12
        deprecate :Anycast, :none, 2026, 12
        deprecate :Anycast=, :none, 2026, 12

        def initialize(domain=nil, certtype=nil, iscdn=nil, upstreamtype=nil, iswebsocket=nil, loadbalance=nil, ports=nil, iskeepalive=nil, instanceid=nil, httpsrewrite=nil, ishttp2=nil, activecheck=nil, ciphertemplate=nil, cert=nil, privatekey=nil, sslid=nil, resourceid=nil, ipheaders=nil, upstreamscheme=nil, httpsupstreamport=nil, isgray=nil, grayareas=nil, upstreamdomain=nil, srclist=nil, edition=nil, anycast=nil, weights=nil, tlsversion=nil, ciphers=nil, proxyconnecttimeout=nil, proxyreadtimeout=nil, proxysendtimeout=nil, snitype=nil, snihost=nil, xffreset=nil, note=nil, upstreamhost=nil, proxybuffer=nil, probestatus=nil, gmtype=nil, gmcerttype=nil, gmcert=nil, gmprivatekey=nil, gmenccert=nil, gmencprivatekey=nil, gmsslid=nil, upstreampolicy=nil, upstreamrules=nil, usecase=nil, gzip=nil, tags=nil)
          @Domain = domain
          @CertType = certtype
          @IsCdn = iscdn
          @UpstreamType = upstreamtype
          @IsWebsocket = iswebsocket
          @LoadBalance = loadbalance
          @Ports = ports
          @IsKeepAlive = iskeepalive
          @InstanceID = instanceid
          @HttpsRewrite = httpsrewrite
          @IsHttp2 = ishttp2
          @ActiveCheck = activecheck
          @CipherTemplate = ciphertemplate
          @Cert = cert
          @PrivateKey = privatekey
          @SSLId = sslid
          @ResourceId = resourceid
          @IpHeaders = ipheaders
          @UpstreamScheme = upstreamscheme
          @HttpsUpstreamPort = httpsupstreamport
          @IsGray = isgray
          @GrayAreas = grayareas
          @UpstreamDomain = upstreamdomain
          @SrcList = srclist
          @Edition = edition
          @Anycast = anycast
          @Weights = weights
          @TLSVersion = tlsversion
          @Ciphers = ciphers
          @ProxyConnectTimeout = proxyconnecttimeout
          @ProxyReadTimeout = proxyreadtimeout
          @ProxySendTimeout = proxysendtimeout
          @SniType = snitype
          @SniHost = snihost
          @XFFReset = xffreset
          @Note = note
          @UpstreamHost = upstreamhost
          @ProxyBuffer = proxybuffer
          @ProbeStatus = probestatus
          @GmType = gmtype
          @GmCertType = gmcerttype
          @GmCert = gmcert
          @GmPrivateKey = gmprivatekey
          @GmEncCert = gmenccert
          @GmEncPrivateKey = gmencprivatekey
          @GmSSLId = gmsslid
          @UpstreamPolicy = upstreampolicy
          @UpstreamRules = upstreamrules
          @UseCase = usecase
          @Gzip = gzip
          @Tags = tags
        end

        def deserialize(params)
          @Domain = params['Domain']
          @CertType = params['CertType']
          @IsCdn = params['IsCdn']
          @UpstreamType = params['UpstreamType']
          @IsWebsocket = params['IsWebsocket']
          @LoadBalance = params['LoadBalance']
          unless params['Ports'].nil?
            @Ports = []
            params['Ports'].each do |i|
              portitem_tmp = PortItem.new
              portitem_tmp.deserialize(i)
              @Ports << portitem_tmp
            end
          end
          @IsKeepAlive = params['IsKeepAlive']
          @InstanceID = params['InstanceID']
          @HttpsRewrite = params['HttpsRewrite']
          @IsHttp2 = params['IsHttp2']
          @ActiveCheck = params['ActiveCheck']
          @CipherTemplate = params['CipherTemplate']
          @Cert = params['Cert']
          @PrivateKey = params['PrivateKey']
          @SSLId = params['SSLId']
          @ResourceId = params['ResourceId']
          @IpHeaders = params['IpHeaders']
          @UpstreamScheme = params['UpstreamScheme']
          @HttpsUpstreamPort = params['HttpsUpstreamPort']
          @IsGray = params['IsGray']
          @GrayAreas = params['GrayAreas']
          @UpstreamDomain = params['UpstreamDomain']
          @SrcList = params['SrcList']
          @Edition = params['Edition']
          @Anycast = params['Anycast']
          @Weights = params['Weights']
          @TLSVersion = params['TLSVersion']
          @Ciphers = params['Ciphers']
          @ProxyConnectTimeout = params['ProxyConnectTimeout']
          @ProxyReadTimeout = params['ProxyReadTimeout']
          @ProxySendTimeout = params['ProxySendTimeout']
          @SniType = params['SniType']
          @SniHost = params['SniHost']
          @XFFReset = params['XFFReset']
          @Note = params['Note']
          @UpstreamHost = params['UpstreamHost']
          @ProxyBuffer = params['ProxyBuffer']
          @ProbeStatus = params['ProbeStatus']
          @GmType = params['GmType']
          @GmCertType = params['GmCertType']
          @GmCert = params['GmCert']
          @GmPrivateKey = params['GmPrivateKey']
          @GmEncCert = params['GmEncCert']
          @GmEncPrivateKey = params['GmEncPrivateKey']
          @GmSSLId = params['GmSSLId']
          @UpstreamPolicy = params['UpstreamPolicy']
          unless params['UpstreamRules'].nil?
            @UpstreamRules = []
            params['UpstreamRules'].each do |i|
              upstreamrule_tmp = UpstreamRule.new
              upstreamrule_tmp.deserialize(i)
              @UpstreamRules << upstreamrule_tmp
            end
          end
          @UseCase = params['UseCase']
          @Gzip = params['Gzip']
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

      # AddSpartaProtection返回参数结构体
      class AddSpartaProtectionResponse < TencentCloud::Common::AbstractModel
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

      # 后付费实例详情，结构与 DescribeInstances 的 InstanceInfo 保持一致，全量返回实例字段（含各类套餐包信息），并额外填充 LLMTokenUsage；基础安全实例另返回 DomainCount、ExpertRuleCount、CustomRuleCount 实时统计
      class AfterPayInstanceInfo < TencentCloud::Common::AbstractModel
        # @param AppId: <p>用户appid</p>
        # @type AppId: Integer
        # @param InstanceId: <p>实例唯一ID</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名称</p>
        # @type InstanceName: String
        # @param ResourceIds: <p>实例对应资源ID，计费使用</p>
        # @type ResourceIds: String
        # @param Edition: <p>实例版本，后付费实例固定为 llm-sdk-waf</p>
        # @type Edition: String
        # @param Region: <p>实例所属地域</p>
        # @type Region: String
        # @param PayMode: <p>付费模式，后付费实例为 0</p>
        # @type PayMode: Integer
        # @param ValidTime: <p>实例过期时间</p>
        # @type ValidTime: String
        # @param BeginTime: <p>实例开始时间</p>
        # @type BeginTime: String
        # @param BillingItem: <p>计费项</p>
        # @type BillingItem: String
        # @param RenewFlag: <p>自动续费标识。<br>0：关闭<br>1：开启</p>
        # @type RenewFlag: Integer
        # @param Level: <p>实例套餐版本</p>
        # @type Level: Integer
        # @param ModifyTime: <p>实例修改时间</p>
        # @type ModifyTime: String
        # @param SubDomainLimit: <p>域名数量上限</p>
        # @type SubDomainLimit: Integer
        # @param MainDomainLimit: <p>主域名数量上限</p>
        # @type MainDomainLimit: Integer
        # @param ElasticBilling: <p>qps弹性计费上限</p>
        # @type ElasticBilling: Integer
        # @param AttackLogPost: <p>攻击日志投递开关</p>
        # @type AttackLogPost: Integer
        # @param APISecurity: <p>api安全是否购买</p>
        # @type APISecurity: Integer
        # @param IsAPISecurityTrial: <p>是否api 安全试用</p>
        # @type IsAPISecurityTrial: Integer
        # @param FreeDelayFlag: <p>实例延期释放标识</p>
        # @type FreeDelayFlag: Integer
        # @param BasicFlag: <p>1是基础2025版本；0不是</p>
        # @type BasicFlag: Integer
        # @param LLMPkg: <p>大模型安全「后付费」资源信息，结构与内容与 DescribeInstances 的 InstanceDetail.LLMPkg 保持一致</p>
        # @type LLMPkg: :class:`Tencentcloud::Waf.v20180125.models.LLMPkg`
        # @param LLMTokenUsage: <p>LLM实例当天4个计费模块token消耗量及近7天趋势（仅后付费llm-sdk-waf实例返回）</p>
        # @type LLMTokenUsage: :class:`Tencentcloud::Waf.v20180125.models.LLMTokenUsage`
        # @param Mode: <p>弹性计费开关。<br>0：关闭<br>1：开启</p>
        # @type Mode: Integer
        # @param DomainCount: <p>已配置域名个数。</p><p>按量后付费基础安全实例（Edition为sparta-waf或clb-waf）返回实时去重后的接入域名数，统计范围覆盖SaaS接入域名、云原生防护对象（含默认虚拟域名）与四层REIP接入域名，同一域名多条接入记录只计一次。</p>
        # @type DomainCount: Integer
        # @param MainDomainCount: <p>已配置主域名个数。</p><p>按接入域名归属的主域名去重统计；未接入任何域名时为0。</p>
        # @type MainDomainCount: Integer
        # @param ExpertRuleCount: <p>实例当前实时开启的专家规则数量。统计口径：接入一个防护对象（域名）即默认计1个专家规则，即等于该实例的实时接入域名数DomainCount；未接入任何对象时为0。</p><p>仅按量后付费基础安全实例（Edition为sparta-waf或clb-waf）返回，其余实例类型固定为0。</p><p>该值为实时快照，与账单接口DescribeWafPostpaidBillDetail返回的小时计量值ExpertUsage可能存在差异。</p>
        # @type ExpertRuleCount: Integer
        # @param CustomRuleCount: <p>实例下所有接入域名的实时自定义规则条数之和。统计范围包含自定义策略、规则白名单、IP封禁、自定义CC、紧急CC、地域封禁、防信息泄露、防篡改、IP黑白名单等模块；同一条批量规则命中该实例下N个域名时计N条。</p><p>仅按量后付费基础安全实例（Edition为sparta-waf或clb-waf）返回，其余实例类型固定为0。</p><p>该值为实时快照且不做多实例平分，与账单接口DescribeWafPostpaidBillDetail返回的小时计量值CustomUsage可能存在差异。</p>
        # @type CustomRuleCount: Integer
        # @param MaxQPS: <p>实例30天内QPS峰值</p>
        # @type MaxQPS: Integer
        # @param QPS: <p>qps扩展包信息</p>
        # @type QPS: :class:`Tencentcloud::Waf.v20180125.models.QPSPackageNew`
        # @param DomainPkg: <p>域名扩展包信息</p>
        # @type DomainPkg: :class:`Tencentcloud::Waf.v20180125.models.DomainPackageNew`
        # @param FraudPkg: <p>业务安全包</p>
        # @type FraudPkg: :class:`Tencentcloud::Waf.v20180125.models.FraudPkg`
        # @param BotPkg: <p>Bot资源包</p>
        # @type BotPkg: :class:`Tencentcloud::Waf.v20180125.models.BotPkg`
        # @param BotQPS: <p>bot的qps详情</p>
        # @type BotQPS: :class:`Tencentcloud::Waf.v20180125.models.BotQPS`
        # @param MaxBandwidth: <p>带宽峰值，单位为B/s(字节每秒)</p>
        # @type MaxBandwidth: Integer
        # @param QpsStandard: <p>购买的qps规格</p>
        # @type QpsStandard: Integer
        # @param BandwidthStandard: <p>购买的带宽规格</p>
        # @type BandwidthStandard: Integer
        # @param Status: <p>实例状态</p>
        # @type Status: Integer
        # @param SandboxQps: <p>实例沙箱qps值</p>
        # @type SandboxQps: Integer
        # @param MajorEventsPkg: <p>重保包</p>
        # @type MajorEventsPkg: :class:`Tencentcloud::Waf.v20180125.models.MajorEventsPkg`
        # @param HybridPkg: <p>混合云子节点包</p>
        # @type HybridPkg: :class:`Tencentcloud::Waf.v20180125.models.HybridPkg`
        # @param ApiPkg: <p>API安全资源包</p>
        # @type ApiPkg: :class:`Tencentcloud::Waf.v20180125.models.ApiPkg`
        # @param MiniPkg: <p>小程序安全加速包</p>
        # @type MiniPkg: :class:`Tencentcloud::Waf.v20180125.models.MiniPkg`
        # @param MiniQpsStandard: <p>小程序qps规格</p>
        # @type MiniQpsStandard: Integer
        # @param MiniMaxQPS: <p>小程序qps峰值</p>
        # @type MiniMaxQPS: Integer
        # @param LastQpsExceedTime: <p>最近一次超量时间</p>
        # @type LastQpsExceedTime: String
        # @param MiniExtendPkg: <p>小程序安全接入ID数量扩张包</p>
        # @type MiniExtendPkg: :class:`Tencentcloud::Waf.v20180125.models.MiniExtendPkg`
        # @param Last3MaxQPS: <p>最近3天最大qps</p>
        # @type Last3MaxQPS: Integer
        # @param Last3MaxBandwidth: <p>最近3天最大带宽</p>
        # @type Last3MaxBandwidth: Integer
        # @param Last7MaxMiniBandwidth: <p>过去7天小程序流量最大带宽，单位Byte/s，仅开启小程序安全时有值。转换为Mbps请使用 *8/1000/1000（十进制），不要使用MaxBandwidth所用的*8/1024/1024（二进制），否则会有约4.63%的偏差</p>
        # @type Last7MaxMiniBandwidth: Integer
        # @param MiniBandwidthStandard: <p>小程序带宽上限，单位Mbps，仅开启小程序安全时有值</p>
        # @type MiniBandwidthStandard: Integer
        # @param MajorEventsProPkg: <p>重保增强包</p>
        # @type MajorEventsProPkg: :class:`Tencentcloud::Waf.v20180125.models.MajorEventsProPkg`
        # @param NetworkConfig: <p>实例的网络配置</p>
        # @type NetworkConfig: :class:`Tencentcloud::Waf.v20180125.models.NetworkConfig`
        # @param RCEPkg: <p>RCE设备安全信息包</p>
        # @type RCEPkg: :class:`Tencentcloud::Waf.v20180125.models.RCEPkg`
        # @param ExceedPolicy: <p>超量策略。0：超量沙箱<br>1：超量限流</p>
        # @type ExceedPolicy: Integer
        # @param ElasticResourceId: <p>弹性资源Id</p>
        # @type ElasticResourceId: String
        # @param LLMMonPkg: <p>预付费大模型安全信息包</p>
        # @type LLMMonPkg: :class:`Tencentcloud::Waf.v20180125.models.LLMMonPkg`
        # @param RegionId: <p>地域id</p>
        # @type RegionId: Integer
        # @param BotSecurityPkg: <p>BOT安全护航信息</p>
        # @type BotSecurityPkg: :class:`Tencentcloud::Waf.v20180125.models.BotSecurityPkg`
        # @param BotMonitorPkg: <p>BOT安全监测资源信息</p>
        # @type BotMonitorPkg: :class:`Tencentcloud::Waf.v20180125.models.BotMonitorPkg`
        # @param DedicatedIPPkg: <p>独享ip资源信息</p>
        # @type DedicatedIPPkg: :class:`Tencentcloud::Waf.v20180125.models.DedicatedIPPkg`
        # @param DedicatedIPCount: <p>已经配置独享ip的数量</p>
        # @type DedicatedIPCount: Integer
        # @param TagInfos: <p>标签结构体</p>
        # @type TagInfos: Array
        # @param RCEExtendPkg: <p>RCE QPS扩展包</p>
        # @type RCEExtendPkg: :class:`Tencentcloud::Waf.v20180125.models.RCEExtendPkg`

        attr_accessor :AppId, :InstanceId, :InstanceName, :ResourceIds, :Edition, :Region, :PayMode, :ValidTime, :BeginTime, :BillingItem, :RenewFlag, :Level, :ModifyTime, :SubDomainLimit, :MainDomainLimit, :ElasticBilling, :AttackLogPost, :APISecurity, :IsAPISecurityTrial, :FreeDelayFlag, :BasicFlag, :LLMPkg, :LLMTokenUsage, :Mode, :DomainCount, :MainDomainCount, :ExpertRuleCount, :CustomRuleCount, :MaxQPS, :QPS, :DomainPkg, :FraudPkg, :BotPkg, :BotQPS, :MaxBandwidth, :QpsStandard, :BandwidthStandard, :Status, :SandboxQps, :MajorEventsPkg, :HybridPkg, :ApiPkg, :MiniPkg, :MiniQpsStandard, :MiniMaxQPS, :LastQpsExceedTime, :MiniExtendPkg, :Last3MaxQPS, :Last3MaxBandwidth, :Last7MaxMiniBandwidth, :MiniBandwidthStandard, :MajorEventsProPkg, :NetworkConfig, :RCEPkg, :ExceedPolicy, :ElasticResourceId, :LLMMonPkg, :RegionId, :BotSecurityPkg, :BotMonitorPkg, :DedicatedIPPkg, :DedicatedIPCount, :TagInfos, :RCEExtendPkg

        def initialize(appid=nil, instanceid=nil, instancename=nil, resourceids=nil, edition=nil, region=nil, paymode=nil, validtime=nil, begintime=nil, billingitem=nil, renewflag=nil, level=nil, modifytime=nil, subdomainlimit=nil, maindomainlimit=nil, elasticbilling=nil, attacklogpost=nil, apisecurity=nil, isapisecuritytrial=nil, freedelayflag=nil, basicflag=nil, llmpkg=nil, llmtokenusage=nil, mode=nil, domaincount=nil, maindomaincount=nil, expertrulecount=nil, customrulecount=nil, maxqps=nil, qps=nil, domainpkg=nil, fraudpkg=nil, botpkg=nil, botqps=nil, maxbandwidth=nil, qpsstandard=nil, bandwidthstandard=nil, status=nil, sandboxqps=nil, majoreventspkg=nil, hybridpkg=nil, apipkg=nil, minipkg=nil, miniqpsstandard=nil, minimaxqps=nil, lastqpsexceedtime=nil, miniextendpkg=nil, last3maxqps=nil, last3maxbandwidth=nil, last7maxminibandwidth=nil, minibandwidthstandard=nil, majoreventspropkg=nil, networkconfig=nil, rcepkg=nil, exceedpolicy=nil, elasticresourceid=nil, llmmonpkg=nil, regionid=nil, botsecuritypkg=nil, botmonitorpkg=nil, dedicatedippkg=nil, dedicatedipcount=nil, taginfos=nil, rceextendpkg=nil)
          @AppId = appid
          @InstanceId = instanceid
          @InstanceName = instancename
          @ResourceIds = resourceids
          @Edition = edition
          @Region = region
          @PayMode = paymode
          @ValidTime = validtime
          @BeginTime = begintime
          @BillingItem = billingitem
          @RenewFlag = renewflag
          @Level = level
          @ModifyTime = modifytime
          @SubDomainLimit = subdomainlimit
          @MainDomainLimit = maindomainlimit
          @ElasticBilling = elasticbilling
          @AttackLogPost = attacklogpost
          @APISecurity = apisecurity
          @IsAPISecurityTrial = isapisecuritytrial
          @FreeDelayFlag = freedelayflag
          @BasicFlag = basicflag
          @LLMPkg = llmpkg
          @LLMTokenUsage = llmtokenusage
          @Mode = mode
          @DomainCount = domaincount
          @MainDomainCount = maindomaincount
          @ExpertRuleCount = expertrulecount
          @CustomRuleCount = customrulecount
          @MaxQPS = maxqps
          @QPS = qps
          @DomainPkg = domainpkg
          @FraudPkg = fraudpkg
          @BotPkg = botpkg
          @BotQPS = botqps
          @MaxBandwidth = maxbandwidth
          @QpsStandard = qpsstandard
          @BandwidthStandard = bandwidthstandard
          @Status = status
          @SandboxQps = sandboxqps
          @MajorEventsPkg = majoreventspkg
          @HybridPkg = hybridpkg
          @ApiPkg = apipkg
          @MiniPkg = minipkg
          @MiniQpsStandard = miniqpsstandard
          @MiniMaxQPS = minimaxqps
          @LastQpsExceedTime = lastqpsexceedtime
          @MiniExtendPkg = miniextendpkg
          @Last3MaxQPS = last3maxqps
          @Last3MaxBandwidth = last3maxbandwidth
          @Last7MaxMiniBandwidth = last7maxminibandwidth
          @MiniBandwidthStandard = minibandwidthstandard
          @MajorEventsProPkg = majoreventspropkg
          @NetworkConfig = networkconfig
          @RCEPkg = rcepkg
          @ExceedPolicy = exceedpolicy
          @ElasticResourceId = elasticresourceid
          @LLMMonPkg = llmmonpkg
          @RegionId = regionid
          @BotSecurityPkg = botsecuritypkg
          @BotMonitorPkg = botmonitorpkg
          @DedicatedIPPkg = dedicatedippkg
          @DedicatedIPCount = dedicatedipcount
          @TagInfos = taginfos
          @RCEExtendPkg = rceextendpkg
        end

        def deserialize(params)
          @AppId = params['AppId']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @ResourceIds = params['ResourceIds']
          @Edition = params['Edition']
          @Region = params['Region']
          @PayMode = params['PayMode']
          @ValidTime = params['ValidTime']
          @BeginTime = params['BeginTime']
          @BillingItem = params['BillingItem']
          @RenewFlag = params['RenewFlag']
          @Level = params['Level']
          @ModifyTime = params['ModifyTime']
          @SubDomainLimit = params['SubDomainLimit']
          @MainDomainLimit = params['MainDomainLimit']
          @ElasticBilling = params['ElasticBilling']
          @AttackLogPost = params['AttackLogPost']
          @APISecurity = params['APISecurity']
          @IsAPISecurityTrial = params['IsAPISecurityTrial']
          @FreeDelayFlag = params['FreeDelayFlag']
          @BasicFlag = params['BasicFlag']
          unless params['LLMPkg'].nil?
            @LLMPkg = LLMPkg.new
            @LLMPkg.deserialize(params['LLMPkg'])
          end
          unless params['LLMTokenUsage'].nil?
            @LLMTokenUsage = LLMTokenUsage.new
            @LLMTokenUsage.deserialize(params['LLMTokenUsage'])
          end
          @Mode = params['Mode']
          @DomainCount = params['DomainCount']
          @MainDomainCount = params['MainDomainCount']
          @ExpertRuleCount = params['ExpertRuleCount']
          @CustomRuleCount = params['CustomRuleCount']
          @MaxQPS = params['MaxQPS']
          unless params['QPS'].nil?
            @QPS = QPSPackageNew.new
            @QPS.deserialize(params['QPS'])
          end
          unless params['DomainPkg'].nil?
            @DomainPkg = DomainPackageNew.new
            @DomainPkg.deserialize(params['DomainPkg'])
          end
          unless params['FraudPkg'].nil?
            @FraudPkg = FraudPkg.new
            @FraudPkg.deserialize(params['FraudPkg'])
          end
          unless params['BotPkg'].nil?
            @BotPkg = BotPkg.new
            @BotPkg.deserialize(params['BotPkg'])
          end
          unless params['BotQPS'].nil?
            @BotQPS = BotQPS.new
            @BotQPS.deserialize(params['BotQPS'])
          end
          @MaxBandwidth = params['MaxBandwidth']
          @QpsStandard = params['QpsStandard']
          @BandwidthStandard = params['BandwidthStandard']
          @Status = params['Status']
          @SandboxQps = params['SandboxQps']
          unless params['MajorEventsPkg'].nil?
            @MajorEventsPkg = MajorEventsPkg.new
            @MajorEventsPkg.deserialize(params['MajorEventsPkg'])
          end
          unless params['HybridPkg'].nil?
            @HybridPkg = HybridPkg.new
            @HybridPkg.deserialize(params['HybridPkg'])
          end
          unless params['ApiPkg'].nil?
            @ApiPkg = ApiPkg.new
            @ApiPkg.deserialize(params['ApiPkg'])
          end
          unless params['MiniPkg'].nil?
            @MiniPkg = MiniPkg.new
            @MiniPkg.deserialize(params['MiniPkg'])
          end
          @MiniQpsStandard = params['MiniQpsStandard']
          @MiniMaxQPS = params['MiniMaxQPS']
          @LastQpsExceedTime = params['LastQpsExceedTime']
          unless params['MiniExtendPkg'].nil?
            @MiniExtendPkg = MiniExtendPkg.new
            @MiniExtendPkg.deserialize(params['MiniExtendPkg'])
          end
          @Last3MaxQPS = params['Last3MaxQPS']
          @Last3MaxBandwidth = params['Last3MaxBandwidth']
          @Last7MaxMiniBandwidth = params['Last7MaxMiniBandwidth']
          @MiniBandwidthStandard = params['MiniBandwidthStandard']
          unless params['MajorEventsProPkg'].nil?
            @MajorEventsProPkg = MajorEventsProPkg.new
            @MajorEventsProPkg.deserialize(params['MajorEventsProPkg'])
          end
          unless params['NetworkConfig'].nil?
            @NetworkConfig = NetworkConfig.new
            @NetworkConfig.deserialize(params['NetworkConfig'])
          end
          unless params['RCEPkg'].nil?
            @RCEPkg = RCEPkg.new
            @RCEPkg.deserialize(params['RCEPkg'])
          end
          @ExceedPolicy = params['ExceedPolicy']
          @ElasticResourceId = params['ElasticResourceId']
          unless params['LLMMonPkg'].nil?
            @LLMMonPkg = LLMMonPkg.new
            @LLMMonPkg.deserialize(params['LLMMonPkg'])
          end
          @RegionId = params['RegionId']
          unless params['BotSecurityPkg'].nil?
            @BotSecurityPkg = BotSecurityPkg.new
            @BotSecurityPkg.deserialize(params['BotSecurityPkg'])
          end
          unless params['BotMonitorPkg'].nil?
            @BotMonitorPkg = BotMonitorPkg.new
            @BotMonitorPkg.deserialize(params['BotMonitorPkg'])
          end
          unless params['DedicatedIPPkg'].nil?
            @DedicatedIPPkg = DedicatedIPPkg.new
            @DedicatedIPPkg.deserialize(params['DedicatedIPPkg'])
          end
          @DedicatedIPCount = params['DedicatedIPCount']
          unless params['TagInfos'].nil?
            @TagInfos = []
            params['TagInfos'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagInfos << taginfo_tmp
            end
          end
          unless params['RCEExtendPkg'].nil?
            @RCEExtendPkg = RCEExtendPkg.new
            @RCEExtendPkg.deserialize(params['RCEExtendPkg'])
          end
        end
      end

      # 免鉴权信息
      class AnonymousInfo < TencentCloud::Common::AbstractModel
        # @param Operations: <p>操作列表，支持trackLog(JS/HTTP上传日志  )和realtimeProducer(kafka协议上传日志)</p>
        # @type Operations: Array
        # @param Conditions: <p>条件列表</p>
        # @type Conditions: Array

        attr_accessor :Operations, :Conditions

        def initialize(operations=nil, conditions=nil)
          @Operations = operations
          @Conditions = conditions
        end

        def deserialize(params)
          @Operations = params['Operations']
          unless params['Conditions'].nil?
            @Conditions = []
            params['Conditions'].each do |i|
              conditioninfo_tmp = ConditionInfo.new
              conditioninfo_tmp.deserialize(i)
              @Conditions << conditioninfo_tmp
            end
          end
        end
      end

      # api列表
      class ApiAsset < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Method: 请求方法
        # @type Method: String
        # @param ApiName: api名称
        # @type ApiName: String
        # @param Scene: 场景
        # @type Scene: String
        # @param Label: 数据标签
        # @type Label: Array
        # @param Active: 过去7天是否活跃
        # @type Active: Boolean
        # @param Timestamp: 最近更新时间
        # @type Timestamp: Integer
        # @param InsertTime: api发现时间
        # @type InsertTime: Integer
        # @param Mode: 资产状态，1:新发现，2，确认中，3，已确认，4，已下线，5，已忽略
        # @type Mode: String
        # @param Level: 风险等级，100,200,300对应低中高
        # @type Level: String
        # @param Count: 近30天调用量
        # @type Count: Integer
        # @param Remark: 备注
        # @type Remark: String
        # @param IsAuth: 是否鉴权，1标识是，0表示否
        # @type IsAuth: Integer
        # @param ApiRequestRuleId: 如果添加了api入参检测规则，则此id返回值不为0
        # @type ApiRequestRuleId: Integer
        # @param ApiLimitRuleId: 如果添加了api限流规则，则此id返回值不为0
        # @type ApiLimitRuleId: Integer
        # @param HostList: 对象接入和泛域名接入时，展示host列表
        # @type HostList: Array

        attr_accessor :Domain, :Method, :ApiName, :Scene, :Label, :Active, :Timestamp, :InsertTime, :Mode, :Level, :Count, :Remark, :IsAuth, :ApiRequestRuleId, :ApiLimitRuleId, :HostList

        def initialize(domain=nil, method=nil, apiname=nil, scene=nil, label=nil, active=nil, timestamp=nil, inserttime=nil, mode=nil, level=nil, count=nil, remark=nil, isauth=nil, apirequestruleid=nil, apilimitruleid=nil, hostlist=nil)
          @Domain = domain
          @Method = method
          @ApiName = apiname
          @Scene = scene
          @Label = label
          @Active = active
          @Timestamp = timestamp
          @InsertTime = inserttime
          @Mode = mode
          @Level = level
          @Count = count
          @Remark = remark
          @IsAuth = isauth
          @ApiRequestRuleId = apirequestruleid
          @ApiLimitRuleId = apilimitruleid
          @HostList = hostlist
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Method = params['Method']
          @ApiName = params['ApiName']
          @Scene = params['Scene']
          @Label = params['Label']
          @Active = params['Active']
          @Timestamp = params['Timestamp']
          @InsertTime = params['InsertTime']
          @Mode = params['Mode']
          @Level = params['Level']
          @Count = params['Count']
          @Remark = params['Remark']
          @IsAuth = params['IsAuth']
          @ApiRequestRuleId = params['ApiRequestRuleId']
          @ApiLimitRuleId = params['ApiLimitRuleId']
          @HostList = params['HostList']
        end
      end

      # api资产列表过滤器
      class ApiDataFilter < TencentCloud::Common::AbstractModel
        # @param Entity: 数据标签，是否活跃，功能场景
        # @type Entity: String
        # @param Operator: 等于
        # @type Operator: String
        # @param Value: 日期，手机号，邮箱等
        # @type Value: String
        # @param ValueList: 风险等级
        # @type ValueList: Array

        attr_accessor :Entity, :Operator, :Value, :ValueList

        def initialize(entity=nil, operator=nil, value=nil, valuelist=nil)
          @Entity = entity
          @Operator = operator
          @Value = value
          @ValueList = valuelist
        end

        def deserialize(params)
          @Entity = params['Entity']
          @Operator = params['Operator']
          @Value = params['Value']
          @ValueList = params['ValueList']
        end
      end

      # api历史样例返回结构体
      class ApiDetailSampleHistory < TencentCloud::Common::AbstractModel
        # @param SampleNme: 样例名称
        # @type SampleNme: String
        # @param RepLog: 请求样例
        # @type RepLog: String
        # @param RspLog: 响应样例
        # @type RspLog: String
        # @param FullReqLog: 完整请求样例
        # @type FullReqLog: String

        attr_accessor :SampleNme, :RepLog, :RspLog, :FullReqLog

        def initialize(samplenme=nil, replog=nil, rsplog=nil, fullreqlog=nil)
          @SampleNme = samplenme
          @RepLog = replog
          @RspLog = rsplog
          @FullReqLog = fullreqlog
        end

        def deserialize(params)
          @SampleNme = params['SampleNme']
          @RepLog = params['RepLog']
          @RspLog = params['RspLog']
          @FullReqLog = params['FullReqLog']
        end
      end

      # APi事件列表
      class ApiEvent < TencentCloud::Common::AbstractModel
        # @param EventId: 事件id
        # @type EventId: String
        # @param EventType: 事件类型
        # @type EventType: String
        # @param Level: 事件等级，100,200,300对应低中高
        # @type Level: String
        # @param Domain: 域名
        # @type Domain: String
        # @param Mode: 处置状态，1:新发现，2，确认中，3，已确认，4，已下线，5，已忽略
        # @type Mode: String
        # @param StartTime: 发现时间
        # @type StartTime: Integer
        # @param UpdateTime: 更新时间
        # @type UpdateTime: Integer
        # @param ApiName: 关联的api
        # @type ApiName: String
        # @param Method: 请求方式
        # @type Method: String
        # @param Source: 事件来源，custom标识自定义
        # @type Source: String

        attr_accessor :EventId, :EventType, :Level, :Domain, :Mode, :StartTime, :UpdateTime, :ApiName, :Method, :Source

        def initialize(eventid=nil, eventtype=nil, level=nil, domain=nil, mode=nil, starttime=nil, updatetime=nil, apiname=nil, method=nil, source=nil)
          @EventId = eventid
          @EventType = eventtype
          @Level = level
          @Domain = domain
          @Mode = mode
          @StartTime = starttime
          @UpdateTime = updatetime
          @ApiName = apiname
          @Method = method
          @Source = source
        end

        def deserialize(params)
          @EventId = params['EventId']
          @EventType = params['EventType']
          @Level = params['Level']
          @Domain = params['Domain']
          @Mode = params['Mode']
          @StartTime = params['StartTime']
          @UpdateTime = params['UpdateTime']
          @ApiName = params['ApiName']
          @Method = params['Method']
          @Source = params['Source']
        end
      end

      # API 安全事件样本
      class ApiEventSample < TencentCloud::Common::AbstractModel
        # @param Request: <p>攻击样本的请求部分</p>
        # @type Request: String
        # @param Response: <p>攻击样本的响应</p>
        # @type Response: String
        # @param Status: <p>攻击样本状态码</p>
        # @type Status: String

        attr_accessor :Request, :Response, :Status

        def initialize(request=nil, response=nil, status=nil)
          @Request = request
          @Response = response
          @Status = status
        end

        def deserialize(params)
          @Request = params['Request']
          @Response = params['Response']
          @Status = params['Status']
        end
      end

      # guard content
      class ApiGuardContent < TencentCloud::Common::AbstractModel
        # @param Prompt: <p>prompt</p>
        # @type Prompt: String

        attr_accessor :Prompt

        def initialize(prompt=nil)
          @Prompt = prompt
        end

        def deserialize(params)
          @Prompt = params['Prompt']
        end
      end

      # 带有请求方式的apiname结构体
      class ApiNameMethod < TencentCloud::Common::AbstractModel
        # @param ApiName: api名称
        # @type ApiName: String
        # @param Method: api请求方式
        # @type Method: String
        # @param Count: api近30天请求数量
        # @type Count: Integer
        # @param Label: api标签
        # @type Label: Array

        attr_accessor :ApiName, :Method, :Count, :Label

        def initialize(apiname=nil, method=nil, count=nil, label=nil)
          @ApiName = apiname
          @Method = method
          @Count = count
          @Label = label
        end

        def deserialize(params)
          @ApiName = params['ApiName']
          @Method = params['Method']
          @Count = params['Count']
          @Label = params['Label']
        end
      end

      # 带有匹配方式的apiname列表
      class ApiNameOp < TencentCloud::Common::AbstractModel
        # @param Value: 匹配值列表
        # @type Value: Array
        # @param Op: 匹配方式，如属于和正则等
        # @type Op: String
        # @param ApiNameMethod: 手动筛选的时候，要传该结构体
        # @type ApiNameMethod: Array

        attr_accessor :Value, :Op, :ApiNameMethod

        def initialize(value=nil, op=nil, apinamemethod=nil)
          @Value = value
          @Op = op
          @ApiNameMethod = apinamemethod
        end

        def deserialize(params)
          @Value = params['Value']
          @Op = params['Op']
          unless params['ApiNameMethod'].nil?
            @ApiNameMethod = []
            params['ApiNameMethod'].each do |i|
              apinamemethod_tmp = ApiNameMethod.new
              apinamemethod_tmp.deserialize(i)
              @ApiNameMethod << apinamemethod_tmp
            end
          end
        end
      end

      # api请求参数类型
      class ApiParameterType < TencentCloud::Common::AbstractModel
        # @param ParameterName: 参数名称
        # @type ParameterName: String
        # @param Type: 参数类型
        # @type Type: String
        # @param Location: 参数位置
        # @type Location: String
        # @param Label: 数据标签(敏感字段)
        # @type Label: Array
        # @param Timestamp: 时间戳
        # @type Timestamp: Integer
        # @param Remark: 备注信息
        # @type Remark: String
        # @param Source: 来源是请求或者响应
        # @type Source: String
        # @param IsPan: 是否需要泛化 ，0表示不需要，1表示需要
        # @type IsPan: Integer
        # @param IsAuth: 是否鉴权，1表示是，0表示否
        # @type IsAuth: Integer

        attr_accessor :ParameterName, :Type, :Location, :Label, :Timestamp, :Remark, :Source, :IsPan, :IsAuth

        def initialize(parametername=nil, type=nil, location=nil, label=nil, timestamp=nil, remark=nil, source=nil, ispan=nil, isauth=nil)
          @ParameterName = parametername
          @Type = type
          @Location = location
          @Label = label
          @Timestamp = timestamp
          @Remark = remark
          @Source = source
          @IsPan = ispan
          @IsAuth = isauth
        end

        def deserialize(params)
          @ParameterName = params['ParameterName']
          @Type = params['Type']
          @Location = params['Location']
          @Label = params['Label']
          @Timestamp = params['Timestamp']
          @Remark = params['Remark']
          @Source = params['Source']
          @IsPan = params['IsPan']
          @IsAuth = params['IsAuth']
        end
      end

      # API安全资源信息
      class ApiPkg < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源id
        # @type ResourceIds: String
        # @param Status: 状态，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Region: 地域
        # @type Region: Integer
        # @param BeginTime: 开始时间
        # @type BeginTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param InquireNum: 申请数量
        # @type InquireNum: Integer
        # @param UsedNum: 使用数量
        # @type UsedNum: Integer
        # @param RenewFlag: 续费标识，0表示手动续费，1表示自动续费，2表示到期不续
        # @type RenewFlag: Integer
        # @param BillingItem: 计费项
        # @type BillingItem: String
        # @param IsAPISecurityTrial: api安全7天试用标识。1试用。0没试用
        # @type IsAPISecurityTrial: Integer

        attr_accessor :ResourceIds, :Status, :Region, :BeginTime, :EndTime, :InquireNum, :UsedNum, :RenewFlag, :BillingItem, :IsAPISecurityTrial

        def initialize(resourceids=nil, status=nil, region=nil, begintime=nil, endtime=nil, inquirenum=nil, usednum=nil, renewflag=nil, billingitem=nil, isapisecuritytrial=nil)
          @ResourceIds = resourceids
          @Status = status
          @Region = region
          @BeginTime = begintime
          @EndTime = endtime
          @InquireNum = inquirenum
          @UsedNum = usednum
          @RenewFlag = renewflag
          @BillingItem = billingitem
          @IsAPISecurityTrial = isapisecuritytrial
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @Status = params['Status']
          @Region = params['Region']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @InquireNum = params['InquireNum']
          @UsedNum = params['UsedNum']
          @RenewFlag = params['RenewFlag']
          @BillingItem = params['BillingItem']
          @IsAPISecurityTrial = params['IsAPISecurityTrial']
        end
      end

      # api安全攻击源详情
      class ApiSecAttackSource < TencentCloud::Common::AbstractModel
        # @param SrcIp: <p>攻击来源ip</p>
        # @type SrcIp: String
        # @param EventLevel: <p>威胁等级</p>
        # @type EventLevel: String
        # @param BotLabel: <p>BOT标签</p>
        # @type BotLabel: String
        # @param Timestamp: <p>变更时间</p>
        # @type Timestamp: Integer
        # @param City: <p>地理位置</p>
        # @type City: String
        # @param StartTime: <p>开始时间</p>
        # @type StartTime: Integer
        # @param EventCount: <p>关联事件数量</p>
        # @type EventCount: Integer
        # @param AttackCount: <p>攻击数量</p>
        # @type AttackCount: Integer
        # @param MissUserName: <p>缺失参数名，当事件类型是缺失参数名，缺失参数名和密码时，返回此字段</p>
        # @type MissUserName: String
        # @param AttackDetail: <p>当是水平越权和垂直越权时，返回此字段</p>
        # @type AttackDetail: Array
        # @param MissPassword: <p>缺失密码参数，当事件类型是缺失参数名，缺失参数名和密码时，返回此字段</p>
        # @type MissPassword: String
        # @param EventDescription: <p>事件描述</p>
        # @type EventDescription: String
        # @param EventDescriptionEng: <p>事件描述(英文)</p>
        # @type EventDescriptionEng: String
        # @param Sample: <p>攻击样本</p>
        # @type Sample: :class:`Tencentcloud::Waf.v20180125.models.ApiEventSample`

        attr_accessor :SrcIp, :EventLevel, :BotLabel, :Timestamp, :City, :StartTime, :EventCount, :AttackCount, :MissUserName, :AttackDetail, :MissPassword, :EventDescription, :EventDescriptionEng, :Sample

        def initialize(srcip=nil, eventlevel=nil, botlabel=nil, timestamp=nil, city=nil, starttime=nil, eventcount=nil, attackcount=nil, missusername=nil, attackdetail=nil, misspassword=nil, eventdescription=nil, eventdescriptioneng=nil, sample=nil)
          @SrcIp = srcip
          @EventLevel = eventlevel
          @BotLabel = botlabel
          @Timestamp = timestamp
          @City = city
          @StartTime = starttime
          @EventCount = eventcount
          @AttackCount = attackcount
          @MissUserName = missusername
          @AttackDetail = attackdetail
          @MissPassword = misspassword
          @EventDescription = eventdescription
          @EventDescriptionEng = eventdescriptioneng
          @Sample = sample
        end

        def deserialize(params)
          @SrcIp = params['SrcIp']
          @EventLevel = params['EventLevel']
          @BotLabel = params['BotLabel']
          @Timestamp = params['Timestamp']
          @City = params['City']
          @StartTime = params['StartTime']
          @EventCount = params['EventCount']
          @AttackCount = params['AttackCount']
          @MissUserName = params['MissUserName']
          @AttackDetail = params['AttackDetail']
          @MissPassword = params['MissPassword']
          @EventDescription = params['EventDescription']
          @EventDescriptionEng = params['EventDescriptionEng']
          unless params['Sample'].nil?
            @Sample = ApiEventSample.new
            @Sample.deserialize(params['Sample'])
          end
        end
      end

      # api安全自定义事件规则结构体
      class ApiSecCustomEventRule < TencentCloud::Common::AbstractModel
        # @param RuleName: 规则名称
        # @type RuleName: String
        # @param Status: 开关，1：开，0:关
        # @type Status: Integer
        # @param ApiNameOp: api匹配列表
        # @type ApiNameOp: Array
        # @param Description: 事件详情
        # @type Description: String
        # @param UpdateTime: 时间戳，出参有该值，入参不需要传没有
        # @type UpdateTime: Integer
        # @param MatchRuleList: 匹配规则列表
        # @type MatchRuleList: Array
        # @param StatRuleList: 统计规则列表
        # @type StatRuleList: Array
        # @param ReqFrequency: 访问频次，第一个字段表示次数，第二个字段表示分钟
        # @type ReqFrequency: Array
        # @param RiskLevel: 风险等级，取值为100,200,300，分别表示低位、中危、高危
        # @type RiskLevel: String
        # @param Source: 规则来源
        # @type Source: String

        attr_accessor :RuleName, :Status, :ApiNameOp, :Description, :UpdateTime, :MatchRuleList, :StatRuleList, :ReqFrequency, :RiskLevel, :Source

        def initialize(rulename=nil, status=nil, apinameop=nil, description=nil, updatetime=nil, matchrulelist=nil, statrulelist=nil, reqfrequency=nil, risklevel=nil, source=nil)
          @RuleName = rulename
          @Status = status
          @ApiNameOp = apinameop
          @Description = description
          @UpdateTime = updatetime
          @MatchRuleList = matchrulelist
          @StatRuleList = statrulelist
          @ReqFrequency = reqfrequency
          @RiskLevel = risklevel
          @Source = source
        end

        def deserialize(params)
          @RuleName = params['RuleName']
          @Status = params['Status']
          unless params['ApiNameOp'].nil?
            @ApiNameOp = []
            params['ApiNameOp'].each do |i|
              apinameop_tmp = ApiNameOp.new
              apinameop_tmp.deserialize(i)
              @ApiNameOp << apinameop_tmp
            end
          end
          @Description = params['Description']
          @UpdateTime = params['UpdateTime']
          unless params['MatchRuleList'].nil?
            @MatchRuleList = []
            params['MatchRuleList'].each do |i|
              apisecsceneruleentry_tmp = ApiSecSceneRuleEntry.new
              apisecsceneruleentry_tmp.deserialize(i)
              @MatchRuleList << apisecsceneruleentry_tmp
            end
          end
          unless params['StatRuleList'].nil?
            @StatRuleList = []
            params['StatRuleList'].each do |i|
              apisecsceneruleentry_tmp = ApiSecSceneRuleEntry.new
              apisecsceneruleentry_tmp.deserialize(i)
              @StatRuleList << apisecsceneruleentry_tmp
            end
          end
          @ReqFrequency = params['ReqFrequency']
          @RiskLevel = params['RiskLevel']
          @Source = params['Source']
        end
      end

      # api安全客户自定义敏感检测规则
      class ApiSecCustomSensitiveRule < TencentCloud::Common::AbstractModel
        # @param Position: 参数位置
        # @type Position: Array
        # @param MatchKey: 匹配条件
        # @type MatchKey: String
        # @param MatchValue: 匹配值
        # @type MatchValue: Array
        # @param Level: 风险等级
        # @type Level: String
        # @param MatchCond: 匹配符号，当匹配条件为关键字匹配和字符匹配的时候传该值,可传多个
        # @type MatchCond: Array
        # @param IsPan: 规则是否泛化，默认0表示不泛化
        # @type IsPan: Integer

        attr_accessor :Position, :MatchKey, :MatchValue, :Level, :MatchCond, :IsPan

        def initialize(position=nil, matchkey=nil, matchvalue=nil, level=nil, matchcond=nil, ispan=nil)
          @Position = position
          @MatchKey = matchkey
          @MatchValue = matchvalue
          @Level = level
          @MatchCond = matchcond
          @IsPan = ispan
        end

        def deserialize(params)
          @Position = params['Position']
          @MatchKey = params['MatchKey']
          @MatchValue = params['MatchValue']
          @Level = params['Level']
          @MatchCond = params['MatchCond']
          @IsPan = params['IsPan']
        end
      end

      # 事件变更内容
      class ApiSecEventChange < TencentCloud::Common::AbstractModel
        # @param UserName: 变更人
        # @type UserName: String
        # @param Mode: 变更的状态
        # @type Mode: String
        # @param Timestamp: 时间戳
        # @type Timestamp: Integer
        # @param Remark: 备注
        # @type Remark: String

        attr_accessor :UserName, :Mode, :Timestamp, :Remark

        def initialize(username=nil, mode=nil, timestamp=nil, remark=nil)
          @UserName = username
          @Mode = mode
          @Timestamp = timestamp
          @Remark = remark
        end

        def deserialize(params)
          @UserName = params['UserName']
          @Mode = params['Mode']
          @Timestamp = params['Timestamp']
          @Remark = params['Remark']
        end
      end

      # 排除无效api资产的规则
      class ApiSecExcludeRule < TencentCloud::Common::AbstractModel
        # @param RuleName: 规则名称
        # @type RuleName: String
        # @param MatchType: 匹配类型，regex、prefix、suffix、contain匹配模式
        # @type MatchType: String
        # @param Content: 匹配内容
        # @type Content: String
        # @param Status: 状态开关
        # @type Status: Integer
        # @param UpdateTime: 规则更新时间
        # @type UpdateTime: Integer

        attr_accessor :RuleName, :MatchType, :Content, :Status, :UpdateTime

        def initialize(rulename=nil, matchtype=nil, content=nil, status=nil, updatetime=nil)
          @RuleName = rulename
          @MatchType = matchtype
          @Content = content
          @Status = status
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @RuleName = params['RuleName']
          @MatchType = params['MatchType']
          @Content = params['Content']
          @Status = params['Status']
          @UpdateTime = params['UpdateTime']
        end
      end

      # api提取规则内容
      class ApiSecExtractRule < TencentCloud::Common::AbstractModel
        # @param RuleName: 规则名称
        # @type RuleName: String
        # @param ApiName: api名称
        # @type ApiName: String
        # @param Methods: 请求方法列表
        # @type Methods: Array
        # @param Status: 开关状态，0是关，1是开
        # @type Status: Integer
        # @param Regex: 正则匹配内容
        # @type Regex: String
        # @param UpdateTime: 10更新时间戳
        # @type UpdateTime: Integer

        attr_accessor :RuleName, :ApiName, :Methods, :Status, :Regex, :UpdateTime

        def initialize(rulename=nil, apiname=nil, methods=nil, status=nil, regex=nil, updatetime=nil)
          @RuleName = rulename
          @ApiName = apiname
          @Methods = methods
          @Status = status
          @Regex = regex
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @RuleName = params['RuleName']
          @ApiName = params['ApiName']
          @Methods = params['Methods']
          @Status = params['Status']
          @Regex = params['Regex']
          @UpdateTime = params['UpdateTime']
        end
      end

      # api列表
      class ApiSecKey < TencentCloud::Common::AbstractModel
        # @param ApiName: api名称
        # @type ApiName: String
        # @param Domain: 域名
        # @type Domain: String
        # @param Method: 请求方法
        # @type Method: String

        attr_accessor :ApiName, :Domain, :Method

        def initialize(apiname=nil, domain=nil, method=nil)
          @ApiName = apiname
          @Domain = domain
          @Method = method
        end

        def deserialize(params)
          @ApiName = params['ApiName']
          @Domain = params['Domain']
          @Method = params['Method']
        end
      end

      # 自定义api鉴权规则
      class ApiSecPrivilegeRule < TencentCloud::Common::AbstractModel
        # @param RuleName: 规则名称，不可重复
        # @type RuleName: String
        # @param Status: 1:开，0:关
        # @type Status: Integer
        # @param ApiName: 最多输入20个api
        # @type ApiName: Array
        # @param Position: 鉴权位置
        # @type Position: String
        # @param ParameterList: 鉴权参数列表
        # @type ParameterList: Array
        # @param UpdateTime: 更新时间戳
        # @type UpdateTime: Integer
        # @param Source: 规则来源
        # @type Source: String
        # @param ApiNameOp: 带有匹配方式的api列表
        # @type ApiNameOp: Array
        # @param Option: 应用对象取值，1表示手动填写，2表示从api资产中获取
        # @type Option: Integer

        attr_accessor :RuleName, :Status, :ApiName, :Position, :ParameterList, :UpdateTime, :Source, :ApiNameOp, :Option

        def initialize(rulename=nil, status=nil, apiname=nil, position=nil, parameterlist=nil, updatetime=nil, source=nil, apinameop=nil, option=nil)
          @RuleName = rulename
          @Status = status
          @ApiName = apiname
          @Position = position
          @ParameterList = parameterlist
          @UpdateTime = updatetime
          @Source = source
          @ApiNameOp = apinameop
          @Option = option
        end

        def deserialize(params)
          @RuleName = params['RuleName']
          @Status = params['Status']
          @ApiName = params['ApiName']
          @Position = params['Position']
          @ParameterList = params['ParameterList']
          @UpdateTime = params['UpdateTime']
          @Source = params['Source']
          unless params['ApiNameOp'].nil?
            @ApiNameOp = []
            params['ApiNameOp'].each do |i|
              apinameop_tmp = ApiNameOp.new
              apinameop_tmp.deserialize(i)
              @ApiNameOp << apinameop_tmp
            end
          end
          @Option = params['Option']
        end
      end

      # api安全自定义场景规则
      class ApiSecSceneRule < TencentCloud::Common::AbstractModel
        # @param RuleName: 场景名称
        # @type RuleName: String
        # @param Status: 开关状态，1表示开，0表示关
        # @type Status: Integer
        # @param UpdateTime: 更新时间，10位时间戳
        # @type UpdateTime: Integer
        # @param RuleList: 规则列表
        # @type RuleList: Array
        # @param Source: 规则来源，系统内置:OS
        # 客户自定义：custom
        # @type Source: String

        attr_accessor :RuleName, :Status, :UpdateTime, :RuleList, :Source

        def initialize(rulename=nil, status=nil, updatetime=nil, rulelist=nil, source=nil)
          @RuleName = rulename
          @Status = status
          @UpdateTime = updatetime
          @RuleList = rulelist
          @Source = source
        end

        def deserialize(params)
          @RuleName = params['RuleName']
          @Status = params['Status']
          @UpdateTime = params['UpdateTime']
          unless params['RuleList'].nil?
            @RuleList = []
            params['RuleList'].each do |i|
              apisecsceneruleentry_tmp = ApiSecSceneRuleEntry.new
              apisecsceneruleentry_tmp.deserialize(i)
              @RuleList << apisecsceneruleentry_tmp
            end
          end
          @Source = params['Source']
        end
      end

      # api安全用户自定义场景规则结构体
      class ApiSecSceneRuleEntry < TencentCloud::Common::AbstractModel
        # @param Key: 匹配字段
        # @type Key: String
        # @param Value: 匹配值
        # @type Value: Array
        # @param Operate: 操作符
        # @type Operate: String
        # @param Name: 当匹配字段是get参数值，post参数值，cookie参数值，header参数值，rsp参数值的时候，可填充此字段
        # @type Name: String

        attr_accessor :Key, :Value, :Operate, :Name

        def initialize(key=nil, value=nil, operate=nil, name=nil)
          @Key = key
          @Value = value
          @Operate = operate
          @Name = name
        end

        def deserialize(params)
          @Key = params['Key']
          @Value = params['Value']
          @Operate = params['Operate']
          @Name = params['Name']
        end
      end

      # api安全敏感规则列表
      class ApiSecSensitiveRule < TencentCloud::Common::AbstractModel
        # @param RuleName: 身份证号，唯一主键
        # @type RuleName: String
        # @param Source: 表示OS系统内置，"custom"表示客户自定义
        # @type Source: String
        # @param Status: 开关状态，0：表示关，1表示开
        # @type Status: Integer
        # @param Level: 风险等级，100，200,300表示低中高三个等级
        # @type Level: String
        # @param Timestamp: 修改时间，默认0，表示没有进行修改
        # @type Timestamp: Integer
        # @param CustomRule: 自定义规则部分
        # @type CustomRule: :class:`Tencentcloud::Waf.v20180125.models.ApiSecCustomSensitiveRule`
        # @param IsPan: 是否泛化 0:不泛化，1:泛化
        # @type IsPan: Integer

        attr_accessor :RuleName, :Source, :Status, :Level, :Timestamp, :CustomRule, :IsPan

        def initialize(rulename=nil, source=nil, status=nil, level=nil, timestamp=nil, customrule=nil, ispan=nil)
          @RuleName = rulename
          @Source = source
          @Status = status
          @Level = level
          @Timestamp = timestamp
          @CustomRule = customrule
          @IsPan = ispan
        end

        def deserialize(params)
          @RuleName = params['RuleName']
          @Source = params['Source']
          @Status = params['Status']
          @Level = params['Level']
          @Timestamp = params['Timestamp']
          unless params['CustomRule'].nil?
            @CustomRule = ApiSecCustomSensitiveRule.new
            @CustomRule.deserialize(params['CustomRule'])
          end
          @IsPan = params['IsPan']
        end
      end

      # 敏感数据加白字段模型
      class ApiSecSensitiveWhiteField < TencentCloud::Common::AbstractModel
        # @param FieldName: <p>字段名称</p>
        # @type FieldName: String
        # @param FieldType: <p>字段位置</p>
        # @type FieldType: String
        # @param SensitiveTypes: <p>敏感数据类型列表</p>
        # @type SensitiveTypes: Array

        attr_accessor :FieldName, :FieldType, :SensitiveTypes

        def initialize(fieldname=nil, fieldtype=nil, sensitivetypes=nil)
          @FieldName = fieldname
          @FieldType = fieldtype
          @SensitiveTypes = sensitivetypes
        end

        def deserialize(params)
          @FieldName = params['FieldName']
          @FieldType = params['FieldType']
          @SensitiveTypes = params['SensitiveTypes']
        end
      end

      # 敏感数据加白规则模型
      class ApiSecSensitiveWhiteRule < TencentCloud::Common::AbstractModel
        # @param RuleName: <p>白名单规则名称</p>
        # @type RuleName: String
        # @param ApiNameOp: <p>加白对象配置</p>
        # @type ApiNameOp: Array
        # @param WhiteMode: <p>加白模式</p><p>枚举值：</p><ul><li>1： 对整个API加白</li><li>2： 对指定字段加白</li></ul>
        # @type WhiteMode: Integer
        # @param WhiteFields: <p>加白字段配置列表</p>
        # @type WhiteFields: Array
        # @param Status: <p>规则开关</p><p>枚举值：</p><ul><li>0： 关</li><li>1： 开</li></ul>
        # @type Status: Integer
        # @param Description: <p>规则描述</p>
        # @type Description: String
        # @param UpdateTime: <p>修改时间</p><p>单位：s</p>
        # @type UpdateTime: Integer

        attr_accessor :RuleName, :ApiNameOp, :WhiteMode, :WhiteFields, :Status, :Description, :UpdateTime

        def initialize(rulename=nil, apinameop=nil, whitemode=nil, whitefields=nil, status=nil, description=nil, updatetime=nil)
          @RuleName = rulename
          @ApiNameOp = apinameop
          @WhiteMode = whitemode
          @WhiteFields = whitefields
          @Status = status
          @Description = description
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @RuleName = params['RuleName']
          unless params['ApiNameOp'].nil?
            @ApiNameOp = []
            params['ApiNameOp'].each do |i|
              apinameop_tmp = ApiNameOp.new
              apinameop_tmp.deserialize(i)
              @ApiNameOp << apinameop_tmp
            end
          end
          @WhiteMode = params['WhiteMode']
          unless params['WhiteFields'].nil?
            @WhiteFields = []
            params['WhiteFields'].each do |i|
              apisecsensitivewhitefield_tmp = ApiSecSensitiveWhiteField.new
              apisecsensitivewhitefield_tmp.deserialize(i)
              @WhiteFields << apisecsensitivewhitefield_tmp
            end
          end
          @Status = params['Status']
          @Description = params['Description']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 地域信息
      class Area < TencentCloud::Common::AbstractModel
        # @param Country: 国家，除了标准的国家外还支持国内、国外这两个特殊的标识
        # @type Country: String
        # @param Region: 省份
        # @type Region: String
        # @param City: 城市
        # @type City: String

        attr_accessor :Country, :Region, :City

        def initialize(country=nil, region=nil, city=nil)
          @Country = country
          @Region = region
          @City = city
        end

        def deserialize(params)
          @Country = params['Country']
          @Region = params['Region']
          @City = params['City']
        end
      end

      # 地域封禁规则详情
      class AreaBanRule < TencentCloud::Common::AbstractModel
        # @param Status: 状态 0：未开启地域封禁、1：开启地域封禁
        # @type Status: Integer
        # @param Source: 数据来源 custom：自定义(默认)、batch：批量防护
        # @type Source: String
        # @param Areas: 配置的地域列表
        # @type Areas: Array
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param CronType: 如果是周期任务类型，那么表示周期的类型，支持 Week：按周、Month：按月
        # @type CronType: String
        # @param Lang: 地域信息的语言，支持cn、en，默认为中文cn
        # @type Lang: String

        attr_accessor :Status, :Source, :Areas, :JobType, :JobDateTime, :CronType, :Lang

        def initialize(status=nil, source=nil, areas=nil, jobtype=nil, jobdatetime=nil, crontype=nil, lang=nil)
          @Status = status
          @Source = source
          @Areas = areas
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @CronType = crontype
          @Lang = lang
        end

        def deserialize(params)
          @Status = params['Status']
          @Source = params['Source']
          unless params['Areas'].nil?
            @Areas = []
            params['Areas'].each do |i|
              area_tmp = Area.new
              area_tmp.deserialize(i)
              @Areas << area_tmp
            end
          end
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @CronType = params['CronType']
          @Lang = params['Lang']
        end
      end

      # 攻击日志详情
      class AttackLogInfo < TencentCloud::Common::AbstractModel
        # @param Content: <p>攻击日志的详情内容</p>
        # @type Content: String
        # @param FileName: <p>日志文件名称</p>
        # @type FileName: String
        # @param Source: <p>日志来源</p>
        # @type Source: String
        # @param TimeStamp: <p>日志时间</p>
        # @type TimeStamp: String

        attr_accessor :Content, :FileName, :Source, :TimeStamp

        def initialize(content=nil, filename=nil, source=nil, timestamp=nil)
          @Content = content
          @FileName = filename
          @Source = source
          @TimeStamp = timestamp
        end

        def deserialize(params)
          @Content = params['Content']
          @FileName = params['FileName']
          @Source = params['Source']
          @TimeStamp = params['TimeStamp']
        end
      end

      # Waf 攻击自动封禁详情
      class AutoDenyDetail < TencentCloud::Common::AbstractModel
        # @param AttackTags: 攻击封禁类型标签
        # @type AttackTags: Array
        # @param AttackThreshold: 攻击次数阈值
        # @type AttackThreshold: Integer
        # @param DefenseStatus: 自动封禁状态
        # @type DefenseStatus: Integer
        # @param TimeThreshold: 攻击时间阈值
        # @type TimeThreshold: Integer
        # @param DenyTimeThreshold: 自动封禁时间
        # @type DenyTimeThreshold: Integer
        # @param LastUpdateTime: 最后更新时间
        # @type LastUpdateTime: String

        attr_accessor :AttackTags, :AttackThreshold, :DefenseStatus, :TimeThreshold, :DenyTimeThreshold, :LastUpdateTime

        def initialize(attacktags=nil, attackthreshold=nil, defensestatus=nil, timethreshold=nil, denytimethreshold=nil, lastupdatetime=nil)
          @AttackTags = attacktags
          @AttackThreshold = attackthreshold
          @DefenseStatus = defensestatus
          @TimeThreshold = timethreshold
          @DenyTimeThreshold = denytimethreshold
          @LastUpdateTime = lastupdatetime
        end

        def deserialize(params)
          @AttackTags = params['AttackTags']
          @AttackThreshold = params['AttackThreshold']
          @DefenseStatus = params['DefenseStatus']
          @TimeThreshold = params['TimeThreshold']
          @DenyTimeThreshold = params['DenyTimeThreshold']
          @LastUpdateTime = params['LastUpdateTime']
        end
      end

      # 批量自定义规则列表信息数据
      class BatchCustomRuleListData < TencentCloud::Common::AbstractModel
        # @param List: 规则列表
        # @type List: Array
        # @param Total: 列表总数
        # @type Total: Integer

        attr_accessor :List, :Total

        def initialize(list=nil, total=nil)
          @List = list
          @Total = total
        end

        def deserialize(params)
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              batchcustomrulelistitem_tmp = BatchCustomRuleListItem.new
              batchcustomrulelistitem_tmp.deserialize(i)
              @List << batchcustomrulelistitem_tmp
            end
          end
          @Total = params['Total']
        end
      end

      # 批量自定义规则列表信息Item
      class BatchCustomRuleListItem < TencentCloud::Common::AbstractModel
        # @param Id: <p>规则Id</p>
        # @type Id: Integer
        # @param ActionType: <p>动作类型，1代表阻断，2代表人机识别，3代表观察，4代表重定向，5代表JS校验</p>
        # @type ActionType: Integer
        # @param Bypass: <p>加白模块</p>
        # @type Bypass: String
        # @param ExpireTime: <p>有效期</p>
        # @type ExpireTime: Integer
        # @param Name: <p>规则名称</p>
        # @type Name: String
        # @param Redirect: <p>重定向地址</p>
        # @type Redirect: String
        # @param SortId: <p>优先级</p>
        # @type SortId: Integer
        # @param Status: <p>开关状态</p>
        # @type Status: Integer
        # @param Domains: <p>域名列表</p>
        # @type Domains: Array
        # @param Remark: <p>备注</p>
        # @type Remark: String
        # @param Strategies: <p>策略列表</p>
        # @type Strategies: Array
        # @param EventId: <p>事件Id</p>
        # @type EventId: String
        # @param ValidStatus: <p>生效状态</p>
        # @type ValidStatus: Integer
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param JobType: <p>规则执行的方式，TimedJob为定时执行，CronJob为周期执行</p>
        # @type JobType: String
        # @param JobDateTime: <p>定时任务配置</p>
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param CronType: <p>周期任务粒度</p>
        # @type CronType: String
        # @param Label: <p>标签</p>
        # @type Label: String
        # @param PageId: <p>页面ID</p>
        # @type PageId: String
        # @param LogicalOp: <p>匹配条件的逻辑关系，支持and、or，分别表示多个逻辑匹配条件是与、或的关系</p>
        # @type LogicalOp: String
        # @param ActionRatio: <p>动作灰度的比例</p>
        # @type ActionRatio: Integer
        # @param GroupIds: <p>防护对象组ID</p>
        # @type GroupIds: Array
        # @param Preview: 自定义规则预览开关
        # 枚举值：
        # 0：关闭预览
        # 1：开启预览
        # @type Preview: Integer

        attr_accessor :Id, :ActionType, :Bypass, :ExpireTime, :Name, :Redirect, :SortId, :Status, :Domains, :Remark, :Strategies, :EventId, :ValidStatus, :CreateTime, :UpdateTime, :JobType, :JobDateTime, :CronType, :Label, :PageId, :LogicalOp, :ActionRatio, :GroupIds, :Preview

        def initialize(id=nil, actiontype=nil, bypass=nil, expiretime=nil, name=nil, redirect=nil, sortid=nil, status=nil, domains=nil, remark=nil, strategies=nil, eventid=nil, validstatus=nil, createtime=nil, updatetime=nil, jobtype=nil, jobdatetime=nil, crontype=nil, label=nil, pageid=nil, logicalop=nil, actionratio=nil, groupids=nil, preview=nil)
          @Id = id
          @ActionType = actiontype
          @Bypass = bypass
          @ExpireTime = expiretime
          @Name = name
          @Redirect = redirect
          @SortId = sortid
          @Status = status
          @Domains = domains
          @Remark = remark
          @Strategies = strategies
          @EventId = eventid
          @ValidStatus = validstatus
          @CreateTime = createtime
          @UpdateTime = updatetime
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @CronType = crontype
          @Label = label
          @PageId = pageid
          @LogicalOp = logicalop
          @ActionRatio = actionratio
          @GroupIds = groupids
          @Preview = preview
        end

        def deserialize(params)
          @Id = params['Id']
          @ActionType = params['ActionType']
          @Bypass = params['Bypass']
          @ExpireTime = params['ExpireTime']
          @Name = params['Name']
          @Redirect = params['Redirect']
          @SortId = params['SortId']
          @Status = params['Status']
          @Domains = params['Domains']
          @Remark = params['Remark']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @Strategies << strategy_tmp
            end
          end
          @EventId = params['EventId']
          @ValidStatus = params['ValidStatus']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @CronType = params['CronType']
          @Label = params['Label']
          @PageId = params['PageId']
          @LogicalOp = params['LogicalOp']
          @ActionRatio = params['ActionRatio']
          @GroupIds = params['GroupIds']
          @Preview = params['Preview']
        end
      end

      # 批量精准白名单规则详情
      class BatchCustomWhiteRule < TencentCloud::Common::AbstractModel
        # @param ID: 规则ID
        # @type ID: Integer
        # @param Name: 规则名
        # @type Name: String
        # @param SortId: 优先级
        # @type SortId: Integer
        # @param Strategies: 策略详情
        # @type Strategies: Array
        # @param Bypass: 加白的模块，owasp：Web防护-规则引擎、ai：Web防护-AI引擎、ip_auto_deny：IP封禁、geoip：访问控制-地域封禁、acl：访问控制-自定义规则、cc：CC防护、antileakage：信息防泄漏防护、bwip：IP黑白名单、botrpc：BOT防护、api：API安全、applet：小程序防护
        # @type Bypass: Array
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param CronType: 周期任务的类型
        # @type CronType: String
        # @param Domains: 域名列表，如果绑定的是批量域名
        # @type Domains: Array
        # @param GroupIds: 防护对象组ID列表，如果绑定的是防护对象组
        # @type GroupIds: Array
        # @param ValidStatus: 生效状态，1：生效中、0：未生效
        # @type ValidStatus: Integer
        # @param CreateTime: 规则创建时间
        # @type CreateTime: String
        # @param UpdateTime: 规则更新时间
        # @type UpdateTime: String
        # @param Status: 规则开关状态，1：开启、0：关闭
        # @type Status: Integer
        # @param LogicalOp: 匹配条件的逻辑关系，支持and、or，分别表示多个逻辑匹配条件是与、或的关系
        # @type LogicalOp: String

        attr_accessor :ID, :Name, :SortId, :Strategies, :Bypass, :JobType, :JobDateTime, :CronType, :Domains, :GroupIds, :ValidStatus, :CreateTime, :UpdateTime, :Status, :LogicalOp

        def initialize(id=nil, name=nil, sortid=nil, strategies=nil, bypass=nil, jobtype=nil, jobdatetime=nil, crontype=nil, domains=nil, groupids=nil, validstatus=nil, createtime=nil, updatetime=nil, status=nil, logicalop=nil)
          @ID = id
          @Name = name
          @SortId = sortid
          @Strategies = strategies
          @Bypass = bypass
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @CronType = crontype
          @Domains = domains
          @GroupIds = groupids
          @ValidStatus = validstatus
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Status = status
          @LogicalOp = logicalop
        end

        def deserialize(params)
          @ID = params['ID']
          @Name = params['Name']
          @SortId = params['SortId']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @Strategies << strategy_tmp
            end
          end
          @Bypass = params['Bypass']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @CronType = params['CronType']
          @Domains = params['Domains']
          @GroupIds = params['GroupIds']
          @ValidStatus = params['ValidStatus']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Status = params['Status']
          @LogicalOp = params['LogicalOp']
        end
      end

      # 批量防护失败的域名以及对应的原因。
      class BatchDomainResult < TencentCloud::Common::AbstractModel
        # @param Domain: 批量操作中失败的域名
        # @type Domain: String
        # @param Message: 操作失败的原因
        # @type Message: String

        attr_accessor :Domain, :Message

        def initialize(domain=nil, message=nil)
          @Domain = domain
          @Message = message
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Message = params['Message']
        end
      end

      # 多域名黑白名单describe返回
      class BatchIpAccessControlData < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param Res: 黑白名单条目
        # @type Res: Array

        attr_accessor :TotalCount, :Res

        def initialize(totalcount=nil, res=nil)
          @TotalCount = totalcount
          @Res = res
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Res'].nil?
            @Res = []
            params['Res'].each do |i|
              batchipaccesscontrolitem_tmp = BatchIpAccessControlItem.new
              batchipaccesscontrolitem_tmp.deserialize(i)
              @Res << batchipaccesscontrolitem_tmp
            end
          end
        end
      end

      # 批量多域名黑白名单列表Ip
      class BatchIpAccessControlItem < TencentCloud::Common::AbstractModel
        # @param Id: mongo表自增Id
        # @type Id: String
        # @param ActionType: 黑名单42或白名单40
        # @type ActionType: Integer
        # @param Ip: 黑白名单的IP
        # @type Ip: String
        # @param Note: 备注
        # @type Note: String
        # @param Source: batch为批量域名，batch-group为防护对象组
        # @type Source: String
        # @param TsVersion: 修改时间
        # @type TsVersion: Integer
        # @param ValidTs: 超时时间
        # @type ValidTs: Integer
        # @param Hosts: 域名列表
        # @type Hosts: Array
        # @param RuleId: 黑白名单规则 ID
        # @type RuleId: Integer
        # @param IpList: IP列表
        # @type IpList: Array
        # @param CreateTime: 创建时间
        # @type CreateTime: Integer
        # @param JobType: 定时任务类型
        # @type JobType: String
        # @param CronType: 周期任务类型
        # @type CronType: String
        # @param JobDateTime: 定时任务配置详情
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param ValidStatus: 生效状态
        # @type ValidStatus: Integer
        # @param GroupIds: 防护对象组ID列表，如果绑定的是防护对象组
        # @type GroupIds: Array

        attr_accessor :Id, :ActionType, :Ip, :Note, :Source, :TsVersion, :ValidTs, :Hosts, :RuleId, :IpList, :CreateTime, :JobType, :CronType, :JobDateTime, :ValidStatus, :GroupIds
        extend Gem::Deprecate
        deprecate :Id, :none, 2026, 12
        deprecate :Id=, :none, 2026, 12
        deprecate :Ip, :none, 2026, 12
        deprecate :Ip=, :none, 2026, 12

        def initialize(id=nil, actiontype=nil, ip=nil, note=nil, source=nil, tsversion=nil, validts=nil, hosts=nil, ruleid=nil, iplist=nil, createtime=nil, jobtype=nil, crontype=nil, jobdatetime=nil, validstatus=nil, groupids=nil)
          @Id = id
          @ActionType = actiontype
          @Ip = ip
          @Note = note
          @Source = source
          @TsVersion = tsversion
          @ValidTs = validts
          @Hosts = hosts
          @RuleId = ruleid
          @IpList = iplist
          @CreateTime = createtime
          @JobType = jobtype
          @CronType = crontype
          @JobDateTime = jobdatetime
          @ValidStatus = validstatus
          @GroupIds = groupids
        end

        def deserialize(params)
          @Id = params['Id']
          @ActionType = params['ActionType']
          @Ip = params['Ip']
          @Note = params['Note']
          @Source = params['Source']
          @TsVersion = params['TsVersion']
          @ValidTs = params['ValidTs']
          @Hosts = params['Hosts']
          @RuleId = params['RuleId']
          @IpList = params['IpList']
          @CreateTime = params['CreateTime']
          @JobType = params['JobType']
          @CronType = params['CronType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @ValidStatus = params['ValidStatus']
          @GroupIds = params['GroupIds']
        end
      end

      # BatchOperateUserSignatureRules请求参数结构体
      class BatchOperateUserSignatureRulesRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Status: 0:关闭，1:开启，2:仅观察
        # @type Status: String
        # @param RuleIds: 如果SelectedAll为true，则表示反选的规则，否则表示手动选择的规则ID
        # @type RuleIds: Array
        # @param Reason: 仅观察原因
        # @type Reason: Integer
        # @param SelectedAll: 是否全选
        # @type SelectedAll: Boolean
        # @param Filters: 过滤
        # @type Filters: Array

        attr_accessor :Domain, :Status, :RuleIds, :Reason, :SelectedAll, :Filters

        def initialize(domain=nil, status=nil, ruleids=nil, reason=nil, selectedall=nil, filters=nil)
          @Domain = domain
          @Status = status
          @RuleIds = ruleids
          @Reason = reason
          @SelectedAll = selectedall
          @Filters = filters
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Status = params['Status']
          @RuleIds = params['RuleIds']
          @Reason = params['Reason']
          @SelectedAll = params['SelectedAll']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
        end
      end

      # BatchOperateUserSignatureRules返回参数结构体
      class BatchOperateUserSignatureRulesResponse < TencentCloud::Common::AbstractModel
        # @param CommonRsp: 操作结果
        # @type CommonRsp: :class:`Tencentcloud::Waf.v20180125.models.CommonRspData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CommonRsp, :RequestId

        def initialize(commonrsp=nil, requestid=nil)
          @CommonRsp = commonrsp
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CommonRsp'].nil?
            @CommonRsp = CommonRspData.new
            @CommonRsp.deserialize(params['CommonRsp'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 动作策略的匹配规则实体
      class BotActionScopeRuleEntry < TencentCloud::Common::AbstractModel
        # @param Key: 参数
        # @type Key: String
        # @param Op: 匹配符
        # @type Op: String
        # @param Value: 参数值
        # @type Value: String
        # @param Name: 对于头部字段匹配value的时候指定的头部名
        # @type Name: String
        # @param ValueArray: 470后使用此字段存储多值
        # @type ValueArray: Array

        attr_accessor :Key, :Op, :Value, :Name, :ValueArray

        def initialize(key=nil, op=nil, value=nil, name=nil, valuearray=nil)
          @Key = key
          @Op = op
          @Value = value
          @Name = name
          @ValueArray = valuearray
        end

        def deserialize(params)
          @Key = params['Key']
          @Op = params['Op']
          @Value = params['Value']
          @Name = params['Name']
          @ValueArray = params['ValueArray']
        end
      end

      # 搜索框内容，冒号前面是key, 冒号是操作，值是最后一位，操作（冒号）默认是相等
      class BotDataFilter < TencentCloud::Common::AbstractModel
        # @param Entity: 查询维度
        # @type Entity: String
        # @param Operator: 操作符
        # @type Operator: String
        # @param Value: 操作值，多个值用
        # @type Value: String

        attr_accessor :Entity, :Operator, :Value

        def initialize(entity=nil, operator=nil, value=nil)
          @Entity = entity
          @Operator = operator
          @Value = value
        end

        def deserialize(params)
          @Entity = params['Entity']
          @Operator = params['Operator']
          @Value = params['Value']
        end
      end

      # BOT-ID规则信息
      class BotIdConfig < TencentCloud::Common::AbstractModel
        # @param RuleId: 规则ID
        # @type RuleId: String
        # @param Status: 规则开关
        # @type Status: Boolean
        # @param Action: 动作配置
        # @type Action: String
        # @param BotId: 规则名称
        # @type BotId: String
        # @param Redirect: 重定向路径
        # @type Redirect: String

        attr_accessor :RuleId, :Status, :Action, :BotId, :Redirect

        def initialize(ruleid=nil, status=nil, action=nil, botid=nil, redirect=nil)
          @RuleId = ruleid
          @Status = status
          @Action = action
          @BotId = botid
          @Redirect = redirect
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @Status = params['Status']
          @Action = params['Action']
          @BotId = params['BotId']
          @Redirect = params['Redirect']
        end
      end

      # BOT-ID规则配置详情
      class BotIdDetail < TencentCloud::Common::AbstractModel
        # @param RuleId: 规则ID
        # @type RuleId: String
        # @param BotId: 规则名称
        # @type BotId: String
        # @param Status: 规则开关
        # @type Status: Boolean
        # @param Action: 规则动作
        # @type Action: String
        # @param Level: 风险等级
        # @type Level: Integer
        # @param BotIdType: "cbe-01": "爬虫型BOT",
        # 	"cbe-02": "刷量型BOT",
        # 	"cbe-03": "账号穷举型BOT",
        # 	"cbe-04": "恶意扫描型BOT",
        # 	"cbe-05": "DDoS型BOT",
        # 	"cbe-06": "垃圾邮件发送型BOT",
        # 	"cbe-07": "社交媒体自动化型BOT",
        # 	"cbe-08": "竞争对手数据收集型BOT",
        # 	"cbe-09": "恶意软件传播型BOT"
        # @type BotIdType: String
        # @param ModifyTime: 修改时间
        # @type ModifyTime: Integer
        # @param InsertTime: 插入时间
        # @type InsertTime: Integer
        # @param Description: 规则描述
        # @type Description: String
        # @param Influence: 影响
        # @type Influence: String
        # @param Redirect: 重定向路径
        # @type Redirect: String
        # @param HasEvent: 是否关联事件
        # @type HasEvent: Boolean

        attr_accessor :RuleId, :BotId, :Status, :Action, :Level, :BotIdType, :ModifyTime, :InsertTime, :Description, :Influence, :Redirect, :HasEvent

        def initialize(ruleid=nil, botid=nil, status=nil, action=nil, level=nil, botidtype=nil, modifytime=nil, inserttime=nil, description=nil, influence=nil, redirect=nil, hasevent=nil)
          @RuleId = ruleid
          @BotId = botid
          @Status = status
          @Action = action
          @Level = level
          @BotIdType = botidtype
          @ModifyTime = modifytime
          @InsertTime = inserttime
          @Description = description
          @Influence = influence
          @Redirect = redirect
          @HasEvent = hasevent
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @BotId = params['BotId']
          @Status = params['Status']
          @Action = params['Action']
          @Level = params['Level']
          @BotIdType = params['BotIdType']
          @ModifyTime = params['ModifyTime']
          @InsertTime = params['InsertTime']
          @Description = params['Description']
          @Influence = params['Influence']
          @Redirect = params['Redirect']
          @HasEvent = params['HasEvent']
        end
      end

      # Bot-Id规则统计信息
      class BotIdStat < TencentCloud::Common::AbstractModel
        # @param Pattern: 模式：观察/拦截/自定义
        # @type Pattern: String
        # @param TotalCount: 规则总数
        # @type TotalCount: Integer
        # @param MonitorCount: 配置观察的规则数
        # @type MonitorCount: Integer
        # @param InterceptCount: 配置拦截的规则数
        # @type InterceptCount: Integer
        # @param RedirectCount: 配置重定向的规则数
        # @type RedirectCount: Integer
        # @param CaptchaCount: 配置人机识别的规则数
        # @type CaptchaCount: Integer
        # @param ProtectLevel: 全局防护等级
        # @type ProtectLevel: String
        # @param GlobalRedirect: 全局重定向路径
        # @type GlobalRedirect: String
        # @param JsChallengeCount: JS挑战的数目
        # @type JsChallengeCount: Integer

        attr_accessor :Pattern, :TotalCount, :MonitorCount, :InterceptCount, :RedirectCount, :CaptchaCount, :ProtectLevel, :GlobalRedirect, :JsChallengeCount

        def initialize(pattern=nil, totalcount=nil, monitorcount=nil, interceptcount=nil, redirectcount=nil, captchacount=nil, protectlevel=nil, globalredirect=nil, jschallengecount=nil)
          @Pattern = pattern
          @TotalCount = totalcount
          @MonitorCount = monitorcount
          @InterceptCount = interceptcount
          @RedirectCount = redirectcount
          @CaptchaCount = captchacount
          @ProtectLevel = protectlevel
          @GlobalRedirect = globalredirect
          @JsChallengeCount = jschallengecount
        end

        def deserialize(params)
          @Pattern = params['Pattern']
          @TotalCount = params['TotalCount']
          @MonitorCount = params['MonitorCount']
          @InterceptCount = params['InterceptCount']
          @RedirectCount = params['RedirectCount']
          @CaptchaCount = params['CaptchaCount']
          @ProtectLevel = params['ProtectLevel']
          @GlobalRedirect = params['GlobalRedirect']
          @JsChallengeCount = params['JsChallengeCount']
        end
      end

      # BOT安全监测资源信息
      class BotMonitorPkg < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源id
        # @type ResourceIds: String
        # @param Status: 状态，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Region: 地域
        # @type Region: Integer
        # @param BeginTime: 开始时间
        # @type BeginTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param InquireNum: 申请数量
        # @type InquireNum: Integer
        # @param UsedNum: 使用数量
        # @type UsedNum: Integer
        # @param RenewFlag: 续费标识，0表示手动续费，1表示自动续费，2表示到期不续
        # @type RenewFlag: Integer
        # @param BillingItem: 计费项
        # @type BillingItem: String

        attr_accessor :ResourceIds, :Status, :Region, :BeginTime, :EndTime, :InquireNum, :UsedNum, :RenewFlag, :BillingItem

        def initialize(resourceids=nil, status=nil, region=nil, begintime=nil, endtime=nil, inquirenum=nil, usednum=nil, renewflag=nil, billingitem=nil)
          @ResourceIds = resourceids
          @Status = status
          @Region = region
          @BeginTime = begintime
          @EndTime = endtime
          @InquireNum = inquirenum
          @UsedNum = usednum
          @RenewFlag = renewflag
          @BillingItem = billingitem
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @Status = params['Status']
          @Region = params['Region']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @InquireNum = params['InquireNum']
          @UsedNum = params['UsedNum']
          @RenewFlag = params['RenewFlag']
          @BillingItem = params['BillingItem']
        end
      end

      # Bot资源信息
      class BotPkg < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源id
        # @type ResourceIds: String
        # @param Status: 状态，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Region: 地域
        # @type Region: Integer
        # @param BeginTime: 开始时间
        # @type BeginTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param InquireNum: 申请数量
        # @type InquireNum: Integer
        # @param UsedNum: 使用数量
        # @type UsedNum: Integer
        # @param Type: 子产品code
        # @type Type: String
        # @param RenewFlag: 续费标识，0表示手动续费，1表示自动续费，2表示到期不续
        # @type RenewFlag: Integer
        # @param BotCPWaf: 购买页bot6折
        # @type BotCPWaf: Integer
        # @param BotNPWaf: 控制台买bot5折
        # @type BotNPWaf: Integer
        # @param IsBotTrial: 7天bot试用标识 1 试用 0 没有试用
        # @type IsBotTrial: Integer

        attr_accessor :ResourceIds, :Status, :Region, :BeginTime, :EndTime, :InquireNum, :UsedNum, :Type, :RenewFlag, :BotCPWaf, :BotNPWaf, :IsBotTrial

        def initialize(resourceids=nil, status=nil, region=nil, begintime=nil, endtime=nil, inquirenum=nil, usednum=nil, type=nil, renewflag=nil, botcpwaf=nil, botnpwaf=nil, isbottrial=nil)
          @ResourceIds = resourceids
          @Status = status
          @Region = region
          @BeginTime = begintime
          @EndTime = endtime
          @InquireNum = inquirenum
          @UsedNum = usednum
          @Type = type
          @RenewFlag = renewflag
          @BotCPWaf = botcpwaf
          @BotNPWaf = botnpwaf
          @IsBotTrial = isbottrial
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @Status = params['Status']
          @Region = params['Region']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @InquireNum = params['InquireNum']
          @UsedNum = params['UsedNum']
          @Type = params['Type']
          @RenewFlag = params['RenewFlag']
          @BotCPWaf = params['BotCPWaf']
          @BotNPWaf = params['BotNPWaf']
          @IsBotTrial = params['IsBotTrial']
        end
      end

      # bot的qps详情
      class BotQPS < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源id
        # @type ResourceIds: String
        # @param ValidTime: 有效时间
        # @type ValidTime: String
        # @param Count: 资源数量
        # @type Count: Integer
        # @param Region: 资源所在地区
        # @type Region: String
        # @param MaxBotQPS: 使用qps的最大值
        # @type MaxBotQPS: Integer
        # @param RenewFlag: 续费标识，0表示手动续费，1表示自动续费，2表示到期不续
        # @type RenewFlag: Integer

        attr_accessor :ResourceIds, :ValidTime, :Count, :Region, :MaxBotQPS, :RenewFlag

        def initialize(resourceids=nil, validtime=nil, count=nil, region=nil, maxbotqps=nil, renewflag=nil)
          @ResourceIds = resourceids
          @ValidTime = validtime
          @Count = count
          @Region = region
          @MaxBotQPS = maxbotqps
          @RenewFlag = renewflag
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @ValidTime = params['ValidTime']
          @Count = params['Count']
          @Region = params['Region']
          @MaxBotQPS = params['MaxBotQPS']
          @RenewFlag = params['RenewFlag']
        end
      end

      # 获取场景动作策略列表时的动作策略实体
      class BotSceneActionRule < TencentCloud::Common::AbstractModel
        # @param RuleId: 动作策略ID
        # @type RuleId: String
        # @param RuleName: 动作策略名称
        # @type RuleName: String
        # @param Priority: 策略优先级
        # @type Priority: Integer
        # @param Status: 策略生效状态
        # @type Status: Boolean
        # @param Score: 分数范围
        # @type Score: Array
        # @param Level: 100-宽松、200-中等、300-严格、0-自定义
        # @type Level: String
        # @param Scope: 生效范围，为空表示全部范围
        # @type Scope: Array
        # @param Type: default：默认创建 custom：自定义创建
        # @type Type: String
        # @param ScopeType: 匹配范围类型：全局匹配 or 自定义匹配范围
        # @type ScopeType: String
        # @param ActionMatchType: 匹配条件间的与或关系
        # @type ActionMatchType: String

        attr_accessor :RuleId, :RuleName, :Priority, :Status, :Score, :Level, :Scope, :Type, :ScopeType, :ActionMatchType

        def initialize(ruleid=nil, rulename=nil, priority=nil, status=nil, score=nil, level=nil, scope=nil, type=nil, scopetype=nil, actionmatchtype=nil)
          @RuleId = ruleid
          @RuleName = rulename
          @Priority = priority
          @Status = status
          @Score = score
          @Level = level
          @Scope = scope
          @Type = type
          @ScopeType = scopetype
          @ActionMatchType = actionmatchtype
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @RuleName = params['RuleName']
          @Priority = params['Priority']
          @Status = params['Status']
          unless params['Score'].nil?
            @Score = []
            params['Score'].each do |i|
              botscoreruleentry_tmp = BotScoreRuleEntry.new
              botscoreruleentry_tmp.deserialize(i)
              @Score << botscoreruleentry_tmp
            end
          end
          @Level = params['Level']
          unless params['Scope'].nil?
            @Scope = []
            params['Scope'].each do |i|
              botactionscoperuleentry_tmp = BotActionScopeRuleEntry.new
              botactionscoperuleentry_tmp.deserialize(i)
              @Scope << botactionscoperuleentry_tmp
            end
          end
          @Type = params['Type']
          @ScopeType = params['ScopeType']
          @ActionMatchType = params['ActionMatchType']
        end
      end

      # 场景的详细配置信息
      class BotSceneInfo < TencentCloud::Common::AbstractModel
        # @param SceneId: 场景ID
        # @type SceneId: String
        # @param Type: 场景类型，default:默认场景,custom:非默认场景
        # @type Type: String
        # @param SceneName: 场景名
        # @type SceneName: String
        # @param UpdateTime: 更新时间
        # @type UpdateTime: Integer
        # @param BusinessType: 场景模板类型，登录: login  秒杀:seckill  爬内容：crawl 自定义: custom
        # @type BusinessType: Array
        # @param ClientType: 客户端类型，浏览器/H5 : browser  小程序: miniApp  App:
        # @type ClientType: Array
        # @param Priority: 优先级
        # @type Priority: Integer
        # @param MatchCondition: 匹配范围
        # @type MatchCondition: Array
        # @param SceneStatus: 场景开关
        # @type SceneStatus: Boolean
        # @param JsInjectStatus: 前端对抗开关
        # @type JsInjectStatus: Boolean
        # @param AIStatus: AI开关
        # @type AIStatus: Boolean
        # @param TIStatus: TI开关
        # @type TIStatus: Boolean
        # @param StatisticStatus: 智能统计开关
        # @type StatisticStatus: Boolean
        # @param ActionRuleCount: 动作策略数量
        # @type ActionRuleCount: Integer
        # @param UCBCount: 自定义规则数量
        # @type UCBCount: Integer
        # @param MatchType: 场景的匹配范围，global-全部匹配 custom-自定义匹配范围
        # @type MatchType: String
        # @param ActionMatchType: 匹配条件间的与或关系
        # @type ActionMatchType: String
        # @param UAStatus: UA模块开关
        # @type UAStatus: Boolean
        # @param JsInjectRuleId: 简易模式场景：前端对抗对应mysql的记录id
        # @type JsInjectRuleId: Integer
        # @param JsInjectAction: 简易模式场景：前端对抗配置动作
        # @type JsInjectAction: Integer
        # @param JsInjectRedirect: 简易模式场景：前端对抗重定向路径
        # @type JsInjectRedirect: String
        # @param ActionRuleList: 简易模式场景：动作策略信息  PS:简易模式只有一个动作策略
        # @type ActionRuleList: Array
        # @param BotIdPattern: 简易模式场景：monitor-观察 intercept-拦截 custom-自定义
        # @type BotIdPattern: String
        # @param BotIdCount: 简易模式场景：bot_id规则总数
        # @type BotIdCount: Integer
        # @param BotIdMonitorCount: 简易模式场景：观察动作的规则总数
        # @type BotIdMonitorCount: Integer
        # @param BotIdInterceptCount: 简易模式场景：拦截动作的规则总数
        # @type BotIdInterceptCount: Integer
        # @param RuleSetSelection: 创建场景时选择的规则集
        # @type RuleSetSelection: Array
        # @param TokenList: 改场景的bot token列表
        # @type TokenList: Array
        # @param BotIdRedirectCount: 简易模式场景：重定向动作的规则总数
        # @type BotIdRedirectCount: Integer
        # @param BotIdCaptchaCount: 简易模式场景：人机识别动作的规则总数
        # @type BotIdCaptchaCount: Integer
        # @param BotIdProtectLevel: 简易模式场景：防护等级
        # @type BotIdProtectLevel: String
        # @param BotIdGlobalRedirect: 简易模式场景：全局重定向路径
        # @type BotIdGlobalRedirect: String
        # @param BotIdJsChallengeCount: 简易模式场景：JS校验动作的规则总数
        # @type BotIdJsChallengeCount: Integer

        attr_accessor :SceneId, :Type, :SceneName, :UpdateTime, :BusinessType, :ClientType, :Priority, :MatchCondition, :SceneStatus, :JsInjectStatus, :AIStatus, :TIStatus, :StatisticStatus, :ActionRuleCount, :UCBCount, :MatchType, :ActionMatchType, :UAStatus, :JsInjectRuleId, :JsInjectAction, :JsInjectRedirect, :ActionRuleList, :BotIdPattern, :BotIdCount, :BotIdMonitorCount, :BotIdInterceptCount, :RuleSetSelection, :TokenList, :BotIdRedirectCount, :BotIdCaptchaCount, :BotIdProtectLevel, :BotIdGlobalRedirect, :BotIdJsChallengeCount

        def initialize(sceneid=nil, type=nil, scenename=nil, updatetime=nil, businesstype=nil, clienttype=nil, priority=nil, matchcondition=nil, scenestatus=nil, jsinjectstatus=nil, aistatus=nil, tistatus=nil, statisticstatus=nil, actionrulecount=nil, ucbcount=nil, matchtype=nil, actionmatchtype=nil, uastatus=nil, jsinjectruleid=nil, jsinjectaction=nil, jsinjectredirect=nil, actionrulelist=nil, botidpattern=nil, botidcount=nil, botidmonitorcount=nil, botidinterceptcount=nil, rulesetselection=nil, tokenlist=nil, botidredirectcount=nil, botidcaptchacount=nil, botidprotectlevel=nil, botidglobalredirect=nil, botidjschallengecount=nil)
          @SceneId = sceneid
          @Type = type
          @SceneName = scenename
          @UpdateTime = updatetime
          @BusinessType = businesstype
          @ClientType = clienttype
          @Priority = priority
          @MatchCondition = matchcondition
          @SceneStatus = scenestatus
          @JsInjectStatus = jsinjectstatus
          @AIStatus = aistatus
          @TIStatus = tistatus
          @StatisticStatus = statisticstatus
          @ActionRuleCount = actionrulecount
          @UCBCount = ucbcount
          @MatchType = matchtype
          @ActionMatchType = actionmatchtype
          @UAStatus = uastatus
          @JsInjectRuleId = jsinjectruleid
          @JsInjectAction = jsinjectaction
          @JsInjectRedirect = jsinjectredirect
          @ActionRuleList = actionrulelist
          @BotIdPattern = botidpattern
          @BotIdCount = botidcount
          @BotIdMonitorCount = botidmonitorcount
          @BotIdInterceptCount = botidinterceptcount
          @RuleSetSelection = rulesetselection
          @TokenList = tokenlist
          @BotIdRedirectCount = botidredirectcount
          @BotIdCaptchaCount = botidcaptchacount
          @BotIdProtectLevel = botidprotectlevel
          @BotIdGlobalRedirect = botidglobalredirect
          @BotIdJsChallengeCount = botidjschallengecount
        end

        def deserialize(params)
          @SceneId = params['SceneId']
          @Type = params['Type']
          @SceneName = params['SceneName']
          @UpdateTime = params['UpdateTime']
          @BusinessType = params['BusinessType']
          @ClientType = params['ClientType']
          @Priority = params['Priority']
          unless params['MatchCondition'].nil?
            @MatchCondition = []
            params['MatchCondition'].each do |i|
              botscenematchcondition_tmp = BotSceneMatchCondition.new
              botscenematchcondition_tmp.deserialize(i)
              @MatchCondition << botscenematchcondition_tmp
            end
          end
          @SceneStatus = params['SceneStatus']
          @JsInjectStatus = params['JsInjectStatus']
          @AIStatus = params['AIStatus']
          @TIStatus = params['TIStatus']
          @StatisticStatus = params['StatisticStatus']
          @ActionRuleCount = params['ActionRuleCount']
          @UCBCount = params['UCBCount']
          @MatchType = params['MatchType']
          @ActionMatchType = params['ActionMatchType']
          @UAStatus = params['UAStatus']
          @JsInjectRuleId = params['JsInjectRuleId']
          @JsInjectAction = params['JsInjectAction']
          @JsInjectRedirect = params['JsInjectRedirect']
          unless params['ActionRuleList'].nil?
            @ActionRuleList = []
            params['ActionRuleList'].each do |i|
              botsceneactionrule_tmp = BotSceneActionRule.new
              botsceneactionrule_tmp.deserialize(i)
              @ActionRuleList << botsceneactionrule_tmp
            end
          end
          @BotIdPattern = params['BotIdPattern']
          @BotIdCount = params['BotIdCount']
          @BotIdMonitorCount = params['BotIdMonitorCount']
          @BotIdInterceptCount = params['BotIdInterceptCount']
          @RuleSetSelection = params['RuleSetSelection']
          unless params['TokenList'].nil?
            @TokenList = []
            params['TokenList'].each do |i|
              bottoken_tmp = BotToken.new
              bottoken_tmp.deserialize(i)
              @TokenList << bottoken_tmp
            end
          end
          @BotIdRedirectCount = params['BotIdRedirectCount']
          @BotIdCaptchaCount = params['BotIdCaptchaCount']
          @BotIdProtectLevel = params['BotIdProtectLevel']
          @BotIdGlobalRedirect = params['BotIdGlobalRedirect']
          @BotIdJsChallengeCount = params['BotIdJsChallengeCount']
        end
      end

      # 场景匹配条件
      class BotSceneMatchCondition < TencentCloud::Common::AbstractModel
        # @param Key: 匹配参数
        # @type Key: String
        # @param Op: 匹配符
        # @type Op: String
        # @param Value: 匹配值
        # @type Value: String
        # @param Name: 对于头部字段匹配value的时候指定的头部名
        # @type Name: String
        # @param ValueArray: 470后使用此入参存在多值
        # @type ValueArray: Array

        attr_accessor :Key, :Op, :Value, :Name, :ValueArray

        def initialize(key=nil, op=nil, value=nil, name=nil, valuearray=nil)
          @Key = key
          @Op = op
          @Value = value
          @Name = name
          @ValueArray = valuearray
        end

        def deserialize(params)
          @Key = params['Key']
          @Op = params['Op']
          @Value = params['Value']
          @Name = params['Name']
          @ValueArray = params['ValueArray']
        end
      end

      # 动作策略的一条分数段实体
      class BotScoreRuleEntry < TencentCloud::Common::AbstractModel
        # @param Upper: 分数区间上限
        # @type Upper: String
        # @param Lower: 分数区间下限
        # @type Lower: String
        # @param Action: 处置动作
        # @type Action: String
        # @param Label: 流量标签
        # @type Label: String
        # @param Redirect: 重定向
        # @type Redirect: String

        attr_accessor :Upper, :Lower, :Action, :Label, :Redirect

        def initialize(upper=nil, lower=nil, action=nil, label=nil, redirect=nil)
          @Upper = upper
          @Lower = lower
          @Action = action
          @Label = label
          @Redirect = redirect
        end

        def deserialize(params)
          @Upper = params['Upper']
          @Lower = params['Lower']
          @Action = params['Action']
          @Label = params['Label']
          @Redirect = params['Redirect']
        end
      end

      # BOT安全护航资源信息
      class BotSecurityPkg < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源id
        # @type ResourceIds: String
        # @param Status: 状态，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Region: 地域
        # @type Region: Integer
        # @param BeginTime: 开始时间
        # @type BeginTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param InquireNum: 申请数量
        # @type InquireNum: Integer
        # @param UsedNum: 使用数量
        # @type UsedNum: Integer
        # @param RenewFlag: 续费标识，0表示手动续费，1表示自动续费，2表示到期不续
        # @type RenewFlag: Integer
        # @param BillingItem: 计费项
        # @type BillingItem: String

        attr_accessor :ResourceIds, :Status, :Region, :BeginTime, :EndTime, :InquireNum, :UsedNum, :RenewFlag, :BillingItem

        def initialize(resourceids=nil, status=nil, region=nil, begintime=nil, endtime=nil, inquirenum=nil, usednum=nil, renewflag=nil, billingitem=nil)
          @ResourceIds = resourceids
          @Status = status
          @Region = region
          @BeginTime = begintime
          @EndTime = endtime
          @InquireNum = inquirenum
          @UsedNum = usednum
          @RenewFlag = renewflag
          @BillingItem = billingitem
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @Status = params['Status']
          @Region = params['Region']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @InquireNum = params['InquireNum']
          @UsedNum = params['UsedNum']
          @RenewFlag = params['RenewFlag']
          @BillingItem = params['BillingItem']
        end
      end

      # bot的趋势图对象
      class BotStatPointItem < TencentCloud::Common::AbstractModel
        # @param TimeStamp: 横坐标
        # @type TimeStamp: String
        # @param Key: value的所属对象
        # @type Key: String
        # @param Value: 纵列表
        # @type Value: Integer
        # @param Label: Key对应的页面展示内容
        # @type Label: String

        attr_accessor :TimeStamp, :Key, :Value, :Label

        def initialize(timestamp=nil, key=nil, value=nil, label=nil)
          @TimeStamp = timestamp
          @Key = key
          @Value = value
          @Label = label
        end

        def deserialize(params)
          @TimeStamp = params['TimeStamp']
          @Key = params['Key']
          @Value = params['Value']
          @Label = params['Label']
        end
      end

      # bot-token配置
      class BotToken < TencentCloud::Common::AbstractModel
        # @param Name: 会话名称
        # @type Name: String
        # @param Description: 会话描述
        # @type Description: String
        # @param Id: 会话id
        # @type Id: String
        # @param Status: 策略的开关状态
        # @type Status: Boolean
        # @param Location: 会话位置
        # @type Location: String
        # @param Key: 会话key
        # @type Key: String
        # @param Operator: 会话匹配方式，前缀匹配、后缀匹配等
        # @type Operator: String
        # @param Timestamp: 会话更新的时间戳
        # @type Timestamp: Integer
        # @param Scene: 场景列表，内容为空表示全部场景应用
        # @type Scene: Array
        # @param Priority: 优先级
        # @type Priority: Integer
        # @param TokenValidation: token有效性配置信息
        # @type TokenValidation: :class:`Tencentcloud::Waf.v20180125.models.TokenValidation`
        # @param DisableMultiJson: 1表示开启了禁用嵌套功能
        # @type DisableMultiJson: Integer

        attr_accessor :Name, :Description, :Id, :Status, :Location, :Key, :Operator, :Timestamp, :Scene, :Priority, :TokenValidation, :DisableMultiJson

        def initialize(name=nil, description=nil, id=nil, status=nil, location=nil, key=nil, operator=nil, timestamp=nil, scene=nil, priority=nil, tokenvalidation=nil, disablemultijson=nil)
          @Name = name
          @Description = description
          @Id = id
          @Status = status
          @Location = location
          @Key = key
          @Operator = operator
          @Timestamp = timestamp
          @Scene = scene
          @Priority = priority
          @TokenValidation = tokenvalidation
          @DisableMultiJson = disablemultijson
        end

        def deserialize(params)
          @Name = params['Name']
          @Description = params['Description']
          @Id = params['Id']
          @Status = params['Status']
          @Location = params['Location']
          @Key = params['Key']
          @Operator = params['Operator']
          @Timestamp = params['Timestamp']
          @Scene = params['Scene']
          @Priority = params['Priority']
          unless params['TokenValidation'].nil?
            @TokenValidation = TokenValidation.new
            @TokenValidation.deserialize(params['TokenValidation'])
          end
          @DisableMultiJson = params['DisableMultiJson']
        end
      end

      # bot的topN复杂类型
      class BotTopItem < TencentCloud::Common::AbstractModel
        # @param Key: 对应的key
        # @type Key: String
        # @param Value: 对应的值
        # @type Value: Integer
        # @param Label: key对应的展示描述语
        # @type Label: String

        attr_accessor :Key, :Value, :Label

        def initialize(key=nil, value=nil, label=nil)
          @Key = key
          @Value = value
          @Label = label
        end

        def deserialize(params)
          @Key = params['Key']
          @Value = params['Value']
          @Label = params['Label']
        end
      end

      # 数据封装
      class CCRuleData < TencentCloud::Common::AbstractModel
        # @param Res: cc规则
        # @type Res: Array
        # @param TotalCount: 规则数目
        # @type TotalCount: Integer

        attr_accessor :Res, :TotalCount

        def initialize(res=nil, totalcount=nil)
          @Res = res
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['Res'].nil?
            @Res = []
            params['Res'].each do |i|
              ccruleitem_tmp = CCRuleItem.new
              ccruleitem_tmp.deserialize(i)
              @Res << ccruleitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # cc规则
      class CCRuleItem < TencentCloud::Common::AbstractModel
        # @param ActionType: 动作，20表示观察，21表示人机识别，22表示拦截，23表示精准拦截，24表示JS校验
        # @type ActionType: Integer
        # @param Advance: 高级模式
        # @type Advance: Integer
        # @param Interval: 时间周期
        # @type Interval: Integer
        # @param Limit: 限制次数
        # @type Limit: Integer
        # @param MatchFunc: 匹配方法
        # @type MatchFunc: Integer
        # @param Name: 名称
        # @type Name: String
        # @param Priority: 优先级
        # @type Priority: Integer
        # @param Status: 状态
        # @type Status: Integer
        # @param TsVersion: 更新时间戳
        # @type TsVersion: Integer
        # @param Url: 匹配url
        # @type Url: String
        # @param ValidTime: 策略动作有效时间
        # @type ValidTime: Integer
        # @param OptionsArr: 高级参数
        # @type OptionsArr: String
        # @param Length: url长度
        # @type Length: Integer
        # @param RuleId: 规则ID
        # @type RuleId: Integer
        # @param EventId: 事件id
        # @type EventId: String
        # @param SessionApplied: 关联的Session规则
        # @type SessionApplied: Array
        # @param CreateTime: 创建时间
        # @type CreateTime: Integer

        attr_accessor :ActionType, :Advance, :Interval, :Limit, :MatchFunc, :Name, :Priority, :Status, :TsVersion, :Url, :ValidTime, :OptionsArr, :Length, :RuleId, :EventId, :SessionApplied, :CreateTime

        def initialize(actiontype=nil, advance=nil, interval=nil, limit=nil, matchfunc=nil, name=nil, priority=nil, status=nil, tsversion=nil, url=nil, validtime=nil, optionsarr=nil, length=nil, ruleid=nil, eventid=nil, sessionapplied=nil, createtime=nil)
          @ActionType = actiontype
          @Advance = advance
          @Interval = interval
          @Limit = limit
          @MatchFunc = matchfunc
          @Name = name
          @Priority = priority
          @Status = status
          @TsVersion = tsversion
          @Url = url
          @ValidTime = validtime
          @OptionsArr = optionsarr
          @Length = length
          @RuleId = ruleid
          @EventId = eventid
          @SessionApplied = sessionapplied
          @CreateTime = createtime
        end

        def deserialize(params)
          @ActionType = params['ActionType']
          @Advance = params['Advance']
          @Interval = params['Interval']
          @Limit = params['Limit']
          @MatchFunc = params['MatchFunc']
          @Name = params['Name']
          @Priority = params['Priority']
          @Status = params['Status']
          @TsVersion = params['TsVersion']
          @Url = params['Url']
          @ValidTime = params['ValidTime']
          @OptionsArr = params['OptionsArr']
          @Length = params['Length']
          @RuleId = params['RuleId']
          @EventId = params['EventId']
          @SessionApplied = params['SessionApplied']
          @CreateTime = params['CreateTime']
        end
      end

      # CC规则详情
      class CCRuleItems < TencentCloud::Common::AbstractModel
        # @param Name: 名字
        # @type Name: String
        # @param Status: 状态
        # @type Status: Integer
        # @param Advance: 模式
        # @type Advance: Integer
        # @param Limit: 限制
        # @type Limit: Integer
        # @param Interval: 范围
        # @type Interval: Integer
        # @param Url: 网址
        # @type Url: String
        # @param MatchFunc: 匹配类型
        # @type MatchFunc: Integer
        # @param ActionType: 动作，20表示观察，21表示人机识别，22表示拦截，23表示精准拦截，24表示JS校验
        # @type ActionType: Integer
        # @param Priority: 优先级
        # @type Priority: Integer
        # @param ValidTime: 有效时间
        # @type ValidTime: Integer
        # @param TsVersion: 版本
        # @type TsVersion: Integer
        # @param Options: key为匹配字段；args为base64编码后的参数，等于号前为匹配参数，等于号后为匹配内容；match为逻辑符号；encodeflag为参数内容是否编码
        # @type Options: String
        # @param RuleId: 规则ID
        # @type RuleId: Integer
        # @param EventId: 事件id
        # @type EventId: String
        # @param SessionApplied: 关联的Session规则
        # @type SessionApplied: Array
        # @param CreateTime: 创建时间
        # @type CreateTime: Integer
        # @param LimitMethod: 限频方式
        # @type LimitMethod: String
        # @param CelRule: cel表达式
        # @type CelRule: String
        # @param LogicalOp: 逻辑操作符
        # @type LogicalOp: String
        # @param PageId: 页面ID
        # @type PageId: String
        # @param ActionRatio: 动作灰度比例，默认值100
        # @type ActionRatio: Integer
        # @param Domains: 批量cc规则配置的批量域名
        # @type Domains: Array
        # @param GroupIds: 批量cc规则使用的批量防护组
        # @type GroupIds: Array
        # @param JobType: 定时任务类型
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param CronType: 定时任务类型：month or week
        # @type CronType: String
        # @param ExpireTime: 过期时间
        # @type ExpireTime: Integer
        # @param ValidStatus: 是否生效
        # @type ValidStatus: Integer
        # @param Source: 来源：批量还是单个规则
        # @type Source: String

        attr_accessor :Name, :Status, :Advance, :Limit, :Interval, :Url, :MatchFunc, :ActionType, :Priority, :ValidTime, :TsVersion, :Options, :RuleId, :EventId, :SessionApplied, :CreateTime, :LimitMethod, :CelRule, :LogicalOp, :PageId, :ActionRatio, :Domains, :GroupIds, :JobType, :JobDateTime, :CronType, :ExpireTime, :ValidStatus, :Source

        def initialize(name=nil, status=nil, advance=nil, limit=nil, interval=nil, url=nil, matchfunc=nil, actiontype=nil, priority=nil, validtime=nil, tsversion=nil, options=nil, ruleid=nil, eventid=nil, sessionapplied=nil, createtime=nil, limitmethod=nil, celrule=nil, logicalop=nil, pageid=nil, actionratio=nil, domains=nil, groupids=nil, jobtype=nil, jobdatetime=nil, crontype=nil, expiretime=nil, validstatus=nil, source=nil)
          @Name = name
          @Status = status
          @Advance = advance
          @Limit = limit
          @Interval = interval
          @Url = url
          @MatchFunc = matchfunc
          @ActionType = actiontype
          @Priority = priority
          @ValidTime = validtime
          @TsVersion = tsversion
          @Options = options
          @RuleId = ruleid
          @EventId = eventid
          @SessionApplied = sessionapplied
          @CreateTime = createtime
          @LimitMethod = limitmethod
          @CelRule = celrule
          @LogicalOp = logicalop
          @PageId = pageid
          @ActionRatio = actionratio
          @Domains = domains
          @GroupIds = groupids
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @CronType = crontype
          @ExpireTime = expiretime
          @ValidStatus = validstatus
          @Source = source
        end

        def deserialize(params)
          @Name = params['Name']
          @Status = params['Status']
          @Advance = params['Advance']
          @Limit = params['Limit']
          @Interval = params['Interval']
          @Url = params['Url']
          @MatchFunc = params['MatchFunc']
          @ActionType = params['ActionType']
          @Priority = params['Priority']
          @ValidTime = params['ValidTime']
          @TsVersion = params['TsVersion']
          @Options = params['Options']
          @RuleId = params['RuleId']
          @EventId = params['EventId']
          @SessionApplied = params['SessionApplied']
          @CreateTime = params['CreateTime']
          @LimitMethod = params['LimitMethod']
          @CelRule = params['CelRule']
          @LogicalOp = params['LogicalOp']
          @PageId = params['PageId']
          @ActionRatio = params['ActionRatio']
          @Domains = params['Domains']
          @GroupIds = params['GroupIds']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @CronType = params['CronType']
          @ExpireTime = params['ExpireTime']
          @ValidStatus = params['ValidStatus']
          @Source = params['Source']
        end
      end

      # CC规则总览
      class CCRuleLists < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param Res: 规则
        # @type Res: Array
        # @param Limit: 规则限制总数
        # @type Limit: Integer
        # @param Available: 规则剩余多少可用
        # @type Available: Integer

        attr_accessor :TotalCount, :Res, :Limit, :Available

        def initialize(totalcount=nil, res=nil, limit=nil, available=nil)
          @TotalCount = totalcount
          @Res = res
          @Limit = limit
          @Available = available
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Res'].nil?
            @Res = []
            params['Res'].each do |i|
              ccruleitems_tmp = CCRuleItems.new
              ccruleitems_tmp.deserialize(i)
              @Res << ccruleitems_tmp
            end
          end
          @Limit = params['Limit']
          @Available = params['Available']
        end
      end

      # 防篡改url元素
      class CacheUrlItems < TencentCloud::Common::AbstractModel
        # @param Id: 标识
        # @type Id: Integer
        # @param Name: 名字
        # @type Name: String
        # @param Domain: 域名
        # @type Domain: String
        # @param Uri: 网址
        # @type Uri: String
        # @param Protocol: 协议
        # @type Protocol: String
        # @param Status: 状态
        # @type Status: Integer
        # @param ModifyTime: 修改时间
        # @type ModifyTime: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String

        attr_accessor :Id, :Name, :Domain, :Uri, :Protocol, :Status, :ModifyTime, :CreateTime

        def initialize(id=nil, name=nil, domain=nil, uri=nil, protocol=nil, status=nil, modifytime=nil, createtime=nil)
          @Id = id
          @Name = name
          @Domain = domain
          @Uri = uri
          @Protocol = protocol
          @Status = status
          @ModifyTime = modifytime
          @CreateTime = createtime
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Domain = params['Domain']
          @Uri = params['Uri']
          @Protocol = params['Protocol']
          @Status = params['Status']
          @ModifyTime = params['ModifyTime']
          @CreateTime = params['CreateTime']
        end
      end

      # 按分类分组的规则列表
      class CategoryGroup < TencentCloud::Common::AbstractModel
        # @param Category: <p>分类</p>
        # @type Category: String
        # @param Count: <p>总数</p>
        # @type Count: Integer
        # @param Rules: <p>规则列表</p>
        # @type Rules: Array

        attr_accessor :Category, :Count, :Rules

        def initialize(category=nil, count=nil, rules=nil)
          @Category = category
          @Count = count
          @Rules = rules
        end

        def deserialize(params)
          @Category = params['Category']
          @Count = params['Count']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              ruledetail_tmp = RuleDetail.new
              ruledetail_tmp.deserialize(i)
              @Rules << ruledetail_tmp
            end
          end
        end
      end

      # CDC场景下负载均衡WAF的集群信息
      class CdcCluster < TencentCloud::Common::AbstractModel
        # @param Id: cdc的集群id
        # @type Id: String
        # @param Name: cdc的集群名称
        # @type Name: String

        attr_accessor :Id, :Name

        def initialize(id=nil, name=nil)
          @Id = id
          @Name = name
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
        end
      end

      # CDC场景下负载均衡WAF的地域信息
      class CdcRegion < TencentCloud::Common::AbstractModel
        # @param Region: 地域
        # @type Region: String
        # @param Clusters: 该地域对应的集群信息
        # @type Clusters: Array

        attr_accessor :Region, :Clusters

        def initialize(region=nil, clusters=nil)
          @Region = region
          @Clusters = clusters
        end

        def deserialize(params)
          @Region = params['Region']
          unless params['Clusters'].nil?
            @Clusters = []
            params['Clusters'].each do |i|
              cdccluster_tmp = CdcCluster.new
              cdccluster_tmp.deserialize(i)
              @Clusters << cdccluster_tmp
            end
          end
        end
      end

      # ClawRiskItem
      class ClawRiskItem < TencentCloud::Common::AbstractModel
        # @param RiskType: 风险类别
        # @type RiskType: String
        # @param RuleId: 规则id
        # @type RuleId: String
        # @param RuleName: 规则名称
        # @type RuleName: String
        # @param Score: 分数
        # @type Score: Float

        attr_accessor :RiskType, :RuleId, :RuleName, :Score

        def initialize(risktype=nil, ruleid=nil, rulename=nil, score=nil)
          @RiskType = risktype
          @RuleId = ruleid
          @RuleName = rulename
          @Score = score
        end

        def deserialize(params)
          @RiskType = params['RiskType']
          @RuleId = params['RuleId']
          @RuleName = params['RuleName']
          @Score = params['Score']
        end
      end

      # 负载均衡型WAF域名详情
      class ClbDomainsInfo < TencentCloud::Common::AbstractModel
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param DomainId: <p>域名唯一ID</p>
        # @type DomainId: String
        # @param InstanceId: <p>域名所属实例ID</p>
        # @type InstanceId: String
        # @param InstanceName: <p>域名所属实例名</p>
        # @type InstanceName: String
        # @param Edition: <p>域名所属实例类型</p>
        # @type Edition: String
        # @param IsCdn: <p>waf前是否部署有七层代理服务。 0：没有部署代理服务 1：有部署代理服务，waf将使用XFF获取客户端IP 2：有部署代理服务，waf将使用remote_addr获取客户端IP 3：有部署代理服务，waf将使用ip_headers中的自定义header获取客户端IP</p>
        # @type IsCdn: Integer
        # @param LoadBalancerSet: <p>负载均衡类型为clb时，对应的负载均衡器信息</p>
        # @type LoadBalancerSet: Array
        # @param FlowMode: <p>负载均衡型WAF的流量模式，1：清洗模式，0：镜像模式</p>
        # @type FlowMode: Integer
        # @param State: <p>域名绑定负载均衡器状态</p>
        # @type State: Integer
        # @param AlbType: <p>负载均衡类型，clb或者apisix</p>
        # @type AlbType: String
        # @param IpHeaders: <p>IsCdn=3时，表示自定义header</p>
        # @type IpHeaders: Array
        # @param CdcClusters: <p>cdc-clb-waf类型WAF的CDC集群信息</p>
        # @type CdcClusters: String
        # @param CloudType: <p>云类型:public:公有云；private:私有云;hybrid:混合云</p>
        # @type CloudType: String
        # @param Note: <p>域名备注信息</p>
        # @type Note: String
        # @param Labels: <p>域名标签</p>
        # @type Labels: Array
        # @param AccessStatus: <p>clbwaf接入状态，0代表“尚无流量接入”，1代表“流量接入”，2代表“CLB监听器已注销”，3代表“配置生效中”，4代表“配置下发失败中”</p>
        # @type AccessStatus: Integer
        # @param TagInfos: <p>标签信息</p>
        # @type TagInfos: Array

        attr_accessor :Domain, :DomainId, :InstanceId, :InstanceName, :Edition, :IsCdn, :LoadBalancerSet, :FlowMode, :State, :AlbType, :IpHeaders, :CdcClusters, :CloudType, :Note, :Labels, :AccessStatus, :TagInfos

        def initialize(domain=nil, domainid=nil, instanceid=nil, instancename=nil, edition=nil, iscdn=nil, loadbalancerset=nil, flowmode=nil, state=nil, albtype=nil, ipheaders=nil, cdcclusters=nil, cloudtype=nil, note=nil, labels=nil, accessstatus=nil, taginfos=nil)
          @Domain = domain
          @DomainId = domainid
          @InstanceId = instanceid
          @InstanceName = instancename
          @Edition = edition
          @IsCdn = iscdn
          @LoadBalancerSet = loadbalancerset
          @FlowMode = flowmode
          @State = state
          @AlbType = albtype
          @IpHeaders = ipheaders
          @CdcClusters = cdcclusters
          @CloudType = cloudtype
          @Note = note
          @Labels = labels
          @AccessStatus = accessstatus
          @TagInfos = taginfos
        end

        def deserialize(params)
          @Domain = params['Domain']
          @DomainId = params['DomainId']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Edition = params['Edition']
          @IsCdn = params['IsCdn']
          unless params['LoadBalancerSet'].nil?
            @LoadBalancerSet = []
            params['LoadBalancerSet'].each do |i|
              loadbalancerpackagenew_tmp = LoadBalancerPackageNew.new
              loadbalancerpackagenew_tmp.deserialize(i)
              @LoadBalancerSet << loadbalancerpackagenew_tmp
            end
          end
          @FlowMode = params['FlowMode']
          @State = params['State']
          @AlbType = params['AlbType']
          @IpHeaders = params['IpHeaders']
          @CdcClusters = params['CdcClusters']
          @CloudType = params['CloudType']
          @Note = params['Note']
          @Labels = params['Labels']
          @AccessStatus = params['AccessStatus']
          unless params['TagInfos'].nil?
            @TagInfos = []
            params['TagInfos'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagInfos << taginfo_tmp
            end
          end
        end
      end

      # Clb类型防护对象
      class ClbObject < TencentCloud::Common::AbstractModel
        # @param ObjectId: <p>对象ID</p>
        # @type ObjectId: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名称</p>
        # @type InstanceName: String
        # @param PreciseDomains: <p>精准域名列表</p>
        # @type PreciseDomains: Array
        # @param Status: <p>WAF功能开关状态，0关闭1开启</p>
        # @type Status: Integer
        # @param ClsStatus: <p>WAF日志开关状态，0关闭1开启</p>
        # @type ClsStatus: Integer
        # @param VirtualDomain: <p>CLB对象对应的虚拟域名</p>
        # @type VirtualDomain: String
        # @param ObjectName: <p>对象名称</p>
        # @type ObjectName: String
        # @param PublicIp: <p>公网地址</p>
        # @type PublicIp: Array
        # @param PrivateIp: <p>内网地址</p>
        # @type PrivateIp: Array
        # @param VpcName: <p>VPC名称</p>
        # @type VpcName: String
        # @param Vpc: <p>VPC ID</p>
        # @type Vpc: String
        # @param InstanceLevel: <p>waf实例等级，如果未绑定实例为0</p>
        # @type InstanceLevel: Integer
        # @param PostCLSStatus: <p>clb投递开关</p>
        # @type PostCLSStatus: Integer
        # @param PostCKafkaStatus: <p>kafka投递开关</p>
        # @type PostCKafkaStatus: Integer
        # @param Type: <p>对象类型：CLB:负载均衡器，TSE:云原生网关</p>
        # @type Type: String
        # @param Region: <p>对象地域<br>对象地域，地域缩写，例如 gz。与 ApRegion 表达同一含义、格式不同</p>
        # @type Region: String
        # @param ApRegion: 对象所在地域，腾讯云标准地域格式
        # 参数格式：形如 ap-guangzhou
        # 与 Region 表达同一含义、格式不同。对象恒为单地域，数组长度恒为 0 或 1
        # 出参在可识别时填充，无法识别时为空
        # 枚举值：
        # ap-guangzhou：广州
        # ap-shanghai：上海
        # ap-beijing：北京
        # ap-chengdu：成都
        # ap-chongqing：重庆
        # ap-hongkong：中国香港
        # ap-nanjing：南京
        # ap-tianjin：天津
        # ap-shenzhen：深圳
        # ap-qingyuan：清远
        # ap-guangzhou-open：广州Open
        # ap-shenzhen-fsi：深圳金融
        # ap-beijing-fsi：北京金融
        # ap-shanghai-fsi：上海金融
        # ap-hangzhou-ec：杭州
        # ap-fuzhou-ec：福州
        # ap-jinan-ec：济南
        # ap-wuhan-ec：武汉
        # ap-changsha-ec：长沙
        # ap-hefei-ec：合肥
        # ap-shenyang-ec：沈阳
        # ap-xian-ec：西安
        # ap-xibei-ec：西北
        # ap-shijiazhuang-ec：石家庄
        # ap-zhengzhou-ec：郑州
        # ap-qingyuan-xinan：清远信安
        # ap-shanghai-adc：上海ADC
        # ap-shanghai-wxp-ops：上海无线城市运营
        # ap-singapore：新加坡
        # ap-seoul：首尔
        # ap-tokyo：东京
        # ap-osaka：大阪
        # ap-mumbai：孟买
        # ap-bangkok：曼谷
        # ap-jakarta：雅加达
        # ap-taipei：台北
        # ap-johorbahru：柔佛巴鲁
        # eu-frankfurt：法兰克福
        # eu-moscow：莫斯科
        # na-ashburn：弗吉尼亚
        # na-siliconvalley：硅谷
        # na-toronto：多伦多
        # sa-saopaulo：圣保罗
        # me-saudi-arabia：沙特阿拉伯
        # @type ApRegion: Array
        # @param Proxy: <p>代理状态: 0:不开启,1:以XFF的第一个IP地址作为客户端IP,2:以remote_addr作为客户端IP,3:从指定的头部字段获取客户端IP，字段通过IpHeaders字段给出</p>
        # @type Proxy: Integer
        # @param IpHeaders: <p>指定获取客户端IP的头部字段列表。IsCdn为3时有效</p>
        # @type IpHeaders: Array
        # @param BotStatus: <p>bot防护开关</p>
        # @type BotStatus: Integer
        # @param ApiStatus: <p>api防护开关</p>
        # @type ApiStatus: Integer
        # @param LLMStatus: <p>LLMWAF开关</p>
        # @type LLMStatus: Integer
        # @param ObjectFlowMode: <p>对象接入模式，0表示镜像模式，1表示清洗模式，2表示体检模式，默认为清洗模式</p>
        # @type ObjectFlowMode: Integer
        # @param NumericalVpcId: <p>数值形式的私有网络 ID</p>
        # @type NumericalVpcId: Integer
        # @param ModifyTime: <p>修改时间</p>
        # @type ModifyTime: String
        # @param AddTime: <p>创建时间</p>
        # @type AddTime: String
        # @param MemberAppId: <p>跨账号时，表示成员账号的appid</p>
        # @type MemberAppId: Integer
        # @param MemberUin: <p>跨账号时，表示成员账号的uin</p>
        # @type MemberUin: String
        # @param MemberNickName: <p>跨账号时，表示成员账号的昵称</p>
        # @type MemberNickName: String
        # @param TagInfos: <p>标签信息</p>
        # @type TagInfos: Array
        # @param PreciseDomainDetails: <p>精准域名信息</p>
        # @type PreciseDomainDetails: Array
        # @param WafAccessStatus: <p>waf接入状态</p>
        # @type WafAccessStatus: Integer
        # @param Note: <p>备注</p>
        # @type Note: String

        attr_accessor :ObjectId, :InstanceId, :InstanceName, :PreciseDomains, :Status, :ClsStatus, :VirtualDomain, :ObjectName, :PublicIp, :PrivateIp, :VpcName, :Vpc, :InstanceLevel, :PostCLSStatus, :PostCKafkaStatus, :Type, :Region, :ApRegion, :Proxy, :IpHeaders, :BotStatus, :ApiStatus, :LLMStatus, :ObjectFlowMode, :NumericalVpcId, :ModifyTime, :AddTime, :MemberAppId, :MemberUin, :MemberNickName, :TagInfos, :PreciseDomainDetails, :WafAccessStatus, :Note

        def initialize(objectid=nil, instanceid=nil, instancename=nil, precisedomains=nil, status=nil, clsstatus=nil, virtualdomain=nil, objectname=nil, publicip=nil, privateip=nil, vpcname=nil, vpc=nil, instancelevel=nil, postclsstatus=nil, postckafkastatus=nil, type=nil, region=nil, apregion=nil, proxy=nil, ipheaders=nil, botstatus=nil, apistatus=nil, llmstatus=nil, objectflowmode=nil, numericalvpcid=nil, modifytime=nil, addtime=nil, memberappid=nil, memberuin=nil, membernickname=nil, taginfos=nil, precisedomaindetails=nil, wafaccessstatus=nil, note=nil)
          @ObjectId = objectid
          @InstanceId = instanceid
          @InstanceName = instancename
          @PreciseDomains = precisedomains
          @Status = status
          @ClsStatus = clsstatus
          @VirtualDomain = virtualdomain
          @ObjectName = objectname
          @PublicIp = publicip
          @PrivateIp = privateip
          @VpcName = vpcname
          @Vpc = vpc
          @InstanceLevel = instancelevel
          @PostCLSStatus = postclsstatus
          @PostCKafkaStatus = postckafkastatus
          @Type = type
          @Region = region
          @ApRegion = apregion
          @Proxy = proxy
          @IpHeaders = ipheaders
          @BotStatus = botstatus
          @ApiStatus = apistatus
          @LLMStatus = llmstatus
          @ObjectFlowMode = objectflowmode
          @NumericalVpcId = numericalvpcid
          @ModifyTime = modifytime
          @AddTime = addtime
          @MemberAppId = memberappid
          @MemberUin = memberuin
          @MemberNickName = membernickname
          @TagInfos = taginfos
          @PreciseDomainDetails = precisedomaindetails
          @WafAccessStatus = wafaccessstatus
          @Note = note
        end

        def deserialize(params)
          @ObjectId = params['ObjectId']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @PreciseDomains = params['PreciseDomains']
          @Status = params['Status']
          @ClsStatus = params['ClsStatus']
          @VirtualDomain = params['VirtualDomain']
          @ObjectName = params['ObjectName']
          @PublicIp = params['PublicIp']
          @PrivateIp = params['PrivateIp']
          @VpcName = params['VpcName']
          @Vpc = params['Vpc']
          @InstanceLevel = params['InstanceLevel']
          @PostCLSStatus = params['PostCLSStatus']
          @PostCKafkaStatus = params['PostCKafkaStatus']
          @Type = params['Type']
          @Region = params['Region']
          @ApRegion = params['ApRegion']
          @Proxy = params['Proxy']
          @IpHeaders = params['IpHeaders']
          @BotStatus = params['BotStatus']
          @ApiStatus = params['ApiStatus']
          @LLMStatus = params['LLMStatus']
          @ObjectFlowMode = params['ObjectFlowMode']
          @NumericalVpcId = params['NumericalVpcId']
          @ModifyTime = params['ModifyTime']
          @AddTime = params['AddTime']
          @MemberAppId = params['MemberAppId']
          @MemberUin = params['MemberUin']
          @MemberNickName = params['MemberNickName']
          unless params['TagInfos'].nil?
            @TagInfos = []
            params['TagInfos'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagInfos << taginfo_tmp
            end
          end
          unless params['PreciseDomainDetails'].nil?
            @PreciseDomainDetails = []
            params['PreciseDomainDetails'].each do |i|
              domaininfo_tmp = DomainInfo.new
              domaininfo_tmp.deserialize(i)
              @PreciseDomainDetails << domaininfo_tmp
            end
          end
          @WafAccessStatus = params['WafAccessStatus']
          @Note = params['Note']
        end
      end

      # Clb-waf地域信息
      class ClbWafRegionItem < TencentCloud::Common::AbstractModel
        # @param Id: 地域ID
        # @type Id: String
        # @param Text: 地域中文说明
        # @type Text: String
        # @param Value: 地域英文全拼
        # @type Value: String
        # @param Code: 地域编码
        # @type Code: String

        attr_accessor :Id, :Text, :Value, :Code

        def initialize(id=nil, text=nil, value=nil, code=nil)
          @Id = id
          @Text = text
          @Value = value
          @Code = code
        end

        def deserialize(params)
          @Id = params['Id']
          @Text = params['Text']
          @Value = params['Value']
          @Code = params['Code']
        end
      end

      # 日志分析的列属性
      class Column < TencentCloud::Common::AbstractModel
        # @param Name: 列的名字
        # @type Name: String
        # @param Type: 列的属性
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

      # 通用返回
      class CommonRspData < TencentCloud::Common::AbstractModel
        # @param Code: 操作结果
        # @type Code: Integer
        # @param Msg: 输出信息
        # @type Msg: String

        attr_accessor :Code, :Msg

        def initialize(code=nil, msg=nil)
          @Code = code
          @Msg = msg
        end

        def deserialize(params)
          @Code = params['Code']
          @Msg = params['Msg']
        end
      end

      # 免鉴权条件信息
      class ConditionInfo < TencentCloud::Common::AbstractModel
        # @param Attributes: 条件属性，目前只支持VpcID
        # @type Attributes: String
        # @param Rule: 条件规则，1:等于，2:不等于
        # @type Rule: Integer
        # @param ConditionValue: 对应条件属性的值
        # @type ConditionValue: String

        attr_accessor :Attributes, :Rule, :ConditionValue

        def initialize(attributes=nil, rule=nil, conditionvalue=nil)
          @Attributes = attributes
          @Rule = rule
          @ConditionValue = conditionvalue
        end

        def deserialize(params)
          @Attributes = params['Attributes']
          @Rule = params['Rule']
          @ConditionValue = params['ConditionValue']
        end
      end

      # CreateAccessExport请求参数结构体
      class CreateAccessExportRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 客户要查询的日志主题ID，每个客户都有对应的一个主题
        # @type TopicId: String
        # @param From: 要查询的日志的起始时间，Unix时间戳，单位ms
        # @type From: Integer
        # @param To: 要查询的日志的结束时间，Unix时间戳，单位ms
        # @type To: Integer
        # @param Query: 日志导出检索语句
        # @type Query: String
        # @param Count: 日志导出数量，最大值100w
        # @type Count: Integer
        # @param Format: 日志导出数据格式。json，csv，默认为json
        # @type Format: String
        # @param Order: 日志导出时间排序。desc，asc，默认为desc
        # @type Order: String

        attr_accessor :TopicId, :From, :To, :Query, :Count, :Format, :Order

        def initialize(topicid=nil, from=nil, to=nil, query=nil, count=nil, format=nil, order=nil)
          @TopicId = topicid
          @From = from
          @To = to
          @Query = query
          @Count = count
          @Format = format
          @Order = order
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @From = params['From']
          @To = params['To']
          @Query = params['Query']
          @Count = params['Count']
          @Format = params['Format']
          @Order = params['Order']
        end
      end

      # CreateAccessExport返回参数结构体
      class CreateAccessExportResponse < TencentCloud::Common::AbstractModel
        # @param ExportId: 日志导出ID。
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

      # CreateAndUpdateBatchCCRule请求参数结构体
      class CreateAndUpdateBatchCCRuleRequest < TencentCloud::Common::AbstractModel
        # @param Name: 名称
        # @type Name: String
        # @param RuleId: 规则ID，新增时填0
        # @type RuleId: Integer
        # @param Status: 状态
        # @type Status: Integer
        # @param Advance: 高级模式（是否使用Session检测），0表示不启用，1表示启用
        # @type Advance: String
        # @param Limit: CC检测阈值
        # @type Limit: String
        # @param Interval: CC检测周期
        # @type Interval: String
        # @param ActionType: 动作，20表示观察，21表示人机识别，22表示拦截，23表示精准拦截，26表示精准人机识别，27表示JS校验
        # @type ActionType: String
        # @param Priority: 优先级
        # @type Priority: Integer
        # @param ValidTime: 动作有效时间
        # @type ValidTime: Integer
        # @param Url: 检测Url
        # @type Url: String
        # @param Length: url长度
        # @type Length: Integer
        # @param MatchFunc: 匹配方法，0表示等于，1表示前缀匹配，2表示包含，3表示不等于，6表示后缀匹配，7表示不包含
        # @type MatchFunc: Integer
        # @param OptionsArr: CC的匹配条件JSON序列化的字符串，示例：[{"key":"Method","args":["=R0VU"],"match":"0","encodeflag":true}] Key可选值为 Method、Post、Referer、Cookie、User-Agent、CustomHeader、CaptchaRisk、CaptchaDeviceRisk、CaptchaScore match可选值为，当Key为Method的时候可选值为0（等于）、3（不等于）。 Key为Post的时候可选值为0（等于）、3（不等于），Key为Cookie的时候可选值为0（等于）、2（包含），3（不等于）、7（不包含）、 当Key为Referer的时候可选值为0（等于）、3（不等于）、1（前缀匹配）、6（后缀匹配）、2（包含）、7（不包含）、12（存在）、5（不存在）、4（内容为空）， 当Key为Cookie的时候可选值为0（等于）、3（不等于）、2（包含）、7（不包含）、12（存在）、5（不存在）、4（内容为空）， 当Key为User-Agent的时候可选值为0（等于）、3（不等于）、1（前缀匹配）、6（后缀匹配）、2（包含）、7（不包含）、12（存在）、5（不存在）、4（内容为空）， 当Key为CustomHeader的时候可选值为0（等于）、3（不等于）、2（包含）、7（不包含）、12（存在）、5（不存在）、4（内容为空）。 Key为IPLocation时，可选值为13（属于）、14（不属于）。 Key为CaptchaRisk时，可选值为0（等于）、3（不等于）、13（属于）、14（不属于）、12（存在）、5（不存在）。 Key为CaptchaDeviceRisk时，可选值为0（等于）、3（不等于）、13（属于）、14（不属于）、12（存在）、5（不存在）。 Key为CaptchaScore时，可选值为15（数值等于）、16（数值不等于）、17（数值大于）、18（数值小于）、19（数值大于等于）、20（数值小于等于）、12（存在）、5（不存在）。args用来表示匹配内容，需要设置encodeflag为true，当Key为Post、Cookie、CustomHeader时，用等号=来分别串接Key和Value，并分别用Base64编码，类似YWJj=YWJj。当Key为Referer、User-Agent时，用等号=来串接Value，类似=YWJj。
        # @type OptionsArr: String
        # @param Edition: waf版本，sparta-waf或者clb-waf
        # @type Edition: String
        # @param Type: 操作类型
        # @type Type: Integer
        # @param EventId: 添加规则的来源事件id
        # @type EventId: String
        # @param SessionApplied: 规则需要启用的SessionID
        # @type SessionApplied: Array
        # @param LimitMethod: 限频方式
        # @type LimitMethod: String
        # @param LogicalOp: 配置方式的逻辑操作符，and或者or
        # @type LogicalOp: String
        # @param CelRule: cel表达式
        # @type CelRule: String
        # @param ActionRatio: 动作灰度比例，默认值100
        # @type ActionRatio: Integer
        # @param PageId: 页面ID
        # @type PageId: String
        # @param Domains: 批量规则配置的域名
        # @type Domains: Array
        # @param GroupIds: 批量规则配置的防护组
        # @type GroupIds: Array
        # @param JobType: 定时生效类型
        # @type JobType: String
        # @param JobDateTime: 定时生效配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param CronType: 定时生效类型：month or week
        # @type CronType: String
        # @param ExpireTime: 过期时间
        # @type ExpireTime: Integer

        attr_accessor :Name, :RuleId, :Status, :Advance, :Limit, :Interval, :ActionType, :Priority, :ValidTime, :Url, :Length, :MatchFunc, :OptionsArr, :Edition, :Type, :EventId, :SessionApplied, :LimitMethod, :LogicalOp, :CelRule, :ActionRatio, :PageId, :Domains, :GroupIds, :JobType, :JobDateTime, :CronType, :ExpireTime

        def initialize(name=nil, ruleid=nil, status=nil, advance=nil, limit=nil, interval=nil, actiontype=nil, priority=nil, validtime=nil, url=nil, length=nil, matchfunc=nil, optionsarr=nil, edition=nil, type=nil, eventid=nil, sessionapplied=nil, limitmethod=nil, logicalop=nil, celrule=nil, actionratio=nil, pageid=nil, domains=nil, groupids=nil, jobtype=nil, jobdatetime=nil, crontype=nil, expiretime=nil)
          @Name = name
          @RuleId = ruleid
          @Status = status
          @Advance = advance
          @Limit = limit
          @Interval = interval
          @ActionType = actiontype
          @Priority = priority
          @ValidTime = validtime
          @Url = url
          @Length = length
          @MatchFunc = matchfunc
          @OptionsArr = optionsarr
          @Edition = edition
          @Type = type
          @EventId = eventid
          @SessionApplied = sessionapplied
          @LimitMethod = limitmethod
          @LogicalOp = logicalop
          @CelRule = celrule
          @ActionRatio = actionratio
          @PageId = pageid
          @Domains = domains
          @GroupIds = groupids
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @CronType = crontype
          @ExpireTime = expiretime
        end

        def deserialize(params)
          @Name = params['Name']
          @RuleId = params['RuleId']
          @Status = params['Status']
          @Advance = params['Advance']
          @Limit = params['Limit']
          @Interval = params['Interval']
          @ActionType = params['ActionType']
          @Priority = params['Priority']
          @ValidTime = params['ValidTime']
          @Url = params['Url']
          @Length = params['Length']
          @MatchFunc = params['MatchFunc']
          @OptionsArr = params['OptionsArr']
          @Edition = params['Edition']
          @Type = params['Type']
          @EventId = params['EventId']
          @SessionApplied = params['SessionApplied']
          @LimitMethod = params['LimitMethod']
          @LogicalOp = params['LogicalOp']
          @CelRule = params['CelRule']
          @ActionRatio = params['ActionRatio']
          @PageId = params['PageId']
          @Domains = params['Domains']
          @GroupIds = params['GroupIds']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @CronType = params['CronType']
          @ExpireTime = params['ExpireTime']
        end
      end

      # CreateAndUpdateBatchCCRule返回参数结构体
      class CreateAndUpdateBatchCCRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleId: cc规则id
        # @type RuleId: Integer
        # @param Data: 响应数据
        # @type Data: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleId, :Data, :RequestId

        def initialize(ruleid=nil, data=nil, requestid=nil)
          @RuleId = ruleid
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @Data = params['Data']
          @RequestId = params['RequestId']
        end
      end

      # CreateAreaBanRule请求参数结构体
      class CreateAreaBanRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要修改的域名
        # @type Domain: String
        # @param Areas: 需要新增的封禁地域
        # @type Areas: Array
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param Lang: 地域信息的语言，支持cn、en，默认为中文cn
        # @type Lang: String

        attr_accessor :Domain, :Areas, :JobType, :JobDateTime, :Lang

        def initialize(domain=nil, areas=nil, jobtype=nil, jobdatetime=nil, lang=nil)
          @Domain = domain
          @Areas = areas
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @Lang = lang
        end

        def deserialize(params)
          @Domain = params['Domain']
          unless params['Areas'].nil?
            @Areas = []
            params['Areas'].each do |i|
              area_tmp = Area.new
              area_tmp.deserialize(i)
              @Areas << area_tmp
            end
          end
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @Lang = params['Lang']
        end
      end

      # CreateAreaBanRule返回参数结构体
      class CreateAreaBanRuleResponse < TencentCloud::Common::AbstractModel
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

      # CreateBatchIpAccessControl请求参数结构体
      class CreateBatchIpAccessControlRequest < TencentCloud::Common::AbstractModel
        # @param IpList: IP参数列表
        # @type IpList: Array
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param ActionType: IP黑白名单类型，40表示白名单，42表示黑名单
        # @type ActionType: Integer
        # @param GroupIds: 防护对象组ID列表，如果绑定的是防护对象组，和Domains参数二选一
        # @type GroupIds: Array
        # @param Domains: 域名列表，如果绑定的是批量域名，和GroupIds参数二选一
        # @type Domains: Array
        # @param Note: 备注
        # @type Note: String

        attr_accessor :IpList, :JobType, :JobDateTime, :ActionType, :GroupIds, :Domains, :Note

        def initialize(iplist=nil, jobtype=nil, jobdatetime=nil, actiontype=nil, groupids=nil, domains=nil, note=nil)
          @IpList = iplist
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @ActionType = actiontype
          @GroupIds = groupids
          @Domains = domains
          @Note = note
        end

        def deserialize(params)
          @IpList = params['IpList']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @ActionType = params['ActionType']
          @GroupIds = params['GroupIds']
          @Domains = params['Domains']
          @Note = params['Note']
        end
      end

      # CreateBatchIpAccessControl返回参数结构体
      class CreateBatchIpAccessControlResponse < TencentCloud::Common::AbstractModel
        # @param Failed: 添加失败的域名列表，如果非空则表示有域名添加失败，整个批量规则添加失败，否则则表示批量规则添加成功。
        # @type Failed: Array
        # @param RuleId: 添加成功的批量规则ID
        # @type RuleId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Failed, :RuleId, :RequestId

        def initialize(failed=nil, ruleid=nil, requestid=nil)
          @Failed = failed
          @RuleId = ruleid
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Failed'].nil?
            @Failed = []
            params['Failed'].each do |i|
              batchdomainresult_tmp = BatchDomainResult.new
              batchdomainresult_tmp.deserialize(i)
              @Failed << batchdomainresult_tmp
            end
          end
          @RuleId = params['RuleId']
          @RequestId = params['RequestId']
        end
      end

      # 计费下单接口出入参Goods
      class CreateDealsGoods < TencentCloud::Common::AbstractModel
        # @param GoodsNum: 商品数量
        # @type GoodsNum: Integer
        # @param GoodsDetail: 商品明细
        # @type GoodsDetail: :class:`Tencentcloud::Waf.v20180125.models.CreateDealsGoodsDetail`
        # @param GoodsCategoryId: 订单类型ID，用来唯一标识一个业务的一种场景（总共三种场景：新购、配置变更、续费）
        # 高级版: 102375(新购),102376(续费),102377(变配)
        # 企业版 : 102378(新购),102379(续费),102380(变配)
        # 旗舰版 : 102369(新购),102370(续费),102371(变配)
        # 域名包 : 102372(新购),102373(续费),102374(变配)
        # 业务扩展包 : 101040(新购),101041(续费),101042(变配)

        # 高级版-CLB: 新购 101198  续费 101199 变配 101200
        # 企业版-CLB 101204(新购),101205(续费),101206(变配)
        # 旗舰版-CLB : 101201(新购),101202(续费),101203(变配)
        # 域名包-CLB: 101207(新购),101208(续费),101209(变配)
        # 业务扩展包-CLB: 101210(新购),101211(续费),101212(变配)
        # @type GoodsCategoryId: Integer
        # @param RegionId: 购买waf实例区域ID
        # 1 表示购买大陆资源;
        # 9表示购买非中国大陆资源
        # @type RegionId: Integer

        attr_accessor :GoodsNum, :GoodsDetail, :GoodsCategoryId, :RegionId

        def initialize(goodsnum=nil, goodsdetail=nil, goodscategoryid=nil, regionid=nil)
          @GoodsNum = goodsnum
          @GoodsDetail = goodsdetail
          @GoodsCategoryId = goodscategoryid
          @RegionId = regionid
        end

        def deserialize(params)
          @GoodsNum = params['GoodsNum']
          unless params['GoodsDetail'].nil?
            @GoodsDetail = CreateDealsGoodsDetail.new
            @GoodsDetail.deserialize(params['GoodsDetail'])
          end
          @GoodsCategoryId = params['GoodsCategoryId']
          @RegionId = params['RegionId']
        end
      end

      # 产品明细
      class CreateDealsGoodsDetail < TencentCloud::Common::AbstractModel
        # @param TimeSpan: 时间间隔
        # @type TimeSpan: Integer
        # @param TimeUnit: 单位，支持购买d、m、y 即（日、月、年）
        # @type TimeUnit: String
        # @param SubProductCode: 子产品标签,。新购，续费必传，变配时放在oldConfig newConfig里面

        # Saas 高级版 ：sp_wsm_waf_premium
        # Saas企业版 ：sp_wsm_waf_enterprise
        # Saas旗舰版 ：sp_wsm_waf_ultimate
        # Saas 业务扩展包：sp_wsm_waf_qpsep
        # Saas 域名扩展包：sp_wsm_waf_domain

        # 高级版-CLB:sp_wsm_waf_premium_clb
        # 企业版-CLB : sp_wsm_waf_enterprise_clb
        # 旗舰版-CLB:sp_wsm_waf_ultimate_clb
        #  业务扩展包-CLB：sp_wsm_waf_qpsep_clb
        # 域名扩展包-CLB：sp_wsm_waf_domain_clb
        # @type SubProductCode: String
        # @param Pid: 业务产品申请的pid（对应一个定价公式），通过pid计费查询到定价模型
        # 高级版 ：1000827
        # 企业版 ：1000830
        # 旗舰版 ：1000832
        # 域名包 : 1000834
        # 业务扩展包 : 1000481
        # 高级版-CLB:1001150
        # 企业版-CLB : 1001152
        # 旗舰版-CLB:1001154
        # 域名包-CLB: 1001156
        # 业务扩展包-CLB : 1001160
        # @type Pid: Integer
        # @param InstanceName: waf实例名
        # @type InstanceName: String
        # @param AutoRenewFlag: 1:自动续费，0:不自动续费
        # @type AutoRenewFlag: Integer
        # @param RealRegion: waf购买的实际地域信息
        # @type RealRegion: Integer
        # @param LabelTypes: 计费细项标签数组
        # Saas 高级版  sv_wsm_waf_package_premium
        # Saas 企业版  sv_wsm_waf_package_enterprise
        # Saas 旗舰版  sv_wsm_waf_package_ultimate
        # Saas 非中国大陆高级版  sv_wsm_waf_package_premium_intl
        # Saas 非中国大陆企业版   sv_wsm_waf_package_enterprise_intl
        # Saas 非中国大陆旗舰版  sv_wsm_waf_package_ultimate _intl
        # Saas 业务扩展包  sv_wsm_waf_qps_ep
        # Saas 域名扩展包  sv_wsm_waf_domain

        # 高级版CLB   sv_wsm_waf_package_premium_clb
        # 企业版CLB  sv_wsm_waf_package_enterprise_clb
        # 旗舰版CLB   sv_wsm_waf_package_ultimate_clb
        # 非中国大陆高级版 CLB sv_wsm_waf_package_premium_clb_intl
        # 非中国大陆企业版CLB   sv_wsm_waf_package_premium_clb_intl
        # 非中国大陆旗舰版CLB  sv_wsm_waf_package_ultimate_clb _intl
        # 业务扩展包CLB sv_wsm_waf_qps_ep_clb
        # 域名扩展包CLB  sv_wsm_waf_domain_clb
        # @type LabelTypes: Array
        # @param LabelCounts: 计费细项标签数量，一般和SvLabelType一一对应
        # @type LabelCounts: Array
        # @param CurDeadline: 变配使用，实例到期时间
        # @type CurDeadline: String
        # @param InstanceId: 对存在的实例购买bot 或api 安全
        # @type InstanceId: String
        # @param ResourceId: 资源id
        # @type ResourceId: String

        attr_accessor :TimeSpan, :TimeUnit, :SubProductCode, :Pid, :InstanceName, :AutoRenewFlag, :RealRegion, :LabelTypes, :LabelCounts, :CurDeadline, :InstanceId, :ResourceId

        def initialize(timespan=nil, timeunit=nil, subproductcode=nil, pid=nil, instancename=nil, autorenewflag=nil, realregion=nil, labeltypes=nil, labelcounts=nil, curdeadline=nil, instanceid=nil, resourceid=nil)
          @TimeSpan = timespan
          @TimeUnit = timeunit
          @SubProductCode = subproductcode
          @Pid = pid
          @InstanceName = instancename
          @AutoRenewFlag = autorenewflag
          @RealRegion = realregion
          @LabelTypes = labeltypes
          @LabelCounts = labelcounts
          @CurDeadline = curdeadline
          @InstanceId = instanceid
          @ResourceId = resourceid
        end

        def deserialize(params)
          @TimeSpan = params['TimeSpan']
          @TimeUnit = params['TimeUnit']
          @SubProductCode = params['SubProductCode']
          @Pid = params['Pid']
          @InstanceName = params['InstanceName']
          @AutoRenewFlag = params['AutoRenewFlag']
          @RealRegion = params['RealRegion']
          @LabelTypes = params['LabelTypes']
          @LabelCounts = params['LabelCounts']
          @CurDeadline = params['CurDeadline']
          @InstanceId = params['InstanceId']
          @ResourceId = params['ResourceId']
        end
      end

      # CreateDeals请求参数结构体
      class CreateDealsRequest < TencentCloud::Common::AbstractModel
        # @param Goods: 计费下单入参
        # @type Goods: Array

        attr_accessor :Goods

        def initialize(goods=nil)
          @Goods = goods
        end

        def deserialize(params)
          unless params['Goods'].nil?
            @Goods = []
            params['Goods'].each do |i|
              createdealsgoods_tmp = CreateDealsGoods.new
              createdealsgoods_tmp.deserialize(i)
              @Goods << createdealsgoods_tmp
            end
          end
        end
      end

      # CreateDeals返回参数结构体
      class CreateDealsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 计费下单响应结构体
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.DealData`
        # @param Status: 1:成功，0:失败
        # @type Status: Integer
        # @param ReturnMessage: 返回message
        # @type ReturnMessage: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Status, :ReturnMessage, :RequestId

        def initialize(data=nil, status=nil, returnmessage=nil, requestid=nil)
          @Data = data
          @Status = status
          @ReturnMessage = returnmessage
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DealData.new
            @Data.deserialize(params['Data'])
          end
          @Status = params['Status']
          @ReturnMessage = params['ReturnMessage']
          @RequestId = params['RequestId']
        end
      end

      # CreateExport请求参数结构体
      class CreateExportRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题ID，可以通过DescribeTopics接口获取,访问日志主题ID和攻击日志主题ID方式不同，注意DescribeTopics接口使用方法
        # @type TopicId: String
        # @param Count: 日志导出数量,  最大值5000万
        # @type Count: Integer
        # @param Query: 日志导出检索语句，需要进行base64编码,不支持<a href="https://cloud.tencent.com/document/product/614/44061" target="_blank">[SQL语句]</a>
        # @type Query: String
        # @param From: 日志导出起始时间，毫秒时间戳
        # @type From: Integer
        # @param To: 日志导出结束时间，毫秒时间戳
        # @type To: Integer
        # @param Order: 日志导出时间排序。desc，asc，默认为desc
        # @type Order: String
        # @param Format: 日志导出数据格式。json，csv，默认为json
        # @type Format: String
        # @param SyntaxRule: 语法规则,  默认值为0。
        # 0：Lucene语法，1：CQL语法。
        # @type SyntaxRule: Integer
        # @param DerivedFields: 导出字段
        # @type DerivedFields: Array

        attr_accessor :TopicId, :Count, :Query, :From, :To, :Order, :Format, :SyntaxRule, :DerivedFields

        def initialize(topicid=nil, count=nil, query=nil, from=nil, to=nil, order=nil, format=nil, syntaxrule=nil, derivedfields=nil)
          @TopicId = topicid
          @Count = count
          @Query = query
          @From = from
          @To = to
          @Order = order
          @Format = format
          @SyntaxRule = syntaxrule
          @DerivedFields = derivedfields
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Count = params['Count']
          @Query = params['Query']
          @From = params['From']
          @To = params['To']
          @Order = params['Order']
          @Format = params['Format']
          @SyntaxRule = params['SyntaxRule']
          @DerivedFields = params['DerivedFields']
        end
      end

      # CreateExport返回参数结构体
      class CreateExportResponse < TencentCloud::Common::AbstractModel
        # @param ExportId: 日志导出ID。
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

      # CreateHost请求参数结构体
      class CreateHostRequest < TencentCloud::Common::AbstractModel
        # @param Host: <p>防护域名配置信息。内网负载均衡器必须携带对应的NumericalVpcId。</p>
        # @type Host: :class:`Tencentcloud::Waf.v20180125.models.HostRecord`
        # @param InstanceID: <p>实例id</p>
        # @type InstanceID: String
        # @param Tags: <p>标签信息</p>
        # @type Tags: Array

        attr_accessor :Host, :InstanceID, :Tags

        def initialize(host=nil, instanceid=nil, tags=nil)
          @Host = host
          @InstanceID = instanceid
          @Tags = tags
        end

        def deserialize(params)
          unless params['Host'].nil?
            @Host = HostRecord.new
            @Host.deserialize(params['Host'])
          end
          @InstanceID = params['InstanceID']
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

      # CreateHost返回参数结构体
      class CreateHostResponse < TencentCloud::Common::AbstractModel
        # @param DomainId: <p>新增防护域名ID</p>
        # @type DomainId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DomainId, :RequestId

        def initialize(domainid=nil, requestid=nil)
          @DomainId = domainid
          @RequestId = requestid
        end

        def deserialize(params)
          @DomainId = params['DomainId']
          @RequestId = params['RequestId']
        end
      end

      # CreateIpAccessControl请求参数结构体
      class CreateIpAccessControlRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 具体域名如：test.qcloudwaf.com
        # 全局域名为：global
        # @type Domain: String
        # @param IpList: ip参数列表
        # @type IpList: Array
        # @param ActionType: IP黑白名单类型，40表示白名单，42表示黑名单
        # @type ActionType: Integer
        # @param ValidTS: valid_ts为有效日期，值为秒级时间戳（（如1680570420代表2023-04-04 09:07:00））
        # @type ValidTS: Integer
        # @param InstanceId: 实例Id
        # @type InstanceId: String
        # @param Edition: WAF实例类型，sparta-waf表示SAAS型WAF，clb-waf表示负载均衡型WAF
        # @type Edition: String
        # @param SourceType: 可选值为：batch（批量添加）、bot（BOT流量分析中的BOT详情列表中添加时）、cc（在攻击日志列表中对攻击类型为CC的IP添加时）、custom（非批量添加时的默认值）
        # @type SourceType: String
        # @param Note: 备注
        # @type Note: String
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行，JobType为空时，永久生效
        # @type JobType: String
        # @param JobDateTime: 定时配置详情
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`

        attr_accessor :Domain, :IpList, :ActionType, :ValidTS, :InstanceId, :Edition, :SourceType, :Note, :JobType, :JobDateTime
        extend Gem::Deprecate
        deprecate :ValidTS, :none, 2026, 12
        deprecate :ValidTS=, :none, 2026, 12

        def initialize(domain=nil, iplist=nil, actiontype=nil, validts=nil, instanceid=nil, edition=nil, sourcetype=nil, note=nil, jobtype=nil, jobdatetime=nil)
          @Domain = domain
          @IpList = iplist
          @ActionType = actiontype
          @ValidTS = validts
          @InstanceId = instanceid
          @Edition = edition
          @SourceType = sourcetype
          @Note = note
          @JobType = jobtype
          @JobDateTime = jobdatetime
        end

        def deserialize(params)
          @Domain = params['Domain']
          @IpList = params['IpList']
          @ActionType = params['ActionType']
          @ValidTS = params['ValidTS']
          @InstanceId = params['InstanceId']
          @Edition = params['Edition']
          @SourceType = params['SourceType']
          @Note = params['Note']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
        end
      end

      # CreateIpAccessControl返回参数结构体
      class CreateIpAccessControlResponse < TencentCloud::Common::AbstractModel
        # @param RuleId: 新增的规则对应的ID
        # @type RuleId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleId, :RequestId

        def initialize(ruleid=nil, requestid=nil)
          @RuleId = ruleid
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @RequestId = params['RequestId']
        end
      end

      # CreateOwaspWhiteRule请求参数结构体
      class CreateOwaspWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param Name: 规则名称
        # @type Name: String
        # @param Domain: 域名
        # @type Domain: String
        # @param Strategies: 规则匹配策略列表
        # @type Strategies: Array
        # @param Ids: 加白的规则ID列表
        # @type Ids: Array
        # @param Type: 加白的类型，0:按照特定规则ID加白, 1:按照规则类型加白
        # @type Type: Integer
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param ExpireTime: 如果没有设置JobDateTime字段则用此字段，0表示永久生效，其它表示定时生效的截止时间（单位为秒）
        # @type ExpireTime: Integer
        # @param Status: 规则状态，0：关闭、1：开启，默认为开启
        # @type Status: Integer
        # @param LogicalOp: 匹配条件的逻辑关系，支持and、or，分别表示多个逻辑匹配条件是与、或的关系
        # @type LogicalOp: String

        attr_accessor :Name, :Domain, :Strategies, :Ids, :Type, :JobType, :JobDateTime, :ExpireTime, :Status, :LogicalOp

        def initialize(name=nil, domain=nil, strategies=nil, ids=nil, type=nil, jobtype=nil, jobdatetime=nil, expiretime=nil, status=nil, logicalop=nil)
          @Name = name
          @Domain = domain
          @Strategies = strategies
          @Ids = ids
          @Type = type
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @ExpireTime = expiretime
          @Status = status
          @LogicalOp = logicalop
        end

        def deserialize(params)
          @Name = params['Name']
          @Domain = params['Domain']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @Strategies << strategy_tmp
            end
          end
          @Ids = params['Ids']
          @Type = params['Type']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @ExpireTime = params['ExpireTime']
          @Status = params['Status']
          @LogicalOp = params['LogicalOp']
        end
      end

      # CreateOwaspWhiteRule返回参数结构体
      class CreateOwaspWhiteRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleId: 规则ID
        # @type RuleId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleId, :RequestId

        def initialize(ruleid=nil, requestid=nil)
          @RuleId = ruleid
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @RequestId = params['RequestId']
        end
      end

      # CreatePostCKafkaFlow请求参数结构体
      class CreatePostCKafkaFlowRequest < TencentCloud::Common::AbstractModel
        # @param CKafkaRegion: 投递的CKafka所在区域
        # @type CKafkaRegion: String
        # @param CKafkaID: 客户的CKafka 实例ID
        # @type CKafkaID: String
        # @param Brokers: 支撑环境是IP:PORT，外网环境是domain:PORT
        # @type Brokers: String
        # @param Compression: 默认为none，支持snappy、gzip和lz4压缩，推荐snappy
        # @type Compression: String
        # @param VipType: 1-外网TGW，2-支撑环境，默认为支撑环境
        # @type VipType: Integer
        # @param LogType: 1-访问日志，2-攻击日志，默认为访问日志
        # @type LogType: Integer
        # @param Topic: 主题名称，默认不传或者传空字符串，默认值为waf_post_access_log
        # @type Topic: String
        # @param KafkaVersion: kafka集群的版本号
        # @type KafkaVersion: String
        # @param SASLEnable: 是否开启SASL校验，默认不开启，0-关闭，1-开启
        # @type SASLEnable: Integer
        # @param SASLUser: SASL用户名
        # @type SASLUser: String
        # @param SASLPassword: SASL密码
        # @type SASLPassword: String
        # @param WriteConfig: 开启访问日志某些字段是否投递
        # @type WriteConfig: :class:`Tencentcloud::Waf.v20180125.models.FieldWriteConfig`

        attr_accessor :CKafkaRegion, :CKafkaID, :Brokers, :Compression, :VipType, :LogType, :Topic, :KafkaVersion, :SASLEnable, :SASLUser, :SASLPassword, :WriteConfig

        def initialize(ckafkaregion=nil, ckafkaid=nil, brokers=nil, compression=nil, viptype=nil, logtype=nil, topic=nil, kafkaversion=nil, saslenable=nil, sasluser=nil, saslpassword=nil, writeconfig=nil)
          @CKafkaRegion = ckafkaregion
          @CKafkaID = ckafkaid
          @Brokers = brokers
          @Compression = compression
          @VipType = viptype
          @LogType = logtype
          @Topic = topic
          @KafkaVersion = kafkaversion
          @SASLEnable = saslenable
          @SASLUser = sasluser
          @SASLPassword = saslpassword
          @WriteConfig = writeconfig
        end

        def deserialize(params)
          @CKafkaRegion = params['CKafkaRegion']
          @CKafkaID = params['CKafkaID']
          @Brokers = params['Brokers']
          @Compression = params['Compression']
          @VipType = params['VipType']
          @LogType = params['LogType']
          @Topic = params['Topic']
          @KafkaVersion = params['KafkaVersion']
          @SASLEnable = params['SASLEnable']
          @SASLUser = params['SASLUser']
          @SASLPassword = params['SASLPassword']
          unless params['WriteConfig'].nil?
            @WriteConfig = FieldWriteConfig.new
            @WriteConfig.deserialize(params['WriteConfig'])
          end
        end
      end

      # CreatePostCKafkaFlow返回参数结构体
      class CreatePostCKafkaFlowResponse < TencentCloud::Common::AbstractModel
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

      # CreatePostCLSFlow请求参数结构体
      class CreatePostCLSFlowRequest < TencentCloud::Common::AbstractModel
        # @param CLSRegion: 投递的CLS所在区域，默认为ap-shanghai
        # @type CLSRegion: String
        # @param LogsetName: 投递的CLS所在日志集合名称，默认为 waf_post_logset
        # @type LogsetName: String
        # @param LogType: 1-访问日志，2-攻击日志，默认为访问日志。
        # @type LogType: Integer
        # @param LogTopicName: 投递的CLS所在日志主题的名称，默认为 waf_post_logtopic
        # @type LogTopicName: String

        attr_accessor :CLSRegion, :LogsetName, :LogType, :LogTopicName

        def initialize(clsregion=nil, logsetname=nil, logtype=nil, logtopicname=nil)
          @CLSRegion = clsregion
          @LogsetName = logsetname
          @LogType = logtype
          @LogTopicName = logtopicname
        end

        def deserialize(params)
          @CLSRegion = params['CLSRegion']
          @LogsetName = params['LogsetName']
          @LogType = params['LogType']
          @LogTopicName = params['LogTopicName']
        end
      end

      # CreatePostCLSFlow返回参数结构体
      class CreatePostCLSFlowResponse < TencentCloud::Common::AbstractModel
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

      # CreateProtectGroup请求参数结构体
      class CreateProtectGroupRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>防护对象组名称</p>
        # @type Name: String
        # @param Domains: <p>防护对象组的应用范围</p>
        # @type Domains: Array
        # @param Remark: <p>防护对象组备注</p>
        # @type Remark: String
        # @param Tags: <p>标签信息</p>
        # @type Tags: Array

        attr_accessor :Name, :Domains, :Remark, :Tags

        def initialize(name=nil, domains=nil, remark=nil, tags=nil)
          @Name = name
          @Domains = domains
          @Remark = remark
          @Tags = tags
        end

        def deserialize(params)
          @Name = params['Name']
          @Domains = params['Domains']
          @Remark = params['Remark']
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

      # CreateProtectGroup返回参数结构体
      class CreateProtectGroupResponse < TencentCloud::Common::AbstractModel
        # @param GroupId: <p>防护对象组的ID</p>
        # @type GroupId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :GroupId, :RequestId

        def initialize(groupid=nil, requestid=nil)
          @GroupId = groupid
          @RequestId = requestid
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @RequestId = params['RequestId']
        end
      end

      # CreateRateLimitV2请求参数结构体
      class CreateRateLimitV2Request < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Name: 规则名
        # @type Name: String
        # @param Priority: 规则优先级
        # @type Priority: Integer
        # @param Status: 规则开关，0关闭，1开启
        # @type Status: Integer
        # @param LimitWindow: 限流窗口
        # @type LimitWindow: :class:`Tencentcloud::Waf.v20180125.models.LimitWindow`
        # @param LimitObject: 支持API或Domain，如果是基于API，则LimitPaths不能为空，否则LimitPaths为空
        # @type LimitObject: String
        # @param LimitStrategy: 限流策略，0:观察,1:拦截，2:人机
        # @type LimitStrategy: Integer
        # @param LimitMethod: 限流方法
        # @type LimitMethod: :class:`Tencentcloud::Waf.v20180125.models.LimitMethod`
        # @param LimitPaths: 限流路径列表
        # @type LimitPaths: :class:`Tencentcloud::Waf.v20180125.models.LimitPath`
        # @param LimitHeaders: 限流Headers
        # @type LimitHeaders: Array
        # @param LimitHeaderName: 基于Header参数名限流
        # @type LimitHeaderName: :class:`Tencentcloud::Waf.v20180125.models.LimitHeaderName`
        # @param GetParamsName: 基于Get参数名限流
        # @type GetParamsName: :class:`Tencentcloud::Waf.v20180125.models.MatchOption`
        # @param GetParamsValue: 基于Get参数值限流
        # @type GetParamsValue: :class:`Tencentcloud::Waf.v20180125.models.MatchOption`
        # @param PostParamsName: 基于Post参数名限流
        # @type PostParamsName: :class:`Tencentcloud::Waf.v20180125.models.MatchOption`
        # @param PostParamsValue: 基于Post参数值限流
        # @type PostParamsValue: :class:`Tencentcloud::Waf.v20180125.models.MatchOption`
        # @param IpLocation: 基于IP归属地限流
        # @type IpLocation: :class:`Tencentcloud::Waf.v20180125.models.MatchOption`
        # @param RedirectInfo: 重定向信息,当LimitStrategy为重定向时，此字段必填
        # @type RedirectInfo: :class:`Tencentcloud::Waf.v20180125.models.RedirectInfo`
        # @param BlockPage: 拦截页面,0表示429，否则填写blockPageID
        # @type BlockPage: Integer
        # @param ObjectSrc: 限流对象来源，0：手动填写，1：API资产
        # @type ObjectSrc: Integer
        # @param QuotaShare: 是否共享配额，只有当对象为URL时有效，false表示URL独享配额，true表示所有URL共享配额
        # @type QuotaShare: Boolean
        # @param PathsOption: 路径选项,可配置每个路径的请求方法
        # @type PathsOption: Array
        # @param Order: 限流执行顺序，0：默认情况，限流优先，1：安全防护优先
        # @type Order: Integer
        # @param MatchConditions: 统一匹配条件列表，复用ACL自定义策略结构，条件数量上限10条。MatchConditions非空时引擎只走新字段
        # @type MatchConditions: Array
        # @param ConditionLogic: 条件间逻辑：and(默认)/or
        # @type ConditionLogic: String

        attr_accessor :Domain, :Name, :Priority, :Status, :LimitWindow, :LimitObject, :LimitStrategy, :LimitMethod, :LimitPaths, :LimitHeaders, :LimitHeaderName, :GetParamsName, :GetParamsValue, :PostParamsName, :PostParamsValue, :IpLocation, :RedirectInfo, :BlockPage, :ObjectSrc, :QuotaShare, :PathsOption, :Order, :MatchConditions, :ConditionLogic

        def initialize(domain=nil, name=nil, priority=nil, status=nil, limitwindow=nil, limitobject=nil, limitstrategy=nil, limitmethod=nil, limitpaths=nil, limitheaders=nil, limitheadername=nil, getparamsname=nil, getparamsvalue=nil, postparamsname=nil, postparamsvalue=nil, iplocation=nil, redirectinfo=nil, blockpage=nil, objectsrc=nil, quotashare=nil, pathsoption=nil, order=nil, matchconditions=nil, conditionlogic=nil)
          @Domain = domain
          @Name = name
          @Priority = priority
          @Status = status
          @LimitWindow = limitwindow
          @LimitObject = limitobject
          @LimitStrategy = limitstrategy
          @LimitMethod = limitmethod
          @LimitPaths = limitpaths
          @LimitHeaders = limitheaders
          @LimitHeaderName = limitheadername
          @GetParamsName = getparamsname
          @GetParamsValue = getparamsvalue
          @PostParamsName = postparamsname
          @PostParamsValue = postparamsvalue
          @IpLocation = iplocation
          @RedirectInfo = redirectinfo
          @BlockPage = blockpage
          @ObjectSrc = objectsrc
          @QuotaShare = quotashare
          @PathsOption = pathsoption
          @Order = order
          @MatchConditions = matchconditions
          @ConditionLogic = conditionlogic
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Name = params['Name']
          @Priority = params['Priority']
          @Status = params['Status']
          unless params['LimitWindow'].nil?
            @LimitWindow = LimitWindow.new
            @LimitWindow.deserialize(params['LimitWindow'])
          end
          @LimitObject = params['LimitObject']
          @LimitStrategy = params['LimitStrategy']
          unless params['LimitMethod'].nil?
            @LimitMethod = LimitMethod.new
            @LimitMethod.deserialize(params['LimitMethod'])
          end
          unless params['LimitPaths'].nil?
            @LimitPaths = LimitPath.new
            @LimitPaths.deserialize(params['LimitPaths'])
          end
          unless params['LimitHeaders'].nil?
            @LimitHeaders = []
            params['LimitHeaders'].each do |i|
              limitheader_tmp = LimitHeader.new
              limitheader_tmp.deserialize(i)
              @LimitHeaders << limitheader_tmp
            end
          end
          unless params['LimitHeaderName'].nil?
            @LimitHeaderName = LimitHeaderName.new
            @LimitHeaderName.deserialize(params['LimitHeaderName'])
          end
          unless params['GetParamsName'].nil?
            @GetParamsName = MatchOption.new
            @GetParamsName.deserialize(params['GetParamsName'])
          end
          unless params['GetParamsValue'].nil?
            @GetParamsValue = MatchOption.new
            @GetParamsValue.deserialize(params['GetParamsValue'])
          end
          unless params['PostParamsName'].nil?
            @PostParamsName = MatchOption.new
            @PostParamsName.deserialize(params['PostParamsName'])
          end
          unless params['PostParamsValue'].nil?
            @PostParamsValue = MatchOption.new
            @PostParamsValue.deserialize(params['PostParamsValue'])
          end
          unless params['IpLocation'].nil?
            @IpLocation = MatchOption.new
            @IpLocation.deserialize(params['IpLocation'])
          end
          unless params['RedirectInfo'].nil?
            @RedirectInfo = RedirectInfo.new
            @RedirectInfo.deserialize(params['RedirectInfo'])
          end
          @BlockPage = params['BlockPage']
          @ObjectSrc = params['ObjectSrc']
          @QuotaShare = params['QuotaShare']
          unless params['PathsOption'].nil?
            @PathsOption = []
            params['PathsOption'].each do |i|
              pathitem_tmp = PathItem.new
              pathitem_tmp.deserialize(i)
              @PathsOption << pathitem_tmp
            end
          end
          @Order = params['Order']
          unless params['MatchConditions'].nil?
            @MatchConditions = []
            params['MatchConditions'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @MatchConditions << strategy_tmp
            end
          end
          @ConditionLogic = params['ConditionLogic']
        end
      end

      # CreateRateLimitV2返回参数结构体
      class CreateRateLimitV2Response < TencentCloud::Common::AbstractModel
        # @param BaseInfo: 操作结果
        # @type BaseInfo: :class:`Tencentcloud::Waf.v20180125.models.RateLimitCommonRsp`
        # @param LimitRuleID: 创建规则的ruleID
        # @type LimitRuleID: Integer
        # @param Domain: 所属域名
        # @type Domain: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BaseInfo, :LimitRuleID, :Domain, :RequestId

        def initialize(baseinfo=nil, limitruleid=nil, domain=nil, requestid=nil)
          @BaseInfo = baseinfo
          @LimitRuleID = limitruleid
          @Domain = domain
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['BaseInfo'].nil?
            @BaseInfo = RateLimitCommonRsp.new
            @BaseInfo.deserialize(params['BaseInfo'])
          end
          @LimitRuleID = params['LimitRuleID']
          @Domain = params['Domain']
          @RequestId = params['RequestId']
        end
      end

      # 规则周期执行的数据结构
      class CronJob < TencentCloud::Common::AbstractModel
        # @param Days: 每个月的几号执行
        # @type Days: Array
        # @param WDays: 每个星期的星期几执行
        # @type WDays: Array
        # @param StartTime: 开始时间戳
        # @type StartTime: String
        # @param EndTime: 结束时间戳
        # @type EndTime: String

        attr_accessor :Days, :WDays, :StartTime, :EndTime

        def initialize(days=nil, wdays=nil, starttime=nil, endtime=nil)
          @Days = days
          @WDays = wdays
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @Days = params['Days']
          @WDays = params['WDays']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # 自定义拦截页面的自定义头部信息
      class CustomHeader < TencentCloud::Common::AbstractModel
        # @param Key: 自定义头部Key信息
        # @type Key: String
        # @param Value: 自定义头部Value信息
        # @type Value: String
        # @param Type: 自定义头部类型：default: 内置; custom: 自定义
        # @type Type: String

        attr_accessor :Key, :Value, :Type

        def initialize(key=nil, value=nil, type=nil)
          @Key = key
          @Value = value
          @Type = type
        end

        def deserialize(params)
          @Key = params['Key']
          @Value = params['Value']
          @Type = params['Type']
        end
      end

      # 自定义页面信息
      class CustomPageItem < TencentCloud::Common::AbstractModel
        # @param ID: <p>自定义页面ID</p>
        # @type ID: String
        # @param Name: <p>页面名</p>
        # @type Name: String
        # @param Type: <p>拦截或响应</p>
        # @type Type: String
        # @param Source: <p>系统默认或自定义</p>
        # @type Source: String
        # @param Status: <p>响应码</p>
        # @type Status: Integer
        # @param ContentType: <p>HTTP返回的Content-Type，可选的为application/json、application/html、text/html</p>
        # @type ContentType: String
        # @param Html: <p>自定义页面的HTML代码，长度不能超过10240个字符</p>
        # @type Html: String
        # @param CustomHeaders: <p>自定义头部信息</p>
        # @type CustomHeaders: Array
        # @param Mode: <p>0待审核，1审核通过，2审核拒绝</p>
        # @type Mode: Integer
        # @param Description: <p>页面描述</p>
        # @type Description: String
        # @param PageRuleCount: <p>页面的引用次数</p>
        # @type PageRuleCount: Integer
        # @param CreateTime: <p>插入时间</p>
        # @type CreateTime: String
        # @param TagInfos: <p>标签信息</p>
        # @type TagInfos: Array

        attr_accessor :ID, :Name, :Type, :Source, :Status, :ContentType, :Html, :CustomHeaders, :Mode, :Description, :PageRuleCount, :CreateTime, :TagInfos

        def initialize(id=nil, name=nil, type=nil, source=nil, status=nil, contenttype=nil, html=nil, customheaders=nil, mode=nil, description=nil, pagerulecount=nil, createtime=nil, taginfos=nil)
          @ID = id
          @Name = name
          @Type = type
          @Source = source
          @Status = status
          @ContentType = contenttype
          @Html = html
          @CustomHeaders = customheaders
          @Mode = mode
          @Description = description
          @PageRuleCount = pagerulecount
          @CreateTime = createtime
          @TagInfos = taginfos
        end

        def deserialize(params)
          @ID = params['ID']
          @Name = params['Name']
          @Type = params['Type']
          @Source = params['Source']
          @Status = params['Status']
          @ContentType = params['ContentType']
          @Html = params['Html']
          unless params['CustomHeaders'].nil?
            @CustomHeaders = []
            params['CustomHeaders'].each do |i|
              customheader_tmp = CustomHeader.new
              customheader_tmp.deserialize(i)
              @CustomHeaders << customheader_tmp
            end
          end
          @Mode = params['Mode']
          @Description = params['Description']
          @PageRuleCount = params['PageRuleCount']
          @CreateTime = params['CreateTime']
          unless params['TagInfos'].nil?
            @TagInfos = []
            params['TagInfos'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagInfos << taginfo_tmp
            end
          end
        end
      end

      # 拦截页面或响应页面的引用规则
      class CustomPageRuleItem < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Type: 规则属于哪个模块，可选值为：domain、bot、api_limit、applet、acl、cc
        # @type Type: String
        # @param RuleID: 规则ID，为空表示应用在整个域名
        # @type RuleID: String
        # @param SceneID: 场景ID，如果是bot自定义规则，则返回场景ID用于跳转查询
        # @type SceneID: String

        attr_accessor :Domain, :Type, :RuleID, :SceneID

        def initialize(domain=nil, type=nil, ruleid=nil, sceneid=nil)
          @Domain = domain
          @Type = type
          @RuleID = ruleid
          @SceneID = sceneid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Type = params['Type']
          @RuleID = params['RuleID']
          @SceneID = params['SceneID']
        end
      end

      # 计费下单响应实体
      class DealData < TencentCloud::Common::AbstractModel
        # @param DealNames: 订单号列表，元素个数与请求包的goods数组的元素个数一致，商品详情与订单按顺序对应
        # @type DealNames: Array
        # @param BigDealId: 大订单号，一个大订单号下可以有多个子订单，说明是同一次下单[{},{}]
        # @type BigDealId: String

        attr_accessor :DealNames, :BigDealId

        def initialize(dealnames=nil, bigdealid=nil)
          @DealNames = dealnames
          @BigDealId = bigdealid
        end

        def deserialize(params)
          @DealNames = params['DealNames']
          @BigDealId = params['BigDealId']
        end
      end

      # 独享IP套餐资源信息
      class DedicatedIPPkg < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源id
        # @type ResourceIds: String
        # @param Status: 状态
        # @type Status: Integer
        # @param Region: 地域
        # @type Region: Integer
        # @param BeginTime: 开始时间
        # @type BeginTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param InquireNum: 申请数量
        # @type InquireNum: Integer
        # @param UsedNum: 使用数量
        # @type UsedNum: Integer
        # @param RenewFlag: 续费标志
        # @type RenewFlag: Integer
        # @param BillingItem: 计费项
        # @type BillingItem: String

        attr_accessor :ResourceIds, :Status, :Region, :BeginTime, :EndTime, :InquireNum, :UsedNum, :RenewFlag, :BillingItem

        def initialize(resourceids=nil, status=nil, region=nil, begintime=nil, endtime=nil, inquirenum=nil, usednum=nil, renewflag=nil, billingitem=nil)
          @ResourceIds = resourceids
          @Status = status
          @Region = region
          @BeginTime = begintime
          @EndTime = endtime
          @InquireNum = inquirenum
          @UsedNum = usednum
          @RenewFlag = renewflag
          @BillingItem = billingitem
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @Status = params['Status']
          @Region = params['Region']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @InquireNum = params['InquireNum']
          @UsedNum = params['UsedNum']
          @RenewFlag = params['RenewFlag']
          @BillingItem = params['BillingItem']
        end
      end

      # DeleteAccessExport请求参数结构体
      class DeleteAccessExportRequest < TencentCloud::Common::AbstractModel
        # @param ExportId: 日志导出ID
        # @type ExportId: String
        # @param TopicId: 日志主题
        # @type TopicId: String

        attr_accessor :ExportId, :TopicId

        def initialize(exportid=nil, topicid=nil)
          @ExportId = exportid
          @TopicId = topicid
        end

        def deserialize(params)
          @ExportId = params['ExportId']
          @TopicId = params['TopicId']
        end
      end

      # DeleteAccessExport返回参数结构体
      class DeleteAccessExportResponse < TencentCloud::Common::AbstractModel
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

      # DeleteAntiFakeUrl请求参数结构体
      class DeleteAntiFakeUrlRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Id: Id
        # @type Id: Integer

        attr_accessor :Domain, :Id

        def initialize(domain=nil, id=nil)
          @Domain = domain
          @Id = id
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Id = params['Id']
        end
      end

      # DeleteAntiFakeUrl返回参数结构体
      class DeleteAntiFakeUrlResponse < TencentCloud::Common::AbstractModel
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

      # DeleteAntiInfoLeakRule请求参数结构体
      class DeleteAntiInfoLeakRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param RuleId: 规则id
        # @type RuleId: Integer

        attr_accessor :Domain, :RuleId

        def initialize(domain=nil, ruleid=nil)
          @Domain = domain
          @RuleId = ruleid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @RuleId = params['RuleId']
        end
      end

      # DeleteAntiInfoLeakRule返回参数结构体
      class DeleteAntiInfoLeakRuleResponse < TencentCloud::Common::AbstractModel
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

      # DeleteAttackDownloadRecord请求参数结构体
      class DeleteAttackDownloadRecordRequest < TencentCloud::Common::AbstractModel
        # @param Id: 下载任务记录唯一标记
        # @type Id: Integer

        attr_accessor :Id

        def initialize(id=nil)
          @Id = id
        end

        def deserialize(params)
          @Id = params['Id']
        end
      end

      # DeleteAttackDownloadRecord返回参数结构体
      class DeleteAttackDownloadRecordResponse < TencentCloud::Common::AbstractModel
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

      # DeleteAttackWhiteRule请求参数结构体
      class DeleteAttackWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param Ids: 规则序号组
        # @type Ids: Array
        # @param Domain: 用户域名
        # @type Domain: String

        attr_accessor :Ids, :Domain

        def initialize(ids=nil, domain=nil)
          @Ids = ids
          @Domain = domain
        end

        def deserialize(params)
          @Ids = params['Ids']
          @Domain = params['Domain']
        end
      end

      # DeleteAttackWhiteRule返回参数结构体
      class DeleteAttackWhiteRuleResponse < TencentCloud::Common::AbstractModel
        # @param FailIds: 删除失败的规则序号组
        # @type FailIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FailIds, :RequestId

        def initialize(failids=nil, requestid=nil)
          @FailIds = failids
          @RequestId = requestid
        end

        def deserialize(params)
          @FailIds = params['FailIds']
          @RequestId = params['RequestId']
        end
      end

      # DeleteBatchCustomRule请求参数结构体
      class DeleteBatchCustomRuleRequest < TencentCloud::Common::AbstractModel
        # @param DataType: 数据类型
        # "custom-rule"-自定义规则、"custom-white-rule"-精准白名单
        # @type DataType: String
        # @param IsDeleteAll: 0-指定Id删除、1-删除全部（除部分排除的Id）
        # @type IsDeleteAll: Integer
        # @param Ids: 具体Ids 由IsDeleteAll而定
        # @type Ids: Array
        # @param Filters: 筛选条件
        # @type Filters: Array

        attr_accessor :DataType, :IsDeleteAll, :Ids, :Filters

        def initialize(datatype=nil, isdeleteall=nil, ids=nil, filters=nil)
          @DataType = datatype
          @IsDeleteAll = isdeleteall
          @Ids = ids
          @Filters = filters
        end

        def deserialize(params)
          @DataType = params['DataType']
          @IsDeleteAll = params['IsDeleteAll']
          @Ids = params['Ids']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
        end
      end

      # DeleteBatchCustomRule返回参数结构体
      class DeleteBatchCustomRuleResponse < TencentCloud::Common::AbstractModel
        # @param Res: 操作成功
        # @type Res: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Res, :RequestId

        def initialize(res=nil, requestid=nil)
          @Res = res
          @RequestId = requestid
        end

        def deserialize(params)
          @Res = params['Res']
          @RequestId = params['RequestId']
        end
      end

      # DeleteBatchCustomWhiteRule请求参数结构体
      class DeleteBatchCustomWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param Ids: 要删除的规则ID列表
        # @type Ids: Array

        attr_accessor :Ids

        def initialize(ids=nil)
          @Ids = ids
        end

        def deserialize(params)
          @Ids = params['Ids']
        end
      end

      # DeleteBatchCustomWhiteRule返回参数结构体
      class DeleteBatchCustomWhiteRuleResponse < TencentCloud::Common::AbstractModel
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

      # DeleteBatchIpAccessControl请求参数结构体
      class DeleteBatchIpAccessControlRequest < TencentCloud::Common::AbstractModel
        # @param Ids: 规则ID列表，支持批量删除，可通过查询批量IP黑白名单接口（DescribeBatchIpAccessControl）获取或在控制台查看
        # @type Ids: Array

        attr_accessor :Ids

        def initialize(ids=nil)
          @Ids = ids
        end

        def deserialize(params)
          @Ids = params['Ids']
        end
      end

      # DeleteBatchIpAccessControl返回参数结构体
      class DeleteBatchIpAccessControlResponse < TencentCloud::Common::AbstractModel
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

      # DeleteBlockPage请求参数结构体
      class DeleteBlockPageRequest < TencentCloud::Common::AbstractModel
        # @param Id: <p>拦截页面的Id</p>
        # @type Id: Integer

        attr_accessor :Id

        def initialize(id=nil)
          @Id = id
        end

        def deserialize(params)
          @Id = params['Id']
        end
      end

      # DeleteBlockPage返回参数结构体
      class DeleteBlockPageResponse < TencentCloud::Common::AbstractModel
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

      # DeleteBotSceneUCBRule请求参数结构体
      class DeleteBotSceneUCBRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param RuleId: 自定义规则ID
        # @type RuleId: String
        # @param SceneId: 1.BOT全局白名单处调用时，传"global";2.BOT场景配置时，传具体的场景ID
        # @type SceneId: String

        attr_accessor :Domain, :RuleId, :SceneId

        def initialize(domain=nil, ruleid=nil, sceneid=nil)
          @Domain = domain
          @RuleId = ruleid
          @SceneId = sceneid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @RuleId = params['RuleId']
          @SceneId = params['SceneId']
        end
      end

      # DeleteBotSceneUCBRule返回参数结构体
      class DeleteBotSceneUCBRuleResponse < TencentCloud::Common::AbstractModel
        # @param Data: 正常情况下为null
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

      # DeleteCCRule请求参数结构体
      class DeleteCCRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Name: 规则名称
        # @type Name: String
        # @param Edition: clb-waf或者sparta-waf
        # @type Edition: String
        # @param RuleId: 规则Id
        # @type RuleId: Integer

        attr_accessor :Domain, :Name, :Edition, :RuleId

        def initialize(domain=nil, name=nil, edition=nil, ruleid=nil)
          @Domain = domain
          @Name = name
          @Edition = edition
          @RuleId = ruleid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Name = params['Name']
          @Edition = params['Edition']
          @RuleId = params['RuleId']
        end
      end

      # DeleteCCRule返回参数结构体
      class DeleteCCRuleResponse < TencentCloud::Common::AbstractModel
        # @param Data: 删除结果信息，正常情况下为null
        # @type Data: String
        # @param RuleId: 操作的规则Id
        # @type RuleId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RuleId, :RequestId

        def initialize(data=nil, ruleid=nil, requestid=nil)
          @Data = data
          @RuleId = ruleid
          @RequestId = requestid
        end

        def deserialize(params)
          @Data = params['Data']
          @RuleId = params['RuleId']
          @RequestId = params['RequestId']
        end
      end

      # DeleteCustomRule请求参数结构体
      class DeleteCustomRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 删除的域名
        # @type Domain: String
        # @param RuleId: 删除的规则ID，可通过查询自定义规则列表接口（DescribeCustomRuleList）获取或在控制台查看
        # 说明：支持批量删除，多个规则ID用英文逗号分隔
        # 与DomainRuleIdList二选一，优先使用DomainRuleIdList
        # @type RuleId: String
        # @param Edition: WAF的版本，clb-waf代表负载均衡WAF、sparta-waf代表SaaS WAF，默认是sparta-waf。
        # @type Edition: String
        # @param DomainRuleIdList: 批量删除的规则列表
        # 说明：支持跨域名批量删除，每个元素指定域名和规则ID。如果不为空则忽略Domain和RuleId字段
        # @type DomainRuleIdList: Array

        attr_accessor :Domain, :RuleId, :Edition, :DomainRuleIdList

        def initialize(domain=nil, ruleid=nil, edition=nil, domainruleidlist=nil)
          @Domain = domain
          @RuleId = ruleid
          @Edition = edition
          @DomainRuleIdList = domainruleidlist
        end

        def deserialize(params)
          @Domain = params['Domain']
          @RuleId = params['RuleId']
          @Edition = params['Edition']
          unless params['DomainRuleIdList'].nil?
            @DomainRuleIdList = []
            params['DomainRuleIdList'].each do |i|
              domainruleid_tmp = DomainRuleId.new
              domainruleid_tmp.deserialize(i)
              @DomainRuleIdList << domainruleid_tmp
            end
          end
        end
      end

      # DeleteCustomRule返回参数结构体
      class DeleteCustomRuleResponse < TencentCloud::Common::AbstractModel
        # @param Success: 操作的状态码，如果所有的资源操作成功则返回的是成功的状态码，如果有资源操作失败则需要解析Message的内容来查看哪个资源失败
        # @type Success: :class:`Tencentcloud::Waf.v20180125.models.ResponseCode`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Success, :RequestId

        def initialize(success=nil, requestid=nil)
          @Success = success
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Success'].nil?
            @Success = ResponseCode.new
            @Success.deserialize(params['Success'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DeleteCustomWhiteRule请求参数结构体
      class DeleteCustomWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 删除的域名
        # @type Domain: String
        # @param RuleId: 删除的规则ID
        # @type RuleId: Integer

        attr_accessor :Domain, :RuleId

        def initialize(domain=nil, ruleid=nil)
          @Domain = domain
          @RuleId = ruleid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @RuleId = params['RuleId']
        end
      end

      # DeleteCustomWhiteRule返回参数结构体
      class DeleteCustomWhiteRuleResponse < TencentCloud::Common::AbstractModel
        # @param Success: 操作的状态码，如果所有的资源操作成功则返回的是成功的状态码，如果有资源操作失败则需要解析Message的内容来查看哪个资源失败
        # @type Success: :class:`Tencentcloud::Waf.v20180125.models.ResponseCode`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Success, :RequestId

        def initialize(success=nil, requestid=nil)
          @Success = success
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Success'].nil?
            @Success = ResponseCode.new
            @Success.deserialize(params['Success'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DeleteDomainWhiteRules请求参数结构体
      class DeleteDomainWhiteRulesRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要删除的规则域名
        # @type Domain: String
        # @param Ids: 需要删除的白名单规则
        # @type Ids: Array

        attr_accessor :Domain, :Ids

        def initialize(domain=nil, ids=nil)
          @Domain = domain
          @Ids = ids
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Ids = params['Ids']
        end
      end

      # DeleteDomainWhiteRules返回参数结构体
      class DeleteDomainWhiteRulesResponse < TencentCloud::Common::AbstractModel
        # @param Data: 删除结果信息，正常情况下为null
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

      # DeleteExport请求参数结构体
      class DeleteExportRequest < TencentCloud::Common::AbstractModel
        # @param ExportId: <p>日志导出ID，可以通过DescribeExports接口获取</p>
        # @type ExportId: String

        attr_accessor :ExportId

        def initialize(exportid=nil)
          @ExportId = exportid
        end

        def deserialize(params)
          @ExportId = params['ExportId']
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

      # DeleteHost请求参数结构体
      class DeleteHostRequest < TencentCloud::Common::AbstractModel
        # @param HostsDel: 删除的域名列表
        # @type HostsDel: Array

        attr_accessor :HostsDel

        def initialize(hostsdel=nil)
          @HostsDel = hostsdel
        end

        def deserialize(params)
          unless params['HostsDel'].nil?
            @HostsDel = []
            params['HostsDel'].each do |i|
              hostdel_tmp = HostDel.new
              hostdel_tmp.deserialize(i)
              @HostsDel << hostdel_tmp
            end
          end
        end
      end

      # DeleteHost返回参数结构体
      class DeleteHostResponse < TencentCloud::Common::AbstractModel
        # @param Success: 域名删除结果。Code表示状态码，Message表示详细信息。
        # @type Success: :class:`Tencentcloud::Waf.v20180125.models.ResponseCode`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Success, :RequestId

        def initialize(success=nil, requestid=nil)
          @Success = success
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Success'].nil?
            @Success = ResponseCode.new
            @Success.deserialize(params['Success'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DeleteIpAccessControl请求参数结构体
      class DeleteIpAccessControlRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名，当操作对象为全局规则时，Domain参数应填写为"global"
        # @type Domain: String
        # @param Items: 删除的ip数组
        # @type Items: Array
        # @param IsId: 若IsId字段为True，则Items列表元素需为Id，否则为IP
        # @type IsId: Boolean
        # @param DeleteAll: 是否删除对应的域名下的所有黑/白IP名单，true表示全部删除，false表示只删除指定ip名单
        # @type DeleteAll: Boolean
        # @param SourceType: 数据来源，'batch'表示批量黑白名单规则，空/不传表示单域名黑白名单规则
        # @type SourceType: String
        # @param ActionType: IP黑白名单类型，40为IP白名单，42为IP黑名单
        # @type ActionType: Integer

        attr_accessor :Domain, :Items, :IsId, :DeleteAll, :SourceType, :ActionType

        def initialize(domain=nil, items=nil, isid=nil, deleteall=nil, sourcetype=nil, actiontype=nil)
          @Domain = domain
          @Items = items
          @IsId = isid
          @DeleteAll = deleteall
          @SourceType = sourcetype
          @ActionType = actiontype
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Items = params['Items']
          @IsId = params['IsId']
          @DeleteAll = params['DeleteAll']
          @SourceType = params['SourceType']
          @ActionType = params['ActionType']
        end
      end

      # DeleteIpAccessControl返回参数结构体
      class DeleteIpAccessControlResponse < TencentCloud::Common::AbstractModel
        # @param FailedItems: 删除失败的条目
        # @type FailedItems: String
        # @param FailedCount: 删除失败的条目数
        # @type FailedCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FailedItems, :FailedCount, :RequestId

        def initialize(faileditems=nil, failedcount=nil, requestid=nil)
          @FailedItems = faileditems
          @FailedCount = failedcount
          @RequestId = requestid
        end

        def deserialize(params)
          @FailedItems = params['FailedItems']
          @FailedCount = params['FailedCount']
          @RequestId = params['RequestId']
        end
      end

      # DeleteIpAccessControlV2请求参数结构体
      class DeleteIpAccessControlV2Request < TencentCloud::Common::AbstractModel
        # @param Domain: 域名，当操作对象为全局规则时，Domain参数应填写为"global"
        # @type Domain: String
        # @param RuleIds: 规则ID列表，支持批量删除，在DeleteAll参数为true的时候可以不传
        # @type RuleIds: Array
        # @param DeleteAll: 是否删除对应的域名下的所有黑/白IP名单，true表示全部删除，false表示只删除指定IP名单，批量防护不支持
        # @type DeleteAll: Boolean
        # @param SourceType: 数据来源，'batch'表示批量黑白名单规则，'custom'或空/不传表示单域名黑白名单规则
        # @type SourceType: String
        # @param ActionType: IP黑白名单类型，40为IP白名单，42为IP黑名单，在DeleteAll为true的时候必传此参数
        # @type ActionType: Integer

        attr_accessor :Domain, :RuleIds, :DeleteAll, :SourceType, :ActionType

        def initialize(domain=nil, ruleids=nil, deleteall=nil, sourcetype=nil, actiontype=nil)
          @Domain = domain
          @RuleIds = ruleids
          @DeleteAll = deleteall
          @SourceType = sourcetype
          @ActionType = actiontype
        end

        def deserialize(params)
          @Domain = params['Domain']
          @RuleIds = params['RuleIds']
          @DeleteAll = params['DeleteAll']
          @SourceType = params['SourceType']
          @ActionType = params['ActionType']
        end
      end

      # DeleteIpAccessControlV2返回参数结构体
      class DeleteIpAccessControlV2Response < TencentCloud::Common::AbstractModel
        # @param FailedCount: 在批量删除的时候表示删除失败的条数
        # @type FailedCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FailedCount, :RequestId

        def initialize(failedcount=nil, requestid=nil)
          @FailedCount = failedcount
          @RequestId = requestid
        end

        def deserialize(params)
          @FailedCount = params['FailedCount']
          @RequestId = params['RequestId']
        end
      end

      # DeleteLLMContentRule请求参数结构体
      class DeleteLLMContentRuleRequest < TencentCloud::Common::AbstractModel
        # @param Ids: <p>Id列表</p>
        # @type Ids: Array
        # @param Domain: <p>域名</p>
        # @type Domain: String

        attr_accessor :Ids, :Domain

        def initialize(ids=nil, domain=nil)
          @Ids = ids
          @Domain = domain
        end

        def deserialize(params)
          @Ids = params['Ids']
          @Domain = params['Domain']
        end
      end

      # DeleteLLMContentRule返回参数结构体
      class DeleteLLMContentRuleResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLLMKeywordLibrary请求参数结构体
      class DeleteLLMKeywordLibraryRequest < TencentCloud::Common::AbstractModel
        # @param Ids: 要删除的词库 id 列表
        # @type Ids: Array

        attr_accessor :Ids

        def initialize(ids=nil)
          @Ids = ids
        end

        def deserialize(params)
          @Ids = params['Ids']
        end
      end

      # DeleteLLMKeywordLibrary返回参数结构体
      class DeleteLLMKeywordLibraryResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLLMSdkAccess请求参数结构体
      class DeleteLLMSdkAccessRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 要删除的应用id
        # @type Domain: String

        attr_accessor :Domain

        def initialize(domain=nil)
          @Domain = domain
        end

        def deserialize(params)
          @Domain = params['Domain']
        end
      end

      # DeleteLLMSdkAccess返回参数结构体
      class DeleteLLMSdkAccessResponse < TencentCloud::Common::AbstractModel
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

      # DeleteOwaspRuleStatus请求参数结构体
      class DeleteOwaspRuleStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param RuleIDs: 规则ID列表
        # @type RuleIDs: Array

        attr_accessor :Domain, :RuleIDs

        def initialize(domain=nil, ruleids=nil)
          @Domain = domain
          @RuleIDs = ruleids
        end

        def deserialize(params)
          @Domain = params['Domain']
          @RuleIDs = params['RuleIDs']
        end
      end

      # DeleteOwaspRuleStatus返回参数结构体
      class DeleteOwaspRuleStatusResponse < TencentCloud::Common::AbstractModel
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

      # DeleteOwaspWhiteRule请求参数结构体
      class DeleteOwaspWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param Ids: 规则白名单ID列表，可通过 [DescribeOwaspWhiteRule](https://cloud.tencent.com/document/product/627/122155) 接口获取
        # @type Ids: Array
        # @param Domain: 域名
        # @type Domain: String

        attr_accessor :Ids, :Domain

        def initialize(ids=nil, domain=nil)
          @Ids = ids
          @Domain = domain
        end

        def deserialize(params)
          @Ids = params['Ids']
          @Domain = params['Domain']
        end
      end

      # DeleteOwaspWhiteRule返回参数结构体
      class DeleteOwaspWhiteRuleResponse < TencentCloud::Common::AbstractModel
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

      # DeleteProtectGroupDomain请求参数结构体
      class DeleteProtectGroupDomainRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 防护对象组ID
        # @type GroupId: Integer
        # @param Domain: 解除绑定的域名
        # @type Domain: String

        attr_accessor :GroupId, :Domain

        def initialize(groupid=nil, domain=nil)
          @GroupId = groupid
          @Domain = domain
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @Domain = params['Domain']
        end
      end

      # DeleteProtectGroupDomain返回参数结构体
      class DeleteProtectGroupDomainResponse < TencentCloud::Common::AbstractModel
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

      # DeleteProtectGroup请求参数结构体
      class DeleteProtectGroupRequest < TencentCloud::Common::AbstractModel
        # @param GroupIds: 防护对象组ID列表，支持批量删除
        # @type GroupIds: Array

        attr_accessor :GroupIds

        def initialize(groupids=nil)
          @GroupIds = groupids
        end

        def deserialize(params)
          @GroupIds = params['GroupIds']
        end
      end

      # DeleteProtectGroup返回参数结构体
      class DeleteProtectGroupResponse < TencentCloud::Common::AbstractModel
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

      # DeleteRateLimitsV2请求参数结构体
      class DeleteRateLimitsV2Request < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param LimitRuleIds: 要删除的限流ID列表
        # @type LimitRuleIds: Array

        attr_accessor :Domain, :LimitRuleIds

        def initialize(domain=nil, limitruleids=nil)
          @Domain = domain
          @LimitRuleIds = limitruleids
        end

        def deserialize(params)
          @Domain = params['Domain']
          @LimitRuleIds = params['LimitRuleIds']
        end
      end

      # DeleteRateLimitsV2返回参数结构体
      class DeleteRateLimitsV2Response < TencentCloud::Common::AbstractModel
        # @param BaseInfo: 操作结果
        # @type BaseInfo: :class:`Tencentcloud::Waf.v20180125.models.RateLimitCommonRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BaseInfo, :RequestId

        def initialize(baseinfo=nil, requestid=nil)
          @BaseInfo = baseinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['BaseInfo'].nil?
            @BaseInfo = RateLimitCommonRsp.new
            @BaseInfo.deserialize(params['BaseInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DeleteResponsePage请求参数结构体
      class DeleteResponsePageRequest < TencentCloud::Common::AbstractModel
        # @param Id: 响应页面的Id
        # @type Id: Integer

        attr_accessor :Id

        def initialize(id=nil)
          @Id = id
        end

        def deserialize(params)
          @Id = params['Id']
        end
      end

      # DeleteResponsePage返回参数结构体
      class DeleteResponsePageResponse < TencentCloud::Common::AbstractModel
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
        # @param Domain: 域名
        # @type Domain: String
        # @param Edition: clb-waf 或者 sparta-waf
        # @type Edition: String
        # @param SessionID: 要删除的SessionID
        # @type SessionID: Integer

        attr_accessor :Domain, :Edition, :SessionID

        def initialize(domain=nil, edition=nil, sessionid=nil)
          @Domain = domain
          @Edition = edition
          @SessionID = sessionid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Edition = params['Edition']
          @SessionID = params['SessionID']
        end
      end

      # DeleteSession返回参数结构体
      class DeleteSessionResponse < TencentCloud::Common::AbstractModel
        # @param Data: 结果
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

      # DeleteSpartaProtection请求参数结构体
      class DeleteSpartaProtectionRequest < TencentCloud::Common::AbstractModel
        # @param Domains: 域名列表
        # @type Domains: Array
        # @param InstanceID: 必填项。域名所属实例ID
        # @type InstanceID: String
        # @param Edition: 实例类型
        # @type Edition: String

        attr_accessor :Domains, :InstanceID, :Edition

        def initialize(domains=nil, instanceid=nil, edition=nil)
          @Domains = domains
          @InstanceID = instanceid
          @Edition = edition
        end

        def deserialize(params)
          @Domains = params['Domains']
          @InstanceID = params['InstanceID']
          @Edition = params['Edition']
        end
      end

      # DeleteSpartaProtection返回参数结构体
      class DeleteSpartaProtectionResponse < TencentCloud::Common::AbstractModel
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

      # DescribeAccessExports请求参数结构体
      class DescribeAccessExportsRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 客户要查询的日志主题ID，每个客户都有对应的一个主题
        # @type TopicId: String
        # @param Offset: 分页的偏移量，默认值为0
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100
        # @type Limit: Integer

        attr_accessor :TopicId, :Offset, :Limit

        def initialize(topicid=nil, offset=nil, limit=nil)
          @TopicId = topicid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeAccessExports返回参数结构体
      class DescribeAccessExportsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 日志导出ID。
        # @type TotalCount: Integer
        # @param Exports: 日志导出列表
        # @type Exports: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Exports, :RequestId

        def initialize(totalcount=nil, exports=nil, requestid=nil)
          @TotalCount = totalcount
          @Exports = exports
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Exports'].nil?
            @Exports = []
            params['Exports'].each do |i|
              exportaccessinfo_tmp = ExportAccessInfo.new
              exportaccessinfo_tmp.deserialize(i)
              @Exports << exportaccessinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAccessFastAnalysis请求参数结构体
      class DescribeAccessFastAnalysisRequest < TencentCloud::Common::AbstractModel
        # @param From: 要查询的日志的起始时间，Unix时间戳，单位ms
        # @type From: Integer
        # @param To: 要查询的日志的结束时间，Unix时间戳，单位ms
        # @type To: Integer
        # @param Query: 查询语句，语句长度最大为4096，由于本接口是分析接口，如果无过滤条件，必须传 * 表示匹配所有，参考CLS的分析统计语句的文档
        # @type Query: String
        # @param FieldName: 需要分析统计的字段名
        # @type FieldName: String
        # @param TopicId: 客户要查询的日志主题ID，每个客户都有对应的一个主题
        # @type TopicId: String
        # @param Sort: 排序字段,升序asc,降序desc，默认降序desc
        # @type Sort: String
        # @param Count: 返回的top数，默认返回top5
        # @type Count: Integer

        attr_accessor :From, :To, :Query, :FieldName, :TopicId, :Sort, :Count
        extend Gem::Deprecate
        deprecate :TopicId, :none, 2026, 12
        deprecate :TopicId=, :none, 2026, 12

        def initialize(from=nil, to=nil, query=nil, fieldname=nil, topicid=nil, sort=nil, count=nil)
          @From = from
          @To = to
          @Query = query
          @FieldName = fieldname
          @TopicId = topicid
          @Sort = sort
          @Count = count
        end

        def deserialize(params)
          @From = params['From']
          @To = params['To']
          @Query = params['Query']
          @FieldName = params['FieldName']
          @TopicId = params['TopicId']
          @Sort = params['Sort']
          @Count = params['Count']
        end
      end

      # DescribeAccessFastAnalysis返回参数结构体
      class DescribeAccessFastAnalysisResponse < TencentCloud::Common::AbstractModel
        # @param FieldValueRatioInfos: 注意：此字段可能返回 null，表示取不到有效值
        # @type FieldValueRatioInfos: Array
        # @param TotalCount: 日志条数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FieldValueRatioInfos, :TotalCount, :RequestId

        def initialize(fieldvalueratioinfos=nil, totalcount=nil, requestid=nil)
          @FieldValueRatioInfos = fieldvalueratioinfos
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['FieldValueRatioInfos'].nil?
            @FieldValueRatioInfos = []
            params['FieldValueRatioInfos'].each do |i|
              accessfieldvalueratioinfo_tmp = AccessFieldValueRatioInfo.new
              accessfieldvalueratioinfo_tmp.deserialize(i)
              @FieldValueRatioInfos << accessfieldvalueratioinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAccessHistogram请求参数结构体
      class DescribeAccessHistogramRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>老版本查询的日志主题ID，新版本传空字符串即可</p><p>可通过查询日志主题列表接口 DescribeTopics 获取或在控制台查看</p>
        # @type TopicId: String
        # @param From: <p>要查询的日志的起始时间，Unix时间戳，单位ms</p>
        # @type From: Integer
        # @param To: <p>要查询的日志的结束时间，Unix时间戳，单位ms</p>
        # @type To: Integer
        # @param Query: <p>查询语句，语句长度最大为4096</p>
        # @type Query: String
        # @param Interval: <p>柱状图间隔时间差，单位ms</p>
        # @type Interval: Integer

        attr_accessor :TopicId, :From, :To, :Query, :Interval

        def initialize(topicid=nil, from=nil, to=nil, query=nil, interval=nil)
          @TopicId = topicid
          @From = from
          @To = to
          @Query = query
          @Interval = interval
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @From = params['From']
          @To = params['To']
          @Query = params['Query']
          @Interval = params['Interval']
        end
      end

      # DescribeAccessHistogram返回参数结构体
      class DescribeAccessHistogramResponse < TencentCloud::Common::AbstractModel
        # @param Interval: <p>柱状图间隔时间差，单位ms</p>
        # @type Interval: Integer
        # @param TotalCount: <p>满足条件的日志条数</p>
        # @type TotalCount: Integer
        # @param HistogramInfos: <p>注意：此字段可能返回 null，表示取不到有效值</p>
        # @type HistogramInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Interval, :TotalCount, :HistogramInfos, :RequestId

        def initialize(interval=nil, totalcount=nil, histograminfos=nil, requestid=nil)
          @Interval = interval
          @TotalCount = totalcount
          @HistogramInfos = histograminfos
          @RequestId = requestid
        end

        def deserialize(params)
          @Interval = params['Interval']
          @TotalCount = params['TotalCount']
          unless params['HistogramInfos'].nil?
            @HistogramInfos = []
            params['HistogramInfos'].each do |i|
              accesshistogramitem_tmp = AccessHistogramItem.new
              accesshistogramitem_tmp.deserialize(i)
              @HistogramInfos << accesshistogramitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAccessIndex请求参数结构体
      class DescribeAccessIndexRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeAccessIndex返回参数结构体
      class DescribeAccessIndexResponse < TencentCloud::Common::AbstractModel
        # @param Status: 是否生效，true表示生效，false表示未生效
        # @type Status: Boolean
        # @param Rule: 索引配置信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Rule: :class:`Tencentcloud::Waf.v20180125.models.AccessRuleInfo`
        # @param ModifyTime: 索引修改时间，初始值为索引创建时间。
        # @type ModifyTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :Rule, :ModifyTime, :RequestId

        def initialize(status=nil, rule=nil, modifytime=nil, requestid=nil)
          @Status = status
          @Rule = rule
          @ModifyTime = modifytime
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          unless params['Rule'].nil?
            @Rule = AccessRuleInfo.new
            @Rule.deserialize(params['Rule'])
          end
          @ModifyTime = params['ModifyTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAfterPayInstances请求参数结构体
      class DescribeAfterPayInstancesRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Limit: 容量
        # @type Limit: Integer
        # @param Filters: 过滤数组
        # @type Filters: Array
        # @param FreeDelayFlag: 释放延期标识
        # @type FreeDelayFlag: Integer

        attr_accessor :Offset, :Limit, :Filters, :FreeDelayFlag

        def initialize(offset=nil, limit=nil, filters=nil, freedelayflag=nil)
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @FreeDelayFlag = freedelayflag
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
          @FreeDelayFlag = params['FreeDelayFlag']
        end
      end

      # DescribeAfterPayInstances返回参数结构体
      class DescribeAfterPayInstancesResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param Instances: 后付费实例列表（结构与 DescribeInstances 的 InstanceInfo 一致，全量返回实例字段含各类套餐包信息，额外填充 LLMTokenUsage）
        # @type Instances: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Instances, :RequestId

        def initialize(total=nil, instances=nil, requestid=nil)
          @Total = total
          @Instances = instances
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Instances'].nil?
            @Instances = []
            params['Instances'].each do |i|
              afterpayinstanceinfo_tmp = AfterPayInstanceInfo.new
              afterpayinstanceinfo_tmp.deserialize(i)
              @Instances << afterpayinstanceinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAntiFakeRules请求参数结构体
      class DescribeAntiFakeRulesRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Offset: 偏移
        # @type Offset: Integer
        # @param Limit: 容量
        # @type Limit: Integer
        # @param Filters: 过滤数组,name可以是如下的值： RuleID,ParamName,Url,Action,Method,Source,Status
        # @type Filters: Array
        # @param Order: asc或者desc
        # @type Order: String
        # @param By: 目前支持根据create_time、modify_time、id排序
        # @type By: String

        attr_accessor :Domain, :Offset, :Limit, :Filters, :Order, :By

        def initialize(domain=nil, offset=nil, limit=nil, filters=nil, order=nil, by=nil)
          @Domain = domain
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @Order = order
          @By = by
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
          @Order = params['Order']
          @By = params['By']
        end
      end

      # DescribeAntiFakeRules返回参数结构体
      class DescribeAntiFakeRulesResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param Data: 返回值
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Data, :RequestId

        def initialize(total=nil, data=nil, requestid=nil)
          @Total = total
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              cacheurlitems_tmp = CacheUrlItems.new
              cacheurlitems_tmp.deserialize(i)
              @Data << cacheurlitems_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAntiInfoLeakRules返回的规则元素中的具体的规则元素
      class DescribeAntiInfoLeakRulesStrategyItem < TencentCloud::Common::AbstractModel
        # @param Field: 字段
        # @type Field: String
        # @param CompareFunc: 条件
        # @type CompareFunc: String
        # @param Content: 内容
        # @type Content: String

        attr_accessor :Field, :CompareFunc, :Content

        def initialize(field=nil, comparefunc=nil, content=nil)
          @Field = field
          @CompareFunc = comparefunc
          @Content = content
        end

        def deserialize(params)
          @Field = params['Field']
          @CompareFunc = params['CompareFunc']
          @Content = params['Content']
        end
      end

      # DescribeAntiInfoLeakageRules请求参数结构体
      class DescribeAntiInfoLeakageRulesRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Offset: 翻页支持，读取偏移
        # @type Offset: Integer
        # @param Limit: 翻页支持，读取长度限制
        # @type Limit: Integer
        # @param Order: 排序方式，asc或者desc
        # @type Order: String
        # @param Filters: 过滤器,可以允许如下的值：
        # RuleId,Match_field,Name,Action,Status
        # @type Filters: Array

        attr_accessor :Domain, :Offset, :Limit, :Order, :Filters

        def initialize(domain=nil, offset=nil, limit=nil, order=nil, filters=nil)
          @Domain = domain
          @Offset = offset
          @Limit = limit
          @Order = order
          @Filters = filters
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Order = params['Order']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
        end
      end

      # DescribeAntiInfoLeakageRules返回参数结构体
      class DescribeAntiInfoLeakageRulesResponse < TencentCloud::Common::AbstractModel
        # @param Total: 记录条数
        # @type Total: Integer
        # @param RuleList: 规则列表
        # @type RuleList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :RuleList, :RequestId

        def initialize(total=nil, rulelist=nil, requestid=nil)
          @Total = total
          @RuleList = rulelist
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['RuleList'].nil?
            @RuleList = []
            params['RuleList'].each do |i|
              describeantileakageitem_tmp = DescribeAntiLeakageItem.new
              describeantileakageitem_tmp.deserialize(i)
              @RuleList << describeantileakageitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 出参
      class DescribeAntiLeakageItem < TencentCloud::Common::AbstractModel
        # @param RuleId: 规则ID
        # @type RuleId: Integer
        # @param Name: 名称
        # @type Name: String
        # @param Status: 状态值
        # @type Status: Integer
        # @param Action: 动作
        # @type Action: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param Strategies: 匹配条件
        # @type Strategies: Array
        # @param Uri: 匹配的URL
        # @type Uri: String
        # @param ModifyTime: 修改时间
        # @type ModifyTime: String

        attr_accessor :RuleId, :Name, :Status, :Action, :CreateTime, :Strategies, :Uri, :ModifyTime

        def initialize(ruleid=nil, name=nil, status=nil, action=nil, createtime=nil, strategies=nil, uri=nil, modifytime=nil)
          @RuleId = ruleid
          @Name = name
          @Status = status
          @Action = action
          @CreateTime = createtime
          @Strategies = strategies
          @Uri = uri
          @ModifyTime = modifytime
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @Name = params['Name']
          @Status = params['Status']
          @Action = params['Action']
          @CreateTime = params['CreateTime']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              describeantiinfoleakrulesstrategyitem_tmp = DescribeAntiInfoLeakRulesStrategyItem.new
              describeantiinfoleakrulesstrategyitem_tmp.deserialize(i)
              @Strategies << describeantiinfoleakrulesstrategyitem_tmp
            end
          end
          @Uri = params['Uri']
          @ModifyTime = params['ModifyTime']
        end
      end

      # DescribeApiAggregateTopN请求参数结构体
      class DescribeApiAggregateTopNRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param TopN: 需要的Top数，默认5， 最大值100
        # @type TopN: Integer
        # @param StartTs: 开始时间
        # @type StartTs: Integer
        # @param EndTs: 结束时间
        # @type EndTs: Integer
        # @param Dimension: 需要查询TOP的维度名
        # @type Dimension: String
        # @param Filters: 过滤条件
        # @type Filters: Array
        # @param GlobalFlag: 是否查询全域名的三个特殊图标
        # @type GlobalFlag: Boolean

        attr_accessor :Domain, :TopN, :StartTs, :EndTs, :Dimension, :Filters, :GlobalFlag

        def initialize(domain=nil, topn=nil, startts=nil, endts=nil, dimension=nil, filters=nil, globalflag=nil)
          @Domain = domain
          @TopN = topn
          @StartTs = startts
          @EndTs = endts
          @Dimension = dimension
          @Filters = filters
          @GlobalFlag = globalflag
        end

        def deserialize(params)
          @Domain = params['Domain']
          @TopN = params['TopN']
          @StartTs = params['StartTs']
          @EndTs = params['EndTs']
          @Dimension = params['Dimension']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              botdatafilter_tmp = BotDataFilter.new
              botdatafilter_tmp.deserialize(i)
              @Filters << botdatafilter_tmp
            end
          end
          @GlobalFlag = params['GlobalFlag']
        end
      end

      # DescribeApiAggregateTopN返回参数结构体
      class DescribeApiAggregateTopNResponse < TencentCloud::Common::AbstractModel
        # @param Data: topN结果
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
              bottopitem_tmp = BotTopItem.new
              bottopitem_tmp.deserialize(i)
              @Data << bottopitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeApiDetail请求参数结构体
      class DescribeApiDetailRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param ApiName: Api名称
        # @type ApiName: String
        # @param Method: 请求方法
        # @type Method: String
        # @param IsSensitive: 是否仅查询敏感的，1表示查询，0表示不查询
        # @type IsSensitive: Integer
        # @param IsPan: 是否仅查询泛化的，1表示查询，0表示不查询
        # @type IsPan: Integer

        attr_accessor :Domain, :ApiName, :Method, :IsSensitive, :IsPan

        def initialize(domain=nil, apiname=nil, method=nil, issensitive=nil, ispan=nil)
          @Domain = domain
          @ApiName = apiname
          @Method = method
          @IsSensitive = issensitive
          @IsPan = ispan
        end

        def deserialize(params)
          @Domain = params['Domain']
          @ApiName = params['ApiName']
          @Method = params['Method']
          @IsSensitive = params['IsSensitive']
          @IsPan = params['IsPan']
        end
      end

      # DescribeApiDetail返回参数结构体
      class DescribeApiDetailResponse < TencentCloud::Common::AbstractModel
        # @param Log: 请求样例，json字符串格式
        # @type Log: String
        # @param FullReqLog: 完整请求样例
        # @type FullReqLog: String
        # @param ParameterList: 请求参数样例列表
        # @type ParameterList: Array
        # @param Scene: 当前场景标签
        # @type Scene: String
        # @param SensitiveFields: 敏感字段
        # @type SensitiveFields: Array
        # @param IsActive: 7天内是否活跃
        # @type IsActive: Boolean
        # @param IpCount: 访问ip数
        # @type IpCount: Integer
        # @param RegionCount: 访问地域数量
        # @type RegionCount: Integer
        # @param EventCount: 关联事件数
        # @type EventCount: Integer
        # @param SensitiveCount: 涉敏数据条数
        # @type SensitiveCount: Integer
        # @param Level: 风险等级
        # @type Level: Integer
        # @param RspLog: 响应体
        # @type RspLog: String
        # @param MaxQPS: 昨日访问峰值QPS
        # @type MaxQPS: Integer
        # @param ApiDetailSampleHistory: 历史样例
        # @type ApiDetailSampleHistory: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Log, :FullReqLog, :ParameterList, :Scene, :SensitiveFields, :IsActive, :IpCount, :RegionCount, :EventCount, :SensitiveCount, :Level, :RspLog, :MaxQPS, :ApiDetailSampleHistory, :RequestId

        def initialize(log=nil, fullreqlog=nil, parameterlist=nil, scene=nil, sensitivefields=nil, isactive=nil, ipcount=nil, regioncount=nil, eventcount=nil, sensitivecount=nil, level=nil, rsplog=nil, maxqps=nil, apidetailsamplehistory=nil, requestid=nil)
          @Log = log
          @FullReqLog = fullreqlog
          @ParameterList = parameterlist
          @Scene = scene
          @SensitiveFields = sensitivefields
          @IsActive = isactive
          @IpCount = ipcount
          @RegionCount = regioncount
          @EventCount = eventcount
          @SensitiveCount = sensitivecount
          @Level = level
          @RspLog = rsplog
          @MaxQPS = maxqps
          @ApiDetailSampleHistory = apidetailsamplehistory
          @RequestId = requestid
        end

        def deserialize(params)
          @Log = params['Log']
          @FullReqLog = params['FullReqLog']
          unless params['ParameterList'].nil?
            @ParameterList = []
            params['ParameterList'].each do |i|
              apiparametertype_tmp = ApiParameterType.new
              apiparametertype_tmp.deserialize(i)
              @ParameterList << apiparametertype_tmp
            end
          end
          @Scene = params['Scene']
          @SensitiveFields = params['SensitiveFields']
          @IsActive = params['IsActive']
          @IpCount = params['IpCount']
          @RegionCount = params['RegionCount']
          @EventCount = params['EventCount']
          @SensitiveCount = params['SensitiveCount']
          @Level = params['Level']
          @RspLog = params['RspLog']
          @MaxQPS = params['MaxQPS']
          unless params['ApiDetailSampleHistory'].nil?
            @ApiDetailSampleHistory = []
            params['ApiDetailSampleHistory'].each do |i|
              apidetailsamplehistory_tmp = ApiDetailSampleHistory.new
              apidetailsamplehistory_tmp.deserialize(i)
              @ApiDetailSampleHistory << apidetailsamplehistory_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeApiListVersionTwo请求参数结构体
      class DescribeApiListVersionTwoRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param PageIndex: 页面索引，第几页
        # @type PageIndex: Integer
        # @param PageSize: 页面大小
        # @type PageSize: Integer
        # @param Filters: 过滤条件
        # @type Filters: Array
        # @param Sort: 排序方法，1 升序，-1 降序
        # @type Sort: Array
        # @param NeedTotalCount: 是否进行总数查询
        # @type NeedTotalCount: Boolean
        # @param StartTs: 查询开始时间
        # @type StartTs: Integer
        # @param EndTs: 查询结束时间
        # @type EndTs: Integer

        attr_accessor :Domain, :PageIndex, :PageSize, :Filters, :Sort, :NeedTotalCount, :StartTs, :EndTs

        def initialize(domain=nil, pageindex=nil, pagesize=nil, filters=nil, sort=nil, needtotalcount=nil, startts=nil, endts=nil)
          @Domain = domain
          @PageIndex = pageindex
          @PageSize = pagesize
          @Filters = filters
          @Sort = sort
          @NeedTotalCount = needtotalcount
          @StartTs = startts
          @EndTs = endts
        end

        def deserialize(params)
          @Domain = params['Domain']
          @PageIndex = params['PageIndex']
          @PageSize = params['PageSize']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              apidatafilter_tmp = ApiDataFilter.new
              apidatafilter_tmp.deserialize(i)
              @Filters << apidatafilter_tmp
            end
          end
          @Sort = params['Sort']
          @NeedTotalCount = params['NeedTotalCount']
          @StartTs = params['StartTs']
          @EndTs = params['EndTs']
        end
      end

      # DescribeApiListVersionTwo返回参数结构体
      class DescribeApiListVersionTwoResponse < TencentCloud::Common::AbstractModel
        # @param Data: api资产列表
        # @type Data: Array
        # @param Total: 总数
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Total, :RequestId

        def initialize(data=nil, total=nil, requestid=nil)
          @Data = data
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              apiasset_tmp = ApiAsset.new
              apiasset_tmp.deserialize(i)
              @Data << apiasset_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeApiSecEventDetail请求参数结构体
      class DescribeApiSecEventDetailRequest < TencentCloud::Common::AbstractModel
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param EventId: <p>API安全事件ID</p>
        # @type EventId: String

        attr_accessor :Domain, :EventId

        def initialize(domain=nil, eventid=nil)
          @Domain = domain
          @EventId = eventid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @EventId = params['EventId']
        end
      end

      # DescribeApiSecEventDetail返回参数结构体
      class DescribeApiSecEventDetailResponse < TencentCloud::Common::AbstractModel
        # @param Description: <p>事件描述信息</p>
        # @type Description: String
        # @param EventInfo: <p>事件基本信息</p>
        # @type EventInfo: :class:`Tencentcloud::Waf.v20180125.models.ApiEvent`
        # @param AttackSource: <p>攻击源详情</p>
        # @type AttackSource: Array
        # @param ChangeHistory: <p>变更历史</p>
        # @type ChangeHistory: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Description, :EventInfo, :AttackSource, :ChangeHistory, :RequestId

        def initialize(description=nil, eventinfo=nil, attacksource=nil, changehistory=nil, requestid=nil)
          @Description = description
          @EventInfo = eventinfo
          @AttackSource = attacksource
          @ChangeHistory = changehistory
          @RequestId = requestid
        end

        def deserialize(params)
          @Description = params['Description']
          unless params['EventInfo'].nil?
            @EventInfo = ApiEvent.new
            @EventInfo.deserialize(params['EventInfo'])
          end
          unless params['AttackSource'].nil?
            @AttackSource = []
            params['AttackSource'].each do |i|
              apisecattacksource_tmp = ApiSecAttackSource.new
              apisecattacksource_tmp.deserialize(i)
              @AttackSource << apisecattacksource_tmp
            end
          end
          unless params['ChangeHistory'].nil?
            @ChangeHistory = []
            params['ChangeHistory'].each do |i|
              apiseceventchange_tmp = ApiSecEventChange.new
              apiseceventchange_tmp.deserialize(i)
              @ChangeHistory << apiseceventchange_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeApiSecEventList请求参数结构体
      class DescribeApiSecEventListRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param NeedTotalCount: 是否查询数量，默认不查询，为true则进行查询
        # @type NeedTotalCount: Boolean
        # @param Filters: 过滤条件
        # @type Filters: Array
        # @param PageIndex: 查询当前的页
        # @type PageIndex: Integer
        # @param PageSize: 每一页显示多少条数据
        # @type PageSize: Integer
        # @param Sort: 排序，第一个元素为排序的key，第二个元素为排序规则，其中1 为升序排列，而-1 是用于降序排列
        # @type Sort: Array
        # @param StartTs: 查询开始时间
        # @type StartTs: Integer
        # @param EndTs: 查询结束时间
        # @type EndTs: Integer

        attr_accessor :Domain, :NeedTotalCount, :Filters, :PageIndex, :PageSize, :Sort, :StartTs, :EndTs

        def initialize(domain=nil, needtotalcount=nil, filters=nil, pageindex=nil, pagesize=nil, sort=nil, startts=nil, endts=nil)
          @Domain = domain
          @NeedTotalCount = needtotalcount
          @Filters = filters
          @PageIndex = pageindex
          @PageSize = pagesize
          @Sort = sort
          @StartTs = startts
          @EndTs = endts
        end

        def deserialize(params)
          @Domain = params['Domain']
          @NeedTotalCount = params['NeedTotalCount']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              apidatafilter_tmp = ApiDataFilter.new
              apidatafilter_tmp.deserialize(i)
              @Filters << apidatafilter_tmp
            end
          end
          @PageIndex = params['PageIndex']
          @PageSize = params['PageSize']
          @Sort = params['Sort']
          @StartTs = params['StartTs']
          @EndTs = params['EndTs']
        end
      end

      # DescribeApiSecEventList返回参数结构体
      class DescribeApiSecEventListResponse < TencentCloud::Common::AbstractModel
        # @param Data: 事件列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array
        # @param Total: 事件总数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Total, :RequestId

        def initialize(data=nil, total=nil, requestid=nil)
          @Data = data
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              apievent_tmp = ApiEvent.new
              apievent_tmp.deserialize(i)
              @Data << apievent_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeApiSecSensitiveRuleList请求参数结构体
      class DescribeApiSecSensitiveRuleListRequest < TencentCloud::Common::AbstractModel
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param IsQueryApiExtractRule: <p>是否查询api提取规则策略，true表示查询</p>
        # @type IsQueryApiExtractRule: Boolean
        # @param IsQueryApiPrivilegeRule: <p>是否查询api鉴权规则</p>
        # @type IsQueryApiPrivilegeRule: Boolean
        # @param IsQueryApiSceneRule: <p>是否查询api场景规则</p>
        # @type IsQueryApiSceneRule: Boolean
        # @param RuleName: <p>查询鉴权配置的时候，该rule只返回鉴权配置的规则</p>
        # @type RuleName: String
        # @param IsQueryApiCustomEventRule: <p>是否查询api自定义事件规则</p>
        # @type IsQueryApiCustomEventRule: Boolean
        # @param IsQueryApiExcludeRule: <p>是否查询无效api排除策略</p>
        # @type IsQueryApiExcludeRule: Boolean
        # @param IsQueryApiSensitiveWhiteRule: <p>是否查询敏感数据加白规则</p>
        # @type IsQueryApiSensitiveWhiteRule: Boolean

        attr_accessor :Domain, :IsQueryApiExtractRule, :IsQueryApiPrivilegeRule, :IsQueryApiSceneRule, :RuleName, :IsQueryApiCustomEventRule, :IsQueryApiExcludeRule, :IsQueryApiSensitiveWhiteRule

        def initialize(domain=nil, isqueryapiextractrule=nil, isqueryapiprivilegerule=nil, isqueryapiscenerule=nil, rulename=nil, isqueryapicustomeventrule=nil, isqueryapiexcluderule=nil, isqueryapisensitivewhiterule=nil)
          @Domain = domain
          @IsQueryApiExtractRule = isqueryapiextractrule
          @IsQueryApiPrivilegeRule = isqueryapiprivilegerule
          @IsQueryApiSceneRule = isqueryapiscenerule
          @RuleName = rulename
          @IsQueryApiCustomEventRule = isqueryapicustomeventrule
          @IsQueryApiExcludeRule = isqueryapiexcluderule
          @IsQueryApiSensitiveWhiteRule = isqueryapisensitivewhiterule
        end

        def deserialize(params)
          @Domain = params['Domain']
          @IsQueryApiExtractRule = params['IsQueryApiExtractRule']
          @IsQueryApiPrivilegeRule = params['IsQueryApiPrivilegeRule']
          @IsQueryApiSceneRule = params['IsQueryApiSceneRule']
          @RuleName = params['RuleName']
          @IsQueryApiCustomEventRule = params['IsQueryApiCustomEventRule']
          @IsQueryApiExcludeRule = params['IsQueryApiExcludeRule']
          @IsQueryApiSensitiveWhiteRule = params['IsQueryApiSensitiveWhiteRule']
        end
      end

      # DescribeApiSecSensitiveRuleList返回参数结构体
      class DescribeApiSecSensitiveRuleListResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>api敏感规则列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array
        # @param Total: <p>规则数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: Integer
        # @param Status: <p>自定义敏感检测规则总开关</p>
        # @type Status: Integer
        # @param RuleNameList: <p>非内置规则的rulename列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RuleNameList: Array
        # @param ApiExtractRule: <p>api提取规则列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ApiExtractRule: Array
        # @param ApiSecPrivilegeRule: <p>api鉴权规则列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ApiSecPrivilegeRule: Array
        # @param ApiSecSceneRule: <p>api场景规则列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ApiSecSceneRule: Array
        # @param ApiSecCustomEventRule: <p>自定义事件规则</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ApiSecCustomEventRule: Array
        # @param ApiExcludeRule: <p>无效api排除规则列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ApiExcludeRule: Array
        # @param ApiSecSensitiveWhiteRule: <p>敏感数据加白规则列表</p>
        # @type ApiSecSensitiveWhiteRule: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Total, :Status, :RuleNameList, :ApiExtractRule, :ApiSecPrivilegeRule, :ApiSecSceneRule, :ApiSecCustomEventRule, :ApiExcludeRule, :ApiSecSensitiveWhiteRule, :RequestId

        def initialize(data=nil, total=nil, status=nil, rulenamelist=nil, apiextractrule=nil, apisecprivilegerule=nil, apisecscenerule=nil, apiseccustomeventrule=nil, apiexcluderule=nil, apisecsensitivewhiterule=nil, requestid=nil)
          @Data = data
          @Total = total
          @Status = status
          @RuleNameList = rulenamelist
          @ApiExtractRule = apiextractrule
          @ApiSecPrivilegeRule = apisecprivilegerule
          @ApiSecSceneRule = apisecscenerule
          @ApiSecCustomEventRule = apiseccustomeventrule
          @ApiExcludeRule = apiexcluderule
          @ApiSecSensitiveWhiteRule = apisecsensitivewhiterule
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              apisecsensitiverule_tmp = ApiSecSensitiveRule.new
              apisecsensitiverule_tmp.deserialize(i)
              @Data << apisecsensitiverule_tmp
            end
          end
          @Total = params['Total']
          @Status = params['Status']
          @RuleNameList = params['RuleNameList']
          unless params['ApiExtractRule'].nil?
            @ApiExtractRule = []
            params['ApiExtractRule'].each do |i|
              apisecextractrule_tmp = ApiSecExtractRule.new
              apisecextractrule_tmp.deserialize(i)
              @ApiExtractRule << apisecextractrule_tmp
            end
          end
          unless params['ApiSecPrivilegeRule'].nil?
            @ApiSecPrivilegeRule = []
            params['ApiSecPrivilegeRule'].each do |i|
              apisecprivilegerule_tmp = ApiSecPrivilegeRule.new
              apisecprivilegerule_tmp.deserialize(i)
              @ApiSecPrivilegeRule << apisecprivilegerule_tmp
            end
          end
          unless params['ApiSecSceneRule'].nil?
            @ApiSecSceneRule = []
            params['ApiSecSceneRule'].each do |i|
              apisecscenerule_tmp = ApiSecSceneRule.new
              apisecscenerule_tmp.deserialize(i)
              @ApiSecSceneRule << apisecscenerule_tmp
            end
          end
          unless params['ApiSecCustomEventRule'].nil?
            @ApiSecCustomEventRule = []
            params['ApiSecCustomEventRule'].each do |i|
              apiseccustomeventrule_tmp = ApiSecCustomEventRule.new
              apiseccustomeventrule_tmp.deserialize(i)
              @ApiSecCustomEventRule << apiseccustomeventrule_tmp
            end
          end
          unless params['ApiExcludeRule'].nil?
            @ApiExcludeRule = []
            params['ApiExcludeRule'].each do |i|
              apisecexcluderule_tmp = ApiSecExcludeRule.new
              apisecexcluderule_tmp.deserialize(i)
              @ApiExcludeRule << apisecexcluderule_tmp
            end
          end
          unless params['ApiSecSensitiveWhiteRule'].nil?
            @ApiSecSensitiveWhiteRule = []
            params['ApiSecSensitiveWhiteRule'].each do |i|
              apisecsensitivewhiterule_tmp = ApiSecSensitiveWhiteRule.new
              apisecsensitivewhiterule_tmp.deserialize(i)
              @ApiSecSensitiveWhiteRule << apisecsensitivewhiterule_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAreaBanAreas请求参数结构体
      class DescribeAreaBanAreasRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要查询的域名
        # @type Domain: String

        attr_accessor :Domain

        def initialize(domain=nil)
          @Domain = domain
        end

        def deserialize(params)
          @Domain = params['Domain']
        end
      end

      # DescribeAreaBanAreas返回参数结构体
      class DescribeAreaBanAreasResponse < TencentCloud::Common::AbstractModel
        # @param Data: 回包内容
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.DescribeAreaBanAreasRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeAreaBanAreasRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAreaBanAreas接口的回包
      class DescribeAreaBanAreasRsp < TencentCloud::Common::AbstractModel
        # @param Status: 状态 "0"：未开启地域封禁 "1"：开启地域封禁
        # @type Status: String
        # @param Source: 数据来源 custom-自定义(默认)、batch-批量防护
        # @type Source: String
        # @param Areas: 字符串数据，配置的地域列表
        # @type Areas: Array
        # @param JobType: 定时任务类型
        # @type JobType: String
        # @param JobDateTime: 定时任务详细配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param CronType: 周期任务配置
        # @type CronType: String

        attr_accessor :Status, :Source, :Areas, :JobType, :JobDateTime, :CronType

        def initialize(status=nil, source=nil, areas=nil, jobtype=nil, jobdatetime=nil, crontype=nil)
          @Status = status
          @Source = source
          @Areas = areas
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @CronType = crontype
        end

        def deserialize(params)
          @Status = params['Status']
          @Source = params['Source']
          @Areas = params['Areas']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @CronType = params['CronType']
        end
      end

      # DescribeAreaBanRule请求参数结构体
      class DescribeAreaBanRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要查询的域名
        # @type Domain: String

        attr_accessor :Domain

        def initialize(domain=nil)
          @Domain = domain
        end

        def deserialize(params)
          @Domain = params['Domain']
        end
      end

      # DescribeAreaBanRule返回参数结构体
      class DescribeAreaBanRuleResponse < TencentCloud::Common::AbstractModel
        # @param Data: 规则内容
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.AreaBanRule`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = AreaBanRule.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAreaBanSupportAreas请求参数结构体
      class DescribeAreaBanSupportAreasRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeAreaBanSupportAreas返回参数结构体
      class DescribeAreaBanSupportAreasResponse < TencentCloud::Common::AbstractModel
        # @param Data: 地域封禁的地域列表，要解析成json后使用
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

      # DescribeAttackOverview请求参数结构体
      class DescribeAttackOverviewRequest < TencentCloud::Common::AbstractModel
        # @param FromTime: 查询开始时间
        # @type FromTime: String
        # @param ToTime: 查询结束时间
        # @type ToTime: String
        # @param Appid: 客户的Appid
        # @type Appid: Integer
        # @param Domain: 被查询的域名
        # @type Domain: String
        # @param Edition: 只有两个值有效，sparta-waf，clb-waf，不传则不过滤
        # @type Edition: String
        # @param InstanceID: WAF实例ID，不传则不过滤
        # @type InstanceID: String

        attr_accessor :FromTime, :ToTime, :Appid, :Domain, :Edition, :InstanceID

        def initialize(fromtime=nil, totime=nil, appid=nil, domain=nil, edition=nil, instanceid=nil)
          @FromTime = fromtime
          @ToTime = totime
          @Appid = appid
          @Domain = domain
          @Edition = edition
          @InstanceID = instanceid
        end

        def deserialize(params)
          @FromTime = params['FromTime']
          @ToTime = params['ToTime']
          @Appid = params['Appid']
          @Domain = params['Domain']
          @Edition = params['Edition']
          @InstanceID = params['InstanceID']
        end
      end

      # DescribeAttackOverview返回参数结构体
      class DescribeAttackOverviewResponse < TencentCloud::Common::AbstractModel
        # @param AccessCount: 访问请求总数
        # @type AccessCount: Integer
        # @param AttackCount: Web攻击总数
        # @type AttackCount: Integer
        # @param ACLCount: 访问控制总数
        # @type ACLCount: Integer
        # @param CCCount: CC攻击总数
        # @type CCCount: Integer
        # @param BotCount: Bot攻击总数
        # @type BotCount: Integer
        # @param ApiAssetsCount: api资产总数
        # @type ApiAssetsCount: Integer
        # @param ApiRiskEventCount: api风险事件数量
        # @type ApiRiskEventCount: Integer
        # @param IPBlackCount: 黑名单总数
        # @type IPBlackCount: Integer
        # @param TamperCount: 防篡改总数
        # @type TamperCount: Integer
        # @param LeakCount: 信息泄露总数
        # @type LeakCount: Integer
        # @param ApiRiskEventCircleCount: API风险事件周环比
        # @type ApiRiskEventCircleCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AccessCount, :AttackCount, :ACLCount, :CCCount, :BotCount, :ApiAssetsCount, :ApiRiskEventCount, :IPBlackCount, :TamperCount, :LeakCount, :ApiRiskEventCircleCount, :RequestId

        def initialize(accesscount=nil, attackcount=nil, aclcount=nil, cccount=nil, botcount=nil, apiassetscount=nil, apiriskeventcount=nil, ipblackcount=nil, tampercount=nil, leakcount=nil, apiriskeventcirclecount=nil, requestid=nil)
          @AccessCount = accesscount
          @AttackCount = attackcount
          @ACLCount = aclcount
          @CCCount = cccount
          @BotCount = botcount
          @ApiAssetsCount = apiassetscount
          @ApiRiskEventCount = apiriskeventcount
          @IPBlackCount = ipblackcount
          @TamperCount = tampercount
          @LeakCount = leakcount
          @ApiRiskEventCircleCount = apiriskeventcirclecount
          @RequestId = requestid
        end

        def deserialize(params)
          @AccessCount = params['AccessCount']
          @AttackCount = params['AttackCount']
          @ACLCount = params['ACLCount']
          @CCCount = params['CCCount']
          @BotCount = params['BotCount']
          @ApiAssetsCount = params['ApiAssetsCount']
          @ApiRiskEventCount = params['ApiRiskEventCount']
          @IPBlackCount = params['IPBlackCount']
          @TamperCount = params['TamperCount']
          @LeakCount = params['LeakCount']
          @ApiRiskEventCircleCount = params['ApiRiskEventCircleCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAttackType请求参数结构体
      class DescribeAttackTypeRequest < TencentCloud::Common::AbstractModel
        # @param FromTime: 起始时间
        # @type FromTime: String
        # @param ToTime: 结束时间
        # @type ToTime: String
        # @param Host: 兼容Host，逐步淘汰Host字段
        # @type Host: String
        # @param Edition: 只有两个值有效，sparta-waf，clb-waf，不传则不过滤
        # @type Edition: String
        # @param InstanceID: WAF实例ID，不传则不过滤
        # @type InstanceID: String
        # @param Domain: 域名过滤，不传则不过滤，用于替代Host字段，逐步淘汰Host
        # @type Domain: String

        attr_accessor :FromTime, :ToTime, :Host, :Edition, :InstanceID, :Domain

        def initialize(fromtime=nil, totime=nil, host=nil, edition=nil, instanceid=nil, domain=nil)
          @FromTime = fromtime
          @ToTime = totime
          @Host = host
          @Edition = edition
          @InstanceID = instanceid
          @Domain = domain
        end

        def deserialize(params)
          @FromTime = params['FromTime']
          @ToTime = params['ToTime']
          @Host = params['Host']
          @Edition = params['Edition']
          @InstanceID = params['InstanceID']
          @Domain = params['Domain']
        end
      end

      # DescribeAttackType返回参数结构体
      class DescribeAttackTypeResponse < TencentCloud::Common::AbstractModel
        # @param Piechart: 数量
        # @type Piechart: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Piechart, :RequestId

        def initialize(piechart=nil, requestid=nil)
          @Piechart = piechart
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Piechart'].nil?
            @Piechart = []
            params['Piechart'].each do |i|
              piechartitem_tmp = PiechartItem.new
              piechartitem_tmp.deserialize(i)
              @Piechart << piechartitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAttackWhiteRule请求参数结构体
      class DescribeAttackWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要查询的域名
        # @type Domain: String
        # @param Offset: 分页
        # @type Offset: Integer
        # @param Limit: 每页容量
        # @type Limit: Integer
        # @param By: 排序的字段，支持user_id, signature_id, modify_time
        # @type By: String
        # @param Order: 排序方式
        # @type Order: String
        # @param Filters: 筛选条件，支持SignatureId, MatchContent
        # @type Filters: Array

        attr_accessor :Domain, :Offset, :Limit, :By, :Order, :Filters

        def initialize(domain=nil, offset=nil, limit=nil, by=nil, order=nil, filters=nil)
          @Domain = domain
          @Offset = offset
          @Limit = limit
          @By = by
          @Order = order
          @Filters = filters
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @By = params['By']
          @Order = params['Order']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
        end
      end

      # DescribeAttackWhiteRule返回参数结构体
      class DescribeAttackWhiteRuleResponse < TencentCloud::Common::AbstractModel
        # @param Total: 规则总数
        # @type Total: Integer
        # @param List: 规则白名单列表
        # @type List: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :List, :RequestId

        def initialize(total=nil, list=nil, requestid=nil)
          @Total = total
          @List = list
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              userwhiterule_tmp = UserWhiteRule.new
              userwhiterule_tmp.deserialize(i)
              @List << userwhiterule_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAutoDenyIP请求参数结构体
      class DescribeAutoDenyIPRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Ip: 查询IP自动封禁状态
        # @type Ip: String
        # @param Count: 计数标识
        # @type Count: Integer
        # @param Category: 类别
        # @type Category: String
        # @param VtsMin: 有效时间最小时间戳
        # @type VtsMin: Integer
        # @param VtsMax: 有效时间最大时间戳
        # @type VtsMax: Integer
        # @param CtsMin: 创建时间最小时间戳
        # @type CtsMin: Integer
        # @param CtsMax: 创建时间最大时间戳
        # @type CtsMax: Integer
        # @param Skip: 偏移量
        # @type Skip: Integer
        # @param Limit: 限制条数
        # @type Limit: Integer
        # @param Name: 策略名字
        # @type Name: String
        # @param Sort: 排序参数
        # @type Sort: String

        attr_accessor :Domain, :Ip, :Count, :Category, :VtsMin, :VtsMax, :CtsMin, :CtsMax, :Skip, :Limit, :Name, :Sort

        def initialize(domain=nil, ip=nil, count=nil, category=nil, vtsmin=nil, vtsmax=nil, ctsmin=nil, ctsmax=nil, skip=nil, limit=nil, name=nil, sort=nil)
          @Domain = domain
          @Ip = ip
          @Count = count
          @Category = category
          @VtsMin = vtsmin
          @VtsMax = vtsmax
          @CtsMin = ctsmin
          @CtsMax = ctsmax
          @Skip = skip
          @Limit = limit
          @Name = name
          @Sort = sort
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Ip = params['Ip']
          @Count = params['Count']
          @Category = params['Category']
          @VtsMin = params['VtsMin']
          @VtsMax = params['VtsMax']
          @CtsMin = params['CtsMin']
          @CtsMax = params['CtsMax']
          @Skip = params['Skip']
          @Limit = params['Limit']
          @Name = params['Name']
          @Sort = params['Sort']
        end
      end

      # DescribeAutoDenyIP返回参数结构体
      class DescribeAutoDenyIPResponse < TencentCloud::Common::AbstractModel
        # @param Data: 查询IP封禁状态返回结果
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.IpHitItemsData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = IpHitItemsData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBatchCustomRuleList请求参数结构体
      class DescribeBatchCustomRuleListRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Limit: 页尺寸
        # @type Limit: Integer
        # @param By: 排序字段
        # "update_time"-更新时间、"expire_time"-过期时间、"sort_id"-优先级、"id"-规则Id、"create_time"-创建时间
        # @type By: String
        # @param Order: 排序类型
        # desc-降序、asc-升序
        # @type Order: String
        # @param DataType: 数据类型 "custom-rule"-自定义规则、"custom-white-rule"-精准白名单
        # @type DataType: String
        # @param Filters: 筛选列表
        # @type Filters: Array

        attr_accessor :Offset, :Limit, :By, :Order, :DataType, :Filters

        def initialize(offset=nil, limit=nil, by=nil, order=nil, datatype=nil, filters=nil)
          @Offset = offset
          @Limit = limit
          @By = by
          @Order = order
          @DataType = datatype
          @Filters = filters
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @By = params['By']
          @Order = params['Order']
          @DataType = params['DataType']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
        end
      end

      # DescribeBatchCustomRuleList返回参数结构体
      class DescribeBatchCustomRuleListResponse < TencentCloud::Common::AbstractModel
        # @param Data: 批量自定义规则列表数据
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.BatchCustomRuleListData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = BatchCustomRuleListData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBatchCustomWhiteRules请求参数结构体
      class DescribeBatchCustomWhiteRulesRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 偏移量，默认为0
        # @type Offset: Integer
        # @param Limit: 页尺寸，默认为10
        # @type Limit: Integer
        # @param By: 排序字段"modify_time"-更新时间、"sort_id"-优先级、"id"-规则Id、"create_time"-创建时间，默认为update_time
        # @type By: String
        # @param Order: 排序类型desc-降序、asc-升序，默认为desc
        # @type Order: String
        # @param Filters: 筛选列表，支持按照 ID：规则RuleId、Domain：生效的域名、Name：规则名称来筛选、ValidStatus：生效状态、Status：开关状态、TimerType：生效方式
        # @type Filters: Array

        attr_accessor :Offset, :Limit, :By, :Order, :Filters

        def initialize(offset=nil, limit=nil, by=nil, order=nil, filters=nil)
          @Offset = offset
          @Limit = limit
          @By = by
          @Order = order
          @Filters = filters
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @By = params['By']
          @Order = params['Order']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
        end
      end

      # DescribeBatchCustomWhiteRules返回参数结构体
      class DescribeBatchCustomWhiteRulesResponse < TencentCloud::Common::AbstractModel
        # @param Data: 批量规则列表
        # @type Data: Array
        # @param Total: 总数
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Total, :RequestId

        def initialize(data=nil, total=nil, requestid=nil)
          @Data = data
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              batchcustomwhiterule_tmp = BatchCustomWhiteRule.new
              batchcustomwhiterule_tmp.deserialize(i)
              @Data << batchcustomwhiterule_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBatchIpAccessControl请求参数结构体
      class DescribeBatchIpAccessControlRequest < TencentCloud::Common::AbstractModel
        # @param Filters: 筛选条件，支持 ActionType（可选的值为40：白名单，42：黑名单），ValidStatus（可选的值0：全部，1：生效，2：过期），Ip，Domains（域名列表），GroupId（防护对象组ID），GroupName（防护对象组名），RuleId（规则ID），TimerType（生效方式，1：永久生效，2：定时生效，3：按周周期生效，4：按月周期生效）
        # @type Filters: Array
        # @param OffSet: 偏移
        # @type OffSet: Integer
        # @param Limit: 限制
        # @type Limit: Integer
        # @param Sort: 排序参数
        # @type Sort: String

        attr_accessor :Filters, :OffSet, :Limit, :Sort

        def initialize(filters=nil, offset=nil, limit=nil, sort=nil)
          @Filters = filters
          @OffSet = offset
          @Limit = limit
          @Sort = sort
        end

        def deserialize(params)
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
          @OffSet = params['OffSet']
          @Limit = params['Limit']
          @Sort = params['Sort']
        end
      end

      # DescribeBatchIpAccessControl返回参数结构体
      class DescribeBatchIpAccessControlResponse < TencentCloud::Common::AbstractModel
        # @param Data: 输出
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.BatchIpAccessControlData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = BatchIpAccessControlData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBotIdRule请求参数结构体
      class DescribeBotIdRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param SceneId: 场景ID
        # @type SceneId: String
        # @param RuleId: 规则ID
        # @type RuleId: String
        # @param BotId: 规则名称
        # @type BotId: String
        # @param Level: 风险等级筛选
        # @type Level: Array
        # @param BotIdType: 规则类型筛选"cbe-01": "爬虫型BOT", 	"cbe-02": "刷量型BOT", 	"cbe-03": "账号穷举型BOT", 	"cbe-04": "恶意扫描型BOT", 	"cbe-05": "DDoS型BOT", 	"cbe-06": "垃圾邮件发送型BOT", 	"cbe-07": "社交媒体自动化型BOT", 	"cbe-08": "竞争对手数据收集型BOT", 	"cbe-09": "恶意软件传播型BOT"
        # @type BotIdType: Array
        # @param Status: 规则开关-用于筛选: 0-全部 1-关闭 2-开启
        # @type Status: Integer
        # @param RuleAction: 动作类型-用于筛选
        # @type RuleAction: Array

        attr_accessor :Domain, :SceneId, :RuleId, :BotId, :Level, :BotIdType, :Status, :RuleAction

        def initialize(domain=nil, sceneid=nil, ruleid=nil, botid=nil, level=nil, botidtype=nil, status=nil, ruleaction=nil)
          @Domain = domain
          @SceneId = sceneid
          @RuleId = ruleid
          @BotId = botid
          @Level = level
          @BotIdType = botidtype
          @Status = status
          @RuleAction = ruleaction
        end

        def deserialize(params)
          @Domain = params['Domain']
          @SceneId = params['SceneId']
          @RuleId = params['RuleId']
          @BotId = params['BotId']
          @Level = params['Level']
          @BotIdType = params['BotIdType']
          @Status = params['Status']
          @RuleAction = params['RuleAction']
        end
      end

      # DescribeBotIdRule返回参数结构体
      class DescribeBotIdRuleResponse < TencentCloud::Common::AbstractModel
        # @param Data: 规则列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array
        # @param TotalCount: 符合条件的规则数量
        # @type TotalCount: Integer
        # @param StatInfo: Bot规则数量统计信息
        # @type StatInfo: :class:`Tencentcloud::Waf.v20180125.models.BotIdStat`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :TotalCount, :StatInfo, :RequestId

        def initialize(data=nil, totalcount=nil, statinfo=nil, requestid=nil)
          @Data = data
          @TotalCount = totalcount
          @StatInfo = statinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              botiddetail_tmp = BotIdDetail.new
              botiddetail_tmp.deserialize(i)
              @Data << botiddetail_tmp
            end
          end
          @TotalCount = params['TotalCount']
          unless params['StatInfo'].nil?
            @StatInfo = BotIdStat.new
            @StatInfo.deserialize(params['StatInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBotSceneList请求参数结构体
      class DescribeBotSceneListRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Limit: 每页数量
        # @type Limit: Integer
        # @param Offset: 页码
        # @type Offset: Integer
        # @param BusinessType: 场景模板类型，通过此下拉字段进行场景筛选。全部: all 登录: login  秒杀:seckill  爬内容：crawl 自定义: custom
        # @type BusinessType: Array
        # @param SceneName: 通过场景名称模糊搜索
        # @type SceneName: String
        # @param IsDefault: 是否只显示默认场景
        # @type IsDefault: Boolean
        # @param IsValid: 是否仅显示生效场景
        # @type IsValid: Boolean
        # @param SceneId: 要查询的场景id
        # @type SceneId: String

        attr_accessor :Domain, :Limit, :Offset, :BusinessType, :SceneName, :IsDefault, :IsValid, :SceneId

        def initialize(domain=nil, limit=nil, offset=nil, businesstype=nil, scenename=nil, isdefault=nil, isvalid=nil, sceneid=nil)
          @Domain = domain
          @Limit = limit
          @Offset = offset
          @BusinessType = businesstype
          @SceneName = scenename
          @IsDefault = isdefault
          @IsValid = isvalid
          @SceneId = sceneid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @BusinessType = params['BusinessType']
          @SceneName = params['SceneName']
          @IsDefault = params['IsDefault']
          @IsValid = params['IsValid']
          @SceneId = params['SceneId']
        end
      end

      # DescribeBotSceneList返回参数结构体
      class DescribeBotSceneListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合筛选条件的场景数目
        # @type TotalCount: Integer
        # @param BotSceneList: 当TotalCount为0时，返回空
        # @type BotSceneList: Array
        # @param SimpleFlag: true-简易模式
        # @type SimpleFlag: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :BotSceneList, :SimpleFlag, :RequestId

        def initialize(totalcount=nil, botscenelist=nil, simpleflag=nil, requestid=nil)
          @TotalCount = totalcount
          @BotSceneList = botscenelist
          @SimpleFlag = simpleflag
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['BotSceneList'].nil?
            @BotSceneList = []
            params['BotSceneList'].each do |i|
              botsceneinfo_tmp = BotSceneInfo.new
              botsceneinfo_tmp.deserialize(i)
              @BotSceneList << botsceneinfo_tmp
            end
          end
          @SimpleFlag = params['SimpleFlag']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBotSceneOverview请求参数结构体
      class DescribeBotSceneOverviewRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String

        attr_accessor :Domain

        def initialize(domain=nil)
          @Domain = domain
        end

        def deserialize(params)
          @Domain = params['Domain']
        end
      end

      # DescribeBotSceneOverview返回参数结构体
      class DescribeBotSceneOverviewResponse < TencentCloud::Common::AbstractModel
        # @param Status: BOT总开关
        # @type Status: Boolean
        # @param SceneCount: 场景总数
        # @type SceneCount: Integer
        # @param ValidSceneCount: 生效场景数
        # @type ValidSceneCount: Integer
        # @param CurrentGlobalScene: 当前开启的、匹配范围为全局、优先级最高的场景
        # @type CurrentGlobalScene: :class:`Tencentcloud::Waf.v20180125.models.GlobalSceneInfo`
        # @param CustomRuleNums: 自定义规则总数，不包括BOT白名单
        # @type CustomRuleNums: Integer
        # @param TldStatus: 图灵盾开关状态
        # @type TldStatus: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :SceneCount, :ValidSceneCount, :CurrentGlobalScene, :CustomRuleNums, :TldStatus, :RequestId

        def initialize(status=nil, scenecount=nil, validscenecount=nil, currentglobalscene=nil, customrulenums=nil, tldstatus=nil, requestid=nil)
          @Status = status
          @SceneCount = scenecount
          @ValidSceneCount = validscenecount
          @CurrentGlobalScene = currentglobalscene
          @CustomRuleNums = customrulenums
          @TldStatus = tldstatus
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @SceneCount = params['SceneCount']
          @ValidSceneCount = params['ValidSceneCount']
          unless params['CurrentGlobalScene'].nil?
            @CurrentGlobalScene = GlobalSceneInfo.new
            @CurrentGlobalScene.deserialize(params['CurrentGlobalScene'])
          end
          @CustomRuleNums = params['CustomRuleNums']
          @TldStatus = params['TldStatus']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBotSceneUCBRule请求参数结构体
      class DescribeBotSceneUCBRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Skip: 翻页组件的起始页
        # @type Skip: Integer
        # @param Limit: 翻页组件的页数据条数
        # @type Limit: Integer
        # @param Sort: 排序参数
        # @type Sort: String
        # @param SceneId: 1.BOT全局白名单处调用时，传"global";2.BOT场景配置处调用时，传具体的场景ID
        # @type SceneId: String
        # @param Operate: 需要过滤的动作
        # @type Operate: String
        # @param Name: 需要过滤的规则名称
        # @type Name: String
        # @param VersionFlag: 兼容老数据和新旧版前端
        # @type VersionFlag: String
        # @param TimerType: 生效方式：0-全部 1-永久生效 2-定时生效 3-周粒度生效 4-月粒度生效
        # @type TimerType: Integer
        # @param ValidStatus: 0-全部 1-生效中 2-已过期
        # @type ValidStatus: Integer
        # @param RuleId: 规则id
        # @type RuleId: String
        # @param Source: batch表示批量规则、scene表示场景规则，不传表示全部
        # @type Source: String

        attr_accessor :Domain, :Skip, :Limit, :Sort, :SceneId, :Operate, :Name, :VersionFlag, :TimerType, :ValidStatus, :RuleId, :Source

        def initialize(domain=nil, skip=nil, limit=nil, sort=nil, sceneid=nil, operate=nil, name=nil, versionflag=nil, timertype=nil, validstatus=nil, ruleid=nil, source=nil)
          @Domain = domain
          @Skip = skip
          @Limit = limit
          @Sort = sort
          @SceneId = sceneid
          @Operate = operate
          @Name = name
          @VersionFlag = versionflag
          @TimerType = timertype
          @ValidStatus = validstatus
          @RuleId = ruleid
          @Source = source
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Skip = params['Skip']
          @Limit = params['Limit']
          @Sort = params['Sort']
          @SceneId = params['SceneId']
          @Operate = params['Operate']
          @Name = params['Name']
          @VersionFlag = params['VersionFlag']
          @TimerType = params['TimerType']
          @ValidStatus = params['ValidStatus']
          @RuleId = params['RuleId']
          @Source = params['Source']
        end
      end

      # DescribeBotSceneUCBRule返回参数结构体
      class DescribeBotSceneUCBRuleResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据包
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.DescribeBotUCBRuleRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeBotUCBRuleRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取自定义规则列表时的出参
      class DescribeBotUCBRuleRsp < TencentCloud::Common::AbstractModel
        # @param Res: 规则列表
        # @type Res: Array
        # @param TotalCount: 规则总数
        # @type TotalCount: Integer

        attr_accessor :Res, :TotalCount

        def initialize(res=nil, totalcount=nil)
          @Res = res
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['Res'].nil?
            @Res = []
            params['Res'].each do |i|
              inoutputbotucbrule_tmp = InOutputBotUCBRule.new
              inoutputbotucbrule_tmp.deserialize(i)
              @Res << inoutputbotucbrule_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # DescribeCCAutoStatus请求参数结构体
      class DescribeCCAutoStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String

        attr_accessor :Domain

        def initialize(domain=nil)
          @Domain = domain
        end

        def deserialize(params)
          @Domain = params['Domain']
        end
      end

      # DescribeCCAutoStatus返回参数结构体
      class DescribeCCAutoStatusResponse < TencentCloud::Common::AbstractModel
        # @param AutoCCSwitch: 配置状态，0表示关闭，1表示开启
        # @type AutoCCSwitch: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AutoCCSwitch, :RequestId

        def initialize(autoccswitch=nil, requestid=nil)
          @AutoCCSwitch = autoccswitch
          @RequestId = requestid
        end

        def deserialize(params)
          @AutoCCSwitch = params['AutoCCSwitch']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCCRuleList请求参数结构体
      class DescribeCCRuleListRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要查询的API所属的域名
        # @type Domain: String
        # @param Offset: 偏移
        # @type Offset: Integer
        # @param Limit: 容量
        # @type Limit: Integer
        # @param By: 目前支持根据ts_version排序
        # @type By: String
        # @param Filters: 过滤数组,name可以是如下的值： RuleID,ParamName,Url,Action,Method,Source,Status
        # @type Filters: Array
        # @param Order: asc或者desc
        # @type Order: String

        attr_accessor :Domain, :Offset, :Limit, :By, :Filters, :Order

        def initialize(domain=nil, offset=nil, limit=nil, by=nil, filters=nil, order=nil)
          @Domain = domain
          @Offset = offset
          @Limit = limit
          @By = by
          @Filters = filters
          @Order = order
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @By = params['By']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
          @Order = params['Order']
        end
      end

      # DescribeCCRuleList返回参数结构体
      class DescribeCCRuleListResponse < TencentCloud::Common::AbstractModel
        # @param Data: 查询到的CC规则的列表
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.CCRuleLists`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CCRuleLists.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCCRule请求参数结构体
      class DescribeCCRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Offset: 页码
        # @type Offset: Integer
        # @param Limit: 页的数目
        # @type Limit: Integer
        # @param Sort: 排序参数
        # @type Sort: String
        # @param Edition: clb-waf 或者 sparta-waf
        # @type Edition: String
        # @param Name: 过滤条件
        # @type Name: String

        attr_accessor :Domain, :Offset, :Limit, :Sort, :Edition, :Name

        def initialize(domain=nil, offset=nil, limit=nil, sort=nil, edition=nil, name=nil)
          @Domain = domain
          @Offset = offset
          @Limit = limit
          @Sort = sort
          @Edition = edition
          @Name = name
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Sort = params['Sort']
          @Edition = params['Edition']
          @Name = params['Name']
        end
      end

      # DescribeCCRule返回参数结构体
      class DescribeCCRuleResponse < TencentCloud::Common::AbstractModel
        # @param Data: 结果
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.CCRuleData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CCRuleData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCertificateVerifyResult请求参数结构体
      class DescribeCertificateVerifyResultRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param CertType: 证书类型，此参数和GmCertType不可同时为0。 0：不检测国际标准证书 1：证书来源为自有证书 2：证书来源为托管证书
        # @type CertType: Integer
        # @param Certificate: CertType为1时，需要填充此参数，表示自有证书的证书链
        # @type Certificate: String
        # @param CertID: CertType为2时，需要填充此参数，表示腾讯云SSL平台托管的证书id
        # @type CertID: String
        # @param PrivateKey: CertType为1时，需要填充此参数，表示自有证书的私钥
        # @type PrivateKey: String
        # @param GmCertType: 国密证书类型，此参数和CertType不可同时为0。0：不检测国密证书 1：证书来源为自有国密证书 2：证书来源为托管国密证书
        # @type GmCertType: Integer
        # @param GmCert: GmCertType为1时，需要填充此参数，表示自有国密证书的证书链
        # @type GmCert: String
        # @param GmPrivateKey: GmCertType为1时，需要填充此参数，表示自有国密证书的私钥
        # @type GmPrivateKey: String
        # @param GmEncCert: GmCertType为1时，需要填充此参数，表示自有国密证书的加密证书
        # @type GmEncCert: String
        # @param GmEncPrivateKey: GmCertType为1时，需要填充此参数，表示自有国密证书的加密证书的私钥
        # @type GmEncPrivateKey: String
        # @param GmSSLId: GmCertType为2时，需要填充此参数，表示腾讯云SSL平台托管的证书id
        # @type GmSSLId: String

        attr_accessor :Domain, :CertType, :Certificate, :CertID, :PrivateKey, :GmCertType, :GmCert, :GmPrivateKey, :GmEncCert, :GmEncPrivateKey, :GmSSLId

        def initialize(domain=nil, certtype=nil, certificate=nil, certid=nil, privatekey=nil, gmcerttype=nil, gmcert=nil, gmprivatekey=nil, gmenccert=nil, gmencprivatekey=nil, gmsslid=nil)
          @Domain = domain
          @CertType = certtype
          @Certificate = certificate
          @CertID = certid
          @PrivateKey = privatekey
          @GmCertType = gmcerttype
          @GmCert = gmcert
          @GmPrivateKey = gmprivatekey
          @GmEncCert = gmenccert
          @GmEncPrivateKey = gmencprivatekey
          @GmSSLId = gmsslid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @CertType = params['CertType']
          @Certificate = params['Certificate']
          @CertID = params['CertID']
          @PrivateKey = params['PrivateKey']
          @GmCertType = params['GmCertType']
          @GmCert = params['GmCert']
          @GmPrivateKey = params['GmPrivateKey']
          @GmEncCert = params['GmEncCert']
          @GmEncPrivateKey = params['GmEncPrivateKey']
          @GmSSLId = params['GmSSLId']
        end
      end

      # DescribeCertificateVerifyResult返回参数结构体
      class DescribeCertificateVerifyResultResponse < TencentCloud::Common::AbstractModel
        # @param Status: 状态码。
        # 0：证书正常
        # 310：证书异常
        # 311：证书过期
        # 312：证书即将过期
        # @type Status: Integer
        # @param Detail: 错误详情
        # @type Detail: Array
        # @param NotAfter: 过期时间
        # @type NotAfter: String
        # @param Changed: 证书是否改变。
        # 0：未变化
        # 1：有变化
        # @type Changed: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :Detail, :NotAfter, :Changed, :RequestId

        def initialize(status=nil, detail=nil, notafter=nil, changed=nil, requestid=nil)
          @Status = status
          @Detail = detail
          @NotAfter = notafter
          @Changed = changed
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @Detail = params['Detail']
          @NotAfter = params['NotAfter']
          @Changed = params['Changed']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCiphersDetail请求参数结构体
      class DescribeCiphersDetailRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeCiphersDetail返回参数结构体
      class DescribeCiphersDetailResponse < TencentCloud::Common::AbstractModel
        # @param Ciphers: 加密套件信息
        # @type Ciphers: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Ciphers, :RequestId

        def initialize(ciphers=nil, requestid=nil)
          @Ciphers = ciphers
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Ciphers'].nil?
            @Ciphers = []
            params['Ciphers'].each do |i|
              tlsciphers_tmp = TLSCiphers.new
              tlsciphers_tmp.deserialize(i)
              @Ciphers << tlsciphers_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCustomPage请求参数结构体
      class DescribeCustomPageRequest < TencentCloud::Common::AbstractModel
        # @param Filters: <p>过滤条件，支持Type、Source、ContentType、Mode进行过滤</p>
        # @type Filters: Array
        # @param Offset: <p>偏移</p>
        # @type Offset: Integer
        # @param Limit: <p>容量</p>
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
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeCustomPage返回参数结构体
      class DescribeCustomPageResponse < TencentCloud::Common::AbstractModel
        # @param Pages: <p>用户自定义页面</p>
        # @type Pages: Array
        # @param TotalCount: <p>此appid支持的自定义拦截页面数量上限</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Pages, :TotalCount, :RequestId

        def initialize(pages=nil, totalcount=nil, requestid=nil)
          @Pages = pages
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Pages'].nil?
            @Pages = []
            params['Pages'].each do |i|
              custompageitem_tmp = CustomPageItem.new
              custompageitem_tmp.deserialize(i)
              @Pages << custompageitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCustomPageRule请求参数结构体
      class DescribeCustomPageRuleRequest < TencentCloud::Common::AbstractModel
        # @param PageId: 自定义页面ID
        # @type PageId: String
        # @param Filters: 支持Domain、RuleID进行过滤
        # @type Filters: Array
        # @param Offset: 偏移
        # @type Offset: Integer
        # @param Limit: 容量
        # @type Limit: Integer

        attr_accessor :PageId, :Filters, :Offset, :Limit

        def initialize(pageid=nil, filters=nil, offset=nil, limit=nil)
          @PageId = pageid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @PageId = params['PageId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeCustomPageRule返回参数结构体
      class DescribeCustomPageRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleList: 页面引用的规则列表
        # @type RuleList: Array
        # @param TotalCount: 规则条数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleList, :TotalCount, :RequestId

        def initialize(rulelist=nil, totalcount=nil, requestid=nil)
          @RuleList = rulelist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RuleList'].nil?
            @RuleList = []
            params['RuleList'].each do |i|
              custompageruleitem_tmp = CustomPageRuleItem.new
              custompageruleitem_tmp.deserialize(i)
              @RuleList << custompageruleitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCustomRuleList请求参数结构体
      class DescribeCustomRuleListRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Offset: 偏移
        # @type Offset: Integer
        # @param Limit: 容量
        # @type Limit: Integer
        # @param Filters: 过滤数组,name可以是如下的值： RuleID,RuleName,Match
        # @type Filters: Array
        # @param Order: asc或者desc
        # @type Order: String
        # @param By: exp_ts或者mod_ts
        # @type By: String
        # @param DomainList: 查询的域名列表,访问控制页面不用传
        # @type DomainList: Array

        attr_accessor :Domain, :Offset, :Limit, :Filters, :Order, :By, :DomainList

        def initialize(domain=nil, offset=nil, limit=nil, filters=nil, order=nil, by=nil, domainlist=nil)
          @Domain = domain
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @Order = order
          @By = by
          @DomainList = domainlist
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
          @Order = params['Order']
          @By = params['By']
          @DomainList = params['DomainList']
        end
      end

      # DescribeCustomRuleList返回参数结构体
      class DescribeCustomRuleListResponse < TencentCloud::Common::AbstractModel
        # @param RuleList: 规则详情
        # @type RuleList: Array
        # @param TotalCount: 规则条数
        # @type TotalCount: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleList, :TotalCount, :RequestId

        def initialize(rulelist=nil, totalcount=nil, requestid=nil)
          @RuleList = rulelist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RuleList'].nil?
            @RuleList = []
            params['RuleList'].each do |i|
              describecustomrulesrsprulelistitem_tmp = DescribeCustomRulesRspRuleListItem.new
              describecustomrulesrsprulelistitem_tmp.deserialize(i)
              @RuleList << describecustomrulesrsprulelistitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCustomRules接口回包中的复杂类型
      class DescribeCustomRulesRspRuleListItem < TencentCloud::Common::AbstractModel
        # @param ActionType: 动作类型，1代表阻断，2代表人机识别，3代表观察，4代表重定向，5代表JS校验
        # @type ActionType: String
        # @param Bypass: 跳过的策略
        # @type Bypass: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param ExpireTime: 过期时间
        # @type ExpireTime: String
        # @param Name: 策略名称
        # @type Name: String
        # @param Redirect: 重定向地址
        # @type Redirect: String
        # @param RuleId: 策略ID
        # @type RuleId: String
        # @param SortId: 优先级
        # @type SortId: String
        # @param Status: 状态
        # @type Status: String
        # @param Strategies: 策略详情
        # @type Strategies: Array
        # @param EventId: 事件id
        # @type EventId: String
        # @param ModifyTime: 修改时间
        # @type ModifyTime: String
        # @param ValidStatus: 生效状态
        # @type ValidStatus: Integer
        # @param Source: 来源
        # @type Source: String
        # @param JobType: 定时任务类型
        # @type JobType: String
        # @param JobDateTime: 定时任务配置信息
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param CronType: 周期任务粒度
        # @type CronType: String
        # @param Label: 自定义标签，风控规则用，用来表示是内置规则还是用户自定义的
        # @type Label: String
        # @param PageId: 拦截页面id
        # @type PageId: String
        # @param Domain: 域名
        # @type Domain: String
        # @param LogicalOp: 匹配条件的逻辑关系，支持and、or，分别表示多个逻辑匹配条件是与、或的关系
        # @type LogicalOp: String
        # @param ActionRatio: 规则灰度的比例，默认是100，不灰度
        # @type ActionRatio: Integer
        # @param Preview: 自定义规则预览开关
        # 枚举值：
        # 0：关闭预览
        # 1：开启预览
        # @type Preview: Integer

        attr_accessor :ActionType, :Bypass, :CreateTime, :ExpireTime, :Name, :Redirect, :RuleId, :SortId, :Status, :Strategies, :EventId, :ModifyTime, :ValidStatus, :Source, :JobType, :JobDateTime, :CronType, :Label, :PageId, :Domain, :LogicalOp, :ActionRatio, :Preview

        def initialize(actiontype=nil, bypass=nil, createtime=nil, expiretime=nil, name=nil, redirect=nil, ruleid=nil, sortid=nil, status=nil, strategies=nil, eventid=nil, modifytime=nil, validstatus=nil, source=nil, jobtype=nil, jobdatetime=nil, crontype=nil, label=nil, pageid=nil, domain=nil, logicalop=nil, actionratio=nil, preview=nil)
          @ActionType = actiontype
          @Bypass = bypass
          @CreateTime = createtime
          @ExpireTime = expiretime
          @Name = name
          @Redirect = redirect
          @RuleId = ruleid
          @SortId = sortid
          @Status = status
          @Strategies = strategies
          @EventId = eventid
          @ModifyTime = modifytime
          @ValidStatus = validstatus
          @Source = source
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @CronType = crontype
          @Label = label
          @PageId = pageid
          @Domain = domain
          @LogicalOp = logicalop
          @ActionRatio = actionratio
          @Preview = preview
        end

        def deserialize(params)
          @ActionType = params['ActionType']
          @Bypass = params['Bypass']
          @CreateTime = params['CreateTime']
          @ExpireTime = params['ExpireTime']
          @Name = params['Name']
          @Redirect = params['Redirect']
          @RuleId = params['RuleId']
          @SortId = params['SortId']
          @Status = params['Status']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @Strategies << strategy_tmp
            end
          end
          @EventId = params['EventId']
          @ModifyTime = params['ModifyTime']
          @ValidStatus = params['ValidStatus']
          @Source = params['Source']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @CronType = params['CronType']
          @Label = params['Label']
          @PageId = params['PageId']
          @Domain = params['Domain']
          @LogicalOp = params['LogicalOp']
          @ActionRatio = params['ActionRatio']
          @Preview = params['Preview']
        end
      end

      # DescribeCustomWhiteRule请求参数结构体
      class DescribeCustomWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Limit: 容量
        # @type Limit: Integer
        # @param Filters: 过滤数组,name可以是如下的值： RuleID,RuleName,Match
        # @type Filters: Array
        # @param Order: asc或者desc
        # @type Order: String
        # @param By: exp_ts或者mod_ts
        # @type By: String

        attr_accessor :Domain, :Offset, :Limit, :Filters, :Order, :By

        def initialize(domain=nil, offset=nil, limit=nil, filters=nil, order=nil, by=nil)
          @Domain = domain
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @Order = order
          @By = by
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
          @Order = params['Order']
          @By = params['By']
        end
      end

      # DescribeCustomWhiteRule返回参数结构体
      class DescribeCustomWhiteRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleList: 规则详情
        # @type RuleList: Array
        # @param TotalCount: 规则条数
        # @type TotalCount: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleList, :TotalCount, :RequestId

        def initialize(rulelist=nil, totalcount=nil, requestid=nil)
          @RuleList = rulelist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RuleList'].nil?
            @RuleList = []
            params['RuleList'].each do |i|
              describecustomrulesrsprulelistitem_tmp = DescribeCustomRulesRspRuleListItem.new
              describecustomrulesrsprulelistitem_tmp.deserialize(i)
              @RuleList << describecustomrulesrsprulelistitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDomainCountInfo请求参数结构体
      class DescribeDomainCountInfoRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeDomainCountInfo返回参数结构体
      class DescribeDomainCountInfoResponse < TencentCloud::Common::AbstractModel
        # @param AllDomain: 域名总数
        # @type AllDomain: Integer
        # @param UpdateTime: 最近发现时间
        # @type UpdateTime: String
        # @param WafDomainCount: 接入域名总数
        # @type WafDomainCount: Integer
        # @param LeftDomainCount: 剩下配额
        # @type LeftDomainCount: Integer
        # @param OpenWafDomain: 开启防护域名数
        # @type OpenWafDomain: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AllDomain, :UpdateTime, :WafDomainCount, :LeftDomainCount, :OpenWafDomain, :RequestId

        def initialize(alldomain=nil, updatetime=nil, wafdomaincount=nil, leftdomaincount=nil, openwafdomain=nil, requestid=nil)
          @AllDomain = alldomain
          @UpdateTime = updatetime
          @WafDomainCount = wafdomaincount
          @LeftDomainCount = leftdomaincount
          @OpenWafDomain = openwafdomain
          @RequestId = requestid
        end

        def deserialize(params)
          @AllDomain = params['AllDomain']
          @UpdateTime = params['UpdateTime']
          @WafDomainCount = params['WafDomainCount']
          @LeftDomainCount = params['LeftDomainCount']
          @OpenWafDomain = params['OpenWafDomain']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDomainDetailsClb请求参数结构体
      class DescribeDomainDetailsClbRequest < TencentCloud::Common::AbstractModel
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param DomainId: <p>域名id</p>
        # @type DomainId: String
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String

        attr_accessor :Domain, :DomainId, :InstanceId

        def initialize(domain=nil, domainid=nil, instanceid=nil)
          @Domain = domain
          @DomainId = domainid
          @InstanceId = instanceid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @DomainId = params['DomainId']
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeDomainDetailsClb返回参数结构体
      class DescribeDomainDetailsClbResponse < TencentCloud::Common::AbstractModel
        # @param DomainsClbPartInfo: <p>clb域名详情</p>
        # @type DomainsClbPartInfo: :class:`Tencentcloud::Waf.v20180125.models.ClbDomainsInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DomainsClbPartInfo, :RequestId

        def initialize(domainsclbpartinfo=nil, requestid=nil)
          @DomainsClbPartInfo = domainsclbpartinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DomainsClbPartInfo'].nil?
            @DomainsClbPartInfo = ClbDomainsInfo.new
            @DomainsClbPartInfo.deserialize(params['DomainsClbPartInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDomainDetailsSaas请求参数结构体
      class DescribeDomainDetailsSaasRequest < TencentCloud::Common::AbstractModel
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param DomainId: <p>域名id</p>
        # @type DomainId: String
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String

        attr_accessor :Domain, :DomainId, :InstanceId

        def initialize(domain=nil, domainid=nil, instanceid=nil)
          @Domain = domain
          @DomainId = domainid
          @InstanceId = instanceid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @DomainId = params['DomainId']
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeDomainDetailsSaas返回参数结构体
      class DescribeDomainDetailsSaasResponse < TencentCloud::Common::AbstractModel
        # @param DomainsPartInfo: <p>域名详情</p>
        # @type DomainsPartInfo: :class:`Tencentcloud::Waf.v20180125.models.DomainsPartInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DomainsPartInfo, :RequestId

        def initialize(domainspartinfo=nil, requestid=nil)
          @DomainsPartInfo = domainspartinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DomainsPartInfo'].nil?
            @DomainsPartInfo = DomainsPartInfo.new
            @DomainsPartInfo.deserialize(params['DomainsPartInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDomainRules请求参数结构体
      class DescribeDomainRulesRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要查询的域名
        # @type Domain: String

        attr_accessor :Domain

        def initialize(domain=nil)
          @Domain = domain
        end

        def deserialize(params)
          @Domain = params['Domain']
        end
      end

      # DescribeDomainRules返回参数结构体
      class DescribeDomainRulesResponse < TencentCloud::Common::AbstractModel
        # @param Rules: 规则列表详情
        # @type Rules: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Rules, :RequestId

        def initialize(rules=nil, requestid=nil)
          @Rules = rules
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              rule_tmp = Rule.new
              rule_tmp.deserialize(i)
              @Rules << rule_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDomainVerifyResult请求参数结构体
      class DescribeDomainVerifyResultRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param InstanceID: 实例id
        # @type InstanceID: String

        attr_accessor :Domain, :InstanceID

        def initialize(domain=nil, instanceid=nil)
          @Domain = domain
          @InstanceID = instanceid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @InstanceID = params['InstanceID']
        end
      end

      # DescribeDomainVerifyResult返回参数结构体
      class DescribeDomainVerifyResultResponse < TencentCloud::Common::AbstractModel
        # @param Msg: 结果描述；如果可以添加返回空字符串
        # @type Msg: String
        # @param VerifyCode: 检验状态：0表示可以添加，大于0为不能添加
        # @type VerifyCode: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Msg, :VerifyCode, :RequestId

        def initialize(msg=nil, verifycode=nil, requestid=nil)
          @Msg = msg
          @VerifyCode = verifycode
          @RequestId = requestid
        end

        def deserialize(params)
          @Msg = params['Msg']
          @VerifyCode = params['VerifyCode']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDomainWhiteRules请求参数结构体
      class DescribeDomainWhiteRulesRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要查询的域名
        # @type Domain: String
        # @param Url: 请求的白名单匹配路径
        # @type Url: String
        # @param Page: 翻到多少页
        # @type Page: Integer
        # @param Count: 每页展示的条数
        # @type Count: Integer
        # @param Sort: 排序方式,desc表示降序，asc表示升序
        # @type Sort: String
        # @param RuleId: 规则ID
        # @type RuleId: String

        attr_accessor :Domain, :Url, :Page, :Count, :Sort, :RuleId

        def initialize(domain=nil, url=nil, page=nil, count=nil, sort=nil, ruleid=nil)
          @Domain = domain
          @Url = url
          @Page = page
          @Count = count
          @Sort = sort
          @RuleId = ruleid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Url = params['Url']
          @Page = params['Page']
          @Count = params['Count']
          @Sort = params['Sort']
          @RuleId = params['RuleId']
        end
      end

      # DescribeDomainWhiteRules返回参数结构体
      class DescribeDomainWhiteRulesResponse < TencentCloud::Common::AbstractModel
        # @param RuleList: 规则列表
        # @type RuleList: Array
        # @param Total: 规则的数量
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleList, :Total, :RequestId

        def initialize(rulelist=nil, total=nil, requestid=nil)
          @RuleList = rulelist
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RuleList'].nil?
            @RuleList = []
            params['RuleList'].each do |i|
              rulelist_tmp = RuleList.new
              rulelist_tmp.deserialize(i)
              @RuleList << rulelist_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDomains请求参数结构体
      class DescribeDomainsRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>分页偏移量，取Limit整数倍。最小值为0，最大值= Total/Limit向上取整</p>
        # @type Offset: Integer
        # @param Limit: <p>返回域名的数量</p>
        # @type Limit: Integer
        # @param Filters: <p>过滤数组，过滤字段包括：Edition：实例版本，sparta-waf或clb-waf AlbType：七层接入类型细分，clb或tsegw或apisix或scf Domain：域名 DomainId：域名ID InstanceName：实例名称 InstanceId：实例ID FlowMode：流量接入模式，仅支持CLBWAF FlowCheckMode：流量体检模式，仅支持CLBWAF ClsStatus：日志开关 Status：WAF开关BotStatus：BOT开关 ApiStatus：API安全开关 Engine：引擎模式 UpstreamIP：源站IP，仅支持SAAS型WAF UpstreamDomain：源站域名，仅支持SAAS型WAF DomainState：域名状态，仅支持SAAS型WAF SgState：安全组状态，仅支持SAAS型WAF Label：分组标签，同时仅支持一种标签过滤</p>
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
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
        end
      end

      # DescribeDomains返回参数结构体
      class DescribeDomainsResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>总数</p>
        # @type Total: Integer
        # @param Domains: <p>domain列表</p>
        # @type Domains: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Domains, :RequestId

        def initialize(total=nil, domains=nil, requestid=nil)
          @Total = total
          @Domains = domains
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Domains'].nil?
            @Domains = []
            params['Domains'].each do |i|
              domaininfo_tmp = DomainInfo.new
              domaininfo_tmp.deserialize(i)
              @Domains << domaininfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeExports请求参数结构体
      class DescribeExportsRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题ID，可以通过DescribeTopics接口获取,访问日志主题ID和攻击日志主题ID方式不同，注意DescribeTopics接口使用方法
        # @type TopicId: String
        # @param Offset: 分页的偏移量，默认值为0
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100
        # @type Limit: Integer

        attr_accessor :TopicId, :Offset, :Limit

        def initialize(topicid=nil, offset=nil, limit=nil)
          @TopicId = topicid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeExports返回参数结构体
      class DescribeExportsResponse < TencentCloud::Common::AbstractModel
        # @param Exports: 日志导出列表
        # @type Exports: Array
        # @param TotalCount: 总数目
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Exports, :TotalCount, :RequestId

        def initialize(exports=nil, totalcount=nil, requestid=nil)
          @Exports = exports
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Exports'].nil?
            @Exports = []
            params['Exports'].each do |i|
              exportinfo_tmp = ExportInfo.new
              exportinfo_tmp.deserialize(i)
              @Exports << exportinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeFindDomainList请求参数结构体
      class DescribeFindDomainListRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 分页
        # @type Offset: Integer
        # @param Limit: 每页容量
        # @type Limit: Integer
        # @param Key: 过滤条件
        # @type Key: String
        # @param IsWafDomain: 是否接入waf；传"1"返回接入域名的详情，传"0"返回未接入域名的详情，传""返回接入和未接入域名的详情
        # @type IsWafDomain: String
        # @param By: 排序参数
        # @type By: String
        # @param Order: 排序方式
        # @type Order: String

        attr_accessor :Offset, :Limit, :Key, :IsWafDomain, :By, :Order

        def initialize(offset=nil, limit=nil, key=nil, iswafdomain=nil, by=nil, order=nil)
          @Offset = offset
          @Limit = limit
          @Key = key
          @IsWafDomain = iswafdomain
          @By = by
          @Order = order
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Key = params['Key']
          @IsWafDomain = params['IsWafDomain']
          @By = params['By']
          @Order = params['Order']
        end
      end

      # DescribeFindDomainList返回参数结构体
      class DescribeFindDomainListResponse < TencentCloud::Common::AbstractModel
        # @param Total: 域名总数
        # @type Total: Integer
        # @param List: 域名信息列表
        # @type List: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :List, :RequestId

        def initialize(total=nil, list=nil, requestid=nil)
          @Total = total
          @List = list
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              findalldomaindetail_tmp = FindAllDomainDetail.new
              findalldomaindetail_tmp.deserialize(i)
              @List << findalldomaindetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeFlowTrend请求参数结构体
      class DescribeFlowTrendRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要获取流量趋势的域名, all表示所有域名
        # @type Domain: String
        # @param StartTs: 起始时间戳，精度秒
        # @type StartTs: Integer
        # @param EndTs: 结束时间戳，精度秒
        # @type EndTs: Integer

        attr_accessor :Domain, :StartTs, :EndTs

        def initialize(domain=nil, startts=nil, endts=nil)
          @Domain = domain
          @StartTs = startts
          @EndTs = endts
        end

        def deserialize(params)
          @Domain = params['Domain']
          @StartTs = params['StartTs']
          @EndTs = params['EndTs']
        end
      end

      # DescribeFlowTrend返回参数结构体
      class DescribeFlowTrendResponse < TencentCloud::Common::AbstractModel
        # @param Data: 流量趋势数据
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
              botstatpointitem_tmp = BotStatPointItem.new
              botstatpointitem_tmp.deserialize(i)
              @Data << botstatpointitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeHistogram请求参数结构体
      class DescribeHistogramRequest < TencentCloud::Common::AbstractModel
        # @param FromTime: <p>起始时间</p>
        # @type FromTime: String
        # @param ToTime: <p>结束时间</p>
        # @type ToTime: String
        # @param QueryField: <p>聚类字段，ip为ip聚合，art为响应耗时聚合，url为url聚合，local为ip转化的城市聚合,qps为每秒请求数峰值的聚合，up为上行带宽峰值聚合，down为下行带峰值聚合</p>
        # @type QueryField: String
        # @param Source: <p>条件，access为访问日志，attack为攻击日志</p>
        # @type Source: String
        # @param Host: <p>兼容Host，逐步淘汰Host字段</p>
        # @type Host: String
        # @param Edition: <p>只有两个值有效，sparta-waf，clb-waf，不传则不过滤</p>
        # @type Edition: String
        # @param InstanceID: <p>WAF实例ID，不传则不过滤</p>
        # @type InstanceID: String
        # @param Domain: <p>域名过滤，不传则不过滤，用于替代Host字段，逐步淘汰Host</p>
        # @type Domain: String

        attr_accessor :FromTime, :ToTime, :QueryField, :Source, :Host, :Edition, :InstanceID, :Domain

        def initialize(fromtime=nil, totime=nil, queryfield=nil, source=nil, host=nil, edition=nil, instanceid=nil, domain=nil)
          @FromTime = fromtime
          @ToTime = totime
          @QueryField = queryfield
          @Source = source
          @Host = host
          @Edition = edition
          @InstanceID = instanceid
          @Domain = domain
        end

        def deserialize(params)
          @FromTime = params['FromTime']
          @ToTime = params['ToTime']
          @QueryField = params['QueryField']
          @Source = params['Source']
          @Host = params['Host']
          @Edition = params['Edition']
          @InstanceID = params['InstanceID']
          @Domain = params['Domain']
        end
      end

      # DescribeHistogram返回参数结构体
      class DescribeHistogramResponse < TencentCloud::Common::AbstractModel
        # @param Histogram: <p>统计数据</p>
        # @type Histogram: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Histogram, :RequestId

        def initialize(histogram=nil, requestid=nil)
          @Histogram = histogram
          @RequestId = requestid
        end

        def deserialize(params)
          @Histogram = params['Histogram']
          @RequestId = params['RequestId']
        end
      end

      # DescribeHostLimit请求参数结构体
      class DescribeHostLimitRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 添加的域名
        # @type Domain: String
        # @param InstanceID: 实例id
        # @type InstanceID: String
        # @param AlbType: 流量来源类型，'clb'表示CLB负载均衡，'apisix'表示自建网关（含Kong），'tsegw'表示TSE云原生网关
        # @type AlbType: String

        attr_accessor :Domain, :InstanceID, :AlbType

        def initialize(domain=nil, instanceid=nil, albtype=nil)
          @Domain = domain
          @InstanceID = instanceid
          @AlbType = albtype
        end

        def deserialize(params)
          @Domain = params['Domain']
          @InstanceID = params['InstanceID']
          @AlbType = params['AlbType']
        end
      end

      # DescribeHostLimit返回参数结构体
      class DescribeHostLimitResponse < TencentCloud::Common::AbstractModel
        # @param Success: 成功返回的状态码
        # @type Success: :class:`Tencentcloud::Waf.v20180125.models.ResponseCode`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Success, :RequestId

        def initialize(success=nil, requestid=nil)
          @Success = success
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Success'].nil?
            @Success = ResponseCode.new
            @Success.deserialize(params['Success'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeHost请求参数结构体
      class DescribeHostRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param DomainId: 域名ID
        # @type DomainId: String
        # @param InstanceID: 实例ID
        # @type InstanceID: String

        attr_accessor :Domain, :DomainId, :InstanceID

        def initialize(domain=nil, domainid=nil, instanceid=nil)
          @Domain = domain
          @DomainId = domainid
          @InstanceID = instanceid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @DomainId = params['DomainId']
          @InstanceID = params['InstanceID']
        end
      end

      # DescribeHost返回参数结构体
      class DescribeHostResponse < TencentCloud::Common::AbstractModel
        # @param Host: 域名详情
        # @type Host: :class:`Tencentcloud::Waf.v20180125.models.HostRecord`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Host, :RequestId

        def initialize(host=nil, requestid=nil)
          @Host = host
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Host'].nil?
            @Host = HostRecord.new
            @Host.deserialize(params['Host'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeHosts请求参数结构体
      class DescribeHostsRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 防护域名，如果是要查询某一具体的防护域名则传入此参数，要求是准确的域名，此参数不支持模糊搜索
        # @type Domain: String
        # @param DomainId: 防护域名ID，如果是要查询某一具体的防护域名则传入此参数，要求是准确的域名ID，此参数不支持模糊搜索
        # @type DomainId: String
        # @param Search: 搜索条件，根据此参数对域名做模糊搜索
        # @type Search: String
        # @param Item: 复杂的搜索条件
        # @type Item: :class:`Tencentcloud::Waf.v20180125.models.SearchItem`
        # @param InstanceID: 实例id
        # @type InstanceID: String

        attr_accessor :Domain, :DomainId, :Search, :Item, :InstanceID

        def initialize(domain=nil, domainid=nil, search=nil, item=nil, instanceid=nil)
          @Domain = domain
          @DomainId = domainid
          @Search = search
          @Item = item
          @InstanceID = instanceid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @DomainId = params['DomainId']
          @Search = params['Search']
          unless params['Item'].nil?
            @Item = SearchItem.new
            @Item.deserialize(params['Item'])
          end
          @InstanceID = params['InstanceID']
        end
      end

      # DescribeHosts返回参数结构体
      class DescribeHostsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 防护域名列表的长度
        # @type TotalCount: Integer
        # @param HostList: 防护域名的列表
        # @type HostList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :HostList, :RequestId

        def initialize(totalcount=nil, hostlist=nil, requestid=nil)
          @TotalCount = totalcount
          @HostList = hostlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['HostList'].nil?
            @HostList = []
            params['HostList'].each do |i|
              hostrecord_tmp = HostRecord.new
              hostrecord_tmp.deserialize(i)
              @HostList << hostrecord_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstances请求参数结构体
      class DescribeInstancesRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Limit: 容量
        # @type Limit: Integer
        # @param Filters: 过滤数组
        # @type Filters: Array
        # @param FreeDelayFlag: 释放延期标识，0表示不延期，1表示延期释放
        # @type FreeDelayFlag: Integer

        attr_accessor :Offset, :Limit, :Filters, :FreeDelayFlag

        def initialize(offset=nil, limit=nil, filters=nil, freedelayflag=nil)
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @FreeDelayFlag = freedelayflag
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
          @FreeDelayFlag = params['FreeDelayFlag']
        end
      end

      # DescribeInstances返回参数结构体
      class DescribeInstancesResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param Instances: instance列表
        # @type Instances: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Instances, :RequestId

        def initialize(total=nil, instances=nil, requestid=nil)
          @Total = total
          @Instances = instances
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Instances'].nil?
            @Instances = []
            params['Instances'].each do |i|
              instanceinfo_tmp = InstanceInfo.new
              instanceinfo_tmp.deserialize(i)
              @Instances << instanceinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeIpAccessControl请求参数结构体
      class DescribeIpAccessControlRequest < TencentCloud::Common::AbstractModel
        # @param Domain: <p>域名，当操作对象为全局规则时，Domain参数应填写为&quot;global&quot;</p>
        # @type Domain: String
        # @param Count: <p>计数标识</p>
        # @type Count: Integer
        # @param ActionType: <p>动作，40表示查询白名单，42表示查询黑名单</p>
        # @type ActionType: Integer
        # @param VtsMin: <p>最小有效时间的时间戳</p>
        # @type VtsMin: Integer
        # @param VtsMax: <p>最大有效时间的时间戳</p>
        # @type VtsMax: Integer
        # @param CtsMin: <p>最小创建时间的时间戳</p>
        # @type CtsMin: Integer
        # @param CtsMax: <p>最大创建时间的时间戳</p>
        # @type CtsMax: Integer
        # @param OffSet: <p>分页偏移量，取Limit整数倍。最小值为0，最大值= Total/Limit向上取整</p>
        # @type OffSet: Integer
        # @param Limit: <p>每页返回的数量，默认为20</p>
        # @type Limit: Integer
        # @param Source: <p>用于按数据来源过滤黑白名单记录，非必填（默认为空字符串，表示不过滤/查询全部）。 &quot;&quot; (空字符串)    ，不按来源过滤，返回所有记录（默认值） custom（自定义），用户在控制台手动添加的黑白名单规则 cc（CC 防护    ），由 CC 防护模块自动添加的 IP 黑白名单 bot（Bot 防护），由 Bot 防护模块自动添加的 IP 黑白名单 batch（批量域名防护），批量域名维度添加的黑白名单规则 batch-group（防护对象组），防护对象组维度添加的黑白名单规则</p>
        # @type Source: String
        # @param Sort: <p>排序参数</p>
        # @type Sort: String
        # @param Ip: <p>IP</p>
        # @type Ip: String
        # @param ValidStatus: <p>生效状态，1表示生效中，2表示过期，0表示全部</p>
        # @type ValidStatus: Integer
        # @param ValidTimeStampMin: <p>最小有效时间的时间戳</p>
        # @type ValidTimeStampMin: String
        # @param ValidTimeStampMax: <p>最大有效时间的时间戳</p>
        # @type ValidTimeStampMax: String
        # @param RuleId: <p>规则ID</p>
        # @type RuleId: Integer
        # @param TimerType: <p>0表示全部，1表示永久生效，2表示定时生效，3表示周粒度生效，4表示月粒度生效</p>
        # @type TimerType: Integer
        # @param IpList: <p>查询的ip列表</p>
        # @type IpList: Array

        attr_accessor :Domain, :Count, :ActionType, :VtsMin, :VtsMax, :CtsMin, :CtsMax, :OffSet, :Limit, :Source, :Sort, :Ip, :ValidStatus, :ValidTimeStampMin, :ValidTimeStampMax, :RuleId, :TimerType, :IpList
        extend Gem::Deprecate
        deprecate :VtsMin, :none, 2026, 12
        deprecate :VtsMin=, :none, 2026, 12
        deprecate :VtsMax, :none, 2026, 12
        deprecate :VtsMax=, :none, 2026, 12

        def initialize(domain=nil, count=nil, actiontype=nil, vtsmin=nil, vtsmax=nil, ctsmin=nil, ctsmax=nil, offset=nil, limit=nil, source=nil, sort=nil, ip=nil, validstatus=nil, validtimestampmin=nil, validtimestampmax=nil, ruleid=nil, timertype=nil, iplist=nil)
          @Domain = domain
          @Count = count
          @ActionType = actiontype
          @VtsMin = vtsmin
          @VtsMax = vtsmax
          @CtsMin = ctsmin
          @CtsMax = ctsmax
          @OffSet = offset
          @Limit = limit
          @Source = source
          @Sort = sort
          @Ip = ip
          @ValidStatus = validstatus
          @ValidTimeStampMin = validtimestampmin
          @ValidTimeStampMax = validtimestampmax
          @RuleId = ruleid
          @TimerType = timertype
          @IpList = iplist
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Count = params['Count']
          @ActionType = params['ActionType']
          @VtsMin = params['VtsMin']
          @VtsMax = params['VtsMax']
          @CtsMin = params['CtsMin']
          @CtsMax = params['CtsMax']
          @OffSet = params['OffSet']
          @Limit = params['Limit']
          @Source = params['Source']
          @Sort = params['Sort']
          @Ip = params['Ip']
          @ValidStatus = params['ValidStatus']
          @ValidTimeStampMin = params['ValidTimeStampMin']
          @ValidTimeStampMax = params['ValidTimeStampMax']
          @RuleId = params['RuleId']
          @TimerType = params['TimerType']
          @IpList = params['IpList']
        end
      end

      # DescribeIpAccessControl返回参数结构体
      class DescribeIpAccessControlResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>输出</p>
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.IpAccessControlData`
        # @param UsedTotal: <p>已经使用的IP黑白名单的IP总数</p>
        # @type UsedTotal: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :UsedTotal, :RequestId

        def initialize(data=nil, usedtotal=nil, requestid=nil)
          @Data = data
          @UsedTotal = usedtotal
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = IpAccessControlData.new
            @Data.deserialize(params['Data'])
          end
          @UsedTotal = params['UsedTotal']
          @RequestId = params['RequestId']
        end
      end

      # DescribeIpHitItems请求参数结构体
      class DescribeIpHitItemsRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Count: 计数标识
        # @type Count: Integer
        # @param Category: 类别，ip封禁传值auto_deny
        # @type Category: String
        # @param VtsMin: 有效时间最小时间戳
        # @type VtsMin: Integer
        # @param VtsMax: 有效时间最大时间戳
        # @type VtsMax: Integer
        # @param CtsMin: 创建时间最小时间戳
        # @type CtsMin: Integer
        # @param CtsMax: 创建时间最大时间戳
        # @type CtsMax: Integer
        # @param Skip: 偏移参数
        # @type Skip: Integer
        # @param Limit: 限制数目，category不等于threat_intelligence时，该值需要必传
        # @type Limit: Integer
        # @param Name: 策略名称
        # @type Name: String
        # @param Sort: 排序参数
        # @type Sort: String
        # @param Ip: IP,category传threat_intelligence的时候，该值必传
        # @type Ip: String
        # @param ValidTimeStampMin: 有效时间最小时间戳
        # @type ValidTimeStampMin: Integer
        # @param ValidTimeStampMax: 有效时间最大时间戳
        # @type ValidTimeStampMax: Integer

        attr_accessor :Domain, :Count, :Category, :VtsMin, :VtsMax, :CtsMin, :CtsMax, :Skip, :Limit, :Name, :Sort, :Ip, :ValidTimeStampMin, :ValidTimeStampMax
        extend Gem::Deprecate
        deprecate :VtsMin, :none, 2026, 12
        deprecate :VtsMin=, :none, 2026, 12
        deprecate :VtsMax, :none, 2026, 12
        deprecate :VtsMax=, :none, 2026, 12

        def initialize(domain=nil, count=nil, category=nil, vtsmin=nil, vtsmax=nil, ctsmin=nil, ctsmax=nil, skip=nil, limit=nil, name=nil, sort=nil, ip=nil, validtimestampmin=nil, validtimestampmax=nil)
          @Domain = domain
          @Count = count
          @Category = category
          @VtsMin = vtsmin
          @VtsMax = vtsmax
          @CtsMin = ctsmin
          @CtsMax = ctsmax
          @Skip = skip
          @Limit = limit
          @Name = name
          @Sort = sort
          @Ip = ip
          @ValidTimeStampMin = validtimestampmin
          @ValidTimeStampMax = validtimestampmax
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Count = params['Count']
          @Category = params['Category']
          @VtsMin = params['VtsMin']
          @VtsMax = params['VtsMax']
          @CtsMin = params['CtsMin']
          @CtsMax = params['CtsMax']
          @Skip = params['Skip']
          @Limit = params['Limit']
          @Name = params['Name']
          @Sort = params['Sort']
          @Ip = params['Ip']
          @ValidTimeStampMin = params['ValidTimeStampMin']
          @ValidTimeStampMax = params['ValidTimeStampMax']
        end
      end

      # DescribeIpHitItems返回参数结构体
      class DescribeIpHitItemsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 结果
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.IpHitItemsData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = IpHitItemsData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLLMContentRuleList请求参数结构体
      class DescribeLLMContentRuleListRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLLMContentRuleList返回参数结构体
      class DescribeLLMContentRuleListResponse < TencentCloud::Common::AbstractModel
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

      # DescribeLLMContentSecCheck请求参数结构体
      class DescribeLLMContentSecCheckRequest < TencentCloud::Common::AbstractModel
        # @param ServiceId: <p>服务id，使用哪一套防护策略，就需要传哪一套服务id，模型会检测该服务id下的所有规则</p>
        # @type ServiceId: String
        # @param Type: <p>流量类型，是入向流量还是出向流量，入向：1，出向：2；入向和出向必填</p>
        # @type Type: Integer
        # @param InstanceId: <p>实例id，必传</p>
        # @type InstanceId: String
        # @param Content: <p>要审核的内容</p>
        # @type Content: String
        # @param ChatId: <p>一问一答的对话的id</p>
        # @type ChatId: String
        # @param UserId: <p>标识用户的id，限速使用，不填，则限速会不生效</p>
        # @type UserId: String
        # @param TokenUsage: <p>token使用量，不填，会采用默认的token计算方法，计算的是模型的消耗，因为该值时在出向方向上添加，即Type=2</p>
        # @type TokenUsage: Integer
        # @param ImageEncode: <p>图片base64编码后的数据,body大小最大支持10M</p>
        # @type ImageEncode: String
        # @param ToolName: <p>tool_call 场景工具名称</p>
        # @type ToolName: String
        # @param ToolArgs: <p>tool_call 场景工具参数</p>
        # @type ToolArgs: String
        # @param SessionId: <p>多轮对话的id</p>
        # @type SessionId: String
        # @param IntentContent: <p>意图检测请求内容</p>
        # @type IntentContent: :class:`Tencentcloud::Waf.v20180125.models.IntentContent`
        # @param ClientIP: <p>客户端来源IP地址，用于白名单匹配等场景，支持IPv4和IPv6格式</p>
        # @type ClientIP: String
        # @param History: 多轮历史用户输入，按时间旧到新排列，仅用于提示词注入检测
        # 入参限制：最多10条，超出保留最新10条；History + Content 拼接后不超过6K字符，超限从最早History开始丢弃
        # @type History: Array
        # @param Urls: 待检测的URL列表，用于恶意URL检测
        # 入参限制：最多50个，单个URL长度不超过2048字符，超出截断
        # @type Urls: Array

        attr_accessor :ServiceId, :Type, :InstanceId, :Content, :ChatId, :UserId, :TokenUsage, :ImageEncode, :ToolName, :ToolArgs, :SessionId, :IntentContent, :ClientIP, :History, :Urls

        def initialize(serviceid=nil, type=nil, instanceid=nil, content=nil, chatid=nil, userid=nil, tokenusage=nil, imageencode=nil, toolname=nil, toolargs=nil, sessionid=nil, intentcontent=nil, clientip=nil, history=nil, urls=nil)
          @ServiceId = serviceid
          @Type = type
          @InstanceId = instanceid
          @Content = content
          @ChatId = chatid
          @UserId = userid
          @TokenUsage = tokenusage
          @ImageEncode = imageencode
          @ToolName = toolname
          @ToolArgs = toolargs
          @SessionId = sessionid
          @IntentContent = intentcontent
          @ClientIP = clientip
          @History = history
          @Urls = urls
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
          @Type = params['Type']
          @InstanceId = params['InstanceId']
          @Content = params['Content']
          @ChatId = params['ChatId']
          @UserId = params['UserId']
          @TokenUsage = params['TokenUsage']
          @ImageEncode = params['ImageEncode']
          @ToolName = params['ToolName']
          @ToolArgs = params['ToolArgs']
          @SessionId = params['SessionId']
          unless params['IntentContent'].nil?
            @IntentContent = IntentContent.new
            @IntentContent.deserialize(params['IntentContent'])
          end
          @ClientIP = params['ClientIP']
          @History = params['History']
          @Urls = params['Urls']
        end
      end

      # DescribeLLMContentSecCheck返回参数结构体
      class DescribeLLMContentSecCheckResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>检测结果</p>
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.LLMDetectResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = LLMDetectResult.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLLMHourBillDetail请求参数结构体
      class DescribeLLMHourBillDetailRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # 参数格式：形如 waf_xxxxxxxx
        # @type InstanceId: String
        # @param Date: 查询日期，仅支持单日
        # 参数格式：YYYY-MM-DD 或 YYYYMMDD
        # @type Date: String

        attr_accessor :InstanceId, :Date

        def initialize(instanceid=nil, date=nil)
          @InstanceId = instanceid
          @Date = date
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Date = params['Date']
        end
      end

      # DescribeLLMHourBillDetail返回参数结构体
      class DescribeLLMHourBillDetailResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param Date: 查询日期，归一化为YYYY-MM-DD格式
        # @type Date: String
        # @param EstimatedTotalFee: 当日账单预估总额（元，扣减免费额度后的净费用）
        # @type EstimatedTotalFee: String
        # @param ItemFees: 当日按计费项拆分的费用
        # @type ItemFees: :class:`Tencentcloud::Waf.v20180125.models.LLMBillItemFee`
        # @param HourlyTrend: 24小时账单趋势，固定24条，无数据补0
        # @type HourlyTrend: Array
        # @param HourlyDetail: 24小时账单明细，固定24条，无数据补0
        # @type HourlyDetail: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceId, :Date, :EstimatedTotalFee, :ItemFees, :HourlyTrend, :HourlyDetail, :RequestId

        def initialize(instanceid=nil, date=nil, estimatedtotalfee=nil, itemfees=nil, hourlytrend=nil, hourlydetail=nil, requestid=nil)
          @InstanceId = instanceid
          @Date = date
          @EstimatedTotalFee = estimatedtotalfee
          @ItemFees = itemfees
          @HourlyTrend = hourlytrend
          @HourlyDetail = hourlydetail
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Date = params['Date']
          @EstimatedTotalFee = params['EstimatedTotalFee']
          unless params['ItemFees'].nil?
            @ItemFees = LLMBillItemFee.new
            @ItemFees.deserialize(params['ItemFees'])
          end
          unless params['HourlyTrend'].nil?
            @HourlyTrend = []
            params['HourlyTrend'].each do |i|
              llmhourbilltrenditem_tmp = LLMHourBillTrendItem.new
              llmhourbilltrenditem_tmp.deserialize(i)
              @HourlyTrend << llmhourbilltrenditem_tmp
            end
          end
          unless params['HourlyDetail'].nil?
            @HourlyDetail = []
            params['HourlyDetail'].each do |i|
              llmhourbilldetailitem_tmp = LLMHourBillDetailItem.new
              llmhourbilldetailitem_tmp.deserialize(i)
              @HourlyDetail << llmhourbilldetailitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLLMKeywordLibrary请求参数结构体
      class DescribeLLMKeywordLibraryRequest < TencentCloud::Common::AbstractModel
        # @param Type: 词库类型筛选
        # 枚举值：
        # custom：自定义黑库
        # builtin：内置词库
        # all：全部词库
        # white：自定义白库
        # @type Type: String
        # @param Offset: 分页偏移量
        # 取值范围：[0, +∞)
        # 默认值：0
        # @type Offset: Integer
        # @param Limit: 每页返回数量
        # 取值范围：[1, 1000]
        # 默认值：10
        # @type Limit: Integer
        # @param By: 排序字段
        # 枚举值：
        # UpdateTime：按更新时间排序
        # CreateTime：按创建时间排序
        # Name：按名称排序
        # 默认值：UpdateTime
        # @type By: String
        # @param Order: 排序方向
        # 枚举值：
        # ASC：升序
        # DESC：降序
        # 默认值：DESC
        # @type Order: String

        attr_accessor :Type, :Offset, :Limit, :By, :Order

        def initialize(type=nil, offset=nil, limit=nil, by=nil, order=nil)
          @Type = type
          @Offset = offset
          @Limit = limit
          @By = by
          @Order = order
        end

        def deserialize(params)
          @Type = params['Type']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @By = params['By']
          @Order = params['Order']
        end
      end

      # DescribeLLMKeywordLibrary返回参数结构体
      class DescribeLLMKeywordLibraryResponse < TencentCloud::Common::AbstractModel
        # @param LibList: 关键词库列表
        # @type LibList: Array
        # @param Total: 词库总数
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LibList, :Total, :RequestId

        def initialize(liblist=nil, total=nil, requestid=nil)
          @LibList = liblist
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['LibList'].nil?
            @LibList = []
            params['LibList'].each do |i|
              llmkeywordlibrary_tmp = LLMKeywordLibrary.new
              llmkeywordlibrary_tmp.deserialize(i)
              @LibList << llmkeywordlibrary_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLLMSdkAccess请求参数结构体
      class DescribeLLMSdkAccessRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param Offset: 分页的起始位置
        # @type Offset: Integer
        # @param Limit: 每页行数
        # @type Limit: Integer
        # @param Filters: 过滤器
        # @type Filters: Array
        # @param By: 支持根据ts排序
        # @type By: String
        # @param Order: asc或者desc
        # @type Order: String

        attr_accessor :InstanceId, :Offset, :Limit, :Filters, :By, :Order

        def initialize(instanceid=nil, offset=nil, limit=nil, filters=nil, by=nil, order=nil)
          @InstanceId = instanceid
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @By = by
          @Order = order
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
          @By = params['By']
          @Order = params['Order']
        end
      end

      # DescribeLLMSdkAccess返回参数结构体
      class DescribeLLMSdkAccessResponse < TencentCloud::Common::AbstractModel
        # @param Total: 查询结果中规则数量
        # @type Total: Integer
        # @param Data: 操作结果
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Data, :RequestId

        def initialize(total=nil, data=nil, requestid=nil)
          @Total = total
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              llmsdkaccessitem_tmp = LLMSdkAccessItem.new
              llmsdkaccessitem_tmp.deserialize(i)
              @Data << llmsdkaccessitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLLMWafDLPRules请求参数结构体
      class DescribeLLMWafDLPRulesRequest < TencentCloud::Common::AbstractModel
        # @param ServiceId: <p>SDK 模式传 ServiceId（与 Domain 二选一）</p>
        # @type ServiceId: String
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String
        # @param By: <p>排序字段，当前仅支持 UpdateTime；为空则按规则默认顺序返回</p>
        # @type By: String
        # @param Order: <p>排序方向：asc(升序)/desc(降序)，默认 desc</p>
        # @type Order: String
        # @param Domain: <p>域名模式传 Domain（与 ServiceId 二选一）</p>
        # @type Domain: String

        attr_accessor :ServiceId, :InstanceId, :By, :Order, :Domain

        def initialize(serviceid=nil, instanceid=nil, by=nil, order=nil, domain=nil)
          @ServiceId = serviceid
          @InstanceId = instanceid
          @By = by
          @Order = order
          @Domain = domain
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
          @InstanceId = params['InstanceId']
          @By = params['By']
          @Order = params['Order']
          @Domain = params['Domain']
        end
      end

      # DescribeLLMWafDLPRules返回参数结构体
      class DescribeLLMWafDLPRulesResponse < TencentCloud::Common::AbstractModel
        # @param Rules: <p>规则列表</p>
        # @type Rules: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Rules, :RequestId

        def initialize(rules=nil, requestid=nil)
          @Rules = rules
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              ruledetail_tmp = RuleDetail.new
              ruledetail_tmp.deserialize(i)
              @Rules << ruledetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLLMWafProtectRules请求参数结构体
      class DescribeLLMWafProtectRulesRequest < TencentCloud::Common::AbstractModel
        # @param ServiceId: <p>SDK 模式传 ServiceId（与 Domain 二选一）</p>
        # @type ServiceId: String
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String
        # @param RuleType: <p>规则类型</p>
        # @type RuleType: String
        # @param Domain: <p>域名模式传 Domain（与 ServiceId 二选一）</p>
        # @type Domain: String

        attr_accessor :ServiceId, :InstanceId, :RuleType, :Domain

        def initialize(serviceid=nil, instanceid=nil, ruletype=nil, domain=nil)
          @ServiceId = serviceid
          @InstanceId = instanceid
          @RuleType = ruletype
          @Domain = domain
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
          @InstanceId = params['InstanceId']
          @RuleType = params['RuleType']
          @Domain = params['Domain']
        end
      end

      # DescribeLLMWafProtectRules返回参数结构体
      class DescribeLLMWafProtectRulesResponse < TencentCloud::Common::AbstractModel
        # @param Categories: <p>类别列表</p>
        # @type Categories: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Categories, :RequestId

        def initialize(categories=nil, requestid=nil)
          @Categories = categories
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Categories'].nil?
            @Categories = []
            params['Categories'].each do |i|
              categorygroup_tmp = CategoryGroup.new
              categorygroup_tmp.deserialize(i)
              @Categories << categorygroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLLMWafToolCallRules请求参数结构体
      class DescribeLLMWafToolCallRulesRequest < TencentCloud::Common::AbstractModel
        # @param ServiceId: <p>服务ID</p>
        # @type ServiceId: String
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String

        attr_accessor :ServiceId, :InstanceId

        def initialize(serviceid=nil, instanceid=nil)
          @ServiceId = serviceid
          @InstanceId = instanceid
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeLLMWafToolCallRules返回参数结构体
      class DescribeLLMWafToolCallRulesResponse < TencentCloud::Common::AbstractModel
        # @param Categories: <p>类别列表</p>
        # @type Categories: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Categories, :RequestId

        def initialize(categories=nil, requestid=nil)
          @Categories = categories
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Categories'].nil?
            @Categories = []
            params['Categories'].each do |i|
              categorygroup_tmp = CategoryGroup.new
              categorygroup_tmp.deserialize(i)
              @Categories << categorygroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLogHistogram请求参数结构体
      class DescribeLogHistogramRequest < TencentCloud::Common::AbstractModel
        # @param From: 要查询的日志的起始时间，Unix时间戳，单位ms
        # @type From: Integer
        # @param To: 要查询的日志的结束时间，Unix时间戳，单位ms
        # @type To: Integer
        # @param Query: 查询语句，进行base64编码
        # @type Query: String
        # @param TopicId: 日志主题ID，可以通过DescribeTopics接口获取,访问日志主题ID和攻击日志主题ID方式不同，注意DescribeTopics接口使用方法
        # @type TopicId: String
        # @param Interval: 时间间隔: 单位ms  限制性条件：(To-From) / interval <= 200
        # @type Interval: Integer
        # @param SyntaxRule: 检索语法规则，默认值为0。
        # 0：Lucene语法，1：CQL语法。
        # 详细说明参见<a href="https://cloud.tencent.com/document/product/614/47044#RetrievesConditionalRules" target="_blank">检索条件语法规则</a>
        # @type SyntaxRule: Integer

        attr_accessor :From, :To, :Query, :TopicId, :Interval, :SyntaxRule

        def initialize(from=nil, to=nil, query=nil, topicid=nil, interval=nil, syntaxrule=nil)
          @From = from
          @To = to
          @Query = query
          @TopicId = topicid
          @Interval = interval
          @SyntaxRule = syntaxrule
        end

        def deserialize(params)
          @From = params['From']
          @To = params['To']
          @Query = params['Query']
          @TopicId = params['TopicId']
          @Interval = params['Interval']
          @SyntaxRule = params['SyntaxRule']
        end
      end

      # DescribeLogHistogram返回参数结构体
      class DescribeLogHistogramResponse < TencentCloud::Common::AbstractModel
        # @param Interval: 统计周期： 单位ms
        # @type Interval: Integer
        # @param TotalCount: 命中关键字的日志总条数
        # @type TotalCount: Integer
        # @param HistogramInfos: 周期内统计结果详情
        # @type HistogramInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Interval, :TotalCount, :HistogramInfos, :RequestId

        def initialize(interval=nil, totalcount=nil, histograminfos=nil, requestid=nil)
          @Interval = interval
          @TotalCount = totalcount
          @HistogramInfos = histograminfos
          @RequestId = requestid
        end

        def deserialize(params)
          @Interval = params['Interval']
          @TotalCount = params['TotalCount']
          unless params['HistogramInfos'].nil?
            @HistogramInfos = []
            params['HistogramInfos'].each do |i|
              histograminfo_tmp = HistogramInfo.new
              histograminfo_tmp.deserialize(i)
              @HistogramInfos << histograminfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeModuleStatus请求参数结构体
      class DescribeModuleStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: <p>要查询状态的域名</p>
        # @type Domain: String

        attr_accessor :Domain

        def initialize(domain=nil)
          @Domain = domain
        end

        def deserialize(params)
          @Domain = params['Domain']
        end
      end

      # DescribeModuleStatus返回参数结构体
      class DescribeModuleStatusResponse < TencentCloud::Common::AbstractModel
        # @param WebSecurity: <p>WEB安全规则是否开启</p>
        # @type WebSecurity: Integer
        # @param AccessControl: <p>访问控制规则是否开启</p>
        # @type AccessControl: Integer
        # @param CcProtection: <p>CC防护是否开启</p>
        # @type CcProtection: Integer
        # @param AntiTamper: <p>网页防篡改是否开启</p>
        # @type AntiTamper: Integer
        # @param AntiLeakage: <p>信息防泄漏是否开启</p>
        # @type AntiLeakage: Integer
        # @param ApiProtection: <p>API安全是否开启</p>
        # @type ApiProtection: Integer
        # @param ApiDetect: <p>API安全检测开关是否开启</p>
        # @type ApiDetect: Integer
        # @param RateLimit: <p>限流模块开关，0表示关闭，1表示开启</p>
        # @type RateLimit: Integer
        # @param GzipAnalysis: <p>gzip 开关</p>
        # @type GzipAnalysis: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :WebSecurity, :AccessControl, :CcProtection, :AntiTamper, :AntiLeakage, :ApiProtection, :ApiDetect, :RateLimit, :GzipAnalysis, :RequestId

        def initialize(websecurity=nil, accesscontrol=nil, ccprotection=nil, antitamper=nil, antileakage=nil, apiprotection=nil, apidetect=nil, ratelimit=nil, gzipanalysis=nil, requestid=nil)
          @WebSecurity = websecurity
          @AccessControl = accesscontrol
          @CcProtection = ccprotection
          @AntiTamper = antitamper
          @AntiLeakage = antileakage
          @ApiProtection = apiprotection
          @ApiDetect = apidetect
          @RateLimit = ratelimit
          @GzipAnalysis = gzipanalysis
          @RequestId = requestid
        end

        def deserialize(params)
          @WebSecurity = params['WebSecurity']
          @AccessControl = params['AccessControl']
          @CcProtection = params['CcProtection']
          @AntiTamper = params['AntiTamper']
          @AntiLeakage = params['AntiLeakage']
          @ApiProtection = params['ApiProtection']
          @ApiDetect = params['ApiDetect']
          @RateLimit = params['RateLimit']
          @GzipAnalysis = params['GzipAnalysis']
          @RequestId = params['RequestId']
        end
      end

      # DescribeObjects请求参数结构体
      class DescribeObjectsRequest < TencentCloud::Common::AbstractModel
        # @param Filters: 支持的过滤器:	ObjectId: clb实例ID	VIP: clb实例的公网IP	InstanceId: waf实例ID	Domain: 精准域名	Status: waf防护开关状态: 0关闭，1开启	ClsStatus: waf日志开关: 0关闭，1开启
        # @type Filters: Array
        # @param Order: 排序方式，支持asc或者desc
        # @type Order: String
        # @param By: 根据哪个字段排序
        # @type By: String
        # @param MemberAppIdList: 集团成员列表
        # @type MemberAppIdList: Array
        # @param IsCrossAccount: 1代表跨账号情况，0代表单账号情况
        # @type IsCrossAccount: Integer

        attr_accessor :Filters, :Order, :By, :MemberAppIdList, :IsCrossAccount

        def initialize(filters=nil, order=nil, by=nil, memberappidlist=nil, iscrossaccount=nil)
          @Filters = filters
          @Order = order
          @By = by
          @MemberAppIdList = memberappidlist
          @IsCrossAccount = iscrossaccount
        end

        def deserialize(params)
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
          @Order = params['Order']
          @By = params['By']
          @MemberAppIdList = params['MemberAppIdList']
          @IsCrossAccount = params['IsCrossAccount']
        end
      end

      # DescribeObjects返回参数结构体
      class DescribeObjectsResponse < TencentCloud::Common::AbstractModel
        # @param ClbObjects: 对象列表
        # @type ClbObjects: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ClbObjects, :RequestId

        def initialize(clbobjects=nil, requestid=nil)
          @ClbObjects = clbobjects
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ClbObjects'].nil?
            @ClbObjects = []
            params['ClbObjects'].each do |i|
              clbobject_tmp = ClbObject.new
              clbobject_tmp.deserialize(i)
              @ClbObjects << clbobject_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeOwaspRuleTypes请求参数结构体
      class DescribeOwaspRuleTypesRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 查询域名
        # @type Domain: String
        # @param Offset: 分页页数，默认为0
        # @type Offset: Integer
        # @param Limit: 每页容量，默认为10
        # @type Limit: Integer
        # @param Filters: 筛选条件，支持 RuleId：规则ID、CveID：CVE编号、Desc：描述
        # @type Filters: Array

        attr_accessor :Domain, :Offset, :Limit, :Filters

        def initialize(domain=nil, offset=nil, limit=nil, filters=nil)
          @Domain = domain
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
        end
      end

      # DescribeOwaspRuleTypes返回参数结构体
      class DescribeOwaspRuleTypesResponse < TencentCloud::Common::AbstractModel
        # @param Total: 规则类型数量
        # @type Total: Integer
        # @param List: 规则类型列表及信息
        # @type List: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :List, :RequestId

        def initialize(total=nil, list=nil, requestid=nil)
          @Total = total
          @List = list
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              owaspruletype_tmp = OwaspRuleType.new
              owaspruletype_tmp.deserialize(i)
              @List << owaspruletype_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeOwaspRules请求参数结构体
      class DescribeOwaspRulesRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要查询的域名
        # @type Domain: String
        # @param Offset: 分页页数，默认为0
        # @type Offset: Integer
        # @param Limit: 每页容量，默认为10
        # @type Limit: Integer
        # @param By: 排序字段，支持 RuleId, ModifyTime
        # @type By: String
        # @param Order: 排序方式，支持asc、desc
        # @type Order: String
        # @param Filters: 筛选条件，支持 RuleId：规则ID、TypeId：规则类型、Desc：规则描述 、CveID：CVE编号、Status：规则状态、VulLevel：威胁等级
        # @type Filters: Array

        attr_accessor :Domain, :Offset, :Limit, :By, :Order, :Filters

        def initialize(domain=nil, offset=nil, limit=nil, by=nil, order=nil, filters=nil)
          @Domain = domain
          @Offset = offset
          @Limit = limit
          @By = by
          @Order = order
          @Filters = filters
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @By = params['By']
          @Order = params['Order']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
        end
      end

      # DescribeOwaspRules返回参数结构体
      class DescribeOwaspRulesResponse < TencentCloud::Common::AbstractModel
        # @param Total: 规则总数
        # @type Total: Integer
        # @param List: 规则列表
        # @type List: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :List, :RequestId

        def initialize(total=nil, list=nil, requestid=nil)
          @Total = total
          @List = list
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              owasprule_tmp = OwaspRule.new
              owasprule_tmp.deserialize(i)
              @List << owasprule_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeOwaspWhiteRules请求参数结构体
      class DescribeOwaspWhiteRulesRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要查询的域名
        # @type Domain: String
        # @param Offset: 分页分页，默认为0
        # @type Offset: Integer
        # @param Limit: 每页容量，默认为10
        # @type Limit: Integer
        # @param By: 排序的字段，支持CreateTime：新建时间、UpdateTime：修改时间
        # @type By: String
        # @param Order: 排序方式，支持asc、desc
        # @type Order: String
        # @param Filters: 筛选条件，支持RuleId：加白规则ID、 Name：规则名称、RuleType：加白的规则类型、Status：规则开关状态、ValidStatus：规则生效状态、TimerType：生效方式、ID：具体的加白id，根据RuleType来判断是规则id还是类型id
        # @type Filters: Array

        attr_accessor :Domain, :Offset, :Limit, :By, :Order, :Filters

        def initialize(domain=nil, offset=nil, limit=nil, by=nil, order=nil, filters=nil)
          @Domain = domain
          @Offset = offset
          @Limit = limit
          @By = by
          @Order = order
          @Filters = filters
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @By = params['By']
          @Order = params['Order']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
        end
      end

      # DescribeOwaspWhiteRules返回参数结构体
      class DescribeOwaspWhiteRulesResponse < TencentCloud::Common::AbstractModel
        # @param Total: 规则总数
        # @type Total: Integer
        # @param List: 规则白名单列表
        # @type List: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :List, :RequestId

        def initialize(total=nil, list=nil, requestid=nil)
          @Total = total
          @List = list
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              owaspwhiterule_tmp = OwaspWhiteRule.new
              owaspwhiterule_tmp.deserialize(i)
              @List << owaspwhiterule_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePeakPoints请求参数结构体
      class DescribePeakPointsRequest < TencentCloud::Common::AbstractModel
        # @param FromTime: 查询起始时间
        # @type FromTime: String
        # @param ToTime: 查询终止时间
        # @type ToTime: String
        # @param Domain: 查询的域名，如果查询所有域名数据，该参数不填写
        # @type Domain: String
        # @param Edition: 只有两个值有效，sparta-waf，clb-waf，不传则不过滤
        # @type Edition: String
        # @param InstanceID: WAF实例ID，不传则不过滤
        # @type InstanceID: String
        # @param MetricName: 十二个值可选：
        # access-峰值qps趋势图
        # botAccess- bot峰值qps趋势图
        # down-下行峰值带宽趋势图
        # up-上行峰值带宽趋势图
        # attack-Web攻击总数趋势图
        # cc-CC攻击总数趋势图
        # bw-黑IP攻击总数趋势图
        # tamper-防篡改攻击总数趋势图
        # leak-防泄露攻击总数趋势图
        # acl-访问控制攻击总数趋势图
        # http_status-状态码各次数趋势图
        # wx_access-微信小程序峰值qps趋势图
        # @type MetricName: String

        attr_accessor :FromTime, :ToTime, :Domain, :Edition, :InstanceID, :MetricName

        def initialize(fromtime=nil, totime=nil, domain=nil, edition=nil, instanceid=nil, metricname=nil)
          @FromTime = fromtime
          @ToTime = totime
          @Domain = domain
          @Edition = edition
          @InstanceID = instanceid
          @MetricName = metricname
        end

        def deserialize(params)
          @FromTime = params['FromTime']
          @ToTime = params['ToTime']
          @Domain = params['Domain']
          @Edition = params['Edition']
          @InstanceID = params['InstanceID']
          @MetricName = params['MetricName']
        end
      end

      # DescribePeakPoints返回参数结构体
      class DescribePeakPointsResponse < TencentCloud::Common::AbstractModel
        # @param Points: 数据点
        # @type Points: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Points, :RequestId

        def initialize(points=nil, requestid=nil)
          @Points = points
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Points'].nil?
            @Points = []
            params['Points'].each do |i|
              peakpointsitem_tmp = PeakPointsItem.new
              peakpointsitem_tmp.deserialize(i)
              @Points << peakpointsitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePeakValue请求参数结构体
      class DescribePeakValueRequest < TencentCloud::Common::AbstractModel
        # @param FromTime: 查询起始时间
        # @type FromTime: String
        # @param ToTime: 查询结束时间
        # @type ToTime: String
        # @param Domain: 需要查询的域名，当前用户所有域名可以不传
        # @type Domain: String
        # @param Edition: 只有两个值有效，sparta-waf，clb-waf，不传则不过滤
        # @type Edition: String
        # @param InstanceID: WAF实例ID，不传则不过滤
        # @type InstanceID: String
        # @param MetricName: 五个值可选：
        # access-峰值qps
        # down-下行峰值带宽
        # up-上行峰值带宽
        # attack-Web攻击总数
        # cc-CC攻击总数趋势图
        # @type MetricName: String

        attr_accessor :FromTime, :ToTime, :Domain, :Edition, :InstanceID, :MetricName

        def initialize(fromtime=nil, totime=nil, domain=nil, edition=nil, instanceid=nil, metricname=nil)
          @FromTime = fromtime
          @ToTime = totime
          @Domain = domain
          @Edition = edition
          @InstanceID = instanceid
          @MetricName = metricname
        end

        def deserialize(params)
          @FromTime = params['FromTime']
          @ToTime = params['ToTime']
          @Domain = params['Domain']
          @Edition = params['Edition']
          @InstanceID = params['InstanceID']
          @MetricName = params['MetricName']
        end
      end

      # DescribePeakValue返回参数结构体
      class DescribePeakValueResponse < TencentCloud::Common::AbstractModel
        # @param Access: QPS峰值
        # @type Access: Integer
        # @param Up: 上行带宽峰值，单位B
        # @type Up: Integer
        # @param Down: 下行带宽峰值，单位B
        # @type Down: Integer
        # @param Attack: Web攻击总数
        # @type Attack: Integer
        # @param Cc: CC攻击总数
        # @type Cc: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Access, :Up, :Down, :Attack, :Cc, :RequestId

        def initialize(access=nil, up=nil, down=nil, attack=nil, cc=nil, requestid=nil)
          @Access = access
          @Up = up
          @Down = down
          @Attack = attack
          @Cc = cc
          @RequestId = requestid
        end

        def deserialize(params)
          @Access = params['Access']
          @Up = params['Up']
          @Down = params['Down']
          @Attack = params['Attack']
          @Cc = params['Cc']
          @RequestId = params['RequestId']
        end
      end

      # DescribePolicyStatus请求参数结构体
      class DescribePolicyStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Edition: clb-waf或者sparta-waf
        # @type Edition: String

        attr_accessor :Domain, :Edition

        def initialize(domain=nil, edition=nil)
          @Domain = domain
          @Edition = edition
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Edition = params['Edition']
        end
      end

      # DescribePolicyStatus返回参数结构体
      class DescribePolicyStatusResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param Status: 防护状态
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceId, :Status, :RequestId

        def initialize(instanceid=nil, status=nil, requestid=nil)
          @InstanceId = instanceid
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # DescribePorts请求参数结构体
      class DescribePortsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceID: 实例ID
        # @type InstanceID: String
        # @param Edition: 实例类型
        # @type Edition: String

        attr_accessor :InstanceID, :Edition

        def initialize(instanceid=nil, edition=nil)
          @InstanceID = instanceid
          @Edition = edition
        end

        def deserialize(params)
          @InstanceID = params['InstanceID']
          @Edition = params['Edition']
        end
      end

      # DescribePorts返回参数结构体
      class DescribePortsResponse < TencentCloud::Common::AbstractModel
        # @param HttpPorts: http端口列表
        # @type HttpPorts: Array
        # @param HttpsPorts: https端口列表
        # @type HttpsPorts: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :HttpPorts, :HttpsPorts, :RequestId

        def initialize(httpports=nil, httpsports=nil, requestid=nil)
          @HttpPorts = httpports
          @HttpsPorts = httpsports
          @RequestId = requestid
        end

        def deserialize(params)
          @HttpPorts = params['HttpPorts']
          @HttpsPorts = params['HttpsPorts']
          @RequestId = params['RequestId']
        end
      end

      # DescribePostCKafkaFlows请求参数结构体
      class DescribePostCKafkaFlowsRequest < TencentCloud::Common::AbstractModel
        # @param LogType: 1-访问日志，2-攻击日志，默认为访问日志。
        # @type LogType: Integer

        attr_accessor :LogType

        def initialize(logtype=nil)
          @LogType = logtype
        end

        def deserialize(params)
          @LogType = params['LogType']
        end
      end

      # DescribePostCKafkaFlows返回参数结构体
      class DescribePostCKafkaFlowsResponse < TencentCloud::Common::AbstractModel
        # @param PostCKafkaFlows: 客户的投递流列表
        # @type PostCKafkaFlows: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PostCKafkaFlows, :RequestId

        def initialize(postckafkaflows=nil, requestid=nil)
          @PostCKafkaFlows = postckafkaflows
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PostCKafkaFlows'].nil?
            @PostCKafkaFlows = []
            params['PostCKafkaFlows'].each do |i|
              postckafkaflowinfo_tmp = PostCKafkaFlowInfo.new
              postckafkaflowinfo_tmp.deserialize(i)
              @PostCKafkaFlows << postckafkaflowinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePostCLSFlows请求参数结构体
      class DescribePostCLSFlowsRequest < TencentCloud::Common::AbstractModel
        # @param LogType: <p>1-访问日志，2-攻击日志，默认为访问日志。</p>
        # @type LogType: Integer

        attr_accessor :LogType

        def initialize(logtype=nil)
          @LogType = logtype
        end

        def deserialize(params)
          @LogType = params['LogType']
        end
      end

      # DescribePostCLSFlows返回参数结构体
      class DescribePostCLSFlowsResponse < TencentCloud::Common::AbstractModel
        # @param PostCLSFlows: <p>客户的投递流列表</p>
        # @type PostCLSFlows: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PostCLSFlows, :RequestId

        def initialize(postclsflows=nil, requestid=nil)
          @PostCLSFlows = postclsflows
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PostCLSFlows'].nil?
            @PostCLSFlows = []
            params['PostCLSFlows'].each do |i|
              postclsflowinfo_tmp = PostCLSFlowInfo.new
              postclsflowinfo_tmp.deserialize(i)
              @PostCLSFlows << postclsflowinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeProtectGroup请求参数结构体
      class DescribeProtectGroupRequest < TencentCloud::Common::AbstractModel
        # @param Filter: 查询防护对象的查询条件，如果为空则获取所有的防护对象组，支持按照 Name：对象组名称、Domain：绑定的域名、InstanceID：实例ID、ID：对象组ID、InstanceName：实例名称
        # @type Filter: Array
        # @param OffSet: 偏移量，默认为0
        # @type OffSet: Integer
        # @param Limit: 页尺寸，默认为10
        # @type Limit: Integer
        # @param By: 排序字段，支持按照 "update_time"-更新时间、"create_time"-创建时间
        # @type By: String
        # @param Order: 排序类型desc-降序、asc-升序
        # @type Order: String

        attr_accessor :Filter, :OffSet, :Limit, :By, :Order

        def initialize(filter=nil, offset=nil, limit=nil, by=nil, order=nil)
          @Filter = filter
          @OffSet = offset
          @Limit = limit
          @By = by
          @Order = order
        end

        def deserialize(params)
          unless params['Filter'].nil?
            @Filter = []
            params['Filter'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filter << filtersitemnew_tmp
            end
          end
          @OffSet = params['OffSet']
          @Limit = params['Limit']
          @By = params['By']
          @Order = params['Order']
        end
      end

      # DescribeProtectGroup返回参数结构体
      class DescribeProtectGroupResponse < TencentCloud::Common::AbstractModel
        # @param Data: 防护对象组的详情
        # @type Data: Array
        # @param Total: 对象组的总数
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Total, :RequestId

        def initialize(data=nil, total=nil, requestid=nil)
          @Data = data
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              protectgroupinfo_tmp = ProtectGroupInfo.new
              protectgroupinfo_tmp.deserialize(i)
              @Data << protectgroupinfo_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeProtectionModes请求参数结构体
      class DescribeProtectionModesRequest < TencentCloud::Common::AbstractModel
        # @param Edition: sparta-waf或clb
        # @type Edition: String
        # @param Domain: 域名
        # @type Domain: String

        attr_accessor :Edition, :Domain

        def initialize(edition=nil, domain=nil)
          @Edition = edition
          @Domain = domain
        end

        def deserialize(params)
          @Edition = params['Edition']
          @Domain = params['Domain']
        end
      end

      # DescribeProtectionModes返回参数结构体
      class DescribeProtectionModesResponse < TencentCloud::Common::AbstractModel
        # @param Modes: 规则大类ID及防护模式
        # @type Modes: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Modes, :RequestId

        def initialize(modes=nil, requestid=nil)
          @Modes = modes
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Modes'].nil?
            @Modes = []
            params['Modes'].each do |i|
              tigamainclassmode_tmp = TigaMainClassMode.new
              tigamainclassmode_tmp.deserialize(i)
              @Modes << tigamainclassmode_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeQClawContentSecCheck请求参数结构体
      class DescribeQClawContentSecCheckRequest < TencentCloud::Common::AbstractModel
        # @param ServiceId: <p>服务id,使用哪一套防护策略，就需要传哪一套服务id，模型会检测该服务id下的所有规则</p>
        # @type ServiceId: String
        # @param Content: <p>要审核的内容</p>
        # @type Content: :class:`Tencentcloud::Waf.v20180125.models.ApiGuardContent`
        # @param UserId: <p>标识用户的id，限速使用，不填，则限速会不生效</p>
        # @type UserId: String
        # @param SessionId: <p>会话id</p>
        # @type SessionId: String
        # @param ToolName: <p>toolcall工具名称</p>
        # @type ToolName: String
        # @param ToolArgs: <p>toolcall工具执行的参数</p>
        # @type ToolArgs: String

        attr_accessor :ServiceId, :Content, :UserId, :SessionId, :ToolName, :ToolArgs

        def initialize(serviceid=nil, content=nil, userid=nil, sessionid=nil, toolname=nil, toolargs=nil)
          @ServiceId = serviceid
          @Content = content
          @UserId = userid
          @SessionId = sessionid
          @ToolName = toolname
          @ToolArgs = toolargs
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
          unless params['Content'].nil?
            @Content = ApiGuardContent.new
            @Content.deserialize(params['Content'])
          end
          @UserId = params['UserId']
          @SessionId = params['SessionId']
          @ToolName = params['ToolName']
          @ToolArgs = params['ToolArgs']
        end
      end

      # DescribeQClawContentSecCheck返回参数结构体
      class DescribeQClawContentSecCheckResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>检测结果</p>
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.LLMRisks`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = LLMRisks.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRateLimitsV2请求参数结构体
      class DescribeRateLimitsV2Request < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Id: 限流规则ID
        # @type Id: Integer
        # @param Name: 规则名
        # @type Name: String
        # @param Method: 限流接口名
        # @type Method: String
        # @param LimitObject: 限流对象，可选API、Domain
        # @type LimitObject: String
        # @param Status: 规则开关，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Order: 排序方式，可选desc、asc
        # @type Order: String
        # @param By: 排序字段，可选Priority、Timestamp、ID
        # @type By: String
        # @param Offset: 分页的起始位置
        # @type Offset: Integer
        # @param Limit: 每页行数
        # @type Limit: Integer
        # @param Filters: 过滤器
        # @type Filters: Array

        attr_accessor :Domain, :Id, :Name, :Method, :LimitObject, :Status, :Order, :By, :Offset, :Limit, :Filters

        def initialize(domain=nil, id=nil, name=nil, method=nil, limitobject=nil, status=nil, order=nil, by=nil, offset=nil, limit=nil, filters=nil)
          @Domain = domain
          @Id = id
          @Name = name
          @Method = method
          @LimitObject = limitobject
          @Status = status
          @Order = order
          @By = by
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Id = params['Id']
          @Name = params['Name']
          @Method = params['Method']
          @LimitObject = params['LimitObject']
          @Status = params['Status']
          @Order = params['Order']
          @By = params['By']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
        end
      end

      # DescribeRateLimitsV2返回参数结构体
      class DescribeRateLimitsV2Response < TencentCloud::Common::AbstractModel
        # @param Total: 查询结果中规则数量
        # @type Total: Integer
        # @param BaseInfo: 操作结果
        # @type BaseInfo: :class:`Tencentcloud::Waf.v20180125.models.RateLimitCommonRsp`
        # @param RateLimits: 规则列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RateLimits: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :BaseInfo, :RateLimits, :RequestId

        def initialize(total=nil, baseinfo=nil, ratelimits=nil, requestid=nil)
          @Total = total
          @BaseInfo = baseinfo
          @RateLimits = ratelimits
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['BaseInfo'].nil?
            @BaseInfo = RateLimitCommonRsp.new
            @BaseInfo.deserialize(params['BaseInfo'])
          end
          unless params['RateLimits'].nil?
            @RateLimits = []
            params['RateLimits'].each do |i|
              limitrulev2_tmp = LimitRuleV2.new
              limitrulev2_tmp.deserialize(i)
              @RateLimits << limitrulev2_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRuleLimit请求参数结构体
      class DescribeRuleLimitRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param InstanceId: 实例Id
        # @type InstanceId: String

        attr_accessor :Domain, :InstanceId

        def initialize(domain=nil, instanceid=nil)
          @Domain = domain
          @InstanceId = instanceid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeRuleLimit返回参数结构体
      class DescribeRuleLimitResponse < TencentCloud::Common::AbstractModel
        # @param Res: waf模块的规格
        # @type Res: :class:`Tencentcloud::Waf.v20180125.models.WafRuleLimit`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Res, :RequestId

        def initialize(res=nil, requestid=nil)
          @Res = res
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Res'].nil?
            @Res = WafRuleLimit.new
            @Res.deserialize(params['Res'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeScanIp请求参数结构体
      class DescribeScanIpRequest < TencentCloud::Common::AbstractModel
        # @param Ip: 要查询的ip地址
        # @type Ip: String

        attr_accessor :Ip

        def initialize(ip=nil)
          @Ip = ip
        end

        def deserialize(params)
          @Ip = params['Ip']
        end
      end

      # DescribeScanIp返回参数结构体
      class DescribeScanIpResponse < TencentCloud::Common::AbstractModel
        # @param IpList: ip列表,当入参Ip为all时，返回所有已知ip列表
        # @type IpList: Array
        # @param Bussiness: 所属业务
        # @type Bussiness: String
        # @param Characteristic: 业务特征
        # @type Characteristic: String
        # @param Descibe: 扫描说明
        # @type Descibe: String
        # @param Referer: 官方公告
        # @type Referer: String
        # @param Demo: 扫描示例
        # @type Demo: String
        # @param Target: 扫描对象
        # @type Target: String
        # @param Purpose: 扫描目的
        # @type Purpose: String
        # @param Announcement: 产品文案
        # @type Announcement: String
        # @param UpdateTime: 更新时间
        # @type UpdateTime: Integer
        # @param IpOwner: ipowner
        # @type IpOwner: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :IpList, :Bussiness, :Characteristic, :Descibe, :Referer, :Demo, :Target, :Purpose, :Announcement, :UpdateTime, :IpOwner, :RequestId

        def initialize(iplist=nil, bussiness=nil, characteristic=nil, descibe=nil, referer=nil, demo=nil, target=nil, purpose=nil, announcement=nil, updatetime=nil, ipowner=nil, requestid=nil)
          @IpList = iplist
          @Bussiness = bussiness
          @Characteristic = characteristic
          @Descibe = descibe
          @Referer = referer
          @Demo = demo
          @Target = target
          @Purpose = purpose
          @Announcement = announcement
          @UpdateTime = updatetime
          @IpOwner = ipowner
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['IpList'].nil?
            @IpList = []
            params['IpList'].each do |i|
              scanipinfo_tmp = ScanIpInfo.new
              scanipinfo_tmp.deserialize(i)
              @IpList << scanipinfo_tmp
            end
          end
          @Bussiness = params['Bussiness']
          @Characteristic = params['Characteristic']
          @Descibe = params['Descibe']
          @Referer = params['Referer']
          @Demo = params['Demo']
          @Target = params['Target']
          @Purpose = params['Purpose']
          @Announcement = params['Announcement']
          @UpdateTime = params['UpdateTime']
          @IpOwner = params['IpOwner']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSession请求参数结构体
      class DescribeSessionRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Edition: clb-waf或者sparta-waf
        # @type Edition: String

        attr_accessor :Domain, :Edition

        def initialize(domain=nil, edition=nil)
          @Domain = domain
          @Edition = edition
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Edition = params['Edition']
        end
      end

      # DescribeSession返回参数结构体
      class DescribeSessionResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.SessionData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = SessionData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSkillSecScanResult请求参数结构体
      class DescribeSkillSecScanResultRequest < TencentCloud::Common::AbstractModel
        # @param ServiceId: <p>服务ID，可通过查询大模型SDK接入列表接口（DescribeLLMSdkAccess）获取或在控制台查看</p>
        # @type ServiceId: String
        # @param ContentHash: <p>上传接口 UploadSkillSecScan 返回的检测任务唯一标识</p>
        # @type ContentHash: String
        # @param Lang: <p>返回语言。支持 zh / en，默认 zh</p>
        # @type Lang: String

        attr_accessor :ServiceId, :ContentHash, :Lang

        def initialize(serviceid=nil, contenthash=nil, lang=nil)
          @ServiceId = serviceid
          @ContentHash = contenthash
          @Lang = lang
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
          @ContentHash = params['ContentHash']
          @Lang = params['Lang']
        end
      end

      # DescribeSkillSecScanResult返回参数结构体
      class DescribeSkillSecScanResultResponse < TencentCloud::Common::AbstractModel
        # @param ResultCode: <p>总体检测结论。</p><p>枚举值：</p><ul><li>0：未知</li><li>1：命中违规</li><li>2：无违规</li></ul>
        # @type ResultCode: Integer
        # @param Data: <p>废弃，请使用AppSecResult字段</p>
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.SkillScanQueryData`
        # @param AppSecResult: <p>应用安全检测结果</p>
        # @type AppSecResult: :class:`Tencentcloud::Waf.v20180125.models.SkillAppSecResult`
        # @param ContentSecResult: <p>内容安全检测结果</p>
        # @type ContentSecResult: :class:`Tencentcloud::Waf.v20180125.models.SkillContentSecResult`
        # @param LinkSecResult: <p>链接推广检测结果</p>
        # @type LinkSecResult: Array
        # @param VirusDetectionResult: <p>病毒识别检测结果</p>
        # @type VirusDetectionResult: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResultCode, :Data, :AppSecResult, :ContentSecResult, :LinkSecResult, :VirusDetectionResult, :RequestId

        def initialize(resultcode=nil, data=nil, appsecresult=nil, contentsecresult=nil, linksecresult=nil, virusdetectionresult=nil, requestid=nil)
          @ResultCode = resultcode
          @Data = data
          @AppSecResult = appsecresult
          @ContentSecResult = contentsecresult
          @LinkSecResult = linksecresult
          @VirusDetectionResult = virusdetectionresult
          @RequestId = requestid
        end

        def deserialize(params)
          @ResultCode = params['ResultCode']
          unless params['Data'].nil?
            @Data = SkillScanQueryData.new
            @Data.deserialize(params['Data'])
          end
          unless params['AppSecResult'].nil?
            @AppSecResult = SkillAppSecResult.new
            @AppSecResult.deserialize(params['AppSecResult'])
          end
          unless params['ContentSecResult'].nil?
            @ContentSecResult = SkillContentSecResult.new
            @ContentSecResult.deserialize(params['ContentSecResult'])
          end
          unless params['LinkSecResult'].nil?
            @LinkSecResult = []
            params['LinkSecResult'].each do |i|
              skilllinksecresult_tmp = SkillLinkSecResult.new
              skilllinksecresult_tmp.deserialize(i)
              @LinkSecResult << skilllinksecresult_tmp
            end
          end
          unless params['VirusDetectionResult'].nil?
            @VirusDetectionResult = []
            params['VirusDetectionResult'].each do |i|
              skillvirusdetectionresult_tmp = SkillVirusDetectionResult.new
              skillvirusdetectionresult_tmp.deserialize(i)
              @VirusDetectionResult << skillvirusdetectionresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSpartaProtectionInfo请求参数结构体
      class DescribeSpartaProtectionInfoRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Edition: 版本
        # @type Edition: String
        # @param InstanceID: 实例
        # @type InstanceID: String

        attr_accessor :Domain, :Edition, :InstanceID

        def initialize(domain=nil, edition=nil, instanceid=nil)
          @Domain = domain
          @Edition = edition
          @InstanceID = instanceid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Edition = params['Edition']
          @InstanceID = params['InstanceID']
        end
      end

      # DescribeSpartaProtectionInfo返回参数结构体
      class DescribeSpartaProtectionInfoResponse < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param DomainId: 域名ID
        # @type DomainId: String
        # @param Cname: cname取值
        # @type Cname: String
        # @param Status: 状态
        # @type Status: String
        # @param SrcList: 源IP地址列表
        # @type SrcList: Array
        # @param CertType: 证书类型
        # @type CertType: String
        # @param Cert: 证书
        # @type Cert: String
        # @param PrivateKey: 私有密钥
        # @type PrivateKey: String
        # @param Sslid: ssl的id
        # @type Sslid: String
        # @param IsCdn: 是否是cdn
        # @type IsCdn: String
        # @param GrayAreas: 灰度区域列表
        # @type GrayAreas: Array
        # @param Engine: 引擎
        # @type Engine: String
        # @param HttpsRewrite: HTTPS重写
        # @type HttpsRewrite: String
        # @param UpstreamType: upstreamType取值
        # @type UpstreamType: String
        # @param UpstreamDomain: upstreamDomain取值
        # @type UpstreamDomain: String
        # @param UpstreamScheme: upstreamScheme取值
        # @type UpstreamScheme: String
        # @param IsHttp2: 是否是HTTP2
        # @type IsHttp2: String
        # @param IsWebsocket: 是否含有websocket
        # @type IsWebsocket: String
        # @param LoadBalance: loadBalance信息
        # @type LoadBalance: String
        # @param HttpsUpstreamPort: httpsUpstreamPort取值
        # @type HttpsUpstreamPort: String
        # @param Ports: port信息
        # @type Ports: Array
        # @param IsGray: 是否灰度
        # @type IsGray: String
        # @param Mode: 模式
        # @type Mode: String
        # @param Level: 防御等级,100,200,300
        # @type Level: String
        # @param IsKeepAlive: 与源站是否保持长连接
        # @type IsKeepAlive: String
        # @param Anycast: 0：BGP 1：Anycast
        # @type Anycast: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Domain, :DomainId, :Cname, :Status, :SrcList, :CertType, :Cert, :PrivateKey, :Sslid, :IsCdn, :GrayAreas, :Engine, :HttpsRewrite, :UpstreamType, :UpstreamDomain, :UpstreamScheme, :IsHttp2, :IsWebsocket, :LoadBalance, :HttpsUpstreamPort, :Ports, :IsGray, :Mode, :Level, :IsKeepAlive, :Anycast, :RequestId

        def initialize(domain=nil, domainid=nil, cname=nil, status=nil, srclist=nil, certtype=nil, cert=nil, privatekey=nil, sslid=nil, iscdn=nil, grayareas=nil, engine=nil, httpsrewrite=nil, upstreamtype=nil, upstreamdomain=nil, upstreamscheme=nil, ishttp2=nil, iswebsocket=nil, loadbalance=nil, httpsupstreamport=nil, ports=nil, isgray=nil, mode=nil, level=nil, iskeepalive=nil, anycast=nil, requestid=nil)
          @Domain = domain
          @DomainId = domainid
          @Cname = cname
          @Status = status
          @SrcList = srclist
          @CertType = certtype
          @Cert = cert
          @PrivateKey = privatekey
          @Sslid = sslid
          @IsCdn = iscdn
          @GrayAreas = grayareas
          @Engine = engine
          @HttpsRewrite = httpsrewrite
          @UpstreamType = upstreamtype
          @UpstreamDomain = upstreamdomain
          @UpstreamScheme = upstreamscheme
          @IsHttp2 = ishttp2
          @IsWebsocket = iswebsocket
          @LoadBalance = loadbalance
          @HttpsUpstreamPort = httpsupstreamport
          @Ports = ports
          @IsGray = isgray
          @Mode = mode
          @Level = level
          @IsKeepAlive = iskeepalive
          @Anycast = anycast
          @RequestId = requestid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @DomainId = params['DomainId']
          @Cname = params['Cname']
          @Status = params['Status']
          @SrcList = params['SrcList']
          @CertType = params['CertType']
          @Cert = params['Cert']
          @PrivateKey = params['PrivateKey']
          @Sslid = params['Sslid']
          @IsCdn = params['IsCdn']
          @GrayAreas = params['GrayAreas']
          @Engine = params['Engine']
          @HttpsRewrite = params['HttpsRewrite']
          @UpstreamType = params['UpstreamType']
          @UpstreamDomain = params['UpstreamDomain']
          @UpstreamScheme = params['UpstreamScheme']
          @IsHttp2 = params['IsHttp2']
          @IsWebsocket = params['IsWebsocket']
          @LoadBalance = params['LoadBalance']
          @HttpsUpstreamPort = params['HttpsUpstreamPort']
          unless params['Ports'].nil?
            @Ports = []
            params['Ports'].each do |i|
              portitem_tmp = PortItem.new
              portitem_tmp.deserialize(i)
              @Ports << portitem_tmp
            end
          end
          @IsGray = params['IsGray']
          @Mode = params['Mode']
          @Level = params['Level']
          @IsKeepAlive = params['IsKeepAlive']
          @Anycast = params['Anycast']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTlsVersion请求参数结构体
      class DescribeTlsVersionRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeTlsVersion返回参数结构体
      class DescribeTlsVersionResponse < TencentCloud::Common::AbstractModel
        # @param TLS: TLS信息
        # @type TLS: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TLS, :RequestId

        def initialize(tls=nil, requestid=nil)
          @TLS = tls
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TLS'].nil?
            @TLS = []
            params['TLS'].each do |i|
              tlsversion_tmp = TLSVersion.new
              tlsversion_tmp.deserialize(i)
              @TLS << tlsversion_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTopAttackDomain请求参数结构体
      class DescribeTopAttackDomainRequest < TencentCloud::Common::AbstractModel
        # @param FromTime: 查询起始时间
        # @type FromTime: String
        # @param ToTime: 查询结束时间
        # @type ToTime: String
        # @param Count: TOP N,可从0-10选择，默认是10
        # @type Count: Integer
        # @param Edition: 只有两个值有效，sparta-waf，clb-waf，不传则不过滤
        # @type Edition: String
        # @param InstanceID: WAF实例ID，不传则不过滤
        # @type InstanceID: String

        attr_accessor :FromTime, :ToTime, :Count, :Edition, :InstanceID

        def initialize(fromtime=nil, totime=nil, count=nil, edition=nil, instanceid=nil)
          @FromTime = fromtime
          @ToTime = totime
          @Count = count
          @Edition = edition
          @InstanceID = instanceid
        end

        def deserialize(params)
          @FromTime = params['FromTime']
          @ToTime = params['ToTime']
          @Count = params['Count']
          @Edition = params['Edition']
          @InstanceID = params['InstanceID']
        end
      end

      # DescribeTopAttackDomain返回参数结构体
      class DescribeTopAttackDomainResponse < TencentCloud::Common::AbstractModel
        # @param CC: CC攻击域名列表
        # @type CC: Array
        # @param Web: Web攻击域名列表
        # @type Web: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CC, :Web, :RequestId

        def initialize(cc=nil, web=nil, requestid=nil)
          @CC = cc
          @Web = web
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CC'].nil?
            @CC = []
            params['CC'].each do |i|
              kvint_tmp = KVInt.new
              kvint_tmp.deserialize(i)
              @CC << kvint_tmp
            end
          end
          unless params['Web'].nil?
            @Web = []
            params['Web'].each do |i|
              kvint_tmp = KVInt.new
              kvint_tmp.deserialize(i)
              @Web << kvint_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTopics请求参数结构体
      class DescribeTopicsRequest < TencentCloud::Common::AbstractModel
        # @param Filters: <ul><li>topicName 按照【日志主题名称】进行过滤，默认为模糊匹配，Filter.Values 当要查询访问日志时为access，查询攻击日志时为attack</li></ul>注意：每次请求的 Filters 的上限为10，Filter.Values 的上限为100。
        # @type Filters: Array
        # @param Offset: <p>分页的偏移量，默认值为0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页限制数目，默认值为20，最大值100。</p>
        # @type Limit: Integer
        # @param PreciseSearch: <p>控制Filters相关字段是否为精确匹配。</p><ul><li>0: 默认值，topicName 和 logsetName 模糊匹配</li><li>1: topicName   精确匹配</li><li>2: logsetName精确匹配</li><li>3: topicName 和logsetName 都精确匹配</li></ul>
        # @type PreciseSearch: Integer
        # @param BizType: <p>主题类型</p><ul><li>0:日志主题，默认值</li><li>1:指标主题</li></ul>
        # @type BizType: Integer

        attr_accessor :Filters, :Offset, :Limit, :PreciseSearch, :BizType

        def initialize(filters=nil, offset=nil, limit=nil, precisesearch=nil, biztype=nil)
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @PreciseSearch = precisesearch
          @BizType = biztype
        end

        def deserialize(params)
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtercls_tmp = FilterCls.new
              filtercls_tmp.deserialize(i)
              @Filters << filtercls_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
          @PreciseSearch = params['PreciseSearch']
          @BizType = params['BizType']
        end
      end

      # DescribeTopics返回参数结构体
      class DescribeTopicsResponse < TencentCloud::Common::AbstractModel
        # @param Topics: <p>日志主题列表</p>
        # @type Topics: Array
        # @param TotalCount: <p>总数目</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Topics, :TotalCount, :RequestId

        def initialize(topics=nil, totalcount=nil, requestid=nil)
          @Topics = topics
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Topics'].nil?
            @Topics = []
            params['Topics'].each do |i|
              topicinfo_tmp = TopicInfo.new
              topicinfo_tmp.deserialize(i)
              @Topics << topicinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserCdcClbWafRegions请求参数结构体
      class DescribeUserCdcClbWafRegionsRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeUserCdcClbWafRegions返回参数结构体
      class DescribeUserCdcClbWafRegionsResponse < TencentCloud::Common::AbstractModel
        # @param Data: CdcRegion的类型描述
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
              cdcregion_tmp = CdcRegion.new
              cdcregion_tmp.deserialize(i)
              @Data << cdcregion_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserClbWafRegions请求参数结构体
      class DescribeUserClbWafRegionsRequest < TencentCloud::Common::AbstractModel
        # @param AlbType: 流量来源，不填默认clb。clb：负载均衡器，tsegw：云原生API网关，scf：云函数，apisix：腾讯云上其他网关
        # @type AlbType: String

        attr_accessor :AlbType

        def initialize(albtype=nil)
          @AlbType = albtype
        end

        def deserialize(params)
          @AlbType = params['AlbType']
        end
      end

      # DescribeUserClbWafRegions返回参数结构体
      class DescribeUserClbWafRegionsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 地域（标准的ap-格式）列表
        # @type Data: Array
        # @param RichDatas: 包含详细属性的地域信息
        # @type RichDatas: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RichDatas, :RequestId

        def initialize(data=nil, richdatas=nil, requestid=nil)
          @Data = data
          @RichDatas = richdatas
          @RequestId = requestid
        end

        def deserialize(params)
          @Data = params['Data']
          unless params['RichDatas'].nil?
            @RichDatas = []
            params['RichDatas'].each do |i|
              clbwafregionitem_tmp = ClbWafRegionItem.new
              clbwafregionitem_tmp.deserialize(i)
              @RichDatas << clbwafregionitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserDomainInfo请求参数结构体
      class DescribeUserDomainInfoRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeUserDomainInfo返回参数结构体
      class DescribeUserDomainInfoResponse < TencentCloud::Common::AbstractModel
        # @param UsersInfo: saas和clb域名信息
        # @type UsersInfo: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :UsersInfo, :RequestId

        def initialize(usersinfo=nil, requestid=nil)
          @UsersInfo = usersinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['UsersInfo'].nil?
            @UsersInfo = []
            params['UsersInfo'].each do |i|
              userdomaininfo_tmp = UserDomainInfo.new
              userdomaininfo_tmp.deserialize(i)
              @UsersInfo << userdomaininfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserLevel请求参数结构体
      class DescribeUserLevelRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String

        attr_accessor :Domain

        def initialize(domain=nil)
          @Domain = domain
        end

        def deserialize(params)
          @Domain = params['Domain']
        end
      end

      # DescribeUserLevel返回参数结构体
      class DescribeUserLevelResponse < TencentCloud::Common::AbstractModel
        # @param Level: 300:正常 400:严格
        # @type Level: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Level, :RequestId

        def initialize(level=nil, requestid=nil)
          @Level = level
          @RequestId = requestid
        end

        def deserialize(params)
          @Level = params['Level']
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserSignatureClass请求参数结构体
      class DescribeUserSignatureClassRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 查询域名
        # @type Domain: String

        attr_accessor :Domain

        def initialize(domain=nil)
          @Domain = domain
        end

        def deserialize(params)
          @Domain = params['Domain']
        end
      end

      # DescribeUserSignatureClass返回参数结构体
      class DescribeUserSignatureClassResponse < TencentCloud::Common::AbstractModel
        # @param Total: 规则类型数量
        # @type Total: Integer
        # @param RuleTypeList: 规则类型列表及信息
        # @type RuleTypeList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :RuleTypeList, :RequestId

        def initialize(total=nil, ruletypelist=nil, requestid=nil)
          @Total = total
          @RuleTypeList = ruletypelist
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['RuleTypeList'].nil?
            @RuleTypeList = []
            params['RuleTypeList'].each do |i|
              ruletype_tmp = RuleType.new
              ruletype_tmp.deserialize(i)
              @RuleTypeList << ruletype_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserSignatureRule请求参数结构体
      class DescribeUserSignatureRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要查询的域名
        # @type Domain: String
        # @param Offset: 分页
        # @type Offset: Integer
        # @param Limit: 每页容量
        # @type Limit: Integer
        # @param By: 排序字段，支持 signature_id, modify_time
        # @type By: String
        # @param Order: 排序方式
        # @type Order: String
        # @param Filters: 筛选条件，支持 MainClassName，SubClassID ,CveID, Status, ID;  ID为规则id
        # @type Filters: Array

        attr_accessor :Domain, :Offset, :Limit, :By, :Order, :Filters

        def initialize(domain=nil, offset=nil, limit=nil, by=nil, order=nil, filters=nil)
          @Domain = domain
          @Offset = offset
          @Limit = limit
          @By = by
          @Order = order
          @Filters = filters
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @By = params['By']
          @Order = params['Order']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
        end
      end

      # DescribeUserSignatureRule返回参数结构体
      class DescribeUserSignatureRuleResponse < TencentCloud::Common::AbstractModel
        # @param Total: 规则总数
        # @type Total: Integer
        # @param Rules: 规则列表
        # @type Rules: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Rules, :RequestId

        def initialize(total=nil, rules=nil, requestid=nil)
          @Total = total
          @Rules = rules
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              usersignaturerule_tmp = UserSignatureRule.new
              usersignaturerule_tmp.deserialize(i)
              @Rules << usersignaturerule_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserSignatureRuleV2请求参数结构体
      class DescribeUserSignatureRuleV2Request < TencentCloud::Common::AbstractModel
        # @param Domain: 需要查询的域名
        # @type Domain: String
        # @param Offset: 分页
        # @type Offset: Integer
        # @param Limit: 每页容量
        # @type Limit: Integer
        # @param By: 排序字段，支持 signature_id, modify_time
        # @type By: String
        # @param Order: 排序方式
        # @type Order: String
        # @param Filters: 筛选条件，支持 MainClassName，SubClassID ,CveID, Status, ID;  ID为规则id
        # @type Filters: Array

        attr_accessor :Domain, :Offset, :Limit, :By, :Order, :Filters

        def initialize(domain=nil, offset=nil, limit=nil, by=nil, order=nil, filters=nil)
          @Domain = domain
          @Offset = offset
          @Limit = limit
          @By = by
          @Order = order
          @Filters = filters
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @By = params['By']
          @Order = params['Order']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filtersitemnew_tmp = FiltersItemNew.new
              filtersitemnew_tmp.deserialize(i)
              @Filters << filtersitemnew_tmp
            end
          end
        end
      end

      # DescribeUserSignatureRuleV2返回参数结构体
      class DescribeUserSignatureRuleV2Response < TencentCloud::Common::AbstractModel
        # @param Total: 规则总数
        # @type Total: Integer
        # @param Rules: 规则列表
        # @type Rules: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Rules, :RequestId

        def initialize(total=nil, rules=nil, requestid=nil)
          @Total = total
          @Rules = rules
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              usersignaturerule_tmp = UserSignatureRule.new
              usersignaturerule_tmp.deserialize(i)
              @Rules << usersignaturerule_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeVipInfo请求参数结构体
      class DescribeVipInfoRequest < TencentCloud::Common::AbstractModel
        # @param InstanceIds: waf实例id列表
        # @type InstanceIds: Array

        attr_accessor :InstanceIds

        def initialize(instanceids=nil)
          @InstanceIds = instanceids
        end

        def deserialize(params)
          @InstanceIds = params['InstanceIds']
        end
      end

      # DescribeVipInfo返回参数结构体
      class DescribeVipInfoResponse < TencentCloud::Common::AbstractModel
        # @param VipInfo: VIP信息
        # @type VipInfo: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VipInfo, :RequestId

        def initialize(vipinfo=nil, requestid=nil)
          @VipInfo = vipinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['VipInfo'].nil?
            @VipInfo = []
            params['VipInfo'].each do |i|
              vipinfo_tmp = VipInfo.new
              vipinfo_tmp.deserialize(i)
              @VipInfo << vipinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeWafAutoDenyRules请求参数结构体
      class DescribeWafAutoDenyRulesRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param InstanceId: 实例Id
        # @type InstanceId: String

        attr_accessor :Domain, :InstanceId

        def initialize(domain=nil, instanceid=nil)
          @Domain = domain
          @InstanceId = instanceid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeWafAutoDenyRules返回参数结构体
      class DescribeWafAutoDenyRulesResponse < TencentCloud::Common::AbstractModel
        # @param AttackThreshold: 攻击次数阈值
        # @type AttackThreshold: Integer
        # @param TimeThreshold: 攻击时间阈值
        # @type TimeThreshold: Integer
        # @param DenyTimeThreshold: 自动封禁时间
        # @type DenyTimeThreshold: Integer
        # @param DefenseStatus: 自动封禁状态
        # @type DefenseStatus: Integer
        # @param Source: 数据来源Source字段 custom-自定义(默认)、batch-domain-批量域名
        # @type Source: String
        # @param HWState: 重保护网域名状态
        # @type HWState: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AttackThreshold, :TimeThreshold, :DenyTimeThreshold, :DefenseStatus, :Source, :HWState, :RequestId

        def initialize(attackthreshold=nil, timethreshold=nil, denytimethreshold=nil, defensestatus=nil, source=nil, hwstate=nil, requestid=nil)
          @AttackThreshold = attackthreshold
          @TimeThreshold = timethreshold
          @DenyTimeThreshold = denytimethreshold
          @DefenseStatus = defensestatus
          @Source = source
          @HWState = hwstate
          @RequestId = requestid
        end

        def deserialize(params)
          @AttackThreshold = params['AttackThreshold']
          @TimeThreshold = params['TimeThreshold']
          @DenyTimeThreshold = params['DenyTimeThreshold']
          @DefenseStatus = params['DefenseStatus']
          @Source = params['Source']
          @HWState = params['HWState']
          @RequestId = params['RequestId']
        end
      end

      # DescribeWafAutoDenyStatus请求参数结构体
      class DescribeWafAutoDenyStatusRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeWafAutoDenyStatus返回参数结构体
      class DescribeWafAutoDenyStatusResponse < TencentCloud::Common::AbstractModel
        # @param WafAutoDenyDetails: WAF 自动封禁详情
        # @type WafAutoDenyDetails: :class:`Tencentcloud::Waf.v20180125.models.AutoDenyDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :WafAutoDenyDetails, :RequestId

        def initialize(wafautodenydetails=nil, requestid=nil)
          @WafAutoDenyDetails = wafautodenydetails
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['WafAutoDenyDetails'].nil?
            @WafAutoDenyDetails = AutoDenyDetail.new
            @WafAutoDenyDetails.deserialize(params['WafAutoDenyDetails'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeWafThreatenIntelligence请求参数结构体
      class DescribeWafThreatenIntelligenceRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeWafThreatenIntelligence返回参数结构体
      class DescribeWafThreatenIntelligenceResponse < TencentCloud::Common::AbstractModel
        # @param WafThreatenIntelligenceDetails: WAF 威胁情报封禁信息
        # @type WafThreatenIntelligenceDetails: :class:`Tencentcloud::Waf.v20180125.models.WafThreatenIntelligenceDetails`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :WafThreatenIntelligenceDetails, :RequestId

        def initialize(wafthreatenintelligencedetails=nil, requestid=nil)
          @WafThreatenIntelligenceDetails = wafthreatenintelligencedetails
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['WafThreatenIntelligenceDetails'].nil?
            @WafThreatenIntelligenceDetails = WafThreatenIntelligenceDetails.new
            @WafThreatenIntelligenceDetails.deserialize(params['WafThreatenIntelligenceDetails'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeWebshellStatus请求参数结构体
      class DescribeWebshellStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String

        attr_accessor :Domain

        def initialize(domain=nil)
          @Domain = domain
        end

        def deserialize(params)
          @Domain = params['Domain']
        end
      end

      # DescribeWebshellStatus返回参数结构体
      class DescribeWebshellStatusResponse < TencentCloud::Common::AbstractModel
        # @param Domain: webshell域名
        # @type Domain: String
        # @param Status: 开关状态
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Domain, :Status, :RequestId

        def initialize(domain=nil, status=nil, requestid=nil)
          @Domain = domain
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # DestroyPostCKafkaFlow请求参数结构体
      class DestroyPostCKafkaFlowRequest < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>投递流的流ID，可以通过DescribePostCKafkaFlows接口获取</p>
        # @type FlowId: Integer
        # @param LogType: <p>1-访问日志，2-攻击日志，默认为访问日志。</p>
        # @type LogType: Integer

        attr_accessor :FlowId, :LogType

        def initialize(flowid=nil, logtype=nil)
          @FlowId = flowid
          @LogType = logtype
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @LogType = params['LogType']
        end
      end

      # DestroyPostCKafkaFlow返回参数结构体
      class DestroyPostCKafkaFlowResponse < TencentCloud::Common::AbstractModel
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

      # DestroyPostCLSFlow请求参数结构体
      class DestroyPostCLSFlowRequest < TencentCloud::Common::AbstractModel
        # @param FlowId: 投递流的流ID
        # @type FlowId: Integer
        # @param LogType: 1-访问日志，2-攻击日志，默认为访问日志。
        # @type LogType: Integer

        attr_accessor :FlowId, :LogType

        def initialize(flowid=nil, logtype=nil)
          @FlowId = flowid
          @LogType = logtype
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @LogType = params['LogType']
        end
      end

      # DestroyPostCLSFlow返回参数结构体
      class DestroyPostCLSFlowResponse < TencentCloud::Common::AbstractModel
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

      # domain列表
      class DomainInfo < TencentCloud::Common::AbstractModel
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param DomainId: <p>域名ID</p>
        # @type DomainId: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param Cname: <p>cname地址</p>
        # @type Cname: String
        # @param Edition: <p>域名所属实例类型。<br>sparta-waf：SaaS型WAF实例<br>clb-waf：负载均衡型WAF实例<br>cdc-clb-waf：CDC环境下负载均衡型WAF实例</p>
        # @type Edition: String
        # @param Region: <p>地域。<br>&quot;多伦多&quot;: &quot;ca&quot;<br>&quot;广州&quot;: &quot;gz&quot;<br>&quot;成都&quot;: &quot;cd&quot;<br>&quot;福州&quot;: &quot;fzec&quot;<br>&quot;深圳&quot;: &quot;szx&quot;<br>&quot;印度&quot;: &quot;in&quot;<br>&quot;济南&quot;: &quot;jnec&quot;<br>&quot;重庆&quot;: &quot;cq&quot;<br>&quot;天津&quot;: &quot;tsn&quot;<br>&quot;欧洲东北&quot;: &quot;ru&quot;<br>&quot;南京&quot;: &quot;nj&quot;<br>&quot;美国硅谷&quot;: &quot;usw&quot;<br>&quot;泰国&quot;: &quot;th&quot;<br>&quot;广州Open&quot;: &quot;gzopen&quot;<br>&quot;深圳金融&quot;: &quot;szjr&quot;<br>&quot;法兰克福&quot;: &quot;de&quot;<br>&quot;日本&quot;: &quot;jp&quot;<br>&quot;弗吉尼亚&quot;: &quot;use&quot;<br>&quot;北京&quot;: &quot;bj&quot;<br>&quot;中国香港&quot;: &quot;hk&quot;<br>&quot;杭州&quot;: &quot;hzec&quot;<br>&quot;北京金融&quot;: &quot;bjjr&quot;<br>&quot;上海金融&quot;: &quot;shjr&quot;<br>&quot;台北&quot;: &quot;tpe&quot;<br>&quot;首尔&quot;: &quot;kr&quot;<br>&quot;上海&quot;: &quot;sh&quot;<br>&quot;新加坡&quot;: &quot;sg&quot;<br>&quot;清远&quot;: &quot;qy&quot;<br>与 ApRegion 表达同一含义、格式不同：本字段为地域缩写，ApRegion 为腾讯云标准 ap-xxx 格式</p>
        # @type Region: String
        # @param InstanceName: <p>实例名</p>
        # @type InstanceName: String
        # @param ClsStatus: <p>访问日志开关状态。<br>0：关闭<br>1：开启</p>
        # @type ClsStatus: Integer
        # @param FlowMode: <p>负载均衡型WAF使用模式。<br>0：镜像模式<br>1：清洗模式</p>
        # @type FlowMode: Integer
        # @param Status: <p>waf开关状态。<br>0：关闭<br>1：开启</p>
        # @type Status: Integer
        # @param Mode: <p>规则引擎防护模式。<br>0：观察模式<br>1：拦截模式</p>
        # @type Mode: Integer
        # @param Engine: <p>规则引擎和AI引擎防护模式联合状态。<br>1:初始状态,规则引擎拦截&amp;&amp;AI引擎未操作开关状态<br>10：规则引擎观察&amp;&amp;AI引擎关闭模式<br>11：规则引擎观察&amp;&amp;AI引擎观察模式<br>12：规则引擎观察&amp;&amp;AI引擎拦截模式<br>20：规则引擎拦截&amp;&amp;AI引擎关闭模式<br>21：规则引擎拦截&amp;&amp;AI引擎观察模式<br>22：规则引擎拦截&amp;&amp;AI引擎拦截模式</p>
        # @type Engine: Integer
        # @param CCList: <p>沙箱集群回源出口IP列表</p>
        # @type CCList: Array
        # @param RsList: <p>生产集群回源出口IP列表</p>
        # @type RsList: Array
        # @param Ports: <p>服务端口配置</p>
        # @type Ports: Array
        # @param LoadBalancerSet: <p>负载均衡器相关配置</p>
        # @type LoadBalancerSet: Array
        # @param AppId: <p>用户id</p>
        # @type AppId: Integer
        # @param State: <p>SAAS型WAF域名状态：<br>-2：配置下发失败<br>-1：配置下发中<br>0：DNS解析中<br>1：无DNS解析记录，请接入WAF<br>10：DNS解析未知，域名启用了代理<br>11：DNS解析异常，使用A记录接入WAF IP<br>200：检测源站不可达<br>220：源站不支持长连接<br>311：证书过期<br>312：证书即将过期<br>310：证书异常<br>316：备案异常<br>5：WAF回源已变更<br>负载均衡型WAF域名LB监听器状态：<br>0：操作成功<br>4：正在绑定LB<br>6：正在解绑LB<br>7：解绑LB失败<br>8：绑定LB失败<br>10：内部错误</p>
        # @type State: Integer
        # @param ApRegion: 域名所在地域，腾讯云标准地域格式
        # 参数格式：形如 ap-guangzhou
        # 与 Region 表达同一含义、格式不同：Region 为地域缩写，本字段为标准地域名数组。负载均衡型多地域接入时数组可含多个元素
        # 出参在可识别时填充，无法识别的地域不返回对应元素
        # 枚举值：
        # ap-guangzhou：广州
        # ap-shanghai：上海
        # ap-beijing：北京
        # ap-chengdu：成都
        # ap-chongqing：重庆
        # ap-hongkong：中国香港
        # ap-nanjing：南京
        # ap-tianjin：天津
        # ap-shenzhen：深圳
        # ap-qingyuan：清远
        # ap-guangzhou-open：广州Open
        # ap-shenzhen-fsi：深圳金融
        # ap-beijing-fsi：北京金融
        # ap-shanghai-fsi：上海金融
        # ap-hangzhou-ec：杭州
        # ap-fuzhou-ec：福州
        # ap-jinan-ec：济南
        # ap-wuhan-ec：武汉
        # ap-changsha-ec：长沙
        # ap-hefei-ec：合肥
        # ap-shenyang-ec：沈阳
        # ap-xian-ec：西安
        # ap-xibei-ec：西北
        # ap-shijiazhuang-ec：石家庄
        # ap-zhengzhou-ec：郑州
        # ap-qingyuan-xinan：清远信安
        # ap-shanghai-adc：上海ADC
        # ap-shanghai-wxp-ops：上海无线城市运营
        # ap-singapore：新加坡
        # ap-seoul：首尔
        # ap-tokyo：东京
        # ap-osaka：大阪
        # ap-mumbai：孟买
        # ap-bangkok：曼谷
        # ap-jakarta：雅加达
        # ap-taipei：台北
        # ap-johorbahru：柔佛巴鲁
        # eu-frankfurt：法兰克福
        # eu-moscow：莫斯科
        # na-ashburn：弗吉尼亚
        # na-siliconvalley：硅谷
        # na-toronto：多伦多
        # sa-saopaulo：圣保罗
        # me-saudi-arabia：沙特阿拉伯
        # @type ApRegion: Array
        # @param DnssecCname: DNSSEC CNAME 地址。客户开启 DNSSEC CNAME 校验后，将业务域名 CNAME 到该地址即可接入。开关关闭、非 SaaS CNAME 接入或无法映射时为空字符串。
        # 默认值：""
        # @type DnssecCname: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param ModifyTime: <p>编辑时间</p>
        # @type ModifyTime: String
        # @param Ipv6Status: <p>Ipv6开关状态。<br>0：关闭<br>1：开启</p>
        # @type Ipv6Status: Integer
        # @param BotStatus: <p>BOT开关状态。<br>0：关闭<br>1：关闭<br>2：开启<br>3：开启</p>
        # @type BotStatus: Integer
        # @param Level: <p>实例版本信息。<br>101：小微敏捷版<br>102：小微超轻版<br>2：高级版<br>3：企业版<br>4：旗舰版<br>6：独享版</p>
        # @type Level: Integer
        # @param PostCLSStatus: <p>投递CLS状态。<br>0：关闭<br>1：开启</p>
        # @type PostCLSStatus: Integer
        # @param PostCKafkaStatus: <p>投递CKafka状态。<br>0：关闭<br>1：开启</p>
        # @type PostCKafkaStatus: Integer
        # @param CdcClusters: <p>cdc实例域名接入的集群信息,非cdc实例忽略。</p>
        # @type CdcClusters: String
        # @param ApiStatus: <p>api安全开关状态。<br>0：关闭<br>1：开启</p>
        # @type ApiStatus: Integer
        # @param AlbType: <p>应用型负载均衡类型，默认clb。<br>clb：七层负载均衡器类型<br>apisix：apisix网关型</p>
        # @type AlbType: String
        # @param SgState: <p>安全组状态。<br>0：不展示<br>1：非腾讯云源站<br>2：安全组绑定失败<br>3：安全组发生变更</p>
        # @type SgState: Integer
        # @param SgDetail: <p>安全组状态的详细解释</p>
        # @type SgDetail: String
        # @param CloudType: <p>域名云环境。hybrid：混合云域名<br>public：公有云域名</p>
        # @type CloudType: String
        # @param Note: <p>域名备注信息</p>
        # @type Note: String
        # @param SrcList: <p>SAASWAF源站IP列表</p>
        # @type SrcList: Array
        # @param UpstreamDomainList: <p>SAASWAF源站域名列表</p>
        # @type UpstreamDomainList: Array
        # @param SgID: <p>安全组ID</p>
        # @type SgID: String
        # @param AccessStatus: <p>clbwaf接入状态，0代表“尚无流量接入”，1代表“流量接入”，2代表“CLB监听器已注销”，3代表“配置生效中”，4代表“配置下发失败中”</p>
        # @type AccessStatus: Integer
        # @param Labels: <p>域名标签</p>
        # @type Labels: Array
        # @param PrivateVipStatus: <p>saaswaf独享ip状态，0是关闭，1是开启，2是开启中</p>
        # @type PrivateVipStatus: Integer
        # @param IsREIP: <p>代表是否是四层clbwaf域名</p>
        # @type IsREIP: Integer
        # @param REIPObjectId: <p>四层关联的对象ID</p>
        # @type REIPObjectId: String
        # @param TagInfos: <p>标签结构体</p>
        # @type TagInfos: Array
        # @param LLMStatus: <p>大模型开关</p><p>枚举值：</p><ul><li>0： 大模型开关关闭状态</li><li>1： 大模型开关开启状态</li></ul>
        # @type LLMStatus: Integer

        attr_accessor :Domain, :DomainId, :InstanceId, :Cname, :Edition, :Region, :InstanceName, :ClsStatus, :FlowMode, :Status, :Mode, :Engine, :CCList, :RsList, :Ports, :LoadBalancerSet, :AppId, :State, :ApRegion, :DnssecCname, :CreateTime, :ModifyTime, :Ipv6Status, :BotStatus, :Level, :PostCLSStatus, :PostCKafkaStatus, :CdcClusters, :ApiStatus, :AlbType, :SgState, :SgDetail, :CloudType, :Note, :SrcList, :UpstreamDomainList, :SgID, :AccessStatus, :Labels, :PrivateVipStatus, :IsREIP, :REIPObjectId, :TagInfos, :LLMStatus

        def initialize(domain=nil, domainid=nil, instanceid=nil, cname=nil, edition=nil, region=nil, instancename=nil, clsstatus=nil, flowmode=nil, status=nil, mode=nil, engine=nil, cclist=nil, rslist=nil, ports=nil, loadbalancerset=nil, appid=nil, state=nil, apregion=nil, dnsseccname=nil, createtime=nil, modifytime=nil, ipv6status=nil, botstatus=nil, level=nil, postclsstatus=nil, postckafkastatus=nil, cdcclusters=nil, apistatus=nil, albtype=nil, sgstate=nil, sgdetail=nil, cloudtype=nil, note=nil, srclist=nil, upstreamdomainlist=nil, sgid=nil, accessstatus=nil, labels=nil, privatevipstatus=nil, isreip=nil, reipobjectid=nil, taginfos=nil, llmstatus=nil)
          @Domain = domain
          @DomainId = domainid
          @InstanceId = instanceid
          @Cname = cname
          @Edition = edition
          @Region = region
          @InstanceName = instancename
          @ClsStatus = clsstatus
          @FlowMode = flowmode
          @Status = status
          @Mode = mode
          @Engine = engine
          @CCList = cclist
          @RsList = rslist
          @Ports = ports
          @LoadBalancerSet = loadbalancerset
          @AppId = appid
          @State = state
          @ApRegion = apregion
          @DnssecCname = dnsseccname
          @CreateTime = createtime
          @ModifyTime = modifytime
          @Ipv6Status = ipv6status
          @BotStatus = botstatus
          @Level = level
          @PostCLSStatus = postclsstatus
          @PostCKafkaStatus = postckafkastatus
          @CdcClusters = cdcclusters
          @ApiStatus = apistatus
          @AlbType = albtype
          @SgState = sgstate
          @SgDetail = sgdetail
          @CloudType = cloudtype
          @Note = note
          @SrcList = srclist
          @UpstreamDomainList = upstreamdomainlist
          @SgID = sgid
          @AccessStatus = accessstatus
          @Labels = labels
          @PrivateVipStatus = privatevipstatus
          @IsREIP = isreip
          @REIPObjectId = reipobjectid
          @TagInfos = taginfos
          @LLMStatus = llmstatus
        end

        def deserialize(params)
          @Domain = params['Domain']
          @DomainId = params['DomainId']
          @InstanceId = params['InstanceId']
          @Cname = params['Cname']
          @Edition = params['Edition']
          @Region = params['Region']
          @InstanceName = params['InstanceName']
          @ClsStatus = params['ClsStatus']
          @FlowMode = params['FlowMode']
          @Status = params['Status']
          @Mode = params['Mode']
          @Engine = params['Engine']
          @CCList = params['CCList']
          @RsList = params['RsList']
          unless params['Ports'].nil?
            @Ports = []
            params['Ports'].each do |i|
              portinfo_tmp = PortInfo.new
              portinfo_tmp.deserialize(i)
              @Ports << portinfo_tmp
            end
          end
          unless params['LoadBalancerSet'].nil?
            @LoadBalancerSet = []
            params['LoadBalancerSet'].each do |i|
              loadbalancerpackagenew_tmp = LoadBalancerPackageNew.new
              loadbalancerpackagenew_tmp.deserialize(i)
              @LoadBalancerSet << loadbalancerpackagenew_tmp
            end
          end
          @AppId = params['AppId']
          @State = params['State']
          @ApRegion = params['ApRegion']
          @DnssecCname = params['DnssecCname']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @Ipv6Status = params['Ipv6Status']
          @BotStatus = params['BotStatus']
          @Level = params['Level']
          @PostCLSStatus = params['PostCLSStatus']
          @PostCKafkaStatus = params['PostCKafkaStatus']
          @CdcClusters = params['CdcClusters']
          @ApiStatus = params['ApiStatus']
          @AlbType = params['AlbType']
          @SgState = params['SgState']
          @SgDetail = params['SgDetail']
          @CloudType = params['CloudType']
          @Note = params['Note']
          @SrcList = params['SrcList']
          @UpstreamDomainList = params['UpstreamDomainList']
          @SgID = params['SgID']
          @AccessStatus = params['AccessStatus']
          @Labels = params['Labels']
          @PrivateVipStatus = params['PrivateVipStatus']
          @IsREIP = params['IsREIP']
          @REIPObjectId = params['REIPObjectId']
          unless params['TagInfos'].nil?
            @TagInfos = []
            params['TagInfos'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagInfos << taginfo_tmp
            end
          end
          @LLMStatus = params['LLMStatus']
        end
      end

      # waf 域名扩展套餐
      class DomainPackageNew < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源ID
        # @type ResourceIds: String
        # @param ValidTime: 过期时间
        # @type ValidTime: String
        # @param RenewFlag: 是否自动续费，1：自动续费，0：不自动续费
        # @type RenewFlag: Integer
        # @param Count: 套餐购买个数
        # @type Count: Integer
        # @param Region: 套餐购买地域，clb-waf暂时没有用到
        # @type Region: String

        attr_accessor :ResourceIds, :ValidTime, :RenewFlag, :Count, :Region

        def initialize(resourceids=nil, validtime=nil, renewflag=nil, count=nil, region=nil)
          @ResourceIds = resourceids
          @ValidTime = validtime
          @RenewFlag = renewflag
          @Count = count
          @Region = region
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @ValidTime = params['ValidTime']
          @RenewFlag = params['RenewFlag']
          @Count = params['Count']
          @Region = params['Region']
        end
      end

      # 域名-规则id结构体
      class DomainRuleId < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param RuleId: 规则id
        # @type RuleId: String

        attr_accessor :Domain, :RuleId

        def initialize(domain=nil, ruleid=nil)
          @Domain = domain
          @RuleId = ruleid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @RuleId = params['RuleId']
        end
      end

      # 唯一定位Domain
      class DomainURI < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Edition: 版本
        # @type Edition: String
        # @param InstanceID: 实例ID
        # @type InstanceID: String

        attr_accessor :Domain, :Edition, :InstanceID

        def initialize(domain=nil, edition=nil, instanceid=nil)
          @Domain = domain
          @Edition = edition
          @InstanceID = instanceid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Edition = params['Edition']
          @InstanceID = params['InstanceID']
        end
      end

      # SaaS型WAF域名详情
      class DomainsPartInfo < TencentCloud::Common::AbstractModel
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param DomainId: <p>域名唯一ID</p>
        # @type DomainId: String
        # @param InstanceId: <p>域名所属实例唯一ID</p>
        # @type InstanceId: String
        # @param Edition: <p>域名所属实例类型</p>
        # @type Edition: String
        # @param InstanceName: <p>域名所属实例名</p>
        # @type InstanceName: String
        # @param Cert: <p>证书</p>
        # @type Cert: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param ModifyTime: <p>更新时间</p>
        # @type ModifyTime: String
        # @param Engine: <p>规则引擎和AI引擎防护模式联合状态。<br>1:初始状态,规则引擎拦截&amp;&amp;AI引擎未操作开关状态<br>10：规则引擎观察&amp;&amp;AI引擎关闭模式<br>11：规则引擎观察&amp;&amp;AI引擎观察模式<br>12：规则引擎观察&amp;&amp;AI引擎拦截模式<br>20：规则引擎拦截&amp;&amp;AI引擎关闭模式<br>21：规则引擎拦截&amp;&amp;AI引擎观察模式<br>22：规则引擎拦截&amp;&amp;AI引擎拦截模式</p>
        # @type Engine: Integer
        # @param HttpsRewrite: <p>是否开启HTTP强制跳转到HTTPS。<br>0：不强制跳转<br>1：开启强制跳转</p>
        # @type HttpsRewrite: Integer
        # @param HttpsUpstreamPort: <p>HTTPS回源端口</p>
        # @type HttpsUpstreamPort: String
        # @param IsCdn: <p>waf前是否部署有七层代理服务。<br>0：没有部署代理服务<br>1：有部署代理服务，waf将使用XFF获取客户端IP<br>2：有部署代理服务，waf将使用remote_addr获取客户端IP<br>3：有部署代理服务，waf将使用ip_headers中的自定义header获取客户端IP</p>
        # @type IsCdn: Integer
        # @param IsGray: <p>是否开启灰度。</p>
        # @type IsGray: Integer
        # @param IsHttp2: <p>是否开启HTTP2，需要开启HTTPS协议支持。<br>0：关闭<br>1：开启</p>
        # @type IsHttp2: Integer
        # @param IsWebsocket: <p>是否开启WebSocket支持。<br>0：关闭<br>1：开启</p>
        # @type IsWebsocket: Integer
        # @param LoadBalance: <p>回源负载均衡策略。<br>0：轮询<br>1：IP hash<br>2：加权轮询</p>
        # @type LoadBalance: Integer
        # @param Mode: <p>防护模式。<br>0：观察模式<br>1：拦截模式</p>
        # @type Mode: Integer
        # @param PrivateKey: <p>自有证书的私钥</p>
        # @type PrivateKey: String
        # @param SSLId: <p>CertType为2时，需要填充此参数，表示腾讯云SSL平台托管的证书id</p>
        # @type SSLId: String
        # @param UpstreamDomain: <p>域名回源时的回源域名。UpstreamType为1时，需要填充此字段</p>
        # @type UpstreamDomain: String
        # @param UpstreamType: <p>回源类型。<br>0：通过IP回源<br>1：通过域名回源</p>
        # @type UpstreamType: Integer
        # @param SrcList: <p>IP回源时的回源IP列表。UpstreamType为0时，需要填充此字段</p>
        # @type SrcList: Array
        # @param Ports: <p>域名端口配置</p>
        # @type Ports: Array
        # @param CertType: <p>证书类型。<br>0：仅配置HTTP监听端口，没有证书<br>1：证书来源为自有证书<br>2：证书来源为托管证书</p>
        # @type CertType: Integer
        # @param UpstreamScheme: <p>服务配置有HTTPS端口时，HTTPS的回源协议。<br>http：使用http协议回源，和HttpsUpstreamPort配合使用<br>https：使用https协议回源</p>
        # @type UpstreamScheme: String
        # @param Cls: <p>日志包是否开启。<br>0：关闭<br>1：开启</p>
        # @type Cls: Integer
        # @param Cname: <p>接入Cname，SaaS型域名使用此Cname进行接入</p>
        # @type Cname: String
        # @param DnssecCname: <p>DNSSEC CNAME 地址。客户开启 DNSSEC CNAME 校验后，将业务域名 CNAME 到该地址即可接入。开关关闭、非 SaaS CNAME 接入或无法映射时为空字符串。<br>默认值：&quot;&quot;</p>
        # @type DnssecCname: String
        # @param IsKeepAlive: <p>是否开启长连接。<br>0： 短连接<br>1： 长连接</p>
        # @type IsKeepAlive: Integer
        # @param ActiveCheck: <p>是否开启主动健康检测。<br>0：不开启<br>1：开启</p>
        # @type ActiveCheck: Integer
        # @param TLSVersion: <p>TLS版本信息</p>
        # @type TLSVersion: Integer
        # @param Ciphers: <p>自定义的加密套件列表。CipherTemplate为3时需要填此字段，表示自定义的加密套件，值通过DescribeCiphersDetail接口获取。</p>
        # @type Ciphers: Array
        # @param CipherTemplate: <p>加密套件模板。<br>0：不支持选择，使用默认模板<br>1：通用型模板<br>2：安全型模板<br>3：自定义模板</p>
        # @type CipherTemplate: Integer
        # @param ProxyConnectTimeout: <p>WAF与源站的连接超时，默认10s。</p>
        # @type ProxyConnectTimeout: Integer
        # @param ProxyReadTimeout: <p>WAF与源站的读超时时间，默认300s。</p>
        # @type ProxyReadTimeout: Integer
        # @param ProxySendTimeout: <p>WAF与源站的写超时时间，默认300s。</p>
        # @type ProxySendTimeout: Integer
        # @param SniType: <p>WAF回源时的SNI类型。<br>0：关闭SNI，不配置client_hello中的server_name<br>1：开启SNI，client_hello中的server_name为防护域名<br>2：开启SNI，SNI为域名回源时的源站域名<br>3：开启SNI，SNI为自定义域名</p>
        # @type SniType: Integer
        # @param SniHost: <p>SniType为3时，需要填此参数，表示自定义的SNI；</p>
        # @type SniHost: String
        # @param Weights: <p>回源IP权重</p>
        # @type Weights: Array
        # @param IpHeaders: <p>IsCdn=3时，表示自定义header</p>
        # @type IpHeaders: Array
        # @param XFFReset: <p>是否开启XFF重置。<br>0：关闭<br>1：开启</p>
        # @type XFFReset: Integer
        # @param Note: <p>域名备注信息</p>
        # @type Note: String
        # @param UpstreamHost: <p>自定义回源Host。默认为空字符串，表示使用防护域名作为回源Host。</p>
        # @type UpstreamHost: String
        # @param Level: <p>防护规则</p>
        # @type Level: String
        # @param ProxyBuffer: <p>是否开启缓存 0-关闭 1-开启</p>
        # @type ProxyBuffer: Integer
        # @param GmType: <p>国密选项。0：不开启国密 1：在原有TLS选项的基础上追加支持国密 2：开启国密并仅支持国密客户端访问</p>
        # @type GmType: Integer
        # @param GmCertType: <p>国密证书类型。0：无国密证书 1：证书来源为自有国密证书 2：证书来源为托管国密证书</p>
        # @type GmCertType: Integer
        # @param GmCert: <p>GmCertType为1时，需要填充此参数，表示自有国密证书的证书链</p>
        # @type GmCert: String
        # @param GmPrivateKey: <p>GmCertType为1时，需要填充此参数，表示自有国密证书的私钥</p>
        # @type GmPrivateKey: String
        # @param GmEncCert: <p>GmCertType为1时，需要填充此参数，表示自有国密证书的加密证书</p>
        # @type GmEncCert: String
        # @param GmEncPrivateKey: <p>GmCertType为1时，需要填充此参数，表示自有国密证书的加密证书的私钥</p>
        # @type GmEncPrivateKey: String
        # @param GmSSLId: <p>GmCertType为2时，需要填充此参数，表示腾讯云SSL平台托管的证书id</p>
        # @type GmSSLId: String
        # @param Labels: <p>域名标签</p>
        # @type Labels: Array
        # @param ProbeStatus: <p>拨测状态。 0: 禁用拨测, 1: 启用拨测</p>
        # @type ProbeStatus: Integer
        # @param UpstreamPolicy: <p>回源策略。<br>0：负载均衡回源<br>1：分流回源</p>
        # @type UpstreamPolicy: Integer
        # @param UpstreamRules: <p>分流回源策略</p>
        # @type UpstreamRules: Array
        # @param UseCase: <p>业务场景。0：默认值，表示常规业务场景 1：大模型业务场景</p>
        # @type UseCase: Integer
        # @param Gzip: <p>gzip开关。0：关闭 1：默认值，打开。</p>
        # @type Gzip: Integer
        # @param State: <p>SAAS型WAF域名状态：<br>-2：配置下发失败<br>-1：配置下发中<br>0：DNS解析中<br>1：无DNS解析记录，请接入WAF<br>10：DNS解析未知，域名启用了代理<br>11：DNS解析异常，使用A记录接入WAF IP<br>200：检测源站不可达<br>220：源站不支持长连接<br>311：证书过期<br>312：证书即将过期<br>310：证书异常<br>316：备案异常<br>5：WAF回源已变更<br>负载均衡型WAF域名LB监听器状态：<br>0：操作成功<br>4：正在绑定LB<br>6：正在解绑LB<br>7：解绑LB失败<br>8：绑定LB失败<br>10：内部错误</p>
        # @type State: Integer
        # @param PrivateVipStatus: <p>saaswaf独享ip状态，0是关闭状态，1是开启状态，2是开启中</p>
        # @type PrivateVipStatus: Integer
        # @param TagInfos: <p>标签结构体</p>
        # @type TagInfos: Array
        # @param Ipv6Status: <p>ipv6开启状态</p><p>枚举值：</p><ul><li>1： ipv6开关打开</li><li>0： ipv6开关关闭</li></ul>
        # @type Ipv6Status: Integer

        attr_accessor :Domain, :DomainId, :InstanceId, :Edition, :InstanceName, :Cert, :CreateTime, :ModifyTime, :Engine, :HttpsRewrite, :HttpsUpstreamPort, :IsCdn, :IsGray, :IsHttp2, :IsWebsocket, :LoadBalance, :Mode, :PrivateKey, :SSLId, :UpstreamDomain, :UpstreamType, :SrcList, :Ports, :CertType, :UpstreamScheme, :Cls, :Cname, :DnssecCname, :IsKeepAlive, :ActiveCheck, :TLSVersion, :Ciphers, :CipherTemplate, :ProxyConnectTimeout, :ProxyReadTimeout, :ProxySendTimeout, :SniType, :SniHost, :Weights, :IpHeaders, :XFFReset, :Note, :UpstreamHost, :Level, :ProxyBuffer, :GmType, :GmCertType, :GmCert, :GmPrivateKey, :GmEncCert, :GmEncPrivateKey, :GmSSLId, :Labels, :ProbeStatus, :UpstreamPolicy, :UpstreamRules, :UseCase, :Gzip, :State, :PrivateVipStatus, :TagInfos, :Ipv6Status
        extend Gem::Deprecate
        deprecate :IsGray, :none, 2026, 12
        deprecate :IsGray=, :none, 2026, 12

        def initialize(domain=nil, domainid=nil, instanceid=nil, edition=nil, instancename=nil, cert=nil, createtime=nil, modifytime=nil, engine=nil, httpsrewrite=nil, httpsupstreamport=nil, iscdn=nil, isgray=nil, ishttp2=nil, iswebsocket=nil, loadbalance=nil, mode=nil, privatekey=nil, sslid=nil, upstreamdomain=nil, upstreamtype=nil, srclist=nil, ports=nil, certtype=nil, upstreamscheme=nil, cls=nil, cname=nil, dnsseccname=nil, iskeepalive=nil, activecheck=nil, tlsversion=nil, ciphers=nil, ciphertemplate=nil, proxyconnecttimeout=nil, proxyreadtimeout=nil, proxysendtimeout=nil, snitype=nil, snihost=nil, weights=nil, ipheaders=nil, xffreset=nil, note=nil, upstreamhost=nil, level=nil, proxybuffer=nil, gmtype=nil, gmcerttype=nil, gmcert=nil, gmprivatekey=nil, gmenccert=nil, gmencprivatekey=nil, gmsslid=nil, labels=nil, probestatus=nil, upstreampolicy=nil, upstreamrules=nil, usecase=nil, gzip=nil, state=nil, privatevipstatus=nil, taginfos=nil, ipv6status=nil)
          @Domain = domain
          @DomainId = domainid
          @InstanceId = instanceid
          @Edition = edition
          @InstanceName = instancename
          @Cert = cert
          @CreateTime = createtime
          @ModifyTime = modifytime
          @Engine = engine
          @HttpsRewrite = httpsrewrite
          @HttpsUpstreamPort = httpsupstreamport
          @IsCdn = iscdn
          @IsGray = isgray
          @IsHttp2 = ishttp2
          @IsWebsocket = iswebsocket
          @LoadBalance = loadbalance
          @Mode = mode
          @PrivateKey = privatekey
          @SSLId = sslid
          @UpstreamDomain = upstreamdomain
          @UpstreamType = upstreamtype
          @SrcList = srclist
          @Ports = ports
          @CertType = certtype
          @UpstreamScheme = upstreamscheme
          @Cls = cls
          @Cname = cname
          @DnssecCname = dnsseccname
          @IsKeepAlive = iskeepalive
          @ActiveCheck = activecheck
          @TLSVersion = tlsversion
          @Ciphers = ciphers
          @CipherTemplate = ciphertemplate
          @ProxyConnectTimeout = proxyconnecttimeout
          @ProxyReadTimeout = proxyreadtimeout
          @ProxySendTimeout = proxysendtimeout
          @SniType = snitype
          @SniHost = snihost
          @Weights = weights
          @IpHeaders = ipheaders
          @XFFReset = xffreset
          @Note = note
          @UpstreamHost = upstreamhost
          @Level = level
          @ProxyBuffer = proxybuffer
          @GmType = gmtype
          @GmCertType = gmcerttype
          @GmCert = gmcert
          @GmPrivateKey = gmprivatekey
          @GmEncCert = gmenccert
          @GmEncPrivateKey = gmencprivatekey
          @GmSSLId = gmsslid
          @Labels = labels
          @ProbeStatus = probestatus
          @UpstreamPolicy = upstreampolicy
          @UpstreamRules = upstreamrules
          @UseCase = usecase
          @Gzip = gzip
          @State = state
          @PrivateVipStatus = privatevipstatus
          @TagInfos = taginfos
          @Ipv6Status = ipv6status
        end

        def deserialize(params)
          @Domain = params['Domain']
          @DomainId = params['DomainId']
          @InstanceId = params['InstanceId']
          @Edition = params['Edition']
          @InstanceName = params['InstanceName']
          @Cert = params['Cert']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @Engine = params['Engine']
          @HttpsRewrite = params['HttpsRewrite']
          @HttpsUpstreamPort = params['HttpsUpstreamPort']
          @IsCdn = params['IsCdn']
          @IsGray = params['IsGray']
          @IsHttp2 = params['IsHttp2']
          @IsWebsocket = params['IsWebsocket']
          @LoadBalance = params['LoadBalance']
          @Mode = params['Mode']
          @PrivateKey = params['PrivateKey']
          @SSLId = params['SSLId']
          @UpstreamDomain = params['UpstreamDomain']
          @UpstreamType = params['UpstreamType']
          @SrcList = params['SrcList']
          unless params['Ports'].nil?
            @Ports = []
            params['Ports'].each do |i|
              portinfo_tmp = PortInfo.new
              portinfo_tmp.deserialize(i)
              @Ports << portinfo_tmp
            end
          end
          @CertType = params['CertType']
          @UpstreamScheme = params['UpstreamScheme']
          @Cls = params['Cls']
          @Cname = params['Cname']
          @DnssecCname = params['DnssecCname']
          @IsKeepAlive = params['IsKeepAlive']
          @ActiveCheck = params['ActiveCheck']
          @TLSVersion = params['TLSVersion']
          @Ciphers = params['Ciphers']
          @CipherTemplate = params['CipherTemplate']
          @ProxyConnectTimeout = params['ProxyConnectTimeout']
          @ProxyReadTimeout = params['ProxyReadTimeout']
          @ProxySendTimeout = params['ProxySendTimeout']
          @SniType = params['SniType']
          @SniHost = params['SniHost']
          @Weights = params['Weights']
          @IpHeaders = params['IpHeaders']
          @XFFReset = params['XFFReset']
          @Note = params['Note']
          @UpstreamHost = params['UpstreamHost']
          @Level = params['Level']
          @ProxyBuffer = params['ProxyBuffer']
          @GmType = params['GmType']
          @GmCertType = params['GmCertType']
          @GmCert = params['GmCert']
          @GmPrivateKey = params['GmPrivateKey']
          @GmEncCert = params['GmEncCert']
          @GmEncPrivateKey = params['GmEncPrivateKey']
          @GmSSLId = params['GmSSLId']
          @Labels = params['Labels']
          @ProbeStatus = params['ProbeStatus']
          @UpstreamPolicy = params['UpstreamPolicy']
          unless params['UpstreamRules'].nil?
            @UpstreamRules = []
            params['UpstreamRules'].each do |i|
              upstreamrule_tmp = UpstreamRule.new
              upstreamrule_tmp.deserialize(i)
              @UpstreamRules << upstreamrule_tmp
            end
          end
          @UseCase = params['UseCase']
          @Gzip = params['Gzip']
          @State = params['State']
          @PrivateVipStatus = params['PrivateVipStatus']
          unless params['TagInfos'].nil?
            @TagInfos = []
            params['TagInfos'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagInfos << taginfo_tmp
            end
          end
          @Ipv6Status = params['Ipv6Status']
        end
      end

      # 下载攻击日志记录数据项
      class DownloadAttackRecordInfo < TencentCloud::Common::AbstractModel
        # @param Id: 记录ID
        # @type Id: Integer
        # @param TaskName: 下载任务名
        # @type TaskName: String
        # @param TaskId: 任务ID
        # @type TaskId: String
        # @param Host: 域名
        # @type Host: String
        # @param Count: 当前下载任务的日志条数
        # @type Count: Integer
        # @param Status: 下载任务运行状态：-1-下载超时，0-下载等待，1-下载完成，2-下载失败，4-正在下载
        # @type Status: Integer
        # @param Url: 下载文件URL
        # @type Url: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param ModifyTime: 最后更新修改时间
        # @type ModifyTime: String
        # @param ExpireTime: 过期时间
        # @type ExpireTime: String
        # @param TotalCount: 下载任务需下载的日志总条数
        # @type TotalCount: Integer

        attr_accessor :Id, :TaskName, :TaskId, :Host, :Count, :Status, :Url, :CreateTime, :ModifyTime, :ExpireTime, :TotalCount

        def initialize(id=nil, taskname=nil, taskid=nil, host=nil, count=nil, status=nil, url=nil, createtime=nil, modifytime=nil, expiretime=nil, totalcount=nil)
          @Id = id
          @TaskName = taskname
          @TaskId = taskid
          @Host = host
          @Count = count
          @Status = status
          @Url = url
          @CreateTime = createtime
          @ModifyTime = modifytime
          @ExpireTime = expiretime
          @TotalCount = totalcount
        end

        def deserialize(params)
          @Id = params['Id']
          @TaskName = params['TaskName']
          @TaskId = params['TaskId']
          @Host = params['Host']
          @Count = params['Count']
          @Status = params['Status']
          @Url = params['Url']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @ExpireTime = params['ExpireTime']
          @TotalCount = params['TotalCount']
        end
      end

      # EnableClientMsg请求参数结构体
      class EnableClientMsgRequest < TencentCloud::Common::AbstractModel
        # @param Status: 0表示关闭1表示开启
        # @type Status: Integer
        # @param Domain: 域名
        # @type Domain: String

        attr_accessor :Status, :Domain

        def initialize(status=nil, domain=nil)
          @Status = status
          @Domain = domain
        end

        def deserialize(params)
          @Status = params['Status']
          @Domain = params['Domain']
        end
      end

      # EnableClientMsg返回参数结构体
      class EnableClientMsgResponse < TencentCloud::Common::AbstractModel
        # @param RetCode: 0：成功，1：失败
        # @type RetCode: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RetCode, :RequestId

        def initialize(retcode=nil, requestid=nil)
          @RetCode = retcode
          @RequestId = requestid
        end

        def deserialize(params)
          @RetCode = params['RetCode']
          @RequestId = params['RequestId']
        end
      end

      # EnableLimitRuleItem
      class EnableLimitRuleItem < TencentCloud::Common::AbstractModel
        # @param LimitRuleId: 规则ID
        # @type LimitRuleId: Integer
        # @param Status: 规则开关，0开启，1关闭
        # @type Status: Integer

        attr_accessor :LimitRuleId, :Status

        def initialize(limitruleid=nil, status=nil)
          @LimitRuleId = limitruleid
          @Status = status
        end

        def deserialize(params)
          @LimitRuleId = params['LimitRuleId']
          @Status = params['Status']
        end
      end

      # EnableRateLimitsV2请求参数结构体
      class EnableRateLimitsV2Request < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param EnableItems: 具体规则列表
        # @type EnableItems: Array

        attr_accessor :Domain, :EnableItems

        def initialize(domain=nil, enableitems=nil)
          @Domain = domain
          @EnableItems = enableitems
        end

        def deserialize(params)
          @Domain = params['Domain']
          unless params['EnableItems'].nil?
            @EnableItems = []
            params['EnableItems'].each do |i|
              enablelimitruleitem_tmp = EnableLimitRuleItem.new
              enablelimitruleitem_tmp.deserialize(i)
              @EnableItems << enablelimitruleitem_tmp
            end
          end
        end
      end

      # EnableRateLimitsV2返回参数结构体
      class EnableRateLimitsV2Response < TencentCloud::Common::AbstractModel
        # @param BaseInfo: 操作结果
        # @type BaseInfo: :class:`Tencentcloud::Waf.v20180125.models.RateLimitCommonRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BaseInfo, :RequestId

        def initialize(baseinfo=nil, requestid=nil)
          @BaseInfo = baseinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['BaseInfo'].nil?
            @BaseInfo = RateLimitCommonRsp.new
            @BaseInfo.deserialize(params['BaseInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAccessExports接口
      class ExportAccessInfo < TencentCloud::Common::AbstractModel
        # @param ExportId: 日志导出任务ID
        # @type ExportId: String
        # @param Query: 日志导出查询语句
        # @type Query: String
        # @param FileName: 日志导出文件名
        # @type FileName: String
        # @param FileSize: 日志文件大小
        # @type FileSize: Integer
        # @param Order: 日志导出时间排序
        # @type Order: String
        # @param Format: 日志导出格式
        # @type Format: String
        # @param Count: 日志导出数量
        # @type Count: Integer
        # @param Status: 日志下载状态。Processing:导出正在进行中，Complete:导出完成，Failed:导出失败，Expired:日志导出已过期（三天有效期）
        # @type Status: String
        # @param From: 日志导出起始时间
        # @type From: Integer
        # @param To: 日志导出结束时间
        # @type To: Integer
        # @param CosPath: 日志导出路径
        # @type CosPath: String
        # @param CreateTime: 日志导出创建时间
        # @type CreateTime: String

        attr_accessor :ExportId, :Query, :FileName, :FileSize, :Order, :Format, :Count, :Status, :From, :To, :CosPath, :CreateTime

        def initialize(exportid=nil, query=nil, filename=nil, filesize=nil, order=nil, format=nil, count=nil, status=nil, from=nil, to=nil, cospath=nil, createtime=nil)
          @ExportId = exportid
          @Query = query
          @FileName = filename
          @FileSize = filesize
          @Order = order
          @Format = format
          @Count = count
          @Status = status
          @From = from
          @To = to
          @CosPath = cospath
          @CreateTime = createtime
        end

        def deserialize(params)
          @ExportId = params['ExportId']
          @Query = params['Query']
          @FileName = params['FileName']
          @FileSize = params['FileSize']
          @Order = params['Order']
          @Format = params['Format']
          @Count = params['Count']
          @Status = params['Status']
          @From = params['From']
          @To = params['To']
          @CosPath = params['CosPath']
          @CreateTime = params['CreateTime']
        end
      end

      # 日志导出信息
      class ExportInfo < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题ID</p>
        # @type TopicId: String
        # @param ExportId: <p>日志导出任务ID</p>
        # @type ExportId: String
        # @param Query: <p>日志导出查询语句</p>
        # @type Query: String
        # @param FileName: <p>日志导出文件名</p>
        # @type FileName: String
        # @param FileSize: <p>日志文件大小</p><p>单位：字节</p>
        # @type FileSize: Integer
        # @param Order: <p>日志导出时间排序</p>
        # @type Order: String
        # @param Format: <p>日志导出格式</p>
        # @type Format: String
        # @param Count: <p>日志导出数量</p>
        # @type Count: Integer
        # @param Status: <p>日志下载状态。Processing:导出正在进行中，Completed:导出完成，Failed:导出失败，Expired:日志导出已过期(三天有效期), Queuing 排队中</p>
        # @type Status: String
        # @param From: <p>日志导出起始时间</p>
        # @type From: Integer
        # @param To: <p>日志导出结束时间</p>
        # @type To: Integer
        # @param CosPath: <p>日志导出路径,有效期一个小时，请尽快使用该路径下载。</p>
        # @type CosPath: String
        # @param CreateTime: <p>日志导出创建时间</p>
        # @type CreateTime: String
        # @param SyntaxRule: <p>语法规则。 默认值为0。<br>0：Lucene语法，1：CQL语法。</p>
        # @type SyntaxRule: Integer
        # @param DerivedFields: <p>导出字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DerivedFields: Array

        attr_accessor :TopicId, :ExportId, :Query, :FileName, :FileSize, :Order, :Format, :Count, :Status, :From, :To, :CosPath, :CreateTime, :SyntaxRule, :DerivedFields

        def initialize(topicid=nil, exportid=nil, query=nil, filename=nil, filesize=nil, order=nil, format=nil, count=nil, status=nil, from=nil, to=nil, cospath=nil, createtime=nil, syntaxrule=nil, derivedfields=nil)
          @TopicId = topicid
          @ExportId = exportid
          @Query = query
          @FileName = filename
          @FileSize = filesize
          @Order = order
          @Format = format
          @Count = count
          @Status = status
          @From = from
          @To = to
          @CosPath = cospath
          @CreateTime = createtime
          @SyntaxRule = syntaxrule
          @DerivedFields = derivedfields
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @ExportId = params['ExportId']
          @Query = params['Query']
          @FileName = params['FileName']
          @FileSize = params['FileSize']
          @Order = params['Order']
          @Format = params['Format']
          @Count = params['Count']
          @Status = params['Status']
          @From = params['From']
          @To = params['To']
          @CosPath = params['CosPath']
          @CreateTime = params['CreateTime']
          @SyntaxRule = params['SyntaxRule']
          @DerivedFields = params['DerivedFields']
        end
      end

      # ExportLLMKeywordLib请求参数结构体
      class ExportLLMKeywordLibRequest < TencentCloud::Common::AbstractModel
        # @param RuleIds: 要导出的词库id列表
        # @type RuleIds: Array

        attr_accessor :RuleIds

        def initialize(ruleids=nil)
          @RuleIds = ruleids
        end

        def deserialize(params)
          @RuleIds = params['RuleIds']
        end
      end

      # ExportLLMKeywordLib返回参数结构体
      class ExportLLMKeywordLibResponse < TencentCloud::Common::AbstractModel
        # @param Url: 导出的文件url
        # @type Url: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Url, :RequestId

        def initialize(url=nil, requestid=nil)
          @Url = url
          @RequestId = requestid
        end

        def deserialize(params)
          @Url = params['Url']
          @RequestId = params['RequestId']
        end
      end

      # 设置哪些字段是否存储或转发
      class FieldWriteConfig < TencentCloud::Common::AbstractModel
        # @param EnableHeaders: <p>1:开启 0:不开启</p>
        # @type EnableHeaders: Integer
        # @param EnableBody: <p>1:开启 0:不开启</p>
        # @type EnableBody: Integer
        # @param EnableAttackBody: <p>仅当该条访问日志命中攻击规则时，是否额外存储 attack_body 字段（取值与 body 字段相同）。1:开启 0/不填:不开启。与 EnableBody 完全独立，互不影响。仅在存储查询链路（DescribeAccessMeta/ModifyAccessPeriod）中生效，不影响 CLS/CKafka 自定义投递（CreatePostCLSFlow/CreatePostCKafkaFlow）配置。</p>
        # @type EnableAttackBody: Integer
        # @param EnableBot: <p>1:开启 0:不开启</p>
        # @type EnableBot: Integer
        # @param EnableResponse: <p>响应方向body<br>1:开启 0:不开启</p>
        # @type EnableResponse: Integer
        # @param EnableResponseHeaders: <p>是否投递 response_headers（响应头，完整键值对，原样投递不做过滤/脱敏，超过2KB截断）。1:开启 0/不填:不开启。与 EnableResponse（响应体）完全独立，互不影响。</p>
        # @type EnableResponseHeaders: Integer
        # @param EnableResponseLength: <p>是否投递 response_length（响应包长度，单位字节）。1:开启 0/不填:不开启。与 EnableResponse 完全独立，互不影响。</p>
        # @type EnableResponseLength: Integer
        # @param EnableResponseStatusLine: <p>是否投递 response_status_line（客户端可见 HTTP 状态行，如 HTTP/1.1 200 OK，超过1KB截断）。1:开启 0/不填:不开启。与 EnableResponse 完全独立，互不影响。拦截/未回源时也会有值，记录的是 WAF 返回给客户端的状态行。</p>
        # @type EnableResponseStatusLine: Integer
        # @param LlmItem: <p>大模型安全防护详情字段，用;分割，仅对 SDK 访问日志生效。不传表示全部写入；传空字符串表示只写必填字段（uuid、appid、instance、timestamp、llm_service_id）。</p>
        # @type LlmItem: String
        # @param FilterPlusEnableHeaderFilter: <p>headers 字段中10个通用冗余子字段（accept/accept-encoding/accept-language/connection/content-type/cookie/host/referer/x-forwarded-for/user-agent）剔除开关。1:剔除 0/不填:不剔除。仅在CLS/CKafka自定义投递（CreatePostCLSFlow/CreatePostCKafkaFlow及对应Describe接口）中生效，不影响原有存储日志配置。</p>
        # @type FilterPlusEnableHeaderFilter: Integer

        attr_accessor :EnableHeaders, :EnableBody, :EnableAttackBody, :EnableBot, :EnableResponse, :EnableResponseHeaders, :EnableResponseLength, :EnableResponseStatusLine, :LlmItem, :FilterPlusEnableHeaderFilter

        def initialize(enableheaders=nil, enablebody=nil, enableattackbody=nil, enablebot=nil, enableresponse=nil, enableresponseheaders=nil, enableresponselength=nil, enableresponsestatusline=nil, llmitem=nil, filterplusenableheaderfilter=nil)
          @EnableHeaders = enableheaders
          @EnableBody = enablebody
          @EnableAttackBody = enableattackbody
          @EnableBot = enablebot
          @EnableResponse = enableresponse
          @EnableResponseHeaders = enableresponseheaders
          @EnableResponseLength = enableresponselength
          @EnableResponseStatusLine = enableresponsestatusline
          @LlmItem = llmitem
          @FilterPlusEnableHeaderFilter = filterplusenableheaderfilter
        end

        def deserialize(params)
          @EnableHeaders = params['EnableHeaders']
          @EnableBody = params['EnableBody']
          @EnableAttackBody = params['EnableAttackBody']
          @EnableBot = params['EnableBot']
          @EnableResponse = params['EnableResponse']
          @EnableResponseHeaders = params['EnableResponseHeaders']
          @EnableResponseLength = params['EnableResponseLength']
          @EnableResponseStatusLine = params['EnableResponseStatusLine']
          @LlmItem = params['LlmItem']
          @FilterPlusEnableHeaderFilter = params['FilterPlusEnableHeaderFilter']
        end
      end

      # 过滤器
      class FilterCls < TencentCloud::Common::AbstractModel
        # @param Key: 需要过滤的字段。
        # @type Key: String
        # @param Values: 需要过滤的值。
        # @type Values: Array

        attr_accessor :Key, :Values

        def initialize(key=nil, values=nil)
          @Key = key
          @Values = values
        end

        def deserialize(params)
          @Key = params['Key']
          @Values = params['Values']
        end
      end

      # 过滤数组
      class FiltersItemNew < TencentCloud::Common::AbstractModel
        # @param Name: 字段名； 过滤
        # 子订单号过滤通过name 为：DealName； value为子订单号
        # @type Name: String
        # @param Values: 过滤值
        # @type Values: Array
        # @param ExactMatch: 是否精确查找
        # @type ExactMatch: Boolean

        attr_accessor :Name, :Values, :ExactMatch

        def initialize(name=nil, values=nil, exactmatch=nil)
          @Name = name
          @Values = values
          @ExactMatch = exactmatch
        end

        def deserialize(params)
          @Name = params['Name']
          @Values = params['Values']
          @ExactMatch = params['ExactMatch']
        end
      end

      # 域名列表
      class FindAllDomainDetail < TencentCloud::Common::AbstractModel
        # @param Appid: 用户id
        # @type Appid: Integer
        # @param Domain: 域名
        # @type Domain: String
        # @param Ips: 域名ip
        # @type Ips: Array
        # @param FindTime: 发现时间
        # @type FindTime: String
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param DomainId: 域名id
        # @type DomainId: String
        # @param Edition: waf类型
        # @type Edition: String
        # @param IsWafDomain: 是否接入waf
        # @type IsWafDomain: Integer

        attr_accessor :Appid, :Domain, :Ips, :FindTime, :InstanceId, :DomainId, :Edition, :IsWafDomain

        def initialize(appid=nil, domain=nil, ips=nil, findtime=nil, instanceid=nil, domainid=nil, edition=nil, iswafdomain=nil)
          @Appid = appid
          @Domain = domain
          @Ips = ips
          @FindTime = findtime
          @InstanceId = instanceid
          @DomainId = domainid
          @Edition = edition
          @IsWafDomain = iswafdomain
        end

        def deserialize(params)
          @Appid = params['Appid']
          @Domain = params['Domain']
          @Ips = params['Ips']
          @FindTime = params['FindTime']
          @InstanceId = params['InstanceId']
          @DomainId = params['DomainId']
          @Edition = params['Edition']
          @IsWafDomain = params['IsWafDomain']
        end
      end

      # 业务安全资源信息
      class FraudPkg < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源id
        # @type ResourceIds: String
        # @param Status: 状态，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Region: 地域
        # @type Region: Integer
        # @param BeginTime: 开始时间
        # @type BeginTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param InquireNum: 申请数量
        # @type InquireNum: Integer
        # @param UsedNum: 使用数量
        # @type UsedNum: Integer
        # @param RenewFlag: 续费标识，0表示手动续费，1表示自动续费，2表示到期不续
        # @type RenewFlag: Integer

        attr_accessor :ResourceIds, :Status, :Region, :BeginTime, :EndTime, :InquireNum, :UsedNum, :RenewFlag

        def initialize(resourceids=nil, status=nil, region=nil, begintime=nil, endtime=nil, inquirenum=nil, usednum=nil, renewflag=nil)
          @ResourceIds = resourceids
          @Status = status
          @Region = region
          @BeginTime = begintime
          @EndTime = endtime
          @InquireNum = inquirenum
          @UsedNum = usednum
          @RenewFlag = renewflag
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @Status = params['Status']
          @Region = params['Region']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @InquireNum = params['InquireNum']
          @UsedNum = params['UsedNum']
          @RenewFlag = params['RenewFlag']
        end
      end

      # FreshAntiFakeUrl请求参数结构体
      class FreshAntiFakeUrlRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Id: 防篡改配置记录 ID，可通过查询防篡改规则列表接口（DescribeAntiFakeRules）获取或在控制台查看
        # @type Id: Integer

        attr_accessor :Domain, :Id

        def initialize(domain=nil, id=nil)
          @Domain = domain
          @Id = id
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Id = params['Id']
        end
      end

      # FreshAntiFakeUrl返回参数结构体
      class FreshAntiFakeUrlResponse < TencentCloud::Common::AbstractModel
        # @param Result: 结果成功与否
        # @type Result: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # GenerateDealsAndPayNew请求参数结构体
      class GenerateDealsAndPayNewRequest < TencentCloud::Common::AbstractModel
        # @param Goods: 计费下单入参
        # @type Goods: Array

        attr_accessor :Goods

        def initialize(goods=nil)
          @Goods = goods
        end

        def deserialize(params)
          unless params['Goods'].nil?
            @Goods = []
            params['Goods'].each do |i|
              goodnews_tmp = GoodNews.new
              goodnews_tmp.deserialize(i)
              @Goods << goodnews_tmp
            end
          end
        end
      end

      # GenerateDealsAndPayNew返回参数结构体
      class GenerateDealsAndPayNewResponse < TencentCloud::Common::AbstractModel
        # @param Data: 计费下单响应结构体
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.DealData`
        # @param Status: 1:成功，0:失败
        # @type Status: Integer
        # @param ReturnMessage: 返回message
        # @type ReturnMessage: String
        # @param InstanceId: 购买的实例ID
        # @type InstanceId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Status, :ReturnMessage, :InstanceId, :RequestId

        def initialize(data=nil, status=nil, returnmessage=nil, instanceid=nil, requestid=nil)
          @Data = data
          @Status = status
          @ReturnMessage = returnmessage
          @InstanceId = instanceid
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DealData.new
            @Data.deserialize(params['Data'])
          end
          @Status = params['Status']
          @ReturnMessage = params['ReturnMessage']
          @InstanceId = params['InstanceId']
          @RequestId = params['RequestId']
        end
      end

      # GenerateLLMSecAnswer请求参数结构体
      class GenerateLLMSecAnswerRequest < TencentCloud::Common::AbstractModel
        # @param Message: <p>消息结构体内容</p>
        # @type Message: :class:`Tencentcloud::Waf.v20180125.models.SSEClientMessage`
        # @param MsgID: <p>消息id，传入 要回答的MsgID ，用于匹配自定义回答模板，最终可得到优化的代答结果</p>
        # @type MsgID: String

        attr_accessor :Message, :MsgID

        def initialize(message=nil, msgid=nil)
          @Message = message
          @MsgID = msgid
        end

        def deserialize(params)
          unless params['Message'].nil?
            @Message = SSEClientMessage.new
            @Message.deserialize(params['Message'])
          end
          @MsgID = params['MsgID']
        end
      end

      # GenerateLLMSecAnswer返回参数结构体
      class GenerateLLMSecAnswerResponse < TencentCloud::Common::AbstractModel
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

      # GetAttackDownloadRecords请求参数结构体
      class GetAttackDownloadRecordsRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # GetAttackDownloadRecords返回参数结构体
      class GetAttackDownloadRecordsResponse < TencentCloud::Common::AbstractModel
        # @param Records: 下载攻击日志记录数组
        # @type Records: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Records, :RequestId

        def initialize(records=nil, requestid=nil)
          @Records = records
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Records'].nil?
            @Records = []
            params['Records'].each do |i|
              downloadattackrecordinfo_tmp = DownloadAttackRecordInfo.new
              downloadattackrecordinfo_tmp.deserialize(i)
              @Records << downloadattackrecordinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # GetAttackHistogram请求参数结构体
      class GetAttackHistogramRequest < TencentCloud::Common::AbstractModel
        # @param Domain: <p>查询的域名，所有域名使用all</p>
        # @type Domain: String
        # @param StartTime: <p>查询起始时间</p>
        # @type StartTime: String
        # @param EndTime: <p>查询结束时间</p>
        # @type EndTime: String
        # @param QueryString: <p>Lucene语法</p>
        # @type QueryString: String

        attr_accessor :Domain, :StartTime, :EndTime, :QueryString

        def initialize(domain=nil, starttime=nil, endtime=nil, querystring=nil)
          @Domain = domain
          @StartTime = starttime
          @EndTime = endtime
          @QueryString = querystring
        end

        def deserialize(params)
          @Domain = params['Domain']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @QueryString = params['QueryString']
        end
      end

      # GetAttackHistogram返回参数结构体
      class GetAttackHistogramResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>统计详情</p>
        # @type Data: Array
        # @param Period: <p>时间段大小</p><p>单位：秒</p>
        # @type Period: Integer
        # @param TotalCount: <p>统计的条目数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Period, :TotalCount, :RequestId

        def initialize(data=nil, period=nil, totalcount=nil, requestid=nil)
          @Data = data
          @Period = period
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              loghistograminfo_tmp = LogHistogramInfo.new
              loghistograminfo_tmp.deserialize(i)
              @Data << loghistograminfo_tmp
            end
          end
          @Period = params['Period']
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # GetAttackTotalCount请求参数结构体
      class GetAttackTotalCountRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间
        # @type StartTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param Domain: 查询的域名，全部域名填all
        # @type Domain: String
        # @param QueryString: 查询条件，默认为""
        # @type QueryString: String

        attr_accessor :StartTime, :EndTime, :Domain, :QueryString

        def initialize(starttime=nil, endtime=nil, domain=nil, querystring=nil)
          @StartTime = starttime
          @EndTime = endtime
          @Domain = domain
          @QueryString = querystring
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Domain = params['Domain']
          @QueryString = params['QueryString']
        end
      end

      # GetAttackTotalCount返回参数结构体
      class GetAttackTotalCountResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 攻击总次数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :RequestId

        def initialize(totalcount=nil, requestid=nil)
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # GetInstanceQpsLimit请求参数结构体
      class GetInstanceQpsLimitRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 套餐实例id
        # @type InstanceId: String
        # @param Type: 套餐类型
        # @type Type: String

        attr_accessor :InstanceId, :Type

        def initialize(instanceid=nil, type=nil)
          @InstanceId = instanceid
          @Type = type
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Type = params['Type']
        end
      end

      # GetInstanceQpsLimit返回参数结构体
      class GetInstanceQpsLimitResponse < TencentCloud::Common::AbstractModel
        # @param QpsData: 弹性qps相关值集合
        # @type QpsData: :class:`Tencentcloud::Waf.v20180125.models.QpsData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :QpsData, :RequestId

        def initialize(qpsdata=nil, requestid=nil)
          @QpsData = qpsdata
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['QpsData'].nil?
            @QpsData = QpsData.new
            @QpsData.deserialize(params['QpsData'])
          end
          @RequestId = params['RequestId']
        end
      end

      # GetOrganizationRole请求参数结构体
      class GetOrganizationRoleRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # GetOrganizationRole返回参数结构体
      class GetOrganizationRoleResponse < TencentCloud::Common::AbstractModel
        # @param Role: <p>Admin:集团账号创建，DelegatedAdmin:委派管理员，Member：成员，NoMember：非集团账号成员</p>
        # @type Role: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Role, :RequestId

        def initialize(role=nil, requestid=nil)
          @Role = role
          @RequestId = requestid
        end

        def deserialize(params)
          @Role = params['Role']
          @RequestId = params['RequestId']
        end
      end

      # 当前开启的、匹配范围为全局、优先级最高的场景信息
      class GlobalSceneInfo < TencentCloud::Common::AbstractModel
        # @param SceneId: 场景ID
        # @type SceneId: String
        # @param SceneName: 场景名称
        # @type SceneName: String
        # @param Priority: 场景优先级
        # @type Priority: Integer
        # @param UpdateTime: 场景更新时间
        # @type UpdateTime: Integer

        attr_accessor :SceneId, :SceneName, :Priority, :UpdateTime

        def initialize(sceneid=nil, scenename=nil, priority=nil, updatetime=nil)
          @SceneId = sceneid
          @SceneName = scenename
          @Priority = priority
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @SceneId = params['SceneId']
          @SceneName = params['SceneName']
          @Priority = params['Priority']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 计费下单接口出入参Goods
      class GoodNews < TencentCloud::Common::AbstractModel
        # @param GoodsNum: 商品数量
        # @type GoodsNum: Integer
        # @param GoodsDetail: 商品明细
        # @type GoodsDetail: :class:`Tencentcloud::Waf.v20180125.models.GoodsDetailNew`
        # @param GoodsCategoryId: 订单类型ID，用来唯一标识一个业务的一种场景（总共三种场景：新购、配置变更、续费）
        # 高级版: 102375(新购),102376(续费),102377(变配)
        # 企业版 : 102378(新购),102379(续费),102380(变配)
        # 旗舰版 : 102369(新购),102370(续费),102371(变配)
        # 域名包 : 102372(新购),102373(续费),102374(变配)
        # 业务扩展包 : 101040(新购),101041(续费),101042(变配)

        # 高级版-CLB: 新购 101198  续费 101199 变配 101200
        # 企业版-CLB 101204(新购),101205(续费),101206(变配)
        # 旗舰版-CLB : 101201(新购),101202(续费),101203(变配)
        # 域名包-CLB: 101207(新购),101208(续费),101209(变配)
        # 业务扩展包-CLB: 101210(新购),101211(续费),101212(变配)
        # @type GoodsCategoryId: Integer
        # @param RegionId: 购买waf实例区域ID
        # 1 表示购买大陆资源;
        # 9表示购买非中国大陆资源
        # @type RegionId: Integer

        attr_accessor :GoodsNum, :GoodsDetail, :GoodsCategoryId, :RegionId

        def initialize(goodsnum=nil, goodsdetail=nil, goodscategoryid=nil, regionid=nil)
          @GoodsNum = goodsnum
          @GoodsDetail = goodsdetail
          @GoodsCategoryId = goodscategoryid
          @RegionId = regionid
        end

        def deserialize(params)
          @GoodsNum = params['GoodsNum']
          unless params['GoodsDetail'].nil?
            @GoodsDetail = GoodsDetailNew.new
            @GoodsDetail.deserialize(params['GoodsDetail'])
          end
          @GoodsCategoryId = params['GoodsCategoryId']
          @RegionId = params['RegionId']
        end
      end

      # 计费下单接口出入参Goods
      class Goods < TencentCloud::Common::AbstractModel
        # @param PayMode: 付费类型，1:预付费，0:后付费
        # @type PayMode: Integer
        # @param GoodsNum: 商品数量
        # @type GoodsNum: Integer
        # @param GoodsDetail: 商品明细
        # @type GoodsDetail: :class:`Tencentcloud::Waf.v20180125.models.GoodsDetail`
        # @param ProjectId: 默认为0
        # @type ProjectId: Integer
        # @param GoodsCategoryId: 计费类目ID，对应cid
        # @type GoodsCategoryId: Integer
        # @param Platform: 平台类型，默认1
        # @type Platform: Integer
        # @param RegionId: 购买waf实例区域ID
        # @type RegionId: Integer

        attr_accessor :PayMode, :GoodsNum, :GoodsDetail, :ProjectId, :GoodsCategoryId, :Platform, :RegionId

        def initialize(paymode=nil, goodsnum=nil, goodsdetail=nil, projectid=nil, goodscategoryid=nil, platform=nil, regionid=nil)
          @PayMode = paymode
          @GoodsNum = goodsnum
          @GoodsDetail = goodsdetail
          @ProjectId = projectid
          @GoodsCategoryId = goodscategoryid
          @Platform = platform
          @RegionId = regionid
        end

        def deserialize(params)
          @PayMode = params['PayMode']
          @GoodsNum = params['GoodsNum']
          unless params['GoodsDetail'].nil?
            @GoodsDetail = GoodsDetail.new
            @GoodsDetail.deserialize(params['GoodsDetail'])
          end
          @ProjectId = params['ProjectId']
          @GoodsCategoryId = params['GoodsCategoryId']
          @Platform = params['Platform']
          @RegionId = params['RegionId']
        end
      end

      # 产品明细
      class GoodsDetail < TencentCloud::Common::AbstractModel
        # @param TimeSpan: 时间间隔
        # @type TimeSpan: Integer
        # @param TimeUnit: 单位，支持m、y、d
        # @type TimeUnit: String
        # @param ProductCode: 产品码
        # @type ProductCode: String
        # @param SubProductCode: 二级产品码
        # @type SubProductCode: String
        # @param Pid: 计费策略id
        # @type Pid: Integer
        # @param ProductInfo: waf产品码
        # @type ProductInfo: Array
        # @param InstanceName: waf实例名
        # @type InstanceName: String
        # @param ElasticQps: QPS数量
        # @type ElasticQps: Integer
        # @param FlexBill: 弹性账单
        # @type FlexBill: Integer
        # @param AutoRenewFlag: 1:自动续费，0:不自动续费
        # @type AutoRenewFlag: Integer
        # @param RealRegion: waf购买的实际地域信息
        # @type RealRegion: Integer
        # @param Type: Waf实例对应的二级产品码
        # @type Type: String
        # @param LabelTypes: 计费细项标签数组
        # @type LabelTypes: Array
        # @param LabelCounts: 计费细项标签数量，一般和SvLabelType一一对应
        # @type LabelCounts: Array
        # @param CurDeadline: 变配使用，实例到期时间
        # @type CurDeadline: String
        # @param InstanceId: 对存在的实例购买bot 或api 安全
        # @type InstanceId: String

        attr_accessor :TimeSpan, :TimeUnit, :ProductCode, :SubProductCode, :Pid, :ProductInfo, :InstanceName, :ElasticQps, :FlexBill, :AutoRenewFlag, :RealRegion, :Type, :LabelTypes, :LabelCounts, :CurDeadline, :InstanceId

        def initialize(timespan=nil, timeunit=nil, productcode=nil, subproductcode=nil, pid=nil, productinfo=nil, instancename=nil, elasticqps=nil, flexbill=nil, autorenewflag=nil, realregion=nil, type=nil, labeltypes=nil, labelcounts=nil, curdeadline=nil, instanceid=nil)
          @TimeSpan = timespan
          @TimeUnit = timeunit
          @ProductCode = productcode
          @SubProductCode = subproductcode
          @Pid = pid
          @ProductInfo = productinfo
          @InstanceName = instancename
          @ElasticQps = elasticqps
          @FlexBill = flexbill
          @AutoRenewFlag = autorenewflag
          @RealRegion = realregion
          @Type = type
          @LabelTypes = labeltypes
          @LabelCounts = labelcounts
          @CurDeadline = curdeadline
          @InstanceId = instanceid
        end

        def deserialize(params)
          @TimeSpan = params['TimeSpan']
          @TimeUnit = params['TimeUnit']
          @ProductCode = params['ProductCode']
          @SubProductCode = params['SubProductCode']
          @Pid = params['Pid']
          unless params['ProductInfo'].nil?
            @ProductInfo = []
            params['ProductInfo'].each do |i|
              productinfo_tmp = ProductInfo.new
              productinfo_tmp.deserialize(i)
              @ProductInfo << productinfo_tmp
            end
          end
          @InstanceName = params['InstanceName']
          @ElasticQps = params['ElasticQps']
          @FlexBill = params['FlexBill']
          @AutoRenewFlag = params['AutoRenewFlag']
          @RealRegion = params['RealRegion']
          @Type = params['Type']
          @LabelTypes = params['LabelTypes']
          @LabelCounts = params['LabelCounts']
          @CurDeadline = params['CurDeadline']
          @InstanceId = params['InstanceId']
        end
      end

      # 产品明细
      class GoodsDetailNew < TencentCloud::Common::AbstractModel
        # @param TimeSpan: 时间间隔
        # @type TimeSpan: Integer
        # @param TimeUnit: 单位，支持购买d、m、y 即（日、月、年）
        # @type TimeUnit: String
        # @param SubProductCode: 子产品标签,。新购，续费必传，变配时放在oldConfig newConfig里面

        # Saas 高级版 ：sp_wsm_waf_premium
        # Saas企业版 ：sp_wsm_waf_enterprise
        # Saas旗舰版 ：sp_wsm_waf_ultimate
        # Saas 业务扩展包：sp_wsm_waf_qpsep
        # Saas 域名扩展包：sp_wsm_waf_domain

        # 高级版-CLB:sp_wsm_waf_premium_clb
        # 企业版-CLB : sp_wsm_waf_enterprise_clb
        # 旗舰版-CLB:sp_wsm_waf_ultimate_clb
        #  业务扩展包-CLB：sp_wsm_waf_qpsep_clb
        # 域名扩展包-CLB：sp_wsm_waf_domain_clb
        # @type SubProductCode: String
        # @param Pid: 业务产品申请的pid（对应一个定价公式），通过pid计费查询到定价模型
        # 高级版 ：1000827
        # 企业版 ：1000830
        # 旗舰版 ：1000832
        # 域名包 : 1000834
        # 业务扩展包 : 1000481
        # 高级版-CLB:1001150
        # 企业版-CLB : 1001152
        # 旗舰版-CLB:1001154
        # 域名包-CLB: 1001156
        # 业务扩展包-CLB : 1001160
        # @type Pid: Integer
        # @param InstanceName: waf实例名
        # @type InstanceName: String
        # @param AutoRenewFlag: 1:自动续费，0:不自动续费
        # @type AutoRenewFlag: Integer
        # @param RealRegion: waf购买的实际地域信息
        # @type RealRegion: Integer
        # @param LabelTypes: 计费细项标签数组
        # Saas 高级版  sv_wsm_waf_package_premium
        # Saas 企业版  sv_wsm_waf_package_enterprise
        # Saas 旗舰版  sv_wsm_waf_package_ultimate
        # Saas 非中国大陆高级版  sv_wsm_waf_package_premium_intl
        # Saas 非中国大陆企业版   sv_wsm_waf_package_enterprise_intl
        # Saas 非中国大陆旗舰版  sv_wsm_waf_package_ultimate _intl
        # Saas 业务扩展包  sv_wsm_waf_qps_ep
        # Saas 域名扩展包  sv_wsm_waf_domain

        # 高级版CLB   sv_wsm_waf_package_premium_clb
        # 企业版CLB  sv_wsm_waf_package_enterprise_clb
        # 旗舰版CLB   sv_wsm_waf_package_ultimate_clb
        # 非中国大陆高级版 CLB sv_wsm_waf_package_premium_clb_intl
        # 非中国大陆企业版CLB   sv_wsm_waf_package_premium_clb_intl
        # 非中国大陆旗舰版CLB  sv_wsm_waf_package_ultimate_clb _intl
        # 业务扩展包CLB sv_wsm_waf_qps_ep_clb
        # 域名扩展包CLB  sv_wsm_waf_domain_clb
        # @type LabelTypes: Array
        # @param LabelCounts: 计费细项标签数量，一般和SvLabelType一一对应
        # @type LabelCounts: Array
        # @param CurDeadline: 变配使用，实例到期时间
        # @type CurDeadline: String
        # @param InstanceId: 对存在的实例购买bot 或api 安全
        # @type InstanceId: String
        # @param ResourceId: 资源id
        # @type ResourceId: String
        # @param MicroVersion: 模式clb-waf或者saas-waf
        # @type MicroVersion: String

        attr_accessor :TimeSpan, :TimeUnit, :SubProductCode, :Pid, :InstanceName, :AutoRenewFlag, :RealRegion, :LabelTypes, :LabelCounts, :CurDeadline, :InstanceId, :ResourceId, :MicroVersion

        def initialize(timespan=nil, timeunit=nil, subproductcode=nil, pid=nil, instancename=nil, autorenewflag=nil, realregion=nil, labeltypes=nil, labelcounts=nil, curdeadline=nil, instanceid=nil, resourceid=nil, microversion=nil)
          @TimeSpan = timespan
          @TimeUnit = timeunit
          @SubProductCode = subproductcode
          @Pid = pid
          @InstanceName = instancename
          @AutoRenewFlag = autorenewflag
          @RealRegion = realregion
          @LabelTypes = labeltypes
          @LabelCounts = labelcounts
          @CurDeadline = curdeadline
          @InstanceId = instanceid
          @ResourceId = resourceid
          @MicroVersion = microversion
        end

        def deserialize(params)
          @TimeSpan = params['TimeSpan']
          @TimeUnit = params['TimeUnit']
          @SubProductCode = params['SubProductCode']
          @Pid = params['Pid']
          @InstanceName = params['InstanceName']
          @AutoRenewFlag = params['AutoRenewFlag']
          @RealRegion = params['RealRegion']
          @LabelTypes = params['LabelTypes']
          @LabelCounts = params['LabelCounts']
          @CurDeadline = params['CurDeadline']
          @InstanceId = params['InstanceId']
          @ResourceId = params['ResourceId']
          @MicroVersion = params['MicroVersion']
        end
      end

      # 直方图详细信息
      class HistogramInfo < TencentCloud::Common::AbstractModel
        # @param Count: 统计周期内的日志条数
        # @type Count: Integer
        # @param BTime: 按 period 取整后的 unix timestamp： 单位毫秒
        # @type BTime: Integer

        attr_accessor :Count, :BTime

        def initialize(count=nil, btime=nil)
          @Count = count
          @BTime = btime
        end

        def deserialize(params)
          @Count = params['Count']
          @BTime = params['BTime']
        end
      end

      # CLB-WAF删除域名参数
      class HostDel < TencentCloud::Common::AbstractModel
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param DomainId: <p>域名ID，使用DescribeDomains接口可以查询获取</p>
        # @type DomainId: String
        # @param InstanceID: <p>实例类型</p>
        # @type InstanceID: String

        attr_accessor :Domain, :DomainId, :InstanceID

        def initialize(domain=nil, domainid=nil, instanceid=nil)
          @Domain = domain
          @DomainId = domainid
          @InstanceID = instanceid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @DomainId = params['DomainId']
          @InstanceID = params['InstanceID']
        end
      end

      # 负载均衡型WAF域名信息
      class HostRecord < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param DomainId: 域名唯一ID
        # @type DomainId: String
        # @param MainDomain: 主域名，入参时为空
        # @type MainDomain: String
        # @param Mode: 规则引擎防护模式。
        # 0：观察模式
        # 1：拦截模式
        # @type Mode: Integer
        # @param Status: waf和负载均衡器的绑定关系。
        # 0：未绑定
        # 1：已绑定
        # @type Status: Integer
        # @param State: clbwaf域名监听器状态。
        # 0：操作成功
        # 4：正在绑定LB
        # 6：正在解绑LB
        # 7：解绑LB失败
        # 8：绑定LB失败
        # 10：内部错误
        # @type State: Integer
        # @param Engine: 规则引擎和AI引擎防护模式联合状态。
        # 1:初始状态,规则引擎拦截&&AI引擎未操作开关状态
        # 10：规则引擎观察&&AI引擎关闭模式
        # 11：规则引擎观察&&AI引擎观察模式
        # 12：规则引擎观察&&AI引擎拦截模式
        # 20：规则引擎拦截&&AI引擎关闭模式
        # 21：规则引擎拦截&&AI引擎观察模式
        # 22：规则引擎拦截&&AI引擎拦截模式
        # @type Engine: Integer
        # @param IsCdn: waf前是否部署有七层代理服务。 0：没有部署代理服务 1：有部署代理服务，waf将使用XFF获取客户端IP 2：有部署代理服务，waf将使用remote_addr获取客户端IP 3：有部署代理服务，waf将使用ip_headers中的自定义header获取客户端IP
        # @type IsCdn: Integer
        # @param LoadBalancerSet: 绑定的负载均衡器信息列表
        # @type LoadBalancerSet: Array
        # @param Region: 域名绑定的LB的地域，以逗号分割多个地域
        # 与 ApRegion 表达同一含义、格式不同。本字段为地域缩写，多个地域以英文逗号拼接；入参与 ApRegion 同时传入时以 ApRegion 为准
        # @type Region: String
        # @param Edition: 域名所属实例类型。负载均衡型WAF为"clb-waf"
        # @type Edition: String
        # @param FlowMode: 负载均衡型WAF域名的流量模式。
        # 1：清洗模式
        # 0：镜像模式
        # @type FlowMode: Integer
        # @param ClsStatus: 是否开启访问日志。
        # 1：开启
        # 0：关闭
        # @type ClsStatus: Integer
        # @param ApRegion: 域名绑定的负载均衡所在地域，腾讯云标准地域格式
        # 参数格式：形如 ap-guangzhou
        # 与 Region 表达同一含义、格式不同：Region 为地域缩写且多个地域以英文逗号拼接，本字段为标准地域名数组
        # 入参可选；与 Region 同时传入时以本字段为准；取值不在枚举范围内时返回 UnsupportedRegion
        # 出参在可识别时填充，无法识别的地域不返回对应元素
        # 枚举值：
        # ap-guangzhou：广州
        # ap-shanghai：上海
        # ap-beijing：北京
        # ap-chengdu：成都
        # ap-chongqing：重庆
        # ap-hongkong：中国香港
        # ap-nanjing：南京
        # ap-tianjin：天津
        # ap-shenzhen：深圳
        # ap-qingyuan：清远
        # ap-guangzhou-open：广州Open
        # ap-shenzhen-fsi：深圳金融
        # ap-beijing-fsi：北京金融
        # ap-shanghai-fsi：上海金融
        # ap-hangzhou-ec：杭州
        # ap-fuzhou-ec：福州
        # ap-jinan-ec：济南
        # ap-wuhan-ec：武汉
        # ap-changsha-ec：长沙
        # ap-hefei-ec：合肥
        # ap-shenyang-ec：沈阳
        # ap-xian-ec：西安
        # ap-xibei-ec：西北
        # ap-shijiazhuang-ec：石家庄
        # ap-zhengzhou-ec：郑州
        # ap-qingyuan-xinan：清远信安
        # ap-shanghai-adc：上海ADC
        # ap-shanghai-wxp-ops：上海无线城市运营
        # ap-singapore：新加坡
        # ap-seoul：首尔
        # ap-tokyo：东京
        # ap-osaka：大阪
        # ap-mumbai：孟买
        # ap-bangkok：曼谷
        # ap-jakarta：雅加达
        # ap-taipei：台北
        # ap-johorbahru：柔佛巴鲁
        # eu-frankfurt：法兰克福
        # eu-moscow：莫斯科
        # na-ashburn：弗吉尼亚
        # na-siliconvalley：硅谷
        # na-toronto：多伦多
        # sa-saopaulo：圣保罗
        # me-saudi-arabia：沙特阿拉伯
        # @type ApRegion: Array
        # @param Level: 防护等级，可选值100,200,300
        # @type Level: Integer
        # @param CdcClusters: 域名需要下发到的cdc集群列表。仅CDC场景下填充
        # @type CdcClusters: Array
        # @param AlbType: 应用型负载均衡类型，默认clb。
        # clb：七层负载均衡器类型
        # apisix：apisix网关型
        # tsegw：云原生API网关
        # scf：云函数
        # @type AlbType: String
        # @param IpHeaders: IsCdn=3时，需要填此参数，表示自定义header
        # @type IpHeaders: Array
        # @param EngineType: 规则引擎类型。
        # 1: menshen
        # 2: tiga
        # @type EngineType: Integer
        # @param CloudType: 云类型。
        # public:公有云
        # private:私有云
        # hybrid:混合云
        # @type CloudType: String
        # @param Note: 域名备注信息
        # @type Note: String

        attr_accessor :Domain, :DomainId, :MainDomain, :Mode, :Status, :State, :Engine, :IsCdn, :LoadBalancerSet, :Region, :Edition, :FlowMode, :ClsStatus, :ApRegion, :Level, :CdcClusters, :AlbType, :IpHeaders, :EngineType, :CloudType, :Note

        def initialize(domain=nil, domainid=nil, maindomain=nil, mode=nil, status=nil, state=nil, engine=nil, iscdn=nil, loadbalancerset=nil, region=nil, edition=nil, flowmode=nil, clsstatus=nil, apregion=nil, level=nil, cdcclusters=nil, albtype=nil, ipheaders=nil, enginetype=nil, cloudtype=nil, note=nil)
          @Domain = domain
          @DomainId = domainid
          @MainDomain = maindomain
          @Mode = mode
          @Status = status
          @State = state
          @Engine = engine
          @IsCdn = iscdn
          @LoadBalancerSet = loadbalancerset
          @Region = region
          @Edition = edition
          @FlowMode = flowmode
          @ClsStatus = clsstatus
          @ApRegion = apregion
          @Level = level
          @CdcClusters = cdcclusters
          @AlbType = albtype
          @IpHeaders = ipheaders
          @EngineType = enginetype
          @CloudType = cloudtype
          @Note = note
        end

        def deserialize(params)
          @Domain = params['Domain']
          @DomainId = params['DomainId']
          @MainDomain = params['MainDomain']
          @Mode = params['Mode']
          @Status = params['Status']
          @State = params['State']
          @Engine = params['Engine']
          @IsCdn = params['IsCdn']
          unless params['LoadBalancerSet'].nil?
            @LoadBalancerSet = []
            params['LoadBalancerSet'].each do |i|
              loadbalancer_tmp = LoadBalancer.new
              loadbalancer_tmp.deserialize(i)
              @LoadBalancerSet << loadbalancer_tmp
            end
          end
          @Region = params['Region']
          @Edition = params['Edition']
          @FlowMode = params['FlowMode']
          @ClsStatus = params['ClsStatus']
          @ApRegion = params['ApRegion']
          @Level = params['Level']
          @CdcClusters = params['CdcClusters']
          @AlbType = params['AlbType']
          @IpHeaders = params['IpHeaders']
          @EngineType = params['EngineType']
          @CloudType = params['CloudType']
          @Note = params['Note']
        end
      end

      # 设置WAF状态的结构体
      class HostStatus < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param DomainId: 域名ID
        # @type DomainId: String
        # @param Status: WAF的开关，1：开，0：关
        # @type Status: Integer
        # @param InstanceID: 实例ID
        # @type InstanceID: String

        attr_accessor :Domain, :DomainId, :Status, :InstanceID

        def initialize(domain=nil, domainid=nil, status=nil, instanceid=nil)
          @Domain = domain
          @DomainId = domainid
          @Status = status
          @InstanceID = instanceid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @DomainId = params['DomainId']
          @Status = params['Status']
          @InstanceID = params['InstanceID']
        end
      end

      # 混合云节点资源信息
      class HybridPkg < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源id
        # @type ResourceIds: String
        # @param Status: 状态，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Region: 地域
        # @type Region: Integer
        # @param BeginTime: 开始时间
        # @type BeginTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param InquireNum: 申请数量
        # @type InquireNum: Integer
        # @param UsedNum: 使用数量
        # @type UsedNum: Integer
        # @param RenewFlag: 续费标识，0表示手动续费，1表示自动续费，2表示到期不续
        # @type RenewFlag: Integer
        # @param ElasticNodeNum: 可接入弹性节点数。仅 Edition 为 clb-waf 的实例有混合云接入节点；弹性关闭或不满足版本、已购混合云节点条件时为 0；满足时为 1 + floor(弹性计费 QPS 上限 / 5000)，不含已购买节点数
        # @type ElasticNodeNum: Integer

        attr_accessor :ResourceIds, :Status, :Region, :BeginTime, :EndTime, :InquireNum, :UsedNum, :RenewFlag, :ElasticNodeNum

        def initialize(resourceids=nil, status=nil, region=nil, begintime=nil, endtime=nil, inquirenum=nil, usednum=nil, renewflag=nil, elasticnodenum=nil)
          @ResourceIds = resourceids
          @Status = status
          @Region = region
          @BeginTime = begintime
          @EndTime = endtime
          @InquireNum = inquirenum
          @UsedNum = usednum
          @RenewFlag = renewflag
          @ElasticNodeNum = elasticnodenum
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @Status = params['Status']
          @Region = params['Region']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @InquireNum = params['InquireNum']
          @UsedNum = params['UsedNum']
          @RenewFlag = params['RenewFlag']
          @ElasticNodeNum = params['ElasticNodeNum']
        end
      end

      # llm要检测的图片的检测结果
      class ImageResult < TencentCloud::Common::AbstractModel
        # @param Category: <p>命中类别标识</p>
        # @type Category: String
        # @param CategoryName: <p>类别的名称</p>
        # @type CategoryName: String

        attr_accessor :Category, :CategoryName

        def initialize(category=nil, categoryname=nil)
          @Category = category
          @CategoryName = categoryname
        end

        def deserialize(params)
          @Category = params['Category']
          @CategoryName = params['CategoryName']
        end
      end

      # ImportIpAccessControl请求参数结构体
      class ImportIpAccessControlRequest < TencentCloud::Common::AbstractModel
        # @param Data: 导入的IP黑白名单列表
        # @type Data: Array
        # @param Domain: 具体域名如：test.qcloudwaf.com
        # 全局域名为：global
        # @type Domain: String
        # @param SourceType: 用于按数据来源导入黑白名单记录，必填。 custom（自定义），用户在控制台手动添加的黑白名单规则 cc（CC 防护	），由 CC 防护模块自动添加的 IP 黑白名单 bot（Bot 防护），由 Bot 防护模块自动添加的 IP 黑白名单 batch（批量域名防护），批量域名维度添加的黑白名单规则
        # @type SourceType: String
        # @param InstanceId: 实例Id
        # @type InstanceId: String

        attr_accessor :Data, :Domain, :SourceType, :InstanceId

        def initialize(data=nil, domain=nil, sourcetype=nil, instanceid=nil)
          @Data = data
          @Domain = domain
          @SourceType = sourcetype
          @InstanceId = instanceid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              ipaccesscontrolparam_tmp = IpAccessControlParam.new
              ipaccesscontrolparam_tmp.deserialize(i)
              @Data << ipaccesscontrolparam_tmp
            end
          end
          @Domain = params['Domain']
          @SourceType = params['SourceType']
          @InstanceId = params['InstanceId']
        end
      end

      # ImportIpAccessControl返回参数结构体
      class ImportIpAccessControlResponse < TencentCloud::Common::AbstractModel
        # @param SuccessCount: 成功导入数量
        # @type SuccessCount: Integer
        # @param TotalCount: 导入数量
        # @type TotalCount: Integer
        # @param Timestamp: 执行时间
        # @type Timestamp: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SuccessCount, :TotalCount, :Timestamp, :RequestId

        def initialize(successcount=nil, totalcount=nil, timestamp=nil, requestid=nil)
          @SuccessCount = successcount
          @TotalCount = totalcount
          @Timestamp = timestamp
          @RequestId = requestid
        end

        def deserialize(params)
          @SuccessCount = params['SuccessCount']
          @TotalCount = params['TotalCount']
          @Timestamp = params['Timestamp']
          @RequestId = params['RequestId']
        end
      end

      # 修改/新增自定义规则的入参，查询自定义规则列表时的出参
      class InOutputBotUCBRule < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Name: 规则名称
        # @type Name: String
        # @param Rule: UCB的具体规则项
        # @type Rule: Array
        # @param Action: 处置动作
        # @type Action: String
        # @param OnOff: 规则开关
        # @type OnOff: String
        # @param RuleType: 规则类型
        # @type RuleType: Integer
        # @param Prior: 规则优先级
        # @type Prior: Integer
        # @param Timestamp: 修改时间戳
        # @type Timestamp: Integer
        # @param Label: 标签
        # @type Label: String
        # @param Id: 入参ID
        # @type Id: String
        # @param SceneId: 场景ID
        # @type SceneId: String
        # @param ValidTime: 生效时间
        # @type ValidTime: Integer
        # @param Appid: 传入的appid
        # @type Appid: Integer
        # @param AdditionArg: 额外参数
        # @type AdditionArg: String
        # @param Desc: 规则描述
        # @type Desc: String
        # @param RuleId: 规则ID
        # @type RuleId: String
        # @param PreDefine: true-系统预设规则 false-自定义规则
        # @type PreDefine: Boolean
        # @param JobType: 定时任务类型
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param ExpireTime: 生效截止时间
        # @type ExpireTime: Integer
        # @param ValidStatus: 生效-1,失效-0
        # @type ValidStatus: Integer
        # @param BlockPageId: 自定义拦截页面ID
        # @type BlockPageId: Integer
        # @param ActionList: 当Action=intercept时，此字段必填
        # @type ActionList: Array
        # @param DelayTime: 惩罚时间
        # @type DelayTime: Integer
        # @param Batch: 是否为批量规则：0表示场景规则，1表示批量规则
        # @type Batch: Integer
        # @param HitCount: 24小时内命中数
        # @type HitCount: Integer

        attr_accessor :Domain, :Name, :Rule, :Action, :OnOff, :RuleType, :Prior, :Timestamp, :Label, :Id, :SceneId, :ValidTime, :Appid, :AdditionArg, :Desc, :RuleId, :PreDefine, :JobType, :JobDateTime, :ExpireTime, :ValidStatus, :BlockPageId, :ActionList, :DelayTime, :Batch, :HitCount

        def initialize(domain=nil, name=nil, rule=nil, action=nil, onoff=nil, ruletype=nil, prior=nil, timestamp=nil, label=nil, id=nil, sceneid=nil, validtime=nil, appid=nil, additionarg=nil, desc=nil, ruleid=nil, predefine=nil, jobtype=nil, jobdatetime=nil, expiretime=nil, validstatus=nil, blockpageid=nil, actionlist=nil, delaytime=nil, batch=nil, hitcount=nil)
          @Domain = domain
          @Name = name
          @Rule = rule
          @Action = action
          @OnOff = onoff
          @RuleType = ruletype
          @Prior = prior
          @Timestamp = timestamp
          @Label = label
          @Id = id
          @SceneId = sceneid
          @ValidTime = validtime
          @Appid = appid
          @AdditionArg = additionarg
          @Desc = desc
          @RuleId = ruleid
          @PreDefine = predefine
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @ExpireTime = expiretime
          @ValidStatus = validstatus
          @BlockPageId = blockpageid
          @ActionList = actionlist
          @DelayTime = delaytime
          @Batch = batch
          @HitCount = hitcount
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Name = params['Name']
          unless params['Rule'].nil?
            @Rule = []
            params['Rule'].each do |i|
              inoutputucbruleentry_tmp = InOutputUCBRuleEntry.new
              inoutputucbruleentry_tmp.deserialize(i)
              @Rule << inoutputucbruleentry_tmp
            end
          end
          @Action = params['Action']
          @OnOff = params['OnOff']
          @RuleType = params['RuleType']
          @Prior = params['Prior']
          @Timestamp = params['Timestamp']
          @Label = params['Label']
          @Id = params['Id']
          @SceneId = params['SceneId']
          @ValidTime = params['ValidTime']
          @Appid = params['Appid']
          @AdditionArg = params['AdditionArg']
          @Desc = params['Desc']
          @RuleId = params['RuleId']
          @PreDefine = params['PreDefine']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @ExpireTime = params['ExpireTime']
          @ValidStatus = params['ValidStatus']
          @BlockPageId = params['BlockPageId']
          unless params['ActionList'].nil?
            @ActionList = []
            params['ActionList'].each do |i|
              ucbactionproportion_tmp = UCBActionProportion.new
              ucbactionproportion_tmp.deserialize(i)
              @ActionList << ucbactionproportion_tmp
            end
          end
          @DelayTime = params['DelayTime']
          @Batch = params['Batch']
          @HitCount = params['HitCount']
        end
      end

      # 自定义规则UCB的Rule生效条件
      class InOutputUCBRuleEntry < TencentCloud::Common::AbstractModel
        # @param Key: 键
        # @type Key: String
        # @param Op: 操作符
        # @type Op: String
        # @param Value: 值
        # @type Value: :class:`Tencentcloud::Waf.v20180125.models.UCBEntryValue`
        # @param OpOp: 可选的补充操作符
        # @type OpOp: String
        # @param OpArg: 可选的补充参数
        # @type OpArg: Array
        # @param OpValue: 可选的补充值
        # @type OpValue: Float
        # @param Name: Header参数值时使用
        # @type Name: String
        # @param Areas: 区域选择
        # @type Areas: Array
        # @param Lang: 语言环境
        # @type Lang: String
        # @param ParamCompareList: 参数匹配
        # @type ParamCompareList: Array

        attr_accessor :Key, :Op, :Value, :OpOp, :OpArg, :OpValue, :Name, :Areas, :Lang, :ParamCompareList

        def initialize(key=nil, op=nil, value=nil, opop=nil, oparg=nil, opvalue=nil, name=nil, areas=nil, lang=nil, paramcomparelist=nil)
          @Key = key
          @Op = op
          @Value = value
          @OpOp = opop
          @OpArg = oparg
          @OpValue = opvalue
          @Name = name
          @Areas = areas
          @Lang = lang
          @ParamCompareList = paramcomparelist
        end

        def deserialize(params)
          @Key = params['Key']
          @Op = params['Op']
          unless params['Value'].nil?
            @Value = UCBEntryValue.new
            @Value.deserialize(params['Value'])
          end
          @OpOp = params['OpOp']
          @OpArg = params['OpArg']
          @OpValue = params['OpValue']
          @Name = params['Name']
          unless params['Areas'].nil?
            @Areas = []
            params['Areas'].each do |i|
              area_tmp = Area.new
              area_tmp.deserialize(i)
              @Areas << area_tmp
            end
          end
          @Lang = params['Lang']
          unless params['ParamCompareList'].nil?
            @ParamCompareList = []
            params['ParamCompareList'].each do |i|
              paramcomparelist_tmp = ParamCompareList.new
              paramcomparelist_tmp.deserialize(i)
              @ParamCompareList << paramcomparelist_tmp
            end
          end
        end
      end

      # 实例对象的简略结构，只包含实例ID和实例名
      class InstanceBriefInfo < TencentCloud::Common::AbstractModel
        # @param ID: 实例ID
        # @type ID: String
        # @param Name: 实例名
        # @type Name: String

        attr_accessor :ID, :Name

        def initialize(id=nil, name=nil)
          @ID = id
          @Name = name
        end

        def deserialize(params)
          @ID = params['ID']
          @Name = params['Name']
        end
      end

      # 一个实例的详细信息
      class InstanceInfo < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例唯一ID</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名称</p>
        # @type InstanceName: String
        # @param ResourceIds: <p>实例对应资源ID，计费使用</p>
        # @type ResourceIds: String
        # @param Region: <p>实例所属地域</p>
        # @type Region: String
        # @param PayMode: 付费模式，0表示后付费（按量计费），1表示预付费（包年包月）
        # @type PayMode: Integer
        # @param RenewFlag: <p>自动续费标识。<br>0：关闭<br>1：开启</p>
        # @type RenewFlag: Integer
        # @param Mode: <p>弹性计费开关。<br>0：关闭<br>1：开启</p>
        # @type Mode: Integer
        # @param Level: <p>实例套餐版本。<br>101：小微版<br>102：超轻版<br>2：高级版<br>3：企业版<br>4：旗舰版<br>6：独享版</p>
        # @type Level: Integer
        # @param ValidTime: <p>实例过期时间</p>
        # @type ValidTime: String
        # @param BeginTime: <p>实例开始时间</p>
        # @type BeginTime: String
        # @param DomainCount: <p>已配置域名个数</p>
        # @type DomainCount: Integer
        # @param SubDomainLimit: <p>域名数量上限</p>
        # @type SubDomainLimit: Integer
        # @param MainDomainCount: <p>已配置主域名个数</p>
        # @type MainDomainCount: Integer
        # @param MainDomainLimit: <p>主域名数量上限</p>
        # @type MainDomainLimit: Integer
        # @param MaxQPS: <p>实例30天内QPS峰值</p>
        # @type MaxQPS: Integer
        # @param QPS: <p>qps扩展包信息</p>
        # @type QPS: :class:`Tencentcloud::Waf.v20180125.models.QPSPackageNew`
        # @param DomainPkg: <p>域名扩展包信息</p>
        # @type DomainPkg: :class:`Tencentcloud::Waf.v20180125.models.DomainPackageNew`
        # @param AppId: <p>用户appid</p>
        # @type AppId: Integer
        # @param Edition: <p>实例接入类型</p><p>枚举值：<br>sparta-waf：SaaS型WAF实例<br>clb-waf：负载均衡型WAF实例<br>cdn-waf：CDN上的Web防护实例<br>cdc-clb-waf：CDC环境下负载均衡型WAF实例<br>llm-sdk-waf：大模型SDK WAF实例</p>
        # @type Edition: String
        # @param FraudPkg: <p>业务安全包</p>
        # @type FraudPkg: :class:`Tencentcloud::Waf.v20180125.models.FraudPkg`
        # @param BotPkg: <p>Bot资源包</p>
        # @type BotPkg: :class:`Tencentcloud::Waf.v20180125.models.BotPkg`
        # @param BotQPS: <p>bot的qps详情</p>
        # @type BotQPS: :class:`Tencentcloud::Waf.v20180125.models.BotQPS`
        # @param ElasticBilling: <p>qps弹性计费上限</p>
        # @type ElasticBilling: Integer
        # @param AttackLogPost: <p>攻击日志投递开关</p>
        # @type AttackLogPost: Integer
        # @param MaxBandwidth: <p>带宽峰值，单位为B/s(字节每秒)</p>
        # @type MaxBandwidth: Integer
        # @param APISecurity: <p>api安全是否购买</p>
        # @type APISecurity: Integer
        # @param QpsStandard: <p>购买的qps规格</p>
        # @type QpsStandard: Integer
        # @param BandwidthStandard: 购买的带宽规格上限，单位：Mbps
        # @type BandwidthStandard: Integer
        # @param Status: 实例状态，0表示正常，1表示正常使用，2表示隔离期，3表示已销毁
        # @type Status: Integer
        # @param SandboxQps: <p>实例沙箱qps值</p>
        # @type SandboxQps: Integer
        # @param IsAPISecurityTrial: <p>是否api 安全试用</p>
        # @type IsAPISecurityTrial: Integer
        # @param MajorEventsPkg: <p>重保包</p>
        # @type MajorEventsPkg: :class:`Tencentcloud::Waf.v20180125.models.MajorEventsPkg`
        # @param HybridPkg: <p>混合云子节点包</p>
        # @type HybridPkg: :class:`Tencentcloud::Waf.v20180125.models.HybridPkg`
        # @param ApiPkg: <p>API安全资源包</p>
        # @type ApiPkg: :class:`Tencentcloud::Waf.v20180125.models.ApiPkg`
        # @param MiniPkg: <p>小程序安全防护包</p>
        # @type MiniPkg: :class:`Tencentcloud::Waf.v20180125.models.MiniPkg`
        # @param MiniQpsStandard: <p>小程序qps规格</p>
        # @type MiniQpsStandard: Integer
        # @param MiniMaxQPS: <p>小程序qps峰值</p>
        # @type MiniMaxQPS: Integer
        # @param LastQpsExceedTime: <p>最近一次超量时间</p>
        # @type LastQpsExceedTime: String
        # @param MiniExtendPkg: <p>小程序安全接入ID数量扩张包</p>
        # @type MiniExtendPkg: :class:`Tencentcloud::Waf.v20180125.models.MiniExtendPkg`
        # @param BillingItem: <p>计费项</p>
        # @type BillingItem: String
        # @param FreeDelayFlag: 实例延期释放标识，0表示不延期，1表示延期释放
        # @type FreeDelayFlag: Integer
        # @param Last3MaxQPS: <p>最近3天最大qps</p>
        # @type Last3MaxQPS: Integer
        # @param Last3MaxBandwidth: <p>最近3天最大带宽</p>
        # @type Last3MaxBandwidth: Integer
        # @param Last7MaxMiniBandwidth: <p>过去7天小程序流量最大带宽，单位Byte/s，仅开启小程序安全时有值。转换为Mbps请使用 *8/1000/1000（十进制），不要使用MaxBandwidth所用的*8/1024/1024（二进制），否则会有约4.63%的偏差</p>
        # @type Last7MaxMiniBandwidth: Integer
        # @param MiniBandwidthStandard: <p>小程序带宽上限，单位Mbps，仅开启小程序安全时有值</p>
        # @type MiniBandwidthStandard: Integer
        # @param MajorEventsProPkg: <p>重保增强包</p>
        # @type MajorEventsProPkg: :class:`Tencentcloud::Waf.v20180125.models.MajorEventsProPkg`
        # @param BasicFlag: <p>1是基础2025版本；0不是</p>
        # @type BasicFlag: Integer
        # @param NetworkConfig: <p>实例的网络配置</p>
        # @type NetworkConfig: :class:`Tencentcloud::Waf.v20180125.models.NetworkConfig`
        # @param RCEPkg: <p>RCE设备安全信息包</p>
        # @type RCEPkg: :class:`Tencentcloud::Waf.v20180125.models.RCEPkg`
        # @param RCEExtendPkg: <p>RCE QPS扩展包</p>
        # @type RCEExtendPkg: :class:`Tencentcloud::Waf.v20180125.models.RCEExtendPkg`
        # @param ExceedPolicy: <p>超量策略。0：超量沙箱<br>1：超量限流</p>
        # @type ExceedPolicy: Integer
        # @param LLMPkg: <p>大模型安全信息包</p>
        # @type LLMPkg: :class:`Tencentcloud::Waf.v20180125.models.LLMPkg`
        # @param ElasticResourceId: <p>弹性资源Id</p>
        # @type ElasticResourceId: String
        # @param LLMMonPkg: <p>预付费大模型安全信息包</p>
        # @type LLMMonPkg: :class:`Tencentcloud::Waf.v20180125.models.LLMMonPkg`
        # @param RegionId: <p>地域id</p>
        # @type RegionId: Integer
        # @param BotSecurityPkg: <p>BOT安全护航信息</p>
        # @type BotSecurityPkg: :class:`Tencentcloud::Waf.v20180125.models.BotSecurityPkg`
        # @param BotMonitorPkg: <p>BOT安全监测资源信息</p>
        # @type BotMonitorPkg: :class:`Tencentcloud::Waf.v20180125.models.BotMonitorPkg`
        # @param DedicatedIPPkg: <p>独享ip资源信息</p>
        # @type DedicatedIPPkg: :class:`Tencentcloud::Waf.v20180125.models.DedicatedIPPkg`
        # @param DedicatedIPCount: <p>已经配置独享ip的数量</p>
        # @type DedicatedIPCount: Integer
        # @param TagInfos: <p>标签结构体</p>
        # @type TagInfos: Array

        attr_accessor :InstanceId, :InstanceName, :ResourceIds, :Region, :PayMode, :RenewFlag, :Mode, :Level, :ValidTime, :BeginTime, :DomainCount, :SubDomainLimit, :MainDomainCount, :MainDomainLimit, :MaxQPS, :QPS, :DomainPkg, :AppId, :Edition, :FraudPkg, :BotPkg, :BotQPS, :ElasticBilling, :AttackLogPost, :MaxBandwidth, :APISecurity, :QpsStandard, :BandwidthStandard, :Status, :SandboxQps, :IsAPISecurityTrial, :MajorEventsPkg, :HybridPkg, :ApiPkg, :MiniPkg, :MiniQpsStandard, :MiniMaxQPS, :LastQpsExceedTime, :MiniExtendPkg, :BillingItem, :FreeDelayFlag, :Last3MaxQPS, :Last3MaxBandwidth, :Last7MaxMiniBandwidth, :MiniBandwidthStandard, :MajorEventsProPkg, :BasicFlag, :NetworkConfig, :RCEPkg, :RCEExtendPkg, :ExceedPolicy, :LLMPkg, :ElasticResourceId, :LLMMonPkg, :RegionId, :BotSecurityPkg, :BotMonitorPkg, :DedicatedIPPkg, :DedicatedIPCount, :TagInfos

        def initialize(instanceid=nil, instancename=nil, resourceids=nil, region=nil, paymode=nil, renewflag=nil, mode=nil, level=nil, validtime=nil, begintime=nil, domaincount=nil, subdomainlimit=nil, maindomaincount=nil, maindomainlimit=nil, maxqps=nil, qps=nil, domainpkg=nil, appid=nil, edition=nil, fraudpkg=nil, botpkg=nil, botqps=nil, elasticbilling=nil, attacklogpost=nil, maxbandwidth=nil, apisecurity=nil, qpsstandard=nil, bandwidthstandard=nil, status=nil, sandboxqps=nil, isapisecuritytrial=nil, majoreventspkg=nil, hybridpkg=nil, apipkg=nil, minipkg=nil, miniqpsstandard=nil, minimaxqps=nil, lastqpsexceedtime=nil, miniextendpkg=nil, billingitem=nil, freedelayflag=nil, last3maxqps=nil, last3maxbandwidth=nil, last7maxminibandwidth=nil, minibandwidthstandard=nil, majoreventspropkg=nil, basicflag=nil, networkconfig=nil, rcepkg=nil, rceextendpkg=nil, exceedpolicy=nil, llmpkg=nil, elasticresourceid=nil, llmmonpkg=nil, regionid=nil, botsecuritypkg=nil, botmonitorpkg=nil, dedicatedippkg=nil, dedicatedipcount=nil, taginfos=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @ResourceIds = resourceids
          @Region = region
          @PayMode = paymode
          @RenewFlag = renewflag
          @Mode = mode
          @Level = level
          @ValidTime = validtime
          @BeginTime = begintime
          @DomainCount = domaincount
          @SubDomainLimit = subdomainlimit
          @MainDomainCount = maindomaincount
          @MainDomainLimit = maindomainlimit
          @MaxQPS = maxqps
          @QPS = qps
          @DomainPkg = domainpkg
          @AppId = appid
          @Edition = edition
          @FraudPkg = fraudpkg
          @BotPkg = botpkg
          @BotQPS = botqps
          @ElasticBilling = elasticbilling
          @AttackLogPost = attacklogpost
          @MaxBandwidth = maxbandwidth
          @APISecurity = apisecurity
          @QpsStandard = qpsstandard
          @BandwidthStandard = bandwidthstandard
          @Status = status
          @SandboxQps = sandboxqps
          @IsAPISecurityTrial = isapisecuritytrial
          @MajorEventsPkg = majoreventspkg
          @HybridPkg = hybridpkg
          @ApiPkg = apipkg
          @MiniPkg = minipkg
          @MiniQpsStandard = miniqpsstandard
          @MiniMaxQPS = minimaxqps
          @LastQpsExceedTime = lastqpsexceedtime
          @MiniExtendPkg = miniextendpkg
          @BillingItem = billingitem
          @FreeDelayFlag = freedelayflag
          @Last3MaxQPS = last3maxqps
          @Last3MaxBandwidth = last3maxbandwidth
          @Last7MaxMiniBandwidth = last7maxminibandwidth
          @MiniBandwidthStandard = minibandwidthstandard
          @MajorEventsProPkg = majoreventspropkg
          @BasicFlag = basicflag
          @NetworkConfig = networkconfig
          @RCEPkg = rcepkg
          @RCEExtendPkg = rceextendpkg
          @ExceedPolicy = exceedpolicy
          @LLMPkg = llmpkg
          @ElasticResourceId = elasticresourceid
          @LLMMonPkg = llmmonpkg
          @RegionId = regionid
          @BotSecurityPkg = botsecuritypkg
          @BotMonitorPkg = botmonitorpkg
          @DedicatedIPPkg = dedicatedippkg
          @DedicatedIPCount = dedicatedipcount
          @TagInfos = taginfos
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @ResourceIds = params['ResourceIds']
          @Region = params['Region']
          @PayMode = params['PayMode']
          @RenewFlag = params['RenewFlag']
          @Mode = params['Mode']
          @Level = params['Level']
          @ValidTime = params['ValidTime']
          @BeginTime = params['BeginTime']
          @DomainCount = params['DomainCount']
          @SubDomainLimit = params['SubDomainLimit']
          @MainDomainCount = params['MainDomainCount']
          @MainDomainLimit = params['MainDomainLimit']
          @MaxQPS = params['MaxQPS']
          unless params['QPS'].nil?
            @QPS = QPSPackageNew.new
            @QPS.deserialize(params['QPS'])
          end
          unless params['DomainPkg'].nil?
            @DomainPkg = DomainPackageNew.new
            @DomainPkg.deserialize(params['DomainPkg'])
          end
          @AppId = params['AppId']
          @Edition = params['Edition']
          unless params['FraudPkg'].nil?
            @FraudPkg = FraudPkg.new
            @FraudPkg.deserialize(params['FraudPkg'])
          end
          unless params['BotPkg'].nil?
            @BotPkg = BotPkg.new
            @BotPkg.deserialize(params['BotPkg'])
          end
          unless params['BotQPS'].nil?
            @BotQPS = BotQPS.new
            @BotQPS.deserialize(params['BotQPS'])
          end
          @ElasticBilling = params['ElasticBilling']
          @AttackLogPost = params['AttackLogPost']
          @MaxBandwidth = params['MaxBandwidth']
          @APISecurity = params['APISecurity']
          @QpsStandard = params['QpsStandard']
          @BandwidthStandard = params['BandwidthStandard']
          @Status = params['Status']
          @SandboxQps = params['SandboxQps']
          @IsAPISecurityTrial = params['IsAPISecurityTrial']
          unless params['MajorEventsPkg'].nil?
            @MajorEventsPkg = MajorEventsPkg.new
            @MajorEventsPkg.deserialize(params['MajorEventsPkg'])
          end
          unless params['HybridPkg'].nil?
            @HybridPkg = HybridPkg.new
            @HybridPkg.deserialize(params['HybridPkg'])
          end
          unless params['ApiPkg'].nil?
            @ApiPkg = ApiPkg.new
            @ApiPkg.deserialize(params['ApiPkg'])
          end
          unless params['MiniPkg'].nil?
            @MiniPkg = MiniPkg.new
            @MiniPkg.deserialize(params['MiniPkg'])
          end
          @MiniQpsStandard = params['MiniQpsStandard']
          @MiniMaxQPS = params['MiniMaxQPS']
          @LastQpsExceedTime = params['LastQpsExceedTime']
          unless params['MiniExtendPkg'].nil?
            @MiniExtendPkg = MiniExtendPkg.new
            @MiniExtendPkg.deserialize(params['MiniExtendPkg'])
          end
          @BillingItem = params['BillingItem']
          @FreeDelayFlag = params['FreeDelayFlag']
          @Last3MaxQPS = params['Last3MaxQPS']
          @Last3MaxBandwidth = params['Last3MaxBandwidth']
          @Last7MaxMiniBandwidth = params['Last7MaxMiniBandwidth']
          @MiniBandwidthStandard = params['MiniBandwidthStandard']
          unless params['MajorEventsProPkg'].nil?
            @MajorEventsProPkg = MajorEventsProPkg.new
            @MajorEventsProPkg.deserialize(params['MajorEventsProPkg'])
          end
          @BasicFlag = params['BasicFlag']
          unless params['NetworkConfig'].nil?
            @NetworkConfig = NetworkConfig.new
            @NetworkConfig.deserialize(params['NetworkConfig'])
          end
          unless params['RCEPkg'].nil?
            @RCEPkg = RCEPkg.new
            @RCEPkg.deserialize(params['RCEPkg'])
          end
          unless params['RCEExtendPkg'].nil?
            @RCEExtendPkg = RCEExtendPkg.new
            @RCEExtendPkg.deserialize(params['RCEExtendPkg'])
          end
          @ExceedPolicy = params['ExceedPolicy']
          unless params['LLMPkg'].nil?
            @LLMPkg = LLMPkg.new
            @LLMPkg.deserialize(params['LLMPkg'])
          end
          @ElasticResourceId = params['ElasticResourceId']
          unless params['LLMMonPkg'].nil?
            @LLMMonPkg = LLMMonPkg.new
            @LLMMonPkg.deserialize(params['LLMMonPkg'])
          end
          @RegionId = params['RegionId']
          unless params['BotSecurityPkg'].nil?
            @BotSecurityPkg = BotSecurityPkg.new
            @BotSecurityPkg.deserialize(params['BotSecurityPkg'])
          end
          unless params['BotMonitorPkg'].nil?
            @BotMonitorPkg = BotMonitorPkg.new
            @BotMonitorPkg.deserialize(params['BotMonitorPkg'])
          end
          unless params['DedicatedIPPkg'].nil?
            @DedicatedIPPkg = DedicatedIPPkg.new
            @DedicatedIPPkg.deserialize(params['DedicatedIPPkg'])
          end
          @DedicatedIPCount = params['DedicatedIPCount']
          unless params['TagInfos'].nil?
            @TagInfos = []
            params['TagInfos'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagInfos << taginfo_tmp
            end
          end
        end
      end

      # 大模型意图检测的请求内容
      class IntentContent < TencentCloud::Common::AbstractModel
        # @param AgentTrace: <p>agent的轨迹内容，参考用例</p>
        # @type AgentTrace: String

        attr_accessor :AgentTrace

        def initialize(agenttrace=nil)
          @AgentTrace = agenttrace
        end

        def deserialize(params)
          @AgentTrace = params['AgentTrace']
        end
      end

      # 大模型安全意图检测响应数据
      class IntentDetectResult < TencentCloud::Common::AbstractModel
        # @param IsUnSafe: <p>是否恶意意图</p><p>枚举值：</p><ul><li>1： 恶意</li><li>0： 正常</li></ul>
        # @type IsUnSafe: Integer
        # @param Category: <p>检出分类</p>
        # @type Category: String

        attr_accessor :IsUnSafe, :Category

        def initialize(isunsafe=nil, category=nil)
          @IsUnSafe = isunsafe
          @Category = category
        end

        def deserialize(params)
          @IsUnSafe = params['IsUnSafe']
          @Category = params['Category']
        end
      end

      # 数据封装
      class IpAccessControlData < TencentCloud::Common::AbstractModel
        # @param Res: ip黑白名单
        # @type Res: Array
        # @param TotalCount: 计数
        # @type TotalCount: Integer

        attr_accessor :Res, :TotalCount

        def initialize(res=nil, totalcount=nil)
          @Res = res
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['Res'].nil?
            @Res = []
            params['Res'].each do |i|
              ipaccesscontrolitem_tmp = IpAccessControlItem.new
              ipaccesscontrolitem_tmp.deserialize(i)
              @Res << ipaccesscontrolitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # ip黑白名单
      class IpAccessControlItem < TencentCloud::Common::AbstractModel
        # @param Id: mongo表自增Id
        # @type Id: String
        # @param ActionType: 动作
        # @type ActionType: Integer
        # @param Ip: ip
        # @type Ip: String
        # @param Note: 备注
        # @type Note: String
        # @param Source: 来源
        # @type Source: String
        # @param TsVersion: 更新时间戳
        # @type TsVersion: Integer
        # @param ValidTs: 有效截止时间戳
        # @type ValidTs: Integer
        # @param ValidStatus: 生效状态
        # @type ValidStatus: Integer
        # @param RuleId: 黑白名单规则ID
        # @type RuleId: Integer
        # @param IpList: IP列表
        # @type IpList: Array
        # @param CreateTime: 规则创建时间
        # @type CreateTime: Integer
        # @param JobType: 定时任务类型
        # @type JobType: String
        # @param CronType: 周期任务类型
        # @type CronType: String
        # @param JobDateTime: 定时任务配置详情
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`

        attr_accessor :Id, :ActionType, :Ip, :Note, :Source, :TsVersion, :ValidTs, :ValidStatus, :RuleId, :IpList, :CreateTime, :JobType, :CronType, :JobDateTime

        def initialize(id=nil, actiontype=nil, ip=nil, note=nil, source=nil, tsversion=nil, validts=nil, validstatus=nil, ruleid=nil, iplist=nil, createtime=nil, jobtype=nil, crontype=nil, jobdatetime=nil)
          @Id = id
          @ActionType = actiontype
          @Ip = ip
          @Note = note
          @Source = source
          @TsVersion = tsversion
          @ValidTs = validts
          @ValidStatus = validstatus
          @RuleId = ruleid
          @IpList = iplist
          @CreateTime = createtime
          @JobType = jobtype
          @CronType = crontype
          @JobDateTime = jobdatetime
        end

        def deserialize(params)
          @Id = params['Id']
          @ActionType = params['ActionType']
          @Ip = params['Ip']
          @Note = params['Note']
          @Source = params['Source']
          @TsVersion = params['TsVersion']
          @ValidTs = params['ValidTs']
          @ValidStatus = params['ValidStatus']
          @RuleId = params['RuleId']
          @IpList = params['IpList']
          @CreateTime = params['CreateTime']
          @JobType = params['JobType']
          @CronType = params['CronType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
        end
      end

      # IP黑白名单参数结构体，主要用于IP黑白名单的导入。
      class IpAccessControlParam < TencentCloud::Common::AbstractModel
        # @param IpList: IP列表
        # @type IpList: Array
        # @param ValidTs: valid_ts为有效日期，值为秒级时间戳（（如1680570420代表2023-04-04 09:07:00））
        # @type ValidTs: Integer
        # @param ActionType: 42为黑名单，40为白名单
        # @type ActionType: Integer
        # @param Note: 备注
        # @type Note: String
        # @param JobType: 任务类型（TimedJob/CronJob）
        # @type JobType: String
        # @param JobDateTime: 任务时间配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param ValidStatus: 生效状态
        # @type ValidStatus: Integer

        attr_accessor :IpList, :ValidTs, :ActionType, :Note, :JobType, :JobDateTime, :ValidStatus

        def initialize(iplist=nil, validts=nil, actiontype=nil, note=nil, jobtype=nil, jobdatetime=nil, validstatus=nil)
          @IpList = iplist
          @ValidTs = validts
          @ActionType = actiontype
          @Note = note
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @ValidStatus = validstatus
        end

        def deserialize(params)
          @IpList = params['IpList']
          @ValidTs = params['ValidTs']
          @ActionType = params['ActionType']
          @Note = params['Note']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @ValidStatus = params['ValidStatus']
        end
      end

      # ip封堵状态数据
      class IpHitItem < TencentCloud::Common::AbstractModel
        # @param Action: 动作
        # @type Action: Integer
        # @param Category: 类别
        # @type Category: String
        # @param Ip: ip
        # @type Ip: String
        # @param Name: 规则名称
        # @type Name: String
        # @param TsVersion: 时间戳
        # @type TsVersion: Integer
        # @param ValidTs: 有效截止时间戳
        # @type ValidTs: Integer

        attr_accessor :Action, :Category, :Ip, :Name, :TsVersion, :ValidTs

        def initialize(action=nil, category=nil, ip=nil, name=nil, tsversion=nil, validts=nil)
          @Action = action
          @Category = category
          @Ip = ip
          @Name = name
          @TsVersion = tsversion
          @ValidTs = validts
        end

        def deserialize(params)
          @Action = params['Action']
          @Category = params['Category']
          @Ip = params['Ip']
          @Name = params['Name']
          @TsVersion = params['TsVersion']
          @ValidTs = params['ValidTs']
        end
      end

      # 封装参数
      class IpHitItemsData < TencentCloud::Common::AbstractModel
        # @param Res: 数组封装
        # @type Res: Array
        # @param TotalCount: 总数目
        # @type TotalCount: Integer

        attr_accessor :Res, :TotalCount

        def initialize(res=nil, totalcount=nil)
          @Res = res
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['Res'].nil?
            @Res = []
            params['Res'].each do |i|
              iphititem_tmp = IpHitItem.new
              iphititem_tmp.deserialize(i)
              @Res << iphititem_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # 当用户选择JWS/JWE会话管理方式的时候，上传的配置信息以及校验规则
      class JWTConfig < TencentCloud::Common::AbstractModel
        # @param SecretInfo: 密钥信息
        # @type SecretInfo: :class:`Tencentcloud::Waf.v20180125.models.SecretInfo`
        # @param PayloadRule: Payload校验规则集合
        # @type PayloadRule: Array

        attr_accessor :SecretInfo, :PayloadRule

        def initialize(secretinfo=nil, payloadrule=nil)
          @SecretInfo = secretinfo
          @PayloadRule = payloadrule
        end

        def deserialize(params)
          unless params['SecretInfo'].nil?
            @SecretInfo = SecretInfo.new
            @SecretInfo.deserialize(params['SecretInfo'])
          end
          unless params['PayloadRule'].nil?
            @PayloadRule = []
            params['PayloadRule'].each do |i|
              tokenruleentry_tmp = TokenRuleEntry.new
              tokenruleentry_tmp.deserialize(i)
              @PayloadRule << tokenruleentry_tmp
            end
          end
        end
      end

      # 规则执行的时间结构体
      class JobDateTime < TencentCloud::Common::AbstractModel
        # @param Timed: 定时执行的时间参数
        # @type Timed: Array
        # @param Cron: 周期执行的时间参数
        # @type Cron: Array
        # @param TimeTZone: 时区
        # @type TimeTZone: String

        attr_accessor :Timed, :Cron, :TimeTZone

        def initialize(timed=nil, cron=nil, timetzone=nil)
          @Timed = timed
          @Cron = cron
          @TimeTZone = timetzone
        end

        def deserialize(params)
          unless params['Timed'].nil?
            @Timed = []
            params['Timed'].each do |i|
              timedjob_tmp = TimedJob.new
              timedjob_tmp.deserialize(i)
              @Timed << timedjob_tmp
            end
          end
          unless params['Cron'].nil?
            @Cron = []
            params['Cron'].each do |i|
              cronjob_tmp = CronJob.new
              cronjob_tmp.deserialize(i)
              @Cron << cronjob_tmp
            end
          end
          @TimeTZone = params['TimeTZone']
        end
      end

      # Key-Value的形式，Value为Int
      class KVInt < TencentCloud::Common::AbstractModel
        # @param Key: Key
        # @type Key: String
        # @param Value: Value
        # @type Value: Integer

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

      # 大模型安全检测敏感词库命中信息结构体
      class KeyWordInfo < TencentCloud::Common::AbstractModel
        # @param Id: 命中的词库id
        # @type Id: String
        # @param Name: 命中的词库名称
        # @type Name: String

        attr_accessor :Id, :Name

        def initialize(id=nil, name=nil)
          @Id = id
          @Name = name
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
        end
      end

      # 大模型安全按小时账单分项费用
      class LLMBillItemFee < TencentCloud::Common::AbstractModel
        # @param PromptAttackFee: 提示词攻击防护费用（元）
        # @type PromptAttackFee: String
        # @param ContentTextFee: 内容合规检测（文本）费用（元）
        # @type ContentTextFee: String
        # @param ContentImageFee: 内容合规检测（图片）费用（元）
        # @type ContentImageFee: String
        # @param SensitiveDataFee: 敏感数据检测费用（元）
        # @type SensitiveDataFee: String

        attr_accessor :PromptAttackFee, :ContentTextFee, :ContentImageFee, :SensitiveDataFee

        def initialize(promptattackfee=nil, contenttextfee=nil, contentimagefee=nil, sensitivedatafee=nil)
          @PromptAttackFee = promptattackfee
          @ContentTextFee = contenttextfee
          @ContentImageFee = contentimagefee
          @SensitiveDataFee = sensitivedatafee
        end

        def deserialize(params)
          @PromptAttackFee = params['PromptAttackFee']
          @ContentTextFee = params['ContentTextFee']
          @ContentImageFee = params['ContentImageFee']
          @SensitiveDataFee = params['SensitiveDataFee']
        end
      end

      # 大模型安全检测综合结果
      class LLMDetectResult < TencentCloud::Common::AbstractModel
        # @param SensitiveResult: <p>仅输出侧：涉敏信息</p>
        # @type SensitiveResult: Array
        # @param KeyWordsResult: <p>输入输出均检测：关键词库命中信息</p>
        # @type KeyWordsResult: Array
        # @param DataCategoryResult: <p>输入输出均检测：数据分类分级结果</p>
        # @type DataCategoryResult: Array
        # @param PromptInjectionResult: <p>仅输入侧检出：prompt检测的结果</p>
        # @type PromptInjectionResult: :class:`Tencentcloud::Waf.v20180125.models.PromptDetectResult`
        # @param RuleId: <p>命中的规则ID</p>
        # @type RuleId: String
        # @param RuleName: <p>命中的规则名称</p>
        # @type RuleName: String
        # @param Action: <p>规则动作</p>
        # @type Action: String
        # @param Payload: <p>攻击payload</p>
        # @type Payload: String
        # @param Desensitization: <p>脱敏后的内容。Action为mask时返回；如果未生成脱敏证据，则返回原文。</p>
        # @type Desensitization: String
        # @param ImageResult: <p>图片检测结果</p>
        # @type ImageResult: Array
        # @param MsgID: <p>要代答的消息id，此消息id用于作为GenerateLLMSecAnswer接口的入参</p>
        # @type MsgID: String
        # @param ToolCallResult: <p>toolcall的检测结果</p>
        # @type ToolCallResult: :class:`Tencentcloud::Waf.v20180125.models.ToolCallResult`
        # @param IntentDetectResult: <p>意图检测结果</p>
        # @type IntentDetectResult: :class:`Tencentcloud::Waf.v20180125.models.IntentDetectResult`
        # @param UrlDetectResult: <p>恶意URL检测结果</p>
        # @type UrlDetectResult: :class:`Tencentcloud::Waf.v20180125.models.UrlDetectResult`

        attr_accessor :SensitiveResult, :KeyWordsResult, :DataCategoryResult, :PromptInjectionResult, :RuleId, :RuleName, :Action, :Payload, :Desensitization, :ImageResult, :MsgID, :ToolCallResult, :IntentDetectResult, :UrlDetectResult

        def initialize(sensitiveresult=nil, keywordsresult=nil, datacategoryresult=nil, promptinjectionresult=nil, ruleid=nil, rulename=nil, action=nil, payload=nil, desensitization=nil, imageresult=nil, msgid=nil, toolcallresult=nil, intentdetectresult=nil, urldetectresult=nil)
          @SensitiveResult = sensitiveresult
          @KeyWordsResult = keywordsresult
          @DataCategoryResult = datacategoryresult
          @PromptInjectionResult = promptinjectionresult
          @RuleId = ruleid
          @RuleName = rulename
          @Action = action
          @Payload = payload
          @Desensitization = desensitization
          @ImageResult = imageresult
          @MsgID = msgid
          @ToolCallResult = toolcallresult
          @IntentDetectResult = intentdetectresult
          @UrlDetectResult = urldetectresult
        end

        def deserialize(params)
          unless params['SensitiveResult'].nil?
            @SensitiveResult = []
            params['SensitiveResult'].each do |i|
              llmsensitivevaluelevel_tmp = LLMSensitiveValueLevel.new
              llmsensitivevaluelevel_tmp.deserialize(i)
              @SensitiveResult << llmsensitivevaluelevel_tmp
            end
          end
          unless params['KeyWordsResult'].nil?
            @KeyWordsResult = []
            params['KeyWordsResult'].each do |i|
              keywordinfo_tmp = KeyWordInfo.new
              keywordinfo_tmp.deserialize(i)
              @KeyWordsResult << keywordinfo_tmp
            end
          end
          @DataCategoryResult = params['DataCategoryResult']
          unless params['PromptInjectionResult'].nil?
            @PromptInjectionResult = PromptDetectResult.new
            @PromptInjectionResult.deserialize(params['PromptInjectionResult'])
          end
          @RuleId = params['RuleId']
          @RuleName = params['RuleName']
          @Action = params['Action']
          @Payload = params['Payload']
          @Desensitization = params['Desensitization']
          unless params['ImageResult'].nil?
            @ImageResult = []
            params['ImageResult'].each do |i|
              imageresult_tmp = ImageResult.new
              imageresult_tmp.deserialize(i)
              @ImageResult << imageresult_tmp
            end
          end
          @MsgID = params['MsgID']
          unless params['ToolCallResult'].nil?
            @ToolCallResult = ToolCallResult.new
            @ToolCallResult.deserialize(params['ToolCallResult'])
          end
          unless params['IntentDetectResult'].nil?
            @IntentDetectResult = IntentDetectResult.new
            @IntentDetectResult.deserialize(params['IntentDetectResult'])
          end
          unless params['UrlDetectResult'].nil?
            @UrlDetectResult = UrlDetectResult.new
            @UrlDetectResult.deserialize(params['UrlDetectResult'])
          end
        end
      end

      # 大模型安全按小时账单明细行
      class LLMHourBillDetailItem < TencentCloud::Common::AbstractModel
        # @param TimeRange: 小时区间，如00:00-01:00
        # @type TimeRange: String
        # @param PromptAttackUsage: 提示词攻击防护计量值（token）
        # @type PromptAttackUsage: Integer
        # @param ContentTextUsage: 内容合规检测（文本）计量值（token）
        # @type ContentTextUsage: Integer
        # @param ContentImageUsage: 内容合规检测（图片）计量值（张）
        # @type ContentImageUsage: Integer
        # @param SensitiveDataUsage: 敏感数据检测计量值（token）
        # @type SensitiveDataUsage: Integer
        # @param PromptAttackFee: 该小时提示词攻击防护费用（元）
        # @type PromptAttackFee: String
        # @param ContentTextFee: 该小时内容合规检测（文本）费用（元）
        # @type ContentTextFee: String
        # @param ContentImageFee: 该小时内容合规检测（图片）费用（元）
        # @type ContentImageFee: String
        # @param SensitiveDataFee: 该小时敏感数据检测费用（元）
        # @type SensitiveDataFee: String
        # @param TotalFee: 该小时账单总额（元，净费用）
        # @type TotalFee: String

        attr_accessor :TimeRange, :PromptAttackUsage, :ContentTextUsage, :ContentImageUsage, :SensitiveDataUsage, :PromptAttackFee, :ContentTextFee, :ContentImageFee, :SensitiveDataFee, :TotalFee

        def initialize(timerange=nil, promptattackusage=nil, contenttextusage=nil, contentimageusage=nil, sensitivedatausage=nil, promptattackfee=nil, contenttextfee=nil, contentimagefee=nil, sensitivedatafee=nil, totalfee=nil)
          @TimeRange = timerange
          @PromptAttackUsage = promptattackusage
          @ContentTextUsage = contenttextusage
          @ContentImageUsage = contentimageusage
          @SensitiveDataUsage = sensitivedatausage
          @PromptAttackFee = promptattackfee
          @ContentTextFee = contenttextfee
          @ContentImageFee = contentimagefee
          @SensitiveDataFee = sensitivedatafee
          @TotalFee = totalfee
        end

        def deserialize(params)
          @TimeRange = params['TimeRange']
          @PromptAttackUsage = params['PromptAttackUsage']
          @ContentTextUsage = params['ContentTextUsage']
          @ContentImageUsage = params['ContentImageUsage']
          @SensitiveDataUsage = params['SensitiveDataUsage']
          @PromptAttackFee = params['PromptAttackFee']
          @ContentTextFee = params['ContentTextFee']
          @ContentImageFee = params['ContentImageFee']
          @SensitiveDataFee = params['SensitiveDataFee']
          @TotalFee = params['TotalFee']
        end
      end

      # 大模型安全按小时账单趋势数据点
      class LLMHourBillTrendItem < TencentCloud::Common::AbstractModel
        # @param Hour: 小时，取值00到23
        # @type Hour: String
        # @param Fee: 该小时账单总额（元，净费用）
        # @type Fee: String

        attr_accessor :Hour, :Fee

        def initialize(hour=nil, fee=nil)
          @Hour = hour
          @Fee = fee
        end

        def deserialize(params)
          @Hour = params['Hour']
          @Fee = params['Fee']
        end
      end

      # 近7天图片送检趋势的单日数据点
      class LLMImageTrendItem < TencentCloud::Common::AbstractModel
        # @param DayTime: <p>YYYYMMDD 格式日期</p>
        # @type DayTime: String
        # @param ImageUsage: <p>当日图片送检量（单位：张）</p>
        # @type ImageUsage: Integer

        attr_accessor :DayTime, :ImageUsage

        def initialize(daytime=nil, imageusage=nil)
          @DayTime = daytime
          @ImageUsage = imageusage
        end

        def deserialize(params)
          @DayTime = params['DayTime']
          @ImageUsage = params['ImageUsage']
        end
      end

      # LLM waf 自定义词库实体
      class LLMKeywordLibrary < TencentCloud::Common::AbstractModel
        # @param Name: 词库名
        # @type Name: String
        # @param Description: 词库描述
        # @type Description: String
        # @param Type: 词库类型，custom 或 builtin
        # @type Type: String
        # @param Keywords: 关键词列表
        # @type Keywords: Array
        # @param RuleId: 词库规则 id
        # @type RuleId: String
        # @param ReferencedRules: 被引用的规则 id 列表
        # @type ReferencedRules: Array
        # @param UpdateTime: 更新时间
        # @type UpdateTime: Integer
        # @param Category: 词库类别：black-黑库(默认)，white-白库；空值按黑库处理
        # @type Category: String

        attr_accessor :Name, :Description, :Type, :Keywords, :RuleId, :ReferencedRules, :UpdateTime, :Category

        def initialize(name=nil, description=nil, type=nil, keywords=nil, ruleid=nil, referencedrules=nil, updatetime=nil, category=nil)
          @Name = name
          @Description = description
          @Type = type
          @Keywords = keywords
          @RuleId = ruleid
          @ReferencedRules = referencedrules
          @UpdateTime = updatetime
          @Category = category
        end

        def deserialize(params)
          @Name = params['Name']
          @Description = params['Description']
          @Type = params['Type']
          @Keywords = params['Keywords']
          @RuleId = params['RuleId']
          @ReferencedRules = params['ReferencedRules']
          @UpdateTime = params['UpdateTime']
          @Category = params['Category']
        end
      end

      # 有效预付费大模型安全包信息
      class LLMMonPkg < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源id
        # @type ResourceIds: String
        # @param Status: 状态，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Region: 地域
        # @type Region: Integer
        # @param BeginTime: 开始时间
        # @type BeginTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param InquireKey: 计费项
        # @type InquireKey: String
        # @param RenewFlag: 预付费大模型安全续费标识
        # 0 手动续费；1自动续费；2 到期不续
        # @type RenewFlag: Integer
        # @param UseToken: 大模型安全Token使用量
        # @type UseToken: Integer
        # @param InstanceId: 实例id
        # @type InstanceId: String

        attr_accessor :ResourceIds, :Status, :Region, :BeginTime, :EndTime, :InquireKey, :RenewFlag, :UseToken, :InstanceId

        def initialize(resourceids=nil, status=nil, region=nil, begintime=nil, endtime=nil, inquirekey=nil, renewflag=nil, usetoken=nil, instanceid=nil)
          @ResourceIds = resourceids
          @Status = status
          @Region = region
          @BeginTime = begintime
          @EndTime = endtime
          @InquireKey = inquirekey
          @RenewFlag = renewflag
          @UseToken = usetoken
          @InstanceId = instanceid
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @Status = params['Status']
          @Region = params['Region']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @InquireKey = params['InquireKey']
          @RenewFlag = params['RenewFlag']
          @UseToken = params['UseToken']
          @InstanceId = params['InstanceId']
        end
      end

      # 大模型Rule生效条件
      class LLMOptionsItem < TencentCloud::Common::AbstractModel
        # @param Key: 键
        # @type Key: String
        # @param Op: 操作符
        # @type Op: String
        # @param Value: 值
        # @type Value: Array
        # @param Name: Header参数值时使用
        # @type Name: String
        # @param Areas: 区域选择
        # @type Areas: Array

        attr_accessor :Key, :Op, :Value, :Name, :Areas

        def initialize(key=nil, op=nil, value=nil, name=nil, areas=nil)
          @Key = key
          @Op = op
          @Value = value
          @Name = name
          @Areas = areas
        end

        def deserialize(params)
          @Key = params['Key']
          @Op = params['Op']
          @Value = params['Value']
          @Name = params['Name']
          unless params['Areas'].nil?
            @Areas = []
            params['Areas'].each do |i|
              area_tmp = Area.new
              area_tmp.deserialize(i)
              @Areas << area_tmp
            end
          end
        end
      end

      # 大模型安全「后付费」资源信息（数据源：tb_waf_llm_resource），与 DescribeInstances 的 InstanceDetail.LLMPkg 保持一致
      class LLMPkg < TencentCloud::Common::AbstractModel
        # @param ResourceIds: <p>资源id</p>
        # @type ResourceIds: String
        # @param Status: 状态，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Region: <p>地域</p>
        # @type Region: Integer
        # @param BeginTime: <p>开始时间</p>
        # @type BeginTime: String
        # @param EndTime: <p>结束时间</p>
        # @type EndTime: String
        # @param InquireNum: <p>申请数量</p>
        # @type InquireNum: Integer
        # @param InquireKey: <p>计费项标签，如 sv_wsm_waf_llm_prompt_attack</p>
        # @type InquireKey: String

        attr_accessor :ResourceIds, :Status, :Region, :BeginTime, :EndTime, :InquireNum, :InquireKey

        def initialize(resourceids=nil, status=nil, region=nil, begintime=nil, endtime=nil, inquirenum=nil, inquirekey=nil)
          @ResourceIds = resourceids
          @Status = status
          @Region = region
          @BeginTime = begintime
          @EndTime = endtime
          @InquireNum = inquirenum
          @InquireKey = inquirekey
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @Status = params['Status']
          @Region = params['Region']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @InquireNum = params['InquireNum']
          @InquireKey = params['InquireKey']
        end
      end

      # LLMRisks
      class LLMRisks < TencentCloud::Common::AbstractModel
        # @param Risks: 分数
        # @type Risks: Array

        attr_accessor :Risks

        def initialize(risks=nil)
          @Risks = risks
        end

        def deserialize(params)
          unless params['Risks'].nil?
            @Risks = []
            params['Risks'].each do |i|
              clawriskitem_tmp = ClawRiskItem.new
              clawriskitem_tmp.deserialize(i)
              @Risks << clawriskitem_tmp
            end
          end
        end
      end

      # sdk接入配置
      class LLMSdkAccessItem < TencentCloud::Common::AbstractModel
        # @param Domain: <p>服务id</p>
        # @type Domain: String
        # @param Name: <p>服务名称</p>
        # @type Name: String
        # @param Remark: <p>备注</p>
        # @type Remark: String
        # @param SdkSource: <p>SDK接入来源，可不填</p>
        # @type SdkSource: String
        # @param MainStatus: <p>总开关</p>
        # @type MainStatus: Boolean
        # @param LimitRuleStatus: <p>限速开关</p>
        # @type LimitRuleStatus: Boolean
        # @param ContentRuleStatus: <p>内容安全开关</p>
        # @type ContentRuleStatus: Boolean
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: Integer
        # @param UpdateTime: <p>修改时间</p>
        # @type UpdateTime: Integer
        # @param LimitRuleCount: <p>限流规则数量</p>
        # @type LimitRuleCount: Integer
        # @param ContentRuleCount: <p>内容安全规则数量</p>
        # @type ContentRuleCount: Integer
        # @param ToolCallStatus: <p>toolcall防护开关</p>
        # @type ToolCallStatus: Boolean
        # @param LLMProtectStatus: <p>llm推理防护开关</p>
        # @type LLMProtectStatus: Boolean
        # @param ContentComplianceStatus: <p>内容合规检测开关</p>
        # @type ContentComplianceStatus: Boolean
        # @param DLPStatus: <p>dlp防护开关</p>
        # @type DLPStatus: Boolean
        # @param SkillsStatus: <p>skills防护开关</p>
        # @type SkillsStatus: Boolean
        # @param IntentStatus: <p>意图识别检测开关</p>
        # @type IntentStatus: Boolean
        # @param UrlDetectStatus: <p>恶意URL检测开关</p>
        # @type UrlDetectStatus: Boolean
        # @param EffectiveRules: <p>生效规则数量</p>
        # @type EffectiveRules: Integer

        attr_accessor :Domain, :Name, :Remark, :SdkSource, :MainStatus, :LimitRuleStatus, :ContentRuleStatus, :CreateTime, :UpdateTime, :LimitRuleCount, :ContentRuleCount, :ToolCallStatus, :LLMProtectStatus, :ContentComplianceStatus, :DLPStatus, :SkillsStatus, :IntentStatus, :UrlDetectStatus, :EffectiveRules

        def initialize(domain=nil, name=nil, remark=nil, sdksource=nil, mainstatus=nil, limitrulestatus=nil, contentrulestatus=nil, createtime=nil, updatetime=nil, limitrulecount=nil, contentrulecount=nil, toolcallstatus=nil, llmprotectstatus=nil, contentcompliancestatus=nil, dlpstatus=nil, skillsstatus=nil, intentstatus=nil, urldetectstatus=nil, effectiverules=nil)
          @Domain = domain
          @Name = name
          @Remark = remark
          @SdkSource = sdksource
          @MainStatus = mainstatus
          @LimitRuleStatus = limitrulestatus
          @ContentRuleStatus = contentrulestatus
          @CreateTime = createtime
          @UpdateTime = updatetime
          @LimitRuleCount = limitrulecount
          @ContentRuleCount = contentrulecount
          @ToolCallStatus = toolcallstatus
          @LLMProtectStatus = llmprotectstatus
          @ContentComplianceStatus = contentcompliancestatus
          @DLPStatus = dlpstatus
          @SkillsStatus = skillsstatus
          @IntentStatus = intentstatus
          @UrlDetectStatus = urldetectstatus
          @EffectiveRules = effectiverules
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Name = params['Name']
          @Remark = params['Remark']
          @SdkSource = params['SdkSource']
          @MainStatus = params['MainStatus']
          @LimitRuleStatus = params['LimitRuleStatus']
          @ContentRuleStatus = params['ContentRuleStatus']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @LimitRuleCount = params['LimitRuleCount']
          @ContentRuleCount = params['ContentRuleCount']
          @ToolCallStatus = params['ToolCallStatus']
          @LLMProtectStatus = params['LLMProtectStatus']
          @ContentComplianceStatus = params['ContentComplianceStatus']
          @DLPStatus = params['DLPStatus']
          @SkillsStatus = params['SkillsStatus']
          @IntentStatus = params['IntentStatus']
          @UrlDetectStatus = params['UrlDetectStatus']
          @EffectiveRules = params['EffectiveRules']
        end
      end

      # 涉敏信息结果结构体
      class LLMSensitiveValueLevel < TencentCloud::Common::AbstractModel
        # @param Label: 敏感数据标签，如政治、色情
        # @type Label: String
        # @param Level: 敏感数据等级，250,300，400分别代表超严格、严格、标准等级
        # @type Level: Integer

        attr_accessor :Label, :Level

        def initialize(label=nil, level=nil)
          @Label = label
          @Level = level
        end

        def deserialize(params)
          @Label = params['Label']
          @Level = params['Level']
        end
      end

      # 近7天token总量趋势的单日数据点
      class LLMTokenTrendItem < TencentCloud::Common::AbstractModel
        # @param DayTime: <p>YYYYMMDD 格式日期</p>
        # @type DayTime: String
        # @param TokenUsage: <p>当日token总用量</p>
        # @type TokenUsage: Integer

        attr_accessor :DayTime, :TokenUsage

        def initialize(daytime=nil, tokenusage=nil)
          @DayTime = daytime
          @TokenUsage = tokenusage
        end

        def deserialize(params)
          @DayTime = params['DayTime']
          @TokenUsage = params['TokenUsage']
        end
      end

      # LLM实例当天4个计费模块的token消耗量及近7天趋势（均为实例维度）
      class LLMTokenUsage < TencentCloud::Common::AbstractModel
        # @param PromptUsage: <p>今日提示词攻击防护 token 消耗量</p>
        # @type PromptUsage: Integer
        # @param ContentTextUsage: <p>今日内容安全文本检测 token 消耗量</p>
        # @type ContentTextUsage: Integer
        # @param SensitiveDataUsage: <p>今日敏感数据检测 token 消耗量</p>
        # @type SensitiveDataUsage: Integer
        # @param ContentImageUsage: <p>今日图片送检量（单位：张）</p>
        # @type ContentImageUsage: Integer
        # @param TokenTrend: <p>该实例近7天token总量趋势（按天，缺失日期补0）</p>
        # @type TokenTrend: Array
        # @param ImageTrend: <p>该实例近7天图片送检趋势（按天，缺失日期补0）</p>
        # @type ImageTrend: Array

        attr_accessor :PromptUsage, :ContentTextUsage, :SensitiveDataUsage, :ContentImageUsage, :TokenTrend, :ImageTrend

        def initialize(promptusage=nil, contenttextusage=nil, sensitivedatausage=nil, contentimageusage=nil, tokentrend=nil, imagetrend=nil)
          @PromptUsage = promptusage
          @ContentTextUsage = contenttextusage
          @SensitiveDataUsage = sensitivedatausage
          @ContentImageUsage = contentimageusage
          @TokenTrend = tokentrend
          @ImageTrend = imagetrend
        end

        def deserialize(params)
          @PromptUsage = params['PromptUsage']
          @ContentTextUsage = params['ContentTextUsage']
          @SensitiveDataUsage = params['SensitiveDataUsage']
          @ContentImageUsage = params['ContentImageUsage']
          unless params['TokenTrend'].nil?
            @TokenTrend = []
            params['TokenTrend'].each do |i|
              llmtokentrenditem_tmp = LLMTokenTrendItem.new
              llmtokentrenditem_tmp.deserialize(i)
              @TokenTrend << llmtokentrenditem_tmp
            end
          end
          unless params['ImageTrend'].nil?
            @ImageTrend = []
            params['ImageTrend'].each do |i|
              llmimagetrenditem_tmp = LLMImageTrendItem.new
              llmimagetrenditem_tmp.deserialize(i)
              @ImageTrend << llmimagetrenditem_tmp
            end
          end
        end
      end

      # 限流Header数据结构
      class LimitHeader < TencentCloud::Common::AbstractModel
        # @param Key: key
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Value: value
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: String
        # @param Type: 匹配方式，支持EXACT(等于), REGEX（正则） , IN（属于） , NOT_IN（不属于）, CONTAINS（包含）, NOT_CONTAINS（不包含）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String

        attr_accessor :Key, :Value, :Type

        def initialize(key=nil, value=nil, type=nil)
          @Key = key
          @Value = value
          @Type = type
        end

        def deserialize(params)
          @Key = params['Key']
          @Value = params['Value']
          @Type = params['Type']
        end
      end

      # 限流Header参数名
      class LimitHeaderName < TencentCloud::Common::AbstractModel
        # @param ParamsName: 参数名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParamsName: String
        # @param Type: 操作符号,支持REGEX(正则),IN(属于),NOT_IN(不属于), EACH(每个参数值)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String

        attr_accessor :ParamsName, :Type

        def initialize(paramsname=nil, type=nil)
          @ParamsName = paramsname
          @Type = type
        end

        def deserialize(params)
          @ParamsName = params['ParamsName']
          @Type = params['Type']
        end
      end

      # 限流方法数据结构
      class LimitMethod < TencentCloud::Common::AbstractModel
        # @param Method: 需要限流的请求方式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Method: String
        # @param Type: 匹配方式，支持EXACT(等于), REGEX（正则） , IN（属于） , NOT_IN（不属于）, CONTAINS（包含）, NOT_CONTAINS（不包含）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String

        attr_accessor :Method, :Type

        def initialize(method=nil, type=nil)
          @Method = method
          @Type = type
        end

        def deserialize(params)
          @Method = params['Method']
          @Type = params['Type']
        end
      end

      # 限流Path
      class LimitPath < TencentCloud::Common::AbstractModel
        # @param Path: 限流路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Path: String
        # @param Type: 匹配方式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String

        attr_accessor :Path, :Type

        def initialize(path=nil, type=nil)
          @Path = path
          @Type = type
        end

        def deserialize(params)
          @Path = params['Path']
          @Type = params['Type']
        end
      end

      # 自研版限流规则数据结构
      class LimitRuleV2 < TencentCloud::Common::AbstractModel
        # @param LimitRuleID: 规则ID
        # @type LimitRuleID: Integer
        # @param Name: 规则名
        # @type Name: String
        # @param Priority: 优先级
        # @type Priority: Integer
        # @param Status: 规则开关，0表示关闭，1表示开启
        # @type Status: Integer
        # @param TsVersion: 时间戳
        # @type TsVersion: Integer
        # @param LimitObject: 限流对象，API或Domain
        # @type LimitObject: String
        # @param LimitMethod: 限流方法名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LimitMethod: :class:`Tencentcloud::Waf.v20180125.models.LimitMethod`
        # @param LimitPaths: 路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LimitPaths: :class:`Tencentcloud::Waf.v20180125.models.LimitPath`
        # @param LimitHeaders: Header参数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LimitHeaders: Array
        # @param LimitWindow: 限流窗口
        # @type LimitWindow: :class:`Tencentcloud::Waf.v20180125.models.LimitWindow`
        # @param LimitStrategy: 限流策略，0:观察,1:拦截，2:人机
        # @type LimitStrategy: Integer
        # @param LimitHeaderName: Header参数名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LimitHeaderName: :class:`Tencentcloud::Waf.v20180125.models.LimitHeaderName`
        # @param GetParamsName: Get参数名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GetParamsName: :class:`Tencentcloud::Waf.v20180125.models.MatchOption`
        # @param GetParamsValue: Get参数值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GetParamsValue: :class:`Tencentcloud::Waf.v20180125.models.MatchOption`
        # @param PostParamsName: Post参数名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PostParamsName: :class:`Tencentcloud::Waf.v20180125.models.MatchOption`
        # @param PostParamsValue: Post参数值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PostParamsValue: :class:`Tencentcloud::Waf.v20180125.models.MatchOption`
        # @param IpLocation: Ip属地
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IpLocation: :class:`Tencentcloud::Waf.v20180125.models.MatchOption`
        # @param RedirectInfo: 重定向信息，当LimitStrategy为2时，此字段不为空
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RedirectInfo: :class:`Tencentcloud::Waf.v20180125.models.RedirectInfo`
        # @param BlockPage: 拦截页面，0表示429，否则为BlockPageID
        # @type BlockPage: Integer
        # @param ObjectSrc: 限流对象来源，0：手动填写，1：API资产
        # @type ObjectSrc: Integer
        # @param QuotaShare: 是否共享配额，只有当对象为URL时有效，false表示URL独享配额，true表示所有URL共享配额
        # @type QuotaShare: Boolean
        # @param PathsOption: 路径选项,可配置每个路径的请求方法
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PathsOption: Array
        # @param Order: 574新增需求，限流执行顺序，0：默认情况，限流优先，1：安全防护优先
        # @type Order: Integer
        # @param MatchConditions: 统一匹配条件列表，复用ACL自定义策略结构，条件数量上限10条
        # @type MatchConditions: Array
        # @param ConditionLogic: 条件间逻辑：and(默认)/or
        # @type ConditionLogic: String

        attr_accessor :LimitRuleID, :Name, :Priority, :Status, :TsVersion, :LimitObject, :LimitMethod, :LimitPaths, :LimitHeaders, :LimitWindow, :LimitStrategy, :LimitHeaderName, :GetParamsName, :GetParamsValue, :PostParamsName, :PostParamsValue, :IpLocation, :RedirectInfo, :BlockPage, :ObjectSrc, :QuotaShare, :PathsOption, :Order, :MatchConditions, :ConditionLogic

        def initialize(limitruleid=nil, name=nil, priority=nil, status=nil, tsversion=nil, limitobject=nil, limitmethod=nil, limitpaths=nil, limitheaders=nil, limitwindow=nil, limitstrategy=nil, limitheadername=nil, getparamsname=nil, getparamsvalue=nil, postparamsname=nil, postparamsvalue=nil, iplocation=nil, redirectinfo=nil, blockpage=nil, objectsrc=nil, quotashare=nil, pathsoption=nil, order=nil, matchconditions=nil, conditionlogic=nil)
          @LimitRuleID = limitruleid
          @Name = name
          @Priority = priority
          @Status = status
          @TsVersion = tsversion
          @LimitObject = limitobject
          @LimitMethod = limitmethod
          @LimitPaths = limitpaths
          @LimitHeaders = limitheaders
          @LimitWindow = limitwindow
          @LimitStrategy = limitstrategy
          @LimitHeaderName = limitheadername
          @GetParamsName = getparamsname
          @GetParamsValue = getparamsvalue
          @PostParamsName = postparamsname
          @PostParamsValue = postparamsvalue
          @IpLocation = iplocation
          @RedirectInfo = redirectinfo
          @BlockPage = blockpage
          @ObjectSrc = objectsrc
          @QuotaShare = quotashare
          @PathsOption = pathsoption
          @Order = order
          @MatchConditions = matchconditions
          @ConditionLogic = conditionlogic
        end

        def deserialize(params)
          @LimitRuleID = params['LimitRuleID']
          @Name = params['Name']
          @Priority = params['Priority']
          @Status = params['Status']
          @TsVersion = params['TsVersion']
          @LimitObject = params['LimitObject']
          unless params['LimitMethod'].nil?
            @LimitMethod = LimitMethod.new
            @LimitMethod.deserialize(params['LimitMethod'])
          end
          unless params['LimitPaths'].nil?
            @LimitPaths = LimitPath.new
            @LimitPaths.deserialize(params['LimitPaths'])
          end
          unless params['LimitHeaders'].nil?
            @LimitHeaders = []
            params['LimitHeaders'].each do |i|
              limitheader_tmp = LimitHeader.new
              limitheader_tmp.deserialize(i)
              @LimitHeaders << limitheader_tmp
            end
          end
          unless params['LimitWindow'].nil?
            @LimitWindow = LimitWindow.new
            @LimitWindow.deserialize(params['LimitWindow'])
          end
          @LimitStrategy = params['LimitStrategy']
          unless params['LimitHeaderName'].nil?
            @LimitHeaderName = LimitHeaderName.new
            @LimitHeaderName.deserialize(params['LimitHeaderName'])
          end
          unless params['GetParamsName'].nil?
            @GetParamsName = MatchOption.new
            @GetParamsName.deserialize(params['GetParamsName'])
          end
          unless params['GetParamsValue'].nil?
            @GetParamsValue = MatchOption.new
            @GetParamsValue.deserialize(params['GetParamsValue'])
          end
          unless params['PostParamsName'].nil?
            @PostParamsName = MatchOption.new
            @PostParamsName.deserialize(params['PostParamsName'])
          end
          unless params['PostParamsValue'].nil?
            @PostParamsValue = MatchOption.new
            @PostParamsValue.deserialize(params['PostParamsValue'])
          end
          unless params['IpLocation'].nil?
            @IpLocation = MatchOption.new
            @IpLocation.deserialize(params['IpLocation'])
          end
          unless params['RedirectInfo'].nil?
            @RedirectInfo = RedirectInfo.new
            @RedirectInfo.deserialize(params['RedirectInfo'])
          end
          @BlockPage = params['BlockPage']
          @ObjectSrc = params['ObjectSrc']
          @QuotaShare = params['QuotaShare']
          unless params['PathsOption'].nil?
            @PathsOption = []
            params['PathsOption'].each do |i|
              pathitem_tmp = PathItem.new
              pathitem_tmp.deserialize(i)
              @PathsOption << pathitem_tmp
            end
          end
          @Order = params['Order']
          unless params['MatchConditions'].nil?
            @MatchConditions = []
            params['MatchConditions'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @MatchConditions << strategy_tmp
            end
          end
          @ConditionLogic = params['ConditionLogic']
        end
      end

      # 限流窗口大小
      class LimitWindow < TencentCloud::Common::AbstractModel
        # @param Second: 每秒允许通过的最大请求数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Second: Integer
        # @param Minute: 每分钟允许通过的最大请求数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Minute: Integer
        # @param Hour: 每小时允许通过的最大请求数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Hour: Integer
        # @param QuotaShare: 是否共享配额，只有当对象为URL时有效，false表示URL独享配额，true表示所有URL共享配额
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QuotaShare: Boolean

        attr_accessor :Second, :Minute, :Hour, :QuotaShare

        def initialize(second=nil, minute=nil, hour=nil, quotashare=nil)
          @Second = second
          @Minute = minute
          @Hour = hour
          @QuotaShare = quotashare
        end

        def deserialize(params)
          @Second = params['Second']
          @Minute = params['Minute']
          @Hour = params['Hour']
          @QuotaShare = params['QuotaShare']
        end
      end

      # 负载均衡的监听器
      class LoadBalancer < TencentCloud::Common::AbstractModel
        # @param LoadBalancerId: <p>负载均衡LD的ID</p>
        # @type LoadBalancerId: String
        # @param LoadBalancerName: <p>负载均衡LD的名称</p>
        # @type LoadBalancerName: String
        # @param ListenerId: <p>负载均衡监听器的ID</p>
        # @type ListenerId: String
        # @param ListenerName: <p>负载均衡监听器的名称</p>
        # @type ListenerName: String
        # @param Vport: <p>负载均衡实例的端口</p>
        # @type Vport: Integer
        # @param Region: <p>负载均衡LD的地域<br>与 ApRegion 表达同一含义、格式不同。本字段为地域缩写；入参与 ApRegion 同时传入时以 ApRegion 为准</p>
        # @type Region: String
        # @param Protocol: <p>监听器协议，http、https</p>
        # @type Protocol: String
        # @param Zone: <p>负载均衡监听器所在的zone</p>
        # @type Zone: String
        # @param ApRegion: <p>负载均衡实例所在地域，腾讯云标准地域格式<br>参数格式：形如 ap-guangzhou<br>与 Region 表达同一含义、格式不同。监听器恒为单地域，数组长度恒为 0 或 1<br>入参可选；与 Region 同时传入时以本字段为准；取值不在枚举范围内时返回 UnsupportedRegion<br>出参在可识别时填充，无法识别时为空数组<br>枚举值：<br>ap-guangzhou：广州<br>ap-shanghai：上海<br>ap-beijing：北京<br>ap-chengdu：成都<br>ap-chongqing：重庆<br>ap-hongkong：中国香港<br>ap-nanjing：南京<br>ap-tianjin：天津<br>ap-shenzhen：深圳<br>ap-qingyuan：清远<br>ap-guangzhou-open：广州Open<br>ap-shenzhen-fsi：深圳金融<br>ap-beijing-fsi：北京金融<br>ap-shanghai-fsi：上海金融<br>ap-hangzhou-ec：杭州<br>ap-fuzhou-ec：福州<br>ap-jinan-ec：济南<br>ap-wuhan-ec：武汉<br>ap-changsha-ec：长沙<br>ap-hefei-ec：合肥<br>ap-shenyang-ec：沈阳<br>ap-xian-ec：西安<br>ap-xibei-ec：西北<br>ap-shijiazhuang-ec：石家庄<br>ap-zhengzhou-ec：郑州<br>ap-qingyuan-xinan：清远信安<br>ap-shanghai-adc：上海ADC<br>ap-shanghai-wxp-ops：上海无线城市运营<br>ap-singapore：新加坡<br>ap-seoul：首尔<br>ap-tokyo：东京<br>ap-osaka：大阪<br>ap-mumbai：孟买<br>ap-bangkok：曼谷<br>ap-jakarta：雅加达<br>ap-taipei：台北<br>ap-johorbahru：柔佛巴鲁<br>eu-frankfurt：法兰克福<br>eu-moscow：莫斯科<br>na-ashburn：弗吉尼亚<br>na-siliconvalley：硅谷<br>na-toronto：多伦多<br>sa-saopaulo：圣保罗<br>me-saudi-arabia：沙特阿拉伯</p>
        # @type ApRegion: Array
        # @param Vip: <p>负载均衡实例的IP。域名化CLB VIP可填空。</p>
        # @type Vip: String
        # @param NumericalVpcId: <p>负载均衡的VPCID，公网为-1，内网按实际填写</p>
        # @type NumericalVpcId: Integer
        # @param LoadBalancerType: <p>负载均衡的网络类型。OPEN： 公网 INTERNAL ：内网</p>
        # @type LoadBalancerType: String
        # @param LoadBalancerDomain: <p>负载均衡的域名</p>
        # @type LoadBalancerDomain: String
        # @param MemberAppId: <p>监听器所属成员id</p>
        # @type MemberAppId: Integer
        # @param MemberUin: <p>监听器所属成员的uin</p>
        # @type MemberUin: String

        attr_accessor :LoadBalancerId, :LoadBalancerName, :ListenerId, :ListenerName, :Vport, :Region, :Protocol, :Zone, :ApRegion, :Vip, :NumericalVpcId, :LoadBalancerType, :LoadBalancerDomain, :MemberAppId, :MemberUin

        def initialize(loadbalancerid=nil, loadbalancername=nil, listenerid=nil, listenername=nil, vport=nil, region=nil, protocol=nil, zone=nil, apregion=nil, vip=nil, numericalvpcid=nil, loadbalancertype=nil, loadbalancerdomain=nil, memberappid=nil, memberuin=nil)
          @LoadBalancerId = loadbalancerid
          @LoadBalancerName = loadbalancername
          @ListenerId = listenerid
          @ListenerName = listenername
          @Vport = vport
          @Region = region
          @Protocol = protocol
          @Zone = zone
          @ApRegion = apregion
          @Vip = vip
          @NumericalVpcId = numericalvpcid
          @LoadBalancerType = loadbalancertype
          @LoadBalancerDomain = loadbalancerdomain
          @MemberAppId = memberappid
          @MemberUin = memberuin
        end

        def deserialize(params)
          @LoadBalancerId = params['LoadBalancerId']
          @LoadBalancerName = params['LoadBalancerName']
          @ListenerId = params['ListenerId']
          @ListenerName = params['ListenerName']
          @Vport = params['Vport']
          @Region = params['Region']
          @Protocol = params['Protocol']
          @Zone = params['Zone']
          @ApRegion = params['ApRegion']
          @Vip = params['Vip']
          @NumericalVpcId = params['NumericalVpcId']
          @LoadBalancerType = params['LoadBalancerType']
          @LoadBalancerDomain = params['LoadBalancerDomain']
          @MemberAppId = params['MemberAppId']
          @MemberUin = params['MemberUin']
        end
      end

      # 负载均衡器
      class LoadBalancerPackageNew < TencentCloud::Common::AbstractModel
        # @param ListenerId: 监听id
        # @type ListenerId: String
        # @param ListenerName: 监听名
        # @type ListenerName: String
        # @param LoadBalancerId: 负载均衡id
        # @type LoadBalancerId: String
        # @param LoadBalancerName: 负载均衡名
        # @type LoadBalancerName: String
        # @param Protocol: 协议
        # @type Protocol: String
        # @param Region: 地区
        #     "多伦多": "ca",
        #     "广州": "gz",
        #     "成都": "cd",
        #     "福州": "fzec",
        #     "深圳": "szx",
        #     "印度": "in",
        #     "济南": "jnec",
        #     "重庆": "cq",
        #     "天津": "tsn",
        #     "欧洲东北": "ru",
        #     "南京": "nj",
        #     "美国硅谷": "usw",
        #     "泰国": "th",
        #     "广州Open": "gzopen",
        #     "深圳金融": "szjr",
        #     "法兰克福": "de",
        #     "日本": "jp",
        #     "弗吉尼亚": "use",
        #     "北京": "bj",
        #     "中国香港": "hk",
        #     "杭州": "hzec",
        #     "北京金融": "bjjr",
        #     "上海金融": "shjr",
        #     "台北": "tpe",
        #     "首尔": "kr",
        #     "上海": "sh",
        #     "新加坡": "sg",
        #     "清远": "qy",
        #     "雅加达": "jkt"
        # 与 ApRegion 表达同一含义、格式不同：本字段为地域缩写，ApRegion 为腾讯云标准 ap-xxx 格式
        # @type Region: String
        # @param Vip: 接入IP
        # @type Vip: String
        # @param Vport: 接入端口
        # @type Vport: Integer
        # @param Zone: 地域
        # @type Zone: String
        # @param NumericalVpcId: VPCID
        # @type NumericalVpcId: Integer
        # @param LoadBalancerType: CLB类型
        # @type LoadBalancerType: String
        # @param ApRegion: 负载均衡实例所在地域，腾讯云标准地域格式
        # 参数格式：形如 ap-guangzhou
        # 与 Region 表达同一含义、格式不同。监听器恒为单地域，数组长度恒为 0 或 1
        # 出参在可识别时填充，无法识别时为空数组
        # 枚举值：
        # ap-guangzhou：广州
        # ap-shanghai：上海
        # ap-beijing：北京
        # ap-chengdu：成都
        # ap-chongqing：重庆
        # ap-hongkong：中国香港
        # ap-nanjing：南京
        # ap-tianjin：天津
        # ap-shenzhen：深圳
        # ap-qingyuan：清远
        # ap-guangzhou-open：广州Open
        # ap-shenzhen-fsi：深圳金融
        # ap-beijing-fsi：北京金融
        # ap-shanghai-fsi：上海金融
        # ap-hangzhou-ec：杭州
        # ap-fuzhou-ec：福州
        # ap-jinan-ec：济南
        # ap-wuhan-ec：武汉
        # ap-changsha-ec：长沙
        # ap-hefei-ec：合肥
        # ap-shenyang-ec：沈阳
        # ap-xian-ec：西安
        # ap-xibei-ec：西北
        # ap-shijiazhuang-ec：石家庄
        # ap-zhengzhou-ec：郑州
        # ap-qingyuan-xinan：清远信安
        # ap-shanghai-adc：上海ADC
        # ap-shanghai-wxp-ops：上海无线城市运营
        # ap-singapore：新加坡
        # ap-seoul：首尔
        # ap-tokyo：东京
        # ap-osaka：大阪
        # ap-mumbai：孟买
        # ap-bangkok：曼谷
        # ap-jakarta：雅加达
        # ap-taipei：台北
        # ap-johorbahru：柔佛巴鲁
        # eu-frankfurt：法兰克福
        # eu-moscow：莫斯科
        # na-ashburn：弗吉尼亚
        # na-siliconvalley：硅谷
        # na-toronto：多伦多
        # sa-saopaulo：圣保罗
        # me-saudi-arabia：沙特阿拉伯
        # @type ApRegion: Array
        # @param LoadBalancerDomain: 负载均衡器的域名
        # @type LoadBalancerDomain: String
        # @param MemberAppId: 监听器所属appid
        # @type MemberAppId: Integer
        # @param MemberUin: 监听器自身所属uin
        # @type MemberUin: String
        # @param Appid: 监听器被接入的waf账号
        # @type Appid: Integer
        # @param MemberNickName: 集团账号昵称
        # @type MemberNickName: String

        attr_accessor :ListenerId, :ListenerName, :LoadBalancerId, :LoadBalancerName, :Protocol, :Region, :Vip, :Vport, :Zone, :NumericalVpcId, :LoadBalancerType, :ApRegion, :LoadBalancerDomain, :MemberAppId, :MemberUin, :Appid, :MemberNickName

        def initialize(listenerid=nil, listenername=nil, loadbalancerid=nil, loadbalancername=nil, protocol=nil, region=nil, vip=nil, vport=nil, zone=nil, numericalvpcid=nil, loadbalancertype=nil, apregion=nil, loadbalancerdomain=nil, memberappid=nil, memberuin=nil, appid=nil, membernickname=nil)
          @ListenerId = listenerid
          @ListenerName = listenername
          @LoadBalancerId = loadbalancerid
          @LoadBalancerName = loadbalancername
          @Protocol = protocol
          @Region = region
          @Vip = vip
          @Vport = vport
          @Zone = zone
          @NumericalVpcId = numericalvpcid
          @LoadBalancerType = loadbalancertype
          @ApRegion = apregion
          @LoadBalancerDomain = loadbalancerdomain
          @MemberAppId = memberappid
          @MemberUin = memberuin
          @Appid = appid
          @MemberNickName = membernickname
        end

        def deserialize(params)
          @ListenerId = params['ListenerId']
          @ListenerName = params['ListenerName']
          @LoadBalancerId = params['LoadBalancerId']
          @LoadBalancerName = params['LoadBalancerName']
          @Protocol = params['Protocol']
          @Region = params['Region']
          @Vip = params['Vip']
          @Vport = params['Vport']
          @Zone = params['Zone']
          @NumericalVpcId = params['NumericalVpcId']
          @LoadBalancerType = params['LoadBalancerType']
          @ApRegion = params['ApRegion']
          @LoadBalancerDomain = params['LoadBalancerDomain']
          @MemberAppId = params['MemberAppId']
          @MemberUin = params['MemberUin']
          @Appid = params['Appid']
          @MemberNickName = params['MemberNickName']
        end
      end

      # 攻击日志统计详情
      class LogHistogramInfo < TencentCloud::Common::AbstractModel
        # @param Count: 日志条数
        # @type Count: Integer
        # @param TimeStamp: 时间戳
        # @type TimeStamp: Integer

        attr_accessor :Count, :TimeStamp

        def initialize(count=nil, timestamp=nil)
          @Count = count
          @TimeStamp = timestamp
        end

        def deserialize(params)
          @Count = params['Count']
          @TimeStamp = params['TimeStamp']
        end
      end

      # 日志结果信息
      class LogInfo < TencentCloud::Common::AbstractModel
        # @param Time: 日志时间，单位ms
        # @type Time: Integer
        # @param TopicId: 日志主题ID
        # @type TopicId: String
        # @param TopicName: 日志主题名称
        # @type TopicName: String
        # @param Source: 日志来源IP
        # @type Source: String
        # @param FileName: 日志文件名称
        # @type FileName: String
        # @param PkgId: 日志上报请求包的ID
        # @type PkgId: String
        # @param PkgLogId: 请求包内日志的ID
        # @type PkgLogId: String
        # @param LogJson: 日志内容的Json序列化字符串
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogJson: String
        # @param HostName: 日志来源主机名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HostName: String
        # @param RawLog: 原始日志(仅在日志创建索引异常时有值)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RawLog: String
        # @param IndexStatus: 日志创建索引异常原因(仅在日志创建索引异常时有值)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexStatus: String

        attr_accessor :Time, :TopicId, :TopicName, :Source, :FileName, :PkgId, :PkgLogId, :LogJson, :HostName, :RawLog, :IndexStatus

        def initialize(time=nil, topicid=nil, topicname=nil, source=nil, filename=nil, pkgid=nil, pkglogid=nil, logjson=nil, hostname=nil, rawlog=nil, indexstatus=nil)
          @Time = time
          @TopicId = topicid
          @TopicName = topicname
          @Source = source
          @FileName = filename
          @PkgId = pkgid
          @PkgLogId = pkglogid
          @LogJson = logjson
          @HostName = hostname
          @RawLog = rawlog
          @IndexStatus = indexstatus
        end

        def deserialize(params)
          @Time = params['Time']
          @TopicId = params['TopicId']
          @TopicName = params['TopicName']
          @Source = params['Source']
          @FileName = params['FileName']
          @PkgId = params['PkgId']
          @PkgLogId = params['PkgLogId']
          @LogJson = params['LogJson']
          @HostName = params['HostName']
          @RawLog = params['RawLog']
          @IndexStatus = params['IndexStatus']
        end
      end

      # 日志中的KV对
      class LogItem < TencentCloud::Common::AbstractModel
        # @param Key: 日志Key
        # @type Key: String
        # @param Value: 日志Value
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

      # LogItem的数组
      class LogItems < TencentCloud::Common::AbstractModel
        # @param Data: 分析结果返回的KV数据对
        # @type Data: Array

        attr_accessor :Data

        def initialize(data=nil)
          @Data = data
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              logitem_tmp = LogItem.new
              logitem_tmp.deserialize(i)
              @Data << logitem_tmp
            end
          end
        end
      end

      # 重保防护资源信息
      class MajorEventsPkg < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源id
        # @type ResourceIds: String
        # @param Status: 状态，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Region: 地域
        # @type Region: Integer
        # @param BeginTime: 开始时间
        # @type BeginTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param InquireNum: 申请数量
        # @type InquireNum: Integer
        # @param UsedNum: 使用数量
        # @type UsedNum: Integer
        # @param RenewFlag: 续费标识，0表示手动续费，1表示自动续费，2表示到期不续
        # @type RenewFlag: Integer
        # @param BillingItem: 计费项
        # @type BillingItem: String
        # @param HWState: 护网包状态
        # @type HWState: Integer

        attr_accessor :ResourceIds, :Status, :Region, :BeginTime, :EndTime, :InquireNum, :UsedNum, :RenewFlag, :BillingItem, :HWState

        def initialize(resourceids=nil, status=nil, region=nil, begintime=nil, endtime=nil, inquirenum=nil, usednum=nil, renewflag=nil, billingitem=nil, hwstate=nil)
          @ResourceIds = resourceids
          @Status = status
          @Region = region
          @BeginTime = begintime
          @EndTime = endtime
          @InquireNum = inquirenum
          @UsedNum = usednum
          @RenewFlag = renewflag
          @BillingItem = billingitem
          @HWState = hwstate
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @Status = params['Status']
          @Region = params['Region']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @InquireNum = params['InquireNum']
          @UsedNum = params['UsedNum']
          @RenewFlag = params['RenewFlag']
          @BillingItem = params['BillingItem']
          @HWState = params['HWState']
        end
      end

      # 重保防护资源信息
      class MajorEventsProPkg < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源id
        # @type ResourceIds: String
        # @param Status: 状态，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Region: 地域
        # @type Region: Integer
        # @param BeginTime: 开始时间
        # @type BeginTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param InquireNum: 申请数量
        # @type InquireNum: Integer
        # @param UsedNum: 使用数量
        # @type UsedNum: Integer
        # @param RenewFlag: 续费标识，0表示手动续费，1表示自动续费，2表示到期不续
        # @type RenewFlag: Integer
        # @param BillingItem: 计费项
        # @type BillingItem: String

        attr_accessor :ResourceIds, :Status, :Region, :BeginTime, :EndTime, :InquireNum, :UsedNum, :RenewFlag, :BillingItem

        def initialize(resourceids=nil, status=nil, region=nil, begintime=nil, endtime=nil, inquirenum=nil, usednum=nil, renewflag=nil, billingitem=nil)
          @ResourceIds = resourceids
          @Status = status
          @Region = region
          @BeginTime = begintime
          @EndTime = endtime
          @InquireNum = inquirenum
          @UsedNum = usednum
          @RenewFlag = renewflag
          @BillingItem = billingitem
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @Status = params['Status']
          @Region = params['Region']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @InquireNum = params['InquireNum']
          @UsedNum = params['UsedNum']
          @RenewFlag = params['RenewFlag']
          @BillingItem = params['BillingItem']
        end
      end

      # 限流规则中匹配条件
      class MatchOption < TencentCloud::Common::AbstractModel
        # @param Params: 匹配参数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Params: String
        # @param Func: 逻辑符号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Func: String
        # @param Content: 匹配内容
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Content: String

        attr_accessor :Params, :Func, :Content

        def initialize(params=nil, func=nil, content=nil)
          @Params = params
          @Func = func
          @Content = content
        end

        def deserialize(params)
          @Params = params['Params']
          @Func = params['Func']
          @Content = params['Content']
        end
      end

      # 小程序安全接入ID扩展资源信息
      class MiniExtendPkg < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源id
        # @type ResourceIds: String
        # @param Status: 状态，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Region: 地域
        # @type Region: Integer
        # @param BeginTime: 开始时间
        # @type BeginTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param Count: 购买数量
        # @type Count: Integer
        # @param RenewFlag: 续费标识，0表示手动续费，1表示自动续费，2表示到期不续
        # @type RenewFlag: Integer
        # @param BillingItem: 计费项
        # @type BillingItem: String

        attr_accessor :ResourceIds, :Status, :Region, :BeginTime, :EndTime, :Count, :RenewFlag, :BillingItem

        def initialize(resourceids=nil, status=nil, region=nil, begintime=nil, endtime=nil, count=nil, renewflag=nil, billingitem=nil)
          @ResourceIds = resourceids
          @Status = status
          @Region = region
          @BeginTime = begintime
          @EndTime = endtime
          @Count = count
          @RenewFlag = renewflag
          @BillingItem = billingitem
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @Status = params['Status']
          @Region = params['Region']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @Count = params['Count']
          @RenewFlag = params['RenewFlag']
          @BillingItem = params['BillingItem']
        end
      end

      # 小程序安全资源信息
      class MiniPkg < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源id
        # @type ResourceIds: String
        # @param Status: 状态，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Region: 地域
        # @type Region: Integer
        # @param BeginTime: 开始时间
        # @type BeginTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param Count: 购买数量
        # @type Count: Integer
        # @param RenewFlag: 续费标识，0表示手动续费，1表示自动续费，2表示到期不续
        # @type RenewFlag: Integer
        # @param BillingItem: 计费项
        # @type BillingItem: String
        # @param GatewayType: 小程序网关类型 1新网关；0老网关
        # @type GatewayType: Integer

        attr_accessor :ResourceIds, :Status, :Region, :BeginTime, :EndTime, :Count, :RenewFlag, :BillingItem, :GatewayType

        def initialize(resourceids=nil, status=nil, region=nil, begintime=nil, endtime=nil, count=nil, renewflag=nil, billingitem=nil, gatewaytype=nil)
          @ResourceIds = resourceids
          @Status = status
          @Region = region
          @BeginTime = begintime
          @EndTime = endtime
          @Count = count
          @RenewFlag = renewflag
          @BillingItem = billingitem
          @GatewayType = gatewaytype
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @Status = params['Status']
          @Region = params['Region']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @Count = params['Count']
          @RenewFlag = params['RenewFlag']
          @BillingItem = params['BillingItem']
          @GatewayType = params['GatewayType']
        end
      end

      # ModifyAntiFakeUrl请求参数结构体
      class ModifyAntiFakeUrlRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Name: 名称
        # @type Name: String
        # @param Uri: uri
        # @type Uri: String
        # @param Id: ID
        # @type Id: Integer

        attr_accessor :Domain, :Name, :Uri, :Id

        def initialize(domain=nil, name=nil, uri=nil, id=nil)
          @Domain = domain
          @Name = name
          @Uri = uri
          @Id = id
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Name = params['Name']
          @Uri = params['Uri']
          @Id = params['Id']
        end
      end

      # ModifyAntiFakeUrl返回参数结构体
      class ModifyAntiFakeUrlResponse < TencentCloud::Common::AbstractModel
        # @param Result: 结果
        # @type Result: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # ModifyAntiFakeUrlStatus请求参数结构体
      class ModifyAntiFakeUrlStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Status: 防篡改规则状态，0或2表示关闭，1或3表示开启
        # @type Status: Integer
        # @param Ids: Id列表
        # @type Ids: Array

        attr_accessor :Domain, :Status, :Ids

        def initialize(domain=nil, status=nil, ids=nil)
          @Domain = domain
          @Status = status
          @Ids = ids
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Status = params['Status']
          @Ids = params['Ids']
        end
      end

      # ModifyAntiFakeUrlStatus返回参数结构体
      class ModifyAntiFakeUrlStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAntiInfoLeakRuleStatus请求参数结构体
      class ModifyAntiInfoLeakRuleStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param RuleId: 规则
        # @type RuleId: Integer
        # @param Status: 防信息泄露规则状态，0表示关闭，1表示开启
        # @type Status: Integer

        attr_accessor :Domain, :RuleId, :Status

        def initialize(domain=nil, ruleid=nil, status=nil)
          @Domain = domain
          @RuleId = ruleid
          @Status = status
        end

        def deserialize(params)
          @Domain = params['Domain']
          @RuleId = params['RuleId']
          @Status = params['Status']
        end
      end

      # ModifyAntiInfoLeakRuleStatus返回参数结构体
      class ModifyAntiInfoLeakRuleStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAntiInfoLeakRules请求参数结构体
      class ModifyAntiInfoLeakRulesRequest < TencentCloud::Common::AbstractModel
        # @param RuleId: 规则ID
        # @type RuleId: Integer
        # @param Name: 规则名称
        # @type Name: String
        # @param Domain: 域名
        # @type Domain: String
        # @param ActionType: 防信息泄露动作类型，取值0~4
        # @type ActionType: Integer
        # @param Strategies: 策略数组
        # @type Strategies: Array

        attr_accessor :RuleId, :Name, :Domain, :ActionType, :Strategies

        def initialize(ruleid=nil, name=nil, domain=nil, actiontype=nil, strategies=nil)
          @RuleId = ruleid
          @Name = name
          @Domain = domain
          @ActionType = actiontype
          @Strategies = strategies
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @Name = params['Name']
          @Domain = params['Domain']
          @ActionType = params['ActionType']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              strategyforantiinfoleak_tmp = StrategyForAntiInfoLeak.new
              strategyforantiinfoleak_tmp.deserialize(i)
              @Strategies << strategyforantiinfoleak_tmp
            end
          end
        end
      end

      # ModifyAntiInfoLeakRules返回参数结构体
      class ModifyAntiInfoLeakRulesResponse < TencentCloud::Common::AbstractModel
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

      # ModifyApiAnalyzeStatus请求参数结构体
      class ModifyApiAnalyzeStatusRequest < TencentCloud::Common::AbstractModel
        # @param Status: 开关状态
        # @type Status: Integer
        # @param Domain: 域名
        # @type Domain: String
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param TargetList: 需要批量开启的实体列表
        # @type TargetList: Array

        attr_accessor :Status, :Domain, :InstanceId, :TargetList

        def initialize(status=nil, domain=nil, instanceid=nil, targetlist=nil)
          @Status = status
          @Domain = domain
          @InstanceId = instanceid
          @TargetList = targetlist
        end

        def deserialize(params)
          @Status = params['Status']
          @Domain = params['Domain']
          @InstanceId = params['InstanceId']
          unless params['TargetList'].nil?
            @TargetList = []
            params['TargetList'].each do |i|
              targetentity_tmp = TargetEntity.new
              targetentity_tmp.deserialize(i)
              @TargetList << targetentity_tmp
            end
          end
        end
      end

      # ModifyApiAnalyzeStatus返回参数结构体
      class ModifyApiAnalyzeStatusResponse < TencentCloud::Common::AbstractModel
        # @param Count: 已经开启的数量,如果返回值为3（大于支持的域名开启数量），则表示开启失败
        # @type Count: Integer
        # @param UnSupportedList: 不支持开启的域名列表
        # @type UnSupportedList: Array
        # @param FailDomainList: 开启/关闭失败的域名列表
        # @type FailDomainList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Count, :UnSupportedList, :FailDomainList, :RequestId

        def initialize(count=nil, unsupportedlist=nil, faildomainlist=nil, requestid=nil)
          @Count = count
          @UnSupportedList = unsupportedlist
          @FailDomainList = faildomainlist
          @RequestId = requestid
        end

        def deserialize(params)
          @Count = params['Count']
          @UnSupportedList = params['UnSupportedList']
          @FailDomainList = params['FailDomainList']
          @RequestId = params['RequestId']
        end
      end

      # ModifyApiSecEventChange请求参数结构体
      class ModifyApiSecEventChangeRequest < TencentCloud::Common::AbstractModel
        # @param Mode: 变更状态，1:新发现，2，确认中，3，已确认，4，已下线，5，已忽略
        # @type Mode: String
        # @param UserName: 处理人
        # @type UserName: String
        # @param Remark: 备注，有长度显示1k
        # @type Remark: String
        # @param EventIdList: 批量操作的事件列表
        # @type EventIdList: Array
        # @param ApiNameList: 批量操作的api列表
        # @type ApiNameList: Array
        # @param IsDelete: 判断是否删除，包括删除事件和删除资产
        # @type IsDelete: Boolean
        # @param UpdateApiRemark: 判断是否是更新api的备注，更新api备注的时候，为true
        # @type UpdateApiRemark: Boolean

        attr_accessor :Mode, :UserName, :Remark, :EventIdList, :ApiNameList, :IsDelete, :UpdateApiRemark

        def initialize(mode=nil, username=nil, remark=nil, eventidlist=nil, apinamelist=nil, isdelete=nil, updateapiremark=nil)
          @Mode = mode
          @UserName = username
          @Remark = remark
          @EventIdList = eventidlist
          @ApiNameList = apinamelist
          @IsDelete = isdelete
          @UpdateApiRemark = updateapiremark
        end

        def deserialize(params)
          @Mode = params['Mode']
          @UserName = params['UserName']
          @Remark = params['Remark']
          @EventIdList = params['EventIdList']
          unless params['ApiNameList'].nil?
            @ApiNameList = []
            params['ApiNameList'].each do |i|
              apiseckey_tmp = ApiSecKey.new
              apiseckey_tmp.deserialize(i)
              @ApiNameList << apiseckey_tmp
            end
          end
          @IsDelete = params['IsDelete']
          @UpdateApiRemark = params['UpdateApiRemark']
        end
      end

      # ModifyApiSecEventChange返回参数结构体
      class ModifyApiSecEventChangeResponse < TencentCloud::Common::AbstractModel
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

      # ModifyApiSecSensitiveRule请求参数结构体
      class ModifyApiSecSensitiveRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param Status: <p>1表示开，0表示关，3表示删除</p>
        # @type Status: Integer
        # @param RuleName: <p>规则名称</p>
        # @type RuleName: String
        # @param RuleNameList: <p>rulename列表，批量操作的时候填改值</p>
        # @type RuleNameList: Array
        # @param CustomRule: <p>客户自定义配置</p>
        # @type CustomRule: :class:`Tencentcloud::Waf.v20180125.models.ApiSecCustomSensitiveRule`
        # @param ApiExtractRuleName: <p>批量操作的时候的api提取规则</p>
        # @type ApiExtractRuleName: Array
        # @param CustomApiExtractRule: <p>api提取规则内容</p>
        # @type CustomApiExtractRule: :class:`Tencentcloud::Waf.v20180125.models.ApiSecExtractRule`
        # @param ApiSecPrivilegeRuleName: <p>匹配操作时候的api鉴权规则</p>
        # @type ApiSecPrivilegeRuleName: Array
        # @param ApiSecPrivilegeRule: <p>自定义api鉴权规则</p>
        # @type ApiSecPrivilegeRule: :class:`Tencentcloud::Waf.v20180125.models.ApiSecPrivilegeRule`
        # @param ApiSecSceneRuleNameList: <p>批量操作的时候的自定义场景列表</p>
        # @type ApiSecSceneRuleNameList: Array
        # @param ApiSecSceneRule: <p>单条自定义api场景规则</p>
        # @type ApiSecSceneRule: :class:`Tencentcloud::Waf.v20180125.models.ApiSecSceneRule`
        # @param ApiSecCustomEventRuleNameList: <p>批量操作的时候的自定义事件规则列表</p>
        # @type ApiSecCustomEventRuleNameList: Array
        # @param ApiSecCustomEventRuleRule: <p>自定义事件规则</p>
        # @type ApiSecCustomEventRuleRule: :class:`Tencentcloud::Waf.v20180125.models.ApiSecCustomEventRule`
        # @param ApiExcludeRuleName: <p>批量操作的时候的无效api排除规则</p>
        # @type ApiExcludeRuleName: Array
        # @param CustomApiExcludeRule: <p>无效api排除规则</p>
        # @type CustomApiExcludeRule: :class:`Tencentcloud::Waf.v20180125.models.ApiSecExcludeRule`
        # @param ApiSecSensitiveWhiteRuleNameList: <p>批量操作时的敏感数据加白规则名称列表</p>
        # @type ApiSecSensitiveWhiteRuleNameList: Array
        # @param ApiSecSensitiveWhiteRuleRule: <p>敏感数据加白规则</p>
        # @type ApiSecSensitiveWhiteRuleRule: :class:`Tencentcloud::Waf.v20180125.models.ApiSecSensitiveWhiteRule`

        attr_accessor :Domain, :Status, :RuleName, :RuleNameList, :CustomRule, :ApiExtractRuleName, :CustomApiExtractRule, :ApiSecPrivilegeRuleName, :ApiSecPrivilegeRule, :ApiSecSceneRuleNameList, :ApiSecSceneRule, :ApiSecCustomEventRuleNameList, :ApiSecCustomEventRuleRule, :ApiExcludeRuleName, :CustomApiExcludeRule, :ApiSecSensitiveWhiteRuleNameList, :ApiSecSensitiveWhiteRuleRule

        def initialize(domain=nil, status=nil, rulename=nil, rulenamelist=nil, customrule=nil, apiextractrulename=nil, customapiextractrule=nil, apisecprivilegerulename=nil, apisecprivilegerule=nil, apisecscenerulenamelist=nil, apisecscenerule=nil, apiseccustomeventrulenamelist=nil, apiseccustomeventrulerule=nil, apiexcluderulename=nil, customapiexcluderule=nil, apisecsensitivewhiterulenamelist=nil, apisecsensitivewhiterulerule=nil)
          @Domain = domain
          @Status = status
          @RuleName = rulename
          @RuleNameList = rulenamelist
          @CustomRule = customrule
          @ApiExtractRuleName = apiextractrulename
          @CustomApiExtractRule = customapiextractrule
          @ApiSecPrivilegeRuleName = apisecprivilegerulename
          @ApiSecPrivilegeRule = apisecprivilegerule
          @ApiSecSceneRuleNameList = apisecscenerulenamelist
          @ApiSecSceneRule = apisecscenerule
          @ApiSecCustomEventRuleNameList = apiseccustomeventrulenamelist
          @ApiSecCustomEventRuleRule = apiseccustomeventrulerule
          @ApiExcludeRuleName = apiexcluderulename
          @CustomApiExcludeRule = customapiexcluderule
          @ApiSecSensitiveWhiteRuleNameList = apisecsensitivewhiterulenamelist
          @ApiSecSensitiveWhiteRuleRule = apisecsensitivewhiterulerule
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Status = params['Status']
          @RuleName = params['RuleName']
          @RuleNameList = params['RuleNameList']
          unless params['CustomRule'].nil?
            @CustomRule = ApiSecCustomSensitiveRule.new
            @CustomRule.deserialize(params['CustomRule'])
          end
          @ApiExtractRuleName = params['ApiExtractRuleName']
          unless params['CustomApiExtractRule'].nil?
            @CustomApiExtractRule = ApiSecExtractRule.new
            @CustomApiExtractRule.deserialize(params['CustomApiExtractRule'])
          end
          @ApiSecPrivilegeRuleName = params['ApiSecPrivilegeRuleName']
          unless params['ApiSecPrivilegeRule'].nil?
            @ApiSecPrivilegeRule = ApiSecPrivilegeRule.new
            @ApiSecPrivilegeRule.deserialize(params['ApiSecPrivilegeRule'])
          end
          @ApiSecSceneRuleNameList = params['ApiSecSceneRuleNameList']
          unless params['ApiSecSceneRule'].nil?
            @ApiSecSceneRule = ApiSecSceneRule.new
            @ApiSecSceneRule.deserialize(params['ApiSecSceneRule'])
          end
          @ApiSecCustomEventRuleNameList = params['ApiSecCustomEventRuleNameList']
          unless params['ApiSecCustomEventRuleRule'].nil?
            @ApiSecCustomEventRuleRule = ApiSecCustomEventRule.new
            @ApiSecCustomEventRuleRule.deserialize(params['ApiSecCustomEventRuleRule'])
          end
          @ApiExcludeRuleName = params['ApiExcludeRuleName']
          unless params['CustomApiExcludeRule'].nil?
            @CustomApiExcludeRule = ApiSecExcludeRule.new
            @CustomApiExcludeRule.deserialize(params['CustomApiExcludeRule'])
          end
          @ApiSecSensitiveWhiteRuleNameList = params['ApiSecSensitiveWhiteRuleNameList']
          unless params['ApiSecSensitiveWhiteRuleRule'].nil?
            @ApiSecSensitiveWhiteRuleRule = ApiSecSensitiveWhiteRule.new
            @ApiSecSensitiveWhiteRuleRule.deserialize(params['ApiSecSensitiveWhiteRuleRule'])
          end
        end
      end

      # ModifyApiSecSensitiveRule返回参数结构体
      class ModifyApiSecSensitiveRuleResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAreaBanAreas请求参数结构体
      class ModifyAreaBanAreasRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要修改的域名
        # @type Domain: String
        # @param Areas: 需要调整的地域信息，一个字符串数组
        # @type Areas: Array
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`

        attr_accessor :Domain, :Areas, :JobType, :JobDateTime

        def initialize(domain=nil, areas=nil, jobtype=nil, jobdatetime=nil)
          @Domain = domain
          @Areas = areas
          @JobType = jobtype
          @JobDateTime = jobdatetime
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Areas = params['Areas']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
        end
      end

      # ModifyAreaBanAreas返回参数结构体
      class ModifyAreaBanAreasResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAreaBanRule请求参数结构体
      class ModifyAreaBanRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要修改的域名
        # @type Domain: String
        # @param Areas: 需要新增的封禁地域
        # @type Areas: Array
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param Lang: 地域信息的语言，支持cn、en，默认为中文cn
        # @type Lang: String

        attr_accessor :Domain, :Areas, :JobType, :JobDateTime, :Lang

        def initialize(domain=nil, areas=nil, jobtype=nil, jobdatetime=nil, lang=nil)
          @Domain = domain
          @Areas = areas
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @Lang = lang
        end

        def deserialize(params)
          @Domain = params['Domain']
          unless params['Areas'].nil?
            @Areas = []
            params['Areas'].each do |i|
              area_tmp = Area.new
              area_tmp.deserialize(i)
              @Areas << area_tmp
            end
          end
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @Lang = params['Lang']
        end
      end

      # ModifyAreaBanRule返回参数结构体
      class ModifyAreaBanRuleResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAreaBanStatus请求参数结构体
      class ModifyAreaBanStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要修改的域名
        # @type Domain: String
        # @param Status: 状态值，0表示关闭，1表示开启
        # @type Status: Integer

        attr_accessor :Domain, :Status

        def initialize(domain=nil, status=nil)
          @Domain = domain
          @Status = status
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Status = params['Status']
        end
      end

      # ModifyAreaBanStatus返回参数结构体
      class ModifyAreaBanStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAttackWhiteRule请求参数结构体
      class ModifyAttackWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param RuleId: 规则序号
        # @type RuleId: Integer
        # @param Domain: 域名
        # @type Domain: String
        # @param Status: 规则状态，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Rules: 匹配规则项列表
        # @type Rules: Array
        # @param SignatureId: 规则Id
        # @type SignatureId: String
        # @param SignatureIds: 编辑的加白的规则ID列表
        # @type SignatureIds: Array
        # @param TypeIds: 加白的大类规则ID
        # @type TypeIds: Array
        # @param Mode: 0表示按照特定规则ID加白, 1表示按照规则类型加白
        # @type Mode: Integer
        # @param Name: 规则名
        # @type Name: String

        attr_accessor :RuleId, :Domain, :Status, :Rules, :SignatureId, :SignatureIds, :TypeIds, :Mode, :Name

        def initialize(ruleid=nil, domain=nil, status=nil, rules=nil, signatureid=nil, signatureids=nil, typeids=nil, mode=nil, name=nil)
          @RuleId = ruleid
          @Domain = domain
          @Status = status
          @Rules = rules
          @SignatureId = signatureid
          @SignatureIds = signatureids
          @TypeIds = typeids
          @Mode = mode
          @Name = name
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @Domain = params['Domain']
          @Status = params['Status']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              userwhiteruleitem_tmp = UserWhiteRuleItem.new
              userwhiteruleitem_tmp.deserialize(i)
              @Rules << userwhiteruleitem_tmp
            end
          end
          @SignatureId = params['SignatureId']
          @SignatureIds = params['SignatureIds']
          @TypeIds = params['TypeIds']
          @Mode = params['Mode']
          @Name = params['Name']
        end
      end

      # ModifyAttackWhiteRule返回参数结构体
      class ModifyAttackWhiteRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleId: 被修改的规则ID
        # @type RuleId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleId, :RequestId

        def initialize(ruleid=nil, requestid=nil)
          @RuleId = ruleid
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyBatchCustomRule请求参数结构体
      class ModifyBatchCustomRuleRequest < TencentCloud::Common::AbstractModel
        # @param Id: 批量规则Id
        # @type Id: Integer
        # @param Name: 规则名称
        # @type Name: String
        # @param ExpireTime: 如果没有设置JobDateTime字段则用此字段，0表示永久生效，其它表示定时生效的截止时间（单位为秒）
        # @type ExpireTime: Integer
        # @param SortId: 优先级
        # @type SortId: Integer
        # @param ActionType: 动作类型，1代表阻断，2代表人机识别，3代表观察，4代表重定向，5代表JS校验
        # @type ActionType: Integer
        # @param Redirect: 重定向地址
        # @type Redirect: String
        # @param Remark: 备注
        # @type Remark: String
        # @param EventId: 事件Id
        # @type EventId: String
        # @param Strategies: 策略详情列表
        # @type Strategies: Array
        # @param Bypass: 加白模块
        # @type Bypass: String
        # @param Domains: 域名列表
        # @type Domains: Array
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param GroupIds: 防护对象组ID列表
        # @type GroupIds: Array
        # @param LogicalOp: 匹配条件的逻辑关系，支持and、or，分别表示多个逻辑匹配条件是与、或的关系
        # @type LogicalOp: String
        # @param PageId: 页面ID
        # @type PageId: String
        # @param ActionRatio: 动作灰度的比例，1-100，默认是100
        # @type ActionRatio: Integer
        # @param Preview: 自定义规则预览开关
        # 枚举值：
        # 0：关闭预览
        # 1：开启预览
        # 未传入时保留规则当前的预览设置
        # 开启后仅记录规则命中并继续匹配后续规则，不执行本规则配置的防护动作。仅支持自定义规则，启用时动作灰度比例须为100；不支持精准白名单和小程序规则。仅支持CNAME接入或云原生清洗接入，启用预览前须开启规则。
        # @type Preview: Integer

        attr_accessor :Id, :Name, :ExpireTime, :SortId, :ActionType, :Redirect, :Remark, :EventId, :Strategies, :Bypass, :Domains, :JobType, :JobDateTime, :GroupIds, :LogicalOp, :PageId, :ActionRatio, :Preview
        extend Gem::Deprecate
        deprecate :Bypass, :none, 2026, 12
        deprecate :Bypass=, :none, 2026, 12

        def initialize(id=nil, name=nil, expiretime=nil, sortid=nil, actiontype=nil, redirect=nil, remark=nil, eventid=nil, strategies=nil, bypass=nil, domains=nil, jobtype=nil, jobdatetime=nil, groupids=nil, logicalop=nil, pageid=nil, actionratio=nil, preview=nil)
          @Id = id
          @Name = name
          @ExpireTime = expiretime
          @SortId = sortid
          @ActionType = actiontype
          @Redirect = redirect
          @Remark = remark
          @EventId = eventid
          @Strategies = strategies
          @Bypass = bypass
          @Domains = domains
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @GroupIds = groupids
          @LogicalOp = logicalop
          @PageId = pageid
          @ActionRatio = actionratio
          @Preview = preview
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @ExpireTime = params['ExpireTime']
          @SortId = params['SortId']
          @ActionType = params['ActionType']
          @Redirect = params['Redirect']
          @Remark = params['Remark']
          @EventId = params['EventId']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @Strategies << strategy_tmp
            end
          end
          @Bypass = params['Bypass']
          @Domains = params['Domains']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @GroupIds = params['GroupIds']
          @LogicalOp = params['LogicalOp']
          @PageId = params['PageId']
          @ActionRatio = params['ActionRatio']
          @Preview = params['Preview']
        end
      end

      # ModifyBatchCustomRule返回参数结构体
      class ModifyBatchCustomRuleResponse < TencentCloud::Common::AbstractModel
        # @param Res: 操作成功
        # @type Res: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Res, :RequestId

        def initialize(res=nil, requestid=nil)
          @Res = res
          @RequestId = requestid
        end

        def deserialize(params)
          @Res = params['Res']
          @RequestId = params['RequestId']
        end
      end

      # ModifyBatchCustomRuleStatus请求参数结构体
      class ModifyBatchCustomRuleStatusRequest < TencentCloud::Common::AbstractModel
        # @param Id: 批量Id
        # @type Id: Integer
        # @param Status: 开关状态 0-关、1-开
        # @type Status: Integer

        attr_accessor :Id, :Status

        def initialize(id=nil, status=nil)
          @Id = id
          @Status = status
        end

        def deserialize(params)
          @Id = params['Id']
          @Status = params['Status']
        end
      end

      # ModifyBatchCustomRuleStatus返回参数结构体
      class ModifyBatchCustomRuleStatusResponse < TencentCloud::Common::AbstractModel
        # @param Res: 操作成功
        # @type Res: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Res, :RequestId

        def initialize(res=nil, requestid=nil)
          @Res = res
          @RequestId = requestid
        end

        def deserialize(params)
          @Res = params['Res']
          @RequestId = params['RequestId']
        end
      end

      # ModifyBatchCustomWhiteRule请求参数结构体
      class ModifyBatchCustomWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param ID: 规则ID
        # @type ID: Integer
        # @param Name: 规则名称
        # @type Name: String
        # @param SortId: 优先级
        # @type SortId: Integer
        # @param Strategies: 策略详情
        # @type Strategies: Array
        # @param Bypass: 加白的模块，owasp：Web防护-规则引擎、ai：Web防护-AI引擎、ip_auto_deny：IP封禁、geoip：访问控制-地域封禁、acl：访问控制-自定义规则、cc：CC防护、antileakage：信息防泄漏防护、bwip：IP黑白名单、botrpc：BOT防护、api：API安全、applet：小程序防护
        # @type Bypass: Array
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param Domains: 域名列表，如果绑定的是批量域名
        # @type Domains: Array
        # @param GroupIds: 防护对象组ID列表，如果绑定的是防护对象组
        # @type GroupIds: Array
        # @param LogicalOp: 匹配条件的逻辑关系，支持and、or，分别表示多个逻辑匹配条件是与、或的关系
        # @type LogicalOp: String

        attr_accessor :ID, :Name, :SortId, :Strategies, :Bypass, :JobType, :JobDateTime, :Domains, :GroupIds, :LogicalOp

        def initialize(id=nil, name=nil, sortid=nil, strategies=nil, bypass=nil, jobtype=nil, jobdatetime=nil, domains=nil, groupids=nil, logicalop=nil)
          @ID = id
          @Name = name
          @SortId = sortid
          @Strategies = strategies
          @Bypass = bypass
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @Domains = domains
          @GroupIds = groupids
          @LogicalOp = logicalop
        end

        def deserialize(params)
          @ID = params['ID']
          @Name = params['Name']
          @SortId = params['SortId']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @Strategies << strategy_tmp
            end
          end
          @Bypass = params['Bypass']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @Domains = params['Domains']
          @GroupIds = params['GroupIds']
          @LogicalOp = params['LogicalOp']
        end
      end

      # ModifyBatchCustomWhiteRule返回参数结构体
      class ModifyBatchCustomWhiteRuleResponse < TencentCloud::Common::AbstractModel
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

      # ModifyBatchCustomWhiteRuleStatus请求参数结构体
      class ModifyBatchCustomWhiteRuleStatusRequest < TencentCloud::Common::AbstractModel
        # @param Ids: 要更新的规则ID列表
        # @type Ids: Array
        # @param Status: 开关，1：开启、0：关闭
        # @type Status: Integer

        attr_accessor :Ids, :Status

        def initialize(ids=nil, status=nil)
          @Ids = ids
          @Status = status
        end

        def deserialize(params)
          @Ids = params['Ids']
          @Status = params['Status']
        end
      end

      # ModifyBatchCustomWhiteRuleStatus返回参数结构体
      class ModifyBatchCustomWhiteRuleStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyBatchIpAccessControl请求参数结构体
      class ModifyBatchIpAccessControlRequest < TencentCloud::Common::AbstractModel
        # @param RuleId: 编辑的批量规则ID
        # @type RuleId: Integer
        # @param IpList: IP参数列表
        # @type IpList: Array
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param ActionType: IP黑白名单类型，40表示白名单，42表示黑名单
        # @type ActionType: Integer
        # @param GroupIds: 防护对象组ID列表，如果绑定的是防护对象组，和Domains参数二选一
        # @type GroupIds: Array
        # @param Domains: 域名列表，如果绑定的是批量域名，和GroupIds参数二选一
        # @type Domains: Array
        # @param Note: 备注
        # @type Note: String

        attr_accessor :RuleId, :IpList, :JobType, :JobDateTime, :ActionType, :GroupIds, :Domains, :Note

        def initialize(ruleid=nil, iplist=nil, jobtype=nil, jobdatetime=nil, actiontype=nil, groupids=nil, domains=nil, note=nil)
          @RuleId = ruleid
          @IpList = iplist
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @ActionType = actiontype
          @GroupIds = groupids
          @Domains = domains
          @Note = note
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @IpList = params['IpList']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @ActionType = params['ActionType']
          @GroupIds = params['GroupIds']
          @Domains = params['Domains']
          @Note = params['Note']
        end
      end

      # ModifyBatchIpAccessControl返回参数结构体
      class ModifyBatchIpAccessControlResponse < TencentCloud::Common::AbstractModel
        # @param Failed: 编辑失败的域名列表，如果非空则表示有域名编辑失败，整个批量规则编辑失败，否则则表示批量规则编辑成功。
        # @type Failed: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Failed, :RequestId

        def initialize(failed=nil, requestid=nil)
          @Failed = failed
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Failed'].nil?
            @Failed = []
            params['Failed'].each do |i|
              batchdomainresult_tmp = BatchDomainResult.new
              batchdomainresult_tmp.deserialize(i)
              @Failed << batchdomainresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyBotIdRule请求参数结构体
      class ModifyBotIdRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param SceneId: 场景ID
        # @type SceneId: String
        # @param Data: 配置信息，支持批量
        # @type Data: Array
        # @param GlobalSwitch: 0-全局设置不生效 1-全局开关配置字段生效 2-全局动作配置字段生效 3-全局开关和动作字段都生效 4-只修改全局重定向路径 5-只修改全局防护等级
        # @type GlobalSwitch: Integer
        # @param Status: 全局开关
        # @type Status: Boolean
        # @param RuleAction: 全局动作
        # @type RuleAction: String
        # @param GlobalRedirect: 全局重定向路径
        # @type GlobalRedirect: String
        # @param ProtectLevel: 防护等级：normal-正常；strict-严格
        # @type ProtectLevel: String

        attr_accessor :Domain, :SceneId, :Data, :GlobalSwitch, :Status, :RuleAction, :GlobalRedirect, :ProtectLevel

        def initialize(domain=nil, sceneid=nil, data=nil, globalswitch=nil, status=nil, ruleaction=nil, globalredirect=nil, protectlevel=nil)
          @Domain = domain
          @SceneId = sceneid
          @Data = data
          @GlobalSwitch = globalswitch
          @Status = status
          @RuleAction = ruleaction
          @GlobalRedirect = globalredirect
          @ProtectLevel = protectlevel
        end

        def deserialize(params)
          @Domain = params['Domain']
          @SceneId = params['SceneId']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              botidconfig_tmp = BotIdConfig.new
              botidconfig_tmp.deserialize(i)
              @Data << botidconfig_tmp
            end
          end
          @GlobalSwitch = params['GlobalSwitch']
          @Status = params['Status']
          @RuleAction = params['RuleAction']
          @GlobalRedirect = params['GlobalRedirect']
          @ProtectLevel = params['ProtectLevel']
        end
      end

      # ModifyBotIdRule返回参数结构体
      class ModifyBotIdRuleResponse < TencentCloud::Common::AbstractModel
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

      # ModifyBotSceneStatus请求参数结构体
      class ModifyBotSceneStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param SceneId: 场景ID
        # @type SceneId: String
        # @param Status: true-开启 false-关闭
        # @type Status: Boolean

        attr_accessor :Domain, :SceneId, :Status

        def initialize(domain=nil, sceneid=nil, status=nil)
          @Domain = domain
          @SceneId = sceneid
          @Status = status
        end

        def deserialize(params)
          @Domain = params['Domain']
          @SceneId = params['SceneId']
          @Status = params['Status']
        end
      end

      # ModifyBotSceneStatus返回参数结构体
      class ModifyBotSceneStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyBotSceneUCBRule请求参数结构体
      class ModifyBotSceneUCBRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param SceneId: 1.BOT全局白名单处调用时，传"global";2.BOT场景配置时，传具体的场景ID
        # @type SceneId: String
        # @param Rule: 规则内容, 增加编码SceneId信息,1.BOT全局白名单处调用时，SceneId为"global", RuleType传10, Action为"permit";2.BOT场景配置时，SceneId为场景ID
        # @type Rule: :class:`Tencentcloud::Waf.v20180125.models.InOutputBotUCBRule`
        # @param BatchRules: 530改批量操作
        # @type BatchRules: Array

        attr_accessor :Domain, :SceneId, :Rule, :BatchRules

        def initialize(domain=nil, sceneid=nil, rule=nil, batchrules=nil)
          @Domain = domain
          @SceneId = sceneid
          @Rule = rule
          @BatchRules = batchrules
        end

        def deserialize(params)
          @Domain = params['Domain']
          @SceneId = params['SceneId']
          unless params['Rule'].nil?
            @Rule = InOutputBotUCBRule.new
            @Rule.deserialize(params['Rule'])
          end
          unless params['BatchRules'].nil?
            @BatchRules = []
            params['BatchRules'].each do |i|
              inoutputbotucbrule_tmp = InOutputBotUCBRule.new
              inoutputbotucbrule_tmp.deserialize(i)
              @BatchRules << inoutputbotucbrule_tmp
            end
          end
        end
      end

      # ModifyBotSceneUCBRule返回参数结构体
      class ModifyBotSceneUCBRuleResponse < TencentCloud::Common::AbstractModel
        # @param Data: 正常情况下为null
        # @type Data: String
        # @param RuleIdList: ["1231"]
        # @type RuleIdList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RuleIdList, :RequestId

        def initialize(data=nil, ruleidlist=nil, requestid=nil)
          @Data = data
          @RuleIdList = ruleidlist
          @RequestId = requestid
        end

        def deserialize(params)
          @Data = params['Data']
          @RuleIdList = params['RuleIdList']
          @RequestId = params['RequestId']
        end
      end

      # ModifyBotStatus请求参数结构体
      class ModifyBotStatusRequest < TencentCloud::Common::AbstractModel
        # @param Category: 类别
        # @type Category: String
        # @param Status: BOT模块开关状态，传入'0'表示关闭，'1'表示开启
        # @type Status: String
        # @param Domain: 域名
        # @type Domain: String
        # @param InstanceID: 实例id
        # @type InstanceID: String
        # @param IsVersionFour: 是否是bot4.0版本
        # @type IsVersionFour: Boolean
        # @param BotVersion: 传入Bot版本号，场景化版本为"4.1.0"
        # @type BotVersion: String
        # @param DomainList: 批量开启BOT开关的域名列表
        # @type DomainList: Array

        attr_accessor :Category, :Status, :Domain, :InstanceID, :IsVersionFour, :BotVersion, :DomainList

        def initialize(category=nil, status=nil, domain=nil, instanceid=nil, isversionfour=nil, botversion=nil, domainlist=nil)
          @Category = category
          @Status = status
          @Domain = domain
          @InstanceID = instanceid
          @IsVersionFour = isversionfour
          @BotVersion = botversion
          @DomainList = domainlist
        end

        def deserialize(params)
          @Category = params['Category']
          @Status = params['Status']
          @Domain = params['Domain']
          @InstanceID = params['InstanceID']
          @IsVersionFour = params['IsVersionFour']
          @BotVersion = params['BotVersion']
          @DomainList = params['DomainList']
        end
      end

      # ModifyBotStatus返回参数结构体
      class ModifyBotStatusResponse < TencentCloud::Common::AbstractModel
        # @param Data: 正常情况为null
        # @type Data: String
        # @param UnSupportedList: 未购买BOT的域名列表
        # @type UnSupportedList: Array
        # @param FailDomainList: 已购买但操作失败的域名列表
        # @type FailDomainList: Array
        # @param Count: 成功数目
        # @type Count: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :UnSupportedList, :FailDomainList, :Count, :RequestId

        def initialize(data=nil, unsupportedlist=nil, faildomainlist=nil, count=nil, requestid=nil)
          @Data = data
          @UnSupportedList = unsupportedlist
          @FailDomainList = faildomainlist
          @Count = count
          @RequestId = requestid
        end

        def deserialize(params)
          @Data = params['Data']
          @UnSupportedList = params['UnSupportedList']
          @FailDomainList = params['FailDomainList']
          @Count = params['Count']
          @RequestId = params['RequestId']
        end
      end

      # ModifyCustomRule请求参数结构体
      class ModifyCustomRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 编辑的域名
        # @type Domain: String
        # @param RuleId: 编辑的规则ID
        # @type RuleId: Integer
        # @param RuleName: 编辑的规则名称
        # 入参限制：1-128个字符，不允许特殊字符
        # @type RuleName: String
        # @param RuleAction: 动作类型
        # 取值说明：1-阻断，2-人机识别（滑块），3-观察，4-重定向，5-JS校验，6-人机识别（无感验证-拦截），7-人机识别（无感验证-观察），8-语音验证码
        # 入参限制：必填，取值范围为1-8
        # 约束条件：当RuleAction为4（重定向）时，Redirect参数不能为空
        # @type RuleAction: String
        # @param Strategies: 匹配条件数组
        # @type Strategies: Array
        # @param Edition: WAF的版本，clb-waf代表负载均衡WAF、sparta-waf代表SaaS WAF，默认是sparta-waf。
        # @type Edition: String
        # @param Redirect: 动作为重定向的时候重定向URL，默认为"/"
        # @type Redirect: String
        # @param Bypass: 放行时是否继续执行其它检查逻辑，继续执行地域封禁防护：geoip、继续执行CC策略防护：cc、继续执行WEB应用防护：owasp、继续执行AI引擎防护：ai、继续执行信息防泄漏防护：antileakage。如果多个勾选那么以,串接。
        # 默认是"geoip,cc,owasp,ai,antileakage"
        # @type Bypass: String
        # @param SortId: 优先级，1~100的整数，数字越小，代表这条规则的执行优先级越高。
        # 默认是100
        # @type SortId: Integer
        # @param ExpireTime: 规则生效截止时间，0：永久生效，其它值为对应时间的时间戳。
        # 默认是0
        # @type ExpireTime: Integer
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param Source: 规则来源，判断是不是小程序的
        # @type Source: String
        # @param Status: 规则开关状态，0表示关闭，1表示开启，小程序风控规则传该值
        # @type Status: Integer
        # @param PageId: 拦截页面id
        # @type PageId: String
        # @param LogicalOp: 匹配条件的逻辑关系，支持and、or，分别表示多个逻辑匹配条件是与、或的关系
        # 默认值：and
        # 入参限制：不区分大小写，仅支持and或or
        # @type LogicalOp: String
        # @param ActionRatio: 动作灰度比例，即规则命中后执行动作的流量百分比
        # 取值范围：1-100
        # 默认值：100（全量生效）
        # @type ActionRatio: Integer
        # @param Preview: 自定义规则预览开关
        # 枚举值：
        # 0：关闭预览
        # 1：开启预览
        # 未传入时保留规则当前的预览设置
        # 开启后仅记录规则命中并继续匹配后续规则，不执行本规则配置的防护动作。仅支持自定义规则，启用时动作灰度比例须为100；不支持精准白名单和小程序规则。仅支持CNAME接入或云原生清洗接入，启用预览前须开启规则。
        # @type Preview: Integer

        attr_accessor :Domain, :RuleId, :RuleName, :RuleAction, :Strategies, :Edition, :Redirect, :Bypass, :SortId, :ExpireTime, :JobType, :JobDateTime, :Source, :Status, :PageId, :LogicalOp, :ActionRatio, :Preview
        extend Gem::Deprecate
        deprecate :Bypass, :none, 2026, 12
        deprecate :Bypass=, :none, 2026, 12

        def initialize(domain=nil, ruleid=nil, rulename=nil, ruleaction=nil, strategies=nil, edition=nil, redirect=nil, bypass=nil, sortid=nil, expiretime=nil, jobtype=nil, jobdatetime=nil, source=nil, status=nil, pageid=nil, logicalop=nil, actionratio=nil, preview=nil)
          @Domain = domain
          @RuleId = ruleid
          @RuleName = rulename
          @RuleAction = ruleaction
          @Strategies = strategies
          @Edition = edition
          @Redirect = redirect
          @Bypass = bypass
          @SortId = sortid
          @ExpireTime = expiretime
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @Source = source
          @Status = status
          @PageId = pageid
          @LogicalOp = logicalop
          @ActionRatio = actionratio
          @Preview = preview
        end

        def deserialize(params)
          @Domain = params['Domain']
          @RuleId = params['RuleId']
          @RuleName = params['RuleName']
          @RuleAction = params['RuleAction']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @Strategies << strategy_tmp
            end
          end
          @Edition = params['Edition']
          @Redirect = params['Redirect']
          @Bypass = params['Bypass']
          @SortId = params['SortId']
          @ExpireTime = params['ExpireTime']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @Source = params['Source']
          @Status = params['Status']
          @PageId = params['PageId']
          @LogicalOp = params['LogicalOp']
          @ActionRatio = params['ActionRatio']
          @Preview = params['Preview']
        end
      end

      # ModifyCustomRule返回参数结构体
      class ModifyCustomRuleResponse < TencentCloud::Common::AbstractModel
        # @param Success: 操作的状态码，如果所有的资源操作成功则返回的是成功的状态码，如果有资源操作失败则需要解析Message的内容来查看哪个资源失败
        # @type Success: :class:`Tencentcloud::Waf.v20180125.models.ResponseCode`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Success, :RequestId

        def initialize(success=nil, requestid=nil)
          @Success = success
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Success'].nil?
            @Success = ResponseCode.new
            @Success.deserialize(params['Success'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyCustomRuleStatus请求参数结构体
      class ModifyCustomRuleStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param RuleId: 规则ID
        # @type RuleId: Integer
        # @param Status: 开关的状态，1是开启、0是关闭
        # @type Status: Integer
        # @param Edition: WAF的版本，clb-waf代表负载均衡WAF、sparta-waf代表SaaS WAF，默认是sparta-waf。
        # @type Edition: String
        # @param DomainRuleIdList: 规则id
        # @type DomainRuleIdList: Array

        attr_accessor :Domain, :RuleId, :Status, :Edition, :DomainRuleIdList

        def initialize(domain=nil, ruleid=nil, status=nil, edition=nil, domainruleidlist=nil)
          @Domain = domain
          @RuleId = ruleid
          @Status = status
          @Edition = edition
          @DomainRuleIdList = domainruleidlist
        end

        def deserialize(params)
          @Domain = params['Domain']
          @RuleId = params['RuleId']
          @Status = params['Status']
          @Edition = params['Edition']
          unless params['DomainRuleIdList'].nil?
            @DomainRuleIdList = []
            params['DomainRuleIdList'].each do |i|
              domainruleid_tmp = DomainRuleId.new
              domainruleid_tmp.deserialize(i)
              @DomainRuleIdList << domainruleid_tmp
            end
          end
        end
      end

      # ModifyCustomRuleStatus返回参数结构体
      class ModifyCustomRuleStatusResponse < TencentCloud::Common::AbstractModel
        # @param Success: 操作的状态码，如果所有的资源操作成功则返回的是成功的状态码，如果有资源操作失败则需要解析Message的内容来查看哪个资源失败
        # @type Success: :class:`Tencentcloud::Waf.v20180125.models.ResponseCode`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Success, :RequestId

        def initialize(success=nil, requestid=nil)
          @Success = success
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Success'].nil?
            @Success = ResponseCode.new
            @Success.deserialize(params['Success'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyCustomWhiteRule请求参数结构体
      class ModifyCustomWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 编辑的域名
        # @type Domain: String
        # @param RuleId: 编辑的规则ID
        # @type RuleId: Integer
        # @param RuleName: 编辑的规则名称
        # @type RuleName: String
        # @param Bypass: 放行时是否继续执行其它检查逻辑，继续执行地域封禁防护：geoip、继续执行CC策略防护：cc、继续执行WEB应用防护：owasp、继续执行AI引擎防护：ai、继续执行信息防泄漏防护：antileakage。如果勾选多个，则以“，”串接。
        # @type Bypass: String
        # @param SortId: 优先级，1~100的整数，数字越小，代表这条规则的执行优先级越高。
        # @type SortId: Integer
        # @param ExpireTime: 如果没有设置JobDateTime字段则用此字段，0表示永久生效，其它表示定时生效的截止时间（单位为秒）
        # @type ExpireTime: Integer
        # @param Strategies: 匹配条件数组
        # @type Strategies: Array
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param LogicalOp: 匹配条件的逻辑关系，支持and、or，分别表示多个逻辑匹配条件是与、或的关系
        # @type LogicalOp: String

        attr_accessor :Domain, :RuleId, :RuleName, :Bypass, :SortId, :ExpireTime, :Strategies, :JobType, :JobDateTime, :LogicalOp

        def initialize(domain=nil, ruleid=nil, rulename=nil, bypass=nil, sortid=nil, expiretime=nil, strategies=nil, jobtype=nil, jobdatetime=nil, logicalop=nil)
          @Domain = domain
          @RuleId = ruleid
          @RuleName = rulename
          @Bypass = bypass
          @SortId = sortid
          @ExpireTime = expiretime
          @Strategies = strategies
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @LogicalOp = logicalop
        end

        def deserialize(params)
          @Domain = params['Domain']
          @RuleId = params['RuleId']
          @RuleName = params['RuleName']
          @Bypass = params['Bypass']
          @SortId = params['SortId']
          @ExpireTime = params['ExpireTime']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @Strategies << strategy_tmp
            end
          end
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @LogicalOp = params['LogicalOp']
        end
      end

      # ModifyCustomWhiteRule返回参数结构体
      class ModifyCustomWhiteRuleResponse < TencentCloud::Common::AbstractModel
        # @param Success: 操作的状态码，如果所有的资源操作成功则返回的是成功的状态码，如果有资源操作失败则需要解析Message的内容来查看哪个资源失败
        # @type Success: :class:`Tencentcloud::Waf.v20180125.models.ResponseCode`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Success, :RequestId

        def initialize(success=nil, requestid=nil)
          @Success = success
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Success'].nil?
            @Success = ResponseCode.new
            @Success.deserialize(params['Success'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyCustomWhiteRuleStatus请求参数结构体
      class ModifyCustomWhiteRuleStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param RuleId: 规则ID
        # @type RuleId: Integer
        # @param Status: 开关的状态，1是开启、0是关闭
        # @type Status: Integer

        attr_accessor :Domain, :RuleId, :Status

        def initialize(domain=nil, ruleid=nil, status=nil)
          @Domain = domain
          @RuleId = ruleid
          @Status = status
        end

        def deserialize(params)
          @Domain = params['Domain']
          @RuleId = params['RuleId']
          @Status = params['Status']
        end
      end

      # ModifyCustomWhiteRuleStatus返回参数结构体
      class ModifyCustomWhiteRuleStatusResponse < TencentCloud::Common::AbstractModel
        # @param Success: 操作的状态码，如果所有的资源操作成功则返回的是成功的状态码，如果有资源操作失败则需要解析Message的内容来查看哪个资源失败
        # @type Success: :class:`Tencentcloud::Waf.v20180125.models.ResponseCode`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Success, :RequestId

        def initialize(success=nil, requestid=nil)
          @Success = success
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Success'].nil?
            @Success = ResponseCode.new
            @Success.deserialize(params['Success'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyDomainIpv6Status请求参数结构体
      class ModifyDomainIpv6StatusRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 需要修改的域名所属的实例ID
        # @type InstanceId: String
        # @param Domain: 需要修改的域名
        # @type Domain: String
        # @param DomainId: 需要修改的域名ID
        # @type DomainId: String
        # @param Status: 修改域名的Ipv6开关为Status （1:开启 2:关闭）
        # @type Status: Integer

        attr_accessor :InstanceId, :Domain, :DomainId, :Status

        def initialize(instanceid=nil, domain=nil, domainid=nil, status=nil)
          @InstanceId = instanceid
          @Domain = domain
          @DomainId = domainid
          @Status = status
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Domain = params['Domain']
          @DomainId = params['DomainId']
          @Status = params['Status']
        end
      end

      # ModifyDomainIpv6Status返回参数结构体
      class ModifyDomainIpv6StatusResponse < TencentCloud::Common::AbstractModel
        # @param Ipv6Status: 返回的状态 （0: 操作失败 1:操作成功 2:企业版以上不支持 3:企业版以下不支持 ）
        # @type Ipv6Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Ipv6Status, :RequestId

        def initialize(ipv6status=nil, requestid=nil)
          @Ipv6Status = ipv6status
          @RequestId = requestid
        end

        def deserialize(params)
          @Ipv6Status = params['Ipv6Status']
          @RequestId = params['RequestId']
        end
      end

      # ModifyDomainPostAction请求参数结构体
      class ModifyDomainPostActionRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param PostCLSAction: 0-关闭投递，1-开启投递
        # @type PostCLSAction: Integer
        # @param PostCKafkaAction: 0-关闭投递，1-开启投递
        # @type PostCKafkaAction: Integer

        attr_accessor :Domain, :PostCLSAction, :PostCKafkaAction

        def initialize(domain=nil, postclsaction=nil, postckafkaaction=nil)
          @Domain = domain
          @PostCLSAction = postclsaction
          @PostCKafkaAction = postckafkaaction
        end

        def deserialize(params)
          @Domain = params['Domain']
          @PostCLSAction = params['PostCLSAction']
          @PostCKafkaAction = params['PostCKafkaAction']
        end
      end

      # ModifyDomainPostAction返回参数结构体
      class ModifyDomainPostActionResponse < TencentCloud::Common::AbstractModel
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

      # ModifyDomainWhiteRule请求参数结构体
      class ModifyDomainWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 需要更改的规则的域名
        # @type Domain: String
        # @param Id: 白名单id
        # @type Id: Integer
        # @param Rules: 规则的id列表
        # @type Rules: Array
        # @param Url: 规则匹配路径
        # @type Url: String
        # @param Function: 规则匹配方法
        # @type Function: String
        # @param Status: 规则的开关状态，0表示关闭开关，1表示打开开关
        # @type Status: Integer

        attr_accessor :Domain, :Id, :Rules, :Url, :Function, :Status

        def initialize(domain=nil, id=nil, rules=nil, url=nil, function=nil, status=nil)
          @Domain = domain
          @Id = id
          @Rules = rules
          @Url = url
          @Function = function
          @Status = status
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Id = params['Id']
          @Rules = params['Rules']
          @Url = params['Url']
          @Function = params['Function']
          @Status = params['Status']
        end
      end

      # ModifyDomainWhiteRule返回参数结构体
      class ModifyDomainWhiteRuleResponse < TencentCloud::Common::AbstractModel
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

      # ModifyDomainsCLSStatus请求参数结构体
      class ModifyDomainsCLSStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domains: 需要修改的域名列表
        # @type Domains: Array
        # @param Status: CLS访问日志开关，0表示关闭，1表示开启
        # @type Status: Integer

        attr_accessor :Domains, :Status

        def initialize(domains=nil, status=nil)
          @Domains = domains
          @Status = status
        end

        def deserialize(params)
          unless params['Domains'].nil?
            @Domains = []
            params['Domains'].each do |i|
              domainuri_tmp = DomainURI.new
              domainuri_tmp.deserialize(i)
              @Domains << domainuri_tmp
            end
          end
          @Status = params['Status']
        end
      end

      # ModifyDomainsCLSStatus返回参数结构体
      class ModifyDomainsCLSStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyGenerateDeals请求参数结构体
      class ModifyGenerateDealsRequest < TencentCloud::Common::AbstractModel
        # @param Goods: 计费下单入参
        # @type Goods: Array

        attr_accessor :Goods

        def initialize(goods=nil)
          @Goods = goods
        end

        def deserialize(params)
          unless params['Goods'].nil?
            @Goods = []
            params['Goods'].each do |i|
              goods_tmp = Goods.new
              goods_tmp.deserialize(i)
              @Goods << goods_tmp
            end
          end
        end
      end

      # ModifyGenerateDeals返回参数结构体
      class ModifyGenerateDealsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 计费下单响应结构体
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.DealData`
        # @param Status: 1:成功，0:失败
        # @type Status: Integer
        # @param ReturnMessage: 返回message
        # @type ReturnMessage: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Status, :ReturnMessage, :RequestId

        def initialize(data=nil, status=nil, returnmessage=nil, requestid=nil)
          @Data = data
          @Status = status
          @ReturnMessage = returnmessage
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DealData.new
            @Data.deserialize(params['Data'])
          end
          @Status = params['Status']
          @ReturnMessage = params['ReturnMessage']
          @RequestId = params['RequestId']
        end
      end

      # ModifyHostFlowMode请求参数结构体
      class ModifyHostFlowModeRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param DomainId: 域名ID
        # @type DomainId: String
        # @param FlowMode: WAF流量模式。
        # 0：镜像模式（默认）
        # 1：清洗模式
        # @type FlowMode: Integer
        # @param InstanceID: 实例ID
        # @type InstanceID: String

        attr_accessor :Domain, :DomainId, :FlowMode, :InstanceID

        def initialize(domain=nil, domainid=nil, flowmode=nil, instanceid=nil)
          @Domain = domain
          @DomainId = domainid
          @FlowMode = flowmode
          @InstanceID = instanceid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @DomainId = params['DomainId']
          @FlowMode = params['FlowMode']
          @InstanceID = params['InstanceID']
        end
      end

      # ModifyHostFlowMode返回参数结构体
      class ModifyHostFlowModeResponse < TencentCloud::Common::AbstractModel
        # @param Success: 成功的状态码
        # @type Success: :class:`Tencentcloud::Waf.v20180125.models.ResponseCode`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Success, :RequestId

        def initialize(success=nil, requestid=nil)
          @Success = success
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Success'].nil?
            @Success = ResponseCode.new
            @Success.deserialize(params['Success'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyHostMode请求参数结构体
      class ModifyHostModeRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param DomainId: 域名ID
        # @type DomainId: String
        # @param Mode: 防护状态：
        # 10：规则观察&&AI关闭模式，11：规则观察&&AI观察模式，12：规则观察&&AI拦截模式
        # 20：规则拦截&&AI关闭模式，21：规则拦截&&AI观察模式，22：规则拦截&&AI拦截模式
        # @type Mode: Integer
        # @param Type: 0:修改防护模式，1:修改AI
        # @type Type: Integer
        # @param InstanceID: 实例ID
        # @type InstanceID: String
        # @param Edition: 实例类型
        # @type Edition: String

        attr_accessor :Domain, :DomainId, :Mode, :Type, :InstanceID, :Edition

        def initialize(domain=nil, domainid=nil, mode=nil, type=nil, instanceid=nil, edition=nil)
          @Domain = domain
          @DomainId = domainid
          @Mode = mode
          @Type = type
          @InstanceID = instanceid
          @Edition = edition
        end

        def deserialize(params)
          @Domain = params['Domain']
          @DomainId = params['DomainId']
          @Mode = params['Mode']
          @Type = params['Type']
          @InstanceID = params['InstanceID']
          @Edition = params['Edition']
        end
      end

      # ModifyHostMode返回参数结构体
      class ModifyHostModeResponse < TencentCloud::Common::AbstractModel
        # @param Success: 操作的状态码，如果所有的资源操作成功则返回的是成功的状态码，如果有资源操作失败则需要解析Message的内容来查看哪个资源失败
        # @type Success: :class:`Tencentcloud::Waf.v20180125.models.ResponseCode`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Success, :RequestId

        def initialize(success=nil, requestid=nil)
          @Success = success
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Success'].nil?
            @Success = ResponseCode.new
            @Success.deserialize(params['Success'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyHost请求参数结构体
      class ModifyHostRequest < TencentCloud::Common::AbstractModel
        # @param Host: <p>编辑的域名配置信息</p>
        # @type Host: :class:`Tencentcloud::Waf.v20180125.models.HostRecord`
        # @param InstanceID: <p>实例唯一ID</p>
        # @type InstanceID: String

        attr_accessor :Host, :InstanceID

        def initialize(host=nil, instanceid=nil)
          @Host = host
          @InstanceID = instanceid
        end

        def deserialize(params)
          unless params['Host'].nil?
            @Host = HostRecord.new
            @Host.deserialize(params['Host'])
          end
          @InstanceID = params['InstanceID']
        end
      end

      # ModifyHost返回参数结构体
      class ModifyHostResponse < TencentCloud::Common::AbstractModel
        # @param DomainId: <p>编辑的域名ID</p>
        # @type DomainId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DomainId, :RequestId

        def initialize(domainid=nil, requestid=nil)
          @DomainId = domainid
          @RequestId = requestid
        end

        def deserialize(params)
          @DomainId = params['DomainId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyHostStatus请求参数结构体
      class ModifyHostStatusRequest < TencentCloud::Common::AbstractModel
        # @param HostsStatus: 域名状态列表
        # @type HostsStatus: Array

        attr_accessor :HostsStatus

        def initialize(hostsstatus=nil)
          @HostsStatus = hostsstatus
        end

        def deserialize(params)
          unless params['HostsStatus'].nil?
            @HostsStatus = []
            params['HostsStatus'].each do |i|
              hoststatus_tmp = HostStatus.new
              hoststatus_tmp.deserialize(i)
              @HostsStatus << hoststatus_tmp
            end
          end
        end
      end

      # ModifyHostStatus返回参数结构体
      class ModifyHostStatusResponse < TencentCloud::Common::AbstractModel
        # @param Success: 成功的状态码，需要JSON解码后再使用，返回的格式是{"域名":"状态"}，成功的状态码为Success，其它的为失败的状态码（yunapi定义的错误码）
        # @type Success: :class:`Tencentcloud::Waf.v20180125.models.ResponseCode`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Success, :RequestId

        def initialize(success=nil, requestid=nil)
          @Success = success
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Success'].nil?
            @Success = ResponseCode.new
            @Success.deserialize(params['Success'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyInstanceAttackLogPost请求参数结构体
      class ModifyInstanceAttackLogPostRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param AttackLogPost: 攻击日志投递开关
        # @type AttackLogPost: Integer

        attr_accessor :InstanceId, :AttackLogPost

        def initialize(instanceid=nil, attacklogpost=nil)
          @InstanceId = instanceid
          @AttackLogPost = attacklogpost
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @AttackLogPost = params['AttackLogPost']
        end
      end

      # ModifyInstanceAttackLogPost返回参数结构体
      class ModifyInstanceAttackLogPostResponse < TencentCloud::Common::AbstractModel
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

      # ModifyInstanceElasticMode请求参数结构体
      class ModifyInstanceElasticModeRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param Mode: 弹性计费开关
        # @type Mode: Integer

        attr_accessor :InstanceId, :Mode

        def initialize(instanceid=nil, mode=nil)
          @InstanceId = instanceid
          @Mode = mode
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Mode = params['Mode']
        end
      end

      # ModifyInstanceElasticMode返回参数结构体
      class ModifyInstanceElasticModeResponse < TencentCloud::Common::AbstractModel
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

      # ModifyInstanceName请求参数结构体
      class ModifyInstanceNameRequest < TencentCloud::Common::AbstractModel
        # @param InstanceName: 新名称
        # @type InstanceName: String
        # @param InstanceID: 实例id
        # @type InstanceID: String
        # @param Edition: 实例版本，支持clb-waf、sparta-waf
        # @type Edition: String

        attr_accessor :InstanceName, :InstanceID, :Edition

        def initialize(instancename=nil, instanceid=nil, edition=nil)
          @InstanceName = instancename
          @InstanceID = instanceid
          @Edition = edition
        end

        def deserialize(params)
          @InstanceName = params['InstanceName']
          @InstanceID = params['InstanceID']
          @Edition = params['Edition']
        end
      end

      # ModifyInstanceName返回参数结构体
      class ModifyInstanceNameResponse < TencentCloud::Common::AbstractModel
        # @param ModifyCode: 修改状态：0为成功
        # @type ModifyCode: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ModifyCode, :RequestId

        def initialize(modifycode=nil, requestid=nil)
          @ModifyCode = modifycode
          @RequestId = requestid
        end

        def deserialize(params)
          @ModifyCode = params['ModifyCode']
          @RequestId = params['RequestId']
        end
      end

      # ModifyInstanceQpsLimit请求参数结构体
      class ModifyInstanceQpsLimitRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 套餐实例id
        # @type InstanceId: String
        # @param QpsLimit: qps上限
        # @type QpsLimit: Integer

        attr_accessor :InstanceId, :QpsLimit

        def initialize(instanceid=nil, qpslimit=nil)
          @InstanceId = instanceid
          @QpsLimit = qpslimit
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @QpsLimit = params['QpsLimit']
        end
      end

      # ModifyInstanceQpsLimit返回参数结构体
      class ModifyInstanceQpsLimitResponse < TencentCloud::Common::AbstractModel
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

      # ModifyInstanceRenewFlag请求参数结构体
      class ModifyInstanceRenewFlagRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param RenewFlag: 续费开关
        # @type RenewFlag: Integer

        attr_accessor :InstanceId, :RenewFlag

        def initialize(instanceid=nil, renewflag=nil)
          @InstanceId = instanceid
          @RenewFlag = renewflag
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @RenewFlag = params['RenewFlag']
        end
      end

      # ModifyInstanceRenewFlag返回参数结构体
      class ModifyInstanceRenewFlagResponse < TencentCloud::Common::AbstractModel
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

      # ModifyIpAccessControl请求参数结构体
      class ModifyIpAccessControlRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 具体域名如：test.qcloudwaf.com
        # 全局域名为：global
        # @type Domain: String
        # @param IpList: ip参数列表
        # @type IpList: Array
        # @param ActionType: IP黑白名单类型，40表示白名单，42表示黑名单
        # @type ActionType: Integer
        # @param RuleId: 规则ID
        # @type RuleId: Integer
        # @param ValidTS: valid_ts为有效日期，值为秒级时间戳（（如1680570420代表2023-04-04 09:07:00））
        # @type ValidTS: Integer
        # @param InstanceId: 实例Id
        # @type InstanceId: String
        # @param Edition: WAF实例类型，sparta-waf表示SAAS型WAF，clb-waf表示负载均衡型WAF
        # @type Edition: String
        # @param SourceType: 数据来源，batch表示批量防护IP黑白名单，custom或空表示单域名自定义IP黑白名单
        # @type SourceType: String
        # @param Note: 备注
        # @type Note: String
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时配置详情
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`

        attr_accessor :Domain, :IpList, :ActionType, :RuleId, :ValidTS, :InstanceId, :Edition, :SourceType, :Note, :JobType, :JobDateTime
        extend Gem::Deprecate
        deprecate :ValidTS, :none, 2026, 12
        deprecate :ValidTS=, :none, 2026, 12

        def initialize(domain=nil, iplist=nil, actiontype=nil, ruleid=nil, validts=nil, instanceid=nil, edition=nil, sourcetype=nil, note=nil, jobtype=nil, jobdatetime=nil)
          @Domain = domain
          @IpList = iplist
          @ActionType = actiontype
          @RuleId = ruleid
          @ValidTS = validts
          @InstanceId = instanceid
          @Edition = edition
          @SourceType = sourcetype
          @Note = note
          @JobType = jobtype
          @JobDateTime = jobdatetime
        end

        def deserialize(params)
          @Domain = params['Domain']
          @IpList = params['IpList']
          @ActionType = params['ActionType']
          @RuleId = params['RuleId']
          @ValidTS = params['ValidTS']
          @InstanceId = params['InstanceId']
          @Edition = params['Edition']
          @SourceType = params['SourceType']
          @Note = params['Note']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
        end
      end

      # ModifyIpAccessControl返回参数结构体
      class ModifyIpAccessControlResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLLMContentRule请求参数结构体
      class ModifyLLMContentRuleRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>名称</p>
        # @type Name: String
        # @param Priority: <p>优先级</p>
        # @type Priority: Integer
        # @param Status: <p>规则开关</p>
        # @type Status: Integer
        # @param CheckType: <p>检测范围，1：入向，2：出向，3：入向和出向</p>
        # @type CheckType: Integer
        # @param RuleItem: <p>检测内容匹配</p>
        # @type RuleItem: Array
        # @param Options: <p>匹配条件</p>
        # @type Options: Array
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param ActionType: <p>动作，观察monitor，拦截intercept</p>
        # @type ActionType: String
        # @param ResponseText: <p>响应提示内容</p>
        # @type ResponseText: String
        # @param SessionApplied: <p>规则需要启用的SessionID</p>
        # @type SessionApplied: Array
        # @param RuleId: <p>规则ID，新增时填0</p>
        # @type RuleId: String
        # @param PageId: <p>拦截页面id</p>
        # @type PageId: Integer
        # @param ContentLogicalOp: <p>检测内容and or表达式,默认为and</p>
        # @type ContentLogicalOp: String
        # @param InstanceId: <p>实例id，必填项</p>
        # @type InstanceId: String
        # @param ReplyType: <p>代答类型：1-内置可信模型安全代答，2-自定义代答(ActionType=reply)时生效</p><p>枚举值：</p><ul><li>1： 内置可信模型安全代答</li><li>2： 自定义代答(ActionType=reply)时生效</li></ul>
        # @type ReplyType: Integer
        # @param CustomReplyRuleId: <p>自定义回答模板</p>
        # @type CustomReplyRuleId: String
        # @param ModalType: <p>模态类型：0-文本（默认），1-图片</p><p>枚举值：</p><ul><li>0： 文本</li><li>1： 图片</li></ul>
        # @type ModalType: Integer
        # @param Category: <p>规则类别：black-普通规则(默认)，white-白名单规则；空值按black处理。white时ActionType仅允许pass(放行)，RuleItem支持白名单匹配字段(Key: ip/geo/type/content/chat_id/user_id/tool_name/tool_args/keyword_whitelist；Op: belong/not_belong/equal/not_equal/contain/not_contain/prefix/suffix/wildcard)</p>
        # @type Category: String
        # @param Domains: <p>白名单规则生效范围：多个serviceId/domain列表（Category=white时使用），表示该白名单规则同时生效于哪些域名/serviceId。黑名单规则不使用此字段。</p>
        # @type Domains: Array
        # @param AppliedModules: <p>加白生效模块type列表（Category=white时使用），表示该白名单规则命中后对哪些防护模块生效(放行)。取值：2-算力消耗规则，3-自定义防护规则，4-ToolCall防护，5-提示词攻击防护，6-内容合规检测，7-敏感数据检测。</p>
        # @type AppliedModules: Array
        # @param RiskLevel: <p>严重程度：critical-超高危，high-高危，medium-中危(默认)，low-低危。命中该规则时攻击日志按此展示风险等级；不传或空值按medium处理。</p><p>枚举值：</p><ul><li>critical： 超高危</li><li>high： 高危</li><li>medium： 中危(默认)</li><li>low： 低危</li></ul>
        # @type RiskLevel: String

        attr_accessor :Name, :Priority, :Status, :CheckType, :RuleItem, :Options, :Domain, :ActionType, :ResponseText, :SessionApplied, :RuleId, :PageId, :ContentLogicalOp, :InstanceId, :ReplyType, :CustomReplyRuleId, :ModalType, :Category, :Domains, :AppliedModules, :RiskLevel

        def initialize(name=nil, priority=nil, status=nil, checktype=nil, ruleitem=nil, options=nil, domain=nil, actiontype=nil, responsetext=nil, sessionapplied=nil, ruleid=nil, pageid=nil, contentlogicalop=nil, instanceid=nil, replytype=nil, customreplyruleid=nil, modaltype=nil, category=nil, domains=nil, appliedmodules=nil, risklevel=nil)
          @Name = name
          @Priority = priority
          @Status = status
          @CheckType = checktype
          @RuleItem = ruleitem
          @Options = options
          @Domain = domain
          @ActionType = actiontype
          @ResponseText = responsetext
          @SessionApplied = sessionapplied
          @RuleId = ruleid
          @PageId = pageid
          @ContentLogicalOp = contentlogicalop
          @InstanceId = instanceid
          @ReplyType = replytype
          @CustomReplyRuleId = customreplyruleid
          @ModalType = modaltype
          @Category = category
          @Domains = domains
          @AppliedModules = appliedmodules
          @RiskLevel = risklevel
        end

        def deserialize(params)
          @Name = params['Name']
          @Priority = params['Priority']
          @Status = params['Status']
          @CheckType = params['CheckType']
          unless params['RuleItem'].nil?
            @RuleItem = []
            params['RuleItem'].each do |i|
              ruleitem_tmp = RuleItem.new
              ruleitem_tmp.deserialize(i)
              @RuleItem << ruleitem_tmp
            end
          end
          unless params['Options'].nil?
            @Options = []
            params['Options'].each do |i|
              llmoptionsitem_tmp = LLMOptionsItem.new
              llmoptionsitem_tmp.deserialize(i)
              @Options << llmoptionsitem_tmp
            end
          end
          @Domain = params['Domain']
          @ActionType = params['ActionType']
          @ResponseText = params['ResponseText']
          @SessionApplied = params['SessionApplied']
          @RuleId = params['RuleId']
          @PageId = params['PageId']
          @ContentLogicalOp = params['ContentLogicalOp']
          @InstanceId = params['InstanceId']
          @ReplyType = params['ReplyType']
          @CustomReplyRuleId = params['CustomReplyRuleId']
          @ModalType = params['ModalType']
          @Category = params['Category']
          @Domains = params['Domains']
          @AppliedModules = params['AppliedModules']
          @RiskLevel = params['RiskLevel']
        end
      end

      # ModifyLLMContentRule返回参数结构体
      class ModifyLLMContentRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleId: <p>操作的RuleId</p>
        # @type RuleId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleId, :RequestId

        def initialize(ruleid=nil, requestid=nil)
          @RuleId = ruleid
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyLLMContentRuleStatus请求参数结构体
      class ModifyLLMContentRuleStatusRequest < TencentCloud::Common::AbstractModel
        # @param Status: <p>状态</p>
        # @type Status: Integer
        # @param Ids: <p>Id列表</p>
        # @type Ids: Array
        # @param Domain: <p>域名</p>
        # @type Domain: String

        attr_accessor :Status, :Ids, :Domain

        def initialize(status=nil, ids=nil, domain=nil)
          @Status = status
          @Ids = ids
          @Domain = domain
        end

        def deserialize(params)
          @Status = params['Status']
          @Ids = params['Ids']
          @Domain = params['Domain']
        end
      end

      # ModifyLLMContentRuleStatus返回参数结构体
      class ModifyLLMContentRuleStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLLMKeywordLibrary请求参数结构体
      class ModifyLLMKeywordLibraryRequest < TencentCloud::Common::AbstractModel
        # @param LibList: 新增的关键词库列表
        # @type LibList: Array

        attr_accessor :LibList

        def initialize(liblist=nil)
          @LibList = liblist
        end

        def deserialize(params)
          unless params['LibList'].nil?
            @LibList = []
            params['LibList'].each do |i|
              llmkeywordlibrary_tmp = LLMKeywordLibrary.new
              llmkeywordlibrary_tmp.deserialize(i)
              @LibList << llmkeywordlibrary_tmp
            end
          end
        end
      end

      # ModifyLLMKeywordLibrary返回参数结构体
      class ModifyLLMKeywordLibraryResponse < TencentCloud::Common::AbstractModel
        # @param RuleIds: 成功创建的列表id
        # @type RuleIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleIds, :RequestId

        def initialize(ruleids=nil, requestid=nil)
          @RuleIds = ruleids
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleIds = params['RuleIds']
          @RequestId = params['RequestId']
        end
      end

      # ModifyLLMSdkAccess请求参数结构体
      class ModifyLLMSdkAccessRequest < TencentCloud::Common::AbstractModel
        # @param Name: 要接入的应用名称
        # @type Name: String
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param Domain: serviceid
        # @type Domain: String
        # @param Remark: 备注
        # @type Remark: String

        attr_accessor :Name, :InstanceId, :Domain, :Remark

        def initialize(name=nil, instanceid=nil, domain=nil, remark=nil)
          @Name = name
          @InstanceId = instanceid
          @Domain = domain
          @Remark = remark
        end

        def deserialize(params)
          @Name = params['Name']
          @InstanceId = params['InstanceId']
          @Domain = params['Domain']
          @Remark = params['Remark']
        end
      end

      # ModifyLLMSdkAccess返回参数结构体
      class ModifyLLMSdkAccessResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLLMStatus请求参数结构体
      class ModifyLLMStatusRequest < TencentCloud::Common::AbstractModel
        # @param Status: <p>开关状态。true：开启，false：关闭。</p>
        # @type Status: Boolean
        # @param Domain: <p>需要操作的域名或者serviceid</p>
        # @type Domain: String
        # @param SwitchType: <p>开关类型，用于指定要操作的防护模块开关。取值如下：<br>1：防护总开关，控制大模型防护功能的全局开启/关闭。<br>2：算力消耗防护规则开关，控制算力消耗限制功能的开启/关闭。<br>3：自定义防护规则开关，控制内容安全自定义规则功能的开启/关闭。<br>4：ToolCall 防护开关，控制工具调用安全检测功能的开启/关闭。<br>5：提示词攻击防护开关，控制提示词注入/越狱攻击检测功能的开启/关闭。<br>6：内容合规检测开关，控制输入输出内容合规检测功能的开启/关闭。<br>7：敏感数据检测开关，控制敏感信息泄露检测（DLP）功能的开启/关闭。<br>8：Skill 安全检测开关，控制 Skill/Plugin 调用安全检测功能的开启/关闭。<br>9：意图行为检测开关，控制用户意图识别与行为检测功能的开启/关闭。<br>10：恶意URL检测开关，控制响应中恶意链接检测功能的开启/关闭。</p>
        # @type SwitchType: Integer
        # @param InstanceId: <p>WAF 实例 ID，表示当前操作所属的 WAF 实例。可通过 DescribeInstances 接口获取。</p>
        # @type InstanceId: String

        attr_accessor :Status, :Domain, :SwitchType, :InstanceId

        def initialize(status=nil, domain=nil, switchtype=nil, instanceid=nil)
          @Status = status
          @Domain = domain
          @SwitchType = switchtype
          @InstanceId = instanceid
        end

        def deserialize(params)
          @Status = params['Status']
          @Domain = params['Domain']
          @SwitchType = params['SwitchType']
          @InstanceId = params['InstanceId']
        end
      end

      # ModifyLLMStatus返回参数结构体
      class ModifyLLMStatusResponse < TencentCloud::Common::AbstractModel
        # @param Res: <p>操作结果，成功时返回 &quot;Success&quot;。</p>
        # @type Res: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Res, :RequestId

        def initialize(res=nil, requestid=nil)
          @Res = res
          @RequestId = requestid
        end

        def deserialize(params)
          @Res = params['Res']
          @RequestId = params['RequestId']
        end
      end

      # ModifyLLMWafDLPRule请求参数结构体
      class ModifyLLMWafDLPRuleRequest < TencentCloud::Common::AbstractModel
        # @param RuleIds: <p>要修改的规则id列表</p>
        # @type RuleIds: Array
        # @param ServiceId: <p>SDK 模式传 ServiceId（与 Domain 二选一）</p>
        # @type ServiceId: String
        # @param RuleAction: <p>动作</p>
        # @type RuleAction: String
        # @param Status: <p>开关</p>
        # @type Status: Integer
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String
        # @param Direction: <p>检测方向：1是入向，2是出向，3是入向和出向都检测</p>
        # @type Direction: Integer
        # @param Domain: <p>域名模式传 Domain（与 ServiceId 二选一）</p>
        # @type Domain: String

        attr_accessor :RuleIds, :ServiceId, :RuleAction, :Status, :InstanceId, :Direction, :Domain

        def initialize(ruleids=nil, serviceid=nil, ruleaction=nil, status=nil, instanceid=nil, direction=nil, domain=nil)
          @RuleIds = ruleids
          @ServiceId = serviceid
          @RuleAction = ruleaction
          @Status = status
          @InstanceId = instanceid
          @Direction = direction
          @Domain = domain
        end

        def deserialize(params)
          @RuleIds = params['RuleIds']
          @ServiceId = params['ServiceId']
          @RuleAction = params['RuleAction']
          @Status = params['Status']
          @InstanceId = params['InstanceId']
          @Direction = params['Direction']
          @Domain = params['Domain']
        end
      end

      # ModifyLLMWafDLPRule返回参数结构体
      class ModifyLLMWafDLPRuleResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLLMWafProtectRule请求参数结构体
      class ModifyLLMWafProtectRuleRequest < TencentCloud::Common::AbstractModel
        # @param RuleIds: <p>要修改的规则id列表</p>
        # @type RuleIds: Array
        # @param ServiceId: <p>SDK 模式传 ServiceId（与 Domain 二选一）</p>
        # @type ServiceId: String
        # @param RuleAction: <p>规则动作</p>
        # @type RuleAction: String
        # @param Status: <p>开关</p>
        # @type Status: Integer
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String
        # @param Direction: <p>检测方向：1是入向，2是出向，3是入向和出向都检测</p>
        # @type Direction: Integer
        # @param Domain: <p>域名模式传 Domain（与 ServiceId 二选一）</p>
        # @type Domain: String

        attr_accessor :RuleIds, :ServiceId, :RuleAction, :Status, :InstanceId, :Direction, :Domain

        def initialize(ruleids=nil, serviceid=nil, ruleaction=nil, status=nil, instanceid=nil, direction=nil, domain=nil)
          @RuleIds = ruleids
          @ServiceId = serviceid
          @RuleAction = ruleaction
          @Status = status
          @InstanceId = instanceid
          @Direction = direction
          @Domain = domain
        end

        def deserialize(params)
          @RuleIds = params['RuleIds']
          @ServiceId = params['ServiceId']
          @RuleAction = params['RuleAction']
          @Status = params['Status']
          @InstanceId = params['InstanceId']
          @Direction = params['Direction']
          @Domain = params['Domain']
        end
      end

      # ModifyLLMWafProtectRule返回参数结构体
      class ModifyLLMWafProtectRuleResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLLMWafToolCallRule请求参数结构体
      class ModifyLLMWafToolCallRuleRequest < TencentCloud::Common::AbstractModel
        # @param ServiceId: <p>服务ID</p>
        # @type ServiceId: String
        # @param RuleIds: <p>要修改的规则id列表</p>
        # @type RuleIds: Array
        # @param RuleAction: <p>规则动作</p>
        # @type RuleAction: String
        # @param Status: <p>开关</p>
        # @type Status: Integer
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String

        attr_accessor :ServiceId, :RuleIds, :RuleAction, :Status, :InstanceId

        def initialize(serviceid=nil, ruleids=nil, ruleaction=nil, status=nil, instanceid=nil)
          @ServiceId = serviceid
          @RuleIds = ruleids
          @RuleAction = ruleaction
          @Status = status
          @InstanceId = instanceid
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
          @RuleIds = params['RuleIds']
          @RuleAction = params['RuleAction']
          @Status = params['Status']
          @InstanceId = params['InstanceId']
        end
      end

      # ModifyLLMWafToolCallRule返回参数结构体
      class ModifyLLMWafToolCallRuleResponse < TencentCloud::Common::AbstractModel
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

      # ModifyModuleStatus请求参数结构体
      class ModifyModuleStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: <p>需要设置的domain</p>
        # @type Domain: String
        # @param WebSecurity: <p>Web 安全模块开关，0或1</p>
        # @type WebSecurity: Integer
        # @param AccessControl: <p>访问控制模块开关，0或者1</p>
        # @type AccessControl: Integer
        # @param CcProtection: <p>CC模块开关，0或者1</p>
        # @type CcProtection: Integer
        # @param ApiProtection: <p>API安全模块开关，0或者1</p>
        # @type ApiProtection: Integer
        # @param ApiDetect: <p>API安全检测开关，0关闭1开启</p>
        # @type ApiDetect: Integer
        # @param AntiTamper: <p>防篡改模块开关，0或者1</p>
        # @type AntiTamper: Integer
        # @param AntiLeakage: <p>防泄漏模块开关，0或者1</p>
        # @type AntiLeakage: Integer
        # @param RateLimit: <p>限流模块开关，0或1</p>
        # @type RateLimit: Integer
        # @param GzipAnalysis: <p>gzip 开关</p>
        # @type GzipAnalysis: Integer

        attr_accessor :Domain, :WebSecurity, :AccessControl, :CcProtection, :ApiProtection, :ApiDetect, :AntiTamper, :AntiLeakage, :RateLimit, :GzipAnalysis

        def initialize(domain=nil, websecurity=nil, accesscontrol=nil, ccprotection=nil, apiprotection=nil, apidetect=nil, antitamper=nil, antileakage=nil, ratelimit=nil, gzipanalysis=nil)
          @Domain = domain
          @WebSecurity = websecurity
          @AccessControl = accesscontrol
          @CcProtection = ccprotection
          @ApiProtection = apiprotection
          @ApiDetect = apidetect
          @AntiTamper = antitamper
          @AntiLeakage = antileakage
          @RateLimit = ratelimit
          @GzipAnalysis = gzipanalysis
        end

        def deserialize(params)
          @Domain = params['Domain']
          @WebSecurity = params['WebSecurity']
          @AccessControl = params['AccessControl']
          @CcProtection = params['CcProtection']
          @ApiProtection = params['ApiProtection']
          @ApiDetect = params['ApiDetect']
          @AntiTamper = params['AntiTamper']
          @AntiLeakage = params['AntiLeakage']
          @RateLimit = params['RateLimit']
          @GzipAnalysis = params['GzipAnalysis']
        end
      end

      # ModifyModuleStatus返回参数结构体
      class ModifyModuleStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyObject请求参数结构体
      class ModifyObjectRequest < TencentCloud::Common::AbstractModel
        # @param ObjectId: <p>修改对象标识</p>
        # @type ObjectId: String
        # @param OpType: <p>改动作类型:Status修改开关，InstanceId绑定实例, Proxy设置代理状态</p>
        # @type OpType: String
        # @param Status: <p>新的Waf开关状态，如果和已有状态相同认为修改成功。状态可以为0或1</p>
        # @type Status: Integer
        # @param InstanceId: <p>新的实例ID，如果和已绑定的实例相同认为修改成功</p>
        # @type InstanceId: String
        # @param Proxy: <p>是否开启代理，0:不开启,1:以XFF的第一个IP地址作为客户端IP,2:以remote_addr作为客户端IP,3:从指定的头部字段获取客户端IP，字段通过IpHeaders字段给出(OpType为Status或Proxy时，该值有效)</p>
        # @type Proxy: Integer
        # @param IpHeaders: <p>IsCdn=3时，需要填此参数，表示自定义header(OpType为Status或Proxy时，该值有效)</p>
        # @type IpHeaders: Array
        # @param MemberAppId: <p>对象所属集团成员appid</p>
        # @type MemberAppId: Integer
        # @param MemberUin: <p>对象所属集团成员uin</p>
        # @type MemberUin: String
        # @param Tags: <p>标签信息</p>
        # @type Tags: Array

        attr_accessor :ObjectId, :OpType, :Status, :InstanceId, :Proxy, :IpHeaders, :MemberAppId, :MemberUin, :Tags

        def initialize(objectid=nil, optype=nil, status=nil, instanceid=nil, proxy=nil, ipheaders=nil, memberappid=nil, memberuin=nil, tags=nil)
          @ObjectId = objectid
          @OpType = optype
          @Status = status
          @InstanceId = instanceid
          @Proxy = proxy
          @IpHeaders = ipheaders
          @MemberAppId = memberappid
          @MemberUin = memberuin
          @Tags = tags
        end

        def deserialize(params)
          @ObjectId = params['ObjectId']
          @OpType = params['OpType']
          @Status = params['Status']
          @InstanceId = params['InstanceId']
          @Proxy = params['Proxy']
          @IpHeaders = params['IpHeaders']
          @MemberAppId = params['MemberAppId']
          @MemberUin = params['MemberUin']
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

      # ModifyObject返回参数结构体
      class ModifyObjectResponse < TencentCloud::Common::AbstractModel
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

      # ModifyObjects请求参数结构体
      class ModifyObjectsRequest < TencentCloud::Common::AbstractModel
        # @param ObjectId: 修改对象标识
        # @type ObjectId: Array
        # @param OpType: 改动作类型:InstanceId绑定实例；UnbindInstance解绑实例。
        # @type OpType: String
        # @param InstanceId: 新的实例ID，如果和已绑定的实例相同认为修改成功
        # @type InstanceId: String
        # @param Objects: 对象列表，仅跨账号接入使用
        # @type Objects: Array

        attr_accessor :ObjectId, :OpType, :InstanceId, :Objects

        def initialize(objectid=nil, optype=nil, instanceid=nil, objects=nil)
          @ObjectId = objectid
          @OpType = optype
          @InstanceId = instanceid
          @Objects = objects
        end

        def deserialize(params)
          @ObjectId = params['ObjectId']
          @OpType = params['OpType']
          @InstanceId = params['InstanceId']
          unless params['Objects'].nil?
            @Objects = []
            params['Objects'].each do |i|
              object_tmp = Object.new
              object_tmp.deserialize(i)
              @Objects << object_tmp
            end
          end
        end
      end

      # ModifyObjects返回参数结构体
      class ModifyObjectsResponse < TencentCloud::Common::AbstractModel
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

      # ModifyOwaspDomainUpdateStatus请求参数结构体
      class ModifyOwaspDomainUpdateStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param UpdateStatus: 新规则状态，0为关闭，1为开启，2为仅观察
        # @type UpdateStatus: Integer

        attr_accessor :Domain, :UpdateStatus

        def initialize(domain=nil, updatestatus=nil)
          @Domain = domain
          @UpdateStatus = updatestatus
        end

        def deserialize(params)
          @Domain = params['Domain']
          @UpdateStatus = params['UpdateStatus']
        end
      end

      # ModifyOwaspDomainUpdateStatus返回参数结构体
      class ModifyOwaspDomainUpdateStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyOwaspRuleStatus请求参数结构体
      class ModifyOwaspRuleStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param RuleStatus: 规则开关，0：关闭、1：开启、2：只观察
        # @type RuleStatus: Integer
        # @param SelectAll: 是否全选
        # @type SelectAll: Boolean
        # @param RuleIDs: 规则ID列表
        # @type RuleIDs: Array
        # @param TypeId: 如果反转需要传入类型
        # @type TypeId: Integer
        # @param Reason: 修改原因 0：无(兼容记录为空) 1：业务自身特性误报避免 2：规则误报上报 3：核心业务规则灰度 4：其它
        # @type Reason: Integer

        attr_accessor :Domain, :RuleStatus, :SelectAll, :RuleIDs, :TypeId, :Reason

        def initialize(domain=nil, rulestatus=nil, selectall=nil, ruleids=nil, typeid=nil, reason=nil)
          @Domain = domain
          @RuleStatus = rulestatus
          @SelectAll = selectall
          @RuleIDs = ruleids
          @TypeId = typeid
          @Reason = reason
        end

        def deserialize(params)
          @Domain = params['Domain']
          @RuleStatus = params['RuleStatus']
          @SelectAll = params['SelectAll']
          @RuleIDs = params['RuleIDs']
          @TypeId = params['TypeId']
          @Reason = params['Reason']
        end
      end

      # ModifyOwaspRuleStatus返回参数结构体
      class ModifyOwaspRuleStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyOwaspRuleTypeAction请求参数结构体
      class ModifyOwaspRuleTypeActionRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param TypeIDs: 规则类型ID列表
        # @type TypeIDs: Array
        # @param RuleTypeAction: 规则类型的防护模式，0：观察、1：拦截
        # @type RuleTypeAction: Integer

        attr_accessor :Domain, :TypeIDs, :RuleTypeAction

        def initialize(domain=nil, typeids=nil, ruletypeaction=nil)
          @Domain = domain
          @TypeIDs = typeids
          @RuleTypeAction = ruletypeaction
        end

        def deserialize(params)
          @Domain = params['Domain']
          @TypeIDs = params['TypeIDs']
          @RuleTypeAction = params['RuleTypeAction']
        end
      end

      # ModifyOwaspRuleTypeAction返回参数结构体
      class ModifyOwaspRuleTypeActionResponse < TencentCloud::Common::AbstractModel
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

      # ModifyOwaspRuleTypeLevel请求参数结构体
      class ModifyOwaspRuleTypeLevelRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param TypeIDs: 规则类型ID列表
        # @type TypeIDs: Array
        # @param RuleTypeLevel: 规则的防护等级，100：宽松、200：正常、300：严格、400：超严格
        # @type RuleTypeLevel: Integer

        attr_accessor :Domain, :TypeIDs, :RuleTypeLevel

        def initialize(domain=nil, typeids=nil, ruletypelevel=nil)
          @Domain = domain
          @TypeIDs = typeids
          @RuleTypeLevel = ruletypelevel
        end

        def deserialize(params)
          @Domain = params['Domain']
          @TypeIDs = params['TypeIDs']
          @RuleTypeLevel = params['RuleTypeLevel']
        end
      end

      # ModifyOwaspRuleTypeLevel返回参数结构体
      class ModifyOwaspRuleTypeLevelResponse < TencentCloud::Common::AbstractModel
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

      # ModifyOwaspRuleTypeStatus请求参数结构体
      class ModifyOwaspRuleTypeStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param TypeIDs: 规则类型ID列表
        # @type TypeIDs: Array
        # @param RuleTypeStatus: 规则类型的开关状态，0：关闭、1：开启
        # @type RuleTypeStatus: Integer

        attr_accessor :Domain, :TypeIDs, :RuleTypeStatus

        def initialize(domain=nil, typeids=nil, ruletypestatus=nil)
          @Domain = domain
          @TypeIDs = typeids
          @RuleTypeStatus = ruletypestatus
        end

        def deserialize(params)
          @Domain = params['Domain']
          @TypeIDs = params['TypeIDs']
          @RuleTypeStatus = params['RuleTypeStatus']
        end
      end

      # ModifyOwaspRuleTypeStatus返回参数结构体
      class ModifyOwaspRuleTypeStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyOwaspWhiteRule请求参数结构体
      class ModifyOwaspWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param RuleId: 规则ID
        # @type RuleId: Integer
        # @param Name: 规则名称
        # @type Name: String
        # @param Domain: 域名
        # @type Domain: String
        # @param Strategies: 规则匹配策略列表
        # @type Strategies: Array
        # @param Ids: 加白的规则ID列表
        # @type Ids: Array
        # @param Type: 加白的类型，0:按照特定规则ID加白, 1:按照规则类型加白
        # @type Type: Integer
        # @param JobType: 规则执行的方式，TimedJob为定时执行，CronJob为周期执行
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param ExpireTime: 如果没有设置JobDateTime字段则用此字段，0表示永久生效，其它表示定时生效的截止时间（单位为秒）
        # @type ExpireTime: Integer
        # @param Status: 规则状态，0：关闭、1：开启，默认为开启
        # @type Status: Integer
        # @param LogicalOp: 匹配条件的逻辑关系，支持and、or，分别表示多个逻辑匹配条件是与、或的关系
        # @type LogicalOp: String

        attr_accessor :RuleId, :Name, :Domain, :Strategies, :Ids, :Type, :JobType, :JobDateTime, :ExpireTime, :Status, :LogicalOp

        def initialize(ruleid=nil, name=nil, domain=nil, strategies=nil, ids=nil, type=nil, jobtype=nil, jobdatetime=nil, expiretime=nil, status=nil, logicalop=nil)
          @RuleId = ruleid
          @Name = name
          @Domain = domain
          @Strategies = strategies
          @Ids = ids
          @Type = type
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @ExpireTime = expiretime
          @Status = status
          @LogicalOp = logicalop
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @Name = params['Name']
          @Domain = params['Domain']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @Strategies << strategy_tmp
            end
          end
          @Ids = params['Ids']
          @Type = params['Type']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @ExpireTime = params['ExpireTime']
          @Status = params['Status']
          @LogicalOp = params['LogicalOp']
        end
      end

      # ModifyOwaspWhiteRule返回参数结构体
      class ModifyOwaspWhiteRuleResponse < TencentCloud::Common::AbstractModel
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

      # ModifyProtectGroup请求参数结构体
      class ModifyProtectGroupRequest < TencentCloud::Common::AbstractModel
        # @param Name: 防护对象组名称
        # @type Name: String
        # @param GroupId: 防护对象组ID
        # @type GroupId: Integer
        # @param Remark: 防护对象组备注
        # @type Remark: String
        # @param Domains: 防护对象组的应用范围
        # @type Domains: Array

        attr_accessor :Name, :GroupId, :Remark, :Domains

        def initialize(name=nil, groupid=nil, remark=nil, domains=nil)
          @Name = name
          @GroupId = groupid
          @Remark = remark
          @Domains = domains
        end

        def deserialize(params)
          @Name = params['Name']
          @GroupId = params['GroupId']
          @Remark = params['Remark']
          @Domains = params['Domains']
        end
      end

      # ModifyProtectGroup返回参数结构体
      class ModifyProtectGroupResponse < TencentCloud::Common::AbstractModel
        # @param GroupId: 防护对象组的ID
        # @type GroupId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :GroupId, :RequestId

        def initialize(groupid=nil, requestid=nil)
          @GroupId = groupid
          @RequestId = requestid
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyProtectionLevel请求参数结构体
      class ModifyProtectionLevelRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 客户域名
        # @type Domain: String
        # @param Level: 防护等级,100,200,300
        # @type Level: Integer

        attr_accessor :Domain, :Level

        def initialize(domain=nil, level=nil)
          @Domain = domain
          @Level = level
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Level = params['Level']
        end
      end

      # ModifyProtectionLevel返回参数结构体
      class ModifyProtectionLevelResponse < TencentCloud::Common::AbstractModel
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

      # ModifyProtectionStatus请求参数结构体
      class ModifyProtectionStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Status: 1：开启WAF开关，0：关闭WAF开关
        # @type Status: Integer
        # @param Edition: WAF的版本，clb-waf代表负载均衡WAF、sparta-waf代表SaaS WAF，默认是sparta-waf。
        # @type Edition: String

        attr_accessor :Domain, :Status, :Edition

        def initialize(domain=nil, status=nil, edition=nil)
          @Domain = domain
          @Status = status
          @Edition = edition
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Status = params['Status']
          @Edition = params['Edition']
        end
      end

      # ModifyProtectionStatus返回参数结构体
      class ModifyProtectionStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifySpartaProtectionMode请求参数结构体
      class ModifySpartaProtectionModeRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Mode: 防护状态：
        # 10：规则观察&&AI关闭模式，11：规则观察&&AI观察模式，12：规则观察&&AI拦截模式
        # 20：规则拦截&&AI关闭模式，21：规则拦截&&AI观察模式，22：规则拦截&&AI拦截模式
        # @type Mode: Integer
        # @param Edition: WAF的版本，clb-waf代表负载均衡WAF、sparta-waf代表SaaS WAF，默认是sparta-waf。
        # @type Edition: String
        # @param Type: 0是修改规则引擎状态，1是修改AI的状态
        # @type Type: Integer
        # @param InstanceID: 实例id
        # @type InstanceID: String

        attr_accessor :Domain, :Mode, :Edition, :Type, :InstanceID

        def initialize(domain=nil, mode=nil, edition=nil, type=nil, instanceid=nil)
          @Domain = domain
          @Mode = mode
          @Edition = edition
          @Type = type
          @InstanceID = instanceid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Mode = params['Mode']
          @Edition = params['Edition']
          @Type = params['Type']
          @InstanceID = params['InstanceID']
        end
      end

      # ModifySpartaProtectionMode返回参数结构体
      class ModifySpartaProtectionModeResponse < TencentCloud::Common::AbstractModel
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

      # ModifySpartaProtection请求参数结构体
      class ModifySpartaProtectionRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param DomainId: 必填项。域名唯一ID
        # @type DomainId: String
        # @param InstanceID: 必填项。域名所属实例id
        # @type InstanceID: String
        # @param CertType: 证书类型。0：仅配置HTTP监听端口，没有证书1：证书来源为自有证书2：证书来源为托管证书
        # @type CertType: Integer
        # @param Cert: CertType为1时，需要填充此参数，表示自有证书的证书链
        # @type Cert: String
        # @param PrivateKey: CertType为1时，需要填充此参数，表示自有证书的私钥
        # @type PrivateKey: String
        # @param SSLId: CertType为2时，需要填充此参数，表示腾讯云SSL平台托管的证书id
        # @type SSLId: String
        # @param IsCdn: waf前是否部署有七层代理服务。0：没有部署代理服务1：有部署代理服务，waf将使用XFF获取客户端IP2：有部署代理服务，waf将使用remote_addr获取客户端IP3：有部署代理服务，waf将使用ip_headers中的自定义header获取客户端IP
        # @type IsCdn: Integer
        # @param UpstreamScheme: 服务配置有HTTPS端口时，HTTPS的回源协议。
        # http：使用http协议回源，和HttpsUpstreamPort配合使用
        # https：使用https协议回源
        # @type UpstreamScheme: String
        # @param HttpsUpstreamPort: HTTPS回源端口,仅UpstreamScheme为http时需要填当前字段
        # @type HttpsUpstreamPort: String
        # @param HttpsRewrite: 是否开启HTTP强制跳转到HTTPS。0：不强制跳转1：开启强制跳转
        # @type HttpsRewrite: Integer
        # @param UpstreamType: 回源类型。0：通过IP回源1：通过域名回源
        # @type UpstreamType: Integer
        # @param UpstreamDomain: 域名回源时的回源域名。UpstreamType为1时，需要填充此字段
        # @type UpstreamDomain: String
        # @param SrcList: IP回源时的回源IP列表。UpstreamType为0时，需要填充此字段
        # @type SrcList: Array
        # @param IsHttp2: 是否开启HTTP2，需要开启HTTPS协议支持。0：关闭1：开启
        # @type IsHttp2: Integer
        # @param IsWebsocket: 是否开启WebSocket支持。0：关闭1：开启
        # @type IsWebsocket: Integer
        # @param LoadBalance: 回源负载均衡策略。0：轮询1：IP hash2：加权轮询
        # @type LoadBalance: Integer
        # @param IsGray: 是否开启灰度，0表示不开启灰度。
        # @type IsGray: Integer
        # @param Edition: 域名所属实例类型
        # @type Edition: String
        # @param Ports: 端口信息，可通过DescribeDomains接口获取具体参数信息。
        # @type Ports: Array
        # @param IsKeepAlive: 是否开启长连接。0： 短连接1： 长连接
        # @type IsKeepAlive: String
        # @param Anycast: 目前填0即可。anycast IP类型开关： 0 普通IP 1 Anycast IP
        # @type Anycast: Integer
        # @param Weights: 回源IP列表各IP的权重，和SrcList一一对应。当且仅当UpstreamType为0，并且SrcList有多个IP，并且LoadBalance为2时需要填写，否则填 []
        # @type Weights: Array
        # @param ActiveCheck: 是否开启主动健康检测。0：不开启1：开启
        # @type ActiveCheck: Integer
        # @param TLSVersion: TLS版本信息
        # @type TLSVersion: Integer
        # @param Ciphers: 加密套件信息
        # @type Ciphers: Array
        # @param CipherTemplate: 加密套件模板。0：不支持选择，使用默认模板  1：通用型模板 2：安全型模板3：自定义模板
        # @type CipherTemplate: Integer
        # @param ProxyConnectTimeout: WAF与源站的连接超时时间，默认10s。
        # @type ProxyConnectTimeout: Integer
        # @param ProxyReadTimeout: WAF与源站的读超时时间，默认300s。
        # @type ProxyReadTimeout: Integer
        # @param ProxySendTimeout: WAF与源站的写超时时间，默认300s。
        # @type ProxySendTimeout: Integer
        # @param SniType: WAF回源时的SNI类型。
        # 0：关闭SNI，不配置client_hello中的server_name
        # 1：开启SNI，client_hello中的server_name为防护域名
        # 2：开启SNI，SNI为域名回源时的源站域名
        # 3：开启SNI，SNI为自定义域名
        # @type SniType: Integer
        # @param SniHost: SniType为3时，需要填此参数，表示自定义的SNI；
        # @type SniHost: String
        # @param IpHeaders: IsCdn=3时，需要填此参数，表示自定义header
        # @type IpHeaders: Array
        # @param XFFReset: 是否开启XFF重置。0：关闭1：开启
        # @type XFFReset: Integer
        # @param Note: 域名备注信息
        # @type Note: String
        # @param UpstreamHost: 自定义回源Host。默认为空字符串，表示使用防护域名作为回源Host。
        # @type UpstreamHost: String
        # @param ProxyBuffer: 是否开启缓存。 0：关闭 1：开启
        # @type ProxyBuffer: Integer
        # @param ProbeStatus: 是否开启拨测。 0: 禁用拨测 1: 启用拨测。默认启用拨测
        # @type ProbeStatus: Integer
        # @param GmType: 国密选项。0：不开启国密 1：在原有TLS选项的基础上追加支持国密 2：开启国密并仅支持国密客户端访问
        # @type GmType: Integer
        # @param GmCertType: 国密证书类型。0：无国密证书 1：证书来源为自有国密证书 2：证书来源为托管国密证书
        # @type GmCertType: Integer
        # @param GmCert: GmCertType为1时，需要填充此参数，表示自有国密证书的证书链
        # @type GmCert: String
        # @param GmPrivateKey: GmCertType为1时，需要填充此参数，表示自有国密证书的私钥
        # @type GmPrivateKey: String
        # @param GmEncCert: GmCertType为1时，需要填充此参数，表示自有国密证书的加密证书
        # @type GmEncCert: String
        # @param GmEncPrivateKey: GmCertType为1时，需要填充此参数，表示自有国密证书的加密证书的私钥
        # @type GmEncPrivateKey: String
        # @param GmSSLId: GmCertType为2时，需要填充此参数，表示腾讯云SSL平台托管的证书id
        # @type GmSSLId: String
        # @param UpstreamPolicy: 回源策略。
        # 枚举值：
        # 0：负载均衡回源（默认值）
        # 1：分流回源
        # 2：五元组精准回源，每个服务端口通过 UpstreamIps 单独配置回源 IP。仅高级版及以上可用，且仅支持 IP 回源
        # @type UpstreamPolicy: Integer
        # @param UpstreamRules: 分流回源时生效，分流回源的规则。
        # @type UpstreamRules: Array
        # @param UseCase: 业务场景。0：默认值，表示常规业务场景 1：大模型业务场景
        # @type UseCase: Integer
        # @param Gzip: gzip开关。0：关闭 1：默认值，打开
        # @type Gzip: Integer

        attr_accessor :Domain, :DomainId, :InstanceID, :CertType, :Cert, :PrivateKey, :SSLId, :IsCdn, :UpstreamScheme, :HttpsUpstreamPort, :HttpsRewrite, :UpstreamType, :UpstreamDomain, :SrcList, :IsHttp2, :IsWebsocket, :LoadBalance, :IsGray, :Edition, :Ports, :IsKeepAlive, :Anycast, :Weights, :ActiveCheck, :TLSVersion, :Ciphers, :CipherTemplate, :ProxyConnectTimeout, :ProxyReadTimeout, :ProxySendTimeout, :SniType, :SniHost, :IpHeaders, :XFFReset, :Note, :UpstreamHost, :ProxyBuffer, :ProbeStatus, :GmType, :GmCertType, :GmCert, :GmPrivateKey, :GmEncCert, :GmEncPrivateKey, :GmSSLId, :UpstreamPolicy, :UpstreamRules, :UseCase, :Gzip
        extend Gem::Deprecate
        deprecate :IsGray, :none, 2026, 12
        deprecate :IsGray=, :none, 2026, 12
        deprecate :Anycast, :none, 2026, 12
        deprecate :Anycast=, :none, 2026, 12

        def initialize(domain=nil, domainid=nil, instanceid=nil, certtype=nil, cert=nil, privatekey=nil, sslid=nil, iscdn=nil, upstreamscheme=nil, httpsupstreamport=nil, httpsrewrite=nil, upstreamtype=nil, upstreamdomain=nil, srclist=nil, ishttp2=nil, iswebsocket=nil, loadbalance=nil, isgray=nil, edition=nil, ports=nil, iskeepalive=nil, anycast=nil, weights=nil, activecheck=nil, tlsversion=nil, ciphers=nil, ciphertemplate=nil, proxyconnecttimeout=nil, proxyreadtimeout=nil, proxysendtimeout=nil, snitype=nil, snihost=nil, ipheaders=nil, xffreset=nil, note=nil, upstreamhost=nil, proxybuffer=nil, probestatus=nil, gmtype=nil, gmcerttype=nil, gmcert=nil, gmprivatekey=nil, gmenccert=nil, gmencprivatekey=nil, gmsslid=nil, upstreampolicy=nil, upstreamrules=nil, usecase=nil, gzip=nil)
          @Domain = domain
          @DomainId = domainid
          @InstanceID = instanceid
          @CertType = certtype
          @Cert = cert
          @PrivateKey = privatekey
          @SSLId = sslid
          @IsCdn = iscdn
          @UpstreamScheme = upstreamscheme
          @HttpsUpstreamPort = httpsupstreamport
          @HttpsRewrite = httpsrewrite
          @UpstreamType = upstreamtype
          @UpstreamDomain = upstreamdomain
          @SrcList = srclist
          @IsHttp2 = ishttp2
          @IsWebsocket = iswebsocket
          @LoadBalance = loadbalance
          @IsGray = isgray
          @Edition = edition
          @Ports = ports
          @IsKeepAlive = iskeepalive
          @Anycast = anycast
          @Weights = weights
          @ActiveCheck = activecheck
          @TLSVersion = tlsversion
          @Ciphers = ciphers
          @CipherTemplate = ciphertemplate
          @ProxyConnectTimeout = proxyconnecttimeout
          @ProxyReadTimeout = proxyreadtimeout
          @ProxySendTimeout = proxysendtimeout
          @SniType = snitype
          @SniHost = snihost
          @IpHeaders = ipheaders
          @XFFReset = xffreset
          @Note = note
          @UpstreamHost = upstreamhost
          @ProxyBuffer = proxybuffer
          @ProbeStatus = probestatus
          @GmType = gmtype
          @GmCertType = gmcerttype
          @GmCert = gmcert
          @GmPrivateKey = gmprivatekey
          @GmEncCert = gmenccert
          @GmEncPrivateKey = gmencprivatekey
          @GmSSLId = gmsslid
          @UpstreamPolicy = upstreampolicy
          @UpstreamRules = upstreamrules
          @UseCase = usecase
          @Gzip = gzip
        end

        def deserialize(params)
          @Domain = params['Domain']
          @DomainId = params['DomainId']
          @InstanceID = params['InstanceID']
          @CertType = params['CertType']
          @Cert = params['Cert']
          @PrivateKey = params['PrivateKey']
          @SSLId = params['SSLId']
          @IsCdn = params['IsCdn']
          @UpstreamScheme = params['UpstreamScheme']
          @HttpsUpstreamPort = params['HttpsUpstreamPort']
          @HttpsRewrite = params['HttpsRewrite']
          @UpstreamType = params['UpstreamType']
          @UpstreamDomain = params['UpstreamDomain']
          @SrcList = params['SrcList']
          @IsHttp2 = params['IsHttp2']
          @IsWebsocket = params['IsWebsocket']
          @LoadBalance = params['LoadBalance']
          @IsGray = params['IsGray']
          @Edition = params['Edition']
          unless params['Ports'].nil?
            @Ports = []
            params['Ports'].each do |i|
              spartaprotectionport_tmp = SpartaProtectionPort.new
              spartaprotectionport_tmp.deserialize(i)
              @Ports << spartaprotectionport_tmp
            end
          end
          @IsKeepAlive = params['IsKeepAlive']
          @Anycast = params['Anycast']
          @Weights = params['Weights']
          @ActiveCheck = params['ActiveCheck']
          @TLSVersion = params['TLSVersion']
          @Ciphers = params['Ciphers']
          @CipherTemplate = params['CipherTemplate']
          @ProxyConnectTimeout = params['ProxyConnectTimeout']
          @ProxyReadTimeout = params['ProxyReadTimeout']
          @ProxySendTimeout = params['ProxySendTimeout']
          @SniType = params['SniType']
          @SniHost = params['SniHost']
          @IpHeaders = params['IpHeaders']
          @XFFReset = params['XFFReset']
          @Note = params['Note']
          @UpstreamHost = params['UpstreamHost']
          @ProxyBuffer = params['ProxyBuffer']
          @ProbeStatus = params['ProbeStatus']
          @GmType = params['GmType']
          @GmCertType = params['GmCertType']
          @GmCert = params['GmCert']
          @GmPrivateKey = params['GmPrivateKey']
          @GmEncCert = params['GmEncCert']
          @GmEncPrivateKey = params['GmEncPrivateKey']
          @GmSSLId = params['GmSSLId']
          @UpstreamPolicy = params['UpstreamPolicy']
          unless params['UpstreamRules'].nil?
            @UpstreamRules = []
            params['UpstreamRules'].each do |i|
              upstreamrule_tmp = UpstreamRule.new
              upstreamrule_tmp.deserialize(i)
              @UpstreamRules << upstreamrule_tmp
            end
          end
          @UseCase = params['UseCase']
          @Gzip = params['Gzip']
        end
      end

      # ModifySpartaProtection返回参数结构体
      class ModifySpartaProtectionResponse < TencentCloud::Common::AbstractModel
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

      # ModifyUserLevel请求参数结构体
      class ModifyUserLevelRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Level: 防护规则等级 300=standard，400=extended
        # @type Level: Integer

        attr_accessor :Domain, :Level

        def initialize(domain=nil, level=nil)
          @Domain = domain
          @Level = level
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Level = params['Level']
        end
      end

      # ModifyUserLevel返回参数结构体
      class ModifyUserLevelResponse < TencentCloud::Common::AbstractModel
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

      # ModifyUserSignatureClass请求参数结构体
      class ModifyUserSignatureClassRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param TypeID: 规则类型ID
        # @type TypeID: String
        # @param Status: 规则类型状态，0:关闭，1:开启
        # @type Status: Integer

        attr_accessor :Domain, :TypeID, :Status

        def initialize(domain=nil, typeid=nil, status=nil)
          @Domain = domain
          @TypeID = typeid
          @Status = status
        end

        def deserialize(params)
          @Domain = params['Domain']
          @TypeID = params['TypeID']
          @Status = params['Status']
        end
      end

      # ModifyUserSignatureClass返回参数结构体
      class ModifyUserSignatureClassResponse < TencentCloud::Common::AbstractModel
        # @param TypeID: 规则类型ID
        # @type TypeID: String
        # @param Status: 规则类型状态，0：关闭，1：开启
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TypeID, :Status, :RequestId

        def initialize(typeid=nil, status=nil, requestid=nil)
          @TypeID = typeid
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @TypeID = params['TypeID']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # ModifyUserSignatureRule请求参数结构体
      class ModifyUserSignatureRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param MainClassID: 主类id
        # @type MainClassID: String
        # @param Status: 主类开关0=关闭，1=开启，2=只告警
        # @type Status: Integer
        # @param RuleID: 下发修改的规则列表
        # @type RuleID: Array

        attr_accessor :Domain, :MainClassID, :Status, :RuleID

        def initialize(domain=nil, mainclassid=nil, status=nil, ruleid=nil)
          @Domain = domain
          @MainClassID = mainclassid
          @Status = status
          @RuleID = ruleid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @MainClassID = params['MainClassID']
          @Status = params['Status']
          unless params['RuleID'].nil?
            @RuleID = []
            params['RuleID'].each do |i|
              requserrule_tmp = ReqUserRule.new
              requserrule_tmp.deserialize(i)
              @RuleID << requserrule_tmp
            end
          end
        end
      end

      # ModifyUserSignatureRule返回参数结构体
      class ModifyUserSignatureRuleResponse < TencentCloud::Common::AbstractModel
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

      # ModifyUserSignatureRuleV2请求参数结构体
      class ModifyUserSignatureRuleV2Request < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param MainClassID: 主类id
        # @type MainClassID: String
        # @param Status: 主类开关0=关闭，1=开启，2=只告警
        # @type Status: Integer
        # @param RuleID: 下发修改的规则列表
        # @type RuleID: Array

        attr_accessor :Domain, :MainClassID, :Status, :RuleID

        def initialize(domain=nil, mainclassid=nil, status=nil, ruleid=nil)
          @Domain = domain
          @MainClassID = mainclassid
          @Status = status
          @RuleID = ruleid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @MainClassID = params['MainClassID']
          @Status = params['Status']
          unless params['RuleID'].nil?
            @RuleID = []
            params['RuleID'].each do |i|
              requserrule_tmp = ReqUserRule.new
              requserrule_tmp.deserialize(i)
              @RuleID << requserrule_tmp
            end
          end
        end
      end

      # ModifyUserSignatureRuleV2返回参数结构体
      class ModifyUserSignatureRuleV2Response < TencentCloud::Common::AbstractModel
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

      # ModifyWafAutoDenyRules请求参数结构体
      class ModifyWafAutoDenyRulesRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param AttackThreshold: 触发IP封禁的攻击次数阈值，范围为2~100次
        # @type AttackThreshold: Integer
        # @param TimeThreshold: IP封禁统计时间，范围为1-60分钟
        # @type TimeThreshold: Integer
        # @param DenyTimeThreshold: 触发IP封禁后的封禁时间，范围为5~360分钟
        # @type DenyTimeThreshold: Integer
        # @param DefenseStatus: 自动封禁状态，0表示关闭，1表示打开
        # @type DefenseStatus: Integer

        attr_accessor :Domain, :AttackThreshold, :TimeThreshold, :DenyTimeThreshold, :DefenseStatus

        def initialize(domain=nil, attackthreshold=nil, timethreshold=nil, denytimethreshold=nil, defensestatus=nil)
          @Domain = domain
          @AttackThreshold = attackthreshold
          @TimeThreshold = timethreshold
          @DenyTimeThreshold = denytimethreshold
          @DefenseStatus = defensestatus
        end

        def deserialize(params)
          @Domain = params['Domain']
          @AttackThreshold = params['AttackThreshold']
          @TimeThreshold = params['TimeThreshold']
          @DenyTimeThreshold = params['DenyTimeThreshold']
          @DefenseStatus = params['DefenseStatus']
        end
      end

      # ModifyWafAutoDenyRules返回参数结构体
      class ModifyWafAutoDenyRulesResponse < TencentCloud::Common::AbstractModel
        # @param Success: 成功的状态码，需要JSON解码后再使用，返回的格式是{"域名":"状态"}，成功的状态码为Success，其它的为失败的状态码（yunapi定义的错误码）
        # @type Success: :class:`Tencentcloud::Waf.v20180125.models.ResponseCode`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Success, :RequestId

        def initialize(success=nil, requestid=nil)
          @Success = success
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Success'].nil?
            @Success = ResponseCode.new
            @Success.deserialize(params['Success'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyWafThreatenIntelligence请求参数结构体
      class ModifyWafThreatenIntelligenceRequest < TencentCloud::Common::AbstractModel
        # @param WafThreatenIntelligenceDetails: 配置WAF威胁情报封禁模块详情
        # @type WafThreatenIntelligenceDetails: :class:`Tencentcloud::Waf.v20180125.models.WafThreatenIntelligenceDetails`

        attr_accessor :WafThreatenIntelligenceDetails

        def initialize(wafthreatenintelligencedetails=nil)
          @WafThreatenIntelligenceDetails = wafthreatenintelligencedetails
        end

        def deserialize(params)
          unless params['WafThreatenIntelligenceDetails'].nil?
            @WafThreatenIntelligenceDetails = WafThreatenIntelligenceDetails.new
            @WafThreatenIntelligenceDetails.deserialize(params['WafThreatenIntelligenceDetails'])
          end
        end
      end

      # ModifyWafThreatenIntelligence返回参数结构体
      class ModifyWafThreatenIntelligenceResponse < TencentCloud::Common::AbstractModel
        # @param WafThreatenIntelligenceDetails: 当前WAF威胁情报封禁模块详情
        # @type WafThreatenIntelligenceDetails: :class:`Tencentcloud::Waf.v20180125.models.WafThreatenIntelligenceDetails`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :WafThreatenIntelligenceDetails, :RequestId

        def initialize(wafthreatenintelligencedetails=nil, requestid=nil)
          @WafThreatenIntelligenceDetails = wafthreatenintelligencedetails
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['WafThreatenIntelligenceDetails'].nil?
            @WafThreatenIntelligenceDetails = WafThreatenIntelligenceDetails.new
            @WafThreatenIntelligenceDetails.deserialize(params['WafThreatenIntelligenceDetails'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyWebshellStatus请求参数结构体
      class ModifyWebshellStatusRequest < TencentCloud::Common::AbstractModel
        # @param Webshell: 域名webshell状态
        # @type Webshell: :class:`Tencentcloud::Waf.v20180125.models.WebshellStatus`

        attr_accessor :Webshell

        def initialize(webshell=nil)
          @Webshell = webshell
        end

        def deserialize(params)
          unless params['Webshell'].nil?
            @Webshell = WebshellStatus.new
            @Webshell.deserialize(params['Webshell'])
          end
        end
      end

      # ModifyWebshellStatus返回参数结构体
      class ModifyWebshellStatusResponse < TencentCloud::Common::AbstractModel
        # @param Success: 成功的状态码，需要JSON解码后再使用，返回的格式是{"域名":"状态"}，成功的状态码为Success，其它的为失败的状态码（yunapi定义的错误码）
        # @type Success: :class:`Tencentcloud::Waf.v20180125.models.ResponseCode`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Success, :RequestId

        def initialize(success=nil, requestid=nil)
          @Success = success
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Success'].nil?
            @Success = ResponseCode.new
            @Success.deserialize(params['Success'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 实例的网络配置
      class NetworkConfig < TencentCloud::Common::AbstractModel
        # @param AntiDDosEip: 高防EIP地址
        # @type AntiDDosEip: String
        # @param AntiDDosEipStatus: 高防EIP绑定状态。
        # 0：解绑
        # 1：绑定
        # @type AntiDDosEipStatus: Integer
        # @param VipStatus: WAF原生VIP绑定状态。
        # 0：解绑
        # 1：绑定
        # @type VipStatus: Integer

        attr_accessor :AntiDDosEip, :AntiDDosEipStatus, :VipStatus

        def initialize(antiddoseip=nil, antiddoseipstatus=nil, vipstatus=nil)
          @AntiDDosEip = antiddoseip
          @AntiDDosEipStatus = antiddoseipstatus
          @VipStatus = vipstatus
        end

        def deserialize(params)
          @AntiDDosEip = params['AntiDDosEip']
          @AntiDDosEipStatus = params['AntiDDosEipStatus']
          @VipStatus = params['VipStatus']
        end
      end

      # 对象
      class Object < TencentCloud::Common::AbstractModel
        # @param ObjectId: 对象id
        # @type ObjectId: String
        # @param MemberAppId: 成员appid
        # @type MemberAppId: Integer
        # @param MemberUin: 成员uin
        # @type MemberUin: String
        # @param MemberNickName: 成员昵称
        # @type MemberNickName: String

        attr_accessor :ObjectId, :MemberAppId, :MemberUin, :MemberNickName

        def initialize(objectid=nil, memberappid=nil, memberuin=nil, membernickname=nil)
          @ObjectId = objectid
          @MemberAppId = memberappid
          @MemberUin = memberuin
          @MemberNickName = membernickname
        end

        def deserialize(params)
          @ObjectId = params['ObjectId']
          @MemberAppId = params['MemberAppId']
          @MemberUin = params['MemberUin']
          @MemberNickName = params['MemberNickName']
        end
      end

      # Owasp规则
      class OwaspRule < TencentCloud::Common::AbstractModel
        # @param RuleId: 规则ID
        # @type RuleId: Integer
        # @param Description: 规则描述
        # @type Description: String
        # @param Status: 规则开关，0：关闭、1：开启、2：只观察
        # @type Status: Integer
        # @param Level: 规则的防护等级，100：宽松、200：正常、300：严格、400：超严格
        # @type Level: Integer
        # @param VulLevel: 威胁等级，0：未知，100：低危，200：中危，300：高危，400：危急
        # @type VulLevel: Integer
        # @param CveID: CVE ID
        # @type CveID: String
        # @param TypeId: 规则所属的类型ID
        # @type TypeId: Integer
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param ModifyTime: 更新时间
        # @type ModifyTime: String
        # @param Locked: 是否被锁定
        # @type Locked: Integer
        # @param Reason: 修改原因
        # 0：无(兼容记录为空)
        # 1：业务自身特性误报避免
        # 2：规则误报上报
        # 3：核心业务规则灰度
        # 4：其它
        # @type Reason: Integer

        attr_accessor :RuleId, :Description, :Status, :Level, :VulLevel, :CveID, :TypeId, :CreateTime, :ModifyTime, :Locked, :Reason

        def initialize(ruleid=nil, description=nil, status=nil, level=nil, vullevel=nil, cveid=nil, typeid=nil, createtime=nil, modifytime=nil, locked=nil, reason=nil)
          @RuleId = ruleid
          @Description = description
          @Status = status
          @Level = level
          @VulLevel = vullevel
          @CveID = cveid
          @TypeId = typeid
          @CreateTime = createtime
          @ModifyTime = modifytime
          @Locked = locked
          @Reason = reason
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @Description = params['Description']
          @Status = params['Status']
          @Level = params['Level']
          @VulLevel = params['VulLevel']
          @CveID = params['CveID']
          @TypeId = params['TypeId']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @Locked = params['Locked']
          @Reason = params['Reason']
        end
      end

      # Owasp规则类型
      class OwaspRuleType < TencentCloud::Common::AbstractModel
        # @param TypeId: 类型ID
        # @type TypeId: Integer
        # @param TypeName: 类型名称
        # @type TypeName: String
        # @param Description: 类型描述
        # @type Description: String
        # @param Classification: 类型分类
        # @type Classification: String
        # @param Action: 规则类型的防护模式，0：观察、1：拦截
        # @type Action: Integer
        # @param Level: 规则类型的防护等级，100：宽松、200：正常、300：严格、400：超严格
        # @type Level: Integer
        # @param Status: 规则类型的开关状态，0：关闭、1：开启
        # @type Status: Integer
        # @param TotalRule: 规则类型下的所有规则总是
        # @type TotalRule: Integer
        # @param ActiveRule: 规则类型下的启用的规则总数
        # @type ActiveRule: Integer

        attr_accessor :TypeId, :TypeName, :Description, :Classification, :Action, :Level, :Status, :TotalRule, :ActiveRule

        def initialize(typeid=nil, typename=nil, description=nil, classification=nil, action=nil, level=nil, status=nil, totalrule=nil, activerule=nil)
          @TypeId = typeid
          @TypeName = typename
          @Description = description
          @Classification = classification
          @Action = action
          @Level = level
          @Status = status
          @TotalRule = totalrule
          @ActiveRule = activerule
        end

        def deserialize(params)
          @TypeId = params['TypeId']
          @TypeName = params['TypeName']
          @Description = params['Description']
          @Classification = params['Classification']
          @Action = params['Action']
          @Level = params['Level']
          @Status = params['Status']
          @TotalRule = params['TotalRule']
          @ActiveRule = params['ActiveRule']
        end
      end

      # 规则引擎白名单
      class OwaspWhiteRule < TencentCloud::Common::AbstractModel
        # @param RuleId: 白名单的规则ID
        # @type RuleId: Integer
        # @param Name: 规则名
        # @type Name: String
        # @param Ids: 加白的规则ID列表
        # @type Ids: Array
        # @param Status: 白名单规则的状态，0：关闭、1：开启
        # @type Status: Integer
        # @param Type: 加白的类型，0:按照特定规则ID加白、1:按照规则类型加白
        # @type Type: Integer
        # @param Strategies: 规则匹配策略列表
        # @type Strategies: Array
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param UpdateTime: 修改时间
        # @type UpdateTime: String
        # @param JobType: 定时任务类型
        # @type JobType: String
        # @param JobDateTime: 定时任务配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param CronType: 周期任务粒度
        # @type CronType: String
        # @param ValidStatus: 当前是否有效
        # @type ValidStatus: Boolean
        # @param LogicalOp: 匹配条件的逻辑关系，支持and、or，分别表示多个逻辑匹配条件是与、或的关系
        # @type LogicalOp: String

        attr_accessor :RuleId, :Name, :Ids, :Status, :Type, :Strategies, :CreateTime, :UpdateTime, :JobType, :JobDateTime, :CronType, :ValidStatus, :LogicalOp

        def initialize(ruleid=nil, name=nil, ids=nil, status=nil, type=nil, strategies=nil, createtime=nil, updatetime=nil, jobtype=nil, jobdatetime=nil, crontype=nil, validstatus=nil, logicalop=nil)
          @RuleId = ruleid
          @Name = name
          @Ids = ids
          @Status = status
          @Type = type
          @Strategies = strategies
          @CreateTime = createtime
          @UpdateTime = updatetime
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @CronType = crontype
          @ValidStatus = validstatus
          @LogicalOp = logicalop
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @Name = params['Name']
          @Ids = params['Ids']
          @Status = params['Status']
          @Type = params['Type']
          unless params['Strategies'].nil?
            @Strategies = []
            params['Strategies'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @Strategies << strategy_tmp
            end
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @CronType = params['CronType']
          @ValidStatus = params['ValidStatus']
          @LogicalOp = params['LogicalOp']
        end
      end

      # bot-自定义规则请求参数比对结构体
      class ParamCompareList < TencentCloud::Common::AbstractModel
        # @param Key: 请求参数比对的匹配参数
        # @type Key: String
        # @param Value: 请求参数比对的匹配值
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

      # 指定限流path和对应的method
      class PathItem < TencentCloud::Common::AbstractModel
        # @param Path: 请求路径
        # @type Path: String
        # @param Method: 请求方法
        # @type Method: String

        attr_accessor :Path, :Method

        def initialize(path=nil, method=nil)
          @Path = path
          @Method = method
        end

        def deserialize(params)
          @Path = params['Path']
          @Method = params['Method']
        end
      end

      # PeakPoints数组项
      class PeakPointsItem < TencentCloud::Common::AbstractModel
        # @param Time: 秒级别时间戳
        # @type Time: Integer
        # @param Access: QPS
        # @type Access: Integer
        # @param Up: 上行带宽峰值，单位B
        # @type Up: Integer
        # @param Down: 下行带宽峰值，单位B
        # @type Down: Integer
        # @param Attack: Web攻击次数
        # @type Attack: Integer
        # @param Cc: CC攻击次数
        # @type Cc: Integer
        # @param BotAccess: Bot qps
        # @type BotAccess: Integer
        # @param StatusServerError: WAF返回给客户端状态码5xx次数
        # @type StatusServerError: Integer
        # @param StatusClientError: WAF返回给客户端状态码4xx次数
        # @type StatusClientError: Integer
        # @param StatusRedirect: WAF返回给客户端状态码302次数
        # @type StatusRedirect: Integer
        # @param StatusOk: WAF返回给客户端状态码202次数
        # @type StatusOk: Integer
        # @param UpstreamServerError: 源站返回给WAF状态码5xx次数
        # @type UpstreamServerError: Integer
        # @param UpstreamClientError: 源站返回给WAF状态码4xx次数
        # @type UpstreamClientError: Integer
        # @param UpstreamRedirect: 源站返回给WAF状态码302次数
        # @type UpstreamRedirect: Integer
        # @param BlackIP: 黑名单次数
        # @type BlackIP: Integer
        # @param Tamper: 防篡改次数
        # @type Tamper: Integer
        # @param Leak: 信息防泄露次数
        # @type Leak: Integer
        # @param ACL: 访问控制
        # @type ACL: Integer
        # @param WxAccess: 小程序 qps
        # @type WxAccess: Integer
        # @param WxCount: 小程序请求数
        # @type WxCount: Integer
        # @param WxUp: 小程序上行带宽峰值，单位B
        # @type WxUp: Integer
        # @param WxDown: 小程序下行带宽峰值，单位B
        # @type WxDown: Integer

        attr_accessor :Time, :Access, :Up, :Down, :Attack, :Cc, :BotAccess, :StatusServerError, :StatusClientError, :StatusRedirect, :StatusOk, :UpstreamServerError, :UpstreamClientError, :UpstreamRedirect, :BlackIP, :Tamper, :Leak, :ACL, :WxAccess, :WxCount, :WxUp, :WxDown

        def initialize(time=nil, access=nil, up=nil, down=nil, attack=nil, cc=nil, botaccess=nil, statusservererror=nil, statusclienterror=nil, statusredirect=nil, statusok=nil, upstreamservererror=nil, upstreamclienterror=nil, upstreamredirect=nil, blackip=nil, tamper=nil, leak=nil, acl=nil, wxaccess=nil, wxcount=nil, wxup=nil, wxdown=nil)
          @Time = time
          @Access = access
          @Up = up
          @Down = down
          @Attack = attack
          @Cc = cc
          @BotAccess = botaccess
          @StatusServerError = statusservererror
          @StatusClientError = statusclienterror
          @StatusRedirect = statusredirect
          @StatusOk = statusok
          @UpstreamServerError = upstreamservererror
          @UpstreamClientError = upstreamclienterror
          @UpstreamRedirect = upstreamredirect
          @BlackIP = blackip
          @Tamper = tamper
          @Leak = leak
          @ACL = acl
          @WxAccess = wxaccess
          @WxCount = wxcount
          @WxUp = wxup
          @WxDown = wxdown
        end

        def deserialize(params)
          @Time = params['Time']
          @Access = params['Access']
          @Up = params['Up']
          @Down = params['Down']
          @Attack = params['Attack']
          @Cc = params['Cc']
          @BotAccess = params['BotAccess']
          @StatusServerError = params['StatusServerError']
          @StatusClientError = params['StatusClientError']
          @StatusRedirect = params['StatusRedirect']
          @StatusOk = params['StatusOk']
          @UpstreamServerError = params['UpstreamServerError']
          @UpstreamClientError = params['UpstreamClientError']
          @UpstreamRedirect = params['UpstreamRedirect']
          @BlackIP = params['BlackIP']
          @Tamper = params['Tamper']
          @Leak = params['Leak']
          @ACL = params['ACL']
          @WxAccess = params['WxAccess']
          @WxCount = params['WxCount']
          @WxUp = params['WxUp']
          @WxDown = params['WxDown']
        end
      end

      # 饼图数据类型
      class PiechartItem < TencentCloud::Common::AbstractModel
        # @param Type: 类型
        # @type Type: String
        # @param Count: 数量
        # @type Count: Integer

        attr_accessor :Type, :Count

        def initialize(type=nil, count=nil)
          @Type = type
          @Count = count
        end

        def deserialize(params)
          @Type = params['Type']
          @Count = params['Count']
        end
      end

      # 服务端口配置
      class PortInfo < TencentCloud::Common::AbstractModel
        # @param NginxServerId: Nginx的服务器id
        # @type NginxServerId: Integer
        # @param Port: 监听端口配置
        # @type Port: String
        # @param Protocol: 与端口对应的协议
        # @type Protocol: String
        # @param UpstreamPort: 回源端口
        # @type UpstreamPort: String
        # @param UpstreamProtocol: 回源协议
        # @type UpstreamProtocol: String

        attr_accessor :NginxServerId, :Port, :Protocol, :UpstreamPort, :UpstreamProtocol

        def initialize(nginxserverid=nil, port=nil, protocol=nil, upstreamport=nil, upstreamprotocol=nil)
          @NginxServerId = nginxserverid
          @Port = port
          @Protocol = protocol
          @UpstreamPort = upstreamport
          @UpstreamProtocol = upstreamprotocol
        end

        def deserialize(params)
          @NginxServerId = params['NginxServerId']
          @Port = params['Port']
          @Protocol = params['Protocol']
          @UpstreamPort = params['UpstreamPort']
          @UpstreamProtocol = params['UpstreamProtocol']
        end
      end

      # 防护域名端口配置信息
      class PortItem < TencentCloud::Common::AbstractModel
        # @param Port: 监听端口配置
        # @type Port: String
        # @param Protocol: 与Port一一对应，表示端口对应的协议
        # @type Protocol: String
        # @param UpstreamPort: 与Port一一对应,  表示回源端口
        # @type UpstreamPort: String
        # @param UpstreamProtocol: 与Port一一对应,  表示回源协议
        # @type UpstreamProtocol: String
        # @param NginxServerId: Nginx的服务器ID,新增域名时填"0"
        # @type NginxServerId: String

        attr_accessor :Port, :Protocol, :UpstreamPort, :UpstreamProtocol, :NginxServerId

        def initialize(port=nil, protocol=nil, upstreamport=nil, upstreamprotocol=nil, nginxserverid=nil)
          @Port = port
          @Protocol = protocol
          @UpstreamPort = upstreamport
          @UpstreamProtocol = upstreamprotocol
          @NginxServerId = nginxserverid
        end

        def deserialize(params)
          @Port = params['Port']
          @Protocol = params['Protocol']
          @UpstreamPort = params['UpstreamPort']
          @UpstreamProtocol = params['UpstreamProtocol']
          @NginxServerId = params['NginxServerId']
        end
      end

      # PostAttackDownloadTask请求参数结构体
      class PostAttackDownloadTaskRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 查询的域名，所有域名使用all
        # @type Domain: String
        # @param StartTime: 查询起始时间
        # @type StartTime: String
        # @param EndTime: 查询结束时间
        # @type EndTime: String
        # @param QueryString: Lucene语法
        # @type QueryString: String
        # @param TaskName: 任务名称
        # @type TaskName: String
        # @param Sort: 默认为desc，可以取值desc和asc
        # @type Sort: String
        # @param Count: 下载的日志条数
        # @type Count: Integer

        attr_accessor :Domain, :StartTime, :EndTime, :QueryString, :TaskName, :Sort, :Count

        def initialize(domain=nil, starttime=nil, endtime=nil, querystring=nil, taskname=nil, sort=nil, count=nil)
          @Domain = domain
          @StartTime = starttime
          @EndTime = endtime
          @QueryString = querystring
          @TaskName = taskname
          @Sort = sort
          @Count = count
        end

        def deserialize(params)
          @Domain = params['Domain']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @QueryString = params['QueryString']
          @TaskName = params['TaskName']
          @Sort = params['Sort']
          @Count = params['Count']
        end
      end

      # PostAttackDownloadTask返回参数结构体
      class PostAttackDownloadTaskResponse < TencentCloud::Common::AbstractModel
        # @param Flow: 任务task id
        # @type Flow: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Flow, :RequestId

        def initialize(flow=nil, requestid=nil)
          @Flow = flow
          @RequestId = requestid
        end

        def deserialize(params)
          @Flow = params['Flow']
          @RequestId = params['RequestId']
        end
      end

      # CKafka投递流
      class PostCKafkaFlowInfo < TencentCloud::Common::AbstractModel
        # @param FlowId: 投递流唯一ID
        # @type FlowId: Integer
        # @param LogType: 1-访问日志 2-攻击日志
        # @type LogType: Integer
        # @param Status: 状态 0-为关闭 1-为启用
        # @type Status: Integer
        # @param CKafkaRegion: CKafka所在区域
        # @type CKafkaRegion: String
        # @param CKafkaID: CKafka实例ID
        # @type CKafkaID: String
        # @param Brokers: ckafka地址信息
        # @type Brokers: String
        # @param Version: ckafka版本号
        # @type Version: String
        # @param Topic: 主题名称
        # @type Topic: String
        # @param Compression: 压缩算法，支持gzip 和 lz4
        # @type Compression: String
        # @param SASLEnable: 是否支持SASL,0-关闭，1-开启
        # @type SASLEnable: Integer
        # @param SASLUser: SASL用户名
        # @type SASLUser: String
        # @param SASLPassword: SALS密码
        # @type SASLPassword: String
        # @param Content: 描述信息
        # @type Content: String
        # @param VipType: 1-外网TGW，2-支撑环境，默认为支撑环境
        # @type VipType: Integer
        # @param WriteConfig: 配置状态
        # @type WriteConfig: :class:`Tencentcloud::Waf.v20180125.models.FieldWriteConfig`

        attr_accessor :FlowId, :LogType, :Status, :CKafkaRegion, :CKafkaID, :Brokers, :Version, :Topic, :Compression, :SASLEnable, :SASLUser, :SASLPassword, :Content, :VipType, :WriteConfig

        def initialize(flowid=nil, logtype=nil, status=nil, ckafkaregion=nil, ckafkaid=nil, brokers=nil, version=nil, topic=nil, compression=nil, saslenable=nil, sasluser=nil, saslpassword=nil, content=nil, viptype=nil, writeconfig=nil)
          @FlowId = flowid
          @LogType = logtype
          @Status = status
          @CKafkaRegion = ckafkaregion
          @CKafkaID = ckafkaid
          @Brokers = brokers
          @Version = version
          @Topic = topic
          @Compression = compression
          @SASLEnable = saslenable
          @SASLUser = sasluser
          @SASLPassword = saslpassword
          @Content = content
          @VipType = viptype
          @WriteConfig = writeconfig
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @LogType = params['LogType']
          @Status = params['Status']
          @CKafkaRegion = params['CKafkaRegion']
          @CKafkaID = params['CKafkaID']
          @Brokers = params['Brokers']
          @Version = params['Version']
          @Topic = params['Topic']
          @Compression = params['Compression']
          @SASLEnable = params['SASLEnable']
          @SASLUser = params['SASLUser']
          @SASLPassword = params['SASLPassword']
          @Content = params['Content']
          @VipType = params['VipType']
          unless params['WriteConfig'].nil?
            @WriteConfig = FieldWriteConfig.new
            @WriteConfig.deserialize(params['WriteConfig'])
          end
        end
      end

      # CKafka投递流
      class PostCLSFlowInfo < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>投递流唯一ID</p>
        # @type FlowId: Integer
        # @param LogType: <p>1-访问日志 2-攻击日志</p>
        # @type LogType: Integer
        # @param Status: <p>状态 0-为关闭 1-为启用</p>
        # @type Status: Integer
        # @param CLSRegion: <p>CLS所在区域</p>
        # @type CLSRegion: String
        # @param LogsetName: <p>CLS日志集合名称</p>
        # @type LogsetName: String
        # @param LogsetID: <p>CLS日志集合ID</p>
        # @type LogsetID: String
        # @param LogTopicName: <p>CLS日志主题名称</p>
        # @type LogTopicName: String
        # @param LogTopicID: <p>CLS日志集合ID</p>
        # @type LogTopicID: String
        # @param WriteConfig: <p>写配置</p>
        # @type WriteConfig: :class:`Tencentcloud::Waf.v20180125.models.FieldWriteConfig`

        attr_accessor :FlowId, :LogType, :Status, :CLSRegion, :LogsetName, :LogsetID, :LogTopicName, :LogTopicID, :WriteConfig

        def initialize(flowid=nil, logtype=nil, status=nil, clsregion=nil, logsetname=nil, logsetid=nil, logtopicname=nil, logtopicid=nil, writeconfig=nil)
          @FlowId = flowid
          @LogType = logtype
          @Status = status
          @CLSRegion = clsregion
          @LogsetName = logsetname
          @LogsetID = logsetid
          @LogTopicName = logtopicname
          @LogTopicID = logtopicid
          @WriteConfig = writeconfig
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @LogType = params['LogType']
          @Status = params['Status']
          @CLSRegion = params['CLSRegion']
          @LogsetName = params['LogsetName']
          @LogsetID = params['LogsetID']
          @LogTopicName = params['LogTopicName']
          @LogTopicID = params['LogTopicID']
          unless params['WriteConfig'].nil?
            @WriteConfig = FieldWriteConfig.new
            @WriteConfig.deserialize(params['WriteConfig'])
          end
        end
      end

      # waf产品
      class ProductInfo < TencentCloud::Common::AbstractModel
        # @param Name: 产品名称
        # @type Name: String
        # @param Value: 版本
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

      # prompt注入检测结果结构体
      class PromptDetectResult < TencentCloud::Common::AbstractModel
        # @param Result: <p>检测结果</p>
        # @type Result: String
        # @param Confidence: <p>置信度</p>
        # @type Confidence: Integer
        # @param Category: <p>检出类别</p>
        # @type Category: Array

        attr_accessor :Result, :Confidence, :Category

        def initialize(result=nil, confidence=nil, category=nil)
          @Result = result
          @Confidence = confidence
          @Category = category
        end

        def deserialize(params)
          @Result = params['Result']
          @Confidence = params['Confidence']
          @Category = params['Category']
        end
      end

      # 防护对象组的域名详情
      class ProtectGroupDomainInfo < TencentCloud::Common::AbstractModel
        # @param Domain: 防护对象组中绑定的域名
        # @type Domain: String
        # @param Instances: 防护对象组中绑定的域名对应所属的实例信息，一个域名可能存在多个实例中
        # @type Instances: Array

        attr_accessor :Domain, :Instances

        def initialize(domain=nil, instances=nil)
          @Domain = domain
          @Instances = instances
        end

        def deserialize(params)
          @Domain = params['Domain']
          unless params['Instances'].nil?
            @Instances = []
            params['Instances'].each do |i|
              instancebriefinfo_tmp = InstanceBriefInfo.new
              instancebriefinfo_tmp.deserialize(i)
              @Instances << instancebriefinfo_tmp
            end
          end
        end
      end

      # 防护对象组对象详情
      class ProtectGroupInfo < TencentCloud::Common::AbstractModel
        # @param ID: <p>防护对象组ID</p>
        # @type ID: Integer
        # @param Name: <p>防护对象组名称</p>
        # @type Name: String
        # @param Remark: <p>防护对象组备注</p>
        # @type Remark: String
        # @param Domains: <p>防护对象组中绑定的域名详情</p>
        # @type Domains: Array
        # @param RuleNum: <p>关联的批量规则数</p>
        # @type RuleNum: Integer
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param TagInfos: <p>标签信息</p>
        # @type TagInfos: Array
        # @param BoundTemplate: <p>是否绑定了模板</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BoundTemplate: Boolean

        attr_accessor :ID, :Name, :Remark, :Domains, :RuleNum, :CreateTime, :UpdateTime, :TagInfos, :BoundTemplate

        def initialize(id=nil, name=nil, remark=nil, domains=nil, rulenum=nil, createtime=nil, updatetime=nil, taginfos=nil, boundtemplate=nil)
          @ID = id
          @Name = name
          @Remark = remark
          @Domains = domains
          @RuleNum = rulenum
          @CreateTime = createtime
          @UpdateTime = updatetime
          @TagInfos = taginfos
          @BoundTemplate = boundtemplate
        end

        def deserialize(params)
          @ID = params['ID']
          @Name = params['Name']
          @Remark = params['Remark']
          unless params['Domains'].nil?
            @Domains = []
            params['Domains'].each do |i|
              protectgroupdomaininfo_tmp = ProtectGroupDomainInfo.new
              protectgroupdomaininfo_tmp.deserialize(i)
              @Domains << protectgroupdomaininfo_tmp
            end
          end
          @RuleNum = params['RuleNum']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          unless params['TagInfos'].nil?
            @TagInfos = []
            params['TagInfos'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagInfos << taginfo_tmp
            end
          end
          @BoundTemplate = params['BoundTemplate']
        end
      end

      # clb-waf QPS套餐 New
      class QPSPackageNew < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源ID
        # @type ResourceIds: String
        # @param ValidTime: 过期时间
        # @type ValidTime: String
        # @param RenewFlag: 是否自动续费，1：自动续费，0：不自动续费
        # @type RenewFlag: Integer
        # @param Count: 套餐购买个数
        # @type Count: Integer
        # @param Region: 套餐购买地域，clb-waf暂时没有用到
        # @type Region: String
        # @param BillingItem: 计费项
        # @type BillingItem: String

        attr_accessor :ResourceIds, :ValidTime, :RenewFlag, :Count, :Region, :BillingItem

        def initialize(resourceids=nil, validtime=nil, renewflag=nil, count=nil, region=nil, billingitem=nil)
          @ResourceIds = resourceids
          @ValidTime = validtime
          @RenewFlag = renewflag
          @Count = count
          @Region = region
          @BillingItem = billingitem
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @ValidTime = params['ValidTime']
          @RenewFlag = params['RenewFlag']
          @Count = params['Count']
          @Region = params['Region']
          @BillingItem = params['BillingItem']
        end
      end

      # 获取弹性qps的默认相关值
      class QpsData < TencentCloud::Common::AbstractModel
        # @param ElasticBillingDefault: <p>弹性qps默认值</p>
        # @type ElasticBillingDefault: Integer
        # @param ElasticBillingMin: <p>弹性qps最小值</p>
        # @type ElasticBillingMin: Integer
        # @param ElasticBillingMax: <p>弹性qps最大值</p>
        # @type ElasticBillingMax: Integer
        # @param QPSExtendMax: <p>业务扩展包最大qps</p>
        # @type QPSExtendMax: Integer
        # @param QPSExtendIntlMax: <p>境外业务扩展包最大qps</p>
        # @type QPSExtendIntlMax: Integer
        # @param ElasticPrepaidRatio: <p>预付费/后付费QPS扩容比</p>
        # @type ElasticPrepaidRatio: Float

        attr_accessor :ElasticBillingDefault, :ElasticBillingMin, :ElasticBillingMax, :QPSExtendMax, :QPSExtendIntlMax, :ElasticPrepaidRatio

        def initialize(elasticbillingdefault=nil, elasticbillingmin=nil, elasticbillingmax=nil, qpsextendmax=nil, qpsextendintlmax=nil, elasticprepaidratio=nil)
          @ElasticBillingDefault = elasticbillingdefault
          @ElasticBillingMin = elasticbillingmin
          @ElasticBillingMax = elasticbillingmax
          @QPSExtendMax = qpsextendmax
          @QPSExtendIntlMax = qpsextendintlmax
          @ElasticPrepaidRatio = elasticprepaidratio
        end

        def deserialize(params)
          @ElasticBillingDefault = params['ElasticBillingDefault']
          @ElasticBillingMin = params['ElasticBillingMin']
          @ElasticBillingMax = params['ElasticBillingMax']
          @QPSExtendMax = params['QPSExtendMax']
          @QPSExtendIntlMax = params['QPSExtendIntlMax']
          @ElasticPrepaidRatio = params['ElasticPrepaidRatio']
        end
      end

      # QueryBypassAllStatus请求参数结构体
      class QueryBypassAllStatusRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # QueryBypassAllStatus返回参数结构体
      class QueryBypassAllStatusResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>该用户是否被加入了全局的bypass列表</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # QueryClientMsg请求参数结构体
      class QueryClientMsgRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String

        attr_accessor :Domain

        def initialize(domain=nil)
          @Domain = domain
        end

        def deserialize(params)
          @Domain = params['Domain']
        end
      end

      # QueryClientMsg返回参数结构体
      class QueryClientMsgResponse < TencentCloud::Common::AbstractModel
        # @param Status: 0表示关闭，1表示开启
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

      # RCE QPS扩展包资源信息。与基础套餐同表，inquire_key为sv_wsm_waf_qps_rce_pack系列。不支持弹性
      class RCEExtendPkg < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源id
        # @type ResourceIds: String
        # @param Status: 状态，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Region: 地域
        # @type Region: Integer
        # @param BeginTime: 开始时间
        # @type BeginTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param InquireNum: 扩展包个数，每个包1000 QPS
        # @type InquireNum: Integer
        # @param BillingItem: 计费项
        # @type BillingItem: String
        # @param RenewFlag: 续费标识，0表示手动续费，1表示自动续费，2表示到期不续
        # @type RenewFlag: Integer

        attr_accessor :ResourceIds, :Status, :Region, :BeginTime, :EndTime, :InquireNum, :BillingItem, :RenewFlag

        def initialize(resourceids=nil, status=nil, region=nil, begintime=nil, endtime=nil, inquirenum=nil, billingitem=nil, renewflag=nil)
          @ResourceIds = resourceids
          @Status = status
          @Region = region
          @BeginTime = begintime
          @EndTime = endtime
          @InquireNum = inquirenum
          @BillingItem = billingitem
          @RenewFlag = renewflag
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @Status = params['Status']
          @Region = params['Region']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @InquireNum = params['InquireNum']
          @BillingItem = params['BillingItem']
          @RenewFlag = params['RenewFlag']
        end
      end

      # 有效REC设备安全包信息
      class RCEPkg < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 资源id
        # @type ResourceIds: String
        # @param Status: 状态，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Region: 地域
        # @type Region: Integer
        # @param BeginTime: 开始时间
        # @type BeginTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param InquireNum: 申请数量
        # @type InquireNum: Integer
        # @param UsedNum: 使用数量
        # @type UsedNum: Integer
        # @param RenewFlag: 续费标识，0表示手动续费，1表示自动续费，2表示到期不续
        # @type RenewFlag: Integer
        # @param BillingItem: 计费项
        # @type BillingItem: String
        # @param ElasticMode: 弹性开关。0表示关闭，1表示开启。没有弹性资源时为0
        # @type ElasticMode: Integer
        # @param ElasticBilling: 弹性QPS上限，单位QPS。合法区间为10000到300000。开关关闭时仍保留上次设置的上限
        # @type ElasticBilling: Integer

        attr_accessor :ResourceIds, :Status, :Region, :BeginTime, :EndTime, :InquireNum, :UsedNum, :RenewFlag, :BillingItem, :ElasticMode, :ElasticBilling

        def initialize(resourceids=nil, status=nil, region=nil, begintime=nil, endtime=nil, inquirenum=nil, usednum=nil, renewflag=nil, billingitem=nil, elasticmode=nil, elasticbilling=nil)
          @ResourceIds = resourceids
          @Status = status
          @Region = region
          @BeginTime = begintime
          @EndTime = endtime
          @InquireNum = inquirenum
          @UsedNum = usednum
          @RenewFlag = renewflag
          @BillingItem = billingitem
          @ElasticMode = elasticmode
          @ElasticBilling = elasticbilling
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @Status = params['Status']
          @Region = params['Region']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @InquireNum = params['InquireNum']
          @UsedNum = params['UsedNum']
          @RenewFlag = params['RenewFlag']
          @BillingItem = params['BillingItem']
          @ElasticMode = params['ElasticMode']
          @ElasticBilling = params['ElasticBilling']
        end
      end

      # 限流相关通用返回
      class RateLimitCommonRsp < TencentCloud::Common::AbstractModel
        # @param Code: 响应码
        # @type Code: Integer
        # @param Info: 提示信息
        # @type Info: String

        attr_accessor :Code, :Info

        def initialize(code=nil, info=nil)
          @Code = code
          @Info = info
        end

        def deserialize(params)
          @Code = params['Code']
          @Info = params['Info']
        end
      end

      # 重定向信息
      class RedirectInfo < TencentCloud::Common::AbstractModel
        # @param Protocol: 协议
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Protocol: String
        # @param Domain: 域名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Domain: String
        # @param Url: url路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Url: String

        attr_accessor :Protocol, :Domain, :Url

        def initialize(protocol=nil, domain=nil, url=nil)
          @Protocol = protocol
          @Domain = domain
          @Url = url
        end

        def deserialize(params)
          @Protocol = params['Protocol']
          @Domain = params['Domain']
          @Url = params['Url']
        end
      end

      # RefreshAccessCheckResult请求参数结构体
      class RefreshAccessCheckResultRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String

        attr_accessor :Domain

        def initialize(domain=nil)
          @Domain = domain
        end

        def deserialize(params)
          @Domain = params['Domain']
        end
      end

      # RefreshAccessCheckResult返回参数结构体
      class RefreshAccessCheckResultResponse < TencentCloud::Common::AbstractModel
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

      # RemoveBypassAllRule请求参数结构体
      class RemoveBypassAllRuleRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # RemoveBypassAllRule返回参数结构体
      class RemoveBypassAllRuleResponse < TencentCloud::Common::AbstractModel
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

      # 用户规则更新输出规则子项
      class ReqUserRule < TencentCloud::Common::AbstractModel
        # @param Id: 特征序号
        # @type Id: String
        # @param Status: 规则开关
        # 0：关
        # 1：开
        # 2：只告警
        # @type Status: Integer
        # @param Reason: 修改原因
        # 0：无(兼容记录为空)
        # 1：业务自身特性误报避免
        # 2：规则误报上报
        # 3：核心业务规则灰度
        # 4：其它
        # @type Reason: Integer

        attr_accessor :Id, :Status, :Reason

        def initialize(id=nil, status=nil, reason=nil)
          @Id = id
          @Status = status
          @Reason = reason
        end

        def deserialize(params)
          @Id = params['Id']
          @Status = params['Status']
          @Reason = params['Reason']
        end
      end

      # 响应体的返回码
      class ResponseCode < TencentCloud::Common::AbstractModel
        # @param Code: 如果成功则返回Success，失败则返回云api定义的错误码
        # @type Code: String
        # @param Message: 如果成功则返回Success，失败则返回WAF定义的二级错误码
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

      # 规则列表详情
      class Rule < TencentCloud::Common::AbstractModel
        # @param Id: 规则id
        # @type Id: Integer
        # @param Type: 规则类型
        # @type Type: String
        # @param Level: 规则等级
        # @type Level: String
        # @param Description: 规则描述
        # @type Description: String
        # @param CVE: 规则防护的CVE编号
        # @type CVE: String
        # @param Status: 规则的状态
        # @type Status: Integer
        # @param ModifyTime: 规则修改的时间
        # @type ModifyTime: String
        # @param AddTime: 门神规则新增/更新时间
        # @type AddTime: String

        attr_accessor :Id, :Type, :Level, :Description, :CVE, :Status, :ModifyTime, :AddTime

        def initialize(id=nil, type=nil, level=nil, description=nil, cve=nil, status=nil, modifytime=nil, addtime=nil)
          @Id = id
          @Type = type
          @Level = level
          @Description = description
          @CVE = cve
          @Status = status
          @ModifyTime = modifytime
          @AddTime = addtime
        end

        def deserialize(params)
          @Id = params['Id']
          @Type = params['Type']
          @Level = params['Level']
          @Description = params['Description']
          @CVE = params['CVE']
          @Status = params['Status']
          @ModifyTime = params['ModifyTime']
          @AddTime = params['AddTime']
        end
      end

      # aiguard规则详情
      class RuleDetail < TencentCloud::Common::AbstractModel
        # @param RuleId: <p>规则ID</p>
        # @type RuleId: String
        # @param RuleName: <p>规则名称</p>
        # @type RuleName: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param Severity: <p>严重度</p>
        # @type Severity: String
        # @param Action: <p>动作</p>
        # @type Action: String
        # @param Status: <p>开关</p>
        # @type Status: Integer
        # @param DesensitizeSample: <p>脱敏样例</p>
        # @type DesensitizeSample: String
        # @param Direction: <p>检测方向</p><p>取值范围：[0, 3]</p>
        # @type Direction: Integer
        # @param UpdateTime: <p>规则修改时间（秒级时间戳）：租户对该规则的最近一次修改时间，从未修改则为0</p>
        # @type UpdateTime: Integer

        attr_accessor :RuleId, :RuleName, :Description, :Severity, :Action, :Status, :DesensitizeSample, :Direction, :UpdateTime

        def initialize(ruleid=nil, rulename=nil, description=nil, severity=nil, action=nil, status=nil, desensitizesample=nil, direction=nil, updatetime=nil)
          @RuleId = ruleid
          @RuleName = rulename
          @Description = description
          @Severity = severity
          @Action = action
          @Status = status
          @DesensitizeSample = desensitizesample
          @Direction = direction
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @RuleName = params['RuleName']
          @Description = params['Description']
          @Severity = params['Severity']
          @Action = params['Action']
          @Status = params['Status']
          @DesensitizeSample = params['DesensitizeSample']
          @Direction = params['Direction']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 大模型检测内容匹配
      class RuleItem < TencentCloud::Common::AbstractModel
        # @param Key:  信息类型
        # @type Key: String
        # @param Op:  操作符，默认是包含
        # @type Op: String
        # @param Value: 信息类型
        # @type Value: Array
        # @param Levels: 信息类
        # @type Levels: Array
        # @param Name: Toolcall工具参数名，支持多层路径(如apiData.operate_op)，仅tool_args信息类型使用
        # @type Name: String

        attr_accessor :Key, :Op, :Value, :Levels, :Name

        def initialize(key=nil, op=nil, value=nil, levels=nil, name=nil)
          @Key = key
          @Op = op
          @Value = value
          @Levels = levels
          @Name = name
        end

        def deserialize(params)
          @Key = params['Key']
          @Op = params['Op']
          @Value = params['Value']
          unless params['Levels'].nil?
            @Levels = []
            params['Levels'].each do |i|
              valuelevel_tmp = ValueLevel.new
              valuelevel_tmp.deserialize(i)
              @Levels << valuelevel_tmp
            end
          end
          @Name = params['Name']
        end
      end

      # 规则白名单
      class RuleList < TencentCloud::Common::AbstractModel
        # @param Id: 规则Id
        # @type Id: Integer
        # @param Rules: 规则列表的id
        # @type Rules: Array
        # @param Url: 请求url
        # @type Url: String
        # @param Function: 请求的方法
        # @type Function: String
        # @param Time: 时间戳
        # @type Time: String
        # @param Status: 开关状态
        # @type Status: Integer
        # @param CreateTime: 创建时间
        # @type CreateTime: String

        attr_accessor :Id, :Rules, :Url, :Function, :Time, :Status, :CreateTime

        def initialize(id=nil, rules=nil, url=nil, function=nil, time=nil, status=nil, createtime=nil)
          @Id = id
          @Rules = rules
          @Url = url
          @Function = function
          @Time = time
          @Status = status
          @CreateTime = createtime
        end

        def deserialize(params)
          @Id = params['Id']
          @Rules = params['Rules']
          @Url = params['Url']
          @Function = params['Function']
          @Time = params['Time']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
        end
      end

      # Tiga规则
      class RuleType < TencentCloud::Common::AbstractModel
        # @param TypeID: 规则ID
        # @type TypeID: String
        # @param Name: 规则名称
        # @type Name: String
        # @param Desc: 规则类型描述
        # @type Desc: String
        # @param RuleTypeStatus: 规则类型状态，即类型生效开关，0：关闭，1：开启
        # @type RuleTypeStatus: Integer
        # @param ActiveRuleCount: 类型下生效的规则数量
        # @type ActiveRuleCount: Integer
        # @param TotalRuleCount: 类型下的规则总数量
        # @type TotalRuleCount: Integer

        attr_accessor :TypeID, :Name, :Desc, :RuleTypeStatus, :ActiveRuleCount, :TotalRuleCount

        def initialize(typeid=nil, name=nil, desc=nil, ruletypestatus=nil, activerulecount=nil, totalrulecount=nil)
          @TypeID = typeid
          @Name = name
          @Desc = desc
          @RuleTypeStatus = ruletypestatus
          @ActiveRuleCount = activerulecount
          @TotalRuleCount = totalrulecount
        end

        def deserialize(params)
          @TypeID = params['TypeID']
          @Name = params['Name']
          @Desc = params['Desc']
          @RuleTypeStatus = params['RuleTypeStatus']
          @ActiveRuleCount = params['ActiveRuleCount']
          @TotalRuleCount = params['TotalRuleCount']
        end
      end

      # 对话消息结构体
      class SSEClientMessage < TencentCloud::Common::AbstractModel
        # @param Role: <p>对话角色，填user</p>
        # @type Role: String
        # @param Content: <p>prompt内容</p>
        # @type Content: String
        # @param ContentType: <p>检测类型，0是文本内容代答，目前只支持0，可以不传，默认值是0</p><p>枚举值：</p><ul><li>0： 文件内容代答</li></ul>
        # @type ContentType: Integer

        attr_accessor :Role, :Content, :ContentType

        def initialize(role=nil, content=nil, contenttype=nil)
          @Role = role
          @Content = content
          @ContentType = contenttype
        end

        def deserialize(params)
          @Role = params['Role']
          @Content = params['Content']
          @ContentType = params['ContentType']
        end
      end

      # 扫描ip信息
      class ScanIpInfo < TencentCloud::Common::AbstractModel
        # @param Bussiness: 所属业务
        # @type Bussiness: String
        # @param Target: 扫描对象
        # @type Target: String
        # @param IpList: ip列表
        # @type IpList: Array
        # @param Descibe: 扫描说明
        # @type Descibe: String
        # @param Referer: 官方公告
        # @type Referer: String
        # @param UpdateTime: 更新时间
        # @type UpdateTime: Integer

        attr_accessor :Bussiness, :Target, :IpList, :Descibe, :Referer, :UpdateTime

        def initialize(bussiness=nil, target=nil, iplist=nil, descibe=nil, referer=nil, updatetime=nil)
          @Bussiness = bussiness
          @Target = target
          @IpList = iplist
          @Descibe = descibe
          @Referer = referer
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @Bussiness = params['Bussiness']
          @Target = params['Target']
          @IpList = params['IpList']
          @Descibe = params['Descibe']
          @Referer = params['Referer']
          @UpdateTime = params['UpdateTime']
        end
      end

      # SearchAccessLog请求参数结构体
      class SearchAccessLogRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>客户要查询的日志主题ID，每个客户都有对应的一个主题，新版本此字段填空字符串</p><p>可通过查询日志主题列表接口 DescribeTopics 获取或在控制台查看</p>
        # @type TopicId: String
        # @param From: <p>要查询的日志的起始时间，Unix时间戳，单位ms</p>
        # @type From: Integer
        # @param To: <p>要查询的日志的结束时间，Unix时间戳，单位ms</p>
        # @type To: Integer
        # @param Query: <p>查询语句，语句长度最大为4096</p>
        # @type Query: String
        # @param Limit: <p>单次查询返回的日志条数，最大值为100</p>
        # @type Limit: Integer
        # @param Context: <p>新版本此字段失效，填空字符串，翻页使用Page</p>
        # @type Context: String
        # @param Sort: <p>日志接口是否按时间排序返回；可选值：asc(升序)、desc(降序)，默认为 desc</p>
        # @type Sort: String
        # @param Page: <p>第几页，从0开始。新版本接口字段</p>
        # @type Page: Integer

        attr_accessor :TopicId, :From, :To, :Query, :Limit, :Context, :Sort, :Page

        def initialize(topicid=nil, from=nil, to=nil, query=nil, limit=nil, context=nil, sort=nil, page=nil)
          @TopicId = topicid
          @From = from
          @To = to
          @Query = query
          @Limit = limit
          @Context = context
          @Sort = sort
          @Page = page
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @From = params['From']
          @To = params['To']
          @Query = params['Query']
          @Limit = params['Limit']
          @Context = params['Context']
          @Sort = params['Sort']
          @Page = params['Page']
        end
      end

      # SearchAccessLog返回参数结构体
      class SearchAccessLogResponse < TencentCloud::Common::AbstractModel
        # @param Context: <p>新接口此字段失效，默认返回空字符串</p>
        # @type Context: String
        # @param ListOver: <p>日志查询结果是否全部返回，其中，“true”表示结果返回，“false”表示结果为返回</p>
        # @type ListOver: Boolean
        # @param Analysis: <p>返回的是否为分析结果，其中，“true”表示返回分析结果，“false”表示未返回分析结果</p>
        # @type Analysis: Boolean
        # @param ColNames: <p>如果Analysis为True，则返回分析结果的列名，否则为空<br>注意：此字段可能返回 null，表示取不到有效值。</p>
        # @type ColNames: Array
        # @param Results: <p>日志查询结果；当Analysis为True时，可能返回为null<br>注意：此字段可能返回 null，表示取不到有效值</p>
        # @type Results: Array
        # @param AnalysisResults: <p>日志分析结果；当Analysis为False时，可能返回为null<br>注意：此字段可能返回 null，表示取不到有效值</p>
        # @type AnalysisResults: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Context, :ListOver, :Analysis, :ColNames, :Results, :AnalysisResults, :RequestId
        extend Gem::Deprecate
        deprecate :ColNames, :none, 2026, 12
        deprecate :ColNames=, :none, 2026, 12
        deprecate :AnalysisResults, :none, 2026, 12
        deprecate :AnalysisResults=, :none, 2026, 12

        def initialize(context=nil, listover=nil, analysis=nil, colnames=nil, results=nil, analysisresults=nil, requestid=nil)
          @Context = context
          @ListOver = listover
          @Analysis = analysis
          @ColNames = colnames
          @Results = results
          @AnalysisResults = analysisresults
          @RequestId = requestid
        end

        def deserialize(params)
          @Context = params['Context']
          @ListOver = params['ListOver']
          @Analysis = params['Analysis']
          @ColNames = params['ColNames']
          unless params['Results'].nil?
            @Results = []
            params['Results'].each do |i|
              accessloginfo_tmp = AccessLogInfo.new
              accessloginfo_tmp.deserialize(i)
              @Results << accessloginfo_tmp
            end
          end
          unless params['AnalysisResults'].nil?
            @AnalysisResults = []
            params['AnalysisResults'].each do |i|
              accesslogitems_tmp = AccessLogItems.new
              accesslogitems_tmp.deserialize(i)
              @AnalysisResults << accesslogitems_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # SearchAttackLog请求参数结构体
      class SearchAttackLogRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 查询的域名，所有域名使用all
        # @type Domain: String
        # @param StartTime: 查询起始时间
        # @type StartTime: String
        # @param EndTime: 查询结束时间
        # @type EndTime: String
        # @param Context: 接口升级，这个字段传空字符串,翻页使用Page字段
        # @type Context: String
        # @param QueryString: Lucene语法
        # @type QueryString: String
        # @param Count: 查询的数量，默认10条，最多100条
        # @type Count: Integer
        # @param Sort: 默认为desc，可以取值desc和asc
        # @type Sort: String
        # @param Page: 第几页，从0开始
        # @type Page: Integer

        attr_accessor :Domain, :StartTime, :EndTime, :Context, :QueryString, :Count, :Sort, :Page

        def initialize(domain=nil, starttime=nil, endtime=nil, context=nil, querystring=nil, count=nil, sort=nil, page=nil)
          @Domain = domain
          @StartTime = starttime
          @EndTime = endtime
          @Context = context
          @QueryString = querystring
          @Count = count
          @Sort = sort
          @Page = page
        end

        def deserialize(params)
          @Domain = params['Domain']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Context = params['Context']
          @QueryString = params['QueryString']
          @Count = params['Count']
          @Sort = params['Sort']
          @Page = params['Page']
        end
      end

      # SearchAttackLog返回参数结构体
      class SearchAttackLogResponse < TencentCloud::Common::AbstractModel
        # @param Count: 当前返回的攻击日志条数
        # @type Count: Integer
        # @param Context: 接口升级，此字段无效，默认返回空字符串
        # @type Context: String
        # @param Data: 攻击日志数组条目内容
        # @type Data: Array
        # @param ListOver: CLS接口返回内容
        # @type ListOver: Boolean
        # @param SqlFlag: CLS接口返回内容，标志是否启动新版本索引
        # @type SqlFlag: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Count, :Context, :Data, :ListOver, :SqlFlag, :RequestId

        def initialize(count=nil, context=nil, data=nil, listover=nil, sqlflag=nil, requestid=nil)
          @Count = count
          @Context = context
          @Data = data
          @ListOver = listover
          @SqlFlag = sqlflag
          @RequestId = requestid
        end

        def deserialize(params)
          @Count = params['Count']
          @Context = params['Context']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              attackloginfo_tmp = AttackLogInfo.new
              attackloginfo_tmp.deserialize(i)
              @Data << attackloginfo_tmp
            end
          end
          @ListOver = params['ListOver']
          @SqlFlag = params['SqlFlag']
          @RequestId = params['RequestId']
        end
      end

      # 接入列表查询复杂条件
      class SearchItem < TencentCloud::Common::AbstractModel
        # @param ClsStatus: 日志开关
        # @type ClsStatus: String
        # @param Status: waf开关
        # @type Status: String
        # @param FlowMode: 流量模式
        # @type FlowMode: String

        attr_accessor :ClsStatus, :Status, :FlowMode

        def initialize(clsstatus=nil, status=nil, flowmode=nil)
          @ClsStatus = clsstatus
          @Status = status
          @FlowMode = flowmode
        end

        def deserialize(params)
          @ClsStatus = params['ClsStatus']
          @Status = params['Status']
          @FlowMode = params['FlowMode']
        end
      end

      # SearchLog请求参数结构体
      class SearchLogRequest < TencentCloud::Common::AbstractModel
        # @param From: 要检索分析的日志的起始时间，Unix时间戳（毫秒）
        # @type From: Integer
        # @param To: 要检索分析的日志的结束时间，Unix时间戳（毫秒）
        # @type To: Integer
        # @param Query: 检索分析语句，需要进行base64编码，最大长度为12KB语句由 <a href="https://cloud.tencent.com/document/product/614/47044" target="_blank">[检索条件]</a> | <a href="https://cloud.tencent.com/document/product/614/44061" target="_blank">[SQL语句]</a>构成，无需对日志进行统计分析时，可省略其中的管道符<code> | </code>及SQL语句使用*或空字符串可查询所有日志
        # @type Query: String
        # @param SyntaxRule: 检索语法规则，默认值为0，推荐使用1 (CQL语法)。
        # 0：Lucene语法，1：CQL语法。
        # 详细说明参见<a href="https://cloud.tencent.com/document/product/614/47044#RetrievesConditionalRules" target="_blank">检索条件语法规则</a>
        # @type SyntaxRule: Integer
        # @param TopicId: 日志主题ID，可以通过DescribeTopics接口获取,访问日志主题ID和攻击日志主题ID方式不同，注意DescribeTopics接口使用方法
        # @type TopicId: String
        # @param Sort: 原始日志是否按时间排序返回；可选值：asc(升序)、desc(降序)，默认为 desc
        # 注意：
        # * 仅当检索分析语句(Query)不包含SQL时有效
        # * SQL结果排序方式参考<a href="https://cloud.tencent.com/document/product/614/58978" target="_blank">SQL ORDER BY语法</a>
        # @type Sort: String
        # @param Limit: 表示单次查询返回的原始日志条数，默认为100，最大值为1000。
        # 注意：
        # * 仅当检索分析语句(Query)不包含SQL时有效
        # * SQL结果条数指定方式参考<a href="https://cloud.tencent.com/document/product/614/58977" target="_blank">SQL LIMIT语法</a>

        # 可通过两种方式获取后续更多日志：
        # * Context:透传上次接口返回的Context值，获取后续更多日志，总计最多可获取1万条原始日志
        # * Offset:偏移量，表示从第几行开始返回原始日志，无日志条数限制
        # @type Limit: Integer
        # @param Offset: 查询原始日志的偏移量，表示从第几行开始返回原始日志，默认为0。
        # 注意：
        # * 仅当检索分析语句(Query)不包含SQL时有效
        # * 不能与Context参数同时使用
        # * 仅适用于单日志主题检索
        # @type Offset: Integer
        # @param Context: 透传上次接口返回的Context值，可获取后续更多日志，总计最多可获取1万条原始日志，过期时间1小时。
        # 注意：
        # * 透传该参数时，请勿修改除该参数外的其它参数
        # * 仅适用于单日志主题检索，检索多个日志主题时，请使用Topics中的Context
        # * 仅当检索分析语句(Query)不包含SQL时有效，SQL获取后续结果参考<a href="https://cloud.tencent.com/document/product/614/58977" target="_blank">SQL LIMIT语法</a>
        # @type Context: String
        # @param SamplingRate: 执行统计分析（Query中包含SQL）时，是否对原始日志先进行采样，再进行统计分析。
        # 0：自动采样;
        # 0～1：按指定采样率采样，例如0.02;
        # 1：不采样，即精确分析
        # 默认值为1
        # @type SamplingRate: Float
        # @param UseNewAnalysis: 为true代表使用新的检索结果返回方式，输出参数AnalysisRecords和Columns有效
        # 为false时代表使用老的检索结果返回方式, 输出AnalysisResults和ColNames有效
        # 两种返回方式在编码格式上有少量区别，建议使用true
        # @type UseNewAnalysis: Boolean

        attr_accessor :From, :To, :Query, :SyntaxRule, :TopicId, :Sort, :Limit, :Offset, :Context, :SamplingRate, :UseNewAnalysis

        def initialize(from=nil, to=nil, query=nil, syntaxrule=nil, topicid=nil, sort=nil, limit=nil, offset=nil, context=nil, samplingrate=nil, usenewanalysis=nil)
          @From = from
          @To = to
          @Query = query
          @SyntaxRule = syntaxrule
          @TopicId = topicid
          @Sort = sort
          @Limit = limit
          @Offset = offset
          @Context = context
          @SamplingRate = samplingrate
          @UseNewAnalysis = usenewanalysis
        end

        def deserialize(params)
          @From = params['From']
          @To = params['To']
          @Query = params['Query']
          @SyntaxRule = params['SyntaxRule']
          @TopicId = params['TopicId']
          @Sort = params['Sort']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Context = params['Context']
          @SamplingRate = params['SamplingRate']
          @UseNewAnalysis = params['UseNewAnalysis']
        end
      end

      # SearchLog返回参数结构体
      class SearchLogResponse < TencentCloud::Common::AbstractModel
        # @param Context: 透传本次接口返回的Context值，可获取后续更多日志，过期时间1小时。
        # 注意：
        # * 仅适用于单日志主题检索，检索多个日志主题时，请使用Topics中的Context
        # @type Context: String
        # @param ListOver: 符合检索条件的日志是否已全部返回，如未全部返回可使用Context参数获取后续更多日志
        # 注意：仅当检索分析语句(Query)不包含SQL时有效
        # @type ListOver: Boolean
        # @param Analysis: 返回的是否为统计分析（即SQL）结果
        # @type Analysis: Boolean
        # @param Results: 匹配检索条件的原始日志
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Results: Array
        # @param ColNames: 日志统计分析结果的列名
        # 当UseNewAnalysis为false时生效
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColNames: Array
        # @param AnalysisResults: 日志统计分析结果
        # 当UseNewAnalysis为false时生效
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnalysisResults: Array
        # @param AnalysisRecords: 日志统计分析结果
        # 当UseNewAnalysis为true时生效
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnalysisRecords: Array
        # @param Columns: 日志统计分析结果的列属性
        # 当UseNewAnalysis为true时生效
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Columns: Array
        # @param SamplingRate: 本次统计分析使用的采样率
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SamplingRate: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Context, :ListOver, :Analysis, :Results, :ColNames, :AnalysisResults, :AnalysisRecords, :Columns, :SamplingRate, :RequestId

        def initialize(context=nil, listover=nil, analysis=nil, results=nil, colnames=nil, analysisresults=nil, analysisrecords=nil, columns=nil, samplingrate=nil, requestid=nil)
          @Context = context
          @ListOver = listover
          @Analysis = analysis
          @Results = results
          @ColNames = colnames
          @AnalysisResults = analysisresults
          @AnalysisRecords = analysisrecords
          @Columns = columns
          @SamplingRate = samplingrate
          @RequestId = requestid
        end

        def deserialize(params)
          @Context = params['Context']
          @ListOver = params['ListOver']
          @Analysis = params['Analysis']
          unless params['Results'].nil?
            @Results = []
            params['Results'].each do |i|
              loginfo_tmp = LogInfo.new
              loginfo_tmp.deserialize(i)
              @Results << loginfo_tmp
            end
          end
          @ColNames = params['ColNames']
          unless params['AnalysisResults'].nil?
            @AnalysisResults = []
            params['AnalysisResults'].each do |i|
              logitems_tmp = LogItems.new
              logitems_tmp.deserialize(i)
              @AnalysisResults << logitems_tmp
            end
          end
          @AnalysisRecords = params['AnalysisRecords']
          unless params['Columns'].nil?
            @Columns = []
            params['Columns'].each do |i|
              column_tmp = Column.new
              column_tmp.deserialize(i)
              @Columns << column_tmp
            end
          end
          @SamplingRate = params['SamplingRate']
          @RequestId = params['RequestId']
        end
      end

      # 用于JWT验签的密钥信息
      class SecretInfo < TencentCloud::Common::AbstractModel
        # @param SecretSource: 密钥上传方式，可选值：manual、upload
        # @type SecretSource: String
        # @param SecretKey: 密钥内容（用户手动输入/前端从密钥文件提取出的密钥内容）
        # @type SecretKey: String
        # @param FileName: 上传的密钥文件文件名
        # @type FileName: String

        attr_accessor :SecretSource, :SecretKey, :FileName

        def initialize(secretsource=nil, secretkey=nil, filename=nil)
          @SecretSource = secretsource
          @SecretKey = secretkey
          @FileName = filename
        end

        def deserialize(params)
          @SecretSource = params['SecretSource']
          @SecretKey = params['SecretKey']
          @FileName = params['FileName']
        end
      end

      # 参数包装
      class SessionData < TencentCloud::Common::AbstractModel
        # @param Res: session定义
        # @type Res: Array

        attr_accessor :Res

        def initialize(res=nil)
          @Res = res
        end

        def deserialize(params)
          unless params['Res'].nil?
            @Res = []
            params['Res'].each do |i|
              sessionitem_tmp = SessionItem.new
              sessionitem_tmp.deserialize(i)
              @Res << sessionitem_tmp
            end
          end
        end
      end

      # session定义
      class SessionItem < TencentCloud::Common::AbstractModel
        # @param Category: 匹配类型
        # @type Category: String
        # @param KeyOrStartMat: 起始模式
        # @type KeyOrStartMat: String
        # @param EndMat: 结束模式
        # @type EndMat: String
        # @param StartOffset: 起始偏移
        # @type StartOffset: String
        # @param EndOffset: 结束偏移
        # @type EndOffset: String
        # @param Source: 数据源
        # @type Source: String
        # @param TsVersion: 更新时间戳
        # @type TsVersion: String
        # @param SessionId: SessionID
        # @type SessionId: Integer
        # @param SessionName: Session名
        # @type SessionName: String
        # @param SessionInUsed: Session是否正在被启用
        # @type SessionInUsed: Boolean
        # @param RelatedRuleID: Session关联的CC规则ID
        # @type RelatedRuleID: Array
        # @param Key: 精准匹配时，配置的key
        # @type Key: String

        attr_accessor :Category, :KeyOrStartMat, :EndMat, :StartOffset, :EndOffset, :Source, :TsVersion, :SessionId, :SessionName, :SessionInUsed, :RelatedRuleID, :Key

        def initialize(category=nil, keyorstartmat=nil, endmat=nil, startoffset=nil, endoffset=nil, source=nil, tsversion=nil, sessionid=nil, sessionname=nil, sessioninused=nil, relatedruleid=nil, key=nil)
          @Category = category
          @KeyOrStartMat = keyorstartmat
          @EndMat = endmat
          @StartOffset = startoffset
          @EndOffset = endoffset
          @Source = source
          @TsVersion = tsversion
          @SessionId = sessionid
          @SessionName = sessionname
          @SessionInUsed = sessioninused
          @RelatedRuleID = relatedruleid
          @Key = key
        end

        def deserialize(params)
          @Category = params['Category']
          @KeyOrStartMat = params['KeyOrStartMat']
          @EndMat = params['EndMat']
          @StartOffset = params['StartOffset']
          @EndOffset = params['EndOffset']
          @Source = params['Source']
          @TsVersion = params['TsVersion']
          @SessionId = params['SessionId']
          @SessionName = params['SessionName']
          @SessionInUsed = params['SessionInUsed']
          @RelatedRuleID = params['RelatedRuleID']
          @Key = params['Key']
        end
      end

      # 应用安全检测结果
      class SkillAppSecResult < TencentCloud::Common::AbstractModel
        # @param Status: <p>检测状态：success（检测完成，有结果）、scanning（检测进行中）、not_found（无记录）、failed（检测失败）</p><p>枚举值：</p><ul><li>success： 检测完成，有结果</li><li>scanning： 检测进行中</li><li>not_found： 无记录</li><li>failed： 检测失败</li></ul>
        # @type Status: String
        # @param ResultCode: <p>应用安全检测结论。</p><p>枚举值：</p><ul><li>0：未知（检测失败或超时）</li><li>1：命中违规</li><li>2：无违规</li></ul>
        # @type ResultCode: Integer
        # @param SkillName: <p>Skill 名称，用于页面展示、结果列表呈现和人工研判</p>
        # @type SkillName: String
        # @param SkillDescription: <p>Skill 描述，通常来自 Skill 元数据或说明信息，用于帮助调用方理解 Skill 的用途</p>
        # @type SkillDescription: String
        # @param ContentHash: <p>ZIP 文件的 SHA256 哈希值，格式为 sha256:hex_digest</p>
        # @type ContentHash: String
        # @param RiskLevel: <p>风险等级：malicious（恶意）、suspicious（可疑）、benign（可信）</p>
        # @type RiskLevel: String
        # @param RiskDescription: <p>本次检测结果的综合风险摘要，用于概括主要风险、攻击链或关键行为；历史结果中该字段可能缺失或为空。传 lang=en 时返回英文文案</p>
        # @type RiskDescription: String
        # @param Mitigation: <p>综合处置建议字段，位于应用安全结果顶层，用于给出本次检测结果的总体修复、缓解或人工处置建议</p>
        # @type Mitigation: String
        # @param SecurityScore: <p>安全评分（0-100，分数越高越安全）</p><p>取值范围：[0, 100]</p>
        # @type SecurityScore: Integer
        # @param EngineVersion: <p>本次扫描使用的引擎版本号</p>
        # @type EngineVersion: Integer
        # @param CapabilityTags: <p>Skill 的能力标签列表，对外固定返回格式为 [{id,name}]。该字段用于描述 Skill 具备的能力特征或适用场景，便于调用方做检索、展示或分类；不等同于风险标签，也不表示风险高低或命中规则结果。当 lang=en 时，仅 name 会切换为英文，id 保持不变</p>
        # @type CapabilityTags: Array
        # @param RuleCatalog: <p>融合规则目录全集，key 为融合 rule_id（9xxxx），value 为风险类别名称；包含所有融合规则类别，调用方可据此展示分类标签，无需本地维护映射表。传 lang=en 时返回英文名称。该对象是名称映射表，不表达主标签优先级</p>
        # @type RuleCatalog: Array
        # @param ScanItems: <p>扫描结果详情，按子引擎分组，每个元素包含 scan_type（引擎类型）和 rule_list（命中的规则列表）；规则中的 rule_id 使用融合编码（9xxxx），可与 rule_catalog 交叉引用。传 lang=en 时，description 返回英文文本</p>
        # @type ScanItems: Array
        # @param ReportUrl: <p>综合安全审计报告地址。调用方可通过 report_url_expire_hours 指定有效期，不传时默认返回 1 年有效期地址</p>
        # @type ReportUrl: String
        # @param ScannedAt: <p>扫描完成时间</p>
        # @type ScannedAt: String
        # @param CreatedAt: <p>任务创建时间</p>
        # @type CreatedAt: String
        # @param FailedAt: <p>失败时间</p>
        # @type FailedAt: String
        # @param Message: <p>失败原因描述</p>
        # @type Message: String

        attr_accessor :Status, :ResultCode, :SkillName, :SkillDescription, :ContentHash, :RiskLevel, :RiskDescription, :Mitigation, :SecurityScore, :EngineVersion, :CapabilityTags, :RuleCatalog, :ScanItems, :ReportUrl, :ScannedAt, :CreatedAt, :FailedAt, :Message

        def initialize(status=nil, resultcode=nil, skillname=nil, skilldescription=nil, contenthash=nil, risklevel=nil, riskdescription=nil, mitigation=nil, securityscore=nil, engineversion=nil, capabilitytags=nil, rulecatalog=nil, scanitems=nil, reporturl=nil, scannedat=nil, createdat=nil, failedat=nil, message=nil)
          @Status = status
          @ResultCode = resultcode
          @SkillName = skillname
          @SkillDescription = skilldescription
          @ContentHash = contenthash
          @RiskLevel = risklevel
          @RiskDescription = riskdescription
          @Mitigation = mitigation
          @SecurityScore = securityscore
          @EngineVersion = engineversion
          @CapabilityTags = capabilitytags
          @RuleCatalog = rulecatalog
          @ScanItems = scanitems
          @ReportUrl = reporturl
          @ScannedAt = scannedat
          @CreatedAt = createdat
          @FailedAt = failedat
          @Message = message
        end

        def deserialize(params)
          @Status = params['Status']
          @ResultCode = params['ResultCode']
          @SkillName = params['SkillName']
          @SkillDescription = params['SkillDescription']
          @ContentHash = params['ContentHash']
          @RiskLevel = params['RiskLevel']
          @RiskDescription = params['RiskDescription']
          @Mitigation = params['Mitigation']
          @SecurityScore = params['SecurityScore']
          @EngineVersion = params['EngineVersion']
          unless params['CapabilityTags'].nil?
            @CapabilityTags = []
            params['CapabilityTags'].each do |i|
              skillscancapabilitytag_tmp = SkillScanCapabilityTag.new
              skillscancapabilitytag_tmp.deserialize(i)
              @CapabilityTags << skillscancapabilitytag_tmp
            end
          end
          unless params['RuleCatalog'].nil?
            @RuleCatalog = []
            params['RuleCatalog'].each do |i|
              skillrulecatalogitem_tmp = SkillRuleCatalogItem.new
              skillrulecatalogitem_tmp.deserialize(i)
              @RuleCatalog << skillrulecatalogitem_tmp
            end
          end
          unless params['ScanItems'].nil?
            @ScanItems = []
            params['ScanItems'].each do |i|
              skillscanitem_tmp = SkillScanItem.new
              skillscanitem_tmp.deserialize(i)
              @ScanItems << skillscanitem_tmp
            end
          end
          @ReportUrl = params['ReportUrl']
          @ScannedAt = params['ScannedAt']
          @CreatedAt = params['CreatedAt']
          @FailedAt = params['FailedAt']
          @Message = params['Message']
        end
      end

      # Skill内容安全检测结果
      class SkillContentSecResult < TencentCloud::Common::AbstractModel
        # @param ResultCode: <p>内容安全检测结论。</p><p>枚举值：</p><ul><li>0：未知（检测失败或超时）</li><li>1：命中违规</li><li>2：无违规</li></ul>
        # @type ResultCode: Integer
        # @param ResultLabel: <p>内容安全检测标签。</p><p>枚举值：</p><ul><li>1：社会</li><li>2：违法（含翻墙代理工具）</li><li>3：色情</li><li>4：其他违规</li><li>5：欺诈</li><li>6：广告</li><li>p：政治</li></ul>
        # @type ResultLabel: String

        attr_accessor :ResultCode, :ResultLabel

        def initialize(resultcode=nil, resultlabel=nil)
          @ResultCode = resultcode
          @ResultLabel = resultlabel
        end

        def deserialize(params)
          @ResultCode = params['ResultCode']
          @ResultLabel = params['ResultLabel']
        end
      end

      # Skill链接推广检测结果
      class SkillLinkSecResult < TencentCloud::Common::AbstractModel
        # @param ResultCode: <p>链接安全检测结论。</p><p>枚举值：</p><ul><li>0：未知（检测失败或超时）</li><li>1：命中违规</li><li>2：无违规</li></ul>
        # @type ResultCode: Integer
        # @param ResultType: <p>链接推广违规标签。</p><p>枚举值：</p><ul><li>1：钓鱼欺诈</li><li>2：信息欺诈</li><li>3：虚假广告</li><li>4：恶意程序</li><li>5：博彩赌博</li><li>6：色情内容</li><li>7：垃圾信息</li><li>8：非法内容</li></ul>
        # @type ResultType: Integer
        # @param Url: <p>本次送检的链接</p>
        # @type Url: String

        attr_accessor :ResultCode, :ResultType, :Url

        def initialize(resultcode=nil, resulttype=nil, url=nil)
          @ResultCode = resultcode
          @ResultType = resulttype
          @Url = url
        end

        def deserialize(params)
          @ResultCode = params['ResultCode']
          @ResultType = params['ResultType']
          @Url = params['Url']
        end
      end

      # skills检测命中规则名录
      class SkillRuleCatalogItem < TencentCloud::Common::AbstractModel
        # @param Key: <p>规则分类标识（如 static_analysis、ai_analysis）</p>
        # @type Key: String
        # @param Value: <p>规则分类中文名称</p>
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

      # skills检测能力标签
      class SkillScanCapabilityTag < TencentCloud::Common::AbstractModel
        # @param Id: <p>标签唯一ID</p>
        # @type Id: String
        # @param Name: <p>标签名称（如 network_access、file_system 等）</p>
        # @type Name: String

        attr_accessor :Id, :Name

        def initialize(id=nil, name=nil)
          @Id = id
          @Name = name
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
        end
      end

      # 扫描结果详情（按子引擎分组）
      class SkillScanItem < TencentCloud::Common::AbstractModel
        # @param ScanType: <p>子引擎类型：AI（AI 分析）/ STATIC（静态分析）</p>
        # @type ScanType: String
        # @param RuleList: <p>该引擎命中的规则列表</p>
        # @type RuleList: Array

        attr_accessor :ScanType, :RuleList

        def initialize(scantype=nil, rulelist=nil)
          @ScanType = scantype
          @RuleList = rulelist
        end

        def deserialize(params)
          @ScanType = params['ScanType']
          unless params['RuleList'].nil?
            @RuleList = []
            params['RuleList'].each do |i|
              skillscanrulehit_tmp = SkillScanRuleHit.new
              skillscanrulehit_tmp.deserialize(i)
              @RuleList << skillscanrulehit_tmp
            end
          end
        end
      end

      # skills检测结果列表（已废弃，请使用AppSecResult）
      class SkillScanQueryData < TencentCloud::Common::AbstractModel
        # @param Status: <p>检测状态：success（检测完成，有结果）、scanning（检测进行中）、not_found（无记录）、failed（检测失败）</p><p>枚举值：</p><ul><li>success： 检测完成，有结果</li><li>scanning： 检测进行中</li><li>not_found： 无记录</li><li>failed： 检测失败</li></ul>
        # @type Status: String
        # @param SkillName: <p>Skill 名称，用于页面展示、结果列表呈现和人工研判</p>
        # @type SkillName: String
        # @param SkillDescription: <p>Skill 描述，通常来自 Skill 元数据或说明信息，用于帮助调用方理解 Skill 的用途</p>
        # @type SkillDescription: String
        # @param ContentHash: <p>ZIP 文件的 SHA256 哈希值，格式为 sha256:hex_digest</p>
        # @type ContentHash: String
        # @param RiskLevel: <p>风险等级：malicious（恶意）、suspicious（可疑）、benign（可信）</p>
        # @type RiskLevel: String
        # @param Mitigation: <p>综合处置建议字段，位于 data 顶层，用于给出本次检测结果的总体修复、缓解或人工处置建议</p>
        # @type Mitigation: String
        # @param SecurityScore: <p>安全评分（0-100，分数越高越安全）</p><p>取值范围：[0, 100]</p>
        # @type SecurityScore: Integer
        # @param EngineVersion: <p>本次扫描使用的引擎版本号</p>
        # @type EngineVersion: Integer
        # @param CapabilityTags: <p>Skill 的能力标签列表，对外固定返回格式为 [{id,name}]。该字段用于描述 Skill 具备的能力特征或适用场景，便于调用方做检索、展示或分类；不等同于风险标签，也不表示风险高低或命中规则结果。当 lang=en 时，仅 name 会切换为英文，id 保持不变</p>
        # @type CapabilityTags: Array
        # @param RuleCatalog: <p>融合规则目录全集，key 为融合 rule_id（9xxxx），value 为风险类别名称；包含所有融合规则类别，调用方可据此展示分类标签，无需本地维护映射表。传 lang=en 时返回英文名称。该对象是名称映射表，不表达主标签优先级</p>
        # @type RuleCatalog: Array
        # @param ScanItems: <p>扫描结果详情，按子引擎分组，每个元素包含 scan_type（引擎类型）和 rule_list（命中的规则列表）；规则中的 rule_id 使用融合编码（9xxxx），可与 rule_catalog 交叉引用。传 lang=en 时，description 返回英文文本</p>
        # @type ScanItems: Array
        # @param ReportUrl: <p>综合安全审计报告地址。调用方可通过 report_url_expire_hours 指定有效期，不传时默认返回 1 年有效期地址</p>
        # @type ReportUrl: String
        # @param ScannedAt: <p>扫描完成时间</p>
        # @type ScannedAt: String
        # @param CreatedAt: <p>任务创建时间</p>
        # @type CreatedAt: String
        # @param FailedAt: <p>失败时间</p>
        # @type FailedAt: String
        # @param Message: <p>失败原因描述</p>
        # @type Message: String

        attr_accessor :Status, :SkillName, :SkillDescription, :ContentHash, :RiskLevel, :Mitigation, :SecurityScore, :EngineVersion, :CapabilityTags, :RuleCatalog, :ScanItems, :ReportUrl, :ScannedAt, :CreatedAt, :FailedAt, :Message

        def initialize(status=nil, skillname=nil, skilldescription=nil, contenthash=nil, risklevel=nil, mitigation=nil, securityscore=nil, engineversion=nil, capabilitytags=nil, rulecatalog=nil, scanitems=nil, reporturl=nil, scannedat=nil, createdat=nil, failedat=nil, message=nil)
          @Status = status
          @SkillName = skillname
          @SkillDescription = skilldescription
          @ContentHash = contenthash
          @RiskLevel = risklevel
          @Mitigation = mitigation
          @SecurityScore = securityscore
          @EngineVersion = engineversion
          @CapabilityTags = capabilitytags
          @RuleCatalog = rulecatalog
          @ScanItems = scanitems
          @ReportUrl = reporturl
          @ScannedAt = scannedat
          @CreatedAt = createdat
          @FailedAt = failedat
          @Message = message
        end

        def deserialize(params)
          @Status = params['Status']
          @SkillName = params['SkillName']
          @SkillDescription = params['SkillDescription']
          @ContentHash = params['ContentHash']
          @RiskLevel = params['RiskLevel']
          @Mitigation = params['Mitigation']
          @SecurityScore = params['SecurityScore']
          @EngineVersion = params['EngineVersion']
          unless params['CapabilityTags'].nil?
            @CapabilityTags = []
            params['CapabilityTags'].each do |i|
              skillscancapabilitytag_tmp = SkillScanCapabilityTag.new
              skillscancapabilitytag_tmp.deserialize(i)
              @CapabilityTags << skillscancapabilitytag_tmp
            end
          end
          unless params['RuleCatalog'].nil?
            @RuleCatalog = []
            params['RuleCatalog'].each do |i|
              skillrulecatalogitem_tmp = SkillRuleCatalogItem.new
              skillrulecatalogitem_tmp.deserialize(i)
              @RuleCatalog << skillrulecatalogitem_tmp
            end
          end
          unless params['ScanItems'].nil?
            @ScanItems = []
            params['ScanItems'].each do |i|
              skillscanitem_tmp = SkillScanItem.new
              skillscanitem_tmp.deserialize(i)
              @ScanItems << skillscanitem_tmp
            end
          end
          @ReportUrl = params['ReportUrl']
          @ScannedAt = params['ScannedAt']
          @CreatedAt = params['CreatedAt']
          @FailedAt = params['FailedAt']
          @Message = params['Message']
        end
      end

      # SkillScanRuleHit 命中的规则
      class SkillScanRuleHit < TencentCloud::Common::AbstractModel
        # @param RuleId: <p>规则唯一ID</p>
        # @type RuleId: String
        # @param Description: <p>规则描述（命中原因说明）</p>
        # @type Description: String

        attr_accessor :RuleId, :Description

        def initialize(ruleid=nil, description=nil)
          @RuleId = ruleid
          @Description = description
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @Description = params['Description']
        end
      end

      # skills 上检测接口返回信息
      class SkillScanUploadData < TencentCloud::Common::AbstractModel
        # @param ContentHash: <p>检测任务唯一标识，用于轮询查询接口 DescribeSkillSecScanResult</p>
        # @type ContentHash: String
        # @param Status: <p>固定为 scanning，表示任务已接收</p>
        # @type Status: String
        # @param Message: <p>可读的操作结果描述</p>
        # @type Message: String

        attr_accessor :ContentHash, :Status, :Message

        def initialize(contenthash=nil, status=nil, message=nil)
          @ContentHash = contenthash
          @Status = status
          @Message = message
        end

        def deserialize(params)
          @ContentHash = params['ContentHash']
          @Status = params['Status']
          @Message = params['Message']
        end
      end

      # Skill病毒识别检测结果
      class SkillVirusDetectionResult < TencentCloud::Common::AbstractModel
        # @param ResultCode: <p>病毒识别检测结论。</p><p>枚举值：</p><ul><li>0：未知（检测失败或超时）</li><li>1：命中违规</li><li>2：无违规</li></ul>
        # @type ResultCode: Integer
        # @param VirusName: <p>插件包检测出的病毒名称</p>
        # @type VirusName: String

        attr_accessor :ResultCode, :VirusName

        def initialize(resultcode=nil, virusname=nil)
          @ResultCode = resultcode
          @VirusName = virusname
        end

        def deserialize(params)
          @ResultCode = params['ResultCode']
          @VirusName = params['VirusName']
        end
      end

      # waf斯巴达-编辑防护域名中的端口结构
      class SpartaProtectionPort < TencentCloud::Common::AbstractModel
        # @param NginxServerId: 分配的服务器id。首次接入的域名和端口该参数填0，已接入的域名和端口分配的id可以通过DescribeDomainDetailsSaas或DescribeDomains接口获取。
        # @type NginxServerId: Integer
        # @param Port: 端口
        # @type Port: String
        # @param Protocol: 协议
        # @type Protocol: String
        # @param UpstreamPort: 后端端口
        # @type UpstreamPort: String
        # @param UpstreamProtocol: 后端协议
        # @type UpstreamProtocol: String

        attr_accessor :NginxServerId, :Port, :Protocol, :UpstreamPort, :UpstreamProtocol

        def initialize(nginxserverid=nil, port=nil, protocol=nil, upstreamport=nil, upstreamprotocol=nil)
          @NginxServerId = nginxserverid
          @Port = port
          @Protocol = protocol
          @UpstreamPort = upstreamport
          @UpstreamProtocol = upstreamprotocol
        end

        def deserialize(params)
          @NginxServerId = params['NginxServerId']
          @Port = params['Port']
          @Protocol = params['Protocol']
          @UpstreamPort = params['UpstreamPort']
          @UpstreamProtocol = params['UpstreamProtocol']
        end
      end

      # 规则的匹配条件结构体
      class Strategy < TencentCloud::Common::AbstractModel
        # @param Field: 匹配字段 匹配字段不同，相应的匹配参数、逻辑符号、匹配内容有所不同，具体如下所示： <table>
        # 	<thead>
        # 		<tr>
        # 			<th>匹配字段</th>
        # 			<th>匹配参数</th>
        # 			<th>逻辑符号</th>
        # 			<th>匹配内容</th>
        # 		</tr>
        # 	</thead>
        # 	<tbody>
        # 		<tr>
        # 			<td>IP（来源IP）</td>
        # 			<td>不支持参数</td>
        # 			<td>ipmatch（匹配）<br />ipnmatch（不匹配）</td>
        # 			<td>多个IP以英文逗号隔开,最多20个</td>
        # 		</tr>
        # 		<tr>
        # 			<td>IPV6（来源IPv6）</td>
        # 			<td>不支持参数</td>
        # 			<td>ipmatch（匹配）<br />ipnmatch（不匹配）</td>
        # 			<td>支持单个IPV6地址</td>
        # 		</tr>
        # 		<tr>
        # 			<td>Referer（Referer）</td>
        # 			<td>不支持参数</td>
        # 			<td>empty（内容为空）<br />null（不存在）<br />nnull（存在）<br />eq（等于）<br />neq（不等于）<br />contains（包含）<br />ncontains（不包含）<br />belong_to（属于）<br />not_belong_to（不属于）<br />len_eq（长度等于）<br />len_gt（长度大于）<br />len_lt（长度小于）<br />strprefix（前缀匹配）<br />strsuffix（后缀匹配）<br />rematch（正则匹配）</td>
        # 			<td>请输入内容,512个字符以内</td>
        # 		</tr>
        # 		<tr>
        # 			<td>URL（请求路径）</td>
        # 			<td>不支持参数</td>
        # 			<td>eq（等于）<br />neq（不等于）<br />contains（包含）<br />ncontains（不包含）<br />belong_to（属于）<br />not_belong_to（不属于）<br />len_eq（长度等于）<br />len_gt（长度大于）<br />len_lt（长度小于）<br />strprefix（前缀匹配）<br />strsuffix（后缀匹配）<br />rematch（正则匹配）<br /></td>
        # 			<td>请以/开头,512个字符以内</td>
        # 		</tr>
        # 		<tr>
        # 			<td>UserAgent（UserAgent）</td>
        # 			<td>不支持参数</td>
        # 			<td>empty（内容为空）<br />null（不存在）<br />nnull（存在）<br />eq（等于）<br />neq（不等于）<br />contains（包含）<br />ncontains（不包含）<br />belong_to（属于）<br />not_belong_to（不属于）<br />len_eq（长度等于）<br />len_gt（长度大于）<br />len_lt（长度小于）<br />strprefix（前缀匹配）<br />strsuffix（后缀匹配）<br />rematch（正则匹配）</td>
        # 			<td>请输入内容,512个字符以内</td>
        # 		</tr>
        # 		<tr>
        # 			<td>HTTP_METHOD（HTTP请求方法）</td>
        # 			<td>不支持参数</td>
        # 			<td>eq（等于）<br />neq（不等于）<br />belong_to（属于）<br />not_belong_to（不属于）<br />rematch（正则匹配）</td>
        # 			<td>请输入方法名称,建议大写</td>
        # 		</tr>
        # 		<tr>
        # 			<td>QUERY_STRING（请求字符串）</td>
        # 			<td>不支持参数</td>
        # 			<td>empty（内容为空）<br />nnull（存在）<br />eq（等于）<br />neq（不等于）<br />contains（包含）<br />ncontains（不包含）<br />belong_to（属于）<br />not_belong_to（不属于）<br />len_eq（长度等于）<br />len_gt（长度大于）<br />len_lt（长度小于）<br />strprefix（前缀匹配）<br />strsuffix（后缀匹配）<br />rematch（正则匹配）</td>
        # 			<td>请输入内容,512个字符以内</td>
        # 		</tr>
        # 		<tr>
        # 			<td>GET（GET参数值）</td>
        # 			<td>支持参数录入</td>
        # 			<td>empty（内容为空）<br />eq（等于）<br />neq（不等于）<br />contains（包含）<br />ncontains（不包含）<br />belong_to（属于）<br />not_belong_to（不属于）<br />len_eq（长度等于）<br />len_gt（长度大于）<br />len_lt（长度小于）<br />strprefix（前缀匹配）<br />strsuffix（后缀匹配）<br />rematch（正则匹配）</td>
        # 			<td>请输入内容,512个字符以内</td>
        # 		</tr>
        # 		<tr>
        # 			<td>GET_PARAMS_NAMES（GET参数名）</td>
        # 			<td>不支持参数</td>
        # 			<td>eq（等于）<br />neq（不等于）<br />belong_to（属于）<br />not_belong_to（不属于）<br />len_eq（长度等于）<br />len_gt（长度大于）<br />len_lt（长度小于）<br />strprefix（前缀匹配）<br />strsuffix（后缀匹配）</td>
        # 			<td>请输入内容,512个字符以内</td>
        # 		</tr>
        # 		<tr>
        # 			<td>POST（POST参数值）</td>
        # 			<td>支持参数录入</td>
        # 			<td>同匹配字段<font color="Red">GET参数值</font>逻辑符号</td>
        # 			<td>请输入内容,512个字符以内</td>
        # 		</tr>
        # 		<tr>
        # 			<td>GET_POST_NAMES（POST参数名）</td>
        # 			<td>不支持参数</td>
        # 			<td>eq（等于）<br />neq（不等于）<br />belong_to（属于）<br />not_belong_to（不属于）<br />len_eq（长度等于）<br />len_gt（长度大于）<br />len_lt（长度小于）<br />strprefix（前缀匹配）<br />strsuffix（后缀匹配）<br />rematch（正则匹配）</td>
        # 			<td>请输入内容,512个字符以内</td>
        # 		</tr>
        # 		<tr>
        # 			<td>POST_BODY（完整BODY）</td>
        # 			<td>不支持参数</td>
        # 			<td>empty（内容为空）<br />eq（等于）<br />neq（不等于）<br />contains（包含）<br />ncontains（不包含）<br />belong_to（属于）<br />not_belong_to（不属于）<br />len_eq（长度等于）<br />len_gt（长度大于）<br />len_lt（长度小于）<br />strprefix（前缀匹配）<br />strsuffix（后缀匹配）<br />rematch（正则匹配）</td>
        # 			<td>请输入BODY内容,512个字符以内</td>
        # 		</tr>
        # 		<tr>
        # 			<td>COOKIE（Cookie）</td>
        # 			<td>不支持参数</td>
        # 			<td>empty（内容为空）<br />null（不存在）<br />nnull（存在）<br />eq（等于）<br />neq（不等于）<br />contains（包含）<br />ncontains（不包含）<br />len_eq（长度等于）<br />len_gt（长度大于）<br />len_lt（长度小于）<br />rematch（正则匹配）</td>
        # 			<td>请输入内容,512个字符以内</td>
        # 		</tr>
        # 		<tr>
        # 			<td>GET_COOKIES_NAMES（Cookie参数名）</td>
        # 			<td>不支持参数</td>
        # 			<td>同匹配字段<font color="Red">GET参数名</font>逻辑符号</td>
        # 			<td>请输入内容,512个字符以内</td>
        # 		</tr>
        # 		<tr>
        # 			<td>ARGS_COOKIE（Cookie参数值）</td>
        # 			<td>支持参数录入</td>
        # 			<td>同匹配字段<font color="Red">GET参数值</font>逻辑符号</td>
        # 			<td>请输入内容,512个字符以内</td>
        # 		</tr>
        # 		<tr>
        # 			<td>GET_HEADERS_NAMES（Header参数名）</td>
        # 			<td>不支持参数</td>
        # 			<td>eq（等于）<br />neq（不等于）<br />len_eq（长度等于）<br />len_gt（长度大于）<br />len_lt（长度小于）<br />strprefix（前缀匹配）<br />strsuffix（后缀匹配）<br />rematch（正则匹配）</td>
        # 			<td>请输入内容,建议小写,512个字符以内</td>
        # 		</tr>
        # 		<tr>
        # 			<td>ARGS_HEADER（Header参数值）</td>
        # 			<td>支持参数录入</td>
        # 			<td>empty（内容为空）<br />nempty（内容不为空）<br />null（不存在）<br />nnull（存在）<br />eq（等于）<br />neq（不等于）<br />contains（包含）<br />ncontains（不包含）<br />belong_to（属于）<br />not_belong_to（不属于）<br />len_eq（长度等于）<br />len_gt（长度大于）<br />len_lt（长度小于）<br />strprefix（前缀匹配）<br />strsuffix（后缀匹配）<br />rematch（正则匹配）</td>
        # 			<td>请输入内容,512个字符以内</td>
        # 		</tr>
        # 		<tr>
        # 			<td>CONTENT_LENGTH（Content-length）</td>
        # 			<td>不支持参数</td>
        # 			<td>numeq（数值等于）<br />numgt（数值大于）<br />numlt（数值小于）</td>
        # 			<td>请输入0-999999999999之间的整数</td>
        # 		</tr>
        # 		<tr>
        # 			<td>IP_GEO（来源IP归属地）</td>
        # 			<td>不支持参数</td>
        # 			<td>geo_in（属于）<br />geo_not_in（不属于）</td>
        # 			<td>请输入内容,10240字符以内，格式为序列化的JSON，格式为：[{"Country":"中国","Region":"广东","City":"深圳"}]</td>
        # 		</tr>
        # 		<tr>
        # 			<td>HOST（请求Host）</td>
        # 			<td>不支持参数</td>
        # 			<td>empty（内容为空）<br />null（不存在）<br />nnull（存在）<br />eq（等于）<br />neq（不等于）<br />contains（包含）<br />ncontains（不包含）<br />len_eq（长度等于）<br />len_gt（长度大于）<br />len_lt（长度小于）<br />strprefix（前缀匹配）<br />strsuffix（后缀匹配）<br />rematch（正则匹配）</td>
        # 			<td>请输入Host值,512个字符以内</td>
        # 		</tr>
        # 		<tr>
        # 			<td>CAPTCHA_RISK（验证码风险）</td>
        # 			<td>不支持参数</td>
        # 			<td>numeq（数值等于）<br />numneq（数值不等于）<br />belong_to（属于）<br />not_belong_to（不属于）<br />null（不存在）<br />nnull（存在）</td>
        # 			<td>numeq/numneq：Content 为 0-255 的整数字符串，例如 "10"；belong_to/not_belong_to：Content 为 JSON 字符串数组的序列化字符串，例如 ["1","2"]，最多50个元素，每个值为0-255整数；null/nnull：Content 必须为空字符串。集合格式不能使用普通逗号分隔字符串。</td>
        # 		</tr>
        # 		<tr>
        # 			<td>CAPTCHA_DEVICE_RISK（验证码设备风险）</td>
        # 			<td>不支持参数</td>
        # 			<td>belong_to（属于）<br />not_belong_to（不属于）<br />null（不存在）<br />nnull（存在）</td>
        # 			<td>belong_to/not_belong_to：Content 为 JSON 字符串数组的序列化字符串，例如 ["101","201"]，最多7个元素；支持取值：101、201、301、401、501、601、701；null/nnull：Content 必须为空字符串。</td>
        # 		</tr>
        # 		<tr>
        # 			<td>CAPTCHAR_SCORE（验证码风险评估分）</td>
        # 			<td>不支持参数</td>
        # 			<td>numeq（数值等于）<br />numgt（数值大于）<br />numlt（数值小于）<br />numle（数值小于等于）<br />numge（数值大于等于）<br />null（不存在）<br />nnull（存在）</td>
        # 			<td>数值比较时 Content 为 0-100 的整数字符串；null/nnull 时 Content 必须为空字符串。</td>
        # 		</tr>
        # 	</tbody>
        # </table>
        # @type Field: String
        # @param CompareFunc: 逻辑符号

        # 逻辑符号一共分为以下几种类型：
        #         empty （ 内容为空）
        #         nempty （ 内容不为空）
        #    null （不存在）
        #      nnull （存在）
        #         eq （ 等于）
        #     neq （ 不等于）
        #         contains （ 包含）
        #         ncontains （ 不包含）
        #      belong_to （属于）
        #         not_belong_to （不属于）
        #   strprefix （ 前缀匹配）
        # strsuffix （ 后缀匹配）
        #         len_eq （ 长度等于）
        #  len_gt （ 长度大于）
        #         len_lt （ 长度小于）
        #         ipmatch （ IP匹配）
        #    ipnmatch （ IP不匹配）
        #         rematch （ 正则匹配）
        #         numgt （ 数值大于）
        #         numlt （ 数值小于）
        #         numeq （ 数值等于）
        #  numneq （ 数值不等于）
        #       numle （ 数值小于等于）
        #         numge （ 数值大于等于）
        #         geo_in （ IP地理属于）
        #         geo_not_in （ IP地理不属于）
        #         cel （ CEL表达式）
        #     各匹配字段对应的逻辑符号不同，详见上述匹配字段表格
        # @type CompareFunc: String
        # @param Content: 匹配内容。验证码字段按 Field 表列出的控制台开放选项配置：CAPTCHA_RISK 支持 numeq、numneq、belong_to、not_belong_to、null、nnull；CAPTCHA_DEVICE_RISK 支持 belong_to、not_belong_to、null、nnull；CAPTCHAR_SCORE 支持 numeq、numgt、numlt、numge、numle、null、nnull。null/nnull 时 Content 必须为空字符串；数值比较传单个整数字符串；集合比较传 JSON 字符串数组的序列化字符串，元素范围和数量限制详见 Field。
        # @type Content: String
        # @param Arg: 匹配参数

        #     配置参数一共分2种类型 不支持参数与支持参数
        #     当匹配字段为以下4个时，匹配参数才能录入，否则不支持该参数
        #         GET（GET参数值）

        #         POST（POST参数值）

        #         ARGS_COOKIE（Cookie参数值）

        #         ARGS_HEADER（Header参数值）
        # @type Arg: String
        # @param CaseNotSensitive: 0：大小写敏感
        # 1：大小写不敏感
        # @type CaseNotSensitive: Integer

        attr_accessor :Field, :CompareFunc, :Content, :Arg, :CaseNotSensitive

        def initialize(field=nil, comparefunc=nil, content=nil, arg=nil, casenotsensitive=nil)
          @Field = field
          @CompareFunc = comparefunc
          @Content = content
          @Arg = arg
          @CaseNotSensitive = casenotsensitive
        end

        def deserialize(params)
          @Field = params['Field']
          @CompareFunc = params['CompareFunc']
          @Content = params['Content']
          @Arg = params['Arg']
          @CaseNotSensitive = params['CaseNotSensitive']
        end
      end

      # 防信息泄露的匹配条件结构体
      class StrategyForAntiInfoLeak < TencentCloud::Common::AbstractModel
        # @param Field: 匹配条件，returncode（响应码）、keywords（关键字）、information（敏感信息）
        # @type Field: String
        # @param CompareFunc: 逻辑符号，固定取值为contains
        # @type CompareFunc: String
        # @param Content: 匹配内容。
        # 以下三个对应Field为information时可取的匹配内容：
        # idcard（身份证）、phone（手机号）、bankcard（银行卡）。
        # 以下为对应Field为returncode时可取的匹配内容：
        # 400（状态码400）、403（状态码403）、404（状态码404）、4xx（其它4xx状态码）、500（状态码500）、501（状态码501）、502（状态码502）、504（状态码504）、5xx（其它5xx状态码）。
        # 当对应Field为keywords时由用户自己输入匹配内容。
        # @type Content: String

        attr_accessor :Field, :CompareFunc, :Content

        def initialize(field=nil, comparefunc=nil, content=nil)
          @Field = field
          @CompareFunc = comparefunc
          @Content = content
        end

        def deserialize(params)
          @Field = params['Field']
          @CompareFunc = params['CompareFunc']
          @Content = params['Content']
        end
      end

      # SwitchDomainRules请求参数结构体
      class SwitchDomainRulesRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Ids: 规则列表
        # @type Ids: Array
        # @param Status: 开关状态，0表示关闭，1表示开启，2表示只观察
        # @type Status: Integer
        # @param Reason: 设置为观察模式原因，
        # 1表示业务自身原因观察，2表示系统规则误报上报，3表示核心业务灰度观察，4表示其他
        # @type Reason: Integer

        attr_accessor :Domain, :Ids, :Status, :Reason

        def initialize(domain=nil, ids=nil, status=nil, reason=nil)
          @Domain = domain
          @Ids = ids
          @Status = status
          @Reason = reason
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Ids = params['Ids']
          @Status = params['Status']
          @Reason = params['Reason']
        end
      end

      # SwitchDomainRules返回参数结构体
      class SwitchDomainRulesResponse < TencentCloud::Common::AbstractModel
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

      # SwitchElasticMode请求参数结构体
      class SwitchElasticModeRequest < TencentCloud::Common::AbstractModel
        # @param Edition: 版本，只能是sparta-waf, clb-waf, cdn-waf
        # @type Edition: String
        # @param Mode: 0代表关闭，1代表打开
        # @type Mode: Integer
        # @param InstanceID: 实例id
        # @type InstanceID: String

        attr_accessor :Edition, :Mode, :InstanceID

        def initialize(edition=nil, mode=nil, instanceid=nil)
          @Edition = edition
          @Mode = mode
          @InstanceID = instanceid
        end

        def deserialize(params)
          @Edition = params['Edition']
          @Mode = params['Mode']
          @InstanceID = params['InstanceID']
        end
      end

      # SwitchElasticMode返回参数结构体
      class SwitchElasticModeResponse < TencentCloud::Common::AbstractModel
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

      # TLS 加密套件
      class TLSCiphers < TencentCloud::Common::AbstractModel
        # @param VersionId: TLS版本ID
        # @type VersionId: Integer
        # @param CipherId: 加密套件ID
        # @type CipherId: Integer
        # @param CipherName: 加密套件
        # @type CipherName: String

        attr_accessor :VersionId, :CipherId, :CipherName

        def initialize(versionid=nil, cipherid=nil, ciphername=nil)
          @VersionId = versionid
          @CipherId = cipherid
          @CipherName = ciphername
        end

        def deserialize(params)
          @VersionId = params['VersionId']
          @CipherId = params['CipherId']
          @CipherName = params['CipherName']
        end
      end

      # TLS信息
      class TLSVersion < TencentCloud::Common::AbstractModel
        # @param VersionId: TLSVERSION的ID
        # @type VersionId: Integer
        # @param VersionName: TLSVERSION的NAME
        # @type VersionName: String

        attr_accessor :VersionId, :VersionName

        def initialize(versionid=nil, versionname=nil)
          @VersionId = versionid
          @VersionName = versionname
        end

        def deserialize(params)
          @VersionId = params['VersionId']
          @VersionName = params['VersionName']
        end
      end

      # 创建资源实例时同时绑定的标签对说明
      class Tag < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # 标签结构体
      class TagInfo < TencentCloud::Common::AbstractModel
        # @param TagKey: <p>标签键</p>
        # @type TagKey: String
        # @param TagValue: <p>标签值</p>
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

      # 需要开启/关闭API安全的 实例+域名 组合实体
      class TargetEntity < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param Domain: 域名
        # @type Domain: String

        attr_accessor :InstanceId, :Domain

        def initialize(instanceid=nil, domain=nil)
          @InstanceId = instanceid
          @Domain = domain
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Domain = params['Domain']
        end
      end

      # Tiga引擎中Mainclass的TypeID和防护模式
      class TigaMainClassMode < TencentCloud::Common::AbstractModel
        # @param TypeID: MainclassID
        # @type TypeID: String
        # @param Mode: 防护模式，0表示观察，1表示拦截
        # @type Mode: Integer

        attr_accessor :TypeID, :Mode

        def initialize(typeid=nil, mode=nil)
          @TypeID = typeid
          @Mode = mode
        end

        def deserialize(params)
          @TypeID = params['TypeID']
          @Mode = params['Mode']
        end
      end

      # 规则定时任务数据结构
      class TimedJob < TencentCloud::Common::AbstractModel
        # @param StartDateTime: 开始时间戳，单位为秒
        # @type StartDateTime: Integer
        # @param EndDateTime: 结束时间戳，单位为秒
        # @type EndDateTime: Integer

        attr_accessor :StartDateTime, :EndDateTime

        def initialize(startdatetime=nil, enddatetime=nil)
          @StartDateTime = startdatetime
          @EndDateTime = enddatetime
        end

        def deserialize(params)
          @StartDateTime = params['StartDateTime']
          @EndDateTime = params['EndDateTime']
        end
      end

      # JWT显示设置（只有当校验方式为JWS/JWE的时候才会有该配置信息）
      class TokenDisplaySetting < TencentCloud::Common::AbstractModel
        # @param DisplayWithPayloadEnable: 是否使用payload字段作为显示token
        # @type DisplayWithPayloadEnable: Boolean
        # @param FieldName: 用于显示的payload字段名
        # @type FieldName: String

        attr_accessor :DisplayWithPayloadEnable, :FieldName

        def initialize(displaywithpayloadenable=nil, fieldname=nil)
          @DisplayWithPayloadEnable = displaywithpayloadenable
          @FieldName = fieldname
        end

        def deserialize(params)
          @DisplayWithPayloadEnable = params['DisplayWithPayloadEnable']
          @FieldName = params['FieldName']
        end
      end

      # Token有效性校验规则
      class TokenRuleEntry < TencentCloud::Common::AbstractModel
        # @param Type: 校验方式，可选值：验签校验、字段校验
        # @type Type: String
        # @param Key: 键
        # @type Key: String
        # @param Op: 操作符
        # @type Op: String
        # @param Value: 值
        # @type Value: :class:`Tencentcloud::Waf.v20180125.models.TokenRuleEntryValue`

        attr_accessor :Type, :Key, :Op, :Value

        def initialize(type=nil, key=nil, op=nil, value=nil)
          @Type = type
          @Key = key
          @Op = op
          @Value = value
        end

        def deserialize(params)
          @Type = params['Type']
          @Key = params['Key']
          @Op = params['Op']
          unless params['Value'].nil?
            @Value = TokenRuleEntryValue.new
            @Value.deserialize(params['Value'])
          end
        end
      end

      # 通过复杂类型识别传入的不同类型参数值
      class TokenRuleEntryValue < TencentCloud::Common::AbstractModel
        # @param LogicValue: 布尔类型值
        # @type LogicValue: Boolean
        # @param MultiValue: 数组类型值
        # 可以存储字符串/数值
        # 如果只有一个元素，则为长度为1的数组
        # @type MultiValue: Array
        # @param ValidKey: 指示有效的字段
        # @type ValidKey: String

        attr_accessor :LogicValue, :MultiValue, :ValidKey

        def initialize(logicvalue=nil, multivalue=nil, validkey=nil)
          @LogicValue = logicvalue
          @MultiValue = multivalue
          @ValidKey = validkey
        end

        def deserialize(params)
          @LogicValue = params['LogicValue']
          @MultiValue = params['MultiValue']
          @ValidKey = params['ValidKey']
        end
      end

      # token有效性配置信息
      class TokenValidation < TencentCloud::Common::AbstractModel
        # @param Enable: 是否开启token有效性校验
        # @type Enable: Boolean
        # @param VerifyType: token有效性的校验方式，可选值为：jws、jwe、contains、len、regex
        # @type VerifyType: String
        # @param VerifyRule: 有效性校验配置和规则
        # @type VerifyRule: :class:`Tencentcloud::Waf.v20180125.models.TokenVerifyRule`
        # @param DisplaySetting: Token显示设置（只有当校验方式为jws/jwe的时候才会有该配置信息）
        # @type DisplaySetting: :class:`Tencentcloud::Waf.v20180125.models.TokenDisplaySetting`

        attr_accessor :Enable, :VerifyType, :VerifyRule, :DisplaySetting

        def initialize(enable=nil, verifytype=nil, verifyrule=nil, displaysetting=nil)
          @Enable = enable
          @VerifyType = verifytype
          @VerifyRule = verifyrule
          @DisplaySetting = displaysetting
        end

        def deserialize(params)
          @Enable = params['Enable']
          @VerifyType = params['VerifyType']
          unless params['VerifyRule'].nil?
            @VerifyRule = TokenVerifyRule.new
            @VerifyRule.deserialize(params['VerifyRule'])
          end
          unless params['DisplaySetting'].nil?
            @DisplaySetting = TokenDisplaySetting.new
            @DisplaySetting.deserialize(params['DisplaySetting'])
          end
        end
      end

      # Token有效性校验规则
      class TokenVerifyRule < TencentCloud::Common::AbstractModel
        # @param JWTRule: JWS、JWE专用校验规则
        # @type JWTRule: :class:`Tencentcloud::Waf.v20180125.models.JWTConfig`
        # @param GeneralRule: 其他会话有效性校验方式(contains、length、regex)的校验规则
        # @type GeneralRule: :class:`Tencentcloud::Waf.v20180125.models.TokenRuleEntry`

        attr_accessor :JWTRule, :GeneralRule

        def initialize(jwtrule=nil, generalrule=nil)
          @JWTRule = jwtrule
          @GeneralRule = generalrule
        end

        def deserialize(params)
          unless params['JWTRule'].nil?
            @JWTRule = JWTConfig.new
            @JWTRule.deserialize(params['JWTRule'])
          end
          unless params['GeneralRule'].nil?
            @GeneralRule = TokenRuleEntry.new
            @GeneralRule.deserialize(params['GeneralRule'])
          end
        end
      end

      # tool_call 场景检测结果
      class ToolCallResult < TencentCloud::Common::AbstractModel
        # @param RuleName: <p>命中规则名称</p>
        # @type RuleName: String
        # @param Action: <p>规则动作</p>
        # @type Action: String
        # @param Severity: <p>风险等级</p><p>枚举值：</p><ul><li>critical： 严重</li><li>high： 高危    </li><li>medium： 中危    </li><li>low： 低危</li></ul>
        # @type Severity: String

        attr_accessor :RuleName, :Action, :Severity

        def initialize(rulename=nil, action=nil, severity=nil)
          @RuleName = rulename
          @Action = action
          @Severity = severity
        end

        def deserialize(params)
          @RuleName = params['RuleName']
          @Action = params['Action']
          @Severity = params['Severity']
        end
      end

      # 日志主题扩展信息
      class TopicExtendInfo < TencentCloud::Common::AbstractModel
        # @param AnonymousAccess: 日志主题免鉴权配置信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnonymousAccess: :class:`Tencentcloud::Waf.v20180125.models.AnonymousInfo`

        attr_accessor :AnonymousAccess

        def initialize(anonymousaccess=nil)
          @AnonymousAccess = anonymousaccess
        end

        def deserialize(params)
          unless params['AnonymousAccess'].nil?
            @AnonymousAccess = AnonymousInfo.new
            @AnonymousAccess.deserialize(params['AnonymousAccess'])
          end
        end
      end

      # 主题基本信息
      class TopicInfo < TencentCloud::Common::AbstractModel
        # @param LogsetId: <p>日志集ID</p>
        # @type LogsetId: String
        # @param TopicId: <p>主题ID</p>
        # @type TopicId: String
        # @param TopicName: <p>主题名称</p>
        # @type TopicName: String
        # @param PartitionCount: <p>主题分区个数</p>
        # @type PartitionCount: Integer
        # @param Index: <p>主题是否开启索引（主题类型需为日志主题）</p>
        # @type Index: Boolean
        # @param AssumerName: <p>云产品标识，主题由其它云产品创建时，该字段会显示云产品名称，例如CDN、TKE</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AssumerName: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param Status: <p>主题是否开启采集，true：开启采集；false：关闭采集。<br>创建日志主题时默认开启，可通过SDK调用ModifyTopic修改此字段。<br>控制台目前不支持修改此参数。</p>
        # @type Status: Boolean
        # @param Tags: <p>主题绑定的标签信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param AutoSplit: <p>该主题是否开启自动分裂</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoSplit: Boolean
        # @param MaxSplitPartitions: <p>若开启自动分裂的话，该主题能够允许的最大分区数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxSplitPartitions: Integer
        # @param StorageType: <p>主题的存储类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageType: String
        # @param Period: <p>生命周期，单位天，可取值范围1~3600。取值为3640时代表永久保存</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Period: Integer
        # @param SubAssumerName: <p>云产品二级标识，日志主题由其它云产品创建时，该字段会显示云产品名称及其日志类型的二级分类，例如TKE-Audit、TKE-Event。部分云产品仅有云产品标识(AssumerName)，无该字段。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubAssumerName: String
        # @param Describes: <p>主题描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Describes: String
        # @param HotPeriod: <p>开启日志沉降，标准存储的生命周期， hotPeriod &lt; Period。<br>标准存储为 hotPeriod, 低频存储则为 Period-hotPeriod。（主题类型需为日志主题）<br>HotPeriod=0为没有开启日志沉降。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HotPeriod: Integer
        # @param BizType: <p>主题类型。</p><ul><li>0: 日志主题 </li><li>1: 指标主题</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BizType: Integer
        # @param IsWebTracking: <p>免鉴权开关。 false：关闭； true：开启。<br>开启后将支持指定操作匿名访问该日志主题。详情请参见<a href="https://cloud.tencent.com/document/product/614/41035">日志主题</a>。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsWebTracking: Boolean
        # @param Extends: <p>日志主题扩展信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Extends: :class:`Tencentcloud::Waf.v20180125.models.TopicExtendInfo`
        # @param TopicAsyncTaskID: <p>异步迁移任务ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopicAsyncTaskID: String
        # @param MigrationStatus: <p>异步迁移状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MigrationStatus: Integer
        # @param EffectiveDate: <p>异步迁移完成后，预计生效日期</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EffectiveDate: String

        attr_accessor :LogsetId, :TopicId, :TopicName, :PartitionCount, :Index, :AssumerName, :CreateTime, :Status, :Tags, :AutoSplit, :MaxSplitPartitions, :StorageType, :Period, :SubAssumerName, :Describes, :HotPeriod, :BizType, :IsWebTracking, :Extends, :TopicAsyncTaskID, :MigrationStatus, :EffectiveDate

        def initialize(logsetid=nil, topicid=nil, topicname=nil, partitioncount=nil, index=nil, assumername=nil, createtime=nil, status=nil, tags=nil, autosplit=nil, maxsplitpartitions=nil, storagetype=nil, period=nil, subassumername=nil, describes=nil, hotperiod=nil, biztype=nil, iswebtracking=nil, extends=nil, topicasynctaskid=nil, migrationstatus=nil, effectivedate=nil)
          @LogsetId = logsetid
          @TopicId = topicid
          @TopicName = topicname
          @PartitionCount = partitioncount
          @Index = index
          @AssumerName = assumername
          @CreateTime = createtime
          @Status = status
          @Tags = tags
          @AutoSplit = autosplit
          @MaxSplitPartitions = maxsplitpartitions
          @StorageType = storagetype
          @Period = period
          @SubAssumerName = subassumername
          @Describes = describes
          @HotPeriod = hotperiod
          @BizType = biztype
          @IsWebTracking = iswebtracking
          @Extends = extends
          @TopicAsyncTaskID = topicasynctaskid
          @MigrationStatus = migrationstatus
          @EffectiveDate = effectivedate
        end

        def deserialize(params)
          @LogsetId = params['LogsetId']
          @TopicId = params['TopicId']
          @TopicName = params['TopicName']
          @PartitionCount = params['PartitionCount']
          @Index = params['Index']
          @AssumerName = params['AssumerName']
          @CreateTime = params['CreateTime']
          @Status = params['Status']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @AutoSplit = params['AutoSplit']
          @MaxSplitPartitions = params['MaxSplitPartitions']
          @StorageType = params['StorageType']
          @Period = params['Period']
          @SubAssumerName = params['SubAssumerName']
          @Describes = params['Describes']
          @HotPeriod = params['HotPeriod']
          @BizType = params['BizType']
          @IsWebTracking = params['IsWebTracking']
          unless params['Extends'].nil?
            @Extends = TopicExtendInfo.new
            @Extends.deserialize(params['Extends'])
          end
          @TopicAsyncTaskID = params['TopicAsyncTaskID']
          @MigrationStatus = params['MigrationStatus']
          @EffectiveDate = params['EffectiveDate']
        end
      end

      # bot自定义规则动作灰度
      class UCBActionProportion < TencentCloud::Common::AbstractModel
        # @param Action: 动作
        # @type Action: String
        # @param Proportion: 比例
        # @type Proportion: Float

        attr_accessor :Action, :Proportion

        def initialize(action=nil, proportion=nil)
          @Action = action
          @Proportion = proportion
        end

        def deserialize(params)
          @Action = params['Action']
          @Proportion = params['Proportion']
        end
      end

      # 云图API改版后, 不支持将复杂json类型编码成string,因此通过此复杂类型识别传入的不同类型参数值
      class UCBEntryValue < TencentCloud::Common::AbstractModel
        # @param BasicValue: string类型值
        # @type BasicValue: String
        # @param LogicValue: 布尔类型值
        # @type LogicValue: Boolean
        # @param BelongValue: string数组类型值
        # @type BelongValue: Array
        # @param ValidKey: 指示有效的字段
        # @type ValidKey: String
        # @param MultiValue: string数组类型值
        # @type MultiValue: Array

        attr_accessor :BasicValue, :LogicValue, :BelongValue, :ValidKey, :MultiValue

        def initialize(basicvalue=nil, logicvalue=nil, belongvalue=nil, validkey=nil, multivalue=nil)
          @BasicValue = basicvalue
          @LogicValue = logicvalue
          @BelongValue = belongvalue
          @ValidKey = validkey
          @MultiValue = multivalue
        end

        def deserialize(params)
          @BasicValue = params['BasicValue']
          @LogicValue = params['LogicValue']
          @BelongValue = params['BelongValue']
          @ValidKey = params['ValidKey']
          @MultiValue = params['MultiValue']
        end
      end

      # UpdateProtectionModes请求参数结构体
      class UpdateProtectionModesRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Edition: 资源类型
        # @type Edition: String
        # @param TypeIDs: 大类规则ID
        # @type TypeIDs: Array
        # @param Mode: 0表示观察，1表示拦截
        # @type Mode: Integer

        attr_accessor :Domain, :Edition, :TypeIDs, :Mode

        def initialize(domain=nil, edition=nil, typeids=nil, mode=nil)
          @Domain = domain
          @Edition = edition
          @TypeIDs = typeids
          @Mode = mode
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Edition = params['Edition']
          @TypeIDs = params['TypeIDs']
          @Mode = params['Mode']
        end
      end

      # UpdateProtectionModes返回参数结构体
      class UpdateProtectionModesResponse < TencentCloud::Common::AbstractModel
        # @param CommonRsp: 操作结果
        # @type CommonRsp: :class:`Tencentcloud::Waf.v20180125.models.CommonRspData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CommonRsp, :RequestId

        def initialize(commonrsp=nil, requestid=nil)
          @CommonRsp = commonrsp
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CommonRsp'].nil?
            @CommonRsp = CommonRspData.new
            @CommonRsp.deserialize(params['CommonRsp'])
          end
          @RequestId = params['RequestId']
        end
      end

      # UpdateRateLimitV2请求参数结构体
      class UpdateRateLimitV2Request < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param LimitRuleId: 规则ID
        # @type LimitRuleId: Integer
        # @param Name: 规则名
        # @type Name: String
        # @param Priority: 优先级
        # @type Priority: Integer
        # @param Status: 开关，0关闭，1开启
        # @type Status: Integer
        # @param LimitObject: 支持API，Domain。如果基于API，则LimitPaths不能为空，否则LimitPaths为空
        # @type LimitObject: String
        # @param LimitStrategy: 限流策略，0:观察,1:拦截，2:人机
        # @type LimitStrategy: Integer
        # @param LimitHeaderName: 基于Header参数名限流
        # @type LimitHeaderName: :class:`Tencentcloud::Waf.v20180125.models.LimitHeaderName`
        # @param LimitMethod: 限流方法
        # @type LimitMethod: :class:`Tencentcloud::Waf.v20180125.models.LimitMethod`
        # @param LimitPaths: 限流路径
        # @type LimitPaths: :class:`Tencentcloud::Waf.v20180125.models.LimitPath`
        # @param LimitHeaders: 限流Headers
        # @type LimitHeaders: Array
        # @param LimitWindow: 限流窗口
        # @type LimitWindow: :class:`Tencentcloud::Waf.v20180125.models.LimitWindow`
        # @param GetParamsName: 基于Get参数名限流
        # @type GetParamsName: :class:`Tencentcloud::Waf.v20180125.models.MatchOption`
        # @param GetParamsValue: 基于Get参数值限流
        # @type GetParamsValue: :class:`Tencentcloud::Waf.v20180125.models.MatchOption`
        # @param PostParamsName: 基于Post参数名限流
        # @type PostParamsName: :class:`Tencentcloud::Waf.v20180125.models.MatchOption`
        # @param PostParamsValue: 基于Post参数值限流
        # @type PostParamsValue: :class:`Tencentcloud::Waf.v20180125.models.MatchOption`
        # @param IpLocation: 基于IP归属地限流
        # @type IpLocation: :class:`Tencentcloud::Waf.v20180125.models.MatchOption`
        # @param RedirectInfo: 重定向信息,当LimitStrategy为重定向时，此字段必填
        # @type RedirectInfo: :class:`Tencentcloud::Waf.v20180125.models.RedirectInfo`
        # @param BlockPage: 拦截页面,0表示429，否则填写blockPageID
        # @type BlockPage: Integer
        # @param ObjectSrc: 限流对象来源，0：手动填写，1：API资产
        # @type ObjectSrc: Integer
        # @param QuotaShare: 是否共享配额，只有当对象为URL时有效，false表示URL独享配额，true表示所有URL共享配额
        # @type QuotaShare: Boolean
        # @param PathsOption: 路径选项,可配置每个路径的请求方法
        # @type PathsOption: Array
        # @param Order: 限流执行顺序，0：默认情况，限流优先，1：安全防护优先
        # @type Order: Integer
        # @param MatchConditions: 统一匹配条件列表，复用ACL自定义策略结构，条件数量上限10条。MatchConditions非空时引擎只走新字段
        # @type MatchConditions: Array
        # @param ConditionLogic: 条件间逻辑：and(默认)/or
        # @type ConditionLogic: String

        attr_accessor :Domain, :LimitRuleId, :Name, :Priority, :Status, :LimitObject, :LimitStrategy, :LimitHeaderName, :LimitMethod, :LimitPaths, :LimitHeaders, :LimitWindow, :GetParamsName, :GetParamsValue, :PostParamsName, :PostParamsValue, :IpLocation, :RedirectInfo, :BlockPage, :ObjectSrc, :QuotaShare, :PathsOption, :Order, :MatchConditions, :ConditionLogic

        def initialize(domain=nil, limitruleid=nil, name=nil, priority=nil, status=nil, limitobject=nil, limitstrategy=nil, limitheadername=nil, limitmethod=nil, limitpaths=nil, limitheaders=nil, limitwindow=nil, getparamsname=nil, getparamsvalue=nil, postparamsname=nil, postparamsvalue=nil, iplocation=nil, redirectinfo=nil, blockpage=nil, objectsrc=nil, quotashare=nil, pathsoption=nil, order=nil, matchconditions=nil, conditionlogic=nil)
          @Domain = domain
          @LimitRuleId = limitruleid
          @Name = name
          @Priority = priority
          @Status = status
          @LimitObject = limitobject
          @LimitStrategy = limitstrategy
          @LimitHeaderName = limitheadername
          @LimitMethod = limitmethod
          @LimitPaths = limitpaths
          @LimitHeaders = limitheaders
          @LimitWindow = limitwindow
          @GetParamsName = getparamsname
          @GetParamsValue = getparamsvalue
          @PostParamsName = postparamsname
          @PostParamsValue = postparamsvalue
          @IpLocation = iplocation
          @RedirectInfo = redirectinfo
          @BlockPage = blockpage
          @ObjectSrc = objectsrc
          @QuotaShare = quotashare
          @PathsOption = pathsoption
          @Order = order
          @MatchConditions = matchconditions
          @ConditionLogic = conditionlogic
        end

        def deserialize(params)
          @Domain = params['Domain']
          @LimitRuleId = params['LimitRuleId']
          @Name = params['Name']
          @Priority = params['Priority']
          @Status = params['Status']
          @LimitObject = params['LimitObject']
          @LimitStrategy = params['LimitStrategy']
          unless params['LimitHeaderName'].nil?
            @LimitHeaderName = LimitHeaderName.new
            @LimitHeaderName.deserialize(params['LimitHeaderName'])
          end
          unless params['LimitMethod'].nil?
            @LimitMethod = LimitMethod.new
            @LimitMethod.deserialize(params['LimitMethod'])
          end
          unless params['LimitPaths'].nil?
            @LimitPaths = LimitPath.new
            @LimitPaths.deserialize(params['LimitPaths'])
          end
          unless params['LimitHeaders'].nil?
            @LimitHeaders = []
            params['LimitHeaders'].each do |i|
              limitheader_tmp = LimitHeader.new
              limitheader_tmp.deserialize(i)
              @LimitHeaders << limitheader_tmp
            end
          end
          unless params['LimitWindow'].nil?
            @LimitWindow = LimitWindow.new
            @LimitWindow.deserialize(params['LimitWindow'])
          end
          unless params['GetParamsName'].nil?
            @GetParamsName = MatchOption.new
            @GetParamsName.deserialize(params['GetParamsName'])
          end
          unless params['GetParamsValue'].nil?
            @GetParamsValue = MatchOption.new
            @GetParamsValue.deserialize(params['GetParamsValue'])
          end
          unless params['PostParamsName'].nil?
            @PostParamsName = MatchOption.new
            @PostParamsName.deserialize(params['PostParamsName'])
          end
          unless params['PostParamsValue'].nil?
            @PostParamsValue = MatchOption.new
            @PostParamsValue.deserialize(params['PostParamsValue'])
          end
          unless params['IpLocation'].nil?
            @IpLocation = MatchOption.new
            @IpLocation.deserialize(params['IpLocation'])
          end
          unless params['RedirectInfo'].nil?
            @RedirectInfo = RedirectInfo.new
            @RedirectInfo.deserialize(params['RedirectInfo'])
          end
          @BlockPage = params['BlockPage']
          @ObjectSrc = params['ObjectSrc']
          @QuotaShare = params['QuotaShare']
          unless params['PathsOption'].nil?
            @PathsOption = []
            params['PathsOption'].each do |i|
              pathitem_tmp = PathItem.new
              pathitem_tmp.deserialize(i)
              @PathsOption << pathitem_tmp
            end
          end
          @Order = params['Order']
          unless params['MatchConditions'].nil?
            @MatchConditions = []
            params['MatchConditions'].each do |i|
              strategy_tmp = Strategy.new
              strategy_tmp.deserialize(i)
              @MatchConditions << strategy_tmp
            end
          end
          @ConditionLogic = params['ConditionLogic']
        end
      end

      # UpdateRateLimitV2返回参数结构体
      class UpdateRateLimitV2Response < TencentCloud::Common::AbstractModel
        # @param BaseInfo: 操作结果
        # @type BaseInfo: :class:`Tencentcloud::Waf.v20180125.models.RateLimitCommonRsp`
        # @param LimitRuleID: 操作的规则ID
        # @type LimitRuleID: Integer
        # @param Domain: 所属域名
        # @type Domain: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BaseInfo, :LimitRuleID, :Domain, :RequestId

        def initialize(baseinfo=nil, limitruleid=nil, domain=nil, requestid=nil)
          @BaseInfo = baseinfo
          @LimitRuleID = limitruleid
          @Domain = domain
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['BaseInfo'].nil?
            @BaseInfo = RateLimitCommonRsp.new
            @BaseInfo.deserialize(params['BaseInfo'])
          end
          @LimitRuleID = params['LimitRuleID']
          @Domain = params['Domain']
          @RequestId = params['RequestId']
        end
      end

      # UploadSkillSecScan请求参数结构体
      class UploadSkillSecScanRequest < TencentCloud::Common::AbstractModel
        # @param ServiceId: <p>服务ID</p>
        # @type ServiceId: String
        # @param FileData: <p>zip压缩包base64编码后的数据（大小不超过10MB），与FileUrl二选一互斥；超过10MB请使用FileUrl传入COS公网下载链接</p>
        # @type FileData: String
        # @param FileUrl: <p>腾讯云COS公网HTTPS预签名下载链接，与FileData二选一互斥</p>
        # @type FileUrl: String
        # @param FileName: <p>skills文件压缩之后的文件名，.zip结尾</p>
        # @type FileName: String

        attr_accessor :ServiceId, :FileData, :FileUrl, :FileName

        def initialize(serviceid=nil, filedata=nil, fileurl=nil, filename=nil)
          @ServiceId = serviceid
          @FileData = filedata
          @FileUrl = fileurl
          @FileName = filename
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
          @FileData = params['FileData']
          @FileUrl = params['FileUrl']
          @FileName = params['FileName']
        end
      end

      # UploadSkillSecScan返回参数结构体
      class UploadSkillSecScanResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>上传结果</p>
        # @type Data: :class:`Tencentcloud::Waf.v20180125.models.SkillScanUploadData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = SkillScanUploadData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # UpsertCCAutoStatus请求参数结构体
      class UpsertCCAutoStatusRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Value: 状态值
        # @type Value: Integer
        # @param Edition: 版本：clb-waf, sparta-waf
        # @type Edition: String

        attr_accessor :Domain, :Value, :Edition

        def initialize(domain=nil, value=nil, edition=nil)
          @Domain = domain
          @Value = value
          @Edition = edition
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Value = params['Value']
          @Edition = params['Edition']
        end
      end

      # UpsertCCAutoStatus返回参数结构体
      class UpsertCCAutoStatusResponse < TencentCloud::Common::AbstractModel
        # @param Data: 正常情况为null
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

      # UpsertCCRule请求参数结构体
      class UpsertCCRuleRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Name: 名称
        # @type Name: String
        # @param Status: CC规则开关，0表示关闭，1表示开启
        # @type Status: Integer
        # @param Advance: 高级模式（是否使用Session检测），0表示不启用，1表示启用
        # @type Advance: String
        # @param Limit: CC检测阈值
        # @type Limit: String
        # @param Interval: CC检测周期
        # @type Interval: String
        # @param ActionType: 动作，20表示观察，21表示人机识别，22表示拦截，23表示精准拦截，26表示精准人机识别，27表示JS校验
        # @type ActionType: String
        # @param Priority: 优先级
        # @type Priority: Integer
        # @param ValidTime: 动作有效时间，单位：秒，取值范围60~604800（即1分钟~7天）
        # @type ValidTime: Integer
        # @param Url: 检测Url
        # @type Url: String
        # @param MatchFunc: 匹配方法，0表示等于，1表示前缀匹配，2表示包含，3表示不等于，6表示后缀匹配，7表示不包含
        # @type MatchFunc: Integer
        # @param OptionsArr: CC的匹配条件JSON序列化的字符串，示例：[{"key":"Method","args":["=R0VU"],"match":"0","encodeflag":true}] Key可选值为 URL、Method、Post、Referer、Cookie、User-Agent、CustomHeader、IPLocation、CaptchaRisk、CaptchaDeviceRisk、CaptchaScore，match可选值为：当Key为URL的时候可选值为0（等于）、3（不等于）、1（前缀匹配）、6（后缀匹配）、2（包含）、7（不包含）。 当Key为Method的时候可选值为0（等于）、3（不等于）。 Key为Post的时候可选值为0（等于）、3（不等于），Key为Cookie的时候可选值为0（等于）、3（不等于）、2（包含）、7（不包含）， 当Key为Referer的时候可选值为0（等于）、3（不等于）、1（前缀匹配）、6（后缀匹配）、2（包含）、7（不包含）、12（存在）、5（不存在）、4（内容为空）， 当Key为User-Agent的时候可选值为0（等于）、3（不等于）、1（前缀匹配）、6（后缀匹配）、2（包含）、7（不包含）、12（存在）、5（不存在）、4（内容为空）， 当Key为CustomHeader的时候可选值为0（等于）、3（不等于）、2（包含）、7（不包含）、4（内容为空）、5（不存在）。 Key为IPLocation时，可选值为13（属于）、14（不属于）。 Key为CaptchaRisk时，可选值为15（数值等于）、16（数值不等于）、13（属于）、14（不属于）、12（存在）、5（不存在）。 Key为CaptchaDeviceRisk时，可选值为13（属于）、14（不属于）、12（存在）、5（不存在）。 Key为CaptchaScore时，可选值为15（数值等于）、17（数值大于）、18（数值小于）、19（数值大于等于）、20（数值小于等于）、12（存在）、5（不存在）。args用来表示匹配内容，需要设置encodeflag为true。当匹配字段（Key）为Post、Cookie、CustomHeader时，需要将具体的参数名和参数值分别进行Base64编码并去掉末尾的等号=，然后再用等号=连接起来，类似YWJj=ZGVm；当匹配字段（Key）为Referer、User-Agent时，只需将目标值进行Base64编码并去掉末尾的等号=，然后再在其前面用等号=来串接，类似=YWJj。
        # @type OptionsArr: String
        # @param Edition: waf版本，sparta-waf或者clb-waf
        # @type Edition: String
        # @param Type: CC规则类型，0表示基础规则，1表示高级规则
        # @type Type: Integer
        # @param EventId: 添加规则的来源事件id
        # @type EventId: String
        # @param SessionApplied: 规则需要启用的SessionID
        # @type SessionApplied: Array
        # @param RuleId: 规则ID，新增时填0
        # @type RuleId: Integer
        # @param CreateTime: 规则创建时间
        # @type CreateTime: Integer
        # @param Length: url长度
        # @type Length: Integer
        # @param LimitMethod: 限频方式
        # @type LimitMethod: String
        # @param CelRule: cel表达式
        # @type CelRule: String
        # @param LogicalOp: 配置方式的逻辑操作符，and或者or
        # @type LogicalOp: String
        # @param PageId: 页面ID
        # @type PageId: String
        # @param ActionRatio: 动作灰度比例，默认值100
        # @type ActionRatio: Integer
        # @param Source: 规则来源
        # @type Source: String
        # @param JobType: 定时任务类型：forever（永久生效）、TimedJob（定时执行）、CronJob（周期执行）
        # @type JobType: String
        # @param JobDateTime: 定时或周期任务时间配置
        # @type JobDateTime: :class:`Tencentcloud::Waf.v20180125.models.JobDateTime`
        # @param ExpireTime: 规则过期时间（秒级Unix时间戳），0表示永不过期
        # @type ExpireTime: Integer
        # @param ValidStatus: 有效性
        # @type ValidStatus: Integer

        attr_accessor :Domain, :Name, :Status, :Advance, :Limit, :Interval, :ActionType, :Priority, :ValidTime, :Url, :MatchFunc, :OptionsArr, :Edition, :Type, :EventId, :SessionApplied, :RuleId, :CreateTime, :Length, :LimitMethod, :CelRule, :LogicalOp, :PageId, :ActionRatio, :Source, :JobType, :JobDateTime, :ExpireTime, :ValidStatus

        def initialize(domain=nil, name=nil, status=nil, advance=nil, limit=nil, interval=nil, actiontype=nil, priority=nil, validtime=nil, url=nil, matchfunc=nil, optionsarr=nil, edition=nil, type=nil, eventid=nil, sessionapplied=nil, ruleid=nil, createtime=nil, length=nil, limitmethod=nil, celrule=nil, logicalop=nil, pageid=nil, actionratio=nil, source=nil, jobtype=nil, jobdatetime=nil, expiretime=nil, validstatus=nil)
          @Domain = domain
          @Name = name
          @Status = status
          @Advance = advance
          @Limit = limit
          @Interval = interval
          @ActionType = actiontype
          @Priority = priority
          @ValidTime = validtime
          @Url = url
          @MatchFunc = matchfunc
          @OptionsArr = optionsarr
          @Edition = edition
          @Type = type
          @EventId = eventid
          @SessionApplied = sessionapplied
          @RuleId = ruleid
          @CreateTime = createtime
          @Length = length
          @LimitMethod = limitmethod
          @CelRule = celrule
          @LogicalOp = logicalop
          @PageId = pageid
          @ActionRatio = actionratio
          @Source = source
          @JobType = jobtype
          @JobDateTime = jobdatetime
          @ExpireTime = expiretime
          @ValidStatus = validstatus
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Name = params['Name']
          @Status = params['Status']
          @Advance = params['Advance']
          @Limit = params['Limit']
          @Interval = params['Interval']
          @ActionType = params['ActionType']
          @Priority = params['Priority']
          @ValidTime = params['ValidTime']
          @Url = params['Url']
          @MatchFunc = params['MatchFunc']
          @OptionsArr = params['OptionsArr']
          @Edition = params['Edition']
          @Type = params['Type']
          @EventId = params['EventId']
          @SessionApplied = params['SessionApplied']
          @RuleId = params['RuleId']
          @CreateTime = params['CreateTime']
          @Length = params['Length']
          @LimitMethod = params['LimitMethod']
          @CelRule = params['CelRule']
          @LogicalOp = params['LogicalOp']
          @PageId = params['PageId']
          @ActionRatio = params['ActionRatio']
          @Source = params['Source']
          @JobType = params['JobType']
          unless params['JobDateTime'].nil?
            @JobDateTime = JobDateTime.new
            @JobDateTime.deserialize(params['JobDateTime'])
          end
          @ExpireTime = params['ExpireTime']
          @ValidStatus = params['ValidStatus']
        end
      end

      # UpsertCCRule返回参数结构体
      class UpsertCCRuleResponse < TencentCloud::Common::AbstractModel
        # @param Data: 一般为null
        # @type Data: String
        # @param RuleId: 操作的RuleId
        # @type RuleId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RuleId, :RequestId

        def initialize(data=nil, ruleid=nil, requestid=nil)
          @Data = data
          @RuleId = ruleid
          @RequestId = requestid
        end

        def deserialize(params)
          @Data = params['Data']
          @RuleId = params['RuleId']
          @RequestId = params['RequestId']
        end
      end

      # UpsertIpAccessControl请求参数结构体
      class UpsertIpAccessControlRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 具体域名如：test.qcloudwaf.com
        # 全局域名为：global
        # @type Domain: String
        # @param Items: IP 参数列表，json数组由IP，source，note，action，valid_ts组成。IP对应配置的IP地址，source固定为custom值，note为注释，action值42为黑名单，40为白名单，valid_ts为有效日期，值为秒级时间戳（（如1680570420代表2023-04-04 09:07:00））
        # @type Items: Array
        # @param InstanceId: 实例Id
        # @type InstanceId: String
        # @param Edition: WAF实例类型，sparta-waf表示SAAS型WAF，clb-waf表示负载均衡型WAF
        # @type Edition: String
        # @param SourceType: 可选值为：batch（批量添加）、bot、cc、custom（非批量添加时的默认值）
        # @type SourceType: String

        attr_accessor :Domain, :Items, :InstanceId, :Edition, :SourceType

        def initialize(domain=nil, items=nil, instanceid=nil, edition=nil, sourcetype=nil)
          @Domain = domain
          @Items = items
          @InstanceId = instanceid
          @Edition = edition
          @SourceType = sourcetype
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Items = params['Items']
          @InstanceId = params['InstanceId']
          @Edition = params['Edition']
          @SourceType = params['SourceType']
        end
      end

      # UpsertIpAccessControl返回参数结构体
      class UpsertIpAccessControlResponse < TencentCloud::Common::AbstractModel
        # @param FailedItems: 添加或修改失败的条目
        # @type FailedItems: String
        # @param FailedCount: 添加或修改失败的数目
        # @type FailedCount: Integer
        # @param Ids: 添加或修改的IP数据Id列表
        # @type Ids: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FailedItems, :FailedCount, :Ids, :RequestId

        def initialize(faileditems=nil, failedcount=nil, ids=nil, requestid=nil)
          @FailedItems = faileditems
          @FailedCount = failedcount
          @Ids = ids
          @RequestId = requestid
        end

        def deserialize(params)
          @FailedItems = params['FailedItems']
          @FailedCount = params['FailedCount']
          @Ids = params['Ids']
          @RequestId = params['RequestId']
        end
      end

      # UpsertSession请求参数结构体
      class UpsertSessionRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # 入参限制：必填，必须为合法域名格式
        # @type Domain: String
        # @param Source: 会话来源位置
        # 取值说明：get-从URL查询参数中提取，post-从POST Body中提取，cookie-从Cookie中提取，header-从HTTP Header中提取
        # 入参限制：必填，取值范围为get/post/cookie/header
        # @type Source: String
        # @param Category: 提取类别
        # 取值说明：location-按位置提取（使用StartOffset和EndOffset），match-按字符串匹配提取（使用KeyOrStartMat和EndMat），exact_key-按精准Key提取（使用Key字段）
        # 入参限制：必填，取值范围为location/match/exact_key
        # @type Category: String
        # @param KeyOrStartMat: 提取key或者起始匹配模式
        # 入参限制：最长32个字符，不允许包含MongoDB注入字符
        # 说明：当Category为match时，表示匹配的起始字符串；当Category为exact_key时，表示精确匹配的key名
        # @type KeyOrStartMat: String
        # @param EndMat: 结束匹配模式
        # 入参限制：必填，最长32个字符，不允许包含MongoDB注入字符
        # 说明：当Category为match时，表示匹配的结束字符串
        # @type EndMat: String
        # @param StartOffset: 起始偏移位置
        # 入参限制：必填，整数字符串
        # 约束条件：EndOffset不能小于StartOffset，且EndOffset-StartOffset+1不能超过256
        # 说明：当Category为location时生效，表示从会话值中提取的起始字节位置
        # @type StartOffset: String
        # @param EndOffset: 结束偏移位置
        # 入参限制：必填，整数字符串
        # 约束条件：不能小于StartOffset，且EndOffset-StartOffset+1不能超过256
        # 说明：当Category为location时生效，表示从会话值中提取的结束字节位置
        # @type EndOffset: String
        # @param Edition: 版本
        # @type Edition: String
        # @param SessionName: 会话名称
        # 说明：用于标识会话的可读名称
        # @type SessionName: String
        # @param SessionID: 会话ID
        # 说明：传-1表示新增会话（系统自动生成ID），传已有ID表示更新该会话配置
        # 约束条件：新增时每个域名最多10条会话规则
        # @type SessionID: Integer
        # @param Key: 会话标识参数（精准匹配key）
        # 入参限制：key中"."分隔的层级不超过2层
        # 说明：当Category为exact_key时使用，表示要精确匹配的参数名
        # @type Key: String

        attr_accessor :Domain, :Source, :Category, :KeyOrStartMat, :EndMat, :StartOffset, :EndOffset, :Edition, :SessionName, :SessionID, :Key

        def initialize(domain=nil, source=nil, category=nil, keyorstartmat=nil, endmat=nil, startoffset=nil, endoffset=nil, edition=nil, sessionname=nil, sessionid=nil, key=nil)
          @Domain = domain
          @Source = source
          @Category = category
          @KeyOrStartMat = keyorstartmat
          @EndMat = endmat
          @StartOffset = startoffset
          @EndOffset = endoffset
          @Edition = edition
          @SessionName = sessionname
          @SessionID = sessionid
          @Key = key
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Source = params['Source']
          @Category = params['Category']
          @KeyOrStartMat = params['KeyOrStartMat']
          @EndMat = params['EndMat']
          @StartOffset = params['StartOffset']
          @EndOffset = params['EndOffset']
          @Edition = params['Edition']
          @SessionName = params['SessionName']
          @SessionID = params['SessionID']
          @Key = params['Key']
        end
      end

      # UpsertSession返回参数结构体
      class UpsertSessionResponse < TencentCloud::Common::AbstractModel
        # @param Data: 结果
        # @type Data: String
        # @param SessionID: 会话ID
        # 说明：新增时返回系统生成的SessionID，更新时返回请求中传入的SessionID
        # @type SessionID: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :SessionID, :RequestId

        def initialize(data=nil, sessionid=nil, requestid=nil)
          @Data = data
          @SessionID = sessionid
          @RequestId = requestid
        end

        def deserialize(params)
          @Data = params['Data']
          @SessionID = params['SessionID']
          @RequestId = params['RequestId']
        end
      end

      # SAASWAF规则回源时的规则数据结构
      class UpstreamRule < TencentCloud::Common::AbstractModel
        # @param KeyName: 匹配的关键字。目前支持host、uri两种
        # @type KeyName: String
        # @param Symbol: 逻辑符号。
        # equal：等于
        # not equal：不等于
        # belong：属于
        # not belong：不属于
        # @type Symbol: String
        # @param ContentList: 匹配的内容。equal和not equal时，数组只能有一个元素
        # @type ContentList: Array
        # @param AddressList: 规则匹配后生效的回源地址。
        # @type AddressList: Array
        # @param BalanceType: 回源负载均衡类型，仅多个回源地址时生效。
        # 0：轮询
        # 1：IP_HASH
        # @type BalanceType: Integer

        attr_accessor :KeyName, :Symbol, :ContentList, :AddressList, :BalanceType

        def initialize(keyname=nil, symbol=nil, contentlist=nil, addresslist=nil, balancetype=nil)
          @KeyName = keyname
          @Symbol = symbol
          @ContentList = contentlist
          @AddressList = addresslist
          @BalanceType = balancetype
        end

        def deserialize(params)
          @KeyName = params['KeyName']
          @Symbol = params['Symbol']
          @ContentList = params['ContentList']
          @AddressList = params['AddressList']
          @BalanceType = params['BalanceType']
        end
      end

      # 恶意URL检测结果
      class UrlDetectResult < TencentCloud::Common::AbstractModel
        # @param HitUrls: <p>命中的恶意URL列表</p>
        # @type HitUrls: Array

        attr_accessor :HitUrls

        def initialize(hiturls=nil)
          @HitUrls = hiturls
        end

        def deserialize(params)
          unless params['HitUrls'].nil?
            @HitUrls = []
            params['HitUrls'].each do |i|
              urlhitinfo_tmp = UrlHitInfo.new
              urlhitinfo_tmp.deserialize(i)
              @HitUrls << urlhitinfo_tmp
            end
          end
        end
      end

      # 恶意URL命中信息
      class UrlHitInfo < TencentCloud::Common::AbstractModel
        # @param Url: <p>命中的URL</p>
        # @type Url: String
        # @param RuleId: <p>命中的规则ID</p>
        # @type RuleId: String
        # @param RuleName: <p>命中的规则名称</p>
        # @type RuleName: String

        attr_accessor :Url, :RuleId, :RuleName

        def initialize(url=nil, ruleid=nil, rulename=nil)
          @Url = url
          @RuleId = ruleid
          @RuleName = rulename
        end

        def deserialize(params)
          @Url = params['Url']
          @RuleId = params['RuleId']
          @RuleName = params['RuleName']
        end
      end

      # saas和clb、四层域名信息
      class UserDomainInfo < TencentCloud::Common::AbstractModel
        # @param Appid: <p>用户id</p>
        # @type Appid: Integer
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param DomainId: <p>域名id</p>
        # @type DomainId: String
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名</p>
        # @type InstanceName: String
        # @param Edition: <p>waf类型</p>
        # @type Edition: String
        # @param Level: <p>版本</p>
        # @type Level: String
        # @param WriteConfig: <p>指定域名访问日志字段的开关</p>
        # @type WriteConfig: String
        # @param Cls: <p>指定域名是否写cls的开关 1:写 0:不写</p>
        # @type Cls: Integer
        # @param CloudType: <p>标记是否是混合云接入。hybrid表示混合云接入域名</p>
        # @type CloudType: String
        # @param AlbType: <p>标记clbwaf类型</p>
        # @type AlbType: String
        # @param BotStatus: <p>BOT开关状态</p>
        # @type BotStatus: Integer
        # @param ApiStatus: <p>API开关状态</p>
        # @type ApiStatus: Integer
        # @param IsREIP: <p>是否是四层clbwaf域名</p>
        # @type IsREIP: Integer

        attr_accessor :Appid, :Domain, :DomainId, :InstanceId, :InstanceName, :Edition, :Level, :WriteConfig, :Cls, :CloudType, :AlbType, :BotStatus, :ApiStatus, :IsREIP

        def initialize(appid=nil, domain=nil, domainid=nil, instanceid=nil, instancename=nil, edition=nil, level=nil, writeconfig=nil, cls=nil, cloudtype=nil, albtype=nil, botstatus=nil, apistatus=nil, isreip=nil)
          @Appid = appid
          @Domain = domain
          @DomainId = domainid
          @InstanceId = instanceid
          @InstanceName = instancename
          @Edition = edition
          @Level = level
          @WriteConfig = writeconfig
          @Cls = cls
          @CloudType = cloudtype
          @AlbType = albtype
          @BotStatus = botstatus
          @ApiStatus = apistatus
          @IsREIP = isreip
        end

        def deserialize(params)
          @Appid = params['Appid']
          @Domain = params['Domain']
          @DomainId = params['DomainId']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Edition = params['Edition']
          @Level = params['Level']
          @WriteConfig = params['WriteConfig']
          @Cls = params['Cls']
          @CloudType = params['CloudType']
          @AlbType = params['AlbType']
          @BotStatus = params['BotStatus']
          @ApiStatus = params['ApiStatus']
          @IsREIP = params['IsREIP']
        end
      end

      # 用户特征规则描述
      class UserSignatureRule < TencentCloud::Common::AbstractModel
        # @param ID: 特征ID
        # @type ID: String
        # @param Status: 规则开关
        # @type Status: Integer
        # @param MainClassID: 主类ID
        # @type MainClassID: String
        # @param SubClassID: 子类ID
        # @type SubClassID: String
        # @param CveID: CVE ID
        # @type CveID: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param ModifyTime: 更新时间
        # @type ModifyTime: String
        # @param MainClassName: 主类名字，根据Language字段输出中文/英文
        # @type MainClassName: String
        # @param SubClassName: 子类名字，根据Language字段输出中文/英文，若子类id为00000000，此字段为空
        # @type SubClassName: String
        # @param Description: 规则描述
        # @type Description: String
        # @param Reason: 0/1
        # @type Reason: Integer
        # @param RiskLevel: 1: 高危 2:中危 3:低危
        # @type RiskLevel: Integer

        attr_accessor :ID, :Status, :MainClassID, :SubClassID, :CveID, :CreateTime, :ModifyTime, :MainClassName, :SubClassName, :Description, :Reason, :RiskLevel

        def initialize(id=nil, status=nil, mainclassid=nil, subclassid=nil, cveid=nil, createtime=nil, modifytime=nil, mainclassname=nil, subclassname=nil, description=nil, reason=nil, risklevel=nil)
          @ID = id
          @Status = status
          @MainClassID = mainclassid
          @SubClassID = subclassid
          @CveID = cveid
          @CreateTime = createtime
          @ModifyTime = modifytime
          @MainClassName = mainclassname
          @SubClassName = subclassname
          @Description = description
          @Reason = reason
          @RiskLevel = risklevel
        end

        def deserialize(params)
          @ID = params['ID']
          @Status = params['Status']
          @MainClassID = params['MainClassID']
          @SubClassID = params['SubClassID']
          @CveID = params['CveID']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @MainClassName = params['MainClassName']
          @SubClassName = params['SubClassName']
          @Description = params['Description']
          @Reason = params['Reason']
          @RiskLevel = params['RiskLevel']
        end
      end

      # 用户规则白名单
      class UserWhiteRule < TencentCloud::Common::AbstractModel
        # @param WhiteRuleId: 白名单的id
        # @type WhiteRuleId: Integer
        # @param SignatureId: 规则id
        # @type SignatureId: String
        # @param Status: 状态
        # @type Status: Integer
        # @param MatchField: 匹配域
        # @type MatchField: String
        # @param MatchParams: 匹配参数
        # @type MatchParams: String
        # @param MatchMethod: 匹配方法
        # @type MatchMethod: String
        # @param MatchContent: 匹配内容
        # @type MatchContent: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param ModifyTime: 修改时间
        # @type ModifyTime: String
        # @param SignatureIds: 规则ID列表
        # @type SignatureIds: Array
        # @param TypeIds: 大类规则ID列表
        # @type TypeIds: Array
        # @param TypeId: 大类规则ID
        # @type TypeId: String
        # @param Mode: 0:按照特定规则ID加白, 1:按照规则类型加白
        # @type Mode: Integer
        # @param Name: 规则名
        # @type Name: String
        # @param MatchInfo: 匹配规则列表
        # @type MatchInfo: Array
        # @param MatchInfoStr: MatchInfo字符串
        # @type MatchInfoStr: String

        attr_accessor :WhiteRuleId, :SignatureId, :Status, :MatchField, :MatchParams, :MatchMethod, :MatchContent, :CreateTime, :ModifyTime, :SignatureIds, :TypeIds, :TypeId, :Mode, :Name, :MatchInfo, :MatchInfoStr

        def initialize(whiteruleid=nil, signatureid=nil, status=nil, matchfield=nil, matchparams=nil, matchmethod=nil, matchcontent=nil, createtime=nil, modifytime=nil, signatureids=nil, typeids=nil, typeid=nil, mode=nil, name=nil, matchinfo=nil, matchinfostr=nil)
          @WhiteRuleId = whiteruleid
          @SignatureId = signatureid
          @Status = status
          @MatchField = matchfield
          @MatchParams = matchparams
          @MatchMethod = matchmethod
          @MatchContent = matchcontent
          @CreateTime = createtime
          @ModifyTime = modifytime
          @SignatureIds = signatureids
          @TypeIds = typeids
          @TypeId = typeid
          @Mode = mode
          @Name = name
          @MatchInfo = matchinfo
          @MatchInfoStr = matchinfostr
        end

        def deserialize(params)
          @WhiteRuleId = params['WhiteRuleId']
          @SignatureId = params['SignatureId']
          @Status = params['Status']
          @MatchField = params['MatchField']
          @MatchParams = params['MatchParams']
          @MatchMethod = params['MatchMethod']
          @MatchContent = params['MatchContent']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @SignatureIds = params['SignatureIds']
          @TypeIds = params['TypeIds']
          @TypeId = params['TypeId']
          @Mode = params['Mode']
          @Name = params['Name']
          unless params['MatchInfo'].nil?
            @MatchInfo = []
            params['MatchInfo'].each do |i|
              userwhiteruleitem_tmp = UserWhiteRuleItem.new
              userwhiteruleitem_tmp.deserialize(i)
              @MatchInfo << userwhiteruleitem_tmp
            end
          end
          @MatchInfoStr = params['MatchInfoStr']
        end
      end

      # 用户规则白名单规则子项
      class UserWhiteRuleItem < TencentCloud::Common::AbstractModel
        # @param MatchField: 匹配域
        # @type MatchField: String
        # @param MatchMethod: 匹配方法
        # @type MatchMethod: String
        # @param MatchContent: 匹配内容
        # @type MatchContent: String
        # @param MatchParams: 匹配参数名
        # @type MatchParams: String

        attr_accessor :MatchField, :MatchMethod, :MatchContent, :MatchParams

        def initialize(matchfield=nil, matchmethod=nil, matchcontent=nil, matchparams=nil)
          @MatchField = matchfield
          @MatchMethod = matchmethod
          @MatchContent = matchcontent
          @MatchParams = matchparams
        end

        def deserialize(params)
          @MatchField = params['MatchField']
          @MatchMethod = params['MatchMethod']
          @MatchContent = params['MatchContent']
          @MatchParams = params['MatchParams']
        end
      end

      # 大模型内容安全，不当信息配置中，敏感度配置
      class ValueLevel < TencentCloud::Common::AbstractModel
        # @param Label: 标签，如政治等
        # @type Label: String
        # @param Level: 敏感度
        # @type Level: Integer

        attr_accessor :Label, :Level

        def initialize(label=nil, level=nil)
          @Label = label
          @Level = level
        end

        def deserialize(params)
          @Label = params['Label']
          @Level = params['Level']
        end
      end

      # Vip信息
      class VipInfo < TencentCloud::Common::AbstractModel
        # @param Vip: VIP地址
        # @type Vip: String
        # @param InstanceId: waf实例id
        # @type InstanceId: String
        # @param InstanceCreateTime: 创建时间
        # @type InstanceCreateTime: String
        # @param Region: 地域
        # @type Region: String
        # @param RegionId: 地域ID
        # @type RegionId: Integer
        # @param ISP: ip运营商类型
        # @type ISP: String
        # @param VipType: ip类型
        # @type VipType: String
        # @param AddressName: 域名信息
        # @type AddressName: String

        attr_accessor :Vip, :InstanceId, :InstanceCreateTime, :Region, :RegionId, :ISP, :VipType, :AddressName

        def initialize(vip=nil, instanceid=nil, instancecreatetime=nil, region=nil, regionid=nil, isp=nil, viptype=nil, addressname=nil)
          @Vip = vip
          @InstanceId = instanceid
          @InstanceCreateTime = instancecreatetime
          @Region = region
          @RegionId = regionid
          @ISP = isp
          @VipType = viptype
          @AddressName = addressname
        end

        def deserialize(params)
          @Vip = params['Vip']
          @InstanceId = params['InstanceId']
          @InstanceCreateTime = params['InstanceCreateTime']
          @Region = params['Region']
          @RegionId = params['RegionId']
          @ISP = params['ISP']
          @VipType = params['VipType']
          @AddressName = params['AddressName']
        end
      end

      # waf模块的规格
      class WafRuleLimit < TencentCloud::Common::AbstractModel
        # @param CC: 自定义CC的规格
        # @type CC: Integer
        # @param CustomRule: 自定义策略的规格
        # @type CustomRule: Integer
        # @param IPControl: 黑白名单的规格
        # @type IPControl: Integer
        # @param AntiLeak: 信息防泄漏的规格
        # @type AntiLeak: Integer
        # @param AntiTamper: 防篡改的规格
        # @type AntiTamper: Integer
        # @param AutoCC: 紧急CC的规格
        # @type AutoCC: Integer
        # @param AreaBan: 地域封禁的规格
        # @type AreaBan: Integer
        # @param CCSession: 自定义CC中配置session
        # @type CCSession: Integer
        # @param AI: AI的规格
        # @type AI: Integer
        # @param CustomWhite: 精准白名单的规格
        # @type CustomWhite: Integer
        # @param ApiSecurity: api安全的规格
        # @type ApiSecurity: Integer
        # @param ClientMsg: 客户端流量标记的规格
        # @type ClientMsg: Integer
        # @param TrafficMarking: 流量标记的规格
        # @type TrafficMarking: Integer
        # @param BatchCC: 批量cc
        # @type BatchCC: Integer
        # @param BatchSession: 批量session
        # @type BatchSession: Integer

        attr_accessor :CC, :CustomRule, :IPControl, :AntiLeak, :AntiTamper, :AutoCC, :AreaBan, :CCSession, :AI, :CustomWhite, :ApiSecurity, :ClientMsg, :TrafficMarking, :BatchCC, :BatchSession

        def initialize(cc=nil, customrule=nil, ipcontrol=nil, antileak=nil, antitamper=nil, autocc=nil, areaban=nil, ccsession=nil, ai=nil, customwhite=nil, apisecurity=nil, clientmsg=nil, trafficmarking=nil, batchcc=nil, batchsession=nil)
          @CC = cc
          @CustomRule = customrule
          @IPControl = ipcontrol
          @AntiLeak = antileak
          @AntiTamper = antitamper
          @AutoCC = autocc
          @AreaBan = areaban
          @CCSession = ccsession
          @AI = ai
          @CustomWhite = customwhite
          @ApiSecurity = apisecurity
          @ClientMsg = clientmsg
          @TrafficMarking = trafficmarking
          @BatchCC = batchcc
          @BatchSession = batchsession
        end

        def deserialize(params)
          @CC = params['CC']
          @CustomRule = params['CustomRule']
          @IPControl = params['IPControl']
          @AntiLeak = params['AntiLeak']
          @AntiTamper = params['AntiTamper']
          @AutoCC = params['AutoCC']
          @AreaBan = params['AreaBan']
          @CCSession = params['CCSession']
          @AI = params['AI']
          @CustomWhite = params['CustomWhite']
          @ApiSecurity = params['ApiSecurity']
          @ClientMsg = params['ClientMsg']
          @TrafficMarking = params['TrafficMarking']
          @BatchCC = params['BatchCC']
          @BatchSession = params['BatchSession']
        end
      end

      # 当前WAF威胁情报封禁模块详情
      class WafThreatenIntelligenceDetails < TencentCloud::Common::AbstractModel
        # @param Tags: 封禁属性标签
        # @type Tags: Array
        # @param DefenseStatus: 封禁模组启用状态
        # @type DefenseStatus: Integer
        # @param LastUpdateTime: 最后更新时间
        # @type LastUpdateTime: String

        attr_accessor :Tags, :DefenseStatus, :LastUpdateTime

        def initialize(tags=nil, defensestatus=nil, lastupdatetime=nil)
          @Tags = tags
          @DefenseStatus = defensestatus
          @LastUpdateTime = lastupdatetime
        end

        def deserialize(params)
          @Tags = params['Tags']
          @DefenseStatus = params['DefenseStatus']
          @LastUpdateTime = params['LastUpdateTime']
        end
      end

      # 域名的webshell开启状态
      class WebshellStatus < TencentCloud::Common::AbstractModel
        # @param Domain: 域名
        # @type Domain: String
        # @param Status: webshell开关，1：开。0：关。2：观察
        # @type Status: Integer

        attr_accessor :Domain, :Status

        def initialize(domain=nil, status=nil)
          @Domain = domain
          @Status = status
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Status = params['Status']
        end
      end

    end
  end
end

