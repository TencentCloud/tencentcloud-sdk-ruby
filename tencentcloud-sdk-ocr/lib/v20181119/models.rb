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
  module Ocr
    module V20181119
      # AdvertiseOCR请求参数结构体
      class AdvertiseOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。要求图片经Base64编码后不超过 10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。要求图片经Base64编码后不超过 10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP格式。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String

        attr_accessor :ImageBase64, :ImageUrl

        def initialize(imagebase64=nil, imageurl=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
        end
      end

      # AdvertiseOCR返回参数结构体
      class AdvertiseOCRResponse < TencentCloud::Common::AbstractModel
        # @param TextDetections: 检测到的文本信息，包括文本行内容、置信度、文本行坐标以及文本行旋转纠正后的坐标，具体内容请点击左侧链接。
        # @type TextDetections: Array
        # @param ImageSize: 图片分辨率信息，单位 px
        # @type ImageSize: :class:`Tencentcloud::Ocr.v20181119.models.ImageSize`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TextDetections, :ImageSize, :RequestId

        def initialize(textdetections=nil, imagesize=nil, requestid=nil)
          @TextDetections = textdetections
          @ImageSize = imagesize
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TextDetections'].nil?
            @TextDetections = []
            params['TextDetections'].each do |i|
              advertisetextdetection_tmp = AdvertiseTextDetection.new
              advertisetextdetection_tmp.deserialize(i)
              @TextDetections << advertisetextdetection_tmp
            end
          end
          unless params['ImageSize'].nil?
            @ImageSize = ImageSize.new
            @ImageSize.deserialize(params['ImageSize'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 广告文字识别结果
      class AdvertiseTextDetection < TencentCloud::Common::AbstractModel
        # @param DetectedText: 识别出的文本行内容
        # @type DetectedText: String
        # @param Confidence: 置信度 0 ~100
        # @type Confidence: Integer
        # @param Polygon: 文本行坐标，以四个顶点坐标表示
        # @type Polygon: Array
        # @param AdvancedInfo: 此字段为扩展字段。
        # GeneralBasicOcr接口返回段落信息Parag，包含ParagNo。
        # @type AdvancedInfo: String

        attr_accessor :DetectedText, :Confidence, :Polygon, :AdvancedInfo

        def initialize(detectedtext=nil, confidence=nil, polygon=nil, advancedinfo=nil)
          @DetectedText = detectedtext
          @Confidence = confidence
          @Polygon = polygon
          @AdvancedInfo = advancedinfo
        end

        def deserialize(params)
          @DetectedText = params['DetectedText']
          @Confidence = params['Confidence']
          unless params['Polygon'].nil?
            @Polygon = []
            params['Polygon'].each do |i|
              coord_tmp = Coord.new
              coord_tmp.deserialize(i)
              @Polygon << coord_tmp
            end
          end
          @AdvancedInfo = params['AdvancedInfo']
        end
      end

      # 航空运输电子客票行程单信息
      class AirTicketInfo < TencentCloud::Common::AbstractModel
        # @param PassengerName: 旅客姓名
        # @type PassengerName: String
        # @param ValidIdNumber: 有效身份证件号码
        # @type ValidIdNumber: String
        # @param Endorsement: 签注
        # @type Endorsement: String
        # @param NumberOfGPOrder: GP单号
        # @type NumberOfGPOrder: String
        # @param ElectronicInvoiceAirTransportReceiptNumber: 发票号码
        # @type ElectronicInvoiceAirTransportReceiptNumber: String
        # @param DetailInformationOfAirTicketTuple: 机票详细信息元组
        # @type DetailInformationOfAirTicketTuple: Array
        # @param Fare: 票价
        # @type Fare: String
        # @param FuelSurcharge: 燃油附加费
        # @type FuelSurcharge: String
        # @param VatRate: 增值税税率
        # @type VatRate: String
        # @param VatTaxAmount: 增值税税额
        # @type VatTaxAmount: String
        # @param CivilAviationDevelopmentFund: 民航发展基金
        # @type CivilAviationDevelopmentFund: String
        # @param OtherTaxes: 其他税费
        # @type OtherTaxes: String
        # @param TotalAmount: 合计
        # @type TotalAmount: String
        # @param ElectronicTicketNum: 电子客票号码
        # @type ElectronicTicketNum: String
        # @param VerificationCode: 验证码
        # @type VerificationCode: String
        # @param PromptInformation: 提示信息
        # @type PromptInformation: String
        # @param Insurance: 保险费
        # @type Insurance: String
        # @param AgentCode: 销售网点代号
        # @type AgentCode: String
        # @param IssueParty: 填开单位
        # @type IssueParty: String
        # @param IssueDate: 填开时间
        # @type IssueDate: String
        # @param IssuingStatus: 开具状态
        # @type IssuingStatus: String
        # @param MarkingOfDomesticOrInternational: 国内国际标识
        # @type MarkingOfDomesticOrInternational: String
        # @param NameOfPurchaser: 购买方名称
        # @type NameOfPurchaser: String
        # @param NameOfSeller: 销售方名称
        # @type NameOfSeller: String
        # @param UnifiedSocialCreditCodeOfPurchaser: 统一社会信用代码
        # @type UnifiedSocialCreditCodeOfPurchaser: String

        attr_accessor :PassengerName, :ValidIdNumber, :Endorsement, :NumberOfGPOrder, :ElectronicInvoiceAirTransportReceiptNumber, :DetailInformationOfAirTicketTuple, :Fare, :FuelSurcharge, :VatRate, :VatTaxAmount, :CivilAviationDevelopmentFund, :OtherTaxes, :TotalAmount, :ElectronicTicketNum, :VerificationCode, :PromptInformation, :Insurance, :AgentCode, :IssueParty, :IssueDate, :IssuingStatus, :MarkingOfDomesticOrInternational, :NameOfPurchaser, :NameOfSeller, :UnifiedSocialCreditCodeOfPurchaser

        def initialize(passengername=nil, valididnumber=nil, endorsement=nil, numberofgporder=nil, electronicinvoiceairtransportreceiptnumber=nil, detailinformationofairtickettuple=nil, fare=nil, fuelsurcharge=nil, vatrate=nil, vattaxamount=nil, civilaviationdevelopmentfund=nil, othertaxes=nil, totalamount=nil, electronicticketnum=nil, verificationcode=nil, promptinformation=nil, insurance=nil, agentcode=nil, issueparty=nil, issuedate=nil, issuingstatus=nil, markingofdomesticorinternational=nil, nameofpurchaser=nil, nameofseller=nil, unifiedsocialcreditcodeofpurchaser=nil)
          @PassengerName = passengername
          @ValidIdNumber = valididnumber
          @Endorsement = endorsement
          @NumberOfGPOrder = numberofgporder
          @ElectronicInvoiceAirTransportReceiptNumber = electronicinvoiceairtransportreceiptnumber
          @DetailInformationOfAirTicketTuple = detailinformationofairtickettuple
          @Fare = fare
          @FuelSurcharge = fuelsurcharge
          @VatRate = vatrate
          @VatTaxAmount = vattaxamount
          @CivilAviationDevelopmentFund = civilaviationdevelopmentfund
          @OtherTaxes = othertaxes
          @TotalAmount = totalamount
          @ElectronicTicketNum = electronicticketnum
          @VerificationCode = verificationcode
          @PromptInformation = promptinformation
          @Insurance = insurance
          @AgentCode = agentcode
          @IssueParty = issueparty
          @IssueDate = issuedate
          @IssuingStatus = issuingstatus
          @MarkingOfDomesticOrInternational = markingofdomesticorinternational
          @NameOfPurchaser = nameofpurchaser
          @NameOfSeller = nameofseller
          @UnifiedSocialCreditCodeOfPurchaser = unifiedsocialcreditcodeofpurchaser
        end

        def deserialize(params)
          @PassengerName = params['PassengerName']
          @ValidIdNumber = params['ValidIdNumber']
          @Endorsement = params['Endorsement']
          @NumberOfGPOrder = params['NumberOfGPOrder']
          @ElectronicInvoiceAirTransportReceiptNumber = params['ElectronicInvoiceAirTransportReceiptNumber']
          unless params['DetailInformationOfAirTicketTuple'].nil?
            @DetailInformationOfAirTicketTuple = []
            params['DetailInformationOfAirTicketTuple'].each do |i|
              detailinformationofairtickettuplelist_tmp = DetailInformationOfAirTicketTupleList.new
              detailinformationofairtickettuplelist_tmp.deserialize(i)
              @DetailInformationOfAirTicketTuple << detailinformationofairtickettuplelist_tmp
            end
          end
          @Fare = params['Fare']
          @FuelSurcharge = params['FuelSurcharge']
          @VatRate = params['VatRate']
          @VatTaxAmount = params['VatTaxAmount']
          @CivilAviationDevelopmentFund = params['CivilAviationDevelopmentFund']
          @OtherTaxes = params['OtherTaxes']
          @TotalAmount = params['TotalAmount']
          @ElectronicTicketNum = params['ElectronicTicketNum']
          @VerificationCode = params['VerificationCode']
          @PromptInformation = params['PromptInformation']
          @Insurance = params['Insurance']
          @AgentCode = params['AgentCode']
          @IssueParty = params['IssueParty']
          @IssueDate = params['IssueDate']
          @IssuingStatus = params['IssuingStatus']
          @MarkingOfDomesticOrInternational = params['MarkingOfDomesticOrInternational']
          @NameOfPurchaser = params['NameOfPurchaser']
          @NameOfSeller = params['NameOfSeller']
          @UnifiedSocialCreditCodeOfPurchaser = params['UnifiedSocialCreditCodeOfPurchaser']
        end
      end

      # 机票行程单
      class AirTransport < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Number: 电子客票号码
        # @type Number: String
        # @param CheckCode: 校验码
        # @type CheckCode: String
        # @param SerialNumber: 印刷序号
        # @type SerialNumber: String
        # @param Date: 开票日期
        # @type Date: String
        # @param AgentCode: 销售单位代号
        # @type AgentCode: String
        # @param AgentCodeFirst: 销售单位代号第一行
        # @type AgentCodeFirst: String
        # @param AgentCodeSecond: 销售单位代号第二行
        # @type AgentCodeSecond: String
        # @param UserName: 姓名
        # @type UserName: String
        # @param UserID: 身份证号
        # @type UserID: String
        # @param Issuer: 填开单位
        # @type Issuer: String
        # @param Fare: 票价
        # @type Fare: String
        # @param Tax: 合计税额
        # @type Tax: String
        # @param FuelSurcharge: 燃油附加费
        # @type FuelSurcharge: String
        # @param AirDevelopmentFund: 民航发展基金
        # @type AirDevelopmentFund: String
        # @param Insurance: 保险费
        # @type Insurance: String
        # @param Total: 合计金额（小写）
        # @type Total: String
        # @param Kind: 发票消费类型
        # @type Kind: String
        # @param DomesticInternationalTag: 国内国际标签
        # @type DomesticInternationalTag: String
        # @param DateStart: 客票生效日期
        # @type DateStart: String
        # @param DateEnd: 有效截止日期
        # @type DateEnd: String
        # @param Endorsement: 签注
        # @type Endorsement: String
        # @param QRCodeMark: 是否存在二维码（1：有，0：无）
        # @type QRCodeMark: Integer
        # @param FlightItems: 条目
        # @type FlightItems: Array
        # @param PromptInformation: 提示信息
        # @type PromptInformation: String
        # @param BuyerTaxID: 统一社会信用代码/纳税人识别号
        # @type BuyerTaxID: String
        # @param Buyer: 购买方名称
        # @type Buyer: String
        # @param ReceiptNumber: 发票号码
        # @type ReceiptNumber: String
        # @param InvoiceStatus: 开票状态
        # @type InvoiceStatus: String
        # @param TaxRate: 增值税税率
        # @type TaxRate: String
        # @param TaxAmount: 增值税税额
        # @type TaxAmount: String

        attr_accessor :Title, :Number, :CheckCode, :SerialNumber, :Date, :AgentCode, :AgentCodeFirst, :AgentCodeSecond, :UserName, :UserID, :Issuer, :Fare, :Tax, :FuelSurcharge, :AirDevelopmentFund, :Insurance, :Total, :Kind, :DomesticInternationalTag, :DateStart, :DateEnd, :Endorsement, :QRCodeMark, :FlightItems, :PromptInformation, :BuyerTaxID, :Buyer, :ReceiptNumber, :InvoiceStatus, :TaxRate, :TaxAmount

        def initialize(title=nil, number=nil, checkcode=nil, serialnumber=nil, date=nil, agentcode=nil, agentcodefirst=nil, agentcodesecond=nil, username=nil, userid=nil, issuer=nil, fare=nil, tax=nil, fuelsurcharge=nil, airdevelopmentfund=nil, insurance=nil, total=nil, kind=nil, domesticinternationaltag=nil, datestart=nil, dateend=nil, endorsement=nil, qrcodemark=nil, flightitems=nil, promptinformation=nil, buyertaxid=nil, buyer=nil, receiptnumber=nil, invoicestatus=nil, taxrate=nil, taxamount=nil)
          @Title = title
          @Number = number
          @CheckCode = checkcode
          @SerialNumber = serialnumber
          @Date = date
          @AgentCode = agentcode
          @AgentCodeFirst = agentcodefirst
          @AgentCodeSecond = agentcodesecond
          @UserName = username
          @UserID = userid
          @Issuer = issuer
          @Fare = fare
          @Tax = tax
          @FuelSurcharge = fuelsurcharge
          @AirDevelopmentFund = airdevelopmentfund
          @Insurance = insurance
          @Total = total
          @Kind = kind
          @DomesticInternationalTag = domesticinternationaltag
          @DateStart = datestart
          @DateEnd = dateend
          @Endorsement = endorsement
          @QRCodeMark = qrcodemark
          @FlightItems = flightitems
          @PromptInformation = promptinformation
          @BuyerTaxID = buyertaxid
          @Buyer = buyer
          @ReceiptNumber = receiptnumber
          @InvoiceStatus = invoicestatus
          @TaxRate = taxrate
          @TaxAmount = taxamount
        end

        def deserialize(params)
          @Title = params['Title']
          @Number = params['Number']
          @CheckCode = params['CheckCode']
          @SerialNumber = params['SerialNumber']
          @Date = params['Date']
          @AgentCode = params['AgentCode']
          @AgentCodeFirst = params['AgentCodeFirst']
          @AgentCodeSecond = params['AgentCodeSecond']
          @UserName = params['UserName']
          @UserID = params['UserID']
          @Issuer = params['Issuer']
          @Fare = params['Fare']
          @Tax = params['Tax']
          @FuelSurcharge = params['FuelSurcharge']
          @AirDevelopmentFund = params['AirDevelopmentFund']
          @Insurance = params['Insurance']
          @Total = params['Total']
          @Kind = params['Kind']
          @DomesticInternationalTag = params['DomesticInternationalTag']
          @DateStart = params['DateStart']
          @DateEnd = params['DateEnd']
          @Endorsement = params['Endorsement']
          @QRCodeMark = params['QRCodeMark']
          unless params['FlightItems'].nil?
            @FlightItems = []
            params['FlightItems'].each do |i|
              flightitem_tmp = FlightItem.new
              flightitem_tmp.deserialize(i)
              @FlightItems << flightitem_tmp
            end
          end
          @PromptInformation = params['PromptInformation']
          @BuyerTaxID = params['BuyerTaxID']
          @Buyer = params['Buyer']
          @ReceiptNumber = params['ReceiptNumber']
          @InvoiceStatus = params['InvoiceStatus']
          @TaxRate = params['TaxRate']
          @TaxAmount = params['TaxAmount']
        end
      end

      # 试题识别结果-答案元素内容
      class AnswerElement < TencentCloud::Common::AbstractModel
        # @param IsCorrect: <p>答案是否正确</p>
        # @type IsCorrect: Boolean
        # @param AnswerAnalysis: <p>【批改 API 专属特性】<br>当ModelType= yuanbao_correction_model，该字段返回空。通过ResultList. AnswerAnalysis返回题目维度答案解析<br>当ModelType= youtu_correction_model，返回答案维度答案解析</p>
        # @type AnswerAnalysis: String
        # @param RightAnswer: <p>返回正确答案内容。为提升速度算式批改场景默认不输出正确答案</p>
        # @type RightAnswer: String

        attr_accessor :IsCorrect, :AnswerAnalysis, :RightAnswer

        def initialize(iscorrect=nil, answeranalysis=nil, rightanswer=nil)
          @IsCorrect = iscorrect
          @AnswerAnalysis = answeranalysis
          @RightAnswer = rightanswer
        end

        def deserialize(params)
          @IsCorrect = params['IsCorrect']
          @AnswerAnalysis = params['AnswerAnalysis']
          @RightAnswer = params['RightAnswer']
        end
      end

      # 单题所有答案区域批改信息
      class AnswerInfo < TencentCloud::Common::AbstractModel
        # @param HandwriteInfo: 手写答案内容，比如选择题的手写的选项、填空题的手写内容
        # @type HandwriteInfo: String
        # @param IsCorrect: 答案是否正确
        # @type IsCorrect: Boolean
        # @param AnswerAnalysis: 答案分析结果
        # @type AnswerAnalysis: String
        # @param HandwriteInfoPositions: 答案区域的4个角点坐标, 是个长度为8的数组

        # [0,1,2,3,4,5,6,7]

        # (0,1) 左上角坐标
        # (2,3) 右上角坐标
        # (4,5) 右下角坐标
        # (6,7) 左下角坐标
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HandwriteInfoPositions: Array
        # @param RightAnswer: 返回正确答案内容

        # QuestionConfigMap配置了（“TrueAnswer”：1）才生效返回
        # @type RightAnswer: String
        # @param KnowledgePoints: 返回题目的知识点内容

        # QuestionConfigMap配置了（“KnowledgePoints”：1）才生效返回
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KnowledgePoints: Array

        attr_accessor :HandwriteInfo, :IsCorrect, :AnswerAnalysis, :HandwriteInfoPositions, :RightAnswer, :KnowledgePoints

        def initialize(handwriteinfo=nil, iscorrect=nil, answeranalysis=nil, handwriteinfopositions=nil, rightanswer=nil, knowledgepoints=nil)
          @HandwriteInfo = handwriteinfo
          @IsCorrect = iscorrect
          @AnswerAnalysis = answeranalysis
          @HandwriteInfoPositions = handwriteinfopositions
          @RightAnswer = rightanswer
          @KnowledgePoints = knowledgepoints
        end

        def deserialize(params)
          @HandwriteInfo = params['HandwriteInfo']
          @IsCorrect = params['IsCorrect']
          @AnswerAnalysis = params['AnswerAnalysis']
          @HandwriteInfoPositions = params['HandwriteInfoPositions']
          @RightAnswer = params['RightAnswer']
          @KnowledgePoints = params['KnowledgePoints']
        end
      end

      # ArithmeticOCR请求参数结构体
      class ArithmeticOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。
        # 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。
        # 支持的图片大小：所下载图片经Base64编码后不超过 7M。图片下载时间不超过 3 秒。
        # 图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。
        # 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。
        # 支持的图片大小：所下载图片经 Base64 编码后不超过 7M。图片下载时间不超过 3 秒。
        # 图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。
        # 非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param SupportHorizontalImage: 用于选择是否支持横屏拍摄。打开则支持横屏拍摄图片角度判断，角度信息在返回参数的angle中，默认值为true
        # @type SupportHorizontalImage: Boolean
        # @param RejectNonArithmeticPic: 是否拒绝非速算图，打开则拒绝非速算图(注：非速算图是指风景人物等明显不是速算图片的图片)，默认值为false
        # @type RejectNonArithmeticPic: Boolean
        # @param EnableDispRelatedVertical: 是否展开耦合算式中的竖式计算，默认值为false
        # @type EnableDispRelatedVertical: Boolean
        # @param EnableDispMidResult: 是否展示竖式算式的中间结果和格式控制字符，默认值为false
        # @type EnableDispMidResult: Boolean
        # @param EnablePdfRecognize: 是否开启pdf识别，默认值为true
        # @type EnablePdfRecognize: Boolean
        # @param PdfPageIndex: pdf页码，从0开始，默认为0
        # @type PdfPageIndex: Integer

        attr_accessor :ImageBase64, :ImageUrl, :SupportHorizontalImage, :RejectNonArithmeticPic, :EnableDispRelatedVertical, :EnableDispMidResult, :EnablePdfRecognize, :PdfPageIndex

        def initialize(imagebase64=nil, imageurl=nil, supporthorizontalimage=nil, rejectnonarithmeticpic=nil, enabledisprelatedvertical=nil, enabledispmidresult=nil, enablepdfrecognize=nil, pdfpageindex=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @SupportHorizontalImage = supporthorizontalimage
          @RejectNonArithmeticPic = rejectnonarithmeticpic
          @EnableDispRelatedVertical = enabledisprelatedvertical
          @EnableDispMidResult = enabledispmidresult
          @EnablePdfRecognize = enablepdfrecognize
          @PdfPageIndex = pdfpageindex
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @SupportHorizontalImage = params['SupportHorizontalImage']
          @RejectNonArithmeticPic = params['RejectNonArithmeticPic']
          @EnableDispRelatedVertical = params['EnableDispRelatedVertical']
          @EnableDispMidResult = params['EnableDispMidResult']
          @EnablePdfRecognize = params['EnablePdfRecognize']
          @PdfPageIndex = params['PdfPageIndex']
        end
      end

      # ArithmeticOCR返回参数结构体
      class ArithmeticOCRResponse < TencentCloud::Common::AbstractModel
        # @param TextDetections: 检测到的文本信息，具体内容请点击左侧链接。
        # @type TextDetections: Array
        # @param Angle: 图片横屏的角度(90度或270度)
        # @type Angle: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TextDetections, :Angle, :RequestId

        def initialize(textdetections=nil, angle=nil, requestid=nil)
          @TextDetections = textdetections
          @Angle = angle
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TextDetections'].nil?
            @TextDetections = []
            params['TextDetections'].each do |i|
              textarithmetic_tmp = TextArithmetic.new
              textarithmetic_tmp.deserialize(i)
              @TextDetections << textarithmetic_tmp
            end
          end
          @Angle = params['Angle']
          @RequestId = params['RequestId']
        end
      end

      # AuditMaterialAgent请求参数结构体
      class AuditMaterialAgentRequest < TencentCloud::Common::AbstractModel
        # @param AgentType: <p>资料审核Agent类型，不同类型包含不同的输入、输出参数，提供不同的审核能力。</p><p>枚举值：</p><ul><li>StorePicAudit： 商户照片审核</li></ul>
        # @type AgentType: String
        # @param ImageUrl: <p>图片的 Url 地址。要求图片经Base64编码后不超过 10M。</p>
        # @type ImageUrl: String
        # @param ImageBase64: <p>图片的 Base64 值。要求图片经Base64编码后不超过 10M。</p>
        # @type ImageBase64: String
        # @param NeedSceneType: <p>商户照片分类是否输出具体场景标签。注：开启后耗时会增加。 支持该入参的资料审核Agent类型：StorePicAudit</p>
        # @type NeedSceneType: Boolean
        # @param StoreInfoHint: <p>商户名称信息，辅助判断具体场景标签。注：仅SceneType配置为true时支持。  支持该出参的资料审核Agent类型：StorePicAudit</p>
        # @type StoreInfoHint: String
        # @param IgnoreWatermarkCategories: <p>水印提示排除类型，选择出参“水印提示”排除掉的水印类型，不传的话即代表任意水印都会提示。<br>PhoneCam：手机相机水印<br>WatermarkCam：水印相机水印</p>
        # @type IgnoreWatermarkCategories: Array

        attr_accessor :AgentType, :ImageUrl, :ImageBase64, :NeedSceneType, :StoreInfoHint, :IgnoreWatermarkCategories

        def initialize(agenttype=nil, imageurl=nil, imagebase64=nil, needscenetype=nil, storeinfohint=nil, ignorewatermarkcategories=nil)
          @AgentType = agenttype
          @ImageUrl = imageurl
          @ImageBase64 = imagebase64
          @NeedSceneType = needscenetype
          @StoreInfoHint = storeinfohint
          @IgnoreWatermarkCategories = ignorewatermarkcategories
        end

        def deserialize(params)
          @AgentType = params['AgentType']
          @ImageUrl = params['ImageUrl']
          @ImageBase64 = params['ImageBase64']
          @NeedSceneType = params['NeedSceneType']
          @StoreInfoHint = params['StoreInfoHint']
          @IgnoreWatermarkCategories = params['IgnoreWatermarkCategories']
        end
      end

      # AuditMaterialAgent返回参数结构体
      class AuditMaterialAgentResponse < TencentCloud::Common::AbstractModel
        # @param StoreLabel: <p>商户照片类型  支持该出参的资料审核Agent类型：StorePicAudit</p>
        # @type StoreLabel: Array
        # @param SceneType: <p>商户照片分类具体场景标签，输出3个最匹配的场景， 注：仅SceneType配置为true时支持。  支持该出参的资料审核Agent类型：StorePicAudit</p>
        # @type SceneType: String
        # @param StoreInfo: <p>商户门头名称  支持该出参的资料审核Agent类型：StorePicAudit</p>
        # @type StoreInfo: Array
        # @param Angle: <p>图片旋转角度（角度制），文本的水平方向为0°，顺时针为正，逆时针为负  支持该出参的资料审核Agent类型：StorePicAudit</p>
        # @type Angle: Float
        # @param Tamper: <p>区域篡改提示</p>
        # @type Tamper: :class:`Tencentcloud::Ocr.v20181119.models.SceneWarnInfo`
        # @param Synthesis: <p>AIGC合成提示</p>
        # @type Synthesis: :class:`Tencentcloud::Ocr.v20181119.models.SceneWarnInfo`
        # @param RemakeScreen: <p>屏幕翻拍提示</p>
        # @type RemakeScreen: :class:`Tencentcloud::Ocr.v20181119.models.SceneWarnInfo`
        # @param Screenshot: <p>截图提示</p>
        # @type Screenshot: :class:`Tencentcloud::Ocr.v20181119.models.SceneWarnInfo`
        # @param TextWatermark: <p>文字水印提示</p>
        # @type TextWatermark: :class:`Tencentcloud::Ocr.v20181119.models.SceneWarnInfo`
        # @param WatermarkContent: <p>水印内容，当未检测到文字水印时不返回，返回多组水印时以 | 分隔。</p>
        # @type WatermarkContent: String
        # @param Template: <p>模板图片提示</p>
        # @type Template: :class:`Tencentcloud::Ocr.v20181119.models.SceneWarnInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :StoreLabel, :SceneType, :StoreInfo, :Angle, :Tamper, :Synthesis, :RemakeScreen, :Screenshot, :TextWatermark, :WatermarkContent, :Template, :RequestId

        def initialize(storelabel=nil, scenetype=nil, storeinfo=nil, angle=nil, tamper=nil, synthesis=nil, remakescreen=nil, screenshot=nil, textwatermark=nil, watermarkcontent=nil, template=nil, requestid=nil)
          @StoreLabel = storelabel
          @SceneType = scenetype
          @StoreInfo = storeinfo
          @Angle = angle
          @Tamper = tamper
          @Synthesis = synthesis
          @RemakeScreen = remakescreen
          @Screenshot = screenshot
          @TextWatermark = textwatermark
          @WatermarkContent = watermarkcontent
          @Template = template
          @RequestId = requestid
        end

        def deserialize(params)
          @StoreLabel = params['StoreLabel']
          @SceneType = params['SceneType']
          unless params['StoreInfo'].nil?
            @StoreInfo = []
            params['StoreInfo'].each do |i|
              storeinfo_tmp = StoreInfo.new
              storeinfo_tmp.deserialize(i)
              @StoreInfo << storeinfo_tmp
            end
          end
          @Angle = params['Angle']
          unless params['Tamper'].nil?
            @Tamper = SceneWarnInfo.new
            @Tamper.deserialize(params['Tamper'])
          end
          unless params['Synthesis'].nil?
            @Synthesis = SceneWarnInfo.new
            @Synthesis.deserialize(params['Synthesis'])
          end
          unless params['RemakeScreen'].nil?
            @RemakeScreen = SceneWarnInfo.new
            @RemakeScreen.deserialize(params['RemakeScreen'])
          end
          unless params['Screenshot'].nil?
            @Screenshot = SceneWarnInfo.new
            @Screenshot.deserialize(params['Screenshot'])
          end
          unless params['TextWatermark'].nil?
            @TextWatermark = SceneWarnInfo.new
            @TextWatermark.deserialize(params['TextWatermark'])
          end
          @WatermarkContent = params['WatermarkContent']
          unless params['Template'].nil?
            @Template = SceneWarnInfo.new
            @Template.deserialize(params['Template'])
          end
          @RequestId = params['RequestId']
        end
      end

      # BankCardOCR请求参数结构体
      class BankCardOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。建议图片存储于腾讯云，可保障更高的下载速度和稳定性。
        # @type ImageUrl: String
        # @param RetBorderCutImage: 是否返回预处理（精确剪裁对齐）后的银行卡图片数据，默认false。
        # @type RetBorderCutImage: Boolean
        # @param RetCardNoImage: 是否返回卡号的切图图片数据，默认false。
        # @type RetCardNoImage: Boolean
        # @param EnableCopyCheck: 复印件检测开关，如果输入的图片是银行卡复印件图片则返回告警，默认false。
        # @type EnableCopyCheck: Boolean
        # @param EnableReshootCheck: 翻拍检测开关，如果输入的图片是银行卡翻拍图片则返回告警，默认false。
        # @type EnableReshootCheck: Boolean
        # @param EnableBorderCheck: 边框遮挡检测开关，如果输入的图片是银行卡边框被遮挡则返回告警，默认false。
        # @type EnableBorderCheck: Boolean
        # @param EnableQualityValue: 是否返回图片质量分数（图片质量分数是评价一个图片的模糊程度的标准），默认false。
        # @type EnableQualityValue: Boolean

        attr_accessor :ImageBase64, :ImageUrl, :RetBorderCutImage, :RetCardNoImage, :EnableCopyCheck, :EnableReshootCheck, :EnableBorderCheck, :EnableQualityValue

        def initialize(imagebase64=nil, imageurl=nil, retbordercutimage=nil, retcardnoimage=nil, enablecopycheck=nil, enablereshootcheck=nil, enablebordercheck=nil, enablequalityvalue=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @RetBorderCutImage = retbordercutimage
          @RetCardNoImage = retcardnoimage
          @EnableCopyCheck = enablecopycheck
          @EnableReshootCheck = enablereshootcheck
          @EnableBorderCheck = enablebordercheck
          @EnableQualityValue = enablequalityvalue
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @RetBorderCutImage = params['RetBorderCutImage']
          @RetCardNoImage = params['RetCardNoImage']
          @EnableCopyCheck = params['EnableCopyCheck']
          @EnableReshootCheck = params['EnableReshootCheck']
          @EnableBorderCheck = params['EnableBorderCheck']
          @EnableQualityValue = params['EnableQualityValue']
        end
      end

      # BankCardOCR返回参数结构体
      class BankCardOCRResponse < TencentCloud::Common::AbstractModel
        # @param CardNo: 卡号
        # @type CardNo: String
        # @param BankInfo: 银行信息
        # @type BankInfo: String
        # @param ValidDate: 有效期，格式如：07/2023
        # @type ValidDate: String
        # @param CardType: 卡类型
        # @type CardType: String
        # @param CardName: 卡名字
        # @type CardName: String
        # @param BorderCutImage: 切片图片数据
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BorderCutImage: String
        # @param CardNoImage: 卡号图片数据
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CardNoImage: String
        # @param WarningCode: WarningCode 告警码列表和释义：
        # -9110:银行卡日期无效;
        # -9111:银行卡边框不完整;
        # -9112:银行卡图片反光;
        # -9113:银行卡复印件;
        # -9114:银行卡翻拍件
        # （告警码可以同时存在多个）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WarningCode: Array
        # @param QualityValue: 图片质量分数，请求EnableQualityValue时返回（取值范围：0-100，分数越低越模糊，建议阈值≥50）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QualityValue: Integer
        # @param CardCategory: 卡类别， 如： 标准实体银行卡、电子银行卡信息截图
        # @type CardCategory: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CardNo, :BankInfo, :ValidDate, :CardType, :CardName, :BorderCutImage, :CardNoImage, :WarningCode, :QualityValue, :CardCategory, :RequestId

        def initialize(cardno=nil, bankinfo=nil, validdate=nil, cardtype=nil, cardname=nil, bordercutimage=nil, cardnoimage=nil, warningcode=nil, qualityvalue=nil, cardcategory=nil, requestid=nil)
          @CardNo = cardno
          @BankInfo = bankinfo
          @ValidDate = validdate
          @CardType = cardtype
          @CardName = cardname
          @BorderCutImage = bordercutimage
          @CardNoImage = cardnoimage
          @WarningCode = warningcode
          @QualityValue = qualityvalue
          @CardCategory = cardcategory
          @RequestId = requestid
        end

        def deserialize(params)
          @CardNo = params['CardNo']
          @BankInfo = params['BankInfo']
          @ValidDate = params['ValidDate']
          @CardType = params['CardType']
          @CardName = params['CardName']
          @BorderCutImage = params['BorderCutImage']
          @CardNoImage = params['CardNoImage']
          @WarningCode = params['WarningCode']
          @QualityValue = params['QualityValue']
          @CardCategory = params['CardCategory']
          @RequestId = params['RequestId']
        end
      end

      # 银行回单
      class BankSlip < TencentCloud::Common::AbstractModel
        # @param BankSlipInfos: 银行回单信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BankSlipInfos: Array
        # @param CommonBankSlipInfos: 银行回单信息常用字段
        # @type CommonBankSlipInfos: Array

        attr_accessor :BankSlipInfos, :CommonBankSlipInfos

        def initialize(bankslipinfos=nil, commonbankslipinfos=nil)
          @BankSlipInfos = bankslipinfos
          @CommonBankSlipInfos = commonbankslipinfos
        end

        def deserialize(params)
          unless params['BankSlipInfos'].nil?
            @BankSlipInfos = []
            params['BankSlipInfos'].each do |i|
              bankslipinfo_tmp = BankSlipInfo.new
              bankslipinfo_tmp.deserialize(i)
              @BankSlipInfos << bankslipinfo_tmp
            end
          end
          unless params['CommonBankSlipInfos'].nil?
            @CommonBankSlipInfos = []
            params['CommonBankSlipInfos'].each do |i|
              bankslipinfo_tmp = BankSlipInfo.new
              bankslipinfo_tmp.deserialize(i)
              @CommonBankSlipInfos << bankslipinfo_tmp
            end
          end
        end
      end

      # 银行回单识别出的字段
      class BankSlipInfo < TencentCloud::Common::AbstractModel
        # @param Name: 识别出的字段名称(关键字)，支持以下字段：
        # 付款开户行、收款开户行、付款账号、收款账号、回单类型、回单编号、币种、流水号、凭证号码、交易机构、交易金额、手续费、日期等字段信息。
        # @type Name: String
        # @param Value: 识别出的字段名称对应的值，也就是字段Name对应的字符串结果。
        # @type Value: String
        # @param Rect: 文本行在旋转纠正之后的图像中的像素坐标。
        # @type Rect: :class:`Tencentcloud::Ocr.v20181119.models.Rect`

        attr_accessor :Name, :Value, :Rect

        def initialize(name=nil, value=nil, rect=nil)
          @Name = name
          @Value = value
          @Rect = rect
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
          unless params['Rect'].nil?
            @Rect = Rect.new
            @Rect.deserialize(params['Rect'])
          end
        end
      end

      # BankSlipOCR请求参数结构体
      class BankSlipOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。要求图片经Base64编码后不超过 7M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。
        # 图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。要求图片经Base64编码后不超过 7M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。
        # 建议图片存储于腾讯云，可保障更高的下载速度和稳定性。
        # @type ImageUrl: String
        # @param IsPdf: 是否开启PDF识别，默认值为true，开启后可同时支持图片和PDF的识别。
        # @type IsPdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer

        attr_accessor :ImageBase64, :ImageUrl, :IsPdf, :PdfPageNumber

        def initialize(imagebase64=nil, imageurl=nil, ispdf=nil, pdfpagenumber=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
        end
      end

      # BankSlipOCR返回参数结构体
      class BankSlipOCRResponse < TencentCloud::Common::AbstractModel
        # @param BankSlipInfos: 银行回单识别结果，具体内容请点击左侧链接。
        # @type BankSlipInfos: Array
        # @param Angle: 图片旋转角度（角度制），文本的水平方向为0°，顺时针为正，逆时针为负。
        # @type Angle: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BankSlipInfos, :Angle, :RequestId

        def initialize(bankslipinfos=nil, angle=nil, requestid=nil)
          @BankSlipInfos = bankslipinfos
          @Angle = angle
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['BankSlipInfos'].nil?
            @BankSlipInfos = []
            params['BankSlipInfos'].each do |i|
              bankslipinfo_tmp = BankSlipInfo.new
              bankslipinfo_tmp.deserialize(i)
              @BankSlipInfos << bankslipinfo_tmp
            end
          end
          @Angle = params['Angle']
          @RequestId = params['RequestId']
        end
      end

      # BizLicenseOCR请求参数结构体
      class BizLicenseOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片的 Base64 值。<br>支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。<br>支持的图片大小：所下载图片经Base64编码后不超过 7M。图片下载时间不超过 3 秒。<br>图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片的 Url 地址。<br>支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。<br>支持的图片大小：所下载图片经 Base64 编码后不超过 7M。图片下载时间不超过 3 秒。<br>图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。<br>非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String
        # @param EnableCopyWarn: <p>是否返回告警码，默认为false</p>
        # @type EnableCopyWarn: Boolean
        # @param EnablePeriodComplete: <p>是否返回自动拼接的有效期，默认为true</p>
        # @type EnablePeriodComplete: Boolean
        # @param EnableBusinessCertificate: <p>是否支持营业类证件识别（包括营业执照和非营业执照的其他证件），默认为false</p>
        # @type EnableBusinessCertificate: Boolean

        attr_accessor :ImageBase64, :ImageUrl, :EnableCopyWarn, :EnablePeriodComplete, :EnableBusinessCertificate

        def initialize(imagebase64=nil, imageurl=nil, enablecopywarn=nil, enableperiodcomplete=nil, enablebusinesscertificate=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @EnableCopyWarn = enablecopywarn
          @EnablePeriodComplete = enableperiodcomplete
          @EnableBusinessCertificate = enablebusinesscertificate
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @EnableCopyWarn = params['EnableCopyWarn']
          @EnablePeriodComplete = params['EnablePeriodComplete']
          @EnableBusinessCertificate = params['EnableBusinessCertificate']
        end
      end

      # BizLicenseOCR返回参数结构体
      class BizLicenseOCRResponse < TencentCloud::Common::AbstractModel
        # @param RegNum: <p>统一社会信用代码（三合一之前为注册号）</p>
        # @type RegNum: String
        # @param Name: <p>公司名称</p>
        # @type Name: String
        # @param Capital: <p>注册资本</p>
        # @type Capital: String
        # @param Person: <p>法定代表人</p>
        # @type Person: String
        # @param Address: <p>地址</p>
        # @type Address: String
        # @param Business: <p>经营范围</p>
        # @type Business: String
        # @param Type: <p>主体类型</p>
        # @type Type: String
        # @param Period: <p>营业期限</p>
        # @type Period: String
        # @param ComposingForm: <p>组成形式</p>
        # @type ComposingForm: String
        # @param SetDate: <p>成立日期</p>
        # @type SetDate: String
        # @param RecognizeWarnCode: <p>Code 告警码列表和释义：<br>-9102 黑白复印件告警<br>-9104 翻拍件告警<br>-9108 经营范围识别异常告警（由于文字过小、模糊、反光、遮挡或明显倾斜等情况导致未能正常识别）</p>
        # @type RecognizeWarnCode: Array
        # @param RecognizeWarnMsg: <p>告警码说明：<br>WARN_COPY_CARD 黑白复印件告警<br>WARN_RESHOOT_CARD翻拍件告警<br>WARN_EARLY_STOP 经营范围识别异常告警</p>
        # @type RecognizeWarnMsg: Array
        # @param IsDuplication: <p>是否为副本。1为是，-1为不是。</p>
        # @type IsDuplication: Integer
        # @param RegistrationDate: <p>登记日期</p>
        # @type RegistrationDate: String
        # @param Angle: <p>图片旋转角度(角度制)，文本的水平方向为0度；顺时针为正，角度范围是0-360度</p>
        # @type Angle: Float
        # @param NationalEmblem: <p>是否有国徽。false为没有，true为有。</p>
        # @type NationalEmblem: Boolean
        # @param QRCode: <p>是否有二维码。false为没有，true为有。</p>
        # @type QRCode: Boolean
        # @param Seal: <p>是否有印章。false为没有，true为有。</p>
        # @type Seal: Boolean
        # @param Title: <p>标题</p>
        # @type Title: String
        # @param SerialNumber: <p>编号</p>
        # @type SerialNumber: String
        # @param RegistrationAuthority: <p>登记机关</p>
        # @type RegistrationAuthority: String
        # @param Electronic: <p>是否是电子营业执照。false为没有，true为有。</p>
        # @type Electronic: Boolean
        # @param BusinessCertificate: <p>非营业执照的营业类证件识别结果，将以结构化形式呈现。</p>
        # @type BusinessCertificate: Array
        # @param Important: <p>重要提示字段</p>
        # @type Important: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RegNum, :Name, :Capital, :Person, :Address, :Business, :Type, :Period, :ComposingForm, :SetDate, :RecognizeWarnCode, :RecognizeWarnMsg, :IsDuplication, :RegistrationDate, :Angle, :NationalEmblem, :QRCode, :Seal, :Title, :SerialNumber, :RegistrationAuthority, :Electronic, :BusinessCertificate, :Important, :RequestId

        def initialize(regnum=nil, name=nil, capital=nil, person=nil, address=nil, business=nil, type=nil, period=nil, composingform=nil, setdate=nil, recognizewarncode=nil, recognizewarnmsg=nil, isduplication=nil, registrationdate=nil, angle=nil, nationalemblem=nil, qrcode=nil, seal=nil, title=nil, serialnumber=nil, registrationauthority=nil, electronic=nil, businesscertificate=nil, important=nil, requestid=nil)
          @RegNum = regnum
          @Name = name
          @Capital = capital
          @Person = person
          @Address = address
          @Business = business
          @Type = type
          @Period = period
          @ComposingForm = composingform
          @SetDate = setdate
          @RecognizeWarnCode = recognizewarncode
          @RecognizeWarnMsg = recognizewarnmsg
          @IsDuplication = isduplication
          @RegistrationDate = registrationdate
          @Angle = angle
          @NationalEmblem = nationalemblem
          @QRCode = qrcode
          @Seal = seal
          @Title = title
          @SerialNumber = serialnumber
          @RegistrationAuthority = registrationauthority
          @Electronic = electronic
          @BusinessCertificate = businesscertificate
          @Important = important
          @RequestId = requestid
        end

        def deserialize(params)
          @RegNum = params['RegNum']
          @Name = params['Name']
          @Capital = params['Capital']
          @Person = params['Person']
          @Address = params['Address']
          @Business = params['Business']
          @Type = params['Type']
          @Period = params['Period']
          @ComposingForm = params['ComposingForm']
          @SetDate = params['SetDate']
          @RecognizeWarnCode = params['RecognizeWarnCode']
          @RecognizeWarnMsg = params['RecognizeWarnMsg']
          @IsDuplication = params['IsDuplication']
          @RegistrationDate = params['RegistrationDate']
          @Angle = params['Angle']
          @NationalEmblem = params['NationalEmblem']
          @QRCode = params['QRCode']
          @Seal = params['Seal']
          @Title = params['Title']
          @SerialNumber = params['SerialNumber']
          @RegistrationAuthority = params['RegistrationAuthority']
          @Electronic = params['Electronic']
          unless params['BusinessCertificate'].nil?
            @BusinessCertificate = []
            params['BusinessCertificate'].each do |i|
              businesscertificateinfo_tmp = BusinessCertificateInfo.new
              businesscertificateinfo_tmp.deserialize(i)
              @BusinessCertificate << businesscertificateinfo_tmp
            end
          end
          @Important = params['Important']
          @RequestId = params['RequestId']
        end
      end

      # 汽车票
      class BusInvoice < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param QRCodeMark: 是否存在二维码（1：有，0：无）
        # @type QRCodeMark: Integer
        # @param Number: 发票号码
        # @type Number: String
        # @param Code: 发票代码
        # @type Code: String
        # @param Date: 开票日期
        # @type Date: String
        # @param TimeGetOn: 乘车时间
        # @type TimeGetOn: String
        # @param DateGetOn: 乘车日期
        # @type DateGetOn: String
        # @param StationGetOn: 出发车站
        # @type StationGetOn: String
        # @param StationGetOff: 到达车站
        # @type StationGetOff: String
        # @param Total: 票价
        # @type Total: String
        # @param UserName: 姓名
        # @type UserName: String
        # @param Kind: 消费类型
        # @type Kind: String
        # @param UserID: 身份证号
        # @type UserID: String
        # @param Province: 省
        # @type Province: String
        # @param City: 市
        # @type City: String
        # @param PlaceGetOn: 乘车地点
        # @type PlaceGetOn: String
        # @param GateNumber: 检票口
        # @type GateNumber: String
        # @param TicketType: 客票类型
        # @type TicketType: String
        # @param VehicleType: 车型
        # @type VehicleType: String
        # @param SeatNumber: 座位号
        # @type SeatNumber: String
        # @param TrainNumber: 车次
        # @type TrainNumber: String

        attr_accessor :Title, :QRCodeMark, :Number, :Code, :Date, :TimeGetOn, :DateGetOn, :StationGetOn, :StationGetOff, :Total, :UserName, :Kind, :UserID, :Province, :City, :PlaceGetOn, :GateNumber, :TicketType, :VehicleType, :SeatNumber, :TrainNumber

        def initialize(title=nil, qrcodemark=nil, number=nil, code=nil, date=nil, timegeton=nil, dategeton=nil, stationgeton=nil, stationgetoff=nil, total=nil, username=nil, kind=nil, userid=nil, province=nil, city=nil, placegeton=nil, gatenumber=nil, tickettype=nil, vehicletype=nil, seatnumber=nil, trainnumber=nil)
          @Title = title
          @QRCodeMark = qrcodemark
          @Number = number
          @Code = code
          @Date = date
          @TimeGetOn = timegeton
          @DateGetOn = dategeton
          @StationGetOn = stationgeton
          @StationGetOff = stationgetoff
          @Total = total
          @UserName = username
          @Kind = kind
          @UserID = userid
          @Province = province
          @City = city
          @PlaceGetOn = placegeton
          @GateNumber = gatenumber
          @TicketType = tickettype
          @VehicleType = vehicletype
          @SeatNumber = seatnumber
          @TrainNumber = trainnumber
        end

        def deserialize(params)
          @Title = params['Title']
          @QRCodeMark = params['QRCodeMark']
          @Number = params['Number']
          @Code = params['Code']
          @Date = params['Date']
          @TimeGetOn = params['TimeGetOn']
          @DateGetOn = params['DateGetOn']
          @StationGetOn = params['StationGetOn']
          @StationGetOff = params['StationGetOff']
          @Total = params['Total']
          @UserName = params['UserName']
          @Kind = params['Kind']
          @UserID = params['UserID']
          @Province = params['Province']
          @City = params['City']
          @PlaceGetOn = params['PlaceGetOn']
          @GateNumber = params['GateNumber']
          @TicketType = params['TicketType']
          @VehicleType = params['VehicleType']
          @SeatNumber = params['SeatNumber']
          @TrainNumber = params['TrainNumber']
        end
      end

      # 名片识别结果
      class BusinessCardInfo < TencentCloud::Common::AbstractModel
        # @param Name: 识别出的字段名称（关键字，可能重复，比如多个手机），能识别的字段名为：
        # 姓名、英文姓名、英文地址、公司、英文公司、职位、英文职位、部门、英文部门、手机、电话、传真、社交账号、QQ、MSN、微信、微博、邮箱、邮编、网址、公司账号、其他。
        # @type Name: String
        # @param Value: 识别出的字段名称对应的值，也就是字段name对应的字符串结果。
        # @type Value: String
        # @param ItemCoord: 文本行在旋转纠正之后的图像中的像素坐标，表示为（左上角x, 左上角y，宽width，高height）
        # @type ItemCoord: :class:`Tencentcloud::Ocr.v20181119.models.ItemCoord`

        attr_accessor :Name, :Value, :ItemCoord

        def initialize(name=nil, value=nil, itemcoord=nil)
          @Name = name
          @Value = value
          @ItemCoord = itemcoord
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
          unless params['ItemCoord'].nil?
            @ItemCoord = ItemCoord.new
            @ItemCoord.deserialize(params['ItemCoord'])
          end
        end
      end

      # BusinessCardOCR请求参数结构体
      class BusinessCardOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。
        # 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。
        # 支持的图片大小：所下载图片经Base64编码后不超过 7M。图片下载时间不超过 3 秒。
        # 图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。
        # 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。
        # 支持的图片大小：所下载图片经 Base64 编码后不超过 7M。图片下载时间不超过 3 秒。
        # 图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。
        # 非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param Config: 可选字段，根据需要选择是否请求对应字段。
        # 目前支持的字段为：
        # RetImageType-“PROPROCESS” 图像预处理，string 类型。
        # 图像预处理功能为，检测图片倾斜的角度，将原本倾斜的图片围绕中心点转正，最终输出一张正的名片抠图。

        # SDK 设置方式参考：
        # Config = Json.stringify({"RetImageType":"PROPROCESS"})
        # API 3.0 Explorer 设置方式参考：
        # Config = {"RetImageType":"PROPROCESS"}
        # @type Config: String

        attr_accessor :ImageBase64, :ImageUrl, :Config

        def initialize(imagebase64=nil, imageurl=nil, config=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @Config = config
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @Config = params['Config']
        end
      end

      # BusinessCardOCR返回参数结构体
      class BusinessCardOCRResponse < TencentCloud::Common::AbstractModel
        # @param BusinessCardInfos: 名片识别结果，具体内容请点击左侧链接。
        # @type BusinessCardInfos: Array
        # @param RetImageBase64: 返回图像预处理后的图片，图像预处理未开启时返回内容为空。
        # @type RetImageBase64: String
        # @param Angle: 图片旋转角度（角度制），文本的水平方向为0°；顺时针为正，逆时针为负。点击查看<a href="https://cloud.tencent.com/document/product/866/45139">如何纠正倾斜文本</a>
        # @type Angle: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BusinessCardInfos, :RetImageBase64, :Angle, :RequestId

        def initialize(businesscardinfos=nil, retimagebase64=nil, angle=nil, requestid=nil)
          @BusinessCardInfos = businesscardinfos
          @RetImageBase64 = retimagebase64
          @Angle = angle
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['BusinessCardInfos'].nil?
            @BusinessCardInfos = []
            params['BusinessCardInfos'].each do |i|
              businesscardinfo_tmp = BusinessCardInfo.new
              businesscardinfo_tmp.deserialize(i)
              @BusinessCardInfos << businesscardinfo_tmp
            end
          end
          @RetImageBase64 = params['RetImageBase64']
          @Angle = params['Angle']
          @RequestId = params['RequestId']
        end
      end

      # 非营业执照的营业类证件识别结果，将以结构化形式呈现。
      class BusinessCertificateInfo < TencentCloud::Common::AbstractModel
        # @param Name: 识别出的名称
        # @type Name: String
        # @param Value: 识别出的字段名称对应的值
        # @type Value: String
        # @param Rect: 坐标
        # @type Rect: :class:`Tencentcloud::Ocr.v20181119.models.Rect`

        attr_accessor :Name, :Value, :Rect

        def initialize(name=nil, value=nil, rect=nil)
          @Name = name
          @Value = value
          @Rect = rect
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
          unless params['Rect'].nil?
            @Rect = Rect.new
            @Rect.deserialize(params['Rect'])
          end
        end
      end

      # 候选字符集(包含候选字Character以及置信度Confidence)
      class CandWord < TencentCloud::Common::AbstractModel
        # @param CandWords: 候选字符集的单词信息（包括单词Character和单词置信度confidence）
        # @type CandWords: Array

        attr_accessor :CandWords

        def initialize(candwords=nil)
          @CandWords = candwords
        end

        def deserialize(params)
          unless params['CandWords'].nil?
            @CandWords = []
            params['CandWords'].each do |i|
              words_tmp = Words.new
              words_tmp.deserialize(i)
              @CandWords << words_tmp
            end
          end
        end
      end

      # 购车发票识别结果
      class CarInvoiceInfo < TencentCloud::Common::AbstractModel
        # @param Name: 识别出的字段名称(关键字)，支持以下字段：
        # 发票代码、 机打代码、 发票号码、 发动机号码、 合格证号、 机打号码、 价税合计(小写)、 销货单位名称、 身份证号码/组织机构代码、 购买方名称、 销售方纳税人识别号、 购买方纳税人识别号、主管税务机关、 主管税务机关代码、 开票日期、 不含税价(小写)、 吨位、增值税税率或征收率、 车辆识别代号/车架号码、 增值税税额、 厂牌型号、 省、 市、 发票消费类型、 销售方电话、 销售方账号、 产地、 进口证明书号、 车辆类型、 机器编号、备注、开票人、限乘人数、商检单号、销售方地址、销售方开户银行、价税合计、发票类型。
        # @type Name: String
        # @param Value: 识别出的字段名称对应的值，也就是字段name对应的字符串结果。
        # @type Value: String
        # @param Rect: 字段在旋转纠正之后的图像中的像素坐标。
        # @type Rect: :class:`Tencentcloud::Ocr.v20181119.models.Rect`
        # @param Polygon: 字段在原图中的四点坐标。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Polygon: :class:`Tencentcloud::Ocr.v20181119.models.Polygon`

        attr_accessor :Name, :Value, :Rect, :Polygon

        def initialize(name=nil, value=nil, rect=nil, polygon=nil)
          @Name = name
          @Value = value
          @Rect = rect
          @Polygon = polygon
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
          unless params['Rect'].nil?
            @Rect = Rect.new
            @Rect.deserialize(params['Rect'])
          end
          unless params['Polygon'].nil?
            @Polygon = Polygon.new
            @Polygon.deserialize(params['Polygon'])
          end
        end
      end

      # CarInvoiceOCR请求参数结构体
      class CarInvoiceOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param IsPdf: 是否开启PDF识别，默认值为true，开启后可同时支持图片和PDF的识别。
        # @type IsPdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer

        attr_accessor :ImageBase64, :ImageUrl, :IsPdf, :PdfPageNumber

        def initialize(imagebase64=nil, imageurl=nil, ispdf=nil, pdfpagenumber=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
        end
      end

      # CarInvoiceOCR返回参数结构体
      class CarInvoiceOCRResponse < TencentCloud::Common::AbstractModel
        # @param CarInvoiceInfos: 购车发票识别结果，具体内容请点击左侧链接。
        # @type CarInvoiceInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CarInvoiceInfos, :RequestId

        def initialize(carinvoiceinfos=nil, requestid=nil)
          @CarInvoiceInfos = carinvoiceinfos
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CarInvoiceInfos'].nil?
            @CarInvoiceInfos = []
            params['CarInvoiceInfos'].each do |i|
              carinvoiceinfo_tmp = CarInvoiceInfo.new
              carinvoiceinfo_tmp.deserialize(i)
              @CarInvoiceInfos << carinvoiceinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 卡证告警信息返回
      class CardWarnInfo < TencentCloud::Common::AbstractModel
        # @param BorderCheck: <p>证件边缘是否完整<br>0：正常<br>1：边缘不完整</p>
        # @type BorderCheck: Integer
        # @param OcclusionCheck: <p>证件是否被遮挡<br>0：正常<br>1：有遮挡</p>
        # @type OcclusionCheck: Integer
        # @param CopyCheck: <p>是否复印<br>0:正常<br>1:复印件</p>
        # @type CopyCheck: Integer
        # @param ReshootCheck: <p>是否屏幕翻拍<br>0:正常<br>1:翻拍</p>
        # @type ReshootCheck: Integer
        # @param PSCheck: <p>证件是否有PS<br>0：正常<br>1：有PS</p>
        # @type PSCheck: Integer
        # @param BlurCheck: <p>是否模糊：<br>0:正常<br>1:模糊</p>
        # @type BlurCheck: Integer
        # @param BlurScore: <p>模糊分数， 范围：0.0-1.0，分数越高越模糊，建议阈值为0.5</p>
        # @type BlurScore: Float
        # @param ElectronCheck: <p>是否电子身份证<br>0：否<br>1：是电子身份证</p>
        # @type ElectronCheck: Integer
        # @param ReflectCheck: <p>是否存在反光</p><p>枚举值：</p><ul><li>0： 正常</li><li>1： 反光</li></ul><p>默认值：0</p>
        # @type ReflectCheck: Integer

        attr_accessor :BorderCheck, :OcclusionCheck, :CopyCheck, :ReshootCheck, :PSCheck, :BlurCheck, :BlurScore, :ElectronCheck, :ReflectCheck

        def initialize(bordercheck=nil, occlusioncheck=nil, copycheck=nil, reshootcheck=nil, pscheck=nil, blurcheck=nil, blurscore=nil, electroncheck=nil, reflectcheck=nil)
          @BorderCheck = bordercheck
          @OcclusionCheck = occlusioncheck
          @CopyCheck = copycheck
          @ReshootCheck = reshootcheck
          @PSCheck = pscheck
          @BlurCheck = blurcheck
          @BlurScore = blurscore
          @ElectronCheck = electroncheck
          @ReflectCheck = reflectcheck
        end

        def deserialize(params)
          @BorderCheck = params['BorderCheck']
          @OcclusionCheck = params['OcclusionCheck']
          @CopyCheck = params['CopyCheck']
          @ReshootCheck = params['ReshootCheck']
          @PSCheck = params['PSCheck']
          @BlurCheck = params['BlurCheck']
          @BlurScore = params['BlurScore']
          @ElectronCheck = params['ElectronCheck']
          @ReflectCheck = params['ReflectCheck']
        end
      end

      # 单元格识别结果
      class CellContent < TencentCloud::Common::AbstractModel
        # @param ParagNo: 段落编号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParagNo: Integer
        # @param WordSize: 字体大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WordSize: Integer

        attr_accessor :ParagNo, :WordSize

        def initialize(paragno=nil, wordsize=nil)
          @ParagNo = paragno
          @WordSize = wordsize
        end

        def deserialize(params)
          @ParagNo = params['ParagNo']
          @WordSize = params['WordSize']
        end
      end

      # ChatMultimodalOCR请求参数结构体
      class ChatMultimodalOCRRequest < TencentCloud::Common::AbstractModel
        # @param Model: <p>模型名称，当前仅支持 youtu-vl-ocr。</p>
        # @type Model: String
        # @param Messages: <p>对话消息数组。至少包含一条 Role=user 的消息，且 user 消息中必须包含一张图片（通过 Contents 中 Type=image_url 的元素传入）。</p>
        # @type Messages: Array
        # @param Stream: <p>是否以流式 SSE 返回。</p><p>- false（默认）：同步返回 JSON；</p><p>- true：返回 text/event-stream 流，服务端每 15 秒发送一次心跳帧，核心计算完成后一次性下发结果帧与终止帧。</p><p>当 OCR 整链路耗时可能超过云网关同步超时（30 秒）时建议开启。</p>
        # @type Stream: Boolean
        # @param Temperature: <p>采样温度，可选，默认 0。</p>
        # @type Temperature: Float
        # @param MaxTokens: <p>最大输出 Token 数，可选，默认 4096。</p>
        # @type MaxTokens: Integer

        attr_accessor :Model, :Messages, :Stream, :Temperature, :MaxTokens

        def initialize(model=nil, messages=nil, stream=nil, temperature=nil, maxtokens=nil)
          @Model = model
          @Messages = messages
          @Stream = stream
          @Temperature = temperature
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
          @Stream = params['Stream']
          @Temperature = params['Temperature']
          @MaxTokens = params['MaxTokens']
        end
      end

      # ChatMultimodalOCR返回参数结构体
      class ChatMultimodalOCRResponse < TencentCloud::Common::AbstractModel
        # @param Created: <p>响应生成时间，Unix 秒级时间戳。</p>
        # @type Created: Integer
        # @param Id: <p>响应 ID，与 RequestId 一致。</p>
        # @type Id: String
        # @param Model: <p>实际使用的模型名称。</p>
        # @type Model: String
        # @param Choices: <p>推理结果列表。当前固定返回 1 条。</p>
        # @type Choices: Array
        # @param Usage: <p>Token 使用统计，用于计费对账。</p>
        # @type Usage: :class:`Tencentcloud::Ocr.v20181119.models.Usage`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。本接口为流式响应接口，当请求成功时，RequestId 会被放在 HTTP 响应的 Header "X-TC-RequestId" 中。
        # @type RequestId: String

        attr_accessor :Created, :Id, :Model, :Choices, :Usage, :RequestId

        def initialize(created=nil, id=nil, model=nil, choices=nil, usage=nil, requestid=nil)
          @Created = created
          @Id = id
          @Model = model
          @Choices = choices
          @Usage = usage
          @RequestId = requestid
        end

        def deserialize(params)
          @Created = params['Created']
          @Id = params['Id']
          @Model = params['Model']
          unless params['Choices'].nil?
            @Choices = []
            params['Choices'].each do |i|
              choice_tmp = Choice.new
              choice_tmp.deserialize(i)
              @Choices << choice_tmp
            end
          end
          unless params['Usage'].nil?
            @Usage = Usage.new
            @Usage.deserialize(params['Usage'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 单条推理结果
      class Choice < TencentCloud::Common::AbstractModel
        # @param Index: <p>结果序号，从 0 开始。</p>
        # @type Index: Integer
        # @param FinishReason: <p>结束原因，正常完成时为 stop。</p>
        # @type FinishReason: String
        # @param Message: <p>完整结果消息，同步模式返回。Content 字段为 OCRContent 的 JSON 字符串，客户端需要再做一次 JSON 反序列化。</p>
        # @type Message: :class:`Tencentcloud::Ocr.v20181119.models.ChoiceMessage`

        attr_accessor :Index, :FinishReason, :Message

        def initialize(index=nil, finishreason=nil, message=nil)
          @Index = index
          @FinishReason = finishreason
          @Message = message
        end

        def deserialize(params)
          @Index = params['Index']
          @FinishReason = params['FinishReason']
          unless params['Message'].nil?
            @Message = ChoiceMessage.new
            @Message.deserialize(params['Message'])
          end
        end
      end

      # 推理结果消息
      class ChoiceMessage < TencentCloud::Common::AbstractModel
        # @param Role: <p>固定为 assistant。</p>
        # @type Role: String
        # @param Content: <p>OCRContent 的 JSON 字符串。顶层字段 type 为 general / structured / parsing / deepthink 之一，对应填充 lines / fields / document / answer 字段。详见响应参数示例。</p>
        # @type Content: String

        attr_accessor :Role, :Content

        def initialize(role=nil, content=nil)
          @Role = role
          @Content = content
        end

        def deserialize(params)
          @Role = params['Role']
          @Content = params['Content']
        end
      end

      # 卡证智能分类结果
      class ClassifyDetectInfo < TencentCloud::Common::AbstractModel
        # @param Name: 分类名称，包括：身份证、护照、名片、银行卡、行驶证、驾驶证、港澳台通行证、户口本、港澳台来往内地通行证、港澳台居住证、不动产证、营业执照
        # @type Name: String
        # @param Type: 分类类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Rect: 位置坐标
        # @type Rect: :class:`Tencentcloud::Ocr.v20181119.models.Rect`

        attr_accessor :Name, :Type, :Rect

        def initialize(name=nil, type=nil, rect=nil)
          @Name = name
          @Type = type
          @Rect = rect
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          unless params['Rect'].nil?
            @Rect = Rect.new
            @Rect.deserialize(params['Rect'])
          end
        end
      end

      # ClassifyDetectOCR请求参数结构体
      class ClassifyDetectOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String
        # @param DiscernType: <p>可以指定要识别的票证类型,指定后不出现在此列表的票证将不返回类型。不指定时默认返回所有支持类别票证的识别信息。</p><p>以下是当前支持的类型：<br>IDCardFront: 身份证正面识别<br>IDCardBack: 身份证背面识别<br>Passport: 护照<br>BusinessCard: 名片识别<br>BankCard: 银行卡识别<br>VehicleLicenseFront: 行驶证主页识别<br>VehicleLicenseBack: 行驶证副页识别<br>DriverLicenseFront: 驾驶证主页识别<br>DriverLicenseBack: 驾驶证副页识别<br>PermitFront: 港澳台通行证正面<br>ResidenceBooklet: 户口本资料页<br>MainlandPermitFront: 港澳台来往内地通行证正面<br>HmtResidentPermitFront: 港澳台居住证正面<br>HmtResidentPermitBack: 港澳台居住证背面<br>EstateCert: 不动产证<br>BizLicense: 营业执照<br>ForeignPermanentResidentFront: 外国人永居证正面识别<br>ForeignPermanentResidentBack: 外国人永居证背面识别<br>RoadTransportQualificationCert: 道路运输从业资格证识别<br>RoadTransportPermit: 道路运输证识别<br>BirthCert 出生证明<br>MarriageCert 结婚证</p>
        # @type DiscernType: Array

        attr_accessor :ImageBase64, :ImageUrl, :DiscernType

        def initialize(imagebase64=nil, imageurl=nil, discerntype=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @DiscernType = discerntype
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @DiscernType = params['DiscernType']
        end
      end

      # ClassifyDetectOCR返回参数结构体
      class ClassifyDetectOCRResponse < TencentCloud::Common::AbstractModel
        # @param ClassifyDetectInfos: <p>智能卡证分类结果。当图片类型不支持分类识别或者识别出的类型不在请求参数DiscernType指定的范围内时，返回结果中的Type字段将为空字符串，Name字段将返回&quot;其它&quot;</p>
        # @type ClassifyDetectInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ClassifyDetectInfos, :RequestId

        def initialize(classifydetectinfos=nil, requestid=nil)
          @ClassifyDetectInfos = classifydetectinfos
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ClassifyDetectInfos'].nil?
            @ClassifyDetectInfos = []
            params['ClassifyDetectInfos'].each do |i|
              classifydetectinfo_tmp = ClassifyDetectInfo.new
              classifydetectinfo_tmp.deserialize(i)
              @ClassifyDetectInfos << classifydetectinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # ClassifyStoreName请求参数结构体
      class ClassifyStoreNameRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。支持的图片像素：需介于20-10000px之间。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。支持的图片像素：需介于20-10000px之间。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String
        # @param SceneType: <p>是否输出具体场景标签。注：开启后耗时会增加。</p>
        # @type SceneType: Boolean
        # @param StoreInfo: <p>输入商户名称，辅助判断具体场景标签。注：仅SceneType配置为true时支持。</p>
        # @type StoreInfo: String

        attr_accessor :ImageBase64, :ImageUrl, :SceneType, :StoreInfo

        def initialize(imagebase64=nil, imageurl=nil, scenetype=nil, storeinfo=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @SceneType = scenetype
          @StoreInfo = storeinfo
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @SceneType = params['SceneType']
          @StoreInfo = params['StoreInfo']
        end
      end

      # ClassifyStoreName返回参数结构体
      class ClassifyStoreNameResponse < TencentCloud::Common::AbstractModel
        # @param StoreLabel: <p>门头照标签</p>
        # @type StoreLabel: Array
        # @param SceneType: <p>具体场景标签，输出3个最匹配的场景， 注：仅SceneType配置为true时支持。</p>
        # @type SceneType: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :StoreLabel, :SceneType, :RequestId

        def initialize(storelabel=nil, scenetype=nil, requestid=nil)
          @StoreLabel = storelabel
          @SceneType = scenetype
          @RequestId = requestid
        end

        def deserialize(params)
          @StoreLabel = params['StoreLabel']
          @SceneType = params['SceneType']
          @RequestId = params['RequestId']
        end
      end

      # 支持模版的单个属性配置
      class ConfigAdvanced < TencentCloud::Common::AbstractModel
        # @param Scene: 模版的单个属性配置
        # @type Scene: String

        attr_accessor :Scene

        def initialize(scene=nil)
          @Scene = scene
        end

        def deserialize(params)
          @Scene = params['Scene']
        end
      end

      # 卡证字段信息返回值
      class ContentInfo < TencentCloud::Common::AbstractModel
        # @param Content: 字段内容
        # @type Content: String
        # @param Confidence: 结果置信度
        # @type Confidence: Integer
        # @param IsInComplete: 字段是否不完整（value内容）
        # 0 字段正常
        # 1 字段不完整
        # @type IsInComplete: Integer
        # @param IsReflect: 字段反光（value内容）
        # 0 字段正常
        # 1 字段有反光
        # @type IsReflect: Integer
        # @param IsKeyInComplete: 字段是否不完整（key内容）
        # 0 字段正常
        # 1 字段不完整
        # @type IsKeyInComplete: Integer
        # @param IsKeyReflect: 字段反光（key内容）
        # 0 字段正常
        # 1 字段有反光
        # @type IsKeyReflect: Integer

        attr_accessor :Content, :Confidence, :IsInComplete, :IsReflect, :IsKeyInComplete, :IsKeyReflect

        def initialize(content=nil, confidence=nil, isincomplete=nil, isreflect=nil, iskeyincomplete=nil, iskeyreflect=nil)
          @Content = content
          @Confidence = confidence
          @IsInComplete = isincomplete
          @IsReflect = isreflect
          @IsKeyInComplete = iskeyincomplete
          @IsKeyReflect = iskeyreflect
        end

        def deserialize(params)
          @Content = params['Content']
          @Confidence = params['Confidence']
          @IsInComplete = params['IsInComplete']
          @IsReflect = params['IsReflect']
          @IsKeyInComplete = params['IsKeyInComplete']
          @IsKeyReflect = params['IsKeyReflect']
        end
      end

      # 坐标
      class Coord < TencentCloud::Common::AbstractModel
        # @param X: <p>横坐标。</p>
        # @type X: Integer
        # @param Y: <p>纵坐标。</p>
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

      # 坐标数组
      class CoordList < TencentCloud::Common::AbstractModel
        # @param TopLeft: <p>左上角坐标。</p>
        # @type TopLeft: :class:`Tencentcloud::Ocr.v20181119.models.Coord`
        # @param TopRight: <p>右上角坐标。</p>
        # @type TopRight: :class:`Tencentcloud::Ocr.v20181119.models.Coord`
        # @param BottomLeft: <p>左下角坐标。</p>
        # @type BottomLeft: :class:`Tencentcloud::Ocr.v20181119.models.Coord`
        # @param BottomRight: <p>右下角坐标。</p>
        # @type BottomRight: :class:`Tencentcloud::Ocr.v20181119.models.Coord`

        attr_accessor :TopLeft, :TopRight, :BottomLeft, :BottomRight

        def initialize(topleft=nil, topright=nil, bottomleft=nil, bottomright=nil)
          @TopLeft = topleft
          @TopRight = topright
          @BottomLeft = bottomleft
          @BottomRight = bottomright
        end

        def deserialize(params)
          unless params['TopLeft'].nil?
            @TopLeft = Coord.new
            @TopLeft.deserialize(params['TopLeft'])
          end
          unless params['TopRight'].nil?
            @TopRight = Coord.new
            @TopRight.deserialize(params['TopRight'])
          end
          unless params['BottomLeft'].nil?
            @BottomLeft = Coord.new
            @BottomLeft.deserialize(params['BottomLeft'])
          end
          unless params['BottomRight'].nil?
            @BottomRight = Coord.new
            @BottomRight.deserialize(params['BottomRight'])
          end
        end
      end

      # CropEnhanceImageOCR请求参数结构体
      class CropEnhanceImageOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片/PDF的 Base64 值。要求Base64不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片/PDF的 Url 地址。要求图片经Base64编码后不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String
        # @param PdfPageNumber: <p>需要识别的PDF页面的对应页码，仅支持PDF单页识别，默认值为1。</p>
        # @type PdfPageNumber: Integer
        # @param Crop: <p>0表示关闭切边<br>1表示开启切边，默认为1</p>
        # @type Crop: Integer
        # @param Deskew: <p>0表示关闭弯曲矫正<br>1表示开启弯曲矫正，默认为1</p>
        # @type Deskew: Integer
        # @param OnlyPosition: <p>0表示返回处理后的图和坐标，默认为0<br>1表示只返回坐标，不返回图片</p>
        # @type OnlyPosition: Integer
        # @param EnhanceType: <p>默认-1</p><ul><li>-1 不处理增强</li><li>1 增亮</li><li>2 增强并锐化</li><li>3 黑白</li><li>4 灰度</li><li>5 去阴影增强</li><li>6 点阵图</li></ul>
        # @type EnhanceType: Integer
        # @param AdjustOrientation: <p>0表示不矫正图像方向，默认为0  1表示矫正图像方向</p>
        # @type AdjustOrientation: Integer

        attr_accessor :ImageBase64, :ImageUrl, :PdfPageNumber, :Crop, :Deskew, :OnlyPosition, :EnhanceType, :AdjustOrientation

        def initialize(imagebase64=nil, imageurl=nil, pdfpagenumber=nil, crop=nil, deskew=nil, onlyposition=nil, enhancetype=nil, adjustorientation=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @PdfPageNumber = pdfpagenumber
          @Crop = crop
          @Deskew = deskew
          @OnlyPosition = onlyposition
          @EnhanceType = enhancetype
          @AdjustOrientation = adjustorientation
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @PdfPageNumber = params['PdfPageNumber']
          @Crop = params['Crop']
          @Deskew = params['Deskew']
          @OnlyPosition = params['OnlyPosition']
          @EnhanceType = params['EnhanceType']
          @AdjustOrientation = params['AdjustOrientation']
        end
      end

      # CropEnhanceImageOCR返回参数结构体
      class CropEnhanceImageOCRResponse < TencentCloud::Common::AbstractModel
        # @param CroppedWidth: <p>处理后图的宽</p>
        # @type CroppedWidth: Integer
        # @param CroppedHeight: <p>处理后图的高</p>
        # @type CroppedHeight: Integer
        # @param CroppedImage: <p>图像处理后的jpg图片，base64格式</p><p><strong><p><code>该字段后续不返回内容，请使用CroppedImageUrl</code></p></strong></p>
        # @type CroppedImage: String
        # @param CroppedImageUrl: <p>图像处理后的jpg图片</p><p>参数格式：url格式</p>
        # @type CroppedImageUrl: String
        # @param Position: <p>切图区域的4个角点坐标, 是个长度为8的数组<br>[0,1,2,3,4,5,6,7]</p><p>(0,1) 左上角坐标<br>(2,3) 右上角坐标<br>(4,5) 右下角坐标<br>(6,7) 左下角坐标</p>
        # @type Position: Array
        # @param Angle: <p>图像角度，AdjustOrientation =1时生效, 返回值如下  -1: 失败  0、90、180、270</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Angle: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CroppedWidth, :CroppedHeight, :CroppedImage, :CroppedImageUrl, :Position, :Angle, :RequestId

        def initialize(croppedwidth=nil, croppedheight=nil, croppedimage=nil, croppedimageurl=nil, position=nil, angle=nil, requestid=nil)
          @CroppedWidth = croppedwidth
          @CroppedHeight = croppedheight
          @CroppedImage = croppedimage
          @CroppedImageUrl = croppedimageurl
          @Position = position
          @Angle = angle
          @RequestId = requestid
        end

        def deserialize(params)
          @CroppedWidth = params['CroppedWidth']
          @CroppedHeight = params['CroppedHeight']
          @CroppedImage = params['CroppedImage']
          @CroppedImageUrl = params['CroppedImageUrl']
          @Position = params['Position']
          @Angle = params['Angle']
          @RequestId = params['RequestId']
        end
      end

      # 海关进/出口货物报关单
      class CustomsDeclaration < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Content: 识别出的字段名称(关键字)
        # @type Content: Array

        attr_accessor :Title, :Content

        def initialize(title=nil, content=nil)
          @Title = title
          @Content = content
        end

        def deserialize(params)
          @Title = params['Title']
          unless params['Content'].nil?
            @Content = []
            params['Content'].each do |i|
              otherinvoiceitem_tmp = OtherInvoiceItem.new
              otherinvoiceitem_tmp.deserialize(i)
              @Content << otherinvoiceitem_tmp
            end
          end
        end
      end

      # 海关缴款书
      class CustomsPaymentReceipt < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Content: 识别出的字段名称(关键字)，支持以下字段： 税号 、纳税人识别号 、纳税人名称 、金额合计大写 、金额合计小写 、填发日期 、税务机关 、填票人。 示例值：纳税人识别号
        # @type Content: Array
        # @param CommonContent: 海关缴款书常用字段
        # @type CommonContent: Array

        attr_accessor :Title, :Content, :CommonContent

        def initialize(title=nil, content=nil, commoncontent=nil)
          @Title = title
          @Content = content
          @CommonContent = commoncontent
        end

        def deserialize(params)
          @Title = params['Title']
          unless params['Content'].nil?
            @Content = []
            params['Content'].each do |i|
              otherinvoiceitem_tmp = OtherInvoiceItem.new
              otherinvoiceitem_tmp.deserialize(i)
              @Content << otherinvoiceitem_tmp
            end
          end
          unless params['CommonContent'].nil?
            @CommonContent = []
            params['CommonContent'].each do |i|
              otherinvoiceitem_tmp = OtherInvoiceItem.new
              otherinvoiceitem_tmp.deserialize(i)
              @CommonContent << otherinvoiceitem_tmp
            end
          end
        end
      end

      # DescribeExtractDocAgentJob请求参数结构体
      class DescribeExtractDocAgentJobRequest < TencentCloud::Common::AbstractModel
        # @param JobId: <p>任务唯一ID。由服务端生成。</p>
        # @type JobId: String

        attr_accessor :JobId

        def initialize(jobid=nil)
          @JobId = jobid
        end

        def deserialize(params)
          @JobId = params['JobId']
        end
      end

      # DescribeExtractDocAgentJob返回参数结构体
      class DescribeExtractDocAgentJobResponse < TencentCloud::Common::AbstractModel
        # @param Angle: <p>图片旋转角度(角度制)，文本的水平方向为 0；顺时针为正，逆时针为负。</p>
        # @type Angle: Float
        # @param StructuralList: <p>配置结构化文本信息。AgentType为0按照这个结构返回</p>
        # @type StructuralList: Array
        # @param ErrorCode: <p>任务执行错误码。当任务状态不为 FAIL 时，该值为&quot;&quot;。</p>
        # @type ErrorCode: String
        # @param ErrorMessage: <p>任务执行错误信息。当任务状态不为 FAIL 时，该值为&quot;&quot;。</p>
        # @type ErrorMessage: String
        # @param JobStatus: <p>任务状态。WAIT：等待中，RUN：执行中，FAIL：任务失败，DONE：任务成功</p>
        # @type JobStatus: String
        # @param ThoughtContent: <p>思考过程</p>
        # @type ThoughtContent: String
        # @param AgentResultJson: <p>定制的json结构字符串，主要用于快速定制输出的agent输出结构。推荐用于POC场景</p>
        # @type AgentResultJson: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Angle, :StructuralList, :ErrorCode, :ErrorMessage, :JobStatus, :ThoughtContent, :AgentResultJson, :RequestId

        def initialize(angle=nil, structurallist=nil, errorcode=nil, errormessage=nil, jobstatus=nil, thoughtcontent=nil, agentresultjson=nil, requestid=nil)
          @Angle = angle
          @StructuralList = structurallist
          @ErrorCode = errorcode
          @ErrorMessage = errormessage
          @JobStatus = jobstatus
          @ThoughtContent = thoughtcontent
          @AgentResultJson = agentresultjson
          @RequestId = requestid
        end

        def deserialize(params)
          @Angle = params['Angle']
          unless params['StructuralList'].nil?
            @StructuralList = []
            params['StructuralList'].each do |i|
              groupinfo_tmp = GroupInfo.new
              groupinfo_tmp.deserialize(i)
              @StructuralList << groupinfo_tmp
            end
          end
          @ErrorCode = params['ErrorCode']
          @ErrorMessage = params['ErrorMessage']
          @JobStatus = params['JobStatus']
          @ThoughtContent = params['ThoughtContent']
          @AgentResultJson = params['AgentResultJson']
          @RequestId = params['RequestId']
        end
      end

      # DescribeMarkEssayAgentJob请求参数结构体
      class DescribeMarkEssayAgentJobRequest < TencentCloud::Common::AbstractModel
        # @param JobId: <p>任务唯一ID。由服务端生成。</p>
        # @type JobId: String

        attr_accessor :JobId

        def initialize(jobid=nil)
          @JobId = jobid
        end

        def deserialize(params)
          @JobId = params['JobId']
        end
      end

      # DescribeMarkEssayAgentJob返回参数结构体
      class DescribeMarkEssayAgentJobResponse < TencentCloud::Common::AbstractModel
        # @param Angle: <p>图片旋转角度(角度制)，文本的水平方向为 0；顺时针为正，逆时针为负。</p>
        # @type Angle: Float
        # @param SentenceSuggests: <p>配置结构化文本信息。</p>
        # @type SentenceSuggests: Array
        # @param ErrorCode: <p>任务执行错误码。当任务状态不为 FAIL 时，该值为&quot;&quot;。</p>
        # @type ErrorCode: String
        # @param ErrorMessage: <p>任务执行错误信息。当任务状态不为 FAIL 时，该值为&quot;&quot;。</p>
        # @type ErrorMessage: String
        # @param JobStatus: <p>任务状态。WAIT：等待中，RUN：执行中，FAIL：任务失败，DONE：任务成功</p>
        # @type JobStatus: String
        # @param QuestionInfo: <p>支持题目结构化、批改场景的结构。AgentType为1、2都按照这个结构返回</p>
        # @type QuestionInfo: Array
        # @param AgentResultJson: <p>定制的json结构字符串，主要用于快速定制输出的agent输出结构。推荐用于POC场景</p>
        # @type AgentResultJson: String
        # @param ThoughtContent: <p>扩展字段</p>
        # @type ThoughtContent: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Angle, :SentenceSuggests, :ErrorCode, :ErrorMessage, :JobStatus, :QuestionInfo, :AgentResultJson, :ThoughtContent, :RequestId

        def initialize(angle=nil, sentencesuggests=nil, errorcode=nil, errormessage=nil, jobstatus=nil, questioninfo=nil, agentresultjson=nil, thoughtcontent=nil, requestid=nil)
          @Angle = angle
          @SentenceSuggests = sentencesuggests
          @ErrorCode = errorcode
          @ErrorMessage = errormessage
          @JobStatus = jobstatus
          @QuestionInfo = questioninfo
          @AgentResultJson = agentresultjson
          @ThoughtContent = thoughtcontent
          @RequestId = requestid
        end

        def deserialize(params)
          @Angle = params['Angle']
          unless params['SentenceSuggests'].nil?
            @SentenceSuggests = []
            params['SentenceSuggests'].each do |i|
              markessaysuggestions_tmp = MarkEssaySuggestions.new
              markessaysuggestions_tmp.deserialize(i)
              @SentenceSuggests << markessaysuggestions_tmp
            end
          end
          @ErrorCode = params['ErrorCode']
          @ErrorMessage = params['ErrorMessage']
          @JobStatus = params['JobStatus']
          unless params['QuestionInfo'].nil?
            @QuestionInfo = []
            params['QuestionInfo'].each do |i|
              questioninfo_tmp = QuestionInfo.new
              questioninfo_tmp.deserialize(i)
              @QuestionInfo << questioninfo_tmp
            end
          end
          @AgentResultJson = params['AgentResultJson']
          @ThoughtContent = params['ThoughtContent']
          @RequestId = params['RequestId']
        end
      end

      # DescribeMultimodalDocParseJob请求参数结构体
      class DescribeMultimodalDocParseJobRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>解析任务ID。由创建任务接口返回。</p>
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DescribeMultimodalDocParseJob返回参数结构体
      class DescribeMultimodalDocParseJobResponse < TencentCloud::Common::AbstractModel
        # @param Status: <p>任务状态。取值：</p><ul><li>Created：已创建，等待处理</li><li>Processing：处理中</li><li>Success：成功</li><li>Failed：失败</li><li>Unknown：未知</li></ul>
        # @type Status: String
        # @param ErrorCode: <p>任务执行错误码。当任务状态不为 Failed 时，该值为“”。</p>
        # @type ErrorCode: String
        # @param ErrorMessage: <p>任务执行错误信息。当任务状态不为 Failed 时，该值为“”。</p>
        # @type ErrorMessage: String
        # @param ResultUrl: <p>结果的临时下载地址。文件类型为 zip 压缩包，下载链接有效期 30 分钟。压缩包内包含 <em>.md、</em>.json 以及 images 文件夹。仅当任务状态为 Success 时返回该字段。</p>
        # @type ResultUrl: String
        # @param FailedPages: <p>解析失败的页码列表。仅当任务状态为 Success 时返回该字段。</p>
        # @type FailedPages: Array
        # @param SuccessPageNum: <p>解析成功页数。</p>
        # @type SuccessPageNum: Integer
        # @param FailPageNum: <p>解析失败页数。</p>
        # @type FailPageNum: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :ErrorCode, :ErrorMessage, :ResultUrl, :FailedPages, :SuccessPageNum, :FailPageNum, :RequestId

        def initialize(status=nil, errorcode=nil, errormessage=nil, resulturl=nil, failedpages=nil, successpagenum=nil, failpagenum=nil, requestid=nil)
          @Status = status
          @ErrorCode = errorcode
          @ErrorMessage = errormessage
          @ResultUrl = resulturl
          @FailedPages = failedpages
          @SuccessPageNum = successpagenum
          @FailPageNum = failpagenum
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @ErrorCode = params['ErrorCode']
          @ErrorMessage = params['ErrorMessage']
          @ResultUrl = params['ResultUrl']
          unless params['FailedPages'].nil?
            @FailedPages = []
            params['FailedPages'].each do |i|
              reconstructdocumentfailedpage_tmp = ReconstructDocumentFailedPage.new
              reconstructdocumentfailedpage_tmp.deserialize(i)
              @FailedPages << reconstructdocumentfailedpage_tmp
            end
          end
          @SuccessPageNum = params['SuccessPageNum']
          @FailPageNum = params['FailPageNum']
          @RequestId = params['RequestId']
        end
      end

      # DescribeQuestionMarkAgentJob请求参数结构体
      class DescribeQuestionMarkAgentJobRequest < TencentCloud::Common::AbstractModel
        # @param JobId: <p>任务唯一ID。由服务端生成。</p>
        # @type JobId: String

        attr_accessor :JobId

        def initialize(jobid=nil)
          @JobId = jobid
        end

        def deserialize(params)
          @JobId = params['JobId']
        end
      end

      # DescribeQuestionMarkAgentJob返回参数结构体
      class DescribeQuestionMarkAgentJobResponse < TencentCloud::Common::AbstractModel
        # @param ErrorCode: <p>任务执行错误码。当任务状态不为 FAIL 时，该值为&quot;&quot;。</p>
        # @type ErrorCode: String
        # @param ErrorMessage: <p>任务执行错误信息。当任务状态不为 FAIL 时，该值为&quot;&quot;。</p>
        # @type ErrorMessage: String
        # @param JobStatus: <p>任务状态。WAIT：等待中，RUN：执行中，FAIL：任务失败，DONE：任务成功</p>
        # @type JobStatus: String
        # @param Angle: <p>图片旋转角度(角度制)，文本的水平方向为 0；顺时针为正，逆时针为负。</p>
        # @type Angle: Float
        # @param MarkInfos: <p>试题批改信息  （该字段后续废弃，使用QuestionInfo兼容多页批改场景）</p>
        # @type MarkInfos: Array
        # @param QuestionInfo: <p>试题批改信息。</p>
        # @type QuestionInfo: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorCode, :ErrorMessage, :JobStatus, :Angle, :MarkInfos, :QuestionInfo, :RequestId
        extend Gem::Deprecate
        deprecate :MarkInfos, :none, 2026, 12
        deprecate :MarkInfos=, :none, 2026, 12

        def initialize(errorcode=nil, errormessage=nil, jobstatus=nil, angle=nil, markinfos=nil, questioninfo=nil, requestid=nil)
          @ErrorCode = errorcode
          @ErrorMessage = errormessage
          @JobStatus = jobstatus
          @Angle = angle
          @MarkInfos = markinfos
          @QuestionInfo = questioninfo
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorCode = params['ErrorCode']
          @ErrorMessage = params['ErrorMessage']
          @JobStatus = params['JobStatus']
          @Angle = params['Angle']
          unless params['MarkInfos'].nil?
            @MarkInfos = []
            params['MarkInfos'].each do |i|
              markinfo_tmp = MarkInfo.new
              markinfo_tmp.deserialize(i)
              @MarkInfos << markinfo_tmp
            end
          end
          unless params['QuestionInfo'].nil?
            @QuestionInfo = []
            params['QuestionInfo'].each do |i|
              questioninfo_tmp = QuestionInfo.new
              questioninfo_tmp.deserialize(i)
              @QuestionInfo << questioninfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeQuestionSplitJob请求参数结构体
      class DescribeQuestionSplitJobRequest < TencentCloud::Common::AbstractModel
        # @param JobId: <p>任务唯一ID。由服务端生成。</p>
        # @type JobId: String

        attr_accessor :JobId

        def initialize(jobid=nil)
          @JobId = jobid
        end

        def deserialize(params)
          @JobId = params['JobId']
        end
      end

      # DescribeQuestionSplitJob返回参数结构体
      class DescribeQuestionSplitJobResponse < TencentCloud::Common::AbstractModel
        # @param QuestionInfo: <p>切题详情</p>
        # @type QuestionInfo: Array
        # @param ErrorCode: <p>任务执行错误码。当任务状态不为 FAIL 时，该值为&quot;&quot;。</p>
        # @type ErrorCode: String
        # @param ErrorMessage: <p>任务执行错误信息。当任务状态不为 FAIL 时，该值为&quot;&quot;。</p>
        # @type ErrorMessage: String
        # @param JobStatus: <p>任务状态。</p><p>枚举值：</p><ul><li>WAIT： 等待中</li><li>RUN： 执行中</li><li>FAIL： 任务失败</li><li>DONE： 任务成功</li></ul>
        # @type JobStatus: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :QuestionInfo, :ErrorCode, :ErrorMessage, :JobStatus, :RequestId

        def initialize(questioninfo=nil, errorcode=nil, errormessage=nil, jobstatus=nil, requestid=nil)
          @QuestionInfo = questioninfo
          @ErrorCode = errorcode
          @ErrorMessage = errormessage
          @JobStatus = jobstatus
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['QuestionInfo'].nil?
            @QuestionInfo = []
            params['QuestionInfo'].each do |i|
              questioninfo_tmp = QuestionInfo.new
              questioninfo_tmp.deserialize(i)
              @QuestionInfo << questioninfo_tmp
            end
          end
          @ErrorCode = params['ErrorCode']
          @ErrorMessage = params['ErrorMessage']
          @JobStatus = params['JobStatus']
          @RequestId = params['RequestId']
        end
      end

      # 机票详细信息元组
      class DetailInformationOfAirTicketTupleList < TencentCloud::Common::AbstractModel
        # @param DepartureStation: 出发站（自）
        # @type DepartureStation: String
        # @param DestinationStation: 目的地（至）
        # @type DestinationStation: String
        # @param FlightSegment: 航班
        # @type FlightSegment: String
        # @param Carrier: 航班
        # @type Carrier: String
        # @param Flight: 航班号
        # @type Flight: String
        # @param SeatClass: 座位等级
        # @type SeatClass: String
        # @param CarrierDate: 日期
        # @type CarrierDate: String
        # @param DepartureTime: 时间
        # @type DepartureTime: String
        # @param FareBasis: 客票级别/客票类别
        # @type FareBasis: String
        # @param EffectiveDate: 客票生效日期
        # @type EffectiveDate: String
        # @param ExpirationDate: 有效截止日期
        # @type ExpirationDate: String
        # @param FreeBaggageAllowance: 免费行李
        # @type FreeBaggageAllowance: String

        attr_accessor :DepartureStation, :DestinationStation, :FlightSegment, :Carrier, :Flight, :SeatClass, :CarrierDate, :DepartureTime, :FareBasis, :EffectiveDate, :ExpirationDate, :FreeBaggageAllowance

        def initialize(departurestation=nil, destinationstation=nil, flightsegment=nil, carrier=nil, flight=nil, seatclass=nil, carrierdate=nil, departuretime=nil, farebasis=nil, effectivedate=nil, expirationdate=nil, freebaggageallowance=nil)
          @DepartureStation = departurestation
          @DestinationStation = destinationstation
          @FlightSegment = flightsegment
          @Carrier = carrier
          @Flight = flight
          @SeatClass = seatclass
          @CarrierDate = carrierdate
          @DepartureTime = departuretime
          @FareBasis = farebasis
          @EffectiveDate = effectivedate
          @ExpirationDate = expirationdate
          @FreeBaggageAllowance = freebaggageallowance
        end

        def deserialize(params)
          @DepartureStation = params['DepartureStation']
          @DestinationStation = params['DestinationStation']
          @FlightSegment = params['FlightSegment']
          @Carrier = params['Carrier']
          @Flight = params['Flight']
          @SeatClass = params['SeatClass']
          @CarrierDate = params['CarrierDate']
          @DepartureTime = params['DepartureTime']
          @FareBasis = params['FareBasis']
          @EffectiveDate = params['EffectiveDate']
          @ExpirationDate = params['ExpirationDate']
          @FreeBaggageAllowance = params['FreeBaggageAllowance']
        end
      end

      # 单字在原图中的坐标，以四个顶点坐标表示，以左上角为起点，顺时针返回。
      class DetectedWordCoordPoint < TencentCloud::Common::AbstractModel
        # @param WordCoordinate: 单字在原图中的坐标，以四个顶点坐标表示，以左上角为起点，顺时针返回。
        # @type WordCoordinate: Array

        attr_accessor :WordCoordinate

        def initialize(wordcoordinate=nil)
          @WordCoordinate = wordcoordinate
        end

        def deserialize(params)
          unless params['WordCoordinate'].nil?
            @WordCoordinate = []
            params['WordCoordinate'].each do |i|
              coord_tmp = Coord.new
              coord_tmp.deserialize(i)
              @WordCoordinate << coord_tmp
            end
          end
        end
      end

      # 识别出来的单字信息包括单字（包括单字Character和单字置信度confidence）
      class DetectedWords < TencentCloud::Common::AbstractModel
        # @param Confidence: <p>置信度 0 ~100。</p>
        # @type Confidence: Integer
        # @param Character: <p>候选字Character。</p>
        # @type Character: String

        attr_accessor :Confidence, :Character

        def initialize(confidence=nil, character=nil)
          @Confidence = confidence
          @Character = character
        end

        def deserialize(params)
          @Confidence = params['Confidence']
          @Character = params['Character']
        end
      end

      # DriverLicenseOCR请求参数结构体
      class DriverLicenseOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片的 Base64 值。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片的 Url 地址。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。图片下载时间不超过 3 秒。建议图片存储于腾讯云，可保障更高的下载速度和稳定性。</p>
        # @type ImageUrl: String
        # @param CardSide: <p>FRONT 为驾驶证主页正面（有红色印章的一面），<br>BACK 为驾驶证副页正面（有档案编号的一面）。<br>DOUBLE 支持自动识别驾驶证正副页单面，和正副双面同框识别<br>默认值为：FRONT。</p>
        # @type CardSide: String

        attr_accessor :ImageBase64, :ImageUrl, :CardSide

        def initialize(imagebase64=nil, imageurl=nil, cardside=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @CardSide = cardside
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @CardSide = params['CardSide']
        end
      end

      # DriverLicenseOCR返回参数结构体
      class DriverLicenseOCRResponse < TencentCloud::Common::AbstractModel
        # @param Name: <p>驾驶证正页姓名</p>
        # @type Name: String
        # @param Sex: <p>性别</p>
        # @type Sex: String
        # @param Nationality: <p>国籍</p>
        # @type Nationality: String
        # @param Address: <p>住址</p>
        # @type Address: String
        # @param DateOfBirth: <p>出生日期（YYYY-MM-DD）</p>
        # @type DateOfBirth: String
        # @param DateOfFirstIssue: <p>初次领证日期（YYYY-MM-DD）</p>
        # @type DateOfFirstIssue: String
        # @param Class: <p>准驾车型</p>
        # @type Class: String
        # @param StartDate: <p>有效期开始时间（YYYY-MM-DD）</p>
        # @type StartDate: String
        # @param EndDate: <p>有效期截止时间（新版驾驶证返回 YYYY-MM-DD，老版驾驶证返回有效期限 X年；若驾驶证有效期为长期，则返回&quot;长期&quot;）</p>
        # @type EndDate: String
        # @param CardCode: <p>驾驶证正页证号</p>
        # @type CardCode: String
        # @param ArchivesCode: <p>档案编号</p>
        # @type ArchivesCode: String
        # @param Record: <p>记录</p>
        # @type Record: String
        # @param RecognizeWarnCode: <p>Code 告警码列表和释义：<br>-9102  复印件告警<br>-9103  翻拍件告警<br>-9104  反光告警<br>-9105  模糊告警<br>-9106  边框不完整告警<br>注：告警码可以同时存在多个</p>
        # @type RecognizeWarnCode: Array
        # @param RecognizeWarnMsg: <p>告警码说明：<br>WARN_DRIVER_LICENSE_COPY_CARD 复印件告警<br>WARN_DRIVER_LICENSE_SCREENED_CARD 翻拍件告警<br>WARN_DRIVER_LICENSE_REFLECTION 反光告警<br>WARN_DRIVER_LICENSE_BLUR 模糊告警<br>WARN_DRIVER_LICENSE_BORDER_INCOMPLETE 边框不完整告警<br>注：告警信息可以同时存在多个</p>
        # @type RecognizeWarnMsg: Array
        # @param IssuingAuthority: <p>发证单位</p>
        # @type IssuingAuthority: String
        # @param State: <p>状态（仅电子驾驶证支持返回该字段）</p>
        # @type State: String
        # @param CumulativeScore: <p>累积记分（仅电子驾驶证支持返回该字段）</p>
        # @type CumulativeScore: String
        # @param CurrentTime: <p>当前时间（仅电子驾驶证支持返回该字段）</p>
        # @type CurrentTime: String
        # @param GenerateTime: <p>生成时间（仅电子驾驶证支持返回该字段）</p>
        # @type GenerateTime: String
        # @param BackPageName: <p>驾驶证副页姓名</p>
        # @type BackPageName: String
        # @param BackPageCardCode: <p>驾驶证副页证号</p>
        # @type BackPageCardCode: String
        # @param DriverLicenseType: <p>驾驶证类型<br>电子驾驶证：Electronic<br>普通驾驶证：Normal</p>
        # @type DriverLicenseType: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Name, :Sex, :Nationality, :Address, :DateOfBirth, :DateOfFirstIssue, :Class, :StartDate, :EndDate, :CardCode, :ArchivesCode, :Record, :RecognizeWarnCode, :RecognizeWarnMsg, :IssuingAuthority, :State, :CumulativeScore, :CurrentTime, :GenerateTime, :BackPageName, :BackPageCardCode, :DriverLicenseType, :RequestId

        def initialize(name=nil, sex=nil, nationality=nil, address=nil, dateofbirth=nil, dateoffirstissue=nil, _class=nil, startdate=nil, enddate=nil, cardcode=nil, archivescode=nil, record=nil, recognizewarncode=nil, recognizewarnmsg=nil, issuingauthority=nil, state=nil, cumulativescore=nil, currenttime=nil, generatetime=nil, backpagename=nil, backpagecardcode=nil, driverlicensetype=nil, requestid=nil)
          @Name = name
          @Sex = sex
          @Nationality = nationality
          @Address = address
          @DateOfBirth = dateofbirth
          @DateOfFirstIssue = dateoffirstissue
          @Class = _class
          @StartDate = startdate
          @EndDate = enddate
          @CardCode = cardcode
          @ArchivesCode = archivescode
          @Record = record
          @RecognizeWarnCode = recognizewarncode
          @RecognizeWarnMsg = recognizewarnmsg
          @IssuingAuthority = issuingauthority
          @State = state
          @CumulativeScore = cumulativescore
          @CurrentTime = currenttime
          @GenerateTime = generatetime
          @BackPageName = backpagename
          @BackPageCardCode = backpagecardcode
          @DriverLicenseType = driverlicensetype
          @RequestId = requestid
        end

        def deserialize(params)
          @Name = params['Name']
          @Sex = params['Sex']
          @Nationality = params['Nationality']
          @Address = params['Address']
          @DateOfBirth = params['DateOfBirth']
          @DateOfFirstIssue = params['DateOfFirstIssue']
          @Class = params['Class']
          @StartDate = params['StartDate']
          @EndDate = params['EndDate']
          @CardCode = params['CardCode']
          @ArchivesCode = params['ArchivesCode']
          @Record = params['Record']
          @RecognizeWarnCode = params['RecognizeWarnCode']
          @RecognizeWarnMsg = params['RecognizeWarnMsg']
          @IssuingAuthority = params['IssuingAuthority']
          @State = params['State']
          @CumulativeScore = params['CumulativeScore']
          @CurrentTime = params['CurrentTime']
          @GenerateTime = params['GenerateTime']
          @BackPageName = params['BackPageName']
          @BackPageCardCode = params['BackPageCardCode']
          @DriverLicenseType = params['DriverLicenseType']
          @RequestId = params['RequestId']
        end
      end

      # 全电发票（航空运输电子客票行程单）
      class ElectronicAirTransport < TencentCloud::Common::AbstractModel
        # @param Code: <p>发票代码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Code: String
        # @param Number: <p>发票号码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Number: String
        # @param Date: <p>开票日期</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Date: String
        # @param Amount: <p>金额</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Amount: String
        # @param CheckCode: <p>校验码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CheckCode: String
        # @param Total: <p>价税合计</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: String
        # @param DeductionMark: <p>抵扣标志</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeductionMark: String
        # @param StateCode: <p>发票状态代码，0正常 1 未更新  2作废 3已红冲</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StateCode: String
        # @param BuyerTaxCode: <p>购方识别号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BuyerTaxCode: String
        # @param BuyerName: <p>购方名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BuyerName: String
        # @param Tax: <p>合计税额</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tax: String
        # @param DomesticInternationalMark: <p>国内国际标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DomesticInternationalMark: String
        # @param PassengerName: <p>旅客姓名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PassengerName: String
        # @param PassengerNo: <p>有效身份证件号码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PassengerNo: String
        # @param ElectronicNumber: <p>电子客票号码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ElectronicNumber: String
        # @param ElectronicAirTransportDetails: <p>全电发票（航空运输电子客票行程单）详细信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ElectronicAirTransportDetails: Array
        # @param Fare: <p>票价</p>
        # @type Fare: String
        # @param FuelSurcharge: <p>燃油附加费</p>
        # @type FuelSurcharge: String
        # @param TaxAmount: <p>增值税税额</p>
        # @type TaxAmount: String
        # @param DevelopmentFund: <p>民航发展基金</p>
        # @type DevelopmentFund: String

        attr_accessor :Code, :Number, :Date, :Amount, :CheckCode, :Total, :DeductionMark, :StateCode, :BuyerTaxCode, :BuyerName, :Tax, :DomesticInternationalMark, :PassengerName, :PassengerNo, :ElectronicNumber, :ElectronicAirTransportDetails, :Fare, :FuelSurcharge, :TaxAmount, :DevelopmentFund

        def initialize(code=nil, number=nil, date=nil, amount=nil, checkcode=nil, total=nil, deductionmark=nil, statecode=nil, buyertaxcode=nil, buyername=nil, tax=nil, domesticinternationalmark=nil, passengername=nil, passengerno=nil, electronicnumber=nil, electronicairtransportdetails=nil, fare=nil, fuelsurcharge=nil, taxamount=nil, developmentfund=nil)
          @Code = code
          @Number = number
          @Date = date
          @Amount = amount
          @CheckCode = checkcode
          @Total = total
          @DeductionMark = deductionmark
          @StateCode = statecode
          @BuyerTaxCode = buyertaxcode
          @BuyerName = buyername
          @Tax = tax
          @DomesticInternationalMark = domesticinternationalmark
          @PassengerName = passengername
          @PassengerNo = passengerno
          @ElectronicNumber = electronicnumber
          @ElectronicAirTransportDetails = electronicairtransportdetails
          @Fare = fare
          @FuelSurcharge = fuelsurcharge
          @TaxAmount = taxamount
          @DevelopmentFund = developmentfund
        end

        def deserialize(params)
          @Code = params['Code']
          @Number = params['Number']
          @Date = params['Date']
          @Amount = params['Amount']
          @CheckCode = params['CheckCode']
          @Total = params['Total']
          @DeductionMark = params['DeductionMark']
          @StateCode = params['StateCode']
          @BuyerTaxCode = params['BuyerTaxCode']
          @BuyerName = params['BuyerName']
          @Tax = params['Tax']
          @DomesticInternationalMark = params['DomesticInternationalMark']
          @PassengerName = params['PassengerName']
          @PassengerNo = params['PassengerNo']
          @ElectronicNumber = params['ElectronicNumber']
          unless params['ElectronicAirTransportDetails'].nil?
            @ElectronicAirTransportDetails = []
            params['ElectronicAirTransportDetails'].each do |i|
              electronicairtransportdetail_tmp = ElectronicAirTransportDetail.new
              electronicairtransportdetail_tmp.deserialize(i)
              @ElectronicAirTransportDetails << electronicairtransportdetail_tmp
            end
          end
          @Fare = params['Fare']
          @FuelSurcharge = params['FuelSurcharge']
          @TaxAmount = params['TaxAmount']
          @DevelopmentFund = params['DevelopmentFund']
        end
      end

      # 全电发票（航空运输电子客票行程单）详细信息
      class ElectronicAirTransportDetail < TencentCloud::Common::AbstractModel
        # @param FlightSegment: <p>航段序号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FlightSegment: String
        # @param StationGetOn: <p>始发站</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StationGetOn: String
        # @param StationGetOff: <p>目的站</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StationGetOff: String
        # @param Carrier: <p>承运人</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Carrier: String
        # @param FlightNumber: <p>航班号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FlightNumber: String
        # @param SeatLevel: <p>座位等级</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SeatLevel: String
        # @param FlightDate: <p>承运日期</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FlightDate: String
        # @param DepartureTime: <p>起飞时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DepartureTime: String
        # @param FareBasis: <p>客票级别/客票类别</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FareBasis: String

        attr_accessor :FlightSegment, :StationGetOn, :StationGetOff, :Carrier, :FlightNumber, :SeatLevel, :FlightDate, :DepartureTime, :FareBasis

        def initialize(flightsegment=nil, stationgeton=nil, stationgetoff=nil, carrier=nil, flightnumber=nil, seatlevel=nil, flightdate=nil, departuretime=nil, farebasis=nil)
          @FlightSegment = flightsegment
          @StationGetOn = stationgeton
          @StationGetOff = stationgetoff
          @Carrier = carrier
          @FlightNumber = flightnumber
          @SeatLevel = seatlevel
          @FlightDate = flightdate
          @DepartureTime = departuretime
          @FareBasis = farebasis
        end

        def deserialize(params)
          @FlightSegment = params['FlightSegment']
          @StationGetOn = params['StationGetOn']
          @StationGetOff = params['StationGetOff']
          @Carrier = params['Carrier']
          @FlightNumber = params['FlightNumber']
          @SeatLevel = params['SeatLevel']
          @FlightDate = params['FlightDate']
          @DepartureTime = params['DepartureTime']
          @FareBasis = params['FareBasis']
        end
      end

      # 电子发票（机票行程单）
      class ElectronicFlightTicketFull < TencentCloud::Common::AbstractModel
        # @param UserName: 旅客姓名
        # @type UserName: String
        # @param UserID: 有效身份证件号码
        # @type UserID: String
        # @param Endorsement: 签注
        # @type Endorsement: String
        # @param GPOrder: GP单号
        # @type GPOrder: String
        # @param Number: 发票号码
        # @type Number: String
        # @param Fare: 票价
        # @type Fare: String
        # @param FuelSurcharge: 燃油附加费
        # @type FuelSurcharge: String
        # @param TaxRate: 增值税税率
        # @type TaxRate: String
        # @param Tax: 增值税税额
        # @type Tax: String
        # @param DevelopmentFund: 民航发展基金
        # @type DevelopmentFund: String
        # @param OtherTax: 其他税费
        # @type OtherTax: String
        # @param Total: 合计
        # @type Total: String
        # @param ElectronicTicketNum: 电子客票号码
        # @type ElectronicTicketNum: String
        # @param VerificationCode: 验证码
        # @type VerificationCode: String
        # @param PromptInformation: 提示信息
        # @type PromptInformation: String
        # @param Insurance: 保险费
        # @type Insurance: String
        # @param Issuer: 填开单位
        # @type Issuer: String
        # @param Date: 填开时间
        # @type Date: String
        # @param DomesticInternationalTag: 国内国际标识
        # @type DomesticInternationalTag: String
        # @param Buyer: 购买方名称
        # @type Buyer: String
        # @param Seller: 销售方名称
        # @type Seller: String
        # @param BuyerTaxID: 统一社会信用代码
        # @type BuyerTaxID: String
        # @param FlightItems: 机票详细信息元组
        # @type FlightItems: Array
        # @param InvoiceStatus: 机票开具状态
        # @type InvoiceStatus: String

        attr_accessor :UserName, :UserID, :Endorsement, :GPOrder, :Number, :Fare, :FuelSurcharge, :TaxRate, :Tax, :DevelopmentFund, :OtherTax, :Total, :ElectronicTicketNum, :VerificationCode, :PromptInformation, :Insurance, :Issuer, :Date, :DomesticInternationalTag, :Buyer, :Seller, :BuyerTaxID, :FlightItems, :InvoiceStatus

        def initialize(username=nil, userid=nil, endorsement=nil, gporder=nil, number=nil, fare=nil, fuelsurcharge=nil, taxrate=nil, tax=nil, developmentfund=nil, othertax=nil, total=nil, electronicticketnum=nil, verificationcode=nil, promptinformation=nil, insurance=nil, issuer=nil, date=nil, domesticinternationaltag=nil, buyer=nil, seller=nil, buyertaxid=nil, flightitems=nil, invoicestatus=nil)
          @UserName = username
          @UserID = userid
          @Endorsement = endorsement
          @GPOrder = gporder
          @Number = number
          @Fare = fare
          @FuelSurcharge = fuelsurcharge
          @TaxRate = taxrate
          @Tax = tax
          @DevelopmentFund = developmentfund
          @OtherTax = othertax
          @Total = total
          @ElectronicTicketNum = electronicticketnum
          @VerificationCode = verificationcode
          @PromptInformation = promptinformation
          @Insurance = insurance
          @Issuer = issuer
          @Date = date
          @DomesticInternationalTag = domesticinternationaltag
          @Buyer = buyer
          @Seller = seller
          @BuyerTaxID = buyertaxid
          @FlightItems = flightitems
          @InvoiceStatus = invoicestatus
        end

        def deserialize(params)
          @UserName = params['UserName']
          @UserID = params['UserID']
          @Endorsement = params['Endorsement']
          @GPOrder = params['GPOrder']
          @Number = params['Number']
          @Fare = params['Fare']
          @FuelSurcharge = params['FuelSurcharge']
          @TaxRate = params['TaxRate']
          @Tax = params['Tax']
          @DevelopmentFund = params['DevelopmentFund']
          @OtherTax = params['OtherTax']
          @Total = params['Total']
          @ElectronicTicketNum = params['ElectronicTicketNum']
          @VerificationCode = params['VerificationCode']
          @PromptInformation = params['PromptInformation']
          @Insurance = params['Insurance']
          @Issuer = params['Issuer']
          @Date = params['Date']
          @DomesticInternationalTag = params['DomesticInternationalTag']
          @Buyer = params['Buyer']
          @Seller = params['Seller']
          @BuyerTaxID = params['BuyerTaxID']
          unless params['FlightItems'].nil?
            @FlightItems = []
            params['FlightItems'].each do |i|
              flightiteminfo_tmp = FlightItemInfo.new
              flightiteminfo_tmp.deserialize(i)
              @FlightItems << flightiteminfo_tmp
            end
          end
          @InvoiceStatus = params['InvoiceStatus']
        end
      end

      # 其他发票
      class ElectronicTollSummary < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Total: 金额
        # @type Total: String
        # @param Items: 列表
        # @type Items: Array
        # @param TableItems: 表格
        # @type TableItems: Array
        # @param Date: 发票日期
        # @type Date: String

        attr_accessor :Title, :Total, :Items, :TableItems, :Date

        def initialize(title=nil, total=nil, items=nil, tableitems=nil, date=nil)
          @Title = title
          @Total = total
          @Items = items
          @TableItems = tableitems
          @Date = date
        end

        def deserialize(params)
          @Title = params['Title']
          @Total = params['Total']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              electronictollsummaryitem_tmp = ElectronicTollSummaryItem.new
              electronictollsummaryitem_tmp.deserialize(i)
              @Items << electronictollsummaryitem_tmp
            end
          end
          unless params['TableItems'].nil?
            @TableItems = []
            params['TableItems'].each do |i|
              electronictollsummarylist_tmp = ElectronicTollSummaryList.new
              electronictollsummarylist_tmp.deserialize(i)
              @TableItems << electronictollsummarylist_tmp
            end
          end
          @Date = params['Date']
        end
      end

      # ElectronicTollSummaryItem
      class ElectronicTollSummaryItem < TencentCloud::Common::AbstractModel
        # @param Name: 票面key值
        # @type Name: String
        # @param Value: 票面value值
        # @type Value: String
        # @param Row: 字段所在行，下标从0开始，非行字段或未能识别行号的返回-1
        # @type Row: Integer

        attr_accessor :Name, :Value, :Row

        def initialize(name=nil, value=nil, row=nil)
          @Name = name
          @Value = value
          @Row = row
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
          @Row = params['Row']
        end
      end

      # 其他票Table
      class ElectronicTollSummaryList < TencentCloud::Common::AbstractModel
        # @param Items: 列表
        # @type Items: Array

        attr_accessor :Items

        def initialize(items=nil)
          @Items = items
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              electronictollsummaryitem_tmp = ElectronicTollSummaryItem.new
              electronictollsummaryitem_tmp.deserialize(i)
              @Items << electronictollsummaryitem_tmp
            end
          end
        end
      end

      # 全电发票（铁路电子客票）
      class ElectronicTrainTicket < TencentCloud::Common::AbstractModel
        # @param BuyerName: <p>购方名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BuyerName: String
        # @param BuyerTaxCode: <p>购方识别号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BuyerTaxCode: String
        # @param Number: <p>发票号码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Number: String
        # @param Date: <p>开票日期</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Date: String
        # @param TotalCN: <p>价税合计（中文大写）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCN: String
        # @param Tax: <p>税额</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tax: String
        # @param ServiceType: <p>业务类型，0：退票，1:售票</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceType: String
        # @param TimeGetOn: <p>出发时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeGetOn: String
        # @param TrainNumber: <p>车次</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrainNumber: String
        # @param Code: <p>发票代码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Code: String
        # @param SeatType: <p>席别</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SeatType: String
        # @param DateGetOn: <p>乘车日期</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DateGetOn: String
        # @param TrainCabin: <p>车厢</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrainCabin: String
        # @param StationGetOn: <p>出发站</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StationGetOn: String
        # @param ElectronicNumber: <p>电子客票号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ElectronicNumber: String
        # @param PassengerName: <p>姓名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PassengerName: String
        # @param PassengerNo: <p>证件号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PassengerNo: String
        # @param Amount: <p>金额</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Amount: String
        # @param StationGetOff: <p>到达站</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StationGetOff: String
        # @param TaxRate: <p>税率</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaxRate: String
        # @param Seat: <p>席位</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Seat: String
        # @param Total: <p>价税合计</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: String
        # @param CheckCode: <p>校验码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CheckCode: String
        # @param StateCode: <p>发票状态代码，0正常 1 未更新  2作废 3已红冲</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StateCode: String
        # @param Type: <p>发票类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param AirConditionerFeature: <p>空调特征</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AirConditionerFeature: String
        # @param TicketType: <p>票种，不替代 VatInvoice.Type。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TicketType: String
        # @param OriginalTaxRate: <p>原始税率</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OriginalTaxRate: String
        # @param FullElectronicNumber: <p>全电发票号码，映射源字段 qdfphm。</p>
        # @type FullElectronicNumber: String

        attr_accessor :BuyerName, :BuyerTaxCode, :Number, :Date, :TotalCN, :Tax, :ServiceType, :TimeGetOn, :TrainNumber, :Code, :SeatType, :DateGetOn, :TrainCabin, :StationGetOn, :ElectronicNumber, :PassengerName, :PassengerNo, :Amount, :StationGetOff, :TaxRate, :Seat, :Total, :CheckCode, :StateCode, :Type, :AirConditionerFeature, :TicketType, :OriginalTaxRate, :FullElectronicNumber

        def initialize(buyername=nil, buyertaxcode=nil, number=nil, date=nil, totalcn=nil, tax=nil, servicetype=nil, timegeton=nil, trainnumber=nil, code=nil, seattype=nil, dategeton=nil, traincabin=nil, stationgeton=nil, electronicnumber=nil, passengername=nil, passengerno=nil, amount=nil, stationgetoff=nil, taxrate=nil, seat=nil, total=nil, checkcode=nil, statecode=nil, type=nil, airconditionerfeature=nil, tickettype=nil, originaltaxrate=nil, fullelectronicnumber=nil)
          @BuyerName = buyername
          @BuyerTaxCode = buyertaxcode
          @Number = number
          @Date = date
          @TotalCN = totalcn
          @Tax = tax
          @ServiceType = servicetype
          @TimeGetOn = timegeton
          @TrainNumber = trainnumber
          @Code = code
          @SeatType = seattype
          @DateGetOn = dategeton
          @TrainCabin = traincabin
          @StationGetOn = stationgeton
          @ElectronicNumber = electronicnumber
          @PassengerName = passengername
          @PassengerNo = passengerno
          @Amount = amount
          @StationGetOff = stationgetoff
          @TaxRate = taxrate
          @Seat = seat
          @Total = total
          @CheckCode = checkcode
          @StateCode = statecode
          @Type = type
          @AirConditionerFeature = airconditionerfeature
          @TicketType = tickettype
          @OriginalTaxRate = originaltaxrate
          @FullElectronicNumber = fullelectronicnumber
        end

        def deserialize(params)
          @BuyerName = params['BuyerName']
          @BuyerTaxCode = params['BuyerTaxCode']
          @Number = params['Number']
          @Date = params['Date']
          @TotalCN = params['TotalCN']
          @Tax = params['Tax']
          @ServiceType = params['ServiceType']
          @TimeGetOn = params['TimeGetOn']
          @TrainNumber = params['TrainNumber']
          @Code = params['Code']
          @SeatType = params['SeatType']
          @DateGetOn = params['DateGetOn']
          @TrainCabin = params['TrainCabin']
          @StationGetOn = params['StationGetOn']
          @ElectronicNumber = params['ElectronicNumber']
          @PassengerName = params['PassengerName']
          @PassengerNo = params['PassengerNo']
          @Amount = params['Amount']
          @StationGetOff = params['StationGetOff']
          @TaxRate = params['TaxRate']
          @Seat = params['Seat']
          @Total = params['Total']
          @CheckCode = params['CheckCode']
          @StateCode = params['StateCode']
          @Type = params['Type']
          @AirConditionerFeature = params['AirConditionerFeature']
          @TicketType = params['TicketType']
          @OriginalTaxRate = params['OriginalTaxRate']
          @FullElectronicNumber = params['FullElectronicNumber']
        end
      end

      # 电子发票（火车票）
      class ElectronicTrainTicketFull < TencentCloud::Common::AbstractModel
        # @param TypeOfVoucher: 电子发票类型
        # @type TypeOfVoucher: String
        # @param ElectronicTicketNum: 电子客票号
        # @type ElectronicTicketNum: String
        # @param Date: 开票日期
        # @type Date: String
        # @param StationGetOn: 始发站
        # @type StationGetOn: String
        # @param StationGetOff: 到达站
        # @type StationGetOff: String
        # @param TrainNumber: 火车号
        # @type TrainNumber: String
        # @param DateGetOn: 乘车日期
        # @type DateGetOn: String
        # @param TimeGetOn: 始发时间
        # @type TimeGetOn: String
        # @param Seat: 座位类型
        # @type Seat: String
        # @param SeatNumber: 座位号
        # @type SeatNumber: String
        # @param Fare: 票价
        # @type Fare: String
        # @param Number: 发票号码
        # @type Number: String
        # @param UserID: 身份证号
        # @type UserID: String
        # @param UserName: 乘车人姓名
        # @type UserName: String
        # @param Total: 金额
        # @type Total: String
        # @param TaxRate: 税率
        # @type TaxRate: String
        # @param Tax: 税额
        # @type Tax: String
        # @param Buyer: 购买方名称
        # @type Buyer: String
        # @param BuyerTaxID: 统一社会信用代码
        # @type BuyerTaxID: String
        # @param OriginalNumber: 原发票号码
        # @type OriginalNumber: String
        # @param IDInfo: 标识信息
        # @type IDInfo: String

        attr_accessor :TypeOfVoucher, :ElectronicTicketNum, :Date, :StationGetOn, :StationGetOff, :TrainNumber, :DateGetOn, :TimeGetOn, :Seat, :SeatNumber, :Fare, :Number, :UserID, :UserName, :Total, :TaxRate, :Tax, :Buyer, :BuyerTaxID, :OriginalNumber, :IDInfo

        def initialize(typeofvoucher=nil, electronicticketnum=nil, date=nil, stationgeton=nil, stationgetoff=nil, trainnumber=nil, dategeton=nil, timegeton=nil, seat=nil, seatnumber=nil, fare=nil, number=nil, userid=nil, username=nil, total=nil, taxrate=nil, tax=nil, buyer=nil, buyertaxid=nil, originalnumber=nil, idinfo=nil)
          @TypeOfVoucher = typeofvoucher
          @ElectronicTicketNum = electronicticketnum
          @Date = date
          @StationGetOn = stationgeton
          @StationGetOff = stationgetoff
          @TrainNumber = trainnumber
          @DateGetOn = dategeton
          @TimeGetOn = timegeton
          @Seat = seat
          @SeatNumber = seatnumber
          @Fare = fare
          @Number = number
          @UserID = userid
          @UserName = username
          @Total = total
          @TaxRate = taxrate
          @Tax = tax
          @Buyer = buyer
          @BuyerTaxID = buyertaxid
          @OriginalNumber = originalnumber
          @IDInfo = idinfo
        end

        def deserialize(params)
          @TypeOfVoucher = params['TypeOfVoucher']
          @ElectronicTicketNum = params['ElectronicTicketNum']
          @Date = params['Date']
          @StationGetOn = params['StationGetOn']
          @StationGetOff = params['StationGetOff']
          @TrainNumber = params['TrainNumber']
          @DateGetOn = params['DateGetOn']
          @TimeGetOn = params['TimeGetOn']
          @Seat = params['Seat']
          @SeatNumber = params['SeatNumber']
          @Fare = params['Fare']
          @Number = params['Number']
          @UserID = params['UserID']
          @UserName = params['UserName']
          @Total = params['Total']
          @TaxRate = params['TaxRate']
          @Tax = params['Tax']
          @Buyer = params['Buyer']
          @BuyerTaxID = params['BuyerTaxID']
          @OriginalNumber = params['OriginalNumber']
          @IDInfo = params['IDInfo']
        end
      end

      # 试题识别结果-元素内容
      class Element < TencentCloud::Common::AbstractModel
        # @param Text: <p>元素内容，当type为figure时该字段内容为图片的位置</p>
        # @type Text: String
        # @param Coord: <p>元素坐标</p>
        # @type Coord: :class:`Tencentcloud::Ocr.v20181119.models.Polygon`
        # @param GroupType: <p>元素group类型，包括multiple-choice(选择题)、fill-in-the-blank(填空题)、problem-solving(解答题)、arithmetic(算术题)</p>
        # @type GroupType: String
        # @param ResultList: <p>结果列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResultList: Array
        # @param Index: <p>元素索引</p>
        # @type Index: Integer
        # @param PageIndex: <p>元素所在页</p><p>单位：页</p><p>默认值：1</p>
        # @type PageIndex: Integer
        # @param AnswerElement: <p>批改时答案的额外数据</p>
        # @type AnswerElement: :class:`Tencentcloud::Ocr.v20181119.models.AnswerElement`

        attr_accessor :Text, :Coord, :GroupType, :ResultList, :Index, :PageIndex, :AnswerElement

        def initialize(text=nil, coord=nil, grouptype=nil, resultlist=nil, index=nil, pageindex=nil, answerelement=nil)
          @Text = text
          @Coord = coord
          @GroupType = grouptype
          @ResultList = resultlist
          @Index = index
          @PageIndex = pageindex
          @AnswerElement = answerelement
        end

        def deserialize(params)
          @Text = params['Text']
          unless params['Coord'].nil?
            @Coord = Polygon.new
            @Coord.deserialize(params['Coord'])
          end
          @GroupType = params['GroupType']
          unless params['ResultList'].nil?
            @ResultList = []
            params['ResultList'].each do |i|
              resultlist_tmp = ResultList.new
              resultlist_tmp.deserialize(i)
              @ResultList << resultlist_tmp
            end
          end
          @Index = params['Index']
          @PageIndex = params['PageIndex']
          unless params['AnswerElement'].nil?
            @AnswerElement = AnswerElement.new
            @AnswerElement.deserialize(params['AnswerElement'])
          end
        end
      end

      # 文本向量化结果
      class EmbeddingObject < TencentCloud::Common::AbstractModel
        # @param Index: 输入文本在 Inputs 列表中的索引，从 0 开始。
        # @type Index: Integer
        # @param Embedding: 向量化结果，维度由所选模型决定。
        # @type Embedding: Array

        attr_accessor :Index, :Embedding

        def initialize(index=nil, embedding=nil)
          @Index = index
          @Embedding = embedding
        end

        def deserialize(params)
          @Index = params['Index']
          @Embedding = params['Embedding']
        end
      end

      # 敏感数据加密
      class Encryption < TencentCloud::Common::AbstractModel
        # @param CiphertextBlob: 有加密需求的用户，接入传入kms的CiphertextBlob（Base64编码），关于数据加密可查阅[敏感数据加密指引](https://cloud.tencent.com/document/product/866/106048)文档。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CiphertextBlob: String
        # @param Iv: 有加密需求的用户，传入CBC加密的初始向量（客户自定义字符串，长度16字符，Base64编码）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Iv: String
        # @param Algorithm: 加密使用的算法（支持'AES-256-CBC'、'SM4-GCM'），不传默认为'AES-256-CBC'
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Algorithm: String
        # @param TagList: SM4-GCM算法生成的消息摘要（校验消息完整性时使用）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TagList: Array
        # @param EncryptList: 在使用加密服务时，指定要被加密的字段。本接口默认为EncryptedBody
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EncryptList: Array

        attr_accessor :CiphertextBlob, :Iv, :Algorithm, :TagList, :EncryptList

        def initialize(ciphertextblob=nil, iv=nil, algorithm=nil, taglist=nil, encryptlist=nil)
          @CiphertextBlob = ciphertextblob
          @Iv = iv
          @Algorithm = algorithm
          @TagList = taglist
          @EncryptList = encryptlist
        end

        def deserialize(params)
          @CiphertextBlob = params['CiphertextBlob']
          @Iv = params['Iv']
          @Algorithm = params['Algorithm']
          @TagList = params['TagList']
          @EncryptList = params['EncryptList']
        end
      end

      # EnglishOCR请求参数结构体
      class EnglishOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。
        # 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。
        # 支持的图片大小：所下载图片经Base64编码后不超过 7M。图片下载时间不超过 3 秒。像素须介于20-10000px之间。
        # 图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。
        # 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。
        # 支持的图片大小：所下载图片经 Base64 编码后不超过 7M。图片下载时间不超过 3 秒。像素须介于20-10000px之间。
        # 图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。
        # 非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param EnableCoordPoint: 单词四点坐标开关，开启可返回图片中单词的四点坐标。
        # 该参数默认值为false。
        # @type EnableCoordPoint: Boolean
        # @param EnableCandWord: 候选字开关，开启可返回识别时多个可能的候选字（每个候选字对应其置信度）。
        # 该参数默认值为false。
        # @type EnableCandWord: Boolean
        # @param Preprocess: 预处理开关，功能是检测图片倾斜的角度，将原本倾斜的图片矫正。该参数默认值为true。
        # @type Preprocess: Boolean

        attr_accessor :ImageBase64, :ImageUrl, :EnableCoordPoint, :EnableCandWord, :Preprocess

        def initialize(imagebase64=nil, imageurl=nil, enablecoordpoint=nil, enablecandword=nil, preprocess=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @EnableCoordPoint = enablecoordpoint
          @EnableCandWord = enablecandword
          @Preprocess = preprocess
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @EnableCoordPoint = params['EnableCoordPoint']
          @EnableCandWord = params['EnableCandWord']
          @Preprocess = params['Preprocess']
        end
      end

      # EnglishOCR返回参数结构体
      class EnglishOCRResponse < TencentCloud::Common::AbstractModel
        # @param TextDetections: 检测到的文本信息，具体内容请点击左侧链接。
        # @type TextDetections: Array
        # @param Angel: 图片旋转角度（角度制），文本的水平方向为0°；顺时针为正，逆时针为负。点击查看<a href="https://cloud.tencent.com/document/product/866/45139">如何纠正倾斜文本</a>
        # @type Angel: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TextDetections, :Angel, :RequestId

        def initialize(textdetections=nil, angel=nil, requestid=nil)
          @TextDetections = textdetections
          @Angel = angel
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TextDetections'].nil?
            @TextDetections = []
            params['TextDetections'].each do |i|
              textdetectionen_tmp = TextDetectionEn.new
              textdetectionen_tmp.deserialize(i)
              @TextDetections << textdetectionen_tmp
            end
          end
          @Angel = params['Angel']
          @RequestId = params['RequestId']
        end
      end

      # 企业证照单个字段的内容
      class EnterpriseLicenseInfo < TencentCloud::Common::AbstractModel
        # @param Name: 识别出的字段名称（关键字），不同证件类型可能不同，证件类型包含企业登记证书、许可证书、企业执照、三证合一类证书；
        # 支持以下字段：统一社会信用代码、法定代表人、公司名称、公司地址、注册资金、企业类型、经营范围、成立日期、有效期、开办资金、经费来源、举办单位等；
        # @type Name: String
        # @param Value: 识别出的字段名称对应的值，也就是字段Name对应的字符串结果。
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

      # EnterpriseLicenseOCR请求参数结构体
      class EnterpriseLicenseOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。
        # 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。
        # 支持的图片大小：所下载图片经Base64编码后不超过 7M。图片下载时间不超过 3 秒。
        # 图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。
        # 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。
        # 支持的图片大小：所下载图片经 Base64 编码后不超过 7M。图片下载时间不超过 3 秒。
        # 图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。
        # 非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String

        attr_accessor :ImageBase64, :ImageUrl

        def initialize(imagebase64=nil, imageurl=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
        end
      end

      # EnterpriseLicenseOCR返回参数结构体
      class EnterpriseLicenseOCRResponse < TencentCloud::Common::AbstractModel
        # @param EnterpriseLicenseInfos: 企业证照识别结果，具体内容请点击左侧链接。
        # @type EnterpriseLicenseInfos: Array
        # @param Angle: 图片旋转角度（角度制），文本的水平方向为0°，顺时针为正，逆时针为负。
        # @type Angle: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EnterpriseLicenseInfos, :Angle, :RequestId

        def initialize(enterpriselicenseinfos=nil, angle=nil, requestid=nil)
          @EnterpriseLicenseInfos = enterpriselicenseinfos
          @Angle = angle
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['EnterpriseLicenseInfos'].nil?
            @EnterpriseLicenseInfos = []
            params['EnterpriseLicenseInfos'].each do |i|
              enterpriselicenseinfo_tmp = EnterpriseLicenseInfo.new
              enterpriselicenseinfo_tmp.deserialize(i)
              @EnterpriseLicenseInfos << enterpriselicenseinfo_tmp
            end
          end
          @Angle = params['Angle']
          @RequestId = params['RequestId']
        end
      end

      # EraseHandwrittenImageOCR请求参数结构体
      class EraseHandwrittenImageOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片/PDF的 Base64 值。要求Base64不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片/PDF的 Url 地址。要求图片经Base64编码后不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，默认值为1。
        # @type PdfPageNumber: Integer
        # @param Crop: 0表示关闭切边，默认为0
        # 1表示开启切边
        # @type Crop: Integer
        # @param Deskew: 0表示关闭弯曲矫正，默认为0
        # 1表示开启弯曲矫正
        # @type Deskew: Integer
        # @param Sharpen: 0表示关闭增强锐化，默认为0
        # 1表示开启增强锐化
        # @type Sharpen: Integer
        # @param Grayscale: 0表示返回黑白图像
        # 1表示返回彩色图像，默认为1
        # @type Grayscale: Integer

        attr_accessor :ImageBase64, :ImageUrl, :PdfPageNumber, :Crop, :Deskew, :Sharpen, :Grayscale

        def initialize(imagebase64=nil, imageurl=nil, pdfpagenumber=nil, crop=nil, deskew=nil, sharpen=nil, grayscale=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @PdfPageNumber = pdfpagenumber
          @Crop = crop
          @Deskew = deskew
          @Sharpen = sharpen
          @Grayscale = grayscale
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @PdfPageNumber = params['PdfPageNumber']
          @Crop = params['Crop']
          @Deskew = params['Deskew']
          @Sharpen = params['Sharpen']
          @Grayscale = params['Grayscale']
        end
      end

      # EraseHandwrittenImageOCR返回参数结构体
      class EraseHandwrittenImageOCRResponse < TencentCloud::Common::AbstractModel
        # @param Image: 图像处理后的jpg图片，base64格式
        # @type Image: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Image, :RequestId

        def initialize(image=nil, requestid=nil)
          @Image = image
          @RequestId = requestid
        end

        def deserialize(params)
          @Image = params['Image']
          @RequestId = params['RequestId']
        end
      end

      # EstateCertOCR请求参数结构体
      class EstateCertOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String

        attr_accessor :ImageBase64, :ImageUrl

        def initialize(imagebase64=nil, imageurl=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
        end
      end

      # EstateCertOCR返回参数结构体
      class EstateCertOCRResponse < TencentCloud::Common::AbstractModel
        # @param Obligee: 权利人
        # @type Obligee: String
        # @param Ownership: 共有情况
        # @type Ownership: String
        # @param Location: 坐落
        # @type Location: String
        # @param Unit: 不动产单元号
        # @type Unit: String
        # @param Type: 权利类型
        # @type Type: String
        # @param Property: 权利性质
        # @type Property: String
        # @param Usage: 用途
        # @type Usage: String
        # @param Area: 面积
        # @type Area: String
        # @param Term: 使用期限
        # @type Term: String
        # @param Other: 权利其他状况，多行会用换行符\n连接。
        # @type Other: String
        # @param Angle: 图片旋转角度
        # @type Angle: Float
        # @param Number: 不动产权号
        # @type Number: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Obligee, :Ownership, :Location, :Unit, :Type, :Property, :Usage, :Area, :Term, :Other, :Angle, :Number, :RequestId

        def initialize(obligee=nil, ownership=nil, location=nil, unit=nil, type=nil, property=nil, usage=nil, area=nil, term=nil, other=nil, angle=nil, number=nil, requestid=nil)
          @Obligee = obligee
          @Ownership = ownership
          @Location = location
          @Unit = unit
          @Type = type
          @Property = property
          @Usage = usage
          @Area = area
          @Term = term
          @Other = other
          @Angle = angle
          @Number = number
          @RequestId = requestid
        end

        def deserialize(params)
          @Obligee = params['Obligee']
          @Ownership = params['Ownership']
          @Location = params['Location']
          @Unit = params['Unit']
          @Type = params['Type']
          @Property = params['Property']
          @Usage = params['Usage']
          @Area = params['Area']
          @Term = params['Term']
          @Other = params['Other']
          @Angle = params['Angle']
          @Number = params['Number']
          @RequestId = params['RequestId']
        end
      end

      # ExtractDocAgent请求参数结构体
      class ExtractDocAgentRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片/PDF的 Base64 值。 要求图片/PDF经Base64编码后不超过 10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。 图片支持的像素范围：需介于20-10000px之间。 图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片/PDF的 Url 地址。 要求图片/PDF经Base64编码后不超过 10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。 图片支持的像素范围：需介于20-10000px之间。 图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String
        # @param ItemNames: <p>自定义抽取需要的字段名称、字段类型、字段提示词。</p>
        # @type ItemNames: Array
        # @param PdfPageNumber: <p>需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF时有效。</p>
        # @type PdfPageNumber: Integer
        # @param EnableCoord: <p>是否需要返回坐标</p><p>默认值：false</p>
        # @type EnableCoord: Boolean
        # @param EnableAudit: <p>是否需要开启审核逻辑(支持对字段配置比对内容和比对的语意规则)</p><p>默认值：false</p>
        # @type EnableAudit: Boolean

        attr_accessor :ImageBase64, :ImageUrl, :ItemNames, :PdfPageNumber, :EnableCoord, :EnableAudit

        def initialize(imagebase64=nil, imageurl=nil, itemnames=nil, pdfpagenumber=nil, enablecoord=nil, enableaudit=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @ItemNames = itemnames
          @PdfPageNumber = pdfpagenumber
          @EnableCoord = enablecoord
          @EnableAudit = enableaudit
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          unless params['ItemNames'].nil?
            @ItemNames = []
            params['ItemNames'].each do |i|
              itemnames_tmp = ItemNames.new
              itemnames_tmp.deserialize(i)
              @ItemNames << itemnames_tmp
            end
          end
          @PdfPageNumber = params['PdfPageNumber']
          @EnableCoord = params['EnableCoord']
          @EnableAudit = params['EnableAudit']
        end
      end

      # ExtractDocAgent返回参数结构体
      class ExtractDocAgentResponse < TencentCloud::Common::AbstractModel
        # @param Angle: <p>图片旋转角度(角度制)，文本的水平方向为 0；顺时针为正，逆时针为负。</p>
        # @type Angle: Float
        # @param StructuralList: <p>配置结构化文本信息。</p>
        # @type StructuralList: Array
        # @param ErrorCode: <p>任务执行错误码。当任务状态不为 FAIL 时，该值为&quot;&quot;。</p>
        # @type ErrorCode: String
        # @param ErrorMessage: <p>任务执行错误信息。当任务状态不为 FAIL 时，该值为&quot;&quot;。</p>
        # @type ErrorMessage: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Angle, :StructuralList, :ErrorCode, :ErrorMessage, :RequestId

        def initialize(angle=nil, structurallist=nil, errorcode=nil, errormessage=nil, requestid=nil)
          @Angle = angle
          @StructuralList = structurallist
          @ErrorCode = errorcode
          @ErrorMessage = errormessage
          @RequestId = requestid
        end

        def deserialize(params)
          @Angle = params['Angle']
          unless params['StructuralList'].nil?
            @StructuralList = []
            params['StructuralList'].each do |i|
              groupinfo_tmp = GroupInfo.new
              groupinfo_tmp.deserialize(i)
              @StructuralList << groupinfo_tmp
            end
          end
          @ErrorCode = params['ErrorCode']
          @ErrorMessage = params['ErrorMessage']
          @RequestId = params['RequestId']
        end
      end

      # ExtractDocBasic请求参数结构体
      class ExtractDocBasicRequest < TencentCloud::Common::AbstractModel
        # @param ImageUrl: 图片/PDF的 Url 地址。要求图片经Base64编码后不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param ImageBase64: 图片/PDF的 Base64 值。要求Base64不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param IsPdf: 是否开启PDF识别，默认值为false，开启后可同时支持图片和PDF的识别。
        # @type IsPdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer
        # @param ItemNames: 自定义结构化功能需返回的字段名称，例：
        # 若客户只想返回姓名、性别两个字段的识别结果，则输入
        # ItemNames=["姓名","性别"]
        # @type ItemNames: Array
        # @param ReturnFullText: 是否开启全文字段识别
        # @type ReturnFullText: Boolean
        # @param ConfigId: 配置id支持：
        # General -- 通用场景
        # GeneralNoDate -- 无后处理日期格式模版
        # OnlineTaxiItinerary -- 网约车行程单
        # RideHailingDriverLicense -- 网约车驾驶证
        # RideHailingTransportLicense -- 网约车运输证
        # WayBill -- 快递运单
        # AccountOpeningPermit -- 银行开户许可证
        # InvoiceEng -- 国际发票模板
        # Coin --钱币识别模板
        # OnboardingDocuments -- 入职材料识别
        # PropertyOwnershipCertificate -- 房产证识别
        # RealEstateCertificate --不动产权证识别
        # HouseEncumbranceCertificate -- 他权证识别
        # CarInsurance -- 车险保单
        # MultiRealEstateCertificate -- 房产证、不动产证、产权证等材料合一模板
        # @type ConfigId: String
        # @param EnableSealRecognize: 是否打开印章识别
        # @type EnableSealRecognize: Boolean

        attr_accessor :ImageUrl, :ImageBase64, :IsPdf, :PdfPageNumber, :ItemNames, :ReturnFullText, :ConfigId, :EnableSealRecognize

        def initialize(imageurl=nil, imagebase64=nil, ispdf=nil, pdfpagenumber=nil, itemnames=nil, returnfulltext=nil, configid=nil, enablesealrecognize=nil)
          @ImageUrl = imageurl
          @ImageBase64 = imagebase64
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
          @ItemNames = itemnames
          @ReturnFullText = returnfulltext
          @ConfigId = configid
          @EnableSealRecognize = enablesealrecognize
        end

        def deserialize(params)
          @ImageUrl = params['ImageUrl']
          @ImageBase64 = params['ImageBase64']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
          @ItemNames = params['ItemNames']
          @ReturnFullText = params['ReturnFullText']
          @ConfigId = params['ConfigId']
          @EnableSealRecognize = params['EnableSealRecognize']
        end
      end

      # ExtractDocBasic返回参数结构体
      class ExtractDocBasicResponse < TencentCloud::Common::AbstractModel
        # @param Angle: 图片旋转角度(角度制)，文本的水平方向
        # 为 0；顺时针为正，逆时针为负
        # @type Angle: Float
        # @param StructuralList: 配置结构化文本信息
        # @type StructuralList: Array
        # @param WordList: 还原文本信息
        # @type WordList: Array
        # @param SealInfos: 全部印章信息
        # @type SealInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Angle, :StructuralList, :WordList, :SealInfos, :RequestId

        def initialize(angle=nil, structurallist=nil, wordlist=nil, sealinfos=nil, requestid=nil)
          @Angle = angle
          @StructuralList = structurallist
          @WordList = wordlist
          @SealInfos = sealinfos
          @RequestId = requestid
        end

        def deserialize(params)
          @Angle = params['Angle']
          unless params['StructuralList'].nil?
            @StructuralList = []
            params['StructuralList'].each do |i|
              groupinfo_tmp = GroupInfo.new
              groupinfo_tmp.deserialize(i)
              @StructuralList << groupinfo_tmp
            end
          end
          unless params['WordList'].nil?
            @WordList = []
            params['WordList'].each do |i|
              worditem_tmp = WordItem.new
              worditem_tmp.deserialize(i)
              @WordList << worditem_tmp
            end
          end
          unless params['SealInfos'].nil?
            @SealInfos = []
            params['SealInfos'].each do |i|
              sealinfo_tmp = SealInfo.new
              sealinfo_tmp.deserialize(i)
              @SealInfos << sealinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # ExtractDocMulti请求参数结构体
      class ExtractDocMultiRequest < TencentCloud::Common::AbstractModel
        # @param ImageUrl: <p>图片/PDF的 Url 地址。要求图片经Base64编码后不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String
        # @param ImageBase64: <p>图片/PDF的 Base64 值。要求Base64不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param PdfPageNumber: <p>需要识别的PDF页面的对应页码，仅支持PDF单页识别。</p>
        # @type PdfPageNumber: Integer
        # @param ItemNames: <p>自定义结构化功能需返回的字段名称，例：若客户想新增返回姓名、性别两个字段的识别结果，则输入ItemNames=[&quot;姓名&quot;,&quot;性别&quot;]</p>
        # @type ItemNames: Array
        # @param ItemNamesShowMode: <p>true：仅输出自定义字段<br>false：输出默认字段+自定义字段<br>默认true</p>
        # @type ItemNamesShowMode: Boolean
        # @param ReturnFullText: <p>是否开启全文字段识别</p>
        # @type ReturnFullText: Boolean
        # @param ConfigId: <p>配置id支持：<br>General -- 通用场景<br>InvoiceEng -- 国际invoice模板<br>WayBillEng --海运订单模板<br>CustomsDeclaration -- 进出口报关单<br>WeightNote -- 磅单<br>MedicalMeter -- 血压仪表识别<br>BillOfLading -- 海运提单<br>EntrustmentBook -- 海运托书<br>Statement -- 对账单识别模板<br>BookingConfirmation -- 配舱通知书识别模板<br>AirWayBill -- 航空运单识别模板<br>Table -- 表格模板<br>SteelLabel -- 实物标签识别模板<br>CarInsurance -- 车辆保险单识别模板<br>MultiRealEstateCertificate -- 房产材料识别模板<br>MultiRealEstateMaterial -- 房产证明识别模板<br>HongKongUtilityBill -- 中国香港水电煤单识别模板<br>OverseasCheques -- 海外支票<br>RegistrationCertificate -- 备案证<br>u200bGridPhoto -- 电网系统照片<br>u200bSignaturePage -- 签署页<br>u200bSalesDeliveryNote -- 销售发货单</p>
        # @type ConfigId: String
        # @param EnableCoord: <p>是否开启全文字段坐标值的识别</p>
        # @type EnableCoord: Boolean
        # @param OutputParentKey: <p>是否开启父子key识别，默认是</p>
        # @type OutputParentKey: Boolean
        # @param ConfigAdvanced: <p>模板的单个属性配置</p>
        # @type ConfigAdvanced: :class:`Tencentcloud::Ocr.v20181119.models.ConfigAdvanced`
        # @param OutputLanguage: <p>cn时，添加的key为中文<br>en时，添加的key为英语</p>
        # @type OutputLanguage: String
        # @param NewItemNames: <p>自定义抽取需要的字段名称、字段类型、字段提示词</p>
        # @type NewItemNames: Array
        # @param MultiModelVersion: <p>文档抽取（多模态）识别服务所用的算法模型版本<br>-目前入参支持“1.0”和“2.0“两个输入。</p><ul><li>2026年7月20日开始，默认为“2.0”，之前使用过本接口的账号若未填写本参数默认为“1.0”。</li><li>2026年7月20日后开通服务的账号仅支持输入“2.0”。</li><li>不同算法模型版本对应的文档抽取识别算法不同，新版本的整体效果会优于旧版本，建议使用“2.0”版本。<br>示例值：2.0</li></ul>
        # @type MultiModelVersion: String

        attr_accessor :ImageUrl, :ImageBase64, :PdfPageNumber, :ItemNames, :ItemNamesShowMode, :ReturnFullText, :ConfigId, :EnableCoord, :OutputParentKey, :ConfigAdvanced, :OutputLanguage, :NewItemNames, :MultiModelVersion

        def initialize(imageurl=nil, imagebase64=nil, pdfpagenumber=nil, itemnames=nil, itemnamesshowmode=nil, returnfulltext=nil, configid=nil, enablecoord=nil, outputparentkey=nil, configadvanced=nil, outputlanguage=nil, newitemnames=nil, multimodelversion=nil)
          @ImageUrl = imageurl
          @ImageBase64 = imagebase64
          @PdfPageNumber = pdfpagenumber
          @ItemNames = itemnames
          @ItemNamesShowMode = itemnamesshowmode
          @ReturnFullText = returnfulltext
          @ConfigId = configid
          @EnableCoord = enablecoord
          @OutputParentKey = outputparentkey
          @ConfigAdvanced = configadvanced
          @OutputLanguage = outputlanguage
          @NewItemNames = newitemnames
          @MultiModelVersion = multimodelversion
        end

        def deserialize(params)
          @ImageUrl = params['ImageUrl']
          @ImageBase64 = params['ImageBase64']
          @PdfPageNumber = params['PdfPageNumber']
          @ItemNames = params['ItemNames']
          @ItemNamesShowMode = params['ItemNamesShowMode']
          @ReturnFullText = params['ReturnFullText']
          @ConfigId = params['ConfigId']
          @EnableCoord = params['EnableCoord']
          @OutputParentKey = params['OutputParentKey']
          unless params['ConfigAdvanced'].nil?
            @ConfigAdvanced = ConfigAdvanced.new
            @ConfigAdvanced.deserialize(params['ConfigAdvanced'])
          end
          @OutputLanguage = params['OutputLanguage']
          unless params['NewItemNames'].nil?
            @NewItemNames = []
            params['NewItemNames'].each do |i|
              itemnames_tmp = ItemNames.new
              itemnames_tmp.deserialize(i)
              @NewItemNames << itemnames_tmp
            end
          end
          @MultiModelVersion = params['MultiModelVersion']
        end
      end

      # ExtractDocMulti返回参数结构体
      class ExtractDocMultiResponse < TencentCloud::Common::AbstractModel
        # @param Angle: <p>图片旋转角度(角度制)，文本的水平方向为 0；顺时针为正，逆时针为负</p>
        # @type Angle: Float
        # @param StructuralList: <p>配置结构化文本信息</p>
        # @type StructuralList: Array
        # @param WordList: <p>还原文本信息</p>
        # @type WordList: Array
        # @param TokenNum: <p>样本识别字段数</p>
        # @type TokenNum: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Angle, :StructuralList, :WordList, :TokenNum, :RequestId

        def initialize(angle=nil, structurallist=nil, wordlist=nil, tokennum=nil, requestid=nil)
          @Angle = angle
          @StructuralList = structurallist
          @WordList = wordlist
          @TokenNum = tokennum
          @RequestId = requestid
        end

        def deserialize(params)
          @Angle = params['Angle']
          unless params['StructuralList'].nil?
            @StructuralList = []
            params['StructuralList'].each do |i|
              groupinfo_tmp = GroupInfo.new
              groupinfo_tmp.deserialize(i)
              @StructuralList << groupinfo_tmp
            end
          end
          unless params['WordList'].nil?
            @WordList = []
            params['WordList'].each do |i|
              worditem_tmp = WordItem.new
              worditem_tmp.deserialize(i)
              @WordList << worditem_tmp
            end
          end
          @TokenNum = params['TokenNum']
          @RequestId = params['RequestId']
        end
      end

      # 用于展示抽取出的信息
      class FieldsInfo < TencentCloud::Common::AbstractModel
        # @param KeyName: <p>用户自定义的提取字段名。</p>
        # @type KeyName: String
        # @param KeyPrompt: <p>用户自定义的提取字段名的提示词。</p>
        # @type KeyPrompt: String
        # @param KeyValue: <p>出参字段对应的值。</p><p>注意：此字段可能返回 null，表示取不到有效值。</p>
        # @type KeyValue: String
        # @param KeyType: <p>出参类型。</p><p>注：与入参对应同个值。</p>
        # @type KeyType: Integer
        # @param Polygon: <p>文本行坐标，以四个顶点坐标表示。</p><p>注：仅当入参EnableCoord不为null时生效，默认是false。</p>
        # @type Polygon: :class:`Tencentcloud::Ocr.v20181119.models.CoordList`
        # @param SubItems: <p>嵌套FieldsInfo结构，仅当KeyType=1时有效。</p>
        # @type SubItems: Array

        attr_accessor :KeyName, :KeyPrompt, :KeyValue, :KeyType, :Polygon, :SubItems

        def initialize(keyname=nil, keyprompt=nil, keyvalue=nil, keytype=nil, polygon=nil, subitems=nil)
          @KeyName = keyname
          @KeyPrompt = keyprompt
          @KeyValue = keyvalue
          @KeyType = keytype
          @Polygon = polygon
          @SubItems = subitems
        end

        def deserialize(params)
          @KeyName = params['KeyName']
          @KeyPrompt = params['KeyPrompt']
          @KeyValue = params['KeyValue']
          @KeyType = params['KeyType']
          unless params['Polygon'].nil?
            @Polygon = CoordList.new
            @Polygon.deserialize(params['Polygon'])
          end
          unless params['SubItems'].nil?
            @SubItems = []
            params['SubItems'].each do |i|
              subitemgroup_tmp = SubItemGroup.new
              subitemgroup_tmp.deserialize(i)
              @SubItems << subitemgroup_tmp
            end
          end
        end
      end

      # 财务票据查验返回结果
      class FinancialBill < TencentCloud::Common::AbstractModel
        # @param Code: 票据代码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Code: String
        # @param Number: 票据号码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Number: String
        # @param BuyerTaxID: 缴款人纳税识别号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BuyerTaxID: String
        # @param CheckCode: 校验码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CheckCode: String
        # @param Buyer: 缴款人
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Buyer: String
        # @param Date: 开票日期
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Date: String
        # @param SellerCompany: 收款单位
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SellerCompany: String
        # @param Reviewer: 复核人
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Reviewer: String
        # @param Seller: 收款人
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Seller: String
        # @param Title: 票据名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Title: String
        # @param Total: 金额合计
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: String
        # @param TotalCn: 金额合计中文大写
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCn: String
        # @param RushRedStateCode: 冲红
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RushRedStateCode: String
        # @param RushRedDate: 冲红日期
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RushRedDate: String
        # @param RushRedTime: 冲红时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RushRedTime: String
        # @param RushRedReason: 冲红原因
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RushRedReason: String
        # @param FinancialBillItems: 项目明细
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FinancialBillItems: Array
        # @param FinancialBillItemDetails: 项目清单
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FinancialBillItemDetails: Array

        attr_accessor :Code, :Number, :BuyerTaxID, :CheckCode, :Buyer, :Date, :SellerCompany, :Reviewer, :Seller, :Title, :Total, :TotalCn, :RushRedStateCode, :RushRedDate, :RushRedTime, :RushRedReason, :FinancialBillItems, :FinancialBillItemDetails

        def initialize(code=nil, number=nil, buyertaxid=nil, checkcode=nil, buyer=nil, date=nil, sellercompany=nil, reviewer=nil, seller=nil, title=nil, total=nil, totalcn=nil, rushredstatecode=nil, rushreddate=nil, rushredtime=nil, rushredreason=nil, financialbillitems=nil, financialbillitemdetails=nil)
          @Code = code
          @Number = number
          @BuyerTaxID = buyertaxid
          @CheckCode = checkcode
          @Buyer = buyer
          @Date = date
          @SellerCompany = sellercompany
          @Reviewer = reviewer
          @Seller = seller
          @Title = title
          @Total = total
          @TotalCn = totalcn
          @RushRedStateCode = rushredstatecode
          @RushRedDate = rushreddate
          @RushRedTime = rushredtime
          @RushRedReason = rushredreason
          @FinancialBillItems = financialbillitems
          @FinancialBillItemDetails = financialbillitemdetails
        end

        def deserialize(params)
          @Code = params['Code']
          @Number = params['Number']
          @BuyerTaxID = params['BuyerTaxID']
          @CheckCode = params['CheckCode']
          @Buyer = params['Buyer']
          @Date = params['Date']
          @SellerCompany = params['SellerCompany']
          @Reviewer = params['Reviewer']
          @Seller = params['Seller']
          @Title = params['Title']
          @Total = params['Total']
          @TotalCn = params['TotalCn']
          @RushRedStateCode = params['RushRedStateCode']
          @RushRedDate = params['RushRedDate']
          @RushRedTime = params['RushRedTime']
          @RushRedReason = params['RushRedReason']
          unless params['FinancialBillItems'].nil?
            @FinancialBillItems = []
            params['FinancialBillItems'].each do |i|
              financialbillitem_tmp = FinancialBillItem.new
              financialbillitem_tmp.deserialize(i)
              @FinancialBillItems << financialbillitem_tmp
            end
          end
          unless params['FinancialBillItemDetails'].nil?
            @FinancialBillItemDetails = []
            params['FinancialBillItemDetails'].each do |i|
              financialbillitemdetails_tmp = FinancialBillItemDetails.new
              financialbillitemdetails_tmp.deserialize(i)
              @FinancialBillItemDetails << financialbillitemdetails_tmp
            end
          end
        end
      end

      # 财务票据查验返回结果-项目明细
      class FinancialBillItem < TencentCloud::Common::AbstractModel
        # @param ItemID: 项目编号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ItemID: String
        # @param Name: 项目名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Unit: 单位
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Unit: String
        # @param Quantity: 数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Quantity: String
        # @param Standard: 规格标准
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Standard: String
        # @param Total: 金额
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: String
        # @param SerialNumber: 项目序号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SerialNumber: String
        # @param Remark: 备注
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Remark: String

        attr_accessor :ItemID, :Name, :Unit, :Quantity, :Standard, :Total, :SerialNumber, :Remark

        def initialize(itemid=nil, name=nil, unit=nil, quantity=nil, standard=nil, total=nil, serialnumber=nil, remark=nil)
          @ItemID = itemid
          @Name = name
          @Unit = unit
          @Quantity = quantity
          @Standard = standard
          @Total = total
          @SerialNumber = serialnumber
          @Remark = remark
        end

        def deserialize(params)
          @ItemID = params['ItemID']
          @Name = params['Name']
          @Unit = params['Unit']
          @Quantity = params['Quantity']
          @Standard = params['Standard']
          @Total = params['Total']
          @SerialNumber = params['SerialNumber']
          @Remark = params['Remark']
        end
      end

      # 财务票据查验返回结果-项目清单
      class FinancialBillItemDetails < TencentCloud::Common::AbstractModel
        # @param ItemID: 项目编号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ItemID: String
        # @param Name: 项目名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Unit: 单位
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Unit: String
        # @param Quantity: 数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Quantity: String
        # @param Standard: 规格标准
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Standard: String
        # @param Total: 金额
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: String
        # @param SerialNumber: 项目序号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SerialNumber: String
        # @param Remark: 备注
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Remark: String

        attr_accessor :ItemID, :Name, :Unit, :Quantity, :Standard, :Total, :SerialNumber, :Remark

        def initialize(itemid=nil, name=nil, unit=nil, quantity=nil, standard=nil, total=nil, serialnumber=nil, remark=nil)
          @ItemID = itemid
          @Name = name
          @Unit = unit
          @Quantity = quantity
          @Standard = standard
          @Total = total
          @SerialNumber = serialnumber
          @Remark = remark
        end

        def deserialize(params)
          @ItemID = params['ItemID']
          @Name = params['Name']
          @Unit = params['Unit']
          @Quantity = params['Quantity']
          @Standard = params['Standard']
          @Total = params['Total']
          @SerialNumber = params['SerialNumber']
          @Remark = params['Remark']
        end
      end

      # 机票行程卡条目
      class FlightItem < TencentCloud::Common::AbstractModel
        # @param TerminalGetOn: 出发航站楼
        # @type TerminalGetOn: String
        # @param TerminalGetOff: 到达航站楼
        # @type TerminalGetOff: String
        # @param Carrier: 承运人
        # @type Carrier: String
        # @param FlightNumber: 航班号
        # @type FlightNumber: String
        # @param Seat: 座位等级
        # @type Seat: String
        # @param DateGetOn: 乘机日期
        # @type DateGetOn: String
        # @param TimeGetOn: 乘机时间
        # @type TimeGetOn: String
        # @param StationGetOn: 出发站
        # @type StationGetOn: String
        # @param StationGetOff: 到达站
        # @type StationGetOff: String
        # @param Allow: 免费行李
        # @type Allow: String
        # @param FareBasis: 客票级别/客票类别
        # @type FareBasis: String

        attr_accessor :TerminalGetOn, :TerminalGetOff, :Carrier, :FlightNumber, :Seat, :DateGetOn, :TimeGetOn, :StationGetOn, :StationGetOff, :Allow, :FareBasis

        def initialize(terminalgeton=nil, terminalgetoff=nil, carrier=nil, flightnumber=nil, seat=nil, dategeton=nil, timegeton=nil, stationgeton=nil, stationgetoff=nil, allow=nil, farebasis=nil)
          @TerminalGetOn = terminalgeton
          @TerminalGetOff = terminalgetoff
          @Carrier = carrier
          @FlightNumber = flightnumber
          @Seat = seat
          @DateGetOn = dategeton
          @TimeGetOn = timegeton
          @StationGetOn = stationgeton
          @StationGetOff = stationgetoff
          @Allow = allow
          @FareBasis = farebasis
        end

        def deserialize(params)
          @TerminalGetOn = params['TerminalGetOn']
          @TerminalGetOff = params['TerminalGetOff']
          @Carrier = params['Carrier']
          @FlightNumber = params['FlightNumber']
          @Seat = params['Seat']
          @DateGetOn = params['DateGetOn']
          @TimeGetOn = params['TimeGetOn']
          @StationGetOn = params['StationGetOn']
          @StationGetOff = params['StationGetOff']
          @Allow = params['Allow']
          @FareBasis = params['FareBasis']
        end
      end

      # 机票详细信息元组
      class FlightItemInfo < TencentCloud::Common::AbstractModel
        # @param TerminalGetOn: 出发站
        # @type TerminalGetOn: String
        # @param TerminalGetOff: 到达站
        # @type TerminalGetOff: String
        # @param Carrier: 承运人
        # @type Carrier: String
        # @param FlightNumber: 航班号
        # @type FlightNumber: String
        # @param Seat: 座位等级
        # @type Seat: String
        # @param DateGetOn: 乘机日期
        # @type DateGetOn: String
        # @param TimeGetOn: 乘机时间
        # @type TimeGetOn: String
        # @param FareBasis: 客票级别/客票类别
        # @type FareBasis: String
        # @param Allow: 免费行李额
        # @type Allow: String
        # @param DateStart: 客票生效日期
        # @type DateStart: String
        # @param DateEnd: 有效截止日期
        # @type DateEnd: String

        attr_accessor :TerminalGetOn, :TerminalGetOff, :Carrier, :FlightNumber, :Seat, :DateGetOn, :TimeGetOn, :FareBasis, :Allow, :DateStart, :DateEnd

        def initialize(terminalgeton=nil, terminalgetoff=nil, carrier=nil, flightnumber=nil, seat=nil, dategeton=nil, timegeton=nil, farebasis=nil, allow=nil, datestart=nil, dateend=nil)
          @TerminalGetOn = terminalgeton
          @TerminalGetOff = terminalgetoff
          @Carrier = carrier
          @FlightNumber = flightnumber
          @Seat = seat
          @DateGetOn = dategeton
          @TimeGetOn = timegeton
          @FareBasis = farebasis
          @Allow = allow
          @DateStart = datestart
          @DateEnd = dateend
        end

        def deserialize(params)
          @TerminalGetOn = params['TerminalGetOn']
          @TerminalGetOff = params['TerminalGetOff']
          @Carrier = params['Carrier']
          @FlightNumber = params['FlightNumber']
          @Seat = params['Seat']
          @DateGetOn = params['DateGetOn']
          @TimeGetOn = params['TimeGetOn']
          @FareBasis = params['FareBasis']
          @Allow = params['Allow']
          @DateStart = params['DateStart']
          @DateEnd = params['DateEnd']
        end
      end

      # GeneralAccurateOCR请求参数结构体
      class GeneralAccurateOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片/PDF的 Base64 值。要求图片经Base64编码后不超过 10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片/PDF的 Url 地址。要求图片经Base64编码后不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String
        # @param IsWords: <p>是否返回单字信息，默认值为false，注：仅ConfigID配置为OCR时支持。</p>
        # @type IsWords: Boolean
        # @param EnableDetectSplit: <p>是否开启原图切图检测功能，开启后可提升“整图面积大，但单字符占比面积小”（例如：试卷）场景下的识别效果，默认关，注：仅ConfigID配置为OCR时支持。</p>
        # @type EnableDetectSplit: Boolean
        # @param IsPdf: <p>是否开启PDF识别，默认值为false，开启后可同时支持图片和PDF的识别。</p>
        # @type IsPdf: Boolean
        # @param PdfPageNumber: <p>需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。</p>
        # @type PdfPageNumber: Integer
        # @param EnableDetectText: <p>文本检测开关，默认为true。设置为false可直接进行单行识别，适用于仅包含正向单行文本的图片场景。</p>
        # @type EnableDetectText: Boolean
        # @param ConfigID: <p>配置ID支持： OCR -- 通用场景 MulOCR--多语种场景，默认值为OCR</p>
        # @type ConfigID: String
        # @param WordsType: <p>需要识别的文字类型，默认识别全部类型的文字。 0：自动识别全部类型文字 1：仅识别手写体文字 2：仅识别印刷体文字</p><p>当config id=OCR 且 iswords 是false 时 才生效</p>
        # @type WordsType: String

        attr_accessor :ImageBase64, :ImageUrl, :IsWords, :EnableDetectSplit, :IsPdf, :PdfPageNumber, :EnableDetectText, :ConfigID, :WordsType

        def initialize(imagebase64=nil, imageurl=nil, iswords=nil, enabledetectsplit=nil, ispdf=nil, pdfpagenumber=nil, enabledetecttext=nil, configid=nil, wordstype=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @IsWords = iswords
          @EnableDetectSplit = enabledetectsplit
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
          @EnableDetectText = enabledetecttext
          @ConfigID = configid
          @WordsType = wordstype
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @IsWords = params['IsWords']
          @EnableDetectSplit = params['EnableDetectSplit']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
          @EnableDetectText = params['EnableDetectText']
          @ConfigID = params['ConfigID']
          @WordsType = params['WordsType']
        end
      end

      # GeneralAccurateOCR返回参数结构体
      class GeneralAccurateOCRResponse < TencentCloud::Common::AbstractModel
        # @param TextDetections: <p>检测到的文本信息，包括文本行内容、置信度、文本行坐标以及文本行旋转纠正后的坐标，具体内容请点击左侧链接。</p>
        # @type TextDetections: Array
        # @param Angel: <p>图片旋转角度（角度制），文本的水平方向为0°；顺时针为正，逆时针为负。点击查看<a href="https://cloud.tencent.com/document/product/866/45139">如何纠正倾斜文本</a></p>
        # @type Angel: Float
        # @param Angle: <p>图片旋转角度（角度制），文本的水平方向为0°；顺时针为正，逆时针为负。点击查看<a href="https://cloud.tencent.com/document/product/866/45139">如何纠正倾斜文本</a></p>
        # @type Angle: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TextDetections, :Angel, :Angle, :RequestId
        extend Gem::Deprecate
        deprecate :Angel, :none, 2026, 12
        deprecate :Angel=, :none, 2026, 12

        def initialize(textdetections=nil, angel=nil, angle=nil, requestid=nil)
          @TextDetections = textdetections
          @Angel = angel
          @Angle = angle
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TextDetections'].nil?
            @TextDetections = []
            params['TextDetections'].each do |i|
              textdetection_tmp = TextDetection.new
              textdetection_tmp.deserialize(i)
              @TextDetections << textdetection_tmp
            end
          end
          @Angel = params['Angel']
          @Angle = params['Angle']
          @RequestId = params['RequestId']
        end
      end

      # GeneralBasicOCR请求参数结构体
      class GeneralBasicOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片/PDF的 Base64 值。要求图片/PDF经Base64编码后不超过 10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片/PDF的 Url 地址。要求图片/PDF经Base64编码后不超过 10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param Scene: 保留字段。
        # @type Scene: String
        # @param LanguageType: 识别语言类型。
        # 支持自动识别语言类型，同时支持自选语言种类，默认中英文混合(zh)，各种语言均支持与英文混合的文字识别。
        # 可选值：
        # zh：中英混合
        # zh_rare：支持英文、数字、中文生僻字、繁体字，特殊符号等
        # auto：自动
        # mix：多语言混排场景中,自动识别混合语言的文本
        # jap：日语
        # kor：韩语
        # spa：西班牙语
        # fre：法语
        # ger：德语
        # por：葡萄牙语
        # vie：越语
        # may：马来语
        # rus：俄语
        # ita：意大利语
        # hol：荷兰语
        # swe：瑞典语
        # fin：芬兰语
        # dan：丹麦语
        # nor：挪威语
        # hun：匈牙利语
        # tha：泰语
        # hi：印地语
        # ara：阿拉伯语
        # @type LanguageType: String
        # @param IsPdf: 是否开启PDF识别，默认值为false，开启后可同时支持图片和PDF的识别。
        # @type IsPdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer
        # @param IsWords: 是否返回单字信息，默认关
        # @type IsWords: Boolean

        attr_accessor :ImageBase64, :ImageUrl, :Scene, :LanguageType, :IsPdf, :PdfPageNumber, :IsWords

        def initialize(imagebase64=nil, imageurl=nil, scene=nil, languagetype=nil, ispdf=nil, pdfpagenumber=nil, iswords=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @Scene = scene
          @LanguageType = languagetype
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
          @IsWords = iswords
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @Scene = params['Scene']
          @LanguageType = params['LanguageType']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
          @IsWords = params['IsWords']
        end
      end

      # GeneralBasicOCR返回参数结构体
      class GeneralBasicOCRResponse < TencentCloud::Common::AbstractModel
        # @param TextDetections: 检测到的文本信息，包括文本行内容、置信度、文本行坐标以及文本行旋转纠正后的坐标，具体内容请点击左侧链接。
        # @type TextDetections: Array
        # @param Language: 检测到的语言类型，目前支持的语言类型参考入参LanguageType说明。
        # @type Language: String
        # @param Angel: 图片旋转角度（角度制），文本的水平方向为0°；顺时针为正，逆时针为负。点击查看<a href="https://cloud.tencent.com/document/product/866/45139">如何纠正倾斜文本</a>
        # @type Angel: Float
        # @param PdfPageSize: 图片为PDF时，返回PDF的总页数，默认为0
        # @type PdfPageSize: Integer
        # @param Angle: 图片旋转角度（角度制），文本的水平方向为0°；顺时针为正，逆时针为负。点击查看<a href="https://cloud.tencent.com/document/product/866/45139">如何纠正倾斜文本</a>
        # @type Angle: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TextDetections, :Language, :Angel, :PdfPageSize, :Angle, :RequestId
        extend Gem::Deprecate
        deprecate :Angel, :none, 2026, 12
        deprecate :Angel=, :none, 2026, 12

        def initialize(textdetections=nil, language=nil, angel=nil, pdfpagesize=nil, angle=nil, requestid=nil)
          @TextDetections = textdetections
          @Language = language
          @Angel = angel
          @PdfPageSize = pdfpagesize
          @Angle = angle
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TextDetections'].nil?
            @TextDetections = []
            params['TextDetections'].each do |i|
              textdetection_tmp = TextDetection.new
              textdetection_tmp.deserialize(i)
              @TextDetections << textdetection_tmp
            end
          end
          @Language = params['Language']
          @Angel = params['Angel']
          @PdfPageSize = params['PdfPageSize']
          @Angle = params['Angle']
          @RequestId = params['RequestId']
        end
      end

      # 通用卡证鉴伪告警信息
      class GeneralCardWarnInfo < TencentCloud::Common::AbstractModel
        # @param IsWarn: 是否存在该告警
        # @type IsWarn: Boolean
        # @param RiskConfidence: 风险程度
        # @type RiskConfidence: Float
        # @param Polygon: 告警位置四点坐标
        # @type Polygon: Array

        attr_accessor :IsWarn, :RiskConfidence, :Polygon

        def initialize(iswarn=nil, riskconfidence=nil, polygon=nil)
          @IsWarn = iswarn
          @RiskConfidence = riskconfidence
          @Polygon = polygon
        end

        def deserialize(params)
          @IsWarn = params['IsWarn']
          @RiskConfidence = params['RiskConfidence']
          unless params['Polygon'].nil?
            @Polygon = []
            params['Polygon'].each do |i|
              polygon_tmp = Polygon.new
              polygon_tmp.deserialize(i)
              @Polygon << polygon_tmp
            end
          end
        end
      end

      # GeneralEfficientOCR请求参数结构体
      class GeneralEfficientOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。
        # 要求图片经Base64编码后不超过 7M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP格式。
        # 图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。
        # 要求图片经Base64编码后不超过 7M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP格式。
        # 图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String

        attr_accessor :ImageBase64, :ImageUrl

        def initialize(imagebase64=nil, imageurl=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
        end
      end

      # GeneralEfficientOCR返回参数结构体
      class GeneralEfficientOCRResponse < TencentCloud::Common::AbstractModel
        # @param TextDetections: 检测到的文本信息，包括文本行内容、置信度、文本行坐标以及文本行旋转纠正后的坐标，具体内容请点击左侧链接。
        # @type TextDetections: Array
        # @param Angel: 图片旋转角度（角度制），文本的水平方向为0°；顺时针为正，逆时针为负。点击查看<a href="https://cloud.tencent.com/document/product/866/45139">如何纠正倾斜文本</a>
        # @type Angel: Float
        # @param Angle: 图片旋转角度（角度制），文本的水平方向为0°；顺时针为正，逆时针为负。点击查看<a href="https://cloud.tencent.com/document/product/866/45139">如何纠正倾斜文本</a>
        # @type Angle: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TextDetections, :Angel, :Angle, :RequestId
        extend Gem::Deprecate
        deprecate :Angel, :none, 2026, 12
        deprecate :Angel=, :none, 2026, 12

        def initialize(textdetections=nil, angel=nil, angle=nil, requestid=nil)
          @TextDetections = textdetections
          @Angel = angel
          @Angle = angle
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TextDetections'].nil?
            @TextDetections = []
            params['TextDetections'].each do |i|
              textdetection_tmp = TextDetection.new
              textdetection_tmp.deserialize(i)
              @TextDetections << textdetection_tmp
            end
          end
          @Angel = params['Angel']
          @Angle = params['Angle']
          @RequestId = params['RequestId']
        end
      end

      # GeneralFastOCR请求参数结构体
      class GeneralFastOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。
        # 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。
        # 支持的图片大小：所下载图片经Base64编码后不超过 7M。图片下载时间不超过 3 秒。
        # 图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。
        # 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。
        # 支持的图片大小：所下载图片经 Base64 编码后不超过 7M。图片下载时间不超过 3 秒。
        # 图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。
        # 非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param IsPdf: 是否开启PDF识别，默认值为false，开启后可同时支持图片和PDF的识别。
        # @type IsPdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer

        attr_accessor :ImageBase64, :ImageUrl, :IsPdf, :PdfPageNumber

        def initialize(imagebase64=nil, imageurl=nil, ispdf=nil, pdfpagenumber=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
        end
      end

      # GeneralFastOCR返回参数结构体
      class GeneralFastOCRResponse < TencentCloud::Common::AbstractModel
        # @param TextDetections: 检测到的文本信息，具体内容请点击左侧链接。
        # @type TextDetections: Array
        # @param Language: 检测到的语言，目前支持的语种范围为：简体中文、繁体中文、英文、日文、韩文。未来将陆续新增对更多语种的支持。
        # 返回结果含义为：zh - 中英混合，jap - 日文，kor - 韩文。
        # @type Language: String
        # @param Angel: 图片旋转角度（角度制），文本的水平方向为0°；顺时针为正，逆时针为负
        # @type Angel: Float
        # @param PdfPageSize: 图片为PDF时，返回PDF的总页数，默认为0
        # @type PdfPageSize: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TextDetections, :Language, :Angel, :PdfPageSize, :RequestId

        def initialize(textdetections=nil, language=nil, angel=nil, pdfpagesize=nil, requestid=nil)
          @TextDetections = textdetections
          @Language = language
          @Angel = angel
          @PdfPageSize = pdfpagesize
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TextDetections'].nil?
            @TextDetections = []
            params['TextDetections'].each do |i|
              textdetection_tmp = TextDetection.new
              textdetection_tmp.deserialize(i)
              @TextDetections << textdetection_tmp
            end
          end
          @Language = params['Language']
          @Angel = params['Angel']
          @PdfPageSize = params['PdfPageSize']
          @RequestId = params['RequestId']
        end
      end

      # GeneralHandwritingOCR请求参数结构体
      class GeneralHandwritingOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param Scene: 场景字段，默认不用填写。
        # 可选值:only_hw  表示只输出手写体识别结果，过滤印刷体。
        # @type Scene: String
        # @param EnableWordPolygon: 是否开启单字的四点定位坐标输出，默认值为false。
        # @type EnableWordPolygon: Boolean
        # @param EnableDetectText: 文本检测开关，默认值为true。
        # 设置为false表示直接进行单行识别，可适用于识别单行手写体签名场景。
        # @type EnableDetectText: Boolean

        attr_accessor :ImageBase64, :ImageUrl, :Scene, :EnableWordPolygon, :EnableDetectText

        def initialize(imagebase64=nil, imageurl=nil, scene=nil, enablewordpolygon=nil, enabledetecttext=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @Scene = scene
          @EnableWordPolygon = enablewordpolygon
          @EnableDetectText = enabledetecttext
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @Scene = params['Scene']
          @EnableWordPolygon = params['EnableWordPolygon']
          @EnableDetectText = params['EnableDetectText']
        end
      end

      # GeneralHandwritingOCR返回参数结构体
      class GeneralHandwritingOCRResponse < TencentCloud::Common::AbstractModel
        # @param TextDetections: 检测到的文本信息，具体内容请点击左侧链接。
        # @type TextDetections: Array
        # @param Angel: 图片旋转角度（角度制），文本的水平方向为0°；顺时针为正，逆时针为负。点击查看<a href="https://cloud.tencent.com/document/product/866/45139">如何纠正倾斜文本</a>
        # @type Angel: Float
        # @param Angle: 图片旋转角度（角度制），文本的水平方向为0°；顺时针为正，逆时针为负。点击查看<a href="https://cloud.tencent.com/document/product/866/45139">如何纠正倾斜文本</a>
        # @type Angle: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TextDetections, :Angel, :Angle, :RequestId
        extend Gem::Deprecate
        deprecate :Angel, :none, 2026, 12
        deprecate :Angel=, :none, 2026, 12

        def initialize(textdetections=nil, angel=nil, angle=nil, requestid=nil)
          @TextDetections = textdetections
          @Angel = angel
          @Angle = angle
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TextDetections'].nil?
            @TextDetections = []
            params['TextDetections'].each do |i|
              textgeneralhandwriting_tmp = TextGeneralHandwriting.new
              textgeneralhandwriting_tmp.deserialize(i)
              @TextDetections << textgeneralhandwriting_tmp
            end
          end
          @Angel = params['Angel']
          @Angle = params['Angle']
          @RequestId = params['RequestId']
        end
      end

      # 通用机打发票条目
      class GeneralMachineItem < TencentCloud::Common::AbstractModel
        # @param Name: 项目名称
        # @type Name: String
        # @param Specification: 规格型号
        # @type Specification: String
        # @param Unit: 单位
        # @type Unit: String
        # @param Quantity: 数量
        # @type Quantity: String
        # @param Price: 单价
        # @type Price: String
        # @param Total: 金额
        # @type Total: String
        # @param TaxRate: 税率
        # @type TaxRate: String
        # @param Tax: 税额
        # @type Tax: String

        attr_accessor :Name, :Specification, :Unit, :Quantity, :Price, :Total, :TaxRate, :Tax

        def initialize(name=nil, specification=nil, unit=nil, quantity=nil, price=nil, total=nil, taxrate=nil, tax=nil)
          @Name = name
          @Specification = specification
          @Unit = unit
          @Quantity = quantity
          @Price = price
          @Total = total
          @TaxRate = taxrate
          @Tax = tax
        end

        def deserialize(params)
          @Name = params['Name']
          @Specification = params['Specification']
          @Unit = params['Unit']
          @Quantity = params['Quantity']
          @Price = params['Price']
          @Total = params['Total']
          @TaxRate = params['TaxRate']
          @Tax = params['Tax']
        end
      end

      # GenerateTextEmbedding请求参数结构体
      class GenerateTextEmbeddingRequest < TencentCloud::Common::AbstractModel
        # @param Model: <p>选择生成向量的模型（不同模型计费单价不同）。取值：</p><ul><li>0：text-embedding-flash</li><li>1：text-embedding</li></ul>
        # @type Model: String
        # @param Inputs: <p>输入文本列表。单次最多 7 条，单条不超过 2000 字符。</p>
        # @type Inputs: Array
        # @param TextType: <p>文本向量化类型。取值：</p><ul><li>query：查询文本，用于检索场景的查询侧</li><li>document：文档文本，用于检索场景的文档侧</li></ul><p>默认值：document</p>
        # @type TextType: String
        # @param Instruction: <p>自定义任务指令词，用于指定向量化任务。最大 2000 字符。不传时按 TextType 使用系统默认指令词。</p>
        # @type Instruction: String

        attr_accessor :Model, :Inputs, :TextType, :Instruction

        def initialize(model=nil, inputs=nil, texttype=nil, instruction=nil)
          @Model = model
          @Inputs = inputs
          @TextType = texttype
          @Instruction = instruction
        end

        def deserialize(params)
          @Model = params['Model']
          @Inputs = params['Inputs']
          @TextType = params['TextType']
          @Instruction = params['Instruction']
        end
      end

      # GenerateTextEmbedding返回参数结构体
      class GenerateTextEmbeddingResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>向量化结果列表。顺序与输入 Inputs 列表一一对应。</p>
        # @type Data: Array
        # @param InputTokens: <p>输入 Token 数。</p>
        # @type InputTokens: Integer
        # @param TotalTokens: <p>总 Token 数。</p>
        # @type TotalTokens: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :InputTokens, :TotalTokens, :RequestId

        def initialize(data=nil, inputtokens=nil, totaltokens=nil, requestid=nil)
          @Data = data
          @InputTokens = inputtokens
          @TotalTokens = totaltokens
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              embeddingobject_tmp = EmbeddingObject.new
              embeddingobject_tmp.deserialize(i)
              @Data << embeddingobject_tmp
            end
          end
          @InputTokens = params['InputTokens']
          @TotalTokens = params['TotalTokens']
          @RequestId = params['RequestId']
        end
      end

      # GenerateVLEmbedding请求参数结构体
      class GenerateVLEmbeddingRequest < TencentCloud::Common::AbstractModel
        # @param Model: <p>选择生成向量的模型。取值：</p><ul><li>0：vl-embedding-4b</li><li>1：vl-embedding-8b</li><li>2：vl-embedding-flash</li></ul>
        # @type Model: String
        # @param Type: <p>内容类型标识。取值：</p><ul><li>1：文本</li><li>2：图像 URL</li><li>3：视频 URL</li><li>4：图文混合</li></ul>
        # @type Type: String
        # @param Text: <p>文本内容。仅当 Type 为 1 或 4 时必填，单条文本不超过 2000 字符。</p>
        # @type Text: String
        # @param ImageUrl: <p>图像地址，支持公网 http/https 链接或 base64 内容。仅当 Type 为 2 或 4 时必填。</p>
        # @type ImageUrl: String
        # @param VideoUrl: <p>视频地址，支持公网 http/https 链接或 base64 内容。仅当 Type 为 3 时必填。</p>
        # @type VideoUrl: String
        # @param SearchMode: <p>检索场景，未传入该参数时将自动匹配。取值：</p><ul><li>0：自动匹配</li><li>1：图搜图（找同款、相似图），仅 Type 为 2 或 4 时可用</li><li>2：图文搜图（图 + 问题），仅 Type 为 4 时可用</li><li>3：文搜图（纯文本搜图），仅 Type 为 1 或 4 时可用</li><li>4：文搜视频（纯文本搜视频），仅 Type 为 1 或 4 时可用</li><li>5：图搜视频、图文搜视频，仅 Type 为 2 或 4 时可用</li></ul>
        # @type SearchMode: String

        attr_accessor :Model, :Type, :Text, :ImageUrl, :VideoUrl, :SearchMode

        def initialize(model=nil, type=nil, text=nil, imageurl=nil, videourl=nil, searchmode=nil)
          @Model = model
          @Type = type
          @Text = text
          @ImageUrl = imageurl
          @VideoUrl = videourl
          @SearchMode = searchmode
        end

        def deserialize(params)
          @Model = params['Model']
          @Type = params['Type']
          @Text = params['Text']
          @ImageUrl = params['ImageUrl']
          @VideoUrl = params['VideoUrl']
          @SearchMode = params['SearchMode']
        end
      end

      # GenerateVLEmbedding返回参数结构体
      class GenerateVLEmbeddingResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>向量化结果列表。单条图文混合输入可能返回多个向量。</p>
        # @type Data: Array
        # @param InputTokens: <p>输入 Token 数，多模态场景含图像、视频折算的 Token。</p>
        # @type InputTokens: Integer
        # @param TotalTokens: <p>总 Token 数。</p>
        # @type TotalTokens: Integer
        # @param InputTokensDetails: <p>输入 token 用量明细，按输入模态拆分，某模态无输入时对应字段为 0。</p>
        # @type InputTokensDetails: :class:`Tencentcloud::Ocr.v20181119.models.InputTokensDetailsObject`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :InputTokens, :TotalTokens, :InputTokensDetails, :RequestId

        def initialize(data=nil, inputtokens=nil, totaltokens=nil, inputtokensdetails=nil, requestid=nil)
          @Data = data
          @InputTokens = inputtokens
          @TotalTokens = totaltokens
          @InputTokensDetails = inputtokensdetails
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              embeddingobject_tmp = EmbeddingObject.new
              embeddingobject_tmp.deserialize(i)
              @Data << embeddingobject_tmp
            end
          end
          @InputTokens = params['InputTokens']
          @TotalTokens = params['TotalTokens']
          unless params['InputTokensDetails'].nil?
            @InputTokensDetails = InputTokensDetailsObject.new
            @InputTokensDetails.deserialize(params['InputTokensDetails'])
          end
          @RequestId = params['RequestId']
        end
      end

      # GetOCRResult请求参数结构体
      class GetOCRResultRequest < TencentCloud::Common::AbstractModel
        # @param OCRToken: token值
        # @type OCRToken: String

        attr_accessor :OCRToken

        def initialize(ocrtoken=nil)
          @OCRToken = ocrtoken
        end

        def deserialize(params)
          @OCRToken = params['OCRToken']
        end
      end

      # GetOCRResult返回参数结构体
      class GetOCRResultResponse < TencentCloud::Common::AbstractModel
        # @param Type: ocr业务类型
        # @type Type: String
        # @param OCRResult: ocr结果
        # @type OCRResult: :class:`Tencentcloud::Ocr.v20181119.models.OCRResult`
        # @param RequestIdInfos: requestid 信息
        # @type RequestIdInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Type, :OCRResult, :RequestIdInfos, :RequestId

        def initialize(type=nil, ocrresult=nil, requestidinfos=nil, requestid=nil)
          @Type = type
          @OCRResult = ocrresult
          @RequestIdInfos = requestidinfos
          @RequestId = requestid
        end

        def deserialize(params)
          @Type = params['Type']
          unless params['OCRResult'].nil?
            @OCRResult = OCRResult.new
            @OCRResult.deserialize(params['OCRResult'])
          end
          unless params['RequestIdInfos'].nil?
            @RequestIdInfos = []
            params['RequestIdInfos'].each do |i|
              requestidinfo_tmp = RequestIdInfo.new
              requestidinfo_tmp.deserialize(i)
              @RequestIdInfos << requestidinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # GetOCRToken请求参数结构体
      class GetOCRTokenRequest < TencentCloud::Common::AbstractModel
        # @param Type: 业务类型，如身份证识别为IDCardOCR
        # @type Type: String
        # @param IDCardConfig: 身份证配置信息
        # @type IDCardConfig: :class:`Tencentcloud::Ocr.v20181119.models.IDCardConfig`

        attr_accessor :Type, :IDCardConfig

        def initialize(type=nil, idcardconfig=nil)
          @Type = type
          @IDCardConfig = idcardconfig
        end

        def deserialize(params)
          @Type = params['Type']
          unless params['IDCardConfig'].nil?
            @IDCardConfig = IDCardConfig.new
            @IDCardConfig.deserialize(params['IDCardConfig'])
          end
        end
      end

      # GetOCRToken返回参数结构体
      class GetOCRTokenResponse < TencentCloud::Common::AbstractModel
        # @param OCRToken: token值
        # @type OCRToken: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :OCRToken, :RequestId

        def initialize(ocrtoken=nil, requestid=nil)
          @OCRToken = ocrtoken
          @RequestId = requestid
        end

        def deserialize(params)
          @OCRToken = params['OCRToken']
          @RequestId = params['RequestId']
        end
      end

      # 组在图中的序号
      class GroupInfo < TencentCloud::Common::AbstractModel
        # @param Groups: 每一行的元素
        # @type Groups: Array

        attr_accessor :Groups

        def initialize(groups=nil)
          @Groups = groups
        end

        def deserialize(params)
          unless params['Groups'].nil?
            @Groups = []
            params['Groups'].each do |i|
              lineinfo_tmp = LineInfo.new
              lineinfo_tmp.deserialize(i)
              @Groups << lineinfo_tmp
            end
          end
        end
      end

      # HKIDCardOCR请求参数结构体
      class HKIDCardOCRRequest < TencentCloud::Common::AbstractModel
        # @param ReturnHeadImage: <p>是否返回人像照片。</p>
        # @type ReturnHeadImage: Boolean
        # @param DetectFake: <p>是否鉴伪。</p>
        # @type DetectFake: Boolean
        # @param ImageBase64: <p>图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String

        attr_accessor :ReturnHeadImage, :DetectFake, :ImageBase64, :ImageUrl
        extend Gem::Deprecate
        deprecate :DetectFake, :none, 2026, 12
        deprecate :DetectFake=, :none, 2026, 12

        def initialize(returnheadimage=nil, detectfake=nil, imagebase64=nil, imageurl=nil)
          @ReturnHeadImage = returnheadimage
          @DetectFake = detectfake
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @ReturnHeadImage = params['ReturnHeadImage']
          @DetectFake = params['DetectFake']
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
        end
      end

      # HKIDCardOCR返回参数结构体
      class HKIDCardOCRResponse < TencentCloud::Common::AbstractModel
        # @param CnName: <p>中文姓名</p>
        # @type CnName: String
        # @param EnName: <p>英文姓名</p>
        # @type EnName: String
        # @param TelexCode: <p>中文姓名对应电码</p>
        # @type TelexCode: String
        # @param Sex: <p>性别 ：“男M”或“女F”</p>
        # @type Sex: String
        # @param Birthday: <p>出生日期</p>
        # @type Birthday: String
        # @param Permanent: <p>永久性居民身份证。<br>0：非永久；<br>1：永久；<br>-1：未知。</p>
        # @type Permanent: Integer
        # @param IdNum: <p>身份证号码</p>
        # @type IdNum: String
        # @param Symbol: <p>证件符号，出生日期下的符号，例如&quot;***AZ&quot;</p>
        # @type Symbol: String
        # @param FirstIssueDate: <p>首次签发日期</p>
        # @type FirstIssueDate: String
        # @param CurrentIssueDate: <p>最近领用日期</p>
        # @type CurrentIssueDate: String
        # @param FakeDetectResult: <p>真假判断。<br>0：无法判断（图像模糊、不完整、反光、过暗等导致无法判断）；<br>1：假；<br>2：真。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FakeDetectResult: Integer
        # @param HeadImage: <p>Base64编码的证件左侧人像大图</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HeadImage: String
        # @param SmallHeadImage: <p>Base64编码的证件右侧人像小图</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SmallHeadImage: String
        # @param WarningCode: <p>该字段已废弃， 将固定返回空数组，不建议使用。</p>
        # @type WarningCode: Array
        # @param WarnCardInfos: <p>该字段仅对国际站请求起作用，国内站该字段将固定返回空数组。国际站告警码如下：    告警码-9101 证件边框不完整告警-9102 证件复印件告警-9103 证件翻拍告警-9104 证件PS告警-9107 证件反光告警-9108 证件模糊告警-9109 告警能力未开通</p>
        # @type WarnCardInfos: Array
        # @param WindowEmbeddedText: <p>证件透明视窗内的文本信息</p>
        # @type WindowEmbeddedText: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CnName, :EnName, :TelexCode, :Sex, :Birthday, :Permanent, :IdNum, :Symbol, :FirstIssueDate, :CurrentIssueDate, :FakeDetectResult, :HeadImage, :SmallHeadImage, :WarningCode, :WarnCardInfos, :WindowEmbeddedText, :RequestId
        extend Gem::Deprecate
        deprecate :FakeDetectResult, :none, 2026, 12
        deprecate :FakeDetectResult=, :none, 2026, 12
        deprecate :WarningCode, :none, 2026, 12
        deprecate :WarningCode=, :none, 2026, 12

        def initialize(cnname=nil, enname=nil, telexcode=nil, sex=nil, birthday=nil, permanent=nil, idnum=nil, symbol=nil, firstissuedate=nil, currentissuedate=nil, fakedetectresult=nil, headimage=nil, smallheadimage=nil, warningcode=nil, warncardinfos=nil, windowembeddedtext=nil, requestid=nil)
          @CnName = cnname
          @EnName = enname
          @TelexCode = telexcode
          @Sex = sex
          @Birthday = birthday
          @Permanent = permanent
          @IdNum = idnum
          @Symbol = symbol
          @FirstIssueDate = firstissuedate
          @CurrentIssueDate = currentissuedate
          @FakeDetectResult = fakedetectresult
          @HeadImage = headimage
          @SmallHeadImage = smallheadimage
          @WarningCode = warningcode
          @WarnCardInfos = warncardinfos
          @WindowEmbeddedText = windowembeddedtext
          @RequestId = requestid
        end

        def deserialize(params)
          @CnName = params['CnName']
          @EnName = params['EnName']
          @TelexCode = params['TelexCode']
          @Sex = params['Sex']
          @Birthday = params['Birthday']
          @Permanent = params['Permanent']
          @IdNum = params['IdNum']
          @Symbol = params['Symbol']
          @FirstIssueDate = params['FirstIssueDate']
          @CurrentIssueDate = params['CurrentIssueDate']
          @FakeDetectResult = params['FakeDetectResult']
          @HeadImage = params['HeadImage']
          @SmallHeadImage = params['SmallHeadImage']
          @WarningCode = params['WarningCode']
          @WarnCardInfos = params['WarnCardInfos']
          @WindowEmbeddedText = params['WindowEmbeddedText']
          @RequestId = params['RequestId']
        end
      end

      # HandwritingEssayOCR请求参数结构体
      class HandwritingEssayOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageUrl: 图片/PDF的 Url 地址。要求图片经Base64编码后不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param ImageBase64: 图片/PDF的 Base64 值。要求Base64不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为前3页。
        # @type PdfPageNumber: Integer
        # @param ConfigId: 配置id支持：
        # ArticleRecognize -- 手写中文作文模板
        # ArticleRecognizeEng -- 手写英文作文模板
        # 默认：ArticleRecognize
        # @type ConfigId: String
        # @param Scene: 模板的单个属性配置
        # @type Scene: String

        attr_accessor :ImageUrl, :ImageBase64, :PdfPageNumber, :ConfigId, :Scene

        def initialize(imageurl=nil, imagebase64=nil, pdfpagenumber=nil, configid=nil, scene=nil)
          @ImageUrl = imageurl
          @ImageBase64 = imagebase64
          @PdfPageNumber = pdfpagenumber
          @ConfigId = configid
          @Scene = scene
        end

        def deserialize(params)
          @ImageUrl = params['ImageUrl']
          @ImageBase64 = params['ImageBase64']
          @PdfPageNumber = params['PdfPageNumber']
          @ConfigId = params['ConfigId']
          @Scene = params['Scene']
        end
      end

      # HandwritingEssayOCR返回参数结构体
      class HandwritingEssayOCRResponse < TencentCloud::Common::AbstractModel
        # @param Angle: 图片旋转角度(角度制)，文本的水平方向为 0；顺时针为正，逆时针为负
        # @type Angle: Float
        # @param WordList: 还原文本信息
        # @type WordList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Angle, :WordList, :RequestId

        def initialize(angle=nil, wordlist=nil, requestid=nil)
          @Angle = angle
          @WordList = wordlist
          @RequestId = requestid
        end

        def deserialize(params)
          @Angle = params['Angle']
          unless params['WordList'].nil?
            @WordList = []
            params['WordList'].each do |i|
              worditem_tmp = WordItem.new
              worditem_tmp.deserialize(i)
              @WordList << worditem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 身份证配置信息
      class IDCardConfig < TencentCloud::Common::AbstractModel
        # @param CopyWarn: 复印件告警，默认为false
        # @type CopyWarn: Boolean
        # @param BorderCheckWarn: 边框和框内遮挡告警，默认为false
        # @type BorderCheckWarn: Boolean
        # @param ReshootWarn: 翻拍告警，默认为false
        # @type ReshootWarn: Boolean
        # @param DetectPsWarn: 疑似存在PS痕迹告警，默认为false
        # @type DetectPsWarn: Boolean
        # @param TempIdWarn: 临时身份证告警，默认为false
        # @type TempIdWarn: Boolean
        # @param InvalidDateWarn: 身份证有效日期不合法告警，默认为false
        # @type InvalidDateWarn: Boolean
        # @param ReflectWarn: 是否开启反光检测，默认为false
        # @type ReflectWarn: Boolean
        # @param CropPortrait: 是否开启头像剪切
        # @type CropPortrait: Boolean

        attr_accessor :CopyWarn, :BorderCheckWarn, :ReshootWarn, :DetectPsWarn, :TempIdWarn, :InvalidDateWarn, :ReflectWarn, :CropPortrait

        def initialize(copywarn=nil, bordercheckwarn=nil, reshootwarn=nil, detectpswarn=nil, tempidwarn=nil, invaliddatewarn=nil, reflectwarn=nil, cropportrait=nil)
          @CopyWarn = copywarn
          @BorderCheckWarn = bordercheckwarn
          @ReshootWarn = reshootwarn
          @DetectPsWarn = detectpswarn
          @TempIdWarn = tempidwarn
          @InvalidDateWarn = invaliddatewarn
          @ReflectWarn = reflectwarn
          @CropPortrait = cropportrait
        end

        def deserialize(params)
          @CopyWarn = params['CopyWarn']
          @BorderCheckWarn = params['BorderCheckWarn']
          @ReshootWarn = params['ReshootWarn']
          @DetectPsWarn = params['DetectPsWarn']
          @TempIdWarn = params['TempIdWarn']
          @InvalidDateWarn = params['InvalidDateWarn']
          @ReflectWarn = params['ReflectWarn']
          @CropPortrait = params['CropPortrait']
        end
      end

      # 身份证信息返回
      class IDCardInfo < TencentCloud::Common::AbstractModel
        # @param Name: 姓名（人像面）
        # @type Name: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Sex: 性别（人像面）
        # @type Sex: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Nation: 民族（人像面）
        # @type Nation: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Birth: 出生日期（人像面）
        # @type Birth: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Address: 地址（人像面）
        # @type Address: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param IdNum: 公民身份号码（人像面）
        # @type IdNum: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Authority: 发证机关（国徽面）
        # @type Authority: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param ValidDate: 证件有效期（国徽面）
        # @type ValidDate: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param WarnInfos: WarnInfos，告警信息
        # @type WarnInfos: :class:`Tencentcloud::Ocr.v20181119.models.CardWarnInfo`
        # @param CardImage: IdCard，裁剪后身份证照片的base64编码，请求 EnableCropImage 时返回；
        # @type CardImage: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param PortraitImage: Portrait，身份证头像照片的base64编码，请求 EnablePortrait 时返回；
        # @type PortraitImage: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`

        attr_accessor :Name, :Sex, :Nation, :Birth, :Address, :IdNum, :Authority, :ValidDate, :WarnInfos, :CardImage, :PortraitImage

        def initialize(name=nil, sex=nil, nation=nil, birth=nil, address=nil, idnum=nil, authority=nil, validdate=nil, warninfos=nil, cardimage=nil, portraitimage=nil)
          @Name = name
          @Sex = sex
          @Nation = nation
          @Birth = birth
          @Address = address
          @IdNum = idnum
          @Authority = authority
          @ValidDate = validdate
          @WarnInfos = warninfos
          @CardImage = cardimage
          @PortraitImage = portraitimage
        end

        def deserialize(params)
          unless params['Name'].nil?
            @Name = ContentInfo.new
            @Name.deserialize(params['Name'])
          end
          unless params['Sex'].nil?
            @Sex = ContentInfo.new
            @Sex.deserialize(params['Sex'])
          end
          unless params['Nation'].nil?
            @Nation = ContentInfo.new
            @Nation.deserialize(params['Nation'])
          end
          unless params['Birth'].nil?
            @Birth = ContentInfo.new
            @Birth.deserialize(params['Birth'])
          end
          unless params['Address'].nil?
            @Address = ContentInfo.new
            @Address.deserialize(params['Address'])
          end
          unless params['IdNum'].nil?
            @IdNum = ContentInfo.new
            @IdNum.deserialize(params['IdNum'])
          end
          unless params['Authority'].nil?
            @Authority = ContentInfo.new
            @Authority.deserialize(params['Authority'])
          end
          unless params['ValidDate'].nil?
            @ValidDate = ContentInfo.new
            @ValidDate.deserialize(params['ValidDate'])
          end
          unless params['WarnInfos'].nil?
            @WarnInfos = CardWarnInfo.new
            @WarnInfos.deserialize(params['WarnInfos'])
          end
          unless params['CardImage'].nil?
            @CardImage = ContentInfo.new
            @CardImage.deserialize(params['CardImage'])
          end
          unless params['PortraitImage'].nil?
            @PortraitImage = ContentInfo.new
            @PortraitImage.deserialize(params['PortraitImage'])
          end
        end
      end

      # 身份证ocr信息结果
      class IDCardInfoResult < TencentCloud::Common::AbstractModel
        # @param WarnCodes: 警告代码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WarnCodes: Array
        # @param Address: 地址（人像面）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Address: String
        # @param Authority: 发证机关（国徽面）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Authority: String
        # @param Birth: 出生日期（人像面）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Birth: String
        # @param IdNum: 身份证号（人像面）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IdNum: String
        # @param Name: 名字（人像面）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Nation: 民族（人像面）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Nation: String
        # @param Sex: 性别（人像面）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Sex: String
        # @param ValidDate: 证件有效期（国徽面）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ValidDate: String
        # @param RequestId: 请求的id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RequestId: String
        # @param ErrorCode: 错误码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorCode: String
        # @param ErrorMessage: 错误信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorMessage: String
        # @param ImageUrl: 原图地址
        # @type ImageUrl: String
        # @param PortraitUrl: 身份证头像照片的地址（人像面）
        # @type PortraitUrl: String
        # @param IntErrorCode: 整型错误码
        # @type IntErrorCode: Integer

        attr_accessor :WarnCodes, :Address, :Authority, :Birth, :IdNum, :Name, :Nation, :Sex, :ValidDate, :RequestId, :ErrorCode, :ErrorMessage, :ImageUrl, :PortraitUrl, :IntErrorCode

        def initialize(warncodes=nil, address=nil, authority=nil, birth=nil, idnum=nil, name=nil, nation=nil, sex=nil, validdate=nil, requestid=nil, errorcode=nil, errormessage=nil, imageurl=nil, portraiturl=nil, interrorcode=nil)
          @WarnCodes = warncodes
          @Address = address
          @Authority = authority
          @Birth = birth
          @IdNum = idnum
          @Name = name
          @Nation = nation
          @Sex = sex
          @ValidDate = validdate
          @RequestId = requestid
          @ErrorCode = errorcode
          @ErrorMessage = errormessage
          @ImageUrl = imageurl
          @PortraitUrl = portraiturl
          @IntErrorCode = interrorcode
        end

        def deserialize(params)
          @WarnCodes = params['WarnCodes']
          @Address = params['Address']
          @Authority = params['Authority']
          @Birth = params['Birth']
          @IdNum = params['IdNum']
          @Name = params['Name']
          @Nation = params['Nation']
          @Sex = params['Sex']
          @ValidDate = params['ValidDate']
          @RequestId = params['RequestId']
          @ErrorCode = params['ErrorCode']
          @ErrorMessage = params['ErrorMessage']
          @ImageUrl = params['ImageUrl']
          @PortraitUrl = params['PortraitUrl']
          @IntErrorCode = params['IntErrorCode']
        end
      end

      # IDCardOCR请求参数结构体
      class IDCardOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片的 Base64 值。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片的 Url 地址。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。建议图片存储于腾讯云，可保障更高的下载速度和稳定性。</p>
        # @type ImageUrl: String
        # @param CardSide: <p>FRONT：身份证有照片的一面（人像面），<br>BACK：身份证有国徽的一面（国徽面），<br>该参数如果不填，将为您自动判断身份证正反面。</p>
        # @type CardSide: String
        # @param Config: <p>以下可选字段均为bool 类型，默认false：<br>CropIdCard，身份证照片裁剪（去掉证件外多余的边缘、自动矫正拍摄角度）<br>CropPortrait，人像照片裁剪（自动抠取身份证头像区域）<br>CopyWarn，复印件告警<br>BorderCheckWarn，边框不完整和框内遮挡告警<br>ReshootWarn，屏幕翻拍告警<br>DetectPsWarn，疑似存在PS痕迹告警（CardWarnType参数为 Advanced时同时开启电子身份证、水印告警）<br>TempIdWarn，临时身份证告警<br>InvalidDateWarn，身份证有效日期不合法告警<br>Quality，图片质量分数（评价图片的模糊程度）<br>MultiCardDetect，是否开启正反面同框识别（仅支持二代身份证正反页同框识别或临时身份证正反页同框识别）<br>ReflectWarn，是否开启反光检测<br>KeyCheck，是否开启字段名称（Key）的完整性及反光检测<br>ValueCheck，是否开启字段值（Value）的完整性及反光检测<br>SDK 设置方式参考：Config = Json.stringify({&quot;CropIdCard&quot;:true,&quot;CropPortrait&quot;:true})<br>API 3.0 Explorer 设置方式参考：Config = {&quot;CropIdCard&quot;:true,&quot;CropPortrait&quot;:true}</p>
        # @type Config: String
        # @param EnableRecognitionRectify: <p>默认值为true，打开识别结果纠正开关。开关开启后，身份证号、出生日期、性别，三个字段会进行矫正补齐，统一结果输出；若关闭此开关，以上三个字段不会进行矫正补齐，保持原始识别结果输出，若原图出现篡改情况，这三个字段的识别结果可能会不统一。</p>
        # @type EnableRecognitionRectify: Boolean
        # @param EnableReflectDetail: <p>默认值为false。</p><p>此开关需要在反光检测开关开启下才会生效（即此开关生效的前提是config入参里的&quot;ReflectWarn&quot;:true），若EnableReflectDetail设置为true，则会返回反光点覆盖区域详情。反光点覆盖区域详情分为四部分：人像照片位置、国徽位置、识别字段位置、其他位置。一个反光点允许覆盖多个区域，且一张图片可能存在多个反光点。</p>
        # @type EnableReflectDetail: Boolean
        # @param EnableDateVerify: <p>用于控制是否开启日期校验，默认值为true，打开会进行日期校验。</p>
        # @type EnableDateVerify: Boolean
        # @param CardWarnType: <p>告警类型</p><p>枚举值：</p><ul><li>Basic： 使用基础卡证告警能力（含基础PS告警）</li><li>Advanced： 开启进阶PS告警能力，PS告警效果更佳但需要更长耗时</li></ul><p>默认值：Basic</p>
        # @type CardWarnType: String

        attr_accessor :ImageBase64, :ImageUrl, :CardSide, :Config, :EnableRecognitionRectify, :EnableReflectDetail, :EnableDateVerify, :CardWarnType
        extend Gem::Deprecate
        deprecate :EnableDateVerify, :none, 2026, 12
        deprecate :EnableDateVerify=, :none, 2026, 12

        def initialize(imagebase64=nil, imageurl=nil, cardside=nil, config=nil, enablerecognitionrectify=nil, enablereflectdetail=nil, enabledateverify=nil, cardwarntype=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @CardSide = cardside
          @Config = config
          @EnableRecognitionRectify = enablerecognitionrectify
          @EnableReflectDetail = enablereflectdetail
          @EnableDateVerify = enabledateverify
          @CardWarnType = cardwarntype
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @CardSide = params['CardSide']
          @Config = params['Config']
          @EnableRecognitionRectify = params['EnableRecognitionRectify']
          @EnableReflectDetail = params['EnableReflectDetail']
          @EnableDateVerify = params['EnableDateVerify']
          @CardWarnType = params['CardWarnType']
        end
      end

      # IDCardOCR返回参数结构体
      class IDCardOCRResponse < TencentCloud::Common::AbstractModel
        # @param Name: <p>姓名（人像面）</p>
        # @type Name: String
        # @param Sex: <p>性别（人像面）</p>
        # @type Sex: String
        # @param Nation: <p>民族（人像面）</p>
        # @type Nation: String
        # @param Birth: <p>出生日期（人像面）</p>
        # @type Birth: String
        # @param Address: <p>地址（人像面）</p>
        # @type Address: String
        # @param IdNum: <p>身份证号（人像面）</p>
        # @type IdNum: String
        # @param Authority: <p>发证机关（国徽面）</p>
        # @type Authority: String
        # @param ValidDate: <p>证件有效期（国徽面）</p>
        # @type ValidDate: String
        # @param AdvancedInfo: <p>扩展信息，不请求则不返回，具体输入参考示例3和示例4。<br>IdCard，裁剪后身份证照片的base64编码，请求 Config.CropIdCard 时返回；<br>Portrait，身份证头像照片的base64编码，请求 Config.CropPortrait 时返回；<br>Quality，图片质量分数，请求 Config.Quality 时返回（取值范围：0 ~ 100，分数越低越模糊，建议阈值≥50）;<br>BorderCodeValue，身份证边框不完整告警阈值分数，请求 Config.BorderCheckWarn时返回（取值范围：0 ~ 100，分数越低边框遮挡可能性越低，建议阈值≤50）;<br>IsKeyValid， 字段名称（Key）的聚合检测结果，请求 Config.KeyCheck 时返回，所有字段名称均完整且无反光时返回true，否则返回false；<br>IsValueValid，字段值（Value）的聚合检测结果，请求 Config.ValueCheck 时返回，所有字段值均完整且无反光时返回true，否则返回false；<br>WarnInfos，告警信息，Code 告警码列表和释义：<br>-9109 身份证有效日期不合法告警，<br>-9101 身份证边框不完整告警，<br>-9102 身份证复印件告警（黑白及彩色复印件）,<br>-9108 身份证复印件告警（仅黑白复印件），<br>-9103 身份证翻拍告警，<br>-9105 身份证框内遮挡告警，<br>-9104 临时身份证告警，<br>-9106 身份证疑似存在PS痕迹告警，<br>-9107 身份证反光告警，<br>-9110 电子身份证告警（仅CardWarnType参数为Advanced时），<br>-9111 水印告警</p>
        # @type AdvancedInfo: String
        # @param ReflectDetailInfos: <p>反光点覆盖区域详情结果，具体内容请点击左侧链接</p>
        # @type ReflectDetailInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Name, :Sex, :Nation, :Birth, :Address, :IdNum, :Authority, :ValidDate, :AdvancedInfo, :ReflectDetailInfos, :RequestId

        def initialize(name=nil, sex=nil, nation=nil, birth=nil, address=nil, idnum=nil, authority=nil, validdate=nil, advancedinfo=nil, reflectdetailinfos=nil, requestid=nil)
          @Name = name
          @Sex = sex
          @Nation = nation
          @Birth = birth
          @Address = address
          @IdNum = idnum
          @Authority = authority
          @ValidDate = validdate
          @AdvancedInfo = advancedinfo
          @ReflectDetailInfos = reflectdetailinfos
          @RequestId = requestid
        end

        def deserialize(params)
          @Name = params['Name']
          @Sex = params['Sex']
          @Nation = params['Nation']
          @Birth = params['Birth']
          @Address = params['Address']
          @IdNum = params['IdNum']
          @Authority = params['Authority']
          @ValidDate = params['ValidDate']
          @AdvancedInfo = params['AdvancedInfo']
          unless params['ReflectDetailInfos'].nil?
            @ReflectDetailInfos = []
            params['ReflectDetailInfos'].each do |i|
              reflectdetailinfo_tmp = ReflectDetailInfo.new
              reflectdetailinfo_tmp.deserialize(i)
              @ReflectDetailInfos << reflectdetailinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # IDCardResult
      class IDCardResult < TencentCloud::Common::AbstractModel
        # @param Front: 正面结果
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Front: :class:`Tencentcloud::Ocr.v20181119.models.IDCardInfoResult`
        # @param Back: 反面结果
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Back: :class:`Tencentcloud::Ocr.v20181119.models.IDCardInfoResult`

        attr_accessor :Front, :Back

        def initialize(front=nil, back=nil)
          @Front = front
          @Back = back
        end

        def deserialize(params)
          unless params['Front'].nil?
            @Front = IDCardInfoResult.new
            @Front.deserialize(params['Front'])
          end
          unless params['Back'].nil?
            @Back = IDCardInfoResult.new
            @Back.deserialize(params['Back'])
          end
        end
      end

      # 头像位置坐标
      class ImageCoordinates < TencentCloud::Common::AbstractModel
        # @param X: <p>头像左上角横坐标</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type X: Integer
        # @param Y: <p>头像左上角纵坐标</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Y: Integer
        # @param Width: <p>头像框宽度</p><p>单位：px</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Width: Integer
        # @param Height: <p>头像框高度</p><p>单位：px</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Height: Integer

        attr_accessor :X, :Y, :Width, :Height

        def initialize(x=nil, y=nil, width=nil, height=nil)
          @X = x
          @Y = y
          @Width = width
          @Height = height
        end

        def deserialize(params)
          @X = params['X']
          @Y = params['Y']
          @Width = params['Width']
          @Height = params['Height']
        end
      end

      # ImageEnhancement请求参数结构体
      class ImageEnhancementRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param ReturnImage: 默认为空，ReturnImage的取值以及含义如下：
        # “preprocess”: 返回预处理后的图片数据
        # “origin”：返回原图片数据
        # " ":不返回图片数据
        # @type ReturnImage: String
        # @param TaskType: 默认值为1，指定图像增强方法：
        # 1：切边增强
        # 2：弯曲矫正
        # 202：黑白模式
        # 204：提亮模式
        # 205：灰度模式
        # 207：省墨模式
        # 208：文字锐化（适合非彩色图片）
        # 300:自动增强（自动从301～304选择任务类型）
        # 301：去摩尔纹
        # 302：去除阴影
        # 303：去除模糊
        # 304：去除过曝
        # @type TaskType: Integer

        attr_accessor :ImageBase64, :ImageUrl, :ReturnImage, :TaskType

        def initialize(imagebase64=nil, imageurl=nil, returnimage=nil, tasktype=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @ReturnImage = returnimage
          @TaskType = tasktype
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @ReturnImage = params['ReturnImage']
          @TaskType = params['TaskType']
        end
      end

      # ImageEnhancement返回参数结构体
      class ImageEnhancementResponse < TencentCloud::Common::AbstractModel
        # @param ImageTag: 图片数据标识：
        # “origin”：原图
        # “preprocess”:预处理后的图
        # @type ImageTag: String
        # @param Image: 图片数据，返回预处理后图像或原图像base64字符
        # @type Image: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ImageTag, :Image, :RequestId

        def initialize(imagetag=nil, image=nil, requestid=nil)
          @ImageTag = imagetag
          @Image = image
          @RequestId = requestid
        end

        def deserialize(params)
          @ImageTag = params['ImageTag']
          @Image = params['Image']
          @RequestId = params['RequestId']
        end
      end

      # 图片分辨率信息
      class ImageSize < TencentCloud::Common::AbstractModel
        # @param Width: 图片的宽，单位像素
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Width: Integer
        # @param Height: 图片的高，单位像素
        # 注意：此字段可能返回 null，表示取不到有效值。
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

      # 用于统计token数
      class InputTokensDetailsObject < TencentCloud::Common::AbstractModel
        # @param TextTokens: <p>文本输入消耗的 token 数。</p>
        # @type TextTokens: Integer
        # @param ImageTokens: <p>图片输入消耗的 token 数。</p>
        # @type ImageTokens: Integer
        # @param VideoTokens: <p>视频输入消耗的 token 数。</p>
        # @type VideoTokens: Integer

        attr_accessor :TextTokens, :ImageTokens, :VideoTokens

        def initialize(texttokens=nil, imagetokens=nil, videotokens=nil)
          @TextTokens = texttokens
          @ImageTokens = imagetokens
          @VideoTokens = videotokens
        end

        def deserialize(params)
          @TextTokens = params['TextTokens']
          @ImageTokens = params['ImageTokens']
          @VideoTokens = params['VideoTokens']
        end
      end

      # 票据检测结果
      class InvoiceDetectInfo < TencentCloud::Common::AbstractModel
        # @param Angle: 识别出的图片在混贴票据图片中的旋转角度。
        # @type Angle: Float
        # @param Type: 识别出的图片所属的票据类型。
        # -1：未知类型
        # 0：出租车发票
        # 1：定额发票
        # 2：火车票
        # 3：增值税发票
        # 4：客运限额发票
        # 5：机票行程单
        # 6：酒店账单
        # 7：完税证明
        # 8：通用机打发票
        # 9：汽车票
        # 10：轮船票
        # 11：增值税发票（卷票 ）
        # 12：购车发票
        # 13：过路过桥费发票
        # 14：购物小票
        # @type Type: Integer
        # @param Rect: 识别出的图片在混贴票据图片中的位置信息。与Angel结合可以得出原图位置，组成RotatedRect((X+0.5\*Width,Y+0.5\*Height), (Width, Height), Angle)，详情可参考OpenCV文档。
        # @type Rect: :class:`Tencentcloud::Ocr.v20181119.models.Rect`
        # @param Image: 入参 ReturnImage 为 True 时返回 Base64 编码后的图片。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Image: String

        attr_accessor :Angle, :Type, :Rect, :Image

        def initialize(angle=nil, type=nil, rect=nil, image=nil)
          @Angle = angle
          @Type = type
          @Rect = rect
          @Image = image
        end

        def deserialize(params)
          @Angle = params['Angle']
          @Type = params['Type']
          unless params['Rect'].nil?
            @Rect = Rect.new
            @Rect.deserialize(params['Rect'])
          end
          @Image = params['Image']
        end
      end

      # 混贴票据单张发票识别信息
      class InvoiceItem < TencentCloud::Common::AbstractModel
        # @param Code: 识别结果。
        # OK：表示识别成功；FailedOperation.UnsupportedInvoice：表示不支持识别；
        # FailedOperation.UnKnowError：表示识别失败；
        # 其它错误码见各个票据接口的定义。
        # @type Code: String
        # @param Type: 识别出的图片所属的票据类型。
        # -1：未知类型
        # 0：出租车发票
        # 1：定额发票
        # 2：火车票
        # 3：增值税发票
        # 5：机票行程单
        # 8：通用机打发票
        # 9：汽车票
        # 10：轮船票
        # 11：增值税发票（卷票）
        # 12：购车发票
        # 13：过路过桥费发票
        # 15：非税发票
        # 16：全电发票
        # 17：医疗发票
        # 18：完税凭证
        # 19：海关缴款书
        # 20：银行回单
        # @type Type: Integer
        # @param Polygon: 该发票在原图片中的四点坐标。
        # @type Polygon: :class:`Tencentcloud::Ocr.v20181119.models.Polygon`
        # @param Angle: 识别出切图后各图片的旋转角度。
        # @type Angle: Float
        # @param SingleInvoiceInfos: 识别到的内容。
        # @type SingleInvoiceInfos: :class:`Tencentcloud::Ocr.v20181119.models.SingleInvoiceItem`
        # @param Page: 发票处于识别图片或PDF文件中的页码，默认从1开始。
        # @type Page: Integer
        # @param SubType: 发票详细类型，详见票据识别（高级版）接口文档说明中 SubType 返回值说明
        # @type SubType: String
        # @param TypeDescription: 发票类型描述，详见票据识别（高级版）接口文档说明中 TypeDescription  返回值说明
        # @type TypeDescription: String
        # @param CutImage: 切割单图文件，Base64编码后的切图后的图片文件，开启 EnableCutImage 后进行返回
        # @type CutImage: String
        # @param SubTypeDescription: 发票详细类型描述，详见上方 SubType 返回值说明
        # @type SubTypeDescription: String
        # @param ItemPolygon: 该发票中所有字段坐标信息。包括字段英文名称、字段值所在位置四点坐标、字段所属行号，具体内容请点击左侧链接。
        # 字段在原始图的坐标可以根据Polygon转换得出。
        # @type ItemPolygon: Array
        # @param QRCode: 二维码数据。
        # @type QRCode: String
        # @param InvoiceSealInfo: 印章信息
        # @type InvoiceSealInfo: :class:`Tencentcloud::Ocr.v20181119.models.InvoiceSealInfo`

        attr_accessor :Code, :Type, :Polygon, :Angle, :SingleInvoiceInfos, :Page, :SubType, :TypeDescription, :CutImage, :SubTypeDescription, :ItemPolygon, :QRCode, :InvoiceSealInfo

        def initialize(code=nil, type=nil, polygon=nil, angle=nil, singleinvoiceinfos=nil, page=nil, subtype=nil, typedescription=nil, cutimage=nil, subtypedescription=nil, itempolygon=nil, qrcode=nil, invoicesealinfo=nil)
          @Code = code
          @Type = type
          @Polygon = polygon
          @Angle = angle
          @SingleInvoiceInfos = singleinvoiceinfos
          @Page = page
          @SubType = subtype
          @TypeDescription = typedescription
          @CutImage = cutimage
          @SubTypeDescription = subtypedescription
          @ItemPolygon = itempolygon
          @QRCode = qrcode
          @InvoiceSealInfo = invoicesealinfo
        end

        def deserialize(params)
          @Code = params['Code']
          @Type = params['Type']
          unless params['Polygon'].nil?
            @Polygon = Polygon.new
            @Polygon.deserialize(params['Polygon'])
          end
          @Angle = params['Angle']
          unless params['SingleInvoiceInfos'].nil?
            @SingleInvoiceInfos = SingleInvoiceItem.new
            @SingleInvoiceInfos.deserialize(params['SingleInvoiceInfos'])
          end
          @Page = params['Page']
          @SubType = params['SubType']
          @TypeDescription = params['TypeDescription']
          @CutImage = params['CutImage']
          @SubTypeDescription = params['SubTypeDescription']
          unless params['ItemPolygon'].nil?
            @ItemPolygon = []
            params['ItemPolygon'].each do |i|
              itempolygoninfo_tmp = ItemPolygonInfo.new
              itempolygoninfo_tmp.deserialize(i)
              @ItemPolygon << itempolygoninfo_tmp
            end
          end
          @QRCode = params['QRCode']
          unless params['InvoiceSealInfo'].nil?
            @InvoiceSealInfo = InvoiceSealInfo.new
            @InvoiceSealInfo.deserialize(params['InvoiceSealInfo'])
          end
        end
      end

      # 印章信息
      class InvoiceSealInfo < TencentCloud::Common::AbstractModel
        # @param CompanySealMark: 是否有公司印章（0：没有，1：有）
        # @type CompanySealMark: String
        # @param SupervisionSealMark: 是否有监制印章（0：没有，1：有）
        # @type SupervisionSealMark: String
        # @param CompanySealMarkInfo: 公司印章信息
        # @type CompanySealMarkInfo: Array
        # @param SupervisionSealMarkInfo: 监制印章信息
        # @type SupervisionSealMarkInfo: Array

        attr_accessor :CompanySealMark, :SupervisionSealMark, :CompanySealMarkInfo, :SupervisionSealMarkInfo

        def initialize(companysealmark=nil, supervisionsealmark=nil, companysealmarkinfo=nil, supervisionsealmarkinfo=nil)
          @CompanySealMark = companysealmark
          @SupervisionSealMark = supervisionsealmark
          @CompanySealMarkInfo = companysealmarkinfo
          @SupervisionSealMarkInfo = supervisionsealmarkinfo
        end

        def deserialize(params)
          @CompanySealMark = params['CompanySealMark']
          @SupervisionSealMark = params['SupervisionSealMark']
          @CompanySealMarkInfo = params['CompanySealMarkInfo']
          @SupervisionSealMarkInfo = params['SupervisionSealMarkInfo']
        end
      end

      # 文本行在旋转纠正之后的图像中的像素坐标，表示为（左上角x, 左上角y，宽width，高height）
      class ItemCoord < TencentCloud::Common::AbstractModel
        # @param X: <p>左上角x。</p>
        # @type X: Integer
        # @param Y: <p>左上角y。</p>
        # @type Y: Integer
        # @param Width: <p>宽width。</p><p>单位：px</p>
        # @type Width: Integer
        # @param Height: <p>高height。</p><p>单位：px</p>
        # @type Height: Integer

        attr_accessor :X, :Y, :Width, :Height

        def initialize(x=nil, y=nil, width=nil, height=nil)
          @X = x
          @Y = y
          @Width = width
          @Height = height
        end

        def deserialize(params)
          @X = params['X']
          @Y = params['Y']
          @Width = params['Width']
          @Height = params['Height']
        end
      end

      # 文档智能元素组
      class ItemInfo < TencentCloud::Common::AbstractModel
        # @param Key: <p>key信息组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: :class:`Tencentcloud::Ocr.v20181119.models.Key`
        # @param Value: <p>Value信息组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: :class:`Tencentcloud::Ocr.v20181119.models.Value`
        # @param AuditResult: <p>返回这个字段是否比对审核通过</p><p>默认值：false</p>
        # @type AuditResult: Boolean

        attr_accessor :Key, :Value, :AuditResult

        def initialize(key=nil, value=nil, auditresult=nil)
          @Key = key
          @Value = value
          @AuditResult = auditresult
        end

        def deserialize(params)
          unless params['Key'].nil?
            @Key = Key.new
            @Key.deserialize(params['Key'])
          end
          unless params['Value'].nil?
            @Value = Value.new
            @Value.deserialize(params['Value'])
          end
          @AuditResult = params['AuditResult']
        end
      end

      # 自定义抽取需要的字段名称、字段类型、字段提示词。
      class ItemNames < TencentCloud::Common::AbstractModel
        # @param KeyName: <p>自定义抽取功能需返回的字段名称。</p>
        # @type KeyName: String
        # @param KeyType: <p>默认 0；0表示kv对  1表示 表格字段。</p>
        # @type KeyType: Integer
        # @param KeyPrompt: <p>抽取字段的描述内容。</p>
        # @type KeyPrompt: String
        # @param KeyExpectedValue: <p>自定义字段对应期望的值内容（这个一般需要对字段审核比对才需要输入）。</p>
        # @type KeyExpectedValue: String
        # @param KeyAuditPrompt: <p>自定义字段审核比对的规则prompt。</p><p>比如keyname是姓名，KeyExpectedValue 张三，KeyAuditPrompt设置为“字符需要完全匹配则审核返回正确”/“字符匹配90%就审核返回正确”</p>
        # @type KeyAuditPrompt: String

        attr_accessor :KeyName, :KeyType, :KeyPrompt, :KeyExpectedValue, :KeyAuditPrompt

        def initialize(keyname=nil, keytype=nil, keyprompt=nil, keyexpectedvalue=nil, keyauditprompt=nil)
          @KeyName = keyname
          @KeyType = keytype
          @KeyPrompt = keyprompt
          @KeyExpectedValue = keyexpectedvalue
          @KeyAuditPrompt = keyauditprompt
        end

        def deserialize(params)
          @KeyName = params['KeyName']
          @KeyType = params['KeyType']
          @KeyPrompt = params['KeyPrompt']
          @KeyExpectedValue = params['KeyExpectedValue']
          @KeyAuditPrompt = params['KeyAuditPrompt']
        end
      end

      # 发票字段坐标信息。包括字段英文名称、字段值所在位置的四点坐标、字段所属行号，具体内容请点击左侧链接。
      class ItemPolygonInfo < TencentCloud::Common::AbstractModel
        # @param Key: 发票的英文字段名称（如Title）
        # @type Key: String
        # @param Polygon: 字段值所在位置的四点坐标
        # @type Polygon: :class:`Tencentcloud::Ocr.v20181119.models.Polygon`
        # @param Row: 字段属于第几行，用于相同字段的排版，如发票明细表格项目，普通字段使用默认值为-1，表示无列排版。
        # @type Row: Integer

        attr_accessor :Key, :Polygon, :Row

        def initialize(key=nil, polygon=nil, row=nil)
          @Key = key
          @Polygon = polygon
          @Row = row
        end

        def deserialize(params)
          @Key = params['Key']
          unless params['Polygon'].nil?
            @Polygon = Polygon.new
            @Polygon.deserialize(params['Polygon'])
          end
          @Row = params['Row']
        end
      end

      # key信息组
      class Key < TencentCloud::Common::AbstractModel
        # @param AutoName: 自动识别的字段名称
        # @type AutoName: String
        # @param ConfigName: 定义的字段名称（传key的名称）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConfigName: String

        attr_accessor :AutoName, :ConfigName

        def initialize(autoname=nil, configname=nil)
          @AutoName = autoname
          @ConfigName = configname
        end

        def deserialize(params)
          @AutoName = params['AutoName']
          @ConfigName = params['ConfigName']
        end
      end

      # 全部车牌信息
      class LicensePlateInfo < TencentCloud::Common::AbstractModel
        # @param Number: <p>识别出的车牌号码。</p>
        # @type Number: String
        # @param Confidence: <p>置信度，0 - 100 之间。</p>
        # @type Confidence: Integer
        # @param Rect: <p>文本行在原图片中的像素坐标框。</p>
        # @type Rect: :class:`Tencentcloud::Ocr.v20181119.models.Rect`
        # @param Color: <p>识别出的车牌颜色，目前支持颜色包括 “白”、“黑”、“蓝”、“绿“、“黄”、“黄绿”、“临牌”、“喷漆”、“其它”。</p>
        # @type Color: String
        # @param LicensePlateCategory: <p>车牌类别， 如： 标准实体车牌、非标准实体车牌、临牌、喷漆车牌</p>
        # @type LicensePlateCategory: String

        attr_accessor :Number, :Confidence, :Rect, :Color, :LicensePlateCategory

        def initialize(number=nil, confidence=nil, rect=nil, color=nil, licenseplatecategory=nil)
          @Number = number
          @Confidence = confidence
          @Rect = rect
          @Color = color
          @LicensePlateCategory = licenseplatecategory
        end

        def deserialize(params)
          @Number = params['Number']
          @Confidence = params['Confidence']
          unless params['Rect'].nil?
            @Rect = Rect.new
            @Rect.deserialize(params['Rect'])
          end
          @Color = params['Color']
          @LicensePlateCategory = params['LicensePlateCategory']
        end
      end

      # LicensePlateOCR请求参数结构体
      class LicensePlateOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String

        attr_accessor :ImageBase64, :ImageUrl

        def initialize(imagebase64=nil, imageurl=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
        end
      end

      # LicensePlateOCR返回参数结构体
      class LicensePlateOCRResponse < TencentCloud::Common::AbstractModel
        # @param Number: <p>识别出的车牌号码。</p>
        # @type Number: String
        # @param Confidence: <p>置信度，0 - 100 之间。</p>
        # @type Confidence: Integer
        # @param Rect: <p>文本行在原图片中的像素坐标框。</p>
        # @type Rect: :class:`Tencentcloud::Ocr.v20181119.models.Rect`
        # @param Color: <p>识别出的车牌颜色，目前支持颜色包括 “白”、“黑”、“蓝”、“绿”、“黄”、“黄绿”、“临牌”、“喷漆”、“其它”。</p>
        # @type Color: String
        # @param LicensePlateInfos: <p>全部车牌信息。</p>
        # @type LicensePlateInfos: Array
        # @param LicensePlateCategory: <p>车牌类别， 如： 标准实体车牌、非标准实体车牌、临牌，喷漆车牌  示例值：实体车牌</p>
        # @type LicensePlateCategory: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Number, :Confidence, :Rect, :Color, :LicensePlateInfos, :LicensePlateCategory, :RequestId

        def initialize(number=nil, confidence=nil, rect=nil, color=nil, licenseplateinfos=nil, licenseplatecategory=nil, requestid=nil)
          @Number = number
          @Confidence = confidence
          @Rect = rect
          @Color = color
          @LicensePlateInfos = licenseplateinfos
          @LicensePlateCategory = licenseplatecategory
          @RequestId = requestid
        end

        def deserialize(params)
          @Number = params['Number']
          @Confidence = params['Confidence']
          unless params['Rect'].nil?
            @Rect = Rect.new
            @Rect.deserialize(params['Rect'])
          end
          @Color = params['Color']
          unless params['LicensePlateInfos'].nil?
            @LicensePlateInfos = []
            params['LicensePlateInfos'].each do |i|
              licenseplateinfo_tmp = LicensePlateInfo.new
              licenseplateinfo_tmp.deserialize(i)
              @LicensePlateInfos << licenseplateinfo_tmp
            end
          end
          @LicensePlateCategory = params['LicensePlateCategory']
          @RequestId = params['RequestId']
        end
      end

      # 按行输出，行序号
      class LineInfo < TencentCloud::Common::AbstractModel
        # @param Lines: 每行的一个元素
        # @type Lines: Array

        attr_accessor :Lines

        def initialize(lines=nil)
          @Lines = lines
        end

        def deserialize(params)
          unless params['Lines'].nil?
            @Lines = []
            params['Lines'].each do |i|
              iteminfo_tmp = ItemInfo.new
              iteminfo_tmp.deserialize(i)
              @Lines << iteminfo_tmp
            end
          end
        end
      end

      # 用于展示结构化提取出的结果与输入给模型的提示词和模型的输出
      class ListInfo < TencentCloud::Common::AbstractModel
        # @param QueryInfo: <p>推理任务的完整提示词。注：仅当QueryType=1/2/3时有效，否则返回为null。</p>
        # @type QueryInfo: String
        # @param Answer: <p>根据QueryType对应任务的返回内容。注：仅当QueryType=1/2/3时有效，其他情况为null。</p>
        # @type Answer: String
        # @param ExtractFields: <p>结构化提取结果。注：仅当QueryType=4时有效，否则返回null。</p>
        # @type ExtractFields: Array
        # @param TextDetections: <p>检测到的文本信息，包括内容、坐标以及旋转纠正后的坐标等，具体内容请参见 TextDetection。注：仅当QueryType=0时TextDetections不为空，否则返回null。</p>
        # @type TextDetections: Array

        attr_accessor :QueryInfo, :Answer, :ExtractFields, :TextDetections

        def initialize(queryinfo=nil, answer=nil, extractfields=nil, textdetections=nil)
          @QueryInfo = queryinfo
          @Answer = answer
          @ExtractFields = extractfields
          @TextDetections = textdetections
        end

        def deserialize(params)
          @QueryInfo = params['QueryInfo']
          @Answer = params['Answer']
          unless params['ExtractFields'].nil?
            @ExtractFields = []
            params['ExtractFields'].each do |i|
              fieldsinfo_tmp = FieldsInfo.new
              fieldsinfo_tmp.deserialize(i)
              @ExtractFields << fieldsinfo_tmp
            end
          end
          unless params['TextDetections'].nil?
            @TextDetections = []
            params['TextDetections'].each do |i|
              textdetection_tmp = TextDetection.new
              textdetection_tmp.deserialize(i)
              @TextDetections << textdetection_tmp
            end
          end
        end
      end

      # MLIDCardOCR请求参数结构体
      class MLIDCardOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。
        # @type ImageBase64: String
        # @param BackImageBase64: 卡证背面图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type BackImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。( 中国地区之外不支持这个字段 )支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param BackImageUrl: 卡证背面图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type BackImageUrl: String
        # @param RetImage: 是否返回图片，默认false
        # @type RetImage: Boolean

        attr_accessor :ImageBase64, :BackImageBase64, :ImageUrl, :BackImageUrl, :RetImage

        def initialize(imagebase64=nil, backimagebase64=nil, imageurl=nil, backimageurl=nil, retimage=nil)
          @ImageBase64 = imagebase64
          @BackImageBase64 = backimagebase64
          @ImageUrl = imageurl
          @BackImageUrl = backimageurl
          @RetImage = retimage
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @BackImageBase64 = params['BackImageBase64']
          @ImageUrl = params['ImageUrl']
          @BackImageUrl = params['BackImageUrl']
          @RetImage = params['RetImage']
        end
      end

      # MLIDCardOCR返回参数结构体
      class MLIDCardOCRResponse < TencentCloud::Common::AbstractModel
        # @param ID: 身份证号
        # @type ID: String
        # @param Name: 姓名
        # @type Name: String
        # @param Address: 地址
        # @type Address: String
        # @param Sex: 性别
        # @type Sex: String
        # @param Warn: 该字段已废弃， 将固定返回空数组，不建议使用。
        # @type Warn: Array
        # @param Image: 证件图片
        # @type Image: String
        # @param AdvancedInfo: 该字段已废弃， 将固定返回"1"，不建议使用。
        # @type AdvancedInfo: String
        # @param Type: 证件类型
        # MyKad  身份证
        # MyPR    永居证
        # MyTentera   军官证
        # MyKAS    临时身份证
        # POLIS  警察证
        # IKAD   劳工证
        # MyKid 儿童卡
        # @type Type: String
        # @param Birthday: 出生日期（目前该字段仅支持IKAD劳工证、MyKad 身份证）
        # @type Birthday: String
        # @param MyKadNumber: 马来身份证背面号码
        # @type MyKadNumber: String
        # @param WarnCardInfos: 告警码
        # -9101 证件边框不完整告警
        # -9102 证件复印件告警
        # -9103 证件翻拍告警
        # -9104 证件PS告警
        # -9107 证件反光告警
        # -9108 证件模糊告警
        # -9109 告警能力未开通
        # @type WarnCardInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ID, :Name, :Address, :Sex, :Warn, :Image, :AdvancedInfo, :Type, :Birthday, :MyKadNumber, :WarnCardInfos, :RequestId
        extend Gem::Deprecate
        deprecate :Warn, :none, 2026, 12
        deprecate :Warn=, :none, 2026, 12
        deprecate :AdvancedInfo, :none, 2026, 12
        deprecate :AdvancedInfo=, :none, 2026, 12

        def initialize(id=nil, name=nil, address=nil, sex=nil, warn=nil, image=nil, advancedinfo=nil, type=nil, birthday=nil, mykadnumber=nil, warncardinfos=nil, requestid=nil)
          @ID = id
          @Name = name
          @Address = address
          @Sex = sex
          @Warn = warn
          @Image = image
          @AdvancedInfo = advancedinfo
          @Type = type
          @Birthday = birthday
          @MyKadNumber = mykadnumber
          @WarnCardInfos = warncardinfos
          @RequestId = requestid
        end

        def deserialize(params)
          @ID = params['ID']
          @Name = params['Name']
          @Address = params['Address']
          @Sex = params['Sex']
          @Warn = params['Warn']
          @Image = params['Image']
          @AdvancedInfo = params['AdvancedInfo']
          @Type = params['Type']
          @Birthday = params['Birthday']
          @MyKadNumber = params['MyKadNumber']
          @WarnCardInfos = params['WarnCardInfos']
          @RequestId = params['RequestId']
        end
      end

      # MLIDPassportOCR请求参数结构体
      class MLIDPassportOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。建议卡片部分占据图片2/3以上。
        # @type ImageBase64: String
        # @param RetImage: 是否返回图片，默认false
        # @type RetImage: Boolean
        # @param ImageUrl: 图片的 Url 地址。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。建议卡片部分占据图片2/3以上。图片下载时间不超过 3 秒。建议图片存储于腾讯云，可保障更高的下载速度和稳定性。
        # @type ImageUrl: String

        attr_accessor :ImageBase64, :RetImage, :ImageUrl

        def initialize(imagebase64=nil, retimage=nil, imageurl=nil)
          @ImageBase64 = imagebase64
          @RetImage = retimage
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @RetImage = params['RetImage']
          @ImageUrl = params['ImageUrl']
        end
      end

      # MLIDPassportOCR返回参数结构体
      class MLIDPassportOCRResponse < TencentCloud::Common::AbstractModel
        # @param ID: 护照ID（机读码区的解析结果）
        # @type ID: String
        # @param Name: 姓名（机读码区的解析结果）
        # @type Name: String
        # @param DateOfBirth: 出生日期（机读码区的解析结果）
        # @type DateOfBirth: String
        # @param Sex: 性别（F女，M男）（机读码区的解析结果）
        # @type Sex: String
        # @param DateOfExpiration: 有效期（机读码区的解析结果）
        # @type DateOfExpiration: String
        # @param IssuingCountry: 发行国（机读码区的解析结果）
        # @type IssuingCountry: String
        # @param Nationality: 国家地区代码（机读码区的解析结果）
        # @type Nationality: String
        # @param Warn: 该字段已废弃， 将固定返回空数组，不建议使用。
        # @type Warn: Array
        # @param Image: 证件中的人像图片base64
        # @type Image: String
        # @param AdvancedInfo: 该字段已废弃， 将固定返回"1"，不建议使用。
        # @type AdvancedInfo: String
        # @param CodeSet: 最下方第一行 MRZ Code 序列
        # @type CodeSet: String
        # @param CodeCrc: 最下方第二行 MRZ Code 序列
        # @type CodeCrc: String
        # @param Surname: 姓（机读码区的解析结果）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Surname: String
        # @param GivenName: 名（机读码区的解析结果）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GivenName: String
        # @param Type: 类型（机读码区的解析结果）
        # @type Type: String
        # @param PassportRecognizeInfos: 信息区证件内容
        # @type PassportRecognizeInfos: :class:`Tencentcloud::Ocr.v20181119.models.PassportRecognizeInfos`
        # @param WarnCardInfos: 该字段仅对国际站请求起作用，国内站该字段将固定返回空数组。国际站告警码如下：  告警码-9101 证件边框不完整告警-9102 证件复印件告警-9103 证件翻拍告警-9104 证件PS告警-9107 证件反光告警-9108 证件模糊告警-9109 告警能力未开通
        # @type WarnCardInfos: Array
        # @param CardCount: 输入图片中的卡证数量（仅请求曼谷地域[ap-bangkok]返回）
        # @type CardCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ID, :Name, :DateOfBirth, :Sex, :DateOfExpiration, :IssuingCountry, :Nationality, :Warn, :Image, :AdvancedInfo, :CodeSet, :CodeCrc, :Surname, :GivenName, :Type, :PassportRecognizeInfos, :WarnCardInfos, :CardCount, :RequestId
        extend Gem::Deprecate
        deprecate :Warn, :none, 2026, 12
        deprecate :Warn=, :none, 2026, 12
        deprecate :AdvancedInfo, :none, 2026, 12
        deprecate :AdvancedInfo=, :none, 2026, 12

        def initialize(id=nil, name=nil, dateofbirth=nil, sex=nil, dateofexpiration=nil, issuingcountry=nil, nationality=nil, warn=nil, image=nil, advancedinfo=nil, codeset=nil, codecrc=nil, surname=nil, givenname=nil, type=nil, passportrecognizeinfos=nil, warncardinfos=nil, cardcount=nil, requestid=nil)
          @ID = id
          @Name = name
          @DateOfBirth = dateofbirth
          @Sex = sex
          @DateOfExpiration = dateofexpiration
          @IssuingCountry = issuingcountry
          @Nationality = nationality
          @Warn = warn
          @Image = image
          @AdvancedInfo = advancedinfo
          @CodeSet = codeset
          @CodeCrc = codecrc
          @Surname = surname
          @GivenName = givenname
          @Type = type
          @PassportRecognizeInfos = passportrecognizeinfos
          @WarnCardInfos = warncardinfos
          @CardCount = cardcount
          @RequestId = requestid
        end

        def deserialize(params)
          @ID = params['ID']
          @Name = params['Name']
          @DateOfBirth = params['DateOfBirth']
          @Sex = params['Sex']
          @DateOfExpiration = params['DateOfExpiration']
          @IssuingCountry = params['IssuingCountry']
          @Nationality = params['Nationality']
          @Warn = params['Warn']
          @Image = params['Image']
          @AdvancedInfo = params['AdvancedInfo']
          @CodeSet = params['CodeSet']
          @CodeCrc = params['CodeCrc']
          @Surname = params['Surname']
          @GivenName = params['GivenName']
          @Type = params['Type']
          unless params['PassportRecognizeInfos'].nil?
            @PassportRecognizeInfos = PassportRecognizeInfos.new
            @PassportRecognizeInfos.deserialize(params['PassportRecognizeInfos'])
          end
          @WarnCardInfos = params['WarnCardInfos']
          @CardCount = params['CardCount']
          @RequestId = params['RequestId']
        end
      end

      # 通用机打发票
      class MachinePrintedInvoice < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param QRCodeMark: 是否存在二维码（1：有，0：无）
        # @type QRCodeMark: Integer
        # @param Code: 发票代码
        # @type Code: String
        # @param Number: 发票号码
        # @type Number: String
        # @param Date: 开票日期
        # @type Date: String
        # @param Time: 时间
        # @type Time: String
        # @param CheckCode: 校验码
        # @type CheckCode: String
        # @param Ciphertext: 密码区
        # @type Ciphertext: String
        # @param Category: 种类
        # @type Category: String
        # @param PretaxAmount: 税前金额
        # @type PretaxAmount: String
        # @param Total: 价税合计（小写）
        # @type Total: String
        # @param TotalCn: 价税合计（大写）
        # @type TotalCn: String
        # @param Tax: 合计税额
        # @type Tax: String
        # @param IndustryClass: 行业分类
        # @type IndustryClass: String
        # @param Seller: 销售方名称
        # @type Seller: String
        # @param SellerTaxID: 销售方纳税人识别号
        # @type SellerTaxID: String
        # @param SellerAddrTel: 销售方地址电话
        # @type SellerAddrTel: String
        # @param SellerBankAccount: 销售方银行账号
        # @type SellerBankAccount: String
        # @param Buyer: 购买方名称
        # @type Buyer: String
        # @param BuyerTaxID: 购买方纳税人识别号
        # @type BuyerTaxID: String
        # @param BuyerAddrTel: 购买方地址电话
        # @type BuyerAddrTel: String
        # @param BuyerBankAccount: 购买方银行账号
        # @type BuyerBankAccount: String
        # @param Kind: 发票消费类型
        # @type Kind: String
        # @param Province: 省
        # @type Province: String
        # @param City: 市
        # @type City: String
        # @param CompanySealMark: 是否有公司印章（0：没有，1：有）
        # @type CompanySealMark: Integer
        # @param ElectronicMark: 是否为浙江/广东通用机打发票（0：没有，1：有）
        # @type ElectronicMark: Integer
        # @param Issuer: 开票人
        # @type Issuer: String
        # @param Receiptor: 收款人
        # @type Receiptor: String
        # @param Reviewer: 复核人
        # @type Reviewer: String
        # @param Remark: 备注
        # @type Remark: String
        # @param PaymentInfo: 经办人支付信息
        # @type PaymentInfo: String
        # @param TicketPickupUser: 经办人取票用户
        # @type TicketPickupUser: String
        # @param MerchantNumber: 经办人商户号
        # @type MerchantNumber: String
        # @param OrderNumber: 经办人订单号
        # @type OrderNumber: String
        # @param GeneralMachineItems: 条目
        # @type GeneralMachineItems: Array

        attr_accessor :Title, :QRCodeMark, :Code, :Number, :Date, :Time, :CheckCode, :Ciphertext, :Category, :PretaxAmount, :Total, :TotalCn, :Tax, :IndustryClass, :Seller, :SellerTaxID, :SellerAddrTel, :SellerBankAccount, :Buyer, :BuyerTaxID, :BuyerAddrTel, :BuyerBankAccount, :Kind, :Province, :City, :CompanySealMark, :ElectronicMark, :Issuer, :Receiptor, :Reviewer, :Remark, :PaymentInfo, :TicketPickupUser, :MerchantNumber, :OrderNumber, :GeneralMachineItems

        def initialize(title=nil, qrcodemark=nil, code=nil, number=nil, date=nil, time=nil, checkcode=nil, ciphertext=nil, category=nil, pretaxamount=nil, total=nil, totalcn=nil, tax=nil, industryclass=nil, seller=nil, sellertaxid=nil, selleraddrtel=nil, sellerbankaccount=nil, buyer=nil, buyertaxid=nil, buyeraddrtel=nil, buyerbankaccount=nil, kind=nil, province=nil, city=nil, companysealmark=nil, electronicmark=nil, issuer=nil, receiptor=nil, reviewer=nil, remark=nil, paymentinfo=nil, ticketpickupuser=nil, merchantnumber=nil, ordernumber=nil, generalmachineitems=nil)
          @Title = title
          @QRCodeMark = qrcodemark
          @Code = code
          @Number = number
          @Date = date
          @Time = time
          @CheckCode = checkcode
          @Ciphertext = ciphertext
          @Category = category
          @PretaxAmount = pretaxamount
          @Total = total
          @TotalCn = totalcn
          @Tax = tax
          @IndustryClass = industryclass
          @Seller = seller
          @SellerTaxID = sellertaxid
          @SellerAddrTel = selleraddrtel
          @SellerBankAccount = sellerbankaccount
          @Buyer = buyer
          @BuyerTaxID = buyertaxid
          @BuyerAddrTel = buyeraddrtel
          @BuyerBankAccount = buyerbankaccount
          @Kind = kind
          @Province = province
          @City = city
          @CompanySealMark = companysealmark
          @ElectronicMark = electronicmark
          @Issuer = issuer
          @Receiptor = receiptor
          @Reviewer = reviewer
          @Remark = remark
          @PaymentInfo = paymentinfo
          @TicketPickupUser = ticketpickupuser
          @MerchantNumber = merchantnumber
          @OrderNumber = ordernumber
          @GeneralMachineItems = generalmachineitems
        end

        def deserialize(params)
          @Title = params['Title']
          @QRCodeMark = params['QRCodeMark']
          @Code = params['Code']
          @Number = params['Number']
          @Date = params['Date']
          @Time = params['Time']
          @CheckCode = params['CheckCode']
          @Ciphertext = params['Ciphertext']
          @Category = params['Category']
          @PretaxAmount = params['PretaxAmount']
          @Total = params['Total']
          @TotalCn = params['TotalCn']
          @Tax = params['Tax']
          @IndustryClass = params['IndustryClass']
          @Seller = params['Seller']
          @SellerTaxID = params['SellerTaxID']
          @SellerAddrTel = params['SellerAddrTel']
          @SellerBankAccount = params['SellerBankAccount']
          @Buyer = params['Buyer']
          @BuyerTaxID = params['BuyerTaxID']
          @BuyerAddrTel = params['BuyerAddrTel']
          @BuyerBankAccount = params['BuyerBankAccount']
          @Kind = params['Kind']
          @Province = params['Province']
          @City = params['City']
          @CompanySealMark = params['CompanySealMark']
          @ElectronicMark = params['ElectronicMark']
          @Issuer = params['Issuer']
          @Receiptor = params['Receiptor']
          @Reviewer = params['Reviewer']
          @Remark = params['Remark']
          @PaymentInfo = params['PaymentInfo']
          @TicketPickupUser = params['TicketPickupUser']
          @MerchantNumber = params['MerchantNumber']
          @OrderNumber = params['OrderNumber']
          unless params['GeneralMachineItems'].nil?
            @GeneralMachineItems = []
            params['GeneralMachineItems'].each do |i|
              generalmachineitem_tmp = GeneralMachineItem.new
              generalmachineitem_tmp.deserialize(i)
              @GeneralMachineItems << generalmachineitem_tmp
            end
          end
        end
      end

      # MainlandPermitOCR请求参数结构体
      class MainlandPermitOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String
        # @param RetProfile: <p>是否返回头像。默认不返回。</p>
        # @type RetProfile: Boolean
        # @param CardSide: <p>图片正反面<br>FRONT：正面<br>BACK：反面 （仅支持来往内地通行证反面识别，不支持港澳台通行证反面识别）<br>默认为FRONT</p>
        # @type CardSide: String

        attr_accessor :ImageBase64, :ImageUrl, :RetProfile, :CardSide

        def initialize(imagebase64=nil, imageurl=nil, retprofile=nil, cardside=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @RetProfile = retprofile
          @CardSide = cardside
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @RetProfile = params['RetProfile']
          @CardSide = params['CardSide']
        end
      end

      # MainlandPermitOCR返回参数结构体
      class MainlandPermitOCRResponse < TencentCloud::Common::AbstractModel
        # @param Name: <p>中文姓名</p>
        # @type Name: String
        # @param EnglishName: <p>英文姓名</p>
        # @type EnglishName: String
        # @param Sex: <p>性别</p>
        # @type Sex: String
        # @param Birthday: <p>出生日期</p>
        # @type Birthday: String
        # @param IssueAuthority: <p>签发机关</p>
        # @type IssueAuthority: String
        # @param ValidDate: <p>有效期限</p>
        # @type ValidDate: String
        # @param Number: <p>证件号</p>
        # @type Number: String
        # @param IssueAddress: <p>签发地点</p>
        # @type IssueAddress: String
        # @param IssueNumber: <p>签发次数</p>
        # @type IssueNumber: String
        # @param Type: <p>证件类别， 如：台湾居民来往大陆通行证、港澳居民来往内地通行证、往来港澳通行证。</p>
        # @type Type: String
        # @param Profile: <p>RetProfile为True时返回头像字段， Base64编码</p>
        # @type Profile: String
        # @param Nationality: <p>国籍</p>
        # @type Nationality: String
        # @param MainlandTravelPermitBackInfos: <p>背面字段信息</p>
        # @type MainlandTravelPermitBackInfos: :class:`Tencentcloud::Ocr.v20181119.models.MainlandTravelPermitBackInfos`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Name, :EnglishName, :Sex, :Birthday, :IssueAuthority, :ValidDate, :Number, :IssueAddress, :IssueNumber, :Type, :Profile, :Nationality, :MainlandTravelPermitBackInfos, :RequestId

        def initialize(name=nil, englishname=nil, sex=nil, birthday=nil, issueauthority=nil, validdate=nil, number=nil, issueaddress=nil, issuenumber=nil, type=nil, profile=nil, nationality=nil, mainlandtravelpermitbackinfos=nil, requestid=nil)
          @Name = name
          @EnglishName = englishname
          @Sex = sex
          @Birthday = birthday
          @IssueAuthority = issueauthority
          @ValidDate = validdate
          @Number = number
          @IssueAddress = issueaddress
          @IssueNumber = issuenumber
          @Type = type
          @Profile = profile
          @Nationality = nationality
          @MainlandTravelPermitBackInfos = mainlandtravelpermitbackinfos
          @RequestId = requestid
        end

        def deserialize(params)
          @Name = params['Name']
          @EnglishName = params['EnglishName']
          @Sex = params['Sex']
          @Birthday = params['Birthday']
          @IssueAuthority = params['IssueAuthority']
          @ValidDate = params['ValidDate']
          @Number = params['Number']
          @IssueAddress = params['IssueAddress']
          @IssueNumber = params['IssueNumber']
          @Type = params['Type']
          @Profile = params['Profile']
          @Nationality = params['Nationality']
          unless params['MainlandTravelPermitBackInfos'].nil?
            @MainlandTravelPermitBackInfos = MainlandTravelPermitBackInfos.new
            @MainlandTravelPermitBackInfos.deserialize(params['MainlandTravelPermitBackInfos'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 港澳台来往内地通行证背面字段信息
      class MainlandTravelPermitBackInfos < TencentCloud::Common::AbstractModel
        # @param Type: String	证件类别， 如：台湾居民来往大陆通行证、港澳居民来往内地通行证。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Name: 卡证背面的中文姓名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param IDNumber: 卡证背面的身份证号码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IDNumber: String
        # @param HistoryNumber: 历史通行证号码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HistoryNumber: String

        attr_accessor :Type, :Name, :IDNumber, :HistoryNumber

        def initialize(type=nil, name=nil, idnumber=nil, historynumber=nil)
          @Type = type
          @Name = name
          @IDNumber = idnumber
          @HistoryNumber = historynumber
        end

        def deserialize(params)
          @Type = params['Type']
          @Name = params['Name']
          @IDNumber = params['IDNumber']
          @HistoryNumber = params['HistoryNumber']
        end
      end

      # 作文批改建议
      class MarkEssaySuggestions < TencentCloud::Common::AbstractModel
        # @param ID: 作文批改序号
        # @type ID: Integer
        # @param Type: 批改类型：主要包括：词汇、语句
        # @type Type: String
        # @param SubType: 子类型，基于Type返回二级类型

        # 词汇： 错别字、使用拼音、词语误用、词语冗余、词汇贫乏、多字/漏字

        # 语句：语法硬伤、逻辑问题、表达不佳、标点误用、优美句子
        # @type SubType: String
        # @param Origin: 原文内容
        # @type Origin: String
        # @param Replace: 批改后的内容
        # @type Replace: String
        # @param Message: 点评内容
        # @type Message: String
        # @param Positions: array[][]二维数组，原文内容可能存在跨行的句子，会有多组坐标返回

        # 切图区域的4个角点坐标, 是个长度为8的数组

        # [0,1,2,3,4,5,6,7]

        # (0,1) 左上角坐标
        # (2,3) 右上角坐标
        # (4,5) 右下角坐标
        # (6,7) 左下角坐标
        # @type Positions: Array

        attr_accessor :ID, :Type, :SubType, :Origin, :Replace, :Message, :Positions

        def initialize(id=nil, type=nil, subtype=nil, origin=nil, replace=nil, message=nil, positions=nil)
          @ID = id
          @Type = type
          @SubType = subtype
          @Origin = origin
          @Replace = replace
          @Message = message
          @Positions = positions
        end

        def deserialize(params)
          @ID = params['ID']
          @Type = params['Type']
          @SubType = params['SubType']
          @Origin = params['Origin']
          @Replace = params['Replace']
          @Message = params['Message']
          unless params['Positions'].nil?
            @Positions = []
            params['Positions'].each do |i|
              positions_tmp = Positions.new
              positions_tmp.deserialize(i)
              @Positions << positions_tmp
            end
          end
        end
      end

      # 整张试卷所有题目批改信息
      class MarkInfo < TencentCloud::Common::AbstractModel
        # @param MarkItemTitle: <p>题目的题干信息</p>
        # @type MarkItemTitle: String
        # @param AnswerInfos: <p>批改答案列表（每个小题存在多个答案，比如多个填空区域答案，循序按照从左到右，从上到下排列）</p>
        # @type AnswerInfos: Array
        # @param MarkInfos: <p>嵌套题目结构（如果有多层嵌套则会返回子题信息，如果没有嵌套题目则返回空）</p>
        # @type MarkInfos: Array
        # @param QuestionPositions: <p>题干坐标</p><p>单位：px</p>
        # @type QuestionPositions: Array
        # @param QuestionImagePositions: <p>题干插图坐标列表，每个元素包含一张插图的4个角点坐标</p>
        # @type QuestionImagePositions: Array
        # @param RightAnswer: <p>题目级正确答案（步骤批改时使用，包含完整解题步骤）</p>
        # @type RightAnswer: String
        # @param Subject: <p>学科（如语文、数学、英语）</p>
        # @type Subject: String
        # @param QuestionType: <p>题型（如选择题、填空题、计算题、应用题、判断题、作文题）</p>
        # @type QuestionType: String

        attr_accessor :MarkItemTitle, :AnswerInfos, :MarkInfos, :QuestionPositions, :QuestionImagePositions, :RightAnswer, :Subject, :QuestionType

        def initialize(markitemtitle=nil, answerinfos=nil, markinfos=nil, questionpositions=nil, questionimagepositions=nil, rightanswer=nil, subject=nil, questiontype=nil)
          @MarkItemTitle = markitemtitle
          @AnswerInfos = answerinfos
          @MarkInfos = markinfos
          @QuestionPositions = questionpositions
          @QuestionImagePositions = questionimagepositions
          @RightAnswer = rightanswer
          @Subject = subject
          @QuestionType = questiontype
        end

        def deserialize(params)
          @MarkItemTitle = params['MarkItemTitle']
          unless params['AnswerInfos'].nil?
            @AnswerInfos = []
            params['AnswerInfos'].each do |i|
              answerinfo_tmp = AnswerInfo.new
              answerinfo_tmp.deserialize(i)
              @AnswerInfos << answerinfo_tmp
            end
          end
          unless params['MarkInfos'].nil?
            @MarkInfos = []
            params['MarkInfos'].each do |i|
              markinfo_tmp = MarkInfo.new
              markinfo_tmp.deserialize(i)
              @MarkInfos << markinfo_tmp
            end
          end
          @QuestionPositions = params['QuestionPositions']
          unless params['QuestionImagePositions'].nil?
            @QuestionImagePositions = []
            params['QuestionImagePositions'].each do |i|
              positions_tmp = Positions.new
              positions_tmp.deserialize(i)
              @QuestionImagePositions << positions_tmp
            end
          end
          @RightAnswer = params['RightAnswer']
          @Subject = params['Subject']
          @QuestionType = params['QuestionType']
        end
      end

      # 医疗票据信息
      class MedicalInvoice < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Code: 发票代码
        # @type Code: String
        # @param Number: 发票号码
        # @type Number: String
        # @param Total: 价税合计（小写）
        # @type Total: String
        # @param TotalCn: 价税合计（大写）
        # @type TotalCn: String
        # @param Date: 开票日期
        # @type Date: String
        # @param CheckCode: 校验码
        # @type CheckCode: String
        # @param Place: 发票属地
        # @type Place: String
        # @param Reviewer: 复核人
        # @type Reviewer: String

        attr_accessor :Title, :Code, :Number, :Total, :TotalCn, :Date, :CheckCode, :Place, :Reviewer

        def initialize(title=nil, code=nil, number=nil, total=nil, totalcn=nil, date=nil, checkcode=nil, place=nil, reviewer=nil)
          @Title = title
          @Code = code
          @Number = number
          @Total = total
          @TotalCn = totalcn
          @Date = date
          @CheckCode = checkcode
          @Place = place
          @Reviewer = reviewer
        end

        def deserialize(params)
          @Title = params['Title']
          @Code = params['Code']
          @Number = params['Number']
          @Total = params['Total']
          @TotalCn = params['TotalCn']
          @Date = params['Date']
          @CheckCode = params['CheckCode']
          @Place = params['Place']
          @Reviewer = params['Reviewer']
        end
      end

      # 医疗发票识别结果
      class MedicalInvoiceInfo < TencentCloud::Common::AbstractModel
        # @param MedicalInvoiceItems: 医疗发票识别结果条目
        # @type MedicalInvoiceItems: Array

        attr_accessor :MedicalInvoiceItems

        def initialize(medicalinvoiceitems=nil)
          @MedicalInvoiceItems = medicalinvoiceitems
        end

        def deserialize(params)
          unless params['MedicalInvoiceItems'].nil?
            @MedicalInvoiceItems = []
            params['MedicalInvoiceItems'].each do |i|
              medicalinvoiceitem_tmp = MedicalInvoiceItem.new
              medicalinvoiceitem_tmp.deserialize(i)
              @MedicalInvoiceItems << medicalinvoiceitem_tmp
            end
          end
        end
      end

      # 医疗发票识别结果
      class MedicalInvoiceItem < TencentCloud::Common::AbstractModel
        # @param Name: 识别出的字段名称
        # <table><tr><td>分类</td><td>name</td></tr><tr><td>票据基本信息</td><td>发票名称</td></tr><tr><td></td><td>票据代码</td></tr><tr><td></td><td>票据号码</td></tr><tr><td></td><td>电子票据代码</td></tr><tr><td></td><td>电子票据号码</td></tr><tr><td></td><td>交款人统一社会信用代码</td></tr><tr><td></td><td>校验码</td></tr><tr><td></td><td>交款人</td></tr><tr><td></td><td>开票日期</td></tr><tr><td></td><td>收款单位</td></tr><tr><td></td><td>复核人</td></tr><tr><td></td><td>收款人</td></tr><tr><td></td><td>业务流水号</td></tr><tr><td></td><td>门诊号</td></tr><tr><td></td><td>就诊日期</td></tr><tr><td></td><td>医疗机构类型</td></tr><tr><td></td><td>医保类型</td></tr><tr><td></td><td>医保编号</td></tr><tr><td></td><td>性别</td></tr><tr><td></td><td>医保统筹基金支付</td></tr><tr><td></td><td>其他支付</td></tr><tr><td></td><td>个人账户支付</td></tr><tr><td></td><td>个人现金支付</td></tr><tr><td></td><td>个人自付</td></tr><tr><td></td><td>个人自费</td></tr><tr><td></td><td>病历号</td></tr><tr><td></td><td>住院号</td></tr><tr><td></td><td>住院科别</td></tr><tr><td></td><td>住院时间</td></tr><tr><td></td><td>预缴金额</td></tr><tr><td></td><td>补缴金额</td></tr><tr><td></td><td>退费金额</td></tr><tr><td></td><td>发票属地</td></tr><tr><td></td><td>发票类型</td></tr><tr><td>总金额</td><td>总金额大写</td></tr><tr><td></td><td>总金额小写</td></tr><tr><td>收费大项</td><td>大项名称</td></tr><tr><td></td><td>大项金额</td></tr><tr><td>收费细项</td><td>项目名称</td></tr><tr><td></td><td>数量</td></tr><tr><td></td><td>单位</td></tr><tr><td></td><td>金额</td></tr><tr><td></td><td>备注</td></tr><tr><td>票据其他信息</td><td>入院时间</td></tr><tr><td></td><td>出院时间</td></tr><tr><td></td><td>住院天数</td></tr><tr><td></td><td>自付二</td></tr><tr><td></td><td>自付一</td></tr><tr><td></td><td>起付金额</td></tr><tr><td></td><td>超封顶金额</td></tr><tr><td></td><td>自费</td></tr><tr><td></td><td>本次医保范围内金额</td></tr><tr><td></td><td>累计医保内范围金额</td></tr><tr><td></td><td>门诊大额支付</td></tr><tr><td></td><td>残军补助支付</td></tr><tr><td></td><td>年度门诊大额累计支付</td></tr><tr><td></td><td>单位补充险[原公疗]支付</td></tr><tr><td></td><td>社会保障卡号</td></tr><tr><td></td><td>姓名</td></tr><tr><td></td><td>交易流水号</td></tr><tr><td></td><td>本次支付后个人账户余额</td></tr><tr><td></td><td>基金支付</td></tr><tr><td></td><td>现金支付</td></tr><tr><td></td><td>复核</td></tr><tr><td></td><td>自负</td></tr><tr><td></td><td>结算方式</td></tr><tr><td></td><td>医保统筹/公医记账</td></tr><tr><td></td><td>其他</td></tr><tr><td></td><td>个人支付金额</td></tr><tr><td></td><td>欠费</td></tr><tr><td></td><td>退休补充支付</td></tr><tr><td></td><td>医院类型</td></tr><tr><td></td><td>退款</td></tr><tr><td></td><td>补收</td></tr><tr><td></td><td>附加支付</td></tr><tr><td></td><td>分类自负</td></tr><tr><td></td><td>其它</td></tr><tr><td></td><td>预交款</td></tr><tr><td></td><td>个人缴费</td></tr></table>
        # @type Name: String
        # @param Content: 识别出的字段名称对应的值，也就是字段name对应的字符串结果
        # @type Content: String
        # @param Vertex: 识别出的文本行四点坐标
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Vertex: :class:`Tencentcloud::Ocr.v20181119.models.Polygon`
        # @param Coord: 识别出的文本行在旋转纠正之后的图像中的像素坐标
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Coord: :class:`Tencentcloud::Ocr.v20181119.models.Rect`

        attr_accessor :Name, :Content, :Vertex, :Coord

        def initialize(name=nil, content=nil, vertex=nil, coord=nil)
          @Name = name
          @Content = content
          @Vertex = vertex
          @Coord = coord
        end

        def deserialize(params)
          @Name = params['Name']
          @Content = params['Content']
          unless params['Vertex'].nil?
            @Vertex = Polygon.new
            @Vertex.deserialize(params['Vertex'])
          end
          unless params['Coord'].nil?
            @Coord = Rect.new
            @Coord.deserialize(params['Coord'])
          end
        end
      end

      # 对话消息
      class Message < TencentCloud::Common::AbstractModel
        # @param Role: <p>角色，支持：system、user、assistant。</p><p>- system：系统提示词；</p><p>- user：用户提示词+图片输入；</p><p>- assistant：预留给未来多轮对话，当前请求中会被忽略。</p>
        # @type Role: String
        # @param Content: <p>纯文本内容。与 Contents 二选一；若同时传递，Contents 优先。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Content: String
        # @param Contents: <p>多模态内容数组，支持文本+图片组合。与 Content 二选一；若同时传递，Contents 优先。推荐使用。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Contents: Array

        attr_accessor :Role, :Content, :Contents

        def initialize(role=nil, content=nil, contents=nil)
          @Role = role
          @Content = content
          @Contents = contents
        end

        def deserialize(params)
          @Role = params['Role']
          @Content = params['Content']
          unless params['Contents'].nil?
            @Contents = []
            params['Contents'].each do |i|
              messagecontent_tmp = MessageContent.new
              messagecontent_tmp.deserialize(i)
              @Contents << messagecontent_tmp
            end
          end
        end
      end

      # 多模态消息元素
      class MessageContent < TencentCloud::Common::AbstractModel
        # @param Type: <p>元素类型，支持：text、image_url。</p>
        # @type Type: String
        # @param Text: <p>文本内容，当 Type=text 时必填。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Text: String
        # @param ImageUrl: <p>图片引用，当 Type=image_url 时必填。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageUrl: :class:`Tencentcloud::Ocr.v20181119.models.MessageImageUrl`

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
            @ImageUrl = MessageImageUrl.new
            @ImageUrl.deserialize(params['ImageUrl'])
          end
        end
      end

      # 图片引用
      class MessageImageUrl < TencentCloud::Common::AbstractModel
        # @param Url: <p>图片 URL 或 Base64 Data URI。</p><p>- HTTP(S) URL：如 https://host/path/image.jpg，不允许内网地址；</p><p>- Base64 Data URI：如 data:image/png;base64,iVBORw0KGgo...；</p><p>- 支持格式：PNG、JPG、JPEG、BMP、WEBP、TIFF；</p><p>- 文件大小：≤ 10 MB；</p><p>- 单边分辨率：20 ~ 10000 px；</p><p>- 单次请求图片数：≤ 1 张。</p>
        # @type Url: String

        attr_accessor :Url

        def initialize(url=nil)
          @Url = url
        end

        def deserialize(params)
          @Url = params['Url']
        end
      end

      # MixedInvoiceDetect请求参数结构体
      class MixedInvoiceDetectRequest < TencentCloud::Common::AbstractModel
        # @param ReturnImage: 是否需要返回裁剪后的图片。
        # @type ReturnImage: Boolean
        # @param ImageBase64: 图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param IsPdf: 是否开启PDF识别，默认值为true，开启后可同时支持图片和PDF的识别。
        # @type IsPdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer

        attr_accessor :ReturnImage, :ImageBase64, :ImageUrl, :IsPdf, :PdfPageNumber

        def initialize(returnimage=nil, imagebase64=nil, imageurl=nil, ispdf=nil, pdfpagenumber=nil)
          @ReturnImage = returnimage
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
        end

        def deserialize(params)
          @ReturnImage = params['ReturnImage']
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
        end
      end

      # MixedInvoiceDetect返回参数结构体
      class MixedInvoiceDetectResponse < TencentCloud::Common::AbstractModel
        # @param InvoiceDetectInfos: 检测出的票据类型列表，具体内容请点击左侧链接。
        # @type InvoiceDetectInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InvoiceDetectInfos, :RequestId

        def initialize(invoicedetectinfos=nil, requestid=nil)
          @InvoiceDetectInfos = invoicedetectinfos
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InvoiceDetectInfos'].nil?
            @InvoiceDetectInfos = []
            params['InvoiceDetectInfos'].each do |i|
              invoicedetectinfo_tmp = InvoiceDetectInfo.new
              invoicedetectinfo_tmp.deserialize(i)
              @InvoiceDetectInfos << invoicedetectinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 混贴票据单张发票识别信息
      class MixedInvoiceItem < TencentCloud::Common::AbstractModel
        # @param Code: 识别结果。
        # OK：表示识别成功；FailedOperation.UnsupportedInvioce：表示不支持识别；
        # FailedOperation.UnKnowError：表示识别失败；
        # 其它错误码见各个票据接口的定义。
        # @type Code: String
        # @param Type: 识别出的图片所属的票据类型。
        # -1：未知类型
        # 0：出租车发票
        # 1：定额发票
        # 2：火车票
        # 3：增值税发票
        # 5：机票行程单
        # 8：通用机打发票
        # 9：汽车票
        # 10：轮船票
        # 11：增值税发票（卷票）
        # 12：购车发票
        # 13：过路过桥费发票
        # 15：非税发票
        # 16：全电发票
        # @type Type: Integer
        # @param Rect: 识别出的图片在混贴票据图片中的位置信息。与Angel结合可以得出原图位置，组成RotatedRect((X+0.5\*Width,Y+0.5\*Height), (Width, Height), Angle)，详情可参考OpenCV文档。
        # @type Rect: :class:`Tencentcloud::Ocr.v20181119.models.Rect`
        # @param Angle: 识别出的图片在混贴票据图片中的旋转角度。
        # @type Angle: Float
        # @param SingleInvoiceInfos: 识别到的内容。
        # @type SingleInvoiceInfos: Array
        # @param Page: 发票处于识别图片或PDF文件中的页教，默认从1开始。
        # @type Page: Integer

        attr_accessor :Code, :Type, :Rect, :Angle, :SingleInvoiceInfos, :Page

        def initialize(code=nil, type=nil, rect=nil, angle=nil, singleinvoiceinfos=nil, page=nil)
          @Code = code
          @Type = type
          @Rect = rect
          @Angle = angle
          @SingleInvoiceInfos = singleinvoiceinfos
          @Page = page
        end

        def deserialize(params)
          @Code = params['Code']
          @Type = params['Type']
          unless params['Rect'].nil?
            @Rect = Rect.new
            @Rect.deserialize(params['Rect'])
          end
          @Angle = params['Angle']
          unless params['SingleInvoiceInfos'].nil?
            @SingleInvoiceInfos = []
            params['SingleInvoiceInfos'].each do |i|
              singleinvoiceinfo_tmp = SingleInvoiceInfo.new
              singleinvoiceinfo_tmp.deserialize(i)
              @SingleInvoiceInfos << singleinvoiceinfo_tmp
            end
          end
          @Page = params['Page']
        end
      end

      # MixedInvoiceOCR请求参数结构体
      class MixedInvoiceOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG、PDF，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG、PDF，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param Types: 需要识别的票据类型列表，为空或不填表示识别全部类型。
        # 0：出租车发票
        # 1：定额发票
        # 2：火车票
        # 3：增值税发票
        # 5：机票行程单
        # 8：通用机打发票
        # 9：汽车票
        # 10：轮船票
        # 11：增值税发票（卷票 ）
        # 12：购车发票
        # 13：过路过桥费发票
        # 15：非税发票
        # 16：全电发票
        # ----------------------
        # -1：其他发票,（只传入此类型时，图片均采用其他票类型进行识别）
        # @type Types: Array
        # @param ReturnOther: 是否识别其他类型发票，默认为Yes
        # Yes：识别其他类型发票
        # No：不识别其他类型发票
        # @type ReturnOther: String
        # @param IsPdf: 是否开启PDF识别，默认值为true，开启后可同时支持图片和PDF的识别。
        # @type IsPdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer
        # @param ReturnMultiplePage: 是否开启PDF多页识别，默认值为false，开启后可同时支持多页PDF的识别返回，仅支持返回文件前30页。开启后IsPDF和PdfPageNumber入参不进行控制。
        # @type ReturnMultiplePage: Boolean

        attr_accessor :ImageBase64, :ImageUrl, :Types, :ReturnOther, :IsPdf, :PdfPageNumber, :ReturnMultiplePage

        def initialize(imagebase64=nil, imageurl=nil, types=nil, returnother=nil, ispdf=nil, pdfpagenumber=nil, returnmultiplepage=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @Types = types
          @ReturnOther = returnother
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
          @ReturnMultiplePage = returnmultiplepage
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @Types = params['Types']
          @ReturnOther = params['ReturnOther']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
          @ReturnMultiplePage = params['ReturnMultiplePage']
        end
      end

      # MixedInvoiceOCR返回参数结构体
      class MixedInvoiceOCRResponse < TencentCloud::Common::AbstractModel
        # @param MixedInvoiceItems: 混贴票据识别结果，具体内容请点击左侧链接。
        # @type MixedInvoiceItems: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MixedInvoiceItems, :RequestId

        def initialize(mixedinvoiceitems=nil, requestid=nil)
          @MixedInvoiceItems = mixedinvoiceitems
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MixedInvoiceItems'].nil?
            @MixedInvoiceItems = []
            params['MixedInvoiceItems'].each do |i|
              mixedinvoiceitem_tmp = MixedInvoiceItem.new
              mixedinvoiceitem_tmp.deserialize(i)
              @MixedInvoiceItems << mixedinvoiceitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 机动车销售统一发票
      class MotorVehicleSaleInvoice < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Code: 发票代码
        # @type Code: String
        # @param Number: 发票号码
        # @type Number: String
        # @param Date: 开票日期
        # @type Date: String
        # @param PretaxAmount: 税前金额
        # @type PretaxAmount: String
        # @param Total: 价税合计（小写）
        # @type Total: String
        # @param TotalCn: 价税合计（大写）
        # @type TotalCn: String
        # @param Seller: 销售方名称
        # @type Seller: String
        # @param SellerTaxID: 销售方单位代码
        # @type SellerTaxID: String
        # @param SellerTel: 销售方电话
        # @type SellerTel: String
        # @param SellerAddress: 销售方地址
        # @type SellerAddress: String
        # @param SellerBank: 销售方开户行
        # @type SellerBank: String
        # @param SellerBankAccount: 销售方银行账号
        # @type SellerBankAccount: String
        # @param Buyer: 购买方名称
        # @type Buyer: String
        # @param BuyerTaxID: 购买方纳税人识别号
        # @type BuyerTaxID: String
        # @param BuyerID: 购买方身份证号码/组织机构代码
        # @type BuyerID: String
        # @param TaxAuthorities: 主管税务机关
        # @type TaxAuthorities: String
        # @param TaxAuthoritiesCode: 主管税务机关代码
        # @type TaxAuthoritiesCode: String
        # @param VIN: 车辆识别代码
        # @type VIN: String
        # @param VehicleModel: 厂牌型号
        # @type VehicleModel: String
        # @param VehicleEngineCode: 发动机号码
        # @type VehicleEngineCode: String
        # @param CertificateNumber: 合格证号
        # @type CertificateNumber: String
        # @param InspectionNumber: 商检单号
        # @type InspectionNumber: String
        # @param MachineID: 机器编号
        # @type MachineID: String
        # @param VehicleType: 车辆类型
        # @type VehicleType: String
        # @param Kind: 发票消费类型
        # @type Kind: String
        # @param Province: 省
        # @type Province: String
        # @param City: 市
        # @type City: String
        # @param Tax: 合计税额
        # @type Tax: String
        # @param TaxRate: 税率
        # @type TaxRate: String
        # @param CompanySealMark: 是否有公司印章（0：没有，1：有）
        # @type CompanySealMark: Integer
        # @param Tonnage: 吨位
        # @type Tonnage: String
        # @param Remark: 备注
        # @type Remark: String
        # @param FormType: 发票联次
        # @type FormType: String
        # @param FormName: 发票联名
        # @type FormName: String
        # @param Issuer: 开票人
        # @type Issuer: String
        # @param TaxNum: 进口证明书号
        # @type TaxNum: String
        # @param TaxPayNum: 完税凭证号码
        # @type TaxPayNum: String
        # @param TaxCode: 税控码
        # @type TaxCode: String
        # @param MaxPeopleNum: 限乘人数
        # @type MaxPeopleNum: String
        # @param Origin: 产地
        # @type Origin: String
        # @param MachineCode: 机打发票代码
        # @type MachineCode: String
        # @param MachineNumber: 机打发票号码
        # @type MachineNumber: String
        # @param QRCodeMark: 是否存在二维码（1：有，0：无）
        # @type QRCodeMark: Integer

        attr_accessor :Title, :Code, :Number, :Date, :PretaxAmount, :Total, :TotalCn, :Seller, :SellerTaxID, :SellerTel, :SellerAddress, :SellerBank, :SellerBankAccount, :Buyer, :BuyerTaxID, :BuyerID, :TaxAuthorities, :TaxAuthoritiesCode, :VIN, :VehicleModel, :VehicleEngineCode, :CertificateNumber, :InspectionNumber, :MachineID, :VehicleType, :Kind, :Province, :City, :Tax, :TaxRate, :CompanySealMark, :Tonnage, :Remark, :FormType, :FormName, :Issuer, :TaxNum, :TaxPayNum, :TaxCode, :MaxPeopleNum, :Origin, :MachineCode, :MachineNumber, :QRCodeMark

        def initialize(title=nil, code=nil, number=nil, date=nil, pretaxamount=nil, total=nil, totalcn=nil, seller=nil, sellertaxid=nil, sellertel=nil, selleraddress=nil, sellerbank=nil, sellerbankaccount=nil, buyer=nil, buyertaxid=nil, buyerid=nil, taxauthorities=nil, taxauthoritiescode=nil, vin=nil, vehiclemodel=nil, vehicleenginecode=nil, certificatenumber=nil, inspectionnumber=nil, machineid=nil, vehicletype=nil, kind=nil, province=nil, city=nil, tax=nil, taxrate=nil, companysealmark=nil, tonnage=nil, remark=nil, formtype=nil, formname=nil, issuer=nil, taxnum=nil, taxpaynum=nil, taxcode=nil, maxpeoplenum=nil, origin=nil, machinecode=nil, machinenumber=nil, qrcodemark=nil)
          @Title = title
          @Code = code
          @Number = number
          @Date = date
          @PretaxAmount = pretaxamount
          @Total = total
          @TotalCn = totalcn
          @Seller = seller
          @SellerTaxID = sellertaxid
          @SellerTel = sellertel
          @SellerAddress = selleraddress
          @SellerBank = sellerbank
          @SellerBankAccount = sellerbankaccount
          @Buyer = buyer
          @BuyerTaxID = buyertaxid
          @BuyerID = buyerid
          @TaxAuthorities = taxauthorities
          @TaxAuthoritiesCode = taxauthoritiescode
          @VIN = vin
          @VehicleModel = vehiclemodel
          @VehicleEngineCode = vehicleenginecode
          @CertificateNumber = certificatenumber
          @InspectionNumber = inspectionnumber
          @MachineID = machineid
          @VehicleType = vehicletype
          @Kind = kind
          @Province = province
          @City = city
          @Tax = tax
          @TaxRate = taxrate
          @CompanySealMark = companysealmark
          @Tonnage = tonnage
          @Remark = remark
          @FormType = formtype
          @FormName = formname
          @Issuer = issuer
          @TaxNum = taxnum
          @TaxPayNum = taxpaynum
          @TaxCode = taxcode
          @MaxPeopleNum = maxpeoplenum
          @Origin = origin
          @MachineCode = machinecode
          @MachineNumber = machinenumber
          @QRCodeMark = qrcodemark
        end

        def deserialize(params)
          @Title = params['Title']
          @Code = params['Code']
          @Number = params['Number']
          @Date = params['Date']
          @PretaxAmount = params['PretaxAmount']
          @Total = params['Total']
          @TotalCn = params['TotalCn']
          @Seller = params['Seller']
          @SellerTaxID = params['SellerTaxID']
          @SellerTel = params['SellerTel']
          @SellerAddress = params['SellerAddress']
          @SellerBank = params['SellerBank']
          @SellerBankAccount = params['SellerBankAccount']
          @Buyer = params['Buyer']
          @BuyerTaxID = params['BuyerTaxID']
          @BuyerID = params['BuyerID']
          @TaxAuthorities = params['TaxAuthorities']
          @TaxAuthoritiesCode = params['TaxAuthoritiesCode']
          @VIN = params['VIN']
          @VehicleModel = params['VehicleModel']
          @VehicleEngineCode = params['VehicleEngineCode']
          @CertificateNumber = params['CertificateNumber']
          @InspectionNumber = params['InspectionNumber']
          @MachineID = params['MachineID']
          @VehicleType = params['VehicleType']
          @Kind = params['Kind']
          @Province = params['Province']
          @City = params['City']
          @Tax = params['Tax']
          @TaxRate = params['TaxRate']
          @CompanySealMark = params['CompanySealMark']
          @Tonnage = params['Tonnage']
          @Remark = params['Remark']
          @FormType = params['FormType']
          @FormName = params['FormName']
          @Issuer = params['Issuer']
          @TaxNum = params['TaxNum']
          @TaxPayNum = params['TaxPayNum']
          @TaxCode = params['TaxCode']
          @MaxPeopleNum = params['MaxPeopleNum']
          @Origin = params['Origin']
          @MachineCode = params['MachineCode']
          @MachineNumber = params['MachineNumber']
          @QRCodeMark = params['QRCodeMark']
        end
      end

      # MultimodalDocParse请求参数结构体
      class MultimodalDocParseRequest < TencentCloud::Common::AbstractModel
        # @param FileUrl: <p>文件的 Url 地址，支持FileType参数对应的文件格式及大小。文件下载时间不超过3秒。文件存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议文件存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type FileUrl: String
        # @param FileType: <p>支持解析的文件类型。</p><p>1：PDF 文档；</p><p>2：Word 文档（.doc / .docx）；</p><p>3：PPT 演示文稿（.ppt / .pptx）；</p><p>4：Excel 表格（.xls / .xlsx）；</p><p>5：Markdown 文档（.md）；</p><p>6：纯文本文件（.txt）；</p><p>7：图片文件（.png / .jpg / .jpeg 等）；</p><p>8：WPS 文档；</p><p>支持的文件大小：</p><p>PDF/WORD/PPT支持150M且300页以内、EXCEL支持10M以内、TXT支持10M以内、图片文件支持30M以内。</p><p></p><p>默认值：1</p>
        # @type FileType: Integer
        # @param ResultType: <p>输出格式。</p><p>1：json格式</p><p>2：markdown格式</p><p>3：xml格式</p><p>9：json+markdown+xml格式</p><p></p><p>默认值：9</p>
        # @type ResultType: Integer
        # @param EnableSubImg: <p>是否支持子图解析。仅输入格式为 Markdown 时生效，且子图需使用 Markdown 图片语法传入。</p><p></p><p>默认值：false</p>
        # @type EnableSubImg: Boolean
        # @param PageRange: <p>需要识别的页码范围，单次调用最多支持300页。</p><p>参数格式：1-10</p>
        # @type PageRange: String
        # @param TaskType: <p>任务类型</p><p>枚举值：</p><ul><li>0： 文档解析</li><li>1： 图片OCR识别</li><li>2： 切片文字识别</li><li>3： 切片表格识别</li><li>4： 切片代码识别</li></ul><p>默认值：0</p>
        # @type TaskType: Integer
        # @param EnableTableCellCoord: <p>是否输出单元格坐标。开启后，耗时会稍有增加。<br>默认值：false</p>
        # @type EnableTableCellCoord: Boolean

        attr_accessor :FileUrl, :FileType, :ResultType, :EnableSubImg, :PageRange, :TaskType, :EnableTableCellCoord

        def initialize(fileurl=nil, filetype=nil, resulttype=nil, enablesubimg=nil, pagerange=nil, tasktype=nil, enabletablecellcoord=nil)
          @FileUrl = fileurl
          @FileType = filetype
          @ResultType = resulttype
          @EnableSubImg = enablesubimg
          @PageRange = pagerange
          @TaskType = tasktype
          @EnableTableCellCoord = enabletablecellcoord
        end

        def deserialize(params)
          @FileUrl = params['FileUrl']
          @FileType = params['FileType']
          @ResultType = params['ResultType']
          @EnableSubImg = params['EnableSubImg']
          @PageRange = params['PageRange']
          @TaskType = params['TaskType']
          @EnableTableCellCoord = params['EnableTableCellCoord']
        end
      end

      # MultimodalDocParse返回参数结构体
      class MultimodalDocParseResponse < TencentCloud::Common::AbstractModel
        # @param ResultUrl: <p>结果的临时下载地址。文件类型为zip压缩包，下载链接有效期30分钟。压缩包内包含*.md、*.json以及images文件夹。</p>
        # @type ResultUrl: String
        # @param FailedPages: <p>解析失败的页码列表。</p>
        # @type FailedPages: Array
        # @param SuccessPageNum: <p>解析成功页数。</p>
        # @type SuccessPageNum: Integer
        # @param FailPageNum: <p>解析失败页数。</p>
        # @type FailPageNum: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResultUrl, :FailedPages, :SuccessPageNum, :FailPageNum, :RequestId

        def initialize(resulturl=nil, failedpages=nil, successpagenum=nil, failpagenum=nil, requestid=nil)
          @ResultUrl = resulturl
          @FailedPages = failedpages
          @SuccessPageNum = successpagenum
          @FailPageNum = failpagenum
          @RequestId = requestid
        end

        def deserialize(params)
          @ResultUrl = params['ResultUrl']
          unless params['FailedPages'].nil?
            @FailedPages = []
            params['FailedPages'].each do |i|
              reconstructdocumentfailedpage_tmp = ReconstructDocumentFailedPage.new
              reconstructdocumentfailedpage_tmp.deserialize(i)
              @FailedPages << reconstructdocumentfailedpage_tmp
            end
          end
          @SuccessPageNum = params['SuccessPageNum']
          @FailPageNum = params['FailPageNum']
          @RequestId = params['RequestId']
        end
      end

      # 非税收入
      class NonTaxIncomeBill < TencentCloud::Common::AbstractModel
        # @param Title: <p>发票名称</p>
        # @type Title: String
        # @param Number: <p>发票号码</p>
        # @type Number: String
        # @param Code: <p>发票代码</p>
        # @type Code: String
        # @param CheckCode: <p>校验码</p>
        # @type CheckCode: String
        # @param Date: <p>开票日期</p>
        # @type Date: String
        # @param Total: <p>价税合计（小写）</p>
        # @type Total: String
        # @param TotalCn: <p>价税合计（大写）</p>
        # @type TotalCn: String
        # @param Buyer: <p>交款人名称</p>
        # @type Buyer: String
        # @param BuyerTaxID: <p>交款人纳税人识别号</p>
        # @type BuyerTaxID: String
        # @param Seller: <p>收款人名称</p>
        # @type Seller: String
        # @param SellerCompany: <p>收款单位名称</p>
        # @type SellerCompany: String
        # @param Remark: <p>备注</p>
        # @type Remark: String
        # @param CurrencyCode: <p>币种</p>
        # @type CurrencyCode: String
        # @param Reviewer: <p>复核人</p>
        # @type Reviewer: String
        # @param QRCodeMark: <p>是否存在二维码（1：有，0：无）</p>
        # @type QRCodeMark: Integer
        # @param OtherInfo: <p>其他信息</p>
        # @type OtherInfo: String
        # @param PaymentCode: <p>缴款码</p>
        # @type PaymentCode: String
        # @param ReceiveUnitCode: <p>执收单位编码</p>
        # @type ReceiveUnitCode: String
        # @param Receiver: <p>执收单位名称</p>
        # @type Receiver: String
        # @param Operator: <p>经办人</p>
        # @type Operator: String
        # @param PayerAccount: <p>付款人账号</p>
        # @type PayerAccount: String
        # @param PayerBank: <p>付款人开户银行</p>
        # @type PayerBank: String
        # @param ReceiverAccount: <p>收款人账号</p>
        # @type ReceiverAccount: String
        # @param ReceiverBank: <p>收款人开户银行</p>
        # @type ReceiverBank: String
        # @param NonTaxItems: <p>条目</p>
        # @type NonTaxItems: Array
        # @param BillName: <p>票据名称</p>
        # @type BillName: String

        attr_accessor :Title, :Number, :Code, :CheckCode, :Date, :Total, :TotalCn, :Buyer, :BuyerTaxID, :Seller, :SellerCompany, :Remark, :CurrencyCode, :Reviewer, :QRCodeMark, :OtherInfo, :PaymentCode, :ReceiveUnitCode, :Receiver, :Operator, :PayerAccount, :PayerBank, :ReceiverAccount, :ReceiverBank, :NonTaxItems, :BillName

        def initialize(title=nil, number=nil, code=nil, checkcode=nil, date=nil, total=nil, totalcn=nil, buyer=nil, buyertaxid=nil, seller=nil, sellercompany=nil, remark=nil, currencycode=nil, reviewer=nil, qrcodemark=nil, otherinfo=nil, paymentcode=nil, receiveunitcode=nil, receiver=nil, operator=nil, payeraccount=nil, payerbank=nil, receiveraccount=nil, receiverbank=nil, nontaxitems=nil, billname=nil)
          @Title = title
          @Number = number
          @Code = code
          @CheckCode = checkcode
          @Date = date
          @Total = total
          @TotalCn = totalcn
          @Buyer = buyer
          @BuyerTaxID = buyertaxid
          @Seller = seller
          @SellerCompany = sellercompany
          @Remark = remark
          @CurrencyCode = currencycode
          @Reviewer = reviewer
          @QRCodeMark = qrcodemark
          @OtherInfo = otherinfo
          @PaymentCode = paymentcode
          @ReceiveUnitCode = receiveunitcode
          @Receiver = receiver
          @Operator = operator
          @PayerAccount = payeraccount
          @PayerBank = payerbank
          @ReceiverAccount = receiveraccount
          @ReceiverBank = receiverbank
          @NonTaxItems = nontaxitems
          @BillName = billname
        end

        def deserialize(params)
          @Title = params['Title']
          @Number = params['Number']
          @Code = params['Code']
          @CheckCode = params['CheckCode']
          @Date = params['Date']
          @Total = params['Total']
          @TotalCn = params['TotalCn']
          @Buyer = params['Buyer']
          @BuyerTaxID = params['BuyerTaxID']
          @Seller = params['Seller']
          @SellerCompany = params['SellerCompany']
          @Remark = params['Remark']
          @CurrencyCode = params['CurrencyCode']
          @Reviewer = params['Reviewer']
          @QRCodeMark = params['QRCodeMark']
          @OtherInfo = params['OtherInfo']
          @PaymentCode = params['PaymentCode']
          @ReceiveUnitCode = params['ReceiveUnitCode']
          @Receiver = params['Receiver']
          @Operator = params['Operator']
          @PayerAccount = params['PayerAccount']
          @PayerBank = params['PayerBank']
          @ReceiverAccount = params['ReceiverAccount']
          @ReceiverBank = params['ReceiverBank']
          unless params['NonTaxItems'].nil?
            @NonTaxItems = []
            params['NonTaxItems'].each do |i|
              nontaxitem_tmp = NonTaxItem.new
              nontaxitem_tmp.deserialize(i)
              @NonTaxItems << nontaxitem_tmp
            end
          end
          @BillName = params['BillName']
        end
      end

      # 非税收入条目
      class NonTaxItem < TencentCloud::Common::AbstractModel
        # @param ItemID: 项目编码
        # @type ItemID: String
        # @param Name: 项目名称
        # @type Name: String
        # @param Unit: 单位
        # @type Unit: String
        # @param Quantity: 数量
        # @type Quantity: String
        # @param Standard: 标准
        # @type Standard: String
        # @param Total: 金额
        # @type Total: String

        attr_accessor :ItemID, :Name, :Unit, :Quantity, :Standard, :Total

        def initialize(itemid=nil, name=nil, unit=nil, quantity=nil, standard=nil, total=nil)
          @ItemID = itemid
          @Name = name
          @Unit = unit
          @Quantity = quantity
          @Standard = standard
          @Total = total
        end

        def deserialize(params)
          @ItemID = params['ItemID']
          @Name = params['Name']
          @Unit = params['Unit']
          @Quantity = params['Quantity']
          @Standard = params['Standard']
          @Total = params['Total']
        end
      end

      # ocr结果信息
      class OCRResult < TencentCloud::Common::AbstractModel
        # @param IDCardResult: 身份证结果
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IDCardResult: :class:`Tencentcloud::Ocr.v20181119.models.IDCardResult`

        attr_accessor :IDCardResult

        def initialize(idcardresult=nil)
          @IDCardResult = idcardresult
        end

        def deserialize(params)
          unless params['IDCardResult'].nil?
            @IDCardResult = IDCardResult.new
            @IDCardResult.deserialize(params['IDCardResult'])
          end
        end
      end

      # 网约车行程单
      class OnlineTaxiItinerary < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Content: 识别出的字段名称
        # @type Content: Array

        attr_accessor :Title, :Content

        def initialize(title=nil, content=nil)
          @Title = title
          @Content = content
        end

        def deserialize(params)
          @Title = params['Title']
          unless params['Content'].nil?
            @Content = []
            params['Content'].each do |i|
              onlinetaxiitineraryinfo_tmp = OnlineTaxiItineraryInfo.new
              onlinetaxiitineraryinfo_tmp.deserialize(i)
              @Content << onlinetaxiitineraryinfo_tmp
            end
          end
        end
      end

      # 网约车行程单识别结果
      class OnlineTaxiItineraryInfo < TencentCloud::Common::AbstractModel
        # @param Name: 识别出的字段名称(关键字)，支持以下字段：
        # 发票代码、 机打代码、 发票号码、 发动机号码、 合格证号、 机打号码、 价税合计(小写)、 销货单位名称、 身份证号码/组织机构代码、 购买方名称、 销售方纳税人识别号、 购买方纳税人识别号、主管税务机关、 主管税务机关代码、 开票日期、 不含税价(小写)、 吨位、增值税税率或征收率、 车辆识别代号/车架号码、 增值税税额、 厂牌型号、 省、 市、 发票消费类型、 销售方电话、 销售方账号、 产地、 进口证明书号、 车辆类型、 机器编号、备注、开票人、限乘人数、商检单号、销售方地址、销售方开户银行、价税合计、发票类型。
        # @type Name: String
        # @param Value: 识别出的字段名称对应的值，也就是字段name对应的字符串结果。
        # @type Value: String
        # @param Row: 字段所在行，下标从0开始，非行字段或未能识别行号的返回-1
        # @type Row: Integer

        attr_accessor :Name, :Value, :Row

        def initialize(name=nil, value=nil, row=nil)
          @Name = name
          @Value = value
          @Row = row
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
          @Row = params['Row']
        end
      end

      # 其他发票
      class OtherInvoice < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Total: 金额
        # @type Total: String
        # @param OtherInvoiceListItems: 列表
        # @type OtherInvoiceListItems: Array
        # @param OtherInvoiceTableItems: 表格
        # @type OtherInvoiceTableItems: Array
        # @param Date: 发票日期
        # @type Date: String

        attr_accessor :Title, :Total, :OtherInvoiceListItems, :OtherInvoiceTableItems, :Date

        def initialize(title=nil, total=nil, otherinvoicelistitems=nil, otherinvoicetableitems=nil, date=nil)
          @Title = title
          @Total = total
          @OtherInvoiceListItems = otherinvoicelistitems
          @OtherInvoiceTableItems = otherinvoicetableitems
          @Date = date
        end

        def deserialize(params)
          @Title = params['Title']
          @Total = params['Total']
          unless params['OtherInvoiceListItems'].nil?
            @OtherInvoiceListItems = []
            params['OtherInvoiceListItems'].each do |i|
              otherinvoiceitem_tmp = OtherInvoiceItem.new
              otherinvoiceitem_tmp.deserialize(i)
              @OtherInvoiceListItems << otherinvoiceitem_tmp
            end
          end
          unless params['OtherInvoiceTableItems'].nil?
            @OtherInvoiceTableItems = []
            params['OtherInvoiceTableItems'].each do |i|
              otherinvoicelist_tmp = OtherInvoiceList.new
              otherinvoicelist_tmp.deserialize(i)
              @OtherInvoiceTableItems << otherinvoicelist_tmp
            end
          end
          @Date = params['Date']
        end
      end

      # OtherInvoiceItem
      class OtherInvoiceItem < TencentCloud::Common::AbstractModel
        # @param Name: 票面key值
        # @type Name: String
        # @param Value: 票面value值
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

      # 其他票Table
      class OtherInvoiceList < TencentCloud::Common::AbstractModel
        # @param OtherInvoiceItemList: 列表
        # @type OtherInvoiceItemList: Array

        attr_accessor :OtherInvoiceItemList

        def initialize(otherinvoiceitemlist=nil)
          @OtherInvoiceItemList = otherinvoiceitemlist
        end

        def deserialize(params)
          unless params['OtherInvoiceItemList'].nil?
            @OtherInvoiceItemList = []
            params['OtherInvoiceItemList'].each do |i|
              otherinvoiceitem_tmp = OtherInvoiceItem.new
              otherinvoiceitem_tmp.deserialize(i)
              @OtherInvoiceItemList << otherinvoiceitem_tmp
            end
          end
        end
      end

      # 海外发票
      class OverseasInvoice < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Content: 识别出的字段名称(关键字)
        # @type Content: Array

        attr_accessor :Title, :Content

        def initialize(title=nil, content=nil)
          @Title = title
          @Content = content
        end

        def deserialize(params)
          @Title = params['Title']
          unless params['Content'].nil?
            @Content = []
            params['Content'].each do |i|
              otherinvoiceitem_tmp = OtherInvoiceItem.new
              otherinvoiceitem_tmp.deserialize(i)
              @Content << otherinvoiceitem_tmp
            end
          end
        end
      end

      # 通行费发票信息
      class PassInvoiceInfo < TencentCloud::Common::AbstractModel
        # @param NumberPlate: <p>通行费车牌号；数电通行费源字段 cph 写入该字段。</p>
        # @type NumberPlate: String
        # @param Type: <p>通行费类型；数电通行费源字段 cllx 写入该字</p>
        # @type Type: String
        # @param PassDateBegin: <p>通行日期起</p>
        # @type PassDateBegin: String
        # @param PassDateEnd: <p>通行日期止</p>
        # @type PassDateEnd: String
        # @param TaxClassifyCode: <p>税收分类编码</p>
        # @type TaxClassifyCode: String

        attr_accessor :NumberPlate, :Type, :PassDateBegin, :PassDateEnd, :TaxClassifyCode

        def initialize(numberplate=nil, type=nil, passdatebegin=nil, passdateend=nil, taxclassifycode=nil)
          @NumberPlate = numberplate
          @Type = type
          @PassDateBegin = passdatebegin
          @PassDateEnd = passdateend
          @TaxClassifyCode = taxclassifycode
        end

        def deserialize(params)
          @NumberPlate = params['NumberPlate']
          @Type = params['Type']
          @PassDateBegin = params['PassDateBegin']
          @PassDateEnd = params['PassDateEnd']
          @TaxClassifyCode = params['TaxClassifyCode']
        end
      end

      # PassportOCR请求参数结构体
      class PassportOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。建议图片存储于腾讯云，可保障更高的下载速度和稳定性。
        # @type ImageUrl: String
        # @param Type: 默认填写CN
        # 支持中国大陆地区护照。
        # @type Type: String
        # @param CropPortrait: 是否返回头像和位置坐标
        # @type CropPortrait: Boolean

        attr_accessor :ImageBase64, :ImageUrl, :Type, :CropPortrait

        def initialize(imagebase64=nil, imageurl=nil, type=nil, cropportrait=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @Type = type
          @CropPortrait = cropportrait
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @Type = params['Type']
          @CropPortrait = params['CropPortrait']
        end
      end

      # PassportOCR返回参数结构体
      class PassportOCRResponse < TencentCloud::Common::AbstractModel
        # @param Country: 国家码
        # @type Country: String
        # @param PassportNo: 护照号
        # @type PassportNo: String
        # @param Sex: 性别
        # @type Sex: String
        # @param Nationality: 国籍
        # @type Nationality: String
        # @param BirthDate: 出生日期
        # @type BirthDate: String
        # @param BirthPlace: 出生地点
        # @type BirthPlace: String
        # @param IssueDate: 签发日期
        # @type IssueDate: String
        # @param IssuePlace: 签发地点
        # @type IssuePlace: String
        # @param ExpiryDate: 有效期
        # @type ExpiryDate: String
        # @param Signature: 持证人签名
        # @type Signature: String
        # @param CodeSet: 最下方第一行 MRZ Code 序列
        # @type CodeSet: String
        # @param CodeCrc: 最下方第二行 MRZ Code 序列
        # @type CodeCrc: String
        # @param Name: 姓名
        # @type Name: String
        # @param FamilyName: 姓
        # @type FamilyName: String
        # @param FirstName: 名
        # @type FirstName: String
        # @param PortraitImageInfo: 头像和坐标信息
        # @type PortraitImageInfo: :class:`Tencentcloud::Ocr.v20181119.models.PortraitImageInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Country, :PassportNo, :Sex, :Nationality, :BirthDate, :BirthPlace, :IssueDate, :IssuePlace, :ExpiryDate, :Signature, :CodeSet, :CodeCrc, :Name, :FamilyName, :FirstName, :PortraitImageInfo, :RequestId

        def initialize(country=nil, passportno=nil, sex=nil, nationality=nil, birthdate=nil, birthplace=nil, issuedate=nil, issueplace=nil, expirydate=nil, signature=nil, codeset=nil, codecrc=nil, name=nil, familyname=nil, firstname=nil, portraitimageinfo=nil, requestid=nil)
          @Country = country
          @PassportNo = passportno
          @Sex = sex
          @Nationality = nationality
          @BirthDate = birthdate
          @BirthPlace = birthplace
          @IssueDate = issuedate
          @IssuePlace = issueplace
          @ExpiryDate = expirydate
          @Signature = signature
          @CodeSet = codeset
          @CodeCrc = codecrc
          @Name = name
          @FamilyName = familyname
          @FirstName = firstname
          @PortraitImageInfo = portraitimageinfo
          @RequestId = requestid
        end

        def deserialize(params)
          @Country = params['Country']
          @PassportNo = params['PassportNo']
          @Sex = params['Sex']
          @Nationality = params['Nationality']
          @BirthDate = params['BirthDate']
          @BirthPlace = params['BirthPlace']
          @IssueDate = params['IssueDate']
          @IssuePlace = params['IssuePlace']
          @ExpiryDate = params['ExpiryDate']
          @Signature = params['Signature']
          @CodeSet = params['CodeSet']
          @CodeCrc = params['CodeCrc']
          @Name = params['Name']
          @FamilyName = params['FamilyName']
          @FirstName = params['FirstName']
          unless params['PortraitImageInfo'].nil?
            @PortraitImageInfo = PortraitImageInfo.new
            @PortraitImageInfo.deserialize(params['PortraitImageInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 信息区证件内容
      class PassportRecognizeInfos < TencentCloud::Common::AbstractModel
        # @param Type: <p>证件类型（护照信息页识别结果）</p>
        # @type Type: String
        # @param IssuingCountry: <p>发行国家（护照信息页识别结果）</p>
        # @type IssuingCountry: String
        # @param PassportID: <p>护照号码（护照信息页识别结果）</p>
        # @type PassportID: String
        # @param Surname: <p>姓（护照信息页识别结果）</p>
        # @type Surname: String
        # @param GivenName: <p>名（护照信息页识别结果）</p>
        # @type GivenName: String
        # @param Name: <p>姓名（护照信息页识别结果）</p>
        # @type Name: String
        # @param Nationality: <p>国籍信息（护照信息页识别结果）</p>
        # @type Nationality: String
        # @param DateOfBirth: <p>出生日期（护照信息页识别结果）</p>
        # @type DateOfBirth: String
        # @param Sex: <p>性别（护照信息页识别结果）</p>
        # @type Sex: String
        # @param DateOfIssuance: <p>发行日期（护照信息页识别结果）</p>
        # @type DateOfIssuance: String
        # @param DateOfExpiration: <p>截止日期（护照信息页识别结果）</p>
        # @type DateOfExpiration: String
        # @param Signature: <p>持证人签名（护照信息页识别结果）</p><p>仅中国大陆护照支持返回此字段，港澳台及境外护照不支持</p>
        # @type Signature: String
        # @param IssuePlace: <p>签发地点（护照信息页识别结果）</p><p>仅中国大陆护照支持返回此字段，港澳台及境外护照不支持</p>
        # @type IssuePlace: String
        # @param IssuingAuthority: <p>签发机关（护照信息页识别结果）</p><p>仅中国大陆护照支持返回此字段，港澳台及境外护照不支持</p>
        # @type IssuingAuthority: String
        # @param BirthPlace: <p>出生地（护照信息页识别结果）</p>
        # @type BirthPlace: String

        attr_accessor :Type, :IssuingCountry, :PassportID, :Surname, :GivenName, :Name, :Nationality, :DateOfBirth, :Sex, :DateOfIssuance, :DateOfExpiration, :Signature, :IssuePlace, :IssuingAuthority, :BirthPlace

        def initialize(type=nil, issuingcountry=nil, passportid=nil, surname=nil, givenname=nil, name=nil, nationality=nil, dateofbirth=nil, sex=nil, dateofissuance=nil, dateofexpiration=nil, signature=nil, issueplace=nil, issuingauthority=nil, birthplace=nil)
          @Type = type
          @IssuingCountry = issuingcountry
          @PassportID = passportid
          @Surname = surname
          @GivenName = givenname
          @Name = name
          @Nationality = nationality
          @DateOfBirth = dateofbirth
          @Sex = sex
          @DateOfIssuance = dateofissuance
          @DateOfExpiration = dateofexpiration
          @Signature = signature
          @IssuePlace = issueplace
          @IssuingAuthority = issuingauthority
          @BirthPlace = birthplace
        end

        def deserialize(params)
          @Type = params['Type']
          @IssuingCountry = params['IssuingCountry']
          @PassportID = params['PassportID']
          @Surname = params['Surname']
          @GivenName = params['GivenName']
          @Name = params['Name']
          @Nationality = params['Nationality']
          @DateOfBirth = params['DateOfBirth']
          @Sex = params['Sex']
          @DateOfIssuance = params['DateOfIssuance']
          @DateOfExpiration = params['DateOfExpiration']
          @Signature = params['Signature']
          @IssuePlace = params['IssuePlace']
          @IssuingAuthority = params['IssuingAuthority']
          @BirthPlace = params['BirthPlace']
        end
      end

      # 外国人永久居留证信息返回
      class PermanentResidencePermitInfo < TencentCloud::Common::AbstractModel
        # @param Name: 姓名（人像面）
        # @type Name: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Sex: 性别（人像面）
        # @type Sex: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Nation: 民族（人像面）
        # @type Nation: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Birth: 出生日期（人像面）
        # @type Birth: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Address: 地址（人像面）
        # @type Address: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param IdNum: 公民身份号码（人像面）
        # @type IdNum: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Authority: 发证机关（国徽面）
        # @type Authority: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param ValidDate: 证件有效期（国徽面）
        # @type ValidDate: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param WarnInfos: WarnInfos，告警信息
        # @type WarnInfos: :class:`Tencentcloud::Ocr.v20181119.models.CardWarnInfo`
        # @param CardImage: IdCard，裁剪后身份证照片的base64编码，请求 EnableCropImage 时返回；
        # @type CardImage: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param PortraitImage: Portrait，身份证头像照片的base64编码，请求 EnablePortrait 时返回；
        # @type PortraitImage: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param HolderNum: 持证人持有号码，外国人永久居留证 返回该字段
        # @type HolderNum: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Nationality: 国籍，外国人永久居留证 返回该字段
        # @type Nationality: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param EnName: 英文名
        # 示例值：Ming Li
        # @type EnName: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`

        attr_accessor :Name, :Sex, :Nation, :Birth, :Address, :IdNum, :Authority, :ValidDate, :WarnInfos, :CardImage, :PortraitImage, :HolderNum, :Nationality, :EnName

        def initialize(name=nil, sex=nil, nation=nil, birth=nil, address=nil, idnum=nil, authority=nil, validdate=nil, warninfos=nil, cardimage=nil, portraitimage=nil, holdernum=nil, nationality=nil, enname=nil)
          @Name = name
          @Sex = sex
          @Nation = nation
          @Birth = birth
          @Address = address
          @IdNum = idnum
          @Authority = authority
          @ValidDate = validdate
          @WarnInfos = warninfos
          @CardImage = cardimage
          @PortraitImage = portraitimage
          @HolderNum = holdernum
          @Nationality = nationality
          @EnName = enname
        end

        def deserialize(params)
          unless params['Name'].nil?
            @Name = ContentInfo.new
            @Name.deserialize(params['Name'])
          end
          unless params['Sex'].nil?
            @Sex = ContentInfo.new
            @Sex.deserialize(params['Sex'])
          end
          unless params['Nation'].nil?
            @Nation = ContentInfo.new
            @Nation.deserialize(params['Nation'])
          end
          unless params['Birth'].nil?
            @Birth = ContentInfo.new
            @Birth.deserialize(params['Birth'])
          end
          unless params['Address'].nil?
            @Address = ContentInfo.new
            @Address.deserialize(params['Address'])
          end
          unless params['IdNum'].nil?
            @IdNum = ContentInfo.new
            @IdNum.deserialize(params['IdNum'])
          end
          unless params['Authority'].nil?
            @Authority = ContentInfo.new
            @Authority.deserialize(params['Authority'])
          end
          unless params['ValidDate'].nil?
            @ValidDate = ContentInfo.new
            @ValidDate.deserialize(params['ValidDate'])
          end
          unless params['WarnInfos'].nil?
            @WarnInfos = CardWarnInfo.new
            @WarnInfos.deserialize(params['WarnInfos'])
          end
          unless params['CardImage'].nil?
            @CardImage = ContentInfo.new
            @CardImage.deserialize(params['CardImage'])
          end
          unless params['PortraitImage'].nil?
            @PortraitImage = ContentInfo.new
            @PortraitImage.deserialize(params['PortraitImage'])
          end
          unless params['HolderNum'].nil?
            @HolderNum = ContentInfo.new
            @HolderNum.deserialize(params['HolderNum'])
          end
          unless params['Nationality'].nil?
            @Nationality = ContentInfo.new
            @Nationality.deserialize(params['Nationality'])
          end
          unless params['EnName'].nil?
            @EnName = ContentInfo.new
            @EnName.deserialize(params['EnName'])
          end
        end
      end

      # PermitOCR请求参数结构体
      class PermitOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 7M。图片下载时间不超过 3 秒。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 7M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String
        # @param CropPortrait: <p>是否返回头像照片，默认为 false</p>
        # @type CropPortrait: Boolean

        attr_accessor :ImageBase64, :ImageUrl, :CropPortrait

        def initialize(imagebase64=nil, imageurl=nil, cropportrait=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @CropPortrait = cropportrait
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @CropPortrait = params['CropPortrait']
        end
      end

      # PermitOCR返回参数结构体
      class PermitOCRResponse < TencentCloud::Common::AbstractModel
        # @param Name: <p>姓名</p>
        # @type Name: String
        # @param EnglishName: <p>英文姓名</p>
        # @type EnglishName: String
        # @param Number: <p>证件号</p>
        # @type Number: String
        # @param Sex: <p>性别</p>
        # @type Sex: String
        # @param ValidDate: <p>有效期限</p>
        # @type ValidDate: String
        # @param IssueAuthority: <p>签发机关</p>
        # @type IssueAuthority: String
        # @param IssueAddress: <p>签发地点</p>
        # @type IssueAddress: String
        # @param Birthday: <p>出生日期</p>
        # @type Birthday: String
        # @param PortraitImage: <p>头像照片的base64</p>
        # @type PortraitImage: String
        # @param Type: <p>返回类型</p>
        # @type Type: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Name, :EnglishName, :Number, :Sex, :ValidDate, :IssueAuthority, :IssueAddress, :Birthday, :PortraitImage, :Type, :RequestId

        def initialize(name=nil, englishname=nil, number=nil, sex=nil, validdate=nil, issueauthority=nil, issueaddress=nil, birthday=nil, portraitimage=nil, type=nil, requestid=nil)
          @Name = name
          @EnglishName = englishname
          @Number = number
          @Sex = sex
          @ValidDate = validdate
          @IssueAuthority = issueauthority
          @IssueAddress = issueaddress
          @Birthday = birthday
          @PortraitImage = portraitimage
          @Type = type
          @RequestId = requestid
        end

        def deserialize(params)
          @Name = params['Name']
          @EnglishName = params['EnglishName']
          @Number = params['Number']
          @Sex = params['Sex']
          @ValidDate = params['ValidDate']
          @IssueAuthority = params['IssueAuthority']
          @IssueAddress = params['IssueAddress']
          @Birthday = params['Birthday']
          @PortraitImage = params['PortraitImage']
          @Type = params['Type']
          @RequestId = params['RequestId']
        end
      end

      # 文本的坐标，以四个顶点坐标表示
      # 注意：此字段可能返回 null，表示取不到有效值
      class Polygon < TencentCloud::Common::AbstractModel
        # @param LeftTop: <p>左上顶点坐标</p>
        # @type LeftTop: :class:`Tencentcloud::Ocr.v20181119.models.Coord`
        # @param RightTop: <p>右上顶点坐标</p>
        # @type RightTop: :class:`Tencentcloud::Ocr.v20181119.models.Coord`
        # @param RightBottom: <p>右下顶点坐标</p>
        # @type RightBottom: :class:`Tencentcloud::Ocr.v20181119.models.Coord`
        # @param LeftBottom: <p>左下顶点坐标</p>
        # @type LeftBottom: :class:`Tencentcloud::Ocr.v20181119.models.Coord`

        attr_accessor :LeftTop, :RightTop, :RightBottom, :LeftBottom

        def initialize(lefttop=nil, righttop=nil, rightbottom=nil, leftbottom=nil)
          @LeftTop = lefttop
          @RightTop = righttop
          @RightBottom = rightbottom
          @LeftBottom = leftbottom
        end

        def deserialize(params)
          unless params['LeftTop'].nil?
            @LeftTop = Coord.new
            @LeftTop.deserialize(params['LeftTop'])
          end
          unless params['RightTop'].nil?
            @RightTop = Coord.new
            @RightTop.deserialize(params['RightTop'])
          end
          unless params['RightBottom'].nil?
            @RightBottom = Coord.new
            @RightBottom.deserialize(params['RightBottom'])
          end
          unless params['LeftBottom'].nil?
            @LeftBottom = Coord.new
            @LeftBottom.deserialize(params['LeftBottom'])
          end
        end
      end

      # 头像照片和坐标
      class PortraitImageInfo < TencentCloud::Common::AbstractModel
        # @param PortraitImage: <p>头像</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PortraitImage: String
        # @param ImageCoordinates: <p>头像坐标</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageCoordinates: :class:`Tencentcloud::Ocr.v20181119.models.ImageCoordinates`

        attr_accessor :PortraitImage, :ImageCoordinates

        def initialize(portraitimage=nil, imagecoordinates=nil)
          @PortraitImage = portraitimage
          @ImageCoordinates = imagecoordinates
        end

        def deserialize(params)
          @PortraitImage = params['PortraitImage']
          unless params['ImageCoordinates'].nil?
            @ImageCoordinates = ImageCoordinates.new
            @ImageCoordinates.deserialize(params['ImageCoordinates'])
          end
        end
      end

      # 这是OCR在高精度识别下返回的坐标值，采用的是由一个数组表示4个顶点的坐标构成，如[0,1,2,3,4,5,6,7]
      # - (0,1) 左上角坐标
      # - (2,3) 右上角坐标
      # - (4,5) 右下角坐标
      # - (6,7) 左下角坐标
      class Positions < TencentCloud::Common::AbstractModel
        # @param Position: 这是OCR在高精度识别下返回的坐标值，采用的是由一个数组表示4个顶点的坐标构成，如[0,1,2,3,4,5,6,7]
        # - (0,1) 左上角坐标
        # - (2,3) 右上角坐标
        # - (4,5) 右下角坐标
        # - (6,7) 左下角坐标
        # @type Position: Array

        attr_accessor :Position

        def initialize(position=nil)
          @Position = position
        end

        def deserialize(params)
          @Position = params['Position']
        end
      end

      # 图片大小
      class QrcodeImgSize < TencentCloud::Common::AbstractModel
        # @param Wide: 宽
        # @type Wide: Integer
        # @param High: 高
        # @type High: Integer

        attr_accessor :Wide, :High

        def initialize(wide=nil, high=nil)
          @Wide = wide
          @High = high
        end

        def deserialize(params)
          @Wide = params['Wide']
          @High = params['High']
        end
      end

      # QrcodeOCR请求参数结构体
      class QrcodeOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片的 Base64 值。要求图片经Base64编码后不超过 10M，支持PNG、JPG、JPEG、PDF格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片的 Url 地址。要求图片经Base64编码后不超过 10M，支持PNG、JPG、JPEG、PDF格式。建议图片存储于腾讯云，可保障更高的下载速度和稳定性。</p>
        # @type ImageUrl: String

        attr_accessor :ImageBase64, :ImageUrl

        def initialize(imagebase64=nil, imageurl=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
        end
      end

      # QrcodeOCR返回参数结构体
      class QrcodeOCRResponse < TencentCloud::Common::AbstractModel
        # @param CodeResults: <p>二维码/条形码识别结果信息，具体内容请点击左侧链接。</p>
        # @type CodeResults: Array
        # @param ImgSize: <p>图片大小，具体内容请点击左侧链接。</p>
        # @type ImgSize: :class:`Tencentcloud::Ocr.v20181119.models.QrcodeImgSize`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CodeResults, :ImgSize, :RequestId

        def initialize(coderesults=nil, imgsize=nil, requestid=nil)
          @CodeResults = coderesults
          @ImgSize = imgsize
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CodeResults'].nil?
            @CodeResults = []
            params['CodeResults'].each do |i|
              qrcoderesultsinfo_tmp = QrcodeResultsInfo.new
              qrcoderesultsinfo_tmp.deserialize(i)
              @CodeResults << qrcoderesultsinfo_tmp
            end
          end
          unless params['ImgSize'].nil?
            @ImgSize = QrcodeImgSize.new
            @ImgSize.deserialize(params['ImgSize'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 二维码/条形码坐标信息
      class QrcodePositionObj < TencentCloud::Common::AbstractModel
        # @param LeftTop: 左上顶点坐标（如果是条形码，X和Y都为-1）
        # @type LeftTop: :class:`Tencentcloud::Ocr.v20181119.models.Coord`
        # @param RightTop: 右上顶点坐标（如果是条形码，X和Y都为-1）
        # @type RightTop: :class:`Tencentcloud::Ocr.v20181119.models.Coord`
        # @param RightBottom: 右下顶点坐标（如果是条形码，X和Y都为-1）
        # @type RightBottom: :class:`Tencentcloud::Ocr.v20181119.models.Coord`
        # @param LeftBottom: 左下顶点坐标（如果是条形码，X和Y都为-1）
        # @type LeftBottom: :class:`Tencentcloud::Ocr.v20181119.models.Coord`

        attr_accessor :LeftTop, :RightTop, :RightBottom, :LeftBottom

        def initialize(lefttop=nil, righttop=nil, rightbottom=nil, leftbottom=nil)
          @LeftTop = lefttop
          @RightTop = righttop
          @RightBottom = rightbottom
          @LeftBottom = leftbottom
        end

        def deserialize(params)
          unless params['LeftTop'].nil?
            @LeftTop = Coord.new
            @LeftTop.deserialize(params['LeftTop'])
          end
          unless params['RightTop'].nil?
            @RightTop = Coord.new
            @RightTop.deserialize(params['RightTop'])
          end
          unless params['RightBottom'].nil?
            @RightBottom = Coord.new
            @RightBottom.deserialize(params['RightBottom'])
          end
          unless params['LeftBottom'].nil?
            @LeftBottom = Coord.new
            @LeftBottom.deserialize(params['LeftBottom'])
          end
        end
      end

      # 二维码/条形码识别结果信息
      class QrcodeResultsInfo < TencentCloud::Common::AbstractModel
        # @param TypeName: 类型包括
        # 二维码：QR_CODE
        # 一维码：EAN-13、EAN-8、EAN-2、UPC-A、UPC-E、CODE-39、CODE-93、CODE-128
        # PDF：PDF_417
        # DataMatrix：DATA_MATRIX
        # 小程序码：WX_CODE
        # @type TypeName: String
        # @param Url: 二维码/条形码包含的地址
        # @type Url: String
        # @param Position: 二维码/条形码坐标
        # @type Position: :class:`Tencentcloud::Ocr.v20181119.models.QrcodePositionObj`

        attr_accessor :TypeName, :Url, :Position

        def initialize(typename=nil, url=nil, position=nil)
          @TypeName = typename
          @Url = url
          @Position = position
        end

        def deserialize(params)
          @TypeName = params['TypeName']
          @Url = params['Url']
          unless params['Position'].nil?
            @Position = QrcodePositionObj.new
            @Position.deserialize(params['Position'])
          end
        end
      end

      # QueryEnterpriseBasicInfo请求参数结构体
      class QueryEnterpriseBasicInfoRequest < TencentCloud::Common::AbstractModel
        # @param CreditCode: <p>统一社会信用代码。CreditCode、EntName 必须提供一个，如果都提供，只使用 CreditCode。</p>
        # @type CreditCode: String
        # @param EntName: <p>企业名称。CreditCode、EntName 必须提供一个，如果都提供，只使用 CreditCode。</p>
        # @type EntName: String

        attr_accessor :CreditCode, :EntName

        def initialize(creditcode=nil, entname=nil)
          @CreditCode = creditcode
          @EntName = entname
        end

        def deserialize(params)
          @CreditCode = params['CreditCode']
          @EntName = params['EntName']
        end
      end

      # QueryEnterpriseBasicInfo返回参数结构体
      class QueryEnterpriseBasicInfoResponse < TencentCloud::Common::AbstractModel
        # @param StatusCode: <p>请求状态。<br>枚举值：<br>0：成功，计费；<br>1：系统异常，不计费；<br>2：查询无结果，不计费。</p>
        # @type StatusCode: Integer
        # @param CreditCode: <p>统一社会信用代码。</p>
        # @type CreditCode: String
        # @param EntName: <p>企业名称。</p>
        # @type EntName: String
        # @param Type: <p>主体类型。</p>
        # @type Type: String
        # @param LrName: <p>法人代表。</p>
        # @type LrName: String
        # @param Capital: <p>注册资本。</p>
        # @type Capital: String
        # @param Address: <p>企业登记住所或注册地址。</p>
        # @type Address: String
        # @param Business: <p>经营范围。</p>
        # @type Business: String
        # @param RegistrationAuthority: <p>登记机关。</p>
        # @type RegistrationAuthority: String
        # @param OperatingStatus: <p>经营状态（标准化），枚举值：<br>1：开业（在营）；<br>2：迁出；<br>3：注销；<br>4：吊销；<br>5：撤销；<br>6：停业；<br>7：撤销登记；<br>0：其他；/：无法查询。</p>
        # @type OperatingStatus: String
        # @param RawOperatingStatus: <p>经营状态（原始值）。</p>
        # @type RawOperatingStatus: String
        # @param SetDate: <p>成立日期。</p>
        # @type SetDate: String
        # @param OperatingPeriod: <p>营业期限：一般包括营业开始时间和结束时间<br>参数格式：yyyy-MM-dd/yyyy-MM-dd<br>无固定期限的格式为：yyyy-MM-dd/<br>部分企业历史数据可能为空，将返回：/<br>无法查询，将返回：/</p>
        # @type OperatingPeriod: String
        # @param ApprovalDate: <p>核准日期。</p>
        # @type ApprovalDate: String
        # @param Province: <p>所在省份。</p>
        # @type Province: String
        # @param ProvinceCode: <p>所在省份的行政区划代码。</p>
        # @type ProvinceCode: String
        # @param City: <p>所在城市。</p>
        # @type City: String
        # @param CityCode: <p>所在城市的行政区划代码。</p>
        # @type CityCode: String
        # @param District: <p>所在区县。</p>
        # @type District: String
        # @param DistrictCode: <p>所在区县的行政区划代码。</p>
        # @type DistrictCode: String
        # @param CapitalCurrency: <p>注册资本币种。</p>
        # @type CapitalCurrency: String
        # @param OrganizationCode: <p>组织机构代码。</p>
        # @type OrganizationCode: String
        # @param EnglishName: <p>企业英文名称。</p>
        # @type EnglishName: String
        # @param FormerNames: <p>企业曾用名列表。</p>
        # @type FormerNames: Array
        # @param OriginalRegNum: <p>原注册号。</p>
        # @type OriginalRegNum: String
        # @param PaidInCapital: <p>实收资本。</p>
        # @type PaidInCapital: String
        # @param RevokeDate: <p>吊销日期。</p>
        # @type RevokeDate: String
        # @param RevokeReason: <p>吊销原因。</p>
        # @type RevokeReason: String
        # @param CancellationDate: <p>注销日期。</p>
        # @type CancellationDate: String
        # @param CancellationReason: <p>注销原因。</p>
        # @type CancellationReason: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :StatusCode, :CreditCode, :EntName, :Type, :LrName, :Capital, :Address, :Business, :RegistrationAuthority, :OperatingStatus, :RawOperatingStatus, :SetDate, :OperatingPeriod, :ApprovalDate, :Province, :ProvinceCode, :City, :CityCode, :District, :DistrictCode, :CapitalCurrency, :OrganizationCode, :EnglishName, :FormerNames, :OriginalRegNum, :PaidInCapital, :RevokeDate, :RevokeReason, :CancellationDate, :CancellationReason, :RequestId

        def initialize(statuscode=nil, creditcode=nil, entname=nil, type=nil, lrname=nil, capital=nil, address=nil, business=nil, registrationauthority=nil, operatingstatus=nil, rawoperatingstatus=nil, setdate=nil, operatingperiod=nil, approvaldate=nil, province=nil, provincecode=nil, city=nil, citycode=nil, district=nil, districtcode=nil, capitalcurrency=nil, organizationcode=nil, englishname=nil, formernames=nil, originalregnum=nil, paidincapital=nil, revokedate=nil, revokereason=nil, cancellationdate=nil, cancellationreason=nil, requestid=nil)
          @StatusCode = statuscode
          @CreditCode = creditcode
          @EntName = entname
          @Type = type
          @LrName = lrname
          @Capital = capital
          @Address = address
          @Business = business
          @RegistrationAuthority = registrationauthority
          @OperatingStatus = operatingstatus
          @RawOperatingStatus = rawoperatingstatus
          @SetDate = setdate
          @OperatingPeriod = operatingperiod
          @ApprovalDate = approvaldate
          @Province = province
          @ProvinceCode = provincecode
          @City = city
          @CityCode = citycode
          @District = district
          @DistrictCode = districtcode
          @CapitalCurrency = capitalcurrency
          @OrganizationCode = organizationcode
          @EnglishName = englishname
          @FormerNames = formernames
          @OriginalRegNum = originalregnum
          @PaidInCapital = paidincapital
          @RevokeDate = revokedate
          @RevokeReason = revokereason
          @CancellationDate = cancellationdate
          @CancellationReason = cancellationreason
          @RequestId = requestid
        end

        def deserialize(params)
          @StatusCode = params['StatusCode']
          @CreditCode = params['CreditCode']
          @EntName = params['EntName']
          @Type = params['Type']
          @LrName = params['LrName']
          @Capital = params['Capital']
          @Address = params['Address']
          @Business = params['Business']
          @RegistrationAuthority = params['RegistrationAuthority']
          @OperatingStatus = params['OperatingStatus']
          @RawOperatingStatus = params['RawOperatingStatus']
          @SetDate = params['SetDate']
          @OperatingPeriod = params['OperatingPeriod']
          @ApprovalDate = params['ApprovalDate']
          @Province = params['Province']
          @ProvinceCode = params['ProvinceCode']
          @City = params['City']
          @CityCode = params['CityCode']
          @District = params['District']
          @DistrictCode = params['DistrictCode']
          @CapitalCurrency = params['CapitalCurrency']
          @OrganizationCode = params['OrganizationCode']
          @EnglishName = params['EnglishName']
          @FormerNames = params['FormerNames']
          @OriginalRegNum = params['OriginalRegNum']
          @PaidInCapital = params['PaidInCapital']
          @RevokeDate = params['RevokeDate']
          @RevokeReason = params['RevokeReason']
          @CancellationDate = params['CancellationDate']
          @CancellationReason = params['CancellationReason']
          @RequestId = params['RequestId']
        end
      end

      # QuestionAnswerAgent请求参数结构体
      class QuestionAnswerAgentRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片的 Base64 值，不包含 data: 前缀，解码后不超过 20MB。支持 PNG、JPG、JPEG、BMP、GIF、WEBP、HEIC、HEIF、TIFF 格式。ImageBase64 与 ImageUrl 至少需传入其一，都传入时以 ImageBase64 为准。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片的 URL 地址，最大长度 2048 字符，图片下载时间不超过 3 秒。支持格式同 ImageBase64。建议图片存储于腾讯云，可保障更高的下载速度和稳定性。</p>
        # @type ImageUrl: String
        # @param EnableCropEnhance: <p>是否开启切边增强（含弯曲矫正与方向矫正）。默认为 true。关闭时不返回 ImagePreprocess 事件；开启后增强失败会自动使用原图继续处理，不影响结果返回。</p>
        # @type EnableCropEnhance: Boolean
        # @param EnableQuestionText: <p>是否补齐题干与作答应答原文。默认为 false。开启后会在 Complete 事件中补齐 Question 与 Answer 的文本内容，并额外返回 Struct 阶段的 Progress 事件，处理耗时相应增加。</p>
        # @type EnableQuestionText: Boolean
        # @param QuestionConfigMap: <p>题目信息输出配置。当前版本暂不生效，可省略。</p>
        # @type QuestionConfigMap: :class:`Tencentcloud::Ocr.v20181119.models.QuestionConfig`

        attr_accessor :ImageBase64, :ImageUrl, :EnableCropEnhance, :EnableQuestionText, :QuestionConfigMap

        def initialize(imagebase64=nil, imageurl=nil, enablecropenhance=nil, enablequestiontext=nil, questionconfigmap=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @EnableCropEnhance = enablecropenhance
          @EnableQuestionText = enablequestiontext
          @QuestionConfigMap = questionconfigmap
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @EnableCropEnhance = params['EnableCropEnhance']
          @EnableQuestionText = params['EnableQuestionText']
          unless params['QuestionConfigMap'].nil?
            @QuestionConfigMap = QuestionConfig.new
            @QuestionConfigMap.deserialize(params['QuestionConfigMap'])
          end
        end
      end

      # QuestionAnswerAgent返回参数结构体
      class QuestionAnswerAgentResponse < TencentCloud::Common::AbstractModel
        # @param EventType: <p>事件类型</p><p>枚举值：</p><ul><li>Progress： 处理</li><li>ImagePreprocess： 图像切边增强</li><li>QuestionMarking： 试题批改</li></ul>
        # @type EventType: String
        # @param EventIndex: <p>从 0 递增，用于判断丢帧 / 乱序</p><p>枚举值：</p><ul><li>1： 事件处理顺序1</li><li>2： 事件处理顺序2</li></ul>
        # @type EventIndex: String
        # @param Stage: <p>标记当前处理的子阶段</p><p>枚举值：</p><ul><li>ImagePreprocess： 图像切题增强</li><li>Grading： 试题批改</li></ul>
        # @type Stage: String
        # @param Status: <p>任务状态</p><p>枚举值：</p><ul><li>Start： 开始</li><li>Complete： 完成</li><li>End： 结束</li></ul>
        # @type Status: String
        # @param DurationMs: <p>耗时(ms)</p><p>枚举值：</p><ul><li>852： 耗时852ms</li></ul>
        # @type DurationMs: String
        # @param ImageUrl: <p>图片/PDF的 Url 地址。</p><p>枚举值：</p><ul><li>https://ocr-demo-1254418846.cos.ap-guangzhou.myqcloud.com/general/GeneralAccurateOCR/GeneralAccurateOCR1.jpg： 图片/PDF的 Url 地址</li></ul>
        # @type ImageUrl: String
        # @param Method: <p>方法名称</p><p>枚举值：</p><ul><li>CropEnhance： 图像切边增强</li></ul>
        # @type Method: String
        # @param Width: <p>预处理后图片宽度</p>
        # @type Width: String
        # @param Height: <p>预处理后图片高度</p>
        # @type Height: String
        # @param OrgWidth: <p>输入图片宽度</p>
        # @type OrgWidth: String
        # @param OrgHeight: <p>输入图片高度</p>
        # @type OrgHeight: String
        # @param Angle: <p>旋转角度</p>
        # @type Angle: String
        # @param Succeeded: <p>是否成功执行</p><p>枚举值：</p><ul><li>true： 成功</li></ul>
        # @type Succeeded: String
        # @param QuestionInfo: <p>切题详情</p>
        # @type QuestionInfo: :class:`Tencentcloud::Ocr.v20181119.models.QuestionInfo`
        # @param Timestamp: <p>时间戳（毫秒，UTC）</p><p>枚举值：</p><ul><li>1796283137005： 北京时间（UTC+8）：<strong>2026‑11‑02 11:32:17</strong></li></ul>
        # @type Timestamp: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。本接口为流式响应接口，当请求成功时，RequestId 会被放在 HTTP 响应的 Header "X-TC-RequestId" 中。
        # @type RequestId: String

        attr_accessor :EventType, :EventIndex, :Stage, :Status, :DurationMs, :ImageUrl, :Method, :Width, :Height, :OrgWidth, :OrgHeight, :Angle, :Succeeded, :QuestionInfo, :Timestamp, :RequestId

        def initialize(eventtype=nil, eventindex=nil, stage=nil, status=nil, durationms=nil, imageurl=nil, method=nil, width=nil, height=nil, orgwidth=nil, orgheight=nil, angle=nil, succeeded=nil, questioninfo=nil, timestamp=nil, requestid=nil)
          @EventType = eventtype
          @EventIndex = eventindex
          @Stage = stage
          @Status = status
          @DurationMs = durationms
          @ImageUrl = imageurl
          @Method = method
          @Width = width
          @Height = height
          @OrgWidth = orgwidth
          @OrgHeight = orgheight
          @Angle = angle
          @Succeeded = succeeded
          @QuestionInfo = questioninfo
          @Timestamp = timestamp
          @RequestId = requestid
        end

        def deserialize(params)
          @EventType = params['EventType']
          @EventIndex = params['EventIndex']
          @Stage = params['Stage']
          @Status = params['Status']
          @DurationMs = params['DurationMs']
          @ImageUrl = params['ImageUrl']
          @Method = params['Method']
          @Width = params['Width']
          @Height = params['Height']
          @OrgWidth = params['OrgWidth']
          @OrgHeight = params['OrgHeight']
          @Angle = params['Angle']
          @Succeeded = params['Succeeded']
          unless params['QuestionInfo'].nil?
            @QuestionInfo = QuestionInfo.new
            @QuestionInfo.deserialize(params['QuestionInfo'])
          end
          @Timestamp = params['Timestamp']
          @RequestId = params['RequestId']
        end
      end

      # 题目信息输出配置
      class QuestionConfig < TencentCloud::Common::AbstractModel
        # @param KnowledgePoints: 是否输出每道题的知识点。默认为 false。
        # @type KnowledgePoints: Boolean
        # @param TrueAnswer: 是否输出每道题的正确答案。默认为 false。
        # @type TrueAnswer: Boolean
        # @param StepCorrection: 是否启用步骤级批改。默认为 false。
        # @type StepCorrection: Boolean
        # @param OutputSubQuestionsAndCoords: 是否输出子题题干与子题插图坐标。默认为 false。
        # @type OutputSubQuestionsAndCoords: Boolean
        # @param DisableAnswerAnalysis: 是否关闭答案解析输出。默认为 false。
        # @type DisableAnswerAnalysis: Boolean
        # @param UseCoordAssist: 是否启用坐标精调。默认为 false。
        # @type UseCoordAssist: Boolean

        attr_accessor :KnowledgePoints, :TrueAnswer, :StepCorrection, :OutputSubQuestionsAndCoords, :DisableAnswerAnalysis, :UseCoordAssist

        def initialize(knowledgepoints=nil, trueanswer=nil, stepcorrection=nil, outputsubquestionsandcoords=nil, disableansweranalysis=nil, usecoordassist=nil)
          @KnowledgePoints = knowledgepoints
          @TrueAnswer = trueanswer
          @StepCorrection = stepcorrection
          @OutputSubQuestionsAndCoords = outputsubquestionsandcoords
          @DisableAnswerAnalysis = disableansweranalysis
          @UseCoordAssist = usecoordassist
        end

        def deserialize(params)
          @KnowledgePoints = params['KnowledgePoints']
          @TrueAnswer = params['TrueAnswer']
          @StepCorrection = params['StepCorrection']
          @OutputSubQuestionsAndCoords = params['OutputSubQuestionsAndCoords']
          @DisableAnswerAnalysis = params['DisableAnswerAnalysis']
          @UseCoordAssist = params['UseCoordAssist']
        end
      end

      # 试题识别结果
      class QuestionInfo < TencentCloud::Common::AbstractModel
        # @param Angle: <p>旋转角度</p>
        # @type Angle: Float
        # @param Height: <p>预处理后图片高度</p><p>单位：px</p>
        # @type Height: Integer
        # @param Width: <p>预处理后图片宽度</p><p>单位：px</p>
        # @type Width: Integer
        # @param ResultList: <p>文档元素</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResultList: Array
        # @param OrgHeight: <p>输入图片高度</p><p>单位：px</p>
        # @type OrgHeight: Integer
        # @param OrgWidth: <p>输入图片宽度</p><p>单位：px</p>
        # @type OrgWidth: Integer
        # @param ImageBase64: <p>废弃字段</p>
        # @type ImageBase64: String
        # @param ReturnImageUrl: <p>预处理后的图片URL,如果开启了图像切边矫正，后续的坐标都是基于当前图片返回的坐标</p>
        # @type ReturnImageUrl: String
        # @param ClassName: <p>【批改 API 专属特性】图片类型预判别（常规作业 / 非作业图片 / 无作答痕迹），仅 ModelType = yuanbao_correction_model 且快速模式下生效。其他模型类型不支持该能力。</p>
        # @type ClassName: String
        # @param PageIndex: <p>文档所在页</p>
        # @type PageIndex: Integer
        # @param ExamineeInfo: <p>【批改 API 专属特性】单张试卷维度的个人信息，json结构字符串返回<br>当AssistMarkType=3时，会返回 &quot;{"nameIndex": "待批改学生文件序号1"}&quot; 作为多个学生答题卡批改的文件序号标识<br>当AssistMarkType!=3时，会根据开关PaperStudentInfo抽取学生相关信息返回</p>
        # @type ExamineeInfo: String

        attr_accessor :Angle, :Height, :Width, :ResultList, :OrgHeight, :OrgWidth, :ImageBase64, :ReturnImageUrl, :ClassName, :PageIndex, :ExamineeInfo

        def initialize(angle=nil, height=nil, width=nil, resultlist=nil, orgheight=nil, orgwidth=nil, imagebase64=nil, returnimageurl=nil, classname=nil, pageindex=nil, examineeinfo=nil)
          @Angle = angle
          @Height = height
          @Width = width
          @ResultList = resultlist
          @OrgHeight = orgheight
          @OrgWidth = orgwidth
          @ImageBase64 = imagebase64
          @ReturnImageUrl = returnimageurl
          @ClassName = classname
          @PageIndex = pageindex
          @ExamineeInfo = examineeinfo
        end

        def deserialize(params)
          @Angle = params['Angle']
          @Height = params['Height']
          @Width = params['Width']
          unless params['ResultList'].nil?
            @ResultList = []
            params['ResultList'].each do |i|
              resultlist_tmp = ResultList.new
              resultlist_tmp.deserialize(i)
              @ResultList << resultlist_tmp
            end
          end
          @OrgHeight = params['OrgHeight']
          @OrgWidth = params['OrgWidth']
          @ImageBase64 = params['ImageBase64']
          @ReturnImageUrl = params['ReturnImageUrl']
          @ClassName = params['ClassName']
          @PageIndex = params['PageIndex']
          @ExamineeInfo = params['ExamineeInfo']
        end
      end

      # QuestionOCR请求参数结构体
      class QuestionOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageUrl: 图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。支持的图片像素：需介于20-10000px之间。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param ImageBase64: 图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。支持的图片像素：需介于20-10000px之间。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param IsPdf: 是否开启PDF识别，默认值为false，开启后可同时支持图片和PDF的识别。
        # @type IsPdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer
        # @param EnableImageCrop: 是否开启切边增强和弯曲矫正,默认为false不开启
        # @type EnableImageCrop: Boolean

        attr_accessor :ImageUrl, :ImageBase64, :IsPdf, :PdfPageNumber, :EnableImageCrop

        def initialize(imageurl=nil, imagebase64=nil, ispdf=nil, pdfpagenumber=nil, enableimagecrop=nil)
          @ImageUrl = imageurl
          @ImageBase64 = imagebase64
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
          @EnableImageCrop = enableimagecrop
        end

        def deserialize(params)
          @ImageUrl = params['ImageUrl']
          @ImageBase64 = params['ImageBase64']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
          @EnableImageCrop = params['EnableImageCrop']
        end
      end

      # QuestionOCR返回参数结构体
      class QuestionOCRResponse < TencentCloud::Common::AbstractModel
        # @param QuestionInfo: 检测到的文本信息
        # @type QuestionInfo: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :QuestionInfo, :RequestId

        def initialize(questioninfo=nil, requestid=nil)
          @QuestionInfo = questioninfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['QuestionInfo'].nil?
            @QuestionInfo = []
            params['QuestionInfo'].each do |i|
              questioninfo_tmp = QuestionInfo.new
              questioninfo_tmp.deserialize(i)
              @QuestionInfo << questioninfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # QuestionSplitLayoutOCR请求参数结构体
      class QuestionSplitLayoutOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageUrl: <p>图片/PDF的 Url 地址。要求图片经Base64编码后不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String
        # @param ImageBase64: <p>图片/PDF的 Base64 值。要求Base64不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param IsPdf: <p>是否开启PDF识别，默认值为false，开启后可同时支持图片和PDF的识别。</p>
        # @type IsPdf: Boolean
        # @param PdfPageNumber: <p>需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。</p>
        # @type PdfPageNumber: Integer
        # @param EnableImageCrop: <p>是否开启切边增强和弯曲矫正,默认为false不开启,<strong>已经更新多模态大模型版本，效果强劲</strong></p>
        # @type EnableImageCrop: Boolean
        # @param UseNewModel: <p>false: 使用当前默认模型返回结构化信息更全面，但检测精度一般<br>true:  使用多模态推理模型，速度更快精度更高，但只返回题目最外层边框</p><p>默认true</p>
        # @type UseNewModel: Boolean

        attr_accessor :ImageUrl, :ImageBase64, :IsPdf, :PdfPageNumber, :EnableImageCrop, :UseNewModel

        def initialize(imageurl=nil, imagebase64=nil, ispdf=nil, pdfpagenumber=nil, enableimagecrop=nil, usenewmodel=nil)
          @ImageUrl = imageurl
          @ImageBase64 = imagebase64
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
          @EnableImageCrop = enableimagecrop
          @UseNewModel = usenewmodel
        end

        def deserialize(params)
          @ImageUrl = params['ImageUrl']
          @ImageBase64 = params['ImageBase64']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
          @EnableImageCrop = params['EnableImageCrop']
          @UseNewModel = params['UseNewModel']
        end
      end

      # QuestionSplitLayoutOCR返回参数结构体
      class QuestionSplitLayoutOCRResponse < TencentCloud::Common::AbstractModel
        # @param QuestionInfo: <p>检测到的文本信息</p>
        # @type QuestionInfo: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :QuestionInfo, :RequestId

        def initialize(questioninfo=nil, requestid=nil)
          @QuestionInfo = questioninfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['QuestionInfo'].nil?
            @QuestionInfo = []
            params['QuestionInfo'].each do |i|
              questioninfo_tmp = QuestionInfo.new
              questioninfo_tmp.deserialize(i)
              @QuestionInfo << questioninfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # QuestionSplitOCR请求参数结构体
      class QuestionSplitOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageUrl: <p>图片/PDF的 Url 地址。要求图片经Base64编码后不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String
        # @param ImageBase64: <p>图片/PDF的 Base64 值。要求Base64不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param IsPdf: <p>是否开启PDF识别，默认值为false，开启后可同时支持图片和PDF的识别。</p>
        # @type IsPdf: Boolean
        # @param PdfPageNumber: <p>需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。</p>
        # @type PdfPageNumber: Integer
        # @param EnableImageCrop: <p>是否开启切边增强和弯曲矫正【<strong>更新大模型版图像切边矫正，效果强劲</strong>】,默认为false不开启</p>
        # @type EnableImageCrop: Boolean
        # @param EnableOnlyDetectBorder: <p>是否只返回检测框，默认false</p>
        # @type EnableOnlyDetectBorder: Boolean
        # @param UseNewModel: <p>模型选择，默认true<br>true:  使用hunyuan多模态推理模型，推理效果更强（题目框选、手写答案坐标定位能力更优，但不返回题目选项和题目类型信息）<br>false: 使用youtu模型(结构化信息更全面，但手写答案坐标精度一般)</p>
        # @type UseNewModel: Boolean
        # @param AllowCrossColumn: <p>是否开启单题跨栏检测，默认false</p><p>true:开启，跨栏检测耗时更长（+10s）<br>false:关闭</p>
        # @type AllowCrossColumn: Boolean

        attr_accessor :ImageUrl, :ImageBase64, :IsPdf, :PdfPageNumber, :EnableImageCrop, :EnableOnlyDetectBorder, :UseNewModel, :AllowCrossColumn

        def initialize(imageurl=nil, imagebase64=nil, ispdf=nil, pdfpagenumber=nil, enableimagecrop=nil, enableonlydetectborder=nil, usenewmodel=nil, allowcrosscolumn=nil)
          @ImageUrl = imageurl
          @ImageBase64 = imagebase64
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
          @EnableImageCrop = enableimagecrop
          @EnableOnlyDetectBorder = enableonlydetectborder
          @UseNewModel = usenewmodel
          @AllowCrossColumn = allowcrosscolumn
        end

        def deserialize(params)
          @ImageUrl = params['ImageUrl']
          @ImageBase64 = params['ImageBase64']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
          @EnableImageCrop = params['EnableImageCrop']
          @EnableOnlyDetectBorder = params['EnableOnlyDetectBorder']
          @UseNewModel = params['UseNewModel']
          @AllowCrossColumn = params['AllowCrossColumn']
        end
      end

      # QuestionSplitOCR返回参数结构体
      class QuestionSplitOCRResponse < TencentCloud::Common::AbstractModel
        # @param QuestionInfo: <p>检测到的文本信息</p>
        # @type QuestionInfo: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :QuestionInfo, :RequestId

        def initialize(questioninfo=nil, requestid=nil)
          @QuestionInfo = questioninfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['QuestionInfo'].nil?
            @QuestionInfo = []
            params['QuestionInfo'].each do |i|
              questioninfo_tmp = QuestionInfo.new
              questioninfo_tmp.deserialize(i)
              @QuestionInfo << questioninfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 定额发票
      class QuotaInvoice < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Code: 发票代码
        # @type Code: String
        # @param Number: 发票号码
        # @type Number: String
        # @param Total: 价税合计（小写）
        # @type Total: String
        # @param TotalCn: 价税合计（大写）
        # @type TotalCn: String
        # @param Kind: 发票消费类型
        # @type Kind: String
        # @param Province: 省
        # @type Province: String
        # @param City: 市
        # @type City: String
        # @param QRCodeMark: 是否存在二维码（1：有，0：无）
        # @type QRCodeMark: Integer
        # @param CompanySealMark: 是否有公司印章（0：没有，1：有）
        # @type CompanySealMark: Integer

        attr_accessor :Title, :Code, :Number, :Total, :TotalCn, :Kind, :Province, :City, :QRCodeMark, :CompanySealMark

        def initialize(title=nil, code=nil, number=nil, total=nil, totalcn=nil, kind=nil, province=nil, city=nil, qrcodemark=nil, companysealmark=nil)
          @Title = title
          @Code = code
          @Number = number
          @Total = total
          @TotalCn = totalcn
          @Kind = kind
          @Province = province
          @City = city
          @QRCodeMark = qrcodemark
          @CompanySealMark = companysealmark
        end

        def deserialize(params)
          @Title = params['Title']
          @Code = params['Code']
          @Number = params['Number']
          @Total = params['Total']
          @TotalCn = params['TotalCn']
          @Kind = params['Kind']
          @Province = params['Province']
          @City = params['City']
          @QRCodeMark = params['QRCodeMark']
          @CompanySealMark = params['CompanySealMark']
        end
      end

      # 铁路电子客票信息
      class RailwayTicketInfo < TencentCloud::Common::AbstractModel
        # @param TypeOfVoucher: 电子发票类型
        # @type TypeOfVoucher: String
        # @param ElectronicTicketNum: 电子客票号
        # @type ElectronicTicketNum: String
        # @param DateOfIssue: 开票日期
        # @type DateOfIssue: String
        # @param TypeOfBusiness: 售票或退票类型
        # @type TypeOfBusiness: String
        # @param DepartureStation: 始发站
        # @type DepartureStation: String
        # @param PhonicsOfDepartureStation: 始发站英文
        # @type PhonicsOfDepartureStation: String
        # @param DestinationStation: 到达站
        # @type DestinationStation: String
        # @param PhonicsOfDestinationStation: 到达站英文
        # @type PhonicsOfDestinationStation: String
        # @param TrainNumber: 火车号
        # @type TrainNumber: String
        # @param TravelDate: 火车出发日期
        # @type TravelDate: String
        # @param DepartureTime: 始发时间
        # @type DepartureTime: String
        # @param AirConditioningCharacteristics: 空调特点
        # @type AirConditioningCharacteristics: String
        # @param SeatLevel: 座位类型
        # @type SeatLevel: String
        # @param Carriage: 火车第几车
        # @type Carriage: String
        # @param Seat: 座位号
        # @type Seat: String
        # @param Fare: 票价
        # @type Fare: String
        # @param ElectronicInvoiceRailwayETicketNumber: 发票号码
        # @type ElectronicInvoiceRailwayETicketNumber: String
        # @param IdNumber: 身份证号
        # @type IdNumber: String
        # @param Name: 姓名
        # @type Name: String
        # @param TotalAmountExcludingTax: 金额
        # @type TotalAmountExcludingTax: String
        # @param TaxRate: 税率
        # @type TaxRate: String
        # @param TaxAmount: 税额
        # @type TaxAmount: String
        # @param NameOfPurchaser: 购买方名称
        # @type NameOfPurchaser: String
        # @param UnifiedSocialCreditCodeOfPurchaser: 统一社会信用代码
        # @type UnifiedSocialCreditCodeOfPurchaser: String
        # @param NumberOfOriginalInvoice: 原发票号码
        # @type NumberOfOriginalInvoice: String

        attr_accessor :TypeOfVoucher, :ElectronicTicketNum, :DateOfIssue, :TypeOfBusiness, :DepartureStation, :PhonicsOfDepartureStation, :DestinationStation, :PhonicsOfDestinationStation, :TrainNumber, :TravelDate, :DepartureTime, :AirConditioningCharacteristics, :SeatLevel, :Carriage, :Seat, :Fare, :ElectronicInvoiceRailwayETicketNumber, :IdNumber, :Name, :TotalAmountExcludingTax, :TaxRate, :TaxAmount, :NameOfPurchaser, :UnifiedSocialCreditCodeOfPurchaser, :NumberOfOriginalInvoice

        def initialize(typeofvoucher=nil, electronicticketnum=nil, dateofissue=nil, typeofbusiness=nil, departurestation=nil, phonicsofdeparturestation=nil, destinationstation=nil, phonicsofdestinationstation=nil, trainnumber=nil, traveldate=nil, departuretime=nil, airconditioningcharacteristics=nil, seatlevel=nil, carriage=nil, seat=nil, fare=nil, electronicinvoicerailwayeticketnumber=nil, idnumber=nil, name=nil, totalamountexcludingtax=nil, taxrate=nil, taxamount=nil, nameofpurchaser=nil, unifiedsocialcreditcodeofpurchaser=nil, numberoforiginalinvoice=nil)
          @TypeOfVoucher = typeofvoucher
          @ElectronicTicketNum = electronicticketnum
          @DateOfIssue = dateofissue
          @TypeOfBusiness = typeofbusiness
          @DepartureStation = departurestation
          @PhonicsOfDepartureStation = phonicsofdeparturestation
          @DestinationStation = destinationstation
          @PhonicsOfDestinationStation = phonicsofdestinationstation
          @TrainNumber = trainnumber
          @TravelDate = traveldate
          @DepartureTime = departuretime
          @AirConditioningCharacteristics = airconditioningcharacteristics
          @SeatLevel = seatlevel
          @Carriage = carriage
          @Seat = seat
          @Fare = fare
          @ElectronicInvoiceRailwayETicketNumber = electronicinvoicerailwayeticketnumber
          @IdNumber = idnumber
          @Name = name
          @TotalAmountExcludingTax = totalamountexcludingtax
          @TaxRate = taxrate
          @TaxAmount = taxamount
          @NameOfPurchaser = nameofpurchaser
          @UnifiedSocialCreditCodeOfPurchaser = unifiedsocialcreditcodeofpurchaser
          @NumberOfOriginalInvoice = numberoforiginalinvoice
        end

        def deserialize(params)
          @TypeOfVoucher = params['TypeOfVoucher']
          @ElectronicTicketNum = params['ElectronicTicketNum']
          @DateOfIssue = params['DateOfIssue']
          @TypeOfBusiness = params['TypeOfBusiness']
          @DepartureStation = params['DepartureStation']
          @PhonicsOfDepartureStation = params['PhonicsOfDepartureStation']
          @DestinationStation = params['DestinationStation']
          @PhonicsOfDestinationStation = params['PhonicsOfDestinationStation']
          @TrainNumber = params['TrainNumber']
          @TravelDate = params['TravelDate']
          @DepartureTime = params['DepartureTime']
          @AirConditioningCharacteristics = params['AirConditioningCharacteristics']
          @SeatLevel = params['SeatLevel']
          @Carriage = params['Carriage']
          @Seat = params['Seat']
          @Fare = params['Fare']
          @ElectronicInvoiceRailwayETicketNumber = params['ElectronicInvoiceRailwayETicketNumber']
          @IdNumber = params['IdNumber']
          @Name = params['Name']
          @TotalAmountExcludingTax = params['TotalAmountExcludingTax']
          @TaxRate = params['TaxRate']
          @TaxAmount = params['TaxAmount']
          @NameOfPurchaser = params['NameOfPurchaser']
          @UnifiedSocialCreditCodeOfPurchaser = params['UnifiedSocialCreditCodeOfPurchaser']
          @NumberOfOriginalInvoice = params['NumberOfOriginalInvoice']
        end
      end

      # 推理输出配置
      class ReasoningConfig < TencentCloud::Common::AbstractModel
        # @param OutputMode: <p>推理输出模式。可选值：enum（枚举值输出）、string（自由文本输出）。<br>enum：VLM 必须从 EnumValues 中选择一个值输出，适用于二值判断或分类决策。<br>string：VLM 输出自由文本，适用于需要自然语言解释的场景。</p>
        # @type OutputMode: String
        # @param EnumValues: <p>枚举值集合，仅在 OutputMode=enum 时生效，设置后VLM推理结果必须精确命中此集合中的某个值，否则会返回“输出偏离枚举值”，Prompt中的指令应与枚举值匹配。</p>
        # @type EnumValues: Array
        # @param MaxLength: <p>文本输出最大长度，仅在 OutputMode=string 时生效。</p><p>取值范围：[1, 500]</p>
        # @type MaxLength: Integer
        # @param EnableImageInput: <p>是否在推理时向 VLM 传入原图进行多模态理解，不传入时默认为true。<br>true：VLM 同时接收原图和渲染后的 Prompt，具备多模态理解能力，可直接&quot;看&quot;图片内容进行推理。<br>false：不传入原图，仅以渲染后的 Prompt（含变量注入值）进行纯文本推理，适用于推理逻辑完全基于结构化出参字段（如水印文字、置信度比较等）的场景。<br>建议：当 ReasoningPrompt 中未涉及&quot;观察图片&quot;、&quot;分析图片&quot;等多模态指令，推理规则完全基于 ${变量名} 引用的文字结果时，可设为 false 以获得更低的延迟。</p>
        # @type EnableImageInput: Boolean

        attr_accessor :OutputMode, :EnumValues, :MaxLength, :EnableImageInput

        def initialize(outputmode=nil, enumvalues=nil, maxlength=nil, enableimageinput=nil)
          @OutputMode = outputmode
          @EnumValues = enumvalues
          @MaxLength = maxlength
          @EnableImageInput = enableimageinput
        end

        def deserialize(params)
          @OutputMode = params['OutputMode']
          @EnumValues = params['EnumValues']
          @MaxLength = params['MaxLength']
          @EnableImageInput = params['EnableImageInput']
        end
      end

      # VLM 推理结果
      class ReasoningResult < TencentCloud::Common::AbstractModel
        # @param OutputMode: <p>实际使用的推理输出模式：enum 或 string。</p>
        # @type OutputMode: String
        # @param EnumValue: <p>枚举模式下的推理结果值。当 OutputMode=enum 时返回，取值对应请求中配置的 EnumValues。</p>
        # @type EnumValue: String
        # @param TextValue: <p>文本模式下的推理结果值。当 OutputMode=string 时返回，以文本形式描述推理结论。</p>
        # @type TextValue: String
        # @param RawOutput: <p>VLM 原始输出文本（未经过结构化校验）。该字段仅用于调试，生产环境可忽略。</p>
        # @type RawOutput: String
        # @param RenderedPrompt: <p>变量替换后的用户 Prompt 文本。该字段仅用于调试，生产环境可忽略。</p>
        # @type RenderedPrompt: String

        attr_accessor :OutputMode, :EnumValue, :TextValue, :RawOutput, :RenderedPrompt

        def initialize(outputmode=nil, enumvalue=nil, textvalue=nil, rawoutput=nil, renderedprompt=nil)
          @OutputMode = outputmode
          @EnumValue = enumvalue
          @TextValue = textvalue
          @RawOutput = rawoutput
          @RenderedPrompt = renderedprompt
        end

        def deserialize(params)
          @OutputMode = params['OutputMode']
          @EnumValue = params['EnumValue']
          @TextValue = params['TextValue']
          @RawOutput = params['RawOutput']
          @RenderedPrompt = params['RenderedPrompt']
        end
      end

      # RecognizeAgent请求参数结构体
      class RecognizeAgentRequest < TencentCloud::Common::AbstractModel
        # @param ImageUrl: <p>图片/PDF的 Url 地址。要求图片经Base64编码后不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP格式。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String
        # @param ImageBase64: <p>图片/PDF的 Base64 值。要求图片经Base64编码后不超过 10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param PdfPageNumber: <p>需识别的PDF页码。仅支持PDF单页识别，当上传文件为PDF时有效。</p><p>默认值：1</p>
        # @type PdfPageNumber: Integer
        # @param SelectModel: <p>模型选择。</p><p>枚举值：</p><ul><li>0： 推理模型。</li><li>1： 识别、推理模型。</li></ul><p>默认值：0</p>
        # @type SelectModel: Integer
        # @param QueryType: <p>任务类型。</p><p>枚举值：</p><ul><li><p>0： 全文识别。识别且输出全文内容。</p></li><li><p>1： 判断。判断输入图的内容是否为Query中的内容，返回结果为是或否。如Query:&quot;增值税发票&quot;，该任务类型下，将判断输入图是否为增值税发票，返回&quot;是&quot;或&quot;否&quot;。</p></li><li><p>2： 分类。判断输入图属于Query中具体哪个分类项。如Query:[&quot;营业执照&quot;,&quot;合同&quot;,&quot;票据&quot;]，在该任务类型下，将判断输入图是否属于&quot;营业执照&quot;、&quot;合同&quot;、&quot;票据&quot;，返回&quot;营业执照&quot;/&quot;合同&quot;/&quot;票据&quot;或&quot;均不符合&quot;。</p></li><li><p>3： 总结提炼。总结输入图与Query相关的内容。如Query:&quot;工作经历&quot;，在该任务类型下，将输出输入图中和&quot;工作经历&quot;相关的内容，或&quot;无相关内容&quot;。</p></li><li><p>4： 信息提取。按照自定义字段提取Key-Value，且支持多层级提取，详见入参SchemaItems说明。入参可参考下面的接口示例QueryType=4场景</p></li></ul><p>默认值：0</p>
        # @type QueryType: Integer
        # @param SchemaItems: <p>自定义提取字段的结构，详见SchemaList结构。仅当QueryType=4时生效。</p><p>注：.N表示数组型参数。</p>
        # @type SchemaItems: Array
        # @param Query: <p>推理任务的提示词。与QueryType搭配使用，具体说明见QueryType描述。1）仅当QueryType=1/2/3时生效，且QueryType=1/3时，长度必须为1；2）QueryType=2，Query长度必须符合2≤x≤5。</p><p>注：.N表示数组型参数。</p>
        # @type Query: Array
        # @param EnableCoord: <p>是否需要返回坐标。</p><p>默认值：false</p><p>注：仅对QueryType=4时生效，且坐标位置为 Response.ExtractFields.Polygon。</p>
        # @type EnableCoord: Boolean

        attr_accessor :ImageUrl, :ImageBase64, :PdfPageNumber, :SelectModel, :QueryType, :SchemaItems, :Query, :EnableCoord

        def initialize(imageurl=nil, imagebase64=nil, pdfpagenumber=nil, selectmodel=nil, querytype=nil, schemaitems=nil, query=nil, enablecoord=nil)
          @ImageUrl = imageurl
          @ImageBase64 = imagebase64
          @PdfPageNumber = pdfpagenumber
          @SelectModel = selectmodel
          @QueryType = querytype
          @SchemaItems = schemaitems
          @Query = query
          @EnableCoord = enablecoord
        end

        def deserialize(params)
          @ImageUrl = params['ImageUrl']
          @ImageBase64 = params['ImageBase64']
          @PdfPageNumber = params['PdfPageNumber']
          @SelectModel = params['SelectModel']
          @QueryType = params['QueryType']
          unless params['SchemaItems'].nil?
            @SchemaItems = []
            params['SchemaItems'].each do |i|
              schemalist_tmp = SchemaList.new
              schemalist_tmp.deserialize(i)
              @SchemaItems << schemalist_tmp
            end
          end
          @Query = params['Query']
          @EnableCoord = params['EnableCoord']
        end
      end

      # RecognizeAgent返回参数结构体
      class RecognizeAgentResponse < TencentCloud::Common::AbstractModel
        # @param Response: <p>返回内容。详见ListInfo。</p>
        # @type Response: Array
        # @param Angle: <p>图片旋转角度(角度制)，文本的水平方向为 0；顺时针为正，逆时针为负。</p>
        # @type Angle: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Response, :Angle, :RequestId

        def initialize(response=nil, angle=nil, requestid=nil)
          @Response = response
          @Angle = angle
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Response'].nil?
            @Response = []
            params['Response'].each do |i|
              listinfo_tmp = ListInfo.new
              listinfo_tmp.deserialize(i)
              @Response << listinfo_tmp
            end
          end
          @Angle = params['Angle']
          @RequestId = params['RequestId']
        end
      end

      # RecognizeEncryptedIDCardOCR请求参数结构体
      class RecognizeEncryptedIDCardOCRRequest < TencentCloud::Common::AbstractModel
        # @param EncryptedBody: <p>请求体被加密后的密文（Base64编码），本接口只支持加密传输</p>
        # @type EncryptedBody: String
        # @param Encryption: <p>敏感数据加密信息。对传入信息有加密需求的用户可使用此参数，详情请点击左侧链接。</p>
        # @type Encryption: :class:`Tencentcloud::Ocr.v20181119.models.Encryption`
        # @param ImageBase64: <p>图片的 Base64 值。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片的 Url 地址。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。图片下载时间不超过 3 秒。建议图片存储于腾讯云，可保障更高的下载速度和稳定性。</p>
        # @type ImageUrl: String
        # @param CardSide: <p>FRONT：身份证有照片的一面（人像面），<br>BACK：身份证有国徽的一面（国徽面），<br>该参数如果不填，将为您自动判断身份证正反面。</p>
        # @type CardSide: String
        # @param Config: <p>以下可选字段均为bool 类型，默认false：<br>CropIdCard，身份证照片裁剪（去掉证件外多余的边缘、自动矫正拍摄角度）<br>CropPortrait，人像照片裁剪（自动抠取身份证头像区域）<br>CopyWarn，复印件告警<br>BorderCheckWarn，边框不完整和框内遮挡告警<br>ReshootWarn，屏幕翻拍告警<br>DetectPsWarn，疑似存在PS痕迹告警（CardWarnType参数为 Advanced时同时开启电子身份证、水印告警）<br>TempIdWarn，临时身份证告警<br>InvalidDateWarn，身份证有效日期不合法告警<br>Quality，图片质量分数（评价图片的模糊程度）<br>MultiCardDetect，是否开启正反面同框识别（仅支持二代身份证正反页同框识别或临时身份证正反页同框识别）<br>ReflectWarn，是否开启反光检测<br>SDK 设置方式参考：Config = Json.stringify({&quot;CropIdCard&quot;:true,&quot;CropPortrait&quot;:true})<br>API 3.0 Explorer 设置方式参考：Config = {&quot;CropIdCard&quot;:true,&quot;CropPortrait&quot;:true}</p>
        # @type Config: String
        # @param EnableRecognitionRectify: <p>默认值为true，打开识别结果纠正开关。开关开启后，身份证号、出生日期、性别，三个字段会进行矫正补齐，统一结果输出；若关闭此开关，以上三个字段不会进行矫正补齐，保持原始识别结果输出，若原图出现篡改情况，这三个字段的识别结果可能会不统一。</p>
        # @type EnableRecognitionRectify: Boolean
        # @param EnableReflectDetail: <p>默认值为false。</p><p>此开关需要在反光检测开关开启下才会生效（即此开关生效的前提是config入参里的&quot;ReflectWarn&quot;:true），若EnableReflectDetail设置为true，则会返回反光点覆盖区域详情。反光点覆盖区域详情分为四部分：人像照片位置、国徽位置、识别字段位置、其他位置。一个反光点允许覆盖多个区域，且一张图片可能存在多个反光点。</p>
        # @type EnableReflectDetail: Boolean
        # @param CardWarnType: <p>Basic：使用基础卡证告警能力（含基础PS告警）； Advanced：开启进阶PS告警能力，PS告警效果更佳但需要更长耗时；建议测试对比后选用，默认值为 Basic</p>
        # @type CardWarnType: String

        attr_accessor :EncryptedBody, :Encryption, :ImageBase64, :ImageUrl, :CardSide, :Config, :EnableRecognitionRectify, :EnableReflectDetail, :CardWarnType

        def initialize(encryptedbody=nil, encryption=nil, imagebase64=nil, imageurl=nil, cardside=nil, config=nil, enablerecognitionrectify=nil, enablereflectdetail=nil, cardwarntype=nil)
          @EncryptedBody = encryptedbody
          @Encryption = encryption
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @CardSide = cardside
          @Config = config
          @EnableRecognitionRectify = enablerecognitionrectify
          @EnableReflectDetail = enablereflectdetail
          @CardWarnType = cardwarntype
        end

        def deserialize(params)
          @EncryptedBody = params['EncryptedBody']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @CardSide = params['CardSide']
          @Config = params['Config']
          @EnableRecognitionRectify = params['EnableRecognitionRectify']
          @EnableReflectDetail = params['EnableReflectDetail']
          @CardWarnType = params['CardWarnType']
        end
      end

      # RecognizeEncryptedIDCardOCR返回参数结构体
      class RecognizeEncryptedIDCardOCRResponse < TencentCloud::Common::AbstractModel
        # @param Name: <p>姓名（人像面）</p>
        # @type Name: String
        # @param Sex: <p>性别（人像面）</p>
        # @type Sex: String
        # @param Nation: <p>民族（人像面）</p>
        # @type Nation: String
        # @param Birth: <p>出生日期（人像面）</p>
        # @type Birth: String
        # @param Address: <p>地址（人像面）</p>
        # @type Address: String
        # @param IdNum: <p>身份证号（人像面）</p>
        # @type IdNum: String
        # @param Authority: <p>发证机关（国徽面）</p>
        # @type Authority: String
        # @param ValidDate: <p>证件有效期（国徽面）</p>
        # @type ValidDate: String
        # @param AdvancedInfo: <p>扩展信息，不请求则不返回，具体输入参考示例3和示例4。<br>IdCard，裁剪后身份证照片的base64编码，请求 Config.CropIdCard 时返回；<br>Portrait，身份证头像照片的base64编码，请求 Config.CropPortrait 时返回；<br>Quality，图片质量分数，请求 Config.Quality 时返回（取值范围：0 ~ 100，分数越低越模糊，建议阈值≥50）;<br>BorderCodeValue，身份证边框不完整告警阈值分数，请求 Config.BorderCheckWarn时返回（取值范围：0 ~ 100，分数越低边框遮挡可能性越低，建议阈值≤50）;<br>WarnInfos，告警信息，Code 告警码列表和释义：<br>-9100 身份证有效日期不合法告警，<br>-9101 身份证边框不完整告警，<br>-9102 身份证复印件告警（黑白及彩色复印件）,<br>-9108 身份证复印件告警（仅黑白复印件），<br>-9103 身份证翻拍告警，<br>-9105 身份证框内遮挡告警，<br>-9104 临时身份证告警，<br>-9106 身份证疑似存在PS痕迹告警，<br>-9107 身份证反光告警，<br>-9110 电子身份证告警，<br>-9111 水印告警（仅CardWarnType参数为Advanced时），</p>
        # @type AdvancedInfo: String
        # @param ReflectDetailInfos: <p>反光点覆盖区域详情结果，具体内容请点击左侧链接</p>
        # @type ReflectDetailInfos: Array
        # @param EncryptedBody: <p>加密后的数据（Base64编码）</p>
        # @type EncryptedBody: String
        # @param Encryption: <p>敏感数据加密信息</p>
        # @type Encryption: :class:`Tencentcloud::Ocr.v20181119.models.Encryption`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Name, :Sex, :Nation, :Birth, :Address, :IdNum, :Authority, :ValidDate, :AdvancedInfo, :ReflectDetailInfos, :EncryptedBody, :Encryption, :RequestId

        def initialize(name=nil, sex=nil, nation=nil, birth=nil, address=nil, idnum=nil, authority=nil, validdate=nil, advancedinfo=nil, reflectdetailinfos=nil, encryptedbody=nil, encryption=nil, requestid=nil)
          @Name = name
          @Sex = sex
          @Nation = nation
          @Birth = birth
          @Address = address
          @IdNum = idnum
          @Authority = authority
          @ValidDate = validdate
          @AdvancedInfo = advancedinfo
          @ReflectDetailInfos = reflectdetailinfos
          @EncryptedBody = encryptedbody
          @Encryption = encryption
          @RequestId = requestid
        end

        def deserialize(params)
          @Name = params['Name']
          @Sex = params['Sex']
          @Nation = params['Nation']
          @Birth = params['Birth']
          @Address = params['Address']
          @IdNum = params['IdNum']
          @Authority = params['Authority']
          @ValidDate = params['ValidDate']
          @AdvancedInfo = params['AdvancedInfo']
          unless params['ReflectDetailInfos'].nil?
            @ReflectDetailInfos = []
            params['ReflectDetailInfos'].each do |i|
              reflectdetailinfo_tmp = ReflectDetailInfo.new
              reflectdetailinfo_tmp.deserialize(i)
              @ReflectDetailInfos << reflectdetailinfo_tmp
            end
          end
          @EncryptedBody = params['EncryptedBody']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
          @RequestId = params['RequestId']
        end
      end

      # RecognizeFormulaOCR请求参数结构体
      class RecognizeFormulaOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageUrl: 图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。支持的图片像素：需介于20-10000px之间。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param ImageBase64: 图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。支持的图片像素：需介于20-10000px之间。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param IsPdf: 是否开启PDF识别，默认值为false，开启后可同时支持图片和PDF的识别。
        # @type IsPdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer

        attr_accessor :ImageUrl, :ImageBase64, :IsPdf, :PdfPageNumber

        def initialize(imageurl=nil, imagebase64=nil, ispdf=nil, pdfpagenumber=nil)
          @ImageUrl = imageurl
          @ImageBase64 = imagebase64
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
        end

        def deserialize(params)
          @ImageUrl = params['ImageUrl']
          @ImageBase64 = params['ImageBase64']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
        end
      end

      # RecognizeFormulaOCR返回参数结构体
      class RecognizeFormulaOCRResponse < TencentCloud::Common::AbstractModel
        # @param Angle: 图片旋转角度(角度制)，文本的水平方向为 0；顺时针为正，逆时针为负
        # @type Angle: Float
        # @param FormulaInfoList: 检测到的文本信息
        # @type FormulaInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Angle, :FormulaInfoList, :RequestId

        def initialize(angle=nil, formulainfolist=nil, requestid=nil)
          @Angle = angle
          @FormulaInfoList = formulainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          @Angle = params['Angle']
          unless params['FormulaInfoList'].nil?
            @FormulaInfoList = []
            params['FormulaInfoList'].each do |i|
              textformulainfo_tmp = TextFormulaInfo.new
              textformulainfo_tmp.deserialize(i)
              @FormulaInfoList << textformulainfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # RecognizeGeneralCardWarn请求参数结构体
      class RecognizeGeneralCardWarnRequest < TencentCloud::Common::AbstractModel
        # @param ImageUrl: <p>图片链接</p>
        # @type ImageUrl: String
        # @param ImageBase64: <p>图片base64</p>
        # @type ImageBase64: String
        # @param CardType: <p>卡证类型参数，选填，不填则默认为General，枚举值：<br>（如输入图片的卡证类型明确，建议填入，可降低请求耗时）</p><p>General：系统自动分类/其他类型<br>IDCard：身份证<br>Passport：护照<br>BankCard：银行卡<br>VehicleLicense：行驶证<br>DriverLicense：驾驶证<br>BizLicense：营业执照<br>HmtResidentPermit：港澳台居住证<br>ForeignPermanentResident：外国人永居证<br>MainlandPermit：港澳台来往内地通行证<br>SocialSecurityCard：社保卡</p>
        # @type CardType: String
        # @param IsPdf: <p>是否开启PDF识别，默认值为false，开启后可同时支持图片和PDF的识别。</p>
        # @type IsPdf: Boolean
        # @param PdfPageNumber: <p>需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。</p>
        # @type PdfPageNumber: Integer

        attr_accessor :ImageUrl, :ImageBase64, :CardType, :IsPdf, :PdfPageNumber

        def initialize(imageurl=nil, imagebase64=nil, cardtype=nil, ispdf=nil, pdfpagenumber=nil)
          @ImageUrl = imageurl
          @ImageBase64 = imagebase64
          @CardType = cardtype
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
        end

        def deserialize(params)
          @ImageUrl = params['ImageUrl']
          @ImageBase64 = params['ImageBase64']
          @CardType = params['CardType']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
        end
      end

      # RecognizeGeneralCardWarn返回参数结构体
      class RecognizeGeneralCardWarnResponse < TencentCloud::Common::AbstractModel
        # @param CardType: <p>卡证类型参数，枚举值：<br>（如入参CardType未填或填入General，返回自动分类的卡证类型，未能分类的其他类型返回General；如入参CardType填入General以外的值，则不进行自动分类、返回相同的值）</p><p>General：其他类型<br>IDCard：身份证<br>Passport：护照<br>BankCard：银行卡<br>VehicleLicense：行驶证<br>DriverLicense：驾驶证<br>BizLicense：营业执照<br>HmtResidentPermit：港澳台居住证<br>ForeignPermanentResident：外国人永居证<br>MainlandPermit：港澳台来往内地通行证<br>SocialSecurityCard：社保卡</p>
        # @type CardType: String
        # @param Blur: <p>模糊信息</p>
        # @type Blur: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param BorderIncomplete: <p>边框不完整信息</p>
        # @type BorderIncomplete: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Copy: <p>复印件信息</p>
        # @type Copy: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Ps: <p>ps篡改信息</p>
        # @type Ps: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Reflection: <p>反光信息</p>
        # @type Reflection: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Reprint: <p>翻拍件信息</p>
        # @type Reprint: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Screenshot: <p>是否截图</p>
        # @type Screenshot: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Cover: <p>是否遮挡</p>
        # @type Cover: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Overlap: <p>是否重叠</p>
        # @type Overlap: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Watermark: <p>是否水印</p>
        # @type Watermark: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Electron: <p>是否电子证照（目前仅支持电子身份证、电子营业执照识别、电子行驶证、电子驾驶证）</p>
        # @type Electron: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CardType, :Blur, :BorderIncomplete, :Copy, :Ps, :Reflection, :Reprint, :Screenshot, :Cover, :Overlap, :Watermark, :Electron, :RequestId

        def initialize(cardtype=nil, blur=nil, borderincomplete=nil, copy=nil, ps=nil, reflection=nil, reprint=nil, screenshot=nil, cover=nil, overlap=nil, watermark=nil, electron=nil, requestid=nil)
          @CardType = cardtype
          @Blur = blur
          @BorderIncomplete = borderincomplete
          @Copy = copy
          @Ps = ps
          @Reflection = reflection
          @Reprint = reprint
          @Screenshot = screenshot
          @Cover = cover
          @Overlap = overlap
          @Watermark = watermark
          @Electron = electron
          @RequestId = requestid
        end

        def deserialize(params)
          @CardType = params['CardType']
          unless params['Blur'].nil?
            @Blur = GeneralCardWarnInfo.new
            @Blur.deserialize(params['Blur'])
          end
          unless params['BorderIncomplete'].nil?
            @BorderIncomplete = GeneralCardWarnInfo.new
            @BorderIncomplete.deserialize(params['BorderIncomplete'])
          end
          unless params['Copy'].nil?
            @Copy = GeneralCardWarnInfo.new
            @Copy.deserialize(params['Copy'])
          end
          unless params['Ps'].nil?
            @Ps = GeneralCardWarnInfo.new
            @Ps.deserialize(params['Ps'])
          end
          unless params['Reflection'].nil?
            @Reflection = GeneralCardWarnInfo.new
            @Reflection.deserialize(params['Reflection'])
          end
          unless params['Reprint'].nil?
            @Reprint = GeneralCardWarnInfo.new
            @Reprint.deserialize(params['Reprint'])
          end
          unless params['Screenshot'].nil?
            @Screenshot = GeneralCardWarnInfo.new
            @Screenshot.deserialize(params['Screenshot'])
          end
          unless params['Cover'].nil?
            @Cover = GeneralCardWarnInfo.new
            @Cover.deserialize(params['Cover'])
          end
          unless params['Overlap'].nil?
            @Overlap = GeneralCardWarnInfo.new
            @Overlap.deserialize(params['Overlap'])
          end
          unless params['Watermark'].nil?
            @Watermark = GeneralCardWarnInfo.new
            @Watermark.deserialize(params['Watermark'])
          end
          unless params['Electron'].nil?
            @Electron = GeneralCardWarnInfo.new
            @Electron.deserialize(params['Electron'])
          end
          @RequestId = params['RequestId']
        end
      end

      # RecognizeGeneralInvoice请求参数结构体
      class RecognizeGeneralInvoiceRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG、PDF，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。支持的图片像素：单边介于20-10000px之间。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG、PDF，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。支持的图片像素：单边介于20-10000px之间。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param Types: 需要识别的票据类型列表，为空或不填表示识别全部类型。当传入单个类型时，图片均采用该票类型进行处理。
        # 暂不支持多个参数进行局部控制。
        # 0：出租车发票
        # 1：定额发票
        # 2：火车票
        # 3：增值税发票
        # 5：机票行程单
        # 8：通用机打发票
        # 9：汽车票
        # 10：轮船票
        # 11：增值税发票（卷票 ）
        # 12：购车发票
        # 13：过路过桥费发票
        # 15：非税发票
        # 16：全电发票
        # 17：医疗发票
        # 18：完税凭证
        # 19：海关缴款书
        # 20：银行回单
        # 21：网约车行程单
        # 22：海关进/出口货物报关单
        # 23：海外发票
        # 24：购物小票
        # 25：销货清单
        # -1：其他发票
        # @type Types: Array
        # @param EnableOther: 是否开启其他票识别，默认值为true，开启后可支持其他发票的智能识别。
        # @type EnableOther: Boolean
        # @param EnablePdf: 是否开启PDF识别，默认值为true，开启后可同时支持图片和PDF的识别。
        # @type EnablePdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，传入时仅支持PDF单页识别，当上传文件为PDF且EnablePdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer
        # @param EnableMultiplePage: 是否开启PDF多页识别，默认值为false，开启后可同时支持多页PDF的识别返回，仅支持返回文件前30页。开启后EnablePdf和PdfPageNumber入参不进行控制。
        # @type EnableMultiplePage: Boolean
        # @param EnableCutImage: 是否返回切割图片base64，默认值为false。
        # @type EnableCutImage: Boolean
        # @param EnableItemPolygon: 是否打开字段坐标返回。默认为false。
        # @type EnableItemPolygon: Boolean
        # @param EnableQRCode: 是否开启二维码识别。
        # @type EnableQRCode: Boolean
        # @param EnableSeal: 是否开启印章识别，默认为false
        # @type EnableSeal: Boolean

        attr_accessor :ImageBase64, :ImageUrl, :Types, :EnableOther, :EnablePdf, :PdfPageNumber, :EnableMultiplePage, :EnableCutImage, :EnableItemPolygon, :EnableQRCode, :EnableSeal

        def initialize(imagebase64=nil, imageurl=nil, types=nil, enableother=nil, enablepdf=nil, pdfpagenumber=nil, enablemultiplepage=nil, enablecutimage=nil, enableitempolygon=nil, enableqrcode=nil, enableseal=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @Types = types
          @EnableOther = enableother
          @EnablePdf = enablepdf
          @PdfPageNumber = pdfpagenumber
          @EnableMultiplePage = enablemultiplepage
          @EnableCutImage = enablecutimage
          @EnableItemPolygon = enableitempolygon
          @EnableQRCode = enableqrcode
          @EnableSeal = enableseal
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @Types = params['Types']
          @EnableOther = params['EnableOther']
          @EnablePdf = params['EnablePdf']
          @PdfPageNumber = params['PdfPageNumber']
          @EnableMultiplePage = params['EnableMultiplePage']
          @EnableCutImage = params['EnableCutImage']
          @EnableItemPolygon = params['EnableItemPolygon']
          @EnableQRCode = params['EnableQRCode']
          @EnableSeal = params['EnableSeal']
        end
      end

      # RecognizeGeneralInvoice返回参数结构体
      class RecognizeGeneralInvoiceResponse < TencentCloud::Common::AbstractModel
        # @param MixedInvoiceItems: 混贴票据识别结果，具体内容请点击左侧链接。
        # @type MixedInvoiceItems: Array
        # @param TotalPDFCount: PDF文件总页码
        # @type TotalPDFCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MixedInvoiceItems, :TotalPDFCount, :RequestId

        def initialize(mixedinvoiceitems=nil, totalpdfcount=nil, requestid=nil)
          @MixedInvoiceItems = mixedinvoiceitems
          @TotalPDFCount = totalpdfcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MixedInvoiceItems'].nil?
            @MixedInvoiceItems = []
            params['MixedInvoiceItems'].each do |i|
              invoiceitem_tmp = InvoiceItem.new
              invoiceitem_tmp.deserialize(i)
              @MixedInvoiceItems << invoiceitem_tmp
            end
          end
          @TotalPDFCount = params['TotalPDFCount']
          @RequestId = params['RequestId']
        end
      end

      # RecognizeMedicalInvoiceOCR请求参数结构体
      class RecognizeMedicalInvoiceOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的Base64 值。支持的文件格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载文件经Base64编码后不超过 10M。文件下载时间不超过 3 秒。输入参数 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的Url 地址。支持的文件格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载文件经 Base64 编码后不超过 10M。文件下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param ReturnVertex: 是否需要返回识别出的文本行在原图上的四点坐标，默认不返回
        # @type ReturnVertex: Boolean
        # @param ReturnCoord: 是否需要返回识别出的文本行在旋转纠正之后的图像中的四点坐标，默认不返回
        # @type ReturnCoord: Boolean
        # @param IsPdf: 是否开启PDF识别，默认值为true，开启后可同时支持图片和PDF的识别。
        # @type IsPdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer

        attr_accessor :ImageBase64, :ImageUrl, :ReturnVertex, :ReturnCoord, :IsPdf, :PdfPageNumber

        def initialize(imagebase64=nil, imageurl=nil, returnvertex=nil, returncoord=nil, ispdf=nil, pdfpagenumber=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @ReturnVertex = returnvertex
          @ReturnCoord = returncoord
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @ReturnVertex = params['ReturnVertex']
          @ReturnCoord = params['ReturnCoord']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
        end
      end

      # RecognizeMedicalInvoiceOCR返回参数结构体
      class RecognizeMedicalInvoiceOCRResponse < TencentCloud::Common::AbstractModel
        # @param MedicalInvoiceInfos: 识别出的字段信息
        # @type MedicalInvoiceInfos: Array
        # @param Angle: 图片旋转角度（角度制），文本的水平方向为0°，顺时针为正，逆时针为负。
        # @type Angle: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MedicalInvoiceInfos, :Angle, :RequestId

        def initialize(medicalinvoiceinfos=nil, angle=nil, requestid=nil)
          @MedicalInvoiceInfos = medicalinvoiceinfos
          @Angle = angle
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MedicalInvoiceInfos'].nil?
            @MedicalInvoiceInfos = []
            params['MedicalInvoiceInfos'].each do |i|
              medicalinvoiceinfo_tmp = MedicalInvoiceInfo.new
              medicalinvoiceinfo_tmp.deserialize(i)
              @MedicalInvoiceInfos << medicalinvoiceinfo_tmp
            end
          end
          @Angle = params['Angle']
          @RequestId = params['RequestId']
        end
      end

      # RecognizeStoreName请求参数结构体
      class RecognizeStoreNameRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。支持的图片像素：需介于20-10000px之间。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。支持的图片像素：需介于20-10000px之间。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String

        attr_accessor :ImageBase64, :ImageUrl

        def initialize(imagebase64=nil, imageurl=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
        end
      end

      # RecognizeStoreName返回参数结构体
      class RecognizeStoreNameResponse < TencentCloud::Common::AbstractModel
        # @param StoreInfo: 门头照名称
        # @type StoreInfo: Array
        # @param Angle: 图片旋转角度（角度制），文本的水平方向为0°，顺时针为正，逆时针为负
        # @type Angle: Float
        # @param StoreLabel: 门头照标签
        # @type StoreLabel: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :StoreInfo, :Angle, :StoreLabel, :RequestId

        def initialize(storeinfo=nil, angle=nil, storelabel=nil, requestid=nil)
          @StoreInfo = storeinfo
          @Angle = angle
          @StoreLabel = storelabel
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['StoreInfo'].nil?
            @StoreInfo = []
            params['StoreInfo'].each do |i|
              storeinfo_tmp = StoreInfo.new
              storeinfo_tmp.deserialize(i)
              @StoreInfo << storeinfo_tmp
            end
          end
          @Angle = params['Angle']
          @StoreLabel = params['StoreLabel']
          @RequestId = params['RequestId']
        end
      end

      # RecognizeTableAccurateOCR请求参数结构体
      class RecognizeTableAccurateOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片/PDF的 Base64 值。要求图片/PDF经Base64编码后不超过 10M，分辨率建议600*800以上，且长宽比小于3（短边分辨率大于600, 长边分辨率小于等于短边分辨率的三倍）。支持PNG、JPG、JPEG、BMP、PDF格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片/PDF的 Url 地址。要求图片/PDF经Base64编码后不超过 10M，分辨率建议600*800以上，且长宽比小于3（短边分辨率大于600, 长边分辨率小于等于短边分辨率的三倍）。支持PNG、JPG、JPEG、BMP、PDF格式。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String
        # @param PdfPageNumber: <p>需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF有效，默认值为1。</p>
        # @type PdfPageNumber: Integer
        # @param UseNewModel: <p>是否使用新模型</p><p>枚举值：</p><ul><li>false： 使用当前默认模型，耗时短且支持坐标返回</li><li>true： 使用新模型，复杂表格识别效果更好，耗时稍长</li></ul><p>默认值：false</p>
        # @type UseNewModel: Boolean
        # @param EnableTableCellCoord: <p>是否输出单元格坐标。注：仅当UseNewModel=true时支持。</p><p>默认值：false</p>
        # @type EnableTableCellCoord: Boolean

        attr_accessor :ImageBase64, :ImageUrl, :PdfPageNumber, :UseNewModel, :EnableTableCellCoord

        def initialize(imagebase64=nil, imageurl=nil, pdfpagenumber=nil, usenewmodel=nil, enabletablecellcoord=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @PdfPageNumber = pdfpagenumber
          @UseNewModel = usenewmodel
          @EnableTableCellCoord = enabletablecellcoord
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @PdfPageNumber = params['PdfPageNumber']
          @UseNewModel = params['UseNewModel']
          @EnableTableCellCoord = params['EnableTableCellCoord']
        end
      end

      # RecognizeTableAccurateOCR返回参数结构体
      class RecognizeTableAccurateOCRResponse < TencentCloud::Common::AbstractModel
        # @param TableDetections: <p>检测到的文本信息，具体内容请点击左侧链接。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableDetections: Array
        # @param Data: <p>Base64 编码后的 Excel 数据。</p>
        # @type Data: String
        # @param PdfPageSize: <p>图片为PDF时，返回PDF的总页数，默认为0</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PdfPageSize: Integer
        # @param Angle: <p>图片旋转角度（角度制），文本的水平方向为0°。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Angle: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TableDetections, :Data, :PdfPageSize, :Angle, :RequestId

        def initialize(tabledetections=nil, data=nil, pdfpagesize=nil, angle=nil, requestid=nil)
          @TableDetections = tabledetections
          @Data = data
          @PdfPageSize = pdfpagesize
          @Angle = angle
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TableDetections'].nil?
            @TableDetections = []
            params['TableDetections'].each do |i|
              tableinfo_tmp = TableInfo.new
              tableinfo_tmp.deserialize(i)
              @TableDetections << tableinfo_tmp
            end
          end
          @Data = params['Data']
          @PdfPageSize = params['PdfPageSize']
          @Angle = params['Angle']
          @RequestId = params['RequestId']
        end
      end

      # RecognizeTableOCR请求参数结构体
      class RecognizeTableOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片/PDF的 Base64 值。
        # 要求图片/PDF经Base64编码后不超过 7M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。
        # 图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片/PDF的 Url 地址。
        # 要求图片/PDF经Base64编码后不超过 7M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。
        # 图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param IsPdf: 是否开启PDF识别，默认值为false，开启后可同时支持图片和PDF的识别。
        # @type IsPdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer
        # @param TableLanguage: 语言，zh：中英文（默认）jap：日文
        # @type TableLanguage: String

        attr_accessor :ImageBase64, :ImageUrl, :IsPdf, :PdfPageNumber, :TableLanguage

        def initialize(imagebase64=nil, imageurl=nil, ispdf=nil, pdfpagenumber=nil, tablelanguage=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
          @TableLanguage = tablelanguage
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
          @TableLanguage = params['TableLanguage']
        end
      end

      # RecognizeTableOCR返回参数结构体
      class RecognizeTableOCRResponse < TencentCloud::Common::AbstractModel
        # @param TableDetections: 检测到的文本信息，具体内容请点击左侧链接。
        # @type TableDetections: Array
        # @param Data: Base64 编码后的 Excel 数据。
        # @type Data: String
        # @param PdfPageSize: 图片为PDF时，返回PDF的总页数，默认为0
        # @type PdfPageSize: Integer
        # @param Angle: 图片旋转角度（角度制），文本的水平方向为0°，统一以逆时针方向旋转，逆时针为负，角度范围为-360°至0°。
        # @type Angle: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TableDetections, :Data, :PdfPageSize, :Angle, :RequestId

        def initialize(tabledetections=nil, data=nil, pdfpagesize=nil, angle=nil, requestid=nil)
          @TableDetections = tabledetections
          @Data = data
          @PdfPageSize = pdfpagesize
          @Angle = angle
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TableDetections'].nil?
            @TableDetections = []
            params['TableDetections'].each do |i|
              tabledetectinfo_tmp = TableDetectInfo.new
              tabledetectinfo_tmp.deserialize(i)
              @TableDetections << tabledetectinfo_tmp
            end
          end
          @Data = params['Data']
          @PdfPageSize = params['PdfPageSize']
          @Angle = params['Angle']
          @RequestId = params['RequestId']
        end
      end

      # RecognizeThaiIDCardOCR请求参数结构体
      class RecognizeThaiIDCardOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片的 Base64 值。要求图片经Base64编码后不超过 7M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param BackImageBase64: <p>卡证背面图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 7M。图片下载时间不超过 3 秒。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type BackImageBase64: String
        # @param ImageUrl: <p>图片的 Url 地址。要求图片经Base64编码后不超过 7M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。建议图片存储于腾讯云，可保障更高的下载速度和稳定性。</p>
        # @type ImageUrl: String
        # @param BackImageUrl: <p>卡证背面图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 7M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type BackImageUrl: String
        # @param CropPortrait: <p>图片开关。默认为false，不返回泰国身份证头像照片的base64编码。<br>设置为true时，返回旋转矫正后的泰国身份证头像照片的base64编码</p>
        # @type CropPortrait: Boolean

        attr_accessor :ImageBase64, :BackImageBase64, :ImageUrl, :BackImageUrl, :CropPortrait

        def initialize(imagebase64=nil, backimagebase64=nil, imageurl=nil, backimageurl=nil, cropportrait=nil)
          @ImageBase64 = imagebase64
          @BackImageBase64 = backimagebase64
          @ImageUrl = imageurl
          @BackImageUrl = backimageurl
          @CropPortrait = cropportrait
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @BackImageBase64 = params['BackImageBase64']
          @ImageUrl = params['ImageUrl']
          @BackImageUrl = params['BackImageUrl']
          @CropPortrait = params['CropPortrait']
        end
      end

      # RecognizeThaiIDCardOCR返回参数结构体
      class RecognizeThaiIDCardOCRResponse < TencentCloud::Common::AbstractModel
        # @param ID: <p>身份证号码</p>
        # @type ID: String
        # @param ThaiName: <p>泰文姓名</p>
        # @type ThaiName: String
        # @param EnFirstName: <p>英文姓名</p>
        # @type EnFirstName: String
        # @param EnLastName: <p>英文姓名</p>
        # @type EnLastName: String
        # @param IssueDate: <p>泰文签发日期</p>
        # @type IssueDate: String
        # @param ExpirationDate: <p>泰文到期日期</p>
        # @type ExpirationDate: String
        # @param EnIssueDate: <p>英文签发日期</p>
        # @type EnIssueDate: String
        # @param EnExpirationDate: <p>英文到期日期</p>
        # @type EnExpirationDate: String
        # @param Birthday: <p>泰文出生日期</p>
        # @type Birthday: String
        # @param EnBirthday: <p>英文出生日期</p>
        # @type EnBirthday: String
        # @param Religion: <p>宗教信仰</p>
        # @type Religion: String
        # @param SerialNumber: <p>序列号</p>
        # @type SerialNumber: String
        # @param Address: <p>地址</p>
        # @type Address: String
        # @param LaserID: <p>背面号码</p>
        # @type LaserID: String
        # @param PortraitImage: <p>证件人像照片抠取</p>
        # @type PortraitImage: String
        # @param WarnCardInfos: <p>告警码<br>-9101 证件边框不完整告警<br>-9102 证件复印件告警<br>-9103 证件翻拍告警<br>-9104 证件PS告警<br>-9107 证件反光告警<br>-9108 证件模糊告警<br>-9109 告警能力未开通</p>
        # @type WarnCardInfos: Array
        # @param AdvancedInfo: <p>该字段已废弃， 将固定返回&quot;1&quot;，不建议使用。</p>
        # @type AdvancedInfo: String
        # @param CardCount: <p>卡证正面图片中，证件主体的数量（仅请求曼谷地域[ap-bangkok]返回）</p>
        # @type CardCount: Integer
        # @param ThaiFirstName: <p>泰文姓名</p>
        # @type ThaiFirstName: String
        # @param ThaiLastName: <p>泰文姓名</p>
        # @type ThaiLastName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ID, :ThaiName, :EnFirstName, :EnLastName, :IssueDate, :ExpirationDate, :EnIssueDate, :EnExpirationDate, :Birthday, :EnBirthday, :Religion, :SerialNumber, :Address, :LaserID, :PortraitImage, :WarnCardInfos, :AdvancedInfo, :CardCount, :ThaiFirstName, :ThaiLastName, :RequestId
        extend Gem::Deprecate
        deprecate :AdvancedInfo, :none, 2026, 12
        deprecate :AdvancedInfo=, :none, 2026, 12

        def initialize(id=nil, thainame=nil, enfirstname=nil, enlastname=nil, issuedate=nil, expirationdate=nil, enissuedate=nil, enexpirationdate=nil, birthday=nil, enbirthday=nil, religion=nil, serialnumber=nil, address=nil, laserid=nil, portraitimage=nil, warncardinfos=nil, advancedinfo=nil, cardcount=nil, thaifirstname=nil, thailastname=nil, requestid=nil)
          @ID = id
          @ThaiName = thainame
          @EnFirstName = enfirstname
          @EnLastName = enlastname
          @IssueDate = issuedate
          @ExpirationDate = expirationdate
          @EnIssueDate = enissuedate
          @EnExpirationDate = enexpirationdate
          @Birthday = birthday
          @EnBirthday = enbirthday
          @Religion = religion
          @SerialNumber = serialnumber
          @Address = address
          @LaserID = laserid
          @PortraitImage = portraitimage
          @WarnCardInfos = warncardinfos
          @AdvancedInfo = advancedinfo
          @CardCount = cardcount
          @ThaiFirstName = thaifirstname
          @ThaiLastName = thailastname
          @RequestId = requestid
        end

        def deserialize(params)
          @ID = params['ID']
          @ThaiName = params['ThaiName']
          @EnFirstName = params['EnFirstName']
          @EnLastName = params['EnLastName']
          @IssueDate = params['IssueDate']
          @ExpirationDate = params['ExpirationDate']
          @EnIssueDate = params['EnIssueDate']
          @EnExpirationDate = params['EnExpirationDate']
          @Birthday = params['Birthday']
          @EnBirthday = params['EnBirthday']
          @Religion = params['Religion']
          @SerialNumber = params['SerialNumber']
          @Address = params['Address']
          @LaserID = params['LaserID']
          @PortraitImage = params['PortraitImage']
          @WarnCardInfos = params['WarnCardInfos']
          @AdvancedInfo = params['AdvancedInfo']
          @CardCount = params['CardCount']
          @ThaiFirstName = params['ThaiFirstName']
          @ThaiLastName = params['ThaiLastName']
          @RequestId = params['RequestId']
        end
      end

      # RecognizeValidIDCardOCR请求参数结构体
      class RecognizeValidIDCardOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片的 Base64 值。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片的 Url 地址。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。建议图片存储于腾讯云，可保障更高的下载速度和稳定性。</p>
        # @type ImageUrl: String
        # @param CardType: <p>0 自动，自动判断输入证件的类型<br>1 身份证人像面，指定输入证件类型为二代身份证人像面<br>2 身份证国徽面，指定输入证件类型为二代身份证国徽面<br>3 身份证人像国徽面，指定输入证件类型为二代身份证人像面或者国徽面<br>4 临时身份证人像面，指定输入证件类型为临时身份证人像面<br>5 临时身份证国徽面，指定输入证件类型为临时身份证国徽面<br>6 临时身份证人像国徽面，指定输入证件类型为临时身份证人像面或者国徽面<br>7 港澳台居住证人像面，指定输入证件类型为港澳台居住证人像面<br>8 港澳台居住证国徽面，指定输入证件类型为港澳台居住证国徽面<br>9 港澳台居住证人像国徽面，指定输入证件类型为港澳台居住证人像面或者国徽面<br>10 外国人永久居留身份证人像面，指定输入证件类型为外国人永久居留证人像面<br>11 外国人永久居留身份证国徽面，指定输入证件类型为外国人永久居留证国徽面<br>12 外国人永久居留身份证人像国徽面，指定输入证件类型为外国人永久居留证人像或者国徽面<br>该参数如果不填，将为您自动判断卡证类型。</p>
        # @type CardType: Integer
        # @param EnablePortrait: <p>默认值为false，打开返回证件头像切图。</p>
        # @type EnablePortrait: Boolean
        # @param EnableCropImage: <p>默认值为false，打开返回证件主体切图。</p>
        # @type EnableCropImage: Boolean
        # @param EnableBorderCheck: <p>默认值为false，打开返回边缘完整性判断。</p>
        # @type EnableBorderCheck: Boolean
        # @param EnableOcclusionCheck: <p>默认值为false，打开返回证件是否被遮挡。</p>
        # @type EnableOcclusionCheck: Boolean
        # @param EnableCopyCheck: <p>默认值为false，打开返回证件是否存在复印。</p>
        # @type EnableCopyCheck: Boolean
        # @param EnableReshootCheck: <p>默认值为false，打开返回证件是否存在屏幕翻拍。</p>
        # @type EnableReshootCheck: Boolean
        # @param EnableReflectCheck: <p>默认值为false，打开返回是否存在反光。</p>
        # @type EnableReflectCheck: Boolean
        # @param EnablePSCheck: <p>默认值为false，打开返回证件是否存在PS。类型为：临时、港澳台居住证、外国人居住证失效</p>
        # @type EnablePSCheck: Boolean
        # @param EnableWordCheck: <p>默认值为false，打开返回字段级反光和字段级完整性告警。类型为：临时、港澳台居住证、外国人居住证失效</p>
        # @type EnableWordCheck: Boolean
        # @param EnableQualityCheck: <p>默认值为false，打开返回证件是否模糊。</p>
        # @type EnableQualityCheck: Boolean
        # @param EnableElectronCheck: <p>默认值为false，打开返回是否存在电子身份证判断。</p>
        # @type EnableElectronCheck: Boolean

        attr_accessor :ImageBase64, :ImageUrl, :CardType, :EnablePortrait, :EnableCropImage, :EnableBorderCheck, :EnableOcclusionCheck, :EnableCopyCheck, :EnableReshootCheck, :EnableReflectCheck, :EnablePSCheck, :EnableWordCheck, :EnableQualityCheck, :EnableElectronCheck

        def initialize(imagebase64=nil, imageurl=nil, cardtype=nil, enableportrait=nil, enablecropimage=nil, enablebordercheck=nil, enableocclusioncheck=nil, enablecopycheck=nil, enablereshootcheck=nil, enablereflectcheck=nil, enablepscheck=nil, enablewordcheck=nil, enablequalitycheck=nil, enableelectroncheck=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @CardType = cardtype
          @EnablePortrait = enableportrait
          @EnableCropImage = enablecropimage
          @EnableBorderCheck = enablebordercheck
          @EnableOcclusionCheck = enableocclusioncheck
          @EnableCopyCheck = enablecopycheck
          @EnableReshootCheck = enablereshootcheck
          @EnableReflectCheck = enablereflectcheck
          @EnablePSCheck = enablepscheck
          @EnableWordCheck = enablewordcheck
          @EnableQualityCheck = enablequalitycheck
          @EnableElectronCheck = enableelectroncheck
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @CardType = params['CardType']
          @EnablePortrait = params['EnablePortrait']
          @EnableCropImage = params['EnableCropImage']
          @EnableBorderCheck = params['EnableBorderCheck']
          @EnableOcclusionCheck = params['EnableOcclusionCheck']
          @EnableCopyCheck = params['EnableCopyCheck']
          @EnableReshootCheck = params['EnableReshootCheck']
          @EnableReflectCheck = params['EnableReflectCheck']
          @EnablePSCheck = params['EnablePSCheck']
          @EnableWordCheck = params['EnableWordCheck']
          @EnableQualityCheck = params['EnableQualityCheck']
          @EnableElectronCheck = params['EnableElectronCheck']
        end
      end

      # RecognizeValidIDCardOCR返回参数结构体
      class RecognizeValidIDCardOCRResponse < TencentCloud::Common::AbstractModel
        # @param Type: <p>卡证类型<br>身份证人像面<br>身份证国徽面</p><p>临时身份证人像面<br>临时身份证人像面</p><p>港澳台居住证人像面<br>港澳台居住证国徽面</p><p>外国人永久居留证人像面<br>外国人永久居留证国徽面</p>
        # @type Type: String
        # @param IDCardInfo: <p>身份证信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IDCardInfo: :class:`Tencentcloud::Ocr.v20181119.models.IDCardInfo`
        # @param TemporaryIDCardInfo: <p>临时身份证信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TemporaryIDCardInfo: :class:`Tencentcloud::Ocr.v20181119.models.TemporaryIDCardInfo`
        # @param ResidencePermitInfo: <p>港澳台居住证信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResidencePermitInfo: :class:`Tencentcloud::Ocr.v20181119.models.ResidencePermitInfo`
        # @param PermanentResidencePermitInfo: <p>外国人永久居留证信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PermanentResidencePermitInfo: :class:`Tencentcloud::Ocr.v20181119.models.PermanentResidencePermitInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Type, :IDCardInfo, :TemporaryIDCardInfo, :ResidencePermitInfo, :PermanentResidencePermitInfo, :RequestId

        def initialize(type=nil, idcardinfo=nil, temporaryidcardinfo=nil, residencepermitinfo=nil, permanentresidencepermitinfo=nil, requestid=nil)
          @Type = type
          @IDCardInfo = idcardinfo
          @TemporaryIDCardInfo = temporaryidcardinfo
          @ResidencePermitInfo = residencepermitinfo
          @PermanentResidencePermitInfo = permanentresidencepermitinfo
          @RequestId = requestid
        end

        def deserialize(params)
          @Type = params['Type']
          unless params['IDCardInfo'].nil?
            @IDCardInfo = IDCardInfo.new
            @IDCardInfo.deserialize(params['IDCardInfo'])
          end
          unless params['TemporaryIDCardInfo'].nil?
            @TemporaryIDCardInfo = TemporaryIDCardInfo.new
            @TemporaryIDCardInfo.deserialize(params['TemporaryIDCardInfo'])
          end
          unless params['ResidencePermitInfo'].nil?
            @ResidencePermitInfo = ResidencePermitInfo.new
            @ResidencePermitInfo.deserialize(params['ResidencePermitInfo'])
          end
          unless params['PermanentResidencePermitInfo'].nil?
            @PermanentResidencePermitInfo = PermanentResidencePermitInfo.new
            @PermanentResidencePermitInfo.deserialize(params['PermanentResidencePermitInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 解析失败的页码
      class ReconstructDocumentFailedPage < TencentCloud::Common::AbstractModel
        # @param PageNumber: <p>解析失败页码。</p>
        # @type PageNumber: Integer

        attr_accessor :PageNumber

        def initialize(pagenumber=nil)
          @PageNumber = pagenumber
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
        end
      end

      # 矩形坐标
      class Rect < TencentCloud::Common::AbstractModel
        # @param X: <p>左上角x</p>
        # @type X: Integer
        # @param Y: <p>左上角y</p>
        # @type Y: Integer
        # @param Width: <p>宽度</p><p>单位：px</p>
        # @type Width: Integer
        # @param Height: <p>高度</p><p>单位：px</p>
        # @type Height: Integer

        attr_accessor :X, :Y, :Width, :Height

        def initialize(x=nil, y=nil, width=nil, height=nil)
          @X = x
          @Y = y
          @Width = width
          @Height = height
        end

        def deserialize(params)
          @X = params['X']
          @Y = params['Y']
          @Width = params['Width']
          @Height = params['Height']
        end
      end

      # 红字发票信息
      class RedLetterInvoiceItem < TencentCloud::Common::AbstractModel
        # @param Code: <p>红字发票代码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Code: String
        # @param Number: <p>红字发票号码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Number: String
        # @param Date: <p>红字开票日期</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Date: String
        # @param State: <p>红字发票状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type State: String

        attr_accessor :Code, :Number, :Date, :State

        def initialize(code=nil, number=nil, date=nil, state=nil)
          @Code = code
          @Number = number
          @Date = date
          @State = state
        end

        def deserialize(params)
          @Code = params['Code']
          @Number = params['Number']
          @Date = params['Date']
          @State = params['State']
        end
      end

      # 反光点覆盖区域详情结果
      class ReflectDetailInfo < TencentCloud::Common::AbstractModel
        # @param Position: NationalEmblem 国徽位置
        # Portrait 人像照片位置
        # RecognitionField 识别字段位置
        # Others 其他位置
        # @type Position: String

        attr_accessor :Position

        def initialize(position=nil)
          @Position = position
        end

        def deserialize(params)
          @Position = params['Position']
        end
      end

      # 请求 id 信息
      class RequestIdInfo < TencentCloud::Common::AbstractModel
        # @param ApiRequestId: 请求 api 的 requestid
        # @type ApiRequestId: String
        # @param ApiErrorCode: 请求 api 的错误码
        # @type ApiErrorCode: String
        # @param WarnCodes: 告警码
        # @type WarnCodes: Array

        attr_accessor :ApiRequestId, :ApiErrorCode, :WarnCodes

        def initialize(apirequestid=nil, apierrorcode=nil, warncodes=nil)
          @ApiRequestId = apirequestid
          @ApiErrorCode = apierrorcode
          @WarnCodes = warncodes
        end

        def deserialize(params)
          @ApiRequestId = params['ApiRequestId']
          @ApiErrorCode = params['ApiErrorCode']
          @WarnCodes = params['WarnCodes']
        end
      end

      # 重排序结果
      class RerankResult < TencentCloud::Common::AbstractModel
        # @param Index: 文档在输入 Docs 列表中的索引，从 0 开始，用于回溯原文档。
        # @type Index: Integer
        # @param Score: 文档与查询内容的相关性得分，数值越大越相关。
        # @type Score: Float

        attr_accessor :Index, :Score

        def initialize(index=nil, score=nil)
          @Index = index
          @Score = score
        end

        def deserialize(params)
          @Index = params['Index']
          @Score = params['Score']
        end
      end

      # ResidenceBookletOCR请求参数结构体
      class ResidenceBookletOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String

        attr_accessor :ImageBase64, :ImageUrl

        def initialize(imagebase64=nil, imageurl=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
        end
      end

      # ResidenceBookletOCR返回参数结构体
      class ResidenceBookletOCRResponse < TencentCloud::Common::AbstractModel
        # @param HouseholdNumber: 户号
        # @type HouseholdNumber: String
        # @param Name: 姓名
        # @type Name: String
        # @param Sex: 性别
        # @type Sex: String
        # @param BirthPlace: 出生地
        # @type BirthPlace: String
        # @param Nation: 民族
        # @type Nation: String
        # @param NativePlace: 籍贯
        # @type NativePlace: String
        # @param BirthDate: 出生日期
        # @type BirthDate: String
        # @param IdCardNumber: 公民身份证件编号
        # @type IdCardNumber: String
        # @param EducationDegree: 文化程度
        # @type EducationDegree: String
        # @param ServicePlace: 服务处所
        # @type ServicePlace: String
        # @param Household: 户别
        # @type Household: String
        # @param Address: 住址
        # @type Address: String
        # @param Signature: 承办人签章文字
        # @type Signature: String
        # @param IssueDate: 签发日期
        # @type IssueDate: String
        # @param HomePageNumber: 户主页编号
        # @type HomePageNumber: String
        # @param HouseholderName: 户主姓名
        # @type HouseholderName: String
        # @param Relationship: 户主或与户主关系
        # @type Relationship: String
        # @param OtherAddresses: 本市（县）其他住址
        # @type OtherAddresses: String
        # @param ReligiousBelief: 宗教信仰
        # @type ReligiousBelief: String
        # @param Height: 身高
        # @type Height: String
        # @param BloodType: 血型
        # @type BloodType: String
        # @param MaritalStatus: 婚姻状况
        # @type MaritalStatus: String
        # @param VeteranStatus: 兵役状况
        # @type VeteranStatus: String
        # @param Profession: 职业
        # @type Profession: String
        # @param MoveToCityInformation: 何时由何地迁来本市(县)
        # @type MoveToCityInformation: String
        # @param MoveToSiteInformation: 何时由何地迁来本址
        # @type MoveToSiteInformation: String
        # @param RegistrationDate: 登记日期
        # @type RegistrationDate: String
        # @param FormerName: 曾用名
        # @type FormerName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :HouseholdNumber, :Name, :Sex, :BirthPlace, :Nation, :NativePlace, :BirthDate, :IdCardNumber, :EducationDegree, :ServicePlace, :Household, :Address, :Signature, :IssueDate, :HomePageNumber, :HouseholderName, :Relationship, :OtherAddresses, :ReligiousBelief, :Height, :BloodType, :MaritalStatus, :VeteranStatus, :Profession, :MoveToCityInformation, :MoveToSiteInformation, :RegistrationDate, :FormerName, :RequestId

        def initialize(householdnumber=nil, name=nil, sex=nil, birthplace=nil, nation=nil, nativeplace=nil, birthdate=nil, idcardnumber=nil, educationdegree=nil, serviceplace=nil, household=nil, address=nil, signature=nil, issuedate=nil, homepagenumber=nil, householdername=nil, relationship=nil, otheraddresses=nil, religiousbelief=nil, height=nil, bloodtype=nil, maritalstatus=nil, veteranstatus=nil, profession=nil, movetocityinformation=nil, movetositeinformation=nil, registrationdate=nil, formername=nil, requestid=nil)
          @HouseholdNumber = householdnumber
          @Name = name
          @Sex = sex
          @BirthPlace = birthplace
          @Nation = nation
          @NativePlace = nativeplace
          @BirthDate = birthdate
          @IdCardNumber = idcardnumber
          @EducationDegree = educationdegree
          @ServicePlace = serviceplace
          @Household = household
          @Address = address
          @Signature = signature
          @IssueDate = issuedate
          @HomePageNumber = homepagenumber
          @HouseholderName = householdername
          @Relationship = relationship
          @OtherAddresses = otheraddresses
          @ReligiousBelief = religiousbelief
          @Height = height
          @BloodType = bloodtype
          @MaritalStatus = maritalstatus
          @VeteranStatus = veteranstatus
          @Profession = profession
          @MoveToCityInformation = movetocityinformation
          @MoveToSiteInformation = movetositeinformation
          @RegistrationDate = registrationdate
          @FormerName = formername
          @RequestId = requestid
        end

        def deserialize(params)
          @HouseholdNumber = params['HouseholdNumber']
          @Name = params['Name']
          @Sex = params['Sex']
          @BirthPlace = params['BirthPlace']
          @Nation = params['Nation']
          @NativePlace = params['NativePlace']
          @BirthDate = params['BirthDate']
          @IdCardNumber = params['IdCardNumber']
          @EducationDegree = params['EducationDegree']
          @ServicePlace = params['ServicePlace']
          @Household = params['Household']
          @Address = params['Address']
          @Signature = params['Signature']
          @IssueDate = params['IssueDate']
          @HomePageNumber = params['HomePageNumber']
          @HouseholderName = params['HouseholderName']
          @Relationship = params['Relationship']
          @OtherAddresses = params['OtherAddresses']
          @ReligiousBelief = params['ReligiousBelief']
          @Height = params['Height']
          @BloodType = params['BloodType']
          @MaritalStatus = params['MaritalStatus']
          @VeteranStatus = params['VeteranStatus']
          @Profession = params['Profession']
          @MoveToCityInformation = params['MoveToCityInformation']
          @MoveToSiteInformation = params['MoveToSiteInformation']
          @RegistrationDate = params['RegistrationDate']
          @FormerName = params['FormerName']
          @RequestId = params['RequestId']
        end
      end

      # 港澳台居住证信息返回
      class ResidencePermitInfo < TencentCloud::Common::AbstractModel
        # @param Name: 姓名（人像面）
        # @type Name: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Sex: 性别（人像面）
        # @type Sex: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Nation: 民族（人像面）
        # @type Nation: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Birth: 出生日期（人像面）
        # @type Birth: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Address: 地址（人像面）
        # @type Address: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param IdNum: 公民身份号码（人像面）
        # @type IdNum: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Authority: 发证机关（国徽面）
        # @type Authority: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param ValidDate: 证件有效期（国徽面）
        # @type ValidDate: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param WarnInfos: WarnInfos，告警信息
        # @type WarnInfos: :class:`Tencentcloud::Ocr.v20181119.models.CardWarnInfo`
        # @param CardImage: IdCard，裁剪后身份证照片的base64编码，请求 EnableCropImage 时返回；
        # @type CardImage: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param PortraitImage: Portrait，身份证头像照片的base64编码，请求 EnablePortrait 时返回；
        # @type PortraitImage: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param PassNum: 通行证号码，港澳台居住证国徽面 返回该字段
        # @type PassNum: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param IssueNum: 签发次数，港澳台居住证国徽面 返回该字段
        # @type IssueNum: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`

        attr_accessor :Name, :Sex, :Nation, :Birth, :Address, :IdNum, :Authority, :ValidDate, :WarnInfos, :CardImage, :PortraitImage, :PassNum, :IssueNum

        def initialize(name=nil, sex=nil, nation=nil, birth=nil, address=nil, idnum=nil, authority=nil, validdate=nil, warninfos=nil, cardimage=nil, portraitimage=nil, passnum=nil, issuenum=nil)
          @Name = name
          @Sex = sex
          @Nation = nation
          @Birth = birth
          @Address = address
          @IdNum = idnum
          @Authority = authority
          @ValidDate = validdate
          @WarnInfos = warninfos
          @CardImage = cardimage
          @PortraitImage = portraitimage
          @PassNum = passnum
          @IssueNum = issuenum
        end

        def deserialize(params)
          unless params['Name'].nil?
            @Name = ContentInfo.new
            @Name.deserialize(params['Name'])
          end
          unless params['Sex'].nil?
            @Sex = ContentInfo.new
            @Sex.deserialize(params['Sex'])
          end
          unless params['Nation'].nil?
            @Nation = ContentInfo.new
            @Nation.deserialize(params['Nation'])
          end
          unless params['Birth'].nil?
            @Birth = ContentInfo.new
            @Birth.deserialize(params['Birth'])
          end
          unless params['Address'].nil?
            @Address = ContentInfo.new
            @Address.deserialize(params['Address'])
          end
          unless params['IdNum'].nil?
            @IdNum = ContentInfo.new
            @IdNum.deserialize(params['IdNum'])
          end
          unless params['Authority'].nil?
            @Authority = ContentInfo.new
            @Authority.deserialize(params['Authority'])
          end
          unless params['ValidDate'].nil?
            @ValidDate = ContentInfo.new
            @ValidDate.deserialize(params['ValidDate'])
          end
          unless params['WarnInfos'].nil?
            @WarnInfos = CardWarnInfo.new
            @WarnInfos.deserialize(params['WarnInfos'])
          end
          unless params['CardImage'].nil?
            @CardImage = ContentInfo.new
            @CardImage.deserialize(params['CardImage'])
          end
          unless params['PortraitImage'].nil?
            @PortraitImage = ContentInfo.new
            @PortraitImage.deserialize(params['PortraitImage'])
          end
          unless params['PassNum'].nil?
            @PassNum = ContentInfo.new
            @PassNum.deserialize(params['PassNum'])
          end
          unless params['IssueNum'].nil?
            @IssueNum = ContentInfo.new
            @IssueNum.deserialize(params['IssueNum'])
          end
        end
      end

      # 结果列表
      class ResultList < TencentCloud::Common::AbstractModel
        # @param Question: <p>题干</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Question: Array
        # @param Option: <p>选项</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Option: Array
        # @param Figure: <p>插图</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Figure: Array
        # @param Table: <p>表格</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Table: Array
        # @param Answer: <p>答案</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Answer: Array
        # @param Parse: <p>解析</p>
        # @type Parse: Array
        # @param Coord: <p>整题的坐标，多页单题跨页/单页单题跨栏场景下，存在一道题有多个坐标</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Coord: Array
        # @param CoordPageIndex: <p>单题跨栏/跨页场景下：配合CoordPageIndex一起使用，支持多坐标显示在不同页，按顺序对齐</p><p>默认值：[]</p>
        # @type CoordPageIndex: Array
        # @param RightAnswer: <p>【批改 API 专属特性】返回步骤批改场景下的正确答案内容</p>
        # @type RightAnswer: String
        # @param Subject: <p>学科（如语文、数学、英语）</p>
        # @type Subject: String
        # @param KnowledgePoints: <p>返回题目的知识点内容</p>
        # @type KnowledgePoints: Array
        # @param AnswerAnalysis: <p>【批改 API 专属特性】</p><ol><li>当ModelType= yuanbao_correction_model 且快速模式下，通过该字段返回题目维度的答案解析</li><li>其他批改配置参数情况，该字段返回空，通过AnswerElement. AnswerAnalysis返回答案维度答案解析</li></ol>
        # @type AnswerAnalysis: String
        # @param Grade: <p>年级：小学/初中/高中</p>
        # @type Grade: String
        # @param Confidence: <p>【批改 API专属特性】返回题目维度的批改置信度（0-100）值越高表示答案准确度越高<br>备注：仅有ModelType=youtu_correction_model模型且非快速模式支持返回。</p>
        # @type Confidence: Integer

        attr_accessor :Question, :Option, :Figure, :Table, :Answer, :Parse, :Coord, :CoordPageIndex, :RightAnswer, :Subject, :KnowledgePoints, :AnswerAnalysis, :Grade, :Confidence

        def initialize(question=nil, option=nil, figure=nil, table=nil, answer=nil, parse=nil, coord=nil, coordpageindex=nil, rightanswer=nil, subject=nil, knowledgepoints=nil, answeranalysis=nil, grade=nil, confidence=nil)
          @Question = question
          @Option = option
          @Figure = figure
          @Table = table
          @Answer = answer
          @Parse = parse
          @Coord = coord
          @CoordPageIndex = coordpageindex
          @RightAnswer = rightanswer
          @Subject = subject
          @KnowledgePoints = knowledgepoints
          @AnswerAnalysis = answeranalysis
          @Grade = grade
          @Confidence = confidence
        end

        def deserialize(params)
          unless params['Question'].nil?
            @Question = []
            params['Question'].each do |i|
              element_tmp = Element.new
              element_tmp.deserialize(i)
              @Question << element_tmp
            end
          end
          unless params['Option'].nil?
            @Option = []
            params['Option'].each do |i|
              element_tmp = Element.new
              element_tmp.deserialize(i)
              @Option << element_tmp
            end
          end
          unless params['Figure'].nil?
            @Figure = []
            params['Figure'].each do |i|
              element_tmp = Element.new
              element_tmp.deserialize(i)
              @Figure << element_tmp
            end
          end
          unless params['Table'].nil?
            @Table = []
            params['Table'].each do |i|
              element_tmp = Element.new
              element_tmp.deserialize(i)
              @Table << element_tmp
            end
          end
          unless params['Answer'].nil?
            @Answer = []
            params['Answer'].each do |i|
              element_tmp = Element.new
              element_tmp.deserialize(i)
              @Answer << element_tmp
            end
          end
          unless params['Parse'].nil?
            @Parse = []
            params['Parse'].each do |i|
              element_tmp = Element.new
              element_tmp.deserialize(i)
              @Parse << element_tmp
            end
          end
          unless params['Coord'].nil?
            @Coord = []
            params['Coord'].each do |i|
              polygon_tmp = Polygon.new
              polygon_tmp.deserialize(i)
              @Coord << polygon_tmp
            end
          end
          @CoordPageIndex = params['CoordPageIndex']
          @RightAnswer = params['RightAnswer']
          @Subject = params['Subject']
          @KnowledgePoints = params['KnowledgePoints']
          @AnswerAnalysis = params['AnswerAnalysis']
          @Grade = params['Grade']
          @Confidence = params['Confidence']
        end
      end

      # RideHailingDriverLicenseOCR请求参数结构体
      class RideHailingDriverLicenseOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。要求图片经Base64编码后不超过 10M，分辨率建议500\*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。图片下载时间不超过 3 秒。建议图片存储于腾讯云，可保障更高的下载速度和稳定性。
        # @type ImageUrl: String

        attr_accessor :ImageBase64, :ImageUrl

        def initialize(imagebase64=nil, imageurl=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
        end
      end

      # RideHailingDriverLicenseOCR返回参数结构体
      class RideHailingDriverLicenseOCRResponse < TencentCloud::Common::AbstractModel
        # @param Name: 姓名
        # @type Name: String
        # @param LicenseNumber: 证号，对应网约车驾驶证字段：证号/从业资格证号/驾驶员证号/身份证号
        # @type LicenseNumber: String
        # @param StartDate: 有效起始日期
        # @type StartDate: String
        # @param EndDate: 有效期截止时间，对应网约车驾驶证字段：有效期至/营运期限止
        # @type EndDate: String
        # @param ReleaseDate: 初始发证日期，对应网约车驾驶证字段：初始领证日期/发证日期
        # @type ReleaseDate: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Name, :LicenseNumber, :StartDate, :EndDate, :ReleaseDate, :RequestId

        def initialize(name=nil, licensenumber=nil, startdate=nil, enddate=nil, releasedate=nil, requestid=nil)
          @Name = name
          @LicenseNumber = licensenumber
          @StartDate = startdate
          @EndDate = enddate
          @ReleaseDate = releasedate
          @RequestId = requestid
        end

        def deserialize(params)
          @Name = params['Name']
          @LicenseNumber = params['LicenseNumber']
          @StartDate = params['StartDate']
          @EndDate = params['EndDate']
          @ReleaseDate = params['ReleaseDate']
          @RequestId = params['RequestId']
        end
      end

      # RideHailingTransportLicenseOCR请求参数结构体
      class RideHailingTransportLicenseOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。要求图片经Base64编码后不超过 10M，分辨率建议500\*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。图片下载时间不超过 3 秒。建议图片存储于腾讯云，可保障更高的下载速度和稳定性。
        # @type ImageUrl: String

        attr_accessor :ImageBase64, :ImageUrl

        def initialize(imagebase64=nil, imageurl=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
        end
      end

      # RideHailingTransportLicenseOCR返回参数结构体
      class RideHailingTransportLicenseOCRResponse < TencentCloud::Common::AbstractModel
        # @param OperationLicenseNumber: 交运管许可字号。
        # @type OperationLicenseNumber: String
        # @param VehicleOwner: 车辆所有人，对应网约车运输证字段：车辆所有人/车主名称/业户名称。
        # @type VehicleOwner: String
        # @param VehicleNumber: 车牌号码，对应网约车运输证字段：车牌号码/车辆号牌。
        # @type VehicleNumber: String
        # @param StartDate: 有效起始日期。
        # @type StartDate: String
        # @param EndDate: 有效期截止时间，对应网约车运输证字段：有效期至/营运期限止。
        # @type EndDate: String
        # @param ReleaseDate: 初始发证日期，对应网约车运输证字段：初始领证日期/发证日期。
        # @type ReleaseDate: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :OperationLicenseNumber, :VehicleOwner, :VehicleNumber, :StartDate, :EndDate, :ReleaseDate, :RequestId

        def initialize(operationlicensenumber=nil, vehicleowner=nil, vehiclenumber=nil, startdate=nil, enddate=nil, releasedate=nil, requestid=nil)
          @OperationLicenseNumber = operationlicensenumber
          @VehicleOwner = vehicleowner
          @VehicleNumber = vehiclenumber
          @StartDate = startdate
          @EndDate = enddate
          @ReleaseDate = releasedate
          @RequestId = requestid
        end

        def deserialize(params)
          @OperationLicenseNumber = params['OperationLicenseNumber']
          @VehicleOwner = params['VehicleOwner']
          @VehicleNumber = params['VehicleNumber']
          @StartDate = params['StartDate']
          @EndDate = params['EndDate']
          @ReleaseDate = params['ReleaseDate']
          @RequestId = params['RequestId']
        end
      end

      # RunRerank请求参数结构体
      class RunRerankRequest < TencentCloud::Common::AbstractModel
        # @param Model: <p>选择模型。<br>0：Rerank-2b<br>1：Rerank-0.6b</p>
        # @type Model: String
        # @param Query: <p>查询内容。用于匹配的query，即用户检索意图。</p>
        # @type Query: String
        # @param Docs: <p>文档内容列表。</p>
        # @type Docs: Array

        attr_accessor :Model, :Query, :Docs

        def initialize(model=nil, query=nil, docs=nil)
          @Model = model
          @Query = query
          @Docs = docs
        end

        def deserialize(params)
          @Model = params['Model']
          @Query = params['Query']
          @Docs = params['Docs']
        end
      end

      # RunRerank返回参数结构体
      class RunRerankResponse < TencentCloud::Common::AbstractModel
        # @param Results: <p>重排序后的结果列表，按相关性得分从高到低排列。</p>
        # @type Results: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Results, :RequestId

        def initialize(results=nil, requestid=nil)
          @Results = results
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Results'].nil?
            @Results = []
            params['Results'].each do |i|
              rerankresult_tmp = RerankResult.new
              rerankresult_tmp.deserialize(i)
              @Results << rerankresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 销货清单
      class SaleInventory < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Content: 识别出的字段名称(关键字)
        # @type Content: Array

        attr_accessor :Title, :Content

        def initialize(title=nil, content=nil)
          @Title = title
          @Content = content
        end

        def deserialize(params)
          @Title = params['Title']
          unless params['Content'].nil?
            @Content = []
            params['Content'].each do |i|
              otherinvoiceitem_tmp = OtherInvoiceItem.new
              otherinvoiceitem_tmp.deserialize(i)
              @Content << otherinvoiceitem_tmp
            end
          end
        end
      end

      # 用于风险提示和表示不同场景下的风险程度
      class SceneWarnInfo < TencentCloud::Common::AbstractModel
        # @param IsWarn: <p>是否存在该提示</p>
        # @type IsWarn: Boolean
        # @param RiskConfidence: <p>风险程度（0-1）</p>
        # @type RiskConfidence: Float
        # @param Polygon: <p>提示位置四点坐标，仅部分提示类型支持返回提示位置坐标</p>
        # @type Polygon: Array

        attr_accessor :IsWarn, :RiskConfidence, :Polygon

        def initialize(iswarn=nil, riskconfidence=nil, polygon=nil)
          @IsWarn = iswarn
          @RiskConfidence = riskconfidence
          @Polygon = polygon
        end

        def deserialize(params)
          @IsWarn = params['IsWarn']
          @RiskConfidence = params['RiskConfidence']
          unless params['Polygon'].nil?
            @Polygon = []
            params['Polygon'].each do |i|
              polygon_tmp = Polygon.new
              polygon_tmp.deserialize(i)
              @Polygon << polygon_tmp
            end
          end
        end
      end

      # 描述用户提供的出参结构的模板
      class SchemaList < TencentCloud::Common::AbstractModel
        # @param KeyName: <p>自定义需提取的字段名称。注：若需提取多个字段，可定义多个KeyName。</p>
        # @type KeyName: String
        # @param KeyType: <p>字段类型。</p><p>枚举值：</p><ul><li>0： 表示KeyName为简单字段（如姓名、性别等）。</li><li>1： 表示KeyName为数组对象（如工作经历、教育经历列表）。</li></ul>
        # @type KeyType: Integer
        # @param KeyPrompt: <p>补充提取字段的描述。</p>
        # @type KeyPrompt: String
        # @param SubItems: <p>嵌套SchemaList结构，最多支持嵌套三层。注：仅当KeyType=1时生效。</p>
        # @type SubItems: Array

        attr_accessor :KeyName, :KeyType, :KeyPrompt, :SubItems

        def initialize(keyname=nil, keytype=nil, keyprompt=nil, subitems=nil)
          @KeyName = keyname
          @KeyType = keytype
          @KeyPrompt = keyprompt
          @SubItems = subitems
        end

        def deserialize(params)
          @KeyName = params['KeyName']
          @KeyType = params['KeyType']
          @KeyPrompt = params['KeyPrompt']
          unless params['SubItems'].nil?
            @SubItems = []
            params['SubItems'].each do |i|
              schemalist_tmp = SchemaList.new
              schemalist_tmp.deserialize(i)
              @SubItems << schemalist_tmp
            end
          end
        end
      end

      # 印章信息
      class SealInfo < TencentCloud::Common::AbstractModel
        # @param SealBody: 印章主体内容
        # @type SealBody: String
        # @param Location: 印章坐标
        # @type Location: :class:`Tencentcloud::Ocr.v20181119.models.Rect`
        # @param OtherTexts: 印章其它文本内容
        # @type OtherTexts: Array
        # @param SealShape: 印章类型，表示为:
        # 圆形印章：0
        # 椭圆形印章：1
        # 方形印章：2
        # 菱形印章：3
        # 三角形印章：4
        # @type SealShape: String

        attr_accessor :SealBody, :Location, :OtherTexts, :SealShape

        def initialize(sealbody=nil, location=nil, othertexts=nil, sealshape=nil)
          @SealBody = sealbody
          @Location = location
          @OtherTexts = othertexts
          @SealShape = sealshape
        end

        def deserialize(params)
          @SealBody = params['SealBody']
          unless params['Location'].nil?
            @Location = Rect.new
            @Location.deserialize(params['Location'])
          end
          @OtherTexts = params['OtherTexts']
          @SealShape = params['SealShape']
        end
      end

      # SealOCR请求参数结构体
      class SealOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。建议卡片部分占据图片2/3以上。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。要求图片经Base64编码后不超过 10M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。建议卡片部分占据图片2/3以上。图片下载时间不超过 3 秒。建议图片存储于腾讯云，可保障更高的下载速度和稳定性。
        # @type ImageUrl: String
        # @param EnablePdf: 是否开启PDF识别，默认值为true，开启后可同时支持图片和PDF的识别。
        # @type EnablePdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，传入时仅支持PDF单页识别，当上传文件为PDF且EnablePdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer

        attr_accessor :ImageBase64, :ImageUrl, :EnablePdf, :PdfPageNumber

        def initialize(imagebase64=nil, imageurl=nil, enablepdf=nil, pdfpagenumber=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @EnablePdf = enablepdf
          @PdfPageNumber = pdfpagenumber
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @EnablePdf = params['EnablePdf']
          @PdfPageNumber = params['PdfPageNumber']
        end
      end

      # SealOCR返回参数结构体
      class SealOCRResponse < TencentCloud::Common::AbstractModel
        # @param SealBody: 印章内容
        # @type SealBody: String
        # @param Location: 印章坐标
        # @type Location: :class:`Tencentcloud::Ocr.v20181119.models.Rect`
        # @param OtherTexts: 其它文本内容
        # @type OtherTexts: Array
        # @param SealInfos: 全部印章信息
        # @type SealInfos: Array
        # @param SealShape: 印章类型，表示为：
        # 圆形印章：0
        # 椭圆形印章：1
        # 方形印章：2
        # 菱形印章：3
        # 三角形印章：4
        # @type SealShape: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SealBody, :Location, :OtherTexts, :SealInfos, :SealShape, :RequestId

        def initialize(sealbody=nil, location=nil, othertexts=nil, sealinfos=nil, sealshape=nil, requestid=nil)
          @SealBody = sealbody
          @Location = location
          @OtherTexts = othertexts
          @SealInfos = sealinfos
          @SealShape = sealshape
          @RequestId = requestid
        end

        def deserialize(params)
          @SealBody = params['SealBody']
          unless params['Location'].nil?
            @Location = Rect.new
            @Location.deserialize(params['Location'])
          end
          @OtherTexts = params['OtherTexts']
          unless params['SealInfos'].nil?
            @SealInfos = []
            params['SealInfos'].each do |i|
              sealinfo_tmp = SealInfo.new
              sealinfo_tmp.deserialize(i)
              @SealInfos << sealinfo_tmp
            end
          end
          @SealShape = params['SealShape']
          @RequestId = params['RequestId']
        end
      end

      # 轮船票
      class ShippingInvoice < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param QRCodeMark: 是否存在二维码（1：有，0：无）
        # @type QRCodeMark: Integer
        # @param Code: 发票代码
        # @type Code: String
        # @param Number: 发票号码
        # @type Number: String
        # @param UserName: 姓名
        # @type UserName: String
        # @param Date: 日期
        # @type Date: String
        # @param Time: 时间
        # @type Time: String
        # @param StationGetOn: 出发车站
        # @type StationGetOn: String
        # @param StationGetOff: 到达车站
        # @type StationGetOff: String
        # @param Total: 票价
        # @type Total: String
        # @param Kind: 发票消费类型
        # @type Kind: String
        # @param Province: 省
        # @type Province: String
        # @param City: 市
        # @type City: String
        # @param CurrencyCode: 币种
        # @type CurrencyCode: String

        attr_accessor :Title, :QRCodeMark, :Code, :Number, :UserName, :Date, :Time, :StationGetOn, :StationGetOff, :Total, :Kind, :Province, :City, :CurrencyCode

        def initialize(title=nil, qrcodemark=nil, code=nil, number=nil, username=nil, date=nil, time=nil, stationgeton=nil, stationgetoff=nil, total=nil, kind=nil, province=nil, city=nil, currencycode=nil)
          @Title = title
          @QRCodeMark = qrcodemark
          @Code = code
          @Number = number
          @UserName = username
          @Date = date
          @Time = time
          @StationGetOn = stationgeton
          @StationGetOff = stationgetoff
          @Total = total
          @Kind = kind
          @Province = province
          @City = city
          @CurrencyCode = currencycode
        end

        def deserialize(params)
          @Title = params['Title']
          @QRCodeMark = params['QRCodeMark']
          @Code = params['Code']
          @Number = params['Number']
          @UserName = params['UserName']
          @Date = params['Date']
          @Time = params['Time']
          @StationGetOn = params['StationGetOn']
          @StationGetOff = params['StationGetOff']
          @Total = params['Total']
          @Kind = params['Kind']
          @Province = params['Province']
          @City = params['City']
          @CurrencyCode = params['CurrencyCode']
        end
      end

      # 购物小票
      class ShoppingReceipt < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Content: 识别出的字段名称(关键字)
        # @type Content: Array

        attr_accessor :Title, :Content

        def initialize(title=nil, content=nil)
          @Title = title
          @Content = content
        end

        def deserialize(params)
          @Title = params['Title']
          unless params['Content'].nil?
            @Content = []
            params['Content'].each do |i|
              otherinvoiceitem_tmp = OtherInvoiceItem.new
              otherinvoiceitem_tmp.deserialize(i)
              @Content << otherinvoiceitem_tmp
            end
          end
        end
      end

      # 混贴票据中单张发票的内容
      class SingleInvoiceInfo < TencentCloud::Common::AbstractModel
        # @param Name: 识别出的字段名称
        # @type Name: String
        # @param Value: 识别出的字段名称对应的值，也就是字段name对应的字符串结果。
        # @type Value: String
        # @param Row: 字段属于第几行，用于相同字段的排版，如发票明细表格项目，普通字段使用默认值为-1，表示无列排版。
        # @type Row: Integer

        attr_accessor :Name, :Value, :Row

        def initialize(name=nil, value=nil, row=nil)
          @Name = name
          @Value = value
          @Row = row
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
          @Row = params['Row']
        end
      end

      # 混贴票据中单张发票的内容
      class SingleInvoiceItem < TencentCloud::Common::AbstractModel
        # @param VatSpecialInvoice: 增值税专用发票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VatSpecialInvoice: :class:`Tencentcloud::Ocr.v20181119.models.VatInvoiceInfo`
        # @param VatCommonInvoice: 增值税普通发票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VatCommonInvoice: :class:`Tencentcloud::Ocr.v20181119.models.VatInvoiceInfo`
        # @param VatElectronicCommonInvoice: 增值税电子普通发票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VatElectronicCommonInvoice: :class:`Tencentcloud::Ocr.v20181119.models.VatInvoiceInfo`
        # @param VatElectronicSpecialInvoice: 增值税电子专用发票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VatElectronicSpecialInvoice: :class:`Tencentcloud::Ocr.v20181119.models.VatInvoiceInfo`
        # @param VatElectronicInvoiceBlockchain: 区块链电子发票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VatElectronicInvoiceBlockchain: :class:`Tencentcloud::Ocr.v20181119.models.VatInvoiceInfo`
        # @param VatElectronicInvoiceToll: 增值税电子普通发票(通行费)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VatElectronicInvoiceToll: :class:`Tencentcloud::Ocr.v20181119.models.VatInvoiceInfo`
        # @param VatElectronicSpecialInvoiceFull: 电子发票(专用发票)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VatElectronicSpecialInvoiceFull: :class:`Tencentcloud::Ocr.v20181119.models.VatElectronicInfo`
        # @param VatElectronicInvoiceFull: 电子发票(普通发票)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VatElectronicInvoiceFull: :class:`Tencentcloud::Ocr.v20181119.models.VatElectronicInfo`
        # @param MachinePrintedInvoice: 通用机打发票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MachinePrintedInvoice: :class:`Tencentcloud::Ocr.v20181119.models.MachinePrintedInvoice`
        # @param BusInvoice: 汽车票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BusInvoice: :class:`Tencentcloud::Ocr.v20181119.models.BusInvoice`
        # @param ShippingInvoice: 轮船票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ShippingInvoice: :class:`Tencentcloud::Ocr.v20181119.models.ShippingInvoice`
        # @param TollInvoice: 过路过桥费发票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TollInvoice: :class:`Tencentcloud::Ocr.v20181119.models.TollInvoice`
        # @param OtherInvoice: 其他发票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OtherInvoice: :class:`Tencentcloud::Ocr.v20181119.models.OtherInvoice`
        # @param MotorVehicleSaleInvoice: 机动车销售统一发票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MotorVehicleSaleInvoice: :class:`Tencentcloud::Ocr.v20181119.models.MotorVehicleSaleInvoice`
        # @param UsedCarPurchaseInvoice: 二手车销售统一发票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UsedCarPurchaseInvoice: :class:`Tencentcloud::Ocr.v20181119.models.UsedCarPurchaseInvoice`
        # @param VatInvoiceRoll: 增值税普通发票(卷票)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VatInvoiceRoll: :class:`Tencentcloud::Ocr.v20181119.models.VatInvoiceRoll`
        # @param TaxiTicket: 出租车发票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaxiTicket: :class:`Tencentcloud::Ocr.v20181119.models.TaxiTicket`
        # @param QuotaInvoice: 定额发票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QuotaInvoice: :class:`Tencentcloud::Ocr.v20181119.models.QuotaInvoice`
        # @param AirTransport: 机票行程单
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AirTransport: :class:`Tencentcloud::Ocr.v20181119.models.AirTransport`
        # @param NonTaxIncomeGeneralBill: 非税收入通用票据
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NonTaxIncomeGeneralBill: :class:`Tencentcloud::Ocr.v20181119.models.NonTaxIncomeBill`
        # @param NonTaxIncomeElectronicBill: 非税收入一般缴款书(电子)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NonTaxIncomeElectronicBill: :class:`Tencentcloud::Ocr.v20181119.models.NonTaxIncomeBill`
        # @param TrainTicket: 火车票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrainTicket: :class:`Tencentcloud::Ocr.v20181119.models.TrainTicket`
        # @param MedicalOutpatientInvoice: 医疗门诊收费票据（电子）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MedicalOutpatientInvoice: :class:`Tencentcloud::Ocr.v20181119.models.MedicalInvoice`
        # @param MedicalHospitalizedInvoice: 医疗住院收费票据（电子）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MedicalHospitalizedInvoice: :class:`Tencentcloud::Ocr.v20181119.models.MedicalInvoice`
        # @param VatSalesList: 增值税销货清单
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VatSalesList: :class:`Tencentcloud::Ocr.v20181119.models.VatInvoiceInfo`
        # @param ElectronicTrainTicketFull: 电子发票（火车票）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ElectronicTrainTicketFull: :class:`Tencentcloud::Ocr.v20181119.models.ElectronicTrainTicketFull`
        # @param ElectronicFlightTicketFull: 电子发票（机票行程单）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ElectronicFlightTicketFull: :class:`Tencentcloud::Ocr.v20181119.models.ElectronicFlightTicketFull`
        # @param TaxPayment: 完税凭证
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaxPayment: :class:`Tencentcloud::Ocr.v20181119.models.TaxPayment`
        # @param CustomsPaymentReceipt: 海关缴款
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomsPaymentReceipt: :class:`Tencentcloud::Ocr.v20181119.models.CustomsPaymentReceipt`
        # @param BankSlip: 银行回单
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BankSlip: :class:`Tencentcloud::Ocr.v20181119.models.BankSlip`
        # @param OnlineTaxiItinerary: 网约车行程单
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OnlineTaxiItinerary: :class:`Tencentcloud::Ocr.v20181119.models.OnlineTaxiItinerary`
        # @param CustomsDeclaration: 海关进/出口货物报关单
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomsDeclaration: :class:`Tencentcloud::Ocr.v20181119.models.CustomsDeclaration`
        # @param OverseasInvoice: 海外发票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OverseasInvoice: :class:`Tencentcloud::Ocr.v20181119.models.OverseasInvoice`
        # @param ShoppingReceipt: 购物小票
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ShoppingReceipt: :class:`Tencentcloud::Ocr.v20181119.models.ShoppingReceipt`
        # @param SaleInventory: 销货清单
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SaleInventory: :class:`Tencentcloud::Ocr.v20181119.models.SaleInventory`
        # @param MotorVehicleSaleInvoiceElectronic: 机动车销售统一发票（电子）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MotorVehicleSaleInvoiceElectronic: :class:`Tencentcloud::Ocr.v20181119.models.MotorVehicleSaleInvoice`
        # @param UsedCarPurchaseInvoiceElectronic: 二手车销售统一发票（电子）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UsedCarPurchaseInvoiceElectronic: :class:`Tencentcloud::Ocr.v20181119.models.UsedCarPurchaseInvoice`
        # @param ElectronicTollSummary: 通行费电子票据汇总单
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ElectronicTollSummary: :class:`Tencentcloud::Ocr.v20181119.models.ElectronicTollSummary`

        attr_accessor :VatSpecialInvoice, :VatCommonInvoice, :VatElectronicCommonInvoice, :VatElectronicSpecialInvoice, :VatElectronicInvoiceBlockchain, :VatElectronicInvoiceToll, :VatElectronicSpecialInvoiceFull, :VatElectronicInvoiceFull, :MachinePrintedInvoice, :BusInvoice, :ShippingInvoice, :TollInvoice, :OtherInvoice, :MotorVehicleSaleInvoice, :UsedCarPurchaseInvoice, :VatInvoiceRoll, :TaxiTicket, :QuotaInvoice, :AirTransport, :NonTaxIncomeGeneralBill, :NonTaxIncomeElectronicBill, :TrainTicket, :MedicalOutpatientInvoice, :MedicalHospitalizedInvoice, :VatSalesList, :ElectronicTrainTicketFull, :ElectronicFlightTicketFull, :TaxPayment, :CustomsPaymentReceipt, :BankSlip, :OnlineTaxiItinerary, :CustomsDeclaration, :OverseasInvoice, :ShoppingReceipt, :SaleInventory, :MotorVehicleSaleInvoiceElectronic, :UsedCarPurchaseInvoiceElectronic, :ElectronicTollSummary

        def initialize(vatspecialinvoice=nil, vatcommoninvoice=nil, vatelectroniccommoninvoice=nil, vatelectronicspecialinvoice=nil, vatelectronicinvoiceblockchain=nil, vatelectronicinvoicetoll=nil, vatelectronicspecialinvoicefull=nil, vatelectronicinvoicefull=nil, machineprintedinvoice=nil, businvoice=nil, shippinginvoice=nil, tollinvoice=nil, otherinvoice=nil, motorvehiclesaleinvoice=nil, usedcarpurchaseinvoice=nil, vatinvoiceroll=nil, taxiticket=nil, quotainvoice=nil, airtransport=nil, nontaxincomegeneralbill=nil, nontaxincomeelectronicbill=nil, trainticket=nil, medicaloutpatientinvoice=nil, medicalhospitalizedinvoice=nil, vatsaleslist=nil, electronictrainticketfull=nil, electronicflightticketfull=nil, taxpayment=nil, customspaymentreceipt=nil, bankslip=nil, onlinetaxiitinerary=nil, customsdeclaration=nil, overseasinvoice=nil, shoppingreceipt=nil, saleinventory=nil, motorvehiclesaleinvoiceelectronic=nil, usedcarpurchaseinvoiceelectronic=nil, electronictollsummary=nil)
          @VatSpecialInvoice = vatspecialinvoice
          @VatCommonInvoice = vatcommoninvoice
          @VatElectronicCommonInvoice = vatelectroniccommoninvoice
          @VatElectronicSpecialInvoice = vatelectronicspecialinvoice
          @VatElectronicInvoiceBlockchain = vatelectronicinvoiceblockchain
          @VatElectronicInvoiceToll = vatelectronicinvoicetoll
          @VatElectronicSpecialInvoiceFull = vatelectronicspecialinvoicefull
          @VatElectronicInvoiceFull = vatelectronicinvoicefull
          @MachinePrintedInvoice = machineprintedinvoice
          @BusInvoice = businvoice
          @ShippingInvoice = shippinginvoice
          @TollInvoice = tollinvoice
          @OtherInvoice = otherinvoice
          @MotorVehicleSaleInvoice = motorvehiclesaleinvoice
          @UsedCarPurchaseInvoice = usedcarpurchaseinvoice
          @VatInvoiceRoll = vatinvoiceroll
          @TaxiTicket = taxiticket
          @QuotaInvoice = quotainvoice
          @AirTransport = airtransport
          @NonTaxIncomeGeneralBill = nontaxincomegeneralbill
          @NonTaxIncomeElectronicBill = nontaxincomeelectronicbill
          @TrainTicket = trainticket
          @MedicalOutpatientInvoice = medicaloutpatientinvoice
          @MedicalHospitalizedInvoice = medicalhospitalizedinvoice
          @VatSalesList = vatsaleslist
          @ElectronicTrainTicketFull = electronictrainticketfull
          @ElectronicFlightTicketFull = electronicflightticketfull
          @TaxPayment = taxpayment
          @CustomsPaymentReceipt = customspaymentreceipt
          @BankSlip = bankslip
          @OnlineTaxiItinerary = onlinetaxiitinerary
          @CustomsDeclaration = customsdeclaration
          @OverseasInvoice = overseasinvoice
          @ShoppingReceipt = shoppingreceipt
          @SaleInventory = saleinventory
          @MotorVehicleSaleInvoiceElectronic = motorvehiclesaleinvoiceelectronic
          @UsedCarPurchaseInvoiceElectronic = usedcarpurchaseinvoiceelectronic
          @ElectronicTollSummary = electronictollsummary
        end

        def deserialize(params)
          unless params['VatSpecialInvoice'].nil?
            @VatSpecialInvoice = VatInvoiceInfo.new
            @VatSpecialInvoice.deserialize(params['VatSpecialInvoice'])
          end
          unless params['VatCommonInvoice'].nil?
            @VatCommonInvoice = VatInvoiceInfo.new
            @VatCommonInvoice.deserialize(params['VatCommonInvoice'])
          end
          unless params['VatElectronicCommonInvoice'].nil?
            @VatElectronicCommonInvoice = VatInvoiceInfo.new
            @VatElectronicCommonInvoice.deserialize(params['VatElectronicCommonInvoice'])
          end
          unless params['VatElectronicSpecialInvoice'].nil?
            @VatElectronicSpecialInvoice = VatInvoiceInfo.new
            @VatElectronicSpecialInvoice.deserialize(params['VatElectronicSpecialInvoice'])
          end
          unless params['VatElectronicInvoiceBlockchain'].nil?
            @VatElectronicInvoiceBlockchain = VatInvoiceInfo.new
            @VatElectronicInvoiceBlockchain.deserialize(params['VatElectronicInvoiceBlockchain'])
          end
          unless params['VatElectronicInvoiceToll'].nil?
            @VatElectronicInvoiceToll = VatInvoiceInfo.new
            @VatElectronicInvoiceToll.deserialize(params['VatElectronicInvoiceToll'])
          end
          unless params['VatElectronicSpecialInvoiceFull'].nil?
            @VatElectronicSpecialInvoiceFull = VatElectronicInfo.new
            @VatElectronicSpecialInvoiceFull.deserialize(params['VatElectronicSpecialInvoiceFull'])
          end
          unless params['VatElectronicInvoiceFull'].nil?
            @VatElectronicInvoiceFull = VatElectronicInfo.new
            @VatElectronicInvoiceFull.deserialize(params['VatElectronicInvoiceFull'])
          end
          unless params['MachinePrintedInvoice'].nil?
            @MachinePrintedInvoice = MachinePrintedInvoice.new
            @MachinePrintedInvoice.deserialize(params['MachinePrintedInvoice'])
          end
          unless params['BusInvoice'].nil?
            @BusInvoice = BusInvoice.new
            @BusInvoice.deserialize(params['BusInvoice'])
          end
          unless params['ShippingInvoice'].nil?
            @ShippingInvoice = ShippingInvoice.new
            @ShippingInvoice.deserialize(params['ShippingInvoice'])
          end
          unless params['TollInvoice'].nil?
            @TollInvoice = TollInvoice.new
            @TollInvoice.deserialize(params['TollInvoice'])
          end
          unless params['OtherInvoice'].nil?
            @OtherInvoice = OtherInvoice.new
            @OtherInvoice.deserialize(params['OtherInvoice'])
          end
          unless params['MotorVehicleSaleInvoice'].nil?
            @MotorVehicleSaleInvoice = MotorVehicleSaleInvoice.new
            @MotorVehicleSaleInvoice.deserialize(params['MotorVehicleSaleInvoice'])
          end
          unless params['UsedCarPurchaseInvoice'].nil?
            @UsedCarPurchaseInvoice = UsedCarPurchaseInvoice.new
            @UsedCarPurchaseInvoice.deserialize(params['UsedCarPurchaseInvoice'])
          end
          unless params['VatInvoiceRoll'].nil?
            @VatInvoiceRoll = VatInvoiceRoll.new
            @VatInvoiceRoll.deserialize(params['VatInvoiceRoll'])
          end
          unless params['TaxiTicket'].nil?
            @TaxiTicket = TaxiTicket.new
            @TaxiTicket.deserialize(params['TaxiTicket'])
          end
          unless params['QuotaInvoice'].nil?
            @QuotaInvoice = QuotaInvoice.new
            @QuotaInvoice.deserialize(params['QuotaInvoice'])
          end
          unless params['AirTransport'].nil?
            @AirTransport = AirTransport.new
            @AirTransport.deserialize(params['AirTransport'])
          end
          unless params['NonTaxIncomeGeneralBill'].nil?
            @NonTaxIncomeGeneralBill = NonTaxIncomeBill.new
            @NonTaxIncomeGeneralBill.deserialize(params['NonTaxIncomeGeneralBill'])
          end
          unless params['NonTaxIncomeElectronicBill'].nil?
            @NonTaxIncomeElectronicBill = NonTaxIncomeBill.new
            @NonTaxIncomeElectronicBill.deserialize(params['NonTaxIncomeElectronicBill'])
          end
          unless params['TrainTicket'].nil?
            @TrainTicket = TrainTicket.new
            @TrainTicket.deserialize(params['TrainTicket'])
          end
          unless params['MedicalOutpatientInvoice'].nil?
            @MedicalOutpatientInvoice = MedicalInvoice.new
            @MedicalOutpatientInvoice.deserialize(params['MedicalOutpatientInvoice'])
          end
          unless params['MedicalHospitalizedInvoice'].nil?
            @MedicalHospitalizedInvoice = MedicalInvoice.new
            @MedicalHospitalizedInvoice.deserialize(params['MedicalHospitalizedInvoice'])
          end
          unless params['VatSalesList'].nil?
            @VatSalesList = VatInvoiceInfo.new
            @VatSalesList.deserialize(params['VatSalesList'])
          end
          unless params['ElectronicTrainTicketFull'].nil?
            @ElectronicTrainTicketFull = ElectronicTrainTicketFull.new
            @ElectronicTrainTicketFull.deserialize(params['ElectronicTrainTicketFull'])
          end
          unless params['ElectronicFlightTicketFull'].nil?
            @ElectronicFlightTicketFull = ElectronicFlightTicketFull.new
            @ElectronicFlightTicketFull.deserialize(params['ElectronicFlightTicketFull'])
          end
          unless params['TaxPayment'].nil?
            @TaxPayment = TaxPayment.new
            @TaxPayment.deserialize(params['TaxPayment'])
          end
          unless params['CustomsPaymentReceipt'].nil?
            @CustomsPaymentReceipt = CustomsPaymentReceipt.new
            @CustomsPaymentReceipt.deserialize(params['CustomsPaymentReceipt'])
          end
          unless params['BankSlip'].nil?
            @BankSlip = BankSlip.new
            @BankSlip.deserialize(params['BankSlip'])
          end
          unless params['OnlineTaxiItinerary'].nil?
            @OnlineTaxiItinerary = OnlineTaxiItinerary.new
            @OnlineTaxiItinerary.deserialize(params['OnlineTaxiItinerary'])
          end
          unless params['CustomsDeclaration'].nil?
            @CustomsDeclaration = CustomsDeclaration.new
            @CustomsDeclaration.deserialize(params['CustomsDeclaration'])
          end
          unless params['OverseasInvoice'].nil?
            @OverseasInvoice = OverseasInvoice.new
            @OverseasInvoice.deserialize(params['OverseasInvoice'])
          end
          unless params['ShoppingReceipt'].nil?
            @ShoppingReceipt = ShoppingReceipt.new
            @ShoppingReceipt.deserialize(params['ShoppingReceipt'])
          end
          unless params['SaleInventory'].nil?
            @SaleInventory = SaleInventory.new
            @SaleInventory.deserialize(params['SaleInventory'])
          end
          unless params['MotorVehicleSaleInvoiceElectronic'].nil?
            @MotorVehicleSaleInvoiceElectronic = MotorVehicleSaleInvoice.new
            @MotorVehicleSaleInvoiceElectronic.deserialize(params['MotorVehicleSaleInvoiceElectronic'])
          end
          unless params['UsedCarPurchaseInvoiceElectronic'].nil?
            @UsedCarPurchaseInvoiceElectronic = UsedCarPurchaseInvoice.new
            @UsedCarPurchaseInvoiceElectronic.deserialize(params['UsedCarPurchaseInvoiceElectronic'])
          end
          unless params['ElectronicTollSummary'].nil?
            @ElectronicTollSummary = ElectronicTollSummary.new
            @ElectronicTollSummary.deserialize(params['ElectronicTollSummary'])
          end
        end
      end

      # SmartStructuralOCR请求参数结构体
      class SmartStructuralOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageUrl: 图片的 Url 地址。
        # 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。
        # 支持的图片大小：所下载图片经 Base64 编码后不超过 7M。图片下载时间不超过 3 秒。
        # 图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。
        # 非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param ImageBase64: 图片的 Base64 值。
        # 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。
        # 支持的图片大小：所下载图片经Base64编码后不超过 7M。图片下载时间不超过 3 秒。
        # 图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ItemNames: 自定义结构化功能需返回的字段名称，例：
        # 若客户只想返回姓名、性别两个字段的识别结果，则输入
        # ItemNames=["姓名","性别"]
        # @type ItemNames: Array
        # @param IsPdf: 是否开启PDF识别，默认值为false，开启后可同时支持图片和PDF的识别。
        # @type IsPdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer
        # @param ReturnFullText: 是否开启全文字段识别，默认值为false，开启后可返回全文字段识别结果。
        # @type ReturnFullText: Boolean

        attr_accessor :ImageUrl, :ImageBase64, :ItemNames, :IsPdf, :PdfPageNumber, :ReturnFullText

        def initialize(imageurl=nil, imagebase64=nil, itemnames=nil, ispdf=nil, pdfpagenumber=nil, returnfulltext=nil)
          @ImageUrl = imageurl
          @ImageBase64 = imagebase64
          @ItemNames = itemnames
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
          @ReturnFullText = returnfulltext
        end

        def deserialize(params)
          @ImageUrl = params['ImageUrl']
          @ImageBase64 = params['ImageBase64']
          @ItemNames = params['ItemNames']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
          @ReturnFullText = params['ReturnFullText']
        end
      end

      # SmartStructuralOCR返回参数结构体
      class SmartStructuralOCRResponse < TencentCloud::Common::AbstractModel
        # @param Angle: 图片旋转角度(角度制)，文本的水平方向
        # 为 0；顺时针为正，逆时针为负
        # @type Angle: Float
        # @param StructuralItems: 识别信息
        # @type StructuralItems: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Angle, :StructuralItems, :RequestId

        def initialize(angle=nil, structuralitems=nil, requestid=nil)
          @Angle = angle
          @StructuralItems = structuralitems
          @RequestId = requestid
        end

        def deserialize(params)
          @Angle = params['Angle']
          unless params['StructuralItems'].nil?
            @StructuralItems = []
            params['StructuralItems'].each do |i|
              structuralitem_tmp = StructuralItem.new
              structuralitem_tmp.deserialize(i)
              @StructuralItems << structuralitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 门头照识别结果
      class StoreInfo < TencentCloud::Common::AbstractModel
        # @param Name: 识别出的字段名称(关键字)，如商店名称
        # @type Name: String
        # @param Value: 识别出的字段名称对应的值，也就是字段Name对应的字符串结果。
        # @type Value: String
        # @param Rect: 文本行在旋转纠正之后的图像中的像素坐标
        # @type Rect: :class:`Tencentcloud::Ocr.v20181119.models.Rect`

        attr_accessor :Name, :Value, :Rect

        def initialize(name=nil, value=nil, rect=nil)
          @Name = name
          @Value = value
          @Rect = rect
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
          unless params['Rect'].nil?
            @Rect = Rect.new
            @Rect.deserialize(params['Rect'])
          end
        end
      end

      # 文档智能识别
      class StructuralItem < TencentCloud::Common::AbstractModel
        # @param Name: 识别出的字段名称(关键字)。
        # @type Name: String
        # @param Value: 识别出的字段名称对应的值。
        # @type Value: String
        # @param Confidence: 置信度 0 ~100。
        # @type Confidence: Integer
        # @param ItemCoord: 文本行在旋转纠正之后的图像中的像素
        # 坐标。
        # @type ItemCoord: :class:`Tencentcloud::Ocr.v20181119.models.ItemCoord`
        # @param Row: 字段所在行号，下标从0开始，非行字段或未能识别行号的该值返回-1。
        # @type Row: Integer

        attr_accessor :Name, :Value, :Confidence, :ItemCoord, :Row

        def initialize(name=nil, value=nil, confidence=nil, itemcoord=nil, row=nil)
          @Name = name
          @Value = value
          @Confidence = confidence
          @ItemCoord = itemcoord
          @Row = row
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
          @Confidence = params['Confidence']
          unless params['ItemCoord'].nil?
            @ItemCoord = ItemCoord.new
            @ItemCoord.deserialize(params['ItemCoord'])
          end
          @Row = params['Row']
        end
      end

      # 用于分层展示抽取出的信息
      class SubItemGroup < TencentCloud::Common::AbstractModel
        # @param Groups: <p>子结构嵌套FieldsInfo结构</p>
        # @type Groups: Array

        attr_accessor :Groups

        def initialize(groups=nil)
          @Groups = groups
        end

        def deserialize(params)
          unless params['Groups'].nil?
            @Groups = []
            params['Groups'].each do |i|
              fieldsinfo_tmp = FieldsInfo.new
              fieldsinfo_tmp.deserialize(i)
              @Groups << fieldsinfo_tmp
            end
          end
        end
      end

      # SubmitExtractDocAgentJob请求参数结构体
      class SubmitExtractDocAgentJobRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片/PDF的 Base64 值。要求Base64不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片/PDF的 Url 地址。要求图片经Base64编码后不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String
        # @param PdfPageNumber: <p>需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为前5页。</p>
        # @type PdfPageNumber: Integer
        # @param ItemNames: <p>自定义抽取需要的字段名称、字段类型、字段提示词。</p>
        # @type ItemNames: Array
        # @param EnableCoord: <p>是否需要返回坐标，默认false。</p>
        # @type EnableCoord: Boolean
        # @param FileStartPageNumber: <p>起始页</p>
        # @type FileStartPageNumber: Integer
        # @param FileEndPageNumber: <p>结束页</p>
        # @type FileEndPageNumber: Integer
        # @param ModelConfig: <p>model_hunyuan:选择混元底座视觉大模型精调抽取任务  model_youtu：选择优图底座多模态大模型精调抽取任务</p>
        # @type ModelConfig: String
        # @param AgentType: <p>agent支持的类型枚举,不同类型输出结果不一样，默认为0</p><p>0:表示标准抽取Agent</p><p>1:表示合同协议分类+抽取+审核Agent</p>
        # @type AgentType: Integer
        # @param QuestionConfigMap: <p>输出配置扩展，当key对应为1表示开启配置开关。</p>
        # @type QuestionConfigMap: String

        attr_accessor :ImageBase64, :ImageUrl, :PdfPageNumber, :ItemNames, :EnableCoord, :FileStartPageNumber, :FileEndPageNumber, :ModelConfig, :AgentType, :QuestionConfigMap
        extend Gem::Deprecate
        deprecate :PdfPageNumber, :none, 2026, 12
        deprecate :PdfPageNumber=, :none, 2026, 12

        def initialize(imagebase64=nil, imageurl=nil, pdfpagenumber=nil, itemnames=nil, enablecoord=nil, filestartpagenumber=nil, fileendpagenumber=nil, modelconfig=nil, agenttype=nil, questionconfigmap=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @PdfPageNumber = pdfpagenumber
          @ItemNames = itemnames
          @EnableCoord = enablecoord
          @FileStartPageNumber = filestartpagenumber
          @FileEndPageNumber = fileendpagenumber
          @ModelConfig = modelconfig
          @AgentType = agenttype
          @QuestionConfigMap = questionconfigmap
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @PdfPageNumber = params['PdfPageNumber']
          unless params['ItemNames'].nil?
            @ItemNames = []
            params['ItemNames'].each do |i|
              itemnames_tmp = ItemNames.new
              itemnames_tmp.deserialize(i)
              @ItemNames << itemnames_tmp
            end
          end
          @EnableCoord = params['EnableCoord']
          @FileStartPageNumber = params['FileStartPageNumber']
          @FileEndPageNumber = params['FileEndPageNumber']
          @ModelConfig = params['ModelConfig']
          @AgentType = params['AgentType']
          @QuestionConfigMap = params['QuestionConfigMap']
        end
      end

      # SubmitExtractDocAgentJob返回参数结构体
      class SubmitExtractDocAgentJobResponse < TencentCloud::Common::AbstractModel
        # @param JobId: <p>任务唯一ID。由服务端生成。</p>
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

      # SubmitMarkEssayAgentJob请求参数结构体
      class SubmitMarkEssayAgentJobRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64List: <p>图片/PDF的 Base64 值。要求Base64不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。  示例值：/9j/4AAQSkZJRg.....s97n//2Q==</p>
        # @type ImageBase64List: Array
        # @param ImageUrlList: <p>图片/PDF的 Url 地址。要求图片url不超过100M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。  示例值：https://ocr-demo-1254418846.cos.ap-guangzhou.myqcloud.com/general/GeneralAccurateOCR/GeneralAccurateOCR1.jpg</p>
        # @type ImageUrlList: Array
        # @param PdfPageNumber: <p>需要识别的PDF页面的对应页码，仅支持PDF单页识别，默认值为1。 示例值：1</p>
        # @type PdfPageNumber: Integer
        # @param QuestionConfigMap: <p>批改信息输出配置，当key对应为1表示开启配置开关。  当key为StructureAndContent  value为1 表示SentenceSuggest返回篇章结构和内容信息，默认只返回词汇、语句</p>
        # @type QuestionConfigMap: String
        # @param AgentType: <p>agent支持的类型枚举,不同类型输出结果不一样，默认为0</p><p>0:表示中英文作文批改Agent</p><p>1:表示教辅试卷题库拆录Agent(支持拆录含解析与答案的教辅（解析、答案可与正文分置首尾，或与试题混排）、多页成套标准答案试卷及带有手写批注痕迹的试题)</p><p>2:表示教辅试卷题库拆录Agent(带坐标版)，在AgentType=1基础上支持返回每页图片、题目坐标、插图坐标、选择题选项拆分</p><p>3:表示答题卡批改Agent，urlList第1张默认为标准答案答题卡，第2到第n张为学生待批改答题卡，n最大50。批改返回每道题答案判断结果</p>
        # @type AgentType: Integer
        # @param PageRange: <p>需要识别的页码范围（目前只有AgentType=1支持），单次调用最多支持100页。  参数格式：1-10   示例值：1-2</p>
        # @type PageRange: String

        attr_accessor :ImageBase64List, :ImageUrlList, :PdfPageNumber, :QuestionConfigMap, :AgentType, :PageRange
        extend Gem::Deprecate
        deprecate :PdfPageNumber, :none, 2026, 12
        deprecate :PdfPageNumber=, :none, 2026, 12

        def initialize(imagebase64list=nil, imageurllist=nil, pdfpagenumber=nil, questionconfigmap=nil, agenttype=nil, pagerange=nil)
          @ImageBase64List = imagebase64list
          @ImageUrlList = imageurllist
          @PdfPageNumber = pdfpagenumber
          @QuestionConfigMap = questionconfigmap
          @AgentType = agenttype
          @PageRange = pagerange
        end

        def deserialize(params)
          @ImageBase64List = params['ImageBase64List']
          @ImageUrlList = params['ImageUrlList']
          @PdfPageNumber = params['PdfPageNumber']
          @QuestionConfigMap = params['QuestionConfigMap']
          @AgentType = params['AgentType']
          @PageRange = params['PageRange']
        end
      end

      # SubmitMarkEssayAgentJob返回参数结构体
      class SubmitMarkEssayAgentJobResponse < TencentCloud::Common::AbstractModel
        # @param JobIds: <p>任务唯一ID。由服务端生成。 示例值：1334797167793684480</p>
        # @type JobIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :JobIds, :RequestId

        def initialize(jobids=nil, requestid=nil)
          @JobIds = jobids
          @RequestId = requestid
        end

        def deserialize(params)
          @JobIds = params['JobIds']
          @RequestId = params['RequestId']
        end
      end

      # SubmitMultimodalDocParseJob请求参数结构体
      class SubmitMultimodalDocParseJobRequest < TencentCloud::Common::AbstractModel
        # @param FileType: <p>支持解析的文件类型。取值：</p><ul><li>1：PDF 文档</li><li>2：Word 文档（.doc/.docx）</li><li>3：PPT 演示文稿（.ppt/.pptx）</li><li>4：Excel 表格（.xls/.xlsx）</li><li>5：Markdown 文档（.md）</li><li>6：纯文本文件（.txt）</li><li>7：图片文件（.png/.jpg/.jpeg 等）</li><li>8：WPS 文档<br>支持的文件大小：PDF/WORD/PPT 支持 500M 且 300 页。</li></ul>
        # @type FileType: Integer
        # @param FileUrl: <p>文件的 Url 地址，支持 FileType 参数对应的文件格式及大小。文件下载时间不超过 30 秒。文件存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议文件存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type FileUrl: String
        # @param FileBase64: <p>文件的 Base64 值。支持 FileType 参数对应的文件格式，支持的文件大小不超过 8M。文件下载时间不超过 30 秒。<br>文件的 FileUrl、FileBase64 必须提供一个，如果都提供，只使用 FileUrl。</p>
        # @type FileBase64: String
        # @param ResultType: <p>输出格式。<br>1：json格式<br>2：markdown格式<br>3：xml格式<br>9：json+markdown+xml格式</p>
        # @type ResultType: Integer
        # @param EnableSubImg: <p>是否支持子图解析。仅输入格式为 Markdown 时生效，且子图需使用 Markdown 图片语法传入。</p><p></p><p>默认值：false</p>
        # @type EnableSubImg: Boolean
        # @param FileStartPageNumber: <p>文档的起始页码。用来指定识别的起始页码，识别的页码包含当前值，不填时默认从文档第一页开始解析。本参数与 FileEndPageNumber 可分开填写，也可只填其中一个。</p>
        # @type FileStartPageNumber: Integer
        # @param FileEndPageNumber: <p>文档的结束页码。用来指定识别的结束页码，识别的页码包含当前值，不填时默认解析到文档最后一页。本参数与 FileStartPageNumber 可分开填写，也可只填其中一个。</p>
        # @type FileEndPageNumber: Integer
        # @param TaskType: <p>任务类型，默认为 0。取值：</p><ul><li>0：默认</li><li>1：Free OCR</li><li>2：OCR</li><li>3：表格识别</li><li>4：代码识别</li></ul>
        # @type TaskType: Integer
        # @param EnableTableCellCoord: <p>是否输出单元格坐标。开启后，耗时会稍有增加。<br>默认值：false</p>
        # @type EnableTableCellCoord: Boolean
        # @param MarkdownImageResponseType: <p>Markdown文件中图片返回的形式。仅当ResultType=2或9时生效。</p><ul><li>0:markdown中图片以链接+文本内容返回。</li><li>1:markdown中图片以链接形式返回。</li><li>2:markdown中图片以图片中提取的文本内容返回。</li></ul><p>默认值：0</p>
        # @type MarkdownImageResponseType: Integer

        attr_accessor :FileType, :FileUrl, :FileBase64, :ResultType, :EnableSubImg, :FileStartPageNumber, :FileEndPageNumber, :TaskType, :EnableTableCellCoord, :MarkdownImageResponseType

        def initialize(filetype=nil, fileurl=nil, filebase64=nil, resulttype=nil, enablesubimg=nil, filestartpagenumber=nil, fileendpagenumber=nil, tasktype=nil, enabletablecellcoord=nil, markdownimageresponsetype=nil)
          @FileType = filetype
          @FileUrl = fileurl
          @FileBase64 = filebase64
          @ResultType = resulttype
          @EnableSubImg = enablesubimg
          @FileStartPageNumber = filestartpagenumber
          @FileEndPageNumber = fileendpagenumber
          @TaskType = tasktype
          @EnableTableCellCoord = enabletablecellcoord
          @MarkdownImageResponseType = markdownimageresponsetype
        end

        def deserialize(params)
          @FileType = params['FileType']
          @FileUrl = params['FileUrl']
          @FileBase64 = params['FileBase64']
          @ResultType = params['ResultType']
          @EnableSubImg = params['EnableSubImg']
          @FileStartPageNumber = params['FileStartPageNumber']
          @FileEndPageNumber = params['FileEndPageNumber']
          @TaskType = params['TaskType']
          @EnableTableCellCoord = params['EnableTableCellCoord']
          @MarkdownImageResponseType = params['MarkdownImageResponseType']
        end
      end

      # SubmitMultimodalDocParseJob返回参数结构体
      class SubmitMultimodalDocParseJobResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务唯一 ID。30天内可以通过DescribeMultimodalDocParseJob接口查询TaskId对应的处理结果。</p>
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

      # SubmitQuestionMarkAgentJob请求参数结构体
      class SubmitQuestionMarkAgentJobRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: <p>图片/PDF的 Base64 值。要求Base64不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p>
        # @type ImageBase64: String
        # @param ImageUrl: <p>图片/PDF的 Url 地址。要求图片经Base64编码后不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p>
        # @type ImageUrl: String
        # @param PdfPageNumber: <p>不传则默认识别整个PDF，如果识别单页则输入指定页码</p>
        # @type PdfPageNumber: Integer
        # @param BoolSingleQuestion: <p>表示整张试卷批改需要先切题，默认为false</p>
        # @type BoolSingleQuestion: Boolean
        # @param EnableDeepThink: <p>默认false 表示关闭深度思考  true 表示打开深度思考，更深层次推理分析，速度更慢</p>
        # @type EnableDeepThink: Boolean
        # @param QuestionConfigMap: <p>题目信息输出配置（默认快速模式只输出题目外层题目边框坐标、批改答案、手写答案坐标、答案分析、正确答案）</p><p>当key为QuickGradingEnabled value为false表示关闭快速模式（速度会变慢），新增输出手写作答、题干、插图坐标、知识点；<br>当key为StepCorrection value为true表示启用步骤级批改（速度会变慢）；<br>当key为PaperStudentInfo value为true表示需要返回单张试卷维度的个人信息（比如姓名、学号、班级信息）；</p><p><em>备注：可通过ModelType切换模型体验不同模型的<strong>快速模式</strong>，速度都是8s左右，效果各有优劣</em></p>
        # @type QuestionConfigMap: String
        # @param ReferenceAnswer: <p>【废弃字段】</p>
        # @type ReferenceAnswer: String
        # @param ImageBase64List: <p>批量base64图片入口，每个base64参考单独ImageBase64参数规则。</p><ol><li>当AssistMarkType为2时，用于提供题目相关的辅助批改图片信息.ImageBase64List.N/ImageUrlList.N来输入含正确解析试卷，最多1张</li><li>当AssistMarkType为0时，ImageBase64List.N/ImageUrlList.N图片会执行多图同时批改逻辑（解决单题跨页场景）</li></ol>
        # @type ImageBase64List: Array
        # @param ImageUrlList: <p>批量ImageUrl图片入口，每个ImageUrl参考单独ImageUrl参数规则。</p><ol><li>当AssistMarkType为2时，用于提供题目相关的辅助批改图片信息.ImageBase64List.N/ImageUrlList.N 来输入含正确解析试卷，最多1张</li><li>当AssistMarkType为1时，ImageBase64List.N/ImageUrlList.N图片会执行多图同时批改逻辑（解决单题跨页场景）</li></ol>
        # @type ImageUrlList: Array
        # @param AssistMarkType: <p>辅助批改类型，默认0</p><p>枚举值：</p><ul><li>0： 无辅助批改，直接模型批改</li><li>1： 单题文本辅助批改，配合AnswerAssistMap使用</li><li>2： 整页辅助批改，待批改试卷使用ImageUrl/ImageBase64，答案部分使用ImageBase64List.N/ImageUrlList.N</li><li>3： 答题卡批改模式。支持「答题卡 + 参考试卷（含答案/不含答案）」与「待批改试卷 + 标准答案试卷」多种组合。其中 ImageUrl / ImageBase64 传入参考试卷（支持多页），ImageBase64List.N / ImageUrlList.N 传入答题卡（最多 50 份，每份支持多页）。<strong>该模式当前仅支持按题计费，后续将支持按页计费（按答题卡与参考试卷总页数结算）</strong>。</li></ul>
        # @type AssistMarkType: Integer
        # @param AnswerAssistMap: <p>单题辅助批改文本内容列表，当AssistMarkType为1时生效，用于提供题目相关的辅助文本信息。</p><ol><li>当key为ReferenceAnswer，value可以输入单题的辅助答案文本。</li><li>当key为QuestionAuxStem，value可以输入单题的辅助题干。</li></ol>
        # @type AnswerAssistMap: String
        # @param EnableImageCrop: <p>是否开启切边、弯曲矫正、方向矫正，开启则批改之前先做图片前处理，图片url地址返回在查询接口的QuestionInfo-&gt; ReturnImageUrl中,默认为false不开启</p>
        # @type EnableImageCrop: Boolean
        # @param ModelType: <p>批改模型选择，默认：yuanbao_correction_model</p><p>枚举值：</p><ul><li>yuanbao_correction_model： 快速批改模型平均耗时8s。针对单题跨栏、多栏（≥2栏）排版及子题数超过 30 道的复杂算式场景，耗时约为快速批改模式的 2 倍+。</li><li>youtu_correction_model： 深度批改模型平均耗时12-30s。全场景支持，<strong>精度更高，并且支持题目级置信度返回</strong>。</li></ul>
        # @type ModelType: String

        attr_accessor :ImageBase64, :ImageUrl, :PdfPageNumber, :BoolSingleQuestion, :EnableDeepThink, :QuestionConfigMap, :ReferenceAnswer, :ImageBase64List, :ImageUrlList, :AssistMarkType, :AnswerAssistMap, :EnableImageCrop, :ModelType
        extend Gem::Deprecate
        deprecate :BoolSingleQuestion, :none, 2026, 12
        deprecate :BoolSingleQuestion=, :none, 2026, 12
        deprecate :EnableDeepThink, :none, 2026, 12
        deprecate :EnableDeepThink=, :none, 2026, 12
        deprecate :ReferenceAnswer, :none, 2026, 12
        deprecate :ReferenceAnswer=, :none, 2026, 12

        def initialize(imagebase64=nil, imageurl=nil, pdfpagenumber=nil, boolsinglequestion=nil, enabledeepthink=nil, questionconfigmap=nil, referenceanswer=nil, imagebase64list=nil, imageurllist=nil, assistmarktype=nil, answerassistmap=nil, enableimagecrop=nil, modeltype=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @PdfPageNumber = pdfpagenumber
          @BoolSingleQuestion = boolsinglequestion
          @EnableDeepThink = enabledeepthink
          @QuestionConfigMap = questionconfigmap
          @ReferenceAnswer = referenceanswer
          @ImageBase64List = imagebase64list
          @ImageUrlList = imageurllist
          @AssistMarkType = assistmarktype
          @AnswerAssistMap = answerassistmap
          @EnableImageCrop = enableimagecrop
          @ModelType = modeltype
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @PdfPageNumber = params['PdfPageNumber']
          @BoolSingleQuestion = params['BoolSingleQuestion']
          @EnableDeepThink = params['EnableDeepThink']
          @QuestionConfigMap = params['QuestionConfigMap']
          @ReferenceAnswer = params['ReferenceAnswer']
          @ImageBase64List = params['ImageBase64List']
          @ImageUrlList = params['ImageUrlList']
          @AssistMarkType = params['AssistMarkType']
          @AnswerAssistMap = params['AnswerAssistMap']
          @EnableImageCrop = params['EnableImageCrop']
          @ModelType = params['ModelType']
        end
      end

      # SubmitQuestionMarkAgentJob返回参数结构体
      class SubmitQuestionMarkAgentJobResponse < TencentCloud::Common::AbstractModel
        # @param JobId: <p>任务唯一ID。由服务端生成.</p>
        # @type JobId: String
        # @param QuestionInfo: <p>【废弃字段】</p>
        # @type QuestionInfo: Array
        # @param QuestionCount: <p>【废弃字段】</p>
        # @type QuestionCount: String
        # @param OriginalImageUrl: <p>【废弃字段】</p>
        # @type OriginalImageUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :JobId, :QuestionInfo, :QuestionCount, :OriginalImageUrl, :RequestId
        extend Gem::Deprecate
        deprecate :QuestionInfo, :none, 2026, 12
        deprecate :QuestionInfo=, :none, 2026, 12
        deprecate :QuestionCount, :none, 2026, 12
        deprecate :QuestionCount=, :none, 2026, 12
        deprecate :OriginalImageUrl, :none, 2026, 12
        deprecate :OriginalImageUrl=, :none, 2026, 12

        def initialize(jobid=nil, questioninfo=nil, questioncount=nil, originalimageurl=nil, requestid=nil)
          @JobId = jobid
          @QuestionInfo = questioninfo
          @QuestionCount = questioncount
          @OriginalImageUrl = originalimageurl
          @RequestId = requestid
        end

        def deserialize(params)
          @JobId = params['JobId']
          unless params['QuestionInfo'].nil?
            @QuestionInfo = []
            params['QuestionInfo'].each do |i|
              questioninfo_tmp = QuestionInfo.new
              questioninfo_tmp.deserialize(i)
              @QuestionInfo << questioninfo_tmp
            end
          end
          @QuestionCount = params['QuestionCount']
          @OriginalImageUrl = params['OriginalImageUrl']
          @RequestId = params['RequestId']
        end
      end

      # SubmitQuestionSplitJob请求参数结构体
      class SubmitQuestionSplitJobRequest < TencentCloud::Common::AbstractModel
        # @param ImageUrlList: <p>批量ImageUrl图片入口。要求Base64不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。</p><p>入参限制：要求pdf只能有一个url或base64</p>
        # @type ImageUrlList: Array
        # @param ImageBase64List: <p>批量base64图片入口。要求图片经Base64编码后不超过10M，分辨率建议600*800以上，支持PNG、JPG、JPEG、BMP、PDF格式。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。</p><p>入参限制：要求pdf只能有一个url或base64</p>
        # @type ImageBase64List: Array
        # @param ModelType: <p>选择切题模型</p><p>枚举值：</p><ul><li>youtu_crop： 轻量化切题模型，运算速度更快，适合常规切题</li></ul><p>默认值：youtu_crop</p>
        # @type ModelType: String
        # @param EnableImageCrop: <p>是否开启切边、弯曲矫正、方向矫正，开启则批改之前先做图片前处理，图片url地址返回在查询接口的QuestionInfo-&gt; ReturnImageUr中l,默认为false不开启</p>
        # @type EnableImageCrop: Boolean

        attr_accessor :ImageUrlList, :ImageBase64List, :ModelType, :EnableImageCrop

        def initialize(imageurllist=nil, imagebase64list=nil, modeltype=nil, enableimagecrop=nil)
          @ImageUrlList = imageurllist
          @ImageBase64List = imagebase64list
          @ModelType = modeltype
          @EnableImageCrop = enableimagecrop
        end

        def deserialize(params)
          @ImageUrlList = params['ImageUrlList']
          @ImageBase64List = params['ImageBase64List']
          @ModelType = params['ModelType']
          @EnableImageCrop = params['EnableImageCrop']
        end
      end

      # SubmitQuestionSplitJob返回参数结构体
      class SubmitQuestionSplitJobResponse < TencentCloud::Common::AbstractModel
        # @param JobId: <p>任务唯一ID。由服务端生成。</p>
        # @type JobId: String
        # @param ImageZipUrl: <p>PDF 转完之后的图片压缩包列表地址。</p>
        # @type ImageZipUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :JobId, :ImageZipUrl, :RequestId

        def initialize(jobid=nil, imagezipurl=nil, requestid=nil)
          @JobId = jobid
          @ImageZipUrl = imagezipurl
          @RequestId = requestid
        end

        def deserialize(params)
          @JobId = params['JobId']
          @ImageZipUrl = params['ImageZipUrl']
          @RequestId = params['RequestId']
        end
      end

      # 单元格数据
      class TableCell < TencentCloud::Common::AbstractModel
        # @param ColTl: 单元格左上角的列索引
        # @type ColTl: Integer
        # @param RowTl: 单元格左上角的行索引
        # @type RowTl: Integer
        # @param ColBr: 单元格右下角的列索引
        # @type ColBr: Integer
        # @param RowBr: 单元格右下角的行索引
        # @type RowBr: Integer
        # @param Text: 单元格内识别出的字符串文本，若文本存在多行，以换行符"\n"隔开
        # @type Text: String
        # @param Type: 单元格类型
        # @type Type: String
        # @param Confidence: 单元格置信度
        # @type Confidence: Float
        # @param Polygon: 单元格在图像中的四点坐标
        # @type Polygon: Array
        # @param AdvancedInfo: 此字段为扩展字段
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AdvancedInfo: String
        # @param Contents: 单元格文本属性
        # @type Contents: Array

        attr_accessor :ColTl, :RowTl, :ColBr, :RowBr, :Text, :Type, :Confidence, :Polygon, :AdvancedInfo, :Contents

        def initialize(coltl=nil, rowtl=nil, colbr=nil, rowbr=nil, text=nil, type=nil, confidence=nil, polygon=nil, advancedinfo=nil, contents=nil)
          @ColTl = coltl
          @RowTl = rowtl
          @ColBr = colbr
          @RowBr = rowbr
          @Text = text
          @Type = type
          @Confidence = confidence
          @Polygon = polygon
          @AdvancedInfo = advancedinfo
          @Contents = contents
        end

        def deserialize(params)
          @ColTl = params['ColTl']
          @RowTl = params['RowTl']
          @ColBr = params['ColBr']
          @RowBr = params['RowBr']
          @Text = params['Text']
          @Type = params['Type']
          @Confidence = params['Confidence']
          unless params['Polygon'].nil?
            @Polygon = []
            params['Polygon'].each do |i|
              coord_tmp = Coord.new
              coord_tmp.deserialize(i)
              @Polygon << coord_tmp
            end
          end
          @AdvancedInfo = params['AdvancedInfo']
          unless params['Contents'].nil?
            @Contents = []
            params['Contents'].each do |i|
              cellcontent_tmp = CellContent.new
              cellcontent_tmp.deserialize(i)
              @Contents << cellcontent_tmp
            end
          end
        end
      end

      # 单元格数据
      class TableCellInfo < TencentCloud::Common::AbstractModel
        # @param ColTl: 单元格左上角的列索引
        # @type ColTl: Integer
        # @param RowTl: 单元格左上角的行索引
        # @type RowTl: Integer
        # @param ColBr: 单元格右下角的列索引
        # @type ColBr: Integer
        # @param RowBr: 单元格右下角的行索引
        # @type RowBr: Integer
        # @param Text: 单元格内识别出的字符串文本，若文本存在多行，以换行符"\n"隔开
        # @type Text: String
        # @param Type: 单元格类型
        # @type Type: String
        # @param Confidence: 单元格置信度
        # @type Confidence: Float
        # @param Polygon: 单元格在图像中的四点坐标
        # @type Polygon: Array

        attr_accessor :ColTl, :RowTl, :ColBr, :RowBr, :Text, :Type, :Confidence, :Polygon

        def initialize(coltl=nil, rowtl=nil, colbr=nil, rowbr=nil, text=nil, type=nil, confidence=nil, polygon=nil)
          @ColTl = coltl
          @RowTl = rowtl
          @ColBr = colbr
          @RowBr = rowbr
          @Text = text
          @Type = type
          @Confidence = confidence
          @Polygon = polygon
        end

        def deserialize(params)
          @ColTl = params['ColTl']
          @RowTl = params['RowTl']
          @ColBr = params['ColBr']
          @RowBr = params['RowBr']
          @Text = params['Text']
          @Type = params['Type']
          @Confidence = params['Confidence']
          unless params['Polygon'].nil?
            @Polygon = []
            params['Polygon'].each do |i|
              coord_tmp = Coord.new
              coord_tmp.deserialize(i)
              @Polygon << coord_tmp
            end
          end
        end
      end

      # 表格内容检测
      class TableDetectInfo < TencentCloud::Common::AbstractModel
        # @param Cells: 单元格内容
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Cells: Array
        # @param Titles: 表格标题
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Titles: Array
        # @param Type: 图像中的文本块类型，0 为非表格文本，
        # 1 为有线表格，2 为无线表格
        # （接口暂不支持日文无线表格识别，若传入日文无线表格，返回0）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer
        # @param TableCoordPoint: 表格主体四个顶点坐标（依次为左上角，
        # 右上角，右下角，左下角）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableCoordPoint: Array

        attr_accessor :Cells, :Titles, :Type, :TableCoordPoint

        def initialize(cells=nil, titles=nil, type=nil, tablecoordpoint=nil)
          @Cells = cells
          @Titles = titles
          @Type = type
          @TableCoordPoint = tablecoordpoint
        end

        def deserialize(params)
          unless params['Cells'].nil?
            @Cells = []
            params['Cells'].each do |i|
              tablecell_tmp = TableCell.new
              tablecell_tmp.deserialize(i)
              @Cells << tablecell_tmp
            end
          end
          unless params['Titles'].nil?
            @Titles = []
            params['Titles'].each do |i|
              tabletitle_tmp = TableTitle.new
              tabletitle_tmp.deserialize(i)
              @Titles << tabletitle_tmp
            end
          end
          @Type = params['Type']
          unless params['TableCoordPoint'].nil?
            @TableCoordPoint = []
            params['TableCoordPoint'].each do |i|
              coord_tmp = Coord.new
              coord_tmp.deserialize(i)
              @TableCoordPoint << coord_tmp
            end
          end
        end
      end

      # 表格内容检测
      class TableInfo < TencentCloud::Common::AbstractModel
        # @param Cells: 单元格内容
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Cells: Array
        # @param Type: 图像中的文本块类型：0为非表格文本、1为有线表格、2为无线表格，
        # 有线表格：在表格内部，有横线/竖线纵跨整个表格的宽/高；
        # 无线表格：在表格内部，无横线/竖线纵跨整个表格的宽/高。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer
        # @param TableCoordPoint: 表格主体四个顶点坐标（依次为左上角，
        # 右上角，右下角，左下角）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableCoordPoint: Array

        attr_accessor :Cells, :Type, :TableCoordPoint

        def initialize(cells=nil, type=nil, tablecoordpoint=nil)
          @Cells = cells
          @Type = type
          @TableCoordPoint = tablecoordpoint
        end

        def deserialize(params)
          unless params['Cells'].nil?
            @Cells = []
            params['Cells'].each do |i|
              tablecellinfo_tmp = TableCellInfo.new
              tablecellinfo_tmp.deserialize(i)
              @Cells << tablecellinfo_tmp
            end
          end
          @Type = params['Type']
          unless params['TableCoordPoint'].nil?
            @TableCoordPoint = []
            params['TableCoordPoint'].each do |i|
              coord_tmp = Coord.new
              coord_tmp.deserialize(i)
              @TableCoordPoint << coord_tmp
            end
          end
        end
      end

      # TableOCR请求参数结构体
      class TableOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。
        # 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。
        # 支持的图片大小：所下载图片经Base64编码后不超过 3M。图片下载时间不超过 3 秒。
        # 图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。
        # 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。
        # 支持的图片大小：所下载图片经 Base64 编码后不超过 3M。图片下载时间不超过 3 秒。
        # 图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。
        # 非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String

        attr_accessor :ImageBase64, :ImageUrl

        def initialize(imagebase64=nil, imageurl=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
        end
      end

      # TableOCR返回参数结构体
      class TableOCRResponse < TencentCloud::Common::AbstractModel
        # @param TextDetections: 检测到的文本信息，具体内容请点击左侧链接
        # @type TextDetections: Array
        # @param Data: Base64 编码后的 Excel 数据。
        # @type Data: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TextDetections, :Data, :RequestId

        def initialize(textdetections=nil, data=nil, requestid=nil)
          @TextDetections = textdetections
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TextDetections'].nil?
            @TextDetections = []
            params['TextDetections'].each do |i|
              texttable_tmp = TextTable.new
              texttable_tmp.deserialize(i)
              @TextDetections << texttable_tmp
            end
          end
          @Data = params['Data']
          @RequestId = params['RequestId']
        end
      end

      # 表格标题
      class TableTitle < TencentCloud::Common::AbstractModel
        # @param Text: 表格名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Text: String

        attr_accessor :Text

        def initialize(text=nil)
          @Text = text
        end

        def deserialize(params)
          @Text = params['Text']
        end
      end

      # 完税凭证
      class TaxPayment < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Content: 识别出的字段名称(关键字)，支持以下字段：
        # 税号 、纳税人识别号 、纳税人名称 、金额合计大写 、金额合计小写 、填发日期 、税务机关 、填票人。
        # 示例值：纳税人识别号
        # @type Content: Array
        # @param TableItems: 表格。
        # @type TableItems: Array

        attr_accessor :Title, :Content, :TableItems

        def initialize(title=nil, content=nil, tableitems=nil)
          @Title = title
          @Content = content
          @TableItems = tableitems
        end

        def deserialize(params)
          @Title = params['Title']
          unless params['Content'].nil?
            @Content = []
            params['Content'].each do |i|
              otherinvoiceitem_tmp = OtherInvoiceItem.new
              otherinvoiceitem_tmp.deserialize(i)
              @Content << otherinvoiceitem_tmp
            end
          end
          unless params['TableItems'].nil?
            @TableItems = []
            params['TableItems'].each do |i|
              otherinvoicelist_tmp = OtherInvoiceList.new
              otherinvoicelist_tmp.deserialize(i)
              @TableItems << otherinvoicelist_tmp
            end
          end
        end
      end

      # 出租车发票
      class TaxiTicket < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param QRCodeMark: 是否存在二维码（1：有，0：无）
        # @type QRCodeMark: Integer
        # @param Code: 发票代码
        # @type Code: String
        # @param Number: 发票号码
        # @type Number: String
        # @param Date: 开票日期
        # @type Date: String
        # @param TimeGetOn: 上车时间
        # @type TimeGetOn: String
        # @param TimeGetOff: 下车时间
        # @type TimeGetOff: String
        # @param Price: 单价
        # @type Price: String
        # @param Mileage: 里程
        # @type Mileage: String
        # @param Total: 总金额
        # @type Total: String
        # @param Place: 发票所在地
        # @type Place: String
        # @param Province: 省
        # @type Province: String
        # @param City: 市
        # @type City: String
        # @param Kind: 发票消费类型
        # @type Kind: String
        # @param LicensePlate: 车牌号
        # @type LicensePlate: String
        # @param FuelFee: 燃油附加费
        # @type FuelFee: String
        # @param BookingCallFee: 预约叫车服务费
        # @type BookingCallFee: String
        # @param CompanySealMark: 是否有公司印章（0：没有，1：有）
        # @type CompanySealMark: Integer

        attr_accessor :Title, :QRCodeMark, :Code, :Number, :Date, :TimeGetOn, :TimeGetOff, :Price, :Mileage, :Total, :Place, :Province, :City, :Kind, :LicensePlate, :FuelFee, :BookingCallFee, :CompanySealMark

        def initialize(title=nil, qrcodemark=nil, code=nil, number=nil, date=nil, timegeton=nil, timegetoff=nil, price=nil, mileage=nil, total=nil, place=nil, province=nil, city=nil, kind=nil, licenseplate=nil, fuelfee=nil, bookingcallfee=nil, companysealmark=nil)
          @Title = title
          @QRCodeMark = qrcodemark
          @Code = code
          @Number = number
          @Date = date
          @TimeGetOn = timegeton
          @TimeGetOff = timegetoff
          @Price = price
          @Mileage = mileage
          @Total = total
          @Place = place
          @Province = province
          @City = city
          @Kind = kind
          @LicensePlate = licenseplate
          @FuelFee = fuelfee
          @BookingCallFee = bookingcallfee
          @CompanySealMark = companysealmark
        end

        def deserialize(params)
          @Title = params['Title']
          @QRCodeMark = params['QRCodeMark']
          @Code = params['Code']
          @Number = params['Number']
          @Date = params['Date']
          @TimeGetOn = params['TimeGetOn']
          @TimeGetOff = params['TimeGetOff']
          @Price = params['Price']
          @Mileage = params['Mileage']
          @Total = params['Total']
          @Place = params['Place']
          @Province = params['Province']
          @City = params['City']
          @Kind = params['Kind']
          @LicensePlate = params['LicensePlate']
          @FuelFee = params['FuelFee']
          @BookingCallFee = params['BookingCallFee']
          @CompanySealMark = params['CompanySealMark']
        end
      end

      # 临时身份证信息返回
      class TemporaryIDCardInfo < TencentCloud::Common::AbstractModel
        # @param Name: 姓名（人像面）
        # @type Name: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Sex: 性别（人像面）
        # @type Sex: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Nation: 民族（人像面）
        # @type Nation: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Birth: 出生日期（人像面）
        # @type Birth: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Address: 地址（人像面）
        # @type Address: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param IdNum: 公民身份号码（人像面）
        # @type IdNum: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param Authority: 发证机关（国徽面）
        # @type Authority: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param ValidDate: 证件有效期（国徽面）
        # @type ValidDate: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param WarnInfos: WarnInfos，告警信息
        # @type WarnInfos: :class:`Tencentcloud::Ocr.v20181119.models.CardWarnInfo`
        # @param CardImage: IdCard，裁剪后身份证照片的base64编码，请求 EnableCropImage 时返回；
        # @type CardImage: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`
        # @param PortraitImage: Portrait，身份证头像照片的base64编码，请求 EnablePortrait 时返回；
        # @type PortraitImage: :class:`Tencentcloud::Ocr.v20181119.models.ContentInfo`

        attr_accessor :Name, :Sex, :Nation, :Birth, :Address, :IdNum, :Authority, :ValidDate, :WarnInfos, :CardImage, :PortraitImage

        def initialize(name=nil, sex=nil, nation=nil, birth=nil, address=nil, idnum=nil, authority=nil, validdate=nil, warninfos=nil, cardimage=nil, portraitimage=nil)
          @Name = name
          @Sex = sex
          @Nation = nation
          @Birth = birth
          @Address = address
          @IdNum = idnum
          @Authority = authority
          @ValidDate = validdate
          @WarnInfos = warninfos
          @CardImage = cardimage
          @PortraitImage = portraitimage
        end

        def deserialize(params)
          unless params['Name'].nil?
            @Name = ContentInfo.new
            @Name.deserialize(params['Name'])
          end
          unless params['Sex'].nil?
            @Sex = ContentInfo.new
            @Sex.deserialize(params['Sex'])
          end
          unless params['Nation'].nil?
            @Nation = ContentInfo.new
            @Nation.deserialize(params['Nation'])
          end
          unless params['Birth'].nil?
            @Birth = ContentInfo.new
            @Birth.deserialize(params['Birth'])
          end
          unless params['Address'].nil?
            @Address = ContentInfo.new
            @Address.deserialize(params['Address'])
          end
          unless params['IdNum'].nil?
            @IdNum = ContentInfo.new
            @IdNum.deserialize(params['IdNum'])
          end
          unless params['Authority'].nil?
            @Authority = ContentInfo.new
            @Authority.deserialize(params['Authority'])
          end
          unless params['ValidDate'].nil?
            @ValidDate = ContentInfo.new
            @ValidDate.deserialize(params['ValidDate'])
          end
          unless params['WarnInfos'].nil?
            @WarnInfos = CardWarnInfo.new
            @WarnInfos.deserialize(params['WarnInfos'])
          end
          unless params['CardImage'].nil?
            @CardImage = ContentInfo.new
            @CardImage.deserialize(params['CardImage'])
          end
          unless params['PortraitImage'].nil?
            @PortraitImage = ContentInfo.new
            @PortraitImage.deserialize(params['PortraitImage'])
          end
        end
      end

      # 算式识别结果
      class TextArithmetic < TencentCloud::Common::AbstractModel
        # @param DetectedText: 识别出的文本行内容
        # @type DetectedText: String
        # @param Result: 算式运算结果，true-正确   false-错误或非法参数
        # @type Result: Boolean
        # @param Confidence: 保留字段，暂不支持
        # @type Confidence: Integer
        # @param Polygon: 原图文本行坐标，以四个顶点坐标表示（保留字段，暂不支持）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Polygon: Array
        # @param AdvancedInfo: 保留字段，暂不支持
        # @type AdvancedInfo: String
        # @param ItemCoord: 文本行旋转纠正之后在图像中的像素坐标，表示为（左上角x, 左上角y，宽width，高height）
        # @type ItemCoord: :class:`Tencentcloud::Ocr.v20181119.models.ItemCoord`
        # @param ExpressionType: 算式题型编号：
        # ‘1’: 加减乘除四则
        # ‘2’: 加减乘除已知结果求运算因子
        # ‘3’: 判断大小
        # ‘4’: 约等于估算
        # ‘5’: 带余数除法
        # ‘6’: 分数四则运算
        # ‘7’: 单位换算
        # ‘8’: 竖式加减法
        # ‘9’: 竖式乘除法
        # ‘10’: 脱式计算
        # ‘11’: 解方程
        # @type ExpressionType: String
        # @param Answer: 错题推荐答案，算式运算结果正确返回为""，算式运算结果错误返回推荐答案 (注：暂不支持多个关系运算符（如`1<10<7`）、无关系运算符（如frac(1,2)+frac(2,3)）、单位换算（如1元=100角）错题的推荐答案返回)
        # @type Answer: String

        attr_accessor :DetectedText, :Result, :Confidence, :Polygon, :AdvancedInfo, :ItemCoord, :ExpressionType, :Answer

        def initialize(detectedtext=nil, result=nil, confidence=nil, polygon=nil, advancedinfo=nil, itemcoord=nil, expressiontype=nil, answer=nil)
          @DetectedText = detectedtext
          @Result = result
          @Confidence = confidence
          @Polygon = polygon
          @AdvancedInfo = advancedinfo
          @ItemCoord = itemcoord
          @ExpressionType = expressiontype
          @Answer = answer
        end

        def deserialize(params)
          @DetectedText = params['DetectedText']
          @Result = params['Result']
          @Confidence = params['Confidence']
          unless params['Polygon'].nil?
            @Polygon = []
            params['Polygon'].each do |i|
              coord_tmp = Coord.new
              coord_tmp.deserialize(i)
              @Polygon << coord_tmp
            end
          end
          @AdvancedInfo = params['AdvancedInfo']
          unless params['ItemCoord'].nil?
            @ItemCoord = ItemCoord.new
            @ItemCoord.deserialize(params['ItemCoord'])
          end
          @ExpressionType = params['ExpressionType']
          @Answer = params['Answer']
        end
      end

      # TextDetect请求参数结构体
      class TextDetectRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String

        attr_accessor :ImageBase64, :ImageUrl

        def initialize(imagebase64=nil, imageurl=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
        end
      end

      # TextDetect返回参数结构体
      class TextDetectResponse < TencentCloud::Common::AbstractModel
        # @param HasText: 图片中是否包含文字。
        # @type HasText: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :HasText, :RequestId

        def initialize(hastext=nil, requestid=nil)
          @HasText = hastext
          @RequestId = requestid
        end

        def deserialize(params)
          @HasText = params['HasText']
          @RequestId = params['RequestId']
        end
      end

      # 文字识别结果
      class TextDetection < TencentCloud::Common::AbstractModel
        # @param DetectedText: <p>识别出的文本行内容。</p>
        # @type DetectedText: String
        # @param Confidence: <p>置信度 0 ~100。</p>
        # @type Confidence: Integer
        # @param Polygon: <p>文本行坐标，以四个顶点坐标表示。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Polygon: Array
        # @param AdvancedInfo: <p>此字段为扩展字段。GeneralBasicOcr接口返回段落信息Parag，包含ParagNo。</p>
        # @type AdvancedInfo: String
        # @param ItemPolygon: <p>文本行在旋转纠正之后的图像中的像素坐标，表示为（左上角x, 左上角y，宽width，高height）。</p>
        # @type ItemPolygon: :class:`Tencentcloud::Ocr.v20181119.models.ItemCoord`
        # @param Words: <p>识别出来的单字信息包括单字（包括单字Character和单字置信度confidence）， 支持识别的接口：GeneralBasicOCR、GeneralAccurateOCR。</p>
        # @type Words: Array
        # @param WordCoordPoint: <p>单字在原图中的四点坐标， 支持识别的接口：GeneralBasicOCR、GeneralAccurateOCR。</p>
        # @type WordCoordPoint: Array
        # @param Language: <p>语种信息。注：仅ConfigID配置为MulOCR时支持。zh:中文; en:英文; tha:泰语; may:印尼语; jap:日语; kor:韩语; spa:西班牙语; fre:法语; ger:德语; por:葡萄牙语; vie:越南语; may:马来语; rus:俄语; ita:意大利语; hol:荷兰语; swe:瑞典语; fin:芬兰语; nor:挪威语; hun:匈牙利语; ara:阿拉伯语; hi:印地语。</p>
        # @type Language: String

        attr_accessor :DetectedText, :Confidence, :Polygon, :AdvancedInfo, :ItemPolygon, :Words, :WordCoordPoint, :Language

        def initialize(detectedtext=nil, confidence=nil, polygon=nil, advancedinfo=nil, itempolygon=nil, words=nil, wordcoordpoint=nil, language=nil)
          @DetectedText = detectedtext
          @Confidence = confidence
          @Polygon = polygon
          @AdvancedInfo = advancedinfo
          @ItemPolygon = itempolygon
          @Words = words
          @WordCoordPoint = wordcoordpoint
          @Language = language
        end

        def deserialize(params)
          @DetectedText = params['DetectedText']
          @Confidence = params['Confidence']
          unless params['Polygon'].nil?
            @Polygon = []
            params['Polygon'].each do |i|
              coord_tmp = Coord.new
              coord_tmp.deserialize(i)
              @Polygon << coord_tmp
            end
          end
          @AdvancedInfo = params['AdvancedInfo']
          unless params['ItemPolygon'].nil?
            @ItemPolygon = ItemCoord.new
            @ItemPolygon.deserialize(params['ItemPolygon'])
          end
          unless params['Words'].nil?
            @Words = []
            params['Words'].each do |i|
              detectedwords_tmp = DetectedWords.new
              detectedwords_tmp.deserialize(i)
              @Words << detectedwords_tmp
            end
          end
          unless params['WordCoordPoint'].nil?
            @WordCoordPoint = []
            params['WordCoordPoint'].each do |i|
              detectedwordcoordpoint_tmp = DetectedWordCoordPoint.new
              detectedwordcoordpoint_tmp.deserialize(i)
              @WordCoordPoint << detectedwordcoordpoint_tmp
            end
          end
          @Language = params['Language']
        end
      end

      # 英文识别结果
      class TextDetectionEn < TencentCloud::Common::AbstractModel
        # @param DetectedText: 识别出的文本行内容。
        # @type DetectedText: String
        # @param Confidence: 置信度 0 ~100。
        # @type Confidence: Integer
        # @param Polygon: 文本行在原图中的四点坐标。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Polygon: Array
        # @param AdvancedInfo: 此字段为扩展字段。目前EnglishOCR接口返回内容为空。
        # @type AdvancedInfo: String
        # @param WordCoordPoint: 英文单词在原图中的四点坐标。
        # @type WordCoordPoint: Array
        # @param CandWord: 候选字符集(包含候选字Character以及置信度Confidence)。
        # @type CandWord: Array
        # @param Words: 识别出来的单词信息（包括单词Character和单词置信度confidence）
        # @type Words: Array

        attr_accessor :DetectedText, :Confidence, :Polygon, :AdvancedInfo, :WordCoordPoint, :CandWord, :Words

        def initialize(detectedtext=nil, confidence=nil, polygon=nil, advancedinfo=nil, wordcoordpoint=nil, candword=nil, words=nil)
          @DetectedText = detectedtext
          @Confidence = confidence
          @Polygon = polygon
          @AdvancedInfo = advancedinfo
          @WordCoordPoint = wordcoordpoint
          @CandWord = candword
          @Words = words
        end

        def deserialize(params)
          @DetectedText = params['DetectedText']
          @Confidence = params['Confidence']
          unless params['Polygon'].nil?
            @Polygon = []
            params['Polygon'].each do |i|
              coord_tmp = Coord.new
              coord_tmp.deserialize(i)
              @Polygon << coord_tmp
            end
          end
          @AdvancedInfo = params['AdvancedInfo']
          unless params['WordCoordPoint'].nil?
            @WordCoordPoint = []
            params['WordCoordPoint'].each do |i|
              wordcoordpoint_tmp = WordCoordPoint.new
              wordcoordpoint_tmp.deserialize(i)
              @WordCoordPoint << wordcoordpoint_tmp
            end
          end
          unless params['CandWord'].nil?
            @CandWord = []
            params['CandWord'].each do |i|
              candword_tmp = CandWord.new
              candword_tmp.deserialize(i)
              @CandWord << candword_tmp
            end
          end
          unless params['Words'].nil?
            @Words = []
            params['Words'].each do |i|
              words_tmp = Words.new
              words_tmp.deserialize(i)
              @Words << words_tmp
            end
          end
        end
      end

      # 公式识别结果
      class TextFormulaInfo < TencentCloud::Common::AbstractModel
        # @param DetectedText: 识别出的文本行内容
        # @type DetectedText: String
        # @param Coord: 识别出的文本行内容坐标
        # @type Coord: :class:`Tencentcloud::Ocr.v20181119.models.Polygon`

        attr_accessor :DetectedText, :Coord

        def initialize(detectedtext=nil, coord=nil)
          @DetectedText = detectedtext
          @Coord = coord
        end

        def deserialize(params)
          @DetectedText = params['DetectedText']
          unless params['Coord'].nil?
            @Coord = Polygon.new
            @Coord.deserialize(params['Coord'])
          end
        end
      end

      # 文字识别结果
      class TextGeneralHandwriting < TencentCloud::Common::AbstractModel
        # @param DetectedText: 识别出的文本行内容
        # @type DetectedText: String
        # @param Confidence: 置信度 0 - 100
        # @type Confidence: Integer
        # @param Polygon: 文本行坐标，以四个顶点坐标表示
        # @type Polygon: Array
        # @param AdvancedInfo: 此字段为扩展字段。
        # 能返回文本行的段落信息，例如：{\"Parag\":{\"ParagNo\":2}}，
        # 其中ParagNo为段落行，从1开始。
        # @type AdvancedInfo: String
        # @param WordPolygon: 字的坐标数组，以四个顶点坐标表示
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WordPolygon: Array

        attr_accessor :DetectedText, :Confidence, :Polygon, :AdvancedInfo, :WordPolygon

        def initialize(detectedtext=nil, confidence=nil, polygon=nil, advancedinfo=nil, wordpolygon=nil)
          @DetectedText = detectedtext
          @Confidence = confidence
          @Polygon = polygon
          @AdvancedInfo = advancedinfo
          @WordPolygon = wordpolygon
        end

        def deserialize(params)
          @DetectedText = params['DetectedText']
          @Confidence = params['Confidence']
          unless params['Polygon'].nil?
            @Polygon = []
            params['Polygon'].each do |i|
              coord_tmp = Coord.new
              coord_tmp.deserialize(i)
              @Polygon << coord_tmp
            end
          end
          @AdvancedInfo = params['AdvancedInfo']
          unless params['WordPolygon'].nil?
            @WordPolygon = []
            params['WordPolygon'].each do |i|
              polygon_tmp = Polygon.new
              polygon_tmp.deserialize(i)
              @WordPolygon << polygon_tmp
            end
          end
        end
      end

      # 表格识别结果
      class TextTable < TencentCloud::Common::AbstractModel
        # @param ColTl: 单元格左上角的列索引
        # @type ColTl: Integer
        # @param RowTl: 单元格左上角的行索引
        # @type RowTl: Integer
        # @param ColBr: 单元格右下角的列索引
        # @type ColBr: Integer
        # @param RowBr: 单元格右下角的行索引
        # @type RowBr: Integer
        # @param Text: 单元格文字
        # @type Text: String
        # @param Type: 单元格类型，包含body（表格主体）、header（表头）、footer（表尾）三种
        # @type Type: String
        # @param Confidence: 置信度 0 ~100
        # @type Confidence: Integer
        # @param Polygon: 文本行坐标，以四个顶点坐标表示
        # @type Polygon: Array
        # @param AdvancedInfo: 此字段为扩展字段
        # @type AdvancedInfo: String

        attr_accessor :ColTl, :RowTl, :ColBr, :RowBr, :Text, :Type, :Confidence, :Polygon, :AdvancedInfo

        def initialize(coltl=nil, rowtl=nil, colbr=nil, rowbr=nil, text=nil, type=nil, confidence=nil, polygon=nil, advancedinfo=nil)
          @ColTl = coltl
          @RowTl = rowtl
          @ColBr = colbr
          @RowBr = rowbr
          @Text = text
          @Type = type
          @Confidence = confidence
          @Polygon = polygon
          @AdvancedInfo = advancedinfo
        end

        def deserialize(params)
          @ColTl = params['ColTl']
          @RowTl = params['RowTl']
          @ColBr = params['ColBr']
          @RowBr = params['RowBr']
          @Text = params['Text']
          @Type = params['Type']
          @Confidence = params['Confidence']
          unless params['Polygon'].nil?
            @Polygon = []
            params['Polygon'].each do |i|
              coord_tmp = Coord.new
              coord_tmp.deserialize(i)
              @Polygon << coord_tmp
            end
          end
          @AdvancedInfo = params['AdvancedInfo']
        end
      end

      # 拖拉机行驶证副页正面的识别结果
      class TextTractorVehicleBack < TencentCloud::Common::AbstractModel
        # @param PlateNo: 号牌号码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PlateNo: String
        # @param AllowNum: 准乘人数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AllowNum: String
        # @param CombineHarvesterQuality: 联合收割机质量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CombineHarvesterQuality: String
        # @param TractorMinUsageWeight: 拖拉机最小使用质量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TractorMinUsageWeight: String
        # @param TractorMaxAllowLoadCapacity: 拖拉机最大允许载质量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TractorMaxAllowLoadCapacity: String
        # @param ExternalSize: 外廓尺寸
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExternalSize: String
        # @param Record: 检验记录
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Record: String
        # @param VehicleType: 类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VehicleType: String
        # @param Address: 住址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Address: String

        attr_accessor :PlateNo, :AllowNum, :CombineHarvesterQuality, :TractorMinUsageWeight, :TractorMaxAllowLoadCapacity, :ExternalSize, :Record, :VehicleType, :Address

        def initialize(plateno=nil, allownum=nil, combineharvesterquality=nil, tractorminusageweight=nil, tractormaxallowloadcapacity=nil, externalsize=nil, record=nil, vehicletype=nil, address=nil)
          @PlateNo = plateno
          @AllowNum = allownum
          @CombineHarvesterQuality = combineharvesterquality
          @TractorMinUsageWeight = tractorminusageweight
          @TractorMaxAllowLoadCapacity = tractormaxallowloadcapacity
          @ExternalSize = externalsize
          @Record = record
          @VehicleType = vehicletype
          @Address = address
        end

        def deserialize(params)
          @PlateNo = params['PlateNo']
          @AllowNum = params['AllowNum']
          @CombineHarvesterQuality = params['CombineHarvesterQuality']
          @TractorMinUsageWeight = params['TractorMinUsageWeight']
          @TractorMaxAllowLoadCapacity = params['TractorMaxAllowLoadCapacity']
          @ExternalSize = params['ExternalSize']
          @Record = params['Record']
          @VehicleType = params['VehicleType']
          @Address = params['Address']
        end
      end

      # 增值税发票识别结果
      class TextVatInvoice < TencentCloud::Common::AbstractModel
        # @param Name: 识别出的字段名称（关键字）。支持以下字段的识别：
        # 发票代码、 发票号码、 打印发票代码、 打印发票号码、 开票日期、 购买方识别号、 小写金额、 价税合计(大写)、 销售方识别号、 校验码、 购买方名称、 销售方名称、 税额、 复核、 联次名称、 备注、 联次、 密码区、 开票人、 收款人、 （货物或应税劳务、服务名称）、省、 市、 服务类型、 通行费标志、 是否代开、 是否收购、 合计金额、 是否有公司印章、 发票消费类型、 车船税、 机器编号、 成品油标志、 税率、 合计税额、 （购买方地址、电话）、 （销售方地址、电话）、 单价、 金额、 销售方开户行及账号、 购买方开户行及账号、 规格型号、 发票名称、 单位、 数量、 校验码备选、 校验码后六位备选、发票号码备选、车牌号、类型、通行日期起、通行日期止、发票类型。
        # @type Name: String
        # @param Value: 识别出的字段名称对应的值，也就是字段Name对应的字符串结果。
        # @type Value: String
        # @param Polygon: 字段在原图中的中的四点坐标。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Polygon: :class:`Tencentcloud::Ocr.v20181119.models.Polygon`

        attr_accessor :Name, :Value, :Polygon

        def initialize(name=nil, value=nil, polygon=nil)
          @Name = name
          @Value = value
          @Polygon = polygon
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
          unless params['Polygon'].nil?
            @Polygon = Polygon.new
            @Polygon.deserialize(params['Polygon'])
          end
        end
      end

      # 行驶证副页正面的识别结果
      class TextVehicleBack < TencentCloud::Common::AbstractModel
        # @param PlateNo: 号牌号码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PlateNo: String
        # @param FileNo: 档案编号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileNo: String
        # @param AllowNum: 核定人数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AllowNum: String
        # @param TotalMass: 总质量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalMass: String
        # @param CurbWeight: 整备质量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CurbWeight: String
        # @param LoadQuality: 核定载质量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LoadQuality: String
        # @param ExternalSize: 外廓尺寸
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExternalSize: String
        # @param Marks: 备注
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Marks: String
        # @param Record: 检验记录
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Record: String
        # @param TotalQuasiMass: 准牵引总质量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalQuasiMass: String
        # @param SubPageCode: 副页编码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubPageCode: String
        # @param FuelType: 燃料种类

        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FuelType: String
        # @param AddressElectronic: 住址
        # @type AddressElectronic: String
        # @param IssueAuthorityElectronic: 发证机关
        # @type IssueAuthorityElectronic: String
        # @param CarBodyColor: 车身颜色
        # @type CarBodyColor: String

        attr_accessor :PlateNo, :FileNo, :AllowNum, :TotalMass, :CurbWeight, :LoadQuality, :ExternalSize, :Marks, :Record, :TotalQuasiMass, :SubPageCode, :FuelType, :AddressElectronic, :IssueAuthorityElectronic, :CarBodyColor

        def initialize(plateno=nil, fileno=nil, allownum=nil, totalmass=nil, curbweight=nil, loadquality=nil, externalsize=nil, marks=nil, record=nil, totalquasimass=nil, subpagecode=nil, fueltype=nil, addresselectronic=nil, issueauthorityelectronic=nil, carbodycolor=nil)
          @PlateNo = plateno
          @FileNo = fileno
          @AllowNum = allownum
          @TotalMass = totalmass
          @CurbWeight = curbweight
          @LoadQuality = loadquality
          @ExternalSize = externalsize
          @Marks = marks
          @Record = record
          @TotalQuasiMass = totalquasimass
          @SubPageCode = subpagecode
          @FuelType = fueltype
          @AddressElectronic = addresselectronic
          @IssueAuthorityElectronic = issueauthorityelectronic
          @CarBodyColor = carbodycolor
        end

        def deserialize(params)
          @PlateNo = params['PlateNo']
          @FileNo = params['FileNo']
          @AllowNum = params['AllowNum']
          @TotalMass = params['TotalMass']
          @CurbWeight = params['CurbWeight']
          @LoadQuality = params['LoadQuality']
          @ExternalSize = params['ExternalSize']
          @Marks = params['Marks']
          @Record = params['Record']
          @TotalQuasiMass = params['TotalQuasiMass']
          @SubPageCode = params['SubPageCode']
          @FuelType = params['FuelType']
          @AddressElectronic = params['AddressElectronic']
          @IssueAuthorityElectronic = params['IssueAuthorityElectronic']
          @CarBodyColor = params['CarBodyColor']
        end
      end

      # 行驶证主页正面的识别结果
      class TextVehicleFront < TencentCloud::Common::AbstractModel
        # @param PlateNo: 号牌号码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PlateNo: String
        # @param VehicleType: 车辆类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VehicleType: String
        # @param Owner: 所有人
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Owner: String
        # @param Address: 住址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Address: String
        # @param UseCharacter: 使用性质
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UseCharacter: String
        # @param Model: 品牌型号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Model: String
        # @param Vin: 车辆识别代号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Vin: String
        # @param EngineNo: 发动机号码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EngineNo: String
        # @param RegisterDate: 注册日期
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RegisterDate: String
        # @param IssueDate: 发证日期
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IssueDate: String
        # @param Seal: 印章
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Seal: String
        # @param StateElectronic: 状态，该字段仅支持电子行驶证返回
        # @type StateElectronic: String
        # @param InspectionValidityTimeElectronic: 检验有效期，该字段仅支持电子行驶证返回
        # @type InspectionValidityTimeElectronic: String
        # @param GenerationTimeElectronic: 生成时间，该字段仅支持电子行驶证返回
        # @type GenerationTimeElectronic: String

        attr_accessor :PlateNo, :VehicleType, :Owner, :Address, :UseCharacter, :Model, :Vin, :EngineNo, :RegisterDate, :IssueDate, :Seal, :StateElectronic, :InspectionValidityTimeElectronic, :GenerationTimeElectronic

        def initialize(plateno=nil, vehicletype=nil, owner=nil, address=nil, usecharacter=nil, model=nil, vin=nil, engineno=nil, registerdate=nil, issuedate=nil, seal=nil, stateelectronic=nil, inspectionvaliditytimeelectronic=nil, generationtimeelectronic=nil)
          @PlateNo = plateno
          @VehicleType = vehicletype
          @Owner = owner
          @Address = address
          @UseCharacter = usecharacter
          @Model = model
          @Vin = vin
          @EngineNo = engineno
          @RegisterDate = registerdate
          @IssueDate = issuedate
          @Seal = seal
          @StateElectronic = stateelectronic
          @InspectionValidityTimeElectronic = inspectionvaliditytimeelectronic
          @GenerationTimeElectronic = generationtimeelectronic
        end

        def deserialize(params)
          @PlateNo = params['PlateNo']
          @VehicleType = params['VehicleType']
          @Owner = params['Owner']
          @Address = params['Address']
          @UseCharacter = params['UseCharacter']
          @Model = params['Model']
          @Vin = params['Vin']
          @EngineNo = params['EngineNo']
          @RegisterDate = params['RegisterDate']
          @IssueDate = params['IssueDate']
          @Seal = params['Seal']
          @StateElectronic = params['StateElectronic']
          @InspectionValidityTimeElectronic = params['InspectionValidityTimeElectronic']
          @GenerationTimeElectronic = params['GenerationTimeElectronic']
        end
      end

      # 运单识别结果
      class TextWaybill < TencentCloud::Common::AbstractModel
        # @param RecName: <p>收件人姓名</p>
        # @type RecName: :class:`Tencentcloud::Ocr.v20181119.models.WaybillObj`
        # @param RecNum: <p>收件人手机号</p>
        # @type RecNum: :class:`Tencentcloud::Ocr.v20181119.models.WaybillObj`
        # @param RecAddr: <p>收件人地址</p>
        # @type RecAddr: :class:`Tencentcloud::Ocr.v20181119.models.WaybillObj`
        # @param SenderName: <p>寄件人姓名</p>
        # @type SenderName: :class:`Tencentcloud::Ocr.v20181119.models.WaybillObj`
        # @param SenderNum: <p>寄件人手机号</p>
        # @type SenderNum: :class:`Tencentcloud::Ocr.v20181119.models.WaybillObj`
        # @param SenderAddr: <p>寄件人地址</p>
        # @type SenderAddr: :class:`Tencentcloud::Ocr.v20181119.models.WaybillObj`
        # @param WaybillNum: <p>运单号, 当同时存在 母 / 子 运单号时， 该字段为子运单号</p>
        # @type WaybillNum: :class:`Tencentcloud::Ocr.v20181119.models.WaybillObj`
        # @param MainWaybillNum: <p>母运单号， 当不存在母运单号时， 该字段为不存在</p>
        # @type MainWaybillNum: :class:`Tencentcloud::Ocr.v20181119.models.WaybillObj`

        attr_accessor :RecName, :RecNum, :RecAddr, :SenderName, :SenderNum, :SenderAddr, :WaybillNum, :MainWaybillNum

        def initialize(recname=nil, recnum=nil, recaddr=nil, sendername=nil, sendernum=nil, senderaddr=nil, waybillnum=nil, mainwaybillnum=nil)
          @RecName = recname
          @RecNum = recnum
          @RecAddr = recaddr
          @SenderName = sendername
          @SenderNum = sendernum
          @SenderAddr = senderaddr
          @WaybillNum = waybillnum
          @MainWaybillNum = mainwaybillnum
        end

        def deserialize(params)
          unless params['RecName'].nil?
            @RecName = WaybillObj.new
            @RecName.deserialize(params['RecName'])
          end
          unless params['RecNum'].nil?
            @RecNum = WaybillObj.new
            @RecNum.deserialize(params['RecNum'])
          end
          unless params['RecAddr'].nil?
            @RecAddr = WaybillObj.new
            @RecAddr.deserialize(params['RecAddr'])
          end
          unless params['SenderName'].nil?
            @SenderName = WaybillObj.new
            @SenderName.deserialize(params['SenderName'])
          end
          unless params['SenderNum'].nil?
            @SenderNum = WaybillObj.new
            @SenderNum.deserialize(params['SenderNum'])
          end
          unless params['SenderAddr'].nil?
            @SenderAddr = WaybillObj.new
            @SenderAddr.deserialize(params['SenderAddr'])
          end
          unless params['WaybillNum'].nil?
            @WaybillNum = WaybillObj.new
            @WaybillNum.deserialize(params['WaybillNum'])
          end
          unless params['MainWaybillNum'].nil?
            @MainWaybillNum = WaybillObj.new
            @MainWaybillNum.deserialize(params['MainWaybillNum'])
          end
        end
      end

      # 过路过桥费发票
      class TollInvoice < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Code: 发票代码
        # @type Code: String
        # @param Number: 发票号码
        # @type Number: String
        # @param Total: 价税合计（小写）
        # @type Total: String
        # @param Kind: 发票消费类型
        # @type Kind: String
        # @param Date: 日期
        # @type Date: String
        # @param Time: 时间
        # @type Time: String
        # @param Entrance: 入口
        # @type Entrance: String
        # @param Exit: 出口
        # @type Exit: String
        # @param HighwayMark: 高速标志（0：没有，1：有）
        # @type HighwayMark: Integer
        # @param QRCodeMark: 是否存在二维码（1：有，0：无）
        # @type QRCodeMark: Integer

        attr_accessor :Title, :Code, :Number, :Total, :Kind, :Date, :Time, :Entrance, :Exit, :HighwayMark, :QRCodeMark

        def initialize(title=nil, code=nil, number=nil, total=nil, kind=nil, date=nil, time=nil, entrance=nil, exit=nil, highwaymark=nil, qrcodemark=nil)
          @Title = title
          @Code = code
          @Number = number
          @Total = total
          @Kind = kind
          @Date = date
          @Time = time
          @Entrance = entrance
          @Exit = exit
          @HighwayMark = highwaymark
          @QRCodeMark = qrcodemark
        end

        def deserialize(params)
          @Title = params['Title']
          @Code = params['Code']
          @Number = params['Number']
          @Total = params['Total']
          @Kind = params['Kind']
          @Date = params['Date']
          @Time = params['Time']
          @Entrance = params['Entrance']
          @Exit = params['Exit']
          @HighwayMark = params['HighwayMark']
          @QRCodeMark = params['QRCodeMark']
        end
      end

      # 火车票
      class TrainTicket < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Number: 发票号码
        # @type Number: String
        # @param DateGetOn: 乘车日期
        # @type DateGetOn: String
        # @param TimeGetOn: 乘车时间
        # @type TimeGetOn: String
        # @param Name: 乘车人姓名
        # @type Name: String
        # @param StationGetOn: 出发车站
        # @type StationGetOn: String
        # @param StationGetOff: 到达车站
        # @type StationGetOff: String
        # @param Seat: 座位类型
        # @type Seat: String
        # @param Total: 总金额
        # @type Total: String
        # @param Kind: 发票消费类型
        # @type Kind: String
        # @param SerialNumber: 序列号
        # @type SerialNumber: String
        # @param UserID: 身份证号
        # @type UserID: String
        # @param GateNumber: 检票口
        # @type GateNumber: String
        # @param TrainNumber: 车次
        # @type TrainNumber: String
        # @param HandlingFee: 手续费
        # @type HandlingFee: String
        # @param OriginalFare: 原票价
        # @type OriginalFare: String
        # @param TotalCn: 大写金额
        # @type TotalCn: String
        # @param SeatNumber: 座位号
        # @type SeatNumber: String
        # @param PickUpAddress: 取票地址
        # @type PickUpAddress: String
        # @param TicketChange: 是否始发改签
        # @type TicketChange: String
        # @param AdditionalFare: 加收票价
        # @type AdditionalFare: String
        # @param ReceiptNumber: 收据号码
        # @type ReceiptNumber: String
        # @param QRCodeMark: 是否存在二维码（1：有，0：无）
        # @type QRCodeMark: Integer
        # @param ReimburseOnlyMark: 是否仅供报销使用（0：没有，1：有）
        # @type ReimburseOnlyMark: Integer
        # @param RefundMark: 是否有退票费标识（0：没有，1：有）
        # @type RefundMark: Integer
        # @param TicketChangeMark: 是否有改签费标识（0：没有，1：有）
        # @type TicketChangeMark: Integer

        attr_accessor :Title, :Number, :DateGetOn, :TimeGetOn, :Name, :StationGetOn, :StationGetOff, :Seat, :Total, :Kind, :SerialNumber, :UserID, :GateNumber, :TrainNumber, :HandlingFee, :OriginalFare, :TotalCn, :SeatNumber, :PickUpAddress, :TicketChange, :AdditionalFare, :ReceiptNumber, :QRCodeMark, :ReimburseOnlyMark, :RefundMark, :TicketChangeMark

        def initialize(title=nil, number=nil, dategeton=nil, timegeton=nil, name=nil, stationgeton=nil, stationgetoff=nil, seat=nil, total=nil, kind=nil, serialnumber=nil, userid=nil, gatenumber=nil, trainnumber=nil, handlingfee=nil, originalfare=nil, totalcn=nil, seatnumber=nil, pickupaddress=nil, ticketchange=nil, additionalfare=nil, receiptnumber=nil, qrcodemark=nil, reimburseonlymark=nil, refundmark=nil, ticketchangemark=nil)
          @Title = title
          @Number = number
          @DateGetOn = dategeton
          @TimeGetOn = timegeton
          @Name = name
          @StationGetOn = stationgeton
          @StationGetOff = stationgetoff
          @Seat = seat
          @Total = total
          @Kind = kind
          @SerialNumber = serialnumber
          @UserID = userid
          @GateNumber = gatenumber
          @TrainNumber = trainnumber
          @HandlingFee = handlingfee
          @OriginalFare = originalfare
          @TotalCn = totalcn
          @SeatNumber = seatnumber
          @PickUpAddress = pickupaddress
          @TicketChange = ticketchange
          @AdditionalFare = additionalfare
          @ReceiptNumber = receiptnumber
          @QRCodeMark = qrcodemark
          @ReimburseOnlyMark = reimburseonlymark
          @RefundMark = refundmark
          @TicketChangeMark = ticketchangemark
        end

        def deserialize(params)
          @Title = params['Title']
          @Number = params['Number']
          @DateGetOn = params['DateGetOn']
          @TimeGetOn = params['TimeGetOn']
          @Name = params['Name']
          @StationGetOn = params['StationGetOn']
          @StationGetOff = params['StationGetOff']
          @Seat = params['Seat']
          @Total = params['Total']
          @Kind = params['Kind']
          @SerialNumber = params['SerialNumber']
          @UserID = params['UserID']
          @GateNumber = params['GateNumber']
          @TrainNumber = params['TrainNumber']
          @HandlingFee = params['HandlingFee']
          @OriginalFare = params['OriginalFare']
          @TotalCn = params['TotalCn']
          @SeatNumber = params['SeatNumber']
          @PickUpAddress = params['PickUpAddress']
          @TicketChange = params['TicketChange']
          @AdditionalFare = params['AdditionalFare']
          @ReceiptNumber = params['ReceiptNumber']
          @QRCodeMark = params['QRCodeMark']
          @ReimburseOnlyMark = params['ReimburseOnlyMark']
          @RefundMark = params['RefundMark']
          @TicketChangeMark = params['TicketChangeMark']
        end
      end

      # TrainTicketOCR请求参数结构体
      class TrainTicketOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param IsPdf: 是否开启PDF识别，默认值为true，开启后可同时支持图片和PDF的识别。
        # @type IsPdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer

        attr_accessor :ImageBase64, :ImageUrl, :IsPdf, :PdfPageNumber

        def initialize(imagebase64=nil, imageurl=nil, ispdf=nil, pdfpagenumber=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
        end
      end

      # TrainTicketOCR返回参数结构体
      class TrainTicketOCRResponse < TencentCloud::Common::AbstractModel
        # @param TicketNum: 编号
        # @type TicketNum: String
        # @param StartStation: 出发站
        # @type StartStation: String
        # @param DestinationStation: 到达站
        # @type DestinationStation: String
        # @param Date: 出发时间
        # @type Date: String
        # @param TrainNum: 车次
        # @type TrainNum: String
        # @param Seat: 座位号
        # @type Seat: String
        # @param Name: 姓名
        # @type Name: String
        # @param Price: 票价
        # @type Price: String
        # @param SeatCategory: 席别
        # @type SeatCategory: String
        # @param ID: 身份证号
        # @type ID: String
        # @param InvoiceType: 发票消费类型：交通
        # @type InvoiceType: String
        # @param SerialNumber: 序列号
        # @type SerialNumber: String
        # @param AdditionalCost: 加收票价
        # @type AdditionalCost: String
        # @param HandlingFee: 手续费
        # @type HandlingFee: String
        # @param LegalAmount: 大写金额（票面有大写金额该字段才有值）
        # @type LegalAmount: String
        # @param TicketStation: 售票站
        # @type TicketStation: String
        # @param OriginalPrice: 原票价（一般有手续费的才有原始票价字段）
        # @type OriginalPrice: String
        # @param InvoiceStyle: 发票类型：火车票、火车票补票、火车票退票凭证
        # @type InvoiceStyle: String
        # @param ReceiptNumber: 收据号码
        # @type ReceiptNumber: String
        # @param IsReceipt: 仅供报销使用：1为是，0为否
        # @type IsReceipt: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TicketNum, :StartStation, :DestinationStation, :Date, :TrainNum, :Seat, :Name, :Price, :SeatCategory, :ID, :InvoiceType, :SerialNumber, :AdditionalCost, :HandlingFee, :LegalAmount, :TicketStation, :OriginalPrice, :InvoiceStyle, :ReceiptNumber, :IsReceipt, :RequestId

        def initialize(ticketnum=nil, startstation=nil, destinationstation=nil, date=nil, trainnum=nil, seat=nil, name=nil, price=nil, seatcategory=nil, id=nil, invoicetype=nil, serialnumber=nil, additionalcost=nil, handlingfee=nil, legalamount=nil, ticketstation=nil, originalprice=nil, invoicestyle=nil, receiptnumber=nil, isreceipt=nil, requestid=nil)
          @TicketNum = ticketnum
          @StartStation = startstation
          @DestinationStation = destinationstation
          @Date = date
          @TrainNum = trainnum
          @Seat = seat
          @Name = name
          @Price = price
          @SeatCategory = seatcategory
          @ID = id
          @InvoiceType = invoicetype
          @SerialNumber = serialnumber
          @AdditionalCost = additionalcost
          @HandlingFee = handlingfee
          @LegalAmount = legalamount
          @TicketStation = ticketstation
          @OriginalPrice = originalprice
          @InvoiceStyle = invoicestyle
          @ReceiptNumber = receiptnumber
          @IsReceipt = isreceipt
          @RequestId = requestid
        end

        def deserialize(params)
          @TicketNum = params['TicketNum']
          @StartStation = params['StartStation']
          @DestinationStation = params['DestinationStation']
          @Date = params['Date']
          @TrainNum = params['TrainNum']
          @Seat = params['Seat']
          @Name = params['Name']
          @Price = params['Price']
          @SeatCategory = params['SeatCategory']
          @ID = params['ID']
          @InvoiceType = params['InvoiceType']
          @SerialNumber = params['SerialNumber']
          @AdditionalCost = params['AdditionalCost']
          @HandlingFee = params['HandlingFee']
          @LegalAmount = params['LegalAmount']
          @TicketStation = params['TicketStation']
          @OriginalPrice = params['OriginalPrice']
          @InvoiceStyle = params['InvoiceStyle']
          @ReceiptNumber = params['ReceiptNumber']
          @IsReceipt = params['IsReceipt']
          @RequestId = params['RequestId']
        end
      end

      # Token 使用统计
      class Usage < TencentCloud::Common::AbstractModel
        # @param PromptTokens: <p>输入 Token 数，包含文本 Token 与图像视觉 Token。</p>
        # @type PromptTokens: Integer
        # @param CompletionTokens: <p>输出 Token 数，按 OCR 结果 JSON 字符串计算。</p>
        # @type CompletionTokens: Integer
        # @param TotalTokens: <p>总 Token 数 = PromptTokens + CompletionTokens，作为计费口径。</p>
        # @type TotalTokens: Integer

        attr_accessor :PromptTokens, :CompletionTokens, :TotalTokens

        def initialize(prompttokens=nil, completiontokens=nil, totaltokens=nil)
          @PromptTokens = prompttokens
          @CompletionTokens = completiontokens
          @TotalTokens = totaltokens
        end

        def deserialize(params)
          @PromptTokens = params['PromptTokens']
          @CompletionTokens = params['CompletionTokens']
          @TotalTokens = params['TotalTokens']
        end
      end

      # 二手车销售统一发票
      class UsedCarPurchaseInvoice < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param QRCodeMark: 是否存在二维码（0：没有，1：有）
        # @type QRCodeMark: Integer
        # @param Code: 发票代码
        # @type Code: String
        # @param Number: 发票号码
        # @type Number: String
        # @param Date: 开票日期
        # @type Date: String
        # @param Total: 价税合计（小写）
        # @type Total: String
        # @param TotalCn: 价税合计（大写）
        # @type TotalCn: String
        # @param Seller: 销货单位名称
        # @type Seller: String
        # @param SellerTel: 销售方电话
        # @type SellerTel: String
        # @param SellerTaxID: 销售方单位代码/个人身份证号
        # @type SellerTaxID: String
        # @param SellerAddress: 销售方地址
        # @type SellerAddress: String
        # @param Buyer: 购买方名称
        # @type Buyer: String
        # @param BuyerID: 购买方单位代码/个人身份证号
        # @type BuyerID: String
        # @param BuyerAddress: 购买方地址
        # @type BuyerAddress: String
        # @param BuyerTel: 购买方电话
        # @type BuyerTel: String
        # @param CompanyName: 二手车市场
        # @type CompanyName: String
        # @param CompanyTaxID: 二手车市场纳税人识别号
        # @type CompanyTaxID: String
        # @param CompanyBankAccount: 二手车市场开户银行和账号
        # @type CompanyBankAccount: String
        # @param CompanyTel: 二手车市场电话
        # @type CompanyTel: String
        # @param CompanyAddress: 二手车市场地址
        # @type CompanyAddress: String
        # @param TransferAdministrationName: 转入地车辆管理所名称
        # @type TransferAdministrationName: String
        # @param LicensePlate: 车牌号
        # @type LicensePlate: String
        # @param RegistrationNumber: 登记证号
        # @type RegistrationNumber: String
        # @param VIN: 车辆识别代码
        # @type VIN: String
        # @param VehicleModel: 厂牌型号
        # @type VehicleModel: String
        # @param Kind: 发票消费类型
        # @type Kind: String
        # @param Province: 省
        # @type Province: String
        # @param City: 市
        # @type City: String
        # @param VehicleType: 车辆类型
        # @type VehicleType: String
        # @param Remark: 备注
        # @type Remark: String
        # @param FormType: 发票联次
        # @type FormType: String
        # @param FormName: 发票联名
        # @type FormName: String
        # @param CompanySealMark: 是否有公司印章（0：没有，1：有）
        # @type CompanySealMark: Integer
        # @param AuctionOrgName: 经营拍卖单位
        # @type AuctionOrgName: String
        # @param AuctionOrgAddress: 经营拍卖单位地址
        # @type AuctionOrgAddress: String
        # @param AuctionOrgTaxID: 经营拍卖单位纳税人识别号
        # @type AuctionOrgTaxID: String
        # @param AuctionOrgBankAccount: 经营拍卖单位开户银行账号
        # @type AuctionOrgBankAccount: String
        # @param AuctionOrgPhone: 经营拍卖单位电话
        # @type AuctionOrgPhone: String
        # @param Issuer: 开票人
        # @type Issuer: String
        # @param TaxCode: 税控码
        # @type TaxCode: String
        # @param MachineSerialNumber: 机器编号
        # @type MachineSerialNumber: String
        # @param MachineCode: 机打发票代码
        # @type MachineCode: String
        # @param MachineNumber: 机打发票号码
        # @type MachineNumber: String

        attr_accessor :Title, :QRCodeMark, :Code, :Number, :Date, :Total, :TotalCn, :Seller, :SellerTel, :SellerTaxID, :SellerAddress, :Buyer, :BuyerID, :BuyerAddress, :BuyerTel, :CompanyName, :CompanyTaxID, :CompanyBankAccount, :CompanyTel, :CompanyAddress, :TransferAdministrationName, :LicensePlate, :RegistrationNumber, :VIN, :VehicleModel, :Kind, :Province, :City, :VehicleType, :Remark, :FormType, :FormName, :CompanySealMark, :AuctionOrgName, :AuctionOrgAddress, :AuctionOrgTaxID, :AuctionOrgBankAccount, :AuctionOrgPhone, :Issuer, :TaxCode, :MachineSerialNumber, :MachineCode, :MachineNumber

        def initialize(title=nil, qrcodemark=nil, code=nil, number=nil, date=nil, total=nil, totalcn=nil, seller=nil, sellertel=nil, sellertaxid=nil, selleraddress=nil, buyer=nil, buyerid=nil, buyeraddress=nil, buyertel=nil, companyname=nil, companytaxid=nil, companybankaccount=nil, companytel=nil, companyaddress=nil, transferadministrationname=nil, licenseplate=nil, registrationnumber=nil, vin=nil, vehiclemodel=nil, kind=nil, province=nil, city=nil, vehicletype=nil, remark=nil, formtype=nil, formname=nil, companysealmark=nil, auctionorgname=nil, auctionorgaddress=nil, auctionorgtaxid=nil, auctionorgbankaccount=nil, auctionorgphone=nil, issuer=nil, taxcode=nil, machineserialnumber=nil, machinecode=nil, machinenumber=nil)
          @Title = title
          @QRCodeMark = qrcodemark
          @Code = code
          @Number = number
          @Date = date
          @Total = total
          @TotalCn = totalcn
          @Seller = seller
          @SellerTel = sellertel
          @SellerTaxID = sellertaxid
          @SellerAddress = selleraddress
          @Buyer = buyer
          @BuyerID = buyerid
          @BuyerAddress = buyeraddress
          @BuyerTel = buyertel
          @CompanyName = companyname
          @CompanyTaxID = companytaxid
          @CompanyBankAccount = companybankaccount
          @CompanyTel = companytel
          @CompanyAddress = companyaddress
          @TransferAdministrationName = transferadministrationname
          @LicensePlate = licenseplate
          @RegistrationNumber = registrationnumber
          @VIN = vin
          @VehicleModel = vehiclemodel
          @Kind = kind
          @Province = province
          @City = city
          @VehicleType = vehicletype
          @Remark = remark
          @FormType = formtype
          @FormName = formname
          @CompanySealMark = companysealmark
          @AuctionOrgName = auctionorgname
          @AuctionOrgAddress = auctionorgaddress
          @AuctionOrgTaxID = auctionorgtaxid
          @AuctionOrgBankAccount = auctionorgbankaccount
          @AuctionOrgPhone = auctionorgphone
          @Issuer = issuer
          @TaxCode = taxcode
          @MachineSerialNumber = machineserialnumber
          @MachineCode = machinecode
          @MachineNumber = machinenumber
        end

        def deserialize(params)
          @Title = params['Title']
          @QRCodeMark = params['QRCodeMark']
          @Code = params['Code']
          @Number = params['Number']
          @Date = params['Date']
          @Total = params['Total']
          @TotalCn = params['TotalCn']
          @Seller = params['Seller']
          @SellerTel = params['SellerTel']
          @SellerTaxID = params['SellerTaxID']
          @SellerAddress = params['SellerAddress']
          @Buyer = params['Buyer']
          @BuyerID = params['BuyerID']
          @BuyerAddress = params['BuyerAddress']
          @BuyerTel = params['BuyerTel']
          @CompanyName = params['CompanyName']
          @CompanyTaxID = params['CompanyTaxID']
          @CompanyBankAccount = params['CompanyBankAccount']
          @CompanyTel = params['CompanyTel']
          @CompanyAddress = params['CompanyAddress']
          @TransferAdministrationName = params['TransferAdministrationName']
          @LicensePlate = params['LicensePlate']
          @RegistrationNumber = params['RegistrationNumber']
          @VIN = params['VIN']
          @VehicleModel = params['VehicleModel']
          @Kind = params['Kind']
          @Province = params['Province']
          @City = params['City']
          @VehicleType = params['VehicleType']
          @Remark = params['Remark']
          @FormType = params['FormType']
          @FormName = params['FormName']
          @CompanySealMark = params['CompanySealMark']
          @AuctionOrgName = params['AuctionOrgName']
          @AuctionOrgAddress = params['AuctionOrgAddress']
          @AuctionOrgTaxID = params['AuctionOrgTaxID']
          @AuctionOrgBankAccount = params['AuctionOrgBankAccount']
          @AuctionOrgPhone = params['AuctionOrgPhone']
          @Issuer = params['Issuer']
          @TaxCode = params['TaxCode']
          @MachineSerialNumber = params['MachineSerialNumber']
          @MachineCode = params['MachineCode']
          @MachineNumber = params['MachineNumber']
        end
      end

      # 二手车销售统一发票信息
      class UsedVehicleInvoiceInfo < TencentCloud::Common::AbstractModel
        # @param TaxBureau: <p>所属税局</p>
        # @type TaxBureau: String
        # @param Buyer: <p>买方单位/个人</p>
        # @type Buyer: String
        # @param BuyerNo: <p>买方单位代码/身份证号码</p>
        # @type BuyerNo: String
        # @param BuyerAddress: <p>买方单位/个人地址</p>
        # @type BuyerAddress: String
        # @param BuyerTel: <p>买方单位电话</p>
        # @type BuyerTel: String
        # @param Seller: <p>卖方单位/个人</p>
        # @type Seller: String
        # @param SellerNo: <p>卖方单位代码/身份证号码</p>
        # @type SellerNo: String
        # @param SellerAddress: <p>卖方单位/个人地址</p>
        # @type SellerAddress: String
        # @param SellerTel: <p>卖方单位电话</p>
        # @type SellerTel: String
        # @param VehicleLicenseNo: <p>车牌照号</p>
        # @type VehicleLicenseNo: String
        # @param RegisterNo: <p>登记证号</p>
        # @type RegisterNo: String
        # @param VehicleIdentifyNo: <p>车架号/车辆识别代码</p>
        # @type VehicleIdentifyNo: String
        # @param ManagementOffice: <p>转入地车辆管理所名称</p>
        # @type ManagementOffice: String
        # @param VehicleTotalPrice: <p>车价合计</p>
        # @type VehicleTotalPrice: String
        # @param Auctioneer: <p>经营、拍卖单位</p>
        # @type Auctioneer: String
        # @param AuctioneerAddress: <p>经营、拍卖单位地址</p>
        # @type AuctioneerAddress: String
        # @param AuctioneerTaxpayerNum: <p>经营、拍卖单位纳税人识别号</p>
        # @type AuctioneerTaxpayerNum: String
        # @param AuctioneerBankAccount: <p>经营、拍卖单位开户银行、账号</p>
        # @type AuctioneerBankAccount: String
        # @param AuctioneerTel: <p>经营、拍卖单位电话</p>
        # @type AuctioneerTel: String
        # @param Market: <p>二手车市场</p>
        # @type Market: String
        # @param MarketTaxpayerNum: <p>二手车市场纳税人识别号</p>
        # @type MarketTaxpayerNum: String
        # @param MarketAddress: <p>二手车市场地址</p>
        # @type MarketAddress: String
        # @param MarketBankAccount: <p>二手车市场开户银行账号</p>
        # @type MarketBankAccount: String
        # @param MarketTel: <p>二手车市场电话</p>
        # @type MarketTel: String
        # @param VehicleTotalPriceCN: <p>车价合计中文大写</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VehicleTotalPriceCN: String
        # @param InvoiceRiskLevel: <p>发票风险等级</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InvoiceRiskLevel: String
        # @param CarType: <p>车辆类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CarType: String
        # @param PlateModel: <p>厂牌型号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PlateModel: String
        # @param AbandonerName: <p>作废人</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AbandonerName: String
        # @param AbandonDate: <p>作废日期</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AbandonDate: String
        # @param IssuerType: <p>开票方类型：1 经营单位，2 拍卖单位，03 二手车市场。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IssuerType: String
        # @param IssuerTaxCode: <p>开票方纳税人识别号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IssuerTaxCode: String
        # @param CustomCode: <p>自行编码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomCode: String
        # @param TaxClassifyCode: <p>商品编码</p>
        # @type TaxClassifyCode: String
        # @param ZeroTaxRateMark: <p>零税率标识：空：非零税率，0：出口零税，1：免税，2：不征税，3 普通零税率</p>
        # @type ZeroTaxRateMark: String

        attr_accessor :TaxBureau, :Buyer, :BuyerNo, :BuyerAddress, :BuyerTel, :Seller, :SellerNo, :SellerAddress, :SellerTel, :VehicleLicenseNo, :RegisterNo, :VehicleIdentifyNo, :ManagementOffice, :VehicleTotalPrice, :Auctioneer, :AuctioneerAddress, :AuctioneerTaxpayerNum, :AuctioneerBankAccount, :AuctioneerTel, :Market, :MarketTaxpayerNum, :MarketAddress, :MarketBankAccount, :MarketTel, :VehicleTotalPriceCN, :InvoiceRiskLevel, :CarType, :PlateModel, :AbandonerName, :AbandonDate, :IssuerType, :IssuerTaxCode, :CustomCode, :TaxClassifyCode, :ZeroTaxRateMark

        def initialize(taxbureau=nil, buyer=nil, buyerno=nil, buyeraddress=nil, buyertel=nil, seller=nil, sellerno=nil, selleraddress=nil, sellertel=nil, vehiclelicenseno=nil, registerno=nil, vehicleidentifyno=nil, managementoffice=nil, vehicletotalprice=nil, auctioneer=nil, auctioneeraddress=nil, auctioneertaxpayernum=nil, auctioneerbankaccount=nil, auctioneertel=nil, market=nil, markettaxpayernum=nil, marketaddress=nil, marketbankaccount=nil, markettel=nil, vehicletotalpricecn=nil, invoicerisklevel=nil, cartype=nil, platemodel=nil, abandonername=nil, abandondate=nil, issuertype=nil, issuertaxcode=nil, customcode=nil, taxclassifycode=nil, zerotaxratemark=nil)
          @TaxBureau = taxbureau
          @Buyer = buyer
          @BuyerNo = buyerno
          @BuyerAddress = buyeraddress
          @BuyerTel = buyertel
          @Seller = seller
          @SellerNo = sellerno
          @SellerAddress = selleraddress
          @SellerTel = sellertel
          @VehicleLicenseNo = vehiclelicenseno
          @RegisterNo = registerno
          @VehicleIdentifyNo = vehicleidentifyno
          @ManagementOffice = managementoffice
          @VehicleTotalPrice = vehicletotalprice
          @Auctioneer = auctioneer
          @AuctioneerAddress = auctioneeraddress
          @AuctioneerTaxpayerNum = auctioneertaxpayernum
          @AuctioneerBankAccount = auctioneerbankaccount
          @AuctioneerTel = auctioneertel
          @Market = market
          @MarketTaxpayerNum = markettaxpayernum
          @MarketAddress = marketaddress
          @MarketBankAccount = marketbankaccount
          @MarketTel = markettel
          @VehicleTotalPriceCN = vehicletotalpricecn
          @InvoiceRiskLevel = invoicerisklevel
          @CarType = cartype
          @PlateModel = platemodel
          @AbandonerName = abandonername
          @AbandonDate = abandondate
          @IssuerType = issuertype
          @IssuerTaxCode = issuertaxcode
          @CustomCode = customcode
          @TaxClassifyCode = taxclassifycode
          @ZeroTaxRateMark = zerotaxratemark
        end

        def deserialize(params)
          @TaxBureau = params['TaxBureau']
          @Buyer = params['Buyer']
          @BuyerNo = params['BuyerNo']
          @BuyerAddress = params['BuyerAddress']
          @BuyerTel = params['BuyerTel']
          @Seller = params['Seller']
          @SellerNo = params['SellerNo']
          @SellerAddress = params['SellerAddress']
          @SellerTel = params['SellerTel']
          @VehicleLicenseNo = params['VehicleLicenseNo']
          @RegisterNo = params['RegisterNo']
          @VehicleIdentifyNo = params['VehicleIdentifyNo']
          @ManagementOffice = params['ManagementOffice']
          @VehicleTotalPrice = params['VehicleTotalPrice']
          @Auctioneer = params['Auctioneer']
          @AuctioneerAddress = params['AuctioneerAddress']
          @AuctioneerTaxpayerNum = params['AuctioneerTaxpayerNum']
          @AuctioneerBankAccount = params['AuctioneerBankAccount']
          @AuctioneerTel = params['AuctioneerTel']
          @Market = params['Market']
          @MarketTaxpayerNum = params['MarketTaxpayerNum']
          @MarketAddress = params['MarketAddress']
          @MarketBankAccount = params['MarketBankAccount']
          @MarketTel = params['MarketTel']
          @VehicleTotalPriceCN = params['VehicleTotalPriceCN']
          @InvoiceRiskLevel = params['InvoiceRiskLevel']
          @CarType = params['CarType']
          @PlateModel = params['PlateModel']
          @AbandonerName = params['AbandonerName']
          @AbandonDate = params['AbandonDate']
          @IssuerType = params['IssuerType']
          @IssuerTaxCode = params['IssuerTaxCode']
          @CustomCode = params['CustomCode']
          @TaxClassifyCode = params['TaxClassifyCode']
          @ZeroTaxRateMark = params['ZeroTaxRateMark']
        end
      end

      # value信息组
      class Value < TencentCloud::Common::AbstractModel
        # @param AutoContent: 自动识别的字段内容
        # @type AutoContent: String
        # @param Coord: 四点坐标
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Coord: :class:`Tencentcloud::Ocr.v20181119.models.Polygon`
        # @param PageIndex: 页数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageIndex: String

        attr_accessor :AutoContent, :Coord, :PageIndex

        def initialize(autocontent=nil, coord=nil, pageindex=nil)
          @AutoContent = autocontent
          @Coord = coord
          @PageIndex = pageindex
        end

        def deserialize(params)
          @AutoContent = params['AutoContent']
          unless params['Coord'].nil?
            @Coord = Polygon.new
            @Coord.deserialize(params['Coord'])
          end
          @PageIndex = params['PageIndex']
        end
      end

      # 电子发票返回值
      class VatElectronicInfo < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Number: 发票号码
        # @type Number: String
        # @param Date: 开票日期
        # @type Date: String
        # @param PretaxAmount: 税前金额
        # @type PretaxAmount: String
        # @param Tax: 合计税额
        # @type Tax: String
        # @param Total: 价税合计（小写）
        # @type Total: String
        # @param TotalCn: 价税合计（大写）
        # @type TotalCn: String
        # @param Seller: 销售方名称
        # @type Seller: String
        # @param SellerTaxID: 销售方纳税人识别号
        # @type SellerTaxID: String
        # @param Buyer: 购买方名称
        # @type Buyer: String
        # @param BuyerTaxID: 购买方纳税人识别号
        # @type BuyerTaxID: String
        # @param Issuer: 开票人
        # @type Issuer: String
        # @param Remark: 备注
        # @type Remark: String
        # @param SubTotal: 小计金额
        # @type SubTotal: String
        # @param SubTax: 小计税额
        # @type SubTax: String
        # @param VatElectronicItems: 电子发票详细条目信息
        # @type VatElectronicItems: Array
        # @param ServiceTypeLabel: 业务类型标志
        # @type ServiceTypeLabel: String
        # @param TotalCnMark: 价税合计(大写)前符号
        # @type TotalCnMark: String
        # @param TotalMark: 价税合计(小写)前字样
        # @type TotalMark: String
        # @param PretaxAmountMark: 合计金额前字样
        # @type PretaxAmountMark: String
        # @param TaxMark: 合计税额前字样
        # @type TaxMark: String
        # @param CompanySealMark: 是否有公司印章（0：没有，1：有）
        # @type CompanySealMark: Integer
        # @param InvoicePageIndex: 全电类型的多页pdf票据中，支持输出票面页码：当前第几页，一共第几页。
        # @type InvoicePageIndex: String

        attr_accessor :Title, :Number, :Date, :PretaxAmount, :Tax, :Total, :TotalCn, :Seller, :SellerTaxID, :Buyer, :BuyerTaxID, :Issuer, :Remark, :SubTotal, :SubTax, :VatElectronicItems, :ServiceTypeLabel, :TotalCnMark, :TotalMark, :PretaxAmountMark, :TaxMark, :CompanySealMark, :InvoicePageIndex

        def initialize(title=nil, number=nil, date=nil, pretaxamount=nil, tax=nil, total=nil, totalcn=nil, seller=nil, sellertaxid=nil, buyer=nil, buyertaxid=nil, issuer=nil, remark=nil, subtotal=nil, subtax=nil, vatelectronicitems=nil, servicetypelabel=nil, totalcnmark=nil, totalmark=nil, pretaxamountmark=nil, taxmark=nil, companysealmark=nil, invoicepageindex=nil)
          @Title = title
          @Number = number
          @Date = date
          @PretaxAmount = pretaxamount
          @Tax = tax
          @Total = total
          @TotalCn = totalcn
          @Seller = seller
          @SellerTaxID = sellertaxid
          @Buyer = buyer
          @BuyerTaxID = buyertaxid
          @Issuer = issuer
          @Remark = remark
          @SubTotal = subtotal
          @SubTax = subtax
          @VatElectronicItems = vatelectronicitems
          @ServiceTypeLabel = servicetypelabel
          @TotalCnMark = totalcnmark
          @TotalMark = totalmark
          @PretaxAmountMark = pretaxamountmark
          @TaxMark = taxmark
          @CompanySealMark = companysealmark
          @InvoicePageIndex = invoicepageindex
        end

        def deserialize(params)
          @Title = params['Title']
          @Number = params['Number']
          @Date = params['Date']
          @PretaxAmount = params['PretaxAmount']
          @Tax = params['Tax']
          @Total = params['Total']
          @TotalCn = params['TotalCn']
          @Seller = params['Seller']
          @SellerTaxID = params['SellerTaxID']
          @Buyer = params['Buyer']
          @BuyerTaxID = params['BuyerTaxID']
          @Issuer = params['Issuer']
          @Remark = params['Remark']
          @SubTotal = params['SubTotal']
          @SubTax = params['SubTax']
          unless params['VatElectronicItems'].nil?
            @VatElectronicItems = []
            params['VatElectronicItems'].each do |i|
              vatelectroniciteminfo_tmp = VatElectronicItemInfo.new
              vatelectroniciteminfo_tmp.deserialize(i)
              @VatElectronicItems << vatelectroniciteminfo_tmp
            end
          end
          @ServiceTypeLabel = params['ServiceTypeLabel']
          @TotalCnMark = params['TotalCnMark']
          @TotalMark = params['TotalMark']
          @PretaxAmountMark = params['PretaxAmountMark']
          @TaxMark = params['TaxMark']
          @CompanySealMark = params['CompanySealMark']
          @InvoicePageIndex = params['InvoicePageIndex']
        end
      end

      # 电子发票详细条目信息
      class VatElectronicItemInfo < TencentCloud::Common::AbstractModel
        # @param Name: <p>项目名称</p>
        # @type Name: String
        # @param Quantity: <p>数量</p>
        # @type Quantity: String
        # @param Specification: <p>规格型号</p>
        # @type Specification: String
        # @param Price: <p>单价</p>
        # @type Price: String
        # @param Total: <p>金额</p>
        # @type Total: String
        # @param TaxRate: <p>税率</p>
        # @type TaxRate: String
        # @param Tax: <p>税额</p>
        # @type Tax: String
        # @param Unit: <p>单位</p>
        # @type Unit: String
        # @param VehicleType: <p>运输工具类型</p>
        # @type VehicleType: String
        # @param VehicleBrand: <p>运输工具牌号</p>
        # @type VehicleBrand: String
        # @param DeparturePlace: <p>起始地</p>
        # @type DeparturePlace: String
        # @param ArrivalPlace: <p>到达地</p>
        # @type ArrivalPlace: String
        # @param TransportItemsName: <p>运输货物名称，仅货物运输服务发票返回</p>
        # @type TransportItemsName: String
        # @param PlaceOfBuildingService: <p>建筑服务发生地，仅建筑发票返回</p>
        # @type PlaceOfBuildingService: String
        # @param BuildingName: <p>建筑项目名称，仅建筑发票返回</p>
        # @type BuildingName: String
        # @param EstateNumber: <p>产权证书/不动产权证号，仅不动产经营租赁服务发票返回</p>
        # @type EstateNumber: String
        # @param AreaUnit: <p>面积单位，仅不动产经营租赁服务发票返回</p>
        # @type AreaUnit: String
        # @param Traveler: <p>出行人，仅旅客运输服务发票返回</p>
        # @type Traveler: String
        # @param TravelerID: <p>有效身份证件号，仅旅客运输服务发票返回</p>
        # @type TravelerID: String
        # @param TravelDate: <p>出行日期，仅旅客运输服务发票返回</p>
        # @type TravelDate: String
        # @param TravelLevel: <p>等级，仅旅客运输服务发票返回</p>
        # @type TravelLevel: String
        # @param DateStart: <p>通行日期起</p>
        # @type DateStart: String
        # @param DateEnd: <p>通行日期止</p>
        # @type DateEnd: String
        # @param VinNo: <p>车架号</p>
        # @type VinNo: String

        attr_accessor :Name, :Quantity, :Specification, :Price, :Total, :TaxRate, :Tax, :Unit, :VehicleType, :VehicleBrand, :DeparturePlace, :ArrivalPlace, :TransportItemsName, :PlaceOfBuildingService, :BuildingName, :EstateNumber, :AreaUnit, :Traveler, :TravelerID, :TravelDate, :TravelLevel, :DateStart, :DateEnd, :VinNo

        def initialize(name=nil, quantity=nil, specification=nil, price=nil, total=nil, taxrate=nil, tax=nil, unit=nil, vehicletype=nil, vehiclebrand=nil, departureplace=nil, arrivalplace=nil, transportitemsname=nil, placeofbuildingservice=nil, buildingname=nil, estatenumber=nil, areaunit=nil, traveler=nil, travelerid=nil, traveldate=nil, travellevel=nil, datestart=nil, dateend=nil, vinno=nil)
          @Name = name
          @Quantity = quantity
          @Specification = specification
          @Price = price
          @Total = total
          @TaxRate = taxrate
          @Tax = tax
          @Unit = unit
          @VehicleType = vehicletype
          @VehicleBrand = vehiclebrand
          @DeparturePlace = departureplace
          @ArrivalPlace = arrivalplace
          @TransportItemsName = transportitemsname
          @PlaceOfBuildingService = placeofbuildingservice
          @BuildingName = buildingname
          @EstateNumber = estatenumber
          @AreaUnit = areaunit
          @Traveler = traveler
          @TravelerID = travelerid
          @TravelDate = traveldate
          @TravelLevel = travellevel
          @DateStart = datestart
          @DateEnd = dateend
          @VinNo = vinno
        end

        def deserialize(params)
          @Name = params['Name']
          @Quantity = params['Quantity']
          @Specification = params['Specification']
          @Price = params['Price']
          @Total = params['Total']
          @TaxRate = params['TaxRate']
          @Tax = params['Tax']
          @Unit = params['Unit']
          @VehicleType = params['VehicleType']
          @VehicleBrand = params['VehicleBrand']
          @DeparturePlace = params['DeparturePlace']
          @ArrivalPlace = params['ArrivalPlace']
          @TransportItemsName = params['TransportItemsName']
          @PlaceOfBuildingService = params['PlaceOfBuildingService']
          @BuildingName = params['BuildingName']
          @EstateNumber = params['EstateNumber']
          @AreaUnit = params['AreaUnit']
          @Traveler = params['Traveler']
          @TravelerID = params['TravelerID']
          @TravelDate = params['TravelDate']
          @TravelLevel = params['TravelLevel']
          @DateStart = params['DateStart']
          @DateEnd = params['DateEnd']
          @VinNo = params['VinNo']
        end
      end

      # 增值税发票、购车发票、全电发票的基础要素字段信息。
      class VatInvoice < TencentCloud::Common::AbstractModel
        # @param Code: <p>发票代码</p>
        # @type Code: String
        # @param Number: <p>发票号码</p>
        # @type Number: String
        # @param Date: <p>开票日期</p>
        # @type Date: String
        # @param BuyerName: <p>购方抬头<br>通用机打发票类型时不返回</p>
        # @type BuyerName: String
        # @param BuyerTaxCode: <p>购方税号<br>通用机打发票类型时不返回</p>
        # @type BuyerTaxCode: String
        # @param BuyerAddressPhone: <p>购方地址电话<br>通用机打发票类型做不返回</p>
        # @type BuyerAddressPhone: String
        # @param BuyerBankAccount: <p>购方银行账号<br>通用机打发票类型时不返回</p>
        # @type BuyerBankAccount: String
        # @param SellerName: <p>销方名称</p>
        # @type SellerName: String
        # @param SellerTaxCode: <p>销方税号</p>
        # @type SellerTaxCode: String
        # @param SellerAddressPhone: <p>销方地址电话</p>
        # @type SellerAddressPhone: String
        # @param SellerBankAccount: <p>销方银行账号</p>
        # @type SellerBankAccount: String
        # @param Remark: <p>备注</p>
        # @type Remark: String
        # @param MachineNo: <p>机器编码</p>
        # @type MachineNo: String
        # @param Type: <p>票种类型<br>01：增值税专用发票，<br>02：货运运输业增值税专用发票，<br>03：机动车销售统一发票，<br>04：增值税普通发票，<br>08：增值税电子专用发票（含全电，全电仅新版接口支持），<br>09：全电发票，<br>0901：全电纸质发票(增值税专用发票)，<br>0903：全电纸质(机动车销售统一发票)，<br>0904：全电纸质发票(增值税普通发票)，<br>0910：电子发票(普通发票)，<br>0915：全电纸质(二手车销售统一发票)，<br>0920：电子发票(增值税专用发票)，<br>0930：电子发票(机动车销售统一发票)，<br>0940：电子发票(二手车销售统一发票)，<br>10：增值税电子普通发票（含全电，全电仅新版接口支持），<br>11：增值税普通发票（卷式），<br>14：增值税电子（通行费）发票，<br>15：二手车销售统一发票，<br>32：深圳区块链发票，<br>61：电子发票（航空运输电子客票行程单），<br>8208：电子发票(通行费发票)，<br>83：电子发票(铁路电子客票)，<br>100：区块链发票，<br>101：财政票据，<br>102：通用电子发票，<br>103：车辆通行费</p>
        # @type Type: String
        # @param ElectronicType: <p>具体的全电发票类型：01: 全电专用发票；02：全电普通发票；03：全电火车票；04：全电机票行程单</p>
        # @type ElectronicType: String
        # @param CheckCode: <p>检验码</p>
        # @type CheckCode: String
        # @param IsAbandoned: <p>是否作废（红冲）是否作废（红冲）<br>Y：已作废，N：未作废，H：红冲，HP：部分红冲，HF：全额红冲</p>
        # @type IsAbandoned: String
        # @param HasSellerList: <p>是否有销货清单<br>Y: 有清单 N：无清单<br>卷票无</p>
        # @type HasSellerList: String
        # @param SellerListTitle: <p>销货清单标题</p>
        # @type SellerListTitle: String
        # @param SellerListTax: <p>销货清单税额</p>
        # @type SellerListTax: String
        # @param AmountWithoutTax: <p>不含税金额</p>
        # @type AmountWithoutTax: String
        # @param TaxAmount: <p>税额</p>
        # @type TaxAmount: String
        # @param AmountWithTax: <p>含税金额</p>
        # @type AmountWithTax: String
        # @param Items: <p>项目明细</p>
        # @type Items: Array
        # @param TaxBureau: <p>所属税局</p>
        # @type TaxBureau: String
        # @param TrafficFreeFlag: <p>通行费标志:Y、是;N、否</p>
        # @type TrafficFreeFlag: String
        # @param RedLetterInvoiceMark: <p>是否为红票</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RedLetterInvoiceMark: Boolean
        # @param IssuingTypeMark: <p>开具类型标识（0: 委托代开，1：自开，2：代开，3：代办退税</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IssuingTypeMark: Integer
        # @param SellerAgentName: <p>代开销售方名称</p>
        # @type SellerAgentName: String
        # @param SellerAgentTaxID: <p>代开销售方税号</p>
        # @type SellerAgentTaxID: String
        # @param RegionCode: <p>地区代码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RegionCode: String
        # @param ReviewerName: <p>复核人</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReviewerName: String
        # @param IssuerName: <p>开票人</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IssuerName: String
        # @param PayeeName: <p>收款人</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PayeeName: String
        # @param MachineCode: <p>开票机号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MachineCode: String
        # @param TaxControlCode: <p>税控码/密码区</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaxControlCode: String
        # @param AmountWithTaxCN: <p>价税合计（中文大写）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AmountWithTaxCN: String
        # @param TaxRate: <p>税率</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaxRate: String
        # @param SpecialTicketCode: <p>特殊票种代码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SpecialTicketCode: String
        # @param RedLetterInvoices: <p>红字发票信息列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RedLetterInvoices: Array
        # @param FullElectronicType: <p>全电类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FullElectronicType: String
        # @param OfdUrl: <p>OFD版式文件下载链接</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OfdUrl: String
        # @param PdfUrl: <p>PDF版式文件下载链接</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PdfUrl: String
        # @param OriginalCode: <p>原发票代码，对应蓝字发票代码。</p>
        # @type OriginalCode: String
        # @param OriginalNumber: <p>原发票号码，对应蓝字发票号码。</p>
        # @type OriginalNumber: String

        attr_accessor :Code, :Number, :Date, :BuyerName, :BuyerTaxCode, :BuyerAddressPhone, :BuyerBankAccount, :SellerName, :SellerTaxCode, :SellerAddressPhone, :SellerBankAccount, :Remark, :MachineNo, :Type, :ElectronicType, :CheckCode, :IsAbandoned, :HasSellerList, :SellerListTitle, :SellerListTax, :AmountWithoutTax, :TaxAmount, :AmountWithTax, :Items, :TaxBureau, :TrafficFreeFlag, :RedLetterInvoiceMark, :IssuingTypeMark, :SellerAgentName, :SellerAgentTaxID, :RegionCode, :ReviewerName, :IssuerName, :PayeeName, :MachineCode, :TaxControlCode, :AmountWithTaxCN, :TaxRate, :SpecialTicketCode, :RedLetterInvoices, :FullElectronicType, :OfdUrl, :PdfUrl, :OriginalCode, :OriginalNumber

        def initialize(code=nil, number=nil, date=nil, buyername=nil, buyertaxcode=nil, buyeraddressphone=nil, buyerbankaccount=nil, sellername=nil, sellertaxcode=nil, selleraddressphone=nil, sellerbankaccount=nil, remark=nil, machineno=nil, type=nil, electronictype=nil, checkcode=nil, isabandoned=nil, hassellerlist=nil, sellerlisttitle=nil, sellerlisttax=nil, amountwithouttax=nil, taxamount=nil, amountwithtax=nil, items=nil, taxbureau=nil, trafficfreeflag=nil, redletterinvoicemark=nil, issuingtypemark=nil, selleragentname=nil, selleragenttaxid=nil, regioncode=nil, reviewername=nil, issuername=nil, payeename=nil, machinecode=nil, taxcontrolcode=nil, amountwithtaxcn=nil, taxrate=nil, specialticketcode=nil, redletterinvoices=nil, fullelectronictype=nil, ofdurl=nil, pdfurl=nil, originalcode=nil, originalnumber=nil)
          @Code = code
          @Number = number
          @Date = date
          @BuyerName = buyername
          @BuyerTaxCode = buyertaxcode
          @BuyerAddressPhone = buyeraddressphone
          @BuyerBankAccount = buyerbankaccount
          @SellerName = sellername
          @SellerTaxCode = sellertaxcode
          @SellerAddressPhone = selleraddressphone
          @SellerBankAccount = sellerbankaccount
          @Remark = remark
          @MachineNo = machineno
          @Type = type
          @ElectronicType = electronictype
          @CheckCode = checkcode
          @IsAbandoned = isabandoned
          @HasSellerList = hassellerlist
          @SellerListTitle = sellerlisttitle
          @SellerListTax = sellerlisttax
          @AmountWithoutTax = amountwithouttax
          @TaxAmount = taxamount
          @AmountWithTax = amountwithtax
          @Items = items
          @TaxBureau = taxbureau
          @TrafficFreeFlag = trafficfreeflag
          @RedLetterInvoiceMark = redletterinvoicemark
          @IssuingTypeMark = issuingtypemark
          @SellerAgentName = selleragentname
          @SellerAgentTaxID = selleragenttaxid
          @RegionCode = regioncode
          @ReviewerName = reviewername
          @IssuerName = issuername
          @PayeeName = payeename
          @MachineCode = machinecode
          @TaxControlCode = taxcontrolcode
          @AmountWithTaxCN = amountwithtaxcn
          @TaxRate = taxrate
          @SpecialTicketCode = specialticketcode
          @RedLetterInvoices = redletterinvoices
          @FullElectronicType = fullelectronictype
          @OfdUrl = ofdurl
          @PdfUrl = pdfurl
          @OriginalCode = originalcode
          @OriginalNumber = originalnumber
        end

        def deserialize(params)
          @Code = params['Code']
          @Number = params['Number']
          @Date = params['Date']
          @BuyerName = params['BuyerName']
          @BuyerTaxCode = params['BuyerTaxCode']
          @BuyerAddressPhone = params['BuyerAddressPhone']
          @BuyerBankAccount = params['BuyerBankAccount']
          @SellerName = params['SellerName']
          @SellerTaxCode = params['SellerTaxCode']
          @SellerAddressPhone = params['SellerAddressPhone']
          @SellerBankAccount = params['SellerBankAccount']
          @Remark = params['Remark']
          @MachineNo = params['MachineNo']
          @Type = params['Type']
          @ElectronicType = params['ElectronicType']
          @CheckCode = params['CheckCode']
          @IsAbandoned = params['IsAbandoned']
          @HasSellerList = params['HasSellerList']
          @SellerListTitle = params['SellerListTitle']
          @SellerListTax = params['SellerListTax']
          @AmountWithoutTax = params['AmountWithoutTax']
          @TaxAmount = params['TaxAmount']
          @AmountWithTax = params['AmountWithTax']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              vatinvoiceitem_tmp = VatInvoiceItem.new
              vatinvoiceitem_tmp.deserialize(i)
              @Items << vatinvoiceitem_tmp
            end
          end
          @TaxBureau = params['TaxBureau']
          @TrafficFreeFlag = params['TrafficFreeFlag']
          @RedLetterInvoiceMark = params['RedLetterInvoiceMark']
          @IssuingTypeMark = params['IssuingTypeMark']
          @SellerAgentName = params['SellerAgentName']
          @SellerAgentTaxID = params['SellerAgentTaxID']
          @RegionCode = params['RegionCode']
          @ReviewerName = params['ReviewerName']
          @IssuerName = params['IssuerName']
          @PayeeName = params['PayeeName']
          @MachineCode = params['MachineCode']
          @TaxControlCode = params['TaxControlCode']
          @AmountWithTaxCN = params['AmountWithTaxCN']
          @TaxRate = params['TaxRate']
          @SpecialTicketCode = params['SpecialTicketCode']
          unless params['RedLetterInvoices'].nil?
            @RedLetterInvoices = []
            params['RedLetterInvoices'].each do |i|
              redletterinvoiceitem_tmp = RedLetterInvoiceItem.new
              redletterinvoiceitem_tmp.deserialize(i)
              @RedLetterInvoices << redletterinvoiceitem_tmp
            end
          end
          @FullElectronicType = params['FullElectronicType']
          @OfdUrl = params['OfdUrl']
          @PdfUrl = params['PdfUrl']
          @OriginalCode = params['OriginalCode']
          @OriginalNumber = params['OriginalNumber']
        end
      end

      # 发票商品
      class VatInvoiceGoodsInfo < TencentCloud::Common::AbstractModel
        # @param Item: 项目名称
        # @type Item: String
        # @param Specification: 规格型号
        # @type Specification: String
        # @param MeasurementDimension: 单位
        # @type MeasurementDimension: String
        # @param Price: 价格
        # @type Price: String
        # @param Quantity: 数量
        # @type Quantity: String
        # @param Amount: 金额
        # @type Amount: String
        # @param TaxScheme: 税率(如6%、免税)
        # @type TaxScheme: String
        # @param TaxAmount: 税额
        # @type TaxAmount: String

        attr_accessor :Item, :Specification, :MeasurementDimension, :Price, :Quantity, :Amount, :TaxScheme, :TaxAmount

        def initialize(item=nil, specification=nil, measurementdimension=nil, price=nil, quantity=nil, amount=nil, taxscheme=nil, taxamount=nil)
          @Item = item
          @Specification = specification
          @MeasurementDimension = measurementdimension
          @Price = price
          @Quantity = quantity
          @Amount = amount
          @TaxScheme = taxscheme
          @TaxAmount = taxamount
        end

        def deserialize(params)
          @Item = params['Item']
          @Specification = params['Specification']
          @MeasurementDimension = params['MeasurementDimension']
          @Price = params['Price']
          @Quantity = params['Quantity']
          @Amount = params['Amount']
          @TaxScheme = params['TaxScheme']
          @TaxAmount = params['TaxAmount']
        end
      end

      # 增值税发票返回值
      class VatInvoiceInfo < TencentCloud::Common::AbstractModel
        # @param CheckCode: 校验码
        # @type CheckCode: String
        # @param FormType: 发票联次
        # @type FormType: String
        # @param TravelTax: 车船税
        # @type TravelTax: String
        # @param BuyerAddrTel: 购买方地址电话
        # @type BuyerAddrTel: String
        # @param BuyerBankAccount: 购买方银行账号
        # @type BuyerBankAccount: String
        # @param CompanySealContent: 公司印章内容
        # @type CompanySealContent: String
        # @param TaxSealContent: 税务局章内容
        # @type TaxSealContent: String
        # @param ServiceName: 服务类型
        # @type ServiceName: String
        # @param City: 市
        # @type City: String
        # @param QRCodeMark: 是否存在二维码（0：没有，1：有）
        # @type QRCodeMark: Integer
        # @param AgentMark: 是否有代开标记（0：没有，1：有）
        # @type AgentMark: Integer
        # @param TransitMark: 是否有通行费标记（0：没有，1：有）
        # @type TransitMark: Integer
        # @param OilMark: 是否有成品油标记（0：没有，1：有）
        # @type OilMark: Integer
        # @param Title: 发票名称
        # @type Title: String
        # @param Kind: 发票消费类型
        # @type Kind: String
        # @param Code: 发票代码
        # @type Code: String
        # @param Number: 发票号码
        # @type Number: String
        # @param NumberConfirm: 机打发票号码
        # @type NumberConfirm: String
        # @param Date: 开票日期
        # @type Date: String
        # @param Total: 价税合计（小写）
        # @type Total: String
        # @param TotalCn: 价税合计（大写）
        # @type TotalCn: String
        # @param PretaxAmount: 税前金额
        # @type PretaxAmount: String
        # @param Tax: 合计税额
        # @type Tax: String
        # @param MachineCode: 机器编号
        # @type MachineCode: String
        # @param Ciphertext: 密码区
        # @type Ciphertext: String
        # @param Remark: 备注
        # @type Remark: String
        # @param Seller: 销售方名称
        # @type Seller: String
        # @param SellerTaxID: 销售方纳税人识别号
        # @type SellerTaxID: String
        # @param SellerAddrTel: 销售方地址电话
        # @type SellerAddrTel: String
        # @param SellerBankAccount: 销售方银行账号
        # @type SellerBankAccount: String
        # @param Buyer: 购买方名称
        # @type Buyer: String
        # @param BuyerTaxID: 购买方纳税人识别号
        # @type BuyerTaxID: String
        # @param CompanySealMark: 是否有公司印章（0：没有，1：有）
        # @type CompanySealMark: Integer
        # @param Issuer: 开票人
        # @type Issuer: String
        # @param Reviewer: 复核人
        # @type Reviewer: String
        # @param Province: 省
        # @type Province: String
        # @param VatInvoiceItemInfos: 增值税发票项目信息
        # @type VatInvoiceItemInfos: Array
        # @param CodeConfirm: 机打发票代码
        # @type CodeConfirm: String
        # @param Receiptor: 收款人
        # @type Receiptor: String
        # @param ElectronicFullMark: 是否有全电纸质票（0：没有，1：有）
        # @type ElectronicFullMark: Integer
        # @param ElectronicFullNumber: 全电号码
        # @type ElectronicFullNumber: String
        # @param FormName: 发票联名
        # @type FormName: String
        # @param BlockChainMark: 是否有区块链标记（0：没有，1：有）
        # @type BlockChainMark: Integer
        # @param AcquisitionMark: 是否有收购标记（0：没有，1：有）
        # @type AcquisitionMark: Integer
        # @param SubTotal: 小计金额
        # @type SubTotal: String
        # @param SubTax: 小计税额
        # @type SubTax: String

        attr_accessor :CheckCode, :FormType, :TravelTax, :BuyerAddrTel, :BuyerBankAccount, :CompanySealContent, :TaxSealContent, :ServiceName, :City, :QRCodeMark, :AgentMark, :TransitMark, :OilMark, :Title, :Kind, :Code, :Number, :NumberConfirm, :Date, :Total, :TotalCn, :PretaxAmount, :Tax, :MachineCode, :Ciphertext, :Remark, :Seller, :SellerTaxID, :SellerAddrTel, :SellerBankAccount, :Buyer, :BuyerTaxID, :CompanySealMark, :Issuer, :Reviewer, :Province, :VatInvoiceItemInfos, :CodeConfirm, :Receiptor, :ElectronicFullMark, :ElectronicFullNumber, :FormName, :BlockChainMark, :AcquisitionMark, :SubTotal, :SubTax

        def initialize(checkcode=nil, formtype=nil, traveltax=nil, buyeraddrtel=nil, buyerbankaccount=nil, companysealcontent=nil, taxsealcontent=nil, servicename=nil, city=nil, qrcodemark=nil, agentmark=nil, transitmark=nil, oilmark=nil, title=nil, kind=nil, code=nil, number=nil, numberconfirm=nil, date=nil, total=nil, totalcn=nil, pretaxamount=nil, tax=nil, machinecode=nil, ciphertext=nil, remark=nil, seller=nil, sellertaxid=nil, selleraddrtel=nil, sellerbankaccount=nil, buyer=nil, buyertaxid=nil, companysealmark=nil, issuer=nil, reviewer=nil, province=nil, vatinvoiceiteminfos=nil, codeconfirm=nil, receiptor=nil, electronicfullmark=nil, electronicfullnumber=nil, formname=nil, blockchainmark=nil, acquisitionmark=nil, subtotal=nil, subtax=nil)
          @CheckCode = checkcode
          @FormType = formtype
          @TravelTax = traveltax
          @BuyerAddrTel = buyeraddrtel
          @BuyerBankAccount = buyerbankaccount
          @CompanySealContent = companysealcontent
          @TaxSealContent = taxsealcontent
          @ServiceName = servicename
          @City = city
          @QRCodeMark = qrcodemark
          @AgentMark = agentmark
          @TransitMark = transitmark
          @OilMark = oilmark
          @Title = title
          @Kind = kind
          @Code = code
          @Number = number
          @NumberConfirm = numberconfirm
          @Date = date
          @Total = total
          @TotalCn = totalcn
          @PretaxAmount = pretaxamount
          @Tax = tax
          @MachineCode = machinecode
          @Ciphertext = ciphertext
          @Remark = remark
          @Seller = seller
          @SellerTaxID = sellertaxid
          @SellerAddrTel = selleraddrtel
          @SellerBankAccount = sellerbankaccount
          @Buyer = buyer
          @BuyerTaxID = buyertaxid
          @CompanySealMark = companysealmark
          @Issuer = issuer
          @Reviewer = reviewer
          @Province = province
          @VatInvoiceItemInfos = vatinvoiceiteminfos
          @CodeConfirm = codeconfirm
          @Receiptor = receiptor
          @ElectronicFullMark = electronicfullmark
          @ElectronicFullNumber = electronicfullnumber
          @FormName = formname
          @BlockChainMark = blockchainmark
          @AcquisitionMark = acquisitionmark
          @SubTotal = subtotal
          @SubTax = subtax
        end

        def deserialize(params)
          @CheckCode = params['CheckCode']
          @FormType = params['FormType']
          @TravelTax = params['TravelTax']
          @BuyerAddrTel = params['BuyerAddrTel']
          @BuyerBankAccount = params['BuyerBankAccount']
          @CompanySealContent = params['CompanySealContent']
          @TaxSealContent = params['TaxSealContent']
          @ServiceName = params['ServiceName']
          @City = params['City']
          @QRCodeMark = params['QRCodeMark']
          @AgentMark = params['AgentMark']
          @TransitMark = params['TransitMark']
          @OilMark = params['OilMark']
          @Title = params['Title']
          @Kind = params['Kind']
          @Code = params['Code']
          @Number = params['Number']
          @NumberConfirm = params['NumberConfirm']
          @Date = params['Date']
          @Total = params['Total']
          @TotalCn = params['TotalCn']
          @PretaxAmount = params['PretaxAmount']
          @Tax = params['Tax']
          @MachineCode = params['MachineCode']
          @Ciphertext = params['Ciphertext']
          @Remark = params['Remark']
          @Seller = params['Seller']
          @SellerTaxID = params['SellerTaxID']
          @SellerAddrTel = params['SellerAddrTel']
          @SellerBankAccount = params['SellerBankAccount']
          @Buyer = params['Buyer']
          @BuyerTaxID = params['BuyerTaxID']
          @CompanySealMark = params['CompanySealMark']
          @Issuer = params['Issuer']
          @Reviewer = params['Reviewer']
          @Province = params['Province']
          unless params['VatInvoiceItemInfos'].nil?
            @VatInvoiceItemInfos = []
            params['VatInvoiceItemInfos'].each do |i|
              vatinvoiceiteminfo_tmp = VatInvoiceItemInfo.new
              vatinvoiceiteminfo_tmp.deserialize(i)
              @VatInvoiceItemInfos << vatinvoiceiteminfo_tmp
            end
          end
          @CodeConfirm = params['CodeConfirm']
          @Receiptor = params['Receiptor']
          @ElectronicFullMark = params['ElectronicFullMark']
          @ElectronicFullNumber = params['ElectronicFullNumber']
          @FormName = params['FormName']
          @BlockChainMark = params['BlockChainMark']
          @AcquisitionMark = params['AcquisitionMark']
          @SubTotal = params['SubTotal']
          @SubTax = params['SubTax']
        end
      end

      # 增值税发票项目明细
      class VatInvoiceItem < TencentCloud::Common::AbstractModel
        # @param LineNo: <p>行号</p>
        # @type LineNo: String
        # @param Name: <p>名称</p>
        # @type Name: String
        # @param Spec: <p>规格</p>
        # @type Spec: String
        # @param Unit: <p>单位</p>
        # @type Unit: String
        # @param Quantity: <p>数量</p>
        # @type Quantity: String
        # @param UnitPrice: <p>单价</p>
        # @type UnitPrice: String
        # @param AmountWithoutTax: <p>不含税金额</p>
        # @type AmountWithoutTax: String
        # @param TaxRate: <p>税率</p>
        # @type TaxRate: String
        # @param TaxAmount: <p>税额</p>
        # @type TaxAmount: String
        # @param TaxClassifyCode: <p>税收分类编码</p>
        # @type TaxClassifyCode: String
        # @param VehicleType: <p>运输工具类型</p>
        # @type VehicleType: String
        # @param VehicleBrand: <p>运输工具牌号</p>
        # @type VehicleBrand: String
        # @param DeparturePlace: <p>起始地</p>
        # @type DeparturePlace: String
        # @param ArrivalPlace: <p>到达地</p>
        # @type ArrivalPlace: String
        # @param TransportItemsName: <p>运输货物名称</p>
        # @type TransportItemsName: String
        # @param ConstructionPlace: <p>建筑服务发生地</p>
        # @type ConstructionPlace: String
        # @param ConstructionName: <p>建筑项目名称</p>
        # @type ConstructionName: String
        # @param OriginalTaxRate: <p>原始税率</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OriginalTaxRate: String
        # @param OriginalTaxAmount: <p>原始税额</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OriginalTaxAmount: String
        # @param ZeroTaxRateMark: <p>零税率标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ZeroTaxRateMark: String
        # @param TaxIncludedUnitPrice: <p>含税单价</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaxIncludedUnitPrice: String
        # @param TaxIncludedAmount: <p>含税金额</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaxIncludedAmount: Float

        attr_accessor :LineNo, :Name, :Spec, :Unit, :Quantity, :UnitPrice, :AmountWithoutTax, :TaxRate, :TaxAmount, :TaxClassifyCode, :VehicleType, :VehicleBrand, :DeparturePlace, :ArrivalPlace, :TransportItemsName, :ConstructionPlace, :ConstructionName, :OriginalTaxRate, :OriginalTaxAmount, :ZeroTaxRateMark, :TaxIncludedUnitPrice, :TaxIncludedAmount

        def initialize(lineno=nil, name=nil, spec=nil, unit=nil, quantity=nil, unitprice=nil, amountwithouttax=nil, taxrate=nil, taxamount=nil, taxclassifycode=nil, vehicletype=nil, vehiclebrand=nil, departureplace=nil, arrivalplace=nil, transportitemsname=nil, constructionplace=nil, constructionname=nil, originaltaxrate=nil, originaltaxamount=nil, zerotaxratemark=nil, taxincludedunitprice=nil, taxincludedamount=nil)
          @LineNo = lineno
          @Name = name
          @Spec = spec
          @Unit = unit
          @Quantity = quantity
          @UnitPrice = unitprice
          @AmountWithoutTax = amountwithouttax
          @TaxRate = taxrate
          @TaxAmount = taxamount
          @TaxClassifyCode = taxclassifycode
          @VehicleType = vehicletype
          @VehicleBrand = vehiclebrand
          @DeparturePlace = departureplace
          @ArrivalPlace = arrivalplace
          @TransportItemsName = transportitemsname
          @ConstructionPlace = constructionplace
          @ConstructionName = constructionname
          @OriginalTaxRate = originaltaxrate
          @OriginalTaxAmount = originaltaxamount
          @ZeroTaxRateMark = zerotaxratemark
          @TaxIncludedUnitPrice = taxincludedunitprice
          @TaxIncludedAmount = taxincludedamount
        end

        def deserialize(params)
          @LineNo = params['LineNo']
          @Name = params['Name']
          @Spec = params['Spec']
          @Unit = params['Unit']
          @Quantity = params['Quantity']
          @UnitPrice = params['UnitPrice']
          @AmountWithoutTax = params['AmountWithoutTax']
          @TaxRate = params['TaxRate']
          @TaxAmount = params['TaxAmount']
          @TaxClassifyCode = params['TaxClassifyCode']
          @VehicleType = params['VehicleType']
          @VehicleBrand = params['VehicleBrand']
          @DeparturePlace = params['DeparturePlace']
          @ArrivalPlace = params['ArrivalPlace']
          @TransportItemsName = params['TransportItemsName']
          @ConstructionPlace = params['ConstructionPlace']
          @ConstructionName = params['ConstructionName']
          @OriginalTaxRate = params['OriginalTaxRate']
          @OriginalTaxAmount = params['OriginalTaxAmount']
          @ZeroTaxRateMark = params['ZeroTaxRateMark']
          @TaxIncludedUnitPrice = params['TaxIncludedUnitPrice']
          @TaxIncludedAmount = params['TaxIncludedAmount']
        end
      end

      # 增值税发票项目信息
      class VatInvoiceItemInfo < TencentCloud::Common::AbstractModel
        # @param Name: 项目名称
        # @type Name: String
        # @param Specification: 规格型号
        # @type Specification: String
        # @param Unit: 单位
        # @type Unit: String
        # @param Quantity: 数量
        # @type Quantity: String
        # @param Price: 单价
        # @type Price: String
        # @param Total: 金额
        # @type Total: String
        # @param TaxRate: 税率
        # @type TaxRate: String
        # @param Tax: 税额
        # @type Tax: String
        # @param DateStart: 通行日期起
        # @type DateStart: String
        # @param DateEnd: 通行日期止
        # @type DateEnd: String
        # @param LicensePlate: 车牌号
        # @type LicensePlate: String
        # @param VehicleType: 车辆类型
        # @type VehicleType: String
        # @param SerialNumber: 序号
        # @type SerialNumber: String

        attr_accessor :Name, :Specification, :Unit, :Quantity, :Price, :Total, :TaxRate, :Tax, :DateStart, :DateEnd, :LicensePlate, :VehicleType, :SerialNumber

        def initialize(name=nil, specification=nil, unit=nil, quantity=nil, price=nil, total=nil, taxrate=nil, tax=nil, datestart=nil, dateend=nil, licenseplate=nil, vehicletype=nil, serialnumber=nil)
          @Name = name
          @Specification = specification
          @Unit = unit
          @Quantity = quantity
          @Price = price
          @Total = total
          @TaxRate = taxrate
          @Tax = tax
          @DateStart = datestart
          @DateEnd = dateend
          @LicensePlate = licenseplate
          @VehicleType = vehicletype
          @SerialNumber = serialnumber
        end

        def deserialize(params)
          @Name = params['Name']
          @Specification = params['Specification']
          @Unit = params['Unit']
          @Quantity = params['Quantity']
          @Price = params['Price']
          @Total = params['Total']
          @TaxRate = params['TaxRate']
          @Tax = params['Tax']
          @DateStart = params['DateStart']
          @DateEnd = params['DateEnd']
          @LicensePlate = params['LicensePlate']
          @VehicleType = params['VehicleType']
          @SerialNumber = params['SerialNumber']
        end
      end

      # VatInvoiceOCR请求参数结构体
      class VatInvoiceOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片/PDF的 Base64 值。支持的文件格式：PNG、JPG、JPEG、PDF，暂不支持 GIF 格式。支持的图片/PDF大小：所下载文件经Base64编码后不超过 10M。文件下载时间不超过 3 秒。支持的图片像素：需介于20-10000px之间。输入参数 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片/PDF的 Url 地址。支持的文件格式：PNG、JPG、JPEG、PDF，暂不支持 GIF 格式。支持的图片/PDF大小：所下载文件经 Base64 编码后不超过 10M。文件下载时间不超过 3 秒。支持的图片像素：需介于20-10000px之间。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param IsPdf: 是否开启PDF识别，默认值为false，开启后可同时支持图片和PDF的识别。
        # @type IsPdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer

        attr_accessor :ImageBase64, :ImageUrl, :IsPdf, :PdfPageNumber

        def initialize(imagebase64=nil, imageurl=nil, ispdf=nil, pdfpagenumber=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
        end
      end

      # VatInvoiceOCR返回参数结构体
      class VatInvoiceOCRResponse < TencentCloud::Common::AbstractModel
        # @param VatInvoiceInfos: 检测到的文本信息，具体内容请点击左侧链接。
        # @type VatInvoiceInfos: Array
        # @param Items: 明细条目。VatInvoiceInfos中关于明细项的具体条目。
        # @type Items: Array
        # @param PdfPageSize: 默认值为0。如果图片为PDF时，返回PDF的总页数。
        # @type PdfPageSize: Integer
        # @param Angle: 图片旋转角度（角度制），文本的水平方向为0°；顺时针为正，逆时针为负。点击查看<a href="https://cloud.tencent.com/document/product/866/45139">如何纠正倾斜文本</a>
        # @type Angle: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VatInvoiceInfos, :Items, :PdfPageSize, :Angle, :RequestId

        def initialize(vatinvoiceinfos=nil, items=nil, pdfpagesize=nil, angle=nil, requestid=nil)
          @VatInvoiceInfos = vatinvoiceinfos
          @Items = items
          @PdfPageSize = pdfpagesize
          @Angle = angle
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['VatInvoiceInfos'].nil?
            @VatInvoiceInfos = []
            params['VatInvoiceInfos'].each do |i|
              textvatinvoice_tmp = TextVatInvoice.new
              textvatinvoice_tmp.deserialize(i)
              @VatInvoiceInfos << textvatinvoice_tmp
            end
          end
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              vatinvoiceitem_tmp = VatInvoiceItem.new
              vatinvoiceitem_tmp.deserialize(i)
              @Items << vatinvoiceitem_tmp
            end
          end
          @PdfPageSize = params['PdfPageSize']
          @Angle = params['Angle']
          @RequestId = params['RequestId']
        end
      end

      # 增值税普通发票(卷票)
      class VatInvoiceRoll < TencentCloud::Common::AbstractModel
        # @param Title: 发票名称
        # @type Title: String
        # @param Code: 发票代码
        # @type Code: String
        # @param Number: 发票号码
        # @type Number: String
        # @param NumberConfirm: 机打发票号码
        # @type NumberConfirm: String
        # @param Date: 开票日期
        # @type Date: String
        # @param CheckCode: 校验码
        # @type CheckCode: String
        # @param Seller: 销售方名称
        # @type Seller: String
        # @param SellerTaxID: 销售方纳税人识别号
        # @type SellerTaxID: String
        # @param Buyer: 购买方名称
        # @type Buyer: String
        # @param BuyerTaxID: 购买方纳税人识别号
        # @type BuyerTaxID: String
        # @param Category: 种类
        # @type Category: String
        # @param Total: 价税合计（小写）
        # @type Total: String
        # @param TotalCn: 价税合计（大写）
        # @type TotalCn: String
        # @param Kind: 发票消费类型
        # @type Kind: String
        # @param Province: 省
        # @type Province: String
        # @param City: 市
        # @type City: String
        # @param CompanySealMark: 是否有公司印章（0：没有，1：有）
        # @type CompanySealMark: Integer
        # @param QRCodeMark: 是否存在二维码（1：有，0：无）
        # @type QRCodeMark: Integer
        # @param ServiceName: 服务类型
        # @type ServiceName: String
        # @param CompanySealContent: 公司印章内容
        # @type CompanySealContent: String
        # @param TaxSealContent: 税务局章内容
        # @type TaxSealContent: String
        # @param VatRollItems: 条目
        # @type VatRollItems: Array

        attr_accessor :Title, :Code, :Number, :NumberConfirm, :Date, :CheckCode, :Seller, :SellerTaxID, :Buyer, :BuyerTaxID, :Category, :Total, :TotalCn, :Kind, :Province, :City, :CompanySealMark, :QRCodeMark, :ServiceName, :CompanySealContent, :TaxSealContent, :VatRollItems

        def initialize(title=nil, code=nil, number=nil, numberconfirm=nil, date=nil, checkcode=nil, seller=nil, sellertaxid=nil, buyer=nil, buyertaxid=nil, category=nil, total=nil, totalcn=nil, kind=nil, province=nil, city=nil, companysealmark=nil, qrcodemark=nil, servicename=nil, companysealcontent=nil, taxsealcontent=nil, vatrollitems=nil)
          @Title = title
          @Code = code
          @Number = number
          @NumberConfirm = numberconfirm
          @Date = date
          @CheckCode = checkcode
          @Seller = seller
          @SellerTaxID = sellertaxid
          @Buyer = buyer
          @BuyerTaxID = buyertaxid
          @Category = category
          @Total = total
          @TotalCn = totalcn
          @Kind = kind
          @Province = province
          @City = city
          @CompanySealMark = companysealmark
          @QRCodeMark = qrcodemark
          @ServiceName = servicename
          @CompanySealContent = companysealcontent
          @TaxSealContent = taxsealcontent
          @VatRollItems = vatrollitems
        end

        def deserialize(params)
          @Title = params['Title']
          @Code = params['Code']
          @Number = params['Number']
          @NumberConfirm = params['NumberConfirm']
          @Date = params['Date']
          @CheckCode = params['CheckCode']
          @Seller = params['Seller']
          @SellerTaxID = params['SellerTaxID']
          @Buyer = params['Buyer']
          @BuyerTaxID = params['BuyerTaxID']
          @Category = params['Category']
          @Total = params['Total']
          @TotalCn = params['TotalCn']
          @Kind = params['Kind']
          @Province = params['Province']
          @City = params['City']
          @CompanySealMark = params['CompanySealMark']
          @QRCodeMark = params['QRCodeMark']
          @ServiceName = params['ServiceName']
          @CompanySealContent = params['CompanySealContent']
          @TaxSealContent = params['TaxSealContent']
          unless params['VatRollItems'].nil?
            @VatRollItems = []
            params['VatRollItems'].each do |i|
              vatrollitem_tmp = VatRollItem.new
              vatrollitem_tmp.deserialize(i)
              @VatRollItems << vatrollitem_tmp
            end
          end
        end
      end

      # 发票人员信息
      class VatInvoiceUserInfo < TencentCloud::Common::AbstractModel
        # @param Name: 名称
        # @type Name: String
        # @param TaxId: 纳税人识别号
        # @type TaxId: String
        # @param AddrTel: 地 址、电 话
        # @type AddrTel: String
        # @param FinancialAccount: 开户行及账号
        # @type FinancialAccount: String

        attr_accessor :Name, :TaxId, :AddrTel, :FinancialAccount

        def initialize(name=nil, taxid=nil, addrtel=nil, financialaccount=nil)
          @Name = name
          @TaxId = taxid
          @AddrTel = addrtel
          @FinancialAccount = financialaccount
        end

        def deserialize(params)
          @Name = params['Name']
          @TaxId = params['TaxId']
          @AddrTel = params['AddrTel']
          @FinancialAccount = params['FinancialAccount']
        end
      end

      # VatInvoiceVerifyNew请求参数结构体
      class VatInvoiceVerifyNewRequest < TencentCloud::Common::AbstractModel
        # @param InvoiceNo: 发票号码，8位、20位（全电票）
        # @type InvoiceNo: String
        # @param InvoiceDate: 开票日期（不支持当天发票查询，支持五年以内开具的发票），格式：“YYYY-MM-DD”，如：2019-12-20。
        # @type InvoiceDate: String
        # @param InvoiceCode: 发票代码（10或12 位），全电发票为空。查验超过5次后当日无法再查。
        # @type InvoiceCode: String
        # @param InvoiceKind: 票种类型 01:增值税专用发票， 02:货运运输业增值税专用发 票， 03:机动车销售统一发票， 04:增值税普通发票， 08:增值税电子专用发票(含全电)， 10:增值税电子普通发票(含全电)， 11:增值税普通发票(卷式)， 14:增值税电子(通行费)发 票， 15:二手车销售统一发票，16:财务发票， 32:深圳区块链发票(云南区块链因业务调整现已下线)。
        # @type InvoiceKind: String
        # @param CheckCode: 校验码后 6 位，增值税普通发票、增值税电子普通发票、增值税普通发票(卷式)、增值税电子普通发票(通行费)、全电纸质发票（增值税普通发票）、财政票据时必填;
        # 区块链为 5 位
        # @type CheckCode: String
        # @param Amount: 不含税金额，增值税专用发票、增值税电子专用发票、机动车销售统一发票、二手车销售统一发票、区块链发票、财政发票时必填; 全电发票为价税合计(含税金额)
        # @type Amount: String
        # @param RegionCode: 地区编码，通用机打电子发票时必填。
        # 广东:4400，浙江:3300
        # @type RegionCode: String
        # @param SellerTaxCode: 销方税号，通用机打电子发票必填，区块链发票时必填
        # @type SellerTaxCode: String
        # @param EnableCommonElectronic: 是否开启通用机打电子发票，默认为关闭。
        # @type EnableCommonElectronic: Boolean
        # @param EnableTodayInvoice: 是否允许查验当日发票，默认值为false。请注意，发票从开具到录入税局需要一定的时间来更新和验证发票信息，打开后仅支持查验已成功录入到税局中的当日发票。
        # @type EnableTodayInvoice: Boolean

        attr_accessor :InvoiceNo, :InvoiceDate, :InvoiceCode, :InvoiceKind, :CheckCode, :Amount, :RegionCode, :SellerTaxCode, :EnableCommonElectronic, :EnableTodayInvoice

        def initialize(invoiceno=nil, invoicedate=nil, invoicecode=nil, invoicekind=nil, checkcode=nil, amount=nil, regioncode=nil, sellertaxcode=nil, enablecommonelectronic=nil, enabletodayinvoice=nil)
          @InvoiceNo = invoiceno
          @InvoiceDate = invoicedate
          @InvoiceCode = invoicecode
          @InvoiceKind = invoicekind
          @CheckCode = checkcode
          @Amount = amount
          @RegionCode = regioncode
          @SellerTaxCode = sellertaxcode
          @EnableCommonElectronic = enablecommonelectronic
          @EnableTodayInvoice = enabletodayinvoice
        end

        def deserialize(params)
          @InvoiceNo = params['InvoiceNo']
          @InvoiceDate = params['InvoiceDate']
          @InvoiceCode = params['InvoiceCode']
          @InvoiceKind = params['InvoiceKind']
          @CheckCode = params['CheckCode']
          @Amount = params['Amount']
          @RegionCode = params['RegionCode']
          @SellerTaxCode = params['SellerTaxCode']
          @EnableCommonElectronic = params['EnableCommonElectronic']
          @EnableTodayInvoice = params['EnableTodayInvoice']
        end
      end

      # VatInvoiceVerifyNew返回参数结构体
      class VatInvoiceVerifyNewResponse < TencentCloud::Common::AbstractModel
        # @param Invoice: 增值税发票、购车发票、全电发票的基础要素字段信息。
        # @type Invoice: :class:`Tencentcloud::Ocr.v20181119.models.VatInvoice`
        # @param VehicleInvoiceInfo: 机动车销售统一发票详细字段信息。
        # @type VehicleInvoiceInfo: :class:`Tencentcloud::Ocr.v20181119.models.VehicleInvoiceInfo`
        # @param UsedVehicleInvoiceInfo: 二手车销售统一发票详细字段信息。
        # @type UsedVehicleInvoiceInfo: :class:`Tencentcloud::Ocr.v20181119.models.UsedVehicleInvoiceInfo`
        # @param PassInvoiceInfoList: 通行费发票详细字段信息。
        # @type PassInvoiceInfoList: Array
        # @param ElectronicTrainTicket: 全电发票（铁路电子客票）详细字段信息。
        # @type ElectronicTrainTicket: :class:`Tencentcloud::Ocr.v20181119.models.ElectronicTrainTicket`
        # @param ElectronicAirTransport: 全电发票（航空运输电子客票行程单）详细字段信息。
        # @type ElectronicAirTransport: :class:`Tencentcloud::Ocr.v20181119.models.ElectronicAirTransport`
        # @param FinancialBill: 财政发票详细字段信息
        # @type FinancialBill: :class:`Tencentcloud::Ocr.v20181119.models.FinancialBill`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Invoice, :VehicleInvoiceInfo, :UsedVehicleInvoiceInfo, :PassInvoiceInfoList, :ElectronicTrainTicket, :ElectronicAirTransport, :FinancialBill, :RequestId

        def initialize(invoice=nil, vehicleinvoiceinfo=nil, usedvehicleinvoiceinfo=nil, passinvoiceinfolist=nil, electronictrainticket=nil, electronicairtransport=nil, financialbill=nil, requestid=nil)
          @Invoice = invoice
          @VehicleInvoiceInfo = vehicleinvoiceinfo
          @UsedVehicleInvoiceInfo = usedvehicleinvoiceinfo
          @PassInvoiceInfoList = passinvoiceinfolist
          @ElectronicTrainTicket = electronictrainticket
          @ElectronicAirTransport = electronicairtransport
          @FinancialBill = financialbill
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Invoice'].nil?
            @Invoice = VatInvoice.new
            @Invoice.deserialize(params['Invoice'])
          end
          unless params['VehicleInvoiceInfo'].nil?
            @VehicleInvoiceInfo = VehicleInvoiceInfo.new
            @VehicleInvoiceInfo.deserialize(params['VehicleInvoiceInfo'])
          end
          unless params['UsedVehicleInvoiceInfo'].nil?
            @UsedVehicleInvoiceInfo = UsedVehicleInvoiceInfo.new
            @UsedVehicleInvoiceInfo.deserialize(params['UsedVehicleInvoiceInfo'])
          end
          unless params['PassInvoiceInfoList'].nil?
            @PassInvoiceInfoList = []
            params['PassInvoiceInfoList'].each do |i|
              passinvoiceinfo_tmp = PassInvoiceInfo.new
              passinvoiceinfo_tmp.deserialize(i)
              @PassInvoiceInfoList << passinvoiceinfo_tmp
            end
          end
          unless params['ElectronicTrainTicket'].nil?
            @ElectronicTrainTicket = ElectronicTrainTicket.new
            @ElectronicTrainTicket.deserialize(params['ElectronicTrainTicket'])
          end
          unless params['ElectronicAirTransport'].nil?
            @ElectronicAirTransport = ElectronicAirTransport.new
            @ElectronicAirTransport.deserialize(params['ElectronicAirTransport'])
          end
          unless params['FinancialBill'].nil?
            @FinancialBill = FinancialBill.new
            @FinancialBill.deserialize(params['FinancialBill'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 增值税普通发票（卷票）条目
      class VatRollItem < TencentCloud::Common::AbstractModel
        # @param Name: 项目名称
        # @type Name: String
        # @param Quantity: 数量
        # @type Quantity: String
        # @param Price: 单价
        # @type Price: String
        # @param Total: 金额
        # @type Total: String

        attr_accessor :Name, :Quantity, :Price, :Total

        def initialize(name=nil, quantity=nil, price=nil, total=nil)
          @Name = name
          @Quantity = quantity
          @Price = price
          @Total = total
        end

        def deserialize(params)
          @Name = params['Name']
          @Quantity = params['Quantity']
          @Price = params['Price']
          @Total = params['Total']
        end
      end

      # 机动车销售统一发票信息
      class VehicleInvoiceInfo < TencentCloud::Common::AbstractModel
        # @param CarType: <p>车辆类型</p>
        # @type CarType: String
        # @param PlateModel: <p>厂牌型号</p>
        # @type PlateModel: String
        # @param ProduceAddress: <p>产地</p>
        # @type ProduceAddress: String
        # @param CertificateNo: <p>合格证号</p>
        # @type CertificateNo: String
        # @param ImportNo: <p>进口证明书号</p>
        # @type ImportNo: String
        # @param VinNo: <p>LSVCA2NP9HN0xxxxx</p>
        # @type VinNo: String
        # @param PayTaxesNo: <p>完税证书号</p>
        # @type PayTaxesNo: String
        # @param Tonnage: <p>吨位</p>
        # @type Tonnage: String
        # @param LimitCount: <p>限乘人数</p>
        # @type LimitCount: String
        # @param EngineNo: <p>发动机号码</p>
        # @type EngineNo: String
        # @param BizCheckFormNo: <p>商检单号</p>
        # @type BizCheckFormNo: String
        # @param TaxtationOrgCode: <p>主管税务机关代码</p>
        # @type TaxtationOrgCode: String
        # @param TaxtationOrgName: <p>主管税务机关名称</p>
        # @type TaxtationOrgName: String
        # @param MotorTaxRate: <p>税率</p>
        # @type MotorTaxRate: String
        # @param MotorBankName: <p>银行账号</p>
        # @type MotorBankName: String
        # @param MotorBankAccount: <p>开户行</p>
        # @type MotorBankAccount: String
        # @param SellerAddress: <p>销售地址</p>
        # @type SellerAddress: String
        # @param SellerTel: <p>销售电话</p>
        # @type SellerTel: String
        # @param BuyerNo: <p>购方身份证</p>
        # @type BuyerNo: String

        attr_accessor :CarType, :PlateModel, :ProduceAddress, :CertificateNo, :ImportNo, :VinNo, :PayTaxesNo, :Tonnage, :LimitCount, :EngineNo, :BizCheckFormNo, :TaxtationOrgCode, :TaxtationOrgName, :MotorTaxRate, :MotorBankName, :MotorBankAccount, :SellerAddress, :SellerTel, :BuyerNo

        def initialize(cartype=nil, platemodel=nil, produceaddress=nil, certificateno=nil, importno=nil, vinno=nil, paytaxesno=nil, tonnage=nil, limitcount=nil, engineno=nil, bizcheckformno=nil, taxtationorgcode=nil, taxtationorgname=nil, motortaxrate=nil, motorbankname=nil, motorbankaccount=nil, selleraddress=nil, sellertel=nil, buyerno=nil)
          @CarType = cartype
          @PlateModel = platemodel
          @ProduceAddress = produceaddress
          @CertificateNo = certificateno
          @ImportNo = importno
          @VinNo = vinno
          @PayTaxesNo = paytaxesno
          @Tonnage = tonnage
          @LimitCount = limitcount
          @EngineNo = engineno
          @BizCheckFormNo = bizcheckformno
          @TaxtationOrgCode = taxtationorgcode
          @TaxtationOrgName = taxtationorgname
          @MotorTaxRate = motortaxrate
          @MotorBankName = motorbankname
          @MotorBankAccount = motorbankaccount
          @SellerAddress = selleraddress
          @SellerTel = sellertel
          @BuyerNo = buyerno
        end

        def deserialize(params)
          @CarType = params['CarType']
          @PlateModel = params['PlateModel']
          @ProduceAddress = params['ProduceAddress']
          @CertificateNo = params['CertificateNo']
          @ImportNo = params['ImportNo']
          @VinNo = params['VinNo']
          @PayTaxesNo = params['PayTaxesNo']
          @Tonnage = params['Tonnage']
          @LimitCount = params['LimitCount']
          @EngineNo = params['EngineNo']
          @BizCheckFormNo = params['BizCheckFormNo']
          @TaxtationOrgCode = params['TaxtationOrgCode']
          @TaxtationOrgName = params['TaxtationOrgName']
          @MotorTaxRate = params['MotorTaxRate']
          @MotorBankName = params['MotorBankName']
          @MotorBankAccount = params['MotorBankAccount']
          @SellerAddress = params['SellerAddress']
          @SellerTel = params['SellerTel']
          @BuyerNo = params['BuyerNo']
        end
      end

      # VehicleLicenseOCR请求参数结构体
      class VehicleLicenseOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。要求图片经Base64编码后不超过 7M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。
        # 图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。要求图片经Base64编码后不超过 7M，分辨率建议500*800以上，支持PNG、JPG、JPEG、BMP格式。建议卡片部分占据图片2/3以上。图片下载时间不超过 3 秒。
        # 建议图片存储于腾讯云，可保障更高的下载速度和稳定性。
        # @type ImageUrl: String
        # @param CardSide: FRONT 为行驶证主页正面（有红色印章的一面），
        # BACK 为行驶证副页正面（有号码号牌的一面），
        # DOUBLE 为行驶证主页正面和副页正面。
        # 默认值为：FRONT。
        # @type CardSide: String
        # @param TractorCardSide: FRONT为行驶证主页正面（有红色印章的一面），BACK 为拖拉机行驶证副页正面识别
        # @type TractorCardSide: String

        attr_accessor :ImageBase64, :ImageUrl, :CardSide, :TractorCardSide

        def initialize(imagebase64=nil, imageurl=nil, cardside=nil, tractorcardside=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @CardSide = cardside
          @TractorCardSide = tractorcardside
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @CardSide = params['CardSide']
          @TractorCardSide = params['TractorCardSide']
        end
      end

      # VehicleLicenseOCR返回参数结构体
      class VehicleLicenseOCRResponse < TencentCloud::Common::AbstractModel
        # @param FrontInfo: 行驶证主页正面的识别结果，CardSide 为 FRONT。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrontInfo: :class:`Tencentcloud::Ocr.v20181119.models.TextVehicleFront`
        # @param BackInfo: 行驶证副页正面的识别结果，CardSide 为 BACK。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BackInfo: :class:`Tencentcloud::Ocr.v20181119.models.TextVehicleBack`
        # @param RecognizeWarnCode: Code 告警码列表和释义：
        # -9102  复印件告警
        # -9103  翻拍件告警
        # -9104  反光告警
        # -9105  模糊告警
        # -9106  边框不完整告警
        # 注：告警码可以同时存在多个
        # @type RecognizeWarnCode: Array
        # @param RecognizeWarnMsg: 告警码说明：
        # WARN_DRIVER_LICENSE_COPY_CARD 复印件告警
        # WARN_DRIVER_LICENSE_SCREENED_CARD 翻拍件告警
        # WARN_DRIVER_LICENSE_REFLECTION 反光告警
        # WARN_DRIVER_LICENSE_BLUR 模糊告警
        # WARN_DRIVER_LICENSE_BORDER_INCOMPLETE 边框不完整告警
        # 注：告警信息可以同时存在多个
        # @type RecognizeWarnMsg: Array
        # @param VehicleLicenseType: 行驶证类型 电子行驶证：Electronic 普通行驶证：Normal
        # @type VehicleLicenseType: String
        # @param TractorBackInfo: 拖拉机行驶证副页正面的识别结果，CardSide 为 BACK。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TractorBackInfo: :class:`Tencentcloud::Ocr.v20181119.models.TextTractorVehicleBack`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FrontInfo, :BackInfo, :RecognizeWarnCode, :RecognizeWarnMsg, :VehicleLicenseType, :TractorBackInfo, :RequestId

        def initialize(frontinfo=nil, backinfo=nil, recognizewarncode=nil, recognizewarnmsg=nil, vehiclelicensetype=nil, tractorbackinfo=nil, requestid=nil)
          @FrontInfo = frontinfo
          @BackInfo = backinfo
          @RecognizeWarnCode = recognizewarncode
          @RecognizeWarnMsg = recognizewarnmsg
          @VehicleLicenseType = vehiclelicensetype
          @TractorBackInfo = tractorbackinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['FrontInfo'].nil?
            @FrontInfo = TextVehicleFront.new
            @FrontInfo.deserialize(params['FrontInfo'])
          end
          unless params['BackInfo'].nil?
            @BackInfo = TextVehicleBack.new
            @BackInfo.deserialize(params['BackInfo'])
          end
          @RecognizeWarnCode = params['RecognizeWarnCode']
          @RecognizeWarnMsg = params['RecognizeWarnMsg']
          @VehicleLicenseType = params['VehicleLicenseType']
          unless params['TractorBackInfo'].nil?
            @TractorBackInfo = TextTractorVehicleBack.new
            @TractorBackInfo.deserialize(params['TractorBackInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 机动车登记证书识别结果
      class VehicleRegCertInfo < TencentCloud::Common::AbstractModel
        # @param Name: <p>识别出的字段名称(关键字)，支持以下字段：<br>【注册登记信息栏/摘要信息栏、转移登记摘要信息栏】<br>车辆型号、车辆识别代号/车架号、发动机号、制造厂名称、轴距、轮胎数、总质量、外廓尺寸、轴数、车辆出厂日期、发证日期、使用性质、车辆获得方式、车辆类型、国产/进口、燃料种类、车身颜色、发动机型号、车辆品牌、编号、转向形式、<br>机动车所有人1、身份证明名称1、号码1、登记机关1、登记日期1<br>机动车所有人2、身份证明名称2、号码2、登记机关2、登记日期2<br>机动车所有人3、身份证明名称3、号码3、登记机关3、登记日期3<br>机动车所有人4、身份证明名称4、号码4、登记机关4、登记日期4<br>机动车所有人5、身份证明名称5、号码5、登记机关5、登记日期5<br>机动车所有人6、身份证明名称6、号码6、登记机关6、登记日期6<br>机动车所有人7、身份证明名称7、号码7、登记机关7、登记日期7<br>【登记栏】<br>机动车登记证书编号、标题（目前支持转让登记、抵押登记、解除抵押）<br>[标题：转让登记]<br>姓名/名称、身份证明名称/号码、获得方式、机动车登记编号、转让登记日期<br>[标题：抵押登记]<br>抵押权人姓名/名称、身份证明名称/号码、抵押登记日期<br>[标题：解除抵押]<br>解除抵押日期</p>
        # @type Name: String
        # @param Value: <p>识别出的字段名称对应的值，也就是字段name对应的字符串结果。</p>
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

      # VehicleRegCertOCR请求参数结构体
      class VehicleRegCertOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。
        # 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。
        # 支持的图片大小：所下载图片经Base64编码后不超过 7M。图片下载时间不超过 3 秒。
        # 图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。
        # 支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。
        # 支持的图片大小：所下载图片经 Base64 编码后不超过 7M。图片下载时间不超过 3 秒。
        # 图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。
        # 非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String

        attr_accessor :ImageBase64, :ImageUrl

        def initialize(imagebase64=nil, imageurl=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
        end
      end

      # VehicleRegCertOCR返回参数结构体
      class VehicleRegCertOCRResponse < TencentCloud::Common::AbstractModel
        # @param VehicleRegCertInfos: 机动车登记证书识别结果，具体内容请点击左侧链接。
        # @type VehicleRegCertInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VehicleRegCertInfos, :RequestId

        def initialize(vehicleregcertinfos=nil, requestid=nil)
          @VehicleRegCertInfos = vehicleregcertinfos
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['VehicleRegCertInfos'].nil?
            @VehicleRegCertInfos = []
            params['VehicleRegCertInfos'].each do |i|
              vehicleregcertinfo_tmp = VehicleRegCertInfo.new
              vehicleregcertinfo_tmp.deserialize(i)
              @VehicleRegCertInfos << vehicleregcertinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # VerifyBizLicenseEnterprise3请求参数结构体
      class VerifyBizLicenseEnterprise3Request < TencentCloud::Common::AbstractModel
        # @param CreditCode: <p>统一社会信用代码</p>
        # @type CreditCode: String
        # @param EntName: <p>企业名称</p>
        # @type EntName: String
        # @param LrName: <p>法人代表</p>
        # @type LrName: String
        # @param VerifyType: <p>核验类型 </p><p>枚举值：</p><ul><li>ENT_2META： 企业名称 、统一社会信用代码</li><li>ENT_3META： 企业名称 、统一社会信用代码 、法人代表名称</li></ul>
        # @type VerifyType: String

        attr_accessor :CreditCode, :EntName, :LrName, :VerifyType

        def initialize(creditcode=nil, entname=nil, lrname=nil, verifytype=nil)
          @CreditCode = creditcode
          @EntName = entname
          @LrName = lrname
          @VerifyType = verifytype
        end

        def deserialize(params)
          @CreditCode = params['CreditCode']
          @EntName = params['EntName']
          @LrName = params['LrName']
          @VerifyType = params['VerifyType']
        end
      end

      # VerifyBizLicenseEnterprise3返回参数结构体
      class VerifyBizLicenseEnterprise3Response < TencentCloud::Common::AbstractModel
        # @param StatusCode: <p>0 成功，计费<br>1 系统异常，不计费<br>2 查询无结果，不计费</p>
        # @type StatusCode: Integer
        # @param VerifyResult: <p>验证结果<br>1：三要素完全匹配<br>0：三要素不完全匹配<br>仅StatusCode为0时返回</p>
        # @type VerifyResult: Integer
        # @param OperatingStatus: <p>企业状态</p><p>枚举值：</p><ul><li>1： 开业（在营）/ 在营</li><li>2： 迁出 / 非在营</li><li>3： 注销</li><li>4： 吊销</li><li>5： 撤销</li><li>6： 停业</li><li>7： 撤销登记</li><li>0： 其他</li><li>/： 无法查询</li></ul><p>企业状态  当VerifyType参数为ENT_2META时，可返回：  0-7,  /   当VerifyType参数为ENT_3META时，可返回  1，2</p>
        # @type OperatingStatus: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :StatusCode, :VerifyResult, :OperatingStatus, :RequestId

        def initialize(statuscode=nil, verifyresult=nil, operatingstatus=nil, requestid=nil)
          @StatusCode = statuscode
          @VerifyResult = verifyresult
          @OperatingStatus = operatingstatus
          @RequestId = requestid
        end

        def deserialize(params)
          @StatusCode = params['StatusCode']
          @VerifyResult = params['VerifyResult']
          @OperatingStatus = params['OperatingStatus']
          @RequestId = params['RequestId']
        end
      end

      # VerifyBizLicenseEnterprise4请求参数结构体
      class VerifyBizLicenseEnterprise4Request < TencentCloud::Common::AbstractModel
        # @param CreditCode: <p>统一社会信用代码</p>
        # @type CreditCode: String
        # @param EntName: <p>企业名称</p>
        # @type EntName: String
        # @param LrName: <p>法人代表</p>
        # @type LrName: String
        # @param IdNum: <p>注册登记证件号码</p>
        # @type IdNum: String
        # @param EncryptedBody: <p>请求体被加密后的密文（Base64 编码）。支持将 CreditCode、EntName、LrName、IdNum 中任意一个、多个或全部字段组成 JSON 后整包加密。启用加密时，本参数与 Encryption 均必填；已加密字段在外层传 &quot;&quot;，其余字段在外层传明文。不加密时无需传入。 示例值：/9j/cpA8uWgtLjDSY.....HmPx1Lt1A==</p>
        # @type EncryptedBody: String
        # @param Encryption: <p>敏感数据加密信息，具体结构见左侧链接。对四要素中任意一个、多个或全部字段进行加密时，本参数与 EncryptedBody 均必填；不加密时无需传入。</p>
        # @type Encryption: :class:`Tencentcloud::Ocr.v20181119.models.Encryption`

        attr_accessor :CreditCode, :EntName, :LrName, :IdNum, :EncryptedBody, :Encryption

        def initialize(creditcode=nil, entname=nil, lrname=nil, idnum=nil, encryptedbody=nil, encryption=nil)
          @CreditCode = creditcode
          @EntName = entname
          @LrName = lrname
          @IdNum = idnum
          @EncryptedBody = encryptedbody
          @Encryption = encryption
        end

        def deserialize(params)
          @CreditCode = params['CreditCode']
          @EntName = params['EntName']
          @LrName = params['LrName']
          @IdNum = params['IdNum']
          @EncryptedBody = params['EncryptedBody']
          unless params['Encryption'].nil?
            @Encryption = Encryption.new
            @Encryption.deserialize(params['Encryption'])
          end
        end
      end

      # VerifyBizLicenseEnterprise4返回参数结构体
      class VerifyBizLicenseEnterprise4Response < TencentCloud::Common::AbstractModel
        # @param StatusCode: <p>请求状态</p><p>枚举值：</p><ul><li>0： 成功，计费</li><li>1： 系统异常，不计费</li></ul>
        # @type StatusCode: Integer
        # @param VerifyResult: <p>验证结果<br>1：四要素完全匹配<br>0：四要素不完全匹配<br>仅StatusCode为0时返回</p>
        # @type VerifyResult: Integer
        # @param IsCreditCodeConsistent: <p>统一社会信用代码是否一致<br>仅StatusCode为0时返回</p>
        # @type IsCreditCodeConsistent: Boolean
        # @param IsEntNameConsistent: <p>企业名称是否一致<br>仅StatusCode为0时返回</p>
        # @type IsEntNameConsistent: Boolean
        # @param IsLrNameConsistent: <p>法人代表是否一致<br>仅StatusCode为0时返回，企业名称与统一社会信用代码均未查得时，固定返回false</p>
        # @type IsLrNameConsistent: Boolean
        # @param IsIdNumConsistent: <p>注册登记证件号码是否一致<br>仅StatusCode为0时返回，企业名称与统一社会信用代码均未查得时，固定返回false</p>
        # @type IsIdNumConsistent: Boolean
        # @param OperatingStatus: <p>经营状态</p><p>枚举值：</p><ul><li>1： 开业（在营）</li><li>2： 迁出</li><li>3： 注销</li><li>4： 吊销</li><li>5： 撤销</li><li>6： 停业</li><li>7： 撤销登记</li><li>0： 其他</li><li>/： 无法查询</li></ul>
        # @type OperatingStatus: String
        # @param OperatingPeriod: <p>营业期限：一般包括营业开始时间和结束时间</p><p>参数格式：yyyy-MM-dd/yyyy-MM-dd</p><p>无固定期限的格式为：yyyy-MM-dd/<br>部分企业历史数据可能为空，将返回：/<br>无法查询，将返回：/</p>
        # @type OperatingPeriod: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :StatusCode, :VerifyResult, :IsCreditCodeConsistent, :IsEntNameConsistent, :IsLrNameConsistent, :IsIdNumConsistent, :OperatingStatus, :OperatingPeriod, :RequestId

        def initialize(statuscode=nil, verifyresult=nil, iscreditcodeconsistent=nil, isentnameconsistent=nil, islrnameconsistent=nil, isidnumconsistent=nil, operatingstatus=nil, operatingperiod=nil, requestid=nil)
          @StatusCode = statuscode
          @VerifyResult = verifyresult
          @IsCreditCodeConsistent = iscreditcodeconsistent
          @IsEntNameConsistent = isentnameconsistent
          @IsLrNameConsistent = islrnameconsistent
          @IsIdNumConsistent = isidnumconsistent
          @OperatingStatus = operatingstatus
          @OperatingPeriod = operatingperiod
          @RequestId = requestid
        end

        def deserialize(params)
          @StatusCode = params['StatusCode']
          @VerifyResult = params['VerifyResult']
          @IsCreditCodeConsistent = params['IsCreditCodeConsistent']
          @IsEntNameConsistent = params['IsEntNameConsistent']
          @IsLrNameConsistent = params['IsLrNameConsistent']
          @IsIdNumConsistent = params['IsIdNumConsistent']
          @OperatingStatus = params['OperatingStatus']
          @OperatingPeriod = params['OperatingPeriod']
          @RequestId = params['RequestId']
        end
      end

      # VerifyGeneralCardWarn请求参数结构体
      class VerifyGeneralCardWarnRequest < TencentCloud::Common::AbstractModel
        # @param CardType: <p>卡证类型参数，仅支持传入下列指定值，请按实际情况选择对应卡证类型，目前支持以下类型：<br><strong>身份证件</strong><br>0101 身份证<br>0102 护照<br><strong>经营证照</strong><br>0201 营业执照<br><strong>权属登记</strong><br>0301 行驶证<br><strong>资格许可</strong><br>0401 驾驶证</p>
        # @type CardType: String
        # @param ImageUrl: <p>图片的 Url 地址。要求图片经Base64编码后不超过 10M。</p>
        # @type ImageUrl: String
        # @param ImageBase64: <p>图片的 Base64 值。要求图片经Base64编码后不超过 10M。</p>
        # @type ImageBase64: String
        # @param ReasoningPrompt: <p>推理 Prompt 模板，默认使用 VLM 对图片进行理解推理，同时支持使用 ${变量名} 进行推理。传入该参数即开启推理流程。</p><p>入参限制：长度限制：1–3000 字符</p>
        # @type ReasoningPrompt: String
        # @param ReasoningConfig: <p>推理输出配置。当 ReasoningPrompt 传入时建议同步传入，未传入时使用默认配置（OutputMode=enum, EnumValues=[&quot;true&quot;,&quot;false&quot;], EnableImageInput=true）。</p>
        # @type ReasoningConfig: :class:`Tencentcloud::Ocr.v20181119.models.ReasoningConfig`
        # @param IgnoreWatermarkCategories: <p>水印提示排除类型，选择出参“水印提示”排除掉的水印类型，不传的话即代表任意水印都会提示。 PhoneCam：手机相机水印  WatermarkCam：水印相机水印</p>
        # @type IgnoreWatermarkCategories: Array

        attr_accessor :CardType, :ImageUrl, :ImageBase64, :ReasoningPrompt, :ReasoningConfig, :IgnoreWatermarkCategories

        def initialize(cardtype=nil, imageurl=nil, imagebase64=nil, reasoningprompt=nil, reasoningconfig=nil, ignorewatermarkcategories=nil)
          @CardType = cardtype
          @ImageUrl = imageurl
          @ImageBase64 = imagebase64
          @ReasoningPrompt = reasoningprompt
          @ReasoningConfig = reasoningconfig
          @IgnoreWatermarkCategories = ignorewatermarkcategories
        end

        def deserialize(params)
          @CardType = params['CardType']
          @ImageUrl = params['ImageUrl']
          @ImageBase64 = params['ImageBase64']
          @ReasoningPrompt = params['ReasoningPrompt']
          unless params['ReasoningConfig'].nil?
            @ReasoningConfig = ReasoningConfig.new
            @ReasoningConfig.deserialize(params['ReasoningConfig'])
          end
          @IgnoreWatermarkCategories = params['IgnoreWatermarkCategories']
        end
      end

      # VerifyGeneralCardWarn返回参数结构体
      class VerifyGeneralCardWarnResponse < TencentCloud::Common::AbstractModel
        # @param Tamper: <p>区域篡改提示</p>
        # @type Tamper: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Synthesis: <p>AIGC合成提示</p>
        # @type Synthesis: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Template: <p>模板图片提示</p>
        # @type Template: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param RemakeScreen: <p>屏幕翻拍提示</p>
        # @type RemakeScreen: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Screenshot: <p>截图提示</p>
        # @type Screenshot: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Blur: <p>模糊提示</p>
        # @type Blur: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param BorderIncomplete: <p>边框不完整提示</p>
        # @type BorderIncomplete: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Copy: <p>复印件提示</p>
        # @type Copy: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Reflection: <p>反光提示</p>
        # @type Reflection: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Cover: <p>遮挡提示</p>
        # @type Cover: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Overlap: <p>重叠提示</p>
        # @type Overlap: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param Electron: <p>电子证照提示（目前仅支持电子身份证、电子营业执照识别）</p>
        # @type Electron: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param TextWatermark: <p>文字水印提示</p>
        # @type TextWatermark: :class:`Tencentcloud::Ocr.v20181119.models.GeneralCardWarnInfo`
        # @param WatermarkContent: <p>水印内容，当未检测到文字水印时不返回，返回多组水印时以 | 分隔。</p>
        # @type WatermarkContent: String
        # @param ReasoningResult: <p>VLM 推理结果。仅当请求中传入 ReasoningPrompt 时返回，否则不返回此字段。</p>
        # @type ReasoningResult: :class:`Tencentcloud::Ocr.v20181119.models.ReasoningResult`
        # @param IsKeyFieldTamper: <p>是否关键字段被篡改（用于排除卡证背景等非字段区域篡改），目前支持的卡证类型：行驶证、驾驶证。<br>枚举值：<br>是<br>否<br>暂不支持</p>
        # @type IsKeyFieldTamper: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Tamper, :Synthesis, :Template, :RemakeScreen, :Screenshot, :Blur, :BorderIncomplete, :Copy, :Reflection, :Cover, :Overlap, :Electron, :TextWatermark, :WatermarkContent, :ReasoningResult, :IsKeyFieldTamper, :RequestId

        def initialize(tamper=nil, synthesis=nil, template=nil, remakescreen=nil, screenshot=nil, blur=nil, borderincomplete=nil, copy=nil, reflection=nil, cover=nil, overlap=nil, electron=nil, textwatermark=nil, watermarkcontent=nil, reasoningresult=nil, iskeyfieldtamper=nil, requestid=nil)
          @Tamper = tamper
          @Synthesis = synthesis
          @Template = template
          @RemakeScreen = remakescreen
          @Screenshot = screenshot
          @Blur = blur
          @BorderIncomplete = borderincomplete
          @Copy = copy
          @Reflection = reflection
          @Cover = cover
          @Overlap = overlap
          @Electron = electron
          @TextWatermark = textwatermark
          @WatermarkContent = watermarkcontent
          @ReasoningResult = reasoningresult
          @IsKeyFieldTamper = iskeyfieldtamper
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Tamper'].nil?
            @Tamper = GeneralCardWarnInfo.new
            @Tamper.deserialize(params['Tamper'])
          end
          unless params['Synthesis'].nil?
            @Synthesis = GeneralCardWarnInfo.new
            @Synthesis.deserialize(params['Synthesis'])
          end
          unless params['Template'].nil?
            @Template = GeneralCardWarnInfo.new
            @Template.deserialize(params['Template'])
          end
          unless params['RemakeScreen'].nil?
            @RemakeScreen = GeneralCardWarnInfo.new
            @RemakeScreen.deserialize(params['RemakeScreen'])
          end
          unless params['Screenshot'].nil?
            @Screenshot = GeneralCardWarnInfo.new
            @Screenshot.deserialize(params['Screenshot'])
          end
          unless params['Blur'].nil?
            @Blur = GeneralCardWarnInfo.new
            @Blur.deserialize(params['Blur'])
          end
          unless params['BorderIncomplete'].nil?
            @BorderIncomplete = GeneralCardWarnInfo.new
            @BorderIncomplete.deserialize(params['BorderIncomplete'])
          end
          unless params['Copy'].nil?
            @Copy = GeneralCardWarnInfo.new
            @Copy.deserialize(params['Copy'])
          end
          unless params['Reflection'].nil?
            @Reflection = GeneralCardWarnInfo.new
            @Reflection.deserialize(params['Reflection'])
          end
          unless params['Cover'].nil?
            @Cover = GeneralCardWarnInfo.new
            @Cover.deserialize(params['Cover'])
          end
          unless params['Overlap'].nil?
            @Overlap = GeneralCardWarnInfo.new
            @Overlap.deserialize(params['Overlap'])
          end
          unless params['Electron'].nil?
            @Electron = GeneralCardWarnInfo.new
            @Electron.deserialize(params['Electron'])
          end
          unless params['TextWatermark'].nil?
            @TextWatermark = GeneralCardWarnInfo.new
            @TextWatermark.deserialize(params['TextWatermark'])
          end
          @WatermarkContent = params['WatermarkContent']
          unless params['ReasoningResult'].nil?
            @ReasoningResult = ReasoningResult.new
            @ReasoningResult.deserialize(params['ReasoningResult'])
          end
          @IsKeyFieldTamper = params['IsKeyFieldTamper']
          @RequestId = params['RequestId']
        end
      end

      # VerifyOfdVatInvoiceOCR请求参数结构体
      class VerifyOfdVatInvoiceOCRRequest < TencentCloud::Common::AbstractModel
        # @param OfdFileUrl: OFD文件的 Url 地址。
        # @type OfdFileUrl: String
        # @param OfdFileBase64: OFD文件的 Base64 值。OfdFileUrl 和 OfdFileBase64 必传其一，若两者都传，只使用OfdFileUrl。
        # @type OfdFileBase64: String
        # @param OfdPageNumber: 需要识别的OFD发票页面的对应页码，默认值为1。 示例值：1
        # @type OfdPageNumber: Integer

        attr_accessor :OfdFileUrl, :OfdFileBase64, :OfdPageNumber

        def initialize(ofdfileurl=nil, ofdfilebase64=nil, ofdpagenumber=nil)
          @OfdFileUrl = ofdfileurl
          @OfdFileBase64 = ofdfilebase64
          @OfdPageNumber = ofdpagenumber
        end

        def deserialize(params)
          @OfdFileUrl = params['OfdFileUrl']
          @OfdFileBase64 = params['OfdFileBase64']
          @OfdPageNumber = params['OfdPageNumber']
        end
      end

      # VerifyOfdVatInvoiceOCR返回参数结构体
      class VerifyOfdVatInvoiceOCRResponse < TencentCloud::Common::AbstractModel
        # @param Type: 发票类型
        # 026:增值税电子普通发票
        # 028:增值税电子专用发票
        # 010:电子发票（普通发票）
        # 020:电子发票（增值税专用发票）
        # 030:电子发票（铁路电子客票）
        # 040:电子发票（航空运输电子客票行程单）
        # @type Type: String
        # @param InvoiceCode: 发票代码
        # @type InvoiceCode: String
        # @param InvoiceNumber: 发票号码
        # @type InvoiceNumber: String
        # @param IssueDate: 开票日期
        # @type IssueDate: String
        # @param InvoiceCheckCode: 验证码
        # @type InvoiceCheckCode: String
        # @param MachineNumber: 机器编号
        # @type MachineNumber: String
        # @param TaxControlCode: 密码区
        # @type TaxControlCode: String
        # @param Buyer: 购买方
        # @type Buyer: :class:`Tencentcloud::Ocr.v20181119.models.VatInvoiceUserInfo`
        # @param Seller: 销售方
        # @type Seller: :class:`Tencentcloud::Ocr.v20181119.models.VatInvoiceUserInfo`
        # @param TaxInclusiveTotalAmount: 价税合计
        # @type TaxInclusiveTotalAmount: String
        # @param InvoiceClerk: 开票人
        # @type InvoiceClerk: String
        # @param Payee: 收款人
        # @type Payee: String
        # @param Checker: 复核人
        # @type Checker: String
        # @param TaxTotalAmount: 税额
        # @type TaxTotalAmount: String
        # @param TaxExclusiveTotalAmount: 不含税金额
        # @type TaxExclusiveTotalAmount: String
        # @param Note: 备注
        # @type Note: String
        # @param GoodsInfos: 货物或服务清单
        # @type GoodsInfos: Array
        # @param AirTicketInfo: 航空运输电子客票行程单信息
        # @type AirTicketInfo: :class:`Tencentcloud::Ocr.v20181119.models.AirTicketInfo`
        # @param RailwayTicketInfo: 铁路电子客票
        # @type RailwayTicketInfo: :class:`Tencentcloud::Ocr.v20181119.models.RailwayTicketInfo`
        # @param InvoiceTitle: 发票标题
        # @type InvoiceTitle: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Type, :InvoiceCode, :InvoiceNumber, :IssueDate, :InvoiceCheckCode, :MachineNumber, :TaxControlCode, :Buyer, :Seller, :TaxInclusiveTotalAmount, :InvoiceClerk, :Payee, :Checker, :TaxTotalAmount, :TaxExclusiveTotalAmount, :Note, :GoodsInfos, :AirTicketInfo, :RailwayTicketInfo, :InvoiceTitle, :RequestId

        def initialize(type=nil, invoicecode=nil, invoicenumber=nil, issuedate=nil, invoicecheckcode=nil, machinenumber=nil, taxcontrolcode=nil, buyer=nil, seller=nil, taxinclusivetotalamount=nil, invoiceclerk=nil, payee=nil, checker=nil, taxtotalamount=nil, taxexclusivetotalamount=nil, note=nil, goodsinfos=nil, airticketinfo=nil, railwayticketinfo=nil, invoicetitle=nil, requestid=nil)
          @Type = type
          @InvoiceCode = invoicecode
          @InvoiceNumber = invoicenumber
          @IssueDate = issuedate
          @InvoiceCheckCode = invoicecheckcode
          @MachineNumber = machinenumber
          @TaxControlCode = taxcontrolcode
          @Buyer = buyer
          @Seller = seller
          @TaxInclusiveTotalAmount = taxinclusivetotalamount
          @InvoiceClerk = invoiceclerk
          @Payee = payee
          @Checker = checker
          @TaxTotalAmount = taxtotalamount
          @TaxExclusiveTotalAmount = taxexclusivetotalamount
          @Note = note
          @GoodsInfos = goodsinfos
          @AirTicketInfo = airticketinfo
          @RailwayTicketInfo = railwayticketinfo
          @InvoiceTitle = invoicetitle
          @RequestId = requestid
        end

        def deserialize(params)
          @Type = params['Type']
          @InvoiceCode = params['InvoiceCode']
          @InvoiceNumber = params['InvoiceNumber']
          @IssueDate = params['IssueDate']
          @InvoiceCheckCode = params['InvoiceCheckCode']
          @MachineNumber = params['MachineNumber']
          @TaxControlCode = params['TaxControlCode']
          unless params['Buyer'].nil?
            @Buyer = VatInvoiceUserInfo.new
            @Buyer.deserialize(params['Buyer'])
          end
          unless params['Seller'].nil?
            @Seller = VatInvoiceUserInfo.new
            @Seller.deserialize(params['Seller'])
          end
          @TaxInclusiveTotalAmount = params['TaxInclusiveTotalAmount']
          @InvoiceClerk = params['InvoiceClerk']
          @Payee = params['Payee']
          @Checker = params['Checker']
          @TaxTotalAmount = params['TaxTotalAmount']
          @TaxExclusiveTotalAmount = params['TaxExclusiveTotalAmount']
          @Note = params['Note']
          unless params['GoodsInfos'].nil?
            @GoodsInfos = []
            params['GoodsInfos'].each do |i|
              vatinvoicegoodsinfo_tmp = VatInvoiceGoodsInfo.new
              vatinvoicegoodsinfo_tmp.deserialize(i)
              @GoodsInfos << vatinvoicegoodsinfo_tmp
            end
          end
          unless params['AirTicketInfo'].nil?
            @AirTicketInfo = AirTicketInfo.new
            @AirTicketInfo.deserialize(params['AirTicketInfo'])
          end
          unless params['RailwayTicketInfo'].nil?
            @RailwayTicketInfo = RailwayTicketInfo.new
            @RailwayTicketInfo.deserialize(params['RailwayTicketInfo'])
          end
          @InvoiceTitle = params['InvoiceTitle']
          @RequestId = params['RequestId']
        end
      end

      # VerifyScenePhoto请求参数结构体
      class VerifyScenePhotoRequest < TencentCloud::Common::AbstractModel
        # @param Scene: <p>场景类型参数，如果场景无法细分请选用该大类的第一个子类，目前支持以下类型：<br><strong>经营场所照</strong><br>0101 门头照<br>0102 店内照<br>0103 流动经营照    </p><p><strong>车牌业务照</strong><br>0201 车牌</p>
        # @type Scene: String
        # @param Mode: <p>鉴伪模式，目前支持以下模式，对应支持不同的入参、出参，默认值为Image。<br>Image：图像鉴伪模式，根据图像分析输出告警提示，支持自定义推理，支持区域篡改提示、AIGC合成提示、屏幕翻拍提示、截图提示、文字水印提示、水印内容、模板图片提示、VLM 推理结果。<strong>每次调用按1次调用计费</strong>。<br>Video：视频鉴伪模式，根据视频分析输出告警提示，不支持自定义推理，支持屏幕翻拍提示。<strong>每次调用按1次调用计费</strong>。<br>Hybrid：混合鉴伪模式，综合图像、视频分析输出告警提示，支持自定义推理，支持区域篡改提示、AIGC合成提示、屏幕翻拍提示、截图提示、文字水印提示、水印内容、模板图片提示、VLM 推理结果。<strong>每次调用按2次调用计费</strong>。</p>
        # @type Mode: String
        # @param VideoUrl: <p>视频的 Url 地址。格式支持：mp4、avi、mov、mkv、webm，要求视频不超过 100M。建议视频时长不小于1s。</p>
        # @type VideoUrl: String
        # @param ImageUrl: <p>图片的 Url 地址。要求图片经Base64编码后不超过 10M。</p>
        # @type ImageUrl: String
        # @param ImageBase64: <p>图片的 Base64 值。要求图片经Base64编码后不超过 10M。</p>
        # @type ImageBase64: String
        # @param ReasoningPrompt: <p>推理 Prompt 模板，默认使用 VLM 对图片进行理解推理，同时支持使用 ${变量名} 进行推理。传入该参数即开启推理流程。</p><p>入参限制：长度限制：1–3000 字符</p>
        # @type ReasoningPrompt: String
        # @param ReasoningConfig: <p>推理输出配置。当 ReasoningPrompt 传入时建议同步传入，未传入时使用默认配置（OutputMode=enum, EnumValues=[&quot;true&quot;,&quot;false&quot;], EnableImageInput=true）。</p>
        # @type ReasoningConfig: :class:`Tencentcloud::Ocr.v20181119.models.ReasoningConfig`
        # @param IgnoreWatermarkCategories: <p>水印提示排除类型，选择出参“水印提示”排除掉的水印类型，不传的话即代表任意水印都会提示。<br>PhoneCam：手机相机水印<br>WatermarkCam：水印相机水印</p>
        # @type IgnoreWatermarkCategories: Array

        attr_accessor :Scene, :Mode, :VideoUrl, :ImageUrl, :ImageBase64, :ReasoningPrompt, :ReasoningConfig, :IgnoreWatermarkCategories

        def initialize(scene=nil, mode=nil, videourl=nil, imageurl=nil, imagebase64=nil, reasoningprompt=nil, reasoningconfig=nil, ignorewatermarkcategories=nil)
          @Scene = scene
          @Mode = mode
          @VideoUrl = videourl
          @ImageUrl = imageurl
          @ImageBase64 = imagebase64
          @ReasoningPrompt = reasoningprompt
          @ReasoningConfig = reasoningconfig
          @IgnoreWatermarkCategories = ignorewatermarkcategories
        end

        def deserialize(params)
          @Scene = params['Scene']
          @Mode = params['Mode']
          @VideoUrl = params['VideoUrl']
          @ImageUrl = params['ImageUrl']
          @ImageBase64 = params['ImageBase64']
          @ReasoningPrompt = params['ReasoningPrompt']
          unless params['ReasoningConfig'].nil?
            @ReasoningConfig = ReasoningConfig.new
            @ReasoningConfig.deserialize(params['ReasoningConfig'])
          end
          @IgnoreWatermarkCategories = params['IgnoreWatermarkCategories']
        end
      end

      # VerifyScenePhoto返回参数结构体
      class VerifyScenePhotoResponse < TencentCloud::Common::AbstractModel
        # @param Tamper: <p>区域篡改提示</p>
        # @type Tamper: :class:`Tencentcloud::Ocr.v20181119.models.SceneWarnInfo`
        # @param Synthesis: <p>AIGC合成提示</p>
        # @type Synthesis: :class:`Tencentcloud::Ocr.v20181119.models.SceneWarnInfo`
        # @param RemakeScreen: <p>屏幕翻拍提示</p>
        # @type RemakeScreen: :class:`Tencentcloud::Ocr.v20181119.models.SceneWarnInfo`
        # @param Screenshot: <p>截图提示</p>
        # @type Screenshot: :class:`Tencentcloud::Ocr.v20181119.models.SceneWarnInfo`
        # @param TextWatermark: <p>文字水印提示</p>
        # @type TextWatermark: :class:`Tencentcloud::Ocr.v20181119.models.SceneWarnInfo`
        # @param WatermarkContent: <p>水印内容，当未检测到文字水印时不返回，返回多组水印时以 | 分隔。</p>
        # @type WatermarkContent: String
        # @param Template: <p>模板图片提示</p>
        # @type Template: :class:`Tencentcloud::Ocr.v20181119.models.SceneWarnInfo`
        # @param ReasoningResult: <p>VLM 推理结果。仅当请求中传入 ReasoningPrompt 时返回，否则不返回此字段。</p>
        # @type ReasoningResult: :class:`Tencentcloud::Ocr.v20181119.models.ReasoningResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Tamper, :Synthesis, :RemakeScreen, :Screenshot, :TextWatermark, :WatermarkContent, :Template, :ReasoningResult, :RequestId

        def initialize(tamper=nil, synthesis=nil, remakescreen=nil, screenshot=nil, textwatermark=nil, watermarkcontent=nil, template=nil, reasoningresult=nil, requestid=nil)
          @Tamper = tamper
          @Synthesis = synthesis
          @RemakeScreen = remakescreen
          @Screenshot = screenshot
          @TextWatermark = textwatermark
          @WatermarkContent = watermarkcontent
          @Template = template
          @ReasoningResult = reasoningresult
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Tamper'].nil?
            @Tamper = SceneWarnInfo.new
            @Tamper.deserialize(params['Tamper'])
          end
          unless params['Synthesis'].nil?
            @Synthesis = SceneWarnInfo.new
            @Synthesis.deserialize(params['Synthesis'])
          end
          unless params['RemakeScreen'].nil?
            @RemakeScreen = SceneWarnInfo.new
            @RemakeScreen.deserialize(params['RemakeScreen'])
          end
          unless params['Screenshot'].nil?
            @Screenshot = SceneWarnInfo.new
            @Screenshot.deserialize(params['Screenshot'])
          end
          unless params['TextWatermark'].nil?
            @TextWatermark = SceneWarnInfo.new
            @TextWatermark.deserialize(params['TextWatermark'])
          end
          @WatermarkContent = params['WatermarkContent']
          unless params['Template'].nil?
            @Template = SceneWarnInfo.new
            @Template.deserialize(params['Template'])
          end
          unless params['ReasoningResult'].nil?
            @ReasoningResult = ReasoningResult.new
            @ReasoningResult.deserialize(params['ReasoningResult'])
          end
          @RequestId = params['RequestId']
        end
      end

      # VinOCR请求参数结构体
      class VinOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String

        attr_accessor :ImageBase64, :ImageUrl

        def initialize(imagebase64=nil, imageurl=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
        end
      end

      # VinOCR返回参数结构体
      class VinOCRResponse < TencentCloud::Common::AbstractModel
        # @param Vin: 检测到的车辆 VIN 码。
        # @type Vin: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Vin, :RequestId

        def initialize(vin=nil, requestid=nil)
          @Vin = vin
          @RequestId = requestid
        end

        def deserialize(params)
          @Vin = params['Vin']
          @RequestId = params['RequestId']
        end
      end

      # WaybillOCR请求参数结构体
      class WaybillOCRRequest < TencentCloud::Common::AbstractModel
        # @param ImageBase64: 图片的 Base64 值。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经Base64编码后不超过 10M。图片下载时间不超过 3 秒。图片的 ImageUrl、ImageBase64 必须提供一个，如果都提供，只使用 ImageUrl。
        # @type ImageBase64: String
        # @param ImageUrl: 图片的 Url 地址。支持的图片格式：PNG、JPG、JPEG，暂不支持 GIF 格式。支持的图片大小：所下载图片经 Base64 编码后不超过 10M。图片下载时间不超过 3 秒。图片存储于腾讯云的 Url 可保障更高的下载速度和稳定性，建议图片存储于腾讯云。非腾讯云存储的 Url 速度和稳定性可能受一定影响。
        # @type ImageUrl: String
        # @param EnablePreDetect: 预检测开关，当待识别运单占整个输入图像的比例较小时，建议打开预检测开关。默认值为false。
        # @type EnablePreDetect: Boolean
        # @param IsPdf: 是否开启PDF识别，默认值为true，开启后可同时支持图片和PDF的识别。
        # @type IsPdf: Boolean
        # @param PdfPageNumber: 需要识别的PDF页面的对应页码，仅支持PDF单页识别，当上传文件为PDF且IsPdf参数值为true时有效，默认值为1。
        # @type PdfPageNumber: Integer

        attr_accessor :ImageBase64, :ImageUrl, :EnablePreDetect, :IsPdf, :PdfPageNumber

        def initialize(imagebase64=nil, imageurl=nil, enablepredetect=nil, ispdf=nil, pdfpagenumber=nil)
          @ImageBase64 = imagebase64
          @ImageUrl = imageurl
          @EnablePreDetect = enablepredetect
          @IsPdf = ispdf
          @PdfPageNumber = pdfpagenumber
        end

        def deserialize(params)
          @ImageBase64 = params['ImageBase64']
          @ImageUrl = params['ImageUrl']
          @EnablePreDetect = params['EnablePreDetect']
          @IsPdf = params['IsPdf']
          @PdfPageNumber = params['PdfPageNumber']
        end
      end

      # WaybillOCR返回参数结构体
      class WaybillOCRResponse < TencentCloud::Common::AbstractModel
        # @param TextDetections: 检测到的文本信息，具体内容请点击左侧链接。
        # @type TextDetections: :class:`Tencentcloud::Ocr.v20181119.models.TextWaybill`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TextDetections, :RequestId

        def initialize(textdetections=nil, requestid=nil)
          @TextDetections = textdetections
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TextDetections'].nil?
            @TextDetections = TextWaybill.new
            @TextDetections.deserialize(params['TextDetections'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 运单识别对象
      class WaybillObj < TencentCloud::Common::AbstractModel
        # @param Text: 识别出的文本行内容
        # @type Text: String

        attr_accessor :Text

        def initialize(text=nil)
          @Text = text
        end

        def deserialize(params)
          @Text = params['Text']
        end
      end

      # 英文OCR识别出的单词在原图中的四点坐标数组
      class WordCoordPoint < TencentCloud::Common::AbstractModel
        # @param WordCoordinate: 英文OCR识别出的每个单词在原图中的四点坐标。
        # @type WordCoordinate: Array

        attr_accessor :WordCoordinate

        def initialize(wordcoordinate=nil)
          @WordCoordinate = wordcoordinate
        end

        def deserialize(params)
          unless params['WordCoordinate'].nil?
            @WordCoordinate = []
            params['WordCoordinate'].each do |i|
              coord_tmp = Coord.new
              coord_tmp.deserialize(i)
              @WordCoordinate << coord_tmp
            end
          end
        end
      end

      # 还原文本信息
      class WordItem < TencentCloud::Common::AbstractModel
        # @param DetectedText: 文本块内容
        # @type DetectedText: String
        # @param Coord: 四点坐标
        # @type Coord: :class:`Tencentcloud::Ocr.v20181119.models.Polygon`
        # @param AdvancedInfo: 描述性信息
        # @type AdvancedInfo: String
        # @param WordCoord: 单词的四点坐标
        # @type WordCoord: Array

        attr_accessor :DetectedText, :Coord, :AdvancedInfo, :WordCoord

        def initialize(detectedtext=nil, coord=nil, advancedinfo=nil, wordcoord=nil)
          @DetectedText = detectedtext
          @Coord = coord
          @AdvancedInfo = advancedinfo
          @WordCoord = wordcoord
        end

        def deserialize(params)
          @DetectedText = params['DetectedText']
          unless params['Coord'].nil?
            @Coord = Polygon.new
            @Coord.deserialize(params['Coord'])
          end
          @AdvancedInfo = params['AdvancedInfo']
          unless params['WordCoord'].nil?
            @WordCoord = []
            params['WordCoord'].each do |i|
              wordpolygon_tmp = WordPolygon.new
              wordpolygon_tmp.deserialize(i)
              @WordCoord << wordpolygon_tmp
            end
          end
        end
      end

      # 单词坐标信息
      class WordPolygon < TencentCloud::Common::AbstractModel
        # @param DetectedText: 文本块内容
        # @type DetectedText: String
        # @param Coord: 四点坐标
        # @type Coord: :class:`Tencentcloud::Ocr.v20181119.models.Polygon`

        attr_accessor :DetectedText, :Coord

        def initialize(detectedtext=nil, coord=nil)
          @DetectedText = detectedtext
          @Coord = coord
        end

        def deserialize(params)
          @DetectedText = params['DetectedText']
          unless params['Coord'].nil?
            @Coord = Polygon.new
            @Coord.deserialize(params['Coord'])
          end
        end
      end

      # 识别出来的单词信息包括单词（包括单词Character和单词置信度confidence）
      class Words < TencentCloud::Common::AbstractModel
        # @param Confidence: 置信度 0 ~100
        # @type Confidence: Integer
        # @param Character: 候选字Character
        # @type Character: String

        attr_accessor :Confidence, :Character

        def initialize(confidence=nil, character=nil)
          @Confidence = confidence
          @Character = character
        end

        def deserialize(params)
          @Confidence = params['Confidence']
          @Character = params['Character']
        end
      end

    end
  end
end

