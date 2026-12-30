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
  module Faceid
    module V20180301
      # 命中的攻击区域列表
      class AttackRegion < TencentCloud::Common::AbstractModel
        # @param Polygon: <p>攻击区域的四点坐标，固定为轴对齐矩形，按 左上 → 右上 → 右下 → 左下 顺时针顺序排列。单位为像素，坐标原点为图像左上角。数组长度固定为 4。</p>
        # @type Polygon: Array
        # @param Description: <p>攻击描述，对该区域命中的可疑特征进行详细说明。</p>
        # @type Description: String

        attr_accessor :Polygon, :Description

        def initialize(polygon=nil, description=nil)
          @Polygon = polygon
          @Description = description
        end

        def deserialize(params)
          unless params['Polygon'].nil?
            @Polygon = []
            params['Polygon'].each do |i|
              point_tmp = Point.new
              point_tmp.deserialize(i)
              @Polygon << point_tmp
            end
          end
          @Description = params['Description']
        end
      end

      # 疑似攻击风险详情
      class AttackRiskDetail < TencentCloud::Common::AbstractModel
        # @param Type: <p>疑似的攻击痕迹类型，具体类型如下：<br>SuspectedSpoofingAttack：翻拍攻击<br>SuspectedSynthesisImage：疑似合成图片<br>SuspectedSynthesisVideo：疑似合成视频<br>SuspectedAnomalyAttack：人脸特征疑似非真人<br>SuspectedAdversarialAttack：疑似对抗样本攻击<br>SuspectedBlackIndustry：疑似黑产批量模板攻击<br>SuspectedWatermark：疑似存在水印</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String

        attr_accessor :Type

        def initialize(type=nil)
          @Type = type
        end

        def deserialize(params)
          @Type = params['Type']
        end
      end

      # BankCard2EVerification请求参数结构体
      class BankCard2EVerificationRequest < TencentCloud::Common::AbstractModel
        # @param Name: 姓名。
        # @type Name: String
        # @param BankCard: 银行卡。
        # @type BankCard: String
        # @param Encryption: 敏感数据加密信息。
        # - 对传入信息（姓名、银行卡号）有加密需求的用户可使用此参数，详情请点击左侧链接。
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :Name, :BankCard, :Encryption

        def initialize(name=nil, bankcard=nil, encryption=nil)
          @Name = name
          @BankCard = bankcard
          @Encryption = encryption
        end

        def deserialize(params)
          @Name = params['Name']
          @BankCard = params['BankCard']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # BankCard2EVerification返回参数结构体
      class BankCard2EVerificationResponse < TencentCloud::Common::AbstractModel
        # @param Result: 认证结果码。
        # - 计费结果码：
        #   '0': '认证通过'。
        #   '-1': '认证未通过'。
        #  '-4': '持卡人信息有误'。
        #   '-5': '未开通无卡支付'。
        #   '-6': '此卡被没收'。
        #   '-7': '无效卡号'。
        #   '-8': '此卡无对应发卡行'。
        #   '-9': '该卡未初始化或睡眠卡'。
        #   '-10': '作弊卡、吞卡'。
        #   '-11': '此卡已挂失'。
        #   '-12': '该卡已过期'。
        #   '-13': '受限制的卡'。
        #   '-14': '密码错误次数超限'。
        #   '-15': '发卡行不支持此交易'。
        #   '-18': '卡状态异常或卡号错误'。

        # - 不计费结果码：
        #   '-2': '姓名校验不通过'。
        #   '-3': '银行卡号格式有误'。
        #   '-16': '验证中心服务繁忙'。
        #   '-17': '验证次数超限，请次日重试'。
        # @type Result: String
        # @param Description: 业务结果描述。
        # @type Description: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Description, :RequestId

        def initialize(result=nil, description=nil, requestid=nil)
          @Result = result
          @Description = description
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Description = params['Description']
          @RequestId = params['RequestId']
        end
      end

      # BankCard4EVerification请求参数结构体
      class BankCard4EVerificationRequest < TencentCloud::Common::AbstractModel
        # @param Name: 姓名。
        # @type Name: String
        # @param BankCard: 银行卡。
        # @type BankCard: String
        # @param Phone: 手机号码。
        # @type Phone: String
        # @param IdCard: 开户证件号。
        # - 与CertType参数的证件类型一致，如：身份证，则传入身份证号。
        # @type IdCard: String
        # @param CertType: 证件类型。
        # - 请确认该证件为开户时使用的证件类型，未用于开户的证件信息不支持验证。
        # - 目前默认为0：身份证，其他证件类型暂不支持。
        # @type CertType: Integer
        # @param Encryption: 敏感数据加密信息。
        # - 对传入信息（姓名、身份证号、手机号、银行卡号）有加密需求的用户可使用此参数，详情请点击左侧链接。
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :Name, :BankCard, :Phone, :IdCard, :CertType, :Encryption

        def initialize(name=nil, bankcard=nil, phone=nil, idcard=nil, certtype=nil, encryption=nil)
          @Name = name
          @BankCard = bankcard
          @Phone = phone
          @IdCard = idcard
          @CertType = certtype
          @Encryption = encryption
        end

        def deserialize(params)
          @Name = params['Name']
          @BankCard = params['BankCard']
          @Phone = params['Phone']
          @IdCard = params['IdCard']
          @CertType = params['CertType']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # BankCard4EVerification返回参数结构体
      class BankCard4EVerificationResponse < TencentCloud::Common::AbstractModel
        # @param Result: 认证结果码。
        # - 收费结果码：
        # '0': '认证通过'。
        # '-1': '认证未通过'。
        # '-6': '持卡人信息有误'。
        # '-7': '未开通无卡支付'。
        # '-8': '此卡被没收'。
        # '-9': '无效卡号'。
        # '-10': '此卡无对应发卡行'。
        # '-11': '该卡未初始化或睡眠卡'。
        # '-12': '作弊卡、吞卡'。
        # '-13': '此卡已挂失'。
        # '-14': '该卡已过期'。
        # '-15': '受限制的卡'。
        # '-16': '密码错误次数超限'。
        # '-17': '发卡行不支持此交易'。
        # '-21': '卡状态异常或卡号错误'。

        # - 不收费结果码：
        # '-2': '姓名校验不通过'。
        # '-3': '身份证号码有误'。
        # '-4': '银行卡号格式有误'。
        # '-5': '手机号码不合法'。
        # '-18': '验证中心服务繁忙'。
        # '-19': '验证次数超限，请次日重试'。
        # '-20': '该证件号暂不支持核验，当前仅支持二代身份证'。
        # @type Result: String
        # @param Description: 业务结果描述。
        # @type Description: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Description, :RequestId

        def initialize(result=nil, description=nil, requestid=nil)
          @Result = result
          @Description = description
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Description = params['Description']
          @RequestId = params['RequestId']
        end
      end

      # BankCardVerification请求参数结构体
      class BankCardVerificationRequest < TencentCloud::Common::AbstractModel
        # @param IdCard: 开户证件号。
        # - 与CertType参数的证件类型一致，如：身份证，则传入身份证号。
        # @type IdCard: String
        # @param Name: 姓名。
        # @type Name: String
        # @param BankCard: 银行卡。
        # @type BankCard: String
        # @param CertType: 证件类型。
        # - 请确认该证件为开户时使用的证件类型，未用于开户的证件信息不支持验证。
        # - 目前默认：0 身份证，其他证件类型暂不支持。
        # @type CertType: Integer
        # @param Encryption: 敏感数据加密信息。
        # - 对传入信息（姓名、身份证号、银行卡号）有加密需求的用户可使用此参数，详情请点击左侧链接。
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :IdCard, :Name, :BankCard, :CertType, :Encryption

        def initialize(idcard=nil, name=nil, bankcard=nil, certtype=nil, encryption=nil)
          @IdCard = idcard
          @Name = name
          @BankCard = bankcard
          @CertType = certtype
          @Encryption = encryption
        end

        def deserialize(params)
          @IdCard = params['IdCard']
          @Name = params['Name']
          @BankCard = params['BankCard']
          @CertType = params['CertType']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # BankCardVerification返回参数结构体
      class BankCardVerificationResponse < TencentCloud::Common::AbstractModel
        # @param Result: 认证结果码。
        # - 收费结果码：
        # '0': '认证通过'。
        # '-1': '认证未通过'。
        # '-5': '持卡人信息有误'。
        # '-6': '未开通无卡支付'。
        # '-7': '此卡被没收'。
        # '-8': '无效卡号'。
        # '-9': '此卡无对应发卡行'。
        # '-10': '该卡未初始化或睡眠卡'。
        # '-11': '作弊卡、吞卡'。
        # '-12': '此卡已挂失'。
        # '-13': '该卡已过期'。
        # '-14': '受限制的卡'。
        # '-15': '密码错误次数超限'。
        # '-16': '发卡行不支持此交易'。
        # '-20': '卡状态异常或卡号错误'。

        # - 不收费结果码：
        # '-2': '姓名校验不通过'。
        # '-3': '身份证号码有误'。
        # '-4': '银行卡号格式有误'。
        # '-17': '验证中心服务繁忙'。
        # '-18': '验证次数超限，请次日重试'。
        # '-19': '该证件号暂不支持核验，当前仅支持二代身份证'。
        # @type Result: String
        # @param Description: 业务结果描述。
        # @type Description: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Description, :RequestId

        def initialize(result=nil, description=nil, requestid=nil)
          @Result = result
          @Description = description
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Description = params['Description']
          @RequestId = params['RequestId']
        end
      end

      # BlackListItem
      class BlackListItem < TencentCloud::Common::AbstractModel
        # @param ModelId: <p>黑名单条目 ID，客户创建条目时自定义，用于回溯是哪一条命中</p>
        # @type ModelId: String
        # @param ModelType: <p>条目类型。当前仅有 face（人脸）</p>
        # @type ModelType: String
        # @param FaceScore: <p>人脸相似度，字符串形式表示，保留 4 位小数，取值 0.0000–1.0000</p>
        # @type FaceScore: String
        # @param BackgroundScore: <p>背景相似度</p>
        # @type BackgroundScore: String

        attr_accessor :ModelId, :ModelType, :FaceScore, :BackgroundScore

        def initialize(modelid=nil, modeltype=nil, facescore=nil, backgroundscore=nil)
          @ModelId = modelid
          @ModelType = modeltype
          @FaceScore = facescore
          @BackgroundScore = backgroundscore
        end

        def deserialize(params)
          @ModelId = params['ModelId']
          @ModelType = params['ModelType']
          @FaceScore = params['FaceScore']
          @BackgroundScore = params['BackgroundScore']
        end
      end

      # 计费详情
      class ChargeDetail < TencentCloud::Common::AbstractModel
        # @param ReqTime: 一比一时间时间戳，13位。
        # @type ReqTime: String
        # @param Seq: 一比一请求的唯一标记。
        # @type Seq: String
        # @param IdCard: 一比一时使用的、脱敏后的身份证号。
        # @type IdCard: String
        # @param Idcard: 已废弃。请使用“IdCard”字段
        # @type Idcard: String
        # @param Name: 一比一时使用的、脱敏后的姓名。
        # @type Name: String
        # @param Sim: 一比一的相似度。0-100，保留2位小数。
        # @type Sim: String
        # @param IsNeedCharge: 本次详情是否收费。
        # @type IsNeedCharge: Boolean
        # @param ChargeType: 收费类型，比对、核身、混合部署。
        # @type ChargeType: String
        # @param ErrorCode: 本次活体一比一最终结果。
        # @type ErrorCode: String
        # @param ErrorMessage: 本次活体一比一最终结果描述。
        # @type ErrorMessage: String

        attr_accessor :ReqTime, :Seq, :IdCard, :Idcard, :Name, :Sim, :IsNeedCharge, :ChargeType, :ErrorCode, :ErrorMessage
        extend Gem::Deprecate
        deprecate :Idcard, :none, 2026, 12
        deprecate :Idcard=, :none, 2026, 12

        def initialize(reqtime=nil, seq=nil, idcard=nil, name=nil, sim=nil, isneedcharge=nil, chargetype=nil, errorcode=nil, errormessage=nil)
          @ReqTime = reqtime
          @Seq = seq
          @IdCard = idcard
          @Name = name
          @Sim = sim
          @IsNeedCharge = isneedcharge
          @ChargeType = chargetype
          @ErrorCode = errorcode
          @ErrorMessage = errormessage
        end

        def deserialize(params)
          @ReqTime = params['ReqTime']
          @Seq = params['Seq']
          @IdCard = params['IdCard']
          @Name = params['Name']
          @Sim = params['Sim']
          @IsNeedCharge = params['IsNeedCharge']
          @ChargeType = params['ChargeType']
          @ErrorCode = params['ErrorCode']
          @ErrorMessage = params['ErrorMessage']
        end
      end

      # CheckBankCardInformation请求参数结构体
      class CheckBankCardInformationRequest < TencentCloud::Common::AbstractModel
        # @param BankCard: 银行卡号。
        # @type BankCard: String
        # @param Encryption: 敏感数据加密信息。
        # - 对传入信息（银行卡号）有加密需求的用户可使用此参数，详情请点击左侧链接。
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :BankCard, :Encryption

        def initialize(bankcard=nil, encryption=nil)
          @BankCard = bankcard
          @Encryption = encryption
        end

        def deserialize(params)
          @BankCard = params['BankCard']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # CheckBankCardInformation返回参数结构体
      class CheckBankCardInformationResponse < TencentCloud::Common::AbstractModel
        # @param Result: 认证结果码，收费情况如下。
        # - 收费结果码：
        # 0: 查询成功
        # -1: 未查到信息
        # -5: 卡号无效

        # - 不收费结果码：
        # -2：验证中心服务繁忙
        # -3：银行卡不存在
        # -4：认证次数超过当日限制，请次日重试
        # -6:   暂不支持该银行卡种
        # @type Result: String
        # @param Description: 业务结果描述。
        # @type Description: String
        # @param AccountBank: 开户行。
        # @type AccountBank: String
        # @param AccountType: 卡性质。
        # - 取值范围：
        # 1：借记卡。
        # 2：贷记卡。
        # 3：预付费卡。
        # 4：准贷记卡
        # @type AccountType: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Description, :AccountBank, :AccountType, :RequestId

        def initialize(result=nil, description=nil, accountbank=nil, accounttype=nil, requestid=nil)
          @Result = result
          @Description = description
          @AccountBank = accountbank
          @AccountType = accounttype
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Description = params['Description']
          @AccountBank = params['AccountBank']
          @AccountType = params['AccountType']
          @RequestId = params['RequestId']
        end
      end

      # CheckEidTokenStatus请求参数结构体
      class CheckEidTokenStatusRequest < TencentCloud::Common::AbstractModel
        # @param EidToken: E证通流程的唯一标识，调用[GetEidToken](https://cloud.tencent.com/document/product/1007/54089)接口时生成。
        # @type EidToken: String

        attr_accessor :EidToken

        def initialize(eidtoken=nil)
          @EidToken = eidtoken
        end

        def deserialize(params)
          @EidToken = params['EidToken']
        end
      end

      # CheckEidTokenStatus返回参数结构体
      class CheckEidTokenStatusResponse < TencentCloud::Common::AbstractModel
        # @param Status: 状态。
        # - init：EidToken未验证。
        # - doing: EidToken验证中。
        # - finished: EidToken验证完成。
        # - timeout: EidToken已超时。
        # @type Status: String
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

      # CheckIdCardInformation请求参数结构体
      class CheckIdCardInformationRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>身份证人像面的 Base64 值。</p><ul><li>支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。</li><li>支持的图片大小：所下载图片经Base64编码后不超过 7M。</li><li>请使用标准的Base64编码方式(带=补位)，编码规范参考RFC4648。</li><li>ImageBase64、ImageUrl二者必须提供其中之一。若都提供了，则按照ImageUrl&gt;ImageBase64的优先级使用参数。</li></ul>
        # @type ImageBase64: String
        # @param ImageUrl: <p>身份证人像面的 Url 地址</p><ul><li>支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。</li><li>支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。</li><li>图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。</li><li>非腾讯云存储的 Url 速度和稳定性可能受一定影响。</li></ul>
        # @type ImageUrl: String
        # @param Config: <p>配置。</p><ul><li><p>以下可选字段均为bool 类型，默认false。<br>CopyWarn，复印件告警。<br>BorderCheckWarn，边框和框内遮挡告警。<br>ReshootWarn，翻拍告警。<br>DetectPsWarn，PS检测告警（疑似存在PS痕迹）。<br>TempIdWarn，临时身份证告警。<br>Quality，图片质量告警（评价图片模糊程度）。</p></li><li><p>SDK 设置方式参考：<br>Config = Json.stringify({&quot;CopyWarn&quot;:true,&quot;ReshootWarn&quot;:true})。</p></li><li><p>API 3.0 Explorer 设置方式参考：<br>Config = {&quot;CopyWarn&quot;:true,&quot;ReshootWarn&quot;:true}。</p></li></ul>
        # @type Config: String
        # @param IsEncrypt: <p>是否需要对返回中的敏感信息进行加密。</p><ul><li>默认false。</li><li>敏感信息包括：Response.IdNum、Response.Name。</li></ul>
        # @type IsEncrypt: Boolean
        # @param IsEncryptResponse: <p>是否需要对响应体加密。</p>
        # @type IsEncryptResponse: Boolean
        # @param Encryption: <p>是否需要对返回中的敏感信息进行加密,需指定加密算法Algorithm、CBC加密的初始向量、加密后的对称密钥。</p>
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :ImageBase64, :ImageUrl, :Config, :IsEncrypt, :IsEncryptResponse, :Encryption

        def initialize(imagebase64=nil, imageurl=nil, config=nil, isencrypt=nil, isencryptresponse=nil, encryption=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @Config = config
          @IsEncrypt = isencrypt
          @IsEncryptResponse = isencryptresponse
          @Encryption = encryption
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @Config = params['Config']
          @IsEncrypt = params['IsEncrypt']
          @IsEncryptResponse = params['IsEncryptResponse']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # CheckIdCardInformation返回参数结构体
      class CheckIdCardInformationResponse < TencentCloud::Common::AbstractModel
        # @param Sim: <p>相似度。- 取值范围 [0.00, 100.00]。- 推荐相似度大于等于70时可判断为同一人（采用固定阈值70，误通过率为万分之一，不支持调整阈值）。</p>
        # @type Sim: Float
        # @param Result: <p>业务错误码。- 成功情况返回Success。- 错误情况请参考下方错误码 列表中FailedOperation部分</p>
        # @type Result: String
        # @param Description: <p>业务结果描述。</p>
        # @type Description: String
        # @param Name: <p>姓名。</p>
        # @type Name: String
        # @param Sex: <p>性别。</p>
        # @type Sex: String
        # @param Nation: <p>民族。</p>
        # @type Nation: String
        # @param Birth: <p>出生日期。</p>
        # @type Birth: String
        # @param Address: <p>地址。</p>
        # @type Address: String
        # @param IdNum: <p>身份证号。</p>
        # @type IdNum: String
        # @param Portrait: <p>身份证头像照片的base64编码，如果抠图失败会拿整张身份证做比对并返回空。</p>
        # @type Portrait: String
        # @param Warnings: <p>告警信息。</p><ul><li><p>当在Config中配置了告警信息会停止人像比对，Result返回错误（FailedOperation.OcrWarningOccurred）并有此告警信息。</p></li><li><p>Code 告警码列表和释义：<br>&#39;-9101&#39;：身份证边框不完整告警。<br>&#39;-9102&#39;：身份证复印件告警。<br>&#39;-9103&#39;：身份证翻拍告警。<br>&#39;-9105&#39;：身份证框内遮挡告警。<br>&#39;-9104&#39;：临时身份证告警。<br>&#39;-9106&#39;：身份证 PS 告警（疑似存在PS痕迹）。<br>&#39;-8001&#39;：图片模糊告警。</p></li><li><p>多个会用“|” 隔开，如 &quot;-9101|-9106|-9104&quot;。</p></li></ul>
        # @type Warnings: String
        # @param Quality: <p>图片质量分数。</p><ul><li>当请求Config中配置图片模糊告警该参数才有意义。</li><li>取值范围（0～100），目前默认阈值是50分，低于50分会触发模糊告警。</li></ul>
        # @type Quality: Float
        # @param Encryption: <p>敏感数据加密信息。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`
        # @param EncryptedBody: <p>加密后的数据。</p>
        # @type EncryptedBody: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Sim, :Result, :Description, :Name, :Sex, :Nation, :Birth, :Address, :IdNum, :Portrait, :Warnings, :Quality, :Encryption, :EncryptedBody, :RequestId

        def initialize(sim=nil, result=nil, description=nil, name=nil, sex=nil, nation=nil, birth=nil, address=nil, idnum=nil, portrait=nil, warnings=nil, quality=nil, encryption=nil, encryptedbody=nil, requestid=nil)
          @Sim = sim
          @Result = result
          @Description = description
          @Name = name
          @Sex = sex
          @Nation = nation
          @Birth = birth
          @Address = address
          @IdNum = idnum
          @Portrait = portrait
          @Warnings = warnings
          @Quality = quality
          @Encryption = encryption
          @EncryptedBody = encryptedbody
          @RequestId = requestid
        end

        def deserialize(params)
          @Sim = params['Sim']
          @Result = params['Result']
          @Description = params['Description']
          @Name = params['Name']
          @Sex = params['Sex']
          @Nation = params['Nation']
          @Birth = params['Birth']
          @Address = params['Address']
          @IdNum = params['IdNum']
          @Portrait = params['Portrait']
          @Warnings = params['Warnings']
          @Quality = params['Quality']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
          @EncryptedBody = params['EncryptedBody']
          @RequestId = params['RequestId']
        end
      end

      # CheckIdNameDate请求参数结构体
      class CheckIdNameDateRequest < TencentCloud::Common::AbstractModel
        # @param Name: 姓名。
        # @type Name: String
        # @param IdCard: 身份证号。
        # @type IdCard: String
        # @param ValidityBegin: 身份证有效期开始时间。
        # - 格式：YYYYMMDD，如：20210701。
        # @type ValidityBegin: String
        # @param ValidityEnd: 身份证有效期到期时间。
        # 格式：YYYYMMDD，长期用“00000000”代替，如：20210701。
        # @type ValidityEnd: String
        # @param Encryption: 敏感数据加密信息。
        # - 对传入信息（姓名、身份证号）有加密需求的用户可使用此参数，详情请点击左侧链接。
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :Name, :IdCard, :ValidityBegin, :ValidityEnd, :Encryption

        def initialize(name=nil, idcard=nil, validitybegin=nil, validityend=nil, encryption=nil)
          @Name = name
          @IdCard = idcard
          @ValidityBegin = validitybegin
          @ValidityEnd = validityend
          @Encryption = encryption
        end

        def deserialize(params)
          @Name = params['Name']
          @IdCard = params['IdCard']
          @ValidityBegin = params['ValidityBegin']
          @ValidityEnd = params['ValidityEnd']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # CheckIdNameDate返回参数结构体
      class CheckIdNameDateResponse < TencentCloud::Common::AbstractModel
        # @param Result: 认证结果码，收费情况如下。

        # - 收费结果码：
        # 0: 一致。
        # -1: 不一致。

        # - 不收费结果码：
        # -2: 非法身份证号（长度、校验位等不正确）。
        # -3: 非法姓名（长度、格式等不正确）。
        # -4: 非法有效期（长度、格式等不正确）。
        # -5: 身份信息无效。
        # -6: 证件库服务异常。
        # -7: 证件库中无此身份证记录。
        # -8: 认证次数超过当日限制，请次日重试。
        # @type Result: String
        # @param Description: 业务结果描述。
        # @type Description: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Description, :RequestId

        def initialize(result=nil, description=nil, requestid=nil)
          @Result = result
          @Description = description
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Description = params['Description']
          @RequestId = params['RequestId']
        end
      end

      # CheckPhoneAndName请求参数结构体
      class CheckPhoneAndNameRequest < TencentCloud::Common::AbstractModel
        # @param Mobile: <p>⼿机号。</p>
        # @type Mobile: String
        # @param Name: <p>姓名。</p>
        # @type Name: String
        # @param Encryption: <p>敏感数据加密信息。</p><ul><li>对传入信息（姓名、手机号）有加密需求的用户可使用此参数，详情请点击左侧链接。</li></ul>
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :Mobile, :Name, :Encryption

        def initialize(mobile=nil, name=nil, encryption=nil)
          @Mobile = mobile
          @Name = name
          @Encryption = encryption
        end

        def deserialize(params)
          @Mobile = params['Mobile']
          @Name = params['Name']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # CheckPhoneAndName返回参数结构体
      class CheckPhoneAndNameResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>认证结果码，收费情况如下。</p><ul><li><p>收费结果码：<br>0: 验证结果一致。<br>1: 验证结果不一致。</p></li><li><p>不收费结果码：<br>-1:查无记录。<br>-2:引擎未知错误。<br>-3:引擎服务异常。<br>-4:姓名校验不通过。<br>-5:手机号码不合法。<br>-6: 认证次数超过当日限制，请次日重试。<br>-13：该号段不支持验证</p></li></ul>
        # @type Result: String
        # @param Description: <p>业务结果描述。</p>
        # @type Description: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Description, :RequestId

        def initialize(result=nil, description=nil, requestid=nil)
          @Result = result
          @Description = description
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Description = params['Description']
          @RequestId = params['RequestId']
        end
      end

      # DetectAIFakeFaces请求参数结构体
      class DetectAIFakeFacesRequest < TencentCloud::Common::AbstractModel
        # @param FaceInput: <p>传入需要检测的人脸图片或人脸视频（当前仅支持单人脸检测），使用base64编码的形式，如您的场景视频和图片都有，我们更建议您使用视频进行检测，为了提供更好的检测效果，请您注意以下输入数据的限制与建议：</p><ul><li><p>图片的Base64值：<br>建议整体图像480x640的分辨率，脸部大小在 100X100 以上，由手机前置摄像头拍摄。<br>Base64编码后的图片数据大小建议不超过3M、最大不可超过10M，仅支持jpg、png格式。<br>请使用标准的Base64编码方式(带=补位)，编码规范参考RFC4648。</p></li><li><p>视频的Base64值：<br>Base64编码后的大小建议在8M以内、最大不可超过10M，支持mp4、avi、flv、mov格式，由手机前置摄像头拍摄。<br>视频建议时长为2～5s，最大不可超过20s。<br>视频分辨率建议为480x640（最大支持720p），帧率在25fps~30fps之间。<br>请使用标准的Base64编码方式(带=补位)，编码规范参考RFC4648。</p></li></ul><p>若您未使用Encryption进行加密传输，则本字段为必填参数。</p>
        # @type FaceInput: String
        # @param FaceInputType: <p>传入的类型。</p><ul><li>取值范围：<br>1：传入的是图片类型。<br>2：传入的是视频类型。<br>其他：返回错误码InvalidParameter。</li></ul><p>若您未使用Encryption进行加密传输，则本字段为必填参数。</p>
        # @type FaceInputType: Integer
        # @param Encryption: <p>是否需要对请求信息进行全包体加密。</p><ul><li>支持的加密算法:AES-256-CBC、SM4-GCM。</li><li>有加密需求的用户可使用此参数，详情请点击左侧链接。</li></ul>
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`
        # @param EncryptedBody: <p>加密后的密文。</p><ul><li>加密前的数据格式如下:{&quot;FaceInput&quot;:&quot;AAAAA&quot;,&quot;FaceInputType&quot;:1}。</li></ul>
        # @type EncryptedBody: String
        # @param ExtraRiskInfo: <p>一次性携带本次请求的风控上下文，即“是谁、在哪、从哪个 IP 发起”</p>
        # @type ExtraRiskInfo: :class:`Tencentcloud::Faceid.v20180301.models.ExtraRiskInfo`

        attr_accessor :FaceInput, :FaceInputType, :Encryption, :EncryptedBody, :ExtraRiskInfo

        def initialize(faceinput=nil, faceinputtype=nil, encryption=nil, encryptedbody=nil, extrariskinfo=nil)
          @FaceInput = faceinput
          @FaceInputType = faceinputtype
          @Encryption = encryption
          @EncryptedBody = encryptedbody
          @ExtraRiskInfo = extrariskinfo
        end

        def deserialize(params)
          @FaceInput = params['FaceInput']
          @FaceInputType = params['FaceInputType']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
          @EncryptedBody = params['EncryptedBody']
          unless params['ExtraRiskInfo'].nil?
            @ExtraRiskInfo = ExtraRiskInfo.new
            @ExtraRiskInfo.deserialize(params['ExtraRiskInfo'])
          end
        end
      end

      # DetectAIFakeFaces返回参数结构体
      class DetectAIFakeFacesResponse < TencentCloud::Common::AbstractModel
        # @param AttackRiskLevel: <p>对于输入图片/视频的检测结果，检测是否存在人脸攻击。</p><ul><li>Low：低攻击风险。</li><li>Mid：中度疑似攻击。</li><li>High：高度疑似攻击。</li></ul><p>建议返回值为High时判断为拦截，Mid和Low判断为通过，以更好平衡安全性和通过率。</p>
        # @type AttackRiskLevel: String
        # @param AttackRiskDetailList: <p>检测到的疑似攻击痕迹列表，仅当AttackRiskLevel为High或Mid时返回。</p><ul><li>说明：未检测到攻击痕迹时，返回空数组。</li><li>此出参仅作为结果判断的参考，实际应用仍建议使用AttackRiskLevel的结果。</li></ul>
        # @type AttackRiskDetailList: Array
        # @param ExtraInfo: <p>返回额外信息（包括命中模板的详细信息）。</p>
        # @type ExtraInfo: :class:`Tencentcloud::Faceid.v20180301.models.ExtraInfo`
        # @param ExtraRiskResult: <p>附加风险结论的独立容器，回答“本次附加风险检查是否可信、有没有发现问题”。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExtraRiskResult: :class:`Tencentcloud::Faceid.v20180301.models.ExtraRiskResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AttackRiskLevel, :AttackRiskDetailList, :ExtraInfo, :ExtraRiskResult, :RequestId

        def initialize(attackrisklevel=nil, attackriskdetaillist=nil, extrainfo=nil, extrariskresult=nil, requestid=nil)
          @AttackRiskLevel = attackrisklevel
          @AttackRiskDetailList = attackriskdetaillist
          @ExtraInfo = extrainfo
          @ExtraRiskResult = extrariskresult
          @RequestId = requestid
        end

        def deserialize(params)
          @AttackRiskLevel = params['AttackRiskLevel']
          unless params['AttackRiskDetailList'].nil?
            @AttackRiskDetailList = []
            params['AttackRiskDetailList'].each do |i|
              attackriskdetail_tmp = AttackRiskDetail.new
              attackriskdetail_tmp.deserialize(i)
              @AttackRiskDetailList << attackriskdetail_tmp
            end
          end
          unless params['ExtraInfo'].nil?
            @ExtraInfo = ExtraInfo.new
            @ExtraInfo.deserialize(params['ExtraInfo'])
          end
          unless params['ExtraRiskResult'].nil?
            @ExtraRiskResult = ExtraRiskResult.new
            @ExtraRiskResult.deserialize(params['ExtraRiskResult'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DetectAuth请求参数结构体
      class DetectAuthRequest < TencentCloud::Common::AbstractModel
        # @param RuleId: <p>业务流程ID。</p><ul><li>用于细分客户使用场景, 可为业务配置不同的业务流程。</li><li>申请开通服务后，登录腾讯云<a href="https://console.cloud.tencent.com/faceid">慧眼人脸核身控制</a>进行创建，审核通过后即可调用。</li><li>如有疑问，请添加<a href="https://cloud.tencent.com/document/product/1007/56130">腾讯云人脸核身小助手</a>进行咨询。</li></ul>
        # @type RuleId: String
        # @param TerminalType: <p>本接口不需要传递此参数。</p>
        # @type TerminalType: String
        # @param IdCard: <p>验证人的身份证号码。</p><ul><li>调用 detectAuth 时，该字段是否必传，以在<a href="https://console.cloud.tencent.com/faceid/access">控制台</a>申请 ruleId 时的配置提示为准，具体必填字段请参阅控制台界面。</li><li>若身份证号包含字母，该字母必须为大写 X，小写 x 将无法通过校验。</li></ul>
        # @type IdCard: String
        # @param Name: <p>验证人的姓名。</p><ul><li>调用 detectAuth 时，该字段是否必传，以在<a href="https://console.cloud.tencent.com/faceid/access">控制台</a>申请 ruleId 时的配置提示为准，具体必填字段请参阅控制台界面。</li><li>最长长度32位。中文请使用UTF-8编码。</li></ul>
        # @type Name: String
        # @param RedirectUrl: <p>认证结束后重定向的回调链接地址，仅微信H5场景使用。</p><ul><li>最长长度1024位。</li><li>默认值：[腾讯云人脸核身产品介绍页](URL Here)https://cloud.tencent.com/product/faceid?Is=sdk-topnav</li></ul>
        # @type RedirectUrl: String
        # @param Extra: <p>透传字段，在获取验证结果时返回。</p><ul><li>最长长度1024位。</li></ul>
        # @type Extra: String
        # @param ImageBase64: <p>用于人脸比对的图像数据，使用base64编码。</p><ul><li>Base64编码后的图片数据大小不超过3M。</li><li>仅支持jpg、png格式。</li><li>请使用标准的Base64编码方式(带=补位)，编码规范参考RFC4648。</li></ul>
        # @type ImageBase64: String
        # @param Encryption: <p>敏感数据加密信息。对传入信息（姓名、身份证号）有加密需求的用户可使用此参数，详情请点击左侧链接。</p>
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`
        # @param IntentionVerifyText: <p>意愿核身（朗读模式）使用的文案。</p><ul><li>若未使用意愿核身（朗读模式），则该字段无需传入。</li><li>最长可接受120的字符串长度。</li></ul>
        # @type IntentionVerifyText: String
        # @param IntentionQuestions: <p>意愿核身（语音播报+语音回答模式）使用的文案。</p><ul><li>包括：系统语音播报的文本、需要核验的标准文本。</li><li>问答模式支持1-10轮（不超过10轮）的意愿确认。</li></ul>
        # @type IntentionQuestions: Array
        # @param IntentionActions: <p>意愿核身（点头确认模式）使用的文案。</p><ul><li>若未使用意愿核身（点头确认模式），则该字段无需传入。</li><li>点头确认模式支持1-10轮（不超过10轮）的意愿确认。</li></ul>
        # @type IntentionActions: Array
        # @param Config: <p>意愿核身流程配置。</p>
        # @type Config: :class:`Tencentcloud::Faceid.v20180301.models.RuleIdConfig`

        attr_accessor :RuleId, :TerminalType, :IdCard, :Name, :RedirectUrl, :Extra, :ImageBase64, :Encryption, :IntentionVerifyText, :IntentionQuestions, :IntentionActions, :Config

        def initialize(ruleid=nil, terminaltype=nil, idcard=nil, name=nil, redirecturl=nil, extra=nil, imagebase64=nil, encryption=nil, intentionverifytext=nil, intentionquestions=nil, intentionactions=nil, config=nil)
          @RuleId = ruleid
          @TerminalType = terminaltype
          @IdCard = idcard
          @Name = name
          @RedirectUrl = redirecturl
          @Extra = extra
          @ImageBase64 = imagebase64
          @Encryption = encryption
          @IntentionVerifyText = intentionverifytext
          @IntentionQuestions = intentionquestions
          @IntentionActions = intentionactions
          @Config = config
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @TerminalType = params['TerminalType']
          @IdCard = params['IdCard']
          @Name = params['Name']
          @RedirectUrl = params['RedirectUrl']
          @Extra = params['Extra']
          @ImageBase64 = params['ImageBase64']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
          @IntentionVerifyText = params['IntentionVerifyText']
          unless params['IntentionQuestions'].nil?
            @IntentionQuestions = []
            params['IntentionQuestions'].each do |i|
              intentionquestion_tmp = IntentionQuestion.new
              intentionquestion_tmp.deserialize(i)
              @IntentionQuestions << intentionquestion_tmp
            end
          end
          unless params['IntentionActions'].nil?
            @IntentionActions = []
            params['IntentionActions'].each do |i|
              intentionactionconfig_tmp = IntentionActionConfig.new
              intentionactionconfig_tmp.deserialize(i)
              @IntentionActions << intentionactionconfig_tmp
            end
          end
          unless params['Config'].nil?
            @Config = RuleIdConfig.new
            @Config.deserialize(params['Config'])
          end
        end
      end

      # DetectAuth返回参数结构体
      class DetectAuthResponse < TencentCloud::Common::AbstractModel
        # @param Url: <p>用于发起核身流程的URL，仅微信H5场景使用。</p>
        # @type Url: String
        # @param BizToken: <p>一次核验流程的唯一标识。</p><ul><li>有效时间为7,200秒，超过有效期再进行人脸核验会报错，请在有效期内进行核验。</li><li>完成人脸核验后，需根据此标识调用<a href="https://cloud.tencent.com/document/api/1007/41957">获取实名核身结果信息增强版</a>获取用户最终验证结果信息。</li></ul>
        # @type BizToken: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Url, :BizToken, :RequestId

        def initialize(url=nil, biztoken=nil, requestid=nil)
          @Url = url
          @BizToken = biztoken
          @RequestId = requestid
        end

        def deserialize(params)
          @Url = params['Url']
          @BizToken = params['BizToken']
          @RequestId = params['RequestId']
        end
      end

      # 活体一比一详情
      class DetectDetail < TencentCloud::Common::AbstractModel
        # @param ReqTime: <p>请求时间戳。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReqTime: String
        # @param Seq: <p>本次活体一比一请求的唯一标记。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Seq: String
        # @param Idcard: <p>参与本次活体一比一的身份证号。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Idcard: String
        # @param Name: <p>参与本次活体一比一的姓名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Sim: <p>本次活体一比一的相似度。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Sim: String
        # @param IsNeedCharge: <p>本次活体一比一是否收费</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsNeedCharge: Boolean
        # @param Errcode: <p>本次活体一比一最终结果。0为成功</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Errcode: Integer
        # @param Errmsg: <p>本次活体一比一最终结果描述。（仅描述用，文案更新时不会通知。）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Errmsg: String
        # @param Livestatus: <p>本次活体结果。0为成功</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Livestatus: Integer
        # @param Livemsg: <p>本次活体结果描述。（仅描述用，文案更新时不会通知。）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Livemsg: String
        # @param Comparestatus: <p>本次一比一结果。0为成功</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Comparestatus: Integer
        # @param Comparemsg: <p>本次一比一结果描述。（仅描述用，文案更新时不会通知。）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Comparemsg: String
        # @param CompareLibType: <p>比对库源类型。包括：商业库；业务方自有库（用户上传照片、客户的混合库、混合部署库）；二次验证库；人工审核库；</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CompareLibType: String
        # @param LivenessMode: <p>枚举活体检测类型：<br>0：未知<br>1：数字活体<br>2：动作活体<br>3：静默活体<br>4：一闪活体（动作+光线）<br>5: 远近活体</p><p>枚举值：</p><ul><li>0： 未知</li><li>1： 数字活体</li><li>2： 动作活体</li><li>3： 静默活体</li><li>4： 一闪活体（动作+光线）</li><li>5： 远近活体</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LivenessMode: Integer

        attr_accessor :ReqTime, :Seq, :Idcard, :Name, :Sim, :IsNeedCharge, :Errcode, :Errmsg, :Livestatus, :Livemsg, :Comparestatus, :Comparemsg, :CompareLibType, :LivenessMode

        def initialize(reqtime=nil, seq=nil, idcard=nil, name=nil, sim=nil, isneedcharge=nil, errcode=nil, errmsg=nil, livestatus=nil, livemsg=nil, comparestatus=nil, comparemsg=nil, comparelibtype=nil, livenessmode=nil)
          @ReqTime = reqtime
          @Seq = seq
          @Idcard = idcard
          @Name = name
          @Sim = sim
          @IsNeedCharge = isneedcharge
          @Errcode = errcode
          @Errmsg = errmsg
          @Livestatus = livestatus
          @Livemsg = livemsg
          @Comparestatus = comparestatus
          @Comparemsg = comparemsg
          @CompareLibType = comparelibtype
          @LivenessMode = livenessmode
        end

        def deserialize(params)
          @ReqTime = params['ReqTime']
          @Seq = params['Seq']
          @Idcard = params['Idcard']
          @Name = params['Name']
          @Sim = params['Sim']
          @IsNeedCharge = params['IsNeedCharge']
          @Errcode = params['Errcode']
          @Errmsg = params['Errmsg']
          @Livestatus = params['Livestatus']
          @Livemsg = params['Livemsg']
          @Comparestatus = params['Comparestatus']
          @Comparemsg = params['Comparemsg']
          @CompareLibType = params['CompareLibType']
          @LivenessMode = params['LivenessMode']
        end
      end

      # 核身最佳帧信息。
      class DetectInfoBestFrame < TencentCloud::Common::AbstractModel
        # @param BestFrame: 活体比对最佳帧Base64编码。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BestFrame: String
        # @param BestFrames: 自截帧Base64编码数组。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BestFrames: Array

        attr_accessor :BestFrame, :BestFrames

        def initialize(bestframe=nil, bestframes=nil)
          @BestFrame = bestframe
          @BestFrames = bestframes
        end

        def deserialize(params)
          @BestFrame = params['BestFrame']
          @BestFrames = params['BestFrames']
        end
      end

      # 核身身份证图片信息。
      class DetectInfoIdCardData < TencentCloud::Common::AbstractModel
        # @param OcrFront: OCR正面照片的base64编码。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OcrFront: String
        # @param OcrBack: OCR反面照片的base64编码。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OcrBack: String
        # @param ProcessedFrontImage: 旋转裁边后的正面照片base64编码。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessedFrontImage: String
        # @param ProcessedBackImage: 旋转裁边后的背面照片base64编码。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessedBackImage: String
        # @param Avatar: 身份证正面人像图base64编码。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Avatar: String
        # @param WarnInfos: 身份证人像面告警码。
        # - 开启身份证告警功能后才会返回。
        # - 返回数组中可能出现的告警码如下：
        #     - -9100 身份证有效日期不合法告警。
        #     - -9101 身份证边框不完整告警。
        #     - -9102 身份证复印件告警。
        #     - -9103 身份证翻拍告警。
        #     - -9105 身份证框内遮挡告警。
        #     - -9104 临时身份证告警。
        #     - -9106 身份证 PS 告警（疑似存在PS痕迹）。
        #     - -9107 身份证反光告警。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WarnInfos: Array
        # @param BackWarnInfos: 身份证国徽面告警码。
        # - 开启身份证告警功能后才会返回。
        # - 返回数组中可能出现的告警码如下：
        #     -   -9100 身份证有效日期不合法告警，
        #     -     -9101 身份证边框不完整告警，
        #     -     -9102 身份证复印件告警，
        #     -     -9103 身份证翻拍告警，
        #     -     -9105 身份证框内遮挡告警，
        #     -     -9104 临时身份证告警，
        #     -     -9106 身份证 PS 告警（疑似存在PS痕迹），
        #     -     -9107 身份证反光告警。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BackWarnInfos: Array

        attr_accessor :OcrFront, :OcrBack, :ProcessedFrontImage, :ProcessedBackImage, :Avatar, :WarnInfos, :BackWarnInfos

        def initialize(ocrfront=nil, ocrback=nil, processedfrontimage=nil, processedbackimage=nil, avatar=nil, warninfos=nil, backwarninfos=nil)
          @OcrFront = ocrfront
          @OcrBack = ocrback
          @ProcessedFrontImage = processedfrontimage
          @ProcessedBackImage = processedbackimage
          @Avatar = avatar
          @WarnInfos = warninfos
          @BackWarnInfos = backwarninfos
        end

        def deserialize(params)
          @OcrFront = params['OcrFront']
          @OcrBack = params['OcrBack']
          @ProcessedFrontImage = params['ProcessedFrontImage']
          @ProcessedBackImage = params['ProcessedBackImage']
          @Avatar = params['Avatar']
          @WarnInfos = params['WarnInfos']
          @BackWarnInfos = params['BackWarnInfos']
        end
      end

      # 核身文本信息。
      class DetectInfoText < TencentCloud::Common::AbstractModel
        # @param ErrCode: <p>本次流程最终验证结果。</p><ul><li>取值范围：0为成功。</li><li>仅包含活体人脸核身结果，不包含意愿核身结果。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrCode: Integer
        # @param ErrMsg: <p>本次流程最终验证结果描述。</p><ul><li>仅描述用，文案更新时不会通知。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrMsg: String
        # @param IdCard: <p>本次验证使用的身份证号。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IdCard: String
        # @param UseIDType: <p>用户认证时使用的证件号码类型。</p><ul><li>取值范围：<br>  0：二代身份证的证件号码。<br>  1：港澳台居住证的证件号码。<br>  2：其他（核验使用的证件号码非合法身份号码）。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UseIDType: Integer
        # @param Name: <p>本次验证使用的姓名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param OcrNation: <p>身份校验环节识别结果：民族。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OcrNation: String
        # @param OcrAddress: <p>身份校验环节识别结果：家庭住址。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OcrAddress: String
        # @param OcrBirth: <p>身份校验环节识别结果：生日。</p><ul><li>格式为：YYYY/M/D</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OcrBirth: String
        # @param OcrAuthority: <p>身份校验环节识别结果：签发机关。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OcrAuthority: String
        # @param OcrValidDate: <p>身份校验环节识别结果：有效日期。</p><ul><li>格式为：YYYY.MM.DD-YYYY.MM.DD。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OcrValidDate: String
        # @param OcrName: <p>身份校验环节识别结果：姓名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OcrName: String
        # @param OcrIdCard: <p>身份校验环节识别结果：身份证号。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OcrIdCard: String
        # @param OcrGender: <p>身份校验环节识别结果：性别。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OcrGender: String
        # @param IdInfoFrom: <p>身份校验环节采用的信息上传方式。</p><ul><li>取值有&quot;NFC&quot;、&quot;OCR&quot;、&quot;手动输入&quot;、&quot;其他&quot;</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IdInfoFrom: String
        # @param LiveStatus: <p>本次流程最终活体结果。</p><ul><li>0为成功</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LiveStatus: Integer
        # @param LiveMsg: <p>本次流程最终活体结果描述。</p><ul><li>仅描述用，文案更新时不会通知。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LiveMsg: String
        # @param Comparestatus: <p>本次流程最终一比一结果。</p><ul><li>0为成功</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Comparestatus: Integer
        # @param Comparemsg: <p>本次流程最终一比一结果描述。</p><ul><li>仅描述用，文案更新时不会通知。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Comparemsg: String
        # @param Sim: <p>本次流程活体一比一的分数。- 取值范围 [0.00, 100.00]。- 相似度大于等于70时才判断为同一人，阈值不支持自定义。- 阈值70的误通过率为万分之一。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Sim: String
        # @param Location: <p>地理位置经纬度。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Location: String
        # @param Extra: <p>Auth接口带入额外信息。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Extra: String
        # @param LivenessDetail: <p>本次流程进行的活体一比一流水。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LivenessDetail: Array
        # @param LivenessInfoTag: <p>描述当前请求活体阶段被拒绝的详细原因，该参数仅限PLUS版本核身服务返回。- 详情如下：<br>01-用户全程闭眼<br>02-用户未完成指定动作<br>03-疑似翻拍攻击<br>04-疑似合成攻击<br>05-疑似黑产模板<br>06-疑似存在水印<br>07-反光校验未通过<br>08-疑似中途换人<br>09-人脸质量过差<br>10-距离校验不通过<br>11-疑似对抗样本攻击<br>12-嘴巴区域疑似存在攻击痕迹<br>13-眼睛区域疑似存在攻击痕迹<br>14-眼睛或嘴巴被遮挡</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LivenessInfoTag: Array
        # @param Mobile: <p>手机号码。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Mobile: String
        # @param CompareLibType: <p>本次流程最终比对库源类型。</p><ul><li>取值范围：<br>  权威库。<br>  业务方自有库（用户上传照片、客户的混合库、混合部署库）。<br>  二次验证库。<br>  人工审核库。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CompareLibType: String
        # @param LivenessMode: <p>本次流程最终活体类型。</p><ul><li>取值范围：<br>  0：未知<br>  1：数字活体<br>  2：动作活体<br>  3：静默活体<br>  4：一闪活体（动作+光线）<br>  5：远近活体</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LivenessMode: Integer
        # @param NFCRequestIds: <p>nfc重复计费requestId列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NFCRequestIds: Array
        # @param NFCBillingCounts: <p>nfc重复计费计数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NFCBillingCounts: Integer
        # @param PassNo: <p>港澳台居住证通行证号码。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PassNo: String
        # @param VisaNum: <p>港澳台居住证签发次数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VisaNum: String
        # @param LivenessActionSequence: <p>活体检测的动作顺序，多动作以“,”分隔。<br>输出格式如：“1,2”表示“张嘴+眨眼”。</p><ul><li>详细序列值含义如下：<br> 1：张嘴<br>2：眨眼<br>3：点头<br>4：摇头<br>5：静默<br>注：仅浮层H5产品返回</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LivenessActionSequence: String

        attr_accessor :ErrCode, :ErrMsg, :IdCard, :UseIDType, :Name, :OcrNation, :OcrAddress, :OcrBirth, :OcrAuthority, :OcrValidDate, :OcrName, :OcrIdCard, :OcrGender, :IdInfoFrom, :LiveStatus, :LiveMsg, :Comparestatus, :Comparemsg, :Sim, :Location, :Extra, :LivenessDetail, :LivenessInfoTag, :Mobile, :CompareLibType, :LivenessMode, :NFCRequestIds, :NFCBillingCounts, :PassNo, :VisaNum, :LivenessActionSequence

        def initialize(errcode=nil, errmsg=nil, idcard=nil, useidtype=nil, name=nil, ocrnation=nil, ocraddress=nil, ocrbirth=nil, ocrauthority=nil, ocrvaliddate=nil, ocrname=nil, ocridcard=nil, ocrgender=nil, idinfofrom=nil, livestatus=nil, livemsg=nil, comparestatus=nil, comparemsg=nil, sim=nil, location=nil, extra=nil, livenessdetail=nil, livenessinfotag=nil, mobile=nil, comparelibtype=nil, livenessmode=nil, nfcrequestids=nil, nfcbillingcounts=nil, passno=nil, visanum=nil, livenessactionsequence=nil)
          @ErrCode = errcode
          @ErrMsg = errmsg
          @IdCard = idcard
          @UseIDType = useidtype
          @Name = name
          @OcrNation = ocrnation
          @OcrAddress = ocraddress
          @OcrBirth = ocrbirth
          @OcrAuthority = ocrauthority
          @OcrValidDate = ocrvaliddate
          @OcrName = ocrname
          @OcrIdCard = ocridcard
          @OcrGender = ocrgender
          @IdInfoFrom = idinfofrom
          @LiveStatus = livestatus
          @LiveMsg = livemsg
          @Comparestatus = comparestatus
          @Comparemsg = comparemsg
          @Sim = sim
          @Location = location
          @Extra = extra
          @LivenessDetail = livenessdetail
          @LivenessInfoTag = livenessinfotag
          @Mobile = mobile
          @CompareLibType = comparelibtype
          @LivenessMode = livenessmode
          @NFCRequestIds = nfcrequestids
          @NFCBillingCounts = nfcbillingcounts
          @PassNo = passno
          @VisaNum = visanum
          @LivenessActionSequence = livenessactionsequence
        end

        def deserialize(params)
          @ErrCode = params['ErrCode']
          @ErrMsg = params['ErrMsg']
          @IdCard = params['IdCard']
          @UseIDType = params['UseIDType']
          @Name = params['Name']
          @OcrNation = params['OcrNation']
          @OcrAddress = params['OcrAddress']
          @OcrBirth = params['OcrBirth']
          @OcrAuthority = params['OcrAuthority']
          @OcrValidDate = params['OcrValidDate']
          @OcrName = params['OcrName']
          @OcrIdCard = params['OcrIdCard']
          @OcrGender = params['OcrGender']
          @IdInfoFrom = params['IdInfoFrom']
          @LiveStatus = params['LiveStatus']
          @LiveMsg = params['LiveMsg']
          @Comparestatus = params['Comparestatus']
          @Comparemsg = params['Comparemsg']
          @Sim = params['Sim']
          @Location = params['Location']
          @Extra = params['Extra']
          unless params['LivenessDetail'].nil?
            @LivenessDetail = []
            params['LivenessDetail'].each do |i|
              detectdetail_tmp = DetectDetail.new
              detectdetail_tmp.deserialize(i)
              @LivenessDetail << detectdetail_tmp
            end
          end
          @LivenessInfoTag = params['LivenessInfoTag']
          @Mobile = params['Mobile']
          @CompareLibType = params['CompareLibType']
          @LivenessMode = params['LivenessMode']
          @NFCRequestIds = params['NFCRequestIds']
          @NFCBillingCounts = params['NFCBillingCounts']
          @PassNo = params['PassNo']
          @VisaNum = params['VisaNum']
          @LivenessActionSequence = params['LivenessActionSequence']
        end
      end

      # 核身视频信息。
      class DetectInfoVideoData < TencentCloud::Common::AbstractModel
        # @param LivenessVideo: 活体视频的base64编码。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LivenessVideo: String
        # @param LivenessVideos: 当次token中所有用户活体视频的COS存储路径，仅当您开启数据存储服务且“IsReturnAllVideo”入参取值为true 时返回。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LivenessVideos: Array

        attr_accessor :LivenessVideo, :LivenessVideos

        def initialize(livenessvideo=nil, livenessvideos=nil)
          @LivenessVideo = livenessvideo
          @LivenessVideos = livenessvideos
        end

        def deserialize(params)
          @LivenessVideo = params['LivenessVideo']
          unless params['LivenessVideos'].nil?
            @LivenessVideos = []
            params['LivenessVideos'].each do |i|
              videodetaildata_tmp = VideoDetailData.new
              videodetaildata_tmp.deserialize(i)
              @LivenessVideos << videodetaildata_tmp
            end
          end
        end
      end

      # Eid出参，包括商户方用户的标识和加密的用户姓名身份证信息。
      class EidInfo < TencentCloud::Common::AbstractModel
        # @param EidCode: 商户方 appeIDcode 的数字证书。
        # @type EidCode: String
        # @param EidSign: Eid中心针对商户方EidCode的电子签名。
        # @type EidSign: String
        # @param DesKey: 商户方公钥加密的会话密钥的base64字符串，[指引详见](https://cloud.tencent.com/document/product/1007/63370)。
        # @type DesKey: String
        # @param UserInfo: 会话密钥sm2加密后的base64字符串，[指引详见](https://cloud.tencent.com/document/product/1007/63370)。
        # @type UserInfo: String

        attr_accessor :EidCode, :EidSign, :DesKey, :UserInfo

        def initialize(eidcode=nil, eidsign=nil, deskey=nil, userinfo=nil)
          @EidCode = eidcode
          @EidSign = eidsign
          @DesKey = deskey
          @UserInfo = userinfo
        end

        def deserialize(params)
          @EidCode = params['EidCode']
          @EidSign = params['EidSign']
          @DesKey = params['DesKey']
          @UserInfo = params['UserInfo']
        end
      end

      # EncryptedPhoneVerification请求参数结构体
      class EncryptedPhoneVerificationRequest < TencentCloud::Common::AbstractModel
        # @param IdCard: 身份证号，加密方式以EncryptionMode为准
        # @type IdCard: String
        # @param Name: 姓名，加密方式以EncryptionMode为准
        # @type Name: String
        # @param Phone: 手机号，加密方式以EncryptionMode为准
        # @type Phone: String
        # @param EncryptionMode: 敏感信息的加密方式，目前支持明文、MD5和SHA256加密传输，参数取值：

        # 0：明文，不加密
        # 1：使用MD5加密
        # 2：使用SHA256
        # 3：使用SM3加密
        # @type EncryptionMode: String

        attr_accessor :IdCard, :Name, :Phone, :EncryptionMode

        def initialize(idcard=nil, name=nil, phone=nil, encryptionmode=nil)
          @IdCard = idcard
          @Name = name
          @Phone = phone
          @EncryptionMode = encryptionmode
        end

        def deserialize(params)
          @IdCard = params['IdCard']
          @Name = params['Name']
          @Phone = params['Phone']
          @EncryptionMode = params['EncryptionMode']
        end
      end

      # EncryptedPhoneVerification返回参数结构体
      class EncryptedPhoneVerificationResponse < TencentCloud::Common::AbstractModel
        # @param Result: 认证结果码:
        # 【收费结果码】
        # 0:   三要素信息一致
        # -4:  三要素信息不一致

        # 【不收费结果码】
        # -7: 身份证号码有误
        # -8: 参数错误
        # -9: 没有记录
        # -11: 验证中心服务繁忙
        # @type Result: String
        # @param Description: 业务结果描述。
        # @type Description: String
        # @param ISP: 运营商名称。
        # 取值范围为["移动","联通","电信",""]
        # @type ISP: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Description, :ISP, :RequestId

        def initialize(result=nil, description=nil, isp=nil, requestid=nil)
          @Result = result
          @Description = description
          @ISP = isp
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Description = params['Description']
          @ISP = params['ISP']
          @RequestId = params['RequestId']
        end
      end

      # 敏感数据加密
      class Encryption < TencentCloud::Common::AbstractModel
        # @param EncryptList: <p>在使用加密服务时，填入要被加密的字段。本接口中可填入加密后的一个或多个字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EncryptList: Array
        # @param CiphertextBlob: <p>加密后的对称密钥，关于密钥的生成和使用请查阅<a href="https://cloud.tencent.com/document/product/1007/47180">数据加密</a> 文档。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CiphertextBlob: String
        # @param Iv: <p>有加密需求的用户，传入CBC加密的初始向量（客户自定义字符串，长度16字符）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Iv: String
        # @param Algorithm: <p>加密使用的算法（支持&#39;AES-256-CBC&#39;、&#39;SM4-GCM&#39;），不传默认为&#39;AES-256-CBC&#39;</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Algorithm: String
        # @param TagList: <p>SM4-GCM算法生成的消息摘要（校验消息完整性时使用）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TagList: Array

        attr_accessor :EncryptList, :CiphertextBlob, :Iv, :Algorithm, :TagList

        def initialize(encryptlist=nil, ciphertextblob=nil, iv=nil, algorithm=nil, taglist=nil)
          @EncryptList = encryptlist
          @CiphertextBlob = ciphertextblob
          @Iv = iv
          @Algorithm = algorithm
          @TagList = taglist
        end

        def deserialize(params)
          @EncryptList = params['EncryptList']
          @CiphertextBlob = params['CiphertextBlob']
          @Iv = params['Iv']
          @Algorithm = params['Algorithm']
          @TagList = params['TagList']
        end
      end

      # 额外的详细信息
      class ExtraInfo < TencentCloud::Common::AbstractModel
        # @param RetrievalLivenessExtraInfo: 命中模板的详细信息，仅返回命中的相似度最高的模板信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RetrievalLivenessExtraInfo: Array

        attr_accessor :RetrievalLivenessExtraInfo

        def initialize(retrievallivenessextrainfo=nil)
          @RetrievalLivenessExtraInfo = retrievallivenessextrainfo
        end

        def deserialize(params)
          unless params['RetrievalLivenessExtraInfo'].nil?
            @RetrievalLivenessExtraInfo = []
            params['RetrievalLivenessExtraInfo'].each do |i|
              retrievallivenessextrainfo_tmp = RetrievalLivenessExtraInfo.new
              retrievallivenessextrainfo_tmp.deserialize(i)
              @RetrievalLivenessExtraInfo << retrievallivenessextrainfo_tmp
            end
          end
        end
      end

      # ExtraRiskInfo
      class ExtraRiskInfo < TencentCloud::Common::AbstractModel
        # @param PersonId: <p>客户业务域内稳定且唯一的人员标识，用于把同一人员的多次位置上报关联起来，判断是否存在异常位移。</p><p>入参限制：长度 ≤ 128 字符；不可含控制字符（ASCII &lt; 0x20 或 0x7F）；建议传脱敏标识，勿传明文身份证号/手机号</p>
        # @type PersonId: String
        # @param Latitude: <p>设备采集时的纬度，WGS84 十进制度    </p><p>入参限制：与 Longitude 必须成对出现；取值 [-90, 90]；须为有效数字，不接受 NaN/Inf；JSON 中按字符串传（如 &quot;22.5431&quot;）</p>
        # @type Latitude: String
        # @param Longitude: <p>设备采集时的经度，WGS84 十进制度    </p><p>入参限制：与 Latitude 必须成对出现；取值 [-180, 180]；其余同上</p>
        # @type Longitude: String
        # @param Ip: <p>设备采集时的公网出口 IP    </p><p>入参限制：长度 ≤ 64；须为可解析的 IPv4/IPv6；私网、回环、链路本地、组播地址视为不可定位</p>
        # @type Ip: String

        attr_accessor :PersonId, :Latitude, :Longitude, :Ip

        def initialize(personid=nil, latitude=nil, longitude=nil, ip=nil)
          @PersonId = personid
          @Latitude = latitude
          @Longitude = longitude
          @Ip = ip
        end

        def deserialize(params)
          @PersonId = params['PersonId']
          @Latitude = params['Latitude']
          @Longitude = params['Longitude']
          @Ip = params['Ip']
        end
      end

      # ExtraRiskResult
      class ExtraRiskResult < TencentCloud::Common::AbstractModel
        # @param Status: <p>本次附加检查的完成度，回答“这次结果可否采信”。</p><p>枚举值：</p><ul><li>Completed： 本次请求所需的检查均已给出结论（命中或通过）</li><li>Partial： 至少一项检查未能给出结论：依赖不可用、数据不足、入参不完整或非法。结果仅供参考，不代表安全</li></ul>
        # @type Status: String
        # @param RiskLevel: <p>附加风险等级，可能为空字符串</p><p>枚举值：</p><ul><li>High： 存在已生效的风险命中项（此时 RiskDetailList 非空）</li><li>Low： 检查已完成，且确认无命中</li><li>&quot;&quot;（空字符串）    ： 未识别：本次没有任何一项检查能给出结论，或检查未全部完成。既不代表有风险，也不代表安全</li></ul>
        # @type RiskLevel: String
        # @param BlackListResult: <p>命中的风险项列表，未命中时为空数组 []</p>
        # @type BlackListResult: Array
        # @param RiskDetailList: <p>人脸黑名单命中明细，未命中时为空数组 []</p>
        # @type RiskDetailList: Array

        attr_accessor :Status, :RiskLevel, :BlackListResult, :RiskDetailList

        def initialize(status=nil, risklevel=nil, blacklistresult=nil, riskdetaillist=nil)
          @Status = status
          @RiskLevel = risklevel
          @BlackListResult = blacklistresult
          @RiskDetailList = riskdetaillist
        end

        def deserialize(params)
          @Status = params['Status']
          @RiskLevel = params['RiskLevel']
          unless params['BlackListResult'].nil?
            @BlackListResult = []
            params['BlackListResult'].each do |i|
              blacklistitem_tmp = BlackListItem.new
              blacklistitem_tmp.deserialize(i)
              @BlackListResult << blacklistitem_tmp
            end
          end
          unless params['RiskDetailList'].nil?
            @RiskDetailList = []
            params['RiskDetailList'].each do |i|
              riskdetailitem_tmp = RiskDetailItem.new
              riskdetailitem_tmp.deserialize(i)
              @RiskDetailList << riskdetailitem_tmp
            end
          end
        end
      end

      # GetActionSequence请求参数结构体
      class GetActionSequenceRequest < TencentCloud::Common::AbstractModel
        # @param ActionType: <p>默认不需要使用。</p>
        # @type ActionType: String

        attr_accessor :ActionType

        def initialize(actiontype=nil)
          @ActionType = actiontype
        end

        def deserialize(params)
          @ActionType = params['ActionType']
        end
      end

      # GetActionSequence返回参数结构体
      class GetActionSequenceResponse < TencentCloud::Common::AbstractModel
        # @param ActionSequence: <p>动作顺序，例如：2,1 or 1,2。- 1代表张嘴，2代表眨眼。</p>
        # @type ActionSequence: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ActionSequence, :RequestId

        def initialize(actionsequence=nil, requestid=nil)
          @ActionSequence = actionsequence
          @RequestId = requestid
        end

        def deserialize(params)
          @ActionSequence = params['ActionSequence']
          @RequestId = params['RequestId']
        end
      end

      # GetAttackDetail请求参数结构体
      class GetAttackDetailRequest < TencentCloud::Common::AbstractModel
        # @param SeqId: <p>待查询的检测请求 ID，来自上游检测接口（如 <code>DetectAIFakeFaces</code>）返回的 <code>RequestId</code>。长度 32 ~ 64，仅支持数字、字母及短横线 <code>-</code>。检测结果保留期为 3 天，超期后将返回 <code>ResourceUnavailable.ResultExpired</code>。</p>
        # @type SeqId: String

        attr_accessor :SeqId

        def initialize(seqid=nil)
          @SeqId = seqid
        end

        def deserialize(params)
          @SeqId = params['SeqId']
        end
      end

      # GetAttackDetail返回参数结构体
      class GetAttackDetailResponse < TencentCloud::Common::AbstractModel
        # @param AttackRegionList: <p>检测命中的攻击区域列表。本次检测未命中任何攻击区域时返回空数组 []</p>
        # @type AttackRegionList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AttackRegionList, :RequestId

        def initialize(attackregionlist=nil, requestid=nil)
          @AttackRegionList = attackregionlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AttackRegionList'].nil?
            @AttackRegionList = []
            params['AttackRegionList'].each do |i|
              attackregion_tmp = AttackRegion.new
              attackregion_tmp.deserialize(i)
              @AttackRegionList << attackregion_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # GetDetectInfoEnhanced请求参数结构体
      class GetDetectInfoEnhancedRequest < TencentCloud::Common::AbstractModel
        # @param BizToken: 人脸核身流程的标识，调用[DetectAuth](https://cloud.tencent.com/document/product/1007/31816)接口时生成。
        # @type BizToken: String
        # @param RuleId: 用于细分客户使用场景，由腾讯侧在线下对接时分配。
        # @type RuleId: String
        # @param InfoType: 指定拉取的结果信息。
        # - 取值（0：全部；1：文本类；2：身份证信息；3：视频最佳截图信息；4：视频信息；5：意愿核身朗读模式相关结果；6：意愿核身问答/点头模式相关结果）。
        # - 例如 13 表示拉取文本类、视频最佳截图信息。
        # - 默认值：0
        # @type InfoType: String
        # @param BestFramesCount: 从活体视频中截取一定张数的自截帧。
        # - 默认值为0，最大值为10，超出10的最多只给10张。
        # - InfoType需要包含3。
        # @type BestFramesCount: Integer
        # @param IsCutIdCardImage: 是否对身份证照片进行裁边。
        # - 默认为false。
        # - InfoType需要包含2。
        # @type IsCutIdCardImage: Boolean
        # @param IsNeedIdCardAvatar: 是否需要从身份证中抠出头像。
        # - 默认为false。
        # - InfoType需要包含2。
        # @type IsNeedIdCardAvatar: Boolean
        # @param IsEncrypt: 已弃用。
        # @type IsEncrypt: Boolean
        # @param Encryption: 是否需要对返回中的敏感信息进行加密。
        # - 只需指定加密算法Algorithm即可，其余字段传入默认值。
        # - 敏感信息包括：Response.Text.IdCard、Response.Text.Name、Response.Text.OcrIdCard、Response.Text.OcrName。
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`
        # @param IsEncryptResponse: 是否对回包整体进行加密。
        # @type IsEncryptResponse: Boolean
        # @param IsReturnAllVideo: 是否需要返回认证中间过程的刷脸重试视频，默认不开启，多段视频需要存储到COS空间中，因此开启后还需要额外开启数据存储服务才可生效。详见[数据存储指引](https://cloud.tencent.com/document/product/1007/104229)。
        # @type IsReturnAllVideo: Boolean

        attr_accessor :BizToken, :RuleId, :InfoType, :BestFramesCount, :IsCutIdCardImage, :IsNeedIdCardAvatar, :IsEncrypt, :Encryption, :IsEncryptResponse, :IsReturnAllVideo

        def initialize(biztoken=nil, ruleid=nil, infotype=nil, bestframescount=nil, iscutidcardimage=nil, isneedidcardavatar=nil, isencrypt=nil, encryption=nil, isencryptresponse=nil, isreturnallvideo=nil)
          @BizToken = biztoken
          @RuleId = ruleid
          @InfoType = infotype
          @BestFramesCount = bestframescount
          @IsCutIdCardImage = iscutidcardimage
          @IsNeedIdCardAvatar = isneedidcardavatar
          @IsEncrypt = isencrypt
          @Encryption = encryption
          @IsEncryptResponse = isencryptresponse
          @IsReturnAllVideo = isreturnallvideo
        end

        def deserialize(params)
          @BizToken = params['BizToken']
          @RuleId = params['RuleId']
          @InfoType = params['InfoType']
          @BestFramesCount = params['BestFramesCount']
          @IsCutIdCardImage = params['IsCutIdCardImage']
          @IsNeedIdCardAvatar = params['IsNeedIdCardAvatar']
          @IsEncrypt = params['IsEncrypt']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
          @IsEncryptResponse = params['IsEncryptResponse']
          @IsReturnAllVideo = params['IsReturnAllVideo']
        end
      end

      # GetDetectInfoEnhanced返回参数结构体
      class GetDetectInfoEnhancedResponse < TencentCloud::Common::AbstractModel
        # @param Text: 人脸核身识别结果及文本类信息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Text: :class:`Tencentcloud::Faceid.v20180301.models.DetectInfoText`
        # @param IdCardData: 身份证照片信息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IdCardData: :class:`Tencentcloud::Faceid.v20180301.models.DetectInfoIdCardData`
        # @param BestFrame: 最佳帧信息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BestFrame: :class:`Tencentcloud::Faceid.v20180301.models.DetectInfoBestFrame`
        # @param VideoData: 视频信息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VideoData: :class:`Tencentcloud::Faceid.v20180301.models.DetectInfoVideoData`
        # @param Encryption: 敏感数据加密信息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`
        # @param IntentionVerifyData: 意愿核身朗读模式结果信息。
        # - 若未使用意愿核身功能，该字段返回值可以不处理。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IntentionVerifyData: :class:`Tencentcloud::Faceid.v20180301.models.IntentionVerifyData`
        # @param IntentionQuestionResult: 意愿核身问答模式结果。

        # - 若未使用该意愿核身功能，该字段返回值可以不处理。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IntentionQuestionResult: :class:`Tencentcloud::Faceid.v20180301.models.IntentionQuestionResult`
        # @param IntentionActionResult: 意愿核身点头确认模式的结果信息。
        # - 若未使用该意愿核身功能，该字段返回值可以不处理。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IntentionActionResult: :class:`Tencentcloud::Faceid.v20180301.models.IntentionActionResult`
        # @param EncryptedBody: 加密后的数据。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EncryptedBody: String
        # @param IsVerifyIntention: 本次请求是否配置开启意愿核身校验。
        # false：未开启意愿核身校验
        # true：已开启意愿核身校验
        # 说明：若请求开启了意愿核身校验，可结合IntentionVerifyType中具体使用的校验模式从对应的出参Result中获取最终的核验结果；若请求没有开启意愿核身校验，则可在出参Text中获取最终的核验结果。
        # @type IsVerifyIntention: Boolean
        # @param IntentionVerifyType: 本次请求意愿核身校验使用的具体模式。
        # 0：问答模式
        # 1：点头确认模式
        # 2：朗读模式
        # 若未使用意愿核身功能，该字段返回值可以不处理。
        # 注意：此字段可能返回 null，表示取不到有效值
        # @type IntentionVerifyType: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Text, :IdCardData, :BestFrame, :VideoData, :Encryption, :IntentionVerifyData, :IntentionQuestionResult, :IntentionActionResult, :EncryptedBody, :IsVerifyIntention, :IntentionVerifyType, :RequestId

        def initialize(text=nil, idcarddata=nil, bestframe=nil, videodata=nil, encryption=nil, intentionverifydata=nil, intentionquestionresult=nil, intentionactionresult=nil, encryptedbody=nil, isverifyintention=nil, intentionverifytype=nil, requestid=nil)
          @Text = text
          @IdCardData = idcarddata
          @BestFrame = bestframe
          @VideoData = videodata
          @Encryption = encryption
          @IntentionVerifyData = intentionverifydata
          @IntentionQuestionResult = intentionquestionresult
          @IntentionActionResult = intentionactionresult
          @EncryptedBody = encryptedbody
          @IsVerifyIntention = isverifyintention
          @IntentionVerifyType = intentionverifytype
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Text'].nil?
            @Text = DetectInfoText.new
            @Text.deserialize(params['Text'])
          end
          unless params['IdCardData'].nil?
            @IdCardData = DetectInfoIdCardData.new
            @IdCardData.deserialize(params['IdCardData'])
          end
          unless params['BestFrame'].nil?
            @BestFrame = DetectInfoBestFrame.new
            @BestFrame.deserialize(params['BestFrame'])
          end
          unless params['VideoData'].nil?
            @VideoData = DetectInfoVideoData.new
            @VideoData.deserialize(params['VideoData'])
          end
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
          unless params['IntentionVerifyData'].nil?
            @IntentionVerifyData = IntentionVerifyData.new
            @IntentionVerifyData.deserialize(params['IntentionVerifyData'])
          end
          unless params['IntentionQuestionResult'].nil?
            @IntentionQuestionResult = IntentionQuestionResult.new
            @IntentionQuestionResult.deserialize(params['IntentionQuestionResult'])
          end
          unless params['IntentionActionResult'].nil?
            @IntentionActionResult = IntentionActionResult.new
            @IntentionActionResult.deserialize(params['IntentionActionResult'])
          end
          @EncryptedBody = params['EncryptedBody']
          @IsVerifyIntention = params['IsVerifyIntention']
          @IntentionVerifyType = params['IntentionVerifyType']
          @RequestId = params['RequestId']
        end
      end

      # GetDetectInfo请求参数结构体
      class GetDetectInfoRequest < TencentCloud::Common::AbstractModel
        # @param BizToken: 人脸核身流程的标识，调用DetectAuth接口时生成。
        # @type BizToken: String
        # @param RuleId: 用于细分客户使用场景，申请开通服务后，可以在腾讯云慧眼人脸核身控制台（https://console.cloud.tencent.com/faceid） 自助接入里面创建，审核通过后即可调用。如有疑问，请加慧眼小助手微信（faceid001）进行咨询。
        # @type RuleId: String
        # @param InfoType: 指定拉取的结果信息，取值（0：全部；1：文本类；2：身份证正反面；3：视频最佳截图照片；4：视频）。
        # 如 134表示拉取文本类、视频最佳截图照片、视频。
        # 默认值：0
        # @type InfoType: String

        attr_accessor :BizToken, :RuleId, :InfoType

        def initialize(biztoken=nil, ruleid=nil, infotype=nil)
          @BizToken = biztoken
          @RuleId = ruleid
          @InfoType = infotype
        end

        def deserialize(params)
          @BizToken = params['BizToken']
          @RuleId = params['RuleId']
          @InfoType = params['InfoType']
        end
      end

      # GetDetectInfo返回参数结构体
      class GetDetectInfoResponse < TencentCloud::Common::AbstractModel
        # @param DetectInfo: JSON字符串。
        # {
        #   // 文本类信息
        #   "Text": {
        #     "ErrCode": null,      // 本次核身最终结果。0为成功
        #     "ErrMsg": null,       // 本次核身最终结果信息描述。
        #     "IdCard": "",         // 本次核身最终获得的身份证号。
        #     "Name": "",           // 本次核身最终获得的姓名。
        #     "OcrNation": null,    // ocr阶段获取的民族
        #     "OcrAddress": null,   // ocr阶段获取的地址
        #     "OcrBirth": null,     // ocr阶段获取的出生信息
        #     "OcrAuthority": null, // ocr阶段获取的证件签发机关
        #     "OcrValidDate": null, // ocr阶段获取的证件有效期
        #     "OcrName": null,      // ocr阶段获取的姓名
        #     "OcrIdCard": null,    // ocr阶段获取的身份证号
        #     "OcrGender": null,    // ocr阶段获取的性别
        #     "LiveStatus": null,   // 活体检测阶段的错误码。0为成功
        #     "LiveMsg": null,      // 活体检测阶段的错误信息
        #     "Comparestatus": null,// 一比一阶段的错误码。0为成功
        #     "Comparemsg": null,   // 一比一阶段的错误信息
        #     "Sim": null, // 比对相似度
        #     "Location": null, // 地理位置信息
        #     "Extra": "",          // DetectAuth结果传进来的Extra信息
        #     "Detail": {           // 活体一比一信息详情
        #       "LivenessData": [
        #             {
        #               ErrCode: null, // 活体比对验证错误码
        #               ErrMsg: null, // 活体比对验证错误描述
        #               ReqTime: null, // 活体验证时间戳
        #               IdCard: null, // 验证身份证号
        #               Name: null // 验证姓名
        #             }
        #       ]
        #     }
        #   },
        #   // 身份证正反面照片Base64
        #   "IdCardData": {
        #     "OcrFront": null,
        #     "OcrBack": null
        #   },
        #   // 视频最佳帧截图Base64
        #   "BestFrame": {
        #     "BestFrame": null
        #   },
        #   // 活体视频Base64
        #   "VideoData": {
        #     "LivenessVideo": null
        #   }
        # }
        # @type DetectInfo: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DetectInfo, :RequestId

        def initialize(detectinfo=nil, requestid=nil)
          @DetectInfo = detectinfo
          @RequestId = requestid
        end

        def deserialize(params)
          @DetectInfo = params['DetectInfo']
          @RequestId = params['RequestId']
        end
      end

      # GetEidResult请求参数结构体
      class GetEidResultRequest < TencentCloud::Common::AbstractModel
        # @param EidToken: E证通流程的唯一标识，调用[GetEidToken](https://cloud.tencent.com/document/product/1007/54089)接口时生成。
        # @type EidToken: String
        # @param InfoType: 指定需要拉取的结果信息。
        # - 取值范围：
        #      0：全部。
        #     1：文本类。
        #     2：身份证信息。
        #     3：最佳截图信息。
        #     5：意愿核身朗读模式相关结果。
        #     6：意愿核身问答/点头模式相关结果。
        # - 例如 13表示拉取文本类、最佳截图信息。
        # - 默认值：0
        # @type InfoType: String
        # @param BestFramesCount: 从活体视频中截取一定张数的最佳帧。
        # - 默认为0，最大为3，超出3的最多只给3张。
        # - InfoType需要包含3。
        # @type BestFramesCount: Integer
        # @param IsCutIdCardImage: 是否对身份证照片进行裁边。
        # - 默认为false。
        # - InfoType需要包含2。
        # @type IsCutIdCardImage: Boolean
        # @param IsNeedIdCardAvatar: 是否需要从身份证中抠出头像。
        # - 默认为false。
        # - InfoType需要包含2。
        # @type IsNeedIdCardAvatar: Boolean

        attr_accessor :EidToken, :InfoType, :BestFramesCount, :IsCutIdCardImage, :IsNeedIdCardAvatar

        def initialize(eidtoken=nil, infotype=nil, bestframescount=nil, iscutidcardimage=nil, isneedidcardavatar=nil)
          @EidToken = eidtoken
          @InfoType = infotype
          @BestFramesCount = bestframescount
          @IsCutIdCardImage = iscutidcardimage
          @IsNeedIdCardAvatar = isneedidcardavatar
        end

        def deserialize(params)
          @EidToken = params['EidToken']
          @InfoType = params['InfoType']
          @BestFramesCount = params['BestFramesCount']
          @IsCutIdCardImage = params['IsCutIdCardImage']
          @IsNeedIdCardAvatar = params['IsNeedIdCardAvatar']
        end
      end

      # GetEidResult返回参数结构体
      class GetEidResultResponse < TencentCloud::Common::AbstractModel
        # @param Text: 人脸核身识别结果及文本类信息。
        # - 基于对敏感信息的保护，验证使用的姓名和身份证号统一通过加密后从EidInfo参数中返回。
        # - 如需获取请在控制台申请返回身份信息，详见[E证通获取实名信息指引](https://cloud.tencent.com/document/product/1007/63370)。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Text: :class:`Tencentcloud::Faceid.v20180301.models.DetectInfoText`
        # @param IdCardData: 身份证照片信息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IdCardData: :class:`Tencentcloud::Faceid.v20180301.models.DetectInfoIdCardData`
        # @param BestFrame: 最佳帧信息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BestFrame: :class:`Tencentcloud::Faceid.v20180301.models.DetectInfoBestFrame`
        # @param EidInfo: Eid信息。
        # - EidInfo字段只有在人脸核身控制台完成“申请返回实名信息”之后返回，操作指引详见 [E证通获取实名信息指引](https://cloud.tencent.com/document/product/1007/63370)。
        # - Eid信息包括商户下用户唯一标识以及加密后的姓名、身份证号信息。
        # - 解密方式详见 [E证通获取实名信息指引](https://cloud.tencent.com/document/product/1007/63370)
        # - 只有整个核验流程完成之后才能返回该字段信息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EidInfo: :class:`Tencentcloud::Faceid.v20180301.models.EidInfo`
        # @param IntentionVerifyData: 意愿核身朗读模式相关信息。
        # - 若未使用意愿核身朗读功能，该字段返回值可以不处理。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IntentionVerifyData: :class:`Tencentcloud::Faceid.v20180301.models.IntentionVerifyData`
        # @param IntentionQuestionResult: 意愿核身问答模式相关信息。
        # - 若未使用意愿核身问答模式功能，该字段返回值可以不处理。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IntentionQuestionResult: :class:`Tencentcloud::Faceid.v20180301.models.IntentionQuestionResult`
        # @param IntentionActionResult: 意愿核身点头确认模式的结果信息。
        # - 若未使用该意愿核身功能，该字段返回值可以不处理。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IntentionActionResult: :class:`Tencentcloud::Faceid.v20180301.models.IntentionActionResult`
        # @param IsVerifyIntention: 本次请求是否配置开启意愿校验。
        # false：未开启意愿校验
        # true：已开启意愿校验
        # 说明：若请求开启了意愿校验，可结合IntentionVerifyType中具体使用的校验模式从对应的出参Result中获取最终的核验结果；若请求没有开启意愿校验，则可在出参Text中获取最终的核验结果。
        # @type IsVerifyIntention: Boolean
        # @param IntentionVerifyType: 本次请求意愿校验使用的具体模式。
        # 0：问答模式
        # 1：点头确认模式
        # 2：朗读模式
        # 若未使用意愿核身功能，该字段返回值可以不处理。
        # 注意：此字段可能返回 null，表示取不到有效值
        # @type IntentionVerifyType: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Text, :IdCardData, :BestFrame, :EidInfo, :IntentionVerifyData, :IntentionQuestionResult, :IntentionActionResult, :IsVerifyIntention, :IntentionVerifyType, :RequestId

        def initialize(text=nil, idcarddata=nil, bestframe=nil, eidinfo=nil, intentionverifydata=nil, intentionquestionresult=nil, intentionactionresult=nil, isverifyintention=nil, intentionverifytype=nil, requestid=nil)
          @Text = text
          @IdCardData = idcarddata
          @BestFrame = bestframe
          @EidInfo = eidinfo
          @IntentionVerifyData = intentionverifydata
          @IntentionQuestionResult = intentionquestionresult
          @IntentionActionResult = intentionactionresult
          @IsVerifyIntention = isverifyintention
          @IntentionVerifyType = intentionverifytype
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Text'].nil?
            @Text = DetectInfoText.new
            @Text.deserialize(params['Text'])
          end
          unless params['IdCardData'].nil?
            @IdCardData = DetectInfoIdCardData.new
            @IdCardData.deserialize(params['IdCardData'])
          end
          unless params['BestFrame'].nil?
            @BestFrame = DetectInfoBestFrame.new
            @BestFrame.deserialize(params['BestFrame'])
          end
          unless params['EidInfo'].nil?
            @EidInfo = EidInfo.new
            @EidInfo.deserialize(params['EidInfo'])
          end
          unless params['IntentionVerifyData'].nil?
            @IntentionVerifyData = IntentionVerifyData.new
            @IntentionVerifyData.deserialize(params['IntentionVerifyData'])
          end
          unless params['IntentionQuestionResult'].nil?
            @IntentionQuestionResult = IntentionQuestionResult.new
            @IntentionQuestionResult.deserialize(params['IntentionQuestionResult'])
          end
          unless params['IntentionActionResult'].nil?
            @IntentionActionResult = IntentionActionResult.new
            @IntentionActionResult.deserialize(params['IntentionActionResult'])
          end
          @IsVerifyIntention = params['IsVerifyIntention']
          @IntentionVerifyType = params['IntentionVerifyType']
          @RequestId = params['RequestId']
        end
      end

      # 获取token时的配置
      class GetEidTokenConfig < TencentCloud::Common::AbstractModel
        # @param InputType: 姓名身份证输入方式。
        # - 取值范围：
        # 1：传身份证正反面OCR。
        # 2：传身份证正面OCR。
        # 3：用户手动输入。
        # 4：客户后台传入。
        # - 默认值：1。
        # - 注意：使用OCR时仅支持用户修改结果中的姓名。
        # @type InputType: String
        # @param UseIntentionVerify: 是否使用意愿核身。

        # - 默认不使用。
        # - 注意：如开启使用，则计费标签按【意愿核身】计费标签计价；如不开启，则计费标签按【E证通】计费标签计价，价格详见：[价格说明](https://cloud.tencent.com/document/product/1007/56804)。
        # @type UseIntentionVerify: Boolean
        # @param IntentionMode: 意愿核身模式。
        # - 取值范围：
        # 1：语音朗读模式。
        # 2：语音问答模式。
        # 3：点头确认模式。
        # - 默认值为1。
        # @type IntentionMode: String
        # @param IntentionVerifyText: 意愿核身朗读模式使用的文案。
        # - 若未使用意愿核身朗读功能，该字段无需传入。
        # - 默认为空，最长可接受120的字符串长度。
        # @type IntentionVerifyText: String
        # @param IntentionQuestions: 意愿核身问答模式的配置列表。
        # - 问答模式支持1-10轮（不超过10轮）的意愿确认。
        # @type IntentionQuestions: Array
        # @param IntentionActions: 意愿核身（点头确认模式）使用的文案。
        # - 若未使用意愿核身（点头确认模式），则该字段无需传入。
        # - 默认为空，最长可接受150的字符串长度。
        # - 点头确认模式支持1-10轮（不超过10轮）的意愿确认。
        # @type IntentionActions: Array
        # @param IntentionRecognition: 意愿核身过程中识别用户的回答意图。
        # - 开启后除了IntentionQuestions的Answers列表中的标准回答会通过，近似意图的回答也会通过。
        # - 默认开启。
        # @type IntentionRecognition: Boolean
        # @param IsSupportHMTResidentPermitOCR: 是否支持港澳台居住证识别。
        # @type IsSupportHMTResidentPermitOCR: Boolean
        # @param MouthOpenRecognition: 用户语音回答过程中是否开启张嘴识别检测。
        # - 默认不开启。
        # - 仅在意愿核身问答模式中使用。
        # @type MouthOpenRecognition: Boolean
        # @param Speed: 意愿核身语音播报速度。
        # - 配置后问答模式和点头模式的语音播报环节都会生效。
        # - 默认值为0。
        # - 取值范围：
        # 0：智能语速（根据播报文案的长度自动调整语音播报速度）。
        # 1：固定1倍速。
        # 2：固定1.2倍速。
        # 3：固定1.5倍速。
        # @type Speed: Integer

        attr_accessor :InputType, :UseIntentionVerify, :IntentionMode, :IntentionVerifyText, :IntentionQuestions, :IntentionActions, :IntentionRecognition, :IsSupportHMTResidentPermitOCR, :MouthOpenRecognition, :Speed

        def initialize(inputtype=nil, useintentionverify=nil, intentionmode=nil, intentionverifytext=nil, intentionquestions=nil, intentionactions=nil, intentionrecognition=nil, issupporthmtresidentpermitocr=nil, mouthopenrecognition=nil, speed=nil)
          @InputType = inputtype
          @UseIntentionVerify = useintentionverify
          @IntentionMode = intentionmode
          @IntentionVerifyText = intentionverifytext
          @IntentionQuestions = intentionquestions
          @IntentionActions = intentionactions
          @IntentionRecognition = intentionrecognition
          @IsSupportHMTResidentPermitOCR = issupporthmtresidentpermitocr
          @MouthOpenRecognition = mouthopenrecognition
          @Speed = speed
        end

        def deserialize(params)
          @InputType = params['InputType']
          @UseIntentionVerify = params['UseIntentionVerify']
          @IntentionMode = params['IntentionMode']
          @IntentionVerifyText = params['IntentionVerifyText']
          unless params['IntentionQuestions'].nil?
            @IntentionQuestions = []
            params['IntentionQuestions'].each do |i|
              intentionquestion_tmp = IntentionQuestion.new
              intentionquestion_tmp.deserialize(i)
              @IntentionQuestions << intentionquestion_tmp
            end
          end
          unless params['IntentionActions'].nil?
            @IntentionActions = []
            params['IntentionActions'].each do |i|
              intentionactionconfig_tmp = IntentionActionConfig.new
              intentionactionconfig_tmp.deserialize(i)
              @IntentionActions << intentionactionconfig_tmp
            end
          end
          @IntentionRecognition = params['IntentionRecognition']
          @IsSupportHMTResidentPermitOCR = params['IsSupportHMTResidentPermitOCR']
          @MouthOpenRecognition = params['MouthOpenRecognition']
          @Speed = params['Speed']
        end
      end

      # GetEidToken请求参数结构体
      class GetEidTokenRequest < TencentCloud::Common::AbstractModel
        # @param MerchantId: <p>EID商户ID。</p><ul><li>商户ID通过人脸核身控制台<a href="https://console.cloud.tencent.com/faceid/access">自助接入</a>申请。</li><li>商户ID与您通过腾讯云人脸核身控制台完成自助接入时所使用的腾讯云账号绑定。</li><li>必须使用申请该商户ID时登录的腾讯云账号所对应的腾讯云API密钥调用该接口。</li></ul>
        # @type MerchantId: String
        # @param IdCard: <p>身份标识。</p><ul><li>未使用OCR服务时，必须传入。</li><li>规则：a-z，A-Z，0-9组合。</li><li>最长长度32位。</li></ul>
        # @type IdCard: String
        # @param Name: <p>姓名。</p><ul><li>未使用OCR服务时，必须传入。</li><li>最长长度32位。</li><li>中文请使用UTF-8编码。</li></ul>
        # @type Name: String
        # @param Extra: <p>透传字段，在获取验证结果时返回。</p><ul><li>最长长度1024位。</li></ul>
        # @type Extra: String
        # @param Config: <p>小程序模式配置，包括如何传入姓名身份证的配置，以及是否使用意愿核身。</p>
        # @type Config: :class:`Tencentcloud::Faceid.v20180301.models.GetEidTokenConfig`
        # @param RedirectUrl: <p>用户从Url中进入核身认证结束后重定向的回调链接地址。</p><ul><li>最长长度1024位。</li><li>EidToken会在该链接的query参数中。</li></ul>
        # @type RedirectUrl: String
        # @param Encryption: <p>敏感数据加密信息。</p><ul><li>对传入信息（姓名、身份证号）有加密需求的用户可使用此参数，详情请点击左侧链接。</li></ul>
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :MerchantId, :IdCard, :Name, :Extra, :Config, :RedirectUrl, :Encryption

        def initialize(merchantid=nil, idcard=nil, name=nil, extra=nil, config=nil, redirecturl=nil, encryption=nil)
          @MerchantId = merchantid
          @IdCard = idcard
          @Name = name
          @Extra = extra
          @Config = config
          @RedirectUrl = redirecturl
          @Encryption = encryption
        end

        def deserialize(params)
          @MerchantId = params['MerchantId']
          @IdCard = params['IdCard']
          @Name = params['Name']
          @Extra = params['Extra']
          unless params['Config'].nil?
            @Config = GetEidTokenConfig.new
            @Config.deserialize(params['Config'])
          end
          @RedirectUrl = params['RedirectUrl']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # GetEidToken返回参数结构体
      class GetEidTokenResponse < TencentCloud::Common::AbstractModel
        # @param EidToken: <p>一次核身流程的标识。</p><ul><li>有效时间为600秒。</li><li>完成核身后，可用该标识获取验证结果信息。</li></ul>
        # @type EidToken: String
        # @param Url: <p>发起核身流程的URL。</p><ul><li>用于H5场景核身。</li></ul>
        # @type Url: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EidToken, :Url, :RequestId

        def initialize(eidtoken=nil, url=nil, requestid=nil)
          @EidToken = eidtoken
          @Url = url
          @RequestId = requestid
        end

        def deserialize(params)
          @EidToken = params['EidToken']
          @Url = params['Url']
          @RequestId = params['RequestId']
        end
      end

      # GetFaceIdResult请求参数结构体
      class GetFaceIdResultRequest < TencentCloud::Common::AbstractModel
        # @param FaceIdToken: <p>SDK人脸核身流程的标识。</p><ul><li>调用<a href="https://cloud.tencent.com/document/product/1007/49198">GetFaceIdToken</a>接口时生成。</li></ul>
        # @type FaceIdToken: String
        # @param IsNeedVideo: <p>是否需要拉取视频。</p><ul><li>默认false：不需要。</li></ul>
        # @type IsNeedVideo: Boolean
        # @param IsNeedBestFrame: <p>是否需要拉取截帧。</p><ul><li>默认false：不需要。</li></ul>
        # @type IsNeedBestFrame: Boolean
        # @param IsEncryptResponse: <p>是否对回包整体进行加密。</p>
        # @type IsEncryptResponse: Boolean
        # @param Encryption: <p>是否需要对返回中的敏感信息进行加密。<br>只需指定加密算法Algorithm即可，其余字段传入默认值。</p>
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :FaceIdToken, :IsNeedVideo, :IsNeedBestFrame, :IsEncryptResponse, :Encryption

        def initialize(faceidtoken=nil, isneedvideo=nil, isneedbestframe=nil, isencryptresponse=nil, encryption=nil)
          @FaceIdToken = faceidtoken
          @IsNeedVideo = isneedvideo
          @IsNeedBestFrame = isneedbestframe
          @IsEncryptResponse = isencryptresponse
          @Encryption = encryption
        end

        def deserialize(params)
          @FaceIdToken = params['FaceIdToken']
          @IsNeedVideo = params['IsNeedVideo']
          @IsNeedBestFrame = params['IsNeedBestFrame']
          @IsEncryptResponse = params['IsEncryptResponse']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # GetFaceIdResult返回参数结构体
      class GetFaceIdResultResponse < TencentCloud::Common::AbstractModel
        # @param IdCard: <p>身份证。</p>
        # @type IdCard: String
        # @param Name: <p>姓名。</p>
        # @type Name: String
        # @param Result: <p>业务核验结果。</p><ul><li>参考：https://cloud.tencent.com/document/product/1007/47912。</li></ul>
        # @type Result: String
        # @param Description: <p>业务核验描述。</p>
        # @type Description: String
        # @param Similarity: <p>相似度。</p><ul><li>取值：0-100。</li><li>数值越大相似度越高。</li></ul>
        # @type Similarity: Float
        # @param VideoBase64: <p>用户核验的视频base64。</p><ul><li>如果选择了使用cos，返回完整cos地址，如https://bucket.cos.ap-guangzhou.myqcloud.com/objectKey。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VideoBase64: String
        # @param BestFrameBase64: <p>用户核验视频的截帧base64。</p><ul><li>如果选择了使用cos，返回完整cos地址如https://bucket.cos.ap-guangzhou.myqcloud.com/objectKey。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BestFrameBase64: String
        # @param Extra: <p>获取token时透传的信息。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Extra: String
        # @param DeviceInfoTag: <p>plus版：描述当前请求所在设备的风险标签。</p><ul><li>详情如下：<br>01-设备疑似被Root/设备疑似越狱。<br>02-设备疑似被注入。<br>03-设备疑似为模拟器。<br>04-设备疑似存在风险操作。<br>05-摄像头疑似被劫持。<br>06-疑似黑产设备。<br>null-无设备风险。</li><li>增强版：此字段不生效，默认为null。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeviceInfoTag: String
        # @param RiskInfoTag: <p>行为风险标签。</p><ul><li>仅错误码返回1007（设备疑似被劫持）时返回风险标签。</li><li>标签说明：<br>02：攻击风险</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RiskInfoTag: String
        # @param LivenessInfoTag: <p>plus版：描述当前请求活体阶段被拒绝的详细原因。</p><ul><li>详情如下：<br>01-用户全程闭眼。<br>02-用户未完成指定动作。<br>03-疑似翻拍攻击。<br>04-疑似合成图片。<br>05-疑似合成视频。<br>06-疑似合成动作。<br>07-疑似黑产模板。<br>08-疑似存在水印。<br>09-反光校验未通过。<br>10-最佳帧校验未通过。<br>11-人脸质量过差。<br>12-人脸距离不匹配。<br>13-疑似对抗样本攻击。<br>null-无。</li><li>增强版：此字段不生效，默认为null。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LivenessInfoTag: String
        # @param DeviceInfoLevel: <p>plus版：描述当前请求所在设备的风险等级，共4级。</p><ul><li>详情如下：<br>1 - 安全。<br>2 - 低风险。<br>3 - 中风险。<br>4 - 高危。<br>null - 未获取到风险等级。</li><li>增强版：此字段不生效，默认为null。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeviceInfoLevel: String
        # @param Encryption: <p>敏感数据加密信息。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`
        # @param EncryptedBody: <p>加密后的数据。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EncryptedBody: String
        # @param IdCardFrontBase64: <p>用户核验的身份证人像页base64</p>
        # @type IdCardFrontBase64: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :IdCard, :Name, :Result, :Description, :Similarity, :VideoBase64, :BestFrameBase64, :Extra, :DeviceInfoTag, :RiskInfoTag, :LivenessInfoTag, :DeviceInfoLevel, :Encryption, :EncryptedBody, :IdCardFrontBase64, :RequestId

        def initialize(idcard=nil, name=nil, result=nil, description=nil, similarity=nil, videobase64=nil, bestframebase64=nil, extra=nil, deviceinfotag=nil, riskinfotag=nil, livenessinfotag=nil, deviceinfolevel=nil, encryption=nil, encryptedbody=nil, idcardfrontbase64=nil, requestid=nil)
          @IdCard = idcard
          @Name = name
          @Result = result
          @Description = description
          @Similarity = similarity
          @VideoBase64 = videobase64
          @BestFrameBase64 = bestframebase64
          @Extra = extra
          @DeviceInfoTag = deviceinfotag
          @RiskInfoTag = riskinfotag
          @LivenessInfoTag = livenessinfotag
          @DeviceInfoLevel = deviceinfolevel
          @Encryption = encryption
          @EncryptedBody = encryptedbody
          @IdCardFrontBase64 = idcardfrontbase64
          @RequestId = requestid
        end

        def deserialize(params)
          @IdCard = params['IdCard']
          @Name = params['Name']
          @Result = params['Result']
          @Description = params['Description']
          @Similarity = params['Similarity']
          @VideoBase64 = params['VideoBase64']
          @BestFrameBase64 = params['BestFrameBase64']
          @Extra = params['Extra']
          @DeviceInfoTag = params['DeviceInfoTag']
          @RiskInfoTag = params['RiskInfoTag']
          @LivenessInfoTag = params['LivenessInfoTag']
          @DeviceInfoLevel = params['DeviceInfoLevel']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
          @EncryptedBody = params['EncryptedBody']
          @IdCardFrontBase64 = params['IdCardFrontBase64']
          @RequestId = params['RequestId']
        end
      end

      # GetFaceIdRiskInfo请求参数结构体
      class GetFaceIdRiskInfoRequest < TencentCloud::Common::AbstractModel
        # @param FaceIdToken: SDK人脸核身流程的标识，调用[GetFaceidRiskInfoToken](https://cloud.tencent.com/document/product/1007/104581)接口时生成。
        # @type FaceIdToken: String

        attr_accessor :FaceIdToken

        def initialize(faceidtoken=nil)
          @FaceIdToken = faceidtoken
        end

        def deserialize(params)
          @FaceIdToken = params['FaceIdToken']
        end
      end

      # GetFaceIdRiskInfo返回参数结构体
      class GetFaceIdRiskInfoResponse < TencentCloud::Common::AbstractModel
        # @param DeviceInfoTag: 描述当前请求所在设备的风险标签
        # - 详情如下：
        # 01-设备疑似被Root/设备疑似越狱。
        # 02-设备疑似被注入。
        # 03-设备疑似为模拟器。
        # 04-设备疑似存在风险操作。
        # 05-摄像头疑似被劫持。
        # 06-疑似黑产设备。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeviceInfoTag: String
        # @param DeviceInfoLevel: 描述当前请求所在设备的风险等级，共4级。
        # - 详情如下：
        #  1 - 低风险。
        #  2 - 中风险。
        #  3 - 高风险。
        #  4 - 攻击。
        # -1表示未获取到风险等级。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeviceInfoLevel: Integer
        # @param OpenId: 设备id标识。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OpenId: String
        # @param CameraInfoLevel: 描述当前请求所在设备的相机指纹风险等级，共4级。
        # - 详情如下：
        #  1 - 低风险。
        #  2 - 中风险。
        #  3 - 高风险。
        #  4 - 攻击。
        #  -1表示未获取到风险等级。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CameraInfoLevel: Integer
        # @param CameraInfoTag: 描述当前请求所在设备的相机指纹风险标签。

        # - 详情如下：
        #  01-设备疑似被Root/设备疑似越狱。
        #  02-设备疑似被注入。
        #  03-设备疑似为模拟器。
        #  04-设备疑似存在风险操作。
        #  05-摄像头疑似被劫持。
        #  06-疑似黑产设备。
        #  空表示没有相机指纹风险。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CameraInfoTag: String
        # @param Extra: 获取token时透传的信息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Extra: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DeviceInfoTag, :DeviceInfoLevel, :OpenId, :CameraInfoLevel, :CameraInfoTag, :Extra, :RequestId

        def initialize(deviceinfotag=nil, deviceinfolevel=nil, openid=nil, camerainfolevel=nil, camerainfotag=nil, extra=nil, requestid=nil)
          @DeviceInfoTag = deviceinfotag
          @DeviceInfoLevel = deviceinfolevel
          @OpenId = openid
          @CameraInfoLevel = camerainfolevel
          @CameraInfoTag = camerainfotag
          @Extra = extra
          @RequestId = requestid
        end

        def deserialize(params)
          @DeviceInfoTag = params['DeviceInfoTag']
          @DeviceInfoLevel = params['DeviceInfoLevel']
          @OpenId = params['OpenId']
          @CameraInfoLevel = params['CameraInfoLevel']
          @CameraInfoTag = params['CameraInfoTag']
          @Extra = params['Extra']
          @RequestId = params['RequestId']
        end
      end

      # GetFaceIdToken请求参数结构体
      class GetFaceIdTokenRequest < TencentCloud::Common::AbstractModel
        # @param CompareLib: <p>比对库。</p><ul><li>取值范围：<br>LOCAL：本地上传照片。<br>BUSINESS：商业库。</li></ul>
        # @type CompareLib: String
        # @param IdCard: <p>身份证。</p><ul><li>CompareLib为商业库时必传。</li></ul>
        # @type IdCard: String
        # @param Name: <p>姓名。</p><ul><li>CompareLib为商业库时必传。</li></ul>
        # @type Name: String
        # @param ImageBase64: <p>图片的Base64。</p><ul><li>CompareLib为上传照片比对时必传。</li><li>Base64后图片最大8MB。</li><li>请使用标准的Base64编码方式(带=补位)，编码规范参考RFC4648。</li></ul>
        # @type ImageBase64: String
        # @param Meta: <p>SDK中生成的Meta字符串。</p>
        # @type Meta: String
        # @param Extra: <p>透传参数。</p><ul><li>1000长度字符串</li></ul>
        # @type Extra: String
        # @param UseCos: <p>是否使用cos桶。</p><ul><li>默认为false。</li><li>设置该参数为true后，核身过程中的视频图片将会存储在人脸核身控制台授权cos的bucket中，拉取结果时会返回对应资源完整cos地址。</li><li>开通地址见https://console.cloud.tencent.com/faceid/cos</li><li>【注意】选择该参数为true后将不返回base64数据，请根据接入情况谨慎修改。</li></ul>
        # @type UseCos: Boolean
        # @param Encryption: <p>敏感数据加密信息。对传入信息（姓名、身份证号、自传照片）有加密需求的用户可使用此参数，详情请点击左侧链接。</p>
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`
        # @param RuleId: <p>用于细分客户使用场景。</p><ul><li>申请开通服务后，可以在腾讯云慧眼人脸核身控制台（https://console.cloud.tencent.com/faceid） 自助接入里面创建，审核通过后即可调用。</li><li>如有疑问，请添加腾讯云人脸核身小助手进行咨询。</li></ul>
        # @type RuleId: String
        # @param MetaData: <p>SDK和用户设备的元信息。该字段的值由HuiYan SDK以JSON字符串格式返回。  说明：不要修改返回值，直接传递即可。</p>
        # @type MetaData: String

        attr_accessor :CompareLib, :IdCard, :Name, :ImageBase64, :Meta, :Extra, :UseCos, :Encryption, :RuleId, :MetaData

        def initialize(comparelib=nil, idcard=nil, name=nil, imagebase64=nil, meta=nil, extra=nil, usecos=nil, encryption=nil, ruleid=nil, metadata=nil)
          @CompareLib = comparelib
          @IdCard = idcard
          @Name = name
          @ImageBase64 = imagebase64
          @Meta = meta
          @Extra = extra
          @UseCos = usecos
          @Encryption = encryption
          @RuleId = ruleid
          @MetaData = metadata
        end

        def deserialize(params)
          @CompareLib = params['CompareLib']
          @IdCard = params['IdCard']
          @Name = params['Name']
          @ImageBase64 = params['ImageBase64']
          @Meta = params['Meta']
          @Extra = params['Extra']
          @UseCos = params['UseCos']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
          @RuleId = params['RuleId']
          @MetaData = params['MetaData']
        end
      end

      # GetFaceIdToken返回参数结构体
      class GetFaceIdTokenResponse < TencentCloud::Common::AbstractModel
        # @param FaceIdToken: <p>token值。- 有效期 10分钟。- 只能完成1次核身。</p>
        # @type FaceIdToken: String
        # @param ClientConfig: <p>客户端配置信息，SDK将使用该配置进行后续操作。请将返回值原样传递给客户端SDK。</p>
        # @type ClientConfig: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FaceIdToken, :ClientConfig, :RequestId

        def initialize(faceidtoken=nil, clientconfig=nil, requestid=nil)
          @FaceIdToken = faceidtoken
          @ClientConfig = clientconfig
          @RequestId = requestid
        end

        def deserialize(params)
          @FaceIdToken = params['FaceIdToken']
          @ClientConfig = params['ClientConfig']
          @RequestId = params['RequestId']
        end
      end

      # GetFaceidRiskInfoToken请求参数结构体
      class GetFaceidRiskInfoTokenRequest < TencentCloud::Common::AbstractModel
        # @param Meta: SDK中生成的Meta字符串。
        # @type Meta: String
        # @param Extra: 透传参数 1000长度字符串。
        # @type Extra: String

        attr_accessor :Meta, :Extra

        def initialize(meta=nil, extra=nil)
          @Meta = meta
          @Extra = extra
        end

        def deserialize(params)
          @Meta = params['Meta']
          @Extra = params['Extra']
        end
      end

      # GetFaceidRiskInfoToken返回参数结构体
      class GetFaceidRiskInfoTokenResponse < TencentCloud::Common::AbstractModel
        # @param FaceIdToken: 有效期 10分钟。只能完成1次核身。
        # @type FaceIdToken: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FaceIdToken, :RequestId

        def initialize(faceidtoken=nil, requestid=nil)
          @FaceIdToken = faceidtoken
          @RequestId = requestid
        end

        def deserialize(params)
          @FaceIdToken = params['FaceIdToken']
          @RequestId = params['RequestId']
        end
      end

      # GetLiveCode请求参数结构体
      class GetLiveCodeRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # GetLiveCode返回参数结构体
      class GetLiveCodeResponse < TencentCloud::Common::AbstractModel
        # @param LiveCode: 数字验证码。
        # @type LiveCode: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LiveCode, :RequestId

        def initialize(livecode=nil, requestid=nil)
          @LiveCode = livecode
          @RequestId = requestid
        end

        def deserialize(params)
          @LiveCode = params['LiveCode']
          @RequestId = params['RequestId']
        end
      end

      # GetNFCToken请求参数结构体
      class GetNFCTokenRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # GetNFCToken返回参数结构体
      class GetNFCTokenResponse < TencentCloud::Common::AbstractModel
        # @param Token: NFCToken
        # @type Token: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Token, :RequestId

        def initialize(token=nil, requestid=nil)
          @Token = token
          @RequestId = requestid
        end

        def deserialize(params)
          @Token = params['Token']
          @RequestId = params['RequestId']
        end
      end

      # GetWeChatBillDetails请求参数结构体
      class GetWeChatBillDetailsRequest < TencentCloud::Common::AbstractModel
        # @param Date: 拉取的日期（YYYY-MM-DD）。
        # - 最大可追溯到365天前。
        # - 当天6点后才能拉取前一天的数据。
        # @type Date: String
        # @param Cursor: 游标。
        # - 用于分页。
        # - 取第一页时传0，取后续页面时，传入本接口响应中返回的NextCursor字段的值。
        # @type Cursor: Integer
        # @param RuleId: 需要拉取账单详情业务对应的RuleId。
        # - 不传会返回所有RuleId数据。
        # - 默认为空字符串。
        # @type RuleId: String

        attr_accessor :Date, :Cursor, :RuleId

        def initialize(date=nil, cursor=nil, ruleid=nil)
          @Date = date
          @Cursor = cursor
          @RuleId = ruleid
        end

        def deserialize(params)
          @Date = params['Date']
          @Cursor = params['Cursor']
          @RuleId = params['RuleId']
        end
      end

      # GetWeChatBillDetails返回参数结构体
      class GetWeChatBillDetailsResponse < TencentCloud::Common::AbstractModel
        # @param HasNextPage: 是否还有下一页。
        # - 该字段为true时，需要将NextCursor的值作为入参Cursor继续调用本接口。
        # @type HasNextPage: Boolean
        # @param NextCursor: 下一页的游标，用于分页。
        # @type NextCursor: Integer
        # @param WeChatBillDetails: 数据。
        # @type WeChatBillDetails: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :HasNextPage, :NextCursor, :WeChatBillDetails, :RequestId

        def initialize(hasnextpage=nil, nextcursor=nil, wechatbilldetails=nil, requestid=nil)
          @HasNextPage = hasnextpage
          @NextCursor = nextcursor
          @WeChatBillDetails = wechatbilldetails
          @RequestId = requestid
        end

        def deserialize(params)
          @HasNextPage = params['HasNextPage']
          @NextCursor = params['NextCursor']
          unless params['WeChatBillDetails'].nil?
            @WeChatBillDetails = []
            params['WeChatBillDetails'].each do |i|
              wechatbilldetail_tmp = WeChatBillDetail.new
              wechatbilldetail_tmp.deserialize(i)
              @WeChatBillDetails << wechatbilldetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # GetWxNFCResult请求参数结构体
      class GetWxNFCResultRequest < TencentCloud::Common::AbstractModel
        # @param NFCToken: <p>前端 NFC SDK返回的唯一标识ID</p>
        # @type NFCToken: String

        attr_accessor :NFCToken

        def initialize(nfctoken=nil)
          @NFCToken = nfctoken
        end

        def deserialize(params)
          @NFCToken = params['NFCToken']
        end
      end

      # GetWxNFCResult返回参数结构体
      class GetWxNFCResultResponse < TencentCloud::Common::AbstractModel
        # @param ResultCode: <p>NFC计费结果码，NFC识读成功一次则计费一次（同一个NFC请求重复拉取结果不会重复计费）。计费结果码取值范围：<br>  0：识读成功，计费<br>-1：识读失败，不计费</p>
        # @type ResultCode: String
        # @param IdNum: <p>身份证号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IdNum: String
        # @param Name: <p>姓名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Picture: <p>证件中的人像照片</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Picture: String
        # @param IdCardFrontImg: <p>身份类证件正面照片（人像面）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IdCardFrontImg: String
        # @param IdCardBackImg: <p>身份类证件背面照片（国徽面）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IdCardBackImg: String
        # @param BirthDate: <p>出生日期</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BirthDate: String
        # @param BeginTime: <p>有效期起始时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BeginTime: String
        # @param EndTime: <p>有效期结束时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: String
        # @param Address: <p>住址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Address: String
        # @param Nation: <p>民族</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Nation: String
        # @param Sex: <p>性别</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Sex: String
        # @param IdType: <p>证件类型</p><p>枚举值：</p><ul><li>01： 身份证</li><li>03： 中国护照</li><li>06： 港澳通行证</li><li>07： 台胞证</li><li>08： 外国护照</li><li>13： 外国人永久居留证</li><li>14： 港澳台居民居住证</li><li>15： 回乡证</li><li>16： 大陆居民来往台湾通行证</li><li>99： 其他证件</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IdType: String
        # @param EnName: <p>英文姓名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnName: String
        # @param SigningOrganization: <p>签发机关</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SigningOrganization: String
        # @param OtherIdNum: <p>港澳台居民居住证，通行证号码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OtherIdNum: String
        # @param Nationality: <p>旅行证件国籍</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Nationality: String
        # @param PersonalNumber: <p>旅行证件机读区第二行 29~42 位</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PersonalNumber: String
        # @param CheckMRTD: <p>证件的验真结果</p><ul><li>JSON格式如下： {&quot;result_issuer &quot;:&quot;签发者证书合法性验证结果 &quot;,&quot;result_paper&quot;:&quot;证件安全对象合法性验证结果 &quot;,&quot;result_data&quot; :&quot;防数据篡改验证结果 &quot;,&quot;result_chip&quot; :&quot;防证书件芯片被复制验证结果&quot;} 。 - 取值范围： 0:验证通过，1: 验证不通过，2: 未验证，3:部分通过，当4项核验结果都为0时，表示证件为真。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CheckMRTD: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResultCode, :IdNum, :Name, :Picture, :IdCardFrontImg, :IdCardBackImg, :BirthDate, :BeginTime, :EndTime, :Address, :Nation, :Sex, :IdType, :EnName, :SigningOrganization, :OtherIdNum, :Nationality, :PersonalNumber, :CheckMRTD, :RequestId

        def initialize(resultcode=nil, idnum=nil, name=nil, picture=nil, idcardfrontimg=nil, idcardbackimg=nil, birthdate=nil, begintime=nil, endtime=nil, address=nil, nation=nil, sex=nil, idtype=nil, enname=nil, signingorganization=nil, otheridnum=nil, nationality=nil, personalnumber=nil, checkmrtd=nil, requestid=nil)
          @ResultCode = resultcode
          @IdNum = idnum
          @Name = name
          @Picture = picture
          @IdCardFrontImg = idcardfrontimg
          @IdCardBackImg = idcardbackimg
          @BirthDate = birthdate
          @BeginTime = begintime
          @EndTime = endtime
          @Address = address
          @Nation = nation
          @Sex = sex
          @IdType = idtype
          @EnName = enname
          @SigningOrganization = signingorganization
          @OtherIdNum = otheridnum
          @Nationality = nationality
          @PersonalNumber = personalnumber
          @CheckMRTD = checkmrtd
          @RequestId = requestid
        end

        def deserialize(params)
          @ResultCode = params['ResultCode']
          @IdNum = params['IdNum']
          @Name = params['Name']
          @Picture = params['Picture']
          @IdCardFrontImg = params['IdCardFrontImg']
          @IdCardBackImg = params['IdCardBackImg']
          @BirthDate = params['BirthDate']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @Address = params['Address']
          @Nation = params['Nation']
          @Sex = params['Sex']
          @IdType = params['IdType']
          @EnName = params['EnName']
          @SigningOrganization = params['SigningOrganization']
          @OtherIdNum = params['OtherIdNum']
          @Nationality = params['Nationality']
          @PersonalNumber = params['PersonalNumber']
          @CheckMRTD = params['CheckMRTD']
          @RequestId = params['RequestId']
        end
      end

      # IdCardOCRVerification请求参数结构体
      class IdCardOCRVerificationRequest < TencentCloud::Common::AbstractModel
        # @param IdCard: <p>身份证号。</p><ul><li>姓名和身份证号、ImageBase64、ImageUrl三者必须提供其中之一。</li><li>若都提供了，则按照姓名和身份证号&gt;ImageBase64&gt;ImageUrl的优先级使用参数。</li></ul>
        # @type IdCard: String
        # @param Name: <p>姓名。</p>
        # @type Name: String
        # @param ImageBase64: <p>身份证人像面的 Base64 值。</p><ul><li>支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。</li><li>支持的图片大小：所下载图片经Base64编码后不超过 3M。请使用标准的Base64编码方式(带=补位)，编码规范参考RFC4648。</li></ul>
        # @type ImageBase64: String
        # @param ImageUrl: <p>身份证人像面的 Url 地址。- 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。- 支持的图片大小：所下载图片经 Base64 编码后不超过 3M。图片下载时间不超过 3 秒。- 图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。- 非腾讯云COS的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String
        # @param Encryption: <p>敏感数据加密信息。</p><ul><li>对传入信息（姓名、身份证号）有加密需求的用户可使用此参数，详情请点击左侧链接。</li></ul>
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`
        # @param Config: <p>告警配置。</p><ul><li>仅当使用ImageBase64或者ImageUrl时，告警配置生效</li><li>以下可选字段均为bool 类型，默认false。<ul><li>CopyWarn，复印件告警。</li><li>BorderCheckWarn，边框和框内遮挡告警。</li><li>ReshootWarn，翻拍告警。</li><li>DetectPsWarn，PS检测告警（疑似存在PS痕迹）。</li><li>TempIdWarn，临时身份证告警。</li><li>Quality，图片质量告警（评价图片模糊程度）。</li></ul></li><li>SDK 设置方式参考：Config = Json.stringify({&quot;CopyWarn&quot;:true,&quot;ReshootWarn&quot;:true})。</li><li>API 3.0 Explorer 设置方式参考：Config = {&quot;CopyWarn&quot;:true,&quot;Quality&quot;:true}。</li></ul>
        # @type Config: String

        attr_accessor :IdCard, :Name, :ImageBase64, :ImageUrl, :Encryption, :Config

        def initialize(idcard=nil, name=nil, imagebase64=nil, imageurl=nil, encryption=nil, config=nil)
          @IdCard = idcard
          @Name = name
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @Encryption = encryption
          @Config = config
        end

        def deserialize(params)
          @IdCard = params['IdCard']
          @Name = params['Name']
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
          @Config = params['Config']
        end
      end

      # IdCardOCRVerification返回参数结构体
      class IdCardOCRVerificationResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>认证结果码，收费情况如下。</p><ul><li>收费结果码：<br>0: 姓名和身份证号一致。<br>-1: 姓名和身份证号不一致。</li><li>不收费结果码：<br>-2: 非法身份证号（长度、校验位等不正确）。<br>-3: 非法姓名（长度、格式等不正确）。<br>-4: 证件库服务异常。<br>-5: 证件库中无此身份证记录。<br>-6: 权威比对系统升级中，请稍后再试。<br>-7: 认证次数超过当日限制。</li></ul>
        # @type Result: String
        # @param Description: <p>业务结果描述。</p>
        # @type Description: String
        # @param Name: <p>用于验证的姓名。</p>
        # @type Name: String
        # @param IdCard: <p>用于验证的身份证号。</p>
        # @type IdCard: String
        # @param Sex: <p>OCR得到的性别。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Sex: String
        # @param Nation: <p>OCR得到的民族。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Nation: String
        # @param Birth: <p>OCR得到的生日。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Birth: String
        # @param Address: <p>OCR得到的地址。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Address: String
        # @param Portrait: <p>身份证头像照片的base64编码</p>
        # @type Portrait: String
        # @param Warnings: <p>告警信息。</p><ul><li>Code 告警码列表和释义：<br>  &#39;-9101&#39;：身份证边框不完整告警。<br>  &#39;-9102&#39;：身份证复印件告警。<br>  &#39;-9103&#39;：身份证翻拍告警。<br>  &#39;-9105&#39;：身份证框内遮挡告警。&#39;<br>  &#39;-9104&#39;：临时身份证告警。<br>  &#39;-9106&#39;：身份证 PS 告警（疑似存在PS痕迹）。<br>  &#39;-9107&#39;：身份证反光告警。<br>  &#39;-9108&#39;：身份证复印件告警（仅黑白复印件）。<br>  &#39;-9109&#39;：身份证有效日期不合法告警。<br>  &#39;-8001&#39;：图片模糊告警。</li><li>多个会用“|” 隔开，如 &quot;-9101|-9106|-9104&quot;。</li></ul>
        # @type Warnings: String
        # @param Quality: <p>图片质量分数。</p><ul><li>当请求Config中配置图片模糊告警该参数才有意义。</li><li><ul><li>取值范围（0～100），目前默认阈值是50分，低于50分会触发模糊告警。</li></ul></li></ul>
        # @type Quality: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Description, :Name, :IdCard, :Sex, :Nation, :Birth, :Address, :Portrait, :Warnings, :Quality, :RequestId

        def initialize(result=nil, description=nil, name=nil, idcard=nil, sex=nil, nation=nil, birth=nil, address=nil, portrait=nil, warnings=nil, quality=nil, requestid=nil)
          @Result = result
          @Description = description
          @Name = name
          @IdCard = idcard
          @Sex = sex
          @Nation = nation
          @Birth = birth
          @Address = address
          @Portrait = portrait
          @Warnings = warnings
          @Quality = quality
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Description = params['Description']
          @Name = params['Name']
          @IdCard = params['IdCard']
          @Sex = params['Sex']
          @Nation = params['Nation']
          @Birth = params['Birth']
          @Address = params['Address']
          @Portrait = params['Portrait']
          @Warnings = params['Warnings']
          @Quality = params['Quality']
          @RequestId = params['RequestId']
        end
      end

      # IdCardVerification请求参数结构体
      class IdCardVerificationRequest < TencentCloud::Common::AbstractModel
        # @param IdCard: 身份证号。
        # @type IdCard: String
        # @param Name: 姓名。
        # @type Name: String
        # @param Encryption: 敏感数据加密信息。
        # - 对传入信息（姓名、身份证号）有加密需求的用户可使用此参数，详情请点击左侧链接。
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :IdCard, :Name, :Encryption

        def initialize(idcard=nil, name=nil, encryption=nil)
          @IdCard = idcard
          @Name = name
          @Encryption = encryption
        end

        def deserialize(params)
          @IdCard = params['IdCard']
          @Name = params['Name']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # IdCardVerification返回参数结构体
      class IdCardVerificationResponse < TencentCloud::Common::AbstractModel
        # @param Result: 认证结果码，收费情况如下。
        # - 收费结果码：
        # 0: 姓名和身份证号一致
        # -1: 姓名和身份证号不一致
        # 不收费结果码：
        # -2: 非法身份证号（长度、校验位等不正确）
        # -3: 非法姓名（长度、格式等不正确）
        # -4: 证件库服务异常
        # -5: 证件库中无此身份证记录
        # -6: 权威比对系统升级中，请稍后再试
        # -7: 认证次数超过当日限制
        # @type Result: String
        # @param Description: 业务结果描述。
        # @type Description: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Description, :RequestId

        def initialize(result=nil, description=nil, requestid=nil)
          @Result = result
          @Description = description
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Description = params['Description']
          @RequestId = params['RequestId']
        end
      end

      # ImageRecognitionV2请求参数结构体
      class ImageRecognitionV2Request < TencentCloud::Common::AbstractModel
        # @param IdCard: <p>身份证号。</p>
        # @type IdCard: String
        # @param Name: <p>姓名。</p><ul><li>中文请使用UTF-8编码。</li></ul>
        # @type Name: String
        # @param ImageBase64: <p>用于人脸比对的照片，图片的Base64值；<br>Base64编码后的图片数据大小不超过3M，仅支持jpg、png格式。<br>请使用标准的Base64编码方式(带=补位)，编码规范参考RFC4648。</p>
        # @type ImageBase64: String
        # @param Optional: <p>本接口不需要传递此参数。</p>
        # @type Optional: String
        # @param Encryption: <p>敏感数据加密信息。</p><ul><li>对传入信息（姓名、身份证号）有加密需求的用户可使用此参数，详情请点击左侧链接。</li></ul>
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`
        # @param Extra: <p>自定义描述字段。</p><ul><li><p>用于描述调用业务信息，出参中将返回此描述字段。</p></li><li><p>每个自定义描述字段最长支持10 个字符（即 [0,10] 个字符）；不传该参数时，出参中此字段返回空字符串。</p></li></ul>
        # @type Extra: String

        attr_accessor :IdCard, :Name, :ImageBase64, :Optional, :Encryption, :Extra

        def initialize(idcard=nil, name=nil, imagebase64=nil, optional=nil, encryption=nil, extra=nil)
          @IdCard = idcard
          @Name = name
          @ImageBase64 = imagebase64
          @Optional = optional
          @Encryption = encryption
          @Extra = extra
        end

        def deserialize(params)
          @IdCard = params['IdCard']
          @Name = params['Name']
          @ImageBase64 = params['ImageBase64']
          @Optional = params['Optional']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
          @Extra = params['Extra']
        end
      end

      # ImageRecognitionV2返回参数结构体
      class ImageRecognitionV2Response < TencentCloud::Common::AbstractModel
        # @param Sim: <p>相似度。- 取值范围 [0.00, 100.00]。- 推荐相似度大于等于70时可判断为同一人（采用固定阈值70，误通过率为万分之一，不支持调整阈值）</p>
        # @type Sim: Float
        # @param Result: <p>业务错误码。</p><ul><li>成功情况返回Success。</li><li>错误情况请参考下方错误码 列表中FailedOperation部分</li></ul>
        # @type Result: String
        # @param Description: <p>业务结果描述。</p>
        # @type Description: String
        # @param Extra: <p>调用接口中自定义的描述字段。</p>
        # @type Extra: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Sim, :Result, :Description, :Extra, :RequestId

        def initialize(sim=nil, result=nil, description=nil, extra=nil, requestid=nil)
          @Sim = sim
          @Result = result
          @Description = description
          @Extra = extra
          @RequestId = requestid
        end

        def deserialize(params)
          @Sim = params['Sim']
          @Result = params['Result']
          @Description = params['Description']
          @Extra = params['Extra']
          @RequestId = params['RequestId']
        end
      end

      # 意愿核身（点头确认模式）配置
      class IntentionActionConfig < TencentCloud::Common::AbstractModel
        # @param Text: 点头确认模式下，系统语音播报使用的问题文本，问题最大长度为250个字符。
        # @type Text: String

        attr_accessor :Text

        def initialize(text=nil)
          @Text = text
        end

        def deserialize(params)
          @Text = params['Text']
        end
      end

      # 意愿核身点头确认模式结果
      class IntentionActionResult < TencentCloud::Common::AbstractModel
        # @param FinalResultDetailCode: 意愿核身错误码：
        # 0: "成功"
        # -1: "参数错误"
        # -2: "系统异常"
        # -101: "请保持人脸在框内"
        # -102: "检测到多张人脸"
        # -103: "人脸检测失败"
        # -104: "人脸检测不完整"
        # -105: "请勿遮挡眼睛"
        # -106: "请勿遮挡嘴巴"
        # -107: "请勿遮挡鼻子"
        # -201: "人脸比对相似度低"
        # -202: "人脸比对失败"
        # -301: "意愿核验不通过"
        # -800: "前端不兼容错误"
        # -801: "用户未授权摄像头和麦克风权限"
        # -802: "核验流程异常中断，请勿切屏或进行其他操作"
        # -803: "用户主动关闭链接/异常断开链接"
        # -804: "用户当前网络不稳定，请重试"
        # -998: "系统数据异常"
        # -999: "系统未知错误，请联系人工核实"
        # 若在人脸核身过程失败、未进入意愿确认过程，则该参数返回为空，请参考人脸核身错误码结果（DetectInfoText.ErrCode)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FinalResultDetailCode: Integer
        # @param FinalResultMessage: 意愿核身错误信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FinalResultMessage: String
        # @param Details: 意愿核身结果详细数据，与每段点头确认过程一一对应
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Details: Array

        attr_accessor :FinalResultDetailCode, :FinalResultMessage, :Details

        def initialize(finalresultdetailcode=nil, finalresultmessage=nil, details=nil)
          @FinalResultDetailCode = finalresultdetailcode
          @FinalResultMessage = finalresultmessage
          @Details = details
        end

        def deserialize(params)
          @FinalResultDetailCode = params['FinalResultDetailCode']
          @FinalResultMessage = params['FinalResultMessage']
          unless params['Details'].nil?
            @Details = []
            params['Details'].each do |i|
              intentionactionresultdetail_tmp = IntentionActionResultDetail.new
              intentionactionresultdetail_tmp.deserialize(i)
              @Details << intentionactionresultdetail_tmp
            end
          end
        end
      end

      # 意愿核身点头确认模式结果详细数据
      class IntentionActionResultDetail < TencentCloud::Common::AbstractModel
        # @param Video: 视频base64编码（其中包含全程提示文本和点头音频，mp4格式）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Video: String
        # @param ScreenShot: 屏幕截图base64编码列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScreenShot: Array

        attr_accessor :Video, :ScreenShot

        def initialize(video=nil, screenshot=nil)
          @Video = video
          @ScreenShot = screenshot
        end

        def deserialize(params)
          @Video = params['Video']
          @ScreenShot = params['ScreenShot']
        end
      end

      # 意愿核身过程中播报的问题文本、用户回答的标准文本。
      class IntentionQuestion < TencentCloud::Common::AbstractModel
        # @param Question: 当选择语音问答模式时，系统自动播报的问题文本。
        # - 最大长度为250个字符。
        # @type Question: String
        # @param Answers: 当选择语音问答模式时，用于判断用户回答是否通过的标准答案列表。
        # - 传入后可自动判断用户回答文本是否在标准文本列表中。
        # - 列表长度最大为50，单个答案长度限制10个字符。
        # @type Answers: Array

        attr_accessor :Question, :Answers

        def initialize(question=nil, answers=nil)
          @Question = question
          @Answers = answers
        end

        def deserialize(params)
          @Question = params['Question']
          @Answers = params['Answers']
        end
      end

      # 意愿核身问答模式结果。
      class IntentionQuestionResult < TencentCloud::Common::AbstractModel
        # @param FinalResultDetailCode: <p>意愿核身错误码。<br>-取值范围：<br>0: &quot;成功&quot;<br>-1: &quot;参数错误&quot;<br>-2: &quot;系统异常&quot;<br>-101: &quot;请保持人脸在框内&quot;<br>-102: &quot;检测到多张人脸&quot;<br>-103: &quot;人脸检测失败&quot;<br>-104: &quot;人脸检测不完整&quot;<br>-105: &quot;请勿遮挡眼睛&quot;<br>-106: &quot;请勿遮挡嘴巴&quot;<br>-107: &quot;请勿遮挡鼻子&quot;<br>-201: &quot;人脸比对相似度低&quot;<br>-202: &quot;人脸比对失败&quot;<br>-301: &quot;意愿核验不通过&quot;<br>-302: &quot;用户回答阶段未检测到张嘴动作&quot;<br>-303: &quot;在规定时间内未识别到用户的有效朗读语音，语音核验项未通过&quot;<br>-304: &quot;在规定时间内未识别到用户的点头动作，动作核验项未通过&quot;<br>-800: &quot;前端不兼容错误&quot;<br>-801: &quot;用户未授权摄像头和麦克风权限&quot;<br>-802: &quot;核验流程异常中断，请勿切屏或进行其他操作&quot;<br>-803: &quot;用户主动关闭链接 / 异常断开链接&quot;<br>-804: &quot;用户当前网络不稳定，请重试&quot;<br>-810: &quot;核身过程中与服务端的通信连接被非正常关闭，本次核身未完成&quot;<br>-811: &quot;与服务端建立或维持通信连接时发生错误，本次核身未能进行&quot;<br>-812: &quot;核身页面在初始化通信连接阶段发生异常，核身流程未能启动&quot;<br>-813: &quot;视频核身链路的通信通道初始化失败，核身流程未能启动&quot;<br>-814: &quot;视频核身链路的通信通道发生传输错误，本次核身中断&quot;<br>-815: &quot;视频核身链路的通信通道被非正常关闭，本次核身中断&quot;<br>-820: &quot;进入视频核身房间失败，未能建立音视频链路，本次核身未开始&quot;<br>-821: &quot;本地摄像头或麦克风采集与推流失败，核身所需音视频未能上传&quot;<br>-822: &quot;音视频服务请求失败或超时，本次核身中断&quot;<br>-823: &quot;核身会话中的对端已退出或会话被关闭，本次核身提前结束&quot;<br>-824: &quot;本地视频采集在核身过程中暂停或停止，核身画面中断&quot;<br>-830: &quot;音视频核身组件加载失败，核身页面不具备视频核身能力&quot;<br>-831: &quot;核身页面处理服务端下发消息时发生异常，核身流程未能继续&quot;<br>-910: &quot;发起视频录制后，录制未在规定时间内成功启动，本次核身未生成录制视频&quot;<br>-911: &quot;视频录制在进行中被中断，录制未完整结束，本次核身缺少完整的录制视频&quot;<br>-912: &quot;视频录制已完成，但在上传保存环节失败，录制文件未成功入库&quot;<br>-920: &quot;麦克风音频通道未在规定时间内建立成功，本次核身无法采集用户语音&quot;<br>-930: &quot;语音识别服务未能启动，本次核身的语音核验环节未开始执行&quot;<br>-931: &quot;语音识别过程中出现异常，未能得到有效的语音识别结果&quot;<br>-950: &quot;动作核验流程初始化失败，本次核身未进入动作校验环节&quot;<br>-998: &quot;系统数据异常&quot;<br>-999: &quot;系统未知错误，请联系人工核实&quot;</p><ul><li>若在人脸核身过程失败、未进入意愿确认过程，则该参数返回为空，请参考人脸核身错误码结果（DetectInfoText.ErrCode)</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FinalResultDetailCode: Integer
        # @param FinalResultMessage: <p>意愿核身错误信息。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FinalResultMessage: String
        # @param Video: <p>视频base64。</p><ul><li>其中包含全程问题和回答音频，mp4格式。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Video: String
        # @param ScreenShot: <p>屏幕截图base64列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScreenShot: Array
        # @param ResultCode: <p>和答案匹配结果列表。</p><ul><li>取值范围（0：成功；-1：不匹配）</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResultCode: Array
        # @param AsrResult: <p>回答问题语音识别结果列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AsrResult: Array
        # @param Audios: <p>答案录音音频。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Audios: Array
        # @param FinalResultCode: <p>意愿核身最终结果。</p><ul><li>取值范围：<br>0：认证通过。<br>-1：认证未通过。<br>-2：浏览器内核不兼容，无法进行意愿校验。</li><li>建议使用“FinalResultDetailCode”参数获取详细的错误码信息。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FinalResultCode: String

        attr_accessor :FinalResultDetailCode, :FinalResultMessage, :Video, :ScreenShot, :ResultCode, :AsrResult, :Audios, :FinalResultCode

        def initialize(finalresultdetailcode=nil, finalresultmessage=nil, video=nil, screenshot=nil, resultcode=nil, asrresult=nil, audios=nil, finalresultcode=nil)
          @FinalResultDetailCode = finalresultdetailcode
          @FinalResultMessage = finalresultmessage
          @Video = video
          @ScreenShot = screenshot
          @ResultCode = resultcode
          @AsrResult = asrresult
          @Audios = audios
          @FinalResultCode = finalresultcode
        end

        def deserialize(params)
          @FinalResultDetailCode = params['FinalResultDetailCode']
          @FinalResultMessage = params['FinalResultMessage']
          @Video = params['Video']
          @ScreenShot = params['ScreenShot']
          @ResultCode = params['ResultCode']
          @AsrResult = params['AsrResult']
          @Audios = params['Audios']
          @FinalResultCode = params['FinalResultCode']
        end
      end

      # 意愿核身朗读模式相关结果。
      class IntentionVerifyData < TencentCloud::Common::AbstractModel
        # @param IntentionVerifyVideo: <p>意愿确认环节中录制的视频（base64）。</p><ul><li>若不存在则为空字符串。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IntentionVerifyVideo: String
        # @param AsrResult: <p>意愿确认环节中用户语音转文字的识别结果。</p><ul><li>若不存在则为空字符串。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AsrResult: String
        # @param ErrorCode: <p>意愿确认环节（朗读模式）的结果码。取值范围：<br>0: &quot;成功&quot;<br>-1: &quot;系统异常&quot;<br>-2: &quot;参数错误&quot;<br>-3:&quot;业务繁忙，请重试&quot;<br>-4：&quot;后端服务异常，请重试&quot;<br>-5：&quot;后端服务进房异常，请重试&quot;<br>-6：&quot;后端服务录制异常，请重试&quot;<br>-7：&quot;文件存储异常，请重试&quot;<br>-8：&quot;后端服务重复进房，请重试&quot;<br>-9：&quot;实时视频流异常，请重试&quot;<br>-10：&quot;语音识别失败，请重试&quot;<br>-11：&quot;流程已中断，请重试&quot;<br>-12：&quot;流程未完成，请重试&quot;<br>-13：&quot;token校验不通过，请重试&quot;<br>-14：&quot;流程已结束&quot;<br>-15:&quot;超过预设重试次数&quot;<br>-16:&quot;系统未知错误，请联系人工核实&quot;<br>-17:&quot;未检测到用户声音&quot;<br>3001:&quot;请保持人脸在框内&quot;<br>3002:&quot;检测到多张人脸&quot;<br>3003:&quot;人脸检测失败&quot;<br>3011:&quot;人脸比对相似度低&quot;<br>3012:&quot;人脸比对失败&quot;<br>-800: &quot;前端不兼容错误&quot;<br>-801: &quot;用户未授权摄像头和麦克风权限&quot;<br>-802: &quot;核验流程异常中断，请勿切屏或进行其他操作&quot;<br>-803: &quot;用户主动关闭链接/异常断开链接&quot;</p><p>说明：若在人脸核身过程失败、未进入意愿确认过程，则该参数返回为空，请参考人脸核身错误码结果（DetectInfoText.ErrCode）注意：此字段可能返回 null，表示取不到有效值。<br>示例值：0</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorCode: Integer
        # @param ErrorMessage: <p>意愿确认环节的结果信息。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorMessage: String
        # @param IntentionVerifyBestFrame: <p>意愿确认环节中录制视频的最佳帧（base64）。</p><ul><li>若不存在则为空字符串。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IntentionVerifyBestFrame: String
        # @param AsrResultSimilarity: <p>本次流程用户语音与传入文本比对的相似度分值，取值范围 [0.00, 100.00]。只有配置了相似度阈值后才进行语音校验并返回相似度分值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AsrResultSimilarity: String
        # @param IntentionVerifyAudio: <p>意愿确认环节中录制的音频（base64）。</p><ul><li>若不存在则为空字符串。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IntentionVerifyAudio: String

        attr_accessor :IntentionVerifyVideo, :AsrResult, :ErrorCode, :ErrorMessage, :IntentionVerifyBestFrame, :AsrResultSimilarity, :IntentionVerifyAudio
        extend Gem::Deprecate
        deprecate :AsrResultSimilarity, :none, 2026, 12
        deprecate :AsrResultSimilarity=, :none, 2026, 12

        def initialize(intentionverifyvideo=nil, asrresult=nil, errorcode=nil, errormessage=nil, intentionverifybestframe=nil, asrresultsimilarity=nil, intentionverifyaudio=nil)
          @IntentionVerifyVideo = intentionverifyvideo
          @AsrResult = asrresult
          @ErrorCode = errorcode
          @ErrorMessage = errormessage
          @IntentionVerifyBestFrame = intentionverifybestframe
          @AsrResultSimilarity = asrresultsimilarity
          @IntentionVerifyAudio = intentionverifyaudio
        end

        def deserialize(params)
          @IntentionVerifyVideo = params['IntentionVerifyVideo']
          @AsrResult = params['AsrResult']
          @ErrorCode = params['ErrorCode']
          @ErrorMessage = params['ErrorMessage']
          @IntentionVerifyBestFrame = params['IntentionVerifyBestFrame']
          @AsrResultSimilarity = params['AsrResultSimilarity']
          @IntentionVerifyAudio = params['IntentionVerifyAudio']
        end
      end

      # LivenessCompare请求参数结构体
      class LivenessCompareRequest < TencentCloud::Common::AbstractModel
        # @param LivenessType: <p>活体检测类型。</p><ul><li>取值：LIP/ACTION/SILENT。</li><li>LIP为数字模式，ACTION为动作模式，SILENT为静默模式，三种模式选择一种传入。</li></ul>
        # @type LivenessType: String
        # @param ImageBase64: <p>用于人脸比对的照片的Base64值。</p><ul><li>Base64编码后的图片数据大小不超过3M，仅支持jpg、png格式。</li><li>请使用标准的Base64编码方式(带=补位)，编码规范参考RFC4648。</li><li>图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageBase64。</li></ul>
        # @type ImageBase64: String
        # @param ImageUrl: <p>用于人脸比对照片的URL地址。</p><ul><li>图片下载后经Base64编码后的数据大小不超过3M，仅支持jpg、png格式。</li><li>图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageBase64。</li><li>图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。</li><li>非腾讯云存储的 Url 速度和稳定性可能受一定影响。</li></ul>
        # @type ImageUrl: String
        # @param ValidateData: <p>验证数据。</p><ul><li>数字模式传参：传数字验证码，验证码需先调用<a href="https://cloud.tencent.com/document/product/1007/31821">获取数字验证码接口</a>得到；</li><li>动作模式传参：传动作顺序，动作顺序需先调用<a href="https://cloud.tencent.com/document/product/1007/31822">获取动作顺序接口</a>得到；</li><li>静默模式传参：空。</li></ul>
        # @type ValidateData: String
        # @param Optional: <p>额外配置，传入JSON字符串。</p><ul><li>格式如下：<br>{<br>&quot;BestFrameNum&quot;: 2  //需要返回多张最佳截图，取值范围2-10<br>}</li></ul>
        # @type Optional: String
        # @param VideoBase64: <p>用于活体检测的视频，视频的Base64值。</p><ul><li>Base64编码后的大小不超过8M，支持mp4、avi、flv格式。</li><li>请使用标准的Base64编码方式(带=补位)，编码规范参考RFC4648。</li><li>视频的 VideoUrl、VideoBase64 必须提供一个，如果都提供，只使用 VideoBase64。</li></ul>
        # @type VideoBase64: String
        # @param VideoUrl: <p>用于活体检测的视频Url 地址。</p><ul><li>视频下载后经Base64编码后不超过 8M，视频下载耗时不超过4S，支持mp4、avi、flv格式。</li><li>视频的 VideoUrl、VideoBase64 必须提供一个，如果都提供，只使用 VideoBase64。</li><li>建议视频存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议视频存储于腾讯云。</li><li>非腾讯云存储的 Url 速度和稳定性可能受一定影响。</li></ul>
        # @type VideoUrl: String

        attr_accessor :LivenessType, :ImageBase64, :ImageUrl, :ValidateData, :Optional, :VideoBase64, :VideoUrl

        def initialize(livenesstype=nil, imagebase64=nil, imageurl=nil, validatedata=nil, optional=nil, videobase64=nil, videourl=nil)
          @LivenessType = livenesstype
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @ValidateData = validatedata
          @Optional = optional
          @VideoBase64 = videobase64
          @VideoUrl = videourl
        end

        def deserialize(params)
          @LivenessType = params['LivenessType']
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @ValidateData = params['ValidateData']
          @Optional = params['Optional']
          @VideoBase64 = params['VideoBase64']
          @VideoUrl = params['VideoUrl']
        end
      end

      # LivenessCompare返回参数结构体
      class LivenessCompareResponse < TencentCloud::Common::AbstractModel
        # @param BestFrameBase64: <p>验证通过后的视频最佳截图照片。</p><ul><li>照片为BASE64编码后的值，jpg格式。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BestFrameBase64: String
        # @param Sim: <p>相似度。- 取值范围 [0.00, 100.00]。- 推荐相似度大于等于70时可判断为同一人（采用固定阈值70，误通过率为万分之一，不支持调整阈值）。</p>
        # @type Sim: Float
        # @param Result: <p>业务错误码。</p><ul><li>成功情况返回Success。</li><li>错误情况请参考下方错误码，列表中FailedOperation部分。</li></ul>
        # @type Result: String
        # @param Description: <p>业务结果描述。</p>
        # @type Description: String
        # @param BestFrameList: <p>最佳截图列表。</p><ul><li>仅在配置了返回多张最佳截图时返回。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BestFrameList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BestFrameBase64, :Sim, :Result, :Description, :BestFrameList, :RequestId

        def initialize(bestframebase64=nil, sim=nil, result=nil, description=nil, bestframelist=nil, requestid=nil)
          @BestFrameBase64 = bestframebase64
          @Sim = sim
          @Result = result
          @Description = description
          @BestFrameList = bestframelist
          @RequestId = requestid
        end

        def deserialize(params)
          @BestFrameBase64 = params['BestFrameBase64']
          @Sim = params['Sim']
          @Result = params['Result']
          @Description = params['Description']
          @BestFrameList = params['BestFrameList']
          @RequestId = params['RequestId']
        end
      end

      # LivenessRecognition请求参数结构体
      class LivenessRecognitionRequest < TencentCloud::Common::AbstractModel
        # @param IdCard: <p>身份证号。</p>
        # @type IdCard: String
        # @param Name: <p>姓名。</p><ul><li>中文请使用UTF-8编码。</li></ul>
        # @type Name: String
        # @param LivenessType: <p>活体检测类型。</p><ul><li>取值：LIP/ACTION/SILENT。</li><li>LIP为数字模式，ACTION为动作模式，SILENT为静默模式，三种模式选择一种传入。</li></ul>
        # @type LivenessType: String
        # @param VideoBase64: <p>用于活体检测的视频，视频的BASE64值；<br>BASE64编码后的大小不超过8M，支持mp4、avi、flv格式。</p>
        # @type VideoBase64: String
        # @param VideoUrl: <p>用于活体检测的视频Url 地址。</p><ul><li>视频下载后经Base64编码不超过 8M，视频下载耗时不超过4S，支持mp4、avi、flv格式。</li><li>视频的 VideoUrl、VideoBase64 必须提供一个，如果都提供，只使用 VideoBase64。</li><li>建议视频存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议视频存储于腾讯云。</li><li>非腾讯云存储的 Url 速度和稳定性可能受一定影响。</li></ul>
        # @type VideoUrl: String
        # @param ValidateData: <p>验证数据。</p><ul><li>数字活体模式传参：传数字验证码，验证码需先调用<a href="https://cloud.tencent.com/document/product/1007/31821">获取数字验证码接口</a>得到；</li><li>动作活体模式传参：传动作顺序，动作顺序需先调用<a href="https://cloud.tencent.com/document/product/1007/31822">获取动作顺序接口</a>得到；</li><li>静默活体模式传参：空。</li></ul>
        # @type ValidateData: String
        # @param Optional: <p>额外配置，传入JSON字符串。</p><ul><li>格式如下：<br>{<br>&quot;BestFrameNum&quot;: 2  //需要返回多张最佳截图，取值范围2-10<br>}</li></ul>
        # @type Optional: String
        # @param Encryption: <p>敏感数据加密信息。</p><ul><li>对传入信息（姓名、身份证号）有加密需求的用户可使用此参数，详情请点击左侧链接。</li></ul>
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :IdCard, :Name, :LivenessType, :VideoBase64, :VideoUrl, :ValidateData, :Optional, :Encryption

        def initialize(idcard=nil, name=nil, livenesstype=nil, videobase64=nil, videourl=nil, validatedata=nil, optional=nil, encryption=nil)
          @IdCard = idcard
          @Name = name
          @LivenessType = livenesstype
          @VideoBase64 = videobase64
          @VideoUrl = videourl
          @ValidateData = validatedata
          @Optional = optional
          @Encryption = encryption
        end

        def deserialize(params)
          @IdCard = params['IdCard']
          @Name = params['Name']
          @LivenessType = params['LivenessType']
          @VideoBase64 = params['VideoBase64']
          @VideoUrl = params['VideoUrl']
          @ValidateData = params['ValidateData']
          @Optional = params['Optional']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # LivenessRecognition返回参数结构体
      class LivenessRecognitionResponse < TencentCloud::Common::AbstractModel
        # @param BestFrameBase64: <p>验证通过后的视频最佳截图照片。</p><ul><li>照片为BASE64编码后的值，jpg格式。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BestFrameBase64: String
        # @param Sim: <p>相似度。- 取值范围 [0.00, 100.00]。- 推荐相似度大于等于70时可判断为同一人，（采用固定阈值70，误通过率为万分之一，不支持调整阈值）</p>
        # @type Sim: Float
        # @param Result: <p>业务错误码。</p><ul><li>成功情况返回Success。</li><li>错误情况请参考下方错误码 列表中FailedOperation部分</li></ul>
        # @type Result: String
        # @param Description: <p>业务结果描述。</p>
        # @type Description: String
        # @param BestFrameList: <p>最佳截图列表，仅在配置了返回多张最佳截图时返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BestFrameList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BestFrameBase64, :Sim, :Result, :Description, :BestFrameList, :RequestId

        def initialize(bestframebase64=nil, sim=nil, result=nil, description=nil, bestframelist=nil, requestid=nil)
          @BestFrameBase64 = bestframebase64
          @Sim = sim
          @Result = result
          @Description = description
          @BestFrameList = bestframelist
          @RequestId = requestid
        end

        def deserialize(params)
          @BestFrameBase64 = params['BestFrameBase64']
          @Sim = params['Sim']
          @Result = params['Result']
          @Description = params['Description']
          @BestFrameList = params['BestFrameList']
          @RequestId = params['RequestId']
        end
      end

      # MinorsVerification请求参数结构体
      class MinorsVerificationRequest < TencentCloud::Common::AbstractModel
        # @param Type: 参与校验的参数类型。
        # 0：使用手机号进行校验；
        # 1：使用姓名与身份证号进行校验。
        # @type Type: String
        # @param Mobile: 手机号，11位数字，
        # 特别提示：
        # 手机号验证只限制在腾讯健康守护可信模型覆盖的数据范围内，与手机号本身在运营商是否实名无关联，不在范围会提示“手机号未实名”，建议客户与传入姓名和身份证号信息组合使用。
        # @type Mobile: String
        # @param IdCard: 身份证号码。
        # @type IdCard: String
        # @param Name: 姓名。
        # @type Name: String
        # @param Encryption: 敏感数据加密信息。对传入信息（姓名、身份证号、手机号）有加密需求的用户可使用此参数，详情请点击左侧链接。
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :Type, :Mobile, :IdCard, :Name, :Encryption

        def initialize(type=nil, mobile=nil, idcard=nil, name=nil, encryption=nil)
          @Type = type
          @Mobile = mobile
          @IdCard = idcard
          @Name = name
          @Encryption = encryption
        end

        def deserialize(params)
          @Type = params['Type']
          @Mobile = params['Mobile']
          @IdCard = params['IdCard']
          @Name = params['Name']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # MinorsVerification返回参数结构体
      class MinorsVerificationResponse < TencentCloud::Common::AbstractModel
        # @param Result: 结果码，收费情况如下。
        # 收费结果码：
        # 0: 成年
        # -1: 未成年
        # -3: 姓名和身份证号不一致

        # 不收费结果码：
        # -2: 未查询到手机号信息
        # -4: 非法身份证号（长度、校验位等不正确）
        # -5: 非法姓名（长度、格式等不正确）
        # -6: 权威数据源服务异常
        # -7: 未查询到身份信息
        # -8: 权威数据源升级中，请稍后再试
        # @type Result: String
        # @param Description: 业务结果描述。
        # @type Description: String
        # @param AgeRange: 该字段的值为年龄区间。格式为[a,b)，
        # [0,8)表示年龄小于8周岁区间，不包括8岁；
        # [8,16)表示年龄8-16周岁区间，不包括16岁；
        # [16,18)表示年龄16-18周岁区间，不包括18岁；
        # [18,+)表示年龄大于18周岁。
        # @type AgeRange: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Description, :AgeRange, :RequestId

        def initialize(result=nil, description=nil, agerange=nil, requestid=nil)
          @Result = result
          @Description = description
          @AgeRange = agerange
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Description = params['Description']
          @AgeRange = params['AgeRange']
          @RequestId = params['RequestId']
        end
      end

      # MobileNetworkTimeVerification请求参数结构体
      class MobileNetworkTimeVerificationRequest < TencentCloud::Common::AbstractModel
        # @param Mobile: <p>手机号码。</p>
        # @type Mobile: String
        # @param Encryption: <p>敏感数据加密信息。</p><ul><li>对传入信息（手机号）有加密需求的用户可使用此参数，详情请点击左侧链接。</li></ul>
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :Mobile, :Encryption

        def initialize(mobile=nil, encryption=nil)
          @Mobile = mobile
          @Encryption = encryption
        end

        def deserialize(params)
          @Mobile = params['Mobile']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # MobileNetworkTimeVerification返回参数结构体
      class MobileNetworkTimeVerificationResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>认证结果码，收费情况如下。</p><ul><li><p>收费结果码：<br>-0: 成功。<br>-2: 手机号不存在<br>-3: 手机号存在，但无法查询到在网时长。</p></li><li><p>不收费结果码：<br>-1: 手机号格式不正确。<br>-4: 验证中心服务繁忙。<br>-5：认证次数超过当日限制，请次日重试。<br>-13：该号段不支持验证</p></li></ul>
        # @type Result: String
        # @param Description: <p>业务结果描述。</p>
        # @type Description: String
        # @param Range: <p>在网时长区间。</p><ul><li>格式为[a,b)，表示在网时长在a个月以上，b个月以下。</li><li>若b为+时表示没有上限。</li></ul>
        # @type Range: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Description, :Range, :RequestId

        def initialize(result=nil, description=nil, range=nil, requestid=nil)
          @Result = result
          @Description = description
          @Range = range
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Description = params['Description']
          @Range = params['Range']
          @RequestId = params['RequestId']
        end
      end

      # MobileStatus请求参数结构体
      class MobileStatusRequest < TencentCloud::Common::AbstractModel
        # @param Mobile: <p>手机号码。</p>
        # @type Mobile: String
        # @param Encryption: <p>敏感数据加密信息。</p><ul><li>对传入信息（手机号）有加密需求的用户可使用此参数，详情请点击左侧链接。</li></ul>
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :Mobile, :Encryption

        def initialize(mobile=nil, encryption=nil)
          @Mobile = mobile
          @Encryption = encryption
        end

        def deserialize(params)
          @Mobile = params['Mobile']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # MobileStatus返回参数结构体
      class MobileStatusResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>认证结果码，<a href="https://cloud.tencent.com/document/product/1007/84321">收费情况</a>如下。</p><ul><li>收费结果码：<br>0：成功。</li><li>不收费结果码：<br>-1：未查询到结果。<br>-2：手机号格式不正确。<br>-3：验证中心服务繁忙。<br>-4：认证次数超过当日限制，请次日重试。<br>-13：该号段不支持验证</li></ul>
        # @type Result: String
        # @param Description: <p>业务结果描述。</p>
        # @type Description: String
        # @param StatusCode: <p>状态码。- 取值范围：0：正常。1：停机。2：销号。4：不在网。5：在网但不可用 。99：未知状态。</p>
        # @type StatusCode: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Description, :StatusCode, :RequestId

        def initialize(result=nil, description=nil, statuscode=nil, requestid=nil)
          @Result = result
          @Description = description
          @StatusCode = statuscode
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Description = params['Description']
          @StatusCode = params['StatusCode']
          @RequestId = params['RequestId']
        end
      end

      # ParseNfcData请求参数结构体
      class ParseNfcDataRequest < TencentCloud::Common::AbstractModel
        # @param ReqId: 前端SDK返回。
        # @type ReqId: String

        attr_accessor :ReqId

        def initialize(reqid=nil)
          @ReqId = reqid
        end

        def deserialize(params)
          @ReqId = params['ReqId']
        end
      end

      # ParseNfcData返回参数结构体
      class ParseNfcDataResponse < TencentCloud::Common::AbstractModel
        # @param ResultCode: 结果码。
        # - 取值范围：0为首次查询成功，-1为查询失败。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResultCode: String
        # @param IdNum: 身份证号。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IdNum: String
        # @param Name: 姓名。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Picture: 照片。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Picture: String
        # @param BirthDate: 出生日期。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BirthDate: String
        # @param BeginTime: 有效期起始时间。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BeginTime: String
        # @param EndTime: 有效期结束时间。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: String
        # @param Address: 住址。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Address: String
        # @param Nation: 民族。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Nation: String
        # @param Sex: 性别。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Sex: String
        # @param IdType: 类型。
        # - 取值范围：
        # 01：身份证。
        # 03 ：中国护照。
        # 04 ：军官证。
        # 05 ：武警证。
        # 06：港澳通行证 。
        # 07 ：台胞证 。
        # 08：外国护照 。
        # 09 ：士兵证。
        # 10 ：临时身份证。
        # 11：户口本  。
        # 12 ：警官证 。
        # 13：外国人永久居留证。
        # 14：港澳台居民居住证。
        # 15：回乡证。
        # 16：大陆居民来往台湾通行证。
        # 99：其他证件。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IdType: String
        # @param EnName: 英文姓名。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnName: String
        # @param SigningOrganization: 签发机关
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SigningOrganization: String
        # @param OtherIdNum: 港澳台居民居住证，通行证号码。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OtherIdNum: String
        # @param Nationality: 旅行证件国籍。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Nationality: String
        # @param PersonalNumber: 旅行证件机读区第二行 29~42 位。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PersonalNumber: String
        # @param CheckMRTD: 旅行证件类的核验结果。
        # - JSON格式如下：
        # {"result_issuer ":"签发者证书合法性验证结果 ","result_paper":"证件安全对象合法性验证结果 ","result_data" :"防数据篡改验证结果 ","result_chip" :"防证书件芯片被复制验证结果"} 。
        # - 取值范围： 0:验证通过，1: 验证不通过，2: 未验证，3:部分通过，当4项核验结果都为0时，表示证件为真。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CheckMRTD: String
        # @param ImageA: 身份证照片面合成图片。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageA: String
        # @param ImageB: 身份证国徽面合成图片。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageB: String
        # @param ResultDescription: 对result code的结果描述。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResultDescription: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResultCode, :IdNum, :Name, :Picture, :BirthDate, :BeginTime, :EndTime, :Address, :Nation, :Sex, :IdType, :EnName, :SigningOrganization, :OtherIdNum, :Nationality, :PersonalNumber, :CheckMRTD, :ImageA, :ImageB, :ResultDescription, :RequestId

        def initialize(resultcode=nil, idnum=nil, name=nil, picture=nil, birthdate=nil, begintime=nil, endtime=nil, address=nil, nation=nil, sex=nil, idtype=nil, enname=nil, signingorganization=nil, otheridnum=nil, nationality=nil, personalnumber=nil, checkmrtd=nil, imagea=nil, imageb=nil, resultdescription=nil, requestid=nil)
          @ResultCode = resultcode
          @IdNum = idnum
          @Name = name
          @Picture = picture
          @BirthDate = birthdate
          @BeginTime = begintime
          @EndTime = endtime
          @Address = address
          @Nation = nation
          @Sex = sex
          @IdType = idtype
          @EnName = enname
          @SigningOrganization = signingorganization
          @OtherIdNum = otheridnum
          @Nationality = nationality
          @PersonalNumber = personalnumber
          @CheckMRTD = checkmrtd
          @ImageA = imagea
          @ImageB = imageb
          @ResultDescription = resultdescription
          @RequestId = requestid
        end

        def deserialize(params)
          @ResultCode = params['ResultCode']
          @IdNum = params['IdNum']
          @Name = params['Name']
          @Picture = params['Picture']
          @BirthDate = params['BirthDate']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @Address = params['Address']
          @Nation = params['Nation']
          @Sex = params['Sex']
          @IdType = params['IdType']
          @EnName = params['EnName']
          @SigningOrganization = params['SigningOrganization']
          @OtherIdNum = params['OtherIdNum']
          @Nationality = params['Nationality']
          @PersonalNumber = params['PersonalNumber']
          @CheckMRTD = params['CheckMRTD']
          @ImageA = params['ImageA']
          @ImageB = params['ImageB']
          @ResultDescription = params['ResultDescription']
          @RequestId = params['RequestId']
        end
      end

      # PhoneVerificationCMCC请求参数结构体
      class PhoneVerificationCMCCRequest < TencentCloud::Common::AbstractModel
        # @param IdCard: <p>身份证号。</p>
        # @type IdCard: String
        # @param Name: <p>姓名。</p>
        # @type Name: String
        # @param Phone: <p>手机号。</p>
        # @type Phone: String
        # @param Encryption: <p>敏感数据加密信息。</p><ul><li>对传入信息（姓名、身份证号、手机号）有加密需求的用户可使用此参数，详情请点击左侧链接。</li></ul>
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :IdCard, :Name, :Phone, :Encryption

        def initialize(idcard=nil, name=nil, phone=nil, encryption=nil)
          @IdCard = idcard
          @Name = name
          @Phone = phone
          @Encryption = encryption
        end

        def deserialize(params)
          @IdCard = params['IdCard']
          @Name = params['Name']
          @Phone = params['Phone']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # PhoneVerificationCMCC返回参数结构体
      class PhoneVerificationCMCCResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>认证结果码，收费情况如下。</p><ul><li>收费结果码：</li><li>0: 认证通过。</li><li>-4: 信息不一致（手机号已实名，但姓名和身份证号与实名信息不一致）。</li><li>不收费结果码：</li><li>-6: 手机号码不合法。</li><li>-7: 身份证号码有误。</li><li>-8: 姓名校验不通过。</li><li>-9: 没有记录。</li><li>-11: 验证中心服务繁忙。</li><li>-13：该号段不支持验证</li></ul>
        # @type Result: String
        # @param Isp: <p>运营商名称。</p><ul><li>取值范围为[&quot;移动&quot;,&quot;联通&quot;,&quot;电信&quot;,&quot;&quot;]。</li></ul>
        # @type Isp: String
        # @param Description: <p>业务结果描述。</p>
        # @type Description: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Isp, :Description, :RequestId

        def initialize(result=nil, isp=nil, description=nil, requestid=nil)
          @Result = result
          @Isp = isp
          @Description = description
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Isp = params['Isp']
          @Description = params['Description']
          @RequestId = params['RequestId']
        end
      end

      # PhoneVerificationCTCC请求参数结构体
      class PhoneVerificationCTCCRequest < TencentCloud::Common::AbstractModel
        # @param IdCard: <p>身份证号。</p>
        # @type IdCard: String
        # @param Name: <p>姓名。</p>
        # @type Name: String
        # @param Phone: <p>手机号。</p>
        # @type Phone: String
        # @param Encryption: <p>敏感数据加密信息。</p><ul><li>对传入信息（姓名、身份证号、手机号）有加密需求的用户可使用此参数，详情请点击左侧链接。</li></ul>
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :IdCard, :Name, :Phone, :Encryption

        def initialize(idcard=nil, name=nil, phone=nil, encryption=nil)
          @IdCard = idcard
          @Name = name
          @Phone = phone
          @Encryption = encryption
        end

        def deserialize(params)
          @IdCard = params['IdCard']
          @Name = params['Name']
          @Phone = params['Phone']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # PhoneVerificationCTCC返回参数结构体
      class PhoneVerificationCTCCResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>认证结果码，收费情况如下。</p><ul><li>收费结果码：</li><li>0: 认证通过。</li><li>-4: 信息不一致（手机号已实名，但姓名和身份证号与实名信息不一致）。</li><li>不收费结果码：</li><li>-6: 手机号码不合法。</li><li>-7: 身份证号码有误。</li><li>-8: 姓名校验不通过。</li><li>-9: 没有记录。</li><li>-11: 验证中心服务繁忙。</li><li>-13：该号段不支持验证</li></ul>
        # @type Result: String
        # @param Isp: <p>运营商名称。</p><ul><li>取值范围为[&quot;移动&quot;,&quot;联通&quot;,&quot;电信&quot;,&quot;&quot;]。</li></ul>
        # @type Isp: String
        # @param Description: <p>业务结果描述。</p>
        # @type Description: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Isp, :Description, :RequestId

        def initialize(result=nil, isp=nil, description=nil, requestid=nil)
          @Result = result
          @Isp = isp
          @Description = description
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Isp = params['Isp']
          @Description = params['Description']
          @RequestId = params['RequestId']
        end
      end

      # PhoneVerificationCUCC请求参数结构体
      class PhoneVerificationCUCCRequest < TencentCloud::Common::AbstractModel
        # @param IdCard: <p>身份证号。</p>
        # @type IdCard: String
        # @param Name: <p>姓名。</p>
        # @type Name: String
        # @param Phone: <p>手机号。</p>
        # @type Phone: String
        # @param Encryption: <p>敏感数据加密信息。</p><ul><li>对传入信息（姓名、身份证号、手机号）有加密需求的用户可使用此参数，详情请点击左侧链接。</li></ul>
        # @type Encryption: :class:`Tencentcloud::Faceid.v20180301.models.Encryption`

        attr_accessor :IdCard, :Name, :Phone, :Encryption

        def initialize(idcard=nil, name=nil, phone=nil, encryption=nil)
          @IdCard = idcard
          @Name = name
          @Phone = phone
          @Encryption = encryption
        end

        def deserialize(params)
          @IdCard = params['IdCard']
          @Name = params['Name']
          @Phone = params['Phone']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # PhoneVerificationCUCC返回参数结构体
      class PhoneVerificationCUCCResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>认证结果码，收费情况如下。</p><ul><li>收费结果码：</li><li>0: 认证通过。</li><li>-4: 信息不一致（手机号已实名，但姓名和身份证号与实名信息不一致）。</li><li>-不收费结果码：</li><li>-6: 手机号码不合法。</li><li>-7: 身份证号码有误。</li><li>-8: 姓名校验不通过。</li><li>-9: 没有记录。</li><li>-11: 验证中心服务繁忙。</li><li>-13：该号段不支持验证</li></ul>
        # @type Result: String
        # @param Isp: <p>运营商名称。</p><ul><li>取值范围为[&quot;移动&quot;,&quot;联通&quot;,&quot;电信&quot;,&quot;&quot;]。</li></ul>
        # @type Isp: String
        # @param Description: <p>业务结果描述。</p>
        # @type Description: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Isp, :Description, :RequestId

        def initialize(result=nil, isp=nil, description=nil, requestid=nil)
          @Result = result
          @Isp = isp
          @Description = description
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Isp = params['Isp']
          @Description = params['Description']
          @RequestId = params['RequestId']
        end
      end

      # PhoneVerification请求参数结构体
      class PhoneVerificationRequest < TencentCloud::Common::AbstractModel
        # @param IdCard: 身份证号。
        # @type IdCard: String
        # @param Name: 姓名。
        # @type Name: String
        # @param Phone: 手机号。
        # @type Phone: String
        # @param VerifyMode: 验证模式（详版/简版）。
        # - 简版与详版价格不一致，详见[价格说明](https://cloud.tencent.com/document/product/1007/84321)。
        # - 枚举值：0（简版）；1（详版）。
        # - 默认值为0。
        # @type VerifyMode: String
        # @param CiphertextBlob: 有加密需求的用户，传入kms的CiphertextBlob。关于数据加密可查阅 <a href="https://cloud.tencent.com/document/product/1007/47180">数据加密</a> 文档。
        # @type CiphertextBlob: String
        # @param EncryptList: 在使用加密服务时，填入要被加密的字段。
        # - 本接口中可填入加密后的IdCard，Name，Phone中的一个或多个。
        # @type EncryptList: Array
        # @param Iv: 有加密需求的用户，传入CBC加密的初始向量。
        # @type Iv: String

        attr_accessor :IdCard, :Name, :Phone, :VerifyMode, :CiphertextBlob, :EncryptList, :Iv

        def initialize(idcard=nil, name=nil, phone=nil, verifymode=nil, ciphertextblob=nil, encryptlist=nil, iv=nil)
          @IdCard = idcard
          @Name = name
          @Phone = phone
          @VerifyMode = verifymode
          @CiphertextBlob = ciphertextblob
          @EncryptList = encryptlist
          @Iv = iv
        end

        def deserialize(params)
          @IdCard = params['IdCard']
          @Name = params['Name']
          @Phone = params['Phone']
          @VerifyMode = params['VerifyMode']
          @CiphertextBlob = params['CiphertextBlob']
          @EncryptList = params['EncryptList']
          @Iv = params['Iv']
        end
      end

      # PhoneVerification返回参数结构体
      class PhoneVerificationResponse < TencentCloud::Common::AbstractModel
        # @param Result: 认证结果码。
        # - 收费结果码
        # 0: 三要素信息一致。
        # -4: 三要素信息不一致。

        # - 不收费结果码
        # -6: 手机号码不合法。
        # -7: 身份证号码有误。
        # -8: 姓名校验不通过。
        # -9: 没有记录。
        # -11: 验证中心服务繁忙。
        # -12: 认证次数超过当日限制，请次日重试。
        # -13：该号段不支持验证
        # @type Result: String
        # @param Description: 业务结果描述。
        # @type Description: String
        # @param Isp: 运营商名称。
        # - 取值范围为["","移动","电信","联通"]
        # @type Isp: String
        # @param ResultDetail: 业务结果详细信息。
        # - 当VerifyMode配置"详版"，且Result为"-4: 三要素信息不一致"时返回。
        # - 枚举值：
        # PhoneIdCardMismatch：手机号码与姓名一致，与身份证号不一致。
        # PhoneNameMismatch：手机号码身份证号一致，与姓名不一致。
        # PhoneNameIdCardMismatch：手机号码与姓名和身份证号均不一致。
        # NameIdCardMismatch：姓名和身份证号不一致。
        # OtherMismatch：其他不一致。
        # @type ResultDetail: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :Description, :Isp, :ResultDetail, :RequestId

        def initialize(result=nil, description=nil, isp=nil, resultdetail=nil, requestid=nil)
          @Result = result
          @Description = description
          @Isp = isp
          @ResultDetail = resultdetail
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @Description = params['Description']
          @Isp = params['Isp']
          @ResultDetail = params['ResultDetail']
          @RequestId = params['RequestId']
        end
      end

      # 图像坐标点结构体
      class Point < TencentCloud::Common::AbstractModel
        # @param X: <p>横坐标，单位像素，取值范围 [0, 图像宽度]</p>
        # @type X: Integer
        # @param Y: <p>纵坐标，单位像素，取值范围 [0, 图像高度]</p>
        # @type Y: Integer

        attr_accessor :X, :Y

        def initialize(x=nil, y=nil)
          @X = x
          @Y = y
        end

        def deserialize(params)
          @X = params['X']
          @Y = params['Y']
        end
      end

      # 模板检索详细信息
      class RetrievalLivenessExtraInfo < TencentCloud::Common::AbstractModel
        # @param HitGroup: <p>命中的模板类型，其中Common-公共库；Auto-自动聚类库；Owner-自建模板库</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HitGroup: String
        # @param SimilarityScore: <p>请求图像与命中攻击模板的相似度，相似度取值范围[0,2]，取值越小表示命中攻击模板的概率越高。默认阈值为0.6，当SimilarityScore≥0.6时判断为正常，SimilarityScore&lt;0.6是判断为攻击。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SimilarityScore: Float
        # @param HitTemplate: <p>命中的模板id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HitTemplate: String

        attr_accessor :HitGroup, :SimilarityScore, :HitTemplate

        def initialize(hitgroup=nil, similarityscore=nil, hittemplate=nil)
          @HitGroup = hitgroup
          @SimilarityScore = similarityscore
          @HitTemplate = hittemplate
        end

        def deserialize(params)
          @HitGroup = params['HitGroup']
          @SimilarityScore = params['SimilarityScore']
          @HitTemplate = params['HitTemplate']
        end
      end

      # RiskDetailItem
      class RiskDetailItem < TencentCloud::Common::AbstractModel
        # @param Type: <p>风险项类型</p><p>枚举值：</p><ul><li>IpLocationMismatch： 上报坐标所在国家/地区与 IP 归属国家/地区不一致</li><li>AbnormalLocationChange： 同一人员短时间内发生物理上不可能的位移    </li><li>BlacklistHit： 命中客户自建人脸黑名单</li></ul>
        # @type Type: String

        attr_accessor :Type

        def initialize(type=nil)
          @Type = type
        end

        def deserialize(params)
          @Type = params['Type']
        end
      end

      # RuleId相关配置
      class RuleIdConfig < TencentCloud::Common::AbstractModel
        # @param IntentionRecognition: 意愿核身过程中识别用户的回答意图，开启后除了IntentionQuestions的Answers列表中的标准回答会通过，近似意图的回答也会通过，默认开启。
        # @type IntentionRecognition: Boolean
        # @param IntentionType: 意愿核身类型，默认为0：
        # 0：问答模式，DetectAuth接口需要传入IntentionQuestions字段；
        # 1：点头模式，DetectAuth接口需要传入IntentionActions字段；
        # @type IntentionType: Integer
        # @param MouthOpenRecognition: 用户语音回答过程中是否开启张嘴识别检测，默认不开启，仅在意愿核身问答模式中使用。
        # @type MouthOpenRecognition: Boolean
        # @param Speed: 意愿核身语音播报速度，配置后问答模式和点头模式的语音播报环节都会生效，默认值为0：
        # 0：智能语速（根据播报文案的长度自动调整语音播报速度）
        # 1：固定1倍速
        # 2：固定1.2倍速
        # 3：固定1.5倍速
        # @type Speed: Integer

        attr_accessor :IntentionRecognition, :IntentionType, :MouthOpenRecognition, :Speed

        def initialize(intentionrecognition=nil, intentiontype=nil, mouthopenrecognition=nil, speed=nil)
          @IntentionRecognition = intentionrecognition
          @IntentionType = intentiontype
          @MouthOpenRecognition = mouthopenrecognition
          @Speed = speed
        end

        def deserialize(params)
          @IntentionRecognition = params['IntentionRecognition']
          @IntentionType = params['IntentionType']
          @MouthOpenRecognition = params['MouthOpenRecognition']
          @Speed = params['Speed']
        end
      end

      # 核身过程视频信息。
      class VideoDetailData < TencentCloud::Common::AbstractModel
        # @param Seq: 本次活体一比一请求的唯一标记。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Seq: String
        # @param Video: 活体视频的base64编码。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Video: String

        attr_accessor :Seq, :Video

        def initialize(seq=nil, video=nil)
          @Seq = seq
          @Video = video
        end

        def deserialize(params)
          @Seq = params['Seq']
          @Video = params['Video']
        end
      end

      # 账单详情
      class WeChatBillDetail < TencentCloud::Common::AbstractModel
        # @param BizToken: token
        # @type BizToken: String
        # @param ChargeCount: 本token收费次数。（说明：一次核身过程用户可能会重试多次，因此一个biztoken可能会对应多次计费，如需配置重试上限，请[联系我们](https://cloud.tencent.com/document/product/1007/56130)配置。）
        # @type ChargeCount: Integer
        # @param ChargeDetails: 本token计费详情
        # @type ChargeDetails: Array
        # @param RuleId: 业务RuleId
        # @type RuleId: String

        attr_accessor :BizToken, :ChargeCount, :ChargeDetails, :RuleId

        def initialize(biztoken=nil, chargecount=nil, chargedetails=nil, ruleid=nil)
          @BizToken = biztoken
          @ChargeCount = chargecount
          @ChargeDetails = chargedetails
          @RuleId = ruleid
        end

        def deserialize(params)
          @BizToken = params['BizToken']
          @ChargeCount = params['ChargeCount']
          unless params['ChargeDetails'].nil?
            @ChargeDetails = []
            params['ChargeDetails'].each do |i|
              chargedetail_tmp = ChargeDetail.new
              chargedetail_tmp.deserialize(i)
              @ChargeDetails << chargedetail_tmp
            end
          end
          @RuleId = params['RuleId']
        end
      end

    end
  end
end

