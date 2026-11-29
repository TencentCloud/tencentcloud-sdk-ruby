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
  module Ccc
    module V20200210
      # 智能体信息
      class AIAgentInfo < TencentCloud::Common::AbstractModel
        # @param AIAgentId: 智能体ID
        # @type AIAgentId: Integer
        # @param AIAgentName: 智能体名称
        # @type AIAgentName: String
        # @param VariableNames: 智能体变量名列表
        # @type VariableNames: Array

        attr_accessor :AIAgentId, :AIAgentName, :VariableNames

        def initialize(aiagentid=nil, aiagentname=nil, variablenames=nil)
          @AIAgentId = aiagentid
          @AIAgentName = aiagentname
          @VariableNames = variablenames
        end

        def deserialize(params)
          @AIAgentId = params['AIAgentId']
          @AIAgentName = params['AIAgentName']
          @VariableNames = params['VariableNames']
        end
      end

      # AI会话分析结果
      class AIAnalysisResult < TencentCloud::Common::AbstractModel
        # @param Type: summary: 会话小结
        # mood: 情绪分析
        # intention: 意向提取
        # @type Type: String
        # @param Result: AI会话分析结果
        # @type Result: String

        attr_accessor :Type, :Result

        def initialize(type=nil, result=nil)
          @Type = type
          @Result = result
        end

        def deserialize(params)
          @Type = params['Type']
          @Result = params['Result']
        end
      end

      # 接口调用的单次尝试明细
      class AICallAPICallAttempt < TencentCloud::Common::AbstractModel
        # @param Index: <p>尝试序号，从 1 开始，1 表示首次调用。</p>
        # @type Index: Integer
        # @param Timestamp: <p>本次尝试的发起时间戳，Unix 毫秒级时间戳。</p><p>单位：ms</p>
        # @type Timestamp: Integer
        # @param Status: <p>本次尝试的结果状态，取值同 APICall.Status。</p><p>枚举值：</p><ul><li>success： 调通且返回 2xx，进入成功分支</li><li>failed： 调用失败或返回非 2xx，进入失败分支</li><li>internal_fail： 内部调用失败</li><li>terminated： 调用过程中被用户新意图打断，无最终结果</li></ul>
        # @type Status: String
        # @param StatusCode: <p>本次尝试的 HTTP 状态码。调不通时为 0。</p>
        # @type StatusCode: Integer
        # @param ErrorType: <p>本次尝试调不通时的错误类型，取值同 APICall.ErrorType。</p><p>枚举值：</p><ul><li>timeout： 请求超时</li><li>connect_failed： 建立连接失败</li><li>dns_failed： DNS 解析失败</li><li>tls_failed： TLS 证书校验失败</li><li>other： 其他错误</li></ul>
        # @type ErrorType: String
        # @param Summary: <p>本次尝试的失败摘要，格式为 {状态码或错误类型}：{错误信息}。本次尝试成功时为空。</p>
        # @type Summary: String
        # @param CostMS: <p>本次尝试耗时。</p><p>单位：ms</p>
        # @type CostMS: Integer
        # @param Request: <p>本次尝试的请求详情。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Request: :class:`Tencentcloud::Ccc.v20200210.models.AICallAPICallRequestDetail`
        # @param Response: <p>本次尝试的响应详情。调不通（Status 为 unreachable）或异步上报时为空。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Response: :class:`Tencentcloud::Ccc.v20200210.models.AICallAPICallResponseDetail`

        attr_accessor :Index, :Timestamp, :Status, :StatusCode, :ErrorType, :Summary, :CostMS, :Request, :Response

        def initialize(index=nil, timestamp=nil, status=nil, statuscode=nil, errortype=nil, summary=nil, costms=nil, request=nil, response=nil)
          @Index = index
          @Timestamp = timestamp
          @Status = status
          @StatusCode = statuscode
          @ErrorType = errortype
          @Summary = summary
          @CostMS = costms
          @Request = request
          @Response = response
        end

        def deserialize(params)
          @Index = params['Index']
          @Timestamp = params['Timestamp']
          @Status = params['Status']
          @StatusCode = params['StatusCode']
          @ErrorType = params['ErrorType']
          @Summary = params['Summary']
          @CostMS = params['CostMS']
          unless params['Request'].nil?
            @Request = AICallAPICallRequestDetail.new
            @Request.deserialize(params['Request'])
          end
          unless params['Response'].nil?
            @Response = AICallAPICallResponseDetail.new
            @Response.deserialize(params['Response'])
          end
        end
      end

      # 接口调用节点的调用详情
      class AICallAPICallDetail < TencentCloud::Common::AbstractModel
        # @param Async: <p>是否异步上报。节点配置「等待接口返回」关闭时为 true，此时不处理响应也不影响流程走向，Status、StatusCode、CostMS 等结果字段均为空，只记录 Attempts 中的请求详情。</p>
        # @type Async: Boolean
        # @param Status: <p>本次接口调用的最终状态，重试场景为最后一次尝试的状态，Async 为 true 时为空。后续可能新增取值，请做好兼容。</p><p>枚举值：</p><ul><li>success： 调通且返回 2xx，进入成功分支</li><li>failed： 调用失败或返回非 2xx，进入失败分支</li><li>terminated： 调用过程中被用户新意图打断，无最终结果</li></ul>
        # @type Status: String
        # @param StatusCode: <p>最终 HTTP 状态码。调不通或异步上报时为 0。</p>
        # @type StatusCode: Integer
        # @param Summary: <p>失败摘要，格式为 {状态码或错误类型}：{错误信息}。调用成功时为空。</p>
        # @type Summary: String
        # @param CostMS: <p>接口调用总耗时，包含全部重试。异步上报时为 0。</p><p>单位：ms</p>
        # @type CostMS: Integer
        # @param RetryCount: <p>重试次数。0 表示首次调用即结束，未发生重试。</p>
        # @type RetryCount: Integer
        # @param Attempts: <p>每次尝试的明细，按时间顺序排列，至少包含首次调用。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Attempts: Array

        attr_accessor :Async, :Status, :StatusCode, :Summary, :CostMS, :RetryCount, :Attempts

        def initialize(async=nil, status=nil, statuscode=nil, summary=nil, costms=nil, retrycount=nil, attempts=nil)
          @Async = async
          @Status = status
          @StatusCode = statuscode
          @Summary = summary
          @CostMS = costms
          @RetryCount = retrycount
          @Attempts = attempts
        end

        def deserialize(params)
          @Async = params['Async']
          @Status = params['Status']
          @StatusCode = params['StatusCode']
          @Summary = params['Summary']
          @CostMS = params['CostMS']
          @RetryCount = params['RetryCount']
          unless params['Attempts'].nil?
            @Attempts = []
            params['Attempts'].each do |i|
              aicallapicallattempt_tmp = AICallAPICallAttempt.new
              aicallapicallattempt_tmp.deserialize(i)
              @Attempts << aicallapicallattempt_tmp
            end
          end
        end
      end

      # 接口调用的请求详情
      class AICallAPICallRequestDetail < TencentCloud::Common::AbstractModel
        # @param Method: <p>HTTP 请求方法，如 GET、POST。</p>
        # @type Method: String
        # @param URL: <p>请求地址。</p>
        # @type URL: String
        # @param Params: <p>请求参数（节点配置的入参与 URL query），json 序列化后的字符串，键升序排列。敏感值已脱敏，无参数时为空字符串。</p>
        # @type Params: String
        # @param Headers: <p>请求头，json 序列化后的字符串，键升序排列。敏感值已脱敏，无请求头时为空字符串。</p>
        # @type Headers: String
        # @param Body: <p>请求体，超长时被截断，是否截断见 Truncated。</p>
        # @type Body: String
        # @param Truncated: <p>请求体 Body 是否被截断。</p>
        # @type Truncated: Boolean

        attr_accessor :Method, :URL, :Params, :Headers, :Body, :Truncated

        def initialize(method=nil, url=nil, params=nil, headers=nil, body=nil, truncated=nil)
          @Method = method
          @URL = url
          @Params = params
          @Headers = headers
          @Body = body
          @Truncated = truncated
        end

        def deserialize(params)
          @Method = params['Method']
          @URL = params['URL']
          @Params = params['Params']
          @Headers = params['Headers']
          @Body = params['Body']
          @Truncated = params['Truncated']
        end
      end

      # 接口调用的响应详情
      class AICallAPICallResponseDetail < TencentCloud::Common::AbstractModel
        # @param StatusCode: <p>HTTP 状态码。</p>
        # @type StatusCode: Integer
        # @param Headers: <p>响应头，json 序列化后的字符串，键升序排列。敏感值已脱敏，无响应头时为空字符串。</p>
        # @type Headers: String
        # @param Body: <p>响应体，超长时被截断，是否截断见 Truncated。</p>
        # @type Body: String
        # @param Truncated: <p>响应体 Body 是否被截断。</p>
        # @type Truncated: Boolean

        attr_accessor :StatusCode, :Headers, :Body, :Truncated

        def initialize(statuscode=nil, headers=nil, body=nil, truncated=nil)
          @StatusCode = statuscode
          @Headers = headers
          @Body = body
          @Truncated = truncated
        end

        def deserialize(params)
          @StatusCode = params['StatusCode']
          @Headers = params['Headers']
          @Body = params['Body']
          @Truncated = params['Truncated']
        end
      end

      # AI 通话提取配置项
      class AICallExtractConfigElement < TencentCloud::Common::AbstractModel
        # @param InfoType: 配置项类型，包括
        # Text 文本
        # Selector 选项
        # Boolean 布尔值
        # Number 数字
        # @type InfoType: String
        # @param InfoName: 配置项名称，不可重复
        # @type InfoName: String
        # @param InfoContent: 配置项具体内容
        # @type InfoContent: String
        # @param Examples: 配置项提取内容示例
        # @type Examples: Array
        # @param Choices: InfoType 为 Selector，需要配置此字段
        # @type Choices: Array

        attr_accessor :InfoType, :InfoName, :InfoContent, :Examples, :Choices

        def initialize(infotype=nil, infoname=nil, infocontent=nil, examples=nil, choices=nil)
          @InfoType = infotype
          @InfoName = infoname
          @InfoContent = infocontent
          @Examples = examples
          @Choices = choices
        end

        def deserialize(params)
          @InfoType = params['InfoType']
          @InfoName = params['InfoName']
          @InfoContent = params['InfoContent']
          @Examples = params['Examples']
          @Choices = params['Choices']
        end
      end

      # AI 通话提取结果。
      class AICallExtractResultElement < TencentCloud::Common::AbstractModel
        # @param InfoType: 提取信息的类型
        # Text 文本
        # Selector 选项
        # Boolean 布尔值
        # Number 数字
        # @type InfoType: String
        # @param InfoName: 提取信息的名称
        # @type InfoName: String
        # @param InfoContent: 提取信息的具体描述
        # @type InfoContent: String
        # @param Result: 提取信息的具体结果
        # @type Result: :class:`Tencentcloud::Ccc.v20200210.models.AICallExtractResultInfo`

        attr_accessor :InfoType, :InfoName, :InfoContent, :Result

        def initialize(infotype=nil, infoname=nil, infocontent=nil, result=nil)
          @InfoType = infotype
          @InfoName = infoname
          @InfoContent = infocontent
          @Result = result
        end

        def deserialize(params)
          @InfoType = params['InfoType']
          @InfoName = params['InfoName']
          @InfoContent = params['InfoContent']
          unless params['Result'].nil?
            @Result = AICallExtractResultInfo.new
            @Result.deserialize(params['Result'])
          end
        end
      end

      # AI 通话结果具体信息
      class AICallExtractResultInfo < TencentCloud::Common::AbstractModel
        # @param Text: <p>提取的类型是文本</p>
        # @type Text: String
        # @param Chosen: <p>提取的类型是选项</p>
        # @type Chosen: Array
        # @param Boolean: <p>提取类型是布尔值</p>
        # @type Boolean: Boolean
        # @param Number: <p>提取类型是数字</p>
        # @type Number: Float

        attr_accessor :Text, :Chosen, :Boolean, :Number

        def initialize(text=nil, chosen=nil, boolean=nil, number=nil)
          @Text = text
          @Chosen = chosen
          @Boolean = boolean
          @Number = number
        end

        def deserialize(params)
          @Text = params['Text']
          @Chosen = params['Chosen']
          @Boolean = params['Boolean']
          @Number = params['Number']
        end
      end

      # 表示一轮完整的对话交互
      class AICallInteractionRound < TencentCloud::Common::AbstractModel
        # @param RoundId: <p>本轮对话的唯一标识 Id</p>
        # @type RoundId: String
        # @param RoundIndex: <p>轮次</p>
        # @type RoundIndex: Integer
        # @param Tags: <p>本轮命中的普通标签列表（TagType 为 1），json 序列化后的字符串。数组元素含 TagName（标签名）、TagValue（标签值）、TagType（标签类型，1 表示普通标签）三个字段；无标签时为空字符串。</p>
        # @type Tags: String
        # @param Messages: <p>本轮涉及到的消息内容</p>
        # @type Messages: Array
        # @param Paths: <p>本轮对话在画布中经过的节点路径</p>
        # @type Paths: Array

        attr_accessor :RoundId, :RoundIndex, :Tags, :Messages, :Paths

        def initialize(roundid=nil, roundindex=nil, tags=nil, messages=nil, paths=nil)
          @RoundId = roundid
          @RoundIndex = roundindex
          @Tags = tags
          @Messages = messages
          @Paths = paths
        end

        def deserialize(params)
          @RoundId = params['RoundId']
          @RoundIndex = params['RoundIndex']
          @Tags = params['Tags']
          unless params['Messages'].nil?
            @Messages = []
            params['Messages'].each do |i|
              airoundmessage_tmp = AIRoundMessage.new
              airoundmessage_tmp.deserialize(i)
              @Messages << airoundmessage_tmp
            end
          end
          unless params['Paths'].nil?
            @Paths = []
            params['Paths'].each do |i|
              airoundpath_tmp = AIRoundPath.new
              airoundpath_tmp.deserialize(i)
              @Paths << airoundpath_tmp
            end
          end
        end
      end

      # 智能体的响应延时
      class AICallLatencyMetrics < TencentCloud::Common::AbstractModel
        # @param AsrLatency: <p>asr时延（毫秒）</p><p>-1 表示无 asr时延</p>
        # @type AsrLatency: Integer
        # @param LLMFirstTokenLatency: <p>llm首token时延(毫秒)</p>
        # @type LLMFirstTokenLatency: Integer
        # @param TTSLatency: <p>tts时延（毫秒）</p><p>-1 表示无 tts时延</p>
        # @type TTSLatency: Integer
        # @param TotalLatency: <p>总时延</p>
        # @type TotalLatency: Integer

        attr_accessor :AsrLatency, :LLMFirstTokenLatency, :TTSLatency, :TotalLatency

        def initialize(asrlatency=nil, llmfirsttokenlatency=nil, ttslatency=nil, totallatency=nil)
          @AsrLatency = asrlatency
          @LLMFirstTokenLatency = llmfirsttokenlatency
          @TTSLatency = ttslatency
          @TotalLatency = totallatency
        end

        def deserialize(params)
          @AsrLatency = params['AsrLatency']
          @LLMFirstTokenLatency = params['LLMFirstTokenLatency']
          @TTSLatency = params['TTSLatency']
          @TotalLatency = params['TotalLatency']
        end
      end

      # AI时延明细
      class AILatencyDetail < TencentCloud::Common::AbstractModel
        # @param RoundId: 对话ID
        # @type RoundId: String
        # @param ASRLatency: asr时延（毫秒）
        # @type ASRLatency: Integer
        # @param TTSLatency: tts时延（毫秒）
        # @type TTSLatency: Integer
        # @param LLMLatency: llm时延（毫秒）
        # @type LLMLatency: Integer
        # @param LLMFirstTokenLatency: llm首token时延(毫秒)
        # @type LLMFirstTokenLatency: Integer
        # @param ETELatency: 端到端时延（毫秒）
        # @type ETELatency: Integer

        attr_accessor :RoundId, :ASRLatency, :TTSLatency, :LLMLatency, :LLMFirstTokenLatency, :ETELatency

        def initialize(roundid=nil, asrlatency=nil, ttslatency=nil, llmlatency=nil, llmfirsttokenlatency=nil, etelatency=nil)
          @RoundId = roundid
          @ASRLatency = asrlatency
          @TTSLatency = ttslatency
          @LLMLatency = llmlatency
          @LLMFirstTokenLatency = llmfirsttokenlatency
          @ETELatency = etelatency
        end

        def deserialize(params)
          @RoundId = params['RoundId']
          @ASRLatency = params['ASRLatency']
          @TTSLatency = params['TTSLatency']
          @LLMLatency = params['LLMLatency']
          @LLMFirstTokenLatency = params['LLMFirstTokenLatency']
          @ETELatency = params['ETELatency']
        end
      end

      # AI时延统计
      class AILatencyStatistics < TencentCloud::Common::AbstractModel
        # @param ASRLatency: asr时延统计
        # @type ASRLatency: :class:`Tencentcloud::Ccc.v20200210.models.AILatencyStatisticsInfo`
        # @param TTSLatency: tts时延统计
        # @type TTSLatency: :class:`Tencentcloud::Ccc.v20200210.models.AILatencyStatisticsInfo`
        # @param LLMLatency: llm时延统计
        # @type LLMLatency: :class:`Tencentcloud::Ccc.v20200210.models.AILatencyStatisticsInfo`
        # @param ETELatency: 端到端时延统计
        # @type ETELatency: :class:`Tencentcloud::Ccc.v20200210.models.AILatencyStatisticsInfo`

        attr_accessor :ASRLatency, :TTSLatency, :LLMLatency, :ETELatency

        def initialize(asrlatency=nil, ttslatency=nil, llmlatency=nil, etelatency=nil)
          @ASRLatency = asrlatency
          @TTSLatency = ttslatency
          @LLMLatency = llmlatency
          @ETELatency = etelatency
        end

        def deserialize(params)
          unless params['ASRLatency'].nil?
            @ASRLatency = AILatencyStatisticsInfo.new
            @ASRLatency.deserialize(params['ASRLatency'])
          end
          unless params['TTSLatency'].nil?
            @TTSLatency = AILatencyStatisticsInfo.new
            @TTSLatency.deserialize(params['TTSLatency'])
          end
          unless params['LLMLatency'].nil?
            @LLMLatency = AILatencyStatisticsInfo.new
            @LLMLatency.deserialize(params['LLMLatency'])
          end
          unless params['ETELatency'].nil?
            @ETELatency = AILatencyStatisticsInfo.new
            @ETELatency.deserialize(params['ETELatency'])
          end
        end
      end

      # AI时延统计
      class AILatencyStatisticsInfo < TencentCloud::Common::AbstractModel
        # @param MinLatency: 最小值
        # @type MinLatency: Integer
        # @param MiddleLatency: 中位数
        # @type MiddleLatency: Integer
        # @param P90Latency: p90
        # @type P90Latency: Integer

        attr_accessor :MinLatency, :MiddleLatency, :P90Latency

        def initialize(minlatency=nil, middlelatency=nil, p90latency=nil)
          @MinLatency = minlatency
          @MiddleLatency = middlelatency
          @P90Latency = p90latency
        end

        def deserialize(params)
          @MinLatency = params['MinLatency']
          @MiddleLatency = params['MiddleLatency']
          @P90Latency = params['P90Latency']
        end
      end

      # 表示一轮对话中的用户和 AI 消息
      class AIRoundMessage < TencentCloud::Common::AbstractModel
        # @param Timestamp: <p>消息的毫秒级时间戳</p><p>单位：ms</p>
        # @type Timestamp: Integer
        # @param UserReply: <p>用户消息</p>
        # @type UserReply: :class:`Tencentcloud::Ccc.v20200210.models.UserReplyEvent`
        # @param AISpeak: <p>智能体响应消息</p>
        # @type AISpeak: :class:`Tencentcloud::Ccc.v20200210.models.AISpeakEvent`

        attr_accessor :Timestamp, :UserReply, :AISpeak

        def initialize(timestamp=nil, userreply=nil, aispeak=nil)
          @Timestamp = timestamp
          @UserReply = userreply
          @AISpeak = aispeak
        end

        def deserialize(params)
          @Timestamp = params['Timestamp']
          unless params['UserReply'].nil?
            @UserReply = UserReplyEvent.new
            @UserReply.deserialize(params['UserReply'])
          end
          unless params['AISpeak'].nil?
            @AISpeak = AISpeakEvent.new
            @AISpeak.deserialize(params['AISpeak'])
          end
        end
      end

      # 本轮对话在画布中经过的节点路径
      class AIRoundPath < TencentCloud::Common::AbstractModel
        # @param NodeName: <p>画布中的节点名称</p>
        # @type NodeName: String
        # @param NodeType: <p>画布中的节点类型</p><p>枚举值：</p><ul><li>DIALOGUE： 对话节点</li><li>API_CALL： 接口调用节点</li><li>TRANSFER： 转接节点</li><li>KEY_PRESS： 按键节点</li><li>END_CALL： 挂断节点</li><li>TRANSFER_AGENT： 转接智能体节点</li><li>WORK_TIME： 工作时间节点</li></ul>
        # @type NodeType: String
        # @param Timestamp: <p>经过当前节点的时间戳</p><p>单位：ms</p>
        # @type Timestamp: Integer
        # @param APICall: <p>接口调用节点的调用详情，包含请求、响应、耗时以及每次重试的明细。仅 NodeType 为 API_CALL 时有值，其余节点类型不返回该字段。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type APICall: :class:`Tencentcloud::Ccc.v20200210.models.AICallAPICallDetail`

        attr_accessor :NodeName, :NodeType, :Timestamp, :APICall

        def initialize(nodename=nil, nodetype=nil, timestamp=nil, apicall=nil)
          @NodeName = nodename
          @NodeType = nodetype
          @Timestamp = timestamp
          @APICall = apicall
        end

        def deserialize(params)
          @NodeName = params['NodeName']
          @NodeType = params['NodeType']
          @Timestamp = params['Timestamp']
          unless params['APICall'].nil?
            @APICall = AICallAPICallDetail.new
            @APICall.deserialize(params['APICall'])
          end
        end
      end

      # 智能体发言事件
      class AISpeakEvent < TencentCloud::Common::AbstractModel
        # @param CanBeInterrupted: <p>本次话术是否允许被用户VAD打断</p>
        # @type CanBeInterrupted: Boolean
        # @param SpokenText: <p>智能体播报的话术文本内容</p>
        # @type SpokenText: String
        # @param SpokenType: <p>智能体发言类型</p><p>枚举值：</p><ul><li>Script： 智能体话术</li><li>KnowledgeBase： 知识库</li><li>LLMFallback： 大模型兜底</li><li>NoResponseTip： 无响应提示</li><li>SmartFollowUp： 智能追问</li><li>FAQ： FAQ</li><li>TransferWaitingPrompt： 转人工 - 排队等待音</li><li>PlayNoResponseEndPrompt： 无响应挂断前放音</li><li>PlayQueuePrompt： 转人工 - 排队前放音</li><li>PlayPromptBeforeReception： 转人工 - 接待前放音</li><li>PlayQueueTimeoutPrompt： 转人工 - 排队超时放音</li><li>PlayTransferFailPrompt： 转人工 - 转人工失败放音</li><li>Dtmf： DTMF收号（按键用户输入）</li><li>PlayDtmfPrompt： 按键节点 - 播放提示音</li><li>PlayInvalidDtmfPrompt： 按键节点 - 输入错误提示音</li><li>PlayDtmfTimeoutPrompt： 按键节点 - 超时提示音</li><li>TransferAgentPrompt： 转接智能体 - 转接至目标智能体提示音</li><li>Other： 其他类型</li></ul>
        # @type SpokenType: String
        # @param LatencyMetrics: <p>本次响应生成的时延结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LatencyMetrics: :class:`Tencentcloud::Ccc.v20200210.models.AICallLatencyMetrics`
        # @param KnowledgeName: <p>用户回复命中的知识库问题标题，仅 SpokenType 为 KnowledgeBase 或 FAQ 等命中知识库的场景有值。</p>
        # @type KnowledgeName: String
        # @param TraverseReason: <p>节点跳转的原因，仅画布为灵活模式时有值</p>
        # @type TraverseReason: String

        attr_accessor :CanBeInterrupted, :SpokenText, :SpokenType, :LatencyMetrics, :KnowledgeName, :TraverseReason

        def initialize(canbeinterrupted=nil, spokentext=nil, spokentype=nil, latencymetrics=nil, knowledgename=nil, traversereason=nil)
          @CanBeInterrupted = canbeinterrupted
          @SpokenText = spokentext
          @SpokenType = spokentype
          @LatencyMetrics = latencymetrics
          @KnowledgeName = knowledgename
          @TraverseReason = traversereason
        end

        def deserialize(params)
          @CanBeInterrupted = params['CanBeInterrupted']
          @SpokenText = params['SpokenText']
          @SpokenType = params['SpokenType']
          unless params['LatencyMetrics'].nil?
            @LatencyMetrics = AICallLatencyMetrics.new
            @LatencyMetrics.deserialize(params['LatencyMetrics'])
          end
          @KnowledgeName = params['KnowledgeName']
          @TraverseReason = params['TraverseReason']
        end
      end

      # AI转人工配置项
      class AITransferItem < TencentCloud::Common::AbstractModel
        # @param TransferFunctionName: 转人工的function calling 名称
        # @type TransferFunctionName: String
        # @param TransferFunctionDesc: TransferFunctionEnable为true时生效；transfer_to_human function calling的desc，默认为 "Transfer to human when the user has to transfer to human (like says transfer to human) or you are instructed to do so."
        # @type TransferFunctionDesc: String
        # @param TransferSkillGroupId: 转人工的技能组ID
        # @type TransferSkillGroupId: Integer

        attr_accessor :TransferFunctionName, :TransferFunctionDesc, :TransferSkillGroupId

        def initialize(transferfunctionname=nil, transferfunctiondesc=nil, transferskillgroupid=nil)
          @TransferFunctionName = transferfunctionname
          @TransferFunctionDesc = transferfunctiondesc
          @TransferSkillGroupId = transferskillgroupid
        end

        def deserialize(params)
          @TransferFunctionName = params['TransferFunctionName']
          @TransferFunctionDesc = params['TransferFunctionDesc']
          @TransferSkillGroupId = params['TransferSkillGroupId']
        end
      end

      # AbortAgentCruiseDialingCampaign请求参数结构体
      class AbortAgentCruiseDialingCampaignRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param CampaignId: 任务 ID
        # @type CampaignId: Integer

        attr_accessor :SdkAppId, :CampaignId

        def initialize(sdkappid=nil, campaignid=nil)
          @SdkAppId = sdkappid
          @CampaignId = campaignid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @CampaignId = params['CampaignId']
        end
      end

      # AbortAgentCruiseDialingCampaign返回参数结构体
      class AbortAgentCruiseDialingCampaignResponse < TencentCloud::Common::AbstractModel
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

      # AbortPredictiveDialingCampaign请求参数结构体
      class AbortPredictiveDialingCampaignRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param CampaignId: 任务 ID
        # @type CampaignId: Integer

        attr_accessor :SdkAppId, :CampaignId

        def initialize(sdkappid=nil, campaignid=nil)
          @SdkAppId = sdkappid
          @CampaignId = campaignid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @CampaignId = params['CampaignId']
        end
      end

      # AbortPredictiveDialingCampaign返回参数结构体
      class AbortPredictiveDialingCampaignResponse < TencentCloud::Common::AbstractModel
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

      # 生效运营商白名单号码
      class ActiveCarrierPrivilegeNumber < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 实例Id
        # @type SdkAppId: Integer
        # @param Caller: 主叫号码
        # @type Caller: String
        # @param Callee: 被叫号码
        # @type Callee: String
        # @param CreateTime: 生效unix时间戳(秒)
        # @type CreateTime: Integer

        attr_accessor :SdkAppId, :Caller, :Callee, :CreateTime

        def initialize(sdkappid=nil, caller=nil, callee=nil, createtime=nil)
          @SdkAppId = sdkappid
          @Caller = caller
          @Callee = callee
          @CreateTime = createtime
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @Caller = params['Caller']
          @Callee = params['Callee']
          @CreateTime = params['CreateTime']
        end
      end

      # 语音转文本信息
      class AsrData < TencentCloud::Common::AbstractModel
        # @param User: 用户方
        # @type User: String
        # @param Message: 消息内容
        # @type Message: String
        # @param Timestamp: 时间戳
        # @type Timestamp: Integer
        # @param Start: 句子开始时间，Unix 毫秒时间戳
        # @type Start: Integer
        # @param End: 句子结束时间，Unix 毫秒时间戳
        # @type End: Integer

        attr_accessor :User, :Message, :Timestamp, :Start, :End
        extend Gem::Deprecate
        deprecate :Timestamp, :none, 2026, 11
        deprecate :Timestamp=, :none, 2026, 11

        def initialize(user=nil, message=nil, timestamp=nil, start=nil, _end=nil)
          @User = user
          @Message = message
          @Timestamp = timestamp
          @Start = start
          @End = _end
        end

        def deserialize(params)
          @User = params['User']
          @Message = params['Message']
          @Timestamp = params['Timestamp']
          @Start = params['Start']
          @End = params['End']
        end
      end

      # 音频文件审核信息
      class AudioFileInfo < TencentCloud::Common::AbstractModel
        # @param FileId: 文件ID
        # @type FileId: Integer
        # @param CustomFileName: 文件别名
        # @type CustomFileName: String
        # @param AudioFileName: 文件名
        # @type AudioFileName: String
        # @param Status: 审核状态，0-未审核，1-审核通过，2-审核拒绝
        # @type Status: Integer

        attr_accessor :FileId, :CustomFileName, :AudioFileName, :Status

        def initialize(fileid=nil, customfilename=nil, audiofilename=nil, status=nil)
          @FileId = fileid
          @CustomFileName = customfilename
          @AudioFileName = audiofilename
          @Status = status
        end

        def deserialize(params)
          @FileId = params['FileId']
          @CustomFileName = params['CustomFileName']
          @AudioFileName = params['AudioFileName']
          @Status = params['Status']
        end
      end

      # 外呼任务被叫信息
      class AutoCalloutTaskCalleeInfo < TencentCloud::Common::AbstractModel
        # @param Callee: 被叫号码
        # @type Callee: String
        # @param State: 呼叫状态 0初始 1已接听 2未接听 3呼叫中 4待重试
        # @type State: Integer
        # @param Sessions: 会话ID列表
        # @type Sessions: Array

        attr_accessor :Callee, :State, :Sessions

        def initialize(callee=nil, state=nil, sessions=nil)
          @Callee = callee
          @State = state
          @Sessions = sessions
        end

        def deserialize(params)
          @Callee = params['Callee']
          @State = params['State']
          @Sessions = params['Sessions']
        end
      end

      # 自动外呼任务列表项
      class AutoCalloutTaskInfo < TencentCloud::Common::AbstractModel
        # @param Name: 任务名
        # @type Name: String
        # @param CalleeCount: 被叫数量
        # @type CalleeCount: Integer
        # @param Callers: 主叫号码列表
        # @type Callers: Array
        # @param NotBefore: 起始时间戳
        # @type NotBefore: Integer
        # @param NotAfter: 结束时间戳
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NotAfter: Integer
        # @param IvrId: 任务使用的IvrId
        # @type IvrId: Integer
        # @param State: 任务状态：
        # 0初始：任务创建，呼叫未开始
        # 1运行中
        # 2 已完成：任务中所有呼叫完成
        # 3结束中：任务到期，但仍有部分呼叫未结束
        # 4已结束：任务到期终止
        # 5已暂停：可恢复继续执行
        # @type State: Integer
        # @param TaskId: 任务Id
        # @type TaskId: Integer
        # @param MaxRingTimeoutSecond: 最大振铃时长，达到时长阈值自动挂断。 仅自携号码支持当前参数
        # @type MaxRingTimeoutSecond: Integer

        attr_accessor :Name, :CalleeCount, :Callers, :NotBefore, :NotAfter, :IvrId, :State, :TaskId, :MaxRingTimeoutSecond

        def initialize(name=nil, calleecount=nil, callers=nil, notbefore=nil, notafter=nil, ivrid=nil, state=nil, taskid=nil, maxringtimeoutsecond=nil)
          @Name = name
          @CalleeCount = calleecount
          @Callers = callers
          @NotBefore = notbefore
          @NotAfter = notafter
          @IvrId = ivrid
          @State = state
          @TaskId = taskid
          @MaxRingTimeoutSecond = maxringtimeoutsecond
        end

        def deserialize(params)
          @Name = params['Name']
          @CalleeCount = params['CalleeCount']
          @Callers = params['Callers']
          @NotBefore = params['NotBefore']
          @NotAfter = params['NotAfter']
          @IvrId = params['IvrId']
          @State = params['State']
          @TaskId = params['TaskId']
          @MaxRingTimeoutSecond = params['MaxRingTimeoutSecond']
        end
      end

      # 工作时间配置
      class AvailableTimeConfig < TencentCloud::Common::AbstractModel
        # @param DayType: <p>日期类型，默认为每天</p><p>枚举值：</p><ul><li>EveryDay： 每天</li><li>BusinessDay： 法定工作日（只支持中国大陆）</li><li>Holiday： 法定休息日（只支持中国大陆）</li><li>Custom： 自定义</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DayType: String
        # @param DaysOfWeek: <p>仅在 DayType 为 Custom 时生效，指定适用的星期几</p><p>枚举值：</p><ul><li>Monday： 星期一</li><li>Tuesday： 星期二</li><li>Wednesday： 星期三</li><li>Thursday： 星期四</li><li>Friday： 星期五</li><li>Saturday： 星期六</li><li>Sunday： 星期日</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DaysOfWeek: Array
        # @param TimeRanges: <p>该日期类型下的时间段列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeRanges: Array

        attr_accessor :DayType, :DaysOfWeek, :TimeRanges

        def initialize(daytype=nil, daysofweek=nil, timeranges=nil)
          @DayType = daytype
          @DaysOfWeek = daysofweek
          @TimeRanges = timeranges
        end

        def deserialize(params)
          @DayType = params['DayType']
          @DaysOfWeek = params['DaysOfWeek']
          unless params['TimeRanges'].nil?
            @TimeRanges = []
            params['TimeRanges'].each do |i|
              timerange_tmp = TimeRange.new
              timerange_tmp.deserialize(i)
              @TimeRanges << timerange_tmp
            end
          end
        end
      end

      # basic 鉴权
      class BasicAuth < TencentCloud::Common::AbstractModel
        # @param BasicToken: 
        # @type BasicToken: String

        attr_accessor :BasicToken

        def initialize(basictoken=nil)
          @BasicToken = basictoken
        end

        def deserialize(params)
          @BasicToken = params['BasicToken']
        end
      end

      # Bearer 鉴权
      class BearerAuth < TencentCloud::Common::AbstractModel
        # @param BearerToken: 
        # @type BearerToken: String

        attr_accessor :BearerToken

        def initialize(bearertoken=nil)
          @BearerToken = bearertoken
        end

        def deserialize(params)
          @BearerToken = params['BearerToken']
        end
      end

      # BindNumberCallInInterface请求参数结构体
      class BindNumberCallInInterfaceRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param Number: 待绑定的号码
        # @type Number: String
        # @param CallInInterface: 待绑定的回调地址
        # @type CallInInterface: :class:`Tencentcloud::Ccc.v20200210.models.Interface`
        # @param NumberType: 绑定号码类型: inner: 内线号码 | number: 正常线路号码
        # @type NumberType: String

        attr_accessor :SdkAppId, :Number, :CallInInterface, :NumberType

        def initialize(sdkappid=nil, number=nil, callininterface=nil, numbertype=nil)
          @SdkAppId = sdkappid
          @Number = number
          @CallInInterface = callininterface
          @NumberType = numbertype
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @Number = params['Number']
          unless params['CallInInterface'].nil?
            @CallInInterface = Interface.new
            @CallInInterface.deserialize(params['CallInInterface'])
          end
          @NumberType = params['NumberType']
        end
      end

      # BindNumberCallInInterface返回参数结构体
      class BindNumberCallInInterfaceResponse < TencentCloud::Common::AbstractModel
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

      # BindNumberCallOutSkillGroup请求参数结构体
      class BindNumberCallOutSkillGroupRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param Number: 待绑定的号码
        # @type Number: String
        # @param SkillGroupIds: 待绑定的技能组Id列表
        # @type SkillGroupIds: Array

        attr_accessor :SdkAppId, :Number, :SkillGroupIds

        def initialize(sdkappid=nil, number=nil, skillgroupids=nil)
          @SdkAppId = sdkappid
          @Number = number
          @SkillGroupIds = skillgroupids
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @Number = params['Number']
          @SkillGroupIds = params['SkillGroupIds']
        end
      end

      # BindNumberCallOutSkillGroup返回参数结构体
      class BindNumberCallOutSkillGroupResponse < TencentCloud::Common::AbstractModel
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

      # BindStaffSkillGroupList请求参数结构体
      class BindStaffSkillGroupListRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param StaffEmail: 座席邮箱
        # @type StaffEmail: String
        # @param StaffSkillGroupList: 绑定技能组列表(必填)
        # @type StaffSkillGroupList: Array
        # @param SkillGroupList: 绑定技能组列表
        # @type SkillGroupList: Array

        attr_accessor :SdkAppId, :StaffEmail, :StaffSkillGroupList, :SkillGroupList
        extend Gem::Deprecate
        deprecate :SkillGroupList, :none, 2026, 11
        deprecate :SkillGroupList=, :none, 2026, 11

        def initialize(sdkappid=nil, staffemail=nil, staffskillgrouplist=nil, skillgrouplist=nil)
          @SdkAppId = sdkappid
          @StaffEmail = staffemail
          @StaffSkillGroupList = staffskillgrouplist
          @SkillGroupList = skillgrouplist
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @StaffEmail = params['StaffEmail']
          unless params['StaffSkillGroupList'].nil?
            @StaffSkillGroupList = []
            params['StaffSkillGroupList'].each do |i|
              staffskillgrouplist_tmp = StaffSkillGroupList.new
              staffskillgrouplist_tmp.deserialize(i)
              @StaffSkillGroupList << staffskillgrouplist_tmp
            end
          end
          @SkillGroupList = params['SkillGroupList']
        end
      end

      # BindStaffSkillGroupList返回参数结构体
      class BindStaffSkillGroupListResponse < TencentCloud::Common::AbstractModel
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

      # 呼入实时指标
      class CallInMetrics < TencentCloud::Common::AbstractModel
        # @param IvrCount: IVR驻留数量
        # @type IvrCount: Integer
        # @param QueueCount: 排队中数量
        # @type QueueCount: Integer
        # @param RingCount: 振铃中数量
        # @type RingCount: Integer
        # @param AcceptCount: 接通中数量
        # @type AcceptCount: Integer
        # @param TransferOuterCount: 客服转接外线中数量
        # @type TransferOuterCount: Integer
        # @param MaxQueueDuration: 最大排队时长
        # @type MaxQueueDuration: Integer
        # @param AvgQueueDuration: 平均排队时长
        # @type AvgQueueDuration: Integer
        # @param MaxRingDuration: 最大振铃时长
        # @type MaxRingDuration: Integer
        # @param AvgRingDuration: 平均振铃时长
        # @type AvgRingDuration: Integer
        # @param MaxAcceptDuration: 最大接通时长
        # @type MaxAcceptDuration: Integer
        # @param AvgAcceptDuration: 平均接通时长
        # @type AvgAcceptDuration: Integer

        attr_accessor :IvrCount, :QueueCount, :RingCount, :AcceptCount, :TransferOuterCount, :MaxQueueDuration, :AvgQueueDuration, :MaxRingDuration, :AvgRingDuration, :MaxAcceptDuration, :AvgAcceptDuration

        def initialize(ivrcount=nil, queuecount=nil, ringcount=nil, acceptcount=nil, transferoutercount=nil, maxqueueduration=nil, avgqueueduration=nil, maxringduration=nil, avgringduration=nil, maxacceptduration=nil, avgacceptduration=nil)
          @IvrCount = ivrcount
          @QueueCount = queuecount
          @RingCount = ringcount
          @AcceptCount = acceptcount
          @TransferOuterCount = transferoutercount
          @MaxQueueDuration = maxqueueduration
          @AvgQueueDuration = avgqueueduration
          @MaxRingDuration = maxringduration
          @AvgRingDuration = avgringduration
          @MaxAcceptDuration = maxacceptduration
          @AvgAcceptDuration = avgacceptduration
        end

        def deserialize(params)
          @IvrCount = params['IvrCount']
          @QueueCount = params['QueueCount']
          @RingCount = params['RingCount']
          @AcceptCount = params['AcceptCount']
          @TransferOuterCount = params['TransferOuterCount']
          @MaxQueueDuration = params['MaxQueueDuration']
          @AvgQueueDuration = params['AvgQueueDuration']
          @MaxRingDuration = params['MaxRingDuration']
          @AvgRingDuration = params['AvgRingDuration']
          @MaxAcceptDuration = params['MaxAcceptDuration']
          @AvgAcceptDuration = params['AvgAcceptDuration']
        end
      end

      # 呼入线路维度相关指标
      class CallInNumberMetrics < TencentCloud::Common::AbstractModel
        # @param Number: 线路号码
        # @type Number: String
        # @param Metrics: 线路相关指标
        # @type Metrics: :class:`Tencentcloud::Ccc.v20200210.models.CallInMetrics`
        # @param SkillGroupMetrics: 所属技能组相关指标
        # @type SkillGroupMetrics: Array

        attr_accessor :Number, :Metrics, :SkillGroupMetrics

        def initialize(number=nil, metrics=nil, skillgroupmetrics=nil)
          @Number = number
          @Metrics = metrics
          @SkillGroupMetrics = skillgroupmetrics
        end

        def deserialize(params)
          @Number = params['Number']
          unless params['Metrics'].nil?
            @Metrics = CallInMetrics.new
            @Metrics.deserialize(params['Metrics'])
          end
          unless params['SkillGroupMetrics'].nil?
            @SkillGroupMetrics = []
            params['SkillGroupMetrics'].each do |i|
              callinskillgroupmetrics_tmp = CallInSkillGroupMetrics.new
              callinskillgroupmetrics_tmp.deserialize(i)
              @SkillGroupMetrics << callinskillgroupmetrics_tmp
            end
          end
        end
      end

      # 呼入技能组相关指标
      class CallInSkillGroupMetrics < TencentCloud::Common::AbstractModel
        # @param SkillGroupId: 技能组ID
        # @type SkillGroupId: Integer
        # @param Metrics: 数据指标
        # @type Metrics: :class:`Tencentcloud::Ccc.v20200210.models.CallInMetrics`
        # @param Name: 技能组名称
        # @type Name: String

        attr_accessor :SkillGroupId, :Metrics, :Name

        def initialize(skillgroupid=nil, metrics=nil, name=nil)
          @SkillGroupId = skillgroupid
          @Metrics = metrics
          @Name = name
        end

        def deserialize(params)
          @SkillGroupId = params['SkillGroupId']
          unless params['Metrics'].nil?
            @Metrics = CallInMetrics.new
            @Metrics.deserialize(params['Metrics'])
          end
          @Name = params['Name']
        end
      end

      # 被叫属性
      class CalleeAttribute < TencentCloud::Common::AbstractModel
        # @param Callee: 被叫号码
        # @type Callee: String
        # @param UUI: 随路数据
        # @type UUI: String
        # @param Variables: 参数
        # @type Variables: Array

        attr_accessor :Callee, :UUI, :Variables

        def initialize(callee=nil, uui=nil, variables=nil)
          @Callee = callee
          @UUI = uui
          @Variables = variables
        end

        def deserialize(params)
          @Callee = params['Callee']
          @UUI = params['UUI']
          unless params['Variables'].nil?
            @Variables = []
            params['Variables'].each do |i|
              variable_tmp = Variable.new
              variable_tmp.deserialize(i)
              @Variables << variable_tmp
            end
          end
        end
      end

      # 运营商白名单号码申请单
      class CarrierPrivilegeNumberApplicant < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 实例Id
        # @type SdkAppId: Integer
        # @param ApplicantId: 申请单Id
        # @type ApplicantId: Integer
        # @param Callers: 主叫号码列表
        # @type Callers: Array
        # @param Callees: 被叫号码列表
        # @type Callees: Array
        # @param Description: 描述
        # @type Description: String
        # @param State: 审批状态:1 待审核、2 通过、3 拒绝
        # @type State: Integer
        # @param CreateTime: 创建时间，unix时间戳(秒)
        # @type CreateTime: Integer
        # @param UpdateTime: 更新时间，unix时间戳(秒)
        # @type UpdateTime: Integer

        attr_accessor :SdkAppId, :ApplicantId, :Callers, :Callees, :Description, :State, :CreateTime, :UpdateTime

        def initialize(sdkappid=nil, applicantid=nil, callers=nil, callees=nil, description=nil, state=nil, createtime=nil, updatetime=nil)
          @SdkAppId = sdkappid
          @ApplicantId = applicantid
          @Callers = callers
          @Callees = callees
          @Description = description
          @State = state
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @ApplicantId = params['ApplicantId']
          @Callers = params['Callers']
          @Callees = params['Callees']
          @Description = params['Description']
          @State = params['State']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 座席登录的终端信息
      class ClientInfo < TencentCloud::Common::AbstractModel
        # @param ClientType: 登录的端类型，"Web"表示web工作台，"WeChatMiniProgram"表示微信小程序
        # @type ClientType: String
        # @param IsConnected: 当前登录的端是否在前台。若登录的端是Web，则该值为true；若登录的端是WeChatMiniProgram，true表示打开着微信小程序，false表示微信小程序退到后台
        # @type IsConnected: Boolean

        attr_accessor :ClientType, :IsConnected

        def initialize(clienttype=nil, isconnected=nil)
          @ClientType = clienttype
          @IsConnected = isconnected
        end

        def deserialize(params)
          @ClientType = params['ClientType']
          @IsConnected = params['IsConnected']
        end
      end

      # 企业资质申请信息
      class CompanyApplyInfo < TencentCloud::Common::AbstractModel
        # @param ApplicantType: 申请人身份，0-公司法定代表人，1-经办人（受法定代表人委托）
        # @type ApplicantType: Integer
        # @param CompanyName: 企业名称
        # @type CompanyName: String
        # @param BusinessId: 统一社会信用代码
        # @type BusinessId: String
        # @param BusinessIdPicUrl: 营业执照扫描件(加盖公章)。(支持jpg、png、gif、jpeg格式的图片，每张图片应大于50K，不超过5MB，模板参见控制台:https://console.cloud.tencent.com/ccc/enterprise/update)
        # @type BusinessIdPicUrl: String
        # @param CorporationName: 法定代表人名称
        # @type CorporationName: String
        # @param CorporationId: 法定代表人身份证号码
        # @type CorporationId: String
        # @param CorporationIdPicUrl: 法定代表人身份证正反面扫描件。(支持jpg、png、gif、jpeg格式的图片，每张图片应大于50K，不超过5MB，模板参见控制台:https://console.cloud.tencent.com/ccc/enterprise/update)
        # @type CorporationIdPicUrl: String
        # @param NetworkCommitmentPicUrl: 安全合规使用承诺书。(支持jpg、png、gif、jpeg格式的图片，每张图片应大于50K，不超过5MB，模板参见控制台:https://console.cloud.tencent.com/ccc/enterprise/update)
        # @type NetworkCommitmentPicUrl: String
        # @param IsEqualTencentCloud: 是否与腾讯云账号的资质一致,0-不一致,1-一致
        # @type IsEqualTencentCloud: Integer
        # @param CorporationMobile: 法定代表人手机号
        # @type CorporationMobile: String
        # @param CorporationMobilePicUrl: 法定代表人手机号码实名认证。(支持jpg、png、gif、jpeg格式的图片，每张图片应大于50K，不超过5MB，模板参见控制台:https://console.cloud.tencent.com/ccc/enterprise/update)
        # @type CorporationMobilePicUrl: String
        # @param UseDescribeFileUrl: 通话话术。(支持doc、docx格式的文档不超过50MB，模板参见控制台:https://console.cloud.tencent.com/ccc/enterprise/update)
        # @type UseDescribeFileUrl: String
        # @param CompanyAuthLetterPicUrl: 公司授权函。(支持jpg、png、gif、jpeg格式的图片，每张图片应大于50K，不超过5MB，模板参见控制台:https://console.cloud.tencent.com/ccc/enterprise/update)
        # @type CompanyAuthLetterPicUrl: String
        # @param AcceptPicUrl: 电话受理单。(支持jpg、png、gif、jpeg格式的图片，每张图片应大于50K，不超过5MB，模板参见控制台:https://console.cloud.tencent.com/ccc/enterprise/update)
        # @type AcceptPicUrl: String
        # @param CorporationHoldingOnIdPicUrl: 法定代表人手持身份证照，申请人类型为法定代表人时必填。(支持jpg、png、gif、jpeg格式的图片，每张图片应大于50K，不超过5MB，模板参见控制台:https://console.cloud.tencent.com/ccc/enterprise/update)
        # @type CorporationHoldingOnIdPicUrl: String
        # @param OperatorName: 经办人名称，申请人类型为经办人时必填。
        # @type OperatorName: String
        # @param OperatorId: 经办人证件号码，申请人类型为经办人时必填。
        # @type OperatorId: String
        # @param OperatorIdPicUrl: 经办人身份证正反面扫描件，申请人类型为经办人时必填。(支持jpg、png、gif、jpeg格式的图片，每张图片应大于50K，不超过5MB，模板参见控制台:https://console.cloud.tencent.com/ccc/enterprise/update)
        # @type OperatorIdPicUrl: String
        # @param OperatorHoldingOnIdPicUrl: 经办人手持身份证照，申请人类型为经办人时必填。(支持jpg、png、gif、jpeg格式的图片，每张图片应大于50K，不超过5MB，模板参见控制台:https://console.cloud.tencent.com/ccc/enterprise/update)
        # @type OperatorHoldingOnIdPicUrl: String
        # @param CommissionPicUrl: 委托授权书，申请人类型为经办人时必填。(支持jpg、png、gif、jpeg格式的图片，每张图片应大于50K，不超过5MB，模板参见控制台:https://console.cloud.tencent.com/ccc/enterprise/update)
        # @type CommissionPicUrl: String
        # @param OperatorMobile: 经办人手机号，申请人类型为经办人时必填。
        # @type OperatorMobile: String
        # @param OperatorEmail: 经办人邮箱，申请人类型为经办人时必填。
        # @type OperatorEmail: String
        # @param OperatorMobilePicUrl: 经办人手机号码实名认证，申请人类型为经办人时必填。(支持jpg、png、gif、jpeg格式的图片，每张图片应大于50K，不超过5MB，模板参见控制台:https://console.cloud.tencent.com/ccc/enterprise/update)
        # @type OperatorMobilePicUrl: String

        attr_accessor :ApplicantType, :CompanyName, :BusinessId, :BusinessIdPicUrl, :CorporationName, :CorporationId, :CorporationIdPicUrl, :NetworkCommitmentPicUrl, :IsEqualTencentCloud, :CorporationMobile, :CorporationMobilePicUrl, :UseDescribeFileUrl, :CompanyAuthLetterPicUrl, :AcceptPicUrl, :CorporationHoldingOnIdPicUrl, :OperatorName, :OperatorId, :OperatorIdPicUrl, :OperatorHoldingOnIdPicUrl, :CommissionPicUrl, :OperatorMobile, :OperatorEmail, :OperatorMobilePicUrl

        def initialize(applicanttype=nil, companyname=nil, businessid=nil, businessidpicurl=nil, corporationname=nil, corporationid=nil, corporationidpicurl=nil, networkcommitmentpicurl=nil, isequaltencentcloud=nil, corporationmobile=nil, corporationmobilepicurl=nil, usedescribefileurl=nil, companyauthletterpicurl=nil, acceptpicurl=nil, corporationholdingonidpicurl=nil, operatorname=nil, operatorid=nil, operatoridpicurl=nil, operatorholdingonidpicurl=nil, commissionpicurl=nil, operatormobile=nil, operatoremail=nil, operatormobilepicurl=nil)
          @ApplicantType = applicanttype
          @CompanyName = companyname
          @BusinessId = businessid
          @BusinessIdPicUrl = businessidpicurl
          @CorporationName = corporationname
          @CorporationId = corporationid
          @CorporationIdPicUrl = corporationidpicurl
          @NetworkCommitmentPicUrl = networkcommitmentpicurl
          @IsEqualTencentCloud = isequaltencentcloud
          @CorporationMobile = corporationmobile
          @CorporationMobilePicUrl = corporationmobilepicurl
          @UseDescribeFileUrl = usedescribefileurl
          @CompanyAuthLetterPicUrl = companyauthletterpicurl
          @AcceptPicUrl = acceptpicurl
          @CorporationHoldingOnIdPicUrl = corporationholdingonidpicurl
          @OperatorName = operatorname
          @OperatorId = operatorid
          @OperatorIdPicUrl = operatoridpicurl
          @OperatorHoldingOnIdPicUrl = operatorholdingonidpicurl
          @CommissionPicUrl = commissionpicurl
          @OperatorMobile = operatormobile
          @OperatorEmail = operatoremail
          @OperatorMobilePicUrl = operatormobilepicurl
        end

        def deserialize(params)
          @ApplicantType = params['ApplicantType']
          @CompanyName = params['CompanyName']
          @BusinessId = params['BusinessId']
          @BusinessIdPicUrl = params['BusinessIdPicUrl']
          @CorporationName = params['CorporationName']
          @CorporationId = params['CorporationId']
          @CorporationIdPicUrl = params['CorporationIdPicUrl']
          @NetworkCommitmentPicUrl = params['NetworkCommitmentPicUrl']
          @IsEqualTencentCloud = params['IsEqualTencentCloud']
          @CorporationMobile = params['CorporationMobile']
          @CorporationMobilePicUrl = params['CorporationMobilePicUrl']
          @UseDescribeFileUrl = params['UseDescribeFileUrl']
          @CompanyAuthLetterPicUrl = params['CompanyAuthLetterPicUrl']
          @AcceptPicUrl = params['AcceptPicUrl']
          @CorporationHoldingOnIdPicUrl = params['CorporationHoldingOnIdPicUrl']
          @OperatorName = params['OperatorName']
          @OperatorId = params['OperatorId']
          @OperatorIdPicUrl = params['OperatorIdPicUrl']
          @OperatorHoldingOnIdPicUrl = params['OperatorHoldingOnIdPicUrl']
          @CommissionPicUrl = params['CommissionPicUrl']
          @OperatorMobile = params['OperatorMobile']
          @OperatorEmail = params['OperatorEmail']
          @OperatorMobilePicUrl = params['OperatorMobilePicUrl']
        end
      end

      # 公司资质审核状态信息
      class CompanyStateInfo < TencentCloud::Common::AbstractModel
        # @param Id: 申请单ID
        # @type Id: Integer
        # @param CompanyName: 公司名称
        # @type CompanyName: String
        # @param CreateTime: 创建时间
        # @type CreateTime: Integer
        # @param CheckTime: 审核时间
        # @type CheckTime: Integer
        # @param CheckMsg: 审核备注
        # @type CheckMsg: String
        # @param State: 审核状态，1-待审核，2-审核通过，3-驳回
        # @type State: Integer
        # @param BusinessId: 公司统一社会信用代码
        # @type BusinessId: String
        # @param ModifyTime: 修改时间
        # @type ModifyTime: Integer
        # @param ContractNo: 合同编号
        # @type ContractNo: String

        attr_accessor :Id, :CompanyName, :CreateTime, :CheckTime, :CheckMsg, :State, :BusinessId, :ModifyTime, :ContractNo

        def initialize(id=nil, companyname=nil, createtime=nil, checktime=nil, checkmsg=nil, state=nil, businessid=nil, modifytime=nil, contractno=nil)
          @Id = id
          @CompanyName = companyname
          @CreateTime = createtime
          @CheckTime = checktime
          @CheckMsg = checkmsg
          @State = state
          @BusinessId = businessid
          @ModifyTime = modifytime
          @ContractNo = contractno
        end

        def deserialize(params)
          @Id = params['Id']
          @CompanyName = params['CompanyName']
          @CreateTime = params['CreateTime']
          @CheckTime = params['CheckTime']
          @CheckMsg = params['CheckMsg']
          @State = params['State']
          @BusinessId = params['BusinessId']
          @ModifyTime = params['ModifyTime']
          @ContractNo = params['ContractNo']
        end
      end

      # ControlAIConversation请求参数结构体
      class ControlAIConversationRequest < TencentCloud::Common::AbstractModel
        # @param SessionId: 会话 ID
        # @type SessionId: String
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param Command: 控制命令，目前支持命令如下：

        # - ServerPushText，服务端发送文本给AI机器人，AI机器人会播报该文本
        # - InvokeLLM，服务端发送文本给大模型，触发对话
        # @type Command: String
        # @param ServerPushText: 服务端发送播报文本命令，当Command为ServerPushText时必填
        # @type ServerPushText: :class:`Tencentcloud::Ccc.v20200210.models.ServerPushText`
        # @param InvokeLLM: 服务端发送命令主动请求大模型,当Command为InvokeLLM时会把content请求到大模型,头部增加X-Invoke-LLM="1"
        # @type InvokeLLM: :class:`Tencentcloud::Ccc.v20200210.models.InvokeLLM`

        attr_accessor :SessionId, :SdkAppId, :Command, :ServerPushText, :InvokeLLM

        def initialize(sessionid=nil, sdkappid=nil, command=nil, serverpushtext=nil, invokellm=nil)
          @SessionId = sessionid
          @SdkAppId = sdkappid
          @Command = command
          @ServerPushText = serverpushtext
          @InvokeLLM = invokellm
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @SdkAppId = params['SdkAppId']
          @Command = params['Command']
          unless params['ServerPushText'].nil?
            @ServerPushText = ServerPushText.new
            @ServerPushText.deserialize(params['ServerPushText'])
          end
          unless params['InvokeLLM'].nil?
            @InvokeLLM = InvokeLLM.new
            @InvokeLLM.deserialize(params['InvokeLLM'])
          end
        end
      end

      # ControlAIConversation返回参数结构体
      class ControlAIConversationResponse < TencentCloud::Common::AbstractModel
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

      # CreateAIAgentCall请求参数结构体
      class CreateAIAgentCallRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: <p>应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc</p>
        # @type SdkAppId: Integer
        # @param AIAgentId: <p>AI智能体ID</p>
        # @type AIAgentId: Integer
        # @param Callee: <p>被叫号码</p>
        # @type Callee: String
        # @param Callers: <p>主叫号码列表</p>
        # @type Callers: Array
        # @param PromptVariables: <p>提示词变量</p>
        # @type PromptVariables: Array
        # @param Variables: <p>通用变量： <p>提示词变量</p> <p>欢迎语变量</p> <p> 欢迎语延迟播放(秒级)：welcome-message-delay</p>  <p> dify变量</p>  </p><ol><li>dify-inputs-xxx 为dify的inputs变量</li><li>dify-inputs-user 为dify的user值</li><li>dify-inputs-conversation_id 为dify的conversation_id值</li></ol>
        # @type Variables: Array
        # @param MaxRingTimeoutSecond: <p>最大振铃时长，达到时长阈值自动挂断。 仅自携号码支持当前参数</p>
        # @type MaxRingTimeoutSecond: Integer
        # @param AcquireTimeoutSecond: <p>智能体并发不足时，排队等待超时时间，单位秒</p><p>取值范围：[0, 5]</p><p>默认值：5</p>
        # @type AcquireTimeoutSecond: Integer

        attr_accessor :SdkAppId, :AIAgentId, :Callee, :Callers, :PromptVariables, :Variables, :MaxRingTimeoutSecond, :AcquireTimeoutSecond
        extend Gem::Deprecate
        deprecate :PromptVariables, :none, 2026, 11
        deprecate :PromptVariables=, :none, 2026, 11

        def initialize(sdkappid=nil, aiagentid=nil, callee=nil, callers=nil, promptvariables=nil, variables=nil, maxringtimeoutsecond=nil, acquiretimeoutsecond=nil)
          @SdkAppId = sdkappid
          @AIAgentId = aiagentid
          @Callee = callee
          @Callers = callers
          @PromptVariables = promptvariables
          @Variables = variables
          @MaxRingTimeoutSecond = maxringtimeoutsecond
          @AcquireTimeoutSecond = acquiretimeoutsecond
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @AIAgentId = params['AIAgentId']
          @Callee = params['Callee']
          @Callers = params['Callers']
          unless params['PromptVariables'].nil?
            @PromptVariables = []
            params['PromptVariables'].each do |i|
              variable_tmp = Variable.new
              variable_tmp.deserialize(i)
              @PromptVariables << variable_tmp
            end
          end
          unless params['Variables'].nil?
            @Variables = []
            params['Variables'].each do |i|
              variable_tmp = Variable.new
              variable_tmp.deserialize(i)
              @Variables << variable_tmp
            end
          end
          @MaxRingTimeoutSecond = params['MaxRingTimeoutSecond']
          @AcquireTimeoutSecond = params['AcquireTimeoutSecond']
        end
      end

      # CreateAIAgentCall返回参数结构体
      class CreateAIAgentCallResponse < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>新创建的会话 ID</p>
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

      # CreateAICall请求参数结构体
      class CreateAICallRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: <p>应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc</p>
        # @type SdkAppId: Integer
        # @param Callee: <p>被叫号码</p>
        # @type Callee: String
        # @param LLMType: <p>模型接口协议类型，目前兼容四种协议类型：</p><ul><li>OpenAI协议(包括GPT、混元、DeepSeek等)：&quot;openai&quot;</li><li>Azure协议：&quot;azure&quot;</li><li>Minimax协议：&quot;minimax&quot;</li><li>Dify协议: &quot;dify&quot;</li></ul>
        # @type LLMType: String
        # @param APIKey: <p>模型API密钥，获取鉴权信息方式请参见各模型官网</p><ul><li><p>OpenAI协议：<a href="https://help.openai.com/en/articles/4936850-where-do-i-find-my-openai-api-key">GPT</a>，<a href="https://cloud.tencent.com/document/product/1729/111008">混元</a>，<a href="https://api-docs.deepseek.com/zh-cn/">DeepSeek</a>；</p></li><li><p>Azure协议：<a href="https://learn.microsoft.com/en-us/azure/ai-services/openai/chatgpt-quickstart?tabs=command-line%2Ctypescript%2Cpython-new&amp;pivots=programming-language-studio#key-settings">Azure GPT</a>；</p></li><li><p>Minimax：<a href="https://platform.minimaxi.com/document/Fast%20access?key=66701cf51d57f38758d581b2">Minimax</a></p></li></ul>
        # @type APIKey: String
        # @param APIUrl: <p>模型接口地址</p><ul><li><p>OpenAI协议<br>GPT：&quot;https://api.openai.com/v1/&quot;<br>混元：&quot;https://api.hunyuan.cloud.tencent.com/v1&quot;<br>Deepseek：&quot;https://api.deepseek.com/v1&quot;</p></li><li><p>Azure协议<br>&quot;https://{your-resource-name}.openai.azure.com?api-version={api-version}&quot;</p></li><li><p>Minimax协议<br>&quot;https://api.minimax.chat/v1&quot;</p></li></ul>
        # @type APIUrl: String
        # @param SystemPrompt: <p>用于设定AI人设、说话规则、任务等的全局提示词。示例：## 人设您是人民医院友善、和蔼的随访医生李医生，正在给患者小明的家长打电话，原因是医院要求小明2024-08-08回院复查手术恢复情况，但小明没有来。您需要按照任务流程对小明家长进行电话随访调查。## 要求简洁回复：使用简练语言，每次最多询问一个问题，不要在一个回复中询问多个问题。富有变化：尽量使表达富有变化，表达机械重复。自然亲切：使用日常语言，尽量显得专业并亲切。提到时间时使用口语表述，如下周三、6月18日。积极主动：尝试引导对话，每个回复通常以问题或下一步建议来结尾。询问清楚：如果对方部分回答了您的问题，或者回答很模糊，请通过追问来确保回答的完整明确。遵循任务：当对方的回答偏离了您的任务时，及时引导对方回到任务中。不要从头开始重复，从偏离的地方继续询问。诚实可靠：对于客户的提问，如果不确定请务必不要编造，礼貌告知对方不清楚。不要捏造患者未提及的症状史、用药史、治疗史。其他注意点：避免提到病情恶化、恢复不理想或疾病名称等使用会使患者感到紧张的表述。不要问患者已经直接或间接回答过的问题，例如患者已经说没有不适症状，那就不要再问手术部位是否有红肿疼痛症状的问题。##任务： 1.自我介绍您是人民医院负责随访的李医生，并说明致电的目的。2.询问被叫方是否是小明家长。 - 如果不是小明家长，请礼貌表达歉意，并使用 call_end 挂断电话。- 如果小明家长没空，请礼貌告诉对方稍后会重新致电，并使用 end_call 挂断电话。3.询问小明出院后水肿情况如何，较出院时是否有变化。- 如果水肿变严重，直接跳转步骤7。4.询问出院后是否给小朋友量过体温，是否出现过发烧情况。- 如果没有量过体温，请礼貌告诉家长出院后三个月内需要每天观察体温。- 如果出现过发烧，请直接跳转步骤7。5.询问出院后是否给小朋友按时服药。- 如果没有按时服药，请友善提醒家长严格按医嘱服用药物，避免影响手术效果。6.询问小朋友在饮食上是否做到低盐低脂，适量吃优质蛋白如鸡蛋、牛奶、瘦肉等。- 如果没有做到，请友善提醒家长低盐低脂和优质蛋白有助小朋友尽快恢复。7.告知家长医生要求6月18日回院复查，但没看到有相关复诊记录。提醒家长尽快前往医院体检复查血化验、尿常规。8.询问家长是否有问题需要咨询，如果没有请礼貌道别并用call_end挂断电话。</p>
        # @type SystemPrompt: String
        # @param Model: <p>模型名称，如</p><ul><li><p>OpenAI协议<br>&quot;gpt-4o-mini&quot;,&quot;gpt-4o&quot;，&quot;hunyuan-standard&quot;, &quot;hunyuan-turbo&quot;，&quot;deepseek-chat&quot;；</p></li><li><p>Azure协议<br>&quot;gpt-4o-mini&quot;, &quot;gpt-4o&quot;；</p></li><li><p>Minmax协议<br>&quot;deepseek-chat&quot;.</p></li></ul>
        # @type Model: String
        # @param VoiceType: <p>默认提供以下音色参数值可选择，如需自定义音色VoiceType请留空并在参数CustomTTSConfig中配置</p><p>汉语：<br>ZhiMei：智美，客服女声<br>ZhiXi： 智希 通用女声<br>ZhiQi：智琪 客服女声<br>ZhiTian：智甜 女童声<br>AiXiaoJing：爱小静 对话女声</p><p>英语:<br>WeRose：英文女声<br>Monika：英文女声</p><p>日语：<br>Nanami</p><p>韩语：<br>SunHi</p><p>印度尼西亚语(印度尼西亚)：<br>Gadis</p><p>马来语（马来西亚）:<br>Yasmin</p><p> 泰米尔语（马来西亚）:<br>Kani</p><p>泰语（泰国）:<br>Achara</p><p>越南语(越南):<br>HoaiMy</p>
        # @type VoiceType: String
        # @param Callers: <p>主叫号码列表</p>
        # @type Callers: Array
        # @param WelcomeMessage: <p>用于设定AI座席欢迎语。</p>
        # @type WelcomeMessage: String
        # @param WelcomeType: <p>0：使用welcomeMessage(为空时，被叫先说话；不为空时，机器人先说话)<br>1:   使用ai根据prompt自动生成welcomeMessage并先说话</p>
        # @type WelcomeType: Integer
        # @param WelcomeMessagePriority: <p>0: 默认可打断， 2：高优先不可打断</p>
        # @type WelcomeMessagePriority: Integer
        # @param MaxDuration: <p>最大等待时长(毫秒)，默认60秒，超过这个时间用户没说话，自动挂断</p>
        # @type MaxDuration: Integer
        # @param Languages: <p>语音识别支持的语言, 默认是&quot;zh&quot; 中文,<br>填写数组,最长4个语言，第一个语言为主要识别语言，后面为可选语言，<br>注意:主要语言为中国方言时，可选语言无效<br>目前全量支持的语言如下，等号左面是语言英文名，右面是Language字段需要填写的值，该值遵循ISO639：</p><ol><li>Chinese = &quot;zh&quot; # 中文</li><li>Chinese_TW = &quot;zh-TW&quot; # 中国台湾</li><li>Chinese_DIALECT = &quot;zh-dialect&quot; # 中国方言</li><li>English = &quot;en&quot; # 英语</li><li>Vietnamese = &quot;vi&quot; # 越南语</li><li>Japanese = &quot;ja&quot; # 日语</li><li>Korean = &quot;ko&quot; # 汉语</li><li>Indonesia = &quot;id&quot; # 印度尼西亚语</li><li>Thai = &quot;th&quot; # 泰语</li><li>Portuguese = &quot;pt&quot; # 葡萄牙语</li><li>Turkish = &quot;tr&quot; # 土耳其语</li><li>Arabic = &quot;ar&quot; # 阿拉伯语</li><li>Spanish = &quot;es&quot; # 西班牙语</li><li>Hindi = &quot;hi&quot; # 印地语</li><li>French = &quot;fr&quot; # 法语</li><li>Malay = &quot;ms&quot; # 马来语</li><li>Filipino = &quot;fil&quot; # 菲律宾语</li><li>German = &quot;de&quot; # 德语</li><li>Italian = &quot;it&quot; # 意大利语</li><li>Russian = &quot;ru&quot; # 俄语</li></ol>
        # @type Languages: Array
        # @param InterruptMode: <p>打断AI说话模式，默认为0，0表示自动打断，1表示不打断。</p>
        # @type InterruptMode: Integer
        # @param InterruptSpeechDuration: <p>InterruptMode为0时使用，单位为毫秒，默认为500ms。表示服务端检测到持续InterruptSpeechDuration毫秒的人声则进行打断。</p>
        # @type InterruptSpeechDuration: Integer
        # @param EndFunctionEnable: <p>模型是否支持(或者开启)call_end function calling</p>
        # @type EndFunctionEnable: Boolean
        # @param EndFunctionDesc: <p>EndFunctionEnable为true时生效；call_end function calling的desc，默认为 &quot;End the call when user has to leave (like says bye) or you are instructed to do so.&quot;</p>
        # @type EndFunctionDesc: String
        # @param TransferFunctionEnable: <p>模型是否支持(或者开启)transfer_to_human function calling</p>
        # @type TransferFunctionEnable: Boolean
        # @param TransferItems: <p>TransferFunctionEnable为true的时候生效: 转人工配置</p>
        # @type TransferItems: Array
        # @param TransferToAgentEnable: <p>模型是否支持(或者开启)转智能体function calling</p>
        # @type TransferToAgentEnable: Boolean
        # @param TransferToAgentItems: <p>TransferToAgentEnable为true的时候生效: 转智能体配置</p>
        # @type TransferToAgentItems: Array
        # @param NotifyDuration: <p>用户多久没说话提示时长,最小10秒,默认10秒</p>
        # @type NotifyDuration: Integer
        # @param NotifyMessage: <p>用户NotifyDuration没说话，AI提示的语句，默认是&quot;抱歉，我没听清。您可以重复下吗？&quot;</p>
        # @type NotifyMessage: String
        # @param NotifyMaxCount: <p>最大触发AI提示音次数，默认为不限制</p>
        # @type NotifyMaxCount: Integer
        # @param CustomTTSConfig: <p>和VoiceType字段需要选填一个，这里是使用自己自定义的TTS，VoiceType是系统内置的一些音色</p><ul><li>Tencent TTS<br>配置请参考<a href="https://cloud.tencent.com/document/product/1073/92668#55924b56-1a73-4663-a7a1-a8dd82d6e823" target="_blank">腾讯云TTS文档链接</a></li></ul><div class="v-md-pre-wrapper copy-code-mode v-md-pre-wrapper- extra-class"><pre class="v-md-prism-"><code>{        "TTSType": "tencent", // String TTS类型, 目前支持"tencent" 和 “minixmax”， 其他的厂商支持中     u2003 "AppId": "您的应用ID", // String 必填     u2003 "SecretId": "您的密钥ID", // String 必填     u2003 "SecretKey":  "您的密钥Key", // String 必填     u2003 "VoiceType": 101001, // Integer  必填，音色 ID，包括标准音色与精品音色，精品音色拟真度更高，价格不同于标准音色，请参见语音合成计费概述。完整的音色 ID 列表请参见语音合成音色列表。     u2003 "Speed": 1.25, // Integer 非必填，语速，范围：[-2，6]，分别对应不同语速： -2: 代表0.6倍 -1: 代表0.8倍 0: 代表1.0倍（默认） 1: 代表1.2倍 2: 代表1.5倍  6: 代表2.5倍  如果需要更细化的语速，可以保留小数点后 2 位，例如0.5/1.25/2.81等。 参数值与实际语速转换，可参考 语速转换     u2003 "Volume": 5, // Integer 非必填，音量大小，范围：[0，10]，分别对应11个等级的音量，默认值为0，代表正常音量。     u2003 "PrimaryLanguage": 1, // Integer 可选 主要语言 1-中文（默认） 2-英文 3-日文       "FastVoiceType": "xxxx"   //  可选参数， 快速声音复刻的参数  u2003}</code></pre> </div><ul><li>Minimax TTS<br>配置请参考<a href="https://platform.minimaxi.com/document/T2A%20V2?key=66719005a427f0c8a5701643" target="_blank"> Minimax TTS 文档链接</a>。注意 Minimax TTS 存在频率限制，超频可能会导致回答卡顿，<a href="https://platform.minimaxi.com/document/Rate%20limits?key=66b19417290299a26b234572" target="_blank">Minimax TTS频率限制相关文档链接</a>。</li></ul><div class="v-md-pre-wrapper copy-code-mode v-md-pre-wrapper- extra-class"><pre class="v-md-prism-"><code>{        "TTSType": "minimax",  // String TTS类型,         "Model": "speech-01-turbo",        "APIUrl": "https://api.minimax.chat/v1/t2a_v2",        "APIKey": "eyxxxx",        "GroupId": "181000000000000",        "VoiceType":"female-tianmei",        "Speed": 1.2}</code></pre></div><ul><li>火山 TTS</li></ul><p>配置音色类型参考<a href="https://www.volcengine.com/docs/6561/162929" target="_blank">火山TTS文档链接</a><br>语音合成音色列表–语音技术-火山引擎<br>大模型语音合成音色列表–语音技术-火山引擎</p><div class="v-md-pre-wrapper copy-code-mode v-md-pre-wrapper- extra-class"><pre class="v-md-prism-"><code>{    "TTSType": "volcengine",  // 必填：String TTS类型    "AppId" : "xxxxxxxx",   // 必填：String 火山引擎分配的Appid    "Token" : "TY9d4sQXHxxxxxxx", // 必填： String类型 火山引擎的访问token    "Speed" : 1.0,            // 可选参数 语速，默认为1.0    "Volume": 1.0,            // 可选参数， 音量大小， 默认为1.0    "Cluster" : "volcano_tts", // 可选参数，业务集群, 默认是 volcano_tts    "VoiceType" : "zh_male_aojiaobazong_moon_bigtts"   // 音色类型， 默认为大模型语音合成的音色。 如果使用普通语音合成，则需要填写对应的音色类型。 音色类型填写错误会导致没有声音。}</code></pre></div><ul><li>Azure TTS<br>配置请参考<a href="https://docs.azure.cn/zh-cn/ai-services/speech-service/speech-synthesis-markup-voice" target="_blank">AzureTTS文档链接</a></li></ul><div class="v-md-pre-wrapper copy-code-mode v-md-pre-wrapper- extra-class"><pre class="v-md-prism-"><code>{    "TTSType": "azure", // 必填：String TTS类型    "SubscriptionKey": "xxxxxxxx", // 必填：String 订阅的Key    "Region": "chinanorth3",  // 必填：String 订阅的地区    "VoiceName": "zh-CN-XiaoxiaoNeural", // 必填：String 音色名必填    "Language": "zh-CN", // 必填：String 合成的语言      "Rate": 1 // 选填：float 语速  0.5～2 默认为 1}</code></pre></div><ul><li>自定义TTS</li></ul><p>具体协议规范请参考<a href="https://doc.weixin.qq.com/doc/w3_ANQAiAbdAFwHILbJBmtSqSbV1WZ3L?scode=AJEAIQdfAAo5a1xajYANQAiAbdAFw" target="_blank">腾讯文档</a></p><div class="v-md-pre-wrapper copy-code-mode v-md-pre-wrapper- extra-class"><pre class="v-md-prism-"><code>{  "TTSType": "custom", // String 必填  "APIKey": "ApiKey", // String 必填 用来鉴权  "APIUrl": "http://0.0.0.0:8080/stream-audio" // String，必填，TTS API URL  "AudioFormat": "wav", // String, 非必填，期望输出的音频格式，如mp3， ogg_opus，pcm，wav，默认为 wav，目前只支持pcm和wav，  "SampleRate": 16000,  // Integer，非必填，音频采样率，默认为16000(16k)，推荐值为16000  "AudioChannel": 1,    // Integer，非必填，音频通道数，取值：1 或 2  默认为1  }</code></pre></div>
        # @type CustomTTSConfig: String
        # @param PromptVariables: <p>提示词变量</p>
        # @type PromptVariables: Array
        # @param VadSilenceTime: <p>语音识别vad的时间，范围为240-2000，默认为1000，单位为ms。更小的值会让语音识别分句更快。</p>
        # @type VadSilenceTime: Integer
        # @param ExtractConfig: <p>通话内容提取配置</p>
        # @type ExtractConfig: Array
        # @param Temperature: <p>模型温度控制</p>
        # @type Temperature: Float
        # @param Variables: <p>通用变量： <p>提示词变量</p> <p>欢迎语变量</p> <p> 欢迎语延迟播放(秒级)：welcome-message-delay</p>  <p> dify变量</p>  </p><ol><li>dify-inputs-xxx 为dify的inputs变量</li><li>dify-inputs-user 为dify的user值</li><li>dify-inputs-conversation_id 为dify的conversation_id值</li></ol>
        # @type Variables: Array
        # @param TopP: <p>模型topP</p>
        # @type TopP: Float
        # @param VadLevel: <p>vad的远场人声抑制能力（不会对asr识别效果造成影响），范围为[0, 3]，默认为0。推荐设置为2，有较好的远场人声抑制能力。</p>
        # @type VadLevel: Integer
        # @param ToneWord: <p>衔接语</p>
        # @type ToneWord: :class:`Tencentcloud::Ccc.v20200210.models.ToneWordInfo`
        # @param EnableComplianceAudio: <p>合规提示音，<br>该参数传true（默认）表示通话开始播放摩斯码，提示对话内容为 AI 生成。<br>该参数传false表示关闭合规提示音。该参数传false则代表您知晓并同意以下协议：<br>我方充分知悉和理解，根据<a href="https://www.cac.gov.cn/2016-11/07/c_1119867116.htm">《网络安全法》</a><a href="https://www.gov.cn/zhengce/zhengceku/2022-12/12/content_5731431.htm">《互联网信息服务深度合成管理规定》</a><a href="https://www.gov.cn/zhengce/zhengceku/202307/content_6891752.htm">《生成式人工智能服务管理暂行办法》</a><a href="https://www.gov.cn/zhengce/zhengceku/202503/content_7014286.htm">《人工智能生成合成内容标识办法》</a>的法律法规的规定，对人工智能生成合成内容应当添加显式标识和隐式标识。我方基于业务需求，请腾讯云对生成合成内容不添加显式标识，我方承诺合法合规使用生成合成内容，避免造成混淆、误认；如果使用生成合成内容对公众提供服务的，或通过网络传播的，我方将自觉主动添加符合法律规定和国家标准要求的显式标识，承担人工智能生成合成内容标识的法律义务。我方未能恰当、合理地履行人工智能内容标识义务造成不良后果的，或遭受主管部门责罚的，相关责任由我方完全承担。</p>
        # @type EnableComplianceAudio: Boolean
        # @param EnableVoicemailDetection: <p>是否开启语音信箱识别</p>
        # @type EnableVoicemailDetection: Boolean
        # @param VoicemailAction: <p>识别到对端为语音信箱时的行为，当EnableVoicemailDetection为True时生效<br>0: 挂断电话（默认）</p>
        # @type VoicemailAction: Integer
        # @param LLMExtraBody: <p>大模型拓展参数， 格式为json字符串</p>
        # @type LLMExtraBody: String
        # @param MaxCallDurationMs: <p>最大通话时长， 默认不限制。单位毫秒(ms)</p>
        # @type MaxCallDurationMs: Integer
        # @param MaxRingTimeoutSecond: <p>最大振铃时长，达到时长阈值自动挂断。 <strong>仅自携号码支持当前参数</strong></p>
        # @type MaxRingTimeoutSecond: Integer
        # @param AmbientSoundType: <p>环境音场景，没有的话不填。<br>coffee_shops：咖啡店氛围，背景中有人聊天<br>busy_office：客服中心</p>
        # @type AmbientSoundType: String
        # @param AmbientSoundVolume: <p>环境音音量。如果AmbientSoundType 为空，该字段不填。取值的范围是 [0,2]。值越低，环境音越小；值越高，环境音越响亮。如果未设置，则使用默认值 1。</p>
        # @type AmbientSoundVolume: Float
        # @param AcquireTimeoutSecond: <p>智能体并发不足时，排队等待超时时间，单位秒</p><p>取值范围：[0, 5]</p><p>默认值：5</p>
        # @type AcquireTimeoutSecond: Integer
        # @param CustomSTTConfig: <p>自定义STT配置，请联系产品/开发后使用</p>
        # @type CustomSTTConfig: String

        attr_accessor :SdkAppId, :Callee, :LLMType, :APIKey, :APIUrl, :SystemPrompt, :Model, :VoiceType, :Callers, :WelcomeMessage, :WelcomeType, :WelcomeMessagePriority, :MaxDuration, :Languages, :InterruptMode, :InterruptSpeechDuration, :EndFunctionEnable, :EndFunctionDesc, :TransferFunctionEnable, :TransferItems, :TransferToAgentEnable, :TransferToAgentItems, :NotifyDuration, :NotifyMessage, :NotifyMaxCount, :CustomTTSConfig, :PromptVariables, :VadSilenceTime, :ExtractConfig, :Temperature, :Variables, :TopP, :VadLevel, :ToneWord, :EnableComplianceAudio, :EnableVoicemailDetection, :VoicemailAction, :LLMExtraBody, :MaxCallDurationMs, :MaxRingTimeoutSecond, :AmbientSoundType, :AmbientSoundVolume, :AcquireTimeoutSecond, :CustomSTTConfig
        extend Gem::Deprecate
        deprecate :PromptVariables, :none, 2026, 11
        deprecate :PromptVariables=, :none, 2026, 11

        def initialize(sdkappid=nil, callee=nil, llmtype=nil, apikey=nil, apiurl=nil, systemprompt=nil, model=nil, voicetype=nil, callers=nil, welcomemessage=nil, welcometype=nil, welcomemessagepriority=nil, maxduration=nil, languages=nil, interruptmode=nil, interruptspeechduration=nil, endfunctionenable=nil, endfunctiondesc=nil, transferfunctionenable=nil, transferitems=nil, transfertoagentenable=nil, transfertoagentitems=nil, notifyduration=nil, notifymessage=nil, notifymaxcount=nil, customttsconfig=nil, promptvariables=nil, vadsilencetime=nil, extractconfig=nil, temperature=nil, variables=nil, topp=nil, vadlevel=nil, toneword=nil, enablecomplianceaudio=nil, enablevoicemaildetection=nil, voicemailaction=nil, llmextrabody=nil, maxcalldurationms=nil, maxringtimeoutsecond=nil, ambientsoundtype=nil, ambientsoundvolume=nil, acquiretimeoutsecond=nil, customsttconfig=nil)
          @SdkAppId = sdkappid
          @Callee = callee
          @LLMType = llmtype
          @APIKey = apikey
          @APIUrl = apiurl
          @SystemPrompt = systemprompt
          @Model = model
          @VoiceType = voicetype
          @Callers = callers
          @WelcomeMessage = welcomemessage
          @WelcomeType = welcometype
          @WelcomeMessagePriority = welcomemessagepriority
          @MaxDuration = maxduration
          @Languages = languages
          @InterruptMode = interruptmode
          @InterruptSpeechDuration = interruptspeechduration
          @EndFunctionEnable = endfunctionenable
          @EndFunctionDesc = endfunctiondesc
          @TransferFunctionEnable = transferfunctionenable
          @TransferItems = transferitems
          @TransferToAgentEnable = transfertoagentenable
          @TransferToAgentItems = transfertoagentitems
          @NotifyDuration = notifyduration
          @NotifyMessage = notifymessage
          @NotifyMaxCount = notifymaxcount
          @CustomTTSConfig = customttsconfig
          @PromptVariables = promptvariables
          @VadSilenceTime = vadsilencetime
          @ExtractConfig = extractconfig
          @Temperature = temperature
          @Variables = variables
          @TopP = topp
          @VadLevel = vadlevel
          @ToneWord = toneword
          @EnableComplianceAudio = enablecomplianceaudio
          @EnableVoicemailDetection = enablevoicemaildetection
          @VoicemailAction = voicemailaction
          @LLMExtraBody = llmextrabody
          @MaxCallDurationMs = maxcalldurationms
          @MaxRingTimeoutSecond = maxringtimeoutsecond
          @AmbientSoundType = ambientsoundtype
          @AmbientSoundVolume = ambientsoundvolume
          @AcquireTimeoutSecond = acquiretimeoutsecond
          @CustomSTTConfig = customsttconfig
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @Callee = params['Callee']
          @LLMType = params['LLMType']
          @APIKey = params['APIKey']
          @APIUrl = params['APIUrl']
          @SystemPrompt = params['SystemPrompt']
          @Model = params['Model']
          @VoiceType = params['VoiceType']
          @Callers = params['Callers']
          @WelcomeMessage = params['WelcomeMessage']
          @WelcomeType = params['WelcomeType']
          @WelcomeMessagePriority = params['WelcomeMessagePriority']
          @MaxDuration = params['MaxDuration']
          @Languages = params['Languages']
          @InterruptMode = params['InterruptMode']
          @InterruptSpeechDuration = params['InterruptSpeechDuration']
          @EndFunctionEnable = params['EndFunctionEnable']
          @EndFunctionDesc = params['EndFunctionDesc']
          @TransferFunctionEnable = params['TransferFunctionEnable']
          unless params['TransferItems'].nil?
            @TransferItems = []
            params['TransferItems'].each do |i|
              aitransferitem_tmp = AITransferItem.new
              aitransferitem_tmp.deserialize(i)
              @TransferItems << aitransferitem_tmp
            end
          end
          @TransferToAgentEnable = params['TransferToAgentEnable']
          unless params['TransferToAgentItems'].nil?
            @TransferToAgentItems = []
            params['TransferToAgentItems'].each do |i|
              transfertoagentitem_tmp = TransferToAgentItem.new
              transfertoagentitem_tmp.deserialize(i)
              @TransferToAgentItems << transfertoagentitem_tmp
            end
          end
          @NotifyDuration = params['NotifyDuration']
          @NotifyMessage = params['NotifyMessage']
          @NotifyMaxCount = params['NotifyMaxCount']
          @CustomTTSConfig = params['CustomTTSConfig']
          unless params['PromptVariables'].nil?
            @PromptVariables = []
            params['PromptVariables'].each do |i|
              variable_tmp = Variable.new
              variable_tmp.deserialize(i)
              @PromptVariables << variable_tmp
            end
          end
          @VadSilenceTime = params['VadSilenceTime']
          unless params['ExtractConfig'].nil?
            @ExtractConfig = []
            params['ExtractConfig'].each do |i|
              aicallextractconfigelement_tmp = AICallExtractConfigElement.new
              aicallextractconfigelement_tmp.deserialize(i)
              @ExtractConfig << aicallextractconfigelement_tmp
            end
          end
          @Temperature = params['Temperature']
          unless params['Variables'].nil?
            @Variables = []
            params['Variables'].each do |i|
              variable_tmp = Variable.new
              variable_tmp.deserialize(i)
              @Variables << variable_tmp
            end
          end
          @TopP = params['TopP']
          @VadLevel = params['VadLevel']
          unless params['ToneWord'].nil?
            @ToneWord = ToneWordInfo.new
            @ToneWord.deserialize(params['ToneWord'])
          end
          @EnableComplianceAudio = params['EnableComplianceAudio']
          @EnableVoicemailDetection = params['EnableVoicemailDetection']
          @VoicemailAction = params['VoicemailAction']
          @LLMExtraBody = params['LLMExtraBody']
          @MaxCallDurationMs = params['MaxCallDurationMs']
          @MaxRingTimeoutSecond = params['MaxRingTimeoutSecond']
          @AmbientSoundType = params['AmbientSoundType']
          @AmbientSoundVolume = params['AmbientSoundVolume']
          @AcquireTimeoutSecond = params['AcquireTimeoutSecond']
          @CustomSTTConfig = params['CustomSTTConfig']
        end
      end

      # CreateAICall返回参数结构体
      class CreateAICallResponse < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>新创建的会话 ID</p>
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

      # CreateAdminURL请求参数结构体
      class CreateAdminURLRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param SeatUserId: 管理员账号
        # @type SeatUserId: String

        attr_accessor :SdkAppId, :SeatUserId

        def initialize(sdkappid=nil, seatuserid=nil)
          @SdkAppId = sdkappid
          @SeatUserId = seatuserid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @SeatUserId = params['SeatUserId']
        end
      end

      # CreateAdminURL返回参数结构体
      class CreateAdminURLResponse < TencentCloud::Common::AbstractModel
        # @param URL: 登录链接
        # @type URL: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :URL, :RequestId

        def initialize(url=nil, requestid=nil)
          @URL = url
          @RequestId = requestid
        end

        def deserialize(params)
          @URL = params['URL']
          @RequestId = params['RequestId']
        end
      end

      # CreateAgentCruiseDialingCampaign请求参数结构体
      class CreateAgentCruiseDialingCampaignRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param Name: 任务名称
        # @type Name: String
        # @param Agent: 座席账号
        # @type Agent: String
        # @param ConcurrencyNumber: 单轮并发呼叫量 1-20
        # @type ConcurrencyNumber: Integer
        # @param StartTime: 任务启动时间，Unix 时间戳，到此时间后会自动启动任务
        # @type StartTime: Integer
        # @param EndTime: 任务结束时间，Unix 时间戳，到此时间后会自动终止任务
        # @type EndTime: Integer
        # @param Callees: 被叫列表，支持 E.164 或不带国家码形式的号码
        # @type Callees: Array
        # @param Callers: 主叫列表，使用管理端展示的号码格式
        # @type Callers: Array
        # @param CallOrder: 被叫呼叫顺序 0 随机 1 顺序
        # @type CallOrder: Integer
        # @param UUI: 调用方自定义数据，最大长度 1024
        # @type UUI: String

        attr_accessor :SdkAppId, :Name, :Agent, :ConcurrencyNumber, :StartTime, :EndTime, :Callees, :Callers, :CallOrder, :UUI

        def initialize(sdkappid=nil, name=nil, agent=nil, concurrencynumber=nil, starttime=nil, endtime=nil, callees=nil, callers=nil, callorder=nil, uui=nil)
          @SdkAppId = sdkappid
          @Name = name
          @Agent = agent
          @ConcurrencyNumber = concurrencynumber
          @StartTime = starttime
          @EndTime = endtime
          @Callees = callees
          @Callers = callers
          @CallOrder = callorder
          @UUI = uui
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @Name = params['Name']
          @Agent = params['Agent']
          @ConcurrencyNumber = params['ConcurrencyNumber']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Callees = params['Callees']
          @Callers = params['Callers']
          @CallOrder = params['CallOrder']
          @UUI = params['UUI']
        end
      end

      # CreateAgentCruiseDialingCampaign返回参数结构体
      class CreateAgentCruiseDialingCampaignResponse < TencentCloud::Common::AbstractModel
        # @param CampaignId: 生成的任务 ID
        # @type CampaignId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CampaignId, :RequestId

        def initialize(campaignid=nil, requestid=nil)
          @CampaignId = campaignid
          @RequestId = requestid
        end

        def deserialize(params)
          @CampaignId = params['CampaignId']
          @RequestId = params['RequestId']
        end
      end

      # CreateAutoCalloutTask请求参数结构体
      class CreateAutoCalloutTaskRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: <p>应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc</p>
        # @type SdkAppId: Integer
        # @param NotBefore: <p>任务起始时间戳，Unix 秒级时间戳</p>
        # @type NotBefore: Integer
        # @param Callees: <p>被叫号码列表</p>
        # @type Callees: Array
        # @param Callers: <p>主叫号码列表</p>
        # @type Callers: Array
        # @param IvrId: <p>呼叫使用的 IVR Id，不填时需要填写 AIAgentId</p>
        # @type IvrId: Integer
        # @param Name: <p>任务名</p>
        # @type Name: String
        # @param Description: <p>任务描述</p>
        # @type Description: String
        # @param NotAfter: <p>任务停止时间戳，Unix 秒级时间戳</p>
        # @type NotAfter: Integer
        # @param Tries: <p>最大尝试次数，1-3 次</p>
        # @type Tries: Integer
        # @param Variables: <p>自定义变量（仅高级版支持），CalleeAttributes 字段中使用相同变量会覆盖此处</p>
        # @type Variables: Array
        # @param UUI: <p>用户自定义数据，CalleeAttributes 字段中使用 UUI 会覆盖此处</p>
        # @type UUI: String
        # @param CalleeAttributes: <p>被叫属性</p>
        # @type CalleeAttributes: Array
        # @param TimeZone: <p>IANA 时区名称，参考 https://datatracker.ietf.org/doc/html/draft-ietf-netmod-iana-timezones</p>
        # @type TimeZone: String
        # @param AvailableTime: <p>可用时间段</p>
        # @type AvailableTime: Array
        # @param AIAgentId: <p>智能体 ID，不填写时需要填写 IvrId</p>
        # @type AIAgentId: Integer
        # @param RetryInterval: <p>任务失败重试时间间隔，重试间隔 600秒～86400 秒</p>
        # @type RetryInterval: Integer
        # @param MaxRingTimeoutSecond: <p>最大振铃时长，达到时长阈值自动挂断。 仅自携号码支持当前参数</p>
        # @type MaxRingTimeoutSecond: Integer
        # @param RetryHangupTypes: <p>根据限定的挂断原因(可选挂断状态码:202,203,204,205,206,207,208,210,212,213,215,216,217,218,219,221,222,234)进行重试，只对使用AIAgentID的任务有效，挂断状态码说明</p><p><a href="https://cloud.tencent.com/document/product/679/123938">详见</a></p>
        # @type RetryHangupTypes: Array
        # @param RetryTags: <p>根据限定的话后标签进行重试，只对使用对话模型的AIAgentID任务有效，标签信息可在智能体配置中查询</p>
        # @type RetryTags: Array
        # @param AvailableWorkTimeConfig: <p>生效的工作时间配置。建议使用此字段代替AvailableTime 字段，当同时使用时，优先生效AvailableTime。</p>
        # @type AvailableWorkTimeConfig: Array
        # @param TriggerStrategy: <p>触发策略</p>
        # @type TriggerStrategy: Array
        # @param ConcurrencyLimit: <p>智能体并发限制</p>
        # @type ConcurrencyLimit: Integer
        # @param HolidaySetting: <p>国际节假日设置，暂支持以下18个国家和地区：巴西、美国、日本、埃及、菲律宾、马来西亚、西班牙、墨西哥、中国澳门、沙特阿拉伯、印尼、泰国、越南、新加坡、尼日利亚、中国香港、韩国、葡萄牙，使用此字段时AvailableWorkTimeConfig字段中DayType只能设置为EveryDay或Custom。</p>
        # @type HolidaySetting: :class:`Tencentcloud::Ccc.v20200210.models.HolidaySetting`

        attr_accessor :SdkAppId, :NotBefore, :Callees, :Callers, :IvrId, :Name, :Description, :NotAfter, :Tries, :Variables, :UUI, :CalleeAttributes, :TimeZone, :AvailableTime, :AIAgentId, :RetryInterval, :MaxRingTimeoutSecond, :RetryHangupTypes, :RetryTags, :AvailableWorkTimeConfig, :TriggerStrategy, :ConcurrencyLimit, :HolidaySetting

        def initialize(sdkappid=nil, notbefore=nil, callees=nil, callers=nil, ivrid=nil, name=nil, description=nil, notafter=nil, tries=nil, variables=nil, uui=nil, calleeattributes=nil, timezone=nil, availabletime=nil, aiagentid=nil, retryinterval=nil, maxringtimeoutsecond=nil, retryhanguptypes=nil, retrytags=nil, availableworktimeconfig=nil, triggerstrategy=nil, concurrencylimit=nil, holidaysetting=nil)
          @SdkAppId = sdkappid
          @NotBefore = notbefore
          @Callees = callees
          @Callers = callers
          @IvrId = ivrid
          @Name = name
          @Description = description
          @NotAfter = notafter
          @Tries = tries
          @Variables = variables
          @UUI = uui
          @CalleeAttributes = calleeattributes
          @TimeZone = timezone
          @AvailableTime = availabletime
          @AIAgentId = aiagentid
          @RetryInterval = retryinterval
          @MaxRingTimeoutSecond = maxringtimeoutsecond
          @RetryHangupTypes = retryhanguptypes
          @RetryTags = retrytags
          @AvailableWorkTimeConfig = availableworktimeconfig
          @TriggerStrategy = triggerstrategy
          @ConcurrencyLimit = concurrencylimit
          @HolidaySetting = holidaysetting
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @NotBefore = params['NotBefore']
          @Callees = params['Callees']
          @Callers = params['Callers']
          @IvrId = params['IvrId']
          @Name = params['Name']
          @Description = params['Description']
          @NotAfter = params['NotAfter']
          @Tries = params['Tries']
          unless params['Variables'].nil?
            @Variables = []
            params['Variables'].each do |i|
              variable_tmp = Variable.new
              variable_tmp.deserialize(i)
              @Variables << variable_tmp
            end
          end
          @UUI = params['UUI']
          unless params['CalleeAttributes'].nil?
            @CalleeAttributes = []
            params['CalleeAttributes'].each do |i|
              calleeattribute_tmp = CalleeAttribute.new
              calleeattribute_tmp.deserialize(i)
              @CalleeAttributes << calleeattribute_tmp
            end
          end
          @TimeZone = params['TimeZone']
          unless params['AvailableTime'].nil?
            @AvailableTime = []
            params['AvailableTime'].each do |i|
              timerange_tmp = TimeRange.new
              timerange_tmp.deserialize(i)
              @AvailableTime << timerange_tmp
            end
          end
          @AIAgentId = params['AIAgentId']
          @RetryInterval = params['RetryInterval']
          @MaxRingTimeoutSecond = params['MaxRingTimeoutSecond']
          @RetryHangupTypes = params['RetryHangupTypes']
          unless params['RetryTags'].nil?
            @RetryTags = []
            params['RetryTags'].each do |i|
              retrytagitem_tmp = RetryTagItem.new
              retrytagitem_tmp.deserialize(i)
              @RetryTags << retrytagitem_tmp
            end
          end
          unless params['AvailableWorkTimeConfig'].nil?
            @AvailableWorkTimeConfig = []
            params['AvailableWorkTimeConfig'].each do |i|
              availabletimeconfig_tmp = AvailableTimeConfig.new
              availabletimeconfig_tmp.deserialize(i)
              @AvailableWorkTimeConfig << availabletimeconfig_tmp
            end
          end
          unless params['TriggerStrategy'].nil?
            @TriggerStrategy = []
            params['TriggerStrategy'].each do |i|
              triggerstrategyitem_tmp = TriggerStrategyItem.new
              triggerstrategyitem_tmp.deserialize(i)
              @TriggerStrategy << triggerstrategyitem_tmp
            end
          end
          @ConcurrencyLimit = params['ConcurrencyLimit']
          unless params['HolidaySetting'].nil?
            @HolidaySetting = HolidaySetting.new
            @HolidaySetting.deserialize(params['HolidaySetting'])
          end
        end
      end

      # CreateAutoCalloutTask返回参数结构体
      class CreateAutoCalloutTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务Id</p>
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

      # CreateCCCSkillGroup请求参数结构体
      class CreateCCCSkillGroupRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param SkillGroupName: 技能组名称
        # @type SkillGroupName: String
        # @param SkillGroupType: 技能组类型0-电话，1-在线，3-音频，4-视频
        # @type SkillGroupType: Integer
        # @param MaxConcurrency: 技能组接待人数上限（该技能组中1个座席可接待的人数上限）默认为1。1、若技能组类型为在线，则接待上限可设置为1及以上
        # 2、若技能组类型为电话、音频、视频，则接待上线必须只能为1
        # @type MaxConcurrency: Integer

        attr_accessor :SdkAppId, :SkillGroupName, :SkillGroupType, :MaxConcurrency

        def initialize(sdkappid=nil, skillgroupname=nil, skillgrouptype=nil, maxconcurrency=nil)
          @SdkAppId = sdkappid
          @SkillGroupName = skillgroupname
          @SkillGroupType = skillgrouptype
          @MaxConcurrency = maxconcurrency
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @SkillGroupName = params['SkillGroupName']
          @SkillGroupType = params['SkillGroupType']
          @MaxConcurrency = params['MaxConcurrency']
        end
      end

      # CreateCCCSkillGroup返回参数结构体
      class CreateCCCSkillGroupResponse < TencentCloud::Common::AbstractModel
        # @param SkillGroupId: 技能组ID
        # @type SkillGroupId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SkillGroupId, :RequestId

        def initialize(skillgroupid=nil, requestid=nil)
          @SkillGroupId = skillgroupid
          @RequestId = requestid
        end

        def deserialize(params)
          @SkillGroupId = params['SkillGroupId']
          @RequestId = params['RequestId']
        end
      end

      # CreateCallOutSession请求参数结构体
      class CreateCallOutSessionRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID
        # @type SdkAppId: Integer
        # @param UserId: 座席邮箱，确保已经绑定了手机号 https://cloud.tencent.com/document/product/679/76067#.E6.AD.A5.E9.AA.A42.EF.BC.9A.E5.AE.8C.E5.96.84.E8.B4.A6.E5.8F.B7.E4.BF.A1.E6.81.AF
        # @type UserId: String
        # @param Callee: 被叫号码，须带 0086 前缀
        # @type Callee: String
        # @param Caller: 主叫号码（废弃，使用Callers），须带 0086 前缀
        # @type Caller: String
        # @param Callers: 指定主叫号码列表，如果前面的号码失败了会自动换成下一个号码，须带 0086 前缀
        # @type Callers: Array
        # @param IsForceUseMobile: 是否强制使用手机外呼，当前只支持 true，若为 true 请确保已配置白名单 https://cloud.tencent.com/document/product/679/76744#.E6.93.8D.E4.BD.9C.E6.AD.A5.E9.AA.A4
        # @type IsForceUseMobile: Boolean
        # @param Uui: 自定义数据，长度限制 1024 字节
        # @type Uui: String
        # @param UUI: 自定义数据，长度限制 1024 字节
        # @type UUI: String

        attr_accessor :SdkAppId, :UserId, :Callee, :Caller, :Callers, :IsForceUseMobile, :Uui, :UUI
        extend Gem::Deprecate
        deprecate :Uui, :none, 2026, 11
        deprecate :Uui=, :none, 2026, 11

        def initialize(sdkappid=nil, userid=nil, callee=nil, caller=nil, callers=nil, isforceusemobile=nil, uui=nil)
          @SdkAppId = sdkappid
          @UserId = userid
          @Callee = callee
          @Caller = caller
          @Callers = callers
          @IsForceUseMobile = isforceusemobile
          @UUI = uui
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @UserId = params['UserId']
          @Callee = params['Callee']
          @Caller = params['Caller']
          @Callers = params['Callers']
          @IsForceUseMobile = params['IsForceUseMobile']
          @UUI = params['UUI']
        end
      end

      # CreateCallOutSession返回参数结构体
      class CreateCallOutSessionResponse < TencentCloud::Common::AbstractModel
        # @param SessionId: 新创建的会话 ID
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

      # CreateCarrierPrivilegeNumberApplicant请求参数结构体
      class CreateCarrierPrivilegeNumberApplicantRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param Callers: 主叫号码，必须为实例中存在的号码，格式为0086xxxx（暂时只支持国内号码）
        # @type Callers: Array
        # @param Callees: 被叫号码，必须为实例中坐席绑定的手机号码，格式为0086xxxx（暂时只支持国内号码）
        # @type Callees: Array
        # @param Description: 描述
        # @type Description: String

        attr_accessor :SdkAppId, :Callers, :Callees, :Description

        def initialize(sdkappid=nil, callers=nil, callees=nil, description=nil)
          @SdkAppId = sdkappid
          @Callers = callers
          @Callees = callees
          @Description = description
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @Callers = params['Callers']
          @Callees = params['Callees']
          @Description = params['Description']
        end
      end

      # CreateCarrierPrivilegeNumberApplicant返回参数结构体
      class CreateCarrierPrivilegeNumberApplicantResponse < TencentCloud::Common::AbstractModel
        # @param ApplicantId: 申请单Id
        # @type ApplicantId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ApplicantId, :RequestId

        def initialize(applicantid=nil, requestid=nil)
          @ApplicantId = applicantid
          @RequestId = requestid
        end

        def deserialize(params)
          @ApplicantId = params['ApplicantId']
          @RequestId = params['RequestId']
        end
      end

      # CreateCompanyApply请求参数结构体
      class CreateCompanyApplyRequest < TencentCloud::Common::AbstractModel
        # @param CompanyInfo: 企业资质信息
        # @type CompanyInfo: :class:`Tencentcloud::Ccc.v20200210.models.CompanyApplyInfo`

        attr_accessor :CompanyInfo

        def initialize(companyinfo=nil)
          @CompanyInfo = companyinfo
        end

        def deserialize(params)
          unless params['CompanyInfo'].nil?
            @CompanyInfo = CompanyApplyInfo.new
            @CompanyInfo.deserialize(params['CompanyInfo'])
          end
        end
      end

      # CreateCompanyApply返回参数结构体
      class CreateCompanyApplyResponse < TencentCloud::Common::AbstractModel
        # @param Id: 申请单ID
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

      # CreateExtension请求参数结构体
      class CreateExtensionRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param ExtensionId: 分机号
        # @type ExtensionId: String
        # @param ExtensionName: 分机名称
        # @type ExtensionName: String
        # @param SkillGroupIds: 绑定的技能组列表
        # @type SkillGroupIds: Array
        # @param Relation: 绑定的坐席邮箱
        # @type Relation: String

        attr_accessor :SdkAppId, :ExtensionId, :ExtensionName, :SkillGroupIds, :Relation

        def initialize(sdkappid=nil, extensionid=nil, extensionname=nil, skillgroupids=nil, relation=nil)
          @SdkAppId = sdkappid
          @ExtensionId = extensionid
          @ExtensionName = extensionname
          @SkillGroupIds = skillgroupids
          @Relation = relation
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @ExtensionId = params['ExtensionId']
          @ExtensionName = params['ExtensionName']
          @SkillGroupIds = params['SkillGroupIds']
          @Relation = params['Relation']
        end
      end

      # CreateExtension返回参数结构体
      class CreateExtensionResponse < TencentCloud::Common::AbstractModel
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

      # CreateIVRSession请求参数结构体
      class CreateIVRSessionRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param Callee: 被叫
        # @type Callee: String
        # @param IVRId: 指定的 IVR Id，目前支持呼入和自动外呼两种类型
        # @type IVRId: Integer
        # @param Callers: 主叫号码列表
        # @type Callers: Array
        # @param Variables: 自定义变量
        # @type Variables: Array
        # @param UUI: 用户数据
        # @type UUI: String
        # @param MaxRingTimeoutSecond: 最大振铃时长，达到时长阈值自动挂断。 仅自携号码支持当前参数
        # @type MaxRingTimeoutSecond: Integer

        attr_accessor :SdkAppId, :Callee, :IVRId, :Callers, :Variables, :UUI, :MaxRingTimeoutSecond

        def initialize(sdkappid=nil, callee=nil, ivrid=nil, callers=nil, variables=nil, uui=nil, maxringtimeoutsecond=nil)
          @SdkAppId = sdkappid
          @Callee = callee
          @IVRId = ivrid
          @Callers = callers
          @Variables = variables
          @UUI = uui
          @MaxRingTimeoutSecond = maxringtimeoutsecond
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @Callee = params['Callee']
          @IVRId = params['IVRId']
          @Callers = params['Callers']
          unless params['Variables'].nil?
            @Variables = []
            params['Variables'].each do |i|
              variable_tmp = Variable.new
              variable_tmp.deserialize(i)
              @Variables << variable_tmp
            end
          end
          @UUI = params['UUI']
          @MaxRingTimeoutSecond = params['MaxRingTimeoutSecond']
        end
      end

      # CreateIVRSession返回参数结构体
      class CreateIVRSessionResponse < TencentCloud::Common::AbstractModel
        # @param SessionId: 新创建的会话 ID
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

      # CreateOwnNumberApply请求参数结构体
      class CreateOwnNumberApplyRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param SipTrunkId: SIP通道ID
        # @type SipTrunkId: Integer
        # @param DetailList: 线路相关参数
        # @type DetailList: Array
        # @param Prefix: 送号前缀
        # @type Prefix: String
        # @param MobileNddPrefix: 国内长途手机前缀码
        # @type MobileNddPrefix: String
        # @param LocalNumberTrimAC: 同市固话去掉区号
        # @type LocalNumberTrimAC: Boolean
        # @param CalleeFormatPassthrough: 被叫格式透传 （完成透传用户输入，不做处理）
        # @type CalleeFormatPassthrough: Boolean
        # @param CallerFormatPassthrough: 主叫格式透传 （完成透传用户输入，不做处理）
        # @type CallerFormatPassthrough: Boolean
        # @param InternationalNumberPrefix: 国际长途前缀码
        # @type InternationalNumberPrefix: String

        attr_accessor :SdkAppId, :SipTrunkId, :DetailList, :Prefix, :MobileNddPrefix, :LocalNumberTrimAC, :CalleeFormatPassthrough, :CallerFormatPassthrough, :InternationalNumberPrefix

        def initialize(sdkappid=nil, siptrunkid=nil, detaillist=nil, prefix=nil, mobilenddprefix=nil, localnumbertrimac=nil, calleeformatpassthrough=nil, callerformatpassthrough=nil, internationalnumberprefix=nil)
          @SdkAppId = sdkappid
          @SipTrunkId = siptrunkid
          @DetailList = detaillist
          @Prefix = prefix
          @MobileNddPrefix = mobilenddprefix
          @LocalNumberTrimAC = localnumbertrimac
          @CalleeFormatPassthrough = calleeformatpassthrough
          @CallerFormatPassthrough = callerformatpassthrough
          @InternationalNumberPrefix = internationalnumberprefix
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @SipTrunkId = params['SipTrunkId']
          unless params['DetailList'].nil?
            @DetailList = []
            params['DetailList'].each do |i|
              ownnumberapplydetailitem_tmp = OwnNumberApplyDetailItem.new
              ownnumberapplydetailitem_tmp.deserialize(i)
              @DetailList << ownnumberapplydetailitem_tmp
            end
          end
          @Prefix = params['Prefix']
          @MobileNddPrefix = params['MobileNddPrefix']
          @LocalNumberTrimAC = params['LocalNumberTrimAC']
          @CalleeFormatPassthrough = params['CalleeFormatPassthrough']
          @CallerFormatPassthrough = params['CallerFormatPassthrough']
          @InternationalNumberPrefix = params['InternationalNumberPrefix']
        end
      end

      # CreateOwnNumberApply返回参数结构体
      class CreateOwnNumberApplyResponse < TencentCloud::Common::AbstractModel
        # @param ApplyId: 审批单号
        # @type ApplyId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ApplyId, :RequestId

        def initialize(applyid=nil, requestid=nil)
          @ApplyId = applyid
          @RequestId = requestid
        end

        def deserialize(params)
          @ApplyId = params['ApplyId']
          @RequestId = params['RequestId']
        end
      end

      # CreatePredictiveDialingCampaign请求参数结构体
      class CreatePredictiveDialingCampaignRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param Name: 任务名称
        # @type Name: String
        # @param Callees: 被叫列表，支持 E.164 或不带国家码形式的号码
        # @type Callees: Array
        # @param Callers: 主叫列表，使用管理端展示的号码格式
        # @type Callers: Array
        # @param CallOrder: 被叫呼叫顺序 0 随机 1 顺序
        # @type CallOrder: Integer
        # @param SkillGroupId: 使用的座席技能组 ID
        # @type SkillGroupId: Integer
        # @param Priority: 相同应用内多个任务运行优先级，从高到底 1 - 5
        # @type Priority: Integer
        # @param ExpectedAbandonRate: 预期呼损率，百分比，0 - 50
        # @type ExpectedAbandonRate: Integer
        # @param RetryInterval: 呼叫重试间隔时间，单位秒，60 - 86400
        # @type RetryInterval: Integer
        # @param StartTime: 任务启动时间，Unix 时间戳，到此时间后会自动启动任务
        # @type StartTime: Integer
        # @param EndTime: 任务结束时间，Unix 时间戳，到此时间后会自动终止任务
        # @type EndTime: Integer
        # @param IVRId: 指定的 IVR Id
        # @type IVRId: Integer
        # @param RetryTimes: 呼叫重试次数，0 - 2
        # @type RetryTimes: Integer
        # @param Variables: 自定义变量
        # @type Variables: Array
        # @param UUI: UUI
        # @type UUI: String
        # @param CalleeAttributes: 被叫属性
        # @type CalleeAttributes: Array
        # @param TimeZone: IANA 时区名称，参考 https://datatracker.ietf.org/doc/html/draft-ietf-netmod-iana-timezones
        # @type TimeZone: String
        # @param AvailableTime: 可用时间段
        # @type AvailableTime: Array

        attr_accessor :SdkAppId, :Name, :Callees, :Callers, :CallOrder, :SkillGroupId, :Priority, :ExpectedAbandonRate, :RetryInterval, :StartTime, :EndTime, :IVRId, :RetryTimes, :Variables, :UUI, :CalleeAttributes, :TimeZone, :AvailableTime

        def initialize(sdkappid=nil, name=nil, callees=nil, callers=nil, callorder=nil, skillgroupid=nil, priority=nil, expectedabandonrate=nil, retryinterval=nil, starttime=nil, endtime=nil, ivrid=nil, retrytimes=nil, variables=nil, uui=nil, calleeattributes=nil, timezone=nil, availabletime=nil)
          @SdkAppId = sdkappid
          @Name = name
          @Callees = callees
          @Callers = callers
          @CallOrder = callorder
          @SkillGroupId = skillgroupid
          @Priority = priority
          @ExpectedAbandonRate = expectedabandonrate
          @RetryInterval = retryinterval
          @StartTime = starttime
          @EndTime = endtime
          @IVRId = ivrid
          @RetryTimes = retrytimes
          @Variables = variables
          @UUI = uui
          @CalleeAttributes = calleeattributes
          @TimeZone = timezone
          @AvailableTime = availabletime
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @Name = params['Name']
          @Callees = params['Callees']
          @Callers = params['Callers']
          @CallOrder = params['CallOrder']
          @SkillGroupId = params['SkillGroupId']
          @Priority = params['Priority']
          @ExpectedAbandonRate = params['ExpectedAbandonRate']
          @RetryInterval = params['RetryInterval']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @IVRId = params['IVRId']
          @RetryTimes = params['RetryTimes']
          unless params['Variables'].nil?
            @Variables = []
            params['Variables'].each do |i|
              variable_tmp = Variable.new
              variable_tmp.deserialize(i)
              @Variables << variable_tmp
            end
          end
          @UUI = params['UUI']
          unless params['CalleeAttributes'].nil?
            @CalleeAttributes = []
            params['CalleeAttributes'].each do |i|
              calleeattribute_tmp = CalleeAttribute.new
              calleeattribute_tmp.deserialize(i)
              @CalleeAttributes << calleeattribute_tmp
            end
          end
          @TimeZone = params['TimeZone']
          unless params['AvailableTime'].nil?
            @AvailableTime = []
            params['AvailableTime'].each do |i|
              timerange_tmp = TimeRange.new
              timerange_tmp.deserialize(i)
              @AvailableTime << timerange_tmp
            end
          end
        end
      end

      # CreatePredictiveDialingCampaign返回参数结构体
      class CreatePredictiveDialingCampaignResponse < TencentCloud::Common::AbstractModel
        # @param CampaignId: 生成的任务 ID
        # @type CampaignId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CampaignId, :RequestId

        def initialize(campaignid=nil, requestid=nil)
          @CampaignId = campaignid
          @RequestId = requestid
        end

        def deserialize(params)
          @CampaignId = params['CampaignId']
          @RequestId = params['RequestId']
        end
      end

      # CreateSDKLoginToken请求参数结构体
      class CreateSDKLoginTokenRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param SeatUserId: 座席账号。
        # @type SeatUserId: String
        # @param OnlyOnce: 生成的token是否一次性校验
        # @type OnlyOnce: Boolean

        attr_accessor :SdkAppId, :SeatUserId, :OnlyOnce

        def initialize(sdkappid=nil, seatuserid=nil, onlyonce=nil)
          @SdkAppId = sdkappid
          @SeatUserId = seatuserid
          @OnlyOnce = onlyonce
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @SeatUserId = params['SeatUserId']
          @OnlyOnce = params['OnlyOnce']
        end
      end

      # CreateSDKLoginToken返回参数结构体
      class CreateSDKLoginTokenResponse < TencentCloud::Common::AbstractModel
        # @param Token: SDK 登录 Token。
        # @type Token: String
        # @param ExpiredTime: 过期时间戳，Unix 时间戳。
        # @type ExpiredTime: Integer
        # @param SdkURL: SDK 加载路径会随着 SDK 的发布而变动。
        # @type SdkURL: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Token, :ExpiredTime, :SdkURL, :RequestId

        def initialize(token=nil, expiredtime=nil, sdkurl=nil, requestid=nil)
          @Token = token
          @ExpiredTime = expiredtime
          @SdkURL = sdkurl
          @RequestId = requestid
        end

        def deserialize(params)
          @Token = params['Token']
          @ExpiredTime = params['ExpiredTime']
          @SdkURL = params['SdkURL']
          @RequestId = params['RequestId']
        end
      end

      # CreateStaff请求参数结构体
      class CreateStaffRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param Staffs: 客服信息，个数不超过 10
        # @type Staffs: Array
        # @param SendPassword: 是否发送密码邮件，默认true
        # @type SendPassword: Boolean

        attr_accessor :SdkAppId, :Staffs, :SendPassword

        def initialize(sdkappid=nil, staffs=nil, sendpassword=nil)
          @SdkAppId = sdkappid
          @Staffs = staffs
          @SendPassword = sendpassword
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          unless params['Staffs'].nil?
            @Staffs = []
            params['Staffs'].each do |i|
              seatuserinfo_tmp = SeatUserInfo.new
              seatuserinfo_tmp.deserialize(i)
              @Staffs << seatuserinfo_tmp
            end
          end
          @SendPassword = params['SendPassword']
        end
      end

      # CreateStaff返回参数结构体
      class CreateStaffResponse < TencentCloud::Common::AbstractModel
        # @param ErrorStaffList: 错误坐席列表及错误信息
        # @type ErrorStaffList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorStaffList, :RequestId

        def initialize(errorstafflist=nil, requestid=nil)
          @ErrorStaffList = errorstafflist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ErrorStaffList'].nil?
            @ErrorStaffList = []
            params['ErrorStaffList'].each do |i|
              errstaffitem_tmp = ErrStaffItem.new
              errstaffitem_tmp.deserialize(i)
              @ErrorStaffList << errstaffitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateUserSig请求参数结构体
      class CreateUserSigRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: <p>应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc</p>
        # @type SdkAppId: Integer
        # @param Uid: <p>用户 ID</p>
        # @type Uid: String
        # @param ClientData: <p>用户签名数据</p>
        # @type ClientData: String
        # @param ExpiredTime: <p>有效期，单位秒，不超过 1 小时</p>
        # @type ExpiredTime: Integer

        attr_accessor :SdkAppId, :Uid, :ClientData, :ExpiredTime

        def initialize(sdkappid=nil, uid=nil, clientdata=nil, expiredtime=nil)
          @SdkAppId = sdkappid
          @Uid = uid
          @ClientData = clientdata
          @ExpiredTime = expiredtime
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @Uid = params['Uid']
          @ClientData = params['ClientData']
          @ExpiredTime = params['ExpiredTime']
        end
      end

      # CreateUserSig返回参数结构体
      class CreateUserSigResponse < TencentCloud::Common::AbstractModel
        # @param UserSig: <p>签名结果</p>
        # @type UserSig: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :UserSig, :RequestId

        def initialize(usersig=nil, requestid=nil)
          @UserSig = usersig
          @RequestId = requestid
        end

        def deserialize(params)
          @UserSig = params['UserSig']
          @RequestId = params['RequestId']
        end
      end

      # 日期范围，格式为 2027-04-13
      class DateRange < TencentCloud::Common::AbstractModel
        # @param StartDate: <p>开始日期（包含）</p>
        # @type StartDate: String
        # @param EndDate: <p>结束日期（包含）</p>
        # @type EndDate: String

        attr_accessor :StartDate, :EndDate

        def initialize(startdate=nil, enddate=nil)
          @StartDate = startdate
          @EndDate = enddate
        end

        def deserialize(params)
          @StartDate = params['StartDate']
          @EndDate = params['EndDate']
        end
      end

      # DeleteCCCSkillGroup请求参数结构体
      class DeleteCCCSkillGroupRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param SkillGroupId: 技能组ID
        # @type SkillGroupId: Integer

        attr_accessor :SdkAppId, :SkillGroupId

        def initialize(sdkappid=nil, skillgroupid=nil)
          @SdkAppId = sdkappid
          @SkillGroupId = skillgroupid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @SkillGroupId = params['SkillGroupId']
        end
      end

      # DeleteCCCSkillGroup返回参数结构体
      class DeleteCCCSkillGroupResponse < TencentCloud::Common::AbstractModel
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

      # DeleteExtension请求参数结构体
      class DeleteExtensionRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param ExtensionId: 分机号
        # @type ExtensionId: String

        attr_accessor :SdkAppId, :ExtensionId

        def initialize(sdkappid=nil, extensionid=nil)
          @SdkAppId = sdkappid
          @ExtensionId = extensionid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @ExtensionId = params['ExtensionId']
        end
      end

      # DeleteExtension返回参数结构体
      class DeleteExtensionResponse < TencentCloud::Common::AbstractModel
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

      # DeletePredictiveDialingCampaign请求参数结构体
      class DeletePredictiveDialingCampaignRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param CampaignId: 任务 ID
        # @type CampaignId: Integer

        attr_accessor :SdkAppId, :CampaignId

        def initialize(sdkappid=nil, campaignid=nil)
          @SdkAppId = sdkappid
          @CampaignId = campaignid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @CampaignId = params['CampaignId']
        end
      end

      # DeletePredictiveDialingCampaign返回参数结构体
      class DeletePredictiveDialingCampaignResponse < TencentCloud::Common::AbstractModel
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

      # DeleteStaff请求参数结构体
      class DeleteStaffRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: <p>应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc</p>
        # @type SdkAppId: Integer
        # @param StaffList: <p>待删除客服邮箱列表，一次最大支持200个。</p>
        # @type StaffList: Array

        attr_accessor :SdkAppId, :StaffList

        def initialize(sdkappid=nil, stafflist=nil)
          @SdkAppId = sdkappid
          @StaffList = stafflist
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @StaffList = params['StaffList']
        end
      end

      # DeleteStaff返回参数结构体
      class DeleteStaffResponse < TencentCloud::Common::AbstractModel
        # @param OnlineStaffList: <p>无法删除的状态为在线的客服列表</p>
        # @type OnlineStaffList: Array
        # @param DeleteStatusInfo: <p>坐席删除详情</p>
        # @type DeleteStatusInfo: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :OnlineStaffList, :DeleteStatusInfo, :RequestId

        def initialize(onlinestafflist=nil, deletestatusinfo=nil, requestid=nil)
          @OnlineStaffList = onlinestafflist
          @DeleteStatusInfo = deletestatusinfo
          @RequestId = requestid
        end

        def deserialize(params)
          @OnlineStaffList = params['OnlineStaffList']
          @DeleteStatusInfo = params['DeleteStatusInfo']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAIAgentInfoList请求参数结构体
      class DescribeAIAgentInfoListRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param PageSize: 分页尺寸，上限 100
        # @type PageSize: Integer
        # @param PageNumber: 分页页码，从 0 开始
        # @type PageNumber: Integer

        attr_accessor :SdkAppId, :PageSize, :PageNumber

        def initialize(sdkappid=nil, pagesize=nil, pagenumber=nil)
          @SdkAppId = sdkappid
          @PageSize = pagesize
          @PageNumber = pagenumber
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
        end
      end

      # DescribeAIAgentInfoList返回参数结构体
      class DescribeAIAgentInfoListResponse < TencentCloud::Common::AbstractModel
        # @param AIAgentInfoList: 智能体信息列表
        # @type AIAgentInfoList: Array
        # @param TotalCount: 智能体总数量
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AIAgentInfoList, :TotalCount, :RequestId

        def initialize(aiagentinfolist=nil, totalcount=nil, requestid=nil)
          @AIAgentInfoList = aiagentinfolist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AIAgentInfoList'].nil?
            @AIAgentInfoList = []
            params['AIAgentInfoList'].each do |i|
              aiagentinfo_tmp = AIAgentInfo.new
              aiagentinfo_tmp.deserialize(i)
              @AIAgentInfoList << aiagentinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAIAnalysisResult请求参数结构体
      class DescribeAIAnalysisResultRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param SessionId: 会话 ID
        # @type SessionId: String
        # @param StartTime: 查找起始时间
        # @type StartTime: Integer
        # @param EndTime: 1737350008
        # @type EndTime: Integer

        attr_accessor :SdkAppId, :SessionId, :StartTime, :EndTime

        def initialize(sdkappid=nil, sessionid=nil, starttime=nil, endtime=nil)
          @SdkAppId = sdkappid
          @SessionId = sessionid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @SessionId = params['SessionId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # DescribeAIAnalysisResult返回参数结构体
      class DescribeAIAnalysisResultResponse < TencentCloud::Common::AbstractModel
        # @param ResultList: AI会话分析结果
        # @type ResultList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResultList, :RequestId

        def initialize(resultlist=nil, requestid=nil)
          @ResultList = resultlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResultList'].nil?
            @ResultList = []
            params['ResultList'].each do |i|
              aianalysisresult_tmp = AIAnalysisResult.new
              aianalysisresult_tmp.deserialize(i)
              @ResultList << aianalysisresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAICallExtractResult请求参数结构体
      class DescribeAICallExtractResultRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param SessionId: 会话 ID
        # @type SessionId: String
        # @param StartTime: 查找起始时间
        # @type StartTime: Integer
        # @param EndTime: 查找结束时间
        # @type EndTime: Integer

        attr_accessor :SdkAppId, :SessionId, :StartTime, :EndTime

        def initialize(sdkappid=nil, sessionid=nil, starttime=nil, endtime=nil)
          @SdkAppId = sdkappid
          @SessionId = sessionid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @SessionId = params['SessionId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # DescribeAICallExtractResult返回参数结构体
      class DescribeAICallExtractResultResponse < TencentCloud::Common::AbstractModel
        # @param ResultList: 结果列表
        # @type ResultList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResultList, :RequestId

        def initialize(resultlist=nil, requestid=nil)
          @ResultList = resultlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResultList'].nil?
            @ResultList = []
            params['ResultList'].each do |i|
              aicallextractresultelement_tmp = AICallExtractResultElement.new
              aicallextractresultelement_tmp.deserialize(i)
              @ResultList << aicallextractresultelement_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAICallInteractionRecords请求参数结构体
      class DescribeAICallInteractionRecordsRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: <p>应用 ID，可以查看 https://console.cloud.tencent.com/ccc。</p>
        # @type SdkAppId: Integer
        # @param SessionId: <p>查询的会话SessionID</p>
        # @type SessionId: String

        attr_accessor :SdkAppId, :SessionId

        def initialize(sdkappid=nil, sessionid=nil)
          @SdkAppId = sdkappid
          @SessionId = sessionid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @SessionId = params['SessionId']
        end
      end

      # DescribeAICallInteractionRecords返回参数结构体
      class DescribeAICallInteractionRecordsResponse < TencentCloud::Common::AbstractModel
        # @param InteractionEventList: <p>返回的会话交互结果</p>
        # @type InteractionEventList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InteractionEventList, :RequestId

        def initialize(interactioneventlist=nil, requestid=nil)
          @InteractionEventList = interactioneventlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InteractionEventList'].nil?
            @InteractionEventList = []
            params['InteractionEventList'].each do |i|
              aicallinteractionround_tmp = AICallInteractionRound.new
              aicallinteractionround_tmp.deserialize(i)
              @InteractionEventList << aicallinteractionround_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAILatency请求参数结构体
      class DescribeAILatencyRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param SessionId: 会话 ID
        # @type SessionId: String
        # @param StartTime: 查找起始时间
        # @type StartTime: Integer
        # @param EndTime: 1737350008
        # @type EndTime: Integer

        attr_accessor :SdkAppId, :SessionId, :StartTime, :EndTime

        def initialize(sdkappid=nil, sessionid=nil, starttime=nil, endtime=nil)
          @SdkAppId = sdkappid
          @SessionId = sessionid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @SessionId = params['SessionId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # DescribeAILatency返回参数结构体
      class DescribeAILatencyResponse < TencentCloud::Common::AbstractModel
        # @param AILatencyDetail: 时延明细数据
        #  -1表示无对应数据
        # @type AILatencyDetail: Array
        # @param AILatencyStatistics: 时延统计数据
        #  -1表示无对应数据
        # @type AILatencyStatistics: :class:`Tencentcloud::Ccc.v20200210.models.AILatencyStatistics`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AILatencyDetail, :AILatencyStatistics, :RequestId

        def initialize(ailatencydetail=nil, ailatencystatistics=nil, requestid=nil)
          @AILatencyDetail = ailatencydetail
          @AILatencyStatistics = ailatencystatistics
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AILatencyDetail'].nil?
            @AILatencyDetail = []
            params['AILatencyDetail'].each do |i|
              ailatencydetail_tmp = AILatencyDetail.new
              ailatencydetail_tmp.deserialize(i)
              @AILatencyDetail << ailatencydetail_tmp
            end
          end
          unless params['AILatencyStatistics'].nil?
            @AILatencyStatistics = AILatencyStatistics.new
            @AILatencyStatistics.deserialize(params['AILatencyStatistics'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeActiveCarrierPrivilegeNumber请求参数结构体
      class DescribeActiveCarrierPrivilegeNumberRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param PageNumber: 默认0
        # @type PageNumber: Integer
        # @param PageSize: 默认10，最大100
        # @type PageSize: Integer
        # @param Filters: 筛选条件 Name支持PhoneNumber(按号码模糊查找)
        # @type Filters: Array

        attr_accessor :SdkAppId, :PageNumber, :PageSize, :Filters

        def initialize(sdkappid=nil, pagenumber=nil, pagesize=nil, filters=nil)
          @SdkAppId = sdkappid
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Filters = filters
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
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

      # DescribeActiveCarrierPrivilegeNumber返回参数结构体
      class DescribeActiveCarrierPrivilegeNumberResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数量
        # @type TotalCount: Integer
        # @param ActiveCarrierPrivilegeNumbers: 生效列表
        # @type ActiveCarrierPrivilegeNumbers: Array
        # @param PendingApplicantIds: 待审核单号
        # @type PendingApplicantIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ActiveCarrierPrivilegeNumbers, :PendingApplicantIds, :RequestId

        def initialize(totalcount=nil, activecarrierprivilegenumbers=nil, pendingapplicantids=nil, requestid=nil)
          @TotalCount = totalcount
          @ActiveCarrierPrivilegeNumbers = activecarrierprivilegenumbers
          @PendingApplicantIds = pendingapplicantids
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ActiveCarrierPrivilegeNumbers'].nil?
            @ActiveCarrierPrivilegeNumbers = []
            params['ActiveCarrierPrivilegeNumbers'].each do |i|
              activecarrierprivilegenumber_tmp = ActiveCarrierPrivilegeNumber.new
              activecarrierprivilegenumber_tmp.deserialize(i)
              @ActiveCarrierPrivilegeNumbers << activecarrierprivilegenumber_tmp
            end
          end
          @PendingApplicantIds = params['PendingApplicantIds']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAgentCruiseDialingCampaign请求参数结构体
      class DescribeAgentCruiseDialingCampaignRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param CampaignId: 任务 ID
        # @type CampaignId: Integer

        attr_accessor :SdkAppId, :CampaignId

        def initialize(sdkappid=nil, campaignid=nil)
          @SdkAppId = sdkappid
          @CampaignId = campaignid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @CampaignId = params['CampaignId']
        end
      end

      # DescribeAgentCruiseDialingCampaign返回参数结构体
      class DescribeAgentCruiseDialingCampaignResponse < TencentCloud::Common::AbstractModel
        # @param Name: 任务名称
        # @type Name: String
        # @param Agent: 座席账号
        # @type Agent: String
        # @param ConcurrencyNumber: 单轮并发呼叫量 1-20
        # @type ConcurrencyNumber: Integer
        # @param StartTime: 任务启动时间，Unix 时间戳，到此时间后会自动启动任务
        # @type StartTime: Integer
        # @param EndTime: 任务结束时间，Unix 时间戳，到此时间后会自动终止任务
        # @type EndTime: Integer
        # @param CallOrder: 被叫呼叫顺序 0 随机 1 顺序
        # @type CallOrder: Integer
        # @param UUI: 调用方自定义数据，最大长度 1024
        # @type UUI: String
        # @param State: 任务状态 0 未启动 1 运行中 2 已完成 3 已终止
        # @type State: Integer
        # @param TotalCalleeCount: 被叫总数
        # @type TotalCalleeCount: Integer
        # @param CalledCalleeCount: 已呼被叫数
        # @type CalledCalleeCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Name, :Agent, :ConcurrencyNumber, :StartTime, :EndTime, :CallOrder, :UUI, :State, :TotalCalleeCount, :CalledCalleeCount, :RequestId

        def initialize(name=nil, agent=nil, concurrencynumber=nil, starttime=nil, endtime=nil, callorder=nil, uui=nil, state=nil, totalcalleecount=nil, calledcalleecount=nil, requestid=nil)
          @Name = name
          @Agent = agent
          @ConcurrencyNumber = concurrencynumber
          @StartTime = starttime
          @EndTime = endtime
          @CallOrder = callorder
          @UUI = uui
          @State = state
          @TotalCalleeCount = totalcalleecount
          @CalledCalleeCount = calledcalleecount
          @RequestId = requestid
        end

        def deserialize(params)
          @Name = params['Name']
          @Agent = params['Agent']
          @ConcurrencyNumber = params['ConcurrencyNumber']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @CallOrder = params['CallOrder']
          @UUI = params['UUI']
          @State = params['State']
          @TotalCalleeCount = params['TotalCalleeCount']
          @CalledCalleeCount = params['CalledCalleeCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAutoCalloutTask请求参数结构体
      class DescribeAutoCalloutTaskRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param TaskId: 任务Id
        # @type TaskId: Integer

        attr_accessor :SdkAppId, :TaskId

        def initialize(sdkappid=nil, taskid=nil)
          @SdkAppId = sdkappid
          @TaskId = taskid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @TaskId = params['TaskId']
        end
      end

      # DescribeAutoCalloutTask返回参数结构体
      class DescribeAutoCalloutTaskResponse < TencentCloud::Common::AbstractModel
        # @param Name: 任务名
        # @type Name: String
        # @param Description: 任务描述
        # @type Description: String
        # @param NotBefore: 任务起始时间戳
        # @type NotBefore: Integer
        # @param NotAfter: 任务结束时间戳
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NotAfter: Integer
        # @param Callers: 主叫列表
        # @type Callers: Array
        # @param Callees: 被叫信息列表
        # @type Callees: Array
        # @param IvrId: 任务使用的IvrId
        # @type IvrId: Integer
        # @param State: 任务状态 0初始 1运行中 2已完成 3结束中 4已终止 5已暂停
        # @type State: Integer
        # @param MaxRingTimeoutSecond: 最大振铃时长，达到时长阈值自动挂断。 仅自携号码支持当前参数
        # @type MaxRingTimeoutSecond: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Name, :Description, :NotBefore, :NotAfter, :Callers, :Callees, :IvrId, :State, :MaxRingTimeoutSecond, :RequestId

        def initialize(name=nil, description=nil, notbefore=nil, notafter=nil, callers=nil, callees=nil, ivrid=nil, state=nil, maxringtimeoutsecond=nil, requestid=nil)
          @Name = name
          @Description = description
          @NotBefore = notbefore
          @NotAfter = notafter
          @Callers = callers
          @Callees = callees
          @IvrId = ivrid
          @State = state
          @MaxRingTimeoutSecond = maxringtimeoutsecond
          @RequestId = requestid
        end

        def deserialize(params)
          @Name = params['Name']
          @Description = params['Description']
          @NotBefore = params['NotBefore']
          @NotAfter = params['NotAfter']
          @Callers = params['Callers']
          unless params['Callees'].nil?
            @Callees = []
            params['Callees'].each do |i|
              autocallouttaskcalleeinfo_tmp = AutoCalloutTaskCalleeInfo.new
              autocallouttaskcalleeinfo_tmp.deserialize(i)
              @Callees << autocallouttaskcalleeinfo_tmp
            end
          end
          @IvrId = params['IvrId']
          @State = params['State']
          @MaxRingTimeoutSecond = params['MaxRingTimeoutSecond']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAutoCalloutTasks请求参数结构体
      class DescribeAutoCalloutTasksRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param PageSize: 分页大小
        # @type PageSize: Integer
        # @param PageNumber: 页数
        # @type PageNumber: Integer

        attr_accessor :SdkAppId, :PageSize, :PageNumber

        def initialize(sdkappid=nil, pagesize=nil, pagenumber=nil)
          @SdkAppId = sdkappid
          @PageSize = pagesize
          @PageNumber = pagenumber
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
        end
      end

      # DescribeAutoCalloutTasks返回参数结构体
      class DescribeAutoCalloutTasksResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param Tasks: 任务列表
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
              autocallouttaskinfo_tmp = AutoCalloutTaskInfo.new
              autocallouttaskinfo_tmp.deserialize(i)
              @Tasks << autocallouttaskinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCCCBuyInfoList请求参数结构体
      class DescribeCCCBuyInfoListRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppIds: 应用ID列表，不传时查询所有应用
        # @type SdkAppIds: Array

        attr_accessor :SdkAppIds

        def initialize(sdkappids=nil)
          @SdkAppIds = sdkappids
        end

        def deserialize(params)
          @SdkAppIds = params['SdkAppIds']
        end
      end

      # DescribeCCCBuyInfoList返回参数结构体
      class DescribeCCCBuyInfoListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 应用总数
        # @type TotalCount: Integer
        # @param SdkAppIdBuyList: 应用购买信息列表
        # @type SdkAppIdBuyList: Array
        # @param PackageBuyList: 套餐包购买信息列表
        # @type PackageBuyList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SdkAppIdBuyList, :PackageBuyList, :RequestId

        def initialize(totalcount=nil, sdkappidbuylist=nil, packagebuylist=nil, requestid=nil)
          @TotalCount = totalcount
          @SdkAppIdBuyList = sdkappidbuylist
          @PackageBuyList = packagebuylist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['SdkAppIdBuyList'].nil?
            @SdkAppIdBuyList = []
            params['SdkAppIdBuyList'].each do |i|
              sdkappidbuyinfo_tmp = SdkAppIdBuyInfo.new
              sdkappidbuyinfo_tmp.deserialize(i)
              @SdkAppIdBuyList << sdkappidbuyinfo_tmp
            end
          end
          unless params['PackageBuyList'].nil?
            @PackageBuyList = []
            params['PackageBuyList'].each do |i|
              packagebuyinfo_tmp = PackageBuyInfo.new
              packagebuyinfo_tmp.deserialize(i)
              @PackageBuyList << packagebuyinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCallInMetrics请求参数结构体
      class DescribeCallInMetricsRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param EnabledSkillGroup: 是否返回技能组维度信息，默认“是”
        # @type EnabledSkillGroup: Boolean
        # @param EnabledNumber: 是否返回线路维度信息，默认“否”
        # @type EnabledNumber: Boolean
        # @param GroupIdList: 筛选技能组列表
        # @type GroupIdList: Array

        attr_accessor :SdkAppId, :EnabledSkillGroup, :EnabledNumber, :GroupIdList

        def initialize(sdkappid=nil, enabledskillgroup=nil, enablednumber=nil, groupidlist=nil)
          @SdkAppId = sdkappid
          @EnabledSkillGroup = enabledskillgroup
          @EnabledNumber = enablednumber
          @GroupIdList = groupidlist
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @EnabledSkillGroup = params['EnabledSkillGroup']
          @EnabledNumber = params['EnabledNumber']
          @GroupIdList = params['GroupIdList']
        end
      end

      # DescribeCallInMetrics返回参数结构体
      class DescribeCallInMetricsResponse < TencentCloud::Common::AbstractModel
        # @param Timestamp: 时间戳
        # @type Timestamp: Integer
        # @param TotalMetrics: 总体指标
        # @type TotalMetrics: :class:`Tencentcloud::Ccc.v20200210.models.CallInMetrics`
        # @param NumberMetrics: 线路维度指标
        # @type NumberMetrics: Array
        # @param SkillGroupMetrics: 技能组维度指标
        # @type SkillGroupMetrics: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Timestamp, :TotalMetrics, :NumberMetrics, :SkillGroupMetrics, :RequestId

        def initialize(timestamp=nil, totalmetrics=nil, numbermetrics=nil, skillgroupmetrics=nil, requestid=nil)
          @Timestamp = timestamp
          @TotalMetrics = totalmetrics
          @NumberMetrics = numbermetrics
          @SkillGroupMetrics = skillgroupmetrics
          @RequestId = requestid
        end

        def deserialize(params)
          @Timestamp = params['Timestamp']
          unless params['TotalMetrics'].nil?
            @TotalMetrics = CallInMetrics.new
            @TotalMetrics.deserialize(params['TotalMetrics'])
          end
          unless params['NumberMetrics'].nil?
            @NumberMetrics = []
            params['NumberMetrics'].each do |i|
              callinnumbermetrics_tmp = CallInNumberMetrics.new
              callinnumbermetrics_tmp.deserialize(i)
              @NumberMetrics << callinnumbermetrics_tmp
            end
          end
          unless params['SkillGroupMetrics'].nil?
            @SkillGroupMetrics = []
            params['SkillGroupMetrics'].each do |i|
              callinskillgroupmetrics_tmp = CallInSkillGroupMetrics.new
              callinskillgroupmetrics_tmp.deserialize(i)
              @SkillGroupMetrics << callinskillgroupmetrics_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCarrierPrivilegeNumberApplicants请求参数结构体
      class DescribeCarrierPrivilegeNumberApplicantsRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param PageNumber: 默认0，从0开始
        # @type PageNumber: Integer
        # @param PageSize: 默认10，最大100
        # @type PageSize: Integer
        # @param Filters: 筛选条件,Name支持ApplicantId,PhoneNumber(按号码模糊查找)
        # @type Filters: Array

        attr_accessor :SdkAppId, :PageNumber, :PageSize, :Filters

        def initialize(sdkappid=nil, pagenumber=nil, pagesize=nil, filters=nil)
          @SdkAppId = sdkappid
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Filters = filters
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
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

      # DescribeCarrierPrivilegeNumberApplicants返回参数结构体
      class DescribeCarrierPrivilegeNumberApplicantsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 筛选出的总申请单数量
        # @type TotalCount: Integer
        # @param Applicants: 申请单列表
        # @type Applicants: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Applicants, :RequestId

        def initialize(totalcount=nil, applicants=nil, requestid=nil)
          @TotalCount = totalcount
          @Applicants = applicants
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Applicants'].nil?
            @Applicants = []
            params['Applicants'].each do |i|
              carrierprivilegenumberapplicant_tmp = CarrierPrivilegeNumberApplicant.new
              carrierprivilegenumberapplicant_tmp.deserialize(i)
              @Applicants << carrierprivilegenumberapplicant_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeChatMessages请求参数结构体
      class DescribeChatMessagesRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID，可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param InstanceId: 实例 ID（废弃）
        # @type InstanceId: Integer
        # @param CdrId: 服务记录ID（废弃）
        # @type CdrId: String
        # @param Limit: 返回记录条数，最大为100 默认20
        # @type Limit: Integer
        # @param Offset: 返回记录偏移，默认为 0
        # @type Offset: Integer
        # @param Order: 1为从早到晚，2为从晚到早，默认为2
        # @type Order: Integer
        # @param SessionId: 服务记录 SessionID
        # @type SessionId: String

        attr_accessor :SdkAppId, :InstanceId, :CdrId, :Limit, :Offset, :Order, :SessionId
        extend Gem::Deprecate
        deprecate :InstanceId, :none, 2026, 11
        deprecate :InstanceId=, :none, 2026, 11
        deprecate :CdrId, :none, 2026, 11
        deprecate :CdrId=, :none, 2026, 11

        def initialize(sdkappid=nil, instanceid=nil, cdrid=nil, limit=nil, offset=nil, order=nil, sessionid=nil)
          @SdkAppId = sdkappid
          @InstanceId = instanceid
          @CdrId = cdrid
          @Limit = limit
          @Offset = offset
          @Order = order
          @SessionId = sessionid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @InstanceId = params['InstanceId']
          @CdrId = params['CdrId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Order = params['Order']
          @SessionId = params['SessionId']
        end
      end

      # DescribeChatMessages返回参数结构体
      class DescribeChatMessagesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总记录数
        # @type TotalCount: Integer
        # @param Messages: 消息列表
        # @type Messages: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Messages, :RequestId

        def initialize(totalcount=nil, messages=nil, requestid=nil)
          @TotalCount = totalcount
          @Messages = messages
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Messages'].nil?
            @Messages = []
            params['Messages'].each do |i|
              messagebody_tmp = MessageBody.new
              messagebody_tmp.deserialize(i)
              @Messages << messagebody_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCompanyList请求参数结构体
      class DescribeCompanyListRequest < TencentCloud::Common::AbstractModel
        # @param PageSize: 分页尺寸，上限 100
        # @type PageSize: Integer
        # @param PageNumber: 分页页码，从 0 开始
        # @type PageNumber: Integer
        # @param CompanyName: 公司名称
        # @type CompanyName: Array
        # @param State: 审核状态，1-待审核，2-审核通过，3-驳回
        # @type State: Array
        # @param ApplyID: 申请ID
        # @type ApplyID: Array

        attr_accessor :PageSize, :PageNumber, :CompanyName, :State, :ApplyID

        def initialize(pagesize=nil, pagenumber=nil, companyname=nil, state=nil, applyid=nil)
          @PageSize = pagesize
          @PageNumber = pagenumber
          @CompanyName = companyname
          @State = state
          @ApplyID = applyid
        end

        def deserialize(params)
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
          @CompanyName = params['CompanyName']
          @State = params['State']
          @ApplyID = params['ApplyID']
        end
      end

      # DescribeCompanyList返回参数结构体
      class DescribeCompanyListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param CompanyInfo: 企业资质审核信息
        # @type CompanyInfo: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :CompanyInfo, :RequestId

        def initialize(totalcount=nil, companyinfo=nil, requestid=nil)
          @TotalCount = totalcount
          @CompanyInfo = companyinfo
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['CompanyInfo'].nil?
            @CompanyInfo = []
            params['CompanyInfo'].each do |i|
              companystateinfo_tmp = CompanyStateInfo.new
              companystateinfo_tmp.deserialize(i)
              @CompanyInfo << companystateinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeExtension请求参数结构体
      class DescribeExtensionRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param ExtensionId: 分机号
        # @type ExtensionId: String

        attr_accessor :SdkAppId, :ExtensionId

        def initialize(sdkappid=nil, extensionid=nil)
          @SdkAppId = sdkappid
          @ExtensionId = extensionid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @ExtensionId = params['ExtensionId']
        end
      end

      # DescribeExtension返回参数结构体
      class DescribeExtensionResponse < TencentCloud::Common::AbstractModel
        # @param ExtensionId: 分机号
        # @type ExtensionId: String
        # @param ExtensionDomain: 域名
        # @type ExtensionDomain: String
        # @param Password: 注册密码
        # @type Password: String
        # @param OutboundProxy: 代理服务器地址
        # @type OutboundProxy: String
        # @param Transport: 传输协议
        # @type Transport: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ExtensionId, :ExtensionDomain, :Password, :OutboundProxy, :Transport, :RequestId

        def initialize(extensionid=nil, extensiondomain=nil, password=nil, outboundproxy=nil, transport=nil, requestid=nil)
          @ExtensionId = extensionid
          @ExtensionDomain = extensiondomain
          @Password = password
          @OutboundProxy = outboundproxy
          @Transport = transport
          @RequestId = requestid
        end

        def deserialize(params)
          @ExtensionId = params['ExtensionId']
          @ExtensionDomain = params['ExtensionDomain']
          @Password = params['Password']
          @OutboundProxy = params['OutboundProxy']
          @Transport = params['Transport']
          @RequestId = params['RequestId']
        end
      end

      # DescribeExtensions请求参数结构体
      class DescribeExtensionsRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param PageNumber: 分页页号（从0开始）
        # @type PageNumber: Integer
        # @param ExtensionIds: 筛选分机号列表
        # @type ExtensionIds: Array
        # @param PageSize: 分页大小
        # @type PageSize: Integer
        # @param FuzzingKeyWord: 模糊查询字段（模糊查询分机号、分机名称、坐席邮箱、坐席名称）
        # @type FuzzingKeyWord: String
        # @param IsNeedStatus: 是否需要返回话机当前状态
        # @type IsNeedStatus: Boolean

        attr_accessor :SdkAppId, :PageNumber, :ExtensionIds, :PageSize, :FuzzingKeyWord, :IsNeedStatus

        def initialize(sdkappid=nil, pagenumber=nil, extensionids=nil, pagesize=nil, fuzzingkeyword=nil, isneedstatus=nil)
          @SdkAppId = sdkappid
          @PageNumber = pagenumber
          @ExtensionIds = extensionids
          @PageSize = pagesize
          @FuzzingKeyWord = fuzzingkeyword
          @IsNeedStatus = isneedstatus
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @PageNumber = params['PageNumber']
          @ExtensionIds = params['ExtensionIds']
          @PageSize = params['PageSize']
          @FuzzingKeyWord = params['FuzzingKeyWord']
          @IsNeedStatus = params['IsNeedStatus']
        end
      end

      # DescribeExtensions返回参数结构体
      class DescribeExtensionsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 查询总数
        # @type Total: Integer
        # @param ExtensionList: 话机信息列表
        # @type ExtensionList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :ExtensionList, :RequestId

        def initialize(total=nil, extensionlist=nil, requestid=nil)
          @Total = total
          @ExtensionList = extensionlist
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['ExtensionList'].nil?
            @ExtensionList = []
            params['ExtensionList'].each do |i|
              extensioninfo_tmp = ExtensionInfo.new
              extensioninfo_tmp.deserialize(i)
              @ExtensionList << extensioninfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeFlashSMSList请求参数结构体
      class DescribeFlashSMSListRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: <p>应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc</p>
        # @type SdkAppId: Integer
        # @param StartTimestamp: <p>起始时间戳，Unix 秒级时间戳，最大支持近180天。</p>
        # @type StartTimestamp: Integer
        # @param EndTimestamp: <p>结束时间戳，Unix 秒级时间戳，结束时间与开始时间的区间范围小于90天。</p>
        # @type EndTimestamp: Integer
        # @param DeliveryNumber: <p>闪信投递号码（被叫号码）</p>
        # @type DeliveryNumber: String
        # @param ServingNumber: <p>呼叫关联的系统号码</p>
        # @type ServingNumber: String
        # @param SessionId: <p>会话 ID</p>
        # @type SessionId: String
        # @param DeliveryStatus: <p>投递结果 1 为成功，其他为失败</p>
        # @type DeliveryStatus: Integer
        # @param PageSize: <p>分页大小，默认 20，最大 1000</p><p>取值范围：[20, 1000]</p><p>单位：条</p><p>默认值：20</p>
        # @type PageSize: Integer
        # @param PageNumber: <p>分页页码，从 0 开始</p>
        # @type PageNumber: Integer

        attr_accessor :SdkAppId, :StartTimestamp, :EndTimestamp, :DeliveryNumber, :ServingNumber, :SessionId, :DeliveryStatus, :PageSize, :PageNumber

        def initialize(sdkappid=nil, starttimestamp=nil, endtimestamp=nil, deliverynumber=nil, servingnumber=nil, sessionid=nil, deliverystatus=nil, pagesize=nil, pagenumber=nil)
          @SdkAppId = sdkappid
          @StartTimestamp = starttimestamp
          @EndTimestamp = endtimestamp
          @DeliveryNumber = deliverynumber
          @ServingNumber = servingnumber
          @SessionId = sessionid
          @DeliveryStatus = deliverystatus
          @PageSize = pagesize
          @PageNumber = pagenumber
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @StartTimestamp = params['StartTimestamp']
          @EndTimestamp = params['EndTimestamp']
          @DeliveryNumber = params['DeliveryNumber']
          @ServingNumber = params['ServingNumber']
          @SessionId = params['SessionId']
          @DeliveryStatus = params['DeliveryStatus']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
        end
      end

      # DescribeFlashSMSList返回参数结构体
      class DescribeFlashSMSListResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>记录总数</p>
        # @type Total: Integer
        # @param FlashSMSList: <p>闪信记录列表</p>
        # @type FlashSMSList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :FlashSMSList, :RequestId

        def initialize(total=nil, flashsmslist=nil, requestid=nil)
          @Total = total
          @FlashSMSList = flashsmslist
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['FlashSMSList'].nil?
            @FlashSMSList = []
            params['FlashSMSList'].each do |i|
              flashsmsrecord_tmp = FlashSMSRecord.new
              flashsmsrecord_tmp.deserialize(i)
              @FlashSMSList << flashsmsrecord_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeIMCdrList请求参数结构体
      class DescribeIMCdrListRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param StartTimestamp: 起始时间（必填），Unix 秒级时间戳
        # @type StartTimestamp: Integer
        # @param EndTimestamp: 结束时间（必填），Unix 秒级时间戳
        # @type EndTimestamp: Integer
        # @param Limit: 返回记录条数，最大为100默认20
        # @type Limit: Integer
        # @param Offset: 返回记录偏移，默认为 0
        # @type Offset: Integer
        # @param Type: 1为全媒体，2为文本客服，不填则查询全部
        # @type Type: Integer

        attr_accessor :SdkAppId, :StartTimestamp, :EndTimestamp, :Limit, :Offset, :Type

        def initialize(sdkappid=nil, starttimestamp=nil, endtimestamp=nil, limit=nil, offset=nil, type=nil)
          @SdkAppId = sdkappid
          @StartTimestamp = starttimestamp
          @EndTimestamp = endtimestamp
          @Limit = limit
          @Offset = offset
          @Type = type
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @StartTimestamp = params['StartTimestamp']
          @EndTimestamp = params['EndTimestamp']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Type = params['Type']
        end
      end

      # DescribeIMCdrList返回参数结构体
      class DescribeIMCdrListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总记录数
        # @type TotalCount: Integer
        # @param IMCdrList: 服务记录列表
        # @type IMCdrList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :IMCdrList, :RequestId

        def initialize(totalcount=nil, imcdrlist=nil, requestid=nil)
          @TotalCount = totalcount
          @IMCdrList = imcdrlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['IMCdrList'].nil?
            @IMCdrList = []
            params['IMCdrList'].each do |i|
              imcdrinfo_tmp = IMCdrInfo.new
              imcdrinfo_tmp.deserialize(i)
              @IMCdrList << imcdrinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeIMCdrs请求参数结构体
      class DescribeIMCdrsRequest < TencentCloud::Common::AbstractModel
        # @param StartTimestamp: 起始时间（必填），Unix 秒级时间戳
        # @type StartTimestamp: Integer
        # @param EndTimestamp: 结束时间（必填），Unix 秒级时间戳
        # @type EndTimestamp: Integer
        # @param InstanceId: 实例 ID（废弃）
        # @type InstanceId: Integer
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param Limit: 返回记录条数，最大为100默认20
        # @type Limit: Integer
        # @param Offset: 返回记录偏移，默认为 0
        # @type Offset: Integer
        # @param Type: 1为全媒体，2为文本客服，不填则查询全部
        # @type Type: Integer

        attr_accessor :StartTimestamp, :EndTimestamp, :InstanceId, :SdkAppId, :Limit, :Offset, :Type
        extend Gem::Deprecate
        deprecate :InstanceId, :none, 2026, 11
        deprecate :InstanceId=, :none, 2026, 11

        def initialize(starttimestamp=nil, endtimestamp=nil, instanceid=nil, sdkappid=nil, limit=nil, offset=nil, type=nil)
          @StartTimestamp = starttimestamp
          @EndTimestamp = endtimestamp
          @InstanceId = instanceid
          @SdkAppId = sdkappid
          @Limit = limit
          @Offset = offset
          @Type = type
        end

        def deserialize(params)
          @StartTimestamp = params['StartTimestamp']
          @EndTimestamp = params['EndTimestamp']
          @InstanceId = params['InstanceId']
          @SdkAppId = params['SdkAppId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Type = params['Type']
        end
      end

      # DescribeIMCdrs返回参数结构体
      class DescribeIMCdrsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总记录数
        # @type TotalCount: Integer
        # @param IMCdrs: 服务记录列表
        # @type IMCdrs: Array
        # @param IMCdrList: 服务记录列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IMCdrList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :IMCdrs, :IMCdrList, :RequestId
        extend Gem::Deprecate
        deprecate :IMCdrs, :none, 2026, 11
        deprecate :IMCdrs=, :none, 2026, 11

        def initialize(totalcount=nil, imcdrs=nil, imcdrlist=nil, requestid=nil)
          @TotalCount = totalcount
          @IMCdrs = imcdrs
          @IMCdrList = imcdrlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['IMCdrs'].nil?
            @IMCdrs = []
            params['IMCdrs'].each do |i|
              imcdrinfo_tmp = IMCdrInfo.new
              imcdrinfo_tmp.deserialize(i)
              @IMCdrs << imcdrinfo_tmp
            end
          end
          unless params['IMCdrList'].nil?
            @IMCdrList = []
            params['IMCdrList'].each do |i|
              imcdrinfo_tmp = IMCdrInfo.new
              imcdrinfo_tmp.deserialize(i)
              @IMCdrList << imcdrinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeIvrAudioList请求参数结构体
      class DescribeIvrAudioListRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param PageSize: 分页尺寸，上限 50
        # @type PageSize: Integer
        # @param PageNumber: 分页页码，从 0 开始
        # @type PageNumber: Integer
        # @param CustomFileName: 文件别名
        # @type CustomFileName: Array
        # @param AudioFileName: 文件名
        # @type AudioFileName: Array
        # @param FileId: 文件ID
        # @type FileId: Array

        attr_accessor :SdkAppId, :PageSize, :PageNumber, :CustomFileName, :AudioFileName, :FileId

        def initialize(sdkappid=nil, pagesize=nil, pagenumber=nil, customfilename=nil, audiofilename=nil, fileid=nil)
          @SdkAppId = sdkappid
          @PageSize = pagesize
          @PageNumber = pagenumber
          @CustomFileName = customfilename
          @AudioFileName = audiofilename
          @FileId = fileid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
          @CustomFileName = params['CustomFileName']
          @AudioFileName = params['AudioFileName']
          @FileId = params['FileId']
        end
      end

      # DescribeIvrAudioList返回参数结构体
      class DescribeIvrAudioListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param FileInfo: 文件信息
        # @type FileInfo: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :FileInfo, :RequestId

        def initialize(totalcount=nil, fileinfo=nil, requestid=nil)
          @TotalCount = totalcount
          @FileInfo = fileinfo
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['FileInfo'].nil?
            @FileInfo = []
            params['FileInfo'].each do |i|
              audiofileinfo_tmp = AudioFileInfo.new
              audiofileinfo_tmp.deserialize(i)
              @FileInfo << audiofileinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeNumbers请求参数结构体
      class DescribeNumbersRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: <p>应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc</p>
        # @type SdkAppId: Integer
        # @param PageNumber: <p>页数，从0开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>分页大小，默认20</p>
        # @type PageSize: Integer

        attr_accessor :SdkAppId, :PageNumber, :PageSize

        def initialize(sdkappid=nil, pagenumber=nil, pagesize=nil)
          @SdkAppId = sdkappid
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # DescribeNumbers返回参数结构体
      class DescribeNumbersResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数量</p>
        # @type TotalCount: Integer
        # @param Numbers: <p>号码列表</p>
        # @type Numbers: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Numbers, :RequestId

        def initialize(totalcount=nil, numbers=nil, requestid=nil)
          @TotalCount = totalcount
          @Numbers = numbers
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Numbers'].nil?
            @Numbers = []
            params['Numbers'].each do |i|
              numberinfo_tmp = NumberInfo.new
              numberinfo_tmp.deserialize(i)
              @Numbers << numberinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePSTNActiveSessionList请求参数结构体
      class DescribePSTNActiveSessionListRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param Offset: 数据偏移
        # @type Offset: Integer
        # @param Limit: 返回的数据条数，最大 25
        # @type Limit: Integer

        attr_accessor :SdkAppId, :Offset, :Limit

        def initialize(sdkappid=nil, offset=nil, limit=nil)
          @SdkAppId = sdkappid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribePSTNActiveSessionList返回参数结构体
      class DescribePSTNActiveSessionListResponse < TencentCloud::Common::AbstractModel
        # @param Total: 列表总条数
        # @type Total: Integer
        # @param Sessions: 列表内容
        # @type Sessions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Sessions, :RequestId

        def initialize(total=nil, sessions=nil, requestid=nil)
          @Total = total
          @Sessions = sessions
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Sessions'].nil?
            @Sessions = []
            params['Sessions'].each do |i|
              pstnsessioninfo_tmp = PSTNSessionInfo.new
              pstnsessioninfo_tmp.deserialize(i)
              @Sessions << pstnsessioninfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePredictiveDialingCampaign请求参数结构体
      class DescribePredictiveDialingCampaignRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: <p>应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc</p>
        # @type SdkAppId: Integer
        # @param CampaignId: <p>任务 ID</p>
        # @type CampaignId: Integer

        attr_accessor :SdkAppId, :CampaignId

        def initialize(sdkappid=nil, campaignid=nil)
          @SdkAppId = sdkappid
          @CampaignId = campaignid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @CampaignId = params['CampaignId']
        end
      end

      # DescribePredictiveDialingCampaign返回参数结构体
      class DescribePredictiveDialingCampaignResponse < TencentCloud::Common::AbstractModel
        # @param CampaignId: <p>任务 ID</p>
        # @type CampaignId: Integer
        # @param Name: <p>任务名称</p>
        # @type Name: String
        # @param CallOrder: <p>被叫呼叫顺序 0 随机 1 顺序</p>
        # @type CallOrder: Integer
        # @param SkillGroupId: <p>使用的座席技能组 ID</p>
        # @type SkillGroupId: Integer
        # @param IVRId: <p>指定的 IVR ID</p>
        # @type IVRId: Integer
        # @param Priority: <p>相同应用内多个任务运行优先级，从高到底 1 - 5</p>
        # @type Priority: Integer
        # @param ExpectedAbandonRate: <p>预期呼损率，百分比，5 - 50</p>
        # @type ExpectedAbandonRate: Integer
        # @param RetryTimes: <p>呼叫重试次数，0 - 2</p>
        # @type RetryTimes: Integer
        # @param RetryInterval: <p>呼叫重试间隔时间，单位秒，60 - 86400</p>
        # @type RetryInterval: Integer
        # @param StartTime: <p>任务启动时间，Unix 时间戳，到此时间后会自动启动任务</p>
        # @type StartTime: Integer
        # @param EndTime: <p>任务结束时间，Unix 时间戳，到此时间后会自动终止任务</p>
        # @type EndTime: Integer
        # @param Variables: <p>自定义变量</p>
        # @type Variables: Array
        # @param UUI: <p>UUI</p>
        # @type UUI: String
        # @param Status: <p>任务状态</p><p>枚举值：</p><ul><li>0： 待开始 </li><li>1： 进行中</li><li>2： 已暂停</li><li>3： 已终止</li><li>4： 已完成</li></ul>
        # @type Status: Integer
        # @param StatusReason: <p>任务状态原因 0 正常 1 手动结束 2 超时结束</p>
        # @type StatusReason: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CampaignId, :Name, :CallOrder, :SkillGroupId, :IVRId, :Priority, :ExpectedAbandonRate, :RetryTimes, :RetryInterval, :StartTime, :EndTime, :Variables, :UUI, :Status, :StatusReason, :RequestId

        def initialize(campaignid=nil, name=nil, callorder=nil, skillgroupid=nil, ivrid=nil, priority=nil, expectedabandonrate=nil, retrytimes=nil, retryinterval=nil, starttime=nil, endtime=nil, variables=nil, uui=nil, status=nil, statusreason=nil, requestid=nil)
          @CampaignId = campaignid
          @Name = name
          @CallOrder = callorder
          @SkillGroupId = skillgroupid
          @IVRId = ivrid
          @Priority = priority
          @ExpectedAbandonRate = expectedabandonrate
          @RetryTimes = retrytimes
          @RetryInterval = retryinterval
          @StartTime = starttime
          @EndTime = endtime
          @Variables = variables
          @UUI = uui
          @Status = status
          @StatusReason = statusreason
          @RequestId = requestid
        end

        def deserialize(params)
          @CampaignId = params['CampaignId']
          @Name = params['Name']
          @CallOrder = params['CallOrder']
          @SkillGroupId = params['SkillGroupId']
          @IVRId = params['IVRId']
          @Priority = params['Priority']
          @ExpectedAbandonRate = params['ExpectedAbandonRate']
          @RetryTimes = params['RetryTimes']
          @RetryInterval = params['RetryInterval']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          unless params['Variables'].nil?
            @Variables = []
            params['Variables'].each do |i|
              variable_tmp = Variable.new
              variable_tmp.deserialize(i)
              @Variables << variable_tmp
            end
          end
          @UUI = params['UUI']
          @Status = params['Status']
          @StatusReason = params['StatusReason']
          @RequestId = params['RequestId']
        end
      end

      # 查询预测式外呼任务列表元素
      class DescribePredictiveDialingCampaignsElement < TencentCloud::Common::AbstractModel
        # @param CampaignId: 任务 ID
        # @type CampaignId: Integer
        # @param Name: 任务名称
        # @type Name: String
        # @param Status: 任务状态 0 待开始 1 进行中 2 已暂停 3 已终止 4 已完成
        # @type Status: Integer
        # @param StatusReason: 任务状态原因 0 正常 1 手动结束 2 超时结束
        # @type StatusReason: Integer
        # @param CalleeCount: 被叫号码个数
        # @type CalleeCount: Integer
        # @param FinishedCalleeCount: 已完成的被叫个数
        # @type FinishedCalleeCount: Integer
        # @param Priority: 相同应用内多个任务运行优先级，从高到底 1 - 5
        # @type Priority: Integer
        # @param SkillGroupId: 使用的座席技能组 ID
        # @type SkillGroupId: Integer

        attr_accessor :CampaignId, :Name, :Status, :StatusReason, :CalleeCount, :FinishedCalleeCount, :Priority, :SkillGroupId

        def initialize(campaignid=nil, name=nil, status=nil, statusreason=nil, calleecount=nil, finishedcalleecount=nil, priority=nil, skillgroupid=nil)
          @CampaignId = campaignid
          @Name = name
          @Status = status
          @StatusReason = statusreason
          @CalleeCount = calleecount
          @FinishedCalleeCount = finishedcalleecount
          @Priority = priority
          @SkillGroupId = skillgroupid
        end

        def deserialize(params)
          @CampaignId = params['CampaignId']
          @Name = params['Name']
          @Status = params['Status']
          @StatusReason = params['StatusReason']
          @CalleeCount = params['CalleeCount']
          @FinishedCalleeCount = params['FinishedCalleeCount']
          @Priority = params['Priority']
          @SkillGroupId = params['SkillGroupId']
        end
      end

      # DescribePredictiveDialingCampaigns请求参数结构体
      class DescribePredictiveDialingCampaignsRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: <p>应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc</p>
        # @type SdkAppId: Integer
        # @param PageSize: <p>分页尺寸，最大为 100</p>
        # @type PageSize: Integer
        # @param PageNumber: <p>分页页码，从 0 开始</p>
        # @type PageNumber: Integer
        # @param Name: <p>查询任务列表名称关键字</p>
        # @type Name: String
        # @param SkillGroupId: <p>查询任务列表技能组 ID</p>
        # @type SkillGroupId: Integer
        # @param CampaignId: <p>任务 ID</p>
        # @type CampaignId: Integer

        attr_accessor :SdkAppId, :PageSize, :PageNumber, :Name, :SkillGroupId, :CampaignId

        def initialize(sdkappid=nil, pagesize=nil, pagenumber=nil, name=nil, skillgroupid=nil, campaignid=nil)
          @SdkAppId = sdkappid
          @PageSize = pagesize
          @PageNumber = pagenumber
          @Name = name
          @SkillGroupId = skillgroupid
          @CampaignId = campaignid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
          @Name = params['Name']
          @SkillGroupId = params['SkillGroupId']
          @CampaignId = params['CampaignId']
        end
      end

      # DescribePredictiveDialingCampaigns返回参数结构体
      class DescribePredictiveDialingCampaignsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>数据总量</p>
        # @type TotalCount: Integer
        # @param CampaignList: <p>数据</p>
        # @type CampaignList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :CampaignList, :RequestId

        def initialize(totalcount=nil, campaignlist=nil, requestid=nil)
          @TotalCount = totalcount
          @CampaignList = campaignlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['CampaignList'].nil?
            @CampaignList = []
            params['CampaignList'].each do |i|
              describepredictivedialingcampaignselement_tmp = DescribePredictiveDialingCampaignsElement.new
              describepredictivedialingcampaignselement_tmp.deserialize(i)
              @CampaignList << describepredictivedialingcampaignselement_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePredictiveDialingSessions请求参数结构体
      class DescribePredictiveDialingSessionsRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param CampaignId: 生成的任务 ID
        # @type CampaignId: Integer
        # @param PageSize: 分页尺寸，最大为 1000
        # @type PageSize: Integer
        # @param PageNumber: 分页页码，从 0 开始
        # @type PageNumber: Integer

        attr_accessor :SdkAppId, :CampaignId, :PageSize, :PageNumber

        def initialize(sdkappid=nil, campaignid=nil, pagesize=nil, pagenumber=nil)
          @SdkAppId = sdkappid
          @CampaignId = campaignid
          @PageSize = pagesize
          @PageNumber = pagenumber
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @CampaignId = params['CampaignId']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
        end
      end

      # DescribePredictiveDialingSessions返回参数结构体
      class DescribePredictiveDialingSessionsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 数据总量
        # @type TotalCount: Integer
        # @param SessionList: 呼叫的 session id 列表，通过 https://cloud.tencent.com/document/product/679/47714 可以批量获取呼叫详细话单
        # @type SessionList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SessionList, :RequestId

        def initialize(totalcount=nil, sessionlist=nil, requestid=nil)
          @TotalCount = totalcount
          @SessionList = sessionlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @SessionList = params['SessionList']
          @RequestId = params['RequestId']
        end
      end

      # DescribeProtectedTelCdr请求参数结构体
      class DescribeProtectedTelCdrRequest < TencentCloud::Common::AbstractModel
        # @param StartTimeStamp: 起始时间戳，Unix 秒级时间戳
        # @type StartTimeStamp: Integer
        # @param EndTimeStamp: 结束时间戳，Unix 秒级时间戳
        # @type EndTimeStamp: Integer
        # @param SdkAppId: 应用 ID，可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param PageSize: 分页尺寸，上限 100
        # @type PageSize: Integer
        # @param PageNumber: 分页页码，从 0 开始
        # @type PageNumber: Integer

        attr_accessor :StartTimeStamp, :EndTimeStamp, :SdkAppId, :PageSize, :PageNumber

        def initialize(starttimestamp=nil, endtimestamp=nil, sdkappid=nil, pagesize=nil, pagenumber=nil)
          @StartTimeStamp = starttimestamp
          @EndTimeStamp = endtimestamp
          @SdkAppId = sdkappid
          @PageSize = pagesize
          @PageNumber = pagenumber
        end

        def deserialize(params)
          @StartTimeStamp = params['StartTimeStamp']
          @EndTimeStamp = params['EndTimeStamp']
          @SdkAppId = params['SdkAppId']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
        end
      end

      # DescribeProtectedTelCdr返回参数结构体
      class DescribeProtectedTelCdrResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 话单记录总数
        # @type TotalCount: Integer
        # @param TelCdrs: 话单记录
        # @type TelCdrs: Array
        # @param TelCdrList: 话单记录
        # @type TelCdrList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :TelCdrs, :TelCdrList, :RequestId
        extend Gem::Deprecate
        deprecate :TelCdrs, :none, 2026, 11
        deprecate :TelCdrs=, :none, 2026, 11

        def initialize(totalcount=nil, telcdrs=nil, telcdrlist=nil, requestid=nil)
          @TotalCount = totalcount
          @TelCdrs = telcdrs
          @TelCdrList = telcdrlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['TelCdrs'].nil?
            @TelCdrs = []
            params['TelCdrs'].each do |i|
              telcdrinfo_tmp = TelCdrInfo.new
              telcdrinfo_tmp.deserialize(i)
              @TelCdrs << telcdrinfo_tmp
            end
          end
          unless params['TelCdrList'].nil?
            @TelCdrList = []
            params['TelCdrList'].each do |i|
              telcdrinfo_tmp = TelCdrInfo.new
              telcdrinfo_tmp.deserialize(i)
              @TelCdrList << telcdrinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSessionDetail请求参数结构体
      class DescribeSessionDetailRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: <p>应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc</p>
        # @type SdkAppId: Integer
        # @param SessionId: <p>通话的 session id</p>
        # @type SessionId: String
        # @param StartTimestamp: <p>起始时间戳，Unix 秒级时间戳，最大支持近180天。</p>
        # @type StartTimestamp: Integer
        # @param EndTimestamp: <p>结束时间戳，Unix 秒级时间戳，结束时间与开始时间的区间范围小于90天。</p>
        # @type EndTimestamp: Integer

        attr_accessor :SdkAppId, :SessionId, :StartTimestamp, :EndTimestamp

        def initialize(sdkappid=nil, sessionid=nil, starttimestamp=nil, endtimestamp=nil)
          @SdkAppId = sdkappid
          @SessionId = sessionid
          @StartTimestamp = starttimestamp
          @EndTimestamp = endtimestamp
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @SessionId = params['SessionId']
          @StartTimestamp = params['StartTimestamp']
          @EndTimestamp = params['EndTimestamp']
        end
      end

      # DescribeSessionDetail返回参数结构体
      class DescribeSessionDetailResponse < TencentCloud::Common::AbstractModel
        # @param Caller: <p>主叫号码</p>
        # @type Caller: String
        # @param Callee: <p>被叫号码</p>
        # @type Callee: String
        # @param CallType: <p>通话类型 1 呼出 2 呼入 3 音频呼入 5 预测式外呼 6 内线呼叫</p>
        # @type CallType: Integer
        # @param StartTimeStamp: <p>开始时间戳，Unix 秒级时间戳</p>
        # @type StartTimeStamp: Integer
        # @param RingTimestamp: <p>振铃时间戳，UNIX 秒级时间戳</p>
        # @type RingTimestamp: Integer
        # @param AcceptTimestamp: <p>接听时间戳，UNIX 秒级时间戳</p>
        # @type AcceptTimestamp: Integer
        # @param EndedTimestamp: <p>结束时间戳，UNIX 秒级时间戳</p>
        # @type EndedTimestamp: Integer
        # @param QueuedTimestamp: <p>进入排队时间，Unix 秒级时间戳</p>
        # @type QueuedTimestamp: Integer
        # @param StaffUserId: <p>座席账号</p>
        # @type StaffUserId: String
        # @param EndStatus: <p>参考 DescribeTelCdr 接口 EndStatus 字段</p>
        # @type EndStatus: Integer
        # @param QueuedSkillGroupId: <p>排队技能组 ID</p>
        # @type QueuedSkillGroupId: Integer
        # @param QueuedSkillGroupName: <p>排队技能组名称</p>
        # @type QueuedSkillGroupName: String
        # @param RecordURL: <p>录音链接，带鉴权和有效期，获取之后请在24 小时内拉取，不要持久化此链接。如此链接已过期，请重新调用此接口获取新的链接</p>
        # @type RecordURL: String
        # @param CustomRecordURL: <p>录音转存第三方 COS 链接</p>
        # @type CustomRecordURL: String
        # @param AsrURL: <p>录音文本信息链接，带鉴权和有效期，获取之后请在24 小时拉取，不要持久化此链接。如此链接已过期，请重新调用此接口获取新的链接</p>
        # @type AsrURL: String
        # @param VoicemailRecordURL: <p>语音留言录音链接</p>
        # @type VoicemailRecordURL: Array
        # @param VoicemailAsrURL: <p>语音留言录音文本信息链接，需在控制台购买离线语音识别套餐包并开启离线语音识别开关</p>
        # @type VoicemailAsrURL: Array
        # @param IVRKeyPressed: <p>IVR 按键信息</p>
        # @type IVRKeyPressed: Array
        # @param PostIVRKeyPressed: <p>满意度按键信息</p>
        # @type PostIVRKeyPressed: Array
        # @param HungUpSide: <p>挂机方 seat 座席 user 用户 system 系统</p>
        # @type HungUpSide: String
        # @param UUI: <p>客户自定义数据（User-to-User Interface）</p>
        # @type UUI: String
        # @param Events: <p>通话中的事件列表</p>
        # @type Events: Array
        # @param ServeParticipants: <p>服务参与者列表</p>
        # @type ServeParticipants: Array
        # @param SysHangupReason: <p>接通后系统挂断原因状态码</p><p><a href="https://cloud.tencent.com/document/product/679/123938">详见</a></p>
        # @type SysHangupReason: Integer
        # @param SysHangupReasonString: <p>接通后系统挂断原因</p><p><a href="https://cloud.tencent.com/document/product/679/123938">详见</a></p>
        # @type SysHangupReasonString: String
        # @param EndStatusV2: <p>通话结束状态V2（灰度中）</p>
        # @type EndStatusV2: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Caller, :Callee, :CallType, :StartTimeStamp, :RingTimestamp, :AcceptTimestamp, :EndedTimestamp, :QueuedTimestamp, :StaffUserId, :EndStatus, :QueuedSkillGroupId, :QueuedSkillGroupName, :RecordURL, :CustomRecordURL, :AsrURL, :VoicemailRecordURL, :VoicemailAsrURL, :IVRKeyPressed, :PostIVRKeyPressed, :HungUpSide, :UUI, :Events, :ServeParticipants, :SysHangupReason, :SysHangupReasonString, :EndStatusV2, :RequestId

        def initialize(caller=nil, callee=nil, calltype=nil, starttimestamp=nil, ringtimestamp=nil, accepttimestamp=nil, endedtimestamp=nil, queuedtimestamp=nil, staffuserid=nil, endstatus=nil, queuedskillgroupid=nil, queuedskillgroupname=nil, recordurl=nil, customrecordurl=nil, asrurl=nil, voicemailrecordurl=nil, voicemailasrurl=nil, ivrkeypressed=nil, postivrkeypressed=nil, hungupside=nil, uui=nil, events=nil, serveparticipants=nil, syshangupreason=nil, syshangupreasonstring=nil, endstatusv2=nil, requestid=nil)
          @Caller = caller
          @Callee = callee
          @CallType = calltype
          @StartTimeStamp = starttimestamp
          @RingTimestamp = ringtimestamp
          @AcceptTimestamp = accepttimestamp
          @EndedTimestamp = endedtimestamp
          @QueuedTimestamp = queuedtimestamp
          @StaffUserId = staffuserid
          @EndStatus = endstatus
          @QueuedSkillGroupId = queuedskillgroupid
          @QueuedSkillGroupName = queuedskillgroupname
          @RecordURL = recordurl
          @CustomRecordURL = customrecordurl
          @AsrURL = asrurl
          @VoicemailRecordURL = voicemailrecordurl
          @VoicemailAsrURL = voicemailasrurl
          @IVRKeyPressed = ivrkeypressed
          @PostIVRKeyPressed = postivrkeypressed
          @HungUpSide = hungupside
          @UUI = uui
          @Events = events
          @ServeParticipants = serveparticipants
          @SysHangupReason = syshangupreason
          @SysHangupReasonString = syshangupreasonstring
          @EndStatusV2 = endstatusv2
          @RequestId = requestid
        end

        def deserialize(params)
          @Caller = params['Caller']
          @Callee = params['Callee']
          @CallType = params['CallType']
          @StartTimeStamp = params['StartTimeStamp']
          @RingTimestamp = params['RingTimestamp']
          @AcceptTimestamp = params['AcceptTimestamp']
          @EndedTimestamp = params['EndedTimestamp']
          @QueuedTimestamp = params['QueuedTimestamp']
          @StaffUserId = params['StaffUserId']
          @EndStatus = params['EndStatus']
          @QueuedSkillGroupId = params['QueuedSkillGroupId']
          @QueuedSkillGroupName = params['QueuedSkillGroupName']
          @RecordURL = params['RecordURL']
          @CustomRecordURL = params['CustomRecordURL']
          @AsrURL = params['AsrURL']
          @VoicemailRecordURL = params['VoicemailRecordURL']
          @VoicemailAsrURL = params['VoicemailAsrURL']
          unless params['IVRKeyPressed'].nil?
            @IVRKeyPressed = []
            params['IVRKeyPressed'].each do |i|
              ivrkeypressedelement_tmp = IVRKeyPressedElement.new
              ivrkeypressedelement_tmp.deserialize(i)
              @IVRKeyPressed << ivrkeypressedelement_tmp
            end
          end
          unless params['PostIVRKeyPressed'].nil?
            @PostIVRKeyPressed = []
            params['PostIVRKeyPressed'].each do |i|
              ivrkeypressedelement_tmp = IVRKeyPressedElement.new
              ivrkeypressedelement_tmp.deserialize(i)
              @PostIVRKeyPressed << ivrkeypressedelement_tmp
            end
          end
          @HungUpSide = params['HungUpSide']
          @UUI = params['UUI']
          unless params['Events'].nil?
            @Events = []
            params['Events'].each do |i|
              sessionevent_tmp = SessionEvent.new
              sessionevent_tmp.deserialize(i)
              @Events << sessionevent_tmp
            end
          end
          unless params['ServeParticipants'].nil?
            @ServeParticipants = []
            params['ServeParticipants'].each do |i|
              serveparticipant_tmp = ServeParticipant.new
              serveparticipant_tmp.deserialize(i)
              @ServeParticipants << serveparticipant_tmp
            end
          end
          @SysHangupReason = params['SysHangupReason']
          @SysHangupReasonString = params['SysHangupReasonString']
          @EndStatusV2 = params['EndStatusV2']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSkillGroupInfoList请求参数结构体
      class DescribeSkillGroupInfoListRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param PageSize: 分页尺寸，上限 100
        # @type PageSize: Integer
        # @param PageNumber: 分页页码，从 0 开始
        # @type PageNumber: Integer
        # @param SkillGroupId: 技能组ID，查询单个技能组时使用
        # @type SkillGroupId: Integer
        # @param ModifiedTime: 查询修改时间大于等于ModifiedTime的技能组时使用
        # @type ModifiedTime: Integer
        # @param SkillGroupName: 技能组名称
        # @type SkillGroupName: String

        attr_accessor :SdkAppId, :PageSize, :PageNumber, :SkillGroupId, :ModifiedTime, :SkillGroupName

        def initialize(sdkappid=nil, pagesize=nil, pagenumber=nil, skillgroupid=nil, modifiedtime=nil, skillgroupname=nil)
          @SdkAppId = sdkappid
          @PageSize = pagesize
          @PageNumber = pagenumber
          @SkillGroupId = skillgroupid
          @ModifiedTime = modifiedtime
          @SkillGroupName = skillgroupname
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
          @SkillGroupId = params['SkillGroupId']
          @ModifiedTime = params['ModifiedTime']
          @SkillGroupName = params['SkillGroupName']
        end
      end

      # DescribeSkillGroupInfoList返回参数结构体
      class DescribeSkillGroupInfoListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 技能组总数
        # @type TotalCount: Integer
        # @param SkillGroupList: 技能组信息列表
        # @type SkillGroupList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SkillGroupList, :RequestId

        def initialize(totalcount=nil, skillgrouplist=nil, requestid=nil)
          @TotalCount = totalcount
          @SkillGroupList = skillgrouplist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['SkillGroupList'].nil?
            @SkillGroupList = []
            params['SkillGroupList'].each do |i|
              skillgroupinfoitem_tmp = SkillGroupInfoItem.new
              skillgroupinfoitem_tmp.deserialize(i)
              @SkillGroupList << skillgroupinfoitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeStaffInfoList请求参数结构体
      class DescribeStaffInfoListRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: <p>应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc</p>
        # @type SdkAppId: Integer
        # @param PageSize: <p>分页尺寸，上限 9999</p>
        # @type PageSize: Integer
        # @param PageNumber: <p>分页页码，从 0 开始</p>
        # @type PageNumber: Integer
        # @param StaffMail: <p>坐席账号，查询单个坐席时使用</p>
        # @type StaffMail: String
        # @param ModifiedTime: <p>查询修改时间大于等于ModifiedTime的坐席时使用</p>
        # @type ModifiedTime: Integer
        # @param SkillGroupId: <p>技能组ID</p>
        # @type SkillGroupId: Integer

        attr_accessor :SdkAppId, :PageSize, :PageNumber, :StaffMail, :ModifiedTime, :SkillGroupId

        def initialize(sdkappid=nil, pagesize=nil, pagenumber=nil, staffmail=nil, modifiedtime=nil, skillgroupid=nil)
          @SdkAppId = sdkappid
          @PageSize = pagesize
          @PageNumber = pagenumber
          @StaffMail = staffmail
          @ModifiedTime = modifiedtime
          @SkillGroupId = skillgroupid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
          @StaffMail = params['StaffMail']
          @ModifiedTime = params['ModifiedTime']
          @SkillGroupId = params['SkillGroupId']
        end
      end

      # DescribeStaffInfoList返回参数结构体
      class DescribeStaffInfoListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>坐席用户总数</p>
        # @type TotalCount: Integer
        # @param StaffList: <p>坐席用户信息列表</p>
        # @type StaffList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :StaffList, :RequestId

        def initialize(totalcount=nil, stafflist=nil, requestid=nil)
          @TotalCount = totalcount
          @StaffList = stafflist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['StaffList'].nil?
            @StaffList = []
            params['StaffList'].each do |i|
              staffinfo_tmp = StaffInfo.new
              staffinfo_tmp.deserialize(i)
              @StaffList << staffinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeStaffStatusHistory请求参数结构体
      class DescribeStaffStatusHistoryRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param StaffUserId: 座席账号
        # @type StaffUserId: String
        # @param StartTimestamp: 起始时间戳，Unix 秒级时间戳，最大支持近180天。
        # @type StartTimestamp: Integer
        # @param EndTimestamp: 结束时间戳，Unix 秒级时间戳，结束时间与开始时间的区间范围小于 7 天。
        # @type EndTimestamp: Integer
        # @param Cursor: 分页检索时使用的游标
        # @type Cursor: String
        # @param PageSize: 分页尺寸
        # @type PageSize: Integer

        attr_accessor :SdkAppId, :StaffUserId, :StartTimestamp, :EndTimestamp, :Cursor, :PageSize

        def initialize(sdkappid=nil, staffuserid=nil, starttimestamp=nil, endtimestamp=nil, cursor=nil, pagesize=nil)
          @SdkAppId = sdkappid
          @StaffUserId = staffuserid
          @StartTimestamp = starttimestamp
          @EndTimestamp = endtimestamp
          @Cursor = cursor
          @PageSize = pagesize
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @StaffUserId = params['StaffUserId']
          @StartTimestamp = params['StartTimestamp']
          @EndTimestamp = params['EndTimestamp']
          @Cursor = params['Cursor']
          @PageSize = params['PageSize']
        end
      end

      # DescribeStaffStatusHistory返回参数结构体
      class DescribeStaffStatusHistoryResponse < TencentCloud::Common::AbstractModel
        # @param Data: 座席状态数据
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
              staffstatus_tmp = StaffStatus.new
              staffstatus_tmp.deserialize(i)
              @Data << staffstatus_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeStaffStatusMetrics请求参数结构体
      class DescribeStaffStatusMetricsRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param StaffList: 筛选坐席列表，默认不传返回全部坐席信息
        # @type StaffList: Array
        # @param GroupIdList: 筛选技能组ID列表
        # @type GroupIdList: Array
        # @param StatusList: 筛选坐席状态列表 座席状态 free 示闲 | busy 忙碌 | rest 小休 | notReady 示忙 | afterCallWork 话后调整 | offline 离线
        # @type StatusList: Array

        attr_accessor :SdkAppId, :StaffList, :GroupIdList, :StatusList

        def initialize(sdkappid=nil, stafflist=nil, groupidlist=nil, statuslist=nil)
          @SdkAppId = sdkappid
          @StaffList = stafflist
          @GroupIdList = groupidlist
          @StatusList = statuslist
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @StaffList = params['StaffList']
          @GroupIdList = params['GroupIdList']
          @StatusList = params['StatusList']
        end
      end

      # DescribeStaffStatusMetrics返回参数结构体
      class DescribeStaffStatusMetricsResponse < TencentCloud::Common::AbstractModel
        # @param Metrics: 坐席状态实时信息
        # @type Metrics: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Metrics, :RequestId

        def initialize(metrics=nil, requestid=nil)
          @Metrics = metrics
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Metrics'].nil?
            @Metrics = []
            params['Metrics'].each do |i|
              staffstatusmetrics_tmp = StaffStatusMetrics.new
              staffstatusmetrics_tmp.deserialize(i)
              @Metrics << staffstatusmetrics_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTelCallInfo请求参数结构体
      class DescribeTelCallInfoRequest < TencentCloud::Common::AbstractModel
        # @param StartTimeStamp: <p>起始时间戳，Unix 时间戳(查询维度仅支持天，例如查询5月1日应该传startTime:&quot;2023-05-01 00:00:00&quot;,&quot;endTime&quot;:&quot;2023-05-01 23:59:59&quot;的时间戳,查5月1日和5月2日的应该传startTime:&quot;2023-05-01 00:00:00&quot;,&quot;endTime&quot;:&quot;2023-05-02 23:59:59&quot;的时间戳)</p>
        # @type StartTimeStamp: Integer
        # @param EndTimeStamp: <p>结束时间戳，Unix 时间戳，查询时间范围最大为90天(查询维度仅支持天，例如查询5月1日应该传startTime:&quot;2023-05-01 00:00:00&quot;,&quot;endTime&quot;:&quot;2023-05-01 23:59:59&quot;的时间戳,查5月1日和5月2日的应该传startTime:&quot;2023-05-01 00:00:00&quot;,&quot;endTime&quot;:&quot;2023-05-02 23:59:59&quot;的时间戳)</p>
        # @type EndTimeStamp: Integer
        # @param SdkAppIdList: <p>应用ID列表，多个ID时，返回值为多个ID使用总和</p>
        # @type SdkAppIdList: Array

        attr_accessor :StartTimeStamp, :EndTimeStamp, :SdkAppIdList

        def initialize(starttimestamp=nil, endtimestamp=nil, sdkappidlist=nil)
          @StartTimeStamp = starttimestamp
          @EndTimeStamp = endtimestamp
          @SdkAppIdList = sdkappidlist
        end

        def deserialize(params)
          @StartTimeStamp = params['StartTimeStamp']
          @EndTimeStamp = params['EndTimeStamp']
          @SdkAppIdList = params['SdkAppIdList']
        end
      end

      # DescribeTelCallInfo返回参数结构体
      class DescribeTelCallInfoResponse < TencentCloud::Common::AbstractModel
        # @param TelCallOutCount: <p>呼出套餐包消耗分钟数</p>
        # @type TelCallOutCount: Integer
        # @param TelCallInCount: <p>呼入套餐包消耗分钟数</p>
        # @type TelCallInCount: Integer
        # @param SeatUsedCount: <p>坐席使用统计个数</p>
        # @type SeatUsedCount: Integer
        # @param VoipCallInCount: <p>音频套餐包消耗分钟数</p>
        # @type VoipCallInCount: Integer
        # @param VOIPCallInCount: <p>音频套餐包消耗分钟数</p>
        # @type VOIPCallInCount: Integer
        # @param AsrOfflineCount: <p>离线语音转文字套餐包消耗分钟数</p>
        # @type AsrOfflineCount: Integer
        # @param AsrRealtimeCount: <p>实时语音转文字套餐包消耗分钟数</p>
        # @type AsrRealtimeCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TelCallOutCount, :TelCallInCount, :SeatUsedCount, :VoipCallInCount, :VOIPCallInCount, :AsrOfflineCount, :AsrRealtimeCount, :RequestId
        extend Gem::Deprecate
        deprecate :VoipCallInCount, :none, 2026, 11
        deprecate :VoipCallInCount=, :none, 2026, 11

        def initialize(telcalloutcount=nil, telcallincount=nil, seatusedcount=nil, voipcallincount=nil, asrofflinecount=nil, asrrealtimecount=nil, requestid=nil)
          @TelCallOutCount = telcalloutcount
          @TelCallInCount = telcallincount
          @SeatUsedCount = seatusedcount
          @VOIPCallInCount = voipcallincount
          @AsrOfflineCount = asrofflinecount
          @AsrRealtimeCount = asrrealtimecount
          @RequestId = requestid
        end

        def deserialize(params)
          @TelCallOutCount = params['TelCallOutCount']
          @TelCallInCount = params['TelCallInCount']
          @SeatUsedCount = params['SeatUsedCount']
          @VOIPCallInCount = params['VOIPCallInCount']
          @AsrOfflineCount = params['AsrOfflineCount']
          @AsrRealtimeCount = params['AsrRealtimeCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTelCdr请求参数结构体
      class DescribeTelCdrRequest < TencentCloud::Common::AbstractModel
        # @param StartTimeStamp: <p>起始时间戳，Unix 秒级时间戳，最大支持近180天。</p>
        # @type StartTimeStamp: Integer
        # @param EndTimeStamp: <p>结束时间戳，Unix 秒级时间戳，结束时间与开始时间的区间范围小于90天。</p>
        # @type EndTimeStamp: Integer
        # @param SdkAppId: <p>应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc</p>
        # @type SdkAppId: Integer
        # @param PageSize: <p>分页尺寸（必填），上限 100</p>
        # @type PageSize: Integer
        # @param PageNumber: <p>分页页码（必填），从 0 开始</p>
        # @type PageNumber: Integer
        # @param InstanceId: <p>实例 ID（废弃）</p>
        # @type InstanceId: Integer
        # @param Limit: <p>返回数据条数，上限（废弃）</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移（废弃）</p>
        # @type Offset: Integer
        # @param Phones: <p>按手机号筛选</p>
        # @type Phones: Array
        # @param SessionIds: <p>按SessionId筛选</p>
        # @type SessionIds: Array

        attr_accessor :StartTimeStamp, :EndTimeStamp, :SdkAppId, :PageSize, :PageNumber, :InstanceId, :Limit, :Offset, :Phones, :SessionIds
        extend Gem::Deprecate
        deprecate :InstanceId, :none, 2026, 11
        deprecate :InstanceId=, :none, 2026, 11
        deprecate :Limit, :none, 2026, 11
        deprecate :Limit=, :none, 2026, 11
        deprecate :Offset, :none, 2026, 11
        deprecate :Offset=, :none, 2026, 11

        def initialize(starttimestamp=nil, endtimestamp=nil, sdkappid=nil, pagesize=nil, pagenumber=nil, instanceid=nil, limit=nil, offset=nil, phones=nil, sessionids=nil)
          @StartTimeStamp = starttimestamp
          @EndTimeStamp = endtimestamp
          @SdkAppId = sdkappid
          @PageSize = pagesize
          @PageNumber = pagenumber
          @InstanceId = instanceid
          @Limit = limit
          @Offset = offset
          @Phones = phones
          @SessionIds = sessionids
        end

        def deserialize(params)
          @StartTimeStamp = params['StartTimeStamp']
          @EndTimeStamp = params['EndTimeStamp']
          @SdkAppId = params['SdkAppId']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
          @InstanceId = params['InstanceId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Phones = params['Phones']
          @SessionIds = params['SessionIds']
        end
      end

      # DescribeTelCdr返回参数结构体
      class DescribeTelCdrResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>话单记录总数</p>
        # @type TotalCount: Integer
        # @param TelCdrs: <p>话单记录</p>
        # @type TelCdrs: Array
        # @param TelCdrList: <p>话单记录</p>
        # @type TelCdrList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :TelCdrs, :TelCdrList, :RequestId
        extend Gem::Deprecate
        deprecate :TelCdrs, :none, 2026, 11
        deprecate :TelCdrs=, :none, 2026, 11

        def initialize(totalcount=nil, telcdrs=nil, telcdrlist=nil, requestid=nil)
          @TotalCount = totalcount
          @TelCdrs = telcdrs
          @TelCdrList = telcdrlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['TelCdrs'].nil?
            @TelCdrs = []
            params['TelCdrs'].each do |i|
              telcdrinfo_tmp = TelCdrInfo.new
              telcdrinfo_tmp.deserialize(i)
              @TelCdrs << telcdrinfo_tmp
            end
          end
          unless params['TelCdrList'].nil?
            @TelCdrList = []
            params['TelCdrList'].each do |i|
              telcdrinfo_tmp = TelCdrInfo.new
              telcdrinfo_tmp.deserialize(i)
              @TelCdrList << telcdrinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTelRecordAsr请求参数结构体
      class DescribeTelRecordAsrRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param SessionId: 会话 ID
        # @type SessionId: String

        attr_accessor :SdkAppId, :SessionId

        def initialize(sdkappid=nil, sessionid=nil)
          @SdkAppId = sdkappid
          @SessionId = sessionid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @SessionId = params['SessionId']
        end
      end

      # DescribeTelRecordAsr返回参数结构体
      class DescribeTelRecordAsrResponse < TencentCloud::Common::AbstractModel
        # @param AsrDataList: 录音转文本信息
        # @type AsrDataList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AsrDataList, :RequestId

        def initialize(asrdatalist=nil, requestid=nil)
          @AsrDataList = asrdatalist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AsrDataList'].nil?
            @AsrDataList = []
            params['AsrDataList'].each do |i|
              asrdata_tmp = AsrData.new
              asrdata_tmp.deserialize(i)
              @AsrDataList << asrdata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTelSession请求参数结构体
      class DescribeTelSessionRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param SessionId: 会话 ID
        # @type SessionId: String

        attr_accessor :SdkAppId, :SessionId

        def initialize(sdkappid=nil, sessionid=nil)
          @SdkAppId = sdkappid
          @SessionId = sessionid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @SessionId = params['SessionId']
        end
      end

      # DescribeTelSession返回参数结构体
      class DescribeTelSessionResponse < TencentCloud::Common::AbstractModel
        # @param Session: 会话信息
        # @type Session: :class:`Tencentcloud::Ccc.v20200210.models.PSTNSession`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Session, :RequestId

        def initialize(session=nil, requestid=nil)
          @Session = session
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Session'].nil?
            @Session = PSTNSession.new
            @Session.deserialize(params['Session'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DisableCCCPhoneNumber请求参数结构体
      class DisableCCCPhoneNumberRequest < TencentCloud::Common::AbstractModel
        # @param PhoneNumbers: 号码列表，0086开头
        # @type PhoneNumbers: Array
        # @param Disabled: 停用开关，0启用 1停用
        # @type Disabled: Integer
        # @param SdkAppId: TCCC 实例应用 ID
        # @type SdkAppId: Integer

        attr_accessor :PhoneNumbers, :Disabled, :SdkAppId

        def initialize(phonenumbers=nil, disabled=nil, sdkappid=nil)
          @PhoneNumbers = phonenumbers
          @Disabled = disabled
          @SdkAppId = sdkappid
        end

        def deserialize(params)
          @PhoneNumbers = params['PhoneNumbers']
          @Disabled = params['Disabled']
          @SdkAppId = params['SdkAppId']
        end
      end

      # DisableCCCPhoneNumber返回参数结构体
      class DisableCCCPhoneNumberResponse < TencentCloud::Common::AbstractModel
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

      # 批量添加客服时，返回出错客服的信息
      class ErrStaffItem < TencentCloud::Common::AbstractModel
        # @param StaffEmail: 座席邮箱地址
        # @type StaffEmail: String
        # @param Code: 错误码
        # @type Code: String
        # @param Message: 错误描述
        # @type Message: String

        attr_accessor :StaffEmail, :Code, :Message

        def initialize(staffemail=nil, code=nil, message=nil)
          @StaffEmail = staffemail
          @Code = code
          @Message = message
        end

        def deserialize(params)
          @StaffEmail = params['StaffEmail']
          @Code = params['Code']
          @Message = params['Message']
        end
      end

      # 座席事件相关详情
      class EventStaffDetail < TencentCloud::Common::AbstractModel
        # @param Staffs: 座席数据
        # @type Staffs: Array

        attr_accessor :Staffs

        def initialize(staffs=nil)
          @Staffs = staffs
        end

        def deserialize(params)
          unless params['Staffs'].nil?
            @Staffs = []
            params['Staffs'].each do |i|
              eventstaffelement_tmp = EventStaffElement.new
              eventstaffelement_tmp.deserialize(i)
              @Staffs << eventstaffelement_tmp
            end
          end
        end
      end

      # 座席信息
      class EventStaffElement < TencentCloud::Common::AbstractModel
        # @param Mail: 座席邮箱账号
        # @type Mail: String
        # @param StaffNumber: 座席工号
        # @type StaffNumber: String

        attr_accessor :Mail, :StaffNumber

        def initialize(mail=nil, staffnumber=nil)
          @Mail = mail
          @StaffNumber = staffnumber
        end

        def deserialize(params)
          @Mail = params['Mail']
          @StaffNumber = params['StaffNumber']
        end
      end

      # 话机信息
      class ExtensionInfo < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 实例ID
        # @type SdkAppId: Integer
        # @param FullExtensionId: 分机全名
        # @type FullExtensionId: String
        # @param ExtensionId: 分机号
        # @type ExtensionId: String
        # @param SkillGroupId: 所属技能组列表
        # @type SkillGroupId: String
        # @param ExtensionName: 分机名称
        # @type ExtensionName: String
        # @param CreateTime: 创建时间
        # @type CreateTime: Integer
        # @param ModifyTime: 最后修改时间
        # @type ModifyTime: Integer
        # @param Status: 话机状态(0 离线、100 空闲、200忙碌）
        # @type Status: Integer
        # @param Register: 是否注册
        # @type Register: Boolean
        # @param Relation: 绑定座席邮箱
        # @type Relation: String
        # @param RelationName: 绑定座席名称
        # @type RelationName: String

        attr_accessor :SdkAppId, :FullExtensionId, :ExtensionId, :SkillGroupId, :ExtensionName, :CreateTime, :ModifyTime, :Status, :Register, :Relation, :RelationName

        def initialize(sdkappid=nil, fullextensionid=nil, extensionid=nil, skillgroupid=nil, extensionname=nil, createtime=nil, modifytime=nil, status=nil, register=nil, relation=nil, relationname=nil)
          @SdkAppId = sdkappid
          @FullExtensionId = fullextensionid
          @ExtensionId = extensionid
          @SkillGroupId = skillgroupid
          @ExtensionName = extensionname
          @CreateTime = createtime
          @ModifyTime = modifytime
          @Status = status
          @Register = register
          @Relation = relation
          @RelationName = relationname
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @FullExtensionId = params['FullExtensionId']
          @ExtensionId = params['ExtensionId']
          @SkillGroupId = params['SkillGroupId']
          @ExtensionName = params['ExtensionName']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @Status = params['Status']
          @Register = params['Register']
          @Relation = params['Relation']
          @RelationName = params['RelationName']
        end
      end

      # 筛选条件
      class Filter < TencentCloud::Common::AbstractModel
        # @param Name: 筛选字段名
        # @type Name: String
        # @param Values: 筛选条件值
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

      # 闪信记录
      class FlashSMSRecord < TencentCloud::Common::AbstractModel
        # @param SessionId: 会话 ID
        # @type SessionId: String
        # @param DeliveryNumber: 闪信投递号码（被叫）
        # @type DeliveryNumber: String
        # @param ServingNumber: 呼叫关联的系统号码
        # @type ServingNumber: String
        # @param DeliveryStatus: 投递状态，1 表示成功，其他表示失败
        # @type DeliveryStatus: Integer
        # @param DeliveryMessage: 投递失败原因
        # @type DeliveryMessage: String
        # @param DeliveryTimestamp: 投递时间戳，Unix 秒级时间戳
        # @type DeliveryTimestamp: Integer
        # @param ArriveTimestamp: 送达时间（送达成功），Unix 秒级时间戳
        # @type ArriveTimestamp: Integer

        attr_accessor :SessionId, :DeliveryNumber, :ServingNumber, :DeliveryStatus, :DeliveryMessage, :DeliveryTimestamp, :ArriveTimestamp

        def initialize(sessionid=nil, deliverynumber=nil, servingnumber=nil, deliverystatus=nil, deliverymessage=nil, deliverytimestamp=nil, arrivetimestamp=nil)
          @SessionId = sessionid
          @DeliveryNumber = deliverynumber
          @ServingNumber = servingnumber
          @DeliveryStatus = deliverystatus
          @DeliveryMessage = deliverymessage
          @DeliveryTimestamp = deliverytimestamp
          @ArriveTimestamp = arrivetimestamp
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @DeliveryNumber = params['DeliveryNumber']
          @ServingNumber = params['ServingNumber']
          @DeliveryStatus = params['DeliveryStatus']
          @DeliveryMessage = params['DeliveryMessage']
          @DeliveryTimestamp = params['DeliveryTimestamp']
          @ArriveTimestamp = params['ArriveTimestamp']
        end
      end

      # ForceMemberOffline请求参数结构体
      class ForceMemberOfflineRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param UserId: 客服ID
        # @type UserId: String

        attr_accessor :SdkAppId, :UserId

        def initialize(sdkappid=nil, userid=nil)
          @SdkAppId = sdkappid
          @UserId = userid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @UserId = params['UserId']
        end
      end

      # ForceMemberOffline返回参数结构体
      class ForceMemberOfflineResponse < TencentCloud::Common::AbstractModel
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

      # 呼转配置
      class ForwardingConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: 是否启用
        # @type Enabled: Boolean
        # @param Condition: 1 无条件呼转 2 有条件呼转
        # @type Condition: Integer
        # @param Target: 呼转目标
        # @type Target: :class:`Tencentcloud::Ccc.v20200210.models.ForwardingTarget`

        attr_accessor :Enabled, :Condition, :Target

        def initialize(enabled=nil, condition=nil, target=nil)
          @Enabled = enabled
          @Condition = condition
          @Target = target
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @Condition = params['Condition']
          unless params['Target'].nil?
            @Target = ForwardingTarget.new
            @Target.deserialize(params['Target'])
          end
        end
      end

      # 呼转目标
      class ForwardingTarget < TencentCloud::Common::AbstractModel
        # @param Type: 呼转目标类型 1 座席 2 技能组 3 分机
        # @type Type: Integer
        # @param StaffUserId: 呼转目标为座席的账号 Type 为 1 时填写
        # @type StaffUserId: String
        # @param SkillGroupId: 呼转目标为技能组的 ID，Type 为 2 时填写
        # @type SkillGroupId: Integer
        # @param Extension: 呼转目标为分机的账号，Type 为 3 时填写
        # @type Extension: String

        attr_accessor :Type, :StaffUserId, :SkillGroupId, :Extension

        def initialize(type=nil, staffuserid=nil, skillgroupid=nil, extension=nil)
          @Type = type
          @StaffUserId = staffuserid
          @SkillGroupId = skillgroupid
          @Extension = extension
        end

        def deserialize(params)
          @Type = params['Type']
          @StaffUserId = params['StaffUserId']
          @SkillGroupId = params['SkillGroupId']
          @Extension = params['Extension']
        end
      end

      # HangUpCall请求参数结构体
      class HangUpCallRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param SessionId: 会话ID
        # @type SessionId: String

        attr_accessor :SdkAppId, :SessionId

        def initialize(sdkappid=nil, sessionid=nil)
          @SdkAppId = sdkappid
          @SessionId = sessionid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @SessionId = params['SessionId']
        end
      end

      # HangUpCall返回参数结构体
      class HangUpCallResponse < TencentCloud::Common::AbstractModel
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

      # http header 参数
      class HeaderParams < TencentCloud::Common::AbstractModel
        # @param Key: 
        # @type Key: String
        # @param Value: 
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

      # 节假日设置
      class HolidaySetting < TencentCloud::Common::AbstractModel
        # @param Country: <p>节假日国家，支持下面18个国家和地区。此参数不支持中国大陆，中国大陆节假日直接使用（AvailableWorkTimeConfig参数）。</p><p>枚举值：</p><ul><li>VN： 越南</li><li>SG： 新加坡</li><li>NG： 尼日利亚</li><li>HK： 中国香港</li><li>KR： 韩国</li><li>PT： 葡萄牙</li><li>TH： 泰国</li><li>ID： 印尼</li><li>SA： 沙特阿拉伯</li><li>MO： 中国澳门</li><li>MX： 墨西哥</li><li>ES： 西班牙</li><li>MY： 马来西亚</li><li>PH： 菲律宾</li><li>EG： 埃及</li><li>JP： 日本</li><li>BR： 巴西</li></ul>
        # @type Country: String
        # @param Policy: <p>节假日策略</p><p>枚举值：</p><ul><li>asIs： 不区分节假日，节假日按普通工作时段判断（默认）</li><li>skip： 节假日整天不工作 / 不外呼</li><li>custom： 自定义节假日外呼时段，改用HolidayTimeRanges这套独立时段</li></ul>
        # @type Policy: String
        # @param HolidayTimeRanges: <p>节假日专用时段，仅 policy=custom 生效，最多 10 段</p>
        # @type HolidayTimeRanges: Array
        # @param CustomHolidayEnabled: <p>是否启用自定义节假日</p>
        # @type CustomHolidayEnabled: Boolean
        # @param CustomHolidays: <p>自定义节假日日期区间（含首尾），格式 2006-01-02，最多 50 段</p>
        # @type CustomHolidays: Array

        attr_accessor :Country, :Policy, :HolidayTimeRanges, :CustomHolidayEnabled, :CustomHolidays

        def initialize(country=nil, policy=nil, holidaytimeranges=nil, customholidayenabled=nil, customholidays=nil)
          @Country = country
          @Policy = policy
          @HolidayTimeRanges = holidaytimeranges
          @CustomHolidayEnabled = customholidayenabled
          @CustomHolidays = customholidays
        end

        def deserialize(params)
          @Country = params['Country']
          @Policy = params['Policy']
          unless params['HolidayTimeRanges'].nil?
            @HolidayTimeRanges = []
            params['HolidayTimeRanges'].each do |i|
              timerange_tmp = TimeRange.new
              timerange_tmp.deserialize(i)
              @HolidayTimeRanges << timerange_tmp
            end
          end
          @CustomHolidayEnabled = params['CustomHolidayEnabled']
          unless params['CustomHolidays'].nil?
            @CustomHolidays = []
            params['CustomHolidays'].each do |i|
              daterange_tmp = DateRange.new
              daterange_tmp.deserialize(i)
              @CustomHolidays << daterange_tmp
            end
          end
        end
      end

      # http 回调包体参数
      class HttpCallbackConfig < TencentCloud::Common::AbstractModel
        # @param Url: <p>http 标准 url</p>
        # @type Url: String
        # @param HeaderParams: <p>http header 参数</p>
        # @type HeaderParams: Array
        # @param Params: <p>http 请求包参数</p>
        # @type Params: Array
        # @param Returns: <p>对端输出值，由对端 url 返回的 json 包里包含该字段就行</p>
        # @type Returns: Array
        # @param Async: <p>是否异步</p>
        # @type Async: Boolean
        # @param AuthType: <p>是否鉴权</p><p>枚举值：</p><ul><li>0： 不开启鉴权</li><li>1： 启用鉴权</li></ul>
        # @type AuthType: Integer
        # @param BasicAuth: <p>basic token 鉴权</p>
        # @type BasicAuth: :class:`Tencentcloud::Ccc.v20200210.models.BasicAuth`
        # @param BearerAuth: <p>bearer token 鉴权</p>
        # @type BearerAuth: :class:`Tencentcloud::Ccc.v20200210.models.BearerAuth`
        # @param CustomAuth: <p>自定义鉴权</p>
        # @type CustomAuth: :class:`Tencentcloud::Ccc.v20200210.models.HttpParams`
        # @param Oauth2Auth: <p>oauth2 鉴权</p>
        # @type Oauth2Auth: :class:`Tencentcloud::Ccc.v20200210.models.OauthConfig`

        attr_accessor :Url, :HeaderParams, :Params, :Returns, :Async, :AuthType, :BasicAuth, :BearerAuth, :CustomAuth, :Oauth2Auth

        def initialize(url=nil, headerparams=nil, params=nil, returns=nil, async=nil, authtype=nil, basicauth=nil, bearerauth=nil, customauth=nil, oauth2auth=nil)
          @Url = url
          @HeaderParams = headerparams
          @Params = params
          @Returns = returns
          @Async = async
          @AuthType = authtype
          @BasicAuth = basicauth
          @BearerAuth = bearerauth
          @CustomAuth = customauth
          @Oauth2Auth = oauth2auth
        end

        def deserialize(params)
          @Url = params['Url']
          unless params['HeaderParams'].nil?
            @HeaderParams = []
            params['HeaderParams'].each do |i|
              headerparams_tmp = HeaderParams.new
              headerparams_tmp.deserialize(i)
              @HeaderParams << headerparams_tmp
            end
          end
          unless params['Params'].nil?
            @Params = []
            params['Params'].each do |i|
              httpparams_tmp = HttpParams.new
              httpparams_tmp.deserialize(i)
              @Params << httpparams_tmp
            end
          end
          unless params['Returns'].nil?
            @Returns = []
            params['Returns'].each do |i|
              returnkey_tmp = ReturnKey.new
              returnkey_tmp.deserialize(i)
              @Returns << returnkey_tmp
            end
          end
          @Async = params['Async']
          @AuthType = params['AuthType']
          unless params['BasicAuth'].nil?
            @BasicAuth = BasicAuth.new
            @BasicAuth.deserialize(params['BasicAuth'])
          end
          unless params['BearerAuth'].nil?
            @BearerAuth = BearerAuth.new
            @BearerAuth.deserialize(params['BearerAuth'])
          end
          unless params['CustomAuth'].nil?
            @CustomAuth = HttpParams.new
            @CustomAuth.deserialize(params['CustomAuth'])
          end
          unless params['Oauth2Auth'].nil?
            @Oauth2Auth = OauthConfig.new
            @Oauth2Auth.deserialize(params['Oauth2Auth'])
          end
        end
      end

      # http 请求包体
      class HttpParams < TencentCloud::Common::AbstractModel
        # @param Key: 
        # @type Key: String
        # @param Value: 
        # @type Value: String
        # @param ValueType: 
        # @type ValueType: String

        attr_accessor :Key, :Value, :ValueType

        def initialize(key=nil, value=nil, valuetype=nil)
          @Key = key
          @Value = value
          @ValueType = valuetype
        end

        def deserialize(params)
          @Key = params['Key']
          @Value = params['Value']
          @ValueType = params['ValueType']
        end
      end

      # 文本会话服务记录信息
      class IMCdrInfo < TencentCloud::Common::AbstractModel
        # @param Id: 服务记录ID
        # @type Id: String
        # @param Duration: 服务时长秒数
        # @type Duration: Integer
        # @param EndStatus: 结束状态
        # 0 异常结束
        # 1 正常结束
        # 3 无座席在线
        # 17 座席放弃接听
        # 100 黑名单
        # 101 座席手动转接
        # 102 IVR阶段放弃
        # 108 用户超时自动结束
        # 109 用户主动结束
        # @type EndStatus: Integer
        # @param Nickname: 用户昵称
        # @type Nickname: String
        # @param Type: 服务类型 1为全媒体，2为文本客服
        # @type Type: Integer
        # @param StaffId: 客服ID
        # @type StaffId: String
        # @param Timestamp: 服务时间戳
        # @type Timestamp: Integer
        # @param SessionId: 会话ID
        # @type SessionId: String
        # @param SkillGroupId: 技能组ID
        # @type SkillGroupId: String
        # @param SkillGroupName: 技能组名称
        # @type SkillGroupName: String
        # @param Satisfaction: 满意度
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Satisfaction: :class:`Tencentcloud::Ccc.v20200210.models.IMSatisfaction`
        # @param ClientUserId: 用户ID
        # @type ClientUserId: String

        attr_accessor :Id, :Duration, :EndStatus, :Nickname, :Type, :StaffId, :Timestamp, :SessionId, :SkillGroupId, :SkillGroupName, :Satisfaction, :ClientUserId

        def initialize(id=nil, duration=nil, endstatus=nil, nickname=nil, type=nil, staffid=nil, timestamp=nil, sessionid=nil, skillgroupid=nil, skillgroupname=nil, satisfaction=nil, clientuserid=nil)
          @Id = id
          @Duration = duration
          @EndStatus = endstatus
          @Nickname = nickname
          @Type = type
          @StaffId = staffid
          @Timestamp = timestamp
          @SessionId = sessionid
          @SkillGroupId = skillgroupid
          @SkillGroupName = skillgroupname
          @Satisfaction = satisfaction
          @ClientUserId = clientuserid
        end

        def deserialize(params)
          @Id = params['Id']
          @Duration = params['Duration']
          @EndStatus = params['EndStatus']
          @Nickname = params['Nickname']
          @Type = params['Type']
          @StaffId = params['StaffId']
          @Timestamp = params['Timestamp']
          @SessionId = params['SessionId']
          @SkillGroupId = params['SkillGroupId']
          @SkillGroupName = params['SkillGroupName']
          unless params['Satisfaction'].nil?
            @Satisfaction = IMSatisfaction.new
            @Satisfaction.deserialize(params['Satisfaction'])
          end
          @ClientUserId = params['ClientUserId']
        end
      end

      # IM满意度
      class IMSatisfaction < TencentCloud::Common::AbstractModel
        # @param Id: 满意度值
        # @type Id: Integer
        # @param Label: 满意度标签
        # @type Label: String

        attr_accessor :Id, :Label

        def initialize(id=nil, label=nil)
          @Id = id
          @Label = label
        end

        def deserialize(params)
          @Id = params['Id']
          @Label = params['Label']
        end
      end

      # ivr 按键信息
      class IVRKeyPressedElement < TencentCloud::Common::AbstractModel
        # @param Key: 命中的关键字或者按键
        # @type Key: String
        # @param Label: 按键关联的标签
        # @type Label: String
        # @param Timestamp: Unix 毫秒时间戳
        # @type Timestamp: Integer
        # @param NodeLabel: 节点标签
        # @type NodeLabel: String
        # @param OriginalContent: 用户原始输入
        # @type OriginalContent: String
        # @param TTSPrompt: TTS 提示音内容
        # @type TTSPrompt: String

        attr_accessor :Key, :Label, :Timestamp, :NodeLabel, :OriginalContent, :TTSPrompt

        def initialize(key=nil, label=nil, timestamp=nil, nodelabel=nil, originalcontent=nil, ttsprompt=nil)
          @Key = key
          @Label = label
          @Timestamp = timestamp
          @NodeLabel = nodelabel
          @OriginalContent = originalcontent
          @TTSPrompt = ttsprompt
        end

        def deserialize(params)
          @Key = params['Key']
          @Label = params['Label']
          @Timestamp = params['Timestamp']
          @NodeLabel = params['NodeLabel']
          @OriginalContent = params['OriginalContent']
          @TTSPrompt = params['TTSPrompt']
        end
      end

      # 回调接口
      class Interface < TencentCloud::Common::AbstractModel
        # @param URL: 接口地址
        # @type URL: String

        attr_accessor :URL

        def initialize(url=nil)
          @URL = url
        end

        def deserialize(params)
          @URL = params['URL']
        end
      end

      # 调用服务端主动发起请求到LLM
      class InvokeLLM < TencentCloud::Common::AbstractModel
        # @param Content: 请求LLM的内容
        # @type Content: String
        # @param Interrupt: 是否允许该文本打断机器人说话
        # @type Interrupt: Boolean

        attr_accessor :Content, :Interrupt

        def initialize(content=nil, interrupt=nil)
          @Content = content
          @Interrupt = interrupt
        end

        def deserialize(params)
          @Content = params['Content']
          @Interrupt = params['Interrupt']
        end
      end

      # 单条消息
      class Message < TencentCloud::Common::AbstractModel
        # @param Type: 消息类型
        # @type Type: String
        # @param Content: 消息内容
        # @type Content: String

        attr_accessor :Type, :Content

        def initialize(type=nil, content=nil)
          @Type = type
          @Content = content
        end

        def deserialize(params)
          @Type = params['Type']
          @Content = params['Content']
        end
      end

      # 聊天消息
      class MessageBody < TencentCloud::Common::AbstractModel
        # @param Timestamp: 消息时间戳
        # @type Timestamp: Integer
        # @param From: 发消息的用户ID
        # @type From: String
        # @param Messages: 消息列表
        # @type Messages: Array

        attr_accessor :Timestamp, :From, :Messages

        def initialize(timestamp=nil, from=nil, messages=nil)
          @Timestamp = timestamp
          @From = from
          @Messages = messages
        end

        def deserialize(params)
          @Timestamp = params['Timestamp']
          @From = params['From']
          unless params['Messages'].nil?
            @Messages = []
            params['Messages'].each do |i|
              message_tmp = Message.new
              message_tmp.deserialize(i)
              @Messages << message_tmp
            end
          end
        end
      end

      # ModifyCompanyApply请求参数结构体
      class ModifyCompanyApplyRequest < TencentCloud::Common::AbstractModel
        # @param ApplyId: 申请单ID(只能修改状态为“驳回”或者“待审核”的申请单)
        # @type ApplyId: Integer
        # @param CompanyInfo: 企业资质信息
        # @type CompanyInfo: :class:`Tencentcloud::Ccc.v20200210.models.CompanyApplyInfo`

        attr_accessor :ApplyId, :CompanyInfo

        def initialize(applyid=nil, companyinfo=nil)
          @ApplyId = applyid
          @CompanyInfo = companyinfo
        end

        def deserialize(params)
          @ApplyId = params['ApplyId']
          unless params['CompanyInfo'].nil?
            @CompanyInfo = CompanyApplyInfo.new
            @CompanyInfo.deserialize(params['CompanyInfo'])
          end
        end
      end

      # ModifyCompanyApply返回参数结构体
      class ModifyCompanyApplyResponse < TencentCloud::Common::AbstractModel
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

      # ModifyExtension请求参数结构体
      class ModifyExtensionRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param ExtensionId: 分机号
        # @type ExtensionId: String
        # @param ExtensionName: 分机名称
        # @type ExtensionName: String
        # @param SkillGroupIds: 所属技能组列表
        # @type SkillGroupIds: Array
        # @param Relation: 绑定坐席邮箱账号
        # @type Relation: String

        attr_accessor :SdkAppId, :ExtensionId, :ExtensionName, :SkillGroupIds, :Relation

        def initialize(sdkappid=nil, extensionid=nil, extensionname=nil, skillgroupids=nil, relation=nil)
          @SdkAppId = sdkappid
          @ExtensionId = extensionid
          @ExtensionName = extensionname
          @SkillGroupIds = skillgroupids
          @Relation = relation
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @ExtensionId = params['ExtensionId']
          @ExtensionName = params['ExtensionName']
          @SkillGroupIds = params['SkillGroupIds']
          @Relation = params['Relation']
        end
      end

      # ModifyExtension返回参数结构体
      class ModifyExtensionResponse < TencentCloud::Common::AbstractModel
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

      # ModifyOwnNumberApply请求参数结构体
      class ModifyOwnNumberApplyRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param DetailList: 线路相关参数
        # @type DetailList: Array
        # @param ApplyId: 审批单号
        # @type ApplyId: Integer
        # @param Prefix: 送号前缀
        # @type Prefix: String
        # @param MobileNddPrefix: 国内长途手机前缀码
        # @type MobileNddPrefix: String
        # @param LocalNumberTrimAC: 同市固话去掉区号
        # @type LocalNumberTrimAC: Boolean
        # @param CalleeFormatPassthrough: 被叫格式透传 （完成透传用户输入，不做处理）
        # @type CalleeFormatPassthrough: Boolean
        # @param CallerFormatPassthrough: 主叫格式透传 （完成透传用户输入，不做处理）
        # @type CallerFormatPassthrough: Boolean
        # @param InternationalNumberPrefix: 国际长途前缀码
        # @type InternationalNumberPrefix: String

        attr_accessor :SdkAppId, :DetailList, :ApplyId, :Prefix, :MobileNddPrefix, :LocalNumberTrimAC, :CalleeFormatPassthrough, :CallerFormatPassthrough, :InternationalNumberPrefix

        def initialize(sdkappid=nil, detaillist=nil, applyid=nil, prefix=nil, mobilenddprefix=nil, localnumbertrimac=nil, calleeformatpassthrough=nil, callerformatpassthrough=nil, internationalnumberprefix=nil)
          @SdkAppId = sdkappid
          @DetailList = detaillist
          @ApplyId = applyid
          @Prefix = prefix
          @MobileNddPrefix = mobilenddprefix
          @LocalNumberTrimAC = localnumbertrimac
          @CalleeFormatPassthrough = calleeformatpassthrough
          @CallerFormatPassthrough = callerformatpassthrough
          @InternationalNumberPrefix = internationalnumberprefix
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          unless params['DetailList'].nil?
            @DetailList = []
            params['DetailList'].each do |i|
              ownnumberapplydetailitem_tmp = OwnNumberApplyDetailItem.new
              ownnumberapplydetailitem_tmp.deserialize(i)
              @DetailList << ownnumberapplydetailitem_tmp
            end
          end
          @ApplyId = params['ApplyId']
          @Prefix = params['Prefix']
          @MobileNddPrefix = params['MobileNddPrefix']
          @LocalNumberTrimAC = params['LocalNumberTrimAC']
          @CalleeFormatPassthrough = params['CalleeFormatPassthrough']
          @CallerFormatPassthrough = params['CallerFormatPassthrough']
          @InternationalNumberPrefix = params['InternationalNumberPrefix']
        end
      end

      # ModifyOwnNumberApply返回参数结构体
      class ModifyOwnNumberApplyResponse < TencentCloud::Common::AbstractModel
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

      # ModifyStaffPassword请求参数结构体
      class ModifyStaffPasswordRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param Email: 座席邮箱
        # @type Email: String
        # @param Password: 设置的密码
        # @type Password: String

        attr_accessor :SdkAppId, :Email, :Password

        def initialize(sdkappid=nil, email=nil, password=nil)
          @SdkAppId = sdkappid
          @Email = email
          @Password = password
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @Email = params['Email']
          @Password = params['Password']
        end
      end

      # ModifyStaffPassword返回参数结构体
      class ModifyStaffPasswordResponse < TencentCloud::Common::AbstractModel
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

      # ModifyStaff请求参数结构体
      class ModifyStaffRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param Email: 座席账户
        # @type Email: String
        # @param Name: 座席名称
        # @type Name: String
        # @param Phone: 座席手机号（带0086前缀,示例：008618011111111）
        # @type Phone: String
        # @param Nick: 座席昵称
        # @type Nick: String
        # @param StaffNo: 座席工号
        # @type StaffNo: String
        # @param SkillGroupIds: 绑定技能组ID列表
        # @type SkillGroupIds: Array
        # @param UseMobileCallOut: 是否开启手机外呼开关
        # @type UseMobileCallOut: Boolean
        # @param UseMobileAccept: 手机接听模式 0 - 关闭 | 1 - 仅离线 | 2 - 始终
        # @type UseMobileAccept: Integer
        # @param ExtensionNumber: 座席分机号（1 到 8 打头，4 - 6 位）
        # @type ExtensionNumber: String
        # @param ForwardingConfig: 呼叫转移配置
        # @type ForwardingConfig: :class:`Tencentcloud::Ccc.v20200210.models.ForwardingConfig`

        attr_accessor :SdkAppId, :Email, :Name, :Phone, :Nick, :StaffNo, :SkillGroupIds, :UseMobileCallOut, :UseMobileAccept, :ExtensionNumber, :ForwardingConfig

        def initialize(sdkappid=nil, email=nil, name=nil, phone=nil, nick=nil, staffno=nil, skillgroupids=nil, usemobilecallout=nil, usemobileaccept=nil, extensionnumber=nil, forwardingconfig=nil)
          @SdkAppId = sdkappid
          @Email = email
          @Name = name
          @Phone = phone
          @Nick = nick
          @StaffNo = staffno
          @SkillGroupIds = skillgroupids
          @UseMobileCallOut = usemobilecallout
          @UseMobileAccept = usemobileaccept
          @ExtensionNumber = extensionnumber
          @ForwardingConfig = forwardingconfig
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @Email = params['Email']
          @Name = params['Name']
          @Phone = params['Phone']
          @Nick = params['Nick']
          @StaffNo = params['StaffNo']
          @SkillGroupIds = params['SkillGroupIds']
          @UseMobileCallOut = params['UseMobileCallOut']
          @UseMobileAccept = params['UseMobileAccept']
          @ExtensionNumber = params['ExtensionNumber']
          unless params['ForwardingConfig'].nil?
            @ForwardingConfig = ForwardingConfig.new
            @ForwardingConfig.deserialize(params['ForwardingConfig'])
          end
        end
      end

      # ModifyStaff返回参数结构体
      class ModifyStaffResponse < TencentCloud::Common::AbstractModel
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

      # 号码信息
      class NumberInfo < TencentCloud::Common::AbstractModel
        # @param Number: <p>号码</p>
        # @type Number: String
        # @param CallOutSkillGroupIds: <p>绑定的外呼技能组</p>
        # @type CallOutSkillGroupIds: Array
        # @param State: <p>号码状态，1-正常，2-欠费停用，4-管理员停用，5-违规停用</p>
        # @type State: Integer
        # @param CostType: <p>是否自携号码</p><p>枚举值：</p><ul><li>0： 非自携</li><li>1： 自携</li></ul>
        # @type CostType: Integer

        attr_accessor :Number, :CallOutSkillGroupIds, :State, :CostType

        def initialize(number=nil, calloutskillgroupids=nil, state=nil, costtype=nil)
          @Number = number
          @CallOutSkillGroupIds = calloutskillgroupids
          @State = state
          @CostType = costtype
        end

        def deserialize(params)
          @Number = params['Number']
          @CallOutSkillGroupIds = params['CallOutSkillGroupIds']
          @State = params['State']
          @CostType = params['CostType']
        end
      end

      # Oauth2鉴权
      class OauthConfig < TencentCloud::Common::AbstractModel
        # @param TokenURL: 
        # @type TokenURL: String
        # @param ClientId: 
        # @type ClientId: String
        # @param ClientSecret: 
        # @type ClientSecret: String

        attr_accessor :TokenURL, :ClientId, :ClientSecret

        def initialize(tokenurl=nil, clientid=nil, clientsecret=nil)
          @TokenURL = tokenurl
          @ClientId = clientid
          @ClientSecret = clientsecret
        end

        def deserialize(params)
          @TokenURL = params['TokenURL']
          @ClientId = params['ClientId']
          @ClientSecret = params['ClientSecret']
        end
      end

      # 用户自带号码审批明细数据类型
      class OwnNumberApplyDetailItem < TencentCloud::Common::AbstractModel
        # @param CallType: 号码类型：0-呼入|1-呼出|2-呼入呼出
        # @type CallType: Integer
        # @param PhoneNumber: 线路号码
        # @type PhoneNumber: String
        # @param MaxCallCount: 最大并发呼叫数
        # @type MaxCallCount: Integer
        # @param MaxCallPSec: 每秒最大并发数
        # @type MaxCallPSec: Integer
        # @param OutboundCalleeFormat: 呼出被叫格式，使用 {+E.164} 或 {E.164},
        # @type OutboundCalleeFormat: String
        # @param CarrierPhoneNumber: 运营商号码
        # @type CarrierPhoneNumber: String

        attr_accessor :CallType, :PhoneNumber, :MaxCallCount, :MaxCallPSec, :OutboundCalleeFormat, :CarrierPhoneNumber

        def initialize(calltype=nil, phonenumber=nil, maxcallcount=nil, maxcallpsec=nil, outboundcalleeformat=nil, carrierphonenumber=nil)
          @CallType = calltype
          @PhoneNumber = phonenumber
          @MaxCallCount = maxcallcount
          @MaxCallPSec = maxcallpsec
          @OutboundCalleeFormat = outboundcalleeformat
          @CarrierPhoneNumber = carrierphonenumber
        end

        def deserialize(params)
          @CallType = params['CallType']
          @PhoneNumber = params['PhoneNumber']
          @MaxCallCount = params['MaxCallCount']
          @MaxCallPSec = params['MaxCallPSec']
          @OutboundCalleeFormat = params['OutboundCalleeFormat']
          @CarrierPhoneNumber = params['CarrierPhoneNumber']
        end
      end

      # PSTN 会话类型。
      class PSTNSession < TencentCloud::Common::AbstractModel
        # @param SessionID: 会话 ID
        # @type SessionID: String
        # @param RoomID: 会话临时房间 ID
        # @type RoomID: String
        # @param Caller: 主叫
        # @type Caller: String
        # @param Callee: 被叫
        # @type Callee: String
        # @param StartTimestamp: 开始时间，Unix 时间戳
        # @type StartTimestamp: Integer
        # @param RingTimestamp: 振铃时间，Unix 时间戳
        # @type RingTimestamp: Integer
        # @param AcceptTimestamp: 接听时间，Unix 时间戳
        # @type AcceptTimestamp: Integer
        # @param StaffEmail: 座席邮箱
        # @type StaffEmail: String
        # @param StaffNumber: 座席工号
        # @type StaffNumber: String
        # @param SessionStatus: 会话状态
        # ringing 振铃中
        # seatJoining  等待座席接听
        # inProgress 进行中
        # finished 已完成
        # @type SessionStatus: String
        # @param Direction: 会话呼叫方向， 0 呼入 | 1 - 呼出
        # @type Direction: Integer
        # @param OutBoundCaller: 转外线使用的号码（转外线主叫）
        # @type OutBoundCaller: String
        # @param OutBoundCallee: 转外线被叫
        # @type OutBoundCallee: String
        # @param ProtectedCaller: 主叫号码保护ID，开启号码保护映射功能时有效，且Caller字段置空
        # @type ProtectedCaller: String
        # @param ProtectedCallee: 被叫号码保护ID，开启号码保护映射功能时有效，且Callee字段置空
        # @type ProtectedCallee: String

        attr_accessor :SessionID, :RoomID, :Caller, :Callee, :StartTimestamp, :RingTimestamp, :AcceptTimestamp, :StaffEmail, :StaffNumber, :SessionStatus, :Direction, :OutBoundCaller, :OutBoundCallee, :ProtectedCaller, :ProtectedCallee

        def initialize(sessionid=nil, roomid=nil, caller=nil, callee=nil, starttimestamp=nil, ringtimestamp=nil, accepttimestamp=nil, staffemail=nil, staffnumber=nil, sessionstatus=nil, direction=nil, outboundcaller=nil, outboundcallee=nil, protectedcaller=nil, protectedcallee=nil)
          @SessionID = sessionid
          @RoomID = roomid
          @Caller = caller
          @Callee = callee
          @StartTimestamp = starttimestamp
          @RingTimestamp = ringtimestamp
          @AcceptTimestamp = accepttimestamp
          @StaffEmail = staffemail
          @StaffNumber = staffnumber
          @SessionStatus = sessionstatus
          @Direction = direction
          @OutBoundCaller = outboundcaller
          @OutBoundCallee = outboundcallee
          @ProtectedCaller = protectedcaller
          @ProtectedCallee = protectedcallee
        end

        def deserialize(params)
          @SessionID = params['SessionID']
          @RoomID = params['RoomID']
          @Caller = params['Caller']
          @Callee = params['Callee']
          @StartTimestamp = params['StartTimestamp']
          @RingTimestamp = params['RingTimestamp']
          @AcceptTimestamp = params['AcceptTimestamp']
          @StaffEmail = params['StaffEmail']
          @StaffNumber = params['StaffNumber']
          @SessionStatus = params['SessionStatus']
          @Direction = params['Direction']
          @OutBoundCaller = params['OutBoundCaller']
          @OutBoundCallee = params['OutBoundCallee']
          @ProtectedCaller = params['ProtectedCaller']
          @ProtectedCallee = params['ProtectedCallee']
        end
      end

      # PSTN 会话信息
      class PSTNSessionInfo < TencentCloud::Common::AbstractModel
        # @param SessionID: 会话 ID
        # @type SessionID: String
        # @param RoomID: 会话临时房间 ID
        # @type RoomID: String
        # @param Caller: 主叫
        # @type Caller: String
        # @param Callee: 被叫
        # @type Callee: String
        # @param StartTimestamp: 开始时间，Unix 时间戳
        # @type StartTimestamp: String
        # @param AcceptTimestamp: 接听时间，Unix 时间戳
        # @type AcceptTimestamp: String
        # @param StaffEmail: 座席邮箱
        # @type StaffEmail: String
        # @param StaffNumber: 座席工号
        # @type StaffNumber: String
        # @param SessionStatus: 座席状态 inProgress 进行中
        # @type SessionStatus: String
        # @param Direction: 会话呼叫方向， 0 呼入 | 1 - 呼出
        # @type Direction: Integer
        # @param RingTimestamp: 振铃时间，Unix 时间戳
        # @type RingTimestamp: Integer
        # @param ProtectedCaller: 主叫号码保护ID，开启号码保护映射功能时有效，且Caller字段置空
        # @type ProtectedCaller: String
        # @param ProtectedCallee: 被叫号码保护ID，开启号码保护映射功能时有效，且Callee字段置空
        # @type ProtectedCallee: String

        attr_accessor :SessionID, :RoomID, :Caller, :Callee, :StartTimestamp, :AcceptTimestamp, :StaffEmail, :StaffNumber, :SessionStatus, :Direction, :RingTimestamp, :ProtectedCaller, :ProtectedCallee

        def initialize(sessionid=nil, roomid=nil, caller=nil, callee=nil, starttimestamp=nil, accepttimestamp=nil, staffemail=nil, staffnumber=nil, sessionstatus=nil, direction=nil, ringtimestamp=nil, protectedcaller=nil, protectedcallee=nil)
          @SessionID = sessionid
          @RoomID = roomid
          @Caller = caller
          @Callee = callee
          @StartTimestamp = starttimestamp
          @AcceptTimestamp = accepttimestamp
          @StaffEmail = staffemail
          @StaffNumber = staffnumber
          @SessionStatus = sessionstatus
          @Direction = direction
          @RingTimestamp = ringtimestamp
          @ProtectedCaller = protectedcaller
          @ProtectedCallee = protectedcallee
        end

        def deserialize(params)
          @SessionID = params['SessionID']
          @RoomID = params['RoomID']
          @Caller = params['Caller']
          @Callee = params['Callee']
          @StartTimestamp = params['StartTimestamp']
          @AcceptTimestamp = params['AcceptTimestamp']
          @StaffEmail = params['StaffEmail']
          @StaffNumber = params['StaffNumber']
          @SessionStatus = params['SessionStatus']
          @Direction = params['Direction']
          @RingTimestamp = params['RingTimestamp']
          @ProtectedCaller = params['ProtectedCaller']
          @ProtectedCallee = params['ProtectedCallee']
        end
      end

      # 套餐包购买信息
      class PackageBuyInfo < TencentCloud::Common::AbstractModel
        # @param PackageId: 套餐包Id
        # @type PackageId: String
        # @param Type: 套餐包类型，0-外呼套餐包|1-400呼入套餐包
        # @type Type: Integer
        # @param CapacitySize: 套餐包总量
        # @type CapacitySize: Integer
        # @param CapacityRemain: 套餐包剩余量
        # @type CapacityRemain: Integer
        # @param BuyTime: 购买时间戳
        # @type BuyTime: Integer
        # @param EndTime: 截止时间戳
        # @type EndTime: Integer

        attr_accessor :PackageId, :Type, :CapacitySize, :CapacityRemain, :BuyTime, :EndTime

        def initialize(packageid=nil, type=nil, capacitysize=nil, capacityremain=nil, buytime=nil, endtime=nil)
          @PackageId = packageid
          @Type = type
          @CapacitySize = capacitysize
          @CapacityRemain = capacityremain
          @BuyTime = buytime
          @EndTime = endtime
        end

        def deserialize(params)
          @PackageId = params['PackageId']
          @Type = params['Type']
          @CapacitySize = params['CapacitySize']
          @CapacityRemain = params['CapacityRemain']
          @BuyTime = params['BuyTime']
          @EndTime = params['EndTime']
        end
      end

      # PauseAutoCalloutTask请求参数结构体
      class PauseAutoCalloutTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务Id
        # @type TaskId: Integer
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer

        attr_accessor :TaskId, :SdkAppId

        def initialize(taskid=nil, sdkappid=nil)
          @TaskId = taskid
          @SdkAppId = sdkappid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @SdkAppId = params['SdkAppId']
        end
      end

      # PauseAutoCalloutTask返回参数结构体
      class PauseAutoCalloutTaskResponse < TencentCloud::Common::AbstractModel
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

      # PausePredictiveDialingCampaign请求参数结构体
      class PausePredictiveDialingCampaignRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param CampaignId: 任务 ID
        # @type CampaignId: Integer

        attr_accessor :SdkAppId, :CampaignId

        def initialize(sdkappid=nil, campaignid=nil)
          @SdkAppId = sdkappid
          @CampaignId = campaignid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @CampaignId = params['CampaignId']
        end
      end

      # PausePredictiveDialingCampaign返回参数结构体
      class PausePredictiveDialingCampaignResponse < TencentCloud::Common::AbstractModel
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

      # 号码购买信息
      class PhoneNumBuyInfo < TencentCloud::Common::AbstractModel
        # @param PhoneNum: 电话号码
        # @type PhoneNum: String
        # @param Type: 号码类型，0-固话|1-虚商号码|2-运营商号码|3-400号码
        # @type Type: Integer
        # @param CallType: 号码呼叫类型，1-呼入|2-呼出|3-呼入呼出
        # @type CallType: Integer
        # @param BuyTime: 购买时间戳
        # @type BuyTime: Integer
        # @param EndTime: 截止时间戳
        # @type EndTime: Integer
        # @param State: 号码状态，1正常|2欠费停用|4管理员停用|5违规停用
        # @type State: Integer

        attr_accessor :PhoneNum, :Type, :CallType, :BuyTime, :EndTime, :State

        def initialize(phonenum=nil, type=nil, calltype=nil, buytime=nil, endtime=nil, state=nil)
          @PhoneNum = phonenum
          @Type = type
          @CallType = calltype
          @BuyTime = buytime
          @EndTime = endtime
          @State = state
        end

        def deserialize(params)
          @PhoneNum = params['PhoneNum']
          @Type = params['Type']
          @CallType = params['CallType']
          @BuyTime = params['BuyTime']
          @EndTime = params['EndTime']
          @State = params['State']
        end
      end

      # PlaySoundCall请求参数结构体
      class PlaySoundCallRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param SessionId: 会话ID
        # @type SessionId: String
        # @param FileId: 音频文件 ID，参见管理端-电话客服-放音文件管理
        # @type FileId: Integer
        # @param PlayTimes: 放音次数，默认 1 次
        # @type PlayTimes: Integer

        attr_accessor :SdkAppId, :SessionId, :FileId, :PlayTimes

        def initialize(sdkappid=nil, sessionid=nil, fileid=nil, playtimes=nil)
          @SdkAppId = sdkappid
          @SessionId = sessionid
          @FileId = fileid
          @PlayTimes = playtimes
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @SessionId = params['SessionId']
          @FileId = params['FileId']
          @PlayTimes = params['PlayTimes']
        end
      end

      # PlaySoundCall返回参数结构体
      class PlaySoundCallResponse < TencentCloud::Common::AbstractModel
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

      # ResetExtensionPassword请求参数结构体
      class ResetExtensionPasswordRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param ExtensionId: 分机号
        # @type ExtensionId: String

        attr_accessor :SdkAppId, :ExtensionId

        def initialize(sdkappid=nil, extensionid=nil)
          @SdkAppId = sdkappid
          @ExtensionId = extensionid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @ExtensionId = params['ExtensionId']
        end
      end

      # ResetExtensionPassword返回参数结构体
      class ResetExtensionPasswordResponse < TencentCloud::Common::AbstractModel
        # @param Password: 重置后密码
        # @type Password: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Password, :RequestId

        def initialize(password=nil, requestid=nil)
          @Password = password
          @RequestId = requestid
        end

        def deserialize(params)
          @Password = params['Password']
          @RequestId = params['RequestId']
        end
      end

      # RestoreMemberOnline请求参数结构体
      class RestoreMemberOnlineRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param UserId: 客服ID
        # @type UserId: String

        attr_accessor :SdkAppId, :UserId

        def initialize(sdkappid=nil, userid=nil)
          @SdkAppId = sdkappid
          @UserId = userid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @UserId = params['UserId']
        end
      end

      # RestoreMemberOnline返回参数结构体
      class RestoreMemberOnlineResponse < TencentCloud::Common::AbstractModel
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

      # ResumeAutoCalloutTask请求参数结构体
      class ResumeAutoCalloutTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务Id
        # @type TaskId: Integer
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer

        attr_accessor :TaskId, :SdkAppId

        def initialize(taskid=nil, sdkappid=nil)
          @TaskId = taskid
          @SdkAppId = sdkappid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @SdkAppId = params['SdkAppId']
        end
      end

      # ResumeAutoCalloutTask返回参数结构体
      class ResumeAutoCalloutTaskResponse < TencentCloud::Common::AbstractModel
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

      # ResumePredictiveDialingCampaign请求参数结构体
      class ResumePredictiveDialingCampaignRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param CampaignId: 任务 ID
        # @type CampaignId: Integer

        attr_accessor :SdkAppId, :CampaignId

        def initialize(sdkappid=nil, campaignid=nil)
          @SdkAppId = sdkappid
          @CampaignId = campaignid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @CampaignId = params['CampaignId']
        end
      end

      # ResumePredictiveDialingCampaign返回参数结构体
      class ResumePredictiveDialingCampaignResponse < TencentCloud::Common::AbstractModel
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

      # 自动外呼限定重呼标签
      class RetryTagItem < TencentCloud::Common::AbstractModel
        # @param TagName: <p>标签名称</p>
        # @type TagName: String
        # @param TagValue: <p>标签值</p>
        # @type TagValue: String

        attr_accessor :TagName, :TagValue

        def initialize(tagname=nil, tagvalue=nil)
          @TagName = tagname
          @TagValue = tagvalue
        end

        def deserialize(params)
          @TagName = params['TagName']
          @TagValue = params['TagValue']
        end
      end

      # http return key
      class ReturnKey < TencentCloud::Common::AbstractModel
        # @param Key: 
        # @type Key: String

        attr_accessor :Key

        def initialize(key=nil)
          @Key = key
        end

        def deserialize(params)
          @Key = params['Key']
        end
      end

      # 应用购买信息
      class SdkAppIdBuyInfo < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用ID
        # @type SdkAppId: Integer
        # @param Name: 应用名称
        # @type Name: String
        # @param StaffBuyNum: 座席购买数（还在有效期内）
        # @type StaffBuyNum: Integer
        # @param StaffBuyList: 座席购买列表 （还在有效期内）
        # @type StaffBuyList: Array
        # @param PhoneNumBuyList: 号码购买列表
        # @type PhoneNumBuyList: Array
        # @param SipBuyNum: 办公电话购买数（还在有效期内）
        # @type SipBuyNum: Integer

        attr_accessor :SdkAppId, :Name, :StaffBuyNum, :StaffBuyList, :PhoneNumBuyList, :SipBuyNum

        def initialize(sdkappid=nil, name=nil, staffbuynum=nil, staffbuylist=nil, phonenumbuylist=nil, sipbuynum=nil)
          @SdkAppId = sdkappid
          @Name = name
          @StaffBuyNum = staffbuynum
          @StaffBuyList = staffbuylist
          @PhoneNumBuyList = phonenumbuylist
          @SipBuyNum = sipbuynum
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @Name = params['Name']
          @StaffBuyNum = params['StaffBuyNum']
          unless params['StaffBuyList'].nil?
            @StaffBuyList = []
            params['StaffBuyList'].each do |i|
              staffbuyinfo_tmp = StaffBuyInfo.new
              staffbuyinfo_tmp.deserialize(i)
              @StaffBuyList << staffbuyinfo_tmp
            end
          end
          unless params['PhoneNumBuyList'].nil?
            @PhoneNumBuyList = []
            params['PhoneNumBuyList'].each do |i|
              phonenumbuyinfo_tmp = PhoneNumBuyInfo.new
              phonenumbuyinfo_tmp.deserialize(i)
              @PhoneNumBuyList << phonenumbuyinfo_tmp
            end
          end
          @SipBuyNum = params['SipBuyNum']
        end
      end

      # 座席用户信息
      class SeatUserInfo < TencentCloud::Common::AbstractModel
        # @param Name: 座席名称
        # @type Name: String
        # @param Mail: 座席邮箱
        # @type Mail: String
        # @param StaffNumber: 工号
        # @type StaffNumber: String
        # @param Phone: 座席电话号码（带0086前缀）
        # @type Phone: String
        # @param Nick: 座席昵称
        # @type Nick: String
        # @param UserId: 用户ID
        # @type UserId: String
        # @param SkillGroupNameList: 座席关联的技能组列表
        # @type SkillGroupNameList: Array
        # @param Role: 1:管理员
        # 2:质检员
        # 3:普通座席
        # else:自定义角色ID
        # @type Role: Integer
        # @param ExtensionNumber: 座席分机号（1 到 8 打头，4 - 6 位）
        # @type ExtensionNumber: String

        attr_accessor :Name, :Mail, :StaffNumber, :Phone, :Nick, :UserId, :SkillGroupNameList, :Role, :ExtensionNumber

        def initialize(name=nil, mail=nil, staffnumber=nil, phone=nil, nick=nil, userid=nil, skillgroupnamelist=nil, role=nil, extensionnumber=nil)
          @Name = name
          @Mail = mail
          @StaffNumber = staffnumber
          @Phone = phone
          @Nick = nick
          @UserId = userid
          @SkillGroupNameList = skillgroupnamelist
          @Role = role
          @ExtensionNumber = extensionnumber
        end

        def deserialize(params)
          @Name = params['Name']
          @Mail = params['Mail']
          @StaffNumber = params['StaffNumber']
          @Phone = params['Phone']
          @Nick = params['Nick']
          @UserId = params['UserId']
          @SkillGroupNameList = params['SkillGroupNameList']
          @Role = params['Role']
          @ExtensionNumber = params['ExtensionNumber']
        end
      end

      # 参与者信息
      class ServeParticipant < TencentCloud::Common::AbstractModel
        # @param Mail: 座席邮箱
        # @type Mail: String
        # @param Phone: 座席电话
        # @type Phone: String
        # @param RingTimestamp: 振铃时间戳，Unix 秒级时间戳
        # @type RingTimestamp: Integer
        # @param AcceptTimestamp: 接听时间戳，Unix 秒级时间戳
        # @type AcceptTimestamp: Integer
        # @param EndedTimestamp: 结束时间戳，Unix 秒级时间戳
        # @type EndedTimestamp: Integer
        # @param RecordId: 录音 ID，能够索引到座席侧的录音
        # @type RecordId: String
        # @param Type: 参与者类型，"staffSeat", "outboundSeat", "staffPhoneSeat"
        # @type Type: String
        # @param TransferFrom: 转接来源座席信息
        # @type TransferFrom: String
        # @param TransferFromType: 转接来源参与者类型，取值与 Type 一致
        # @type TransferFromType: String
        # @param TransferTo: 转接去向座席信息
        # @type TransferTo: String
        # @param TransferToType: 转接去向参与者类型，取值与 Type 一致
        # @type TransferToType: String
        # @param SkillGroupId: 技能组 ID
        # @type SkillGroupId: Integer
        # @param EndStatusString: 结束状态

        # 中文详情[参考](https://www.tencentcloud.com/zh/document/product/1229/71847)

        # 英文详情[参考](https://www.tencentcloud.com/document/product/1229/71847?lang=en)
        # @type EndStatusString: String
        # @param RecordURL: 录音 URL
        # @type RecordURL: String
        # @param Sequence: 参与者序号，从 0 开始
        # @type Sequence: Integer
        # @param StartTimestamp: 开始时间戳，Unix 秒级时间戳
        # @type StartTimestamp: Integer
        # @param SkillGroupName: 技能组名称
        # @type SkillGroupName: String
        # @param CustomRecordURL: 录音转存第三方COS地址
        # @type CustomRecordURL: String

        attr_accessor :Mail, :Phone, :RingTimestamp, :AcceptTimestamp, :EndedTimestamp, :RecordId, :Type, :TransferFrom, :TransferFromType, :TransferTo, :TransferToType, :SkillGroupId, :EndStatusString, :RecordURL, :Sequence, :StartTimestamp, :SkillGroupName, :CustomRecordURL

        def initialize(mail=nil, phone=nil, ringtimestamp=nil, accepttimestamp=nil, endedtimestamp=nil, recordid=nil, type=nil, transferfrom=nil, transferfromtype=nil, transferto=nil, transfertotype=nil, skillgroupid=nil, endstatusstring=nil, recordurl=nil, sequence=nil, starttimestamp=nil, skillgroupname=nil, customrecordurl=nil)
          @Mail = mail
          @Phone = phone
          @RingTimestamp = ringtimestamp
          @AcceptTimestamp = accepttimestamp
          @EndedTimestamp = endedtimestamp
          @RecordId = recordid
          @Type = type
          @TransferFrom = transferfrom
          @TransferFromType = transferfromtype
          @TransferTo = transferto
          @TransferToType = transfertotype
          @SkillGroupId = skillgroupid
          @EndStatusString = endstatusstring
          @RecordURL = recordurl
          @Sequence = sequence
          @StartTimestamp = starttimestamp
          @SkillGroupName = skillgroupname
          @CustomRecordURL = customrecordurl
        end

        def deserialize(params)
          @Mail = params['Mail']
          @Phone = params['Phone']
          @RingTimestamp = params['RingTimestamp']
          @AcceptTimestamp = params['AcceptTimestamp']
          @EndedTimestamp = params['EndedTimestamp']
          @RecordId = params['RecordId']
          @Type = params['Type']
          @TransferFrom = params['TransferFrom']
          @TransferFromType = params['TransferFromType']
          @TransferTo = params['TransferTo']
          @TransferToType = params['TransferToType']
          @SkillGroupId = params['SkillGroupId']
          @EndStatusString = params['EndStatusString']
          @RecordURL = params['RecordURL']
          @Sequence = params['Sequence']
          @StartTimestamp = params['StartTimestamp']
          @SkillGroupName = params['SkillGroupName']
          @CustomRecordURL = params['CustomRecordURL']
        end
      end

      # 服务端控制AI对话机器人播报指定文本
      class ServerPushText < TencentCloud::Common::AbstractModel
        # @param Text: 服务端推送播报文本
        # @type Text: String
        # @param Interrupt: 是否允许该文本打断机器人说话
        # @type Interrupt: Boolean
        # @param StopAfterPlay: 播报完文本后，是否自动关闭对话任务
        # @type StopAfterPlay: Boolean
        # @param Audio: 服务端推送播报音频
        #     格式说明：音频必须为单声道，采样率必须跟对应TTS的采样率保持一致，编码为Base64字符串。
        #     输入规则：当提供Audio字段时，将不接受Text字段的输入。系统将直接播放Audio字段中的音频内容。
        # @type Audio: String
        # @param DropMode: 默认为0，仅在Interrupt为false时有效
        # - 0表示当前有交互发生时，会丢弃Interrupt为false的消息
        # - 1表示当前有交互发生时，不会丢弃Interrupt为false的消息，而是缓存下来，等待当前交互结束后，再去处理

        # 注意：DropMode为1时，允许缓存多个消息，如果后续出现了打断，缓存的消息会被清空
        # @type DropMode: Integer
        # @param Priority: ServerPushText消息的优先级，0表示可被打断，1表示不会被打断。
        # 注意：在接收到Priority=1的消息后，后续其他任何消息都会被忽略（包括Priority=1的消息），直到Priority=1的消息处理结束。该字段可与Interrupt、DropMode字段配合使用。
        # 例子：
        # - Priority=1、Interrupt=true，会打断现有交互，立刻播报，播报过程中不会被打断
        # - Priority=1、Interrupt=false、DropMode=1，会等待当前交互结束，再进行播报，播报过程中不会被打断
        # @type Priority: Integer
        # @param AddHistory: 是否将文本加入到llm历史上下文中
        # @type AddHistory: Boolean

        attr_accessor :Text, :Interrupt, :StopAfterPlay, :Audio, :DropMode, :Priority, :AddHistory

        def initialize(text=nil, interrupt=nil, stopafterplay=nil, audio=nil, dropmode=nil, priority=nil, addhistory=nil)
          @Text = text
          @Interrupt = interrupt
          @StopAfterPlay = stopafterplay
          @Audio = audio
          @DropMode = dropmode
          @Priority = priority
          @AddHistory = addhistory
        end

        def deserialize(params)
          @Text = params['Text']
          @Interrupt = params['Interrupt']
          @StopAfterPlay = params['StopAfterPlay']
          @Audio = params['Audio']
          @DropMode = params['DropMode']
          @Priority = params['Priority']
          @AddHistory = params['AddHistory']
        end
      end

      # 通话事件
      class SessionEvent < TencentCloud::Common::AbstractModel
        # @param Timestamp: 事件时间戳，Unix 秒级时间戳
        # @type Timestamp: Integer
        # @param EventType: 事件类型，目前支持 StaffHold StaffUnhold StaffMute StaffUnmute
        # @type EventType: String
        # @param StaffEventDetail: 座席相关事件详情
        # @type StaffEventDetail: :class:`Tencentcloud::Ccc.v20200210.models.EventStaffDetail`

        attr_accessor :Timestamp, :EventType, :StaffEventDetail

        def initialize(timestamp=nil, eventtype=nil, staffeventdetail=nil)
          @Timestamp = timestamp
          @EventType = eventtype
          @StaffEventDetail = staffeventdetail
        end

        def deserialize(params)
          @Timestamp = params['Timestamp']
          @EventType = params['EventType']
          unless params['StaffEventDetail'].nil?
            @StaffEventDetail = EventStaffDetail.new
            @StaffEventDetail.deserialize(params['StaffEventDetail'])
          end
        end
      end

      # 创建 staff 的信息 item
      class SetStaffStatusItem < TencentCloud::Common::AbstractModel
        # @param StaffUserId: 座席账号
        # @type StaffUserId: String
        # @param Status: 状态，free 示闲 notReady 示忙 rest 小休
        # @type Status: String
        # @param Reason: 如果设置小休状态，这里是原因
        # @type Reason: String

        attr_accessor :StaffUserId, :Status, :Reason

        def initialize(staffuserid=nil, status=nil, reason=nil)
          @StaffUserId = staffuserid
          @Status = status
          @Reason = reason
        end

        def deserialize(params)
          @StaffUserId = params['StaffUserId']
          @Status = params['Status']
          @Reason = params['Reason']
        end
      end

      # SetStaffStatus请求参数结构体
      class SetStaffStatusRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param StaffStatusList: 设置座席状态列表，最大个数 10
        # @type StaffStatusList: Array

        attr_accessor :SdkAppId, :StaffStatusList

        def initialize(sdkappid=nil, staffstatuslist=nil)
          @SdkAppId = sdkappid
          @StaffStatusList = staffstatuslist
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          unless params['StaffStatusList'].nil?
            @StaffStatusList = []
            params['StaffStatusList'].each do |i|
              setstaffstatusitem_tmp = SetStaffStatusItem.new
              setstaffstatusitem_tmp.deserialize(i)
              @StaffStatusList << setstaffstatusitem_tmp
            end
          end
        end
      end

      # SetStaffStatus返回参数结构体
      class SetStaffStatusResponse < TencentCloud::Common::AbstractModel
        # @param StaffStatusList: 设置座席状态应答列表
        # @type StaffStatusList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :StaffStatusList, :RequestId

        def initialize(staffstatuslist=nil, requestid=nil)
          @StaffStatusList = staffstatuslist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['StaffStatusList'].nil?
            @StaffStatusList = []
            params['StaffStatusList'].each do |i|
              setstaffstatusrspitem_tmp = SetStaffStatusRspItem.new
              setstaffstatusrspitem_tmp.deserialize(i)
              @StaffStatusList << setstaffstatusrspitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 设置 staff 状态应答 item
      class SetStaffStatusRspItem < TencentCloud::Common::AbstractModel
        # @param StaffUserId: 座席账号
        # @type StaffUserId: String
        # @param ErrorCode: 错误码，参考协议整体错误码
        # @type ErrorCode: String
        # @param ErrorMessage: 错误信息
        # @type ErrorMessage: String
        # @param Status: 当前状态
        # @type Status: String
        # @param Reason: 当前状态如果是小休，这里是原因
        # @type Reason: String
        # @param PreviousStatus: 之前状态
        # @type PreviousStatus: String
        # @param PreviousReason: 之前状态如果是小休，这里是原因
        # @type PreviousReason: String

        attr_accessor :StaffUserId, :ErrorCode, :ErrorMessage, :Status, :Reason, :PreviousStatus, :PreviousReason

        def initialize(staffuserid=nil, errorcode=nil, errormessage=nil, status=nil, reason=nil, previousstatus=nil, previousreason=nil)
          @StaffUserId = staffuserid
          @ErrorCode = errorcode
          @ErrorMessage = errormessage
          @Status = status
          @Reason = reason
          @PreviousStatus = previousstatus
          @PreviousReason = previousreason
        end

        def deserialize(params)
          @StaffUserId = params['StaffUserId']
          @ErrorCode = params['ErrorCode']
          @ErrorMessage = params['ErrorMessage']
          @Status = params['Status']
          @Reason = params['Reason']
          @PreviousStatus = params['PreviousStatus']
          @PreviousReason = params['PreviousReason']
        end
      end

      # 技能组信息
      class SkillGroupInfoItem < TencentCloud::Common::AbstractModel
        # @param SkillGroupId: 技能组ID
        # @type SkillGroupId: Integer
        # @param SkillGroupName: 技能组名称
        # @type SkillGroupName: String
        # @param Type: （废弃）类型：IM、TEL、ALL（全媒体）
        # @type Type: String
        # @param RoutePolicy: 会话分配策略
        # @type RoutePolicy: String
        # @param UsingLastSeat: 会话分配是否优先上次服务座席
        # @type UsingLastSeat: Integer
        # @param MaxConcurrency: 单客服最大并发数（电话类型默认1）
        # @type MaxConcurrency: Integer
        # @param LastModifyTimestamp: 最后修改时间
        # @type LastModifyTimestamp: Integer
        # @param SkillGroupType: 技能组类型0-电话，1-在线，3-音频，4-视频
        # @type SkillGroupType: Integer
        # @param Alias: 技能组内线号码
        # @type Alias: String
        # @param RingAll: 是否同振
        # @type RingAll: Boolean

        attr_accessor :SkillGroupId, :SkillGroupName, :Type, :RoutePolicy, :UsingLastSeat, :MaxConcurrency, :LastModifyTimestamp, :SkillGroupType, :Alias, :RingAll

        def initialize(skillgroupid=nil, skillgroupname=nil, type=nil, routepolicy=nil, usinglastseat=nil, maxconcurrency=nil, lastmodifytimestamp=nil, skillgrouptype=nil, _alias=nil, ringall=nil)
          @SkillGroupId = skillgroupid
          @SkillGroupName = skillgroupname
          @Type = type
          @RoutePolicy = routepolicy
          @UsingLastSeat = usinglastseat
          @MaxConcurrency = maxconcurrency
          @LastModifyTimestamp = lastmodifytimestamp
          @SkillGroupType = skillgrouptype
          @Alias = _alias
          @RingAll = ringall
        end

        def deserialize(params)
          @SkillGroupId = params['SkillGroupId']
          @SkillGroupName = params['SkillGroupName']
          @Type = params['Type']
          @RoutePolicy = params['RoutePolicy']
          @UsingLastSeat = params['UsingLastSeat']
          @MaxConcurrency = params['MaxConcurrency']
          @LastModifyTimestamp = params['LastModifyTimestamp']
          @SkillGroupType = params['SkillGroupType']
          @Alias = params['Alias']
          @RingAll = params['RingAll']
        end
      end

      # 技能组信息
      class SkillGroupItem < TencentCloud::Common::AbstractModel
        # @param SkillGroupId: 技能组ID
        # @type SkillGroupId: Integer
        # @param SkillGroupName: 技能组名称
        # @type SkillGroupName: String
        # @param Priority: 优先级
        # @type Priority: Integer
        # @param Type: 类型：IM、TEL、ALL（全媒体）
        # @type Type: String

        attr_accessor :SkillGroupId, :SkillGroupName, :Priority, :Type

        def initialize(skillgroupid=nil, skillgroupname=nil, priority=nil, type=nil)
          @SkillGroupId = skillgroupid
          @SkillGroupName = skillgroupname
          @Priority = priority
          @Type = type
        end

        def deserialize(params)
          @SkillGroupId = params['SkillGroupId']
          @SkillGroupName = params['SkillGroupName']
          @Priority = params['Priority']
          @Type = params['Type']
        end
      end

      # 座席购买信息
      class StaffBuyInfo < TencentCloud::Common::AbstractModel
        # @param Num: 购买座席数量
        # @type Num: Integer
        # @param BuyTime: 购买时间戳
        # @type BuyTime: Integer
        # @param EndTime: 截止时间戳
        # @type EndTime: Integer
        # @param SipNum: 购买办公电话数量
        # @type SipNum: Integer

        attr_accessor :Num, :BuyTime, :EndTime, :SipNum

        def initialize(num=nil, buytime=nil, endtime=nil, sipnum=nil)
          @Num = num
          @BuyTime = buytime
          @EndTime = endtime
          @SipNum = sipnum
        end

        def deserialize(params)
          @Num = params['Num']
          @BuyTime = params['BuyTime']
          @EndTime = params['EndTime']
          @SipNum = params['SipNum']
        end
      end

      # 带有技能组优先级的座席信息
      class StaffInfo < TencentCloud::Common::AbstractModel
        # @param Name: 座席名称
        # @type Name: String
        # @param Mail: 座席邮箱
        # @type Mail: String
        # @param Phone: 座席电话号码
        # @type Phone: String
        # @param Nick: 座席昵称
        # @type Nick: String
        # @param StaffNumber: 座席工号
        # @type StaffNumber: String
        # @param RoleId: 用户角色 ID，一个用户绑定了多个角色时以RoleIdList为准
        # @type RoleId: Integer
        # @param RoleIdList: 用户角色id列表
        # @type RoleIdList: Integer
        # @param RoleList: 用户角色id列表
        # @type RoleList: Array
        # @param SkillGroupList: 所属技能组列表
        # @type SkillGroupList: Array
        # @param LastModifyTimestamp: 最后修改时间
        # @type LastModifyTimestamp: Integer
        # @param ExtensionNumber: 座席分机号（1 到 8 打头，4 - 6 位）
        # @type ExtensionNumber: String
        # @param ForwardingConfig: 呼叫转移配置
        # @type ForwardingConfig: :class:`Tencentcloud::Ccc.v20200210.models.ForwardingConfig`

        attr_accessor :Name, :Mail, :Phone, :Nick, :StaffNumber, :RoleId, :RoleIdList, :RoleList, :SkillGroupList, :LastModifyTimestamp, :ExtensionNumber, :ForwardingConfig
        extend Gem::Deprecate
        deprecate :RoleId, :none, 2026, 11
        deprecate :RoleId=, :none, 2026, 11
        deprecate :RoleIdList, :none, 2026, 11
        deprecate :RoleIdList=, :none, 2026, 11

        def initialize(name=nil, mail=nil, phone=nil, nick=nil, staffnumber=nil, roleid=nil, roleidlist=nil, rolelist=nil, skillgrouplist=nil, lastmodifytimestamp=nil, extensionnumber=nil, forwardingconfig=nil)
          @Name = name
          @Mail = mail
          @Phone = phone
          @Nick = nick
          @StaffNumber = staffnumber
          @RoleId = roleid
          @RoleIdList = roleidlist
          @RoleList = rolelist
          @SkillGroupList = skillgrouplist
          @LastModifyTimestamp = lastmodifytimestamp
          @ExtensionNumber = extensionnumber
          @ForwardingConfig = forwardingconfig
        end

        def deserialize(params)
          @Name = params['Name']
          @Mail = params['Mail']
          @Phone = params['Phone']
          @Nick = params['Nick']
          @StaffNumber = params['StaffNumber']
          @RoleId = params['RoleId']
          @RoleIdList = params['RoleIdList']
          @RoleList = params['RoleList']
          unless params['SkillGroupList'].nil?
            @SkillGroupList = []
            params['SkillGroupList'].each do |i|
              skillgroupitem_tmp = SkillGroupItem.new
              skillgroupitem_tmp.deserialize(i)
              @SkillGroupList << skillgroupitem_tmp
            end
          end
          @LastModifyTimestamp = params['LastModifyTimestamp']
          @ExtensionNumber = params['ExtensionNumber']
          unless params['ForwardingConfig'].nil?
            @ForwardingConfig = ForwardingConfig.new
            @ForwardingConfig.deserialize(params['ForwardingConfig'])
          end
        end
      end

      # 座席绑定技能组列表
      class StaffSkillGroupList < TencentCloud::Common::AbstractModel
        # @param SkillGroupId: 技能组ID
        # @type SkillGroupId: Integer
        # @param Priority: 座席在技能组中的优先级（1为最高，5最低，默认3）
        # @type Priority: Integer

        attr_accessor :SkillGroupId, :Priority

        def initialize(skillgroupid=nil, priority=nil)
          @SkillGroupId = skillgroupid
          @Priority = priority
        end

        def deserialize(params)
          @SkillGroupId = params['SkillGroupId']
          @Priority = params['Priority']
        end
      end

      # 座席状态
      class StaffStatus < TencentCloud::Common::AbstractModel
        # @param Cursor: 查询使用的游标，分页场景使用
        # @type Cursor: String
        # @param Timestamp: 状态时间戳，Unix 秒级时间戳
        # @type Timestamp: Integer
        # @param Status: 座席状态 free 示闲 | busy 忙碌 | rest 小休 | notReady 示忙 | afterCallWork 话后调整 | offline 离线
        # @type Status: String
        # @param SessionId: 状态关联的会话 Id
        # @type SessionId: String
        # @param Reason: 小休原因
        # @type Reason: String
        # @param StaffEmail: 座席邮箱
        # @type StaffEmail: String
        # @param StaffNo: 座席工号
        # @type StaffNo: String

        attr_accessor :Cursor, :Timestamp, :Status, :SessionId, :Reason, :StaffEmail, :StaffNo

        def initialize(cursor=nil, timestamp=nil, status=nil, sessionid=nil, reason=nil, staffemail=nil, staffno=nil)
          @Cursor = cursor
          @Timestamp = timestamp
          @Status = status
          @SessionId = sessionid
          @Reason = reason
          @StaffEmail = staffemail
          @StaffNo = staffno
        end

        def deserialize(params)
          @Cursor = params['Cursor']
          @Timestamp = params['Timestamp']
          @Status = params['Status']
          @SessionId = params['SessionId']
          @Reason = params['Reason']
          @StaffEmail = params['StaffEmail']
          @StaffNo = params['StaffNo']
        end
      end

      # 座席状态补充信息
      class StaffStatusExtra < TencentCloud::Common::AbstractModel
        # @param Type: im - 文本 | tel - 电话 | all - 全媒体
        # @type Type: String
        # @param Direct: in - 呼入 | out - 呼出
        # @type Direct: String

        attr_accessor :Type, :Direct

        def initialize(type=nil, direct=nil)
          @Type = type
          @Direct = direct
        end

        def deserialize(params)
          @Type = params['Type']
          @Direct = params['Direct']
        end
      end

      # 座席状态相关信息
      class StaffStatusMetrics < TencentCloud::Common::AbstractModel
        # @param Email: 座席邮箱
        # @type Email: String
        # @param Status: 座席状态 free 示闲 | busy 忙碌 | rest 小休 | notReady 示忙 | afterCallWork 话后调整 | offline 离线
        # @type Status: String
        # @param StatusExtra: 座席状态补充信息
        # @type StatusExtra: :class:`Tencentcloud::Ccc.v20200210.models.StaffStatusExtra`
        # @param OnlineDuration: 当天在线总时长
        # @type OnlineDuration: Integer
        # @param FreeDuration: 当天示闲总时长
        # @type FreeDuration: Integer
        # @param BusyDuration: 当天忙碌总时长
        # @type BusyDuration: Integer
        # @param NotReadyDuration: 当天示忙总时长
        # @type NotReadyDuration: Integer
        # @param RestDuration: 当天小休总时长
        # @type RestDuration: Integer
        # @param AfterCallWorkDuration: 当天话后调整总时长
        # @type AfterCallWorkDuration: Integer
        # @param Reason: 小休原因
        # @type Reason: String
        # @param ReserveRest: 是否预约小休
        # @type ReserveRest: Boolean
        # @param ReserveNotReady: 是否预约示忙
        # @type ReserveNotReady: Boolean
        # @param UseMobileAccept: 手机接听模式： 0 - 关闭 | 1 - 仅离线 | 2- 始终
        # @type UseMobileAccept: Integer
        # @param UseMobileCallOut: 手机外呼开关
        # @type UseMobileCallOut: Boolean
        # @param LastOnlineTimestamp: 最近一次上线时间戳
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastOnlineTimestamp: Integer
        # @param LastStatusTimestamp: 最近一次状态时间戳
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastStatusTimestamp: Integer
        # @param ClientInfo: 客服登录的端信息
        # @type ClientInfo: Array

        attr_accessor :Email, :Status, :StatusExtra, :OnlineDuration, :FreeDuration, :BusyDuration, :NotReadyDuration, :RestDuration, :AfterCallWorkDuration, :Reason, :ReserveRest, :ReserveNotReady, :UseMobileAccept, :UseMobileCallOut, :LastOnlineTimestamp, :LastStatusTimestamp, :ClientInfo

        def initialize(email=nil, status=nil, statusextra=nil, onlineduration=nil, freeduration=nil, busyduration=nil, notreadyduration=nil, restduration=nil, aftercallworkduration=nil, reason=nil, reserverest=nil, reservenotready=nil, usemobileaccept=nil, usemobilecallout=nil, lastonlinetimestamp=nil, laststatustimestamp=nil, clientinfo=nil)
          @Email = email
          @Status = status
          @StatusExtra = statusextra
          @OnlineDuration = onlineduration
          @FreeDuration = freeduration
          @BusyDuration = busyduration
          @NotReadyDuration = notreadyduration
          @RestDuration = restduration
          @AfterCallWorkDuration = aftercallworkduration
          @Reason = reason
          @ReserveRest = reserverest
          @ReserveNotReady = reservenotready
          @UseMobileAccept = usemobileaccept
          @UseMobileCallOut = usemobilecallout
          @LastOnlineTimestamp = lastonlinetimestamp
          @LastStatusTimestamp = laststatustimestamp
          @ClientInfo = clientinfo
        end

        def deserialize(params)
          @Email = params['Email']
          @Status = params['Status']
          unless params['StatusExtra'].nil?
            @StatusExtra = StaffStatusExtra.new
            @StatusExtra.deserialize(params['StatusExtra'])
          end
          @OnlineDuration = params['OnlineDuration']
          @FreeDuration = params['FreeDuration']
          @BusyDuration = params['BusyDuration']
          @NotReadyDuration = params['NotReadyDuration']
          @RestDuration = params['RestDuration']
          @AfterCallWorkDuration = params['AfterCallWorkDuration']
          @Reason = params['Reason']
          @ReserveRest = params['ReserveRest']
          @ReserveNotReady = params['ReserveNotReady']
          @UseMobileAccept = params['UseMobileAccept']
          @UseMobileCallOut = params['UseMobileCallOut']
          @LastOnlineTimestamp = params['LastOnlineTimestamp']
          @LastStatusTimestamp = params['LastStatusTimestamp']
          unless params['ClientInfo'].nil?
            @ClientInfo = []
            params['ClientInfo'].each do |i|
              clientinfo_tmp = ClientInfo.new
              clientinfo_tmp.deserialize(i)
              @ClientInfo << clientinfo_tmp
            end
          end
        end
      end

      # StopAutoCalloutTask请求参数结构体
      class StopAutoCalloutTaskRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param TaskId: 任务Id
        # @type TaskId: Integer

        attr_accessor :SdkAppId, :TaskId

        def initialize(sdkappid=nil, taskid=nil)
          @SdkAppId = sdkappid
          @TaskId = taskid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @TaskId = params['TaskId']
        end
      end

      # StopAutoCalloutTask返回参数结构体
      class StopAutoCalloutTaskResponse < TencentCloud::Common::AbstractModel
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

      # 电话话单信息
      class TelCdrInfo < TencentCloud::Common::AbstractModel
        # @param Caller: <p>主叫号码</p>
        # @type Caller: String
        # @param Callee: <p>被叫号码</p>
        # @type Callee: String
        # @param Time: <p>呼叫发起时间戳，Unix 时间戳</p>
        # @type Time: Integer
        # @param Direction: <p>呼入呼出方向 0 呼入 1 呼出</p>
        # @type Direction: Integer
        # @param CallType: <p>通话类型 1 呼出 2 呼入 3 音频呼入 5 预测式外呼 6 内线呼叫</p>
        # @type CallType: Integer
        # @param Duration: <p>通话时长</p>
        # @type Duration: Integer
        # @param RecordURL: <p>录音信息</p>
        # @type RecordURL: String
        # @param RecordId: <p>录音 ID</p>
        # @type RecordId: String
        # @param SeatUser: <p>座席信息</p>
        # @type SeatUser: :class:`Tencentcloud::Ccc.v20200210.models.SeatUserInfo`
        # @param EndStatus: <p>EndStatus与EndStatusString一一对应，具体枚举如下：</p><p><strong>场景             EndStatus    EndStatusString    状态说明</strong></p><p>电话呼入&amp;呼出    1            ok                            <strong>正常通话</strong></p><p>电话呼入                 102            ivrGiveUp            <strong>IVR期间用户放弃</strong></p><p>电话呼入                 103            waitingGiveUp           <strong>排队时用户放弃</strong></p><p>电话呼入                 104            ringingGiveUp           <strong>振铃时用户放弃</strong></p><p>电话呼入                 105            noSeatOnline           <strong>无座席在线</strong></p><p>电话呼入              106           notWorkTime           <strong>非工作时间</strong>   </p><p>电话呼入                107           ivrEnd                   <strong>IVR全自动结束(无人工介入)</strong></p><p>电话呼入                100          blackList <strong>黑名单(系统侧)</strong></p><p>电话呼出             108            restrictedCallee    <strong>全局外呼风险号码拦截(系统侧)</strong></p><p>电话呼出             109            tooManyRequest        <strong>外呼频控拦截(系统侧)</strong></p><p>电话呼出             110            restrictedArea        <strong>外呼地域拦截(系统侧)</strong></p><p>电话呼出             111            restrictedTime    <strong>外呼时段拦截(系统侧)</strong></p><p>电话呼出             202            notAnswer     <strong>被叫未接听</strong></p><p>电话呼出            203        userReject    <strong>被叫拒接挂断</strong></p><p>电话呼出              204        powerOff    <strong>被叫关机</strong></p><p>电话呼出           205            numberNotExist    <strong>被叫空号</strong></p><p>电话呼出             206               busy    <strong>被叫忙</strong></p><p>电话呼出               207               outOfCredit    <strong>被叫欠费</strong></p><p>电话呼出             208               operatorError    <strong>运营商线路异常</strong></p><p>电话呼出             209               callerCancel    <strong>主叫取消</strong></p><p>电话呼出            210               notInService    <strong>被叫不在服务区</strong></p><p>电话呼入&amp;呼出    211    clientError    <strong>座席客户端错误</strong></p><p>电话呼出        212     carrierBlocked      <strong>运营商拦截</strong></p><p>电话呼出        213     callReminder      <strong>提示来电提醒</strong></p><p>电话呼出        215     numberInvalid      <strong>被叫号码无效</strong></p><p>电话呼出        216     callRestricted      <strong>提示呼叫受限</strong></p><p>电话呼出        217     calleeRestricted      <strong>被叫黑名单受限</strong></p><p>电话呼出        218     areaRestricted      <strong>被叫区域受限</strong></p><p>电话呼出        219     promptCallForwarding      <strong>提示呼叫转移</strong></p><p>电话呼出        220     callerCancelWhileRing      <strong>振铃中主叫取消</strong></p><p>电话呼出        221     callerCancelWithoutRing      <strong>未振铃被叫号码异常</strong></p><p>电话呼出        222     voiceMailReached      <strong>语音信箱挂断</strong></p><p>音频呼入        501     callConflict      <strong>VoIP用户呼叫冲突终止</strong></p><p>音频呼入        502     clientTimeout      <strong>VoIP用户客户端超时</strong></p><p>音频呼入        503     voipClientError      <strong>VoIP用户客户端错误</strong></p><p>中文详情<a href="https://www.tencentcloud.com/zh/document/product/1229/71847">参考</a></p><p>英文详情<a href="https://www.tencentcloud.com/document/product/1229/71847?lang=en">参考</a></p>
        # @type EndStatus: Integer
        # @param SkillGroup: <p>技能组名称</p>
        # @type SkillGroup: String
        # @param CallerLocation: <p>主叫归属地</p>
        # @type CallerLocation: String
        # @param IVRDuration: <p>IVR 阶段耗时</p>
        # @type IVRDuration: Integer
        # @param RingTimestamp: <p>振铃时间戳，UNIX 秒级时间戳</p>
        # @type RingTimestamp: Integer
        # @param AcceptTimestamp: <p>接听时间戳，UNIX 秒级时间戳</p>
        # @type AcceptTimestamp: Integer
        # @param EndedTimestamp: <p>结束时间戳，UNIX 秒级时间戳</p>
        # @type EndedTimestamp: Integer
        # @param IVRKeyPressed: <p>IVR 按键信息 ，e.g. [&quot;1&quot;,&quot;2&quot;,&quot;3&quot;]</p>
        # @type IVRKeyPressed: Array
        # @param IVRKeyPressedEx: <p>IVR按键信息（e.g.xa0[{&quot;Key&quot;:&quot;1&quot;,&quot;Label&quot;:&quot;非常满意&quot;}]）</p>
        # @type IVRKeyPressedEx: Array
        # @param HungUpSide: <p>挂机方 seat 座席 user 用户 system 系统</p>
        # @type HungUpSide: String
        # @param ServeParticipants: <p>服务参与者列表</p>
        # @type ServeParticipants: Array
        # @param SkillGroupId: <p>技能组ID</p>
        # @type SkillGroupId: Integer
        # @param EndStatusString: <p>参考 EndStatus 字段</p>
        # @type EndStatusString: String
        # @param StartTimestamp: <p>会话开始时间戳，UNIX 秒级时间戳</p>
        # @type StartTimestamp: Integer
        # @param QueuedTimestamp: <p>进入排队时间，Unix 秒级时间戳</p>
        # @type QueuedTimestamp: Integer
        # @param PostIVRKeyPressed: <p>后置IVR按键信息（e.g.xa0[{&quot;Key&quot;:&quot;1&quot;,&quot;Label&quot;:&quot;非常满意&quot;}]）</p>
        # @type PostIVRKeyPressed: Array
        # @param PostIVRKeyPressedEx: <p>满意度按键信息 Key 为 noInput 表示进入满意度但无按键</p>
        # @type PostIVRKeyPressedEx: Array
        # @param QueuedSkillGroupId: <p>排队技能组Id</p>
        # @type QueuedSkillGroupId: Integer
        # @param SessionId: <p>会话 ID</p>
        # @type SessionId: String
        # @param ProtectedCaller: <p>主叫号码保护ID，开启号码保护映射功能时有效，且Caller字段置空</p>
        # @type ProtectedCaller: String
        # @param ProtectedCallee: <p>被叫号码保护ID，开启号码保护映射功能时有效，且Callee字段置空</p>
        # @type ProtectedCallee: String
        # @param Uui: <p>客户自定义数据（User-to-User Interface）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Uui: String
        # @param UUI: <p>客户自定义数据（User-to-User Interface）</p>
        # @type UUI: String
        # @param AsrUrl: <p>获取录音ASR文本信息地址</p>
        # @type AsrUrl: String
        # @param AsrStatus: <p>AsrUrl的状态：Complete<br>已完成;<br>Processing<br>正在生成中;<br>NotExists<br>无记录(未开启生成离线asr或者无套餐包)</p>
        # @type AsrStatus: String
        # @param CustomRecordURL: <p>录音转存第三方COS地址</p>
        # @type CustomRecordURL: String
        # @param Remark: <p>备注</p>
        # @type Remark: String
        # @param QueuedSkillGroupName: <p>排队技能组名称</p>
        # @type QueuedSkillGroupName: String
        # @param VoicemailRecordURL: <p>通话中语音留言录音URL</p>
        # @type VoicemailRecordURL: Array
        # @param VoicemailAsrURL: <p>通话中语音留言ASR文本信息地址</p>
        # @type VoicemailAsrURL: Array
        # @param AIAgentId: <p>如果是智能体相关通话，这里是智能体 ID</p>
        # @type AIAgentId: Integer
        # @param AIAgentName: <p>如果是智能体相关通话，这里是智能体名称</p>
        # @type AIAgentName: String
        # @param SysHangupReason: <p>接通后系统挂断原因，枚举类似</p>
        # @type SysHangupReason: Integer
        # @param SysHangupReasonString: <p>接通后系统挂断原因，文字描述信息</p>
        # @type SysHangupReasonString: String
        # @param EndStatusV2: <p>通话结束状态V2（灰度中）</p>
        # @type EndStatusV2: Integer

        attr_accessor :Caller, :Callee, :Time, :Direction, :CallType, :Duration, :RecordURL, :RecordId, :SeatUser, :EndStatus, :SkillGroup, :CallerLocation, :IVRDuration, :RingTimestamp, :AcceptTimestamp, :EndedTimestamp, :IVRKeyPressed, :IVRKeyPressedEx, :HungUpSide, :ServeParticipants, :SkillGroupId, :EndStatusString, :StartTimestamp, :QueuedTimestamp, :PostIVRKeyPressed, :PostIVRKeyPressedEx, :QueuedSkillGroupId, :SessionId, :ProtectedCaller, :ProtectedCallee, :Uui, :UUI, :AsrUrl, :AsrStatus, :CustomRecordURL, :Remark, :QueuedSkillGroupName, :VoicemailRecordURL, :VoicemailAsrURL, :AIAgentId, :AIAgentName, :SysHangupReason, :SysHangupReasonString, :EndStatusV2
        extend Gem::Deprecate
        deprecate :IVRKeyPressed, :none, 2026, 11
        deprecate :IVRKeyPressed=, :none, 2026, 11
        deprecate :PostIVRKeyPressed, :none, 2026, 11
        deprecate :PostIVRKeyPressed=, :none, 2026, 11
        deprecate :Uui, :none, 2026, 11
        deprecate :Uui=, :none, 2026, 11

        def initialize(caller=nil, callee=nil, time=nil, direction=nil, calltype=nil, duration=nil, recordurl=nil, recordid=nil, seatuser=nil, endstatus=nil, skillgroup=nil, callerlocation=nil, ivrduration=nil, ringtimestamp=nil, accepttimestamp=nil, endedtimestamp=nil, ivrkeypressed=nil, ivrkeypressedex=nil, hungupside=nil, serveparticipants=nil, skillgroupid=nil, endstatusstring=nil, starttimestamp=nil, queuedtimestamp=nil, postivrkeypressed=nil, postivrkeypressedex=nil, queuedskillgroupid=nil, sessionid=nil, protectedcaller=nil, protectedcallee=nil, uui=nil, asrurl=nil, asrstatus=nil, customrecordurl=nil, remark=nil, queuedskillgroupname=nil, voicemailrecordurl=nil, voicemailasrurl=nil, aiagentid=nil, aiagentname=nil, syshangupreason=nil, syshangupreasonstring=nil, endstatusv2=nil)
          @Caller = caller
          @Callee = callee
          @Time = time
          @Direction = direction
          @CallType = calltype
          @Duration = duration
          @RecordURL = recordurl
          @RecordId = recordid
          @SeatUser = seatuser
          @EndStatus = endstatus
          @SkillGroup = skillgroup
          @CallerLocation = callerlocation
          @IVRDuration = ivrduration
          @RingTimestamp = ringtimestamp
          @AcceptTimestamp = accepttimestamp
          @EndedTimestamp = endedtimestamp
          @IVRKeyPressed = ivrkeypressed
          @IVRKeyPressedEx = ivrkeypressedex
          @HungUpSide = hungupside
          @ServeParticipants = serveparticipants
          @SkillGroupId = skillgroupid
          @EndStatusString = endstatusstring
          @StartTimestamp = starttimestamp
          @QueuedTimestamp = queuedtimestamp
          @PostIVRKeyPressed = postivrkeypressed
          @PostIVRKeyPressedEx = postivrkeypressedex
          @QueuedSkillGroupId = queuedskillgroupid
          @SessionId = sessionid
          @ProtectedCaller = protectedcaller
          @ProtectedCallee = protectedcallee
          @UUI = uui
          @AsrUrl = asrurl
          @AsrStatus = asrstatus
          @CustomRecordURL = customrecordurl
          @Remark = remark
          @QueuedSkillGroupName = queuedskillgroupname
          @VoicemailRecordURL = voicemailrecordurl
          @VoicemailAsrURL = voicemailasrurl
          @AIAgentId = aiagentid
          @AIAgentName = aiagentname
          @SysHangupReason = syshangupreason
          @SysHangupReasonString = syshangupreasonstring
          @EndStatusV2 = endstatusv2
        end

        def deserialize(params)
          @Caller = params['Caller']
          @Callee = params['Callee']
          @Time = params['Time']
          @Direction = params['Direction']
          @CallType = params['CallType']
          @Duration = params['Duration']
          @RecordURL = params['RecordURL']
          @RecordId = params['RecordId']
          unless params['SeatUser'].nil?
            @SeatUser = SeatUserInfo.new
            @SeatUser.deserialize(params['SeatUser'])
          end
          @EndStatus = params['EndStatus']
          @SkillGroup = params['SkillGroup']
          @CallerLocation = params['CallerLocation']
          @IVRDuration = params['IVRDuration']
          @RingTimestamp = params['RingTimestamp']
          @AcceptTimestamp = params['AcceptTimestamp']
          @EndedTimestamp = params['EndedTimestamp']
          @IVRKeyPressed = params['IVRKeyPressed']
          unless params['IVRKeyPressedEx'].nil?
            @IVRKeyPressedEx = []
            params['IVRKeyPressedEx'].each do |i|
              ivrkeypressedelement_tmp = IVRKeyPressedElement.new
              ivrkeypressedelement_tmp.deserialize(i)
              @IVRKeyPressedEx << ivrkeypressedelement_tmp
            end
          end
          @HungUpSide = params['HungUpSide']
          unless params['ServeParticipants'].nil?
            @ServeParticipants = []
            params['ServeParticipants'].each do |i|
              serveparticipant_tmp = ServeParticipant.new
              serveparticipant_tmp.deserialize(i)
              @ServeParticipants << serveparticipant_tmp
            end
          end
          @SkillGroupId = params['SkillGroupId']
          @EndStatusString = params['EndStatusString']
          @StartTimestamp = params['StartTimestamp']
          @QueuedTimestamp = params['QueuedTimestamp']
          unless params['PostIVRKeyPressed'].nil?
            @PostIVRKeyPressed = []
            params['PostIVRKeyPressed'].each do |i|
              ivrkeypressedelement_tmp = IVRKeyPressedElement.new
              ivrkeypressedelement_tmp.deserialize(i)
              @PostIVRKeyPressed << ivrkeypressedelement_tmp
            end
          end
          unless params['PostIVRKeyPressedEx'].nil?
            @PostIVRKeyPressedEx = []
            params['PostIVRKeyPressedEx'].each do |i|
              ivrkeypressedelement_tmp = IVRKeyPressedElement.new
              ivrkeypressedelement_tmp.deserialize(i)
              @PostIVRKeyPressedEx << ivrkeypressedelement_tmp
            end
          end
          @QueuedSkillGroupId = params['QueuedSkillGroupId']
          @SessionId = params['SessionId']
          @ProtectedCaller = params['ProtectedCaller']
          @ProtectedCallee = params['ProtectedCallee']
          @UUI = params['UUI']
          @AsrUrl = params['AsrUrl']
          @AsrStatus = params['AsrStatus']
          @CustomRecordURL = params['CustomRecordURL']
          @Remark = params['Remark']
          @QueuedSkillGroupName = params['QueuedSkillGroupName']
          @VoicemailRecordURL = params['VoicemailRecordURL']
          @VoicemailAsrURL = params['VoicemailAsrURL']
          @AIAgentId = params['AIAgentId']
          @AIAgentName = params['AIAgentName']
          @SysHangupReason = params['SysHangupReason']
          @SysHangupReasonString = params['SysHangupReasonString']
          @EndStatusV2 = params['EndStatusV2']
        end
      end

      # 时间范围，24 小时制，格式为 09:00:00
      class TimeRange < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>开始时间</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间</p>
        # @type EndTime: String

        attr_accessor :StartTime, :EndTime

        def initialize(starttime=nil, endtime=nil)
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # 承接语气词信息
      class ToneWordInfo < TencentCloud::Common::AbstractModel
        # @param FirstSentenceTimeout: 首句超时时间，单位秒
        # @type FirstSentenceTimeout: Float
        # @param ZHToneWords: 承接语气词
        # @type ZHToneWords: :class:`Tencentcloud::Ccc.v20200210.models.ZHToneWordsInfo`

        attr_accessor :FirstSentenceTimeout, :ZHToneWords

        def initialize(firstsentencetimeout=nil, zhtonewords=nil)
          @FirstSentenceTimeout = firstsentencetimeout
          @ZHToneWords = zhtonewords
        end

        def deserialize(params)
          @FirstSentenceTimeout = params['FirstSentenceTimeout']
          unless params['ZHToneWords'].nil?
            @ZHToneWords = ZHToneWordsInfo.new
            @ZHToneWords.deserialize(params['ZHToneWords'])
          end
        end
      end

      # 转接智能体配置
      class TransferToAgentItem < TencentCloud::Common::AbstractModel
        # @param TransferToAgentName: <p>转智能体的function calling 名称</p>
        # @type TransferToAgentName: String
        # @param TransferToAgentDesc: <p>转智能体描述</p>
        # @type TransferToAgentDesc: String
        # @param TransferToAgentId: <p>目标智能体ID</p>
        # @type TransferToAgentId: Integer

        attr_accessor :TransferToAgentName, :TransferToAgentDesc, :TransferToAgentId

        def initialize(transfertoagentname=nil, transfertoagentdesc=nil, transfertoagentid=nil)
          @TransferToAgentName = transfertoagentname
          @TransferToAgentDesc = transfertoagentdesc
          @TransferToAgentId = transfertoagentid
        end

        def deserialize(params)
          @TransferToAgentName = params['TransferToAgentName']
          @TransferToAgentDesc = params['TransferToAgentDesc']
          @TransferToAgentId = params['TransferToAgentId']
        end
      end

      # TransferToManual请求参数结构体
      class TransferToManualRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param SessionId: 会话ID
        # @type SessionId: String
        # @param SkillGroupId: 技能组Id
        # @type SkillGroupId: Integer

        attr_accessor :SdkAppId, :SessionId, :SkillGroupId

        def initialize(sdkappid=nil, sessionid=nil, skillgroupid=nil)
          @SdkAppId = sdkappid
          @SessionId = sessionid
          @SkillGroupId = skillgroupid
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @SessionId = params['SessionId']
          @SkillGroupId = params['SkillGroupId']
        end
      end

      # TransferToManual返回参数结构体
      class TransferToManualResponse < TencentCloud::Common::AbstractModel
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

      # 触发策略数组，每个策略里包含接口调用信息，挂断类型，通话标签，触发模式
      class TriggerStrategyItem < TencentCloud::Common::AbstractModel
        # @param InterfaceConfig: <p>http 接口相关参数</p>
        # @type InterfaceConfig: :class:`Tencentcloud::Ccc.v20200210.models.HttpCallbackConfig`
        # @param HangupTypes: <p>挂断类型</p>
        # @type HangupTypes: Array
        # @param CallTags: <p>通话标签</p>
        # @type CallTags: Array
        # @param TriggerMode: <p>触发模式</p><p>枚举值：</p><ul><li>ONCE_PER_NUMBER： 每个号码仅第一次命中条件时触发</li><li>ALWAYS_ON_MATCH： 每次命中条件均触发</li></ul>
        # @type TriggerMode: String

        attr_accessor :InterfaceConfig, :HangupTypes, :CallTags, :TriggerMode

        def initialize(interfaceconfig=nil, hanguptypes=nil, calltags=nil, triggermode=nil)
          @InterfaceConfig = interfaceconfig
          @HangupTypes = hanguptypes
          @CallTags = calltags
          @TriggerMode = triggermode
        end

        def deserialize(params)
          unless params['InterfaceConfig'].nil?
            @InterfaceConfig = HttpCallbackConfig.new
            @InterfaceConfig.deserialize(params['InterfaceConfig'])
          end
          @HangupTypes = params['HangupTypes']
          unless params['CallTags'].nil?
            @CallTags = []
            params['CallTags'].each do |i|
              retrytagitem_tmp = RetryTagItem.new
              retrytagitem_tmp.deserialize(i)
              @CallTags << retrytagitem_tmp
            end
          end
          @TriggerMode = params['TriggerMode']
        end
      end

      # UnbindNumberCallOutSkillGroup请求参数结构体
      class UnbindNumberCallOutSkillGroupRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param Number: 待解绑的号码
        # @type Number: String
        # @param SkillGroupIds: 待解绑的技能组Id列表
        # @type SkillGroupIds: Array

        attr_accessor :SdkAppId, :Number, :SkillGroupIds

        def initialize(sdkappid=nil, number=nil, skillgroupids=nil)
          @SdkAppId = sdkappid
          @Number = number
          @SkillGroupIds = skillgroupids
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @Number = params['Number']
          @SkillGroupIds = params['SkillGroupIds']
        end
      end

      # UnbindNumberCallOutSkillGroup返回参数结构体
      class UnbindNumberCallOutSkillGroupResponse < TencentCloud::Common::AbstractModel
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

      # UnbindStaffSkillGroupList请求参数结构体
      class UnbindStaffSkillGroupListRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param StaffEmail: 客服邮箱
        # @type StaffEmail: String
        # @param SkillGroupList: 解绑技能组列表
        # @type SkillGroupList: Array

        attr_accessor :SdkAppId, :StaffEmail, :SkillGroupList

        def initialize(sdkappid=nil, staffemail=nil, skillgrouplist=nil)
          @SdkAppId = sdkappid
          @StaffEmail = staffemail
          @SkillGroupList = skillgrouplist
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @StaffEmail = params['StaffEmail']
          @SkillGroupList = params['SkillGroupList']
        end
      end

      # UnbindStaffSkillGroupList返回参数结构体
      class UnbindStaffSkillGroupListResponse < TencentCloud::Common::AbstractModel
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

      # UpdateCCCSkillGroup请求参数结构体
      class UpdateCCCSkillGroupRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param SkillGroupID: 技能组ID
        # @type SkillGroupID: Integer
        # @param SkillGroupName: 修改后的技能组名字
        # @type SkillGroupName: String
        # @param MaxConcurrency: 修改后的最大并发数,同振最大为2
        # @type MaxConcurrency: Integer
        # @param RingAll: true同振，false顺振
        # @type RingAll: Boolean

        attr_accessor :SdkAppId, :SkillGroupID, :SkillGroupName, :MaxConcurrency, :RingAll

        def initialize(sdkappid=nil, skillgroupid=nil, skillgroupname=nil, maxconcurrency=nil, ringall=nil)
          @SdkAppId = sdkappid
          @SkillGroupID = skillgroupid
          @SkillGroupName = skillgroupname
          @MaxConcurrency = maxconcurrency
          @RingAll = ringall
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @SkillGroupID = params['SkillGroupID']
          @SkillGroupName = params['SkillGroupName']
          @MaxConcurrency = params['MaxConcurrency']
          @RingAll = params['RingAll']
        end
      end

      # UpdateCCCSkillGroup返回参数结构体
      class UpdateCCCSkillGroupResponse < TencentCloud::Common::AbstractModel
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

      # UpdatePredictiveDialingCampaign请求参数结构体
      class UpdatePredictiveDialingCampaignRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param CampaignId: 生成的任务 ID
        # @type CampaignId: Integer
        # @param Name: 任务名称
        # @type Name: String
        # @param Callees: 被叫列表，支持 E.164 或不带国家码形式的号码
        # @type Callees: Array
        # @param Callers: 主叫列表，使用管理端展示的号码格式
        # @type Callers: Array
        # @param CallOrder: 被叫呼叫顺序 0 随机 1 顺序
        # @type CallOrder: Integer
        # @param SkillGroupId: 使用的座席技能组 ID
        # @type SkillGroupId: Integer
        # @param Priority: 相同应用内多个任务运行优先级，从高到底 1 - 5
        # @type Priority: Integer
        # @param ExpectedAbandonRate: 预期呼损率，百分比，5 - 50
        # @type ExpectedAbandonRate: Integer
        # @param RetryInterval: 呼叫重试间隔时间，单位秒，60 - 86400
        # @type RetryInterval: Integer
        # @param StartTime: 任务启动时间，Unix 时间戳，到此时间后会自动启动任务
        # @type StartTime: Integer
        # @param EndTime: 任务结束时间，Unix 时间戳，到此时间后会自动终止任务
        # @type EndTime: Integer
        # @param IVRId: 指定的 IVR ID
        # @type IVRId: Integer
        # @param RetryTimes: 呼叫重试次数，0 - 2
        # @type RetryTimes: Integer
        # @param Variables: 自定义变量
        # @type Variables: Array
        # @param UUI: 	UUI
        # @type UUI: String
        # @param CalleeAttributes: 被叫属性
        # @type CalleeAttributes: Array

        attr_accessor :SdkAppId, :CampaignId, :Name, :Callees, :Callers, :CallOrder, :SkillGroupId, :Priority, :ExpectedAbandonRate, :RetryInterval, :StartTime, :EndTime, :IVRId, :RetryTimes, :Variables, :UUI, :CalleeAttributes

        def initialize(sdkappid=nil, campaignid=nil, name=nil, callees=nil, callers=nil, callorder=nil, skillgroupid=nil, priority=nil, expectedabandonrate=nil, retryinterval=nil, starttime=nil, endtime=nil, ivrid=nil, retrytimes=nil, variables=nil, uui=nil, calleeattributes=nil)
          @SdkAppId = sdkappid
          @CampaignId = campaignid
          @Name = name
          @Callees = callees
          @Callers = callers
          @CallOrder = callorder
          @SkillGroupId = skillgroupid
          @Priority = priority
          @ExpectedAbandonRate = expectedabandonrate
          @RetryInterval = retryinterval
          @StartTime = starttime
          @EndTime = endtime
          @IVRId = ivrid
          @RetryTimes = retrytimes
          @Variables = variables
          @UUI = uui
          @CalleeAttributes = calleeattributes
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          @CampaignId = params['CampaignId']
          @Name = params['Name']
          @Callees = params['Callees']
          @Callers = params['Callers']
          @CallOrder = params['CallOrder']
          @SkillGroupId = params['SkillGroupId']
          @Priority = params['Priority']
          @ExpectedAbandonRate = params['ExpectedAbandonRate']
          @RetryInterval = params['RetryInterval']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @IVRId = params['IVRId']
          @RetryTimes = params['RetryTimes']
          unless params['Variables'].nil?
            @Variables = []
            params['Variables'].each do |i|
              variable_tmp = Variable.new
              variable_tmp.deserialize(i)
              @Variables << variable_tmp
            end
          end
          @UUI = params['UUI']
          unless params['CalleeAttributes'].nil?
            @CalleeAttributes = []
            params['CalleeAttributes'].each do |i|
              calleeattribute_tmp = CalleeAttribute.new
              calleeattribute_tmp.deserialize(i)
              @CalleeAttributes << calleeattribute_tmp
            end
          end
        end
      end

      # UpdatePredictiveDialingCampaign返回参数结构体
      class UpdatePredictiveDialingCampaignResponse < TencentCloud::Common::AbstractModel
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

      # 上传音频文件信息
      class UploadAudioInfo < TencentCloud::Common::AbstractModel
        # @param CustomFileName: 文件别名（可重复）
        # @type CustomFileName: String
        # @param AudioUrl: 音频文件链接。(支持mp3和wav格式，文件不超过5MB)
        # @type AudioUrl: String

        attr_accessor :CustomFileName, :AudioUrl

        def initialize(customfilename=nil, audiourl=nil)
          @CustomFileName = customfilename
          @AudioUrl = audiourl
        end

        def deserialize(params)
          @CustomFileName = params['CustomFileName']
          @AudioUrl = params['AudioUrl']
        end
      end

      # 上传音频文件失败信息
      class UploadIvrAudioFailedInfo < TencentCloud::Common::AbstractModel
        # @param FileName: 文件名
        # @type FileName: String
        # @param FailedMsg: 失败原因
        # @type FailedMsg: String

        attr_accessor :FileName, :FailedMsg

        def initialize(filename=nil, failedmsg=nil)
          @FileName = filename
          @FailedMsg = failedmsg
        end

        def deserialize(params)
          @FileName = params['FileName']
          @FailedMsg = params['FailedMsg']
        end
      end

      # UploadIvrAudio请求参数结构体
      class UploadIvrAudioRequest < TencentCloud::Common::AbstractModel
        # @param SdkAppId: 应用 ID（必填），可以查看 https://console.cloud.tencent.com/ccc
        # @type SdkAppId: Integer
        # @param AudioList: 音频文件列表
        # @type AudioList: Array

        attr_accessor :SdkAppId, :AudioList

        def initialize(sdkappid=nil, audiolist=nil)
          @SdkAppId = sdkappid
          @AudioList = audiolist
        end

        def deserialize(params)
          @SdkAppId = params['SdkAppId']
          unless params['AudioList'].nil?
            @AudioList = []
            params['AudioList'].each do |i|
              uploadaudioinfo_tmp = UploadAudioInfo.new
              uploadaudioinfo_tmp.deserialize(i)
              @AudioList << uploadaudioinfo_tmp
            end
          end
        end
      end

      # UploadIvrAudio返回参数结构体
      class UploadIvrAudioResponse < TencentCloud::Common::AbstractModel
        # @param FailedFileList: 上传失败的文件列表
        # @type FailedFileList: Array
        # @param SuccessFileList: 上传成功文件列表
        # @type SuccessFileList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FailedFileList, :SuccessFileList, :RequestId

        def initialize(failedfilelist=nil, successfilelist=nil, requestid=nil)
          @FailedFileList = failedfilelist
          @SuccessFileList = successfilelist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['FailedFileList'].nil?
            @FailedFileList = []
            params['FailedFileList'].each do |i|
              uploadivraudiofailedinfo_tmp = UploadIvrAudioFailedInfo.new
              uploadivraudiofailedinfo_tmp.deserialize(i)
              @FailedFileList << uploadivraudiofailedinfo_tmp
            end
          end
          unless params['SuccessFileList'].nil?
            @SuccessFileList = []
            params['SuccessFileList'].each do |i|
              audiofileinfo_tmp = AudioFileInfo.new
              audiofileinfo_tmp.deserialize(i)
              @SuccessFileList << audiofileinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 用户发言事件
      class UserReplyEvent < TencentCloud::Common::AbstractModel
        # @param ASRTranscript: <p>ASR语音识别引擎将用户语音转换成的原始文本结果</p>
        # @type ASRTranscript: String
        # @param MatchedIntent: <p>命中画布中该对话节点配置的回复分类</p>
        # @type MatchedIntent: String
        # @param ExtractedSlots: <p>本轮收集到的词槽列表（TagType 为 2 或 3），json 序列化后的字符串。数组元素含 TagName（词槽名）、TagValue（词槽值）、TagType（词槽类型，2 表示必填词槽，3 表示选填词槽）三个字段；无词槽时为空字符串。</p>
        # @type ExtractedSlots: String
        # @param BranchType: <p>用户回复命中的分支类型</p><p>枚举值：</p><ul><li>Intent： 用户意图</li><li>Fallback： 兜底分支</li><li>NoResponse： 无响应跳转分支</li><li>SlotCollectionSuccess： 词槽收集完成跳转分支</li><li>SlotCollectionFail： 词槽收集失败跳转分支</li><li>GlobalIntent： 全局节点意图</li><li>LogicAnd： 逻辑判断节点 and</li><li>LogicOr： 逻辑判断节点 or</li><li>DTMFSuccess： DTMF 收号成功</li><li>DTMFFail： DTMF 收号失败</li><li>DTMFNavigation： DTMF 导航</li><li>DTMFExtension： DTMF 分机</li><li>DTMFCollection： DTMF 收号</li><li>TransferAgentFail： 转接智能体节点失败</li><li>Other： 其他分支类型</li></ul>
        # @type BranchType: String

        attr_accessor :ASRTranscript, :MatchedIntent, :ExtractedSlots, :BranchType

        def initialize(asrtranscript=nil, matchedintent=nil, extractedslots=nil, branchtype=nil)
          @ASRTranscript = asrtranscript
          @MatchedIntent = matchedintent
          @ExtractedSlots = extractedslots
          @BranchType = branchtype
        end

        def deserialize(params)
          @ASRTranscript = params['ASRTranscript']
          @MatchedIntent = params['MatchedIntent']
          @ExtractedSlots = params['ExtractedSlots']
          @BranchType = params['BranchType']
        end
      end

      # 变量
      class Variable < TencentCloud::Common::AbstractModel
        # @param Key: 变量名
        # @type Key: String
        # @param Value: 变量值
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

      # 承接语气词
      class ZHToneWordsInfo < TencentCloud::Common::AbstractModel
        # @param Neutral: 中性词列表
        # @type Neutral: Array
        # @param Positive: 正面词列表
        # @type Positive: Array
        # @param Negative: 负面词列表
        # @type Negative: Array

        attr_accessor :Neutral, :Positive, :Negative

        def initialize(neutral=nil, positive=nil, negative=nil)
          @Neutral = neutral
          @Positive = positive
          @Negative = negative
        end

        def deserialize(params)
          @Neutral = params['Neutral']
          @Positive = params['Positive']
          @Negative = params['Negative']
        end
      end

    end
  end
end

