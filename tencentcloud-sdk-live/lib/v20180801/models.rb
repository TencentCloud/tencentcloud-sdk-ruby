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
  module Live
    module V20180801
      # AddCasterInputInfo请求参数结构体
      class AddCasterInputInfoRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: <p>导播台ID。</p>
        # @type CasterId: Integer
        # @param InputInfo: <p>导播台输入源详细信息。</p>
        # @type InputInfo: :class:`Tencentcloud::Live.v20180801.models.CasterInputInfo`

        attr_accessor :CasterId, :InputInfo

        def initialize(casterid=nil, inputinfo=nil)
          @CasterId = casterid
          @InputInfo = inputinfo
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          unless params['InputInfo'].nil?
            @InputInfo = CasterInputInfo.new
            @InputInfo.deserialize(params['InputInfo'])
          end
        end
      end

      # AddCasterInputInfo返回参数结构体
      class AddCasterInputInfoResponse < TencentCloud::Common::AbstractModel
        # @param InputPlayUrl: <p>rtmp协议输入源播放地址。注：仅可作为预览使用，不可分发。</p>
        # @type InputPlayUrl: String
        # @param InputWebRTCPlayUrl: <p>webrtc协议播放地址。注：1. 需配合使用腾讯云快直播播放SDK使用才可正常播放。2. 仅作为预览使用，不可分发。</p>
        # @type InputWebRTCPlayUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InputPlayUrl, :InputWebRTCPlayUrl, :RequestId

        def initialize(inputplayurl=nil, inputwebrtcplayurl=nil, requestid=nil)
          @InputPlayUrl = inputplayurl
          @InputWebRTCPlayUrl = inputwebrtcplayurl
          @RequestId = requestid
        end

        def deserialize(params)
          @InputPlayUrl = params['InputPlayUrl']
          @InputWebRTCPlayUrl = params['InputWebRTCPlayUrl']
          @RequestId = params['RequestId']
        end
      end

      # AddCasterLayoutInfo请求参数结构体
      class AddCasterLayoutInfoRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: <p>导播台ID</p>
        # @type CasterId: Integer
        # @param LayoutInfo: <p>导播台布局参数信息。</p>
        # @type LayoutInfo: :class:`Tencentcloud::Live.v20180801.models.CasterLayoutInfo`

        attr_accessor :CasterId, :LayoutInfo

        def initialize(casterid=nil, layoutinfo=nil)
          @CasterId = casterid
          @LayoutInfo = layoutinfo
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          unless params['LayoutInfo'].nil?
            @LayoutInfo = CasterLayoutInfo.new
            @LayoutInfo.deserialize(params['LayoutInfo'])
          end
        end
      end

      # AddCasterLayoutInfo返回参数结构体
      class AddCasterLayoutInfoResponse < TencentCloud::Common::AbstractModel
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

      # AddCasterMarkPicInfo请求参数结构体
      class AddCasterMarkPicInfoRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID
        # @type CasterId: Integer
        # @param MarkPicInfo: 图片水印详细参数。
        # @type MarkPicInfo: :class:`Tencentcloud::Live.v20180801.models.CasterMarkPicInfo`

        attr_accessor :CasterId, :MarkPicInfo

        def initialize(casterid=nil, markpicinfo=nil)
          @CasterId = casterid
          @MarkPicInfo = markpicinfo
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          unless params['MarkPicInfo'].nil?
            @MarkPicInfo = CasterMarkPicInfo.new
            @MarkPicInfo.deserialize(params['MarkPicInfo'])
          end
        end
      end

      # AddCasterMarkPicInfo返回参数结构体
      class AddCasterMarkPicInfoResponse < TencentCloud::Common::AbstractModel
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

      # AddCasterMarkWordInfo请求参数结构体
      class AddCasterMarkWordInfoRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer
        # @param MarkWordInfo: 文本的详细配置。
        # @type MarkWordInfo: :class:`Tencentcloud::Live.v20180801.models.CasterMarkWordInfo`

        attr_accessor :CasterId, :MarkWordInfo

        def initialize(casterid=nil, markwordinfo=nil)
          @CasterId = casterid
          @MarkWordInfo = markwordinfo
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          unless params['MarkWordInfo'].nil?
            @MarkWordInfo = CasterMarkWordInfo.new
            @MarkWordInfo.deserialize(params['MarkWordInfo'])
          end
        end
      end

      # AddCasterMarkWordInfo返回参数结构体
      class AddCasterMarkWordInfoResponse < TencentCloud::Common::AbstractModel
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

      # AddCasterOutputInfo请求参数结构体
      class AddCasterOutputInfoRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID
        # @type CasterId: Integer
        # @param OutputInfo: 导播台推流参数信息。
        # @type OutputInfo: :class:`Tencentcloud::Live.v20180801.models.CasterOutputInfo`

        attr_accessor :CasterId, :OutputInfo

        def initialize(casterid=nil, outputinfo=nil)
          @CasterId = casterid
          @OutputInfo = outputinfo
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          unless params['OutputInfo'].nil?
            @OutputInfo = CasterOutputInfo.new
            @OutputInfo.deserialize(params['OutputInfo'])
          end
        end
      end

      # AddCasterOutputInfo返回参数结构体
      class AddCasterOutputInfoResponse < TencentCloud::Common::AbstractModel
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

      # AddDelayLiveStream请求参数结构体
      class AddDelayLiveStreamRequest < TencentCloud::Common::AbstractModel
        # @param AppName: 推流路径，与推流和播放地址中的 AppName 保持一致，默认为 live。
        # @type AppName: String
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param DelayTime: 延播时间，单位：秒，上限：600秒。
        # @type DelayTime: Integer
        # @param ExpireTime: 延播设置的过期时间。UTC 格式，例如：2018-11-29T19:00:00Z。
        # 注意：
        # 1. 默认7天后过期，且最长支持7天内生效。
        # 2. 北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#I)。
        # @type ExpireTime: String

        attr_accessor :AppName, :DomainName, :StreamName, :DelayTime, :ExpireTime

        def initialize(appname=nil, domainname=nil, streamname=nil, delaytime=nil, expiretime=nil)
          @AppName = appname
          @DomainName = domainname
          @StreamName = streamname
          @DelayTime = delaytime
          @ExpireTime = expiretime
        end

        def deserialize(params)
          @AppName = params['AppName']
          @DomainName = params['DomainName']
          @StreamName = params['StreamName']
          @DelayTime = params['DelayTime']
          @ExpireTime = params['ExpireTime']
        end
      end

      # AddDelayLiveStream返回参数结构体
      class AddDelayLiveStreamResponse < TencentCloud::Common::AbstractModel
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

      # AddLiveDomain请求参数结构体
      class AddLiveDomainRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 域名名称。
        # @type DomainName: String
        # @param DomainType: 域名类型，
        # 0：推流域名，
        # 1：播放域名。
        # @type DomainType: Integer
        # @param PlayType: 拉流域名类型：
        # 1：国内，
        # 2：全球，
        # 3：境外。
        # 默认值：1。
        # @type PlayType: Integer
        # @param IsDelayLive: 是否是慢直播：
        # 0： 普通直播，
        # 1 ：慢直播 。
        # 默认值： 0。
        # @type IsDelayLive: Integer
        # @param IsMiniProgramLive: 是否是小程序直播：
        # 0： 标准直播，
        # 1 ：小程序直播 。
        # 默认值： 0。
        # @type IsMiniProgramLive: Integer
        # @param VerifyOwnerType: 域名归属校验类型。
        # 可取值（与 AuthenticateDomainOwner 接口的 VerifyType 参数一致。）：
        # dnsCheck ：立即验证配置 dns 的解析记录是否与待验证内容一致，成功则保存记录。
        # fileCheck ：立即验证 web 文件是否与待验证内容一致，成功则保存记录。
        # dbCheck :  检查是否已经验证成功过。
        # 若不传默认为 dbCheck 。
        # @type VerifyOwnerType: String

        attr_accessor :DomainName, :DomainType, :PlayType, :IsDelayLive, :IsMiniProgramLive, :VerifyOwnerType

        def initialize(domainname=nil, domaintype=nil, playtype=nil, isdelaylive=nil, isminiprogramlive=nil, verifyownertype=nil)
          @DomainName = domainname
          @DomainType = domaintype
          @PlayType = playtype
          @IsDelayLive = isdelaylive
          @IsMiniProgramLive = isminiprogramlive
          @VerifyOwnerType = verifyownertype
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @DomainType = params['DomainType']
          @PlayType = params['PlayType']
          @IsDelayLive = params['IsDelayLive']
          @IsMiniProgramLive = params['IsMiniProgramLive']
          @VerifyOwnerType = params['VerifyOwnerType']
        end
      end

      # AddLiveDomain返回参数结构体
      class AddLiveDomainResponse < TencentCloud::Common::AbstractModel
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

      # AddLiveWatermark请求参数结构体
      class AddLiveWatermarkRequest < TencentCloud::Common::AbstractModel
        # @param PictureUrl: <p>水印图片 URL。<br>URL中禁止包含的字符：<br> ;(){}$&gt;`#&quot;'|</p>
        # @type PictureUrl: String
        # @param WatermarkName: <p>水印名称。<br>最长30字节。</p>
        # @type WatermarkName: String
        # @param XPosition: <p>显示位置，X轴偏移，单位是百分比，默认 0。</p>
        # @type XPosition: Integer
        # @param YPosition: <p>显示位置，Y轴偏移，单位是百分比，默认 0。</p>
        # @type YPosition: Integer
        # @param Width: <p>水印宽度，占直播原始画面宽度百分比，建议高宽只设置一项，另外一项会自适应缩放，避免变形。默认原始宽度。</p>
        # @type Width: Integer
        # @param Height: <p>水印高度，占直播原始画面高度百分比，建议高宽只设置一项，另外一项会自适应缩放，避免变形。默认原始高度。</p>
        # @type Height: Integer
        # @param BackgroundWidth: <p>背景水印宽度。默认宽度1920。</p><p>取值范围：[360, 4096]</p><p>单位：px</p>
        # @type BackgroundWidth: Integer
        # @param BackgroundHeight: <p>背景水印高度。默认高度1080。</p><p>取值范围：[360, 4096]</p><p>单位：px</p>
        # @type BackgroundHeight: Integer

        attr_accessor :PictureUrl, :WatermarkName, :XPosition, :YPosition, :Width, :Height, :BackgroundWidth, :BackgroundHeight

        def initialize(pictureurl=nil, watermarkname=nil, xposition=nil, yposition=nil, width=nil, height=nil, backgroundwidth=nil, backgroundheight=nil)
          @PictureUrl = pictureurl
          @WatermarkName = watermarkname
          @XPosition = xposition
          @YPosition = yposition
          @Width = width
          @Height = height
          @BackgroundWidth = backgroundwidth
          @BackgroundHeight = backgroundheight
        end

        def deserialize(params)
          @PictureUrl = params['PictureUrl']
          @WatermarkName = params['WatermarkName']
          @XPosition = params['XPosition']
          @YPosition = params['YPosition']
          @Width = params['Width']
          @Height = params['Height']
          @BackgroundWidth = params['BackgroundWidth']
          @BackgroundHeight = params['BackgroundHeight']
        end
      end

      # AddLiveWatermark返回参数结构体
      class AddLiveWatermarkResponse < TencentCloud::Common::AbstractModel
        # @param WatermarkId: <p>水印ID。</p>
        # @type WatermarkId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :WatermarkId, :RequestId

        def initialize(watermarkid=nil, requestid=nil)
          @WatermarkId = watermarkid
          @RequestId = requestid
        end

        def deserialize(params)
          @WatermarkId = params['WatermarkId']
          @RequestId = params['RequestId']
        end
      end

      # 直播审核标签分组数据
      class AuditGroupClassInfo < TencentCloud::Common::AbstractModel
        # @param GroupClassName: <p>标签组分类中文名。</p>
        # @type GroupClassName: String
        # @param GroupClassEname: <p>标签组分类英文名。</p>
        # @type GroupClassEname: String
        # @param LabelGroupList: <p>标签组列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelGroupList: Array

        attr_accessor :GroupClassName, :GroupClassEname, :LabelGroupList

        def initialize(groupclassname=nil, groupclassename=nil, labelgrouplist=nil)
          @GroupClassName = groupclassname
          @GroupClassEname = groupclassename
          @LabelGroupList = labelgrouplist
        end

        def deserialize(params)
          @GroupClassName = params['GroupClassName']
          @GroupClassEname = params['GroupClassEname']
          unless params['LabelGroupList'].nil?
            @LabelGroupList = []
            params['LabelGroupList'].each do |i|
              auditlabelgroupinfo_tmp = AuditLabelGroupInfo.new
              auditlabelgroupinfo_tmp.deserialize(i)
              @LabelGroupList << auditlabelgroupinfo_tmp
            end
          end
        end
      end

      # 直播审核标签分组信息
      class AuditGroupInfo < TencentCloud::Common::AbstractModel
        # @param TagType: <p>标签类型。<br>可取值：TagImage，TagText，TagAudio。</p>
        # @type TagType: String
        # @param GroupClassList: <p>标签组分类列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupClassList: Array

        attr_accessor :TagType, :GroupClassList

        def initialize(tagtype=nil, groupclasslist=nil)
          @TagType = tagtype
          @GroupClassList = groupclasslist
        end

        def deserialize(params)
          @TagType = params['TagType']
          unless params['GroupClassList'].nil?
            @GroupClassList = []
            params['GroupClassList'].each do |i|
              auditgroupclassinfo_tmp = AuditGroupClassInfo.new
              auditgroupclassinfo_tmp.deserialize(i)
              @GroupClassList << auditgroupclassinfo_tmp
            end
          end
        end
      end

      # 向图库提交的图片数据类型。
      class AuditImage < TencentCloud::Common::AbstractModel
        # @param Index: <p>提交的图片顺序索引。</p>
        # @type Index: String
        # @param Url: <p>图片地址。</p>
        # @type Url: String
        # @param Md5: <p>图片 md5 值。</p>
        # @type Md5: String
        # @param Name: <p>图片名称。</p>
        # @type Name: String
        # @param Label: <p>违规类型。<br>可取值：Normal: 正常 ，Polity: 政治，Porn: 色情，Sexy：性感，Ad: 广告，Illegal: 违法，Abuse: 谩骂，Terror: 暴恐，Spam: 灌水，Moan:呻吟。</p>
        # @type Label: String

        attr_accessor :Index, :Url, :Md5, :Name, :Label

        def initialize(index=nil, url=nil, md5=nil, name=nil, label=nil)
          @Index = index
          @Url = url
          @Md5 = md5
          @Name = name
          @Label = label
        end

        def deserialize(params)
          @Index = params['Index']
          @Url = params['Url']
          @Md5 = params['Md5']
          @Name = params['Name']
          @Label = params['Label']
        end
      end

      # 直播审核图库添加图片详细结果。
      class AuditImageCreateDetail < TencentCloud::Common::AbstractModel
        # @param Status: 图片上传状态，0 表示成功，其他表示失败。
        # 10101: url 解码失败。
        # 10102: url 解析失败。
        # 10103: url 不是 cos 地址。
        # 10301: label 不合法。
        # 20101: 数据入库错误。
        # 30101: cos 下载图片连接错误。
        # 30102: cos 下载图片响应错误。
        # 40101: 优图接口调用错误。
        # @type Status: Integer
        # @param ImageId: 上传的图片 Id。
        # @type ImageId: String
        # @param Index: 图片上传顺序索引。
        # @type Index: String

        attr_accessor :Status, :ImageId, :Index

        def initialize(status=nil, imageid=nil, index=nil)
          @Status = status
          @ImageId = imageid
          @Index = index
        end

        def deserialize(params)
          @Status = params['Status']
          @ImageId = params['ImageId']
          @Index = params['Index']
        end
      end

      # 直播审核图库删除图片详细结果。
      class AuditImageDeleteDetail < TencentCloud::Common::AbstractModel
        # @param ImageId: <p>图片 Id。</p>
        # @type ImageId: String
        # @param Name: <p>图片名称</p>
        # @type Name: String
        # @param Status: <p>删除状态。<br>0：成功。<br>10104：原图不存在。<br>40201:  图库删图失败。<br>20201:  图库记录删除失败。</p>
        # @type Status: Integer
        # @param Label: <p>违规类型。<br>可取值：Normal: 正常 ，Polity: 政治，Porn: 色情，Sexy：性感，Ad: 广告，Illegal: 违法，Abuse: 谩骂，Terror: 暴恐，Spam: 灌水，Moan:呻吟。</p>
        # @type Label: String
        # @param ErrMsg: <p>错误信息。</p>
        # @type ErrMsg: String

        attr_accessor :ImageId, :Name, :Status, :Label, :ErrMsg

        def initialize(imageid=nil, name=nil, status=nil, label=nil, errmsg=nil)
          @ImageId = imageid
          @Name = name
          @Status = status
          @Label = label
          @ErrMsg = errmsg
        end

        def deserialize(params)
          @ImageId = params['ImageId']
          @Name = params['Name']
          @Status = params['Status']
          @Label = params['Label']
          @ErrMsg = params['ErrMsg']
        end
      end

      # 直播审核图库图片信息。
      class AuditImageInfo < TencentCloud::Common::AbstractModel
        # @param Name: 图片名称。
        # @type Name: String

        attr_accessor :Name

        def initialize(name=nil)
          @Name = name
        end

        def deserialize(params)
          @Name = params['Name']
        end
      end

      # 直播审核关键词信息
      class AuditKeyword < TencentCloud::Common::AbstractModel
        # @param Content: 关键词内容。
        # @type Content: String
        # @param Label: 关键词标签。
        # 可取值：Normal: 正常 ，Polity: 政治，Porn: 色情，Sexy：性感，Ad: 广告，Illegal: 违法，Abuse: 谩骂，Terror: 暴恐，Spam: 灌水，Moan:呻吟。
        # @type Label: String

        attr_accessor :Content, :Label

        def initialize(content=nil, label=nil)
          @Content = content
          @Label = label
        end

        def deserialize(params)
          @Content = params['Content']
          @Label = params['Label']
        end
      end

      # 直播审核删除关键词结果详情。
      class AuditKeywordDeleteDetail < TencentCloud::Common::AbstractModel
        # @param KeywordId: 关键词 Id。
        # @type KeywordId: String
        # @param Content: 关键词内容。
        # @type Content: String
        # @param Deleted: 是否删除成功。
        # @type Deleted: Boolean
        # @param Error: 如果删除失败，错误信息。
        # @type Error: String

        attr_accessor :KeywordId, :Content, :Deleted, :Error

        def initialize(keywordid=nil, content=nil, deleted=nil, error=nil)
          @KeywordId = keywordid
          @Content = content
          @Deleted = deleted
          @Error = error
        end

        def deserialize(params)
          @KeywordId = params['KeywordId']
          @Content = params['Content']
          @Deleted = params['Deleted']
          @Error = params['Error']
        end
      end

      # 直播审核关键词查询信息。
      class AuditKeywordInfo < TencentCloud::Common::AbstractModel
        # @param KeywordId: 关键词 Id。
        # @type KeywordId: String
        # @param Content: 关键词内容。
        # @type Content: String
        # @param Label: 关键词标签。
        # 可取值：Normal: 正常 ，Polity: 政治，Porn: 色情，Sexy：性感，Ad: 广告，Illegal: 违法，Abuse: 谩骂，Terror: 暴恐，Spam: 灌水，Moan:呻吟。
        # @type Label: String
        # @param CreateTime: 创建时间。UTC 格式，例如：2018-11-29T19:00:00Z。
        # 注意：
        # 1. 北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示。
        # @type CreateTime: String

        attr_accessor :KeywordId, :Content, :Label, :CreateTime

        def initialize(keywordid=nil, content=nil, label=nil, createtime=nil)
          @KeywordId = keywordid
          @Content = content
          @Label = label
          @CreateTime = createtime
        end

        def deserialize(params)
          @KeywordId = params['KeywordId']
          @Content = params['Content']
          @Label = params['Label']
          @CreateTime = params['CreateTime']
        end
      end

      # 直播审核，关键词库信息。
      class AuditKeywordLibInfo < TencentCloud::Common::AbstractModel
        # @param LibId: <p>词库 Id。</p>
        # @type LibId: String
        # @param Name: <p>自定义词库名称。</p>
        # @type Name: String
        # @param Description: <p>自定义词库描述。</p>
        # @type Description: String
        # @param CreateTime: <p>创建时间。UTC 格式，例如：2018-11-29T19:00:00Z。<br>注意：</p><ol><li>北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示。</li></ol>
        # @type CreateTime: String
        # @param Suggestion: <p>处理建议。<br>可取值：Review 疑似，Block 违规。</p>
        # @type Suggestion: String
        # @param MatchType: <p>匹配模式。<br>可取值：ExactMatch 精确匹配， FuzzyMatch 模糊匹配。</p>
        # @type MatchType: String

        attr_accessor :LibId, :Name, :Description, :CreateTime, :Suggestion, :MatchType

        def initialize(libid=nil, name=nil, description=nil, createtime=nil, suggestion=nil, matchtype=nil)
          @LibId = libid
          @Name = name
          @Description = description
          @CreateTime = createtime
          @Suggestion = suggestion
          @MatchType = matchtype
        end

        def deserialize(params)
          @LibId = params['LibId']
          @Name = params['Name']
          @Description = params['Description']
          @CreateTime = params['CreateTime']
          @Suggestion = params['Suggestion']
          @MatchType = params['MatchType']
        end
      end

      # 直播审核标签组信息。
      class AuditLabelGroupInfo < TencentCloud::Common::AbstractModel
        # @param GroupName: <p>标签组中文名。</p>
        # @type GroupName: String
        # @param GroupEname: <p>标签组英文名。</p>
        # @type GroupEname: String
        # @param GroupMsg: <p>标签组描述。</p>
        # @type GroupMsg: String

        attr_accessor :GroupName, :GroupEname, :GroupMsg

        def initialize(groupname=nil, groupename=nil, groupmsg=nil)
          @GroupName = groupname
          @GroupEname = groupename
          @GroupMsg = groupmsg
        end

        def deserialize(params)
          @GroupName = params['GroupName']
          @GroupEname = params['GroupEname']
          @GroupMsg = params['GroupMsg']
        end
      end

      # 审核模板。
      class AuditTemplate < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 ID 。<br>CreateAuditTemplate 时，此参数不传或传 0 。</p><p>ModifyAuditTemplate 时，此参数必传。</p>
        # @type TemplateId: Integer
        # @param TemplateName: <p>模板名称。<br>CreateAuditTemplate 必填。</p>
        # @type TemplateName: String
        # @param Description: <p>描述信息。<br>CreateAuditTemplate 必填。</p>
        # @type Description: String
        # @param CosBucket: <p>Cos Bucket名称。<br>CreateAuditTemplate 必填。</p>
        # @type CosBucket: String
        # @param CosRegion: <p>Cos 地域。<br>CreateAuditTemplate 必填。</p>
        # @type CosRegion: String
        # @param CosFilePath: <p>Cos 完整文件名（包括前缀）。CreateAuditTemplate 必填。</p>
        # @type CosFilePath: String
        # @param AuditImage: <p>是否启用图片审核。<br>CreateAuditTemplate 必填。</p>
        # @type AuditImage: Boolean
        # @param AuditAudio: <p>是否启用音频审核。<br>CreateAuditTemplate 必填。</p>
        # @type AuditAudio: Boolean
        # @param SnapshotInterval: <p>截图间隔，1-60秒。<br>CreateAuditTemplate 必填。</p>
        # @type SnapshotInterval: Integer
        # @param AudioInterval: <p>音频间隔，1-60秒。<br>CreateAuditTemplate 必填。</p>
        # @type AudioInterval: Integer
        # @param EnableFailoverCos: <p>是否开启 Cos 容灾。<br>CreateAuditTemplate 必填。</p>
        # @type EnableFailoverCos: Boolean
        # @param FailoverCosBucket: <p>容灾 Cos Bucket 。<br>CreateAuditTemplate 必填。</p>
        # @type FailoverCosBucket: String
        # @param FailoverCosRegion: <p>容灾 Cos 地域。<br>CreateAuditTemplate 必填。</p>
        # @type FailoverCosRegion: String
        # @param SceneInfos: <p>场景策略配置信息。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SceneInfos: Array
        # @param AuditText: <p>1：表示启用音频文本识别。0 ：不启用。默认 0 。</p>
        # @type AuditText: Integer

        attr_accessor :TemplateId, :TemplateName, :Description, :CosBucket, :CosRegion, :CosFilePath, :AuditImage, :AuditAudio, :SnapshotInterval, :AudioInterval, :EnableFailoverCos, :FailoverCosBucket, :FailoverCosRegion, :SceneInfos, :AuditText

        def initialize(templateid=nil, templatename=nil, description=nil, cosbucket=nil, cosregion=nil, cosfilepath=nil, auditimage=nil, auditaudio=nil, snapshotinterval=nil, audiointerval=nil, enablefailovercos=nil, failovercosbucket=nil, failovercosregion=nil, sceneinfos=nil, audittext=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @Description = description
          @CosBucket = cosbucket
          @CosRegion = cosregion
          @CosFilePath = cosfilepath
          @AuditImage = auditimage
          @AuditAudio = auditaudio
          @SnapshotInterval = snapshotinterval
          @AudioInterval = audiointerval
          @EnableFailoverCos = enablefailovercos
          @FailoverCosBucket = failovercosbucket
          @FailoverCosRegion = failovercosregion
          @SceneInfos = sceneinfos
          @AuditText = audittext
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @Description = params['Description']
          @CosBucket = params['CosBucket']
          @CosRegion = params['CosRegion']
          @CosFilePath = params['CosFilePath']
          @AuditImage = params['AuditImage']
          @AuditAudio = params['AuditAudio']
          @SnapshotInterval = params['SnapshotInterval']
          @AudioInterval = params['AudioInterval']
          @EnableFailoverCos = params['EnableFailoverCos']
          @FailoverCosBucket = params['FailoverCosBucket']
          @FailoverCosRegion = params['FailoverCosRegion']
          unless params['SceneInfos'].nil?
            @SceneInfos = []
            params['SceneInfos'].each do |i|
              cmsscenedetail_tmp = CMSSceneDetail.new
              cmsscenedetail_tmp.deserialize(i)
              @SceneInfos << cmsscenedetail_tmp
            end
          end
          @AuditText = params['AuditText']
        end
      end

      # AuthenticateDomainOwner请求参数结构体
      class AuthenticateDomainOwnerRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 要验证的域名。
        # @type DomainName: String
        # @param VerifyType: 验证类型。可取值：
        # dnsCheck ：立即验证配置 dns 的解析记录是否与待验证内容一致，成功则保存记录。
        # fileCheck ：立即验证 web 文件是否与待验证内容一致，成功则保存记录。
        # dbCheck :  检查是否已经验证成功过。
        # @type VerifyType: String

        attr_accessor :DomainName, :VerifyType

        def initialize(domainname=nil, verifytype=nil)
          @DomainName = domainname
          @VerifyType = verifytype
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @VerifyType = params['VerifyType']
        end
      end

      # AuthenticateDomainOwner返回参数结构体
      class AuthenticateDomainOwnerResponse < TencentCloud::Common::AbstractModel
        # @param Content: 验证内容。
        # VerifyType 传 dnsCheck 时，为要配的 TXT 记录值。
        # VerifyType 传 fileCheck 时，为文件内容。
        # @type Content: String
        # @param Status: 域名验证状态。
        # >=0 为已验证归属。
        # <0 未验证归属权。
        # @type Status: Integer
        # @param MainDomain: DomainName 对应的主域名。
        # 同一主域名下的所有域名只需成功验证一次，后续均无需再验证。
        # @type MainDomain: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Content, :Status, :MainDomain, :RequestId

        def initialize(content=nil, status=nil, maindomain=nil, requestid=nil)
          @Content = content
          @Status = status
          @MainDomain = maindomain
          @RequestId = requestid
        end

        def deserialize(params)
          @Content = params['Content']
          @Status = params['Status']
          @MainDomain = params['MainDomain']
          @RequestId = params['RequestId']
        end
      end

      # 数字人主播信息。
      class AvatarAnchorInfo < TencentCloud::Common::AbstractModel
        # @param AnchorName: 主播昵称。同一个主播可以存在多个数字人ID。
        # @type AnchorName: String
        # @param AnchorId: 主播 ID。用于标识主播形象。同一个主播ID可存在竖屏和横屏两种数字人。
        # @type AnchorId: String
        # @param AnchorGender: 主播性别。male-男性，femal-女性。
        # @type AnchorGender: String
        # @param PoseImage: 形象图片。
        # @type PoseImage: String
        # @param PoseImageResolution: 主播形象图片的分辨率。
        # @type PoseImageResolution: String
        # @param ReferenceVideoSegmentUrl: 形象预览视频段。
        # @type ReferenceVideoSegmentUrl: String
        # @param HorizontalAvatar: 横屏数字人信息。
        # @type HorizontalAvatar: :class:`Tencentcloud::Live.v20180801.models.AvatarImageInfo`
        # @param VerticalAvatar: 竖屏数字人信息。
        # @type VerticalAvatar: :class:`Tencentcloud::Live.v20180801.models.AvatarImageInfo`
        # @param SuggestTimbreKey: 推荐音色。
        # @type SuggestTimbreKey: String

        attr_accessor :AnchorName, :AnchorId, :AnchorGender, :PoseImage, :PoseImageResolution, :ReferenceVideoSegmentUrl, :HorizontalAvatar, :VerticalAvatar, :SuggestTimbreKey

        def initialize(anchorname=nil, anchorid=nil, anchorgender=nil, poseimage=nil, poseimageresolution=nil, referencevideosegmenturl=nil, horizontalavatar=nil, verticalavatar=nil, suggesttimbrekey=nil)
          @AnchorName = anchorname
          @AnchorId = anchorid
          @AnchorGender = anchorgender
          @PoseImage = poseimage
          @PoseImageResolution = poseimageresolution
          @ReferenceVideoSegmentUrl = referencevideosegmenturl
          @HorizontalAvatar = horizontalavatar
          @VerticalAvatar = verticalavatar
          @SuggestTimbreKey = suggesttimbrekey
        end

        def deserialize(params)
          @AnchorName = params['AnchorName']
          @AnchorId = params['AnchorId']
          @AnchorGender = params['AnchorGender']
          @PoseImage = params['PoseImage']
          @PoseImageResolution = params['PoseImageResolution']
          @ReferenceVideoSegmentUrl = params['ReferenceVideoSegmentUrl']
          unless params['HorizontalAvatar'].nil?
            @HorizontalAvatar = AvatarImageInfo.new
            @HorizontalAvatar.deserialize(params['HorizontalAvatar'])
          end
          unless params['VerticalAvatar'].nil?
            @VerticalAvatar = AvatarImageInfo.new
            @VerticalAvatar.deserialize(params['VerticalAvatar'])
          end
          @SuggestTimbreKey = params['SuggestTimbreKey']
        end
      end

      # 数字人背景信息。
      class AvatarBackgroundInfo < TencentCloud::Common::AbstractModel
        # @param BackgroundId: 背景 ID。
        # @type BackgroundId: String
        # @param Scene: 背景场景。如：带货，娱乐等。
        # @type Scene: String
        # @param VerticalImageUrl: 竖屏背景图片 URL。
        # @type VerticalImageUrl: String
        # @param HorizontalImageUrl: 横屏背景图片 URL。
        # @type HorizontalImageUrl: String

        attr_accessor :BackgroundId, :Scene, :VerticalImageUrl, :HorizontalImageUrl

        def initialize(backgroundid=nil, scene=nil, verticalimageurl=nil, horizontalimageurl=nil)
          @BackgroundId = backgroundid
          @Scene = scene
          @VerticalImageUrl = verticalimageurl
          @HorizontalImageUrl = horizontalimageurl
        end

        def deserialize(params)
          @BackgroundId = params['BackgroundId']
          @Scene = params['Scene']
          @VerticalImageUrl = params['VerticalImageUrl']
          @HorizontalImageUrl = params['HorizontalImageUrl']
        end
      end

      # 数字人形象信息。
      class AvatarImageInfo < TencentCloud::Common::AbstractModel
        # @param OriginZoom: 数字人原始缩放系数。数字人展示大小=原始大小*缩放系数。
        # @type OriginZoom: Float
        # @param AvatarKey: 数字人KEY。
        # @type AvatarKey: String
        # @param Resolution: 分辨率。
        # @type Resolution: String

        attr_accessor :OriginZoom, :AvatarKey, :Resolution

        def initialize(originzoom=nil, avatarkey=nil, resolution=nil)
          @OriginZoom = originzoom
          @AvatarKey = avatarkey
          @Resolution = resolution
        end

        def deserialize(params)
          @OriginZoom = params['OriginZoom']
          @AvatarKey = params['AvatarKey']
          @Resolution = params['Resolution']
        end
      end

      # 数字人直播间信息。
      class AvatarRoomInfo < TencentCloud::Common::AbstractModel
        # @param RoomId: <p>数字人直播间 ID。</p>
        # @type RoomId: String
        # @param Name: <p>数字人直播间名称。</p>
        # @type Name: String
        # @param Status: <p>数字人直播间状态，<br>CLOSE - 未开播。<br>OPEN - 直播中。</p><p>枚举值：</p><ul><li>CLOSE： 未开播</li><li>OPEN： 直播中</li></ul>
        # @type Status: String
        # @param AvatarKey: <p>数字人形象 KEY。</p>
        # @type AvatarKey: String
        # @param TimbreKey: <p>音色 KEY。</p>
        # @type TimbreKey: String
        # @param AvatarImageUrl: <p>数字人形象图片 URL。</p>
        # @type AvatarImageUrl: String
        # @param BackgroundUrl: <p>背景图片 URL。</p>
        # @type BackgroundUrl: String
        # @param Comment: <p>推流目标描述。</p>
        # @type Comment: String
        # @param ToUrl: <p>目标推流地址。</p>
        # @type ToUrl: String
        # @param AnchorScale: <p>主播大小，默认1.00。 取值范围(0, 15.00]。</p>
        # @type AnchorScale: Float
        # @param AnchorVerticalPos: <p>主播纵向位置。默认-1贴底部。</p>
        # @type AnchorVerticalPos: Integer
        # @param AnchorHorizontalPos: <p>主播横向位置。默认-1居中。</p>
        # @type AnchorHorizontalPos: Integer
        # @param SpeechSpeed: <p>语速（1.0为正常语速，范围[0.5-1.5]，值为0.5时播报语速最慢，值为1.5时播报语速最快。</p>
        # @type SpeechSpeed: Float
        # @param SpeechVolume: <p>音量大小，范围[0，10]，对应音量大小。默认为0，代表正常音量，值越大音量越高。</p>
        # @type SpeechVolume: Integer
        # @param CreateTime: <p>直播间创建时间，UTC时间。<br>注意：UTC时间和北京时间相差八小时。</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>直播间最后更新时间，UTC时间。<br>注意：UTC时间和北京时间相差八小时。</p>
        # @type UpdateTime: String
        # @param RoomType: <p>直播间类型。</p><p>枚举值：</p><ul><li>AIGC： AIGC直播</li></ul>
        # @type RoomType: String
        # @param AvatarAigcImageUrl: <p>通过AIGC生成的数字人形象图片 URL。</p>
        # @type AvatarAigcImageUrl: String

        attr_accessor :RoomId, :Name, :Status, :AvatarKey, :TimbreKey, :AvatarImageUrl, :BackgroundUrl, :Comment, :ToUrl, :AnchorScale, :AnchorVerticalPos, :AnchorHorizontalPos, :SpeechSpeed, :SpeechVolume, :CreateTime, :UpdateTime, :RoomType, :AvatarAigcImageUrl

        def initialize(roomid=nil, name=nil, status=nil, avatarkey=nil, timbrekey=nil, avatarimageurl=nil, backgroundurl=nil, comment=nil, tourl=nil, anchorscale=nil, anchorverticalpos=nil, anchorhorizontalpos=nil, speechspeed=nil, speechvolume=nil, createtime=nil, updatetime=nil, roomtype=nil, avataraigcimageurl=nil)
          @RoomId = roomid
          @Name = name
          @Status = status
          @AvatarKey = avatarkey
          @TimbreKey = timbrekey
          @AvatarImageUrl = avatarimageurl
          @BackgroundUrl = backgroundurl
          @Comment = comment
          @ToUrl = tourl
          @AnchorScale = anchorscale
          @AnchorVerticalPos = anchorverticalpos
          @AnchorHorizontalPos = anchorhorizontalpos
          @SpeechSpeed = speechspeed
          @SpeechVolume = speechvolume
          @CreateTime = createtime
          @UpdateTime = updatetime
          @RoomType = roomtype
          @AvatarAigcImageUrl = avataraigcimageurl
        end

        def deserialize(params)
          @RoomId = params['RoomId']
          @Name = params['Name']
          @Status = params['Status']
          @AvatarKey = params['AvatarKey']
          @TimbreKey = params['TimbreKey']
          @AvatarImageUrl = params['AvatarImageUrl']
          @BackgroundUrl = params['BackgroundUrl']
          @Comment = params['Comment']
          @ToUrl = params['ToUrl']
          @AnchorScale = params['AnchorScale']
          @AnchorVerticalPos = params['AnchorVerticalPos']
          @AnchorHorizontalPos = params['AnchorHorizontalPos']
          @SpeechSpeed = params['SpeechSpeed']
          @SpeechVolume = params['SpeechVolume']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @RoomType = params['RoomType']
          @AvatarAigcImageUrl = params['AvatarAigcImageUrl']
        end
      end

      # 数字人直播间话术信息。
      class AvatarScriptInfo < TencentCloud::Common::AbstractModel
        # @param ScriptId: <p>数字人直播间话术 ID。</p>
        # @type ScriptId: String
        # @param ProductId: <p>数字人直播间产品 ID。</p>
        # @type ProductId: String
        # @param Title: <p>话术标题。</p>
        # @type Title: String
        # @param Content: <p>话术内容。</p>
        # @type Content: String
        # @param Status: <p>话术状态。PENDING --未生成。PROCESSING --生成中。READY --已生成。FAILED-失败</p><p>枚举值：</p><ul><li>FAILED： 失败</li></ul>
        # @type Status: String
        # @param Duration: <p>时长。单位：毫秒。</p>
        # @type Duration: Integer
        # @param Position: <p>话术位置。</p>
        # @type Position: Integer
        # @param CreateTime: <p>话术创建时间，UTC时间。<br>注意：UTC时间和北京时间相差八小时。</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>话术最后更新时间，UTC时间。<br>注意：UTC时间和北京时间相差八小时。</p>
        # @type UpdateTime: String
        # @param MediaUrl: <p>已完成状态的视频URL</p>
        # @type MediaUrl: String

        attr_accessor :ScriptId, :ProductId, :Title, :Content, :Status, :Duration, :Position, :CreateTime, :UpdateTime, :MediaUrl

        def initialize(scriptid=nil, productid=nil, title=nil, content=nil, status=nil, duration=nil, position=nil, createtime=nil, updatetime=nil, mediaurl=nil)
          @ScriptId = scriptid
          @ProductId = productid
          @Title = title
          @Content = content
          @Status = status
          @Duration = duration
          @Position = position
          @CreateTime = createtime
          @UpdateTime = updatetime
          @MediaUrl = mediaurl
        end

        def deserialize(params)
          @ScriptId = params['ScriptId']
          @ProductId = params['ProductId']
          @Title = params['Title']
          @Content = params['Content']
          @Status = params['Status']
          @Duration = params['Duration']
          @Position = params['Position']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @MediaUrl = params['MediaUrl']
        end
      end

      # 数字人直播间临时话术信息。
      class AvatarTemporaryScriptInfo < TencentCloud::Common::AbstractModel
        # @param Content: 话术内容。
        # @type Content: String
        # @param CreateTime: 话术创建时间，UTC时间。
        # 注意：UTC时间和北京时间相差八小时。
        # @type CreateTime: String

        attr_accessor :Content, :CreateTime

        def initialize(content=nil, createtime=nil)
          @Content = content
          @CreateTime = createtime
        end

        def deserialize(params)
          @Content = params['Content']
          @CreateTime = params['CreateTime']
        end
      end

      # 数字人声音信息。
      class AvatarTimbreInfo < TencentCloud::Common::AbstractModel
        # @param TimbreKey: 音色 Key。
        # @type TimbreKey: String
        # @param TimbreName: 音色名称。
        # @type TimbreName: String
        # @param TimbreDesc: 音色描述。
        # @type TimbreDesc: String
        # @param TimbreSample: 音色试听样例 URL。
        # @type TimbreSample: String
        # @param TimbreGender: 音色性别，male:男音，femal:女音。
        # @type TimbreGender: String

        attr_accessor :TimbreKey, :TimbreName, :TimbreDesc, :TimbreSample, :TimbreGender

        def initialize(timbrekey=nil, timbrename=nil, timbredesc=nil, timbresample=nil, timbregender=nil)
          @TimbreKey = timbrekey
          @TimbreName = timbrename
          @TimbreDesc = timbredesc
          @TimbreSample = timbresample
          @TimbreGender = timbregender
        end

        def deserialize(params)
          @TimbreKey = params['TimbreKey']
          @TimbreName = params['TimbreName']
          @TimbreDesc = params['TimbreDesc']
          @TimbreSample = params['TimbreSample']
          @TimbreGender = params['TimbreGender']
        end
      end

      # 数字人音色信息列表。
      class AvatarTimbreList < TencentCloud::Common::AbstractModel
        # @param TimbreType: 音色 类型。
        # @type TimbreType: String
        # @param TimbreInfoList: 音色信息列表。
        # @type TimbreInfoList: Array

        attr_accessor :TimbreType, :TimbreInfoList

        def initialize(timbretype=nil, timbreinfolist=nil)
          @TimbreType = timbretype
          @TimbreInfoList = timbreinfolist
        end

        def deserialize(params)
          @TimbreType = params['TimbreType']
          unless params['TimbreInfoList'].nil?
            @TimbreInfoList = []
            params['TimbreInfoList'].each do |i|
              avatartimbreinfo_tmp = AvatarTimbreInfo.new
              avatartimbreinfo_tmp.deserialize(i)
              @TimbreInfoList << avatartimbreinfo_tmp
            end
          end
        end
      end

      # 主备流详细信息。
      class BackupStreamDetailData < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param AppName: 推流路径。
        # @type AppName: String
        # @param PublishTime:  UTC 格式，例如：2018-06-29T19:00:00Z。
        # 注意：和北京时间相差8小时。
        # @type PublishTime: String
        # @param UpstreamSequence: 推流唯一标识。
        # @type UpstreamSequence: String
        # @param SourceFrom: 推流来源。示例：
        # 直推流；
        # 拉流转推(1234)；
        # 注意：拉流转推来源括号中为拉流转推的任务
        #  ID。
        # @type SourceFrom: String
        # @param MasterFlag: 主备标识。
        # 当前流为主流：1，
        # 当前流为备流: 0。
        # @type MasterFlag: Integer

        attr_accessor :DomainName, :AppName, :PublishTime, :UpstreamSequence, :SourceFrom, :MasterFlag

        def initialize(domainname=nil, appname=nil, publishtime=nil, upstreamsequence=nil, sourcefrom=nil, masterflag=nil)
          @DomainName = domainname
          @AppName = appname
          @PublishTime = publishtime
          @UpstreamSequence = upstreamsequence
          @SourceFrom = sourcefrom
          @MasterFlag = masterflag
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @PublishTime = params['PublishTime']
          @UpstreamSequence = params['UpstreamSequence']
          @SourceFrom = params['SourceFrom']
          @MasterFlag = params['MasterFlag']
        end
      end

      # 主备流分组信息。
      class BackupStreamGroupInfo < TencentCloud::Common::AbstractModel
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param BackupList: 主备流信息。
        # @type BackupList: Array
        # @param OptimalEnable: 是否对该流开启了择优调度。
        # 0 - 未开启。
        # 1 - 已开启。
        # @type OptimalEnable: Integer
        # @param HostGroupName: 域名分组的分组名称。
        # @type HostGroupName: String

        attr_accessor :StreamName, :BackupList, :OptimalEnable, :HostGroupName

        def initialize(streamname=nil, backuplist=nil, optimalenable=nil, hostgroupname=nil)
          @StreamName = streamname
          @BackupList = backuplist
          @OptimalEnable = optimalenable
          @HostGroupName = hostgroupname
        end

        def deserialize(params)
          @StreamName = params['StreamName']
          unless params['BackupList'].nil?
            @BackupList = []
            params['BackupList'].each do |i|
              backupstreamdetaildata_tmp = BackupStreamDetailData.new
              backupstreamdetaildata_tmp.deserialize(i)
              @BackupList << backupstreamdetaildata_tmp
            end
          end
          @OptimalEnable = params['OptimalEnable']
          @HostGroupName = params['HostGroupName']
        end
      end

      # 带宽信息
      class BandwidthInfo < TencentCloud::Common::AbstractModel
        # @param Time: 返回格式：
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # 根据粒度会有不同程度的缩减。
        # @type Time: String
        # @param Bandwidth: 带宽。
        # @type Bandwidth: Float

        attr_accessor :Time, :Bandwidth

        def initialize(time=nil, bandwidth=nil)
          @Time = time
          @Bandwidth = bandwidth
        end

        def deserialize(params)
          @Time = params['Time']
          @Bandwidth = params['Bandwidth']
        end
      end

      # 批量操作域名相关接口，若其中个别域名操作失败将会跳过，相应的域名错误信息将统一汇总在此类型中
      class BatchDomainOperateErrors < TencentCloud::Common::AbstractModel
        # @param DomainName: 操作失败的域名。
        # @type DomainName: String
        # @param Code: API3.0错误码。
        # @type Code: String
        # @param Message: API3.0错误信息。
        # @type Message: String

        attr_accessor :DomainName, :Code, :Message

        def initialize(domainname=nil, code=nil, message=nil)
          @DomainName = domainname
          @Code = code
          @Message = message
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @Code = params['Code']
          @Message = params['Message']
        end
      end

      # 海外分区直播带宽出参，分区信息
      class BillAreaInfo < TencentCloud::Common::AbstractModel
        # @param Name: 大区名称。
        # @type Name: String
        # @param Countrys: 国家或地区明细数据。
        # @type Countrys: Array

        attr_accessor :Name, :Countrys

        def initialize(name=nil, countrys=nil)
          @Name = name
          @Countrys = countrys
        end

        def deserialize(params)
          @Name = params['Name']
          unless params['Countrys'].nil?
            @Countrys = []
            params['Countrys'].each do |i|
              billcountryinfo_tmp = BillCountryInfo.new
              billcountryinfo_tmp.deserialize(i)
              @Countrys << billcountryinfo_tmp
            end
          end
        end
      end

      # 海外分区直播带宽出参国家带宽信息
      class BillCountryInfo < TencentCloud::Common::AbstractModel
        # @param Name: 国家名称
        # @type Name: String
        # @param BandInfoList: 带宽明细数据信息。
        # @type BandInfoList: Array

        attr_accessor :Name, :BandInfoList

        def initialize(name=nil, bandinfolist=nil)
          @Name = name
          @BandInfoList = bandinfolist
        end

        def deserialize(params)
          @Name = params['Name']
          unless params['BandInfoList'].nil?
            @BandInfoList = []
            params['BandInfoList'].each do |i|
              billdatainfo_tmp = BillDataInfo.new
              billdatainfo_tmp.deserialize(i)
              @BandInfoList << billdatainfo_tmp
            end
          end
        end
      end

      # 带宽和流量信息。
      class BillDataInfo < TencentCloud::Common::AbstractModel
        # @param Time: 时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type Time: String
        # @param Bandwidth: 带宽，单位是 Mbps。
        # @type Bandwidth: Float
        # @param Flux: 流量，单位是 MB。
        # @type Flux: Float
        # @param PeakTime: 峰值时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # 原始数据为5分钟粒度，如果查询小时和天粒度数据，则返回对应粒度内的带宽峰值时间点。
        # @type PeakTime: String

        attr_accessor :Time, :Bandwidth, :Flux, :PeakTime

        def initialize(time=nil, bandwidth=nil, flux=nil, peaktime=nil)
          @Time = time
          @Bandwidth = bandwidth
          @Flux = flux
          @PeakTime = peaktime
        end

        def deserialize(params)
          @Time = params['Time']
          @Bandwidth = params['Bandwidth']
          @Flux = params['Flux']
          @PeakTime = params['PeakTime']
        end
      end

      # 天御内容安全 策略基本信息。
      class CMSBizInfo < TencentCloud::Common::AbstractModel
        # @param StrategyType: <p>策略类型，可选值：<br>Text：文本ShortAudio：音频<br>Image:<br>图片。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StrategyType: String
        # @param BizType: <p>策略标识（自动生成）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BizType: String
        # @param Status: <p>策略开通状态。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Boolean
        # @param StrategyConfig: <p>策略配置。<br>json字符串。</p><p>具体取值方式如下：举例：色情：&quot;{"ability":{"asr_text":true,"audio":true},"asr_text_labels":{"porn":["OVR","Pornography","PornographyObscene"]},"audio_labels":{},"user_text_libs":["320fb40e-9305-4b00-a191-945c219b5cc0"]}&quot;    可选项： {     value: &#39;OVR&#39;,     text: t(&#39;低俗语音识别&#39;),     msg: t(&#39;示例：呻吟、娇喘、娇喘等性暗示相关的语音&#39;),   },   {     value: &#39;Pornography&#39;,     text: t(&#39;严重色情&#39;),     msg: t(&#39;性行为、性器官等相关描述&#39;),   },   {     value: &#39;PornographyObscene&#39;,     text: t(&#39;色情低俗&#39;),     msg: t(&#39;低俗行为、性暗示等相关描述&#39;),   }</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StrategyConfig: String

        attr_accessor :StrategyType, :BizType, :Status, :StrategyConfig

        def initialize(strategytype=nil, biztype=nil, status=nil, strategyconfig=nil)
          @StrategyType = strategytype
          @BizType = biztype
          @Status = status
          @StrategyConfig = strategyconfig
        end

        def deserialize(params)
          @StrategyType = params['StrategyType']
          @BizType = params['BizType']
          @Status = params['Status']
          @StrategyConfig = params['StrategyConfig']
        end
      end

      # 直播审核（内容安全）场景明细。
      class CMSSceneDetail < TencentCloud::Common::AbstractModel
        # @param BizInfos: <p>策略信息</p>
        # @type BizInfos: Array
        # @param SceneID: <p>SceneID 。</p>
        # @type SceneID: String

        attr_accessor :BizInfos, :SceneID

        def initialize(bizinfos=nil, sceneid=nil)
          @BizInfos = bizinfos
          @SceneID = sceneid
        end

        def deserialize(params)
          unless params['BizInfos'].nil?
            @BizInfos = []
            params['BizInfos'].each do |i|
              cmsbizinfo_tmp = CMSBizInfo.new
              cmsbizinfo_tmp.deserialize(i)
              @BizInfos << cmsbizinfo_tmp
            end
          end
          @SceneID = params['SceneID']
        end
      end

      # 规则信息
      class CallBackRuleInfo < TencentCloud::Common::AbstractModel
        # @param CreateTime: 规则创建时间。
        # 注：此字段为北京时间（UTC+8时区）。
        # @type CreateTime: String
        # @param UpdateTime: 规则更新时间。
        # 注：此字段为北京时间（UTC+8时区）。
        # @type UpdateTime: String
        # @param TemplateId: 模板 ID。
        # @type TemplateId: Integer
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param AppName: 推流路径。
        # @type AppName: String

        attr_accessor :CreateTime, :UpdateTime, :TemplateId, :DomainName, :AppName

        def initialize(createtime=nil, updatetime=nil, templateid=nil, domainname=nil, appname=nil)
          @CreateTime = createtime
          @UpdateTime = updatetime
          @TemplateId = templateid
          @DomainName = domainname
          @AppName = appname
        end

        def deserialize(params)
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @TemplateId = params['TemplateId']
          @DomainName = params['DomainName']
          @AppName = params['AppName']
        end
      end

      # 回调模板信息。
      class CallBackTemplateInfo < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板 ID。
        # @type TemplateId: Integer
        # @param TemplateName: 模板名称。
        # @type TemplateName: String
        # @param Description: 描述信息。
        # @type Description: String
        # @param StreamBeginNotifyUrl: 开播回调 URL。
        # @type StreamBeginNotifyUrl: String
        # @param StreamMixNotifyUrl: 混流回调 URL。(参数已弃用)。
        # @type StreamMixNotifyUrl: String
        # @param StreamEndNotifyUrl: 断流回调 URL。
        # @type StreamEndNotifyUrl: String
        # @param RecordNotifyUrl: 录制文件回调 URL。
        # @type RecordNotifyUrl: String
        # @param SnapshotNotifyUrl: 截图回调 URL。
        # @type SnapshotNotifyUrl: String
        # @param PornCensorshipNotifyUrl: 鉴黄回调 URL。
        # @type PornCensorshipNotifyUrl: String
        # @param CallbackKey: 回调的鉴权 key。
        # @type CallbackKey: String
        # @param PushExceptionNotifyUrl: 推流异常回调 URL。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PushExceptionNotifyUrl: String
        # @param AudioAuditNotifyUrl: 音频审核回调 URL。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AudioAuditNotifyUrl: String
        # @param RecordExceptionNotifyUrl: 录制异常回调 URL。
        # @type RecordExceptionNotifyUrl: String
        # @param RecordExceptionLevels: 录制异常回调级别，可选择：error: 错误。alarm: 告警。
        # @type RecordExceptionLevels: Array

        attr_accessor :TemplateId, :TemplateName, :Description, :StreamBeginNotifyUrl, :StreamMixNotifyUrl, :StreamEndNotifyUrl, :RecordNotifyUrl, :SnapshotNotifyUrl, :PornCensorshipNotifyUrl, :CallbackKey, :PushExceptionNotifyUrl, :AudioAuditNotifyUrl, :RecordExceptionNotifyUrl, :RecordExceptionLevels

        def initialize(templateid=nil, templatename=nil, description=nil, streambeginnotifyurl=nil, streammixnotifyurl=nil, streamendnotifyurl=nil, recordnotifyurl=nil, snapshotnotifyurl=nil, porncensorshipnotifyurl=nil, callbackkey=nil, pushexceptionnotifyurl=nil, audioauditnotifyurl=nil, recordexceptionnotifyurl=nil, recordexceptionlevels=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @Description = description
          @StreamBeginNotifyUrl = streambeginnotifyurl
          @StreamMixNotifyUrl = streammixnotifyurl
          @StreamEndNotifyUrl = streamendnotifyurl
          @RecordNotifyUrl = recordnotifyurl
          @SnapshotNotifyUrl = snapshotnotifyurl
          @PornCensorshipNotifyUrl = porncensorshipnotifyurl
          @CallbackKey = callbackkey
          @PushExceptionNotifyUrl = pushexceptionnotifyurl
          @AudioAuditNotifyUrl = audioauditnotifyurl
          @RecordExceptionNotifyUrl = recordexceptionnotifyurl
          @RecordExceptionLevels = recordexceptionlevels
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @Description = params['Description']
          @StreamBeginNotifyUrl = params['StreamBeginNotifyUrl']
          @StreamMixNotifyUrl = params['StreamMixNotifyUrl']
          @StreamEndNotifyUrl = params['StreamEndNotifyUrl']
          @RecordNotifyUrl = params['RecordNotifyUrl']
          @SnapshotNotifyUrl = params['SnapshotNotifyUrl']
          @PornCensorshipNotifyUrl = params['PornCensorshipNotifyUrl']
          @CallbackKey = params['CallbackKey']
          @PushExceptionNotifyUrl = params['PushExceptionNotifyUrl']
          @AudioAuditNotifyUrl = params['AudioAuditNotifyUrl']
          @RecordExceptionNotifyUrl = params['RecordExceptionNotifyUrl']
          @RecordExceptionLevels = params['RecordExceptionLevels']
        end
      end

      # 回调事件信息
      class CallbackEventInfo < TencentCloud::Common::AbstractModel
        # @param EventTime: 事件时间。
        # 接口返回支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)
        # 2）yyyy-MM-dd HH:mm:ss：使用此格式时，默认代表北京时间。
        # 接口返回的时间格式和查询请求传入的时间格式一致。
        # @type EventTime: String
        # @param EventType: 事件类型。
        # @type EventType: Integer
        # @param Request: 回调请求。
        # @type Request: String
        # @param Response: 回调响应。
        # @type Response: String
        # @param ResponseTime: 客户接口响应时间。
        # 接口返回支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)
        # 2）yyyy-MM-dd HH:mm:ss：使用此格式时，默认代表北京时间。
        # 接口返回的时间格式和查询请求传入的时间格式一致。
        # @type ResponseTime: String
        # @param ResultCode: 回调结果。
        # @type ResultCode: Integer
        # @param StreamId: 流名称。
        # @type StreamId: String

        attr_accessor :EventTime, :EventType, :Request, :Response, :ResponseTime, :ResultCode, :StreamId

        def initialize(eventtime=nil, eventtype=nil, request=nil, response=nil, responsetime=nil, resultcode=nil, streamid=nil)
          @EventTime = eventtime
          @EventType = eventtype
          @Request = request
          @Response = response
          @ResponseTime = responsetime
          @ResultCode = resultcode
          @StreamId = streamid
        end

        def deserialize(params)
          @EventTime = params['EventTime']
          @EventType = params['EventType']
          @Request = params['Request']
          @Response = params['Response']
          @ResponseTime = params['ResponseTime']
          @ResultCode = params['ResultCode']
          @StreamId = params['StreamId']
        end
      end

      # CancelCommonMixStream请求参数结构体
      class CancelCommonMixStreamRequest < TencentCloud::Common::AbstractModel
        # @param MixStreamSessionId: 混流会话（申请混流开始到取消混流结束）标识 ID。
        # 该值与CreateCommonMixStream中的MixStreamSessionId保持一致。
        # @type MixStreamSessionId: String

        attr_accessor :MixStreamSessionId

        def initialize(mixstreamsessionid=nil)
          @MixStreamSessionId = mixstreamsessionid
        end

        def deserialize(params)
          @MixStreamSessionId = params['MixStreamSessionId']
        end
      end

      # CancelCommonMixStream返回参数结构体
      class CancelCommonMixStreamResponse < TencentCloud::Common::AbstractModel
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

      # 导播台简略信息
      class CasterBriefInfo < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID
        # @type CasterId: Integer
        # @param CasterName: 导播台名称
        # @type CasterName: String
        # @param Description: 导播台的描述
        # @type Description: String
        # @param StartBillingTime: 开始计费时间，值为unix时间戳
        # @type StartBillingTime: Integer
        # @param StopBillingTime: 结束计费时间，值为unix时间戳
        # @type StopBillingTime: Integer
        # @param CreateTime: 创建时间，值为unix时间戳
        # @type CreateTime: Integer
        # @param Status: 导播台状态
        # 0：停止状态，无预监，无主监
        # 1：无预监，有主监
        # 2：有预监，无主监
        # 3：有预监，有主监
        # @type Status: Integer
        # @param ExpireTime: 导播台的过期时间，值为-1或unix时间戳。
        # 当值为-1时，代表永不过期。
        # 当值为特定unix时间戳时，代表过期时间为对应的时间，导播台在该时间自动停止。
        # @type ExpireTime: Integer
        # @param FeeType: 计费字段，该字段暂无作用
        # @type FeeType: Integer

        attr_accessor :CasterId, :CasterName, :Description, :StartBillingTime, :StopBillingTime, :CreateTime, :Status, :ExpireTime, :FeeType

        def initialize(casterid=nil, castername=nil, description=nil, startbillingtime=nil, stopbillingtime=nil, createtime=nil, status=nil, expiretime=nil, feetype=nil)
          @CasterId = casterid
          @CasterName = castername
          @Description = description
          @StartBillingTime = startbillingtime
          @StopBillingTime = stopbillingtime
          @CreateTime = createtime
          @Status = status
          @ExpireTime = expiretime
          @FeeType = feetype
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          @CasterName = params['CasterName']
          @Description = params['Description']
          @StartBillingTime = params['StartBillingTime']
          @StopBillingTime = params['StopBillingTime']
          @CreateTime = params['CreateTime']
          @Status = params['Status']
          @ExpireTime = params['ExpireTime']
          @FeeType = params['FeeType']
        end
      end

      # 导播台展示信息，包括使用的布局、水印、字幕、转场、音频等信息
      class CasterDisplayInfo < TencentCloud::Common::AbstractModel
        # @param LayoutIndex: 布局Index。
        # 如果使用自定义布局，为自定义布局下标。
        # 如果使用单输入布局，如使用输入1，则LayoutIndexType=1， 且LayoutIndex=1，以此类推。
        # @type LayoutIndex: Integer
        # @param MarkPicIndexList: 使用的水印Index列表。
        # 注：当作为入参使用时，列表中的水印Index需要已经存在。
        # @type MarkPicIndexList: Array
        # @param MarkWordIndexList: 使用的文字水印Index列表。
        # 注：作为入参使用时，列表中的Index需要已经存在。
        # @type MarkWordIndexList: Array
        # @param TransitionType: 使用的转场类型。
        # 注：支持的转场类型可通过DescribeCasterTransitionTypes接口获取。
        # @type TransitionType: String
        # @param AudioIndexList: 使用的音频输入Index列表。
        # 注：当该字段非空时，表示使用布局中对应的输入源的视频，AudioIndexList中对应的输入源的音频。且这些输入源需已存在。
        # @type AudioIndexList: Array
        # @param InputStartType: 作为入参时，表示使用点播输入源，单画面输入时，点播文件是否从头开始播放。
        # 默认为0。
        # 有效值，0,1。
        # 0代表不从头播放
        # 1代表从头播放
        # @type InputStartType: Integer
        # @param LayoutIndexType: LayoutIndex类型，
        # 默认值:0
        # 可选值[0,1]
        # 0:默认类型，代表普通布局
        # 1:单输入类型，代表单输入布局
        # @type LayoutIndexType: Integer

        attr_accessor :LayoutIndex, :MarkPicIndexList, :MarkWordIndexList, :TransitionType, :AudioIndexList, :InputStartType, :LayoutIndexType

        def initialize(layoutindex=nil, markpicindexlist=nil, markwordindexlist=nil, transitiontype=nil, audioindexlist=nil, inputstarttype=nil, layoutindextype=nil)
          @LayoutIndex = layoutindex
          @MarkPicIndexList = markpicindexlist
          @MarkWordIndexList = markwordindexlist
          @TransitionType = transitiontype
          @AudioIndexList = audioindexlist
          @InputStartType = inputstarttype
          @LayoutIndexType = layoutindextype
        end

        def deserialize(params)
          @LayoutIndex = params['LayoutIndex']
          @MarkPicIndexList = params['MarkPicIndexList']
          @MarkWordIndexList = params['MarkWordIndexList']
          @TransitionType = params['TransitionType']
          @AudioIndexList = params['AudioIndexList']
          @InputStartType = params['InputStartType']
          @LayoutIndexType = params['LayoutIndexType']
        end
      end

      # 导播台信息
      class CasterInfo < TencentCloud::Common::AbstractModel
        # @param CasterId: <p>导播台ID</p>
        # @type CasterId: Integer
        # @param CasterName: <p>导播台名称</p>
        # @type CasterName: String
        # @param StartLiveTime: <p>导播台上一次启动pgm的时间，值为unix时间戳。</p>
        # @type StartLiveTime: Integer
        # @param Description: <p>导播台的描述</p>
        # @type Description: String
        # @param CreateTime: <p>导播台创建时间，值为unix时间戳。</p>
        # @type CreateTime: Integer
        # @param Status: <p>导播台状态<br>0：停止状态，无预监，无主监<br>1：无预监，有主监<br>2：有预监，无主监<br>3：有预监，有主监</p>
        # @type Status: Integer
        # @param ExpireTime: <p>导播台的过期时间戳。值为-1或unix时间戳。<br>默认值为-1。 当值为-1时，表示该导播台永不过期。<br>当值为正常unix时间戳时，导播台将在该时间过期。<br>导播台过期后，预监与主监画面将自动停止，转推自动停止。<br>点播、直播url将停止转拉，推流url需自行停止推流。</p>
        # @type ExpireTime: Integer
        # @param DelayTime: <p>导播台延时播放时间，单位为秒。</p>
        # @type DelayTime: Integer
        # @param PgmWidth: <p>导播台主监输出的宽度，单位为像素。</p>
        # @type PgmWidth: Integer
        # @param PgmHeight: <p>导播台主监输出的高度，单位为像素。</p>
        # @type PgmHeight: Integer
        # @param PgmFps: <p>导播台主监输出的帧率。</p>
        # @type PgmFps: Integer
        # @param PgmBitRate: <p>导播台主监输出的码率，单位为kbps</p>
        # @type PgmBitRate: Integer
        # @param PgmAudioBitRate: <p>导播台主监输出的音频码率，单位为kbps。</p>
        # @type PgmAudioBitRate: Integer
        # @param FeeType: <p>导播台的计费类型。<br>0 通用型 1 播单型。<br>注： 本参数暂无作用。</p>
        # @type FeeType: Integer
        # @param RecordTemplateId: <p>录制模板id。</p>
        # @type RecordTemplateId: Integer
        # @param RecordStatus: <p>录制状态。<br>0：未录制<br>1：录制中</p>
        # @type RecordStatus: Integer
        # @param RecordTaskId: <p>录制接口返回的taskid</p>
        # @type RecordTaskId: String
        # @param PgmVcodec: <p>导播台主监输出的编码方式</p><p>枚举值：</p><ul><li>h264： h264编码</li><li>h265： h265编码</li></ul><p>默认值：h264</p>
        # @type PgmVcodec: String

        attr_accessor :CasterId, :CasterName, :StartLiveTime, :Description, :CreateTime, :Status, :ExpireTime, :DelayTime, :PgmWidth, :PgmHeight, :PgmFps, :PgmBitRate, :PgmAudioBitRate, :FeeType, :RecordTemplateId, :RecordStatus, :RecordTaskId, :PgmVcodec

        def initialize(casterid=nil, castername=nil, startlivetime=nil, description=nil, createtime=nil, status=nil, expiretime=nil, delaytime=nil, pgmwidth=nil, pgmheight=nil, pgmfps=nil, pgmbitrate=nil, pgmaudiobitrate=nil, feetype=nil, recordtemplateid=nil, recordstatus=nil, recordtaskid=nil, pgmvcodec=nil)
          @CasterId = casterid
          @CasterName = castername
          @StartLiveTime = startlivetime
          @Description = description
          @CreateTime = createtime
          @Status = status
          @ExpireTime = expiretime
          @DelayTime = delaytime
          @PgmWidth = pgmwidth
          @PgmHeight = pgmheight
          @PgmFps = pgmfps
          @PgmBitRate = pgmbitrate
          @PgmAudioBitRate = pgmaudiobitrate
          @FeeType = feetype
          @RecordTemplateId = recordtemplateid
          @RecordStatus = recordstatus
          @RecordTaskId = recordtaskid
          @PgmVcodec = pgmvcodec
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          @CasterName = params['CasterName']
          @StartLiveTime = params['StartLiveTime']
          @Description = params['Description']
          @CreateTime = params['CreateTime']
          @Status = params['Status']
          @ExpireTime = params['ExpireTime']
          @DelayTime = params['DelayTime']
          @PgmWidth = params['PgmWidth']
          @PgmHeight = params['PgmHeight']
          @PgmFps = params['PgmFps']
          @PgmBitRate = params['PgmBitRate']
          @PgmAudioBitRate = params['PgmAudioBitRate']
          @FeeType = params['FeeType']
          @RecordTemplateId = params['RecordTemplateId']
          @RecordStatus = params['RecordStatus']
          @RecordTaskId = params['RecordTaskId']
          @PgmVcodec = params['PgmVcodec']
        end
      end

      # 导播台输入信息参数
      class CasterInputInfo < TencentCloud::Common::AbstractModel
        # @param InputIndex: <p>输入源Index。范围[1, 24]</p>
        # @type InputIndex: Integer
        # @param InputType: <p>输入源类型。范围[0,1,2,3,4]。0：推流地址。1：点播文件地址。2：直播拉流地址。3：图片地址。4：webrtc协议推流地址。</p>
        # @type InputType: Integer
        # @param InputUrl: <p>输入源的源地址。最大允许长度512。当InputType为0（推流地址），2（直播拉流地址），3（图片地址）,4（webrtc推流地址）这几种类型时，URL需填入该字段。</p>
        # @type InputUrl: String
        # @param Description: <p>输入源描述。最大允许长度256字符。</p>
        # @type Description: String
        # @param InputUrls: <p>点播地址列表。仅当input type为1（点播地址）时，将一个或多个点播地址，填入该字段。单个地址最大允许长度512字符。最多允许同时填入5个地址。注：此时需保持InputUrl字段为空。</p>
        # @type InputUrls: Array
        # @param LoopEnable: <p>是否启用点播无限循环播放。注：当前该字段未生效，默认为True。</p>
        # @type LoopEnable: Boolean
        # @param LoopNumber: <p>点播循环次数。允许值-1或正整数。当值为-1时，表示无限循环。当值为其他正整数时，表示循环对应次数。注：该字段暂未生效。</p>
        # @type LoopNumber: Integer
        # @param PullPushEnable: <p>是否启用拉取到导播台。注：该字段默认强制为true。</p>
        # @type PullPushEnable: Boolean
        # @param Volume: <p>输入源音量百分比。默认为100。表示音量为原始大小。允许值[0,200]。</p>
        # @type Volume: Integer

        attr_accessor :InputIndex, :InputType, :InputUrl, :Description, :InputUrls, :LoopEnable, :LoopNumber, :PullPushEnable, :Volume

        def initialize(inputindex=nil, inputtype=nil, inputurl=nil, description=nil, inputurls=nil, loopenable=nil, loopnumber=nil, pullpushenable=nil, volume=nil)
          @InputIndex = inputindex
          @InputType = inputtype
          @InputUrl = inputurl
          @Description = description
          @InputUrls = inputurls
          @LoopEnable = loopenable
          @LoopNumber = loopnumber
          @PullPushEnable = pullpushenable
          @Volume = volume
        end

        def deserialize(params)
          @InputIndex = params['InputIndex']
          @InputType = params['InputType']
          @InputUrl = params['InputUrl']
          @Description = params['Description']
          @InputUrls = params['InputUrls']
          @LoopEnable = params['LoopEnable']
          @LoopNumber = params['LoopNumber']
          @PullPushEnable = params['PullPushEnable']
          @Volume = params['Volume']
        end
      end

      # 导播台布局参数。
      class CasterLayoutInfo < TencentCloud::Common::AbstractModel
        # @param LayoutIndex: <p>布局Index。</p>取值范围：[1, 1000]
        # @type LayoutIndex: Integer
        # @param LayoutTemplateId: <p>布局模板Id。有效值[1，20，21，31，32，41]当使用布局模板时，无需LayoutParams参数，导播台将使用模板布局参数。</p>
        # @type LayoutTemplateId: Integer
        # @param InputIndexList: <p>布局绑定的输入列表。按布局LayerId从小到大，按顺序排列。已有两个画面的布局为例，输入1对应LayerId为1，输入2对应的LayerId为2，该字段应该填入"1|2"。</p>
        # @type InputIndexList: String
        # @param LayoutParams: <p>详细的布局参数列表。</p>
        # @type LayoutParams: Array
        # @param LayoutWidth: <p>布局输出的宽度，单位为像素。默认为1280像素。注：该值仅在画中画布局，且未设置PgmWidth时生效。</p>
        # @type LayoutWidth: Integer
        # @param LayoutHeight: <p>布局输出的高度，单位为像素。注：该参数仅在画中画布局，且未设置PgmHeight时生效。</p>
        # @type LayoutHeight: Integer

        attr_accessor :LayoutIndex, :LayoutTemplateId, :InputIndexList, :LayoutParams, :LayoutWidth, :LayoutHeight

        def initialize(layoutindex=nil, layouttemplateid=nil, inputindexlist=nil, layoutparams=nil, layoutwidth=nil, layoutheight=nil)
          @LayoutIndex = layoutindex
          @LayoutTemplateId = layouttemplateid
          @InputIndexList = inputindexlist
          @LayoutParams = layoutparams
          @LayoutWidth = layoutwidth
          @LayoutHeight = layoutheight
        end

        def deserialize(params)
          @LayoutIndex = params['LayoutIndex']
          @LayoutTemplateId = params['LayoutTemplateId']
          @InputIndexList = params['InputIndexList']
          unless params['LayoutParams'].nil?
            @LayoutParams = []
            params['LayoutParams'].each do |i|
              casterlayoutparam_tmp = CasterLayoutParam.new
              casterlayoutparam_tmp.deserialize(i)
              @LayoutParams << casterlayoutparam_tmp
            end
          end
          @LayoutWidth = params['LayoutWidth']
          @LayoutHeight = params['LayoutHeight']
        end
      end

      # 导播台布局详细参数。
      class CasterLayoutParam < TencentCloud::Common::AbstractModel
        # @param LayerId: 布局层ID。
        # 在画面最终渲染时，将按ID从小到大的顺序，由下至上渲染。
        # @type LayerId: Integer
        # @param LayerWidth: 布局层宽度。单位为百分比，范围[0.0,1.0]，表示该层在最终画面上所占的比例值。
        # @type LayerWidth: Float
        # @param LayerHeight: 布局层高度。单位为百分比，范围[0.0,1.0]， 表示该层在最终画面上所占的比例值。
        # @type LayerHeight: Float
        # @param LayerLocationX: 布局层位置x坐标。单位为百分比，范围[0.0,1.0]，表示该层在最终画面上x坐标所占的比例值。
        # @type LayerLocationX: Float
        # @param LayerLocationY: 布局层位置Y坐标。单位为百分比，范围[0.0,1.0]， 表示该层在最终画面Y坐标上所占的比例值。
        # @type LayerLocationY: Float
        # @param UsePortraitSegment: 是否启用抠图。
        # @type UsePortraitSegment: Boolean

        attr_accessor :LayerId, :LayerWidth, :LayerHeight, :LayerLocationX, :LayerLocationY, :UsePortraitSegment

        def initialize(layerid=nil, layerwidth=nil, layerheight=nil, layerlocationx=nil, layerlocationy=nil, useportraitsegment=nil)
          @LayerId = layerid
          @LayerWidth = layerwidth
          @LayerHeight = layerheight
          @LayerLocationX = layerlocationx
          @LayerLocationY = layerlocationy
          @UsePortraitSegment = useportraitsegment
        end

        def deserialize(params)
          @LayerId = params['LayerId']
          @LayerWidth = params['LayerWidth']
          @LayerHeight = params['LayerHeight']
          @LayerLocationX = params['LayerLocationX']
          @LayerLocationY = params['LayerLocationY']
          @UsePortraitSegment = params['UsePortraitSegment']
        end
      end

      # 导播台水印信息。
      class CasterMarkPicInfo < TencentCloud::Common::AbstractModel
        # @param MarkPicIndex: 水印图片Index。
        # @type MarkPicIndex: Integer
        # @param MarkPicId: 注：该字段已废弃。
        # @type MarkPicId: Integer
        # @param MarkPicWidth: 水印图片在输出时的宽度。
        # 当该值为大于1的整数值时，单位为像素，允许范围[1,1920]。
        # 当该值为小于1大于0的小数时，单位为百分比，表示水印在最终画面上所占的比例值。
        # @type MarkPicWidth: Float
        # @param MarkPicHeight: 水印图片在输出时的高度。
        # 当该值为大于1的整数值时，单位为像素，允许范围[1,1080]。
        # 当该值为小于1大于0的小数时，单位为百分比，表示水印在输出上所占的比例值。
        # @type MarkPicHeight: Float
        # @param MarkPicLocationX: 水印图片在输出时的X轴坐标。
        # 当该值为大于1的整数值时，单位为像素，允许范围[1,1920]。
        # 当该值为小于1大于0的小数时，单位为百分比，表示水印在最终画面上x坐标所占的比例值。
        # @type MarkPicLocationX: Float
        # @param MarkPicLocationY: 水印图片在输出时的Y坐标。
        # 当该值为大于1的整数值时，单位为像素，允许范围[1,1080]。
        # 当该值为小于1大于0的小数时，单位为百分比，表示水印在最终画面Y坐标上所占的比例值。
        # @type MarkPicLocationY: Float
        # @param MarkPicUrl: 水印地址。
        # 最大长度256字符，且url需以jpg、jpeg、png、bmp、gif后缀结尾。
        # @type MarkPicUrl: String
        # @param Description: 水印描述。
        # 最大允许长度为256。
        # @type Description: String
        # @param IsEqualProportion: 是否启用了等比例缩放。
        # 注：该字段仅做状态保存，无实际效果。
        # @type IsEqualProportion: Boolean

        attr_accessor :MarkPicIndex, :MarkPicId, :MarkPicWidth, :MarkPicHeight, :MarkPicLocationX, :MarkPicLocationY, :MarkPicUrl, :Description, :IsEqualProportion

        def initialize(markpicindex=nil, markpicid=nil, markpicwidth=nil, markpicheight=nil, markpiclocationx=nil, markpiclocationy=nil, markpicurl=nil, description=nil, isequalproportion=nil)
          @MarkPicIndex = markpicindex
          @MarkPicId = markpicid
          @MarkPicWidth = markpicwidth
          @MarkPicHeight = markpicheight
          @MarkPicLocationX = markpiclocationx
          @MarkPicLocationY = markpiclocationy
          @MarkPicUrl = markpicurl
          @Description = description
          @IsEqualProportion = isequalproportion
        end

        def deserialize(params)
          @MarkPicIndex = params['MarkPicIndex']
          @MarkPicId = params['MarkPicId']
          @MarkPicWidth = params['MarkPicWidth']
          @MarkPicHeight = params['MarkPicHeight']
          @MarkPicLocationX = params['MarkPicLocationX']
          @MarkPicLocationY = params['MarkPicLocationY']
          @MarkPicUrl = params['MarkPicUrl']
          @Description = params['Description']
          @IsEqualProportion = params['IsEqualProportion']
        end
      end

      # 导播台文字水印配置。
      class CasterMarkWordInfo < TencentCloud::Common::AbstractModel
        # @param MarkWordIndex: 文字水印Index。
        # @type MarkWordIndex: Integer
        # @param MarkWordText: 文字水印内容。
        # @type MarkWordText: String
        # @param MarkWordFontSize: 文字水印的字号。
        # 范围[16, 60]
        # @type MarkWordFontSize: Integer
        # @param MarkWordFontColor: 文字水印的颜色，值为HEX颜色代码
        # @type MarkWordFontColor: String
        # @param MarkWordFontType: 文字水印的字体类型。
        # 范围[1,2]。
        # 1. 宋体
        # 2. 黑体
        # @type MarkWordFontType: Integer
        # @param MarkWordLocationX: 文字水印的x坐标位置，单位百分比。
        # 范围[0.0, 1.0]
        # @type MarkWordLocationX: Float
        # @param MarkWordLocationY: 文字水印的Y坐标位置，单位百分比。
        # 范围[0.0, 1.0]
        # @type MarkWordLocationY: Float
        # @param MarkWordRollEnable: 是否开启文字跑马灯功能。
        # 默认为false。
        # @type MarkWordRollEnable: Boolean
        # @param MarkWordRollOnceTime: 跑马灯文字显示一遍的时间，单位为秒。
        # 默认为5s。
        # 范围[5, 600]。
        # @type MarkWordRollOnceTime: Integer
        # @param MarkWordRollDirection: 跑马灯文字的方向。
        # 默认值为0。
        # 范围[0,1]。
        # 0 从左到右
        # 1 从右到左
        # @type MarkWordRollDirection: Integer
        # @param MarkWordRollStartLocationX: 跑马灯文字显示的起始x坐标，单位百分比。
        # 范围[0.0, 1.0]
        # @type MarkWordRollStartLocationX: Float
        # @param MarkWordRollEndLocationX: 跑马灯文字显示的截止x坐标，单位百分比。
        # 范围[0.0, 1.0]
        # @type MarkWordRollEndLocationX: Float

        attr_accessor :MarkWordIndex, :MarkWordText, :MarkWordFontSize, :MarkWordFontColor, :MarkWordFontType, :MarkWordLocationX, :MarkWordLocationY, :MarkWordRollEnable, :MarkWordRollOnceTime, :MarkWordRollDirection, :MarkWordRollStartLocationX, :MarkWordRollEndLocationX

        def initialize(markwordindex=nil, markwordtext=nil, markwordfontsize=nil, markwordfontcolor=nil, markwordfonttype=nil, markwordlocationx=nil, markwordlocationy=nil, markwordrollenable=nil, markwordrolloncetime=nil, markwordrolldirection=nil, markwordrollstartlocationx=nil, markwordrollendlocationx=nil)
          @MarkWordIndex = markwordindex
          @MarkWordText = markwordtext
          @MarkWordFontSize = markwordfontsize
          @MarkWordFontColor = markwordfontcolor
          @MarkWordFontType = markwordfonttype
          @MarkWordLocationX = markwordlocationx
          @MarkWordLocationY = markwordlocationy
          @MarkWordRollEnable = markwordrollenable
          @MarkWordRollOnceTime = markwordrolloncetime
          @MarkWordRollDirection = markwordrolldirection
          @MarkWordRollStartLocationX = markwordrollstartlocationx
          @MarkWordRollEndLocationX = markwordrollendlocationx
        end

        def deserialize(params)
          @MarkWordIndex = params['MarkWordIndex']
          @MarkWordText = params['MarkWordText']
          @MarkWordFontSize = params['MarkWordFontSize']
          @MarkWordFontColor = params['MarkWordFontColor']
          @MarkWordFontType = params['MarkWordFontType']
          @MarkWordLocationX = params['MarkWordLocationX']
          @MarkWordLocationY = params['MarkWordLocationY']
          @MarkWordRollEnable = params['MarkWordRollEnable']
          @MarkWordRollOnceTime = params['MarkWordRollOnceTime']
          @MarkWordRollDirection = params['MarkWordRollDirection']
          @MarkWordRollStartLocationX = params['MarkWordRollStartLocationX']
          @MarkWordRollEndLocationX = params['MarkWordRollEndLocationX']
        end
      end

      # 导播台推流信息。
      # 当导播台主监启动后，系统将自动将主监推流到腾讯云和其他第三方平台。
      class CasterOutputInfo < TencentCloud::Common::AbstractModel
        # @param OutputIndex: 推流信息Index。
        # 当OutputType为1（表示推流到腾讯云直播）时，该值固定为0。
        # 范围[0,10]。
        # @type OutputIndex: Integer
        # @param OutputUrl: rtmp协议推流地址。
        # 最大允许长度512字符。
        # @type OutputUrl: String
        # @param Description: 描述信息。
        # @type Description: String
        # @param OutputStreamId: 推流到腾讯云直播源站时，使用的流ID。
        # 仅当OutputType为1时生效。
        # 最大允许128字符。
        # @type OutputStreamId: String
        # @param OutputType: 推流类型。
        # 范围[1,2]
        # 1. 推送到腾讯云直播源站。
        # 2. 推送到第三方源站。
        # @type OutputType: Integer
        # @param OutputDomainName: 推到腾讯云直播源站时，使用的域名。
        # 最大允许128字符，且域名需属于当前账号绑定的云直播推流域名。
        # 仅在OutputType为1时生效。
        # @type OutputDomainName: String
        # @param OutputAppName: 推到腾讯云直播源站时，使用的AppName。
        # 最大允许64字符。
        # 仅在OutputType为1时生效。
        # @type OutputAppName: String
        # @param OutputParam: 推到腾讯云直播源站时需要添加的推流参数。
        # 最大允许长度256字符。
        # 仅在OutputType为1时生效。
        # @type OutputParam: String

        attr_accessor :OutputIndex, :OutputUrl, :Description, :OutputStreamId, :OutputType, :OutputDomainName, :OutputAppName, :OutputParam

        def initialize(outputindex=nil, outputurl=nil, description=nil, outputstreamid=nil, outputtype=nil, outputdomainname=nil, outputappname=nil, outputparam=nil)
          @OutputIndex = outputindex
          @OutputUrl = outputurl
          @Description = description
          @OutputStreamId = outputstreamid
          @OutputType = outputtype
          @OutputDomainName = outputdomainname
          @OutputAppName = outputappname
          @OutputParam = outputparam
        end

        def deserialize(params)
          @OutputIndex = params['OutputIndex']
          @OutputUrl = params['OutputUrl']
          @Description = params['Description']
          @OutputStreamId = params['OutputStreamId']
          @OutputType = params['OutputType']
          @OutputDomainName = params['OutputDomainName']
          @OutputAppName = params['OutputAppName']
          @OutputParam = params['OutputParam']
        end
      end

      # 下行播放统计指标
      class CdnPlayStatData < TencentCloud::Common::AbstractModel
        # @param Time: 时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type Time: String
        # @param Bandwidth: 带宽，单位: Mbps。
        # @type Bandwidth: Float
        # @param Flux: 流量，单位: MB。
        # @type Flux: Float
        # @param Request: 新增请求数。
        # @type Request: Integer
        # @param Online: 并发连接数。
        # @type Online: Integer

        attr_accessor :Time, :Bandwidth, :Flux, :Request, :Online

        def initialize(time=nil, bandwidth=nil, flux=nil, request=nil, online=nil)
          @Time = time
          @Bandwidth = bandwidth
          @Flux = flux
          @Request = request
          @Online = online
        end

        def deserialize(params)
          @Time = params['Time']
          @Bandwidth = params['Bandwidth']
          @Flux = params['Flux']
          @Request = params['Request']
          @Online = params['Online']
        end
      end

      # 证书信息。
      class CertInfo < TencentCloud::Common::AbstractModel
        # @param CertId: <p>证书 ID。</p>
        # @type CertId: Integer
        # @param CertName: <p>证书名称。</p>
        # @type CertName: String
        # @param Description: <p>描述信息。</p>
        # @type Description: String
        # @param CreateTime: <p>创建时间，UTC 格式。<br>注：此字段为北京时间（UTC+8时区）。</p>
        # @type CreateTime: String
        # @param HttpsCrt: <p>证书内容。</p>
        # @type HttpsCrt: String
        # @param CertType: <p>证书类型。<br>0：用户添加证书，<br>1：腾讯云托管证书。</p>
        # @type CertType: Integer
        # @param CertExpireTime: <p>证书过期时间，UTC 格式。<br>注：此字段为北京时间（UTC+8时区）。</p>
        # @type CertExpireTime: String
        # @param DomainList: <p>使用此证书的域名列表。</p>
        # @type DomainList: Array

        attr_accessor :CertId, :CertName, :Description, :CreateTime, :HttpsCrt, :CertType, :CertExpireTime, :DomainList

        def initialize(certid=nil, certname=nil, description=nil, createtime=nil, httpscrt=nil, certtype=nil, certexpiretime=nil, domainlist=nil)
          @CertId = certid
          @CertName = certname
          @Description = description
          @CreateTime = createtime
          @HttpsCrt = httpscrt
          @CertType = certtype
          @CertExpireTime = certexpiretime
          @DomainList = domainlist
        end

        def deserialize(params)
          @CertId = params['CertId']
          @CertName = params['CertName']
          @Description = params['Description']
          @CreateTime = params['CreateTime']
          @HttpsCrt = params['HttpsCrt']
          @CertType = params['CertType']
          @CertExpireTime = params['CertExpireTime']
          @DomainList = params['DomainList']
        end
      end

      # 自适应码率转码模板，子模板，出入参数。
      class ChildTemplateInfo < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>自适应码率转码模板，子模板Id。<br>入参时候，填写此字段，表示更新子模板，否则是新增子模板。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TemplateId: Integer
        # @param TemplateName: <p>子模板名称。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TemplateName: String
        # @param Vcodec: <p>视频编码：h264/h265/origin，默认origin。</p><p>origin: 保持原始编码格式。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Vcodec: String
        # @param VideoBitrate: <p>视频码率。范围：0kbps - 8000kbps。<br>0为保持原始码率。<br>注: 转码模板有码率唯一要求，最终保存的码率可能与输入码率有所差别。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VideoBitrate: Integer
        # @param Width: <p>宽，默认0。<br>范围[0-3000]。<br>数值必须是2的倍数，0是原始宽度。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Width: Integer
        # @param Height: <p>高，默认0。<br>范围[0-3000]<br>数值必须是2的倍数，0是原始高度。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Height: Integer
        # @param Fps: <p>帧率，默认0。<br>范围0-60fps。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Fps: Integer
        # @param Gop: <p>关键帧间隔，单位：秒。<br>默认原始的间隔。<br>范围2-6。<br>同一个父模板下面的所有子模板，gop必须相等且存在。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Gop: Integer
        # @param NeedVideo: <p>是否保留视频，0：否，1：是。默认1。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NeedVideo: Integer
        # @param NeedAudio: <p>是否保留音频，0：否，1：是。默认1。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NeedAudio: Integer
        # @param BitrateToOrig: <p>当设置的码率&gt;原始码率时，是否以原始码率为准。<br>0：否， 1：是<br>默认 0。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BitrateToOrig: Integer
        # @param HeightToOrig: <p>当设置的高度&gt;原始高度时，是否以原始高度为准。<br>0：否， 1：是<br>默认 0。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HeightToOrig: Integer
        # @param FpsToOrig: <p>当设置的帧率&gt;原始帧率时，是否以原始帧率为准。<br>0：否， 1：是<br>默认 0。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FpsToOrig: Integer
        # @param ShortEdgeAsHeight: <p>是否以短边作为高度，0：否，1：是。默认0。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ShortEdgeAsHeight: Integer
        # @param HlsContainerFormat: <p>HLS 分片类型。<br>可选值：ts、fmp4。<br>注：编码方式为 H.265 时生效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HlsContainerFormat: String
        # @param HlsMp4VideoCodecTag: <p>编码标签。<br>可选值：hvc1、hev1。<br>注：HLS 分片类型选择 fmp4 时生效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HlsMp4VideoCodecTag: String
        # @param Acodec: <p>子流音频编码类型。默认为&quot;自动适配&quot;</p>
        # @type Acodec: String
        # @param AudioBitrate: <p>子流音频码率</p><p>单位：Kbps</p>
        # @type AudioBitrate: Integer

        attr_accessor :TemplateId, :TemplateName, :Vcodec, :VideoBitrate, :Width, :Height, :Fps, :Gop, :NeedVideo, :NeedAudio, :BitrateToOrig, :HeightToOrig, :FpsToOrig, :ShortEdgeAsHeight, :HlsContainerFormat, :HlsMp4VideoCodecTag, :Acodec, :AudioBitrate

        def initialize(templateid=nil, templatename=nil, vcodec=nil, videobitrate=nil, width=nil, height=nil, fps=nil, gop=nil, needvideo=nil, needaudio=nil, bitratetoorig=nil, heighttoorig=nil, fpstoorig=nil, shortedgeasheight=nil, hlscontainerformat=nil, hlsmp4videocodectag=nil, acodec=nil, audiobitrate=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @Vcodec = vcodec
          @VideoBitrate = videobitrate
          @Width = width
          @Height = height
          @Fps = fps
          @Gop = gop
          @NeedVideo = needvideo
          @NeedAudio = needaudio
          @BitrateToOrig = bitratetoorig
          @HeightToOrig = heighttoorig
          @FpsToOrig = fpstoorig
          @ShortEdgeAsHeight = shortedgeasheight
          @HlsContainerFormat = hlscontainerformat
          @HlsMp4VideoCodecTag = hlsmp4videocodectag
          @Acodec = acodec
          @AudioBitrate = audiobitrate
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @Vcodec = params['Vcodec']
          @VideoBitrate = params['VideoBitrate']
          @Width = params['Width']
          @Height = params['Height']
          @Fps = params['Fps']
          @Gop = params['Gop']
          @NeedVideo = params['NeedVideo']
          @NeedAudio = params['NeedAudio']
          @BitrateToOrig = params['BitrateToOrig']
          @HeightToOrig = params['HeightToOrig']
          @FpsToOrig = params['FpsToOrig']
          @ShortEdgeAsHeight = params['ShortEdgeAsHeight']
          @HlsContainerFormat = params['HlsContainerFormat']
          @HlsMp4VideoCodecTag = params['HlsMp4VideoCodecTag']
          @Acodec = params['Acodec']
          @AudioBitrate = params['AudioBitrate']
        end
      end

      # 客户端ip播放汇总信息。
      class ClientIpPlaySumInfo < TencentCloud::Common::AbstractModel
        # @param ClientIp: 客户端 IP，点分型。
        # @type ClientIp: String
        # @param Province: 客户端所在省份。
        # @type Province: String
        # @param TotalFlux: 总流量。
        # @type TotalFlux: Float
        # @param TotalRequest: 总请求数。
        # @type TotalRequest: Integer
        # @param TotalFailedRequest: 总失败请求数。
        # @type TotalFailedRequest: Integer
        # @param CountryArea: 客户端所在国家。
        # @type CountryArea: String

        attr_accessor :ClientIp, :Province, :TotalFlux, :TotalRequest, :TotalFailedRequest, :CountryArea

        def initialize(clientip=nil, province=nil, totalflux=nil, totalrequest=nil, totalfailedrequest=nil, countryarea=nil)
          @ClientIp = clientip
          @Province = province
          @TotalFlux = totalflux
          @TotalRequest = totalrequest
          @TotalFailedRequest = totalfailedrequest
          @CountryArea = countryarea
        end

        def deserialize(params)
          @ClientIp = params['ClientIp']
          @Province = params['Province']
          @TotalFlux = params['TotalFlux']
          @TotalRequest = params['TotalRequest']
          @TotalFailedRequest = params['TotalFailedRequest']
          @CountryArea = params['CountryArea']
        end
      end

      # CloseSourceStream请求参数结构体
      class CloseSourceStreamRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 播放域名。
        # @type DomainName: String

        attr_accessor :DomainName

        def initialize(domainname=nil)
          @DomainName = domainname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
        end
      end

      # CloseSourceStream返回参数结构体
      class CloseSourceStreamResponse < TencentCloud::Common::AbstractModel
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

      # 云端特效信息。
      class CloudEffectInfo < TencentCloud::Common::AbstractModel
        # @param Id: <p>云端特效 ID。</p>
        # @type Id: String
        # @param Prompt: <p>云端特效描述词。</p>
        # @type Prompt: String
        # @param Flag: <p>云端特效标签。</p>
        # @type Flag: String
        # @param Status: <p>云端特效生成状态。<br>生成中 - GENERATING。<br>处理中 - PROCESSING。<br>生成失败 - FAILED。<br>已完成 - FINISH。</p>
        # @type Status: String
        # @param Message: <p>特效信息，生成失败时，此处返回失败原因。</p>
        # @type Message: String
        # @param PreviewImageUrl: <p>云端特效预览图片。</p>
        # @type PreviewImageUrl: String
        # @param Type: <p>云端特效类型。<br>PGC : 官方精品特效。<br>AIGC : AI生成的特效。<br>UGC : 用户上传特效。</p>
        # @type Type: String
        # @param CreateTime: <p>云端特效创建时间。</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>云端特效更新时间。</p>
        # @type UpdateTime: String

        attr_accessor :Id, :Prompt, :Flag, :Status, :Message, :PreviewImageUrl, :Type, :CreateTime, :UpdateTime

        def initialize(id=nil, prompt=nil, flag=nil, status=nil, message=nil, previewimageurl=nil, type=nil, createtime=nil, updatetime=nil)
          @Id = id
          @Prompt = prompt
          @Flag = flag
          @Status = status
          @Message = message
          @PreviewImageUrl = previewimageurl
          @Type = type
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @Id = params['Id']
          @Prompt = params['Prompt']
          @Flag = params['Flag']
          @Status = params['Status']
          @Message = params['Message']
          @PreviewImageUrl = params['PreviewImageUrl']
          @Type = params['Type']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 云端特效模板信息。
      class CloudEffectTemplateInfo < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>特效模板ID。</p>
        # @type TemplateId: String
        # @param TemplateName: <p>特效模板名称。</p>
        # @type TemplateName: String
        # @param VideoUrl: <p>模板预览URL。</p>
        # @type VideoUrl: String
        # @param CoverImageUrl: <p>模板封面图片URL。</p>
        # @type CoverImageUrl: String
        # @param VideoRatio: <p>模板视频宽高比。</p>
        # @type VideoRatio: String

        attr_accessor :TemplateId, :TemplateName, :VideoUrl, :CoverImageUrl, :VideoRatio

        def initialize(templateid=nil, templatename=nil, videourl=nil, coverimageurl=nil, videoratio=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @VideoUrl = videourl
          @CoverImageUrl = coverimageurl
          @VideoRatio = videoratio
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @VideoUrl = params['VideoUrl']
          @CoverImageUrl = params['CoverImageUrl']
          @VideoRatio = params['VideoRatio']
        end
      end

      # 通用混流控制参数
      class CommonMixControlParams < TencentCloud::Common::AbstractModel
        # @param UseMixCropCenter: 取值范围[0,1]。
        # 填1时，当参数中图层分辨率参数与视频实际分辨率不一致时，自动从视频中按图层设置的分辨率比例进行裁剪。
        # @type UseMixCropCenter: Integer
        # @param AllowCopy: 取值范围[0,1]
        # 填1时，当InputStreamList中个数为1时，且OutputParams.OutputStreamType为1时，不执行取消操作，执行拷贝流操作
        # @type AllowCopy: Integer
        # @param PassInputSei: 取值范围[0,1]
        # 填1时，透传原始流的sei
        # @type PassInputSei: Integer
        # @param UsePictureTransparent: 取值范围[0,1]
        # 填1时，图片输入中的透明通道生效。
        # @type UsePictureTransparent: Integer

        attr_accessor :UseMixCropCenter, :AllowCopy, :PassInputSei, :UsePictureTransparent

        def initialize(usemixcropcenter=nil, allowcopy=nil, passinputsei=nil, usepicturetransparent=nil)
          @UseMixCropCenter = usemixcropcenter
          @AllowCopy = allowcopy
          @PassInputSei = passinputsei
          @UsePictureTransparent = usepicturetransparent
        end

        def deserialize(params)
          @UseMixCropCenter = params['UseMixCropCenter']
          @AllowCopy = params['AllowCopy']
          @PassInputSei = params['PassInputSei']
          @UsePictureTransparent = params['UsePictureTransparent']
        end
      end

      # 通用混流输入裁剪参数。
      class CommonMixCropParams < TencentCloud::Common::AbstractModel
        # @param CropWidth: 裁剪的宽度。取值范围[0，2000]。
        # @type CropWidth: Float
        # @param CropHeight: 裁剪的高度。取值范围[0，2000]。
        # @type CropHeight: Float
        # @param CropStartLocationX: 裁剪的起始X坐标。取值范围[0，2000]。
        # @type CropStartLocationX: Float
        # @param CropStartLocationY: 裁剪的起始Y坐标。取值范围[0，2000]。
        # @type CropStartLocationY: Float

        attr_accessor :CropWidth, :CropHeight, :CropStartLocationX, :CropStartLocationY

        def initialize(cropwidth=nil, cropheight=nil, cropstartlocationx=nil, cropstartlocationy=nil)
          @CropWidth = cropwidth
          @CropHeight = cropheight
          @CropStartLocationX = cropstartlocationx
          @CropStartLocationY = cropstartlocationy
        end

        def deserialize(params)
          @CropWidth = params['CropWidth']
          @CropHeight = params['CropHeight']
          @CropStartLocationX = params['CropStartLocationX']
          @CropStartLocationY = params['CropStartLocationY']
        end
      end

      # 通用混流输入参数。
      class CommonMixInputParam < TencentCloud::Common::AbstractModel
        # @param InputStreamName: 输入流名称。80字节以内，仅含字母、数字以及下划线的字符串。
        # 当LayoutParams.InputType=0(音视频)/4(纯音频)/5(纯视频)时，该值为需要混流的流名称。
        # 当LayoutParams.InputType=2(图片)/3(画布)时，该值仅用作标识输入，可用类似Canvas1、Pictrue1的名称。
        # @type InputStreamName: String
        # @param LayoutParams: 输入流布局参数。
        # @type LayoutParams: :class:`Tencentcloud::Live.v20180801.models.CommonMixLayoutParams`
        # @param CropParams: 输入流裁剪参数。
        # @type CropParams: :class:`Tencentcloud::Live.v20180801.models.CommonMixCropParams`
        # @param PortraitSegmentParams: 抠图参数。
        # @type PortraitSegmentParams: :class:`Tencentcloud::Live.v20180801.models.MixPortraitSegmentParams`

        attr_accessor :InputStreamName, :LayoutParams, :CropParams, :PortraitSegmentParams

        def initialize(inputstreamname=nil, layoutparams=nil, cropparams=nil, portraitsegmentparams=nil)
          @InputStreamName = inputstreamname
          @LayoutParams = layoutparams
          @CropParams = cropparams
          @PortraitSegmentParams = portraitsegmentparams
        end

        def deserialize(params)
          @InputStreamName = params['InputStreamName']
          unless params['LayoutParams'].nil?
            @LayoutParams = CommonMixLayoutParams.new
            @LayoutParams.deserialize(params['LayoutParams'])
          end
          unless params['CropParams'].nil?
            @CropParams = CommonMixCropParams.new
            @CropParams.deserialize(params['CropParams'])
          end
          unless params['PortraitSegmentParams'].nil?
            @PortraitSegmentParams = MixPortraitSegmentParams.new
            @PortraitSegmentParams.deserialize(params['PortraitSegmentParams'])
          end
        end
      end

      # 通用混流布局参数。
      class CommonMixLayoutParams < TencentCloud::Common::AbstractModel
        # @param ImageLayer: <p>输入图层。取值范围[1，16]。<br>1)背景流（即大主播画面或画布）的 image_layer 填1。<br>2)纯音频混流，该参数也需填。<br>注意：不同输入，该值不可重复</p>
        # @type ImageLayer: Integer
        # @param InputType: <p>输入类型。取值范围[0，5]。<br>不填默认为0。<br>0表示输入流为音视频。<br>2表示输入流为图片。<br>3表示输入流为画布。<br>4表示输入流为音频。<br>5表示输入流为纯视频。</p>
        # @type InputType: Integer
        # @param ImageHeight: <p>输入画面在输出时的高度。取值范围：<br>像素：[0，2000]<br>百分比：[0.01，0.99]<br>不填默认为输入流的高度。<br>使用百分比时，期望输出为（百分比 * 背景高）。</p>
        # @type ImageHeight: Float
        # @param ImageWidth: <p>输入画面在输出时的宽度。取值范围：<br>像素：[0，2000]<br>百分比：[0.01，0.99]<br>不填默认为输入流的宽度。<br>使用百分比时，期望输出为（百分比 * 背景宽）。</p>
        # @type ImageWidth: Float
        # @param LocationX: <p>输入在输出画面的X偏移。取值范围：<br>像素：[0，2000]<br>百分比：[0.01，0.99]<br>不填默认为0。<br>相对于大主播背景画面左上角的横向偏移。<br>使用百分比时，期望输出为（百分比 * 背景宽）。</p>
        # @type LocationX: Float
        # @param LocationY: <p>输入在输出画面的Y偏移。取值范围：<br>像素：[0，2000]<br>百分比：[0.01，0.99]<br>不填默认为0。<br>相对于大主播背景画面左上角的纵向偏移。<br>使用百分比时，期望输出为（百分比 * 背景宽）</p>
        # @type LocationY: Float
        # @param Color: <p>当InputType为3(画布)时，该值表示画布的颜色。<br>常用的颜色有：<br>红色：0xCC0033。<br>黄色：0xCC9900。<br>绿色：0xCCCC33。<br>蓝色：0x99CCFF。<br>黑色：0x000000。<br>白色：0xFFFFFF。<br>灰色：0x999999。</p>
        # @type Color: String
        # @param WatermarkId: <p>当InputType为2(图片)时，该值是水印ID。</p>
        # @type WatermarkId: Integer
        # @param WebPageUrl: <p>当InputType为8时，该值是动效贴片的URL</p>
        # @type WebPageUrl: String

        attr_accessor :ImageLayer, :InputType, :ImageHeight, :ImageWidth, :LocationX, :LocationY, :Color, :WatermarkId, :WebPageUrl

        def initialize(imagelayer=nil, inputtype=nil, imageheight=nil, imagewidth=nil, locationx=nil, locationy=nil, color=nil, watermarkid=nil, webpageurl=nil)
          @ImageLayer = imagelayer
          @InputType = inputtype
          @ImageHeight = imageheight
          @ImageWidth = imagewidth
          @LocationX = locationx
          @LocationY = locationy
          @Color = color
          @WatermarkId = watermarkid
          @WebPageUrl = webpageurl
        end

        def deserialize(params)
          @ImageLayer = params['ImageLayer']
          @InputType = params['InputType']
          @ImageHeight = params['ImageHeight']
          @ImageWidth = params['ImageWidth']
          @LocationX = params['LocationX']
          @LocationY = params['LocationY']
          @Color = params['Color']
          @WatermarkId = params['WatermarkId']
          @WebPageUrl = params['WebPageUrl']
        end
      end

      # 通用混流输出参数。
      class CommonMixOutputParams < TencentCloud::Common::AbstractModel
        # @param OutputStreamName: 输出流名称。
        # @type OutputStreamName: String
        # @param OutputStreamType: 输出流类型，取值范围[0,1]。
        # 不填默认为0。
        # 当输出流为输入流 list 中的一条时，填写0。
        # 当期望生成的混流结果成为一条新流时，该值填为1。
        # 该值为1时，output_stream_id 不能出现在 input_stram_list 中，且直播后台中，不能存在相同 ID 的流。
        # @type OutputStreamType: Integer
        # @param OutputStreamBitRate: 输出流比特率。取值范围[1，10000]。
        # 不填的情况下，系统会自动判断。
        # @type OutputStreamBitRate: Integer
        # @param OutputStreamGop: 输出流GOP大小。取值范围[1,10]。
        # 不填的情况下，系统会自动判断。
        # @type OutputStreamGop: Integer
        # @param OutputStreamFrameRate: 输出流帧率大小。取值范围[1,60]。
        # 不填的情况下，系统会自动判断。
        # @type OutputStreamFrameRate: Integer
        # @param OutputAudioBitRate: 输出流音频比特率。取值范围[1,500]
        # 不填的情况下，系统会自动判断。
        # @type OutputAudioBitRate: Integer
        # @param OutputAudioSampleRate: 输出流音频采样率。取值范围[96000, 88200, 64000, 48000, 44100, 32000,24000, 22050, 16000, 12000, 11025, 8000]。
        # 不填的情况下，系统会自动判断。
        # @type OutputAudioSampleRate: Integer
        # @param OutputAudioChannels: 输出流音频声道数。取值范围[1,2]。
        # 不填的情况下，系统会自动判断。
        # @type OutputAudioChannels: Integer
        # @param MixSei: 输出流中的sei信息。如果无特殊需要，不填。
        # @type MixSei: String

        attr_accessor :OutputStreamName, :OutputStreamType, :OutputStreamBitRate, :OutputStreamGop, :OutputStreamFrameRate, :OutputAudioBitRate, :OutputAudioSampleRate, :OutputAudioChannels, :MixSei

        def initialize(outputstreamname=nil, outputstreamtype=nil, outputstreambitrate=nil, outputstreamgop=nil, outputstreamframerate=nil, outputaudiobitrate=nil, outputaudiosamplerate=nil, outputaudiochannels=nil, mixsei=nil)
          @OutputStreamName = outputstreamname
          @OutputStreamType = outputstreamtype
          @OutputStreamBitRate = outputstreambitrate
          @OutputStreamGop = outputstreamgop
          @OutputStreamFrameRate = outputstreamframerate
          @OutputAudioBitRate = outputaudiobitrate
          @OutputAudioSampleRate = outputaudiosamplerate
          @OutputAudioChannels = outputaudiochannels
          @MixSei = mixsei
        end

        def deserialize(params)
          @OutputStreamName = params['OutputStreamName']
          @OutputStreamType = params['OutputStreamType']
          @OutputStreamBitRate = params['OutputStreamBitRate']
          @OutputStreamGop = params['OutputStreamGop']
          @OutputStreamFrameRate = params['OutputStreamFrameRate']
          @OutputAudioBitRate = params['OutputAudioBitRate']
          @OutputAudioSampleRate = params['OutputAudioSampleRate']
          @OutputAudioChannels = params['OutputAudioChannels']
          @MixSei = params['MixSei']
        end
      end

      # 并发录制路数
      class ConcurrentRecordStreamNum < TencentCloud::Common::AbstractModel
        # @param Time: 时间点。
        # @type Time: String
        # @param Num: 路数。
        # @type Num: Integer

        attr_accessor :Time, :Num

        def initialize(time=nil, num=nil)
          @Time = time
          @Num = num
        end

        def deserialize(params)
          @Time = params['Time']
          @Num = params['Num']
        end
      end

      # CopyCaster请求参数结构体
      class CopyCasterRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 源导播台的ID
        # @type CasterId: Integer
        # @param CasterName: 复制产生的新导播台名称
        # @type CasterName: String
        # @param OutputStreamId: 复制产生的导播台推送到云直播的流id
        # 注意：该流id不能与云直播中的流id重复
        # @type OutputStreamId: String

        attr_accessor :CasterId, :CasterName, :OutputStreamId

        def initialize(casterid=nil, castername=nil, outputstreamid=nil)
          @CasterId = casterid
          @CasterName = castername
          @OutputStreamId = outputstreamid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          @CasterName = params['CasterName']
          @OutputStreamId = params['OutputStreamId']
        end
      end

      # CopyCaster返回参数结构体
      class CopyCasterResponse < TencentCloud::Common::AbstractModel
        # @param CasterId: 复制生成的导播台ID
        # @type CasterId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CasterId, :RequestId

        def initialize(casterid=nil, requestid=nil)
          @CasterId = casterid
          @RequestId = requestid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          @RequestId = params['RequestId']
        end
      end

      # CopyLiveAvatarRoom请求参数结构体
      class CopyLiveAvatarRoomRequest < TencentCloud::Common::AbstractModel
        # @param Name: 新直播间名称。
        # @type Name: String
        # @param SourceRoomId: 源数字人直播间 ID。
        # @type SourceRoomId: String
        # @param IsCopyScript: 是否复制话术列表。默认：true。
        # @type IsCopyScript: Boolean
        # @param Operator: 操作者。
        # @type Operator: String

        attr_accessor :Name, :SourceRoomId, :IsCopyScript, :Operator

        def initialize(name=nil, sourceroomid=nil, iscopyscript=nil, operator=nil)
          @Name = name
          @SourceRoomId = sourceroomid
          @IsCopyScript = iscopyscript
          @Operator = operator
        end

        def deserialize(params)
          @Name = params['Name']
          @SourceRoomId = params['SourceRoomId']
          @IsCopyScript = params['IsCopyScript']
          @Operator = params['Operator']
        end
      end

      # CopyLiveAvatarRoom返回参数结构体
      class CopyLiveAvatarRoomResponse < TencentCloud::Common::AbstractModel
        # @param RoomId: 数字人直播间 ID。
        # @type RoomId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RoomId, :RequestId

        def initialize(roomid=nil, requestid=nil)
          @RoomId = roomid
          @RequestId = requestid
        end

        def deserialize(params)
          @RoomId = params['RoomId']
          @RequestId = params['RequestId']
        end
      end

      # CreateAuditImages请求参数结构体
      class CreateAuditImagesRequest < TencentCloud::Common::AbstractModel
        # @param Images: <p>样本图片列表。</p>
        # @type Images: Array

        attr_accessor :Images

        def initialize(images=nil)
          @Images = images
        end

        def deserialize(params)
          unless params['Images'].nil?
            @Images = []
            params['Images'].each do |i|
              auditimage_tmp = AuditImage.new
              auditimage_tmp.deserialize(i)
              @Images << auditimage_tmp
            end
          end
        end
      end

      # CreateAuditImages返回参数结构体
      class CreateAuditImagesResponse < TencentCloud::Common::AbstractModel
        # @param Infos: <p>创建图片结果详情。</p>
        # @type Infos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Infos, :RequestId

        def initialize(infos=nil, requestid=nil)
          @Infos = infos
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              auditimagecreatedetail_tmp = AuditImageCreateDetail.new
              auditimagecreatedetail_tmp.deserialize(i)
              @Infos << auditimagecreatedetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateAuditKeywordLib请求参数结构体
      class CreateAuditKeywordLibRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>自定义词库名称。</p>
        # @type Name: String
        # @param Description: <p>自定义词库名称描述。</p>
        # @type Description: String
        # @param Suggestion: <p>处理建议。<br>可取值：Review 疑似，Block 违规。</p>
        # @type Suggestion: String
        # @param MatchType: <p>匹配模式。<br>可取值：ExactMatch 精确匹配， FuzzyMatch 模糊匹配。</p>
        # @type MatchType: String

        attr_accessor :Name, :Description, :Suggestion, :MatchType

        def initialize(name=nil, description=nil, suggestion=nil, matchtype=nil)
          @Name = name
          @Description = description
          @Suggestion = suggestion
          @MatchType = matchtype
        end

        def deserialize(params)
          @Name = params['Name']
          @Description = params['Description']
          @Suggestion = params['Suggestion']
          @MatchType = params['MatchType']
        end
      end

      # CreateAuditKeywordLib返回参数结构体
      class CreateAuditKeywordLibResponse < TencentCloud::Common::AbstractModel
        # @param LibId: <p>新建的词库 Id。</p>
        # @type LibId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LibId, :RequestId

        def initialize(libid=nil, requestid=nil)
          @LibId = libid
          @RequestId = requestid
        end

        def deserialize(params)
          @LibId = params['LibId']
          @RequestId = params['RequestId']
        end
      end

      # CreateAuditKeywords请求参数结构体
      class CreateAuditKeywordsRequest < TencentCloud::Common::AbstractModel
        # @param Keywords: <p>关键词列表。</p>
        # @type Keywords: Array
        # @param LibId: <p>直播审核词库Id。</p>
        # @type LibId: String

        attr_accessor :Keywords, :LibId

        def initialize(keywords=nil, libid=nil)
          @Keywords = keywords
          @LibId = libid
        end

        def deserialize(params)
          unless params['Keywords'].nil?
            @Keywords = []
            params['Keywords'].each do |i|
              auditkeyword_tmp = AuditKeyword.new
              auditkeyword_tmp.deserialize(i)
              @Keywords << auditkeyword_tmp
            end
          end
          @LibId = params['LibId']
        end
      end

      # CreateAuditKeywords返回参数结构体
      class CreateAuditKeywordsResponse < TencentCloud::Common::AbstractModel
        # @param KeywordIds: <p>添加成功的关键词 Id 列表。</p>
        # @type KeywordIds: Array
        # @param DupInfos: <p>重复关键词列表。</p>
        # @type DupInfos: Array
        # @param Keywords: <p>新增成功关键词列表</p>
        # @type Keywords: :class:`Tencentcloud::Live.v20180801.models.AuditKeywordInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeywordIds, :DupInfos, :Keywords, :RequestId

        def initialize(keywordids=nil, dupinfos=nil, keywords=nil, requestid=nil)
          @KeywordIds = keywordids
          @DupInfos = dupinfos
          @Keywords = keywords
          @RequestId = requestid
        end

        def deserialize(params)
          @KeywordIds = params['KeywordIds']
          unless params['DupInfos'].nil?
            @DupInfos = []
            params['DupInfos'].each do |i|
              auditkeywordinfo_tmp = AuditKeywordInfo.new
              auditkeywordinfo_tmp.deserialize(i)
              @DupInfos << auditkeywordinfo_tmp
            end
          end
          unless params['Keywords'].nil?
            @Keywords = AuditKeywordInfo.new
            @Keywords.deserialize(params['Keywords'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateAuditRule请求参数结构体
      class CreateAuditRuleRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: <p>推流域名。</p>
        # @type DomainName: String
        # @param AppName: <p>推流路径，与推流和播放地址中的AppName 保持一致。</p>
        # @type AppName: String
        # @param TemplateId: <p>审核模板 ID。</p>
        # @type TemplateId: Integer
        # @param StreamName: <p>流名称。 不传默认为空。</p>
        # @type StreamName: String

        attr_accessor :DomainName, :AppName, :TemplateId, :StreamName

        def initialize(domainname=nil, appname=nil, templateid=nil, streamname=nil)
          @DomainName = domainname
          @AppName = appname
          @TemplateId = templateid
          @StreamName = streamname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @TemplateId = params['TemplateId']
          @StreamName = params['StreamName']
        end
      end

      # CreateAuditRule返回参数结构体
      class CreateAuditRuleResponse < TencentCloud::Common::AbstractModel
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

      # CreateAuditTemplate请求参数结构体
      class CreateAuditTemplateRequest < TencentCloud::Common::AbstractModel
        # @param AuditTemplate: <p>审核模板。</p>
        # @type AuditTemplate: :class:`Tencentcloud::Live.v20180801.models.AuditTemplate`

        attr_accessor :AuditTemplate

        def initialize(audittemplate=nil)
          @AuditTemplate = audittemplate
        end

        def deserialize(params)
          unless params['AuditTemplate'].nil?
            @AuditTemplate = AuditTemplate.new
            @AuditTemplate.deserialize(params['AuditTemplate'])
          end
        end
      end

      # CreateAuditTemplate返回参数结构体
      class CreateAuditTemplateResponse < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 ID 。</p>
        # @type TemplateId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TemplateId, :RequestId

        def initialize(templateid=nil, requestid=nil)
          @TemplateId = templateid
          @RequestId = requestid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @RequestId = params['RequestId']
        end
      end

      # CreateAvatarEditingLive请求参数结构体
      class CreateAvatarEditingLiveRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，这里是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param ImageUrl: <p>各种编辑场景的参考图</p>
        # @type ImageUrl: String
        # @param EditingType: <p>支持的编辑类型</p><p>枚举值：</p><ul><li>style_transfer： 整体风格迁移</li><li>virtual_tryon： 虚拟试穿</li><li>subject_replacement： 主体替换</li><li>background_replacement： 背景替换</li></ul><p>默认值：style_transfer</p>
        # @type EditingType: String
        # @param PublishCdnUrl: <p>转推给cdn的url地址</p>
        # @type PublishCdnUrl: String
        # @param Model: <p>实时编辑模型</p><p>枚举值：</p><ul><li>V-avatar-s2： avatar-s2</li><li>V-avatar-s3： avatar-s3</li></ul><p>默认值：V-avatar-s2</p>
        # @type Model: String
        # @param Images: <p>编辑场景的原素材</p>
        # @type Images: Array
        # @param Prompt: <p>想编辑的内容提示词</p>
        # @type Prompt: String
        # @param Enhance: <p>表示开启提示词增强，平台先增强提示词，再开始编辑。</p><p>枚举值：</p><ul><li>true： 开启提示词增强</li><li>false： 关闭提示词增强</li></ul><p>直接使用传入的 prompt。 省略或 null 时默认为 true； 已使用增强接口返回的 prompt 时，传 false，避免重复增强</p>
        # @type Enhance: Boolean

        attr_accessor :ChannelId, :ImageUrl, :EditingType, :PublishCdnUrl, :Model, :Images, :Prompt, :Enhance

        def initialize(channelid=nil, imageurl=nil, editingtype=nil, publishcdnurl=nil, model=nil, images=nil, prompt=nil, enhance=nil)
          @ChannelId = channelid
          @ImageUrl = imageurl
          @EditingType = editingtype
          @PublishCdnUrl = publishcdnurl
          @Model = model
          @Images = images
          @Prompt = prompt
          @Enhance = enhance
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @ImageUrl = params['ImageUrl']
          @EditingType = params['EditingType']
          @PublishCdnUrl = params['PublishCdnUrl']
          @Model = params['Model']
          @Images = params['Images']
          @Prompt = params['Prompt']
          @Enhance = params['Enhance']
        end
      end

      # CreateAvatarEditingLive返回参数结构体
      class CreateAvatarEditingLiveResponse < TencentCloud::Common::AbstractModel
        # @param LiveId: <p>实时编辑会话ID</p>
        # @type LiveId: String
        # @param Status: <p>实时编辑会话的状态</p><p>枚举值：</p><ul><li>waiting： 等待中</li><li>on_live： 直播中</li><li>ending： 结束中</li><li>ended： 已结束</li><li>prepared： 准备中</li></ul>
        # @type Status: String
        # @param ChannelId: <p>通道ID，这里是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param RelayTaskId: <p>转推任务ID</p>
        # @type RelayTaskId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LiveId, :Status, :ChannelId, :RelayTaskId, :RequestId

        def initialize(liveid=nil, status=nil, channelid=nil, relaytaskid=nil, requestid=nil)
          @LiveId = liveid
          @Status = status
          @ChannelId = channelid
          @RelayTaskId = relaytaskid
          @RequestId = requestid
        end

        def deserialize(params)
          @LiveId = params['LiveId']
          @Status = params['Status']
          @ChannelId = params['ChannelId']
          @RelayTaskId = params['RelayTaskId']
          @RequestId = params['RequestId']
        end
      end

      # CreateAvatarRealtimeSession请求参数结构体
      class CreateAvatarRealtimeSessionRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，这里是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param ImageUrl: <p>各种编辑场景的参考图</p>
        # @type ImageUrl: String
        # @param Model: <p>实时会话模型</p><p>枚举值：</p><ul><li>V-avatar-s2： avatar-s2</li><li>V-avatar-s3： avatar-s3</li></ul><p>默认值：V-avatar-s2</p>
        # @type Model: String
        # @param ActionEnabled: <p>创建的实时会话，是否支持动作设置</p><p>枚举值：</p><ul><li>true： 支持</li><li>false： 不支持</li></ul><p>默认值：true</p><p>只V-avatar-s2支持</p>
        # @type ActionEnabled: Boolean
        # @param ActionLibraryId: <p>动作库ID，其中0个系统自带动作库</p><p>默认值：0</p><p>只V-avatar-s2模型支持</p>
        # @type ActionLibraryId: String
        # @param Moderation: <p>内容安全审核</p><p>枚举值：</p><ul><li>disabled： 不审核</li><li>strict： 开启审核</li></ul><p>默认值：disabled</p><p>只V-avatar-s2模型支持</p>
        # @type Moderation: String
        # @param IdleMotionEnabled: <p>待机动作</p><p>枚举值：</p><ul><li>true： 开启</li><li>false： 关闭</li></ul>
        # @type IdleMotionEnabled: String
        # @param PublishCdnUrl: <p>转推目标地址：把数字人画面推到客户自己直播账号的推流地址，只支持 rtmp</p>
        # @type PublishCdnUrl: String
        # @param Persona: <p>实时会话数字人人设</p><p>只有V-avatar-s3模型支持</p>
        # @type Persona: String

        attr_accessor :ChannelId, :ImageUrl, :Model, :ActionEnabled, :ActionLibraryId, :Moderation, :IdleMotionEnabled, :PublishCdnUrl, :Persona

        def initialize(channelid=nil, imageurl=nil, model=nil, actionenabled=nil, actionlibraryid=nil, moderation=nil, idlemotionenabled=nil, publishcdnurl=nil, persona=nil)
          @ChannelId = channelid
          @ImageUrl = imageurl
          @Model = model
          @ActionEnabled = actionenabled
          @ActionLibraryId = actionlibraryid
          @Moderation = moderation
          @IdleMotionEnabled = idlemotionenabled
          @PublishCdnUrl = publishcdnurl
          @Persona = persona
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @ImageUrl = params['ImageUrl']
          @Model = params['Model']
          @ActionEnabled = params['ActionEnabled']
          @ActionLibraryId = params['ActionLibraryId']
          @Moderation = params['Moderation']
          @IdleMotionEnabled = params['IdleMotionEnabled']
          @PublishCdnUrl = params['PublishCdnUrl']
          @Persona = params['Persona']
        end
      end

      # CreateAvatarRealtimeSession返回参数结构体
      class CreateAvatarRealtimeSessionResponse < TencentCloud::Common::AbstractModel
        # @param LiveId: <p>实时编辑会话ID</p>
        # @type LiveId: String
        # @param Status: <p>实时编辑会话的状态</p><p>枚举值：</p><ul><li>waiting： 等待中</li><li>on_live： 直播中</li><li>ending： 结束中</li><li>ended： 已结束</li><li>prepared： 准备中</li></ul>
        # @type Status: String
        # @param ChannelId: <p>通道ID，这里是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param RelayError: <p>生成的直播画面转推失败信息</p>
        # @type RelayError: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LiveId, :Status, :ChannelId, :RelayError, :RequestId

        def initialize(liveid=nil, status=nil, channelid=nil, relayerror=nil, requestid=nil)
          @LiveId = liveid
          @Status = status
          @ChannelId = channelid
          @RelayError = relayerror
          @RequestId = requestid
        end

        def deserialize(params)
          @LiveId = params['LiveId']
          @Status = params['Status']
          @ChannelId = params['ChannelId']
          @RelayError = params['RelayError']
          @RequestId = params['RequestId']
        end
      end

      # CreateCasterInputPushUrl请求参数结构体
      class CreateCasterInputPushUrlRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID
        # @type CasterId: Integer
        # @param InputIndex: 请求生成推流地址的输入Index。
        # 允许范围[1,24]。
        # @type InputIndex: Integer
        # @param Protocol: 生成推流地址协议。
        # 范围[rtmp,webrtc]。
        # 注：获取webrtc推流地址时，需配合腾讯云快直播推流sdk才可成功推流。
        # @type Protocol: String

        attr_accessor :CasterId, :InputIndex, :Protocol

        def initialize(casterid=nil, inputindex=nil, protocol=nil)
          @CasterId = casterid
          @InputIndex = inputindex
          @Protocol = protocol
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          @InputIndex = params['InputIndex']
          @Protocol = params['Protocol']
        end
      end

      # CreateCasterInputPushUrl返回参数结构体
      class CreateCasterInputPushUrlResponse < TencentCloud::Common::AbstractModel
        # @param PushUrl: 生成可使用的推流地址。
        # @type PushUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PushUrl, :RequestId

        def initialize(pushurl=nil, requestid=nil)
          @PushUrl = pushurl
          @RequestId = requestid
        end

        def deserialize(params)
          @PushUrl = params['PushUrl']
          @RequestId = params['RequestId']
        end
      end

      # CreateCasterPgmFromPvw请求参数结构体
      class CreateCasterPgmFromPvwRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer

        attr_accessor :CasterId

        def initialize(casterid=nil)
          @CasterId = casterid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
        end
      end

      # CreateCasterPgmFromPvw返回参数结构体
      class CreateCasterPgmFromPvwResponse < TencentCloud::Common::AbstractModel
        # @param PgmPlayUrl: 主监任务的rtmp协议预览地址。
        # 注：该地址仅供预览，不可分发。
        # @type PgmPlayUrl: String
        # @param CdnPlayUrl: 注：该字段已废弃，请结合腾讯云直播播放地址生成策略生成cdn播放地址
        # @type CdnPlayUrl: String
        # @param CdnStreamId: 主监任务在腾讯云直播侧的流ID。
        # @type CdnStreamId: String
        # @param PgmWebRTCPlayUrl: 主监任务的webrtc协议播放地址。
        # 注：
        # 1.该预览地址仅作为预览，不可分发。
        # 2.webrtc播放地址需配合腾讯云快直播播放sdk使用。
        # @type PgmWebRTCPlayUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PgmPlayUrl, :CdnPlayUrl, :CdnStreamId, :PgmWebRTCPlayUrl, :RequestId

        def initialize(pgmplayurl=nil, cdnplayurl=nil, cdnstreamid=nil, pgmwebrtcplayurl=nil, requestid=nil)
          @PgmPlayUrl = pgmplayurl
          @CdnPlayUrl = cdnplayurl
          @CdnStreamId = cdnstreamid
          @PgmWebRTCPlayUrl = pgmwebrtcplayurl
          @RequestId = requestid
        end

        def deserialize(params)
          @PgmPlayUrl = params['PgmPlayUrl']
          @CdnPlayUrl = params['CdnPlayUrl']
          @CdnStreamId = params['CdnStreamId']
          @PgmWebRTCPlayUrl = params['PgmWebRTCPlayUrl']
          @RequestId = params['RequestId']
        end
      end

      # CreateCasterPgm请求参数结构体
      class CreateCasterPgmRequest < TencentCloud::Common::AbstractModel
        # @param PgmDisplayInfo: 导播台展示信息参数。
        # @type PgmDisplayInfo: :class:`Tencentcloud::Live.v20180801.models.CasterDisplayInfo`
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer

        attr_accessor :PgmDisplayInfo, :CasterId

        def initialize(pgmdisplayinfo=nil, casterid=nil)
          @PgmDisplayInfo = pgmdisplayinfo
          @CasterId = casterid
        end

        def deserialize(params)
          unless params['PgmDisplayInfo'].nil?
            @PgmDisplayInfo = CasterDisplayInfo.new
            @PgmDisplayInfo.deserialize(params['PgmDisplayInfo'])
          end
          @CasterId = params['CasterId']
        end
      end

      # CreateCasterPgm返回参数结构体
      class CreateCasterPgmResponse < TencentCloud::Common::AbstractModel
        # @param PgmPlayUrl: 主监任务的rtmp协议预览地址。
        # 注：该地址仅供预览，不可分发。
        # @type PgmPlayUrl: String
        # @param CdnPlayUrl: 注：该字段已废弃，请结合腾讯云直播播放地址生成策略生成cdn播放地址。
        # @type CdnPlayUrl: String
        # @param CdnStreamId: 主监任务在腾讯云直播侧的流ID。
        # @type CdnStreamId: String
        # @param PgmWebRTCPlayUrl: 主监任务的webrtc协议播放地址。
        # 注：
        # 1. 该预览地址仅作为预览，不可分发。
        # 2. webrtc播放地址需配合腾讯云快直播播放sdk使用。
        # @type PgmWebRTCPlayUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PgmPlayUrl, :CdnPlayUrl, :CdnStreamId, :PgmWebRTCPlayUrl, :RequestId

        def initialize(pgmplayurl=nil, cdnplayurl=nil, cdnstreamid=nil, pgmwebrtcplayurl=nil, requestid=nil)
          @PgmPlayUrl = pgmplayurl
          @CdnPlayUrl = cdnplayurl
          @CdnStreamId = cdnstreamid
          @PgmWebRTCPlayUrl = pgmwebrtcplayurl
          @RequestId = requestid
        end

        def deserialize(params)
          @PgmPlayUrl = params['PgmPlayUrl']
          @CdnPlayUrl = params['CdnPlayUrl']
          @CdnStreamId = params['CdnStreamId']
          @PgmWebRTCPlayUrl = params['PgmWebRTCPlayUrl']
          @RequestId = params['RequestId']
        end
      end

      # CreateCasterPvw请求参数结构体
      class CreateCasterPvwRequest < TencentCloud::Common::AbstractModel
        # @param PvwDisplayInfo: 导播台预监展示信息参数
        # @type PvwDisplayInfo: :class:`Tencentcloud::Live.v20180801.models.CasterDisplayInfo`
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer

        attr_accessor :PvwDisplayInfo, :CasterId

        def initialize(pvwdisplayinfo=nil, casterid=nil)
          @PvwDisplayInfo = pvwdisplayinfo
          @CasterId = casterid
        end

        def deserialize(params)
          unless params['PvwDisplayInfo'].nil?
            @PvwDisplayInfo = CasterDisplayInfo.new
            @PvwDisplayInfo.deserialize(params['PvwDisplayInfo'])
          end
          @CasterId = params['CasterId']
        end
      end

      # CreateCasterPvw返回参数结构体
      class CreateCasterPvwResponse < TencentCloud::Common::AbstractModel
        # @param PvwPlayUrl: 预监任务的画面rtmp协议预览地址。
        # 注：该预览地址仅供画面预览，不可分发。
        # @type PvwPlayUrl: String
        # @param PvwWebRTCPlayUrl: 预监任务的webrtc协议预览画面。
        # 注：
        # 1. 该预览地址仅供预览，不可分发。
        # 2. webrtc播放地址，需配合腾讯云快直播播放sdk使用
        # @type PvwWebRTCPlayUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PvwPlayUrl, :PvwWebRTCPlayUrl, :RequestId

        def initialize(pvwplayurl=nil, pvwwebrtcplayurl=nil, requestid=nil)
          @PvwPlayUrl = pvwplayurl
          @PvwWebRTCPlayUrl = pvwwebrtcplayurl
          @RequestId = requestid
        end

        def deserialize(params)
          @PvwPlayUrl = params['PvwPlayUrl']
          @PvwWebRTCPlayUrl = params['PvwWebRTCPlayUrl']
          @RequestId = params['RequestId']
        end
      end

      # CreateCaster请求参数结构体
      class CreateCasterRequest < TencentCloud::Common::AbstractModel
        # @param CasterName: <p>导播台名称</p>
        # @type CasterName: String
        # @param Description: <p>导播台的描述<br>最大允许长度256</p>
        # @type Description: String
        # @param ExpireTime: <p>导播台的过期时间戳。值为-1或unix时间戳。<br>默认值为-1。<br>当值为-1时，表示该导播台永不过期。<br>当值为正常unix时间戳时，导播台将在该时间过期。<br>导播台过期后，预监与主监画面将自动停止，转推自动停止。<br>点播、直播url将停止转拉，推流url需自行停止推流。</p>
        # @type ExpireTime: Integer
        # @param DelayTime: <p>导播台延时播放时间，单位为秒。<br>默认为0，最大支持300秒</p>
        # @type DelayTime: Integer
        # @param TransitionType: <p>导播台转场类型。<br>默认为空。<br>允许使用通过DescribeCasterTransitionTypes接口中查询到的转场类型。</p>
        # @type TransitionType: String
        # @param PgmWidth: <p>导播台主监输出的宽度，单位为像素。<br>默认为1280，最大允许4096。</p>
        # @type PgmWidth: Integer
        # @param PgmHeight: <p>导播台主监输出的高度，单位为像素。<br>默认为720，最大允许2160。</p>
        # @type PgmHeight: Integer
        # @param PgmFps: <p>导播台主监输出的帧率。<br>默认为0，表示随源输出。<br>最大支持60。</p>
        # @type PgmFps: Integer
        # @param PgmBitRate: <p>导播台主监输出的码率，单位为kbps。<br>默认为0，表示随源的码率输出。<br>最大允许10000kbps。</p>
        # @type PgmBitRate: Integer
        # @param FeeType: <p>导播台的计费类型。<br>0 通用型<br>1 播单型。<br>注： 本参数暂无作用。</p>
        # @type FeeType: Integer
        # @param PgmAudioBitRate: <p>导播台主监输出的音频码率，单位为kbps。<br>可选项：[0, 128, 192, 256]<br>默认值为0，表示随源的音频码率输出。</p>
        # @type PgmAudioBitRate: Integer
        # @param PgmVcodec: <p>导播台主监输出的编码方式</p><p>枚举值：</p><ul><li>h264： h264编码</li><li>h265： h265编码</li></ul><p>默认值：h264</p>
        # @type PgmVcodec: String

        attr_accessor :CasterName, :Description, :ExpireTime, :DelayTime, :TransitionType, :PgmWidth, :PgmHeight, :PgmFps, :PgmBitRate, :FeeType, :PgmAudioBitRate, :PgmVcodec

        def initialize(castername=nil, description=nil, expiretime=nil, delaytime=nil, transitiontype=nil, pgmwidth=nil, pgmheight=nil, pgmfps=nil, pgmbitrate=nil, feetype=nil, pgmaudiobitrate=nil, pgmvcodec=nil)
          @CasterName = castername
          @Description = description
          @ExpireTime = expiretime
          @DelayTime = delaytime
          @TransitionType = transitiontype
          @PgmWidth = pgmwidth
          @PgmHeight = pgmheight
          @PgmFps = pgmfps
          @PgmBitRate = pgmbitrate
          @FeeType = feetype
          @PgmAudioBitRate = pgmaudiobitrate
          @PgmVcodec = pgmvcodec
        end

        def deserialize(params)
          @CasterName = params['CasterName']
          @Description = params['Description']
          @ExpireTime = params['ExpireTime']
          @DelayTime = params['DelayTime']
          @TransitionType = params['TransitionType']
          @PgmWidth = params['PgmWidth']
          @PgmHeight = params['PgmHeight']
          @PgmFps = params['PgmFps']
          @PgmBitRate = params['PgmBitRate']
          @FeeType = params['FeeType']
          @PgmAudioBitRate = params['PgmAudioBitRate']
          @PgmVcodec = params['PgmVcodec']
        end
      end

      # CreateCaster返回参数结构体
      class CreateCasterResponse < TencentCloud::Common::AbstractModel
        # @param CasterId: <p>导播台ID</p>
        # @type CasterId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CasterId, :RequestId

        def initialize(casterid=nil, requestid=nil)
          @CasterId = casterid
          @RequestId = requestid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          @RequestId = params['RequestId']
        end
      end

      # CreateCommonMixStream请求参数结构体
      class CreateCommonMixStreamRequest < TencentCloud::Common::AbstractModel
        # @param MixStreamSessionId: 混流会话（申请混流开始到取消混流结束）标识 ID。80字节以内，仅含字母、数字以及下划线的字符串。
        # @type MixStreamSessionId: String
        # @param InputStreamList: 混流输入流列表。
        # @type InputStreamList: Array
        # @param OutputParams: 混流输出流参数。
        # @type OutputParams: :class:`Tencentcloud::Live.v20180801.models.CommonMixOutputParams`
        # @param MixStreamTemplateId: 输入模板 ID，若设置该参数，将按默认模板布局输出，无需填入自定义位置参数。
        # 不填默认为0。
        # 两输入源支持10，20，30，40，50。
        # 三输入源支持310，390，391。
        # 四输入源支持410。
        # 五输入源支持510，590。
        # 六输入源支持610。
        # @type MixStreamTemplateId: Integer
        # @param ControlParams: 混流的特殊控制参数。如无特殊需求，无需填写。
        # @type ControlParams: :class:`Tencentcloud::Live.v20180801.models.CommonMixControlParams`

        attr_accessor :MixStreamSessionId, :InputStreamList, :OutputParams, :MixStreamTemplateId, :ControlParams

        def initialize(mixstreamsessionid=nil, inputstreamlist=nil, outputparams=nil, mixstreamtemplateid=nil, controlparams=nil)
          @MixStreamSessionId = mixstreamsessionid
          @InputStreamList = inputstreamlist
          @OutputParams = outputparams
          @MixStreamTemplateId = mixstreamtemplateid
          @ControlParams = controlparams
        end

        def deserialize(params)
          @MixStreamSessionId = params['MixStreamSessionId']
          unless params['InputStreamList'].nil?
            @InputStreamList = []
            params['InputStreamList'].each do |i|
              commonmixinputparam_tmp = CommonMixInputParam.new
              commonmixinputparam_tmp.deserialize(i)
              @InputStreamList << commonmixinputparam_tmp
            end
          end
          unless params['OutputParams'].nil?
            @OutputParams = CommonMixOutputParams.new
            @OutputParams.deserialize(params['OutputParams'])
          end
          @MixStreamTemplateId = params['MixStreamTemplateId']
          unless params['ControlParams'].nil?
            @ControlParams = CommonMixControlParams.new
            @ControlParams.deserialize(params['ControlParams'])
          end
        end
      end

      # CreateCommonMixStream返回参数结构体
      class CreateCommonMixStreamResponse < TencentCloud::Common::AbstractModel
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

      # CreateCustomDictTemplate请求参数结构体
      class CreateCustomDictTemplateRequest < TencentCloud::Common::AbstractModel
        # @param CustomDictTemplate: <p>字幕热词模板。</p>
        # @type CustomDictTemplate: :class:`Tencentcloud::Live.v20180801.models.HotWordsTemplate`

        attr_accessor :CustomDictTemplate

        def initialize(customdicttemplate=nil)
          @CustomDictTemplate = customdicttemplate
        end

        def deserialize(params)
          unless params['CustomDictTemplate'].nil?
            @CustomDictTemplate = HotWordsTemplate.new
            @CustomDictTemplate.deserialize(params['CustomDictTemplate'])
          end
        end
      end

      # CreateCustomDictTemplate返回参数结构体
      class CreateCustomDictTemplateResponse < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 ID 。</p>
        # @type TemplateId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TemplateId, :RequestId

        def initialize(templateid=nil, requestid=nil)
          @TemplateId = templateid
          @RequestId = requestid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @RequestId = params['RequestId']
        end
      end

      # CreateLiveAvatarCloneFigure请求参数结构体
      class CreateLiveAvatarCloneFigureRequest < TencentCloud::Common::AbstractModel
        # @param SceneType: <p>形象克隆场景类型</p><p>枚举值：</p><ul><li>PHOTO： 图生数字人</li><li>GREEN_SCREEN： 绿幕数字人</li><li>REAL_SHOT： 实景数字人</li></ul>
        # @type SceneType: String
        # @param FigureName: <p>克隆的形象的名字</p>
        # @type FigureName: String
        # @param MaterialUrl: <p>克隆的形象的url</p>
        # @type MaterialUrl: String
        # @param Gender: <p>克隆的形象的性别</p><p>枚举值：</p><ul><li>MALE： 男</li><li>FEMALE： 女</li><li>UNKNOWN： 不知道</li></ul>
        # @type Gender: String
        # @param IdentityWrittenUrl: <p>授权pdf</p>
        # @type IdentityWrittenUrl: String
        # @param IdentityVideoUrl: <p>授权视频</p>
        # @type IdentityVideoUrl: String
        # @param PhotoVersion: <p>图生视频时，动作训练幅度大小</p><p>枚举值：</p><ul><li>0： 只有头部轻微动</li><li>1： 头部跟身体均动</li></ul>
        # @type PhotoVersion: Integer

        attr_accessor :SceneType, :FigureName, :MaterialUrl, :Gender, :IdentityWrittenUrl, :IdentityVideoUrl, :PhotoVersion

        def initialize(scenetype=nil, figurename=nil, materialurl=nil, gender=nil, identitywrittenurl=nil, identityvideourl=nil, photoversion=nil)
          @SceneType = scenetype
          @FigureName = figurename
          @MaterialUrl = materialurl
          @Gender = gender
          @IdentityWrittenUrl = identitywrittenurl
          @IdentityVideoUrl = identityvideourl
          @PhotoVersion = photoversion
        end

        def deserialize(params)
          @SceneType = params['SceneType']
          @FigureName = params['FigureName']
          @MaterialUrl = params['MaterialUrl']
          @Gender = params['Gender']
          @IdentityWrittenUrl = params['IdentityWrittenUrl']
          @IdentityVideoUrl = params['IdentityVideoUrl']
          @PhotoVersion = params['PhotoVersion']
        end
      end

      # CreateLiveAvatarCloneFigure返回参数结构体
      class CreateLiveAvatarCloneFigureResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>该图克隆形象生成的任务id</p>
        # @type TaskId: String
        # @param Status: <p>该克隆形象返回的状态</p><p>枚举值：</p><ul><li>SUBMITTING： 已受理</li><li>CHECKING： 检查中</li><li>QUEUE： 排队中</li><li>MAKING： 训练中</li><li>CONFIRMING： 效果确认</li><li>SUCCESS： 成功</li><li>FAIL： 失败</li></ul>
        # @type Status: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskId, :Status, :RequestId

        def initialize(taskid=nil, status=nil, requestid=nil)
          @TaskId = taskid
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # CreateLiveAvatarRoom请求参数结构体
      class CreateLiveAvatarRoomRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>直播间名称。</p>
        # @type Name: String
        # @param Operator: <p>操作者。</p>
        # @type Operator: String
        # @param AvatarKey: <p>形象ID</p>
        # @type AvatarKey: String
        # @param TimbreKey: <p>音色ID</p>
        # @type TimbreKey: String
        # @param LiveMode: <p>房间模式</p><p>枚举值：</p><ul><li>INTERACT： 交互模式</li><li>FREE： 自由模式</li><li>NORMAL： 普通模式</li></ul>
        # @type LiveMode: String

        attr_accessor :Name, :Operator, :AvatarKey, :TimbreKey, :LiveMode

        def initialize(name=nil, operator=nil, avatarkey=nil, timbrekey=nil, livemode=nil)
          @Name = name
          @Operator = operator
          @AvatarKey = avatarkey
          @TimbreKey = timbrekey
          @LiveMode = livemode
        end

        def deserialize(params)
          @Name = params['Name']
          @Operator = params['Operator']
          @AvatarKey = params['AvatarKey']
          @TimbreKey = params['TimbreKey']
          @LiveMode = params['LiveMode']
        end
      end

      # CreateLiveAvatarRoom返回参数结构体
      class CreateLiveAvatarRoomResponse < TencentCloud::Common::AbstractModel
        # @param RoomId: <p>数字人直播间 ID。</p>
        # @type RoomId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RoomId, :RequestId

        def initialize(roomid=nil, requestid=nil)
          @RoomId = roomid
          @RequestId = requestid
        end

        def deserialize(params)
          @RoomId = params['RoomId']
          @RequestId = params['RequestId']
        end
      end

      # CreateLiveAvatarScript请求参数结构体
      class CreateLiveAvatarScriptRequest < TencentCloud::Common::AbstractModel
        # @param Title: <p>话术标题。限制500字节。</p>
        # @type Title: String
        # @param Content: <p>话术内容。中文最大支持150个汉字（全角标点符号算一个汉字）；英文最大支持500个字母（半角标点符号算一个字母）。</p>
        # @type Content: String
        # @param RoomId: <p>话术所属的数字人直播间 ID。</p>
        # @type RoomId: String
        # @param SpecifyPosition: <p>话术插入时，可根据已有话术位置，指定新话术插入位置。<br>如已有三条话术100，200，300。<br>新话术可选择150插入到第一条和第二条中间。</p>
        # @type SpecifyPosition: Integer
        # @param Operator: <p>操作者。</p>
        # @type Operator: String
        # @param ProductId: <p>话术所属的数字人产品 ID。</p>
        # @type ProductId: String

        attr_accessor :Title, :Content, :RoomId, :SpecifyPosition, :Operator, :ProductId

        def initialize(title=nil, content=nil, roomid=nil, specifyposition=nil, operator=nil, productid=nil)
          @Title = title
          @Content = content
          @RoomId = roomid
          @SpecifyPosition = specifyposition
          @Operator = operator
          @ProductId = productid
        end

        def deserialize(params)
          @Title = params['Title']
          @Content = params['Content']
          @RoomId = params['RoomId']
          @SpecifyPosition = params['SpecifyPosition']
          @Operator = params['Operator']
          @ProductId = params['ProductId']
        end
      end

      # CreateLiveAvatarScript返回参数结构体
      class CreateLiveAvatarScriptResponse < TencentCloud::Common::AbstractModel
        # @param ScriptId: <p>话术 ID。</p>
        # @type ScriptId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ScriptId, :RequestId

        def initialize(scriptid=nil, requestid=nil)
          @ScriptId = scriptid
          @RequestId = requestid
        end

        def deserialize(params)
          @ScriptId = params['ScriptId']
          @RequestId = params['RequestId']
        end
      end

      # CreateLiveCallbackRule请求参数结构体
      class CreateLiveCallbackRuleRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为live。
        # @type AppName: String
        # @param TemplateId: 模板ID。
        # @type TemplateId: Integer

        attr_accessor :DomainName, :AppName, :TemplateId

        def initialize(domainname=nil, appname=nil, templateid=nil)
          @DomainName = domainname
          @AppName = appname
          @TemplateId = templateid
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @TemplateId = params['TemplateId']
        end
      end

      # CreateLiveCallbackRule返回参数结构体
      class CreateLiveCallbackRuleResponse < TencentCloud::Common::AbstractModel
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

      # CreateLiveCallbackTemplate请求参数结构体
      class CreateLiveCallbackTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateName: 模板名称。
        # 长度上限：255字节。
        # 仅支持中文、英文、数字、_、-。
        # @type TemplateName: String
        # @param Description: 描述信息。
        # 长度上限：1024字节。
        # 仅支持中文、英文、数字、_、-。
        # @type Description: String
        # @param StreamBeginNotifyUrl: 开播回调 URL，
        # 相关协议文档：[事件消息通知](/document/product/267/32744)。
        # @type StreamBeginNotifyUrl: String
        # @param StreamEndNotifyUrl: 断流回调 URL，
        # 相关协议文档：[事件消息通知](/document/product/267/32744)。
        # @type StreamEndNotifyUrl: String
        # @param RecordNotifyUrl: 录制文件回调 URL，
        # 相关协议文档：[事件消息通知](/document/product/267/32744)。
        # @type RecordNotifyUrl: String
        # @param RecordStatusNotifyUrl: 录制状态回调 URL ，
        # 相关协议文档：[事件消息通知](/document/product/267/32744)。
        # @type RecordStatusNotifyUrl: String
        # @param SnapshotNotifyUrl: 截图回调 URL，
        # 相关协议文档：[事件消息通知](/document/product/267/32744)。
        # @type SnapshotNotifyUrl: String
        # @param PornCensorshipNotifyUrl: 鉴黄回调 URL ，
        # 相关协议文档：[事件消息通知](/document/product/267/32741)。
        # @type PornCensorshipNotifyUrl: String
        # @param CallbackKey: 回调 Key，回调 URL 公用，回调签名详见事件消息通知文档。
        # [事件消息通知](/document/product/267/32744)。
        # @type CallbackKey: String
        # @param StreamMixNotifyUrl: 参数已弃用。
        # @type StreamMixNotifyUrl: String
        # @param PushExceptionNotifyUrl: 推流异常回调 URL。
        # @type PushExceptionNotifyUrl: String
        # @param AudioAuditNotifyUrl: 音频审核回调 URL。
        # @type AudioAuditNotifyUrl: String
        # @param RecordExceptionNotifyUrl: 录制异常回调 URL。
        # @type RecordExceptionNotifyUrl: String
        # @param RecordExceptionLevels: 录制异常回调级别，可选择：error、warning、info。
        # @type RecordExceptionLevels: Array

        attr_accessor :TemplateName, :Description, :StreamBeginNotifyUrl, :StreamEndNotifyUrl, :RecordNotifyUrl, :RecordStatusNotifyUrl, :SnapshotNotifyUrl, :PornCensorshipNotifyUrl, :CallbackKey, :StreamMixNotifyUrl, :PushExceptionNotifyUrl, :AudioAuditNotifyUrl, :RecordExceptionNotifyUrl, :RecordExceptionLevels

        def initialize(templatename=nil, description=nil, streambeginnotifyurl=nil, streamendnotifyurl=nil, recordnotifyurl=nil, recordstatusnotifyurl=nil, snapshotnotifyurl=nil, porncensorshipnotifyurl=nil, callbackkey=nil, streammixnotifyurl=nil, pushexceptionnotifyurl=nil, audioauditnotifyurl=nil, recordexceptionnotifyurl=nil, recordexceptionlevels=nil)
          @TemplateName = templatename
          @Description = description
          @StreamBeginNotifyUrl = streambeginnotifyurl
          @StreamEndNotifyUrl = streamendnotifyurl
          @RecordNotifyUrl = recordnotifyurl
          @RecordStatusNotifyUrl = recordstatusnotifyurl
          @SnapshotNotifyUrl = snapshotnotifyurl
          @PornCensorshipNotifyUrl = porncensorshipnotifyurl
          @CallbackKey = callbackkey
          @StreamMixNotifyUrl = streammixnotifyurl
          @PushExceptionNotifyUrl = pushexceptionnotifyurl
          @AudioAuditNotifyUrl = audioauditnotifyurl
          @RecordExceptionNotifyUrl = recordexceptionnotifyurl
          @RecordExceptionLevels = recordexceptionlevels
        end

        def deserialize(params)
          @TemplateName = params['TemplateName']
          @Description = params['Description']
          @StreamBeginNotifyUrl = params['StreamBeginNotifyUrl']
          @StreamEndNotifyUrl = params['StreamEndNotifyUrl']
          @RecordNotifyUrl = params['RecordNotifyUrl']
          @RecordStatusNotifyUrl = params['RecordStatusNotifyUrl']
          @SnapshotNotifyUrl = params['SnapshotNotifyUrl']
          @PornCensorshipNotifyUrl = params['PornCensorshipNotifyUrl']
          @CallbackKey = params['CallbackKey']
          @StreamMixNotifyUrl = params['StreamMixNotifyUrl']
          @PushExceptionNotifyUrl = params['PushExceptionNotifyUrl']
          @AudioAuditNotifyUrl = params['AudioAuditNotifyUrl']
          @RecordExceptionNotifyUrl = params['RecordExceptionNotifyUrl']
          @RecordExceptionLevels = params['RecordExceptionLevels']
        end
      end

      # CreateLiveCallbackTemplate返回参数结构体
      class CreateLiveCallbackTemplateResponse < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板ID。
        # @type TemplateId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TemplateId, :RequestId

        def initialize(templateid=nil, requestid=nil)
          @TemplateId = templateid
          @RequestId = requestid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @RequestId = params['RequestId']
        end
      end

      # CreateLiveCloudEffect请求参数结构体
      class CreateLiveCloudEffectRequest < TencentCloud::Common::AbstractModel
        # @param Prompt: <p>用于生成云端特效的 Prompt。示例：飞鸟。Prompt 和 ImageUrl 二选一。</p>
        # @type Prompt: String
        # @param TemplateId: <p>模板生礼物的模板ID。目前支持的模板ID：queen_accession, wizard_of_oz，red_envelopes，fishermen，captain_america。</p>
        # @type TemplateId: String
        # @param ImageUrl: <p>输入我的图片地址，用于生成云端特效。ImageUrl 和 Prompt 二选一。</p>
        # @type ImageUrl: String
        # @param Type: <p>指定生成云端特效的方式。默认自动选取。标准方式：text2video，高品质方式：text2video_hq。</p>
        # @type Type: String
        # @param Operator: <p>操作者名称。</p>
        # @type Operator: String

        attr_accessor :Prompt, :TemplateId, :ImageUrl, :Type, :Operator

        def initialize(prompt=nil, templateid=nil, imageurl=nil, type=nil, operator=nil)
          @Prompt = prompt
          @TemplateId = templateid
          @ImageUrl = imageurl
          @Type = type
          @Operator = operator
        end

        def deserialize(params)
          @Prompt = params['Prompt']
          @TemplateId = params['TemplateId']
          @ImageUrl = params['ImageUrl']
          @Type = params['Type']
          @Operator = params['Operator']
        end
      end

      # CreateLiveCloudEffect返回参数结构体
      class CreateLiveCloudEffectResponse < TencentCloud::Common::AbstractModel
        # @param Id: <p>云端特效 ID。</p>
        # @type Id: String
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

      # CreateLivePadRule请求参数结构体
      class CreateLivePadRuleRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param TemplateId: 模板 ID。
        # @type TemplateId: Integer
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # @type AppName: String
        # @param StreamName: 流名称。
        # 注：如果本参数设置为非空字符串，规则将只对此推流起作用。
        # @type StreamName: String

        attr_accessor :DomainName, :TemplateId, :AppName, :StreamName

        def initialize(domainname=nil, templateid=nil, appname=nil, streamname=nil)
          @DomainName = domainname
          @TemplateId = templateid
          @AppName = appname
          @StreamName = streamname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @TemplateId = params['TemplateId']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
        end
      end

      # CreateLivePadRule返回参数结构体
      class CreateLivePadRuleResponse < TencentCloud::Common::AbstractModel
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

      # CreateLivePadTemplate请求参数结构体
      class CreateLivePadTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateName: <p>模板名称。<br>长度上限：255字节。<br>仅支持中文、英文、数字、_、-。</p>
        # @type TemplateName: String
        # @param Url: <p>垫片内容。</p>
        # @type Url: String
        # @param Description: <p>描述信息。<br>长度上限：1024字节。<br>仅支持中文、英文、数字、_、-。</p>
        # @type Description: String
        # @param WaitDuration: <p>断流等待时间。<br>取值范围：0-30000。<br>单位：ms。</p>
        # @type WaitDuration: Integer
        # @param MaxDuration: <p>最大垫片时长。<br>取值范围：0 - 正无穷。<br>单位：ms。</p>
        # @type MaxDuration: Integer
        # @param Type: <p>垫片内容类型：<br>1：图片，2：视频。<br>默认值：1。</p>
        # @type Type: Integer
        # @param TriggerCondition: <p>断流垫片触发条件</p><p>枚举值：</p><ul><li>0： 主动及异常断流</li><li>1： 异常断流</li></ul><p>默认值：0</p>
        # @type TriggerCondition: Integer

        attr_accessor :TemplateName, :Url, :Description, :WaitDuration, :MaxDuration, :Type, :TriggerCondition

        def initialize(templatename=nil, url=nil, description=nil, waitduration=nil, maxduration=nil, type=nil, triggercondition=nil)
          @TemplateName = templatename
          @Url = url
          @Description = description
          @WaitDuration = waitduration
          @MaxDuration = maxduration
          @Type = type
          @TriggerCondition = triggercondition
        end

        def deserialize(params)
          @TemplateName = params['TemplateName']
          @Url = params['Url']
          @Description = params['Description']
          @WaitDuration = params['WaitDuration']
          @MaxDuration = params['MaxDuration']
          @Type = params['Type']
          @TriggerCondition = params['TriggerCondition']
        end
      end

      # CreateLivePadTemplate返回参数结构体
      class CreateLivePadTemplateResponse < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板Id。</p>
        # @type TemplateId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TemplateId, :RequestId

        def initialize(templateid=nil, requestid=nil)
          @TemplateId = templateid
          @RequestId = requestid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @RequestId = params['RequestId']
        end
      end

      # CreateLivePullStreamTask请求参数结构体
      class CreateLivePullStreamTaskRequest < TencentCloud::Common::AbstractModel
        # @param SourceType: 拉流源的类型：
        # PullLivePushLive -直播，
        # PullVodPushLive -点播，
        # PullPicPushLive -图片。
        # @type SourceType: String
        # @param SourceUrls: 拉流源 url 列表。
        # SourceType 为直播（PullLivePushLive）只可以填1个，
        # SourceType 为点播（PullVodPushLive）可以填多个，上限30个。
        # 当前支持的文件格式：flv，mp4，hls。
        # 当前支持的拉流协议：http，https，rtmp，rtmps，rtsp，srt。
        # 注意：
        # 1. 建议优先使用 flv 文件，对于 mp4 未交织好的文件轮播推流易产生卡顿以及因为频繁拉取导致源产生大量源出口带宽成本，可通过点播转码进行重新交织后再轮播，或提前创建任务并开启本地模式。
        # 2. 拒绝内网域名等攻击性拉流地址，如有使用，则做账号封禁处理。
        # 3. 源文件请保持时间戳正常交织递增，避免因源文件异常影响推流及播放。
        # 4. 视频编码格式仅支持: H264, H265。
        # 5. 音频编码格式仅支持: AAC。
        # 6. 点播源请使用小文件，尽量时长保持在1小时内，较大文件打开和续播耗时较久，耗时超过15秒会有无法正常转推风险。
        # 7. 避免使用低频存储的文件，该类文件因低频存储，拉取时容易出现慢速，影响拉转推质量。
        # @type SourceUrls: Array
        # @param DomainName: 推流域名。
        # 将拉取过来的流推到该域名。
        # 注意：如果目标地址为非云直播，且样式不同于云直播，请使用 ToUrl 传入完整推流地址，详细用法请参考 ToUrl 参数说明。
        # @type DomainName: String
        # @param AppName: 推流路径。
        # 将拉取过来的流推到该路径。
        # @type AppName: String
        # @param StreamName: 推流名称。
        # 将拉取过来的流推到该流名称。
        # @type StreamName: String
        # @param StartTime: 开始时间。
        # 使用 UTC 格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时。
        # @type StartTime: String
        # @param EndTime: 结束时间，注意：1. 结束时间必须大于开始时间；2. 结束时间必须大于当前时间；3. 结束时间 和 开始时间 间隔必须小于30天。使用 UTC 格式时间，例如：2019-01-08T10:00:00Z。注意：北京时间值为 UTC 时间值 + 8 小时。
        # @type EndTime: String
        # @param Operator: 任务操作人备注。
        # @type Operator: String
        # @param PushArgs: 推流参数。
        # 推流时携带自定义参数。
        # 示例：
        # bak=1&test=2 。
        # @type PushArgs: String
        # @param CallbackEvents: 选择需要回调的事件（不填则回调全部）：
        # TaskStart：任务启动回调，
        # TaskExit：任务停止回调，
        # VodSourceFileStart：从点播源文件开始拉流回调，
        # VodSourceFileFinish：从点播源文件拉流结束回调，
        # ResetTaskConfig：任务更新回调。

        # TaskAlarm: 用于告警事件通知，AlarmType 示例:
        # PullFileUnstable - 文件拉取不稳定，
        # PushStreamUnstable - 推流不稳定，
        # PullFileFailed - 文件拉取出错，
        # PushStreamFailed - 推流出现失败，
        # FileEndEarly - 文件提前结束。
        # @type CallbackEvents: Array
        # @param VodLoopTimes: 点播拉流转推循环次数。默认：-1。
        # -1：无限循环，直到任务结束。
        # 0：不循环。
        # >0：具体循环次数。次数和时间以先结束的为准。
        # 注意：该配置仅对拉流源为点播时生效。
        # @type VodLoopTimes: String
        # @param VodRefreshType: 点播更新SourceUrls后的播放方式：
        # ImmediateNewSource：立即播放新的拉流源内容；
        # ContinueBreakPoint：播放完当前正在播放的点播 url 后再使用新的拉流源播放。（旧拉流源未播放的点播 url 不会再播放）

        # 注意：该配置生效仅对变更前拉流源为点播时生效。
        # @type VodRefreshType: String
        # @param CallbackUrl: 自定义回调地址。
        # 拉流转推任务相关事件会回调到该地址。
        # 回调事件使用方法请查看：
        # https://cloud.tencent.com/document/product/267/32744
        # https://cloud.tencent.com/document/product/267/56208
        # @type CallbackUrl: String
        # @param ExtraCmd: 其他参数。
        # 示例: ignore_region  用于忽略传入地域, 内部按负载分配。
        # @type ExtraCmd: String
        # @param SpecifyTaskId: 自定义任务 ID。
        # 注：
        # 1. 该自定义 ID 为可选参数，如果传入，请确保该账号下传入的 ID 唯一。
        # 2. 该自定义 ID 用于防止重复发起请求时产生重复任务。后面也可以用 SpecifyTaskId 来修改或删除任务。
        # @type SpecifyTaskId: String
        # @param Comment: 任务描述，限制 512 字节。不可以使用特殊字符，如Unicode的特殊字符集。
        # @type Comment: String
        # @param ToUrl: 完整目标 URL 地址。
        # 用法注意：如果使用该参数来传完整目标地址，则 DomainName, AppName, StreamName 需要传入空字符串，任务将会使用该 ToUrl 参数指定的目标地址。

        # 使用该方式传入目标地址支持的协议有：
        # rtmp、rtmps、rtsp、rtp、srt。

        # 注意：签名时间需要超过任务结束时间，避免因签名过期造成任务失败。
        # @type ToUrl: String
        # @param FileIndex: 指定播放文件索引。
        # 注意： 1. 从1开始，不大于SourceUrls中文件个数。
        # 2. 该偏移仅在首次轮播时有效。
        # 3. 提前创建的任务指定的偏移最长有效期为24小时，24小时后未开始的任务偏移失效。
        # @type FileIndex: Integer
        # @param OffsetTime: 指定播放文件偏移。
        # 注意：
        # 1. 单位：秒，配合FileIndex使用。
        # @type OffsetTime: Integer
        # @param BackupSourceType: 备源的类型：
        # PullLivePushLive -直播，
        # PullVodPushLive -点播。
        # 注意：
        # 1. 仅当主源类型为直播源时，备源才会生效。
        # 2. 主直播源拉流中断时，自动使用备源进行拉流。
        # 3. 如果备源为点播文件时，则每次轮播完点播文件就检查主源是否恢复，如果主源恢复则自动切回到主源，否则继续拉备源。
        # @type BackupSourceType: String
        # @param BackupSourceUrl: 备源 URL。
        # 只允许填一个备源 URL
        # @type BackupSourceUrl: String
        # @param WatermarkList: 水印信息列表。
        # 注意：
        # 1. 最多支持4个不同位置的水印。
        # 2. 水印图片 URL 请使用合法外网可访问地址。
        # 3. 支持的水印图片格式：png，jpg，gif 等。
        # @type WatermarkList: Array
        # @param VodLocalMode: 点播源是否启用本地推流模式，默认0，不启用。
        # 0 - 不启用。
        # 1 - 启用。
        # 注意：启用本地模式后，会将源列表中的 MP4 文件进行本地下载，优先使用本地已下载文件进行推流，提高点播源推流稳定性。使用本地下载文件推流时，会产生增值费用。
        # @type VodLocalMode: Integer
        # @param RecordTemplateId: 录制模板 ID。
        # @type RecordTemplateId: String
        # @param BackupToUrl: 新的目标地址，用于任务同时推两路场景。
        # @type BackupToUrl: String
        # @param TranscodeTemplateName: 直播转码模板，使用云直播的转码功能进行转码后再转推出去。转码模板需在云直播控制台创建。
        # @type TranscodeTemplateName: String

        attr_accessor :SourceType, :SourceUrls, :DomainName, :AppName, :StreamName, :StartTime, :EndTime, :Operator, :PushArgs, :CallbackEvents, :VodLoopTimes, :VodRefreshType, :CallbackUrl, :ExtraCmd, :SpecifyTaskId, :Comment, :ToUrl, :FileIndex, :OffsetTime, :BackupSourceType, :BackupSourceUrl, :WatermarkList, :VodLocalMode, :RecordTemplateId, :BackupToUrl, :TranscodeTemplateName

        def initialize(sourcetype=nil, sourceurls=nil, domainname=nil, appname=nil, streamname=nil, starttime=nil, endtime=nil, operator=nil, pushargs=nil, callbackevents=nil, vodlooptimes=nil, vodrefreshtype=nil, callbackurl=nil, extracmd=nil, specifytaskid=nil, comment=nil, tourl=nil, fileindex=nil, offsettime=nil, backupsourcetype=nil, backupsourceurl=nil, watermarklist=nil, vodlocalmode=nil, recordtemplateid=nil, backuptourl=nil, transcodetemplatename=nil)
          @SourceType = sourcetype
          @SourceUrls = sourceurls
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
          @StartTime = starttime
          @EndTime = endtime
          @Operator = operator
          @PushArgs = pushargs
          @CallbackEvents = callbackevents
          @VodLoopTimes = vodlooptimes
          @VodRefreshType = vodrefreshtype
          @CallbackUrl = callbackurl
          @ExtraCmd = extracmd
          @SpecifyTaskId = specifytaskid
          @Comment = comment
          @ToUrl = tourl
          @FileIndex = fileindex
          @OffsetTime = offsettime
          @BackupSourceType = backupsourcetype
          @BackupSourceUrl = backupsourceurl
          @WatermarkList = watermarklist
          @VodLocalMode = vodlocalmode
          @RecordTemplateId = recordtemplateid
          @BackupToUrl = backuptourl
          @TranscodeTemplateName = transcodetemplatename
        end

        def deserialize(params)
          @SourceType = params['SourceType']
          @SourceUrls = params['SourceUrls']
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Operator = params['Operator']
          @PushArgs = params['PushArgs']
          @CallbackEvents = params['CallbackEvents']
          @VodLoopTimes = params['VodLoopTimes']
          @VodRefreshType = params['VodRefreshType']
          @CallbackUrl = params['CallbackUrl']
          @ExtraCmd = params['ExtraCmd']
          @SpecifyTaskId = params['SpecifyTaskId']
          @Comment = params['Comment']
          @ToUrl = params['ToUrl']
          @FileIndex = params['FileIndex']
          @OffsetTime = params['OffsetTime']
          @BackupSourceType = params['BackupSourceType']
          @BackupSourceUrl = params['BackupSourceUrl']
          unless params['WatermarkList'].nil?
            @WatermarkList = []
            params['WatermarkList'].each do |i|
              pullpushwatermarkinfo_tmp = PullPushWatermarkInfo.new
              pullpushwatermarkinfo_tmp.deserialize(i)
              @WatermarkList << pullpushwatermarkinfo_tmp
            end
          end
          @VodLocalMode = params['VodLocalMode']
          @RecordTemplateId = params['RecordTemplateId']
          @BackupToUrl = params['BackupToUrl']
          @TranscodeTemplateName = params['TranscodeTemplateName']
        end
      end

      # CreateLivePullStreamTask返回参数结构体
      class CreateLivePullStreamTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务 Id 。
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

      # CreateLiveRecord请求参数结构体
      class CreateLiveRecordRequest < TencentCloud::Common::AbstractModel
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param AppName: 推流路径，与推流和播放地址中的 AppName保持一致，默认为 live。
        # @type AppName: String
        # @param DomainName: 推流域名。多域名推流必须设置。
        # @type DomainName: String
        # @param StartTime: 录制开始时间。中国标准时间，需要 URLEncode(rfc3986)。如 2017-01-01 10:10:01，编码为：2017-01-01+10%3a10%3a01。
        # 定时录制模式，必须设置该字段；实时视频录制模式，忽略该字段。
        # @type StartTime: String
        # @param EndTime: 录制结束时间。中国标准时间，需要 URLEncode(rfc3986)。如 2017-01-01 10:30:01，编码为：2017-01-01+10%3a30%3a01。
        # 定时录制模式，必须设置该字段；实时录制模式，为可选字段。如果通过Highlight参数，设置录制为实时视频录制模式，其设置的结束时间不应超过当前时间+30分钟，如果设置的结束时间超过当前时间+30分钟或者小于当前时间或者不设置该参数，则实际结束时间为当前时间+30分钟。
        # @type EndTime: String
        # @param RecordType: 录制类型。
        # “video” : 音视频录制【默认】。
        # “audio” : 纯音频录制。
        # 在定时录制模式或实时视频录制模式下，该参数均有效，不区分大小写。
        # @type RecordType: String
        # @param FileFormat: 录制文件格式。其值为：
        # “flv”【默认】,“hls”,”mp4”,“aac”,”mp3”。
        # 在定时录制模式或实时视频录制模式下，该参数均有效，不区分大小写。
        # @type FileFormat: String
        # @param Highlight: 开启实时视频录制模式标志。
        # 0：不开启实时视频录制模式，即定时录制模式【默认】。见[示例一](#.E7.A4.BA.E4.BE.8B1-.E5.88.9B.E5.BB.BA.E5.AE.9A.E6.97.B6.E5.BD.95.E5.88.B6.E4.BB.BB.E5.8A.A1)。
        # 1：开启实时视频录制模式。见[示例二](#.E7.A4.BA.E4.BE.8B2-.E5.88.9B.E5.BB.BA.E5.AE.9E.E6.97.B6.E5.BD.95.E5.88.B6.E4.BB.BB.E5.8A.A1)。
        # @type Highlight: Integer
        # @param MixStream: 开启 A+B=C混流C流录制标志。
        # 0：不开启 A+B=C混流C流录制【默认】。
        # 1：开启 A+B=C混流C流录制。
        # 在定时录制模式或实时视频录制模式下，该参数均有效。
        # @type MixStream: Integer
        # @param StreamParam: 录制流参数。当前支持以下参数：
        # record_interval - 录制分片时长，单位 秒，1800 - 7200。
        # storage_time - 录制文件存储时长，单位 秒。
        # eg. record_interval=3600&storage_time=2592000。
        # 注：参数需要url encode。
        # 在定时录制模式或实时视频录制模式下，该参数均有效。
        # @type StreamParam: String

        attr_accessor :StreamName, :AppName, :DomainName, :StartTime, :EndTime, :RecordType, :FileFormat, :Highlight, :MixStream, :StreamParam

        def initialize(streamname=nil, appname=nil, domainname=nil, starttime=nil, endtime=nil, recordtype=nil, fileformat=nil, highlight=nil, mixstream=nil, streamparam=nil)
          @StreamName = streamname
          @AppName = appname
          @DomainName = domainname
          @StartTime = starttime
          @EndTime = endtime
          @RecordType = recordtype
          @FileFormat = fileformat
          @Highlight = highlight
          @MixStream = mixstream
          @StreamParam = streamparam
        end

        def deserialize(params)
          @StreamName = params['StreamName']
          @AppName = params['AppName']
          @DomainName = params['DomainName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @RecordType = params['RecordType']
          @FileFormat = params['FileFormat']
          @Highlight = params['Highlight']
          @MixStream = params['MixStream']
          @StreamParam = params['StreamParam']
        end
      end

      # CreateLiveRecord返回参数结构体
      class CreateLiveRecordResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务 ID，全局唯一标识录制任务。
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

      # CreateLiveRecordRule请求参数结构体
      class CreateLiveRecordRuleRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param TemplateId: 模板 ID。
        # @type TemplateId: Integer
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # @type AppName: String
        # @param StreamName: 流名称。
        # 注：如果本参数设置为非空字符串，规则将只对此推流起作用。
        # @type StreamName: String

        attr_accessor :DomainName, :TemplateId, :AppName, :StreamName

        def initialize(domainname=nil, templateid=nil, appname=nil, streamname=nil)
          @DomainName = domainname
          @TemplateId = templateid
          @AppName = appname
          @StreamName = streamname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @TemplateId = params['TemplateId']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
        end
      end

      # CreateLiveRecordRule返回参数结构体
      class CreateLiveRecordRuleResponse < TencentCloud::Common::AbstractModel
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

      # CreateLiveRecordTemplate请求参数结构体
      class CreateLiveRecordTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateName: <p>模板名。仅支持中文、英文、数字、_、-。</p>
        # @type TemplateName: String
        # @param Description: <p>描述信息。</p>
        # @type Description: String
        # @param FlvParam: <p>Flv录制参数，开启Flv录制时设置。</p>
        # @type FlvParam: :class:`Tencentcloud::Live.v20180801.models.RecordParam`
        # @param HlsParam: <p>Hls录制参数，开启hls录制时设置。</p>
        # @type HlsParam: :class:`Tencentcloud::Live.v20180801.models.RecordParam`
        # @param Mp4Param: <p>Mp4录制参数，开启Mp4录制时设置。</p>
        # @type Mp4Param: :class:`Tencentcloud::Live.v20180801.models.RecordParam`
        # @param AacParam: <p>Aac录制参数，开启Aac录制时设置。</p>
        # @type AacParam: :class:`Tencentcloud::Live.v20180801.models.RecordParam`
        # @param IsDelayLive: <p>直播类型，默认 0。<br>0：普通直播，<br>1：慢直播。</p>
        # @type IsDelayLive: Integer
        # @param HlsSpecialParam: <p>HLS专属录制参数。</p>
        # @type HlsSpecialParam: :class:`Tencentcloud::Live.v20180801.models.HlsSpecialParam`
        # @param Mp3Param: <p>Mp3录制参数，开启Mp3录制时设置。</p>
        # @type Mp3Param: :class:`Tencentcloud::Live.v20180801.models.RecordParam`
        # @param CosStore: <p>是否存储至 cos，值为 1 时表示存储至 cos。</p>
        # @type CosStore: Integer
        # @param RemoveWatermark: <p>是否去除水印，类型为慢直播时此参数无效。<br>如果为false，则录制水印流或转码流；如果为true，则录制原始流。</p>
        # @type RemoveWatermark: Boolean
        # @param FlvSpecialParam: <p>FLV 录制特殊参数。</p>
        # @type FlvSpecialParam: :class:`Tencentcloud::Live.v20180801.models.FlvSpecialParam`

        attr_accessor :TemplateName, :Description, :FlvParam, :HlsParam, :Mp4Param, :AacParam, :IsDelayLive, :HlsSpecialParam, :Mp3Param, :CosStore, :RemoveWatermark, :FlvSpecialParam

        def initialize(templatename=nil, description=nil, flvparam=nil, hlsparam=nil, mp4param=nil, aacparam=nil, isdelaylive=nil, hlsspecialparam=nil, mp3param=nil, cosstore=nil, removewatermark=nil, flvspecialparam=nil)
          @TemplateName = templatename
          @Description = description
          @FlvParam = flvparam
          @HlsParam = hlsparam
          @Mp4Param = mp4param
          @AacParam = aacparam
          @IsDelayLive = isdelaylive
          @HlsSpecialParam = hlsspecialparam
          @Mp3Param = mp3param
          @CosStore = cosstore
          @RemoveWatermark = removewatermark
          @FlvSpecialParam = flvspecialparam
        end

        def deserialize(params)
          @TemplateName = params['TemplateName']
          @Description = params['Description']
          unless params['FlvParam'].nil?
            @FlvParam = RecordParam.new
            @FlvParam.deserialize(params['FlvParam'])
          end
          unless params['HlsParam'].nil?
            @HlsParam = RecordParam.new
            @HlsParam.deserialize(params['HlsParam'])
          end
          unless params['Mp4Param'].nil?
            @Mp4Param = RecordParam.new
            @Mp4Param.deserialize(params['Mp4Param'])
          end
          unless params['AacParam'].nil?
            @AacParam = RecordParam.new
            @AacParam.deserialize(params['AacParam'])
          end
          @IsDelayLive = params['IsDelayLive']
          unless params['HlsSpecialParam'].nil?
            @HlsSpecialParam = HlsSpecialParam.new
            @HlsSpecialParam.deserialize(params['HlsSpecialParam'])
          end
          unless params['Mp3Param'].nil?
            @Mp3Param = RecordParam.new
            @Mp3Param.deserialize(params['Mp3Param'])
          end
          @CosStore = params['CosStore']
          @RemoveWatermark = params['RemoveWatermark']
          unless params['FlvSpecialParam'].nil?
            @FlvSpecialParam = FlvSpecialParam.new
            @FlvSpecialParam.deserialize(params['FlvSpecialParam'])
          end
        end
      end

      # CreateLiveRecordTemplate返回参数结构体
      class CreateLiveRecordTemplateResponse < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板Id。</p>
        # @type TemplateId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TemplateId, :RequestId

        def initialize(templateid=nil, requestid=nil)
          @TemplateId = templateid
          @RequestId = requestid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @RequestId = params['RequestId']
        end
      end

      # CreateLiveSmartEraseRule请求参数结构体
      class CreateLiveSmartEraseRuleRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 ID。</p>
        # @type TemplateId: Integer
        # @param DomainName: <p>推流域名。</p>
        # @type DomainName: String
        # @param AppName: <p>推流路径，与推流和播放地址中的AppName保持一致，默认为 live。</p>
        # @type AppName: String
        # @param StreamName: <p>流名称。<br>注：如果本参数设置为非空字符串，规则将只对此推流起作用。</p>
        # @type StreamName: String

        attr_accessor :TemplateId, :DomainName, :AppName, :StreamName

        def initialize(templateid=nil, domainname=nil, appname=nil, streamname=nil)
          @TemplateId = templateid
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
        end
      end

      # CreateLiveSmartEraseRule返回参数结构体
      class CreateLiveSmartEraseRuleResponse < TencentCloud::Common::AbstractModel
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

      # CreateLiveSmartEraseTemplate请求参数结构体
      class CreateLiveSmartEraseTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateName: <p>模板名称。长度上限：100字节。</p>
        # @type TemplateName: String
        # @param Type: <p>擦除类型，如&quot;illegal audio|illegal image|logo|privacy protection 。</p>
        # @type Type: String
        # @param Description: <p>描述信息。<br>长度上限：1024字节。<br>仅支持中文、英文、数字、_、-。</p>
        # @type Description: String
        # @param AuditConfId: <p>关联的审核模板id, 表audio_conf 。</p><p>取值为DescribeAuditTemplates接口返回的AuditTemplates里面的TemplateId字段</p>
        # @type AuditConfId: Integer
        # @param ImageBizType: <p>天御图片审核策略BizType  Image 。</p><p>取值为DescribeAuditTemplates返回的SceneInfos下BizInfos里面的对应的StrategyType为&quot;Image&quot;的BizType值</p>
        # @type ImageBizType: String
        # @param AudioBizType: <p>天御音频审核策略BizType  ShortAudio 。</p><p>取值为DescribeAuditTemplates返回的SceneInfos下BizInfos里面的对应的StrategyType为&quot;ShortAudio&quot;的BizType值</p>
        # @type AudioBizType: String
        # @param AudioTextBizType: <p>天御音频文本审核策略BizType  ShortAudio 。</p><p>取值为DescribeAuditTemplates返回的SceneInfos下BizInfos里面的对应的StrategyType为&quot;Text&quot;的BizType值</p>
        # @type AudioTextBizType: String
        # @param DisplayMode: <p>展示模式，取值 1:延时稳态展示; 3.实时动态展示。默认1 。</p>
        # @type DisplayMode: Integer
        # @param DisplayDelayTime: <p>字幕延迟展示时间,单位毫秒。默认10000。</p>
        # @type DisplayDelayTime: Integer
        # @param PrivacyProtection: <p>隐私保护可选的类型名，包括人脸模糊、车牌模糊</p><p>枚举值：</p><ul><li>blur face： 人脸模糊</li><li>blur license plate： 车牌模糊</li><li>blur face|blur license plate： 复选</li></ul>
        # @type PrivacyProtection: String
        # @param AudioErasureMode: <p>音频处理可选项：静音擦除、哔音擦除，默认选择静音擦除</p><p>枚举值：</p><ul><li>0： 静音</li><li>1： 哔音</li></ul><p>默认值：0</p>
        # @type AudioErasureMode: Integer

        attr_accessor :TemplateName, :Type, :Description, :AuditConfId, :ImageBizType, :AudioBizType, :AudioTextBizType, :DisplayMode, :DisplayDelayTime, :PrivacyProtection, :AudioErasureMode

        def initialize(templatename=nil, type=nil, description=nil, auditconfid=nil, imagebiztype=nil, audiobiztype=nil, audiotextbiztype=nil, displaymode=nil, displaydelaytime=nil, privacyprotection=nil, audioerasuremode=nil)
          @TemplateName = templatename
          @Type = type
          @Description = description
          @AuditConfId = auditconfid
          @ImageBizType = imagebiztype
          @AudioBizType = audiobiztype
          @AudioTextBizType = audiotextbiztype
          @DisplayMode = displaymode
          @DisplayDelayTime = displaydelaytime
          @PrivacyProtection = privacyprotection
          @AudioErasureMode = audioerasuremode
        end

        def deserialize(params)
          @TemplateName = params['TemplateName']
          @Type = params['Type']
          @Description = params['Description']
          @AuditConfId = params['AuditConfId']
          @ImageBizType = params['ImageBizType']
          @AudioBizType = params['AudioBizType']
          @AudioTextBizType = params['AudioTextBizType']
          @DisplayMode = params['DisplayMode']
          @DisplayDelayTime = params['DisplayDelayTime']
          @PrivacyProtection = params['PrivacyProtection']
          @AudioErasureMode = params['AudioErasureMode']
        end
      end

      # CreateLiveSmartEraseTemplate返回参数结构体
      class CreateLiveSmartEraseTemplateResponse < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板Id。</p>
        # @type TemplateId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TemplateId, :RequestId

        def initialize(templateid=nil, requestid=nil)
          @TemplateId = templateid
          @RequestId = requestid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @RequestId = params['RequestId']
        end
      end

      # CreateLiveSnapshotRule请求参数结构体
      class CreateLiveSnapshotRuleRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param TemplateId: 模板 ID。
        # @type TemplateId: Integer
        # @param AppName: 推流路径，与推流和播放地址中的 AppName 保持一致，默认为 live。
        # @type AppName: String
        # @param StreamName: 流名称。
        # 注：如果本参数设置为非空字符串，规则将只对此推流起作用。
        # @type StreamName: String

        attr_accessor :DomainName, :TemplateId, :AppName, :StreamName

        def initialize(domainname=nil, templateid=nil, appname=nil, streamname=nil)
          @DomainName = domainname
          @TemplateId = templateid
          @AppName = appname
          @StreamName = streamname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @TemplateId = params['TemplateId']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
        end
      end

      # CreateLiveSnapshotRule返回参数结构体
      class CreateLiveSnapshotRuleResponse < TencentCloud::Common::AbstractModel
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

      # CreateLiveSnapshotTemplate请求参数结构体
      class CreateLiveSnapshotTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateName: <p>模板名称。<br>长度上限：255字节。<br>仅支持中文、英文、数字、_、-。</p>
        # @type TemplateName: String
        # @param CosAppId: <p>Cos 应用 ID。</p>
        # @type CosAppId: Integer
        # @param CosBucket: <p>Cos Bucket名称。<br>注：CosBucket参数值不能包含-[appid] 部分。</p>
        # @type CosBucket: String
        # @param CosRegion: <p>Cos地区。</p>
        # @type CosRegion: String
        # @param Description: <p>描述信息。<br>长度上限：1024字节。<br>仅支持中文、英文、数字、_、-。</p>
        # @type Description: String
        # @param SnapshotInterval: <p>截图间隔，单位s，默认10s。<br>范围： 2s ~ 300s。</p>
        # @type SnapshotInterval: Integer
        # @param Width: <p>截图宽度。默认：0（原始宽）。<br>范围：0-3000 。</p>
        # @type Width: Integer
        # @param Height: <p>截图高度。默认：0（原始高）。<br>范围：0-2000 。</p>
        # @type Height: Integer
        # @param PornFlag: <p>是否开启鉴黄，0：不开启，1：开启。默认：0。</p>
        # @type PornFlag: Integer
        # @param CosPrefix: <p>Cos Bucket文件夹前缀。<br>如不传，实际按默认值<br>/{Year}-{Month}-{Day}<br>生效</p>
        # @type CosPrefix: String
        # @param CosFileName: <p>Cos 文件名称。<br>如不传，实际按默认值<br>{StreamID}-screenshot-{Hour}-{Minute}-{Second}-{Width}x{Height}{Ext}<br>生效</p>
        # @type CosFileName: String

        attr_accessor :TemplateName, :CosAppId, :CosBucket, :CosRegion, :Description, :SnapshotInterval, :Width, :Height, :PornFlag, :CosPrefix, :CosFileName

        def initialize(templatename=nil, cosappid=nil, cosbucket=nil, cosregion=nil, description=nil, snapshotinterval=nil, width=nil, height=nil, pornflag=nil, cosprefix=nil, cosfilename=nil)
          @TemplateName = templatename
          @CosAppId = cosappid
          @CosBucket = cosbucket
          @CosRegion = cosregion
          @Description = description
          @SnapshotInterval = snapshotinterval
          @Width = width
          @Height = height
          @PornFlag = pornflag
          @CosPrefix = cosprefix
          @CosFileName = cosfilename
        end

        def deserialize(params)
          @TemplateName = params['TemplateName']
          @CosAppId = params['CosAppId']
          @CosBucket = params['CosBucket']
          @CosRegion = params['CosRegion']
          @Description = params['Description']
          @SnapshotInterval = params['SnapshotInterval']
          @Width = params['Width']
          @Height = params['Height']
          @PornFlag = params['PornFlag']
          @CosPrefix = params['CosPrefix']
          @CosFileName = params['CosFileName']
        end
      end

      # CreateLiveSnapshotTemplate返回参数结构体
      class CreateLiveSnapshotTemplateResponse < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板Id。</p>
        # @type TemplateId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TemplateId, :RequestId

        def initialize(templateid=nil, requestid=nil)
          @TemplateId = templateid
          @RequestId = requestid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @RequestId = params['RequestId']
        end
      end

      # CreateLiveStreamMonitor请求参数结构体
      class CreateLiveStreamMonitorRequest < TencentCloud::Common::AbstractModel
        # @param OutputInfo: 监播任务的输出信息。
        # @type OutputInfo: :class:`Tencentcloud::Live.v20180801.models.LiveStreamMonitorOutputInfo`
        # @param InputList: 待监播的输入流信息列表。
        # @type InputList: Array
        # @param MonitorName: 监播任务名称。字段长度小于128字节（一个汉字两个字节）。
        # @type MonitorName: String
        # @param NotifyPolicy: 监播事件通知策略。
        # 不填默认为没有任何通知。
        # @type NotifyPolicy: :class:`Tencentcloud::Live.v20180801.models.LiveStreamMonitorNotifyPolicy`
        # @param AsrLanguage: 智能语音识别语种设置：
        # 0 关闭 1 中文 2 英文 3 日文 4 韩文。
        # @type AsrLanguage: Integer
        # @param OcrLanguage: 智能文字识别语种设置：
        # 0 关闭 1 中、英文。
        # @type OcrLanguage: Integer
        # @param AiAsrInputIndexList: 智能语音识别的输入列表，若开启语音识别则必填。
        # （第1条输入流index为1）
        # @type AiAsrInputIndexList: Array
        # @param AiOcrInputIndexList: 智能文字识别的输入列表，若开启文字识别则必填。
        # （第1条输入流index为1）
        # @type AiOcrInputIndexList: Array
        # @param CheckStreamBroken: 是否开启断流检测。
        # @type CheckStreamBroken: Integer
        # @param CheckStreamLowFrameRate: 是否开启低帧率检测。
        # @type CheckStreamLowFrameRate: Integer
        # @param AllowMonitorReport: 是否存储监播事件到监播报告，以及是否允许查询监播报告。
        # @type AllowMonitorReport: Integer
        # @param AiFormatDiagnose: 是否开启格式诊断。
        # @type AiFormatDiagnose: Integer
        # @param AiQualityControl: 是否开启内容质检。
        # @type AiQualityControl: Integer
        # @param CasterId: 导播台监播对应的导播台场次id。
        # @type CasterId: String
        # @param PullPushTaskId: 拉流转推监播任务对应的拉流转推场次id
        # @type PullPushTaskId: String

        attr_accessor :OutputInfo, :InputList, :MonitorName, :NotifyPolicy, :AsrLanguage, :OcrLanguage, :AiAsrInputIndexList, :AiOcrInputIndexList, :CheckStreamBroken, :CheckStreamLowFrameRate, :AllowMonitorReport, :AiFormatDiagnose, :AiQualityControl, :CasterId, :PullPushTaskId

        def initialize(outputinfo=nil, inputlist=nil, monitorname=nil, notifypolicy=nil, asrlanguage=nil, ocrlanguage=nil, aiasrinputindexlist=nil, aiocrinputindexlist=nil, checkstreambroken=nil, checkstreamlowframerate=nil, allowmonitorreport=nil, aiformatdiagnose=nil, aiqualitycontrol=nil, casterid=nil, pullpushtaskid=nil)
          @OutputInfo = outputinfo
          @InputList = inputlist
          @MonitorName = monitorname
          @NotifyPolicy = notifypolicy
          @AsrLanguage = asrlanguage
          @OcrLanguage = ocrlanguage
          @AiAsrInputIndexList = aiasrinputindexlist
          @AiOcrInputIndexList = aiocrinputindexlist
          @CheckStreamBroken = checkstreambroken
          @CheckStreamLowFrameRate = checkstreamlowframerate
          @AllowMonitorReport = allowmonitorreport
          @AiFormatDiagnose = aiformatdiagnose
          @AiQualityControl = aiqualitycontrol
          @CasterId = casterid
          @PullPushTaskId = pullpushtaskid
        end

        def deserialize(params)
          unless params['OutputInfo'].nil?
            @OutputInfo = LiveStreamMonitorOutputInfo.new
            @OutputInfo.deserialize(params['OutputInfo'])
          end
          unless params['InputList'].nil?
            @InputList = []
            params['InputList'].each do |i|
              livestreammonitorinputinfo_tmp = LiveStreamMonitorInputInfo.new
              livestreammonitorinputinfo_tmp.deserialize(i)
              @InputList << livestreammonitorinputinfo_tmp
            end
          end
          @MonitorName = params['MonitorName']
          unless params['NotifyPolicy'].nil?
            @NotifyPolicy = LiveStreamMonitorNotifyPolicy.new
            @NotifyPolicy.deserialize(params['NotifyPolicy'])
          end
          @AsrLanguage = params['AsrLanguage']
          @OcrLanguage = params['OcrLanguage']
          @AiAsrInputIndexList = params['AiAsrInputIndexList']
          @AiOcrInputIndexList = params['AiOcrInputIndexList']
          @CheckStreamBroken = params['CheckStreamBroken']
          @CheckStreamLowFrameRate = params['CheckStreamLowFrameRate']
          @AllowMonitorReport = params['AllowMonitorReport']
          @AiFormatDiagnose = params['AiFormatDiagnose']
          @AiQualityControl = params['AiQualityControl']
          @CasterId = params['CasterId']
          @PullPushTaskId = params['PullPushTaskId']
        end
      end

      # CreateLiveStreamMonitor返回参数结构体
      class CreateLiveStreamMonitorResponse < TencentCloud::Common::AbstractModel
        # @param MonitorId: 监播任务ID。
        # @type MonitorId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MonitorId, :RequestId

        def initialize(monitorid=nil, requestid=nil)
          @MonitorId = monitorid
          @RequestId = requestid
        end

        def deserialize(params)
          @MonitorId = params['MonitorId']
          @RequestId = params['RequestId']
        end
      end

      # CreateLiveTimeShiftRule请求参数结构体
      class CreateLiveTimeShiftRuleRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。注：如果需要对所有AppName生效，可填写“*”。
        # @type AppName: String
        # @param StreamName: 流名称。注：如果本参数设置为非空字符串，规则将只对此推流起作用。如果需要对所有StreamName生效，可填写“*”。
        # @type StreamName: String
        # @param TemplateId: 模板 ID。
        # @type TemplateId: Integer

        attr_accessor :DomainName, :AppName, :StreamName, :TemplateId

        def initialize(domainname=nil, appname=nil, streamname=nil, templateid=nil)
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
          @TemplateId = templateid
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
          @TemplateId = params['TemplateId']
        end
      end

      # CreateLiveTimeShiftRule返回参数结构体
      class CreateLiveTimeShiftRuleResponse < TencentCloud::Common::AbstractModel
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

      # CreateLiveTimeShiftTemplate请求参数结构体
      class CreateLiveTimeShiftTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateName: <p>模板名称。<br>长度上限：255字节。<br>仅支持中文、英文、数字、_、-。</p>
        # @type TemplateName: String
        # @param Duration: <p>时移时长。单位：s。取值范围：86400 259200 604800 1296000 2592000。</p>
        # @type Duration: Integer
        # @param Description: <p>描述信息。<br>仅支持中文、英文、数字、_、-。</p>
        # @type Description: String
        # @param Area: <p>地域。<br>Mainland：中国大陆。<br>Overseas：海外及港澳台地区。<br>EuropeFrankfurt：欧洲-法兰克福。<br>NorthAmericaSiliconValley：北美-硅谷。<br>MiddleEastRiyadh：中东-利雅得。<br>AsiaTokyo：亚太-东京。<br>AsiaSeoul：亚太-首尔。<br>默认值：Mainland。</p>
        # @type Area: String
        # @param ItemDuration: <p>分片时长。<br>可取3-10。<br>单位：s。<br>默认值：5。</p>
        # @type ItemDuration: Integer
        # @param RemoveWatermark: <p>是否去除水印。<br>传true则将录制原始流。<br>默认值：false。</p>
        # @type RemoveWatermark: Boolean
        # @param TranscodeTemplateIds: <p>转码流id列表。<br>此参数仅在 RemoveWatermark为false时生效。</p>
        # @type TranscodeTemplateIds: Array

        attr_accessor :TemplateName, :Duration, :Description, :Area, :ItemDuration, :RemoveWatermark, :TranscodeTemplateIds

        def initialize(templatename=nil, duration=nil, description=nil, area=nil, itemduration=nil, removewatermark=nil, transcodetemplateids=nil)
          @TemplateName = templatename
          @Duration = duration
          @Description = description
          @Area = area
          @ItemDuration = itemduration
          @RemoveWatermark = removewatermark
          @TranscodeTemplateIds = transcodetemplateids
        end

        def deserialize(params)
          @TemplateName = params['TemplateName']
          @Duration = params['Duration']
          @Description = params['Description']
          @Area = params['Area']
          @ItemDuration = params['ItemDuration']
          @RemoveWatermark = params['RemoveWatermark']
          @TranscodeTemplateIds = params['TranscodeTemplateIds']
        end
      end

      # CreateLiveTimeShiftTemplate返回参数结构体
      class CreateLiveTimeShiftTemplateResponse < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板Id。</p>
        # @type TemplateId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TemplateId, :RequestId

        def initialize(templateid=nil, requestid=nil)
          @TemplateId = templateid
          @RequestId = requestid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @RequestId = params['RequestId']
        end
      end

      # CreateLiveTranscodeRule请求参数结构体
      class CreateLiveTranscodeRuleRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 播放域名。
        # @type DomainName: String
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致。如果只绑定域名，则此处填""。
        # @type AppName: String
        # @param StreamName: 流名称。已废弃该字段，请传入空字符串。
        # @type StreamName: String
        # @param TemplateId: 指定已有的模板Id。
        # @type TemplateId: Integer

        attr_accessor :DomainName, :AppName, :StreamName, :TemplateId

        def initialize(domainname=nil, appname=nil, streamname=nil, templateid=nil)
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
          @TemplateId = templateid
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
          @TemplateId = params['TemplateId']
        end
      end

      # CreateLiveTranscodeRule返回参数结构体
      class CreateLiveTranscodeRuleResponse < TencentCloud::Common::AbstractModel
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

      # CreateLiveTranscodeTemplate请求参数结构体
      class CreateLiveTranscodeTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateName: <p>模板名称，例： 900p 仅支持字母和数字的组合。<br>长度限制：<br>  标准转码：1-10个字符<br>  极速高清转码：3-10个字符</p>
        # @type TemplateName: String
        # @param VideoBitrate: <p>视频码率。范围：0kbps - 8000kbps。<br>0为保持原始码率。<br>注: 转码模板有码率唯一要求，最终保存的码率可能与输入码率有所差别。</p>
        # @type VideoBitrate: Integer
        # @param Acodec: <p>音频编码。默认为自动适配</p>
        # @type Acodec: String
        # @param AudioBitrate: <p>音频码率，默认0。<br>范围：0-500。</p>
        # @type AudioBitrate: Integer
        # @param Vcodec: <p>视频编码：h264/h265/origin，默认origin。</p><p>origin: 保持原始编码格式</p>
        # @type Vcodec: String
        # @param Description: <p>模板描述。</p>
        # @type Description: String
        # @param NeedVideo: <p>是否保留视频，0：否，1：是。默认1。</p>
        # @type NeedVideo: Integer
        # @param Width: <p>宽，默认0。<br>范围[0-3000]<br>数值必须是2的倍数，0是原始宽度</p>
        # @type Width: Integer
        # @param NeedAudio: <p>是否保留音频，0：否，1：是。默认1。</p>
        # @type NeedAudio: Integer
        # @param Height: <p>高，默认0。<br>范围[0-3000]<br>数值必须是2的倍数，0是原始高度。<br>极速高清模板（AiTransCode = 1 的时候）必须传。</p>
        # @type Height: Integer
        # @param Fps: <p>帧率，默认0。<br>范围0-60fps</p>
        # @type Fps: Integer
        # @param Gop: <p>关键帧间隔，单位：秒。<br>默认原始的间隔<br>范围1-6</p>
        # @type Gop: Integer
        # @param Rotate: <p>旋转角度，默认0。<br>可取值：0，90，180，270</p>
        # @type Rotate: Integer
        # @param Profile: <p>编码质量：<br>baseline/main/high。默认baseline</p>
        # @type Profile: String
        # @param BitrateToOrig: <p>当设置的码率&gt;原始码率时，是否以原始码率为准。<br>0：否， 1：是<br>默认 0。</p>
        # @type BitrateToOrig: Integer
        # @param HeightToOrig: <p>当设置的高度&gt;原始高度时，是否以原始高度为准。<br>0：否， 1：是<br>默认 0。</p>
        # @type HeightToOrig: Integer
        # @param FpsToOrig: <p>当设置的帧率&gt;原始帧率时，是否以原始帧率为准。<br>0：否， 1：是<br>默认 0。</p>
        # @type FpsToOrig: Integer
        # @param AiTransCode: <p>是否是极速高清模板，0：否，1：是。默认0。</p>
        # @type AiTransCode: Integer
        # @param AdaptBitratePercent: <p>极速高清视频码率压缩比。<br>极速高清目标码率=VideoBitrate * (1-AdaptBitratePercent)</p><p>取值范围：0.0 到 0.5<br>智能降码：0.5 到 0.9。</p>
        # @type AdaptBitratePercent: Float
        # @param ShortEdgeAsHeight: <p>是否以短边作为高度，0：否，1：是。默认0。</p>
        # @type ShortEdgeAsHeight: Integer
        # @param DRMType: <p>DRM 加密类型，可选值：fairplay、normalaes、widevine。<br>不传递或者为空字符串，清空之前的DRM配置。</p>
        # @type DRMType: String
        # @param DRMTracks: <p>DRM 加密项，可选值：AUDIO、SD、HD、UHD1、UHD2，后四个为一组，同组中的内容只能选一个。<br>不传递或者为空字符串，清空之前的DRM配置。</p>
        # @type DRMTracks: String
        # @param IsAdaptiveBitRate: <p>是否创建自适应码率，默认值 0。<br>0：否。<br>1：是。</p>
        # @type IsAdaptiveBitRate: Integer
        # @param AdaptiveChildren: <p>自适应码率，子转码模板信息，当 IsAdaptiveBitRate 为 1 时有效。</p>
        # @type AdaptiveChildren: Array
        # @param HlsContainerFormat: <p>HLS 分片类型。<br>可选值：ts、fmp4、空字符串。<br>注：编码方式为 H.265 时生效；非 H.265 时可将该字段设置为空字符串。</p>
        # @type HlsContainerFormat: String
        # @param HlsMp4VideoCodecTag: <p>编码标签。<br>可选值：hvc1、hev1、空字符串。<br>注：HLS 分片类型选择 fmp4 时生效；非 fmp4 时可将该字段设置为空字符串。</p>
        # @type HlsMp4VideoCodecTag: String
        # @param OpenFaceBlur: <p>人脸模糊功能。<br>0 或不传：关闭。<br>1：开启。</p>
        # @type OpenFaceBlur: Integer
        # @param Loudness: <p>响度。</p>
        # @type Loudness: Float
        # @param SubtitleTemplateId: <p>直播字幕模板 Id 。</p>
        # @type SubtitleTemplateId: Integer
        # @param AudienceDrivenTranscode: <p>是否智能降码，1 表示智能降码。如果设置了智能降码，AiTransCode  = 1、Height = 0、VideoBitrate = 0、AdaptBitratePercent、AudienceThreshold 必须传递。</p>
        # @type AudienceDrivenTranscode: Integer
        # @param AudienceThreshold: <p>智能降码人数阈值，当 AudienceDrivenTranscode = 1 时需要传递。</p><p>取值范围：[100, 1000000]</p>
        # @type AudienceThreshold: Integer
        # @param AudioSampleRate: <p>音频采样率，控制音频采样频率</p><p>单位：Hz</p><p>仅支持枚举值 44100、48000，0表示不配置该项</p>
        # @type AudioSampleRate: Integer
        # @param AudioChannels: <p>音频声道数</p><p>单位：路</p><p>1=单声道，2=双声道</p>
        # @type AudioChannels: Integer
        # @param PassthroughSEI: <p>是否透传 SEI 信息    </p><p>0=否，1=是</p>
        # @type PassthroughSEI: Integer
        # @param IdleStopTime: <p>无人观看时停止时长阈值</p><p>单位：秒</p><p>取之范围为15 ~ 86400，0表示不配置该项；只支持普通转码跟极速高清模版  自适应码率模版不支持转码停止时长。</p>
        # @type IdleStopTime: Integer
        # @param MaxVideoBitrate: <p>视频码率上限</p><p>取值范围：[101, 2000]</p><p>单位：kbps</p>
        # @type MaxVideoBitrate: Integer

        attr_accessor :TemplateName, :VideoBitrate, :Acodec, :AudioBitrate, :Vcodec, :Description, :NeedVideo, :Width, :NeedAudio, :Height, :Fps, :Gop, :Rotate, :Profile, :BitrateToOrig, :HeightToOrig, :FpsToOrig, :AiTransCode, :AdaptBitratePercent, :ShortEdgeAsHeight, :DRMType, :DRMTracks, :IsAdaptiveBitRate, :AdaptiveChildren, :HlsContainerFormat, :HlsMp4VideoCodecTag, :OpenFaceBlur, :Loudness, :SubtitleTemplateId, :AudienceDrivenTranscode, :AudienceThreshold, :AudioSampleRate, :AudioChannels, :PassthroughSEI, :IdleStopTime, :MaxVideoBitrate

        def initialize(templatename=nil, videobitrate=nil, acodec=nil, audiobitrate=nil, vcodec=nil, description=nil, needvideo=nil, width=nil, needaudio=nil, height=nil, fps=nil, gop=nil, rotate=nil, profile=nil, bitratetoorig=nil, heighttoorig=nil, fpstoorig=nil, aitranscode=nil, adaptbitratepercent=nil, shortedgeasheight=nil, drmtype=nil, drmtracks=nil, isadaptivebitrate=nil, adaptivechildren=nil, hlscontainerformat=nil, hlsmp4videocodectag=nil, openfaceblur=nil, loudness=nil, subtitletemplateid=nil, audiencedriventranscode=nil, audiencethreshold=nil, audiosamplerate=nil, audiochannels=nil, passthroughsei=nil, idlestoptime=nil, maxvideobitrate=nil)
          @TemplateName = templatename
          @VideoBitrate = videobitrate
          @Acodec = acodec
          @AudioBitrate = audiobitrate
          @Vcodec = vcodec
          @Description = description
          @NeedVideo = needvideo
          @Width = width
          @NeedAudio = needaudio
          @Height = height
          @Fps = fps
          @Gop = gop
          @Rotate = rotate
          @Profile = profile
          @BitrateToOrig = bitratetoorig
          @HeightToOrig = heighttoorig
          @FpsToOrig = fpstoorig
          @AiTransCode = aitranscode
          @AdaptBitratePercent = adaptbitratepercent
          @ShortEdgeAsHeight = shortedgeasheight
          @DRMType = drmtype
          @DRMTracks = drmtracks
          @IsAdaptiveBitRate = isadaptivebitrate
          @AdaptiveChildren = adaptivechildren
          @HlsContainerFormat = hlscontainerformat
          @HlsMp4VideoCodecTag = hlsmp4videocodectag
          @OpenFaceBlur = openfaceblur
          @Loudness = loudness
          @SubtitleTemplateId = subtitletemplateid
          @AudienceDrivenTranscode = audiencedriventranscode
          @AudienceThreshold = audiencethreshold
          @AudioSampleRate = audiosamplerate
          @AudioChannels = audiochannels
          @PassthroughSEI = passthroughsei
          @IdleStopTime = idlestoptime
          @MaxVideoBitrate = maxvideobitrate
        end

        def deserialize(params)
          @TemplateName = params['TemplateName']
          @VideoBitrate = params['VideoBitrate']
          @Acodec = params['Acodec']
          @AudioBitrate = params['AudioBitrate']
          @Vcodec = params['Vcodec']
          @Description = params['Description']
          @NeedVideo = params['NeedVideo']
          @Width = params['Width']
          @NeedAudio = params['NeedAudio']
          @Height = params['Height']
          @Fps = params['Fps']
          @Gop = params['Gop']
          @Rotate = params['Rotate']
          @Profile = params['Profile']
          @BitrateToOrig = params['BitrateToOrig']
          @HeightToOrig = params['HeightToOrig']
          @FpsToOrig = params['FpsToOrig']
          @AiTransCode = params['AiTransCode']
          @AdaptBitratePercent = params['AdaptBitratePercent']
          @ShortEdgeAsHeight = params['ShortEdgeAsHeight']
          @DRMType = params['DRMType']
          @DRMTracks = params['DRMTracks']
          @IsAdaptiveBitRate = params['IsAdaptiveBitRate']
          unless params['AdaptiveChildren'].nil?
            @AdaptiveChildren = []
            params['AdaptiveChildren'].each do |i|
              childtemplateinfo_tmp = ChildTemplateInfo.new
              childtemplateinfo_tmp.deserialize(i)
              @AdaptiveChildren << childtemplateinfo_tmp
            end
          end
          @HlsContainerFormat = params['HlsContainerFormat']
          @HlsMp4VideoCodecTag = params['HlsMp4VideoCodecTag']
          @OpenFaceBlur = params['OpenFaceBlur']
          @Loudness = params['Loudness']
          @SubtitleTemplateId = params['SubtitleTemplateId']
          @AudienceDrivenTranscode = params['AudienceDrivenTranscode']
          @AudienceThreshold = params['AudienceThreshold']
          @AudioSampleRate = params['AudioSampleRate']
          @AudioChannels = params['AudioChannels']
          @PassthroughSEI = params['PassthroughSEI']
          @IdleStopTime = params['IdleStopTime']
          @MaxVideoBitrate = params['MaxVideoBitrate']
        end
      end

      # CreateLiveTranscodeTemplate返回参数结构体
      class CreateLiveTranscodeTemplateResponse < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板Id。</p>
        # @type TemplateId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TemplateId, :RequestId

        def initialize(templateid=nil, requestid=nil)
          @TemplateId = templateid
          @RequestId = requestid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @RequestId = params['RequestId']
        end
      end

      # CreateLiveWatermarkRule请求参数结构体
      class CreateLiveWatermarkRuleRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为live。
        # @type AppName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param TemplateId: 水印Id，即调用[AddLiveWatermark](/document/product/267/30154)接口返回的WatermarkId。
        # @type TemplateId: Integer

        attr_accessor :DomainName, :AppName, :StreamName, :TemplateId

        def initialize(domainname=nil, appname=nil, streamname=nil, templateid=nil)
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
          @TemplateId = templateid
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
          @TemplateId = params['TemplateId']
        end
      end

      # CreateLiveWatermarkRule返回参数结构体
      class CreateLiveWatermarkRuleResponse < TencentCloud::Common::AbstractModel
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

      # CreateManagedEditingLive请求参数结构体
      class CreateManagedEditingLiveRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，这里是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param ImageUrl: <p>各种编辑场景的参考图</p>
        # @type ImageUrl: String
        # @param EditingType: <p>支持的编辑类型</p><p>枚举值：</p><ul><li>style_transfer： 整体风格迁移</li><li>virtual_tryon： 虚拟试穿</li><li>subject_replacement： 主体替换</li><li>background_replacement： 背景替换</li></ul><p>默认值：style_transfer</p>
        # @type EditingType: String
        # @param RtmpUrls: <p>编辑后的结果转推的目的地址</p><p>可以为空，最多支持五个</p>
        # @type RtmpUrls: Array
        # @param Model: <p>实时编辑模型</p><p>枚举值：</p><ul><li>V-avatar-s2： avatar-s2</li><li>V-avatar-s3： avatar-s3</li></ul><p>默认值：V-avatar-s2</p>
        # @type Model: String
        # @param Prompt: <p>待编辑的内容提示词</p><p>仅V-avatar-s3支持</p>
        # @type Prompt: String
        # @param Images: <p>编辑所需要的源图片</p><p>仅V-avatar-s3使用</p>
        # @type Images: Array
        # @param Enhance: <p>表示开启提示词增强，平台先增强提示词，再开始编辑。</p><p>枚举值：</p><ul><li>true： 开启提示词增强</li><li>false： 关闭提示词增强</li></ul><p>直接使用传入的 prompt。 省略或 null 时默认为 true； 已使用增强接口返回的 prompt 时，传 false，避免重复增强</p>
        # @type Enhance: Boolean
        # @param Resolution: <p>生成编辑视频的分辨率</p><p>枚举值：</p><ul><li>540p： 仅V-avatar-s2支持</li><li>720p： V-avatar-s2/s3均支持</li><li>1080p： V-avatar-s2/s3均支持</li></ul>
        # @type Resolution: String

        attr_accessor :ChannelId, :ImageUrl, :EditingType, :RtmpUrls, :Model, :Prompt, :Images, :Enhance, :Resolution

        def initialize(channelid=nil, imageurl=nil, editingtype=nil, rtmpurls=nil, model=nil, prompt=nil, images=nil, enhance=nil, resolution=nil)
          @ChannelId = channelid
          @ImageUrl = imageurl
          @EditingType = editingtype
          @RtmpUrls = rtmpurls
          @Model = model
          @Prompt = prompt
          @Images = images
          @Enhance = enhance
          @Resolution = resolution
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @ImageUrl = params['ImageUrl']
          @EditingType = params['EditingType']
          @RtmpUrls = params['RtmpUrls']
          @Model = params['Model']
          @Prompt = params['Prompt']
          @Images = params['Images']
          @Enhance = params['Enhance']
          @Resolution = params['Resolution']
        end
      end

      # CreateManagedEditingLive返回参数结构体
      class CreateManagedEditingLiveResponse < TencentCloud::Common::AbstractModel
        # @param LiveId: <p>实时编辑会话ID</p>
        # @type LiveId: String
        # @param Status: <p>实时编辑会话的状态</p><p>枚举值：</p><ul><li>waiting： 等待中</li><li>on_live： 直播中</li><li>ending： 结束中</li><li>ended： 已结束</li><li>prepared： 准备中</li></ul>
        # @type Status: String
        # @param ChannelId: <p>通道ID，这里是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param Model: <p>当前使用的模型</p>
        # @type Model: String
        # @param Rtc: <p>返回的托管rtc房间信息</p>
        # @type Rtc: :class:`Tencentcloud::Live.v20180801.models.LiveAvatarRtcInfo`
        # @param RenderUid: <p>渲染端进入RTC 房间时用的用户 ID</p><p>编辑好的视频就是用这个身份发布出来的。要看编辑结果，订阅这个用户的流就行。</p>
        # @type RenderUid: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LiveId, :Status, :ChannelId, :Model, :Rtc, :RenderUid, :RequestId

        def initialize(liveid=nil, status=nil, channelid=nil, model=nil, rtc=nil, renderuid=nil, requestid=nil)
          @LiveId = liveid
          @Status = status
          @ChannelId = channelid
          @Model = model
          @Rtc = rtc
          @RenderUid = renderuid
          @RequestId = requestid
        end

        def deserialize(params)
          @LiveId = params['LiveId']
          @Status = params['Status']
          @ChannelId = params['ChannelId']
          @Model = params['Model']
          unless params['Rtc'].nil?
            @Rtc = LiveAvatarRtcInfo.new
            @Rtc.deserialize(params['Rtc'])
          end
          @RenderUid = params['RenderUid']
          @RequestId = params['RequestId']
        end
      end

      # CreateManagedRealtimeSession请求参数结构体
      class CreateManagedRealtimeSessionRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，这里是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param ImageUrl: <p>各种编辑场景的参考图</p>
        # @type ImageUrl: String
        # @param Persona: <p>数字人的人设</p><p>只指导数字人表现，最多 5 万字</p>
        # @type Persona: String
        # @param IdleMotionEnabled: <p>待机动作：不传则沿用平台默认</p><p>枚举值：</p><ul><li>true： 开启</li><li>false： 关闭</li></ul><p>默认值：true</p>
        # @type IdleMotionEnabled: String
        # @param Resolution: <p>输出的分辨率</p><p>枚举值：</p><ul><li>720p： 默认</li><li>1080p： 1080p</li></ul>
        # @type Resolution: String
        # @param RtmpUrls: <p>实时会话视频转推的目的地址</p><p>可以为空，最多支持五个</p>
        # @type RtmpUrls: Array

        attr_accessor :ChannelId, :ImageUrl, :Persona, :IdleMotionEnabled, :Resolution, :RtmpUrls

        def initialize(channelid=nil, imageurl=nil, persona=nil, idlemotionenabled=nil, resolution=nil, rtmpurls=nil)
          @ChannelId = channelid
          @ImageUrl = imageurl
          @Persona = persona
          @IdleMotionEnabled = idlemotionenabled
          @Resolution = resolution
          @RtmpUrls = rtmpurls
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @ImageUrl = params['ImageUrl']
          @Persona = params['Persona']
          @IdleMotionEnabled = params['IdleMotionEnabled']
          @Resolution = params['Resolution']
          @RtmpUrls = params['RtmpUrls']
        end
      end

      # CreateManagedRealtimeSession返回参数结构体
      class CreateManagedRealtimeSessionResponse < TencentCloud::Common::AbstractModel
        # @param LiveId: <p>实时会话ID</p>
        # @type LiveId: String
        # @param Status: <p>实时会话的状态</p><p>枚举值：</p><ul><li>waiting： 等待中</li><li>on_live： 直播中</li><li>ending： 结束中</li><li>ended： 已结束</li><li>prepared： 准备中</li></ul>
        # @type Status: String
        # @param ChannelId: <p>频道ID，这里是实时会话的频道ID</p>
        # @type ChannelId: String
        # @param Rtc: <p>返回的托管rtc房间信息</p>
        # @type Rtc: :class:`Tencentcloud::Live.v20180801.models.LiveAvatarRtcInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LiveId, :Status, :ChannelId, :Rtc, :RequestId

        def initialize(liveid=nil, status=nil, channelid=nil, rtc=nil, requestid=nil)
          @LiveId = liveid
          @Status = status
          @ChannelId = channelid
          @Rtc = rtc
          @RequestId = requestid
        end

        def deserialize(params)
          @LiveId = params['LiveId']
          @Status = params['Status']
          @ChannelId = params['ChannelId']
          unless params['Rtc'].nil?
            @Rtc = LiveAvatarRtcInfo.new
            @Rtc.deserialize(params['Rtc'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreatePullStreamConfig请求参数结构体
      class CreatePullStreamConfigRequest < TencentCloud::Common::AbstractModel
        # @param FromUrl: 源 Url ，用于拉流的地址。目前可支持直播流及点播文件。
        # 注意：
        # 1. 多个点播url之间使用空格拼接。
        # 2. 目前上限支持10个url。
        # 3. 目前不支持https协议。
        # 4. 支持拉流文件格式：flv，rtmp，hls，mp4。
        # @type FromUrl: String
        # @param ToUrl: 目的 Url ，用于推流的地址，目前限制该目标地址为腾讯域名。
        # 仅支持：rtmp 协议。
        # @type ToUrl: String
        # @param AreaId: 选择完成转拉推的服务所在区域:
        # 1-深圳，
        # 2-上海，
        # 3-天津，
        # 4-中国香港。
        # @type AreaId: Integer
        # @param IspId: 选择完成转拉推服务使用的运营商网络：
        # 1-电信，
        # 2-移动，
        # 3-联通，
        # 4-其他。
        # 注：AreaId 为4的时候，IspId 只能为其他。
        # @type IspId: Integer
        # @param StartTime: 开始时间。
        # 使用 UTC 格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type StartTime: String
        # @param EndTime: 结束时间，注意：
        # 1. 结束时间必须大于开始时间；
        # 2. 结束时间和开始时间必须大于当前时间；
        # 3. 结束时间 和 开始时间 间隔必须小于七天。
        # 使用 UTC 格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type EndTime: String

        attr_accessor :FromUrl, :ToUrl, :AreaId, :IspId, :StartTime, :EndTime

        def initialize(fromurl=nil, tourl=nil, areaid=nil, ispid=nil, starttime=nil, endtime=nil)
          @FromUrl = fromurl
          @ToUrl = tourl
          @AreaId = areaid
          @IspId = ispid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @FromUrl = params['FromUrl']
          @ToUrl = params['ToUrl']
          @AreaId = params['AreaId']
          @IspId = params['IspId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # CreatePullStreamConfig返回参数结构体
      class CreatePullStreamConfigResponse < TencentCloud::Common::AbstractModel
        # @param ConfigId: 配置成功后的 ID。
        # @type ConfigId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConfigId, :RequestId

        def initialize(configid=nil, requestid=nil)
          @ConfigId = configid
          @RequestId = requestid
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
          @RequestId = params['RequestId']
        end
      end

      # CreateRecordTask请求参数结构体
      class CreateRecordTaskRequest < TencentCloud::Common::AbstractModel
        # @param StreamName: <p>流名称。</p>
        # @type StreamName: String
        # @param DomainName: <p>推流域名。</p>
        # @type DomainName: String
        # @param AppName: <p>推流路径。</p>
        # @type AppName: String
        # @param EndTime: <p>录制任务结束时间，Unix时间戳。设置时间必须大于StartTime及当前时间，且小于当前时间+7天。</p>
        # @type EndTime: Integer
        # @param StartTime: <p>录制任务开始时间，Unix时间戳。如果不填表示立即启动录制。EndTime - StartTime不能超过24小时。</p>
        # @type StartTime: Integer
        # @param StreamType: <p>推流类型，默认0。取值：<br>0-直播推流。<br>1-合成流，即 A+B=C 类型混流。</p>
        # @type StreamType: Integer
        # @param TemplateId: <p>录制模板ID，CreateLiveRecordTemplate 返回值。如果不填或者传入错误ID，则默认录制 HLS 格式、永久存储至 VOD 主应用下。<br>示例值：0。</p>
        # @type TemplateId: Integer
        # @param Extension: <p>扩展字段，暂无定义。默认为空。</p>
        # @type Extension: String

        attr_accessor :StreamName, :DomainName, :AppName, :EndTime, :StartTime, :StreamType, :TemplateId, :Extension

        def initialize(streamname=nil, domainname=nil, appname=nil, endtime=nil, starttime=nil, streamtype=nil, templateid=nil, extension=nil)
          @StreamName = streamname
          @DomainName = domainname
          @AppName = appname
          @EndTime = endtime
          @StartTime = starttime
          @StreamType = streamtype
          @TemplateId = templateid
          @Extension = extension
        end

        def deserialize(params)
          @StreamName = params['StreamName']
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @EndTime = params['EndTime']
          @StartTime = params['StartTime']
          @StreamType = params['StreamType']
          @TemplateId = params['TemplateId']
          @Extension = params['Extension']
        end
      end

      # CreateRecordTask返回参数结构体
      class CreateRecordTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID，全局唯一标识录制任务。返回TaskId字段说明录制任务创建成功。</p>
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

      # CreateSceneVideoTask请求参数结构体
      class CreateSceneVideoTaskRequest < TencentCloud::Common::AbstractModel
        # @param ModelName: <p>模型名称。</p>
        # @type ModelName: String
        # @param ModelVersion: <p>模型版本号。</p>
        # @type ModelVersion: String
        # @param SceneType: <p>场景化类型。</p><p>枚举值：</p><ul><li>template_effect： 模板特效。</li></ul>
        # @type SceneType: String
        # @param Prompt: <p>输入的Prompt。避免出现违规词汇，审核会进行拦截。</p>
        # @type Prompt: String
        # @param Duration: <p>指定输出的视频时长。</p><p>部分场景不支持指定时长。</p>
        # @type Duration: Integer
        # @param ImageUrl: <p>输入的首帧参考图片Url。需外网可访问。</p>
        # @type ImageUrl: String
        # @param LastImageUrl: <p>输入的尾帧参考图片Url。</p>
        # @type LastImageUrl: String
        # @param ImageInfos: <p>多图参考生视频时，通过该参数指定多张参考图。</p>
        # @type ImageInfos: Array
        # @param VideoInfos: <p>视频编辑时，指定参考视频信息。</p>
        # @type VideoInfos: Array
        # @param ExtraParameters: <p>常规扩展参数。</p>
        # @type ExtraParameters: :class:`Tencentcloud::Live.v20180801.models.SceneVideoExtraParam`
        # @param AdditionalParameters: <p>模型扩展参数，用于透传到模型侧。</p>
        # @type AdditionalParameters: String
        # @param StoreCosParam: <p>输出结果存储到私有cos，需授权响应角色权限。</p>
        # @type StoreCosParam: :class:`Tencentcloud::Live.v20180801.models.SceneStoreCosParam`
        # @param Operator: <p>操作者名称。</p>
        # @type Operator: String

        attr_accessor :ModelName, :ModelVersion, :SceneType, :Prompt, :Duration, :ImageUrl, :LastImageUrl, :ImageInfos, :VideoInfos, :ExtraParameters, :AdditionalParameters, :StoreCosParam, :Operator

        def initialize(modelname=nil, modelversion=nil, scenetype=nil, prompt=nil, duration=nil, imageurl=nil, lastimageurl=nil, imageinfos=nil, videoinfos=nil, extraparameters=nil, additionalparameters=nil, storecosparam=nil, operator=nil)
          @ModelName = modelname
          @ModelVersion = modelversion
          @SceneType = scenetype
          @Prompt = prompt
          @Duration = duration
          @ImageUrl = imageurl
          @LastImageUrl = lastimageurl
          @ImageInfos = imageinfos
          @VideoInfos = videoinfos
          @ExtraParameters = extraparameters
          @AdditionalParameters = additionalparameters
          @StoreCosParam = storecosparam
          @Operator = operator
        end

        def deserialize(params)
          @ModelName = params['ModelName']
          @ModelVersion = params['ModelVersion']
          @SceneType = params['SceneType']
          @Prompt = params['Prompt']
          @Duration = params['Duration']
          @ImageUrl = params['ImageUrl']
          @LastImageUrl = params['LastImageUrl']
          unless params['ImageInfos'].nil?
            @ImageInfos = []
            params['ImageInfos'].each do |i|
              scenevideoreferenceimageinfo_tmp = SceneVideoReferenceImageInfo.new
              scenevideoreferenceimageinfo_tmp.deserialize(i)
              @ImageInfos << scenevideoreferenceimageinfo_tmp
            end
          end
          unless params['VideoInfos'].nil?
            @VideoInfos = []
            params['VideoInfos'].each do |i|
              scenevideoreferencevideoinfo_tmp = SceneVideoReferenceVideoInfo.new
              scenevideoreferencevideoinfo_tmp.deserialize(i)
              @VideoInfos << scenevideoreferencevideoinfo_tmp
            end
          end
          unless params['ExtraParameters'].nil?
            @ExtraParameters = SceneVideoExtraParam.new
            @ExtraParameters.deserialize(params['ExtraParameters'])
          end
          @AdditionalParameters = params['AdditionalParameters']
          unless params['StoreCosParam'].nil?
            @StoreCosParam = SceneStoreCosParam.new
            @StoreCosParam.deserialize(params['StoreCosParam'])
          end
          @Operator = params['Operator']
        end
      end

      # CreateSceneVideoTask返回参数结构体
      class CreateSceneVideoTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>输出的任务ID。</p>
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

      # CreateScreenshotTask请求参数结构体
      class CreateScreenshotTaskRequest < TencentCloud::Common::AbstractModel
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param AppName: 推流路径。
        # @type AppName: String
        # @param EndTime: 截图任务结束时间，Unix时间戳。设置时间必须大于StartTime及当前时间，且小于当前时间+7天。
        # @type EndTime: Integer
        # @param TemplateId: 截图模板ID，CreateLiveSnapshotTemplate 返回值。如果传入错误ID，则不拉起截图。
        # @type TemplateId: Integer
        # @param StartTime: 截图任务开始时间，Unix时间戳。如果不填表示立即启动截图。EndTime - StartTime不能超过24小时。
        # @type StartTime: Integer
        # @param StreamType: 推流类型，默认0。取值：
        # 0-直播推流。
        # 1-合成流，即 A+B=C 类型混流。
        # @type StreamType: Integer
        # @param Extension: 扩展字段，暂无定义。默认为空。
        # @type Extension: String

        attr_accessor :StreamName, :DomainName, :AppName, :EndTime, :TemplateId, :StartTime, :StreamType, :Extension

        def initialize(streamname=nil, domainname=nil, appname=nil, endtime=nil, templateid=nil, starttime=nil, streamtype=nil, extension=nil)
          @StreamName = streamname
          @DomainName = domainname
          @AppName = appname
          @EndTime = endtime
          @TemplateId = templateid
          @StartTime = starttime
          @StreamType = streamtype
          @Extension = extension
        end

        def deserialize(params)
          @StreamName = params['StreamName']
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @EndTime = params['EndTime']
          @TemplateId = params['TemplateId']
          @StartTime = params['StartTime']
          @StreamType = params['StreamType']
          @Extension = params['Extension']
        end
      end

      # CreateScreenshotTask返回参数结构体
      class CreateScreenshotTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，全局唯一标识截图任务。返回TaskId字段说明截图任务创建成功。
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

      # CreateSubtitleTemplate请求参数结构体
      class CreateSubtitleTemplateRequest < TencentCloud::Common::AbstractModel
        # @param SubtitleTemplate: <p>字幕模板。</p>
        # @type SubtitleTemplate: :class:`Tencentcloud::Live.v20180801.models.SubtitleTemplate`

        attr_accessor :SubtitleTemplate

        def initialize(subtitletemplate=nil)
          @SubtitleTemplate = subtitletemplate
        end

        def deserialize(params)
          unless params['SubtitleTemplate'].nil?
            @SubtitleTemplate = SubtitleTemplate.new
            @SubtitleTemplate.deserialize(params['SubtitleTemplate'])
          end
        end
      end

      # CreateSubtitleTemplate返回参数结构体
      class CreateSubtitleTemplateResponse < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 ID 。</p>
        # @type TemplateId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TemplateId, :RequestId

        def initialize(templateid=nil, requestid=nil)
          @TemplateId = templateid
          @RequestId = requestid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @RequestId = params['RequestId']
        end
      end

      # CreateVideoRedrawTask请求参数结构体
      class CreateVideoRedrawTaskRequest < TencentCloud::Common::AbstractModel
        # @param Input: <p>输入待转绘视频url信息</p>
        # @type Input: :class:`Tencentcloud::Live.v20180801.models.VideoRedrawInput`
        # @param CosInfo: <p>用户自定义cos信息</p>
        # @type CosInfo: :class:`Tencentcloud::Live.v20180801.models.VideoRedrawCosInfo`
        # @param TaskInfo: <p>转绘任务参数</p>
        # @type TaskInfo: :class:`Tencentcloud::Live.v20180801.models.VideoRedrawTaskInfo`

        attr_accessor :Input, :CosInfo, :TaskInfo

        def initialize(input=nil, cosinfo=nil, taskinfo=nil)
          @Input = input
          @CosInfo = cosinfo
          @TaskInfo = taskinfo
        end

        def deserialize(params)
          unless params['Input'].nil?
            @Input = VideoRedrawInput.new
            @Input.deserialize(params['Input'])
          end
          unless params['CosInfo'].nil?
            @CosInfo = VideoRedrawCosInfo.new
            @CosInfo.deserialize(params['CosInfo'])
          end
          unless params['TaskInfo'].nil?
            @TaskInfo = VideoRedrawTaskInfo.new
            @TaskInfo.deserialize(params['TaskInfo'])
          end
        end
      end

      # CreateVideoRedrawTask返回参数结构体
      class CreateVideoRedrawTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id</p>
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

      # 流播放信息
      class DayStreamPlayInfo < TencentCloud::Common::AbstractModel
        # @param Time: 数据时间点，接口返回支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见ISO日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I
        # 2）yyyy-MM-dd HH:mm:ss：使用此格式时，默认代表北京时间。
        # 接口返回的时间格式和查询请求传入的时间格式一致。
        # @type Time: String
        # @param Bandwidth: 带宽（单位Mbps）。
        # @type Bandwidth: Float
        # @param Flux: 流量 （单位MB）。
        # @type Flux: Float
        # @param Request: 请求数。
        # @type Request: Integer
        # @param Online: 在线人数。当前后端接口数据的统计方式与客户端侧不同，该数据仅供参考，具体数据请以业务客户端侧统计数据为准。
        # @type Online: Integer

        attr_accessor :Time, :Bandwidth, :Flux, :Request, :Online

        def initialize(time=nil, bandwidth=nil, flux=nil, request=nil, online=nil)
          @Time = time
          @Bandwidth = bandwidth
          @Flux = flux
          @Request = request
          @Online = online
        end

        def deserialize(params)
          @Time = params['Time']
          @Bandwidth = params['Bandwidth']
          @Flux = params['Flux']
          @Request = params['Request']
          @Online = params['Online']
        end
      end

      # 延播信息。
      class DelayInfo < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param AppName: 推流路径，与推流和播放地址中的
        #  AppName 保持一致，默认为 live。
        # @type AppName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param DelayInterval: 延播时间，单位：秒。
        # @type DelayInterval: Integer
        # @param CreateTime: 创建时间，UTC 时间。
        # 注意：UTC时间和北京时间相差8小时。
        # 例如：2019-06-18T12:00:00Z（为北京时间 2019 年 6 月 18 日 20 点 0 分 0 秒）。
        # @type CreateTime: String
        # @param ExpireTime: 过期时间，UTC 时间。
        # 注意：UTC时间和北京时间相差8小时。
        # 例如：2019-06-18T12:00:00Z（为北京时间 2019 年 6 月 18 日 20 点 0 分 0 秒）。
        # @type ExpireTime: String
        # @param Status: 当前状态:
        # -1：已过期。
        # 1： 生效中。
        # @type Status: Integer

        attr_accessor :DomainName, :AppName, :StreamName, :DelayInterval, :CreateTime, :ExpireTime, :Status

        def initialize(domainname=nil, appname=nil, streamname=nil, delayinterval=nil, createtime=nil, expiretime=nil, status=nil)
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
          @DelayInterval = delayinterval
          @CreateTime = createtime
          @ExpireTime = expiretime
          @Status = status
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
          @DelayInterval = params['DelayInterval']
          @CreateTime = params['CreateTime']
          @ExpireTime = params['ExpireTime']
          @Status = params['Status']
        end
      end

      # DeleteAuditImages请求参数结构体
      class DeleteAuditImagesRequest < TencentCloud::Common::AbstractModel
        # @param ImageIds: <p>图片 Id 列表。</p>
        # @type ImageIds: Array

        attr_accessor :ImageIds

        def initialize(imageids=nil)
          @ImageIds = imageids
        end

        def deserialize(params)
          @ImageIds = params['ImageIds']
        end
      end

      # DeleteAuditImages返回参数结构体
      class DeleteAuditImagesResponse < TencentCloud::Common::AbstractModel
        # @param Infos: <p>创建图片结果详情。</p>
        # @type Infos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Infos, :RequestId

        def initialize(infos=nil, requestid=nil)
          @Infos = infos
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              auditimagedeletedetail_tmp = AuditImageDeleteDetail.new
              auditimagedeletedetail_tmp.deserialize(i)
              @Infos << auditimagedeletedetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DeleteAuditKeywordLib请求参数结构体
      class DeleteAuditKeywordLibRequest < TencentCloud::Common::AbstractModel
        # @param LibId: <p>词库 Id。</p>
        # @type LibId: String

        attr_accessor :LibId

        def initialize(libid=nil)
          @LibId = libid
        end

        def deserialize(params)
          @LibId = params['LibId']
        end
      end

      # DeleteAuditKeywordLib返回参数结构体
      class DeleteAuditKeywordLibResponse < TencentCloud::Common::AbstractModel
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

      # DeleteAuditKeywords请求参数结构体
      class DeleteAuditKeywordsRequest < TencentCloud::Common::AbstractModel
        # @param KeywordIds: 要删除的关键词 Id 列表。
        # @type KeywordIds: Array
        # @param LibId: 关键词库 Id。
        # @type LibId: String

        attr_accessor :KeywordIds, :LibId

        def initialize(keywordids=nil, libid=nil)
          @KeywordIds = keywordids
          @LibId = libid
        end

        def deserialize(params)
          @KeywordIds = params['KeywordIds']
          @LibId = params['LibId']
        end
      end

      # DeleteAuditKeywords返回参数结构体
      class DeleteAuditKeywordsResponse < TencentCloud::Common::AbstractModel
        # @param SuccessCount: 成功删除关键词的数量。
        # @type SuccessCount: Integer
        # @param Infos: 关键词详情列表。
        # @type Infos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SuccessCount, :Infos, :RequestId

        def initialize(successcount=nil, infos=nil, requestid=nil)
          @SuccessCount = successcount
          @Infos = infos
          @RequestId = requestid
        end

        def deserialize(params)
          @SuccessCount = params['SuccessCount']
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              auditkeyworddeletedetail_tmp = AuditKeywordDeleteDetail.new
              auditkeyworddeletedetail_tmp.deserialize(i)
              @Infos << auditkeyworddeletedetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DeleteAuditRule请求参数结构体
      class DeleteAuditRuleRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: <p>推流域名。</p>
        # @type DomainName: String
        # @param AppName: <p>推流路径，与推流和播放地址中的AppName保持一致。</p>
        # @type AppName: String
        # @param StreamName: <p>流名称 。 不传默认为空。</p>
        # @type StreamName: String

        attr_accessor :DomainName, :AppName, :StreamName

        def initialize(domainname=nil, appname=nil, streamname=nil)
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
        end
      end

      # DeleteAuditRule返回参数结构体
      class DeleteAuditRuleResponse < TencentCloud::Common::AbstractModel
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

      # DeleteAuditTemplate请求参数结构体
      class DeleteAuditTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>审核模板 ID 。</p>
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DeleteAuditTemplate返回参数结构体
      class DeleteAuditTemplateResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCasterInputInfo请求参数结构体
      class DeleteCasterInputInfoRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID
        # @type CasterId: Integer
        # @param InputIndex: 导播台输入Index。
        # 范围[0,20]
        # 注：该Index对应的输入源需存在。
        # @type InputIndex: Integer

        attr_accessor :CasterId, :InputIndex

        def initialize(casterid=nil, inputindex=nil)
          @CasterId = casterid
          @InputIndex = inputindex
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          @InputIndex = params['InputIndex']
        end
      end

      # DeleteCasterInputInfo返回参数结构体
      class DeleteCasterInputInfoResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCasterLayoutInfo请求参数结构体
      class DeleteCasterLayoutInfoRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: <p>导播台ID。</p>
        # @type CasterId: Integer
        # @param LayoutIndex: <p>要删除的布局Index。注：待删除的Index对应的布局需存在。</p>
        # @type LayoutIndex: Integer

        attr_accessor :CasterId, :LayoutIndex

        def initialize(casterid=nil, layoutindex=nil)
          @CasterId = casterid
          @LayoutIndex = layoutindex
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          @LayoutIndex = params['LayoutIndex']
        end
      end

      # DeleteCasterLayoutInfo返回参数结构体
      class DeleteCasterLayoutInfoResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCasterMarkPicInfo请求参数结构体
      class DeleteCasterMarkPicInfoRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer
        # @param MarkPicIndex: 需要删除的水印Index。
        # @type MarkPicIndex: Integer

        attr_accessor :CasterId, :MarkPicIndex

        def initialize(casterid=nil, markpicindex=nil)
          @CasterId = casterid
          @MarkPicIndex = markpicindex
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          @MarkPicIndex = params['MarkPicIndex']
        end
      end

      # DeleteCasterMarkPicInfo返回参数结构体
      class DeleteCasterMarkPicInfoResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCasterMarkWordInfo请求参数结构体
      class DeleteCasterMarkWordInfoRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer
        # @param MarkWordIndex: 需要删除的文字水印Index。
        # @type MarkWordIndex: Integer

        attr_accessor :CasterId, :MarkWordIndex

        def initialize(casterid=nil, markwordindex=nil)
          @CasterId = casterid
          @MarkWordIndex = markwordindex
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          @MarkWordIndex = params['MarkWordIndex']
        end
      end

      # DeleteCasterMarkWordInfo返回参数结构体
      class DeleteCasterMarkWordInfoResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCasterOutputInfo请求参数结构体
      class DeleteCasterOutputInfoRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer
        # @param OutputIndex: 待删除的推流信息Index。
        # 注：删除时，该Index对应的配置需要存在。
        # @type OutputIndex: Integer

        attr_accessor :CasterId, :OutputIndex

        def initialize(casterid=nil, outputindex=nil)
          @CasterId = casterid
          @OutputIndex = outputindex
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          @OutputIndex = params['OutputIndex']
        end
      end

      # DeleteCasterOutputInfo返回参数结构体
      class DeleteCasterOutputInfoResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCaster请求参数结构体
      class DeleteCasterRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 待删除的导播台ID
        # @type CasterId: Integer

        attr_accessor :CasterId

        def initialize(casterid=nil)
          @CasterId = casterid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
        end
      end

      # DeleteCaster返回参数结构体
      class DeleteCasterResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCustomDictTemplate请求参数结构体
      class DeleteCustomDictTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 字幕模板 ID 。
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DeleteCustomDictTemplate返回参数结构体
      class DeleteCustomDictTemplateResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveAvatarCloneFigure请求参数结构体
      class DeleteLiveAvatarCloneFigureRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>待查的克隆形象的TaskId</p>
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DeleteLiveAvatarCloneFigure返回参数结构体
      class DeleteLiveAvatarCloneFigureResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveAvatarRoom请求参数结构体
      class DeleteLiveAvatarRoomRequest < TencentCloud::Common::AbstractModel
        # @param RoomId: 直播间ID。
        # @type RoomId: String

        attr_accessor :RoomId

        def initialize(roomid=nil)
          @RoomId = roomid
        end

        def deserialize(params)
          @RoomId = params['RoomId']
        end
      end

      # DeleteLiveAvatarRoom返回参数结构体
      class DeleteLiveAvatarRoomResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveAvatarScript请求参数结构体
      class DeleteLiveAvatarScriptRequest < TencentCloud::Common::AbstractModel
        # @param ScriptId: 话术ID。
        # @type ScriptId: String

        attr_accessor :ScriptId

        def initialize(scriptid=nil)
          @ScriptId = scriptid
        end

        def deserialize(params)
          @ScriptId = params['ScriptId']
        end
      end

      # DeleteLiveAvatarScript返回参数结构体
      class DeleteLiveAvatarScriptResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveCallbackRule请求参数结构体
      class DeleteLiveCallbackRuleRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param AppName: 推流路径，与推流和播放地址中的 AppName 保持一致，默认为 live。
        # @type AppName: String

        attr_accessor :DomainName, :AppName

        def initialize(domainname=nil, appname=nil)
          @DomainName = domainname
          @AppName = appname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @AppName = params['AppName']
        end
      end

      # DeleteLiveCallbackRule返回参数结构体
      class DeleteLiveCallbackRuleResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveCallbackTemplate请求参数结构体
      class DeleteLiveCallbackTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板 ID。
        # 1. 在创建回调模板接口 [CreateLiveCallbackTemplate](/document/product/267/32637) 调用的返回值中获取模板 ID。
        # 2. 可以从接口 [DescribeLiveCallbackTemplates](/document/product/267/32632) 查询已经创建的过的模板列表。
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DeleteLiveCallbackTemplate返回参数结构体
      class DeleteLiveCallbackTemplateResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveDomain请求参数结构体
      class DeleteLiveDomainRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 要删除的域名
        # @type DomainName: String
        # @param DomainType: 类型。0-推流，1-播放
        # @type DomainType: Integer

        attr_accessor :DomainName, :DomainType

        def initialize(domainname=nil, domaintype=nil)
          @DomainName = domainname
          @DomainType = domaintype
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @DomainType = params['DomainType']
        end
      end

      # DeleteLiveDomain返回参数结构体
      class DeleteLiveDomainResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLivePadRule请求参数结构体
      class DeleteLivePadRuleRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。
        # 域名+AppName+StreamName唯一标识单个转码规则，如需删除需要强匹配，例如AppName为空也需要传空字符串进行强匹配。
        # @type DomainName: String
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # 域名+AppName+StreamName唯一标识单个转码规则，如需删除需要强匹配，例如AppName为空也需要传空字符串进行强匹配。
        # @type AppName: String
        # @param StreamName: 流名称。
        # 域名+AppName+StreamName唯一标识单个转码规则，如需删除需要强匹配，例如AppName为空也需要传空字符串进行强匹配。
        # @type StreamName: String
        # @param TemplateId: 直播垫片模板id。
        # @type TemplateId: Integer

        attr_accessor :DomainName, :AppName, :StreamName, :TemplateId

        def initialize(domainname=nil, appname=nil, streamname=nil, templateid=nil)
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
          @TemplateId = templateid
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
          @TemplateId = params['TemplateId']
        end
      end

      # DeleteLivePadRule返回参数结构体
      class DeleteLivePadRuleResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLivePadTemplate请求参数结构体
      class DeleteLivePadTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板 ID。
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DeleteLivePadTemplate返回参数结构体
      class DeleteLivePadTemplateResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLivePullStreamTask请求参数结构体
      class DeleteLivePullStreamTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务 Id。
        # @type TaskId: String
        # @param Operator: 操作人姓名。
        # @type Operator: String
        # @param SpecifyTaskId: 指定任务 ID。注意：用于删除使用自定义任务 ID 创建的任务。
        # @type SpecifyTaskId: String

        attr_accessor :TaskId, :Operator, :SpecifyTaskId

        def initialize(taskid=nil, operator=nil, specifytaskid=nil)
          @TaskId = taskid
          @Operator = operator
          @SpecifyTaskId = specifytaskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Operator = params['Operator']
          @SpecifyTaskId = params['SpecifyTaskId']
        end
      end

      # DeleteLivePullStreamTask返回参数结构体
      class DeleteLivePullStreamTaskResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveRecord请求参数结构体
      class DeleteLiveRecordRequest < TencentCloud::Common::AbstractModel
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param TaskId: 任务ID，由CreateLiveRecord接口返回。
        # @type TaskId: Integer

        attr_accessor :StreamName, :TaskId

        def initialize(streamname=nil, taskid=nil)
          @StreamName = streamname
          @TaskId = taskid
        end

        def deserialize(params)
          @StreamName = params['StreamName']
          @TaskId = params['TaskId']
        end
      end

      # DeleteLiveRecord返回参数结构体
      class DeleteLiveRecordResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveRecordRule请求参数结构体
      class DeleteLiveRecordRuleRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。
        # 域名+AppName+StreamName唯一标识单个转码规则，如需删除需要强匹配，例如AppName为空也需要传空字符串进行强匹配。
        # @type DomainName: String
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # 域名+AppName+StreamName唯一标识单个转码规则，如需删除需要强匹配，例如AppName为空也需要传空字符串进行强匹配。
        # @type AppName: String
        # @param StreamName: 流名称。
        # 域名+AppName+StreamName唯一标识单个转码规则，如需删除需要强匹配，例如AppName为空也需要传空字符串进行强匹配。
        # @type StreamName: String

        attr_accessor :DomainName, :AppName, :StreamName

        def initialize(domainname=nil, appname=nil, streamname=nil)
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
        end
      end

      # DeleteLiveRecordRule返回参数结构体
      class DeleteLiveRecordRuleResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveRecordTemplate请求参数结构体
      class DeleteLiveRecordTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: DescribeRecordTemplates接口获取到的模板 ID。
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DeleteLiveRecordTemplate返回参数结构体
      class DeleteLiveRecordTemplateResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveSmartEraseRule请求参数结构体
      class DeleteLiveSmartEraseRuleRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>直播智能擦除模板id。</p>
        # @type TemplateId: Integer
        # @param DomainName: <p>推流域名。<br>域名+AppName+StreamName唯一标识单个转码规则，如需删除需要强匹配，例如AppName为空也需要传空字符串进行强匹配。</p>
        # @type DomainName: String
        # @param AppName: <p>，与推流和播放地址中的AppName保持一致，默认为 live。域名+AppName+StreamName唯一标识单个转码规则，如需删除需要强匹配，例如AppName为空也需要传空字符串进行强匹配。推流路径</p>
        # @type AppName: String
        # @param StreamName: <p>流名称。<br>域名+AppName+StreamName唯一标识单个转码规则，如需删除需要强匹配，例如AppName为空也需要传空字符串进行强匹配。</p>
        # @type StreamName: String

        attr_accessor :TemplateId, :DomainName, :AppName, :StreamName

        def initialize(templateid=nil, domainname=nil, appname=nil, streamname=nil)
          @TemplateId = templateid
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
        end
      end

      # DeleteLiveSmartEraseRule返回参数结构体
      class DeleteLiveSmartEraseRuleResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveSmartEraseTemplate请求参数结构体
      class DeleteLiveSmartEraseTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 ID。</p>
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DeleteLiveSmartEraseTemplate返回参数结构体
      class DeleteLiveSmartEraseTemplateResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveSnapshotRule请求参数结构体
      class DeleteLiveSnapshotRuleRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param AppName: 推流路径，与推流和播放地址中的 AppName 保持一致，默认为 live。
        # @type AppName: String
        # @param StreamName: 流名称。
        # @type StreamName: String

        attr_accessor :DomainName, :AppName, :StreamName

        def initialize(domainname=nil, appname=nil, streamname=nil)
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
        end
      end

      # DeleteLiveSnapshotRule返回参数结构体
      class DeleteLiveSnapshotRuleResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveSnapshotTemplate请求参数结构体
      class DeleteLiveSnapshotTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板 ID。
        # 1. 在创建截图模板接口 [CreateLiveSnapshotTemplate](/document/product/267/32624) 调用的返回值中获取。
        # 2. 可以从接口 [DescribeLiveSnapshotTemplates](/document/product/267/32619) 中查询已创建的截图模板列表。
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DeleteLiveSnapshotTemplate返回参数结构体
      class DeleteLiveSnapshotTemplateResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveStreamMonitor请求参数结构体
      class DeleteLiveStreamMonitorRequest < TencentCloud::Common::AbstractModel
        # @param MonitorId: 监播任务ID
        # @type MonitorId: String

        attr_accessor :MonitorId

        def initialize(monitorid=nil)
          @MonitorId = monitorid
        end

        def deserialize(params)
          @MonitorId = params['MonitorId']
        end
      end

      # DeleteLiveStreamMonitor返回参数结构体
      class DeleteLiveStreamMonitorResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveTimeShiftRule请求参数结构体
      class DeleteLiveTimeShiftRuleRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。
        # 域名+AppName+StreamName唯一标识单个时移规则，如需删除需要强匹配，例如AppName为空也需要传空字符串进行强匹配。
        # @type DomainName: String
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # 域名+AppName+StreamName唯一标识单个时移规则，如需删除需要强匹配，例如AppName为空也需要传空字符串进行强匹配。
        # @type AppName: String
        # @param StreamName: 流名称。
        # 域名+AppName+StreamName唯一标识单个时移规则，如需删除需要强匹配，例如AppName为空也需要传空字符串进行强匹配。
        # @type StreamName: String

        attr_accessor :DomainName, :AppName, :StreamName

        def initialize(domainname=nil, appname=nil, streamname=nil)
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
        end
      end

      # DeleteLiveTimeShiftRule返回参数结构体
      class DeleteLiveTimeShiftRuleResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveTimeShiftTemplate请求参数结构体
      class DeleteLiveTimeShiftTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板 ID。
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DeleteLiveTimeShiftTemplate返回参数结构体
      class DeleteLiveTimeShiftTemplateResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveTranscodeRule请求参数结构体
      class DeleteLiveTranscodeRuleRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 播放域名。
        # @type DomainName: String
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # @type AppName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param TemplateId: 模板ID。
        # @type TemplateId: Integer

        attr_accessor :DomainName, :AppName, :StreamName, :TemplateId

        def initialize(domainname=nil, appname=nil, streamname=nil, templateid=nil)
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
          @TemplateId = templateid
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
          @TemplateId = params['TemplateId']
        end
      end

      # DeleteLiveTranscodeRule返回参数结构体
      class DeleteLiveTranscodeRuleResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveTranscodeTemplate请求参数结构体
      class DeleteLiveTranscodeTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板 ID。
        # 1. 在创建转码模板接口 [CreateLiveTranscodeTemplate](/document/product/267/32646) 调用的返回值中获取模板 ID。
        # 2. 可以从接口 [DescribeLiveTranscodeTemplates](/document/product/267/32641) 查询已经创建过的模板列表。
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DeleteLiveTranscodeTemplate返回参数结构体
      class DeleteLiveTranscodeTemplateResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveWatermark请求参数结构体
      class DeleteLiveWatermarkRequest < TencentCloud::Common::AbstractModel
        # @param WatermarkId: 水印 ID。
        # 在添加水印接口 [AddLiveWatermark](/document/product/267/30154) 调用返回值中获取水印 ID。
        # 或DescribeLiveWatermarks接口返回的水印ID。
        # @type WatermarkId: Integer

        attr_accessor :WatermarkId

        def initialize(watermarkid=nil)
          @WatermarkId = watermarkid
        end

        def deserialize(params)
          @WatermarkId = params['WatermarkId']
        end
      end

      # DeleteLiveWatermark返回参数结构体
      class DeleteLiveWatermarkResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLiveWatermarkRule请求参数结构体
      class DeleteLiveWatermarkRuleRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param AppName: 推流路径。与推流和播放地址中的 AppName 保持一致，默认为live。
        # @type AppName: String
        # @param StreamName: 流名称。
        # @type StreamName: String

        attr_accessor :DomainName, :AppName, :StreamName

        def initialize(domainname=nil, appname=nil, streamname=nil)
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
        end
      end

      # DeleteLiveWatermarkRule返回参数结构体
      class DeleteLiveWatermarkRuleResponse < TencentCloud::Common::AbstractModel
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

      # DeletePullStreamConfig请求参数结构体
      class DeletePullStreamConfigRequest < TencentCloud::Common::AbstractModel
        # @param ConfigId: 配置 ID。
        # 1. 在添加拉流配置接口 [CreatePullStreamConfig](/document/api/267/30159) 调用返回值中获取配置 ID。
        # 2. 可以从接口 [DescribePullStreamConfigs](/document/api/267/30158) 中查询已创建过的拉流配置列表。
        # @type ConfigId: String

        attr_accessor :ConfigId

        def initialize(configid=nil)
          @ConfigId = configid
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
        end
      end

      # DeletePullStreamConfig返回参数结构体
      class DeletePullStreamConfigResponse < TencentCloud::Common::AbstractModel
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

      # DeleteRecordTask请求参数结构体
      class DeleteRecordTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，CreateRecordTask返回。删除TaskId指定的录制任务。
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DeleteRecordTask返回参数结构体
      class DeleteRecordTaskResponse < TencentCloud::Common::AbstractModel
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

      # DeleteScreenshotTask请求参数结构体
      class DeleteScreenshotTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，CreateScreenshotTask返回。删除TaskId指定的截图任务。
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DeleteScreenshotTask返回参数结构体
      class DeleteScreenshotTaskResponse < TencentCloud::Common::AbstractModel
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

      # DeleteSubtitleTemplate请求参数结构体
      class DeleteSubtitleTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>字幕模板 ID 。</p>
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DeleteSubtitleTemplate返回参数结构体
      class DeleteSubtitleTemplateResponse < TencentCloud::Common::AbstractModel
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

      # DescribeAIGCTaskStatus请求参数结构体
      class DescribeAIGCTaskStatusRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID</p>
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DescribeAIGCTaskStatus返回参数结构体
      class DescribeAIGCTaskStatusResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID</p>
        # @type TaskId: String
        # @param TaskStatus: <p>状态</p><p>枚举值：</p><ul><li>FINISHED： 1</li></ul>
        # @type TaskStatus: String
        # @param OutputUrl: <p>输出url</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OutputUrl: String
        # @param CreateTime: <p>任务创建时间</p>
        # @type CreateTime: String
        # @param ScheduledTime: <p>任务调度时间</p>
        # @type ScheduledTime: String
        # @param FinishedTime: <p>任务完成时间</p>
        # @type FinishedTime: String
        # @param TaskResultCode: <p>任务错误码</p>
        # @type TaskResultCode: Integer
        # @param TaskResultMsg: <p>任务返回错误信息</p>
        # @type TaskResultMsg: String
        # @param RequestBody: <p>请求参数</p>
        # @type RequestBody: String
        # @param TaskType: <p>任务类型</p>
        # @type TaskType: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskId, :TaskStatus, :OutputUrl, :CreateTime, :ScheduledTime, :FinishedTime, :TaskResultCode, :TaskResultMsg, :RequestBody, :TaskType, :RequestId

        def initialize(taskid=nil, taskstatus=nil, outputurl=nil, createtime=nil, scheduledtime=nil, finishedtime=nil, taskresultcode=nil, taskresultmsg=nil, requestbody=nil, tasktype=nil, requestid=nil)
          @TaskId = taskid
          @TaskStatus = taskstatus
          @OutputUrl = outputurl
          @CreateTime = createtime
          @ScheduledTime = scheduledtime
          @FinishedTime = finishedtime
          @TaskResultCode = taskresultcode
          @TaskResultMsg = taskresultmsg
          @RequestBody = requestbody
          @TaskType = tasktype
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskStatus = params['TaskStatus']
          @OutputUrl = params['OutputUrl']
          @CreateTime = params['CreateTime']
          @ScheduledTime = params['ScheduledTime']
          @FinishedTime = params['FinishedTime']
          @TaskResultCode = params['TaskResultCode']
          @TaskResultMsg = params['TaskResultMsg']
          @RequestBody = params['RequestBody']
          @TaskType = params['TaskType']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAllStreamPlayInfoList请求参数结构体
      class DescribeAllStreamPlayInfoListRequest < TencentCloud::Common::AbstractModel
        # @param QueryTime: 查询时间点，精确到分钟粒度，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO%20%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F,-ISO%20%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # 支持最近1个月的数据查询，数据延迟为5分钟左右，如果要查询实时的数据，建议传递5分钟前的整点时间点。
        # @type QueryTime: String
        # @param PlayDomains: 播放域名列表，若不填，表示总体数据。
        # @type PlayDomains: Array

        attr_accessor :QueryTime, :PlayDomains

        def initialize(querytime=nil, playdomains=nil)
          @QueryTime = querytime
          @PlayDomains = playdomains
        end

        def deserialize(params)
          @QueryTime = params['QueryTime']
          @PlayDomains = params['PlayDomains']
        end
      end

      # DescribeAllStreamPlayInfoList返回参数结构体
      class DescribeAllStreamPlayInfoListResponse < TencentCloud::Common::AbstractModel
        # @param QueryTime: 查询时间点，回传的输入参数中的查询时间。
        # @type QueryTime: String
        # @param DataInfoList: 数据信息列表。
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :QueryTime, :DataInfoList, :RequestId

        def initialize(querytime=nil, datainfolist=nil, requestid=nil)
          @QueryTime = querytime
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          @QueryTime = params['QueryTime']
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              monitorstreamplayinfo_tmp = MonitorStreamPlayInfo.new
              monitorstreamplayinfo_tmp.deserialize(i)
              @DataInfoList << monitorstreamplayinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAreaBillBandwidthAndFluxList请求参数结构体
      class DescribeAreaBillBandwidthAndFluxListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>起始时间点，使用UTC格式时间，例如：2019-01-08T10:00:00+08:00。注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 <a href="https://cloud.tencent.com/document/product/266/11732#I">ISO 日期格式说明</a>。</p><p>参数格式：2019-01-08T10:00:00+08:00</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间点，使用UTC格式时间，例如：2019-01-08T10:00:00+08:00。注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 <a href="https://cloud.tencent.com/document/product/266/11732#I">ISO 日期格式说明</a>。起始和结束时间跨度不支持超过1天。</p><p>参数格式：2019-01-08T10:00:00+08:00</p>
        # @type EndTime: String
        # @param PlayDomains: <p>直播播放域名，若不填，表示总体数据。</p>
        # @type PlayDomains: Array

        attr_accessor :StartTime, :EndTime, :PlayDomains

        def initialize(starttime=nil, endtime=nil, playdomains=nil)
          @StartTime = starttime
          @EndTime = endtime
          @PlayDomains = playdomains
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PlayDomains = params['PlayDomains']
        end
      end

      # DescribeAreaBillBandwidthAndFluxList返回参数结构体
      class DescribeAreaBillBandwidthAndFluxListResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: <p>明细数据信息。</p>
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :RequestId

        def initialize(datainfolist=nil, requestid=nil)
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              billareainfo_tmp = BillAreaInfo.new
              billareainfo_tmp.deserialize(i)
              @DataInfoList << billareainfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuditGroupTag请求参数结构体
      class DescribeAuditGroupTagRequest < TencentCloud::Common::AbstractModel
        # @param TagType: <p>标签类别。<br>Other：全量，TagText：文字，TagImage：图片，TagAudio：音频。</p>
        # @type TagType: String

        attr_accessor :TagType

        def initialize(tagtype=nil)
          @TagType = tagtype
        end

        def deserialize(params)
          @TagType = params['TagType']
        end
      end

      # DescribeAuditGroupTag返回参数结构体
      class DescribeAuditGroupTagResponse < TencentCloud::Common::AbstractModel
        # @param GroupTypeList: <p>标签组分类数据按类型返回。</p>
        # @type GroupTypeList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :GroupTypeList, :RequestId

        def initialize(grouptypelist=nil, requestid=nil)
          @GroupTypeList = grouptypelist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['GroupTypeList'].nil?
            @GroupTypeList = []
            params['GroupTypeList'].each do |i|
              auditgroupinfo_tmp = AuditGroupInfo.new
              auditgroupinfo_tmp.deserialize(i)
              @GroupTypeList << auditgroupinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuditImages请求参数结构体
      class DescribeAuditImagesRequest < TencentCloud::Common::AbstractModel
        # @param Label: <p>违规类型。<br>可取值：Normal: 正常 ，Polity: 政治，Porn: 色情，Sexy：性感，Ad: 广告，Illegal: 违法，Abuse: 谩骂，Terror: 暴恐，Spam: 灌水，Moan:呻吟。</p>
        # @type Label: String
        # @param PageIndex: <p>查询页码。</p>
        # @type PageIndex: Integer
        # @param PageSize: <p>查询条目数。</p>
        # @type PageSize: Integer

        attr_accessor :Label, :PageIndex, :PageSize

        def initialize(label=nil, pageindex=nil, pagesize=nil)
          @Label = label
          @PageIndex = pageindex
          @PageSize = pagesize
        end

        def deserialize(params)
          @Label = params['Label']
          @PageIndex = params['PageIndex']
          @PageSize = params['PageSize']
        end
      end

      # DescribeAuditImages返回参数结构体
      class DescribeAuditImagesResponse < TencentCloud::Common::AbstractModel
        # @param Infos: <p>创建图片结果详情。</p>
        # @type Infos: Array
        # @param Total: <p>图片总数。</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Infos, :Total, :RequestId

        def initialize(infos=nil, total=nil, requestid=nil)
          @Infos = infos
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              auditimageinfo_tmp = AuditImageInfo.new
              auditimageinfo_tmp.deserialize(i)
              @Infos << auditimageinfo_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuditKeywordLibs请求参数结构体
      class DescribeAuditKeywordLibsRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>获取偏移量。</p>
        # @type Offset: Integer
        # @param Limit: <p>获取条数。</p>
        # @type Limit: Integer
        # @param Name: <p>根据关键词库名进行模糊查询。<br>传递空字符串时，忽略。</p>
        # @type Name: String

        attr_accessor :Offset, :Limit, :Name

        def initialize(offset=nil, limit=nil, name=nil)
          @Offset = offset
          @Limit = limit
          @Name = name
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Name = params['Name']
        end
      end

      # DescribeAuditKeywordLibs返回参数结构体
      class DescribeAuditKeywordLibsResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>满足条件的关键词库数量。</p>
        # @type Total: Integer
        # @param Infos: <p>关键词库信息列表。</p>
        # @type Infos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Infos, :RequestId

        def initialize(total=nil, infos=nil, requestid=nil)
          @Total = total
          @Infos = infos
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              auditkeywordlibinfo_tmp = AuditKeywordLibInfo.new
              auditkeywordlibinfo_tmp.deserialize(i)
              @Infos << auditkeywordlibinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuditKeywords请求参数结构体
      class DescribeAuditKeywordsRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 获取偏移量。
        # @type Offset: Integer
        # @param Limit: 单页条数，最大为100条，超过则按100条返回。
        # @type Limit: Integer
        # @param LibId: 关键词库 Id。
        # @type LibId: String
        # @param Content: 关键词搜索字段。
        # 为空字符串时忽略。
        # @type Content: String
        # @param Labels: 标签类别搜索。
        # @type Labels: Array

        attr_accessor :Offset, :Limit, :LibId, :Content, :Labels

        def initialize(offset=nil, limit=nil, libid=nil, content=nil, labels=nil)
          @Offset = offset
          @Limit = limit
          @LibId = libid
          @Content = content
          @Labels = labels
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @LibId = params['LibId']
          @Content = params['Content']
          @Labels = params['Labels']
        end
      end

      # DescribeAuditKeywords返回参数结构体
      class DescribeAuditKeywordsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 关键词总条数。
        # @type Total: Integer
        # @param Infos: 关键词详情列表。
        # @type Infos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Infos, :RequestId

        def initialize(total=nil, infos=nil, requestid=nil)
          @Total = total
          @Infos = infos
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              auditkeywordinfo_tmp = AuditKeywordInfo.new
              auditkeywordinfo_tmp.deserialize(i)
              @Infos << auditkeywordinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuditRules请求参数结构体
      class DescribeAuditRulesRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: <p>域名。</p>
        # @type DomainName: String
        # @param TemplateId: <p>审核模板 ID 。</p>
        # @type TemplateId: Integer
        # @param AppName: <p>AppName 。</p>
        # @type AppName: String
        # @param StreamName: <p>流 ID 。</p>
        # @type StreamName: String

        attr_accessor :DomainName, :TemplateId, :AppName, :StreamName

        def initialize(domainname=nil, templateid=nil, appname=nil, streamname=nil)
          @DomainName = domainname
          @TemplateId = templateid
          @AppName = appname
          @StreamName = streamname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @TemplateId = params['TemplateId']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
        end
      end

      # DescribeAuditRules返回参数结构体
      class DescribeAuditRulesResponse < TencentCloud::Common::AbstractModel
        # @param Rules: <p>规则信息列表。</p>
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
              ruleinfo_tmp = RuleInfo.new
              ruleinfo_tmp.deserialize(i)
              @Rules << ruleinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuditTemplate请求参数结构体
      class DescribeAuditTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 ID 。</p>
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DescribeAuditTemplate返回参数结构体
      class DescribeAuditTemplateResponse < TencentCloud::Common::AbstractModel
        # @param AuditTemplate: <p>审核模板。</p>
        # @type AuditTemplate: :class:`Tencentcloud::Live.v20180801.models.AuditTemplate`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AuditTemplate, :RequestId

        def initialize(audittemplate=nil, requestid=nil)
          @AuditTemplate = audittemplate
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AuditTemplate'].nil?
            @AuditTemplate = AuditTemplate.new
            @AuditTemplate.deserialize(params['AuditTemplate'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuditTemplates请求参数结构体
      class DescribeAuditTemplatesRequest < TencentCloud::Common::AbstractModel
        # @param WithTextAudit: <p>是否过滤出文本审核，false不过滤，true过滤。</p>
        # @type WithTextAudit: Boolean
        # @param PageNum: <p>页码。</p>
        # @type PageNum: Integer
        # @param PageSize: <p>每页数量。</p><p>取值范围：[5, 100]</p>
        # @type PageSize: Integer

        attr_accessor :WithTextAudit, :PageNum, :PageSize

        def initialize(withtextaudit=nil, pagenum=nil, pagesize=nil)
          @WithTextAudit = withtextaudit
          @PageNum = pagenum
          @PageSize = pagesize
        end

        def deserialize(params)
          @WithTextAudit = params['WithTextAudit']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
        end
      end

      # DescribeAuditTemplates返回参数结构体
      class DescribeAuditTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param AuditTemplates: <p>审核模板列表。</p>
        # @type AuditTemplates: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AuditTemplates, :RequestId

        def initialize(audittemplates=nil, requestid=nil)
          @AuditTemplates = audittemplates
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AuditTemplates'].nil?
            @AuditTemplates = []
            params['AuditTemplates'].each do |i|
              audittemplate_tmp = AuditTemplate.new
              audittemplate_tmp.deserialize(i)
              @AuditTemplates << audittemplate_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAvatarEditingLive请求参数结构体
      class DescribeAvatarEditingLiveRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是待编辑的直播流的源ID</p>
        # @type ChannelId: String

        attr_accessor :ChannelId

        def initialize(channelid=nil)
          @ChannelId = channelid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
        end
      end

      # DescribeAvatarEditingLive返回参数结构体
      class DescribeAvatarEditingLiveResponse < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param LiveId: <p>实时编辑会话ID</p>
        # @type LiveId: String
        # @param Status: <p>实时编辑会话的状态</p><p>枚举值：</p><ul><li>waiting： 等待中</li><li>on_live： 直播中</li><li>ending： 结束中</li><li>ended： 已结束</li><li>prepared： 准备中</li><li>not_exist： 不存在</li></ul>
        # @type Status: String
        # @param Phase: <p>内部模块会话状态</p>
        # @type Phase: String
        # @param CallMode: <p>输出Mode</p>
        # @type CallMode: String
        # @param CreatedAt: <p>创建时间</p>
        # @type CreatedAt: String
        # @param StartTime: <p>开播时刻</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间，如果还没结束则该值为0</p>
        # @type EndTime: String
        # @param TraceId: <p>跟踪ID，用于查日志</p>
        # @type TraceId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ChannelId, :LiveId, :Status, :Phase, :CallMode, :CreatedAt, :StartTime, :EndTime, :TraceId, :RequestId

        def initialize(channelid=nil, liveid=nil, status=nil, phase=nil, callmode=nil, createdat=nil, starttime=nil, endtime=nil, traceid=nil, requestid=nil)
          @ChannelId = channelid
          @LiveId = liveid
          @Status = status
          @Phase = phase
          @CallMode = callmode
          @CreatedAt = createdat
          @StartTime = starttime
          @EndTime = endtime
          @TraceId = traceid
          @RequestId = requestid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @LiveId = params['LiveId']
          @Status = params['Status']
          @Phase = params['Phase']
          @CallMode = params['CallMode']
          @CreatedAt = params['CreatedAt']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @TraceId = params['TraceId']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAvatarEditingSwitchResult请求参数结构体
      class DescribeAvatarEditingSwitchResultRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param SwitchId: <p>编辑ID</p><p>调用SwitchAvatarEditingScene接口返回的ID</p>
        # @type SwitchId: String

        attr_accessor :ChannelId, :SwitchId

        def initialize(channelid=nil, switchid=nil)
          @ChannelId = channelid
          @SwitchId = switchid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @SwitchId = params['SwitchId']
        end
      end

      # DescribeAvatarEditingSwitchResult返回参数结构体
      class DescribeAvatarEditingSwitchResultResponse < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param LiveId: <p>实时编辑会话ID</p>
        # @type LiveId: String
        # @param Status: <p>实时会话流的状态</p><p>枚举值：</p><ul><li>pending： 已受理</li><li>success： 成功</li><li>failed： 失败</li><li>timeout： 超时</li><li>not_found： 无该 SwitchId</li></ul>
        # @type Status: String
        # @param Code: <p>业务失败码</p><p>为空，表示成功</p>
        # @type Code: String
        # @param Message: <p>失败原因</p><p>成功时为空</p>
        # @type Message: String
        # @param SeqId: <p>该连接上发出的信令ID</p>
        # @type SeqId: String
        # @param ConnId: <p>该连接版本号</p>
        # @type ConnId: String
        # @param SubmitTime: <p>提交时间</p>
        # @type SubmitTime: String
        # @param FinishTime: <p>任务完成的时间</p>
        # @type FinishTime: String
        # @param SwitchId: <p>生成的编辑 ID</p>
        # @type SwitchId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ChannelId, :LiveId, :Status, :Code, :Message, :SeqId, :ConnId, :SubmitTime, :FinishTime, :SwitchId, :RequestId

        def initialize(channelid=nil, liveid=nil, status=nil, code=nil, message=nil, seqid=nil, connid=nil, submittime=nil, finishtime=nil, switchid=nil, requestid=nil)
          @ChannelId = channelid
          @LiveId = liveid
          @Status = status
          @Code = code
          @Message = message
          @SeqId = seqid
          @ConnId = connid
          @SubmitTime = submittime
          @FinishTime = finishtime
          @SwitchId = switchid
          @RequestId = requestid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @LiveId = params['LiveId']
          @Status = params['Status']
          @Code = params['Code']
          @Message = params['Message']
          @SeqId = params['SeqId']
          @ConnId = params['ConnId']
          @SubmitTime = params['SubmitTime']
          @FinishTime = params['FinishTime']
          @SwitchId = params['SwitchId']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAvatarRealtimeSession请求参数结构体
      class DescribeAvatarRealtimeSessionRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是实时会话直播流ID</p>
        # @type ChannelId: String

        attr_accessor :ChannelId

        def initialize(channelid=nil)
          @ChannelId = channelid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
        end
      end

      # DescribeAvatarRealtimeSession返回参数结构体
      class DescribeAvatarRealtimeSessionResponse < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是实时会话直播流ID</p>
        # @type ChannelId: String
        # @param LiveId: <p>实时编辑会话ID</p>
        # @type LiveId: String
        # @param Status: <p>实时会话流的状态</p><p>枚举值：</p><ul><li>waiting： 等待中</li><li>on_live： 直播中</li><li>ending： 结束中</li><li>ended： 已结束</li><li>prepared： 准备中</li><li>not_exist： 不存在</li></ul>
        # @type Status: String
        # @param CallMode: <p>输出Mode</p>
        # @type CallMode: String
        # @param CreatedAt: <p>创建时间</p>
        # @type CreatedAt: String
        # @param StartTime: <p>开播时刻</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间，如果还没结束则该值为0</p>
        # @type EndTime: String
        # @param TraceId: <p>跟踪ID，用于查日志</p>
        # @type TraceId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ChannelId, :LiveId, :Status, :CallMode, :CreatedAt, :StartTime, :EndTime, :TraceId, :RequestId

        def initialize(channelid=nil, liveid=nil, status=nil, callmode=nil, createdat=nil, starttime=nil, endtime=nil, traceid=nil, requestid=nil)
          @ChannelId = channelid
          @LiveId = liveid
          @Status = status
          @CallMode = callmode
          @CreatedAt = createdat
          @StartTime = starttime
          @EndTime = endtime
          @TraceId = traceid
          @RequestId = requestid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @LiveId = params['LiveId']
          @Status = params['Status']
          @CallMode = params['CallMode']
          @CreatedAt = params['CreatedAt']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @TraceId = params['TraceId']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackupStreamList请求参数结构体
      class DescribeBackupStreamListRequest < TencentCloud::Common::AbstractModel
        # @param StreamName: 流名称，用于精确查询。
        # @type StreamName: String

        attr_accessor :StreamName

        def initialize(streamname=nil)
          @StreamName = streamname
        end

        def deserialize(params)
          @StreamName = params['StreamName']
        end
      end

      # DescribeBackupStreamList返回参数结构体
      class DescribeBackupStreamListResponse < TencentCloud::Common::AbstractModel
        # @param StreamInfoList: 主备流分组信息列表。
        # @type StreamInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :StreamInfoList, :RequestId

        def initialize(streaminfolist=nil, requestid=nil)
          @StreamInfoList = streaminfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['StreamInfoList'].nil?
            @StreamInfoList = []
            params['StreamInfoList'].each do |i|
              backupstreamgroupinfo_tmp = BackupStreamGroupInfo.new
              backupstreamgroupinfo_tmp.deserialize(i)
              @StreamInfoList << backupstreamgroupinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBillBandwidthAndFluxList请求参数结构体
      class DescribeBillBandwidthAndFluxListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间点，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见IOS日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # @type StartTime: String
        # @param EndTime: 结束时间点，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见IOS日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # 起始和结束时间跨度不支持超过31天。支持最近3年的数据查询
        # @type EndTime: String
        # @param PlayDomains: 直播播放域名，若不填，表示总体数据。
        # @type PlayDomains: Array
        # @param MainlandOrOversea: 可选值：Mainland：查询国内数据，Oversea：则查询国外数据，默认：查询国内+国外的数据。
        # @type MainlandOrOversea: String
        # @param Granularity: 数据粒度，支持如下粒度：
        # 5：5分钟粒度，（跨度不支持超过1天），
        # 60：1小时粒度（跨度不支持超过一个月），
        # 1440：天粒度（跨度不支持超过一个月）。
        # 默认值：5。
        # @type Granularity: Integer
        # @param ServiceName: 服务名称，可选值包括LVB(标准直播)，LEB(快直播)，不填则查LVB+LEB总值。
        # @type ServiceName: String
        # @param RegionNames: 大区，映射表如下：
        # China Mainland 中国大陆
        # Asia Pacific I 亚太一区
        # Asia Pacific II 亚太二区
        # Asia Pacific III 亚太三区
        # Europe 欧洲
        # North America 北美
        # South America 南美
        # Middle East 中东
        # Africa 非洲。
        # @type RegionNames: Array

        attr_accessor :StartTime, :EndTime, :PlayDomains, :MainlandOrOversea, :Granularity, :ServiceName, :RegionNames

        def initialize(starttime=nil, endtime=nil, playdomains=nil, mainlandoroversea=nil, granularity=nil, servicename=nil, regionnames=nil)
          @StartTime = starttime
          @EndTime = endtime
          @PlayDomains = playdomains
          @MainlandOrOversea = mainlandoroversea
          @Granularity = granularity
          @ServiceName = servicename
          @RegionNames = regionnames
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PlayDomains = params['PlayDomains']
          @MainlandOrOversea = params['MainlandOrOversea']
          @Granularity = params['Granularity']
          @ServiceName = params['ServiceName']
          @RegionNames = params['RegionNames']
        end
      end

      # DescribeBillBandwidthAndFluxList返回参数结构体
      class DescribeBillBandwidthAndFluxListResponse < TencentCloud::Common::AbstractModel
        # @param PeakBandwidthTime: 峰值带宽所在时间点，接口返回支持两种时间格式(与接口请求传递的时间格式一致)：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见IOS日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # @type PeakBandwidthTime: String
        # @param PeakBandwidth: 峰值带宽，单位是Mbps。
        # @type PeakBandwidth: Float
        # @param P95PeakBandwidthTime: 95峰值带宽所在时间点，接口返回支持两种时间格式(与接口请求传递的时间格式一致)：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见IOS日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # @type P95PeakBandwidthTime: String
        # @param P95PeakBandwidth: 95峰值带宽，单位是Mbps。
        # @type P95PeakBandwidth: Float
        # @param SumFlux: 总流量，单位是MB。
        # @type SumFlux: Float
        # @param DataInfoList: 明细数据信息。
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PeakBandwidthTime, :PeakBandwidth, :P95PeakBandwidthTime, :P95PeakBandwidth, :SumFlux, :DataInfoList, :RequestId

        def initialize(peakbandwidthtime=nil, peakbandwidth=nil, p95peakbandwidthtime=nil, p95peakbandwidth=nil, sumflux=nil, datainfolist=nil, requestid=nil)
          @PeakBandwidthTime = peakbandwidthtime
          @PeakBandwidth = peakbandwidth
          @P95PeakBandwidthTime = p95peakbandwidthtime
          @P95PeakBandwidth = p95peakbandwidth
          @SumFlux = sumflux
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          @PeakBandwidthTime = params['PeakBandwidthTime']
          @PeakBandwidth = params['PeakBandwidth']
          @P95PeakBandwidthTime = params['P95PeakBandwidthTime']
          @P95PeakBandwidth = params['P95PeakBandwidth']
          @SumFlux = params['SumFlux']
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              billdatainfo_tmp = BillDataInfo.new
              billdatainfo_tmp.deserialize(i)
              @DataInfoList << billdatainfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCallbackRecordsList请求参数结构体
      class DescribeCallbackRecordsListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间点，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # @type StartTime: String
        # @param EndTime: 结束时间点，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。

        # 查询的起始和结束时间跨度不支持超过1天。仅支持查询最近14天的数据。
        # @type EndTime: String
        # @param StreamName: 流名称，精确匹配。
        # @type StreamName: String
        # @param PageNum: 页码。
        # @type PageNum: Integer
        # @param PageSize: 每页条数。
        # @type PageSize: Integer
        # @param EventType: 事件类型。
        # 0: "断流",
        # 1: "推流",
        # 100: "录制"
        # 200: "截图回调"。
        # @type EventType: Integer
        # @param ResultCode: 回调结果。
        # 0为成功，其他为失败。
        # @type ResultCode: Integer

        attr_accessor :StartTime, :EndTime, :StreamName, :PageNum, :PageSize, :EventType, :ResultCode

        def initialize(starttime=nil, endtime=nil, streamname=nil, pagenum=nil, pagesize=nil, eventtype=nil, resultcode=nil)
          @StartTime = starttime
          @EndTime = endtime
          @StreamName = streamname
          @PageNum = pagenum
          @PageSize = pagesize
          @EventType = eventtype
          @ResultCode = resultcode
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @StreamName = params['StreamName']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @EventType = params['EventType']
          @ResultCode = params['ResultCode']
        end
      end

      # DescribeCallbackRecordsList返回参数结构体
      class DescribeCallbackRecordsListResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 回调事件列表。
        # @type DataInfoList: Array
        # @param PageNum: 页码。
        # @type PageNum: Integer
        # @param PageSize: 每页条数。
        # @type PageSize: Integer
        # @param TotalNum: 总条数。
        # @type TotalNum: Integer
        # @param TotalPage: 总页数。
        # @type TotalPage: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :PageNum, :PageSize, :TotalNum, :TotalPage, :RequestId

        def initialize(datainfolist=nil, pagenum=nil, pagesize=nil, totalnum=nil, totalpage=nil, requestid=nil)
          @DataInfoList = datainfolist
          @PageNum = pagenum
          @PageSize = pagesize
          @TotalNum = totalnum
          @TotalPage = totalpage
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              callbackeventinfo_tmp = CallbackEventInfo.new
              callbackeventinfo_tmp.deserialize(i)
              @DataInfoList << callbackeventinfo_tmp
            end
          end
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @TotalNum = params['TotalNum']
          @TotalPage = params['TotalPage']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCasterDisplayInfo请求参数结构体
      class DescribeCasterDisplayInfoRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID
        # @type CasterId: Integer

        attr_accessor :CasterId

        def initialize(casterid=nil)
          @CasterId = casterid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
        end
      end

      # DescribeCasterDisplayInfo返回参数结构体
      class DescribeCasterDisplayInfoResponse < TencentCloud::Common::AbstractModel
        # @param Status: 导播台状态
        # 0：停止状态，无预监，无主监
        # 1：无预监，有主监
        # 2：有预监，无主监
        # 3：有预监，有主监
        # @type Status: Integer
        # @param PvwDisplayInfo: 预监使用的展示参数。
        # @type PvwDisplayInfo: :class:`Tencentcloud::Live.v20180801.models.CasterDisplayInfo`
        # @param PgmDisplayInfo: 主监使用的展示参数。
        # @type PgmDisplayInfo: :class:`Tencentcloud::Live.v20180801.models.CasterDisplayInfo`
        # @param StartLiveTime: 启动直播的时间，值为unix时间戳。
        # @type StartLiveTime: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :PvwDisplayInfo, :PgmDisplayInfo, :StartLiveTime, :RequestId

        def initialize(status=nil, pvwdisplayinfo=nil, pgmdisplayinfo=nil, startlivetime=nil, requestid=nil)
          @Status = status
          @PvwDisplayInfo = pvwdisplayinfo
          @PgmDisplayInfo = pgmdisplayinfo
          @StartLiveTime = startlivetime
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          unless params['PvwDisplayInfo'].nil?
            @PvwDisplayInfo = CasterDisplayInfo.new
            @PvwDisplayInfo.deserialize(params['PvwDisplayInfo'])
          end
          unless params['PgmDisplayInfo'].nil?
            @PgmDisplayInfo = CasterDisplayInfo.new
            @PgmDisplayInfo.deserialize(params['PgmDisplayInfo'])
          end
          @StartLiveTime = params['StartLiveTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCasterEmergencyStatus请求参数结构体
      class DescribeCasterEmergencyStatusRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer

        attr_accessor :CasterId

        def initialize(casterid=nil)
          @CasterId = casterid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
        end
      end

      # DescribeCasterEmergencyStatus返回参数结构体
      class DescribeCasterEmergencyStatusResponse < TencentCloud::Common::AbstractModel
        # @param EmergencyStatus: 备播状态，范围[0,1,2]
        # 0. 正常直播状态
        # 1. 备播状态
        # 2. 备播切换正常直播中，在配置了延播时长时出现
        # @type EmergencyStatus: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EmergencyStatus, :RequestId

        def initialize(emergencystatus=nil, requestid=nil)
          @EmergencyStatus = emergencystatus
          @RequestId = requestid
        end

        def deserialize(params)
          @EmergencyStatus = params['EmergencyStatus']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCasterInputInfos请求参数结构体
      class DescribeCasterInputInfosRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID
        # @type CasterId: Integer

        attr_accessor :CasterId

        def initialize(casterid=nil)
          @CasterId = casterid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
        end
      end

      # DescribeCasterInputInfos返回参数结构体
      class DescribeCasterInputInfosResponse < TencentCloud::Common::AbstractModel
        # @param InputInfos: 导播台输入源信息列表。
        # @type InputInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InputInfos, :RequestId

        def initialize(inputinfos=nil, requestid=nil)
          @InputInfos = inputinfos
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InputInfos'].nil?
            @InputInfos = []
            params['InputInfos'].each do |i|
              casterinputinfo_tmp = CasterInputInfo.new
              casterinputinfo_tmp.deserialize(i)
              @InputInfos << casterinputinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCasterLayoutInfos请求参数结构体
      class DescribeCasterLayoutInfosRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer

        attr_accessor :CasterId

        def initialize(casterid=nil)
          @CasterId = casterid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
        end
      end

      # DescribeCasterLayoutInfos返回参数结构体
      class DescribeCasterLayoutInfosResponse < TencentCloud::Common::AbstractModel
        # @param LayoutInfos: 导播台的布局列表。
        # @type LayoutInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LayoutInfos, :RequestId

        def initialize(layoutinfos=nil, requestid=nil)
          @LayoutInfos = layoutinfos
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['LayoutInfos'].nil?
            @LayoutInfos = []
            params['LayoutInfos'].each do |i|
              casterlayoutinfo_tmp = CasterLayoutInfo.new
              casterlayoutinfo_tmp.deserialize(i)
              @LayoutInfos << casterlayoutinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCasterList请求参数结构体
      class DescribeCasterListRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeCasterList返回参数结构体
      class DescribeCasterListResponse < TencentCloud::Common::AbstractModel
        # @param CasterList: 用户对应的导播台简要信息列表
        # @type CasterList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CasterList, :RequestId

        def initialize(casterlist=nil, requestid=nil)
          @CasterList = casterlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CasterList'].nil?
            @CasterList = []
            params['CasterList'].each do |i|
              casterbriefinfo_tmp = CasterBriefInfo.new
              casterbriefinfo_tmp.deserialize(i)
              @CasterList << casterbriefinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCasterMarkPicInfos请求参数结构体
      class DescribeCasterMarkPicInfosRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer

        attr_accessor :CasterId

        def initialize(casterid=nil)
          @CasterId = casterid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
        end
      end

      # DescribeCasterMarkPicInfos返回参数结构体
      class DescribeCasterMarkPicInfosResponse < TencentCloud::Common::AbstractModel
        # @param MarkPicInfos: 导播台的水印信息列表。
        # @type MarkPicInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MarkPicInfos, :RequestId

        def initialize(markpicinfos=nil, requestid=nil)
          @MarkPicInfos = markpicinfos
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MarkPicInfos'].nil?
            @MarkPicInfos = []
            params['MarkPicInfos'].each do |i|
              castermarkpicinfo_tmp = CasterMarkPicInfo.new
              castermarkpicinfo_tmp.deserialize(i)
              @MarkPicInfos << castermarkpicinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCasterMarkWordInfos请求参数结构体
      class DescribeCasterMarkWordInfosRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer

        attr_accessor :CasterId

        def initialize(casterid=nil)
          @CasterId = casterid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
        end
      end

      # DescribeCasterMarkWordInfos返回参数结构体
      class DescribeCasterMarkWordInfosResponse < TencentCloud::Common::AbstractModel
        # @param MarkWordInfos: 导播台的文本信息列表。
        # @type MarkWordInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MarkWordInfos, :RequestId

        def initialize(markwordinfos=nil, requestid=nil)
          @MarkWordInfos = markwordinfos
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MarkWordInfos'].nil?
            @MarkWordInfos = []
            params['MarkWordInfos'].each do |i|
              castermarkwordinfo_tmp = CasterMarkWordInfo.new
              castermarkwordinfo_tmp.deserialize(i)
              @MarkWordInfos << castermarkwordinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCasterOutputInfos请求参数结构体
      class DescribeCasterOutputInfosRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer

        attr_accessor :CasterId

        def initialize(casterid=nil)
          @CasterId = casterid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
        end
      end

      # DescribeCasterOutputInfos返回参数结构体
      class DescribeCasterOutputInfosResponse < TencentCloud::Common::AbstractModel
        # @param OutputInfos: 导播台的推流信息列表。
        # @type OutputInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :OutputInfos, :RequestId

        def initialize(outputinfos=nil, requestid=nil)
          @OutputInfos = outputinfos
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['OutputInfos'].nil?
            @OutputInfos = []
            params['OutputInfos'].each do |i|
              casteroutputinfo_tmp = CasterOutputInfo.new
              casteroutputinfo_tmp.deserialize(i)
              @OutputInfos << casteroutputinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCasterPlayUrl请求参数结构体
      class DescribeCasterPlayUrlRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID
        # @type CasterId: Integer
        # @param PlayUrlType: 请求播放url的类型。
        # 取值范围[1，2，3]
        # 1：获取输入源的播放url
        # 2：获取pvw的播放url
        # 3：获取pgm的播放url
        # @type PlayUrlType: Integer
        # @param PlayUrlIndex: 仅在PlayUrlType为1时生效，此时该参数表示请求的输入源Index。
        # 注：对应的输入源必须存在。
        # @type PlayUrlIndex: Integer

        attr_accessor :CasterId, :PlayUrlType, :PlayUrlIndex

        def initialize(casterid=nil, playurltype=nil, playurlindex=nil)
          @CasterId = casterid
          @PlayUrlType = playurltype
          @PlayUrlIndex = playurlindex
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          @PlayUrlType = params['PlayUrlType']
          @PlayUrlIndex = params['PlayUrlIndex']
        end
      end

      # DescribeCasterPlayUrl返回参数结构体
      class DescribeCasterPlayUrlResponse < TencentCloud::Common::AbstractModel
        # @param PlayUrl: 播放url。
        # 当导播台不存在预监或主监时，若请求预监或主监的播放地址，该字段为空。
        # @type PlayUrl: String
        # @param WebRTCPlayUrl: webrtc协议播放地址。
        # 当导播台不存在预监或主监时，若请求预监或主监的webrtc播放地址，该字段为空。
        # 注：webrtc协议播放地址需配合腾讯云快直播播放sdk方可使用。
        # @type WebRTCPlayUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PlayUrl, :WebRTCPlayUrl, :RequestId

        def initialize(playurl=nil, webrtcplayurl=nil, requestid=nil)
          @PlayUrl = playurl
          @WebRTCPlayUrl = webrtcplayurl
          @RequestId = requestid
        end

        def deserialize(params)
          @PlayUrl = params['PlayUrl']
          @WebRTCPlayUrl = params['WebRTCPlayUrl']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCaster请求参数结构体
      class DescribeCasterRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 需查询的导播台ID
        # @type CasterId: Integer

        attr_accessor :CasterId

        def initialize(casterid=nil)
          @CasterId = casterid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
        end
      end

      # DescribeCaster返回参数结构体
      class DescribeCasterResponse < TencentCloud::Common::AbstractModel
        # @param CasterInfo: 导播台信息
        # @type CasterInfo: :class:`Tencentcloud::Live.v20180801.models.CasterInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CasterInfo, :RequestId

        def initialize(casterinfo=nil, requestid=nil)
          @CasterInfo = casterinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CasterInfo'].nil?
            @CasterInfo = CasterInfo.new
            @CasterInfo.deserialize(params['CasterInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCasterTransitionTypes请求参数结构体
      class DescribeCasterTransitionTypesRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID
        # @type CasterId: Integer

        attr_accessor :CasterId

        def initialize(casterid=nil)
          @CasterId = casterid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
        end
      end

      # DescribeCasterTransitionTypes返回参数结构体
      class DescribeCasterTransitionTypesResponse < TencentCloud::Common::AbstractModel
        # @param TransitionTypes: 转场信息列表
        # @type TransitionTypes: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TransitionTypes, :RequestId

        def initialize(transitiontypes=nil, requestid=nil)
          @TransitionTypes = transitiontypes
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TransitionTypes'].nil?
            @TransitionTypes = []
            params['TransitionTypes'].each do |i|
              transitiontypeinfo_tmp = TransitionTypeInfo.new
              transitiontypeinfo_tmp.deserialize(i)
              @TransitionTypes << transitiontypeinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCasterUserStatus请求参数结构体
      class DescribeCasterUserStatusRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeCasterUserStatus返回参数结构体
      class DescribeCasterUserStatusResponse < TencentCloud::Common::AbstractModel
        # @param UserStatus: 0: 未开通导播台
        # 1:开通了导播台，且处于正常状态
        # 2:开通了导播台，但处于欠费状态
        # 3:开通了导播台，但处于封禁状态
        # @type UserStatus: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :UserStatus, :RequestId

        def initialize(userstatus=nil, requestid=nil)
          @UserStatus = userstatus
          @RequestId = requestid
        end

        def deserialize(params)
          @UserStatus = params['UserStatus']
          @RequestId = params['RequestId']
        end
      end

      # DescribeConcurrentRecordStreamNum请求参数结构体
      class DescribeConcurrentRecordStreamNumRequest < TencentCloud::Common::AbstractModel
        # @param LiveType: 直播类型，SlowLive：慢直播。
        # NormalLive：普通直播。
        # @type LiveType: String
        # @param StartTime: 起始时间点，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见IOS日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # 可以查询最近180天的数据。
        # @type StartTime: String
        # @param EndTime: 结束时间点，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见IOS日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # 时间跨度最大支持31天。
        # @type EndTime: String
        # @param MainlandOrOversea: 如果为空，查询所有地区数据；如果为“Mainland”，查询国内数据；如果为“Oversea”，则查询国外数据。
        # @type MainlandOrOversea: String
        # @param PushDomains: 推流域名列表，不填表示总体数据。
        # @type PushDomains: Array

        attr_accessor :LiveType, :StartTime, :EndTime, :MainlandOrOversea, :PushDomains

        def initialize(livetype=nil, starttime=nil, endtime=nil, mainlandoroversea=nil, pushdomains=nil)
          @LiveType = livetype
          @StartTime = starttime
          @EndTime = endtime
          @MainlandOrOversea = mainlandoroversea
          @PushDomains = pushdomains
        end

        def deserialize(params)
          @LiveType = params['LiveType']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @MainlandOrOversea = params['MainlandOrOversea']
          @PushDomains = params['PushDomains']
        end
      end

      # DescribeConcurrentRecordStreamNum返回参数结构体
      class DescribeConcurrentRecordStreamNumResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 统计信息列表。
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :RequestId

        def initialize(datainfolist=nil, requestid=nil)
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              concurrentrecordstreamnum_tmp = ConcurrentRecordStreamNum.new
              concurrentrecordstreamnum_tmp.deserialize(i)
              @DataInfoList << concurrentrecordstreamnum_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCustomDictTemplate请求参数结构体
      class DescribeCustomDictTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 ID 。</p>
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DescribeCustomDictTemplate返回参数结构体
      class DescribeCustomDictTemplateResponse < TencentCloud::Common::AbstractModel
        # @param CustomDictTemplate: <p>字幕模板。</p>
        # @type CustomDictTemplate: :class:`Tencentcloud::Live.v20180801.models.HotWordsTemplate`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CustomDictTemplate, :RequestId

        def initialize(customdicttemplate=nil, requestid=nil)
          @CustomDictTemplate = customdicttemplate
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CustomDictTemplate'].nil?
            @CustomDictTemplate = HotWordsTemplate.new
            @CustomDictTemplate.deserialize(params['CustomDictTemplate'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCustomDictTemplates请求参数结构体
      class DescribeCustomDictTemplatesRequest < TencentCloud::Common::AbstractModel
        # @param PageNum: <p>页码。</p>
        # @type PageNum: Integer
        # @param PageSize: <p>某页大小。</p>
        # @type PageSize: Integer

        attr_accessor :PageNum, :PageSize

        def initialize(pagenum=nil, pagesize=nil)
          @PageNum = pagenum
          @PageSize = pagesize
        end

        def deserialize(params)
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
        end
      end

      # DescribeCustomDictTemplates返回参数结构体
      class DescribeCustomDictTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param CustomDictTemplates: <p>字幕模板列表。</p>
        # @type CustomDictTemplates: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CustomDictTemplates, :RequestId

        def initialize(customdicttemplates=nil, requestid=nil)
          @CustomDictTemplates = customdicttemplates
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CustomDictTemplates'].nil?
            @CustomDictTemplates = []
            params['CustomDictTemplates'].each do |i|
              hotwordstemplate_tmp = HotWordsTemplate.new
              hotwordstemplate_tmp.deserialize(i)
              @CustomDictTemplates << hotwordstemplate_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeliverBandwidthList请求参数结构体
      class DescribeDeliverBandwidthListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间点，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见IOS日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # @type StartTime: String
        # @param EndTime: 结束时间点，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见IOS日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # 支持最近三个月的数据查询，时间跨度最大是1个月。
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

      # DescribeDeliverBandwidthList返回参数结构体
      class DescribeDeliverBandwidthListResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 转推计费带宽数据
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :RequestId

        def initialize(datainfolist=nil, requestid=nil)
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              bandwidthinfo_tmp = BandwidthInfo.new
              bandwidthinfo_tmp.deserialize(i)
              @DataInfoList << bandwidthinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeliverLogDownList请求参数结构体
      class DescribeDeliverLogDownListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>开始时间。UTC 格式，例如：2022-02-09T12:36:42Z。<br>注意：</p><ol><li>北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 <a href="https://cloud.tencent.com/document/product/266/11732#I">ISO 日期格式说明</a>。</li></ol>
        # @type StartTime: String
        # @param EndTime: <p>结束时间。UTC 格式，例如：2022-02-09T12:36:42Z。<br>注意：</p><ol><li>结束时间 - 开始时间 &lt;=7天。</li><li>北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 <a href="https://cloud.tencent.com/document/product/266/11732#I">ISO 日期格式说明</a>。</li></ol>
        # @type EndTime: String
        # @param DeliverDomains: <p>域名列表。</p>
        # @type DeliverDomains: Array

        attr_accessor :StartTime, :EndTime, :DeliverDomains

        def initialize(starttime=nil, endtime=nil, deliverdomains=nil)
          @StartTime = starttime
          @EndTime = endtime
          @DeliverDomains = deliverdomains
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @DeliverDomains = params['DeliverDomains']
        end
      end

      # DescribeDeliverLogDownList返回参数结构体
      class DescribeDeliverLogDownListResponse < TencentCloud::Common::AbstractModel
        # @param LogInfoList: <p>日志信息列表。</p>
        # @type LogInfoList: Array
        # @param TotalNum: <p>总条数。</p>
        # @type TotalNum: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LogInfoList, :TotalNum, :RequestId

        def initialize(loginfolist=nil, totalnum=nil, requestid=nil)
          @LogInfoList = loginfolist
          @TotalNum = totalnum
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['LogInfoList'].nil?
            @LogInfoList = []
            params['LogInfoList'].each do |i|
              pushloginfo_tmp = PushLogInfo.new
              pushloginfo_tmp.deserialize(i)
              @LogInfoList << pushloginfo_tmp
            end
          end
          @TotalNum = params['TotalNum']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDomainBlackWhiteIpList请求参数结构体
      class DescribeDomainBlackWhiteIpListRequest < TencentCloud::Common::AbstractModel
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

      # DescribeDomainBlackWhiteIpList返回参数结构体
      class DescribeDomainBlackWhiteIpListResponse < TencentCloud::Common::AbstractModel
        # @param Type: 黑白名单标识。
        # 1: 白名单。
        # 2: 黑名单。
        # @type Type: Integer
        # @param Ips: ip、ip段，逗号分隔。为空标识未配置。
        # @type Ips: String
        # @param Action: 调度状态：
        # open 表示打开。
        # stop 表示关闭。
        # @type Action: String
        # @param Status: 配置状态：
        # on 表示开启状态。
        # opening 表示正在开启。
        # stopping 表示正在关闭。
        # off 表示关闭状态。
        # @type Status: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Type, :Ips, :Action, :Status, :RequestId

        def initialize(type=nil, ips=nil, action=nil, status=nil, requestid=nil)
          @Type = type
          @Ips = ips
          @Action = action
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @Type = params['Type']
          @Ips = params['Ips']
          @Action = params['Action']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # DescribeGroupProIspPlayInfoList请求参数结构体
      class DescribeGroupProIspPlayInfoListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # @type StartTime: String
        # @param EndTime: 结束时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # 时间跨度在（0,3小时]，支持最近1个月数据查询。
        # @type EndTime: String
        # @param PlayDomains: 播放域名，默认为不填，表示求总体数据。
        # @type PlayDomains: Array
        # @param ProvinceNames: 省份列表，默认不填，则返回各省份的数据。
        # @type ProvinceNames: Array
        # @param IspNames: 运营商列表，默认不填，则返回整个运营商的数据。
        # @type IspNames: Array
        # @param MainlandOrOversea: 国内还是国外，如果为空，查询所有地区数据；如果为“Mainland”，查询国内数据；如果为“Oversea”，则查询国外数据。
        # @type MainlandOrOversea: String

        attr_accessor :StartTime, :EndTime, :PlayDomains, :ProvinceNames, :IspNames, :MainlandOrOversea

        def initialize(starttime=nil, endtime=nil, playdomains=nil, provincenames=nil, ispnames=nil, mainlandoroversea=nil)
          @StartTime = starttime
          @EndTime = endtime
          @PlayDomains = playdomains
          @ProvinceNames = provincenames
          @IspNames = ispnames
          @MainlandOrOversea = mainlandoroversea
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PlayDomains = params['PlayDomains']
          @ProvinceNames = params['ProvinceNames']
          @IspNames = params['IspNames']
          @MainlandOrOversea = params['MainlandOrOversea']
        end
      end

      # DescribeGroupProIspPlayInfoList返回参数结构体
      class DescribeGroupProIspPlayInfoListResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 数据内容。
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :RequestId

        def initialize(datainfolist=nil, requestid=nil)
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              groupproispdatainfo_tmp = GroupProIspDataInfo.new
              groupproispdatainfo_tmp.deserialize(i)
              @DataInfoList << groupproispdatainfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeHttpStatusInfoList请求参数结构体
      class DescribeHttpStatusInfoListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # @type StartTime: String
        # @param EndTime: 结束时间，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # @type EndTime: String
        # @param PlayDomains: 播放域名列表。
        # @type PlayDomains: Array

        attr_accessor :StartTime, :EndTime, :PlayDomains

        def initialize(starttime=nil, endtime=nil, playdomains=nil)
          @StartTime = starttime
          @EndTime = endtime
          @PlayDomains = playdomains
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PlayDomains = params['PlayDomains']
        end
      end

      # DescribeHttpStatusInfoList返回参数结构体
      class DescribeHttpStatusInfoListResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 播放状态码列表。
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :RequestId

        def initialize(datainfolist=nil, requestid=nil)
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              httpstatusdata_tmp = HttpStatusData.new
              httpstatusdata_tmp.deserialize(i)
              @DataInfoList << httpstatusdata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveAvatarBackgroundList请求参数结构体
      class DescribeLiveAvatarBackgroundListRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLiveAvatarBackgroundList返回参数结构体
      class DescribeLiveAvatarBackgroundListResponse < TencentCloud::Common::AbstractModel
        # @param InfoList: 数字人背景图片信息列表。
        # @type InfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InfoList, :RequestId

        def initialize(infolist=nil, requestid=nil)
          @InfoList = infolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InfoList'].nil?
            @InfoList = []
            params['InfoList'].each do |i|
              avatarbackgroundinfo_tmp = AvatarBackgroundInfo.new
              avatarbackgroundinfo_tmp.deserialize(i)
              @InfoList << avatarbackgroundinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveAvatarCloneFigureList请求参数结构体
      class DescribeLiveAvatarCloneFigureListRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>待查询的克隆形象的TaskId</p>
        # @type TaskId: String
        # @param Status: <p>根据状态查询克隆形象</p><p>枚举值：</p><ul><li>SUBMITTING： 已受理</li><li>CHECKING： 检查中</li><li>QUEUE： 排队中</li><li>MAKING： 训练中</li><li>CONFIRMING： 效果确认</li><li>SUCCESS： 成功</li><li>FAIL： 失败</li></ul>
        # @type Status: String
        # @param Limit: <p>期望返回克隆形象的个数（最多20个）</p>
        # @type Limit: String
        # @param Offset: <p>期望返回克隆形象的起始偏移位置（默认为0）</p>
        # @type Offset: String

        attr_accessor :TaskId, :Status, :Limit, :Offset

        def initialize(taskid=nil, status=nil, limit=nil, offset=nil)
          @TaskId = taskid
          @Status = status
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Status = params['Status']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeLiveAvatarCloneFigureList返回参数结构体
      class DescribeLiveAvatarCloneFigureListResponse < TencentCloud::Common::AbstractModel
        # @param CloneFigureList: <p>克隆形象列表</p>
        # @type CloneFigureList: Array
        # @param TotalCount: <p>克隆形象总个数</p><p>单位：个</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CloneFigureList, :TotalCount, :RequestId

        def initialize(clonefigurelist=nil, totalcount=nil, requestid=nil)
          @CloneFigureList = clonefigurelist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CloneFigureList'].nil?
            @CloneFigureList = []
            params['CloneFigureList'].each do |i|
              liveavatarclonefigureinfo_tmp = LiveAvatarCloneFigureInfo.new
              liveavatarclonefigureinfo_tmp.deserialize(i)
              @CloneFigureList << liveavatarclonefigureinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveAvatarImageList请求参数结构体
      class DescribeLiveAvatarImageListRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLiveAvatarImageList返回参数结构体
      class DescribeLiveAvatarImageListResponse < TencentCloud::Common::AbstractModel
        # @param ImageInfoList: 数字人形象信息列表。
        # @type ImageInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ImageInfoList, :RequestId

        def initialize(imageinfolist=nil, requestid=nil)
          @ImageInfoList = imageinfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ImageInfoList'].nil?
            @ImageInfoList = []
            params['ImageInfoList'].each do |i|
              avataranchorinfo_tmp = AvatarAnchorInfo.new
              avataranchorinfo_tmp.deserialize(i)
              @ImageInfoList << avataranchorinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveAvatarRooms请求参数结构体
      class DescribeLiveAvatarRoomsRequest < TencentCloud::Common::AbstractModel
        # @param RoomId: 数字人直播间 ID。
        # @type RoomId: String
        # @param Name: 数字人直播间名称。
        # @type Name: String
        # @param PageIndex: 分页查询的页数。
        # @type PageIndex: Integer
        # @param PageSize: 分页查询的每页个数。
        # @type PageSize: Integer

        attr_accessor :RoomId, :Name, :PageIndex, :PageSize

        def initialize(roomid=nil, name=nil, pageindex=nil, pagesize=nil)
          @RoomId = roomid
          @Name = name
          @PageIndex = pageindex
          @PageSize = pagesize
        end

        def deserialize(params)
          @RoomId = params['RoomId']
          @Name = params['Name']
          @PageIndex = params['PageIndex']
          @PageSize = params['PageSize']
        end
      end

      # DescribeLiveAvatarRooms返回参数结构体
      class DescribeLiveAvatarRoomsResponse < TencentCloud::Common::AbstractModel
        # @param InfoList: 数字人直播间信息列表。
        # @type InfoList: Array
        # @param LimitCreateNum: 限制可创建的数字人直播间总数。
        # @type LimitCreateNum: Integer
        # @param TotalNum: 当前数字人直播间总个数。
        # @type TotalNum: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InfoList, :LimitCreateNum, :TotalNum, :RequestId

        def initialize(infolist=nil, limitcreatenum=nil, totalnum=nil, requestid=nil)
          @InfoList = infolist
          @LimitCreateNum = limitcreatenum
          @TotalNum = totalnum
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InfoList'].nil?
            @InfoList = []
            params['InfoList'].each do |i|
              avatarroominfo_tmp = AvatarRoomInfo.new
              avatarroominfo_tmp.deserialize(i)
              @InfoList << avatarroominfo_tmp
            end
          end
          @LimitCreateNum = params['LimitCreateNum']
          @TotalNum = params['TotalNum']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveAvatarScripts请求参数结构体
      class DescribeLiveAvatarScriptsRequest < TencentCloud::Common::AbstractModel
        # @param RoomId: <p>数字人直播间 ID。</p>
        # @type RoomId: String
        # @param ScriptId: <p>数字人直播间话术 ID。</p>
        # @type ScriptId: String
        # @param PageIndex: <p>分页查询的页数。</p>
        # @type PageIndex: Integer
        # @param PageSize: <p>分页查询的每页个数。</p>
        # @type PageSize: Integer
        # @param ProductId: <p>数字人该话术所属的产品 ID。</p>
        # @type ProductId: String

        attr_accessor :RoomId, :ScriptId, :PageIndex, :PageSize, :ProductId

        def initialize(roomid=nil, scriptid=nil, pageindex=nil, pagesize=nil, productid=nil)
          @RoomId = roomid
          @ScriptId = scriptid
          @PageIndex = pageindex
          @PageSize = pagesize
          @ProductId = productid
        end

        def deserialize(params)
          @RoomId = params['RoomId']
          @ScriptId = params['ScriptId']
          @PageIndex = params['PageIndex']
          @PageSize = params['PageSize']
          @ProductId = params['ProductId']
        end
      end

      # DescribeLiveAvatarScripts返回参数结构体
      class DescribeLiveAvatarScriptsResponse < TencentCloud::Common::AbstractModel
        # @param InfoList: <p>数字人直播间话术信息列表。</p>
        # @type InfoList: Array
        # @param LimitCreateNum: <p>限制可创建的数字人直播间话术总条数。</p>
        # @type LimitCreateNum: Integer
        # @param TotalNum: <p>当前数字人直播间话术总条数。</p>
        # @type TotalNum: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InfoList, :LimitCreateNum, :TotalNum, :RequestId

        def initialize(infolist=nil, limitcreatenum=nil, totalnum=nil, requestid=nil)
          @InfoList = infolist
          @LimitCreateNum = limitcreatenum
          @TotalNum = totalnum
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InfoList'].nil?
            @InfoList = []
            params['InfoList'].each do |i|
              avatarscriptinfo_tmp = AvatarScriptInfo.new
              avatarscriptinfo_tmp.deserialize(i)
              @InfoList << avatarscriptinfo_tmp
            end
          end
          @LimitCreateNum = params['LimitCreateNum']
          @TotalNum = params['TotalNum']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveAvatarTemporaryScriptList请求参数结构体
      class DescribeLiveAvatarTemporaryScriptListRequest < TencentCloud::Common::AbstractModel
        # @param RoomId: 数字人直播间 ID。
        # @type RoomId: String

        attr_accessor :RoomId

        def initialize(roomid=nil)
          @RoomId = roomid
        end

        def deserialize(params)
          @RoomId = params['RoomId']
        end
      end

      # DescribeLiveAvatarTemporaryScriptList返回参数结构体
      class DescribeLiveAvatarTemporaryScriptListResponse < TencentCloud::Common::AbstractModel
        # @param InfoList: 临时话术列表。
        # @type InfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InfoList, :RequestId

        def initialize(infolist=nil, requestid=nil)
          @InfoList = infolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InfoList'].nil?
            @InfoList = []
            params['InfoList'].each do |i|
              avatartemporaryscriptinfo_tmp = AvatarTemporaryScriptInfo.new
              avatartemporaryscriptinfo_tmp.deserialize(i)
              @InfoList << avatartemporaryscriptinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveAvatarTimbreList请求参数结构体
      class DescribeLiveAvatarTimbreListRequest < TencentCloud::Common::AbstractModel
        # @param TimbreGender: 过滤音色性别。默认不过滤。
        # male - 男性，
        # female -女性。
        # @type TimbreGender: String

        attr_accessor :TimbreGender

        def initialize(timbregender=nil)
          @TimbreGender = timbregender
        end

        def deserialize(params)
          @TimbreGender = params['TimbreGender']
        end
      end

      # DescribeLiveAvatarTimbreList返回参数结构体
      class DescribeLiveAvatarTimbreListResponse < TencentCloud::Common::AbstractModel
        # @param TimbreList: 数字人声音信息列表。
        # @type TimbreList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TimbreList, :RequestId

        def initialize(timbrelist=nil, requestid=nil)
          @TimbreList = timbrelist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TimbreList'].nil?
            @TimbreList = []
            params['TimbreList'].each do |i|
              avatartimbrelist_tmp = AvatarTimbreList.new
              avatartimbrelist_tmp.deserialize(i)
              @TimbreList << avatartimbrelist_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveCallbackRules请求参数结构体
      class DescribeLiveCallbackRulesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLiveCallbackRules返回参数结构体
      class DescribeLiveCallbackRulesResponse < TencentCloud::Common::AbstractModel
        # @param Rules: 规则信息列表。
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
              callbackruleinfo_tmp = CallBackRuleInfo.new
              callbackruleinfo_tmp.deserialize(i)
              @Rules << callbackruleinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveCallbackTemplate请求参数结构体
      class DescribeLiveCallbackTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板 ID。
        # 1. 在创建回调模板接口 [CreateLiveCallbackTemplate](/document/product/267/32637) 调用的返回值中获取模板 ID。
        # 2. 可以从接口 [DescribeLiveCallbackTemplates](/document/product/267/32632) 查询已经创建的过的模板列表。
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DescribeLiveCallbackTemplate返回参数结构体
      class DescribeLiveCallbackTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Template: 回调模板信息。
        # @type Template: :class:`Tencentcloud::Live.v20180801.models.CallBackTemplateInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Template, :RequestId

        def initialize(template=nil, requestid=nil)
          @Template = template
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Template'].nil?
            @Template = CallBackTemplateInfo.new
            @Template.deserialize(params['Template'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveCallbackTemplates请求参数结构体
      class DescribeLiveCallbackTemplatesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLiveCallbackTemplates返回参数结构体
      class DescribeLiveCallbackTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param Templates: 模板信息列表。
        # @type Templates: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Templates, :RequestId

        def initialize(templates=nil, requestid=nil)
          @Templates = templates
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Templates'].nil?
            @Templates = []
            params['Templates'].each do |i|
              callbacktemplateinfo_tmp = CallBackTemplateInfo.new
              callbacktemplateinfo_tmp.deserialize(i)
              @Templates << callbacktemplateinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveCert请求参数结构体
      class DescribeLiveCertRequest < TencentCloud::Common::AbstractModel
        # @param CertId: DescribeLiveCerts接口获取到的证书Id。
        # @type CertId: Integer

        attr_accessor :CertId

        def initialize(certid=nil)
          @CertId = certid
        end

        def deserialize(params)
          @CertId = params['CertId']
        end
      end

      # DescribeLiveCert返回参数结构体
      class DescribeLiveCertResponse < TencentCloud::Common::AbstractModel
        # @param CertInfo: 证书信息。
        # @type CertInfo: :class:`Tencentcloud::Live.v20180801.models.CertInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CertInfo, :RequestId

        def initialize(certinfo=nil, requestid=nil)
          @CertInfo = certinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CertInfo'].nil?
            @CertInfo = CertInfo.new
            @CertInfo.deserialize(params['CertInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveCerts请求参数结构体
      class DescribeLiveCertsRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLiveCerts返回参数结构体
      class DescribeLiveCertsResponse < TencentCloud::Common::AbstractModel
        # @param CertInfoSet: 证书信息列表。
        # @type CertInfoSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CertInfoSet, :RequestId

        def initialize(certinfoset=nil, requestid=nil)
          @CertInfoSet = certinfoset
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CertInfoSet'].nil?
            @CertInfoSet = []
            params['CertInfoSet'].each do |i|
              certinfo_tmp = CertInfo.new
              certinfo_tmp.deserialize(i)
              @CertInfoSet << certinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveCloudEffectConfig请求参数结构体
      class DescribeLiveCloudEffectConfigRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLiveCloudEffectConfig返回参数结构体
      class DescribeLiveCloudEffectConfigResponse < TencentCloud::Common::AbstractModel
        # @param EffectTemplateList: <p>模板生礼物的模板信息列表。</p>
        # @type EffectTemplateList: Array
        # @param PunishmentEffectTemplateList: <p>惩罚特效模板信息列表。</p>
        # @type PunishmentEffectTemplateList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EffectTemplateList, :PunishmentEffectTemplateList, :RequestId

        def initialize(effecttemplatelist=nil, punishmenteffecttemplatelist=nil, requestid=nil)
          @EffectTemplateList = effecttemplatelist
          @PunishmentEffectTemplateList = punishmenteffecttemplatelist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['EffectTemplateList'].nil?
            @EffectTemplateList = []
            params['EffectTemplateList'].each do |i|
              cloudeffecttemplateinfo_tmp = CloudEffectTemplateInfo.new
              cloudeffecttemplateinfo_tmp.deserialize(i)
              @EffectTemplateList << cloudeffecttemplateinfo_tmp
            end
          end
          unless params['PunishmentEffectTemplateList'].nil?
            @PunishmentEffectTemplateList = []
            params['PunishmentEffectTemplateList'].each do |i|
              cloudeffecttemplateinfo_tmp = CloudEffectTemplateInfo.new
              cloudeffecttemplateinfo_tmp.deserialize(i)
              @PunishmentEffectTemplateList << cloudeffecttemplateinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveCloudEffectList请求参数结构体
      class DescribeLiveCloudEffectListRequest < TencentCloud::Common::AbstractModel
        # @param Id: 云端特效ID。
        # @type Id: String
        # @param Prompt: 云端特效描述词。由用户原始输入的描述词。
        # @type Prompt: String
        # @param Flag: 云端特效标签。对云端特效进行分类标签，可用于分类搜索。
        # @type Flag: String
        # @param Type: 云端特效类型, 默认不填，返回全部。PGC: 特效库中的特效；AICG : AI生成的特效；UGC：用户自定义上传的特效；
        # @type Type: String

        attr_accessor :Id, :Prompt, :Flag, :Type

        def initialize(id=nil, prompt=nil, flag=nil, type=nil)
          @Id = id
          @Prompt = prompt
          @Flag = flag
          @Type = type
        end

        def deserialize(params)
          @Id = params['Id']
          @Prompt = params['Prompt']
          @Flag = params['Flag']
          @Type = params['Type']
        end
      end

      # DescribeLiveCloudEffectList返回参数结构体
      class DescribeLiveCloudEffectListResponse < TencentCloud::Common::AbstractModel
        # @param InfoList: 云端特效信息列表。
        # @type InfoList: Array
        # @param EnableCreateNum: 允许创建的云端特效个数。
        # @type EnableCreateNum: Integer
        # @param TotalNum: 当前已有的特效总个数。
        # @type TotalNum: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InfoList, :EnableCreateNum, :TotalNum, :RequestId

        def initialize(infolist=nil, enablecreatenum=nil, totalnum=nil, requestid=nil)
          @InfoList = infolist
          @EnableCreateNum = enablecreatenum
          @TotalNum = totalnum
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InfoList'].nil?
            @InfoList = []
            params['InfoList'].each do |i|
              cloudeffectinfo_tmp = CloudEffectInfo.new
              cloudeffectinfo_tmp.deserialize(i)
              @InfoList << cloudeffectinfo_tmp
            end
          end
          @EnableCreateNum = params['EnableCreateNum']
          @TotalNum = params['TotalNum']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveDelayInfoList请求参数结构体
      class DescribeLiveDelayInfoListRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLiveDelayInfoList返回参数结构体
      class DescribeLiveDelayInfoListResponse < TencentCloud::Common::AbstractModel
        # @param DelayInfoList: 延播信息列表。
        # @type DelayInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DelayInfoList, :RequestId

        def initialize(delayinfolist=nil, requestid=nil)
          @DelayInfoList = delayinfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DelayInfoList'].nil?
            @DelayInfoList = []
            params['DelayInfoList'].each do |i|
              delayinfo_tmp = DelayInfo.new
              delayinfo_tmp.deserialize(i)
              @DelayInfoList << delayinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveDomainCertBindings请求参数结构体
      class DescribeLiveDomainCertBindingsRequest < TencentCloud::Common::AbstractModel
        # @param DomainSearch: 要搜索的域名字符串。
        # @type DomainSearch: String
        # @param Offset: 记录行的位置，从0开始。默认0。
        # @type Offset: Integer
        # @param Length: 记录行的最大数目。默认50。
        # 若不传，则最多返回50条数据。
        # @type Length: Integer
        # @param DomainName: 要查询的单个域名。
        # @type DomainName: String
        # @param OrderBy: 可取值：
        # ExpireTimeAsc：证书过期时间升序。
        # ExpireTimeDesc：证书过期时间降序。
        # @type OrderBy: String

        attr_accessor :DomainSearch, :Offset, :Length, :DomainName, :OrderBy

        def initialize(domainsearch=nil, offset=nil, length=nil, domainname=nil, orderby=nil)
          @DomainSearch = domainsearch
          @Offset = offset
          @Length = length
          @DomainName = domainname
          @OrderBy = orderby
        end

        def deserialize(params)
          @DomainSearch = params['DomainSearch']
          @Offset = params['Offset']
          @Length = params['Length']
          @DomainName = params['DomainName']
          @OrderBy = params['OrderBy']
        end
      end

      # DescribeLiveDomainCertBindings返回参数结构体
      class DescribeLiveDomainCertBindingsResponse < TencentCloud::Common::AbstractModel
        # @param LiveDomainCertBindings: 有绑定证书的域名信息数组。
        # @type LiveDomainCertBindings: Array
        # @param TotalNum: 总的记录行数，便于分页。
        # @type TotalNum: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LiveDomainCertBindings, :TotalNum, :RequestId

        def initialize(livedomaincertbindings=nil, totalnum=nil, requestid=nil)
          @LiveDomainCertBindings = livedomaincertbindings
          @TotalNum = totalnum
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['LiveDomainCertBindings'].nil?
            @LiveDomainCertBindings = []
            params['LiveDomainCertBindings'].each do |i|
              livedomaincertbindings_tmp = LiveDomainCertBindings.new
              livedomaincertbindings_tmp.deserialize(i)
              @LiveDomainCertBindings << livedomaincertbindings_tmp
            end
          end
          @TotalNum = params['TotalNum']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveDomainCert请求参数结构体
      class DescribeLiveDomainCertRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 播放域名。
        # @type DomainName: String

        attr_accessor :DomainName

        def initialize(domainname=nil)
          @DomainName = domainname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
        end
      end

      # DescribeLiveDomainCert返回参数结构体
      class DescribeLiveDomainCertResponse < TencentCloud::Common::AbstractModel
        # @param DomainCertInfo: 证书信息。
        # @type DomainCertInfo: :class:`Tencentcloud::Live.v20180801.models.DomainCertInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DomainCertInfo, :RequestId

        def initialize(domaincertinfo=nil, requestid=nil)
          @DomainCertInfo = domaincertinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DomainCertInfo'].nil?
            @DomainCertInfo = DomainCertInfo.new
            @DomainCertInfo.deserialize(params['DomainCertInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveDomainPlayInfoList请求参数结构体
      class DescribeLiveDomainPlayInfoListRequest < TencentCloud::Common::AbstractModel
        # @param PlayDomains: 播放域名列表。
        # @type PlayDomains: Array

        attr_accessor :PlayDomains

        def initialize(playdomains=nil)
          @PlayDomains = playdomains
        end

        def deserialize(params)
          @PlayDomains = params['PlayDomains']
        end
      end

      # DescribeLiveDomainPlayInfoList返回参数结构体
      class DescribeLiveDomainPlayInfoListResponse < TencentCloud::Common::AbstractModel
        # @param Time: 数据时间，格式为yyyy-mm-dd HH:MM:SS。
        # @type Time: String
        # @param TotalBandwidth: 实时总带宽。
        # @type TotalBandwidth: Float
        # @param TotalFlux: 实时总流量。
        # @type TotalFlux: Float
        # @param TotalRequest: 总请求数。
        # @type TotalRequest: Integer
        # @param TotalOnline: 实时总连接数。
        # @type TotalOnline: Integer
        # @param DomainInfoList: 分域名的数据情况。
        # @type DomainInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Time, :TotalBandwidth, :TotalFlux, :TotalRequest, :TotalOnline, :DomainInfoList, :RequestId

        def initialize(time=nil, totalbandwidth=nil, totalflux=nil, totalrequest=nil, totalonline=nil, domaininfolist=nil, requestid=nil)
          @Time = time
          @TotalBandwidth = totalbandwidth
          @TotalFlux = totalflux
          @TotalRequest = totalrequest
          @TotalOnline = totalonline
          @DomainInfoList = domaininfolist
          @RequestId = requestid
        end

        def deserialize(params)
          @Time = params['Time']
          @TotalBandwidth = params['TotalBandwidth']
          @TotalFlux = params['TotalFlux']
          @TotalRequest = params['TotalRequest']
          @TotalOnline = params['TotalOnline']
          unless params['DomainInfoList'].nil?
            @DomainInfoList = []
            params['DomainInfoList'].each do |i|
              domaininfolist_tmp = DomainInfoList.new
              domaininfolist_tmp.deserialize(i)
              @DomainInfoList << domaininfolist_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveDomainReferer请求参数结构体
      class DescribeLiveDomainRefererRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 播放域名。
        # @type DomainName: String

        attr_accessor :DomainName

        def initialize(domainname=nil)
          @DomainName = domainname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
        end
      end

      # DescribeLiveDomainReferer返回参数结构体
      class DescribeLiveDomainRefererResponse < TencentCloud::Common::AbstractModel
        # @param RefererAuthConfig: 域名 Referer 黑白名单配置。
        # @type RefererAuthConfig: :class:`Tencentcloud::Live.v20180801.models.RefererAuthConfig`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RefererAuthConfig, :RequestId

        def initialize(refererauthconfig=nil, requestid=nil)
          @RefererAuthConfig = refererauthconfig
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RefererAuthConfig'].nil?
            @RefererAuthConfig = RefererAuthConfig.new
            @RefererAuthConfig.deserialize(params['RefererAuthConfig'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveDomain请求参数结构体
      class DescribeLiveDomainRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 域名。
        # @type DomainName: String

        attr_accessor :DomainName

        def initialize(domainname=nil)
          @DomainName = domainname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
        end
      end

      # DescribeLiveDomain返回参数结构体
      class DescribeLiveDomainResponse < TencentCloud::Common::AbstractModel
        # @param DomainInfo: 域名信息。
        # @type DomainInfo: :class:`Tencentcloud::Live.v20180801.models.DomainInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DomainInfo, :RequestId

        def initialize(domaininfo=nil, requestid=nil)
          @DomainInfo = domaininfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DomainInfo'].nil?
            @DomainInfo = DomainInfo.new
            @DomainInfo.deserialize(params['DomainInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveDomains请求参数结构体
      class DescribeLiveDomainsRequest < TencentCloud::Common::AbstractModel
        # @param DomainStatus: 域名状态过滤。0-停用，1-启用。
        # @type DomainStatus: Integer
        # @param DomainType: 域名类型过滤。0-推流，1-播放。
        # @type DomainType: Integer
        # @param PageSize: 分页大小，范围：10~100。默认10。
        # @type PageSize: Integer
        # @param PageNum: 取第几页，范围：1~100000。默认1。
        # @type PageNum: Integer
        # @param IsDelayLive: 0 普通直播 1慢直播 默认0。
        # @type IsDelayLive: Integer
        # @param DomainPrefix: 域名前缀。
        # @type DomainPrefix: String
        # @param PlayType: 播放区域，只在 DomainType=1 时该参数有意义。
        # 1: 国内。
        # 2: 全球。
        # 3: 海外。
        # @type PlayType: Integer

        attr_accessor :DomainStatus, :DomainType, :PageSize, :PageNum, :IsDelayLive, :DomainPrefix, :PlayType

        def initialize(domainstatus=nil, domaintype=nil, pagesize=nil, pagenum=nil, isdelaylive=nil, domainprefix=nil, playtype=nil)
          @DomainStatus = domainstatus
          @DomainType = domaintype
          @PageSize = pagesize
          @PageNum = pagenum
          @IsDelayLive = isdelaylive
          @DomainPrefix = domainprefix
          @PlayType = playtype
        end

        def deserialize(params)
          @DomainStatus = params['DomainStatus']
          @DomainType = params['DomainType']
          @PageSize = params['PageSize']
          @PageNum = params['PageNum']
          @IsDelayLive = params['IsDelayLive']
          @DomainPrefix = params['DomainPrefix']
          @PlayType = params['PlayType']
        end
      end

      # DescribeLiveDomains返回参数结构体
      class DescribeLiveDomainsResponse < TencentCloud::Common::AbstractModel
        # @param AllCount: 总记录数。
        # @type AllCount: Integer
        # @param DomainList: 域名详细信息列表。
        # @type DomainList: Array
        # @param CreateLimitCount: 可继续添加域名数量。
        # @type CreateLimitCount: Integer
        # @param PlayTypeCount: 启用的播放域名加速区域统计，数组元素分别为：中国大陆（境内），全球地区，国际/港澳台（境外）域名数量。
        # @type PlayTypeCount: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AllCount, :DomainList, :CreateLimitCount, :PlayTypeCount, :RequestId

        def initialize(allcount=nil, domainlist=nil, createlimitcount=nil, playtypecount=nil, requestid=nil)
          @AllCount = allcount
          @DomainList = domainlist
          @CreateLimitCount = createlimitcount
          @PlayTypeCount = playtypecount
          @RequestId = requestid
        end

        def deserialize(params)
          @AllCount = params['AllCount']
          unless params['DomainList'].nil?
            @DomainList = []
            params['DomainList'].each do |i|
              domaininfo_tmp = DomainInfo.new
              domaininfo_tmp.deserialize(i)
              @DomainList << domaininfo_tmp
            end
          end
          @CreateLimitCount = params['CreateLimitCount']
          @PlayTypeCount = params['PlayTypeCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveEnhanceInfoList请求参数结构体
      class DescribeLiveEnhanceInfoListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间点，使用ISO格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见[ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # 接口支持最近三个月的查询，开始时间和结束时间查询跨度不能超过三十天。
        # @type StartTime: String
        # @param EndTime: 结束时间点，使用ISO格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见[ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # 接口支持最近三个月的查询，开始时间和结束时间查询跨度不能超过三十天。
        # @type EndTime: String
        # @param Granularity: 查询粒度，支持5，60分钟。
        # @type Granularity: Integer
        # @param DomainNames: 查询域名，如果不填则默认查全部的数据。
        # @type DomainNames: Array
        # @param Type: 增强服务类型，如果不填则默认查全部的数据。
        # @type Type: Array
        # @param Resolution: 分辨率，如果不填则默认查全部的数据。
        # @type Resolution: Array
        # @param Fps: 帧率，如果不填则默认查全部的数据。
        # @type Fps: Array

        attr_accessor :StartTime, :EndTime, :Granularity, :DomainNames, :Type, :Resolution, :Fps

        def initialize(starttime=nil, endtime=nil, granularity=nil, domainnames=nil, type=nil, resolution=nil, fps=nil)
          @StartTime = starttime
          @EndTime = endtime
          @Granularity = granularity
          @DomainNames = domainnames
          @Type = type
          @Resolution = resolution
          @Fps = fps
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Granularity = params['Granularity']
          @DomainNames = params['DomainNames']
          @Type = params['Type']
          @Resolution = params['Resolution']
          @Fps = params['Fps']
        end
      end

      # DescribeLiveEnhanceInfoList返回参数结构体
      class DescribeLiveEnhanceInfoListResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 直播增强统计信息列表。
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :RequestId

        def initialize(datainfolist=nil, requestid=nil)
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              liveenhanceinfo_tmp = LiveEnhanceInfo.new
              liveenhanceinfo_tmp.deserialize(i)
              @DataInfoList << liveenhanceinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLivePackageInfo请求参数结构体
      class DescribeLivePackageInfoRequest < TencentCloud::Common::AbstractModel
        # @param PackageType: <p>包类型，可选值：<br>0：流量包<br>1：转码包<br>2: 连麦包。</p>
        # @type PackageType: Integer
        # @param OrderBy: <p>排序规则:</p><ol><li>BuyTimeDesc： 最新购买的排在最前面</li><li>BuyTimeAsc： 最老购买的排在最前面</li><li>ExpireTimeDesc： 最后过期的排在最前面</li><li>ExpireTimeAsc：最先过期的排在最前面。</li></ol><p>注意：</p><ol><li>PackageType 为 2（连麦包） 的时候，不支持 3、4 排序。</li></ol>
        # @type OrderBy: String
        # @param PageNum: <p>取得第几页的数据，和 PageSize 同时传递才会生效。</p>
        # @type PageNum: Integer
        # @param PageSize: <p>分页大小，和 PageNum 同时传递才会生效。<br>取值：10 ～ 100 之间的任意整数。</p>
        # @type PageSize: Integer

        attr_accessor :PackageType, :OrderBy, :PageNum, :PageSize

        def initialize(packagetype=nil, orderby=nil, pagenum=nil, pagesize=nil)
          @PackageType = packagetype
          @OrderBy = orderby
          @PageNum = pagenum
          @PageSize = pagesize
        end

        def deserialize(params)
          @PackageType = params['PackageType']
          @OrderBy = params['OrderBy']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
        end
      end

      # DescribeLivePackageInfo返回参数结构体
      class DescribeLivePackageInfoResponse < TencentCloud::Common::AbstractModel
        # @param LivePackageInfoList: <p>套餐包信息。</p>
        # @type LivePackageInfoList: Array
        # @param PackageBillMode: <p>套餐包当前计费方式:<br>-1: 无计费方式或获取失败<br>0: 无计费方式<br>201: 月结带宽<br>202: 月结流量<br>203: 日结带宽<br>204: 日结流量<br>205: 日结时长<br>206: 月结时长<br>304: 日结流量。</p>
        # @type PackageBillMode: Integer
        # @param TotalPage: <p>总页数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalPage: Integer
        # @param TotalNum: <p>数据总条数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalNum: Integer
        # @param PageNum: <p>当前页数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageNum: Integer
        # @param PageSize: <p>当前每页数量。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageSize: Integer
        # @param FluxPackageBillMode: <p>当请求参数 PackageType = 0 时生效，逗号分隔，从第一个到最后一个分别表示：<br>标准直播，中国大陆（境内全地区）计费方式。<br>标准直播，国际/港澳台（境外多地区）计费方式。<br>快直播，中国大陆（境内全地区）计费方式。<br>快直播，国际/港澳台（境外多地区）计费方式。</p>
        # @type FluxPackageBillMode: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LivePackageInfoList, :PackageBillMode, :TotalPage, :TotalNum, :PageNum, :PageSize, :FluxPackageBillMode, :RequestId

        def initialize(livepackageinfolist=nil, packagebillmode=nil, totalpage=nil, totalnum=nil, pagenum=nil, pagesize=nil, fluxpackagebillmode=nil, requestid=nil)
          @LivePackageInfoList = livepackageinfolist
          @PackageBillMode = packagebillmode
          @TotalPage = totalpage
          @TotalNum = totalnum
          @PageNum = pagenum
          @PageSize = pagesize
          @FluxPackageBillMode = fluxpackagebillmode
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['LivePackageInfoList'].nil?
            @LivePackageInfoList = []
            params['LivePackageInfoList'].each do |i|
              livepackageinfo_tmp = LivePackageInfo.new
              livepackageinfo_tmp.deserialize(i)
              @LivePackageInfoList << livepackageinfo_tmp
            end
          end
          @PackageBillMode = params['PackageBillMode']
          @TotalPage = params['TotalPage']
          @TotalNum = params['TotalNum']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @FluxPackageBillMode = params['FluxPackageBillMode']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLivePadRules请求参数结构体
      class DescribeLivePadRulesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLivePadRules返回参数结构体
      class DescribeLivePadRulesResponse < TencentCloud::Common::AbstractModel
        # @param Rules: 规则信息列表。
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
              ruleinfo_tmp = RuleInfo.new
              ruleinfo_tmp.deserialize(i)
              @Rules << ruleinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLivePadStreamList请求参数结构体
      class DescribeLivePadStreamListRequest < TencentCloud::Common::AbstractModel
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # @type AppName: String
        # @param DomainName: 您的推流域名。
        # @type DomainName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param PageNum: 分页页数。
        # @type PageNum: Integer
        # @param PageSize: 每页个数。
        # @type PageSize: Integer

        attr_accessor :AppName, :DomainName, :StreamName, :PageNum, :PageSize

        def initialize(appname=nil, domainname=nil, streamname=nil, pagenum=nil, pagesize=nil)
          @AppName = appname
          @DomainName = domainname
          @StreamName = streamname
          @PageNum = pagenum
          @PageSize = pagesize
        end

        def deserialize(params)
          @AppName = params['AppName']
          @DomainName = params['DomainName']
          @StreamName = params['StreamName']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
        end
      end

      # DescribeLivePadStreamList返回参数结构体
      class DescribeLivePadStreamListResponse < TencentCloud::Common::AbstractModel
        # @param StreamInfoList: 当前正在拉取垫片的流信息列表。
        # @type StreamInfoList: Array
        # @param PageNum: 传入的分页页数。
        # @type PageNum: Integer
        # @param PageSize: 传入的分页个数。
        # @type PageSize: Integer
        # @param TotalNum: 查询到的总个数。
        # @type TotalNum: Integer
        # @param TotalPage: 可以分的总页数。
        # @type TotalPage: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :StreamInfoList, :PageNum, :PageSize, :TotalNum, :TotalPage, :RequestId

        def initialize(streaminfolist=nil, pagenum=nil, pagesize=nil, totalnum=nil, totalpage=nil, requestid=nil)
          @StreamInfoList = streaminfolist
          @PageNum = pagenum
          @PageSize = pagesize
          @TotalNum = totalnum
          @TotalPage = totalpage
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['StreamInfoList'].nil?
            @StreamInfoList = []
            params['StreamInfoList'].each do |i|
              padstreaminfo_tmp = PadStreamInfo.new
              padstreaminfo_tmp.deserialize(i)
              @StreamInfoList << padstreaminfo_tmp
            end
          end
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @TotalNum = params['TotalNum']
          @TotalPage = params['TotalPage']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLivePadTemplate请求参数结构体
      class DescribeLivePadTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板id。
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DescribeLivePadTemplate返回参数结构体
      class DescribeLivePadTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Template: 直播垫片模板信息。
        # @type Template: :class:`Tencentcloud::Live.v20180801.models.PadTemplate`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Template, :RequestId

        def initialize(template=nil, requestid=nil)
          @Template = template
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Template'].nil?
            @Template = PadTemplate.new
            @Template.deserialize(params['Template'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLivePadTemplates请求参数结构体
      class DescribeLivePadTemplatesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLivePadTemplates返回参数结构体
      class DescribeLivePadTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param Templates: 直播垫片模板信息。
        # @type Templates: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Templates, :RequestId

        def initialize(templates=nil, requestid=nil)
          @Templates = templates
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Templates'].nil?
            @Templates = []
            params['Templates'].each do |i|
              padtemplate_tmp = PadTemplate.new
              padtemplate_tmp.deserialize(i)
              @Templates << padtemplate_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLivePlayAuthKey请求参数结构体
      class DescribeLivePlayAuthKeyRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 域名。
        # @type DomainName: String

        attr_accessor :DomainName

        def initialize(domainname=nil)
          @DomainName = domainname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
        end
      end

      # DescribeLivePlayAuthKey返回参数结构体
      class DescribeLivePlayAuthKeyResponse < TencentCloud::Common::AbstractModel
        # @param PlayAuthKeyInfo: 播放鉴权key信息。
        # @type PlayAuthKeyInfo: :class:`Tencentcloud::Live.v20180801.models.PlayAuthKeyInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PlayAuthKeyInfo, :RequestId

        def initialize(playauthkeyinfo=nil, requestid=nil)
          @PlayAuthKeyInfo = playauthkeyinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PlayAuthKeyInfo'].nil?
            @PlayAuthKeyInfo = PlayAuthKeyInfo.new
            @PlayAuthKeyInfo.deserialize(params['PlayAuthKeyInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLivePullStreamTaskStatus请求参数结构体
      class DescribeLivePullStreamTaskStatusRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务 ID。
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DescribeLivePullStreamTaskStatus返回参数结构体
      class DescribeLivePullStreamTaskStatusResponse < TencentCloud::Common::AbstractModel
        # @param TaskStatusInfo: 任务状态信息。
        # @type TaskStatusInfo: :class:`Tencentcloud::Live.v20180801.models.TaskStatusInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskStatusInfo, :RequestId

        def initialize(taskstatusinfo=nil, requestid=nil)
          @TaskStatusInfo = taskstatusinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TaskStatusInfo'].nil?
            @TaskStatusInfo = TaskStatusInfo.new
            @TaskStatusInfo.deserialize(params['TaskStatusInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLivePullStreamTasks请求参数结构体
      class DescribeLivePullStreamTasksRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务 ID。
        # 来源：调用 CreateLivePullStreamTask 接口时返回。
        # 不填默认查询所有任务，按更新时间倒序排序。
        # @type TaskId: String
        # @param PageNum: 取得第几页，默认值：1。
        # @type PageNum: Integer
        # @param PageSize: 分页大小，默认值：10。
        # 取值范围：1~20 之前的任意整数。
        # @type PageSize: Integer
        # @param SpecifyTaskId: 使用指定任务 ID 查询任务信息。
        # 注意：仅供使用指定 ID 创建的任务查询。
        # @type SpecifyTaskId: String

        attr_accessor :TaskId, :PageNum, :PageSize, :SpecifyTaskId

        def initialize(taskid=nil, pagenum=nil, pagesize=nil, specifytaskid=nil)
          @TaskId = taskid
          @PageNum = pagenum
          @PageSize = pagesize
          @SpecifyTaskId = specifytaskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @SpecifyTaskId = params['SpecifyTaskId']
        end
      end

      # DescribeLivePullStreamTasks返回参数结构体
      class DescribeLivePullStreamTasksResponse < TencentCloud::Common::AbstractModel
        # @param TaskInfos: 直播拉流任务信息列表。
        # @type TaskInfos: Array
        # @param PageNum: 分页的页码。
        # @type PageNum: Integer
        # @param PageSize: 每页大小。
        # @type PageSize: Integer
        # @param TotalNum: 符合条件的总个数。
        # @type TotalNum: Integer
        # @param TotalPage: 总页数。
        # @type TotalPage: Integer
        # @param LimitTaskNum: 限制可创建的最大任务数。
        # @type LimitTaskNum: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskInfos, :PageNum, :PageSize, :TotalNum, :TotalPage, :LimitTaskNum, :RequestId

        def initialize(taskinfos=nil, pagenum=nil, pagesize=nil, totalnum=nil, totalpage=nil, limittasknum=nil, requestid=nil)
          @TaskInfos = taskinfos
          @PageNum = pagenum
          @PageSize = pagesize
          @TotalNum = totalnum
          @TotalPage = totalpage
          @LimitTaskNum = limittasknum
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TaskInfos'].nil?
            @TaskInfos = []
            params['TaskInfos'].each do |i|
              pullstreamtaskinfo_tmp = PullStreamTaskInfo.new
              pullstreamtaskinfo_tmp.deserialize(i)
              @TaskInfos << pullstreamtaskinfo_tmp
            end
          end
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @TotalNum = params['TotalNum']
          @TotalPage = params['TotalPage']
          @LimitTaskNum = params['LimitTaskNum']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLivePushAuthKey请求参数结构体
      class DescribeLivePushAuthKeyRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。
        # @type DomainName: String

        attr_accessor :DomainName

        def initialize(domainname=nil)
          @DomainName = domainname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
        end
      end

      # DescribeLivePushAuthKey返回参数结构体
      class DescribeLivePushAuthKeyResponse < TencentCloud::Common::AbstractModel
        # @param PushAuthKeyInfo: 推流鉴权key信息。
        # @type PushAuthKeyInfo: :class:`Tencentcloud::Live.v20180801.models.PushAuthKeyInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PushAuthKeyInfo, :RequestId

        def initialize(pushauthkeyinfo=nil, requestid=nil)
          @PushAuthKeyInfo = pushauthkeyinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PushAuthKeyInfo'].nil?
            @PushAuthKeyInfo = PushAuthKeyInfo.new
            @PushAuthKeyInfo.deserialize(params['PushAuthKeyInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveRecordRules请求参数结构体
      class DescribeLiveRecordRulesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLiveRecordRules返回参数结构体
      class DescribeLiveRecordRulesResponse < TencentCloud::Common::AbstractModel
        # @param Rules: 规则列表。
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
              ruleinfo_tmp = RuleInfo.new
              ruleinfo_tmp.deserialize(i)
              @Rules << ruleinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveRecordTemplate请求参数结构体
      class DescribeLiveRecordTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: [DescribeLiveRecordTemplates](/document/product/267/32609)接口获取到的模板 ID。
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DescribeLiveRecordTemplate返回参数结构体
      class DescribeLiveRecordTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Template: 录制模板信息。
        # @type Template: :class:`Tencentcloud::Live.v20180801.models.RecordTemplateInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Template, :RequestId

        def initialize(template=nil, requestid=nil)
          @Template = template
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Template'].nil?
            @Template = RecordTemplateInfo.new
            @Template.deserialize(params['Template'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveRecordTemplates请求参数结构体
      class DescribeLiveRecordTemplatesRequest < TencentCloud::Common::AbstractModel
        # @param IsDelayLive: 是否属于慢直播模板，默认：0。
        # 0： 标准直播。
        # 1：慢直播。
        # @type IsDelayLive: Integer

        attr_accessor :IsDelayLive

        def initialize(isdelaylive=nil)
          @IsDelayLive = isdelaylive
        end

        def deserialize(params)
          @IsDelayLive = params['IsDelayLive']
        end
      end

      # DescribeLiveRecordTemplates返回参数结构体
      class DescribeLiveRecordTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param Templates: 录制模板信息列表。
        # @type Templates: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Templates, :RequestId

        def initialize(templates=nil, requestid=nil)
          @Templates = templates
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Templates'].nil?
            @Templates = []
            params['Templates'].each do |i|
              recordtemplateinfo_tmp = RecordTemplateInfo.new
              recordtemplateinfo_tmp.deserialize(i)
              @Templates << recordtemplateinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveSmartEraseRules请求参数结构体
      class DescribeLiveSmartEraseRulesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLiveSmartEraseRules返回参数结构体
      class DescribeLiveSmartEraseRulesResponse < TencentCloud::Common::AbstractModel
        # @param Rules: <p>规则信息列表。</p>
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
              ruleinfo_tmp = RuleInfo.new
              ruleinfo_tmp.deserialize(i)
              @Rules << ruleinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveSmartEraseTemplate请求参数结构体
      class DescribeLiveSmartEraseTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板id。</p>
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DescribeLiveSmartEraseTemplate返回参数结构体
      class DescribeLiveSmartEraseTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Template: <p>直播智能擦除模板信息。</p>
        # @type Template: :class:`Tencentcloud::Live.v20180801.models.SmartEraseTemplate`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Template, :RequestId

        def initialize(template=nil, requestid=nil)
          @Template = template
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Template'].nil?
            @Template = SmartEraseTemplate.new
            @Template.deserialize(params['Template'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveSmartEraseTemplates请求参数结构体
      class DescribeLiveSmartEraseTemplatesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLiveSmartEraseTemplates返回参数结构体
      class DescribeLiveSmartEraseTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param Templates: <p>直播智能擦除模板信息。</p>
        # @type Templates: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Templates, :RequestId

        def initialize(templates=nil, requestid=nil)
          @Templates = templates
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Templates'].nil?
            @Templates = []
            params['Templates'].each do |i|
              smarterasetemplate_tmp = SmartEraseTemplate.new
              smarterasetemplate_tmp.deserialize(i)
              @Templates << smarterasetemplate_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveSnapshotRules请求参数结构体
      class DescribeLiveSnapshotRulesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLiveSnapshotRules返回参数结构体
      class DescribeLiveSnapshotRulesResponse < TencentCloud::Common::AbstractModel
        # @param Rules: 规则列表。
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
              ruleinfo_tmp = RuleInfo.new
              ruleinfo_tmp.deserialize(i)
              @Rules << ruleinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveSnapshotTemplate请求参数结构体
      class DescribeLiveSnapshotTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板 ID。
        # 调用 [CreateLiveSnapshotTemplate](/document/product/267/32624) 时返回的模板 ID。
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DescribeLiveSnapshotTemplate返回参数结构体
      class DescribeLiveSnapshotTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Template: 截图模板信息。
        # @type Template: :class:`Tencentcloud::Live.v20180801.models.SnapshotTemplateInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Template, :RequestId

        def initialize(template=nil, requestid=nil)
          @Template = template
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Template'].nil?
            @Template = SnapshotTemplateInfo.new
            @Template.deserialize(params['Template'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveSnapshotTemplates请求参数结构体
      class DescribeLiveSnapshotTemplatesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLiveSnapshotTemplates返回参数结构体
      class DescribeLiveSnapshotTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param Templates: 截图模板列表。
        # @type Templates: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Templates, :RequestId

        def initialize(templates=nil, requestid=nil)
          @Templates = templates
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Templates'].nil?
            @Templates = []
            params['Templates'].each do |i|
              snapshottemplateinfo_tmp = SnapshotTemplateInfo.new
              snapshottemplateinfo_tmp.deserialize(i)
              @Templates << snapshottemplateinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveStreamEventList请求参数结构体
      class DescribeLiveStreamEventListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间。 UTC 格式，例如：2018-12-29T19:00:00Z。支持查询2个月内的历史记录。
        # @type StartTime: String
        # @param EndTime: 结束时间。UTC 格式，例如：2018-12-29T20:00:00Z。不超过当前时间，且和起始时间相差不得超过1个月。
        # @type EndTime: String
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # @type AppName: String
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param StreamName: 流名称，不支持通配符（*）查询，默认模糊匹配。
        # 可使用IsStrict字段改为精确查询。
        # @type StreamName: String
        # @param PageNum: 取得第几页。
        # 默认值：1。
        # 注： 目前只支持10000条内的查询。
        # @type PageNum: Integer
        # @param PageSize: 分页大小。
        # 最大值：100。
        # 取值范围：1~100 之间的任意整数。
        # 默认值：10。
        # 注： 目前只支持10000条内的查询。
        # @type PageSize: Integer
        # @param IsFilter: 是否过滤，默认不过滤。
        # 0：不进行任何过滤。
        # 1：过滤掉开播失败的，只返回开播成功的。
        # @type IsFilter: Integer
        # @param IsStrict: 是否精确查询，默认模糊匹配。
        # 0：模糊匹配。
        # 1：精确查询。
        # 注：使用StreamName时该参数生效。
        # @type IsStrict: Integer
        # @param IsAsc: 是否按结束时间正序显示，默认逆序。
        # 0：逆序。
        # 1：正序。
        # @type IsAsc: Integer

        attr_accessor :StartTime, :EndTime, :AppName, :DomainName, :StreamName, :PageNum, :PageSize, :IsFilter, :IsStrict, :IsAsc

        def initialize(starttime=nil, endtime=nil, appname=nil, domainname=nil, streamname=nil, pagenum=nil, pagesize=nil, isfilter=nil, isstrict=nil, isasc=nil)
          @StartTime = starttime
          @EndTime = endtime
          @AppName = appname
          @DomainName = domainname
          @StreamName = streamname
          @PageNum = pagenum
          @PageSize = pagesize
          @IsFilter = isfilter
          @IsStrict = isstrict
          @IsAsc = isasc
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @AppName = params['AppName']
          @DomainName = params['DomainName']
          @StreamName = params['StreamName']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @IsFilter = params['IsFilter']
          @IsStrict = params['IsStrict']
          @IsAsc = params['IsAsc']
        end
      end

      # DescribeLiveStreamEventList返回参数结构体
      class DescribeLiveStreamEventListResponse < TencentCloud::Common::AbstractModel
        # @param EventList: 推断流事件列表。
        # @type EventList: Array
        # @param PageNum: 分页的页码。
        # @type PageNum: Integer
        # @param PageSize: 每页大小。
        # @type PageSize: Integer
        # @param TotalNum: 符合条件的总个数。
        # @type TotalNum: Integer
        # @param TotalPage: 总页数。
        # @type TotalPage: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EventList, :PageNum, :PageSize, :TotalNum, :TotalPage, :RequestId

        def initialize(eventlist=nil, pagenum=nil, pagesize=nil, totalnum=nil, totalpage=nil, requestid=nil)
          @EventList = eventlist
          @PageNum = pagenum
          @PageSize = pagesize
          @TotalNum = totalnum
          @TotalPage = totalpage
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['EventList'].nil?
            @EventList = []
            params['EventList'].each do |i|
              streameventinfo_tmp = StreamEventInfo.new
              streameventinfo_tmp.deserialize(i)
              @EventList << streameventinfo_tmp
            end
          end
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @TotalNum = params['TotalNum']
          @TotalPage = params['TotalPage']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveStreamMonitorList请求参数结构体
      class DescribeLiveStreamMonitorListRequest < TencentCloud::Common::AbstractModel
        # @param Index: 查询列表时的起始偏移。
        # @type Index: Integer
        # @param Count: 本次查询的记录个数。最小值为1。
        # @type Count: Integer

        attr_accessor :Index, :Count

        def initialize(index=nil, count=nil)
          @Index = index
          @Count = count
        end

        def deserialize(params)
          @Index = params['Index']
          @Count = params['Count']
        end
      end

      # DescribeLiveStreamMonitorList返回参数结构体
      class DescribeLiveStreamMonitorListResponse < TencentCloud::Common::AbstractModel
        # @param TotalNum: 账号下的直播流监播任务个数。
        # @type TotalNum: Integer
        # @param LiveStreamMonitors: 直播流监播任务列表
        # @type LiveStreamMonitors: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalNum, :LiveStreamMonitors, :RequestId

        def initialize(totalnum=nil, livestreammonitors=nil, requestid=nil)
          @TotalNum = totalnum
          @LiveStreamMonitors = livestreammonitors
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalNum = params['TotalNum']
          unless params['LiveStreamMonitors'].nil?
            @LiveStreamMonitors = []
            params['LiveStreamMonitors'].each do |i|
              livestreammonitorinfo_tmp = LiveStreamMonitorInfo.new
              livestreammonitorinfo_tmp.deserialize(i)
              @LiveStreamMonitors << livestreammonitorinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveStreamMonitor请求参数结构体
      class DescribeLiveStreamMonitorRequest < TencentCloud::Common::AbstractModel
        # @param MonitorId: 监播任务ID。
        # @type MonitorId: String

        attr_accessor :MonitorId

        def initialize(monitorid=nil)
          @MonitorId = monitorid
        end

        def deserialize(params)
          @MonitorId = params['MonitorId']
        end
      end

      # DescribeLiveStreamMonitor返回参数结构体
      class DescribeLiveStreamMonitorResponse < TencentCloud::Common::AbstractModel
        # @param LiveStreamMonitor: 直播监播任务相关信息。
        # @type LiveStreamMonitor: :class:`Tencentcloud::Live.v20180801.models.LiveStreamMonitorInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LiveStreamMonitor, :RequestId

        def initialize(livestreammonitor=nil, requestid=nil)
          @LiveStreamMonitor = livestreammonitor
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['LiveStreamMonitor'].nil?
            @LiveStreamMonitor = LiveStreamMonitorInfo.new
            @LiveStreamMonitor.deserialize(params['LiveStreamMonitor'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveStreamOnlineList请求参数结构体
      class DescribeLiveStreamOnlineListRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。多域名用户需要填写 DomainName。
        # @type DomainName: String
        # @param AppName: 推流路径，与推流和播放地址中的 AppName 保持一致，默认为 live。多路径用户需要填写 AppName。
        # @type AppName: String
        # @param PageNum: 取得第几页，默认1。
        # @type PageNum: Integer
        # @param PageSize: 每页大小，最大300000。
        # 取值：10~300000之间的任意整数。
        # 默认值：10。
        # 注意：尽量传入比当前总流数大的PageSize, 一次性拉走全部在线流，减少访问频次，推荐1分钟拉取一次。
        # @type PageSize: Integer
        # @param StreamName: 流名称，用于精确查询。
        # @type StreamName: String

        attr_accessor :DomainName, :AppName, :PageNum, :PageSize, :StreamName

        def initialize(domainname=nil, appname=nil, pagenum=nil, pagesize=nil, streamname=nil)
          @DomainName = domainname
          @AppName = appname
          @PageNum = pagenum
          @PageSize = pagesize
          @StreamName = streamname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @StreamName = params['StreamName']
        end
      end

      # DescribeLiveStreamOnlineList返回参数结构体
      class DescribeLiveStreamOnlineListResponse < TencentCloud::Common::AbstractModel
        # @param TotalNum: 符合条件的总个数。
        # @type TotalNum: Integer
        # @param TotalPage: 总页数。
        # @type TotalPage: Integer
        # @param PageNum: 分页的页码。
        # @type PageNum: Integer
        # @param PageSize: 每页显示的条数。
        # @type PageSize: Integer
        # @param OnlineInfo: 正在推送流的信息列表。
        # @type OnlineInfo: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalNum, :TotalPage, :PageNum, :PageSize, :OnlineInfo, :RequestId

        def initialize(totalnum=nil, totalpage=nil, pagenum=nil, pagesize=nil, onlineinfo=nil, requestid=nil)
          @TotalNum = totalnum
          @TotalPage = totalpage
          @PageNum = pagenum
          @PageSize = pagesize
          @OnlineInfo = onlineinfo
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalNum = params['TotalNum']
          @TotalPage = params['TotalPage']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          unless params['OnlineInfo'].nil?
            @OnlineInfo = []
            params['OnlineInfo'].each do |i|
              streamonlineinfo_tmp = StreamOnlineInfo.new
              streamonlineinfo_tmp.deserialize(i)
              @OnlineInfo << streamonlineinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveStreamPublishedList请求参数结构体
      class DescribeLiveStreamPublishedListRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 您的推流域名。
        # @type DomainName: String
        # @param EndTime: 结束时间。UTC 格式，例如：2016-06-30T19:00:00Z。不超过当前时间。注意：EndTime和StartTime相差不可超过1个月。
        # @type EndTime: String
        # @param StartTime: 起始时间。 UTC 格式，例如：2016-06-29T19:00:00Z。最长支持查询2个月内数据。
        # @type StartTime: String
        # @param AppName: 推流路径，与推流和播放地址中的 AppName 保持一致，默认为 live。不支持模糊匹配。
        # @type AppName: String
        # @param PageNum: 取得第几页。
        # 默认值：1。
        # @type PageNum: Integer
        # @param PageSize: 分页大小。
        # 最大值：100。
        # 取值范围：10~100 之前的任意整数。
        # 默认值：10。
        # @type PageSize: Integer
        # @param StreamName: 流名称，支持模糊匹配。
        # @type StreamName: String

        attr_accessor :DomainName, :EndTime, :StartTime, :AppName, :PageNum, :PageSize, :StreamName

        def initialize(domainname=nil, endtime=nil, starttime=nil, appname=nil, pagenum=nil, pagesize=nil, streamname=nil)
          @DomainName = domainname
          @EndTime = endtime
          @StartTime = starttime
          @AppName = appname
          @PageNum = pagenum
          @PageSize = pagesize
          @StreamName = streamname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @EndTime = params['EndTime']
          @StartTime = params['StartTime']
          @AppName = params['AppName']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @StreamName = params['StreamName']
        end
      end

      # DescribeLiveStreamPublishedList返回参数结构体
      class DescribeLiveStreamPublishedListResponse < TencentCloud::Common::AbstractModel
        # @param PublishInfo: 推流记录信息。
        # @type PublishInfo: Array
        # @param PageNum: 分页的页码。
        # @type PageNum: Integer
        # @param PageSize: 每页大小
        # @type PageSize: Integer
        # @param TotalNum: 符合条件的总个数。
        # @type TotalNum: Integer
        # @param TotalPage: 总页数。
        # @type TotalPage: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PublishInfo, :PageNum, :PageSize, :TotalNum, :TotalPage, :RequestId

        def initialize(publishinfo=nil, pagenum=nil, pagesize=nil, totalnum=nil, totalpage=nil, requestid=nil)
          @PublishInfo = publishinfo
          @PageNum = pagenum
          @PageSize = pagesize
          @TotalNum = totalnum
          @TotalPage = totalpage
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PublishInfo'].nil?
            @PublishInfo = []
            params['PublishInfo'].each do |i|
              streamname_tmp = StreamName.new
              streamname_tmp.deserialize(i)
              @PublishInfo << streamname_tmp
            end
          end
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @TotalNum = params['TotalNum']
          @TotalPage = params['TotalPage']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveStreamPushInfoList请求参数结构体
      class DescribeLiveStreamPushInfoListRequest < TencentCloud::Common::AbstractModel
        # @param PushDomain: 推流域名。
        # @type PushDomain: String
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为live。
        # @type AppName: String
        # @param PageNum: 页数，
        # 范围[1,10000]，
        # 默认值：1。
        # @type PageNum: Integer
        # @param PageSize: 每页个数，
        # 范围：[1,100000]，
        # 默认值： 200。
        # 注意：
        # 1. 这里尽量PageSize填大于预估在线流数，一次性全部把在线流拉过去，减少分页查询次数。
        # 2. 该接口用于拉取在线流，减少高频调用，推荐每分钟查询一次，结合推断流在线回调来维护在线流状态。
        # @type PageSize: Integer

        attr_accessor :PushDomain, :AppName, :PageNum, :PageSize

        def initialize(pushdomain=nil, appname=nil, pagenum=nil, pagesize=nil)
          @PushDomain = pushdomain
          @AppName = appname
          @PageNum = pagenum
          @PageSize = pagesize
        end

        def deserialize(params)
          @PushDomain = params['PushDomain']
          @AppName = params['AppName']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
        end
      end

      # DescribeLiveStreamPushInfoList返回参数结构体
      class DescribeLiveStreamPushInfoListResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 直播流的统计信息列表。
        # @type DataInfoList: Array
        # @param TotalNum: 所有在线流的总数量。
        # @type TotalNum: Integer
        # @param TotalPage: 总页数。
        # @type TotalPage: Integer
        # @param PageNum: 当前数据所在页码。
        # @type PageNum: Integer
        # @param PageSize: 每页的在线流的个数。
        # @type PageSize: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :TotalNum, :TotalPage, :PageNum, :PageSize, :RequestId

        def initialize(datainfolist=nil, totalnum=nil, totalpage=nil, pagenum=nil, pagesize=nil, requestid=nil)
          @DataInfoList = datainfolist
          @TotalNum = totalnum
          @TotalPage = totalpage
          @PageNum = pagenum
          @PageSize = pagesize
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              pushdatainfo_tmp = PushDataInfo.new
              pushdatainfo_tmp.deserialize(i)
              @DataInfoList << pushdatainfo_tmp
            end
          end
          @TotalNum = params['TotalNum']
          @TotalPage = params['TotalPage']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveStreamState请求参数结构体
      class DescribeLiveStreamStateRequest < TencentCloud::Common::AbstractModel
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # @type AppName: String
        # @param DomainName: 您的推流域名。
        # @type DomainName: String
        # @param StreamName: 流名称。
        # @type StreamName: String

        attr_accessor :AppName, :DomainName, :StreamName

        def initialize(appname=nil, domainname=nil, streamname=nil)
          @AppName = appname
          @DomainName = domainname
          @StreamName = streamname
        end

        def deserialize(params)
          @AppName = params['AppName']
          @DomainName = params['DomainName']
          @StreamName = params['StreamName']
        end
      end

      # DescribeLiveStreamState返回参数结构体
      class DescribeLiveStreamStateResponse < TencentCloud::Common::AbstractModel
        # @param StreamState: 流状态，
        # active：活跃，
        # inactive：非活跃，
        # forbid：禁播。
        # @type StreamState: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :StreamState, :RequestId

        def initialize(streamstate=nil, requestid=nil)
          @StreamState = streamstate
          @RequestId = requestid
        end

        def deserialize(params)
          @StreamState = params['StreamState']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveTimeShiftBillInfoList请求参数结构体
      class DescribeLiveTimeShiftBillInfoListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: UTC开始时间，支持最近三个月的查询，查询时间最长跨度为一天。使用 UTC 格式时间，例如：2019-01-08T10:00:00Z。注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # @type StartTime: String
        # @param EndTime: UTC结束时间，支持最近三个月的查询，查询时间最长跨度为一天。使用 UTC 格式时间，例如：2019-01-08T10:00:00Z。注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # @type EndTime: String
        # @param PushDomains: 推流域名列表，若不传递此参数，则表示查询总体数据。
        # @type PushDomains: Array

        attr_accessor :StartTime, :EndTime, :PushDomains

        def initialize(starttime=nil, endtime=nil, pushdomains=nil)
          @StartTime = starttime
          @EndTime = endtime
          @PushDomains = pushdomains
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PushDomains = params['PushDomains']
        end
      end

      # DescribeLiveTimeShiftBillInfoList返回参数结构体
      class DescribeLiveTimeShiftBillInfoListResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 时移计费明细数据。
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :RequestId

        def initialize(datainfolist=nil, requestid=nil)
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              timeshiftbilldata_tmp = TimeShiftBillData.new
              timeshiftbilldata_tmp.deserialize(i)
              @DataInfoList << timeshiftbilldata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveTimeShiftRules请求参数结构体
      class DescribeLiveTimeShiftRulesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLiveTimeShiftRules返回参数结构体
      class DescribeLiveTimeShiftRulesResponse < TencentCloud::Common::AbstractModel
        # @param Rules: 规则信息列表。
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
              ruleinfo_tmp = RuleInfo.new
              ruleinfo_tmp.deserialize(i)
              @Rules << ruleinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveTimeShiftTemplates请求参数结构体
      class DescribeLiveTimeShiftTemplatesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLiveTimeShiftTemplates返回参数结构体
      class DescribeLiveTimeShiftTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param Templates: 直播时移模板信息。
        # @type Templates: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Templates, :RequestId

        def initialize(templates=nil, requestid=nil)
          @Templates = templates
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Templates'].nil?
            @Templates = []
            params['Templates'].each do |i|
              timeshifttemplate_tmp = TimeShiftTemplate.new
              timeshifttemplate_tmp.deserialize(i)
              @Templates << timeshifttemplate_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveTimeShiftWriteSizeInfoList请求参数结构体
      class DescribeLiveTimeShiftWriteSizeInfoListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 支持最近六个月的查询，查询开始和结束时间跨度不支持超过31天。
        # @type StartTime: String
        # @param EndTime: 结束时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 支持最近六个月的查询，查询开始和结束时间跨度不支持超过31天。
        # @type EndTime: String
        # @param DomainNames: 域名。
        # @type DomainNames: Array
        # @param Dimensions: 维度
        # Area地区、Domain 域名、StorageDays 时移天数
        # @type Dimensions: Array
        # @param StorageDays: 时移天数。
        # @type StorageDays: Array
        # @param Granularity: 时间跨度（分钟）
        # 默认5，可选 5、60或者1440。
        # @type Granularity: Integer
        # @param MainlandOrOversea: 区域
        # 可选Mainland、Oversea。
        # @type MainlandOrOversea: String

        attr_accessor :StartTime, :EndTime, :DomainNames, :Dimensions, :StorageDays, :Granularity, :MainlandOrOversea

        def initialize(starttime=nil, endtime=nil, domainnames=nil, dimensions=nil, storagedays=nil, granularity=nil, mainlandoroversea=nil)
          @StartTime = starttime
          @EndTime = endtime
          @DomainNames = domainnames
          @Dimensions = dimensions
          @StorageDays = storagedays
          @Granularity = granularity
          @MainlandOrOversea = mainlandoroversea
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @DomainNames = params['DomainNames']
          @Dimensions = params['Dimensions']
          @StorageDays = params['StorageDays']
          @Granularity = params['Granularity']
          @MainlandOrOversea = params['MainlandOrOversea']
        end
      end

      # DescribeLiveTimeShiftWriteSizeInfoList返回参数结构体
      class DescribeLiveTimeShiftWriteSizeInfoListResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 直播时移写入量数据明细。
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :RequestId

        def initialize(datainfolist=nil, requestid=nil)
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              timeshiftwritesizedata_tmp = TimeShiftWriteSizeData.new
              timeshiftwritesizedata_tmp.deserialize(i)
              @DataInfoList << timeshiftwritesizedata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveTranscodeDetailInfo请求参数结构体
      class DescribeLiveTranscodeDetailInfoRequest < TencentCloud::Common::AbstractModel
        # @param PushDomain: <p>推流域名。</p>
        # @type PushDomain: String
        # @param StreamName: <p>流名称。</p>
        # @type StreamName: String
        # @param DayTime: <p>查询时间，北京时间，<br>格式：yyyymmdd。<br>注意：支持查询近1个月内某天的详细数据，截止到昨天。</p>
        # @type DayTime: String
        # @param PageNum: <p>页数，默认1，<br>不超过100页。</p>
        # @type PageNum: Integer
        # @param PageSize: <p>每页个数，默认20，<br>范围：[10,1000]。</p>
        # @type PageSize: Integer
        # @param StartDayTime: <p>起始天时间，北京时间，<br>格式：yyyymmdd。<br>注意：支持查询近1个月内的详细数据。</p>
        # @type StartDayTime: String
        # @param EndDayTime: <p>结束天时间，北京时间，<br>格式：yyyymmdd。<br>注意：支持查询近1个月内的详细数据，截止到昨天，注意DayTime 与（StartDayTime，EndDayTime）必须要传一个，如果都传，会以DayTime为准 。</p>
        # @type EndDayTime: String

        attr_accessor :PushDomain, :StreamName, :DayTime, :PageNum, :PageSize, :StartDayTime, :EndDayTime

        def initialize(pushdomain=nil, streamname=nil, daytime=nil, pagenum=nil, pagesize=nil, startdaytime=nil, enddaytime=nil)
          @PushDomain = pushdomain
          @StreamName = streamname
          @DayTime = daytime
          @PageNum = pagenum
          @PageSize = pagesize
          @StartDayTime = startdaytime
          @EndDayTime = enddaytime
        end

        def deserialize(params)
          @PushDomain = params['PushDomain']
          @StreamName = params['StreamName']
          @DayTime = params['DayTime']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @StartDayTime = params['StartDayTime']
          @EndDayTime = params['EndDayTime']
        end
      end

      # DescribeLiveTranscodeDetailInfo返回参数结构体
      class DescribeLiveTranscodeDetailInfoResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: <p>统计数据列表。</p>
        # @type DataInfoList: Array
        # @param PageNum: <p>页码。</p>
        # @type PageNum: Integer
        # @param PageSize: <p>每页个数。</p>
        # @type PageSize: Integer
        # @param TotalNum: <p>总个数。</p>
        # @type TotalNum: Integer
        # @param TotalPage: <p>总页数。</p>
        # @type TotalPage: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :PageNum, :PageSize, :TotalNum, :TotalPage, :RequestId

        def initialize(datainfolist=nil, pagenum=nil, pagesize=nil, totalnum=nil, totalpage=nil, requestid=nil)
          @DataInfoList = datainfolist
          @PageNum = pagenum
          @PageSize = pagesize
          @TotalNum = totalnum
          @TotalPage = totalpage
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              transcodedetailinfo_tmp = TranscodeDetailInfo.new
              transcodedetailinfo_tmp.deserialize(i)
              @DataInfoList << transcodedetailinfo_tmp
            end
          end
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @TotalNum = params['TotalNum']
          @TotalPage = params['TotalPage']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveTranscodeRules请求参数结构体
      class DescribeLiveTranscodeRulesRequest < TencentCloud::Common::AbstractModel
        # @param TemplateIds: <p>要筛选的模板ID数组。</p>
        # @type TemplateIds: Array
        # @param DomainNames: <p>要筛选的域名数组。</p>
        # @type DomainNames: Array

        attr_accessor :TemplateIds, :DomainNames

        def initialize(templateids=nil, domainnames=nil)
          @TemplateIds = templateids
          @DomainNames = domainnames
        end

        def deserialize(params)
          @TemplateIds = params['TemplateIds']
          @DomainNames = params['DomainNames']
        end
      end

      # DescribeLiveTranscodeRules返回参数结构体
      class DescribeLiveTranscodeRulesResponse < TencentCloud::Common::AbstractModel
        # @param Rules: <p>转码规则列表。</p>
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
              ruleinfo_tmp = RuleInfo.new
              ruleinfo_tmp.deserialize(i)
              @Rules << ruleinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveTranscodeTemplate请求参数结构体
      class DescribeLiveTranscodeTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板 ID。
        # 注意：在创建转码模板接口 [CreateLiveTranscodeTemplate](/document/product/267/32646) 调用的返回值中获取模板 ID。
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DescribeLiveTranscodeTemplate返回参数结构体
      class DescribeLiveTranscodeTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Template: 模板信息。
        # @type Template: :class:`Tencentcloud::Live.v20180801.models.TemplateInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Template, :RequestId

        def initialize(template=nil, requestid=nil)
          @Template = template
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Template'].nil?
            @Template = TemplateInfo.new
            @Template.deserialize(params['Template'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveTranscodeTemplates请求参数结构体
      class DescribeLiveTranscodeTemplatesRequest < TencentCloud::Common::AbstractModel
        # @param TemplateType: 转码模板类型，默认0。
        # 0：普通转码模板。
        # 1：自适应码率转码模板。
        # @type TemplateType: Integer

        attr_accessor :TemplateType

        def initialize(templatetype=nil)
          @TemplateType = templatetype
        end

        def deserialize(params)
          @TemplateType = params['TemplateType']
        end
      end

      # DescribeLiveTranscodeTemplates返回参数结构体
      class DescribeLiveTranscodeTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param Templates: 转码模板列表。
        # @type Templates: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Templates, :RequestId

        def initialize(templates=nil, requestid=nil)
          @Templates = templates
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Templates'].nil?
            @Templates = []
            params['Templates'].each do |i|
              templateinfo_tmp = TemplateInfo.new
              templateinfo_tmp.deserialize(i)
              @Templates << templateinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveTranscodeTotalInfo请求参数结构体
      class DescribeLiveTranscodeTotalInfoRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>开始时间，支持最近三个月的数据查询，起始时间和结束时间跨度不能超过三个月。接口查询支持两种时间格式：1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见 <a href="https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F">ISO 日期格式说明</a>2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间，支持最近三个月的数据查询，起始时间和结束时间跨度不能超过三个月。接口查询支持两种时间格式：1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见 <a href="https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F">ISO 日期格式说明</a>2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。</p>
        # @type EndTime: String
        # @param PushDomains: <p>推流域名列表，若不填，表示查询所有域名总体数据。指定域名时返回1小时粒度数据。</p>
        # @type PushDomains: Array
        # @param MainlandOrOversea: <p>可选值：Mainland：查询中国大陆（境内）数据，Oversea：则查询国际/港澳台（境外）数据，默认：查询全球地区（境内+境外）的数据。</p>
        # @type MainlandOrOversea: String

        attr_accessor :StartTime, :EndTime, :PushDomains, :MainlandOrOversea

        def initialize(starttime=nil, endtime=nil, pushdomains=nil, mainlandoroversea=nil)
          @StartTime = starttime
          @EndTime = endtime
          @PushDomains = pushdomains
          @MainlandOrOversea = mainlandoroversea
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PushDomains = params['PushDomains']
          @MainlandOrOversea = params['MainlandOrOversea']
        end
      end

      # DescribeLiveTranscodeTotalInfo返回参数结构体
      class DescribeLiveTranscodeTotalInfoResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: <p>统计数据列表。</p>
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :RequestId

        def initialize(datainfolist=nil, requestid=nil)
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              transcodetotalinfo_tmp = TranscodeTotalInfo.new
              transcodetotalinfo_tmp.deserialize(i)
              @DataInfoList << transcodetotalinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveWatermark请求参数结构体
      class DescribeLiveWatermarkRequest < TencentCloud::Common::AbstractModel
        # @param WatermarkId: DescribeLiveWatermarks接口返回的水印 ID。
        # @type WatermarkId: Integer

        attr_accessor :WatermarkId

        def initialize(watermarkid=nil)
          @WatermarkId = watermarkid
        end

        def deserialize(params)
          @WatermarkId = params['WatermarkId']
        end
      end

      # DescribeLiveWatermark返回参数结构体
      class DescribeLiveWatermarkResponse < TencentCloud::Common::AbstractModel
        # @param Watermark: 水印信息。
        # @type Watermark: :class:`Tencentcloud::Live.v20180801.models.WatermarkInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Watermark, :RequestId

        def initialize(watermark=nil, requestid=nil)
          @Watermark = watermark
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Watermark'].nil?
            @Watermark = WatermarkInfo.new
            @Watermark.deserialize(params['Watermark'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveWatermarkRules请求参数结构体
      class DescribeLiveWatermarkRulesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLiveWatermarkRules返回参数结构体
      class DescribeLiveWatermarkRulesResponse < TencentCloud::Common::AbstractModel
        # @param Rules: 水印规则列表。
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
              ruleinfo_tmp = RuleInfo.new
              ruleinfo_tmp.deserialize(i)
              @Rules << ruleinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveWatermarks请求参数结构体
      class DescribeLiveWatermarksRequest < TencentCloud::Common::AbstractModel
        # @param Name: 水印名称
        # @type Name: String
        # @param PageNo: 分页的索引参数，从1开始
        # @type PageNo: Integer
        # @param PageSize: 分页的大小参数，默认值500
        # @type PageSize: Integer

        attr_accessor :Name, :PageNo, :PageSize

        def initialize(name=nil, pageno=nil, pagesize=nil)
          @Name = name
          @PageNo = pageno
          @PageSize = pagesize
        end

        def deserialize(params)
          @Name = params['Name']
          @PageNo = params['PageNo']
          @PageSize = params['PageSize']
        end
      end

      # DescribeLiveWatermarks返回参数结构体
      class DescribeLiveWatermarksResponse < TencentCloud::Common::AbstractModel
        # @param TotalNum: 水印总个数。
        # @type TotalNum: Integer
        # @param WatermarkList: 水印信息列表。
        # @type WatermarkList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalNum, :WatermarkList, :RequestId

        def initialize(totalnum=nil, watermarklist=nil, requestid=nil)
          @TotalNum = totalnum
          @WatermarkList = watermarklist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalNum = params['TotalNum']
          unless params['WatermarkList'].nil?
            @WatermarkList = []
            params['WatermarkList'].each do |i|
              watermarkinfo_tmp = WatermarkInfo.new
              watermarkinfo_tmp.deserialize(i)
              @WatermarkList << watermarkinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLiveXP2PDetailInfoList请求参数结构体
      class DescribeLiveXP2PDetailInfoListRequest < TencentCloud::Common::AbstractModel
        # @param QueryTime: utc分钟粒度查询时间，查询某一分钟的用量数据，格式为：yyyy-mm-ddTHH:MM:00Z，参考https://cloud.tencent.com/document/product/266/11732#I，
        # 例如：北京时间2019-01-08 10:00:00，对应utc时间为：2019-01-08T10:00:00+08:00。

        # 支持最近六个月的查询。
        # @type QueryTime: String
        # @param Type: 类型数组，分直播live和点播vod，不传默认查全部。
        # @type Type: Array
        # @param StreamNames: 查询流数组，不传默认查所有流。
        # @type StreamNames: Array
        # @param Dimension: 查询维度，不传该参数则默认查询流维度的数据，传递该参数则只查对应维度的数据，和返回值的字段相关，目前支持AppId维度查询。
        # @type Dimension: Array

        attr_accessor :QueryTime, :Type, :StreamNames, :Dimension

        def initialize(querytime=nil, type=nil, streamnames=nil, dimension=nil)
          @QueryTime = querytime
          @Type = type
          @StreamNames = streamnames
          @Dimension = dimension
        end

        def deserialize(params)
          @QueryTime = params['QueryTime']
          @Type = params['Type']
          @StreamNames = params['StreamNames']
          @Dimension = params['Dimension']
        end
      end

      # DescribeLiveXP2PDetailInfoList返回参数结构体
      class DescribeLiveXP2PDetailInfoListResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: P2P流统计信息。
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :RequestId

        def initialize(datainfolist=nil, requestid=nil)
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              xp2pdetailinfo_tmp = XP2PDetailInfo.new
              xp2pdetailinfo_tmp.deserialize(i)
              @DataInfoList << xp2pdetailinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLogDownloadList请求参数结构体
      class DescribeLogDownloadListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 开始时间，北京时间。
        # 格式：yyyy-mm-dd HH:MM:SS。
        # 注：此字段为北京时间（UTC+8时区）。
        # @type StartTime: String
        # @param EndTime: 结束时间，北京时间。
        # 格式：yyyy-mm-dd HH:MM:SS。
        # 注意：结束时间 - 开始时间 <=7天。
        # 注：此字段为北京时间（UTC+8时区）。
        # @type EndTime: String
        # @param PlayDomains: 域名列表。
        # @type PlayDomains: Array
        # @param IsFastLive: 快直播还是标准直播，0：标准直播，1：快直播。默认为0。
        # @type IsFastLive: Integer

        attr_accessor :StartTime, :EndTime, :PlayDomains, :IsFastLive

        def initialize(starttime=nil, endtime=nil, playdomains=nil, isfastlive=nil)
          @StartTime = starttime
          @EndTime = endtime
          @PlayDomains = playdomains
          @IsFastLive = isfastlive
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PlayDomains = params['PlayDomains']
          @IsFastLive = params['IsFastLive']
        end
      end

      # DescribeLogDownloadList返回参数结构体
      class DescribeLogDownloadListResponse < TencentCloud::Common::AbstractModel
        # @param LogInfoList: 日志信息列表。
        # @type LogInfoList: Array
        # @param TotalNum: 总条数。
        # @type TotalNum: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LogInfoList, :TotalNum, :RequestId

        def initialize(loginfolist=nil, totalnum=nil, requestid=nil)
          @LogInfoList = loginfolist
          @TotalNum = totalnum
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['LogInfoList'].nil?
            @LogInfoList = []
            params['LogInfoList'].each do |i|
              loginfo_tmp = LogInfo.new
              loginfo_tmp.deserialize(i)
              @LogInfoList << loginfo_tmp
            end
          end
          @TotalNum = params['TotalNum']
          @RequestId = params['RequestId']
        end
      end

      # DescribeMonitorReport请求参数结构体
      class DescribeMonitorReportRequest < TencentCloud::Common::AbstractModel
        # @param MonitorId: 监播任务ID。
        # @type MonitorId: String

        attr_accessor :MonitorId

        def initialize(monitorid=nil)
          @MonitorId = monitorid
        end

        def deserialize(params)
          @MonitorId = params['MonitorId']
        end
      end

      # DescribeMonitorReport返回参数结构体
      class DescribeMonitorReportResponse < TencentCloud::Common::AbstractModel
        # @param MPSResult: 媒体处理结果信息。
        # @type MPSResult: :class:`Tencentcloud::Live.v20180801.models.MPSResult`
        # @param DiagnoseResult: 媒体诊断结果信息。
        # @type DiagnoseResult: :class:`Tencentcloud::Live.v20180801.models.DiagnoseResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MPSResult, :DiagnoseResult, :RequestId

        def initialize(mpsresult=nil, diagnoseresult=nil, requestid=nil)
          @MPSResult = mpsresult
          @DiagnoseResult = diagnoseresult
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MPSResult'].nil?
            @MPSResult = MPSResult.new
            @MPSResult.deserialize(params['MPSResult'])
          end
          unless params['DiagnoseResult'].nil?
            @DiagnoseResult = DiagnoseResult.new
            @DiagnoseResult.deserialize(params['DiagnoseResult'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeOriginStreamInfo请求参数结构体
      class DescribeOriginStreamInfoRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: <p>域名。</p>
        # @type DomainName: String

        attr_accessor :DomainName

        def initialize(domainname=nil)
          @DomainName = domainname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
        end
      end

      # DescribeOriginStreamInfo返回参数结构体
      class DescribeOriginStreamInfoResponse < TencentCloud::Common::AbstractModel
        # @param Status: <p>配置状态信息：0 配置中，1 成功，2 关闭中，3 关闭成功。</p>
        # @type Status: Integer
        # @param CdnStreamPlayType: <p>播放类型。</p>
        # @type CdnStreamPlayType: Array
        # @param OriginStreamType: <p>原站配置类型：1 直播原站。<br>2 streamPackage。</p>
        # @type OriginStreamType: Integer
        # @param OriginStreamPlayType: <p>原站播放类型。</p>
        # @type OriginStreamPlayType: String
        # @param OriginAddressType: <p>原站地址类型：1 ip，2 域名。</p>
        # @type OriginAddressType: Integer
        # @param OriginAddress: <p>原站地址信息，每项用分号分割域名（ip）、端口信息。<br>端口为空也要带上分号，表示取默认端口。</p>
        # @type OriginAddress: Array
        # @param OriginTimeout: <p>超时时间，单位 ms。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OriginTimeout: Integer
        # @param OriginRetryTimes: <p>重试次数，单位 次。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OriginRetryTimes: Integer
        # @param TimeJitter: <p>时间戳修正，可取值：on、off。<br>当原站播放协议为 rtmp、flv 时，传递该字段才会生效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeJitter: String
        # @param HlsPlayFragmentCount: <p>分片数，单位 个。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HlsPlayFragmentCount: Integer
        # @param HlsPlayFragmentDuration: <p>分片时长，单位 ms。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HlsPlayFragmentDuration: Integer
        # @param PassThroughHttpHeader: <p>是否透传 http 头信息，可取值：on、off。<br>当原站播放协议为 hls 时，传递该字段才会生效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PassThroughHttpHeader: String
        # @param PassThroughResponse: <p>是否透传响应，可取值：on、off。当原站播放协议为 hls 时，传递该字段才会生效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PassThroughResponse: String
        # @param PassThroughParam: <p>是否透传参数，可取值：on、off。<br>当原站播放协议为 hls 时，传递该字段才会生效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PassThroughParam: String
        # @param OriginHost: <p>原站 host。<br>当原站播放协议为 hls 时，传递该字段才会生效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OriginHost: String
        # @param IndexerCache: <p>索引缓存，单位 ms。<br>当原站播放协议为 hls 时，传递该字段才会生效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexerCache: Integer
        # @param FragmentCache: <p>分片缓存，单位 ms。<br>当原站播放协议为 hls 时，传递该字段才会生效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FragmentCache: Integer
        # @param DomainName: <p>域名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DomainName: String
        # @param UsingHttps: <p>https 回源，可取值：on、off。<br>当原站播放协议为flv、hls时，传递此字段才会生效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UsingHttps: String
        # @param CacheFollowOrigin: <p>是否遵循原站，可取值：on、off。<br>当原站播放协议为hls时，此字段才会生效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CacheFollowOrigin: String
        # @param CacheStatusCode: <p>状态码缓存，数组元素格式：<br>cacheKey:interval<br>cacheKey 可取值：cache_400_sec、cache_403_sec、cache_404_sec、cache_405_sec、cache_500_sec、cache_503_sec、cache_504_sec。<br>interval 单位 ms。<br>当原站播放协议为hls时，此字段才会生效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CacheStatusCode: Array
        # @param UrlReplaceRules: <p>url改写， 格式为： url1&lt;|&gt;url2; 其中，&lt;|&gt; 为分隔符。<br>url1、url2 长度限制100，不可包含特殊字符。<br>当原站播放协议为hls时，此字段才会生效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UrlReplaceRules: Array
        # @param OptionsRequest: <p>是否 options 支持，可取值：on、off。<br>当原站播放协议为hls时，此字段才会生效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OptionsRequest: String
        # @param FollowRedirect: <p>是否 follow 301/302，可取值：on、off。<br>当原站播放协议为hls时，此字段才会生效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FollowRedirect: String
        # @param StreamPackageRegion: <p>源站类型 OriginStreamType 为 2 时，该字段有效。 代表源站地址 OriginAddress 对应的地区 region。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StreamPackageRegion: Array
        # @param CustomerName: <p>客户名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomerName: String
        # @param IndexerKeepParam: <p>当 OriginStreamPlayType 为 hls 时生效，设置索引缓存保留指定参数列表，最多支持 30 组，每个参数小于等于 20 字符。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexerKeepParam: Array
        # @param FragmentKeepParam: <p>当 OriginStreamPlayType 为 hls 时生效，设置分片缓存保留指定参数列表，最多支持 30 组，每个参数小于等于 20 字符。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FragmentKeepParam: Array
        # @param MediaPackageType: <p>当 OriginStreamType = 2 时有效，表示 mediapackage 具体类型：<br>media_package =&gt; 仅配置普通频道。<br>media_package_pure_ad =&gt; 仅配置广告。<br>media_package_mix_ad =&gt; 同时配置普通频道和广告。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MediaPackageType: String
        # @param MediaPackageChannelTypes: <p>当 OriginStreamType = 2 且 MediaPackageType = media_package 时有效，表示 mediapackage 频道类型，可组合如下值：normal（频道）、ssai（广告）、linear_assembly（线性组装）。</p>
        # @type MediaPackageChannelTypes: Array
        # @param IndexerHeader: <p>当 OriginStreamPlayType 为 hls 时生效，设置索引自定义 header，每一组参数、取值用空格分开。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexerHeader: Array
        # @param FragmentHeader: <p>当 OriginStreamPlayType 为 hls 时生效，设置分片自定义 header，每一组参数、取值用空格分开。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FragmentHeader: Array
        # @param CustomizationRules: <p>自定义规则列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomizationRules: Array
        # @param CacheFormatRule: <p>缓存格式规则。<br>0：默认格式。<br>1：云直播源站格式。<br>当 OriginStreamPlayType 为 customization 时候生效。</p>
        # @type CacheFormatRule: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :CdnStreamPlayType, :OriginStreamType, :OriginStreamPlayType, :OriginAddressType, :OriginAddress, :OriginTimeout, :OriginRetryTimes, :TimeJitter, :HlsPlayFragmentCount, :HlsPlayFragmentDuration, :PassThroughHttpHeader, :PassThroughResponse, :PassThroughParam, :OriginHost, :IndexerCache, :FragmentCache, :DomainName, :UsingHttps, :CacheFollowOrigin, :CacheStatusCode, :UrlReplaceRules, :OptionsRequest, :FollowRedirect, :StreamPackageRegion, :CustomerName, :IndexerKeepParam, :FragmentKeepParam, :MediaPackageType, :MediaPackageChannelTypes, :IndexerHeader, :FragmentHeader, :CustomizationRules, :CacheFormatRule, :RequestId

        def initialize(status=nil, cdnstreamplaytype=nil, originstreamtype=nil, originstreamplaytype=nil, originaddresstype=nil, originaddress=nil, origintimeout=nil, originretrytimes=nil, timejitter=nil, hlsplayfragmentcount=nil, hlsplayfragmentduration=nil, passthroughhttpheader=nil, passthroughresponse=nil, passthroughparam=nil, originhost=nil, indexercache=nil, fragmentcache=nil, domainname=nil, usinghttps=nil, cachefolloworigin=nil, cachestatuscode=nil, urlreplacerules=nil, optionsrequest=nil, followredirect=nil, streampackageregion=nil, customername=nil, indexerkeepparam=nil, fragmentkeepparam=nil, mediapackagetype=nil, mediapackagechanneltypes=nil, indexerheader=nil, fragmentheader=nil, customizationrules=nil, cacheformatrule=nil, requestid=nil)
          @Status = status
          @CdnStreamPlayType = cdnstreamplaytype
          @OriginStreamType = originstreamtype
          @OriginStreamPlayType = originstreamplaytype
          @OriginAddressType = originaddresstype
          @OriginAddress = originaddress
          @OriginTimeout = origintimeout
          @OriginRetryTimes = originretrytimes
          @TimeJitter = timejitter
          @HlsPlayFragmentCount = hlsplayfragmentcount
          @HlsPlayFragmentDuration = hlsplayfragmentduration
          @PassThroughHttpHeader = passthroughhttpheader
          @PassThroughResponse = passthroughresponse
          @PassThroughParam = passthroughparam
          @OriginHost = originhost
          @IndexerCache = indexercache
          @FragmentCache = fragmentcache
          @DomainName = domainname
          @UsingHttps = usinghttps
          @CacheFollowOrigin = cachefolloworigin
          @CacheStatusCode = cachestatuscode
          @UrlReplaceRules = urlreplacerules
          @OptionsRequest = optionsrequest
          @FollowRedirect = followredirect
          @StreamPackageRegion = streampackageregion
          @CustomerName = customername
          @IndexerKeepParam = indexerkeepparam
          @FragmentKeepParam = fragmentkeepparam
          @MediaPackageType = mediapackagetype
          @MediaPackageChannelTypes = mediapackagechanneltypes
          @IndexerHeader = indexerheader
          @FragmentHeader = fragmentheader
          @CustomizationRules = customizationrules
          @CacheFormatRule = cacheformatrule
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @CdnStreamPlayType = params['CdnStreamPlayType']
          @OriginStreamType = params['OriginStreamType']
          @OriginStreamPlayType = params['OriginStreamPlayType']
          @OriginAddressType = params['OriginAddressType']
          @OriginAddress = params['OriginAddress']
          @OriginTimeout = params['OriginTimeout']
          @OriginRetryTimes = params['OriginRetryTimes']
          @TimeJitter = params['TimeJitter']
          @HlsPlayFragmentCount = params['HlsPlayFragmentCount']
          @HlsPlayFragmentDuration = params['HlsPlayFragmentDuration']
          @PassThroughHttpHeader = params['PassThroughHttpHeader']
          @PassThroughResponse = params['PassThroughResponse']
          @PassThroughParam = params['PassThroughParam']
          @OriginHost = params['OriginHost']
          @IndexerCache = params['IndexerCache']
          @FragmentCache = params['FragmentCache']
          @DomainName = params['DomainName']
          @UsingHttps = params['UsingHttps']
          @CacheFollowOrigin = params['CacheFollowOrigin']
          @CacheStatusCode = params['CacheStatusCode']
          @UrlReplaceRules = params['UrlReplaceRules']
          @OptionsRequest = params['OptionsRequest']
          @FollowRedirect = params['FollowRedirect']
          @StreamPackageRegion = params['StreamPackageRegion']
          @CustomerName = params['CustomerName']
          @IndexerKeepParam = params['IndexerKeepParam']
          @FragmentKeepParam = params['FragmentKeepParam']
          @MediaPackageType = params['MediaPackageType']
          @MediaPackageChannelTypes = params['MediaPackageChannelTypes']
          @IndexerHeader = params['IndexerHeader']
          @FragmentHeader = params['FragmentHeader']
          unless params['CustomizationRules'].nil?
            @CustomizationRules = []
            params['CustomizationRules'].each do |i|
              originstreamcustomizationrule_tmp = OriginStreamCustomizationRule.new
              originstreamcustomizationrule_tmp.deserialize(i)
              @CustomizationRules << originstreamcustomizationrule_tmp
            end
          end
          @CacheFormatRule = params['CacheFormatRule']
          @RequestId = params['RequestId']
        end
      end

      # DescribeOriginWhiteIpList请求参数结构体
      class DescribeOriginWhiteIpListRequest < TencentCloud::Common::AbstractModel
        # @param Domain: <p>播放域名</p>
        # @type Domain: String

        attr_accessor :Domain

        def initialize(domain=nil)
          @Domain = domain
        end

        def deserialize(params)
          @Domain = params['Domain']
        end
      end

      # DescribeOriginWhiteIpList返回参数结构体
      class DescribeOriginWhiteIpListResponse < TencentCloud::Common::AbstractModel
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

      # DescribePlayErrorCodeDetailInfoList请求参数结构体
      class DescribePlayErrorCodeDetailInfoListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # @type StartTime: String
        # @param EndTime: 结束时间，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # 注：EndTime 和 StartTime 只支持最近1天的数据查询。
        # @type EndTime: String
        # @param Granularity: 查询粒度：
        # 1-1分钟粒度。
        # @type Granularity: Integer
        # @param StatType: 是，可选值包括”4xx”,”5xx”，支持”4xx,5xx”等这种混合模式。
        # @type StatType: String
        # @param PlayDomains: 播放域名列表。
        # @type PlayDomains: Array
        # @param MainlandOrOversea: 地域，可选值：Mainland，Oversea，China，Foreign，Global（默认值）；如果为空，查询总的数据；如果为“Mainland”，查询中国大陆的数据；如果为“Oversea”，则查询中国大陆以外的数据；如果为China，查询中国的数据（包括港澳台）；如果为Foreign，查询国外的数据（不包括港澳台）。
        # @type MainlandOrOversea: String

        attr_accessor :StartTime, :EndTime, :Granularity, :StatType, :PlayDomains, :MainlandOrOversea

        def initialize(starttime=nil, endtime=nil, granularity=nil, stattype=nil, playdomains=nil, mainlandoroversea=nil)
          @StartTime = starttime
          @EndTime = endtime
          @Granularity = granularity
          @StatType = stattype
          @PlayDomains = playdomains
          @MainlandOrOversea = mainlandoroversea
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Granularity = params['Granularity']
          @StatType = params['StatType']
          @PlayDomains = params['PlayDomains']
          @MainlandOrOversea = params['MainlandOrOversea']
        end
      end

      # DescribePlayErrorCodeDetailInfoList返回参数结构体
      class DescribePlayErrorCodeDetailInfoListResponse < TencentCloud::Common::AbstractModel
        # @param HttpCodeList: 统计信息列表。
        # @type HttpCodeList: Array
        # @param StatType: 统计类型。
        # @type StatType: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :HttpCodeList, :StatType, :RequestId

        def initialize(httpcodelist=nil, stattype=nil, requestid=nil)
          @HttpCodeList = httpcodelist
          @StatType = stattype
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['HttpCodeList'].nil?
            @HttpCodeList = []
            params['HttpCodeList'].each do |i|
              httpcodeinfo_tmp = HttpCodeInfo.new
              httpcodeinfo_tmp.deserialize(i)
              @HttpCodeList << httpcodeinfo_tmp
            end
          end
          @StatType = params['StatType']
          @RequestId = params['RequestId']
        end
      end

      # DescribePlayErrorCodeSumInfoList请求参数结构体
      class DescribePlayErrorCodeSumInfoListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间点，北京时间。
        # 格式：yyyy-mm-dd HH:MM:SS。
        # @type StartTime: String
        # @param EndTime: 结束时间点，北京时间。
        # 格式：yyyy-mm-dd HH:MM:SS。
        # 注：EndTime 和 StartTime 只支持最近1天的数据查询。
        # @type EndTime: String
        # @param PlayDomains: 播放域名列表，不填表示总体数据。
        # @type PlayDomains: Array
        # @param PageNum: 页数，范围[1,1000]，默认值是1。
        # @type PageNum: Integer
        # @param PageSize: 每页个数，范围：[1,1000]，默认值是20。
        # @type PageSize: Integer
        # @param MainlandOrOversea: 地域，可选值：Mainland，Oversea，China，Foreign，Global（默认值）；如果为空，查询总的数据；如果为“Mainland”，查询中国大陆的数据；如果为“Oversea”，则查询中国大陆以外的数据；如果为China，查询中国的数据（包括港澳台）；如果为Foreign，查询国外的数据（不包括港澳台）。
        # @type MainlandOrOversea: String
        # @param GroupType: 分组参数，可选值：CountryProIsp（默认值），Country（国家），默认是按照国家+省份+运营商来进行分组；目前国外的省份和运营商暂时无法识别。
        # @type GroupType: String
        # @param OutLanguage: 输出字段使用的语言，可选值：Chinese（默认值），English，目前国家，省份和运营商支持多语言。
        # @type OutLanguage: String

        attr_accessor :StartTime, :EndTime, :PlayDomains, :PageNum, :PageSize, :MainlandOrOversea, :GroupType, :OutLanguage

        def initialize(starttime=nil, endtime=nil, playdomains=nil, pagenum=nil, pagesize=nil, mainlandoroversea=nil, grouptype=nil, outlanguage=nil)
          @StartTime = starttime
          @EndTime = endtime
          @PlayDomains = playdomains
          @PageNum = pagenum
          @PageSize = pagesize
          @MainlandOrOversea = mainlandoroversea
          @GroupType = grouptype
          @OutLanguage = outlanguage
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PlayDomains = params['PlayDomains']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @MainlandOrOversea = params['MainlandOrOversea']
          @GroupType = params['GroupType']
          @OutLanguage = params['OutLanguage']
        end
      end

      # DescribePlayErrorCodeSumInfoList返回参数结构体
      class DescribePlayErrorCodeSumInfoListResponse < TencentCloud::Common::AbstractModel
        # @param ProIspInfoList: 分省份分运营商错误码为2或3或4或5开头的状态码数据信息。
        # @type ProIspInfoList: Array
        # @param TotalCodeAll: 所有状态码的加和的次数。
        # @type TotalCodeAll: Integer
        # @param TotalCode4xx: 状态码为4开头的总次数。
        # @type TotalCode4xx: Integer
        # @param TotalCode5xx: 状态码为5开头的总次数。
        # @type TotalCode5xx: Integer
        # @param TotalCodeList: 各状态码的总次数。
        # @type TotalCodeList: Array
        # @param PageNum: 页号。
        # @type PageNum: Integer
        # @param PageSize: 每页大小。
        # @type PageSize: Integer
        # @param TotalPage: 总页数。
        # @type TotalPage: Integer
        # @param TotalNum: 总记录数。
        # @type TotalNum: Integer
        # @param TotalCode2xx: 状态码为2开头的总次数。
        # @type TotalCode2xx: Integer
        # @param TotalCode3xx: 状态码为3开头的总次数。
        # @type TotalCode3xx: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ProIspInfoList, :TotalCodeAll, :TotalCode4xx, :TotalCode5xx, :TotalCodeList, :PageNum, :PageSize, :TotalPage, :TotalNum, :TotalCode2xx, :TotalCode3xx, :RequestId

        def initialize(proispinfolist=nil, totalcodeall=nil, totalcode4xx=nil, totalcode5xx=nil, totalcodelist=nil, pagenum=nil, pagesize=nil, totalpage=nil, totalnum=nil, totalcode2xx=nil, totalcode3xx=nil, requestid=nil)
          @ProIspInfoList = proispinfolist
          @TotalCodeAll = totalcodeall
          @TotalCode4xx = totalcode4xx
          @TotalCode5xx = totalcode5xx
          @TotalCodeList = totalcodelist
          @PageNum = pagenum
          @PageSize = pagesize
          @TotalPage = totalpage
          @TotalNum = totalnum
          @TotalCode2xx = totalcode2xx
          @TotalCode3xx = totalcode3xx
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ProIspInfoList'].nil?
            @ProIspInfoList = []
            params['ProIspInfoList'].each do |i|
              proispplaycodedatainfo_tmp = ProIspPlayCodeDataInfo.new
              proispplaycodedatainfo_tmp.deserialize(i)
              @ProIspInfoList << proispplaycodedatainfo_tmp
            end
          end
          @TotalCodeAll = params['TotalCodeAll']
          @TotalCode4xx = params['TotalCode4xx']
          @TotalCode5xx = params['TotalCode5xx']
          unless params['TotalCodeList'].nil?
            @TotalCodeList = []
            params['TotalCodeList'].each do |i|
              playcodetotalinfo_tmp = PlayCodeTotalInfo.new
              playcodetotalinfo_tmp.deserialize(i)
              @TotalCodeList << playcodetotalinfo_tmp
            end
          end
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @TotalPage = params['TotalPage']
          @TotalNum = params['TotalNum']
          @TotalCode2xx = params['TotalCode2xx']
          @TotalCode3xx = params['TotalCode3xx']
          @RequestId = params['RequestId']
        end
      end

      # DescribeProIspPlaySumInfoList请求参数结构体
      class DescribeProIspPlaySumInfoListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # @type StartTime: String
        # @param EndTime: 结束时间，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # 注：EndTime 和 StartTime 只支持最近1天的数据查询。
        # @type EndTime: String
        # @param StatType: 统计的类型，可选值：”Province”(省份)，”Isp”(运营商)，“CountryOrArea”(国家或地区)。
        # @type StatType: String
        # @param PlayDomains: 播放域名列表，不填则为全部。
        # @type PlayDomains: Array
        # @param PageNum: 页号，范围是[1,1000]，默认值是1。
        # @type PageNum: Integer
        # @param PageSize: 每页个数，范围是[1,1000]，默认值是20。
        # @type PageSize: Integer
        # @param MainlandOrOversea: 地域，可选值：Mainland，Oversea，China，Foreign，Global（默认值）；如果为空，查询总的数据；如果为“Mainland”，查询中国大陆的数据；如果为“Oversea”，则查询中国大陆以外的数据；如果为China，查询中国的数据（包括港澳台）；如果为Foreign，查询国外的数据（不包括港澳台）。
        # @type MainlandOrOversea: String
        # @param OutLanguage: 输出字段使用的语言，可选值：Chinese（默认值），English；目前国家，省份和运营商支持多语言。
        # @type OutLanguage: String

        attr_accessor :StartTime, :EndTime, :StatType, :PlayDomains, :PageNum, :PageSize, :MainlandOrOversea, :OutLanguage

        def initialize(starttime=nil, endtime=nil, stattype=nil, playdomains=nil, pagenum=nil, pagesize=nil, mainlandoroversea=nil, outlanguage=nil)
          @StartTime = starttime
          @EndTime = endtime
          @StatType = stattype
          @PlayDomains = playdomains
          @PageNum = pagenum
          @PageSize = pagesize
          @MainlandOrOversea = mainlandoroversea
          @OutLanguage = outlanguage
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @StatType = params['StatType']
          @PlayDomains = params['PlayDomains']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @MainlandOrOversea = params['MainlandOrOversea']
          @OutLanguage = params['OutLanguage']
        end
      end

      # DescribeProIspPlaySumInfoList返回参数结构体
      class DescribeProIspPlaySumInfoListResponse < TencentCloud::Common::AbstractModel
        # @param TotalFlux: 总流量。
        # @type TotalFlux: Float
        # @param TotalRequest: 总请求数。
        # @type TotalRequest: Integer
        # @param StatType: 统计的类型。
        # @type StatType: String
        # @param PageSize: 每页的记录数。
        # @type PageSize: Integer
        # @param PageNum: 页号。
        # @type PageNum: Integer
        # @param TotalNum: 总记录数。
        # @type TotalNum: Integer
        # @param TotalPage: 总页数。
        # @type TotalPage: Integer
        # @param DataInfoList: 省份，运营商，国家或地区汇总数据列表。
        # @type DataInfoList: Array
        # @param AvgFluxPerSecond: 下载速度，单位：MB/s，计算方式：总流量/总时长。
        # @type AvgFluxPerSecond: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalFlux, :TotalRequest, :StatType, :PageSize, :PageNum, :TotalNum, :TotalPage, :DataInfoList, :AvgFluxPerSecond, :RequestId

        def initialize(totalflux=nil, totalrequest=nil, stattype=nil, pagesize=nil, pagenum=nil, totalnum=nil, totalpage=nil, datainfolist=nil, avgfluxpersecond=nil, requestid=nil)
          @TotalFlux = totalflux
          @TotalRequest = totalrequest
          @StatType = stattype
          @PageSize = pagesize
          @PageNum = pagenum
          @TotalNum = totalnum
          @TotalPage = totalpage
          @DataInfoList = datainfolist
          @AvgFluxPerSecond = avgfluxpersecond
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalFlux = params['TotalFlux']
          @TotalRequest = params['TotalRequest']
          @StatType = params['StatType']
          @PageSize = params['PageSize']
          @PageNum = params['PageNum']
          @TotalNum = params['TotalNum']
          @TotalPage = params['TotalPage']
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              proispplaysuminfo_tmp = ProIspPlaySumInfo.new
              proispplaysuminfo_tmp.deserialize(i)
              @DataInfoList << proispplaysuminfo_tmp
            end
          end
          @AvgFluxPerSecond = params['AvgFluxPerSecond']
          @RequestId = params['RequestId']
        end
      end

      # DescribeProvinceIspPlayInfoList请求参数结构体
      class DescribeProvinceIspPlayInfoListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # @type StartTime: String
        # @param EndTime: 结束时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # 注：EndTime 和 StartTime 只支持最近1天的数据查询。
        # @type EndTime: String
        # @param Granularity: 支持如下粒度：
        # 1：1分钟粒度（跨度不支持超过1天）
        # @type Granularity: Integer
        # @param StatType: 统计指标类型：
        # “Bandwidth”：带宽
        # “FluxPerSecond”：平均流量
        # “Flux”：流量
        # “Request”：请求数
        # @type StatType: String
        # @param PlayDomains: 播放域名列表。
        # @type PlayDomains: Array
        # @param ProvinceNames: 要查询的省份（地区）英文名称列表，如 Beijing。
        # @type ProvinceNames: Array
        # @param IspNames: 要查询的运营商英文名称列表，如 China Mobile ，如果为空，查询所有运营商的数据。
        # @type IspNames: Array
        # @param MainlandOrOversea: 地域，可选值：Mainland，Oversea，China，Foreign，Global（默认值）；如果为空，查询总的数据；如果为“Mainland”，查询中国大陆的数据；如果为“Oversea”，则查询中国大陆以外的数据；如果为China，查询中国的数据（包括港澳台）；如果为Foreign，查询国外的数据（不包括港澳台）。
        # @type MainlandOrOversea: String
        # @param IpType: ip类型：
        # “Ipv6”：Ipv6数据
        # 如果为空，查询总的数据；
        # @type IpType: String

        attr_accessor :StartTime, :EndTime, :Granularity, :StatType, :PlayDomains, :ProvinceNames, :IspNames, :MainlandOrOversea, :IpType

        def initialize(starttime=nil, endtime=nil, granularity=nil, stattype=nil, playdomains=nil, provincenames=nil, ispnames=nil, mainlandoroversea=nil, iptype=nil)
          @StartTime = starttime
          @EndTime = endtime
          @Granularity = granularity
          @StatType = stattype
          @PlayDomains = playdomains
          @ProvinceNames = provincenames
          @IspNames = ispnames
          @MainlandOrOversea = mainlandoroversea
          @IpType = iptype
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Granularity = params['Granularity']
          @StatType = params['StatType']
          @PlayDomains = params['PlayDomains']
          @ProvinceNames = params['ProvinceNames']
          @IspNames = params['IspNames']
          @MainlandOrOversea = params['MainlandOrOversea']
          @IpType = params['IpType']
        end
      end

      # DescribeProvinceIspPlayInfoList返回参数结构体
      class DescribeProvinceIspPlayInfoListResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 播放信息列表。
        # @type DataInfoList: Array
        # @param StatType: 统计的类型，和输入参数保持一致。
        # @type StatType: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :StatType, :RequestId

        def initialize(datainfolist=nil, stattype=nil, requestid=nil)
          @DataInfoList = datainfolist
          @StatType = stattype
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              playstatinfo_tmp = PlayStatInfo.new
              playstatinfo_tmp.deserialize(i)
              @DataInfoList << playstatinfo_tmp
            end
          end
          @StatType = params['StatType']
          @RequestId = params['RequestId']
        end
      end

      # DescribePullStreamConfigs请求参数结构体
      class DescribePullStreamConfigsRequest < TencentCloud::Common::AbstractModel
        # @param ConfigId: 配置 ID。
        # 获取途径：从 CreatePullStreamConfig 接口返回值获取。
        # @type ConfigId: String

        attr_accessor :ConfigId

        def initialize(configid=nil)
          @ConfigId = configid
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
        end
      end

      # DescribePullStreamConfigs返回参数结构体
      class DescribePullStreamConfigsResponse < TencentCloud::Common::AbstractModel
        # @param PullStreamConfigs: 拉流配置。
        # @type PullStreamConfigs: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PullStreamConfigs, :RequestId

        def initialize(pullstreamconfigs=nil, requestid=nil)
          @PullStreamConfigs = pullstreamconfigs
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PullStreamConfigs'].nil?
            @PullStreamConfigs = []
            params['PullStreamConfigs'].each do |i|
              pullstreamconfig_tmp = PullStreamConfig.new
              pullstreamconfig_tmp.deserialize(i)
              @PullStreamConfigs << pullstreamconfig_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePullTransformPushInfoList请求参数结构体
      class DescribePullTransformPushInfoListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: utc开始时间，格式为：yyyy-mm-ddTHH:MM:SSZ，参考https://cloud.tencent.com/document/product/266/11732#I，
        # 例如：北京时间2019-01-08 10:00:00，对应utc时间为：2019-01-08T10:00:00+08:00。
        # 支持最近一个月的查询。
        # @type StartTime: String
        # @param EndTime: utc结束时间，格式为：yyyy-mm-ddTHH:MM:SSZ，参考https://cloud.tencent.com/document/product/266/11732#I，
        # 例如：北京时间2019-01-08 10:00:00，对应utc时间为：2019-01-08T10:00:00+08:00。
        # 支持最近一个月的查询，时间跨度为一个月。
        # @type EndTime: String
        # @param TaskId: 拉流转推任务Id。
        # @type TaskId: String

        attr_accessor :StartTime, :EndTime, :TaskId

        def initialize(starttime=nil, endtime=nil, taskid=nil)
          @StartTime = starttime
          @EndTime = endtime
          @TaskId = taskid
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @TaskId = params['TaskId']
        end
      end

      # DescribePullTransformPushInfoList返回参数结构体
      class DescribePullTransformPushInfoListResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 拉流任务流信息列表。
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :RequestId

        def initialize(datainfolist=nil, requestid=nil)
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              turnpushinfo_tmp = TurnPushInfo.new
              turnpushinfo_tmp.deserialize(i)
              @DataInfoList << turnpushinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePullTransformPushInfo请求参数结构体
      class DescribePullTransformPushInfoRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间点，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见IOS日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # @type StartTime: String
        # @param EndTime: 结束时间点，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见IOS日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # 支持最近三年的查询，查询开始和结束时间跨度不支持超过31天。
        # @type EndTime: String
        # @param MainlandOrOversea: 可选值：
        # Mainland：查询国内数据，
        # Oversea：则查询国外数据，
        # 默认：查询国内+国外的数据。
        # @type MainlandOrOversea: String
        # @param SourceType: 可选值：  PullLivePushLive：拉流源类型为直播  PullVodPushLive：拉流源类型为点播  PullPicPushLive：拉流源类型为图片  默认：查询全部拉流源类型
        # @type SourceType: String

        attr_accessor :StartTime, :EndTime, :MainlandOrOversea, :SourceType

        def initialize(starttime=nil, endtime=nil, mainlandoroversea=nil, sourcetype=nil)
          @StartTime = starttime
          @EndTime = endtime
          @MainlandOrOversea = mainlandoroversea
          @SourceType = sourcetype
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @MainlandOrOversea = params['MainlandOrOversea']
          @SourceType = params['SourceType']
        end
      end

      # DescribePullTransformPushInfo返回参数结构体
      class DescribePullTransformPushInfoResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 时长统计数据列表
        # @type DataInfoList: Array
        # @param TotalDuration: 拉流转推得总时长
        # @type TotalDuration: Integer
        # @param TotalDurationSecond: 拉流转推得总时长（秒）
        # @type TotalDurationSecond: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :TotalDuration, :TotalDurationSecond, :RequestId

        def initialize(datainfolist=nil, totalduration=nil, totaldurationsecond=nil, requestid=nil)
          @DataInfoList = datainfolist
          @TotalDuration = totalduration
          @TotalDurationSecond = totaldurationsecond
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              taskdurationinfo_tmp = TaskDurationInfo.new
              taskdurationinfo_tmp.deserialize(i)
              @DataInfoList << taskdurationinfo_tmp
            end
          end
          @TotalDuration = params['TotalDuration']
          @TotalDurationSecond = params['TotalDurationSecond']
          @RequestId = params['RequestId']
        end
      end

      # DescribePushBandwidthAndFluxList请求参数结构体
      class DescribePushBandwidthAndFluxListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 查询开始时间点，精确到分钟粒度，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#52)。
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # 支持最近两个月的查询，查询开始和结束时间跨度不支持超过31天。
        # @type StartTime: String
        # @param EndTime: 查询结束时间点，精确到分钟粒度，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#52)。
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # 支持最近两个月的查询，查询开始和结束时间跨度不支持超过31天。
        # @type EndTime: String
        # @param PushDomains: 域名，可以填多个，若不填，表示总体数据。
        # @type PushDomains: Array
        # @param MainlandOrOversea: 可选值：
        # Mainland：查询中国大陆（境内）数据，
        # Oversea：则查询国际/港澳台（境外）数据，
        # 不填则默认查询全球地区（境内+境外）的数据。
        # @type MainlandOrOversea: String
        # @param Granularity: 数据粒度，支持如下粒度：
        # 5：5分钟粒度，（跨度不支持超过1天），
        # 60：1小时粒度（跨度不支持超过一个月），
        # 1440：天粒度（跨度不支持超过一个月）。
        # 默认值：5。
        # @type Granularity: Integer
        # @param RegionNames: 大区，映射表如下：
        # China Mainland 中国大陆
        # Asia Pacific I 亚太一区
        # Asia Pacific II 亚太二区
        # Asia Pacific III 亚太三区
        # Europe 欧洲
        # North America 北美
        # South America 南美
        # Middle East 中东
        # Africa 非洲。
        # @type RegionNames: Array
        # @param CountryNames: 国家，映射表参照如下文档：
        # https://cloud.tencent.com/document/product/267/34019。
        # @type CountryNames: Array

        attr_accessor :StartTime, :EndTime, :PushDomains, :MainlandOrOversea, :Granularity, :RegionNames, :CountryNames

        def initialize(starttime=nil, endtime=nil, pushdomains=nil, mainlandoroversea=nil, granularity=nil, regionnames=nil, countrynames=nil)
          @StartTime = starttime
          @EndTime = endtime
          @PushDomains = pushdomains
          @MainlandOrOversea = mainlandoroversea
          @Granularity = granularity
          @RegionNames = regionnames
          @CountryNames = countrynames
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PushDomains = params['PushDomains']
          @MainlandOrOversea = params['MainlandOrOversea']
          @Granularity = params['Granularity']
          @RegionNames = params['RegionNames']
          @CountryNames = params['CountryNames']
        end
      end

      # DescribePushBandwidthAndFluxList返回参数结构体
      class DescribePushBandwidthAndFluxListResponse < TencentCloud::Common::AbstractModel
        # @param PeakBandwidthTime: 峰值带宽所在时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type PeakBandwidthTime: String
        # @param PeakBandwidth: 峰值带宽，单位是 Mbps。
        # @type PeakBandwidth: Float
        # @param P95PeakBandwidthTime: 95峰值带宽所在时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type P95PeakBandwidthTime: String
        # @param P95PeakBandwidth: 95峰值带宽，单位是 Mbps。
        # @type P95PeakBandwidth: Float
        # @param SumFlux: 总流量，单位是 MB。
        # @type SumFlux: Float
        # @param DataInfoList: 明细数据信息。
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PeakBandwidthTime, :PeakBandwidth, :P95PeakBandwidthTime, :P95PeakBandwidth, :SumFlux, :DataInfoList, :RequestId

        def initialize(peakbandwidthtime=nil, peakbandwidth=nil, p95peakbandwidthtime=nil, p95peakbandwidth=nil, sumflux=nil, datainfolist=nil, requestid=nil)
          @PeakBandwidthTime = peakbandwidthtime
          @PeakBandwidth = peakbandwidth
          @P95PeakBandwidthTime = p95peakbandwidthtime
          @P95PeakBandwidth = p95peakbandwidth
          @SumFlux = sumflux
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          @PeakBandwidthTime = params['PeakBandwidthTime']
          @PeakBandwidth = params['PeakBandwidth']
          @P95PeakBandwidthTime = params['P95PeakBandwidthTime']
          @P95PeakBandwidth = params['P95PeakBandwidth']
          @SumFlux = params['SumFlux']
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              billdatainfo_tmp = BillDataInfo.new
              billdatainfo_tmp.deserialize(i)
              @DataInfoList << billdatainfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRecordTask请求参数结构体
      class DescribeRecordTaskRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 查询任务开始时间，Unix 时间戳。设置时间不早于当前时间之前90天的时间，且查询时间跨度不超过一周。
        # @type StartTime: Integer
        # @param EndTime: 查询任务结束时间，Unix 时间戳。EndTime 必须大于 StartTime，设置时间不早于当前时间之前90天的时间，且查询时间跨度不超过一周。（注意：任务开始结束时间必须在查询时间范围内）。
        # @type EndTime: Integer
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param AppName: 推流路径。
        # @type AppName: String
        # @param ScrollToken: 翻页标识，分批拉取时使用：当单次请求无法拉取所有数据，接口将会返回 ScrollToken，下一次请求携带该 Token，将会从下一条记录开始获取。
        # @type ScrollToken: String

        attr_accessor :StartTime, :EndTime, :StreamName, :DomainName, :AppName, :ScrollToken

        def initialize(starttime=nil, endtime=nil, streamname=nil, domainname=nil, appname=nil, scrolltoken=nil)
          @StartTime = starttime
          @EndTime = endtime
          @StreamName = streamname
          @DomainName = domainname
          @AppName = appname
          @ScrollToken = scrolltoken
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @StreamName = params['StreamName']
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @ScrollToken = params['ScrollToken']
        end
      end

      # DescribeRecordTask返回参数结构体
      class DescribeRecordTaskResponse < TencentCloud::Common::AbstractModel
        # @param ScrollToken: 翻页标识，当请求未返回所有数据，该字段表示下一条记录的 Token。当该字段为空，说明已无更多数据。
        # @type ScrollToken: String
        # @param TaskList: 录制任务列表。当该字段为空，说明已返回所有数据。
        # @type TaskList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ScrollToken, :TaskList, :RequestId

        def initialize(scrolltoken=nil, tasklist=nil, requestid=nil)
          @ScrollToken = scrolltoken
          @TaskList = tasklist
          @RequestId = requestid
        end

        def deserialize(params)
          @ScrollToken = params['ScrollToken']
          unless params['TaskList'].nil?
            @TaskList = []
            params['TaskList'].each do |i|
              recordtask_tmp = RecordTask.new
              recordtask_tmp.deserialize(i)
              @TaskList << recordtask_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSceneVideoTask请求参数结构体
      class DescribeSceneVideoTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID。</p>
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DescribeSceneVideoTask返回参数结构体
      class DescribeSceneVideoTaskResponse < TencentCloud::Common::AbstractModel
        # @param InfoList: <p>一些特殊场景的返回信息。</p>
        # @type InfoList: Array
        # @param Status: <p>任务状态。</p><p>枚举值：</p><ul><li>DONE： 任务结束。</li><li>RUN： 任务运行中。</li><li>WAIT： 任务准备中。</li><li>FAIL： 任务失败。</li></ul>
        # @type Status: String
        # @param Resolution: <p>输出视频的分辨率。示例：720x1280。</p>
        # @type Resolution: String
        # @param Message: <p>错误信息。</p>
        # @type Message: String
        # @param VideoUrls: <p>输出的视频Url。默认过期时间:12小时，请尽快拉取并转存。也可以使用私有Cos桶长期存储。</p>
        # @type VideoUrls: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InfoList, :Status, :Resolution, :Message, :VideoUrls, :RequestId

        def initialize(infolist=nil, status=nil, resolution=nil, message=nil, videourls=nil, requestid=nil)
          @InfoList = infolist
          @Status = status
          @Resolution = resolution
          @Message = message
          @VideoUrls = videourls
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InfoList'].nil?
            @InfoList = []
            params['InfoList'].each do |i|
              scenevideooutputinfo_tmp = SceneVideoOutputInfo.new
              scenevideooutputinfo_tmp.deserialize(i)
              @InfoList << scenevideooutputinfo_tmp
            end
          end
          @Status = params['Status']
          @Resolution = params['Resolution']
          @Message = params['Message']
          @VideoUrls = params['VideoUrls']
          @RequestId = params['RequestId']
        end
      end

      # DescribeScreenShotSheetNumList请求参数结构体
      class DescribeScreenShotSheetNumListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间点，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见IOS日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # @type StartTime: String
        # @param EndTime: 结束时间点，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见IOS日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # 支持最近三个月的查询，查询开始和结束时间跨度不支持超过31天。
        # @type EndTime: String
        # @param Zone: 地域信息，可选值包括Mainland，Oversea，前者是查询中国大陆范围内的数据，后者是除中国大陆范围之外的数据，若不传该参数，则查询所有地区的数据。
        # @type Zone: String
        # @param PushDomains: 推流域名（支持查询2019年11 月1日之后的域名维度数据）。
        # @type PushDomains: Array
        # @param Granularity: 数据维度，数据延迟1个半小时，可选值包括：1、Minute（5分钟粒度，最大支持查询时间范围是31天），2、Day（天粒度，默认值，按照北京时间做跨天处理，最大支持查询时间范围是186天当天）。
        # @type Granularity: String

        attr_accessor :StartTime, :EndTime, :Zone, :PushDomains, :Granularity

        def initialize(starttime=nil, endtime=nil, zone=nil, pushdomains=nil, granularity=nil)
          @StartTime = starttime
          @EndTime = endtime
          @Zone = zone
          @PushDomains = pushdomains
          @Granularity = granularity
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Zone = params['Zone']
          @PushDomains = params['PushDomains']
          @Granularity = params['Granularity']
        end
      end

      # DescribeScreenShotSheetNumList返回参数结构体
      class DescribeScreenShotSheetNumListResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 数据信息列表。
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :RequestId

        def initialize(datainfolist=nil, requestid=nil)
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              timevalue_tmp = TimeValue.new
              timevalue_tmp.deserialize(i)
              @DataInfoList << timevalue_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeScreenshotTask请求参数结构体
      class DescribeScreenshotTaskRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 查询任务开始时间，Unix 时间戳。设置时间不早于当前时间之前90天的时间，且查询时间跨度不超过一周。
        # @type StartTime: Integer
        # @param EndTime: 查询任务结束时间，Unix 时间戳。EndTime 必须大于 StartTime，设置时间不早于当前时间之前90天的时间，且查询时间跨度不超过一周。（注意：任务开始结束时间必须在查询时间范围内）。
        # @type EndTime: Integer
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param AppName: 推流路径。
        # @type AppName: String
        # @param ScrollToken: 翻页标识，分批拉取时使用：当单次请求无法拉取所有数据，接口将会返回 ScrollToken，下一次请求携带该 Token，将会从下一条记录开始获取。
        # @type ScrollToken: String

        attr_accessor :StartTime, :EndTime, :StreamName, :DomainName, :AppName, :ScrollToken

        def initialize(starttime=nil, endtime=nil, streamname=nil, domainname=nil, appname=nil, scrolltoken=nil)
          @StartTime = starttime
          @EndTime = endtime
          @StreamName = streamname
          @DomainName = domainname
          @AppName = appname
          @ScrollToken = scrolltoken
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @StreamName = params['StreamName']
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @ScrollToken = params['ScrollToken']
        end
      end

      # DescribeScreenshotTask返回参数结构体
      class DescribeScreenshotTaskResponse < TencentCloud::Common::AbstractModel
        # @param ScrollToken: 翻页标识，当请求未返回所有数据，该字段表示下一条记录的 Token。当该字段为空，说明已无更多数据。
        # @type ScrollToken: String
        # @param TaskList: 截图任务列表。当该字段为空，说明已返回所有数据。
        # @type TaskList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ScrollToken, :TaskList, :RequestId

        def initialize(scrolltoken=nil, tasklist=nil, requestid=nil)
          @ScrollToken = scrolltoken
          @TaskList = tasklist
          @RequestId = requestid
        end

        def deserialize(params)
          @ScrollToken = params['ScrollToken']
          unless params['TaskList'].nil?
            @TaskList = []
            params['TaskList'].each do |i|
              screenshottask_tmp = ScreenshotTask.new
              screenshottask_tmp.deserialize(i)
              @TaskList << screenshottask_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeStreamDayPlayInfoList请求参数结构体
      class DescribeStreamDayPlayInfoListRequest < TencentCloud::Common::AbstractModel
        # @param DayTime: 日期，格式：YYYY-mm-dd。
        # 第二天凌晨3点出昨天的数据，建议在这个时间点之后查询最新数据。支持最近3个月的数据查询。
        # @type DayTime: String
        # @param PlayDomain: 播放域名。
        # @type PlayDomain: String
        # @param PageNum: 页号，范围[1,1000]，默认值是1。
        # @type PageNum: Integer
        # @param PageSize: 每页个数，范围[100,1000]，默认值是1000。
        # @type PageSize: Integer
        # @param MainlandOrOversea: 可选值：
        # Mainland：查询国内数据，
        # Oversea：则查询国外数据，
        # 默认：查询国内+国外的数据。
        # @type MainlandOrOversea: String
        # @param ServiceName: 服务名称，可选值包括LVB(标准直播)，LEB(快直播)，不填则查LVB+LEB总值。
        # @type ServiceName: String

        attr_accessor :DayTime, :PlayDomain, :PageNum, :PageSize, :MainlandOrOversea, :ServiceName

        def initialize(daytime=nil, playdomain=nil, pagenum=nil, pagesize=nil, mainlandoroversea=nil, servicename=nil)
          @DayTime = daytime
          @PlayDomain = playdomain
          @PageNum = pagenum
          @PageSize = pagesize
          @MainlandOrOversea = mainlandoroversea
          @ServiceName = servicename
        end

        def deserialize(params)
          @DayTime = params['DayTime']
          @PlayDomain = params['PlayDomain']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @MainlandOrOversea = params['MainlandOrOversea']
          @ServiceName = params['ServiceName']
        end
      end

      # DescribeStreamDayPlayInfoList返回参数结构体
      class DescribeStreamDayPlayInfoListResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 播放数据信息列表。
        # @type DataInfoList: Array
        # @param TotalNum: 总数量。
        # @type TotalNum: Integer
        # @param TotalPage: 总页数。
        # @type TotalPage: Integer
        # @param PageNum: 当前数据所处页码。
        # @type PageNum: Integer
        # @param PageSize: 每页个数。
        # @type PageSize: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :TotalNum, :TotalPage, :PageNum, :PageSize, :RequestId

        def initialize(datainfolist=nil, totalnum=nil, totalpage=nil, pagenum=nil, pagesize=nil, requestid=nil)
          @DataInfoList = datainfolist
          @TotalNum = totalnum
          @TotalPage = totalpage
          @PageNum = pagenum
          @PageSize = pagesize
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              playdatainfobystream_tmp = PlayDataInfoByStream.new
              playdatainfobystream_tmp.deserialize(i)
              @DataInfoList << playdatainfobystream_tmp
            end
          end
          @TotalNum = params['TotalNum']
          @TotalPage = params['TotalPage']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @RequestId = params['RequestId']
        end
      end

      # DescribeStreamPackageIngestStatistics请求参数结构体
      class DescribeStreamPackageIngestStatisticsRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>查询起始时间，RFC3339 格式，如2026-08-24T00:00:00+08:00</p>
        # @type StartTime: String
        # @param EndTime: <p>查询结束时间，RFC3339 格式，如 2026-08-24T00:00:00+08:00；必须晚于 StartTime</p>
        # @type EndTime: String
        # @param ChannelIds: <p>频道ID列表，不传则查全部频道</p>
        # @type ChannelIds: Array
        # @param Types: <p>频道类型过滤，枚举值：LiveChannel、SSAI、FASTChannel</p>
        # @type Types: Array
        # @param Dimension: <p>维度，false(默认): summary 汇总模式；true: detail 明细模式（按时间拆分），当为false时粒度不生效</p>
        # @type Dimension: Boolean
        # @param Granularity: <p>时间粒度（分钟），支持5（默认）/ 60 / 1440</p>
        # @type Granularity: Integer

        attr_accessor :StartTime, :EndTime, :ChannelIds, :Types, :Dimension, :Granularity

        def initialize(starttime=nil, endtime=nil, channelids=nil, types=nil, dimension=nil, granularity=nil)
          @StartTime = starttime
          @EndTime = endtime
          @ChannelIds = channelids
          @Types = types
          @Dimension = dimension
          @Granularity = granularity
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @ChannelIds = params['ChannelIds']
          @Types = params['Types']
          @Dimension = params['Dimension']
          @Granularity = params['Granularity']
        end
      end

      # DescribeStreamPackageIngestStatistics返回参数结构体
      class DescribeStreamPackageIngestStatisticsResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: <p>输入流量数据</p>
        # @type DataInfoList: Array
        # @param TotalIngest: <p>总输入用量</p>
        # @type TotalIngest: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :TotalIngest, :RequestId

        def initialize(datainfolist=nil, totalingest=nil, requestid=nil)
          @DataInfoList = datainfolist
          @TotalIngest = totalingest
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              ingeststatisticsdatainfo_tmp = IngestStatisticsDataInfo.new
              ingeststatisticsdatainfo_tmp.deserialize(i)
              @DataInfoList << ingeststatisticsdatainfo_tmp
            end
          end
          @TotalIngest = params['TotalIngest']
          @RequestId = params['RequestId']
        end
      end

      # DescribeStreamPackageOutputStatistics请求参数结构体
      class DescribeStreamPackageOutputStatisticsRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>查询起始时间，RFC3339 格式，如 2026-08-24T00:00:00+08:00</p>
        # @type StartTime: String
        # @param EndTime: <p>查询结束时间，RFC3339 格式，如 2026-08-24T00:00:00+08:00；必须晚于 StartTime</p>
        # @type EndTime: String
        # @param ChannelIds: <p>频道ID列表，不传则查全部频道</p>
        # @type ChannelIds: Array
        # @param Types: <p>频道类型过滤，枚举值：LiveChannel</p>
        # @type Types: Array
        # @param Dimension: <p>维度，false(默认): summary 汇总模式；true: detail 明细模式（按时间拆分），当为false时粒度不生效</p>
        # @type Dimension: Boolean
        # @param Granularity: <p>时间粒度（分钟），支持5（默认）/ 60 / 1440</p>
        # @type Granularity: Integer

        attr_accessor :StartTime, :EndTime, :ChannelIds, :Types, :Dimension, :Granularity

        def initialize(starttime=nil, endtime=nil, channelids=nil, types=nil, dimension=nil, granularity=nil)
          @StartTime = starttime
          @EndTime = endtime
          @ChannelIds = channelids
          @Types = types
          @Dimension = dimension
          @Granularity = granularity
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @ChannelIds = params['ChannelIds']
          @Types = params['Types']
          @Dimension = params['Dimension']
          @Granularity = params['Granularity']
        end
      end

      # DescribeStreamPackageOutputStatistics返回参数结构体
      class DescribeStreamPackageOutputStatisticsResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: <p>输出流量统计</p>
        # @type DataInfoList: Array
        # @param TotalOutput: <p>输出总用量</p>
        # @type TotalOutput: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :TotalOutput, :RequestId

        def initialize(datainfolist=nil, totaloutput=nil, requestid=nil)
          @DataInfoList = datainfolist
          @TotalOutput = totaloutput
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              outputstatisticsdatainfo_tmp = OutputStatisticsDataInfo.new
              outputstatisticsdatainfo_tmp.deserialize(i)
              @DataInfoList << outputstatisticsdatainfo_tmp
            end
          end
          @TotalOutput = params['TotalOutput']
          @RequestId = params['RequestId']
        end
      end

      # DescribeStreamPackageRemuxStatistics请求参数结构体
      class DescribeStreamPackageRemuxStatisticsRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>查询起始时间，RFC3339 格式，如 2026-08-24T00:00:00+08:00</p>
        # @type StartTime: String
        # @param EndTime: <p>查询结束时间，RFC3339 格式，如 2026-08-24T00:00:00+08:00；必须晚于 StartTime</p>
        # @type EndTime: String
        # @param ChannelIds: <p>频道ID列表，不传则查全部频道</p>
        # @type ChannelIds: Array
        # @param Dimension: <p>维度，false(默认): summary 汇总模式；true: detail 明细模式（按时间拆分），当为false时粒度不生效</p>
        # @type Dimension: Boolean
        # @param Granularity: <p>时间粒度（分钟），支持5（默认）/ 60 / 1440</p>
        # @type Granularity: Integer

        attr_accessor :StartTime, :EndTime, :ChannelIds, :Dimension, :Granularity

        def initialize(starttime=nil, endtime=nil, channelids=nil, dimension=nil, granularity=nil)
          @StartTime = starttime
          @EndTime = endtime
          @ChannelIds = channelids
          @Dimension = dimension
          @Granularity = granularity
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @ChannelIds = params['ChannelIds']
          @Dimension = params['Dimension']
          @Granularity = params['Granularity']
        end
      end

      # DescribeStreamPackageRemuxStatistics返回参数结构体
      class DescribeStreamPackageRemuxStatisticsResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: <p>封装用量数据</p>
        # @type DataInfoList: Array
        # @param TotalRemux: <p>封装总用量</p>
        # @type TotalRemux: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :TotalRemux, :RequestId

        def initialize(datainfolist=nil, totalremux=nil, requestid=nil)
          @DataInfoList = datainfolist
          @TotalRemux = totalremux
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              remuxstatisticsdatainfo_tmp = RemuxStatisticsDataInfo.new
              remuxstatisticsdatainfo_tmp.deserialize(i)
              @DataInfoList << remuxstatisticsdatainfo_tmp
            end
          end
          @TotalRemux = params['TotalRemux']
          @RequestId = params['RequestId']
        end
      end

      # DescribeStreamPlayInfoList请求参数结构体
      class DescribeStreamPlayInfoListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>起始时间点，接口查询支持两种时间格式：<br>1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见IOS日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I<br>2）yyyy-MM-dd HH:mm:ss：使用此格式时，默认代表北京时间。<br>开始时间和结束时间的格式需要保持一致。</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间点，接口查询支持两种时间格式：<br>1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见IOS日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I<br>2）yyyy-MM-dd HH:mm:ss：使用此格式时，默认代表北京时间。<br>开始时间和结束时间的格式需要保持一致。结束时间和开始时间跨度不支持超过24小时，支持距当前时间一个月内的数据查询。</p>
        # @type EndTime: String
        # @param PlayDomain: <p>播放域名，<br>若不填，则为查询所有播放域名的在线流数据。</p>
        # @type PlayDomain: String
        # @param StreamName: <p>流名称，精确匹配。<br>若不填，则为查询总体播放数据。</p>
        # @type StreamName: String
        # @param AppName: <p>该参数暂不可用。</p>
        # @type AppName: String
        # @param ServiceName: <p>服务名称，可选值包括LVB(标准直播)，LEB(快直播)，不填则查LVB+LEB总值。</p>
        # @type ServiceName: String

        attr_accessor :StartTime, :EndTime, :PlayDomain, :StreamName, :AppName, :ServiceName

        def initialize(starttime=nil, endtime=nil, playdomain=nil, streamname=nil, appname=nil, servicename=nil)
          @StartTime = starttime
          @EndTime = endtime
          @PlayDomain = playdomain
          @StreamName = streamname
          @AppName = appname
          @ServiceName = servicename
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PlayDomain = params['PlayDomain']
          @StreamName = params['StreamName']
          @AppName = params['AppName']
          @ServiceName = params['ServiceName']
        end
      end

      # DescribeStreamPlayInfoList返回参数结构体
      class DescribeStreamPlayInfoListResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: <p>统计信息列表，时间粒度是1分钟。</p>
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :RequestId

        def initialize(datainfolist=nil, requestid=nil)
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              daystreamplayinfo_tmp = DayStreamPlayInfo.new
              daystreamplayinfo_tmp.deserialize(i)
              @DataInfoList << daystreamplayinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeStreamPushInfoList请求参数结构体
      class DescribeStreamPushInfoListRequest < TencentCloud::Common::AbstractModel
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param StartTime: 起始时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # @type StartTime: String
        # @param EndTime: 结束时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # 支持查询最近7天数据，建议查询时间跨度在3小时之内。
        # @type EndTime: String
        # @param PushDomain: 推流域名。
        # @type PushDomain: String
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # @type AppName: String

        attr_accessor :StreamName, :StartTime, :EndTime, :PushDomain, :AppName

        def initialize(streamname=nil, starttime=nil, endtime=nil, pushdomain=nil, appname=nil)
          @StreamName = streamname
          @StartTime = starttime
          @EndTime = endtime
          @PushDomain = pushdomain
          @AppName = appname
        end

        def deserialize(params)
          @StreamName = params['StreamName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PushDomain = params['PushDomain']
          @AppName = params['AppName']
        end
      end

      # DescribeStreamPushInfoList返回参数结构体
      class DescribeStreamPushInfoListResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 返回的数据列表。
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :RequestId

        def initialize(datainfolist=nil, requestid=nil)
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              pushqualitydata_tmp = PushQualityData.new
              pushqualitydata_tmp.deserialize(i)
              @DataInfoList << pushqualitydata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSubtitleTemplate请求参数结构体
      class DescribeSubtitleTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 ID 。</p>
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DescribeSubtitleTemplate返回参数结构体
      class DescribeSubtitleTemplateResponse < TencentCloud::Common::AbstractModel
        # @param SubtitleTemplate: <p>字幕模板。</p>
        # @type SubtitleTemplate: :class:`Tencentcloud::Live.v20180801.models.SubtitleTemplate`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SubtitleTemplate, :RequestId

        def initialize(subtitletemplate=nil, requestid=nil)
          @SubtitleTemplate = subtitletemplate
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SubtitleTemplate'].nil?
            @SubtitleTemplate = SubtitleTemplate.new
            @SubtitleTemplate.deserialize(params['SubtitleTemplate'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSubtitleTemplates请求参数结构体
      class DescribeSubtitleTemplatesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeSubtitleTemplates返回参数结构体
      class DescribeSubtitleTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param SubtitleTemplates: <p>字幕模板列表。</p>
        # @type SubtitleTemplates: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SubtitleTemplates, :RequestId

        def initialize(subtitletemplates=nil, requestid=nil)
          @SubtitleTemplates = subtitletemplates
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SubtitleTemplates'].nil?
            @SubtitleTemplates = []
            params['SubtitleTemplates'].each do |i|
              subtitletemplate_tmp = SubtitleTemplate.new
              subtitletemplate_tmp.deserialize(i)
              @SubtitleTemplates << subtitletemplate_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTimeShiftRecordDetail请求参数结构体
      class DescribeTimeShiftRecordDetailRequest < TencentCloud::Common::AbstractModel
        # @param Domain: 推流域名。
        # @type Domain: String
        # @param AppName: 推流路径。
        # @type AppName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param StartTime: 查询范围起始时间，Unix 时间戳。
        # @type StartTime: Integer
        # @param EndTime: 查询范围终止时间，Unix 时间戳。
        # @type EndTime: Integer
        # @param DomainGroup: 推流域名所属组，没有域名组或者域名组为空字符串可不填。
        # @type DomainGroup: String
        # @param TransCodeId: 转码模板ID，转码模板ID为0可不填。
        # @type TransCodeId: Integer

        attr_accessor :Domain, :AppName, :StreamName, :StartTime, :EndTime, :DomainGroup, :TransCodeId

        def initialize(domain=nil, appname=nil, streamname=nil, starttime=nil, endtime=nil, domaingroup=nil, transcodeid=nil)
          @Domain = domain
          @AppName = appname
          @StreamName = streamname
          @StartTime = starttime
          @EndTime = endtime
          @DomainGroup = domaingroup
          @TransCodeId = transcodeid
        end

        def deserialize(params)
          @Domain = params['Domain']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @DomainGroup = params['DomainGroup']
          @TransCodeId = params['TransCodeId']
        end
      end

      # DescribeTimeShiftRecordDetail返回参数结构体
      class DescribeTimeShiftRecordDetailResponse < TencentCloud::Common::AbstractModel
        # @param RecordList: 时移录制会话数组。
        # @type RecordList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RecordList, :RequestId

        def initialize(recordlist=nil, requestid=nil)
          @RecordList = recordlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RecordList'].nil?
            @RecordList = []
            params['RecordList'].each do |i|
              timeshiftrecord_tmp = TimeShiftRecord.new
              timeshiftrecord_tmp.deserialize(i)
              @RecordList << timeshiftrecord_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTimeShiftStreamList请求参数结构体
      class DescribeTimeShiftStreamListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 查询范围起始时间，Unix 时间戳。
        # @type StartTime: Integer
        # @param EndTime: 查询范围结束时间，Unix 时间戳。
        # @type EndTime: Integer
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param Domain: 推流域名。
        # @type Domain: String
        # @param DomainGroup: 推流域名所属域名组。
        # @type DomainGroup: String
        # @param PageSize: 用户指定要返回的最大结果数，取值范围[0,100]，不指定或者指定为0时，API
        # 默认值为100。指定超过100时，API 强制使用100。指定值为负数时，接口返回错误。
        # @type PageSize: Integer
        # @param PageNum: 指定拉取的页码，不传时默认为1。
        # @type PageNum: Integer

        attr_accessor :StartTime, :EndTime, :StreamName, :Domain, :DomainGroup, :PageSize, :PageNum

        def initialize(starttime=nil, endtime=nil, streamname=nil, domain=nil, domaingroup=nil, pagesize=nil, pagenum=nil)
          @StartTime = starttime
          @EndTime = endtime
          @StreamName = streamname
          @Domain = domain
          @DomainGroup = domaingroup
          @PageSize = pagesize
          @PageNum = pagenum
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @StreamName = params['StreamName']
          @Domain = params['Domain']
          @DomainGroup = params['DomainGroup']
          @PageSize = params['PageSize']
          @PageNum = params['PageNum']
        end
      end

      # DescribeTimeShiftStreamList返回参数结构体
      class DescribeTimeShiftStreamListResponse < TencentCloud::Common::AbstractModel
        # @param TotalSize: 时间段内所有的数据量。
        # @type TotalSize: Integer
        # @param StreamList: 流列表。
        # @type StreamList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalSize, :StreamList, :RequestId

        def initialize(totalsize=nil, streamlist=nil, requestid=nil)
          @TotalSize = totalsize
          @StreamList = streamlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalSize = params['TotalSize']
          unless params['StreamList'].nil?
            @StreamList = []
            params['StreamList'].each do |i|
              timeshiftstreaminfo_tmp = TimeShiftStreamInfo.new
              timeshiftstreaminfo_tmp.deserialize(i)
              @StreamList << timeshiftstreaminfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTopClientIpSumInfoList请求参数结构体
      class DescribeTopClientIpSumInfoListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # @type StartTime: String
        # @param EndTime: 结束时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#:~:text=I-,ISO,-%E6%97%A5%E6%9C%9F%E6%A0%BC%E5%BC%8F)。
        # 时间跨度在[0,4小时]，支持最近1天数据查询。
        # @type EndTime: String
        # @param PlayDomains: 播放域名，默认为不填，表示求总体数据。
        # @type PlayDomains: Array
        # @param PageNum: 页号，范围是[1,1000]，默认值是1。
        # @type PageNum: Integer
        # @param PageSize: 每页个数，范围是[1,1000]，默认值是20。
        # @type PageSize: Integer
        # @param OrderParam: 排序指标，可选值包括TotalRequest（默认值），FailedRequest,TotalFlux。
        # @type OrderParam: String
        # @param MainlandOrOversea: 地域，可选值：Mainland，Oversea，China，Foreign，Global（默认值）；如果为空，查询总的数据；如果为“Mainland”，查询中国大陆的数据；如果为“Oversea”，则查询中国大陆以外的数据；如果为China，查询中国的数据（包括港澳台）；如果为Foreign，查询国外的数据（不包括港澳台）。
        # @type MainlandOrOversea: String
        # @param OutLanguage: 输出字段使用的语言，可选值：Chinese（默认值），English；目前国家，省份和运营商支持多语言。
        # @type OutLanguage: String

        attr_accessor :StartTime, :EndTime, :PlayDomains, :PageNum, :PageSize, :OrderParam, :MainlandOrOversea, :OutLanguage

        def initialize(starttime=nil, endtime=nil, playdomains=nil, pagenum=nil, pagesize=nil, orderparam=nil, mainlandoroversea=nil, outlanguage=nil)
          @StartTime = starttime
          @EndTime = endtime
          @PlayDomains = playdomains
          @PageNum = pagenum
          @PageSize = pagesize
          @OrderParam = orderparam
          @MainlandOrOversea = mainlandoroversea
          @OutLanguage = outlanguage
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PlayDomains = params['PlayDomains']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @OrderParam = params['OrderParam']
          @MainlandOrOversea = params['MainlandOrOversea']
          @OutLanguage = params['OutLanguage']
        end
      end

      # DescribeTopClientIpSumInfoList返回参数结构体
      class DescribeTopClientIpSumInfoListResponse < TencentCloud::Common::AbstractModel
        # @param PageNum: 页号，范围是[1,1000]，默认值是1。
        # @type PageNum: Integer
        # @param PageSize: 每页个数，范围是[1,1000]，默认值是20。
        # @type PageSize: Integer
        # @param OrderParam: 排序指标，可选值包括”TotalRequest”，”FailedRequest”,“TotalFlux”。
        # @type OrderParam: String
        # @param TotalNum: 记录总数。
        # @type TotalNum: Integer
        # @param TotalPage: 记录总页数。
        # @type TotalPage: Integer
        # @param DataInfoList: 数据内容。
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PageNum, :PageSize, :OrderParam, :TotalNum, :TotalPage, :DataInfoList, :RequestId

        def initialize(pagenum=nil, pagesize=nil, orderparam=nil, totalnum=nil, totalpage=nil, datainfolist=nil, requestid=nil)
          @PageNum = pagenum
          @PageSize = pagesize
          @OrderParam = orderparam
          @TotalNum = totalnum
          @TotalPage = totalpage
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @OrderParam = params['OrderParam']
          @TotalNum = params['TotalNum']
          @TotalPage = params['TotalPage']
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              clientipplaysuminfo_tmp = ClientIpPlaySumInfo.new
              clientipplaysuminfo_tmp.deserialize(i)
              @DataInfoList << clientipplaysuminfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTranscodeTaskNum请求参数结构体
      class DescribeTranscodeTaskNumRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间，格式：yyyy-mm-dd HH:MM:SS。
        # @type StartTime: String
        # @param EndTime: 结束时间，格式：yyyy-mm-dd HH:MM:SS。
        # @type EndTime: String
        # @param PushDomains: 推流域名列表，不填表示总体数据。
        # @type PushDomains: Array

        attr_accessor :StartTime, :EndTime, :PushDomains

        def initialize(starttime=nil, endtime=nil, pushdomains=nil)
          @StartTime = starttime
          @EndTime = endtime
          @PushDomains = pushdomains
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PushDomains = params['PushDomains']
        end
      end

      # DescribeTranscodeTaskNum返回参数结构体
      class DescribeTranscodeTaskNumResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 任务数列表。
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :RequestId

        def initialize(datainfolist=nil, requestid=nil)
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              transcodetasknum_tmp = TranscodeTaskNum.new
              transcodetasknum_tmp.deserialize(i)
              @DataInfoList << transcodetasknum_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUploadStreamNums请求参数结构体
      class DescribeUploadStreamNumsRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间点，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见IOS日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # @type StartTime: String
        # @param EndTime: 结束时间点，接口查询支持两种时间格式：
        # 1）YYYY-MM-DDThh:mm:ssZ：UTC时间格式，详见IOS日期格式说明文档: https://cloud.tencent.com/document/product/266/11732#I
        # 2）YYYY-MM-DD hh:mm:ss：使用此格式时，默认代表北京时间。
        # 起始和结束时间跨度不支持超过31天。支持最近31天的数据查询
        # @type EndTime: String
        # @param Domains: 直播域名，若不填，表示总体数据。
        # @type Domains: Array
        # @param Granularity: 数据粒度，支持如下粒度：
        # 5：5分钟粒度，（跨度不支持超过1天），
        # 1440：天粒度（跨度不支持超过一个月）。
        # 默认值：5。
        # @type Granularity: Integer

        attr_accessor :StartTime, :EndTime, :Domains, :Granularity

        def initialize(starttime=nil, endtime=nil, domains=nil, granularity=nil)
          @StartTime = starttime
          @EndTime = endtime
          @Domains = domains
          @Granularity = granularity
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Domains = params['Domains']
          @Granularity = params['Granularity']
        end
      end

      # DescribeUploadStreamNums返回参数结构体
      class DescribeUploadStreamNumsResponse < TencentCloud::Common::AbstractModel
        # @param DataInfoList: 明细数据信息
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataInfoList, :RequestId

        def initialize(datainfolist=nil, requestid=nil)
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              concurrentrecordstreamnum_tmp = ConcurrentRecordStreamNum.new
              concurrentrecordstreamnum_tmp.deserialize(i)
              @DataInfoList << concurrentrecordstreamnum_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeVisitTopSumInfoList请求参数结构体
      class DescribeVisitTopSumInfoListRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 起始时间点，格式为yyyy-mm-dd HH:MM:SS。
        # @type StartTime: String
        # @param EndTime: 结束时间点，格式为yyyy-mm-dd HH:MM:SS
        # 时间跨度在(0,4小时]，支持最近1天数据查询。
        # @type EndTime: String
        # @param TopIndex: 峰值指标，可选值包括”Domain”，”StreamId”。
        # @type TopIndex: String
        # @param PlayDomains: 播放域名，默认为不填，表示求总体数据。
        # @type PlayDomains: Array
        # @param PageNum: 页号，
        # 范围是[1,1000]，
        # 默认值是1。
        # @type PageNum: Integer
        # @param PageSize: 每页个数，范围是[1,1000]，
        # 默认值是20。
        # @type PageSize: Integer
        # @param OrderParam: 排序指标，可选值包括” AvgFluxPerSecond”，”TotalRequest”（默认）,“TotalFlux”。
        # @type OrderParam: String

        attr_accessor :StartTime, :EndTime, :TopIndex, :PlayDomains, :PageNum, :PageSize, :OrderParam

        def initialize(starttime=nil, endtime=nil, topindex=nil, playdomains=nil, pagenum=nil, pagesize=nil, orderparam=nil)
          @StartTime = starttime
          @EndTime = endtime
          @TopIndex = topindex
          @PlayDomains = playdomains
          @PageNum = pagenum
          @PageSize = pagesize
          @OrderParam = orderparam
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @TopIndex = params['TopIndex']
          @PlayDomains = params['PlayDomains']
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @OrderParam = params['OrderParam']
        end
      end

      # DescribeVisitTopSumInfoList返回参数结构体
      class DescribeVisitTopSumInfoListResponse < TencentCloud::Common::AbstractModel
        # @param PageNum: 页号，
        # 范围是[1,1000]，
        # 默认值是1。
        # @type PageNum: Integer
        # @param PageSize: 每页个数，范围是[1,1000]，
        # 默认值是20。
        # @type PageSize: Integer
        # @param TopIndex: 峰值指标，可选值包括”Domain”，”StreamId”。
        # @type TopIndex: String
        # @param OrderParam: 排序指标，可选值包括” AvgFluxPerSecond”(按每秒平均流量排序)，”TotalRequest”（默认，按总请求数排序）,“TotalFlux”（按总流量排序）。
        # @type OrderParam: String
        # @param TotalNum: 记录总数。
        # @type TotalNum: Integer
        # @param TotalPage: 记录总页数。
        # @type TotalPage: Integer
        # @param DataInfoList: 数据内容。
        # @type DataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PageNum, :PageSize, :TopIndex, :OrderParam, :TotalNum, :TotalPage, :DataInfoList, :RequestId

        def initialize(pagenum=nil, pagesize=nil, topindex=nil, orderparam=nil, totalnum=nil, totalpage=nil, datainfolist=nil, requestid=nil)
          @PageNum = pagenum
          @PageSize = pagesize
          @TopIndex = topindex
          @OrderParam = orderparam
          @TotalNum = totalnum
          @TotalPage = totalpage
          @DataInfoList = datainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @TopIndex = params['TopIndex']
          @OrderParam = params['OrderParam']
          @TotalNum = params['TotalNum']
          @TotalPage = params['TotalPage']
          unless params['DataInfoList'].nil?
            @DataInfoList = []
            params['DataInfoList'].each do |i|
              playsumstatinfo_tmp = PlaySumStatInfo.new
              playsumstatinfo_tmp.deserialize(i)
              @DataInfoList << playsumstatinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 媒体诊断结果，包含断流信息、低帧率信息等
      class DiagnoseResult < TencentCloud::Common::AbstractModel
        # @param StreamBrokenResults: 断流信息
        # @type StreamBrokenResults: Array
        # @param LowFrameRateResults: 低帧率信息
        # @type LowFrameRateResults: Array
        # @param StreamFormatResults: 流格式诊断信息
        # @type StreamFormatResults: Array

        attr_accessor :StreamBrokenResults, :LowFrameRateResults, :StreamFormatResults

        def initialize(streambrokenresults=nil, lowframerateresults=nil, streamformatresults=nil)
          @StreamBrokenResults = streambrokenresults
          @LowFrameRateResults = lowframerateresults
          @StreamFormatResults = streamformatresults
        end

        def deserialize(params)
          @StreamBrokenResults = params['StreamBrokenResults']
          @LowFrameRateResults = params['LowFrameRateResults']
          @StreamFormatResults = params['StreamFormatResults']
        end
      end

      # 域名证书信息
      class DomainCertInfo < TencentCloud::Common::AbstractModel
        # @param CertId: <p>证书Id。</p>
        # @type CertId: Integer
        # @param CertName: <p>证书名称。</p>
        # @type CertName: String
        # @param Description: <p>描述信息。</p>
        # @type Description: String
        # @param CreateTime: <p>创建时间，UTC格式。<br>注：此字段为北京时间（UTC+8时区）。</p>
        # @type CreateTime: String
        # @param HttpsCrt: <p>证书内容。</p>
        # @type HttpsCrt: String
        # @param CertType: <p>证书类型。<br>0：用户添加证书，<br>1：腾讯云托管证书。</p>
        # @type CertType: Integer
        # @param CertExpireTime: <p>证书过期时间，UTC格式。<br>注：此字段为北京时间（UTC+8时区）。</p>
        # @type CertExpireTime: String
        # @param DomainName: <p>使用此证书的域名名称。</p>
        # @type DomainName: String
        # @param Status: <p>证书状态。</p>
        # @type Status: Integer
        # @param CertDomains: <p>证书本身标识的域名列表。<br>比如: [&quot;*.x.com&quot;]</p>
        # @type CertDomains: Array
        # @param CloudCertId: <p>腾讯云ssl的证书Id</p>
        # @type CloudCertId: String

        attr_accessor :CertId, :CertName, :Description, :CreateTime, :HttpsCrt, :CertType, :CertExpireTime, :DomainName, :Status, :CertDomains, :CloudCertId

        def initialize(certid=nil, certname=nil, description=nil, createtime=nil, httpscrt=nil, certtype=nil, certexpiretime=nil, domainname=nil, status=nil, certdomains=nil, cloudcertid=nil)
          @CertId = certid
          @CertName = certname
          @Description = description
          @CreateTime = createtime
          @HttpsCrt = httpscrt
          @CertType = certtype
          @CertExpireTime = certexpiretime
          @DomainName = domainname
          @Status = status
          @CertDomains = certdomains
          @CloudCertId = cloudcertid
        end

        def deserialize(params)
          @CertId = params['CertId']
          @CertName = params['CertName']
          @Description = params['Description']
          @CreateTime = params['CreateTime']
          @HttpsCrt = params['HttpsCrt']
          @CertType = params['CertType']
          @CertExpireTime = params['CertExpireTime']
          @DomainName = params['DomainName']
          @Status = params['Status']
          @CertDomains = params['CertDomains']
          @CloudCertId = params['CloudCertId']
        end
      end

      # 每个域名的统计信息。
      class DomainDetailInfo < TencentCloud::Common::AbstractModel
        # @param MainlandOrOversea: 国内还是国外:
        # Mainland: 表示国内数据。
        # Oversea: 表示国外数据。
        # @type MainlandOrOversea: String
        # @param Bandwidth: 带宽，单位: Mbps。
        # @type Bandwidth: Float
        # @param Flux: 流量，单位: MB。
        # @type Flux: Float
        # @param Online: 人数。
        # @type Online: Integer
        # @param Request: 请求数。
        # @type Request: Integer

        attr_accessor :MainlandOrOversea, :Bandwidth, :Flux, :Online, :Request

        def initialize(mainlandoroversea=nil, bandwidth=nil, flux=nil, online=nil, request=nil)
          @MainlandOrOversea = mainlandoroversea
          @Bandwidth = bandwidth
          @Flux = flux
          @Online = online
          @Request = request
        end

        def deserialize(params)
          @MainlandOrOversea = params['MainlandOrOversea']
          @Bandwidth = params['Bandwidth']
          @Flux = params['Flux']
          @Online = params['Online']
          @Request = params['Request']
        end
      end

      # 直播域名信息
      class DomainInfo < TencentCloud::Common::AbstractModel
        # @param Name: <p>直播域名。</p>
        # @type Name: String
        # @param Type: <p>域名类型:<br>0: 推流。<br>1: 播放。</p>
        # @type Type: Integer
        # @param Status: <p>域名状态:<br>0: 停用。<br>1: 启用。</p>
        # @type Status: Integer
        # @param CreateTime: <p>添加时间。<br>注：此字段为北京时间（UTC+8时区）。</p>
        # @type CreateTime: String
        # @param BCName: <p>是否有 CName 到固定规则域名:<br>0: 否。<br>1: 是。</p>
        # @type BCName: Integer
        # @param TargetDomain: <p>cname 对应的域名。</p>
        # @type TargetDomain: String
        # @param PlayType: <p>播放区域，只在 Type=1 时该参数有意义。<br>1: 国内。<br>2: 全球。<br>3: 海外。</p>
        # @type PlayType: Integer
        # @param IsDelayLive: <p>是否慢直播:<br>0: 普通直播。<br>1: 慢直播。</p>
        # @type IsDelayLive: Integer
        # @param CurrentCName: <p>当前客户使用的 cname 信息。</p>
        # @type CurrentCName: String
        # @param RentTag: <p>失效参数，可忽略。</p>
        # @type RentTag: Integer
        # @param RentExpireTime: <p>失效参数，可忽略。<br>注：此字段为北京时间（UTC+8时区）。</p>
        # @type RentExpireTime: String
        # @param IsMiniProgramLive: <p>0: 标准直播。<br>1: 小程序直播。</p>
        # @type IsMiniProgramLive: Integer

        attr_accessor :Name, :Type, :Status, :CreateTime, :BCName, :TargetDomain, :PlayType, :IsDelayLive, :CurrentCName, :RentTag, :RentExpireTime, :IsMiniProgramLive

        def initialize(name=nil, type=nil, status=nil, createtime=nil, bcname=nil, targetdomain=nil, playtype=nil, isdelaylive=nil, currentcname=nil, renttag=nil, rentexpiretime=nil, isminiprogramlive=nil)
          @Name = name
          @Type = type
          @Status = status
          @CreateTime = createtime
          @BCName = bcname
          @TargetDomain = targetdomain
          @PlayType = playtype
          @IsDelayLive = isdelaylive
          @CurrentCName = currentcname
          @RentTag = renttag
          @RentExpireTime = rentexpiretime
          @IsMiniProgramLive = isminiprogramlive
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @BCName = params['BCName']
          @TargetDomain = params['TargetDomain']
          @PlayType = params['PlayType']
          @IsDelayLive = params['IsDelayLive']
          @CurrentCName = params['CurrentCName']
          @RentTag = params['RentTag']
          @RentExpireTime = params['RentExpireTime']
          @IsMiniProgramLive = params['IsMiniProgramLive']
        end
      end

      # 多个域名信息列表
      class DomainInfoList < TencentCloud::Common::AbstractModel
        # @param Domain: 域名。
        # @type Domain: String
        # @param DetailInfoList: 明细信息。
        # @type DetailInfoList: Array

        attr_accessor :Domain, :DetailInfoList

        def initialize(domain=nil, detailinfolist=nil)
          @Domain = domain
          @DetailInfoList = detailinfolist
        end

        def deserialize(params)
          @Domain = params['Domain']
          unless params['DetailInfoList'].nil?
            @DetailInfoList = []
            params['DetailInfoList'].each do |i|
              domaindetailinfo_tmp = DomainDetailInfo.new
              domaindetailinfo_tmp.deserialize(i)
              @DetailInfoList << domaindetailinfo_tmp
            end
          end
        end
      end

      # DropLiveStream请求参数结构体
      class DropLiveStreamRequest < TencentCloud::Common::AbstractModel
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param DomainName: 您的推流域名。
        # @type DomainName: String
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # @type AppName: String

        attr_accessor :StreamName, :DomainName, :AppName

        def initialize(streamname=nil, domainname=nil, appname=nil)
          @StreamName = streamname
          @DomainName = domainname
          @AppName = appname
        end

        def deserialize(params)
          @StreamName = params['StreamName']
          @DomainName = params['DomainName']
          @AppName = params['AppName']
        end
      end

      # DropLiveStream返回参数结构体
      class DropLiveStreamResponse < TencentCloud::Common::AbstractModel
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

      # EnableLiveDomain请求参数结构体
      class EnableLiveDomainRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 待启用的直播域名。
        # @type DomainName: String

        attr_accessor :DomainName

        def initialize(domainname=nil)
          @DomainName = domainname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
        end
      end

      # EnableLiveDomain返回参数结构体
      class EnableLiveDomainResponse < TencentCloud::Common::AbstractModel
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

      # EnableOptimalSwitching请求参数结构体
      class EnableOptimalSwitchingRequest < TencentCloud::Common::AbstractModel
        # @param StreamName: 针对该流 ID 启用择优调度。
        # @type StreamName: String
        # @param EnableSwitch: 启用开关，默认为启用。
        # 0 - 禁用。
        # 1 - 启用。
        # @type EnableSwitch: Integer
        # @param HostGroupName: 要启用自动择优的流所属的域名分组名称。
        # @type HostGroupName: String

        attr_accessor :StreamName, :EnableSwitch, :HostGroupName

        def initialize(streamname=nil, enableswitch=nil, hostgroupname=nil)
          @StreamName = streamname
          @EnableSwitch = enableswitch
          @HostGroupName = hostgroupname
        end

        def deserialize(params)
          @StreamName = params['StreamName']
          @EnableSwitch = params['EnableSwitch']
          @HostGroupName = params['HostGroupName']
        end
      end

      # EnableOptimalSwitching返回参数结构体
      class EnableOptimalSwitchingResponse < TencentCloud::Common::AbstractModel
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

      # EnhanceAvatarEditingPrompt请求参数结构体
      class EnhanceAvatarEditingPromptRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，这里是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param Prompt: <p>用户写的原始、口语化的编辑要求（自然语言），不是增强后的结果</p>
        # @type Prompt: String
        # @param ImageUrls: <p>需要提示词增强的图片</p><p>最大只能支持两张</p>
        # @type ImageUrls: Array

        attr_accessor :ChannelId, :Prompt, :ImageUrls

        def initialize(channelid=nil, prompt=nil, imageurls=nil)
          @ChannelId = channelid
          @Prompt = prompt
          @ImageUrls = imageurls
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @Prompt = params['Prompt']
          @ImageUrls = params['ImageUrls']
        end
      end

      # EnhanceAvatarEditingPrompt返回参数结构体
      class EnhanceAvatarEditingPromptResponse < TencentCloud::Common::AbstractModel
        # @param Prompt: <p>平台做一次同步「改写/扩写」，产出一段可直接用于实时编辑的完整指令。</p><p>使用该提示词，创建以及切换都不再需要提示词增强，Enhance可以置为false</p>
        # @type Prompt: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Prompt, :RequestId

        def initialize(prompt=nil, requestid=nil)
          @Prompt = prompt
          @RequestId = requestid
        end

        def deserialize(params)
          @Prompt = params['Prompt']
          @RequestId = params['RequestId']
        end
      end

      # flv格式特殊配置
      class FlvSpecialParam < TencentCloud::Common::AbstractModel
        # @param UploadInRecording: 是否开启边录边传，仅flv格式有效。
        # @type UploadInRecording: Boolean

        attr_accessor :UploadInRecording

        def initialize(uploadinrecording=nil)
          @UploadInRecording = uploadinrecording
        end

        def deserialize(params)
          @UploadInRecording = params['UploadInRecording']
        end
      end

      # ForbidLiveDomain请求参数结构体
      class ForbidLiveDomainRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 待停用的直播域名。
        # @type DomainName: String

        attr_accessor :DomainName

        def initialize(domainname=nil)
          @DomainName = domainname
        end

        def deserialize(params)
          @DomainName = params['DomainName']
        end
      end

      # ForbidLiveDomain返回参数结构体
      class ForbidLiveDomainResponse < TencentCloud::Common::AbstractModel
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

      # ForbidLiveStream请求参数结构体
      class ForbidLiveStreamRequest < TencentCloud::Common::AbstractModel
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # @type AppName: String
        # @param DomainName: 您的推流域名。
        # @type DomainName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param ResumeTime: 恢复流的时间。UTC 格式，例如：2018-11-29T19:00:00Z。
        # 注意：
        # 1. 默认禁推7天，且最长支持禁推90天。
        # 2. 北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#I)。
        # @type ResumeTime: String
        # @param Reason: 禁推原因。
        # 注明：请务必填写禁推原因，防止误操作。
        # 长度限制：2048字节。
        # @type Reason: String

        attr_accessor :AppName, :DomainName, :StreamName, :ResumeTime, :Reason

        def initialize(appname=nil, domainname=nil, streamname=nil, resumetime=nil, reason=nil)
          @AppName = appname
          @DomainName = domainname
          @StreamName = streamname
          @ResumeTime = resumetime
          @Reason = reason
        end

        def deserialize(params)
          @AppName = params['AppName']
          @DomainName = params['DomainName']
          @StreamName = params['StreamName']
          @ResumeTime = params['ResumeTime']
          @Reason = params['Reason']
        end
      end

      # ForbidLiveStream返回参数结构体
      class ForbidLiveStreamResponse < TencentCloud::Common::AbstractModel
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

      # GenerateLiveAvatarScriptBroadcast请求参数结构体
      class GenerateLiveAvatarScriptBroadcastRequest < TencentCloud::Common::AbstractModel
        # @param RoomId: 数字人直播间 ID。
        # @type RoomId: String
        # @param ScriptId: 话术 ID。
        # @type ScriptId: String
        # @param TimbreKey: 音色 Key。如果不填，则默认使用数字人直播已经保存的音色。
        # @type TimbreKey: String
        # @param SpeechSpeed: 语速（1.0为正常语速，范围[0.6-2.5]，值为0.6时播报语速最慢，值为2.5时播报语速最快。不传默认使用数字人直播间已设置的语速。
        # @type SpeechSpeed: Float
        # @param SpeechVolume: 音量大小，范围[0，10]，对应音量大小。默认为5，代表正常音量，值越大音量越高。不传使用数字人直播已设置的音量。
        # @type SpeechVolume: Integer

        attr_accessor :RoomId, :ScriptId, :TimbreKey, :SpeechSpeed, :SpeechVolume

        def initialize(roomid=nil, scriptid=nil, timbrekey=nil, speechspeed=nil, speechvolume=nil)
          @RoomId = roomid
          @ScriptId = scriptid
          @TimbreKey = timbrekey
          @SpeechSpeed = speechspeed
          @SpeechVolume = speechvolume
        end

        def deserialize(params)
          @RoomId = params['RoomId']
          @ScriptId = params['ScriptId']
          @TimbreKey = params['TimbreKey']
          @SpeechSpeed = params['SpeechSpeed']
          @SpeechVolume = params['SpeechVolume']
        end
      end

      # GenerateLiveAvatarScriptBroadcast返回参数结构体
      class GenerateLiveAvatarScriptBroadcastResponse < TencentCloud::Common::AbstractModel
        # @param PreviewAudioUrl: 音频播报 URL。
        # @type PreviewAudioUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PreviewAudioUrl, :RequestId

        def initialize(previewaudiourl=nil, requestid=nil)
          @PreviewAudioUrl = previewaudiourl
          @RequestId = requestid
        end

        def deserialize(params)
          @PreviewAudioUrl = params['PreviewAudioUrl']
          @RequestId = params['RequestId']
        end
      end

      # 某省份某运营商在某段时间内的带宽，流量，请求数和并发数
      class GroupProIspDataInfo < TencentCloud::Common::AbstractModel
        # @param ProvinceName: 省份。
        # @type ProvinceName: String
        # @param IspName: 运营商。
        # @type IspName: String
        # @param DetailInfoList: 分钟维度的明细数据。
        # @type DetailInfoList: Array

        attr_accessor :ProvinceName, :IspName, :DetailInfoList

        def initialize(provincename=nil, ispname=nil, detailinfolist=nil)
          @ProvinceName = provincename
          @IspName = ispname
          @DetailInfoList = detailinfolist
        end

        def deserialize(params)
          @ProvinceName = params['ProvinceName']
          @IspName = params['IspName']
          unless params['DetailInfoList'].nil?
            @DetailInfoList = []
            params['DetailInfoList'].each do |i|
              cdnplaystatdata_tmp = CdnPlayStatData.new
              cdnplaystatdata_tmp.deserialize(i)
              @DetailInfoList << cdnplaystatdata_tmp
            end
          end
        end
      end

      # HLS专属录制参数
      class HlsSpecialParam < TencentCloud::Common::AbstractModel
        # @param FlowContinueDuration: HLS续流超时时间。
        # 取值范围[0，1800]。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FlowContinueDuration: Integer

        attr_accessor :FlowContinueDuration

        def initialize(flowcontinueduration=nil)
          @FlowContinueDuration = flowcontinueduration
        end

        def deserialize(params)
          @FlowContinueDuration = params['FlowContinueDuration']
        end
      end

      # 字幕热词模板。
      class HotWordsTemplate < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 ID 。 CreateHotWordsTemplate 时，此参数不传。<br>ModifyHotWordsTemplate 时，此参数必传。</p>
        # @type TemplateId: Integer
        # @param Name: <p>模板名称。 CreateHotWordsTemplate 必填。</p>
        # @type Name: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param WordList: <p>热词|权重， 逗号分隔。</p>
        # @type WordList: String
        # @param CreateTime: <p>创建时间。</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间。</p>
        # @type UpdateTime: String
        # @param Type: <p>词库类型. hotword:热词; term:术语词库。</p>
        # @type Type: String
        # @param TermBase: <p>术语库id,仅当type为term时有效。</p>
        # @type TermBase: String
        # @param Source: <p>术语时有效，源语言。</p>
        # @type Source: String
        # @param Target: <p>术语时有效，目标语言。</p>
        # @type Target: String
        # @param Reversible: <p>术语时有效，是否双向。</p>
        # @type Reversible: Boolean
        # @param TermPhrase: <p>术语时有效，术语对。</p>
        # @type TermPhrase: Array

        attr_accessor :TemplateId, :Name, :Description, :WordList, :CreateTime, :UpdateTime, :Type, :TermBase, :Source, :Target, :Reversible, :TermPhrase

        def initialize(templateid=nil, name=nil, description=nil, wordlist=nil, createtime=nil, updatetime=nil, type=nil, termbase=nil, source=nil, target=nil, reversible=nil, termphrase=nil)
          @TemplateId = templateid
          @Name = name
          @Description = description
          @WordList = wordlist
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Type = type
          @TermBase = termbase
          @Source = source
          @Target = target
          @Reversible = reversible
          @TermPhrase = termphrase
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @Name = params['Name']
          @Description = params['Description']
          @WordList = params['WordList']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Type = params['Type']
          @TermBase = params['TermBase']
          @Source = params['Source']
          @Target = params['Target']
          @Reversible = params['Reversible']
          unless params['TermPhrase'].nil?
            @TermPhrase = []
            params['TermPhrase'].each do |i|
              termphrase_tmp = TermPhrase.new
              termphrase_tmp.deserialize(i)
              @TermPhrase << termphrase_tmp
            end
          end
        end
      end

      # HTTP返回码和统计数据
      class HttpCodeInfo < TencentCloud::Common::AbstractModel
        # @param HttpCode: HTTP协议返回码。
        # 例："2xx", "3xx", "4xx", "5xx"。
        # @type HttpCode: String
        # @param ValueList: 统计信息，对于无数据的时间点，会补0。
        # @type ValueList: Array

        attr_accessor :HttpCode, :ValueList

        def initialize(httpcode=nil, valuelist=nil)
          @HttpCode = httpcode
          @ValueList = valuelist
        end

        def deserialize(params)
          @HttpCode = params['HttpCode']
          unless params['ValueList'].nil?
            @ValueList = []
            params['ValueList'].each do |i|
              httpcodevalue_tmp = HttpCodeValue.new
              httpcodevalue_tmp.deserialize(i)
              @ValueList << httpcodevalue_tmp
            end
          end
        end
      end

      # HTTP返回码数据信息
      class HttpCodeValue < TencentCloud::Common::AbstractModel
        # @param Time: 时间，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type Time: String
        # @param Numbers: 次数。
        # @type Numbers: Integer
        # @param Percentage: 占比。
        # @type Percentage: Float

        attr_accessor :Time, :Numbers, :Percentage

        def initialize(time=nil, numbers=nil, percentage=nil)
          @Time = time
          @Numbers = numbers
          @Percentage = percentage
        end

        def deserialize(params)
          @Time = params['Time']
          @Numbers = params['Numbers']
          @Percentage = params['Percentage']
        end
      end

      # 播放错误码信息
      class HttpStatusData < TencentCloud::Common::AbstractModel
        # @param Time: 数据时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type Time: String
        # @param HttpStatusInfoList: 播放状态码详细信息。
        # @type HttpStatusInfoList: Array

        attr_accessor :Time, :HttpStatusInfoList

        def initialize(time=nil, httpstatusinfolist=nil)
          @Time = time
          @HttpStatusInfoList = httpstatusinfolist
        end

        def deserialize(params)
          @Time = params['Time']
          unless params['HttpStatusInfoList'].nil?
            @HttpStatusInfoList = []
            params['HttpStatusInfoList'].each do |i|
              httpstatusinfo_tmp = HttpStatusInfo.new
              httpstatusinfo_tmp.deserialize(i)
              @HttpStatusInfoList << httpstatusinfo_tmp
            end
          end
        end
      end

      # 播放错误码信息
      class HttpStatusInfo < TencentCloud::Common::AbstractModel
        # @param HttpStatus: 播放HTTP状态码。
        # @type HttpStatus: String
        # @param Num: 个数。
        # @type Num: Integer

        attr_accessor :HttpStatus, :Num

        def initialize(httpstatus=nil, num=nil)
          @HttpStatus = httpstatus
          @Num = num
        end

        def deserialize(params)
          @HttpStatus = params['HttpStatus']
          @Num = params['Num']
        end
      end

      # IngestStatisticsDataInfo
      class IngestStatisticsDataInfo < TencentCloud::Common::AbstractModel
        # @param Ingest: <p>输入用量</p>
        # @type Ingest: Integer
        # @param Time: <p>时间</p>
        # @type Time: String
        # @param ChannelId: <p>频道Id</p>
        # @type ChannelId: String
        # @param Type: <p>频道类型</p>
        # @type Type: String

        attr_accessor :Ingest, :Time, :ChannelId, :Type

        def initialize(ingest=nil, time=nil, channelid=nil, type=nil)
          @Ingest = ingest
          @Time = time
          @ChannelId = channelid
          @Type = type
        end

        def deserialize(params)
          @Ingest = params['Ingest']
          @Time = params['Time']
          @ChannelId = params['ChannelId']
          @Type = params['Type']
        end
      end

      # InsertTaskTemporaryFiles请求参数结构体
      class InsertTaskTemporaryFilesRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 直播拉流任务 ID。
        # @type TaskId: String
        # @param TemporaryFiles: 插播文件列表，支持一次性插播多个文件，文件个数最大支持30个。可在轮播过程中追加新的插播文件。
        # @type TemporaryFiles: Array
        # @param Operator: 操作人名称。
        # @type Operator: String
        # @param InsertAfterIndex: 将文件插在当前轮播序列的指定位置后面。索引序列从1开始。默认为：0，表示播完当前文件立即播放插入文件。注意：索引不要超过当前总文件个数，否则按播完全部文件后再处理插播文件。
        # @type InsertAfterIndex: Integer
        # @param InsertPriorityType: 用于多个文件插播在同一个轮播序号之后时，可指定队列顺序。
        # 0 - 最高优先级队列。默认值。
        # 1 - 中等优先级队列。
        # 2 - 最低优先级队列。
        # 场景示例：
        # 比如当前播放第2个文件，多个新文件插播在第2个文件之后，播完第二个轮播文件之后，优先播放InsertPriorityType为0的插播队列中的文件，再播放InsertPriorityType为1的插播队列中的文件，最后播放InsertPriorityType为2的插播队列文件。
        # 如果插播无队列优先级要求，则无需使用此参数。
        # @type InsertPriorityType: Integer
        # @param InsertContext: 插播上下文信息。由用户自定义传入。当播放到使用本此插播请求插入的文件时，在文件播放开始和文件播放结束的回调时，将此上下文信息通过创建任务携带的回调地址回调给用户。
        # 注意：如果有关联每个插播文件的信息需要回调时，可将需要回调的信息自行拼接到插播文件URL上，通过回调信息中的URL进行读取使用。
        # @type InsertContext: String

        attr_accessor :TaskId, :TemporaryFiles, :Operator, :InsertAfterIndex, :InsertPriorityType, :InsertContext

        def initialize(taskid=nil, temporaryfiles=nil, operator=nil, insertafterindex=nil, insertprioritytype=nil, insertcontext=nil)
          @TaskId = taskid
          @TemporaryFiles = temporaryfiles
          @Operator = operator
          @InsertAfterIndex = insertafterindex
          @InsertPriorityType = insertprioritytype
          @InsertContext = insertcontext
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TemporaryFiles = params['TemporaryFiles']
          @Operator = params['Operator']
          @InsertAfterIndex = params['InsertAfterIndex']
          @InsertPriorityType = params['InsertPriorityType']
          @InsertContext = params['InsertContext']
        end
      end

      # InsertTaskTemporaryFiles返回参数结构体
      class InsertTaskTemporaryFilesResponse < TencentCloud::Common::AbstractModel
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

      # InterruptAvatarRealtime请求参数结构体
      class InterruptAvatarRealtimeRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是实时会话直播流的ID</p>
        # @type ChannelId: String

        attr_accessor :ChannelId

        def initialize(channelid=nil)
          @ChannelId = channelid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
        end
      end

      # InterruptAvatarRealtime返回参数结构体
      class InterruptAvatarRealtimeResponse < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是实时会话直播流的ID</p>
        # @type ChannelId: String
        # @param LiveId: <p>实时会话ID</p>
        # @type LiveId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ChannelId, :LiveId, :RequestId

        def initialize(channelid=nil, liveid=nil, requestid=nil)
          @ChannelId = channelid
          @LiveId = liveid
          @RequestId = requestid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @LiveId = params['LiveId']
          @RequestId = params['RequestId']
        end
      end

      # 数字人直播间克隆形象信息
      class LiveAvatarCloneFigureInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>克隆形象任务ID</p>
        # @type TaskId: String
        # @param SceneType: <p>场景模式</p><p>枚举值：</p><ul><li>PHOTO： 图生形象</li><li>GREEN_SCREEN： 绿幕形象</li><li>REAL_SHOT： 实景形象</li></ul>
        # @type SceneType: String
        # @param FigureName: <p>形象名称</p>
        # @type FigureName: String
        # @param Gender: <p>性别：男或者女或者UNKNOWN</p>
        # @type Gender: String
        # @param Status: <p>状态</p><p>枚举值：</p><ul><li>SUCCESS： 成功</li><li>FAILED： 失败</li><li>PROCESSING： 生成中</li></ul>
        # @type Status: String
        # @param Progress: <p>进度条</p>
        # @type Progress: Integer
        # @param AvatarKey: <p>克隆好的形象在系统的key</p>
        # @type AvatarKey: String
        # @param FigureImg: <p>形象的图像</p>
        # @type FigureImg: String
        # @param FailReason: <p>失败原因，成功时，该字段没值</p>
        # @type FailReason: String
        # @param MaterialUrl: <p>训练视频</p>
        # @type MaterialUrl: String
        # @param CreateTime: <p>该克隆音色创建的时间</p><p>参数格式：YYYY-MM-DD</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p><p>参数格式：YYYY-MM</p>
        # @type UpdateTime: String
        # @param RenewStatus: <p>是否有续期</p>
        # @type RenewStatus: String
        # @param IsExpired: <p>是否过期</p>
        # @type IsExpired: Boolean
        # @param ExpireTime: <p>有效期时间</p><p>参数格式：YYYY-MM</p>
        # @type ExpireTime: String
        # @param NeedPlayback: <p>是否循环播放(实景克隆形象能使用)</p>
        # @type NeedPlayback: Integer
        # @param PhotoVersion: <p>训练幅度，0：表示只有有头部动；1表示头部和手势都有训练</p><p>单位：1</p>
        # @type PhotoVersion: Integer
        # @param ConfirmDemoUrls: <p>待确认视频</p>
        # @type ConfirmDemoUrls: String
        # @param EstimatedCompleteTime: <p>形象克隆完成时间</p><p>参数格式：YYYY-MM</p>
        # @type EstimatedCompleteTime: String

        attr_accessor :TaskId, :SceneType, :FigureName, :Gender, :Status, :Progress, :AvatarKey, :FigureImg, :FailReason, :MaterialUrl, :CreateTime, :UpdateTime, :RenewStatus, :IsExpired, :ExpireTime, :NeedPlayback, :PhotoVersion, :ConfirmDemoUrls, :EstimatedCompleteTime

        def initialize(taskid=nil, scenetype=nil, figurename=nil, gender=nil, status=nil, progress=nil, avatarkey=nil, figureimg=nil, failreason=nil, materialurl=nil, createtime=nil, updatetime=nil, renewstatus=nil, isexpired=nil, expiretime=nil, needplayback=nil, photoversion=nil, confirmdemourls=nil, estimatedcompletetime=nil)
          @TaskId = taskid
          @SceneType = scenetype
          @FigureName = figurename
          @Gender = gender
          @Status = status
          @Progress = progress
          @AvatarKey = avatarkey
          @FigureImg = figureimg
          @FailReason = failreason
          @MaterialUrl = materialurl
          @CreateTime = createtime
          @UpdateTime = updatetime
          @RenewStatus = renewstatus
          @IsExpired = isexpired
          @ExpireTime = expiretime
          @NeedPlayback = needplayback
          @PhotoVersion = photoversion
          @ConfirmDemoUrls = confirmdemourls
          @EstimatedCompleteTime = estimatedcompletetime
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @SceneType = params['SceneType']
          @FigureName = params['FigureName']
          @Gender = params['Gender']
          @Status = params['Status']
          @Progress = params['Progress']
          @AvatarKey = params['AvatarKey']
          @FigureImg = params['FigureImg']
          @FailReason = params['FailReason']
          @MaterialUrl = params['MaterialUrl']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @RenewStatus = params['RenewStatus']
          @IsExpired = params['IsExpired']
          @ExpireTime = params['ExpireTime']
          @NeedPlayback = params['NeedPlayback']
          @PhotoVersion = params['PhotoVersion']
          @ConfirmDemoUrls = params['ConfirmDemoUrls']
          @EstimatedCompleteTime = params['EstimatedCompleteTime']
        end
      end

      # 一些素材库，用于实时会话过程中增加参考图等
      class LiveAvatarMaterials < TencentCloud::Common::AbstractModel
        # @param ImageUri: <p>切换场景所需要的参考图</p>
        # @type ImageUri: String
        # @param ImageId: <p>每张参考图的唯一标识，由调用方自己定义，核心作用是后续能定点移除这张图</p>
        # @type ImageId: String
        # @param Kind: <p>切换场景的类型</p><p>枚举值：</p><ul><li>object： 加手持物或者道具</li><li>garment： 换装</li><li>background： 换背景</li></ul><p>默认值：为空，表示服务端自动识别</p>
        # @type Kind: String
        # @param UserText: <p>切换场景，配合参考图，更好的呈现效果</p>
        # @type UserText: String

        attr_accessor :ImageUri, :ImageId, :Kind, :UserText

        def initialize(imageuri=nil, imageid=nil, kind=nil, usertext=nil)
          @ImageUri = imageuri
          @ImageId = imageid
          @Kind = kind
          @UserText = usertext
        end

        def deserialize(params)
          @ImageUri = params['ImageUri']
          @ImageId = params['ImageId']
          @Kind = params['Kind']
          @UserText = params['UserText']
        end
      end

      # 实时数字人RTC信息
      class LiveAvatarRtcInfo < TencentCloud::Common::AbstractModel
        # @param Provider: <p>RTC供应商</p><p>trtc / artc / agora / volcengine</p>
        # @type Provider: String
        # @param AppId: <p>RTC 应用 ID</p>
        # @type AppId: String
        # @param ChannelId: <p>RTC 频道 ID（房间号）</p>
        # @type ChannelId: String
        # @param UserId: <p>结果流用户 ID</p>
        # @type UserId: String
        # @param Token: <p>与 user_id 匹配的鉴权凭证</p>
        # @type Token: String
        # @param TokenExpireAt: <p>秒级 Unix 过期时间</p>
        # @type TokenExpireAt: String

        attr_accessor :Provider, :AppId, :ChannelId, :UserId, :Token, :TokenExpireAt

        def initialize(provider=nil, appid=nil, channelid=nil, userid=nil, token=nil, tokenexpireat=nil)
          @Provider = provider
          @AppId = appid
          @ChannelId = channelid
          @UserId = userid
          @Token = token
          @TokenExpireAt = tokenexpireat
        end

        def deserialize(params)
          @Provider = params['Provider']
          @AppId = params['AppId']
          @ChannelId = params['ChannelId']
          @UserId = params['UserId']
          @Token = params['Token']
          @TokenExpireAt = params['TokenExpireAt']
        end
      end

      # 用作批量绑定域名和证书。
      class LiveCertDomainInfo < TencentCloud::Common::AbstractModel
        # @param DomainName: 域名。
        # @type DomainName: String
        # @param Status: 是否启用域名的https规则。
        # 1：启用
        # 0：禁用
        # -1：保持不变
        # @type Status: Integer

        attr_accessor :DomainName, :Status

        def initialize(domainname=nil, status=nil)
          @DomainName = domainname
          @Status = status
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @Status = params['Status']
        end
      end

      # DescribeLiveDomainCertBindings, DescribeLiveDomainCertBindingsGray接口返回的域名证书信息
      class LiveDomainCertBindings < TencentCloud::Common::AbstractModel
        # @param DomainName: 域名。
        # @type DomainName: String
        # @param CertificateAlias: 证书备注。与CertName同义。
        # @type CertificateAlias: String
        # @param CertType: 证书类型。
        # 0：自有证书
        # 1：腾讯云ssl托管证书
        # @type CertType: Integer
        # @param Status: https状态。
        # 1：已开启。
        # 0：已关闭。
        # @type Status: Integer
        # @param CertExpireTime: 证书过期时间。
        # 注：此字段为北京时间（UTC+8时区）。
        # @type CertExpireTime: String
        # @param CertId: 证书Id。
        # @type CertId: Integer
        # @param CloudCertId: 腾讯云ssl的证书Id。
        # @type CloudCertId: String
        # @param UpdateTime: 规则最后更新时间。
        # 注：此字段为北京时间（UTC+8时区）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String

        attr_accessor :DomainName, :CertificateAlias, :CertType, :Status, :CertExpireTime, :CertId, :CloudCertId, :UpdateTime

        def initialize(domainname=nil, certificatealias=nil, certtype=nil, status=nil, certexpiretime=nil, certid=nil, cloudcertid=nil, updatetime=nil)
          @DomainName = domainname
          @CertificateAlias = certificatealias
          @CertType = certtype
          @Status = status
          @CertExpireTime = certexpiretime
          @CertId = certid
          @CloudCertId = cloudcertid
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @CertificateAlias = params['CertificateAlias']
          @CertType = params['CertType']
          @Status = params['Status']
          @CertExpireTime = params['CertExpireTime']
          @CertId = params['CertId']
          @CloudCertId = params['CloudCertId']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 直播增强计费信息。
      class LiveEnhanceInfo < TencentCloud::Common::AbstractModel
        # @param Domain: 域名。
        # @type Domain: String
        # @param Time: 时间。
        # @type Time: String
        # @param Duration: 计费时长，单位分钟。
        # @type Duration: Integer
        # @param Fps: 帧率。
        # @type Fps: String
        # @param Resolution: 分辨率。
        # @type Resolution: String
        # @param Type: 增强服务类型。
        # @type Type: String

        attr_accessor :Domain, :Time, :Duration, :Fps, :Resolution, :Type

        def initialize(domain=nil, time=nil, duration=nil, fps=nil, resolution=nil, type=nil)
          @Domain = domain
          @Time = time
          @Duration = duration
          @Fps = fps
          @Resolution = resolution
          @Type = type
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Time = params['Time']
          @Duration = params['Duration']
          @Fps = params['Fps']
          @Resolution = params['Resolution']
          @Type = params['Type']
        end
      end

      # 直播包信息。
      class LivePackageInfo < TencentCloud::Common::AbstractModel
        # @param Id: 包 ID。
        # @type Id: String
        # @param Total: 总量。
        # 注意：当为流量包时单位为字节。
        # 当为转码包时单位为分钟。
        # @type Total: Integer
        # @param Used: 使用量。
        # 注意：当为流量包时单位为字节。
        # 当为转码包时单位为分钟。
        # 当为连麦包时单位为小时。
        # @type Used: Integer
        # @param Left: 剩余量。
        # 注意：当为流量包时单位为字节。
        # 当为转码包时单位为分钟。
        # 当为连麦包时单位为小时。
        # @type Left: Integer
        # @param BuyTime: 购买时间。
        # 注：此字段为北京时间（UTC+8时区）。
        # @type BuyTime: String
        # @param ExpireTime: 过期时间。
        # 注：此字段为北京时间（UTC+8时区）。
        # @type ExpireTime: String
        # @param Type: 包类型，可选值:
        # 0: 流量包。
        # 1: 普通转码包。
        # 2: 极速高清包。
        # 3: 连麦包。
        # @type Type: Integer
        # @param Status: 包状态，可选值:
        # 0: 未使用。
        # 1: 使用中。
        # 2: 已过期。
        # 3: 已冻结。
        # 4: 已耗尽。
        # 5: 已退款
        # @type Status: Integer
        # @param WillRenew: 是否自动续购。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WillRenew: Integer
        # @param RenewalResult: 续购状态。
        # 1 ：续购成功。
        # 0 ：尚未续购。
        # <0  : 续购失败。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RenewalResult: Integer

        attr_accessor :Id, :Total, :Used, :Left, :BuyTime, :ExpireTime, :Type, :Status, :WillRenew, :RenewalResult

        def initialize(id=nil, total=nil, used=nil, left=nil, buytime=nil, expiretime=nil, type=nil, status=nil, willrenew=nil, renewalresult=nil)
          @Id = id
          @Total = total
          @Used = used
          @Left = left
          @BuyTime = buytime
          @ExpireTime = expiretime
          @Type = type
          @Status = status
          @WillRenew = willrenew
          @RenewalResult = renewalresult
        end

        def deserialize(params)
          @Id = params['Id']
          @Total = params['Total']
          @Used = params['Used']
          @Left = params['Left']
          @BuyTime = params['BuyTime']
          @ExpireTime = params['ExpireTime']
          @Type = params['Type']
          @Status = params['Status']
          @WillRenew = params['WillRenew']
          @RenewalResult = params['RenewalResult']
        end
      end

      # 直播监播任务信息。
      class LiveStreamMonitorInfo < TencentCloud::Common::AbstractModel
        # @param MonitorId: 监播任务ID。
        # @type MonitorId: String
        # @param MonitorName: 监播任务名称。128字节以内。
        # @type MonitorName: String
        # @param OutputInfo: 监播任务输出信息。
        # @type OutputInfo: :class:`Tencentcloud::Live.v20180801.models.LiveStreamMonitorOutputInfo`
        # @param InputList: 待监播的输入流信息。
        # @type InputList: Array
        # @param Status: 监播任务状态。
        # 0： 代表空闲
        # 1： 代表监播中。
        # @type Status: Integer
        # @param StartTime: 上一次的启动时间，unix时间戳。
        # @type StartTime: Integer
        # @param StopTime: 上一次的停止时间，unix时间戳。
        # @type StopTime: Integer
        # @param CreateTime: 监播任务创建时间，unix时间戳
        # @type CreateTime: Integer
        # @param UpdateTime: 监播任务更新时间，unix时间戳
        # @type UpdateTime: Integer
        # @param NotifyPolicy: 监播事件通知策略。
        # @type NotifyPolicy: :class:`Tencentcloud::Live.v20180801.models.LiveStreamMonitorNotifyPolicy`
        # @param AudibleInputIndexList: 输出音频的输入Index列表。
        # @type AudibleInputIndexList: Array
        # @param AiAsrInputIndexList: 开启智能语音识别的输入Index列表
        # @type AiAsrInputIndexList: Array
        # @param CheckStreamBroken: 是否开启断流检测
        # @type CheckStreamBroken: Integer
        # @param CheckStreamLowFrameRate: 是否开启低帧率检测
        # @type CheckStreamLowFrameRate: Integer
        # @param AsrLanguage: 智能语音识别语种：
        # 0 关闭 1 中文 2 英文 3日文 4 韩文
        # @type AsrLanguage: Integer
        # @param OcrLanguage: 智能文字识别语种：
        # 0 关闭 1 中、英文
        # @type OcrLanguage: Integer
        # @param AiOcrInputIndexList: 开启智能文字识别的输入Index列表
        # @type AiOcrInputIndexList: Array
        # @param AllowMonitorReport: 是否存储监播事件到监播报告，以及是否允许查询监播报告
        # @type AllowMonitorReport: Integer
        # @param AiFormatDiagnose: 是否开启格式诊断
        # @type AiFormatDiagnose: Integer
        # @param AiQualityControl: 是否开启内容质检。
        # @type AiQualityControl: Integer
        # @param CasterId: 导播台监播对应的导播台场次id
        # @type CasterId: String
        # @param PullPushTaskId: 拉流转推监播对应的拉流转推任务id
        # @type PullPushTaskId: String

        attr_accessor :MonitorId, :MonitorName, :OutputInfo, :InputList, :Status, :StartTime, :StopTime, :CreateTime, :UpdateTime, :NotifyPolicy, :AudibleInputIndexList, :AiAsrInputIndexList, :CheckStreamBroken, :CheckStreamLowFrameRate, :AsrLanguage, :OcrLanguage, :AiOcrInputIndexList, :AllowMonitorReport, :AiFormatDiagnose, :AiQualityControl, :CasterId, :PullPushTaskId

        def initialize(monitorid=nil, monitorname=nil, outputinfo=nil, inputlist=nil, status=nil, starttime=nil, stoptime=nil, createtime=nil, updatetime=nil, notifypolicy=nil, audibleinputindexlist=nil, aiasrinputindexlist=nil, checkstreambroken=nil, checkstreamlowframerate=nil, asrlanguage=nil, ocrlanguage=nil, aiocrinputindexlist=nil, allowmonitorreport=nil, aiformatdiagnose=nil, aiqualitycontrol=nil, casterid=nil, pullpushtaskid=nil)
          @MonitorId = monitorid
          @MonitorName = monitorname
          @OutputInfo = outputinfo
          @InputList = inputlist
          @Status = status
          @StartTime = starttime
          @StopTime = stoptime
          @CreateTime = createtime
          @UpdateTime = updatetime
          @NotifyPolicy = notifypolicy
          @AudibleInputIndexList = audibleinputindexlist
          @AiAsrInputIndexList = aiasrinputindexlist
          @CheckStreamBroken = checkstreambroken
          @CheckStreamLowFrameRate = checkstreamlowframerate
          @AsrLanguage = asrlanguage
          @OcrLanguage = ocrlanguage
          @AiOcrInputIndexList = aiocrinputindexlist
          @AllowMonitorReport = allowmonitorreport
          @AiFormatDiagnose = aiformatdiagnose
          @AiQualityControl = aiqualitycontrol
          @CasterId = casterid
          @PullPushTaskId = pullpushtaskid
        end

        def deserialize(params)
          @MonitorId = params['MonitorId']
          @MonitorName = params['MonitorName']
          unless params['OutputInfo'].nil?
            @OutputInfo = LiveStreamMonitorOutputInfo.new
            @OutputInfo.deserialize(params['OutputInfo'])
          end
          unless params['InputList'].nil?
            @InputList = []
            params['InputList'].each do |i|
              livestreammonitorinputinfo_tmp = LiveStreamMonitorInputInfo.new
              livestreammonitorinputinfo_tmp.deserialize(i)
              @InputList << livestreammonitorinputinfo_tmp
            end
          end
          @Status = params['Status']
          @StartTime = params['StartTime']
          @StopTime = params['StopTime']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          unless params['NotifyPolicy'].nil?
            @NotifyPolicy = LiveStreamMonitorNotifyPolicy.new
            @NotifyPolicy.deserialize(params['NotifyPolicy'])
          end
          @AudibleInputIndexList = params['AudibleInputIndexList']
          @AiAsrInputIndexList = params['AiAsrInputIndexList']
          @CheckStreamBroken = params['CheckStreamBroken']
          @CheckStreamLowFrameRate = params['CheckStreamLowFrameRate']
          @AsrLanguage = params['AsrLanguage']
          @OcrLanguage = params['OcrLanguage']
          @AiOcrInputIndexList = params['AiOcrInputIndexList']
          @AllowMonitorReport = params['AllowMonitorReport']
          @AiFormatDiagnose = params['AiFormatDiagnose']
          @AiQualityControl = params['AiQualityControl']
          @CasterId = params['CasterId']
          @PullPushTaskId = params['PullPushTaskId']
        end
      end

      # 直播监播功能输入流信息
      class LiveStreamMonitorInputInfo < TencentCloud::Common::AbstractModel
        # @param InputStreamName: 待监播的输入流名称。256字节以内，只允许包含字母、数字、‘-’，‘_’，'.'字符。
        # @type InputStreamName: String
        # @param InputDomain: 待监播的输入流推流域名。128字节以内，只允许填处于启用状态的推流域名。
        # @type InputDomain: String
        # @param InputApp: 待监播的输入流推流路径。32字节以内，只允许包含字母、数字、‘-’，‘_’，'.'字符。
        # @type InputApp: String
        # @param InputUrl: 待监播的输入流推流url。一般场景下，无需该参数。
        # @type InputUrl: String
        # @param Description: 描述。256字节以内。
        # @type Description: String
        # @param CasterInputIndex: 导播台输入源索引（10000 pvw， 10001 pgm， 其余代表输入下标）
        # @type CasterInputIndex: Integer
        # @param NeedMonitor: 该输入源是否正在监播
        # @type NeedMonitor: Boolean
        # @param CdnStreamId: 导播台pvw pgm的cdn流id
        # @type CdnStreamId: String

        attr_accessor :InputStreamName, :InputDomain, :InputApp, :InputUrl, :Description, :CasterInputIndex, :NeedMonitor, :CdnStreamId

        def initialize(inputstreamname=nil, inputdomain=nil, inputapp=nil, inputurl=nil, description=nil, casterinputindex=nil, needmonitor=nil, cdnstreamid=nil)
          @InputStreamName = inputstreamname
          @InputDomain = inputdomain
          @InputApp = inputapp
          @InputUrl = inputurl
          @Description = description
          @CasterInputIndex = casterinputindex
          @NeedMonitor = needmonitor
          @CdnStreamId = cdnstreamid
        end

        def deserialize(params)
          @InputStreamName = params['InputStreamName']
          @InputDomain = params['InputDomain']
          @InputApp = params['InputApp']
          @InputUrl = params['InputUrl']
          @Description = params['Description']
          @CasterInputIndex = params['CasterInputIndex']
          @NeedMonitor = params['NeedMonitor']
          @CdnStreamId = params['CdnStreamId']
        end
      end

      # 直播流监播通知策略
      class LiveStreamMonitorNotifyPolicy < TencentCloud::Common::AbstractModel
        # @param NotifyPolicyType: 通知策略类型：范围[0,1]
        # 0:代表不使用任何通知策略
        # 1:代表使用全局回调策略，所有事件通知到CallbackUrl。
        # @type NotifyPolicyType: Integer
        # @param CallbackUrl: 回调URL：长度[0,512]
        # 只支持http和https类型的url。
        # @type CallbackUrl: String

        attr_accessor :NotifyPolicyType, :CallbackUrl

        def initialize(notifypolicytype=nil, callbackurl=nil)
          @NotifyPolicyType = notifypolicytype
          @CallbackUrl = callbackurl
        end

        def deserialize(params)
          @NotifyPolicyType = params['NotifyPolicyType']
          @CallbackUrl = params['CallbackUrl']
        end
      end

      # 直播流监播输出流信息
      class LiveStreamMonitorOutputInfo < TencentCloud::Common::AbstractModel
        # @param OutputStreamWidth: 监播任务输出流宽度像素。范围[1,1920]。建议至少大于100像素。
        # @type OutputStreamWidth: Integer
        # @param OutputStreamHeight: 监播任务输出流长度像素。范围[1,1080]，建议至少大于100像素。
        # @type OutputStreamHeight: Integer
        # @param OutputStreamName: 监播任务输出流名称。
        # 不填时，系统会自动生成。
        # 256字节以内，只允许包含字母、数字、‘-’，‘_’，'.'字符。
        # @type OutputStreamName: String
        # @param OutputDomain: 监播任务播放域名。128字节以内，只允许填处于启用状态的播放域名。
        # @type OutputDomain: String
        # @param OutputApp: 监播任务播放路径。32字节以内，只允许包含字母、数字、‘-’，‘_’，'.'字符。
        # @type OutputApp: String

        attr_accessor :OutputStreamWidth, :OutputStreamHeight, :OutputStreamName, :OutputDomain, :OutputApp

        def initialize(outputstreamwidth=nil, outputstreamheight=nil, outputstreamname=nil, outputdomain=nil, outputapp=nil)
          @OutputStreamWidth = outputstreamwidth
          @OutputStreamHeight = outputstreamheight
          @OutputStreamName = outputstreamname
          @OutputDomain = outputdomain
          @OutputApp = outputapp
        end

        def deserialize(params)
          @OutputStreamWidth = params['OutputStreamWidth']
          @OutputStreamHeight = params['OutputStreamHeight']
          @OutputStreamName = params['OutputStreamName']
          @OutputDomain = params['OutputDomain']
          @OutputApp = params['OutputApp']
        end
      end

      # 日志url信息。
      class LogInfo < TencentCloud::Common::AbstractModel
        # @param LogName: <p>日志名称。</p>
        # @type LogName: String
        # @param LogUrl: <p>日志 URL。</p>
        # @type LogUrl: String
        # @param LogTime: <p>日志生成时间。<br>注：此字段为北京时间（UTC+8时区）。</p>
        # @type LogTime: String
        # @param FileSize: <p>文件大小，单位字节。</p>
        # @type FileSize: Integer

        attr_accessor :LogName, :LogUrl, :LogTime, :FileSize

        def initialize(logname=nil, logurl=nil, logtime=nil, filesize=nil)
          @LogName = logname
          @LogUrl = logurl
          @LogTime = logtime
          @FileSize = filesize
        end

        def deserialize(params)
          @LogName = params['LogName']
          @LogUrl = params['LogUrl']
          @LogTime = params['LogTime']
          @FileSize = params['FileSize']
        end
      end

      # 媒体处理结果，包含智能语音识别、智能文字识别结果
      class MPSResult < TencentCloud::Common::AbstractModel
        # @param AiAsrResults: 智能语音识别结果。
        # @type AiAsrResults: Array
        # @param AiOcrResults: 智能文字识别结果。
        # @type AiOcrResults: Array
        # @param StreamQuaCtrlResults: 内容质检结果。
        # @type StreamQuaCtrlResults: Array

        attr_accessor :AiAsrResults, :AiOcrResults, :StreamQuaCtrlResults

        def initialize(aiasrresults=nil, aiocrresults=nil, streamquactrlresults=nil)
          @AiAsrResults = aiasrresults
          @AiOcrResults = aiocrresults
          @StreamQuaCtrlResults = streamquactrlresults
        end

        def deserialize(params)
          @AiAsrResults = params['AiAsrResults']
          @AiOcrResults = params['AiOcrResults']
          @StreamQuaCtrlResults = params['StreamQuaCtrlResults']
        end
      end

      # 混流抠图参数
      class MixPortraitSegmentParams < TencentCloud::Common::AbstractModel
        # @param Color: 抠图背景颜色，
        # 常用的颜色有：
        # 红色：0xcc0033。
        # 黄色：0xcc9900。
        # 绿色：0xcccc33。
        # 蓝色：0x99CCFF。
        # 黑色：0x000000。
        # 白色：0xFFFFFF。
        # 灰色：0x999999。
        # @type Color: String

        attr_accessor :Color

        def initialize(color=nil)
          @Color = color
        end

        def deserialize(params)
          @Color = params['Color']
        end
      end

      # ModifyAuditKeywordLib请求参数结构体
      class ModifyAuditKeywordLibRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>自定义词库名称。</p>
        # @type Name: String
        # @param Description: <p>自定义词库描述。</p>
        # @type Description: String
        # @param Suggestion: <p>处理建议。<br>可取值：Review 疑似，Block 违规。</p>
        # @type Suggestion: String
        # @param LibId: <p>要更新的词库 Id。</p>
        # @type LibId: String

        attr_accessor :Name, :Description, :Suggestion, :LibId

        def initialize(name=nil, description=nil, suggestion=nil, libid=nil)
          @Name = name
          @Description = description
          @Suggestion = suggestion
          @LibId = libid
        end

        def deserialize(params)
          @Name = params['Name']
          @Description = params['Description']
          @Suggestion = params['Suggestion']
          @LibId = params['LibId']
        end
      end

      # ModifyAuditKeywordLib返回参数结构体
      class ModifyAuditKeywordLibResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAuditTemplate请求参数结构体
      class ModifyAuditTemplateRequest < TencentCloud::Common::AbstractModel
        # @param AuditTemplate: <p>审核模板。</p>
        # @type AuditTemplate: :class:`Tencentcloud::Live.v20180801.models.AuditTemplate`

        attr_accessor :AuditTemplate

        def initialize(audittemplate=nil)
          @AuditTemplate = audittemplate
        end

        def deserialize(params)
          unless params['AuditTemplate'].nil?
            @AuditTemplate = AuditTemplate.new
            @AuditTemplate.deserialize(params['AuditTemplate'])
          end
        end
      end

      # ModifyAuditTemplate返回参数结构体
      class ModifyAuditTemplateResponse < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 ID 。</p>
        # @type TemplateId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TemplateId, :RequestId

        def initialize(templateid=nil, requestid=nil)
          @TemplateId = templateid
          @RequestId = requestid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyCasterInputInfo请求参数结构体
      class ModifyCasterInputInfoRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: <p>导播台ID。</p>
        # @type CasterId: Integer
        # @param InputInfo: <p>修改的导播台输入源信息</p>
        # @type InputInfo: :class:`Tencentcloud::Live.v20180801.models.CasterInputInfo`

        attr_accessor :CasterId, :InputInfo

        def initialize(casterid=nil, inputinfo=nil)
          @CasterId = casterid
          @InputInfo = inputinfo
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          unless params['InputInfo'].nil?
            @InputInfo = CasterInputInfo.new
            @InputInfo.deserialize(params['InputInfo'])
          end
        end
      end

      # ModifyCasterInputInfo返回参数结构体
      class ModifyCasterInputInfoResponse < TencentCloud::Common::AbstractModel
        # @param InputPlayUrl: <p>修改输入源后的预览地址。注：该地址仅作为预览使用，不可分发。</p>
        # @type InputPlayUrl: String
        # @param InputWebRTCPlayUrl: <p>修改后的输入源webrtc预览地址。该地址需配合腾讯云快直播播放SDK使用。注：该地址仅做预览使用，不可分发。</p>
        # @type InputWebRTCPlayUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InputPlayUrl, :InputWebRTCPlayUrl, :RequestId

        def initialize(inputplayurl=nil, inputwebrtcplayurl=nil, requestid=nil)
          @InputPlayUrl = inputplayurl
          @InputWebRTCPlayUrl = inputwebrtcplayurl
          @RequestId = requestid
        end

        def deserialize(params)
          @InputPlayUrl = params['InputPlayUrl']
          @InputWebRTCPlayUrl = params['InputWebRTCPlayUrl']
          @RequestId = params['RequestId']
        end
      end

      # ModifyCasterLayoutInfo请求参数结构体
      class ModifyCasterLayoutInfoRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: <p>导播台ID。</p>
        # @type CasterId: Integer
        # @param LayoutInfo: <p>导播台布局参数信息。</p>
        # @type LayoutInfo: :class:`Tencentcloud::Live.v20180801.models.CasterLayoutInfo`

        attr_accessor :CasterId, :LayoutInfo

        def initialize(casterid=nil, layoutinfo=nil)
          @CasterId = casterid
          @LayoutInfo = layoutinfo
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          unless params['LayoutInfo'].nil?
            @LayoutInfo = CasterLayoutInfo.new
            @LayoutInfo.deserialize(params['LayoutInfo'])
          end
        end
      end

      # ModifyCasterLayoutInfo返回参数结构体
      class ModifyCasterLayoutInfoResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCasterMarkPicInfo请求参数结构体
      class ModifyCasterMarkPicInfoRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer
        # @param MarkPicInfo: 新的水印信息。
        # @type MarkPicInfo: :class:`Tencentcloud::Live.v20180801.models.CasterMarkPicInfo`

        attr_accessor :CasterId, :MarkPicInfo

        def initialize(casterid=nil, markpicinfo=nil)
          @CasterId = casterid
          @MarkPicInfo = markpicinfo
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          unless params['MarkPicInfo'].nil?
            @MarkPicInfo = CasterMarkPicInfo.new
            @MarkPicInfo.deserialize(params['MarkPicInfo'])
          end
        end
      end

      # ModifyCasterMarkPicInfo返回参数结构体
      class ModifyCasterMarkPicInfoResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCasterMarkWordInfo请求参数结构体
      class ModifyCasterMarkWordInfoRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer
        # @param MarkWordInfo: 修改的文本配置。
        # @type MarkWordInfo: :class:`Tencentcloud::Live.v20180801.models.CasterMarkWordInfo`

        attr_accessor :CasterId, :MarkWordInfo

        def initialize(casterid=nil, markwordinfo=nil)
          @CasterId = casterid
          @MarkWordInfo = markwordinfo
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          unless params['MarkWordInfo'].nil?
            @MarkWordInfo = CasterMarkWordInfo.new
            @MarkWordInfo.deserialize(params['MarkWordInfo'])
          end
        end
      end

      # ModifyCasterMarkWordInfo返回参数结构体
      class ModifyCasterMarkWordInfoResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCasterOutputInfo请求参数结构体
      class ModifyCasterOutputInfoRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer
        # @param OutputInfo: 导播台推流参数信息。
        # @type OutputInfo: :class:`Tencentcloud::Live.v20180801.models.CasterOutputInfo`

        attr_accessor :CasterId, :OutputInfo

        def initialize(casterid=nil, outputinfo=nil)
          @CasterId = casterid
          @OutputInfo = outputinfo
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          unless params['OutputInfo'].nil?
            @OutputInfo = CasterOutputInfo.new
            @OutputInfo.deserialize(params['OutputInfo'])
          end
        end
      end

      # ModifyCasterOutputInfo返回参数结构体
      class ModifyCasterOutputInfoResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCaster请求参数结构体
      class ModifyCasterRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: <p>导播台ID</p>
        # @type CasterId: Integer
        # @param CasterName: <p>导播台名称</p>
        # @type CasterName: String
        # @param Description: <p>导播台的描述，最大允许长度256</p>
        # @type Description: String
        # @param RecordTemplateId: <p>录制模板id。默认为0。当使用直播录制功能时，可将使用的录制模板填入。该接口仅保存字段，不涉及任何录制功能。</p>
        # @type RecordTemplateId: Integer
        # @param RecordStatus: <p>录制状态，当调用录制接口后，可通过该字段保存录制状态。<br>0：未录制<br>1：录制中<br>该接口仅保存字段，不涉及任何录制处理。</p>
        # @type RecordStatus: Integer
        # @param ExpireTime: <p>导播台的过期时间戳。值为-1或unix时间戳。<br>默认值为-1。<br>当值为-1时，表示该导播台永不过期。<br>当值为正常unix时间戳时，导播台将在该时间过期。<br>导播台过期后，预监与主监画面将自动停止，转推自动停止。<br>点播、直播url将停止转拉，推流url需自行停止推流。</p>
        # @type ExpireTime: Integer
        # @param DelayTime: <p>导播台延时播放时间，单位为秒。<br>默认为0，最大支持300秒</p>
        # @type DelayTime: Integer
        # @param TransitionType: <p>导播台转场类型。<br>默认为空。<br>允许使用通过DescribeCasterTransitionTypes接口中查询到的转场类型。</p>
        # @type TransitionType: String
        # @param PgmWidth: <p>导播台主监输出的宽度，单位为像素。<br>默认为1280，最大允许4096。</p>
        # @type PgmWidth: Integer
        # @param PgmHeight: <p>导播台主监输出的高度，单位为像素。<br>默认为720，最大允许2160。</p>
        # @type PgmHeight: Integer
        # @param PgmFps: <p>导播台主监输出的帧率。<br>默认为0，表示随源输出。 最大支持60。</p>
        # @type PgmFps: Integer
        # @param PgmBitRate: <p>导播台主监输出的码率，单位为kbps。<br>默认为0，表示随源的码率输出。<br>最大允许10000kbps。</p>
        # @type PgmBitRate: Integer
        # @param FeeType: <p>导播台的计费类型。<br>0 通用型<br>1 播单型。<br>注： 本参数暂无作用。</p>
        # @type FeeType: Integer
        # @param RecordTaskId: <p>录制接口返回的taskid<br>注：该接口只做字段保存，不涉及录制操作。</p>
        # @type RecordTaskId: String
        # @param PgmAudioBitRate: <p>导播台主监输出的音频码率，单位为kbps。<br>可选项：[0, 128, 192, 256]<br>默认值为0，表示随源的音频码率输出。</p>
        # @type PgmAudioBitRate: Integer
        # @param PgmVcodec: <p>导播台主监输出的编码方式</p><p>枚举值：</p><ul><li>h264： h264编码</li><li>h265： h265编码</li></ul><p>默认值：h264</p>
        # @type PgmVcodec: String

        attr_accessor :CasterId, :CasterName, :Description, :RecordTemplateId, :RecordStatus, :ExpireTime, :DelayTime, :TransitionType, :PgmWidth, :PgmHeight, :PgmFps, :PgmBitRate, :FeeType, :RecordTaskId, :PgmAudioBitRate, :PgmVcodec

        def initialize(casterid=nil, castername=nil, description=nil, recordtemplateid=nil, recordstatus=nil, expiretime=nil, delaytime=nil, transitiontype=nil, pgmwidth=nil, pgmheight=nil, pgmfps=nil, pgmbitrate=nil, feetype=nil, recordtaskid=nil, pgmaudiobitrate=nil, pgmvcodec=nil)
          @CasterId = casterid
          @CasterName = castername
          @Description = description
          @RecordTemplateId = recordtemplateid
          @RecordStatus = recordstatus
          @ExpireTime = expiretime
          @DelayTime = delaytime
          @TransitionType = transitiontype
          @PgmWidth = pgmwidth
          @PgmHeight = pgmheight
          @PgmFps = pgmfps
          @PgmBitRate = pgmbitrate
          @FeeType = feetype
          @RecordTaskId = recordtaskid
          @PgmAudioBitRate = pgmaudiobitrate
          @PgmVcodec = pgmvcodec
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          @CasterName = params['CasterName']
          @Description = params['Description']
          @RecordTemplateId = params['RecordTemplateId']
          @RecordStatus = params['RecordStatus']
          @ExpireTime = params['ExpireTime']
          @DelayTime = params['DelayTime']
          @TransitionType = params['TransitionType']
          @PgmWidth = params['PgmWidth']
          @PgmHeight = params['PgmHeight']
          @PgmFps = params['PgmFps']
          @PgmBitRate = params['PgmBitRate']
          @FeeType = params['FeeType']
          @RecordTaskId = params['RecordTaskId']
          @PgmAudioBitRate = params['PgmAudioBitRate']
          @PgmVcodec = params['PgmVcodec']
        end
      end

      # ModifyCaster返回参数结构体
      class ModifyCasterResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCustomDictTemplate请求参数结构体
      class ModifyCustomDictTemplateRequest < TencentCloud::Common::AbstractModel
        # @param CustomDictTemplate: <p>直播字幕模板。</p>
        # @type CustomDictTemplate: :class:`Tencentcloud::Live.v20180801.models.HotWordsTemplate`

        attr_accessor :CustomDictTemplate

        def initialize(customdicttemplate=nil)
          @CustomDictTemplate = customdicttemplate
        end

        def deserialize(params)
          unless params['CustomDictTemplate'].nil?
            @CustomDictTemplate = HotWordsTemplate.new
            @CustomDictTemplate.deserialize(params['CustomDictTemplate'])
          end
        end
      end

      # ModifyCustomDictTemplate返回参数结构体
      class ModifyCustomDictTemplateResponse < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 ID 。</p>
        # @type TemplateId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TemplateId, :RequestId

        def initialize(templateid=nil, requestid=nil)
          @TemplateId = templateid
          @RequestId = requestid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyLiveAvatarRoom请求参数结构体
      class ModifyLiveAvatarRoomRequest < TencentCloud::Common::AbstractModel
        # @param RoomId: <p>数字人直播间 ID。</p>
        # @type RoomId: String
        # @param Name: <p>直播间名称。</p>
        # @type Name: String
        # @param AvatarKey: <p>数字人形象KEY。</p>
        # @type AvatarKey: String
        # @param TimbreKey: <p>音色KEY。</p>
        # @type TimbreKey: String
        # @param BackgroundUrl: <p>背景图片URL。</p>
        # @type BackgroundUrl: String
        # @param AnchorScale: <p>主播大小，默认1.00。<br>取值范围(0, 15.00]。<br>精度：使用小数点后两位。</p>
        # @type AnchorScale: Float
        # @param AnchorVerticalPos: <p>主播纵向位置。默认-1贴底部。<br>左上角为原点，形象顶部离屏幕顶部的距离，最大不能使形象底部超出屏幕。<br>即该纵向位置最大为：数字人分辨率的高 - 形象高。</p>
        # @type AnchorVerticalPos: Integer
        # @param AnchorHorizontalPos: <p>主播横向位置。默认-1居中。<br>左上角为原点，形象左侧离左侧屏幕的距离。最大值不可使形象右侧超出右侧屏幕。<br>即最大值为：数字人分辨率的宽 - 形象宽。</p>
        # @type AnchorHorizontalPos: Integer
        # @param SpeechSpeed: <p>语速（1.0为正常语速，范围[0.6-2.5]，值为0.6时播报语速最慢，值为2.5时播报语速最快。</p>
        # @type SpeechSpeed: Float
        # @param SpeechVolume: <p>音量大小，范围[0，10]，对应音量大小。默认为5，代表正常音量，值越大音量越高。</p>
        # @type SpeechVolume: Integer
        # @param Operator: <p>操作者。</p>
        # @type Operator: String
        # @param RoomType: <p>房间类型。AIGC：AIGC形象房间；PRESET：预设形象房间</p><p>枚举值：</p><ul><li>AIGC： AIGC形象房间</li><li>PRESET： 预设形象房间</li></ul>
        # @type RoomType: String

        attr_accessor :RoomId, :Name, :AvatarKey, :TimbreKey, :BackgroundUrl, :AnchorScale, :AnchorVerticalPos, :AnchorHorizontalPos, :SpeechSpeed, :SpeechVolume, :Operator, :RoomType

        def initialize(roomid=nil, name=nil, avatarkey=nil, timbrekey=nil, backgroundurl=nil, anchorscale=nil, anchorverticalpos=nil, anchorhorizontalpos=nil, speechspeed=nil, speechvolume=nil, operator=nil, roomtype=nil)
          @RoomId = roomid
          @Name = name
          @AvatarKey = avatarkey
          @TimbreKey = timbrekey
          @BackgroundUrl = backgroundurl
          @AnchorScale = anchorscale
          @AnchorVerticalPos = anchorverticalpos
          @AnchorHorizontalPos = anchorhorizontalpos
          @SpeechSpeed = speechspeed
          @SpeechVolume = speechvolume
          @Operator = operator
          @RoomType = roomtype
        end

        def deserialize(params)
          @RoomId = params['RoomId']
          @Name = params['Name']
          @AvatarKey = params['AvatarKey']
          @TimbreKey = params['TimbreKey']
          @BackgroundUrl = params['BackgroundUrl']
          @AnchorScale = params['AnchorScale']
          @AnchorVerticalPos = params['AnchorVerticalPos']
          @AnchorHorizontalPos = params['AnchorHorizontalPos']
          @SpeechSpeed = params['SpeechSpeed']
          @SpeechVolume = params['SpeechVolume']
          @Operator = params['Operator']
          @RoomType = params['RoomType']
        end
      end

      # ModifyLiveAvatarRoom返回参数结构体
      class ModifyLiveAvatarRoomResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLiveAvatarScript请求参数结构体
      class ModifyLiveAvatarScriptRequest < TencentCloud::Common::AbstractModel
        # @param ScriptId: 数字人直播间话术 ID。
        # @type ScriptId: String
        # @param Title: 话术标题，限制500字节。
        # @type Title: String
        # @param Content: 话术内容，限制1000字节。
        # @type Content: String
        # @param SpecifyPosition: 修改已有话术的位置。
        # 比如已有话术三条，位置分别为100，200，300。
        # 可将第三条话术改到第一条和第二条中间，则可指定第三条话术的位置为 150。
        # 每次指定尽量取两条话术的中间位置，如50,150等，为后面顺序调整预留位置。
        # @type SpecifyPosition: Integer
        # @param Operator: 操作者。
        # @type Operator: String

        attr_accessor :ScriptId, :Title, :Content, :SpecifyPosition, :Operator

        def initialize(scriptid=nil, title=nil, content=nil, specifyposition=nil, operator=nil)
          @ScriptId = scriptid
          @Title = title
          @Content = content
          @SpecifyPosition = specifyposition
          @Operator = operator
        end

        def deserialize(params)
          @ScriptId = params['ScriptId']
          @Title = params['Title']
          @Content = params['Content']
          @SpecifyPosition = params['SpecifyPosition']
          @Operator = params['Operator']
        end
      end

      # ModifyLiveAvatarScript返回参数结构体
      class ModifyLiveAvatarScriptResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLiveCallbackTemplate请求参数结构体
      class ModifyLiveCallbackTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: DescribeLiveCallbackTemplates接口返回的模板 ID。
        # @type TemplateId: Integer
        # @param TemplateName: 模板名称。
        # @type TemplateName: String
        # @param Description: 描述信息。
        # @type Description: String
        # @param StreamBeginNotifyUrl: 开播回调 URL。
        # @type StreamBeginNotifyUrl: String
        # @param StreamEndNotifyUrl: 断流回调 URL。
        # @type StreamEndNotifyUrl: String
        # @param RecordNotifyUrl: 录制文件回调 URL。
        # @type RecordNotifyUrl: String
        # @param RecordStatusNotifyUrl: 录制状态回调 URL 。
        # @type RecordStatusNotifyUrl: String
        # @param SnapshotNotifyUrl: 截图回调 URL。
        # @type SnapshotNotifyUrl: String
        # @param PornCensorshipNotifyUrl: 鉴黄回调 URL。
        # @type PornCensorshipNotifyUrl: String
        # @param CallbackKey: 回调 Key，回调 URL 公用，回调签名详见事件消息通知文档。
        # [事件消息通知](/document/product/267/32744)。
        # @type CallbackKey: String
        # @param PushExceptionNotifyUrl: 推流异常回调 URL。
        # @type PushExceptionNotifyUrl: String
        # @param AudioAuditNotifyUrl: 音频审核回调 URL。
        # @type AudioAuditNotifyUrl: String
        # @param RecordExceptionNotifyUrl: 录制异常回调 URL。
        # @type RecordExceptionNotifyUrl: String
        # @param RecordExceptionLevels: 录制异常回调级别，可选择：error、warning、info。
        # @type RecordExceptionLevels: Array

        attr_accessor :TemplateId, :TemplateName, :Description, :StreamBeginNotifyUrl, :StreamEndNotifyUrl, :RecordNotifyUrl, :RecordStatusNotifyUrl, :SnapshotNotifyUrl, :PornCensorshipNotifyUrl, :CallbackKey, :PushExceptionNotifyUrl, :AudioAuditNotifyUrl, :RecordExceptionNotifyUrl, :RecordExceptionLevels

        def initialize(templateid=nil, templatename=nil, description=nil, streambeginnotifyurl=nil, streamendnotifyurl=nil, recordnotifyurl=nil, recordstatusnotifyurl=nil, snapshotnotifyurl=nil, porncensorshipnotifyurl=nil, callbackkey=nil, pushexceptionnotifyurl=nil, audioauditnotifyurl=nil, recordexceptionnotifyurl=nil, recordexceptionlevels=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @Description = description
          @StreamBeginNotifyUrl = streambeginnotifyurl
          @StreamEndNotifyUrl = streamendnotifyurl
          @RecordNotifyUrl = recordnotifyurl
          @RecordStatusNotifyUrl = recordstatusnotifyurl
          @SnapshotNotifyUrl = snapshotnotifyurl
          @PornCensorshipNotifyUrl = porncensorshipnotifyurl
          @CallbackKey = callbackkey
          @PushExceptionNotifyUrl = pushexceptionnotifyurl
          @AudioAuditNotifyUrl = audioauditnotifyurl
          @RecordExceptionNotifyUrl = recordexceptionnotifyurl
          @RecordExceptionLevels = recordexceptionlevels
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @Description = params['Description']
          @StreamBeginNotifyUrl = params['StreamBeginNotifyUrl']
          @StreamEndNotifyUrl = params['StreamEndNotifyUrl']
          @RecordNotifyUrl = params['RecordNotifyUrl']
          @RecordStatusNotifyUrl = params['RecordStatusNotifyUrl']
          @SnapshotNotifyUrl = params['SnapshotNotifyUrl']
          @PornCensorshipNotifyUrl = params['PornCensorshipNotifyUrl']
          @CallbackKey = params['CallbackKey']
          @PushExceptionNotifyUrl = params['PushExceptionNotifyUrl']
          @AudioAuditNotifyUrl = params['AudioAuditNotifyUrl']
          @RecordExceptionNotifyUrl = params['RecordExceptionNotifyUrl']
          @RecordExceptionLevels = params['RecordExceptionLevels']
        end
      end

      # ModifyLiveCallbackTemplate返回参数结构体
      class ModifyLiveCallbackTemplateResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLiveDomainCertBindings请求参数结构体
      class ModifyLiveDomainCertBindingsRequest < TencentCloud::Common::AbstractModel
        # @param DomainInfos: <p>要绑定证书的播放域名/状态 信息列表。<br>如果CloudCertId和证书公钥私钥对均不传，且域名列表已有绑定规则，只批量更新域名https规则的启用状态，并把未上传至腾讯云ssl的已有自有证书上传。</p>
        # @type DomainInfos: Array
        # @param CloudCertId: <p>腾讯云ssl的证书Id。<br>见 https://cloud.tencent.com/document/api/400/41665</p>
        # @type CloudCertId: String
        # @param CertificatePublicKey: <p>证书公钥。<br>CloudCertId和公钥私钥对二选一，若CloudCertId将会舍弃公钥和私钥参数，否则将自动先把公钥私钥对上传至ssl新建证书，并使用上传成功后返回的CloudCertId。</p>
        # @type CertificatePublicKey: String
        # @param CertificatePrivateKey: <p>证书私钥。<br>CloudCertId和公钥私钥对二选一，若传CloudCertId将会舍弃公钥和私钥参数，否则将自动先把公钥私钥对上传至ssl新建证书，并使用上传成功后返回的CloudCertId。</p>
        # @type CertificatePrivateKey: String
        # @param CertificateAlias: <p>上传至ssl证书中心的备注信息，只有新建证书时有效。传CloudCertId时会忽略。</p>
        # @type CertificateAlias: String

        attr_accessor :DomainInfos, :CloudCertId, :CertificatePublicKey, :CertificatePrivateKey, :CertificateAlias

        def initialize(domaininfos=nil, cloudcertid=nil, certificatepublickey=nil, certificateprivatekey=nil, certificatealias=nil)
          @DomainInfos = domaininfos
          @CloudCertId = cloudcertid
          @CertificatePublicKey = certificatepublickey
          @CertificatePrivateKey = certificateprivatekey
          @CertificateAlias = certificatealias
        end

        def deserialize(params)
          unless params['DomainInfos'].nil?
            @DomainInfos = []
            params['DomainInfos'].each do |i|
              livecertdomaininfo_tmp = LiveCertDomainInfo.new
              livecertdomaininfo_tmp.deserialize(i)
              @DomainInfos << livecertdomaininfo_tmp
            end
          end
          @CloudCertId = params['CloudCertId']
          @CertificatePublicKey = params['CertificatePublicKey']
          @CertificatePrivateKey = params['CertificatePrivateKey']
          @CertificateAlias = params['CertificateAlias']
        end
      end

      # ModifyLiveDomainCertBindings返回参数结构体
      class ModifyLiveDomainCertBindingsResponse < TencentCloud::Common::AbstractModel
        # @param MismatchedDomainNames: <p>DomainNames 入参中，与证书不匹配的域名列表，将会跳过处理。</p>
        # @type MismatchedDomainNames: Array
        # @param Errors: <p>操作失败的域名及错误码，错误信息，包括MismatchedDomainNames中的域名。</p>
        # @type Errors: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MismatchedDomainNames, :Errors, :RequestId

        def initialize(mismatcheddomainnames=nil, errors=nil, requestid=nil)
          @MismatchedDomainNames = mismatcheddomainnames
          @Errors = errors
          @RequestId = requestid
        end

        def deserialize(params)
          @MismatchedDomainNames = params['MismatchedDomainNames']
          unless params['Errors'].nil?
            @Errors = []
            params['Errors'].each do |i|
              batchdomainoperateerrors_tmp = BatchDomainOperateErrors.new
              batchdomainoperateerrors_tmp.deserialize(i)
              @Errors << batchdomainoperateerrors_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyLiveDomainReferer请求参数结构体
      class ModifyLiveDomainRefererRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 播放域名。
        # @type DomainName: String
        # @param Enable: 是否开启当前域名的 Referer 黑白名单鉴权。
        # @type Enable: Integer
        # @param Type: 名单类型，0：黑名单，1：白名单。
        # @type Type: Integer
        # @param AllowEmpty: 是否允许空 Referer，0：不允许，1：允许。
        # @type AllowEmpty: Integer
        # @param Rules: Referer 名单列表，以;分隔。
        # @type Rules: String

        attr_accessor :DomainName, :Enable, :Type, :AllowEmpty, :Rules

        def initialize(domainname=nil, enable=nil, type=nil, allowempty=nil, rules=nil)
          @DomainName = domainname
          @Enable = enable
          @Type = type
          @AllowEmpty = allowempty
          @Rules = rules
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @Enable = params['Enable']
          @Type = params['Type']
          @AllowEmpty = params['AllowEmpty']
          @Rules = params['Rules']
        end
      end

      # ModifyLiveDomainReferer返回参数结构体
      class ModifyLiveDomainRefererResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLivePadTemplate请求参数结构体
      class ModifyLivePadTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板id。</p>
        # @type TemplateId: Integer
        # @param Url: <p>垫片内容。</p>
        # @type Url: String
        # @param WaitDuration: <p>断流等待时间。<br>取值范围：0-30000。<br>单位：ms。</p>
        # @type WaitDuration: Integer
        # @param MaxDuration: <p>最大垫片时长。<br>取值范围：0 - 正无穷。<br>单位：ms。</p>
        # @type MaxDuration: Integer
        # @param TemplateName: <p>模板名称。<br>长度上限：255字节。<br>仅支持中文、英文、数字、_、-。</p>
        # @type TemplateName: String
        # @param Description: <p>描述信息。<br>长度上限：1024字节。<br>仅支持中文、英文、数字、_、-。</p>
        # @type Description: String
        # @param Type: <p>垫片内容类型： 1：图片，2：视频。 默认值：1。</p>
        # @type Type: Integer
        # @param TriggerCondition: <p>断流垫片触发条件</p><p>枚举值：</p><ul><li>0： 主动及异常断流</li><li>1： 异常断流</li></ul><p>默认值：0</p>
        # @type TriggerCondition: Integer

        attr_accessor :TemplateId, :Url, :WaitDuration, :MaxDuration, :TemplateName, :Description, :Type, :TriggerCondition

        def initialize(templateid=nil, url=nil, waitduration=nil, maxduration=nil, templatename=nil, description=nil, type=nil, triggercondition=nil)
          @TemplateId = templateid
          @Url = url
          @WaitDuration = waitduration
          @MaxDuration = maxduration
          @TemplateName = templatename
          @Description = description
          @Type = type
          @TriggerCondition = triggercondition
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @Url = params['Url']
          @WaitDuration = params['WaitDuration']
          @MaxDuration = params['MaxDuration']
          @TemplateName = params['TemplateName']
          @Description = params['Description']
          @Type = params['Type']
          @TriggerCondition = params['TriggerCondition']
        end
      end

      # ModifyLivePadTemplate返回参数结构体
      class ModifyLivePadTemplateResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLivePlayAuthKey请求参数结构体
      class ModifyLivePlayAuthKeyRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 播放域名。
        # @type DomainName: String
        # @param Enable: 是否启用，0：关闭，1：启用。
        # 不传表示不修改当前值。
        # @type Enable: Integer
        # @param AuthKey: 鉴权key。
        # 不传表示不修改当前值。
        # @type AuthKey: String
        # @param AuthDelta: 有效时间，单位：秒。
        # 不传表示不修改当前值。
        # @type AuthDelta: Integer
        # @param AuthBackKey: 鉴权备用key。
        # 不传表示不修改当前值。
        # @type AuthBackKey: String

        attr_accessor :DomainName, :Enable, :AuthKey, :AuthDelta, :AuthBackKey

        def initialize(domainname=nil, enable=nil, authkey=nil, authdelta=nil, authbackkey=nil)
          @DomainName = domainname
          @Enable = enable
          @AuthKey = authkey
          @AuthDelta = authdelta
          @AuthBackKey = authbackkey
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @Enable = params['Enable']
          @AuthKey = params['AuthKey']
          @AuthDelta = params['AuthDelta']
          @AuthBackKey = params['AuthBackKey']
        end
      end

      # ModifyLivePlayAuthKey返回参数结构体
      class ModifyLivePlayAuthKeyResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLivePlayDomain请求参数结构体
      class ModifyLivePlayDomainRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 播放域名。
        # @type DomainName: String
        # @param PlayType: 拉流域名类型。1-国内；2-全球；3-境外
        # @type PlayType: Integer

        attr_accessor :DomainName, :PlayType

        def initialize(domainname=nil, playtype=nil)
          @DomainName = domainname
          @PlayType = playtype
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @PlayType = params['PlayType']
        end
      end

      # ModifyLivePlayDomain返回参数结构体
      class ModifyLivePlayDomainResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLivePullStreamTask请求参数结构体
      class ModifyLivePullStreamTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务Id。
        # @type TaskId: String
        # @param Operator: 操作人姓名。
        # @type Operator: String
        # @param SourceUrls: 拉流源url列表。
        # SourceType为直播（PullLivePushLive）只可以填1个，
        # SourceType为点播（PullVodPushLive）可以填多个，上限30个。
        # @type SourceUrls: Array
        # @param StartTime: 开始时间。
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#I)。
        # @type StartTime: String
        # @param EndTime: 结束时间，注意：
        # 1. 结束时间必须大于开始时间；
        # 2. 结束时间和开始时间必须大于当前时间；
        # 3. 结束时间 和 开始时间 间隔必须小于30天。
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/267/38543#I)。
        # 4. 只修改EndTime进行续期， 不会影响正在进行中的任务。
        # @type EndTime: String
        # @param VodLoopTimes: 点播拉流转推循环次数。
        # -1：无限循环，直到任务结束。
        # 0：不循环。
        # >0：具体循环次数。次数和时间以先结束的为准。
        # 注意：拉流源为点播，该配置生效。
        # @type VodLoopTimes: Integer
        # @param VodRefreshType: 点播更新SourceUrls后的播放方式：
        # ImmediateNewSource：立即从更新的拉流源开始播放；
        # ContinueBreakPoint：从上次断流url源的断点处继续，结束后再使用新的拉流源。
        # 注意：拉流源为点播，该配置生效。
        # @type VodRefreshType: String
        # @param Status: 任务状态：
        # enable - 启用，
        # pause - 暂停。
        # @type Status: String
        # @param CallbackEvents: 选择需要回调的事件（不填则回调全部）：
        # TaskStart：任务启动回调，
        # TaskExit：任务停止回调，
        # VodSourceFileStart：从点播源文件开始拉流回调，
        # VodSourceFileFinish：从点播源文件拉流结束回调，
        # ResetTaskConfig：任务更新回调。
        # @type CallbackEvents: Array
        # @param CallbackUrl: 自定义回调地址。
        # 相关事件会回调到该地址。
        # @type CallbackUrl: String
        # @param FileIndex: 指定播放文件索引。
        # 注意： 从1开始，不大于SourceUrls中文件个数。
        # @type FileIndex: Integer
        # @param OffsetTime: 指定播放文件偏移。
        # 注意：
        # 1. 单位：秒，配合FileIndex使用。
        # @type OffsetTime: Integer
        # @param SpecifyTaskId: 指定任务 ID 修改任务。

        # 注意：该自定义任务 ID 只有在创建任务时指定了，才可在此处修改时使用。否则请使用系统返回的任务 ID。
        # @type SpecifyTaskId: String
        # @param ToUrl: 目标 Url。
        # 换目标地址，会断流重推到新地址。
        # @type ToUrl: String
        # @param Comment: 任务备注。
        # @type Comment: String
        # @param BackupSourceType: 备源的类型：
        # PullLivePushLive -直播，
        # PullVodPushLive -点播。
        # 注意：
        # 1. 仅当主源类型为直播源时，备源才会生效。
        # 2. 将该参数置为空，则可将任务去除备源信息。
        # 3. 主直播源拉流中断时，自动使用备源进行拉流。
        # 4. 如果备源为点播文件时，则每次轮播完点播文件就检查主源是否恢复，如果主源恢复则自动切回到主源，否则继续拉备源。
        # @type BackupSourceType: String
        # @param BackupSourceUrl: 备源 URL。
        # 只允许填一个备源 URL
        # @type BackupSourceUrl: String
        # @param WatermarkList: 水印信息列表。
        # 注意：
        # 1. 最多支持4个不同位置的水印。
        # 2. 水印图片 URL 请使用合法外网可访问地址。
        # 3. 支持的水印图片格式：png，jpg等。
        # 4. 轮播任务修改水印后，轮播到下一个文件时新水印生效。
        # 5. 直播源任务修改水印后，水印立即生效。
        # 6. 清除水印时，需携带该水印列表参数，内容为空数组。
        # 7. 暂不支持动图水印。
        # @type WatermarkList: Array
        # @param VodLocalMode: 点播源是否启用本地推流模式，默认0，不启用。
        # 0 - 不启用。
        # 1 - 启用。
        # 注意：启用本地模式后，会将源列表中的 MP4 文件进行本地下载，优先使用本地已下载文件进行推流，提高点播源推流稳定性。使用本地下载文件推流时，会产生增值费用。
        # @type VodLocalMode: Integer
        # @param BackupToUrl: 新的目标地址。传空值，则取消该地址的推流。
        # 传入新值，则替换原有地址。
        # @type BackupToUrl: String
        # @param BackupVodUrl: 点播垫片文件地址。注意：用于在主源拉不到时自动兜底到垫片文件，切到垫片文件后，每次播完垫片会尝试拉主源，如果主源恢复则自动切回主源。可根据需要的轮询检查时长来传入对应时长的垫片文件。
        # @type BackupVodUrl: String

        attr_accessor :TaskId, :Operator, :SourceUrls, :StartTime, :EndTime, :VodLoopTimes, :VodRefreshType, :Status, :CallbackEvents, :CallbackUrl, :FileIndex, :OffsetTime, :SpecifyTaskId, :ToUrl, :Comment, :BackupSourceType, :BackupSourceUrl, :WatermarkList, :VodLocalMode, :BackupToUrl, :BackupVodUrl

        def initialize(taskid=nil, operator=nil, sourceurls=nil, starttime=nil, endtime=nil, vodlooptimes=nil, vodrefreshtype=nil, status=nil, callbackevents=nil, callbackurl=nil, fileindex=nil, offsettime=nil, specifytaskid=nil, tourl=nil, comment=nil, backupsourcetype=nil, backupsourceurl=nil, watermarklist=nil, vodlocalmode=nil, backuptourl=nil, backupvodurl=nil)
          @TaskId = taskid
          @Operator = operator
          @SourceUrls = sourceurls
          @StartTime = starttime
          @EndTime = endtime
          @VodLoopTimes = vodlooptimes
          @VodRefreshType = vodrefreshtype
          @Status = status
          @CallbackEvents = callbackevents
          @CallbackUrl = callbackurl
          @FileIndex = fileindex
          @OffsetTime = offsettime
          @SpecifyTaskId = specifytaskid
          @ToUrl = tourl
          @Comment = comment
          @BackupSourceType = backupsourcetype
          @BackupSourceUrl = backupsourceurl
          @WatermarkList = watermarklist
          @VodLocalMode = vodlocalmode
          @BackupToUrl = backuptourl
          @BackupVodUrl = backupvodurl
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Operator = params['Operator']
          @SourceUrls = params['SourceUrls']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @VodLoopTimes = params['VodLoopTimes']
          @VodRefreshType = params['VodRefreshType']
          @Status = params['Status']
          @CallbackEvents = params['CallbackEvents']
          @CallbackUrl = params['CallbackUrl']
          @FileIndex = params['FileIndex']
          @OffsetTime = params['OffsetTime']
          @SpecifyTaskId = params['SpecifyTaskId']
          @ToUrl = params['ToUrl']
          @Comment = params['Comment']
          @BackupSourceType = params['BackupSourceType']
          @BackupSourceUrl = params['BackupSourceUrl']
          unless params['WatermarkList'].nil?
            @WatermarkList = []
            params['WatermarkList'].each do |i|
              pullpushwatermarkinfo_tmp = PullPushWatermarkInfo.new
              pullpushwatermarkinfo_tmp.deserialize(i)
              @WatermarkList << pullpushwatermarkinfo_tmp
            end
          end
          @VodLocalMode = params['VodLocalMode']
          @BackupToUrl = params['BackupToUrl']
          @BackupVodUrl = params['BackupVodUrl']
        end
      end

      # ModifyLivePullStreamTask返回参数结构体
      class ModifyLivePullStreamTaskResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLivePushAuthKey请求参数结构体
      class ModifyLivePushAuthKeyRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param Enable: 是否启用，0：关闭，1：启用。
        # 不传表示不修改当前值。
        # @type Enable: Integer
        # @param MasterAuthKey: 主鉴权key。
        # 不传表示不修改当前值。
        # @type MasterAuthKey: String
        # @param BackupAuthKey: 备鉴权key。
        # 不传表示不修改当前值。
        # @type BackupAuthKey: String
        # @param AuthDelta: 有效时间，单位：秒。
        # @type AuthDelta: Integer

        attr_accessor :DomainName, :Enable, :MasterAuthKey, :BackupAuthKey, :AuthDelta

        def initialize(domainname=nil, enable=nil, masterauthkey=nil, backupauthkey=nil, authdelta=nil)
          @DomainName = domainname
          @Enable = enable
          @MasterAuthKey = masterauthkey
          @BackupAuthKey = backupauthkey
          @AuthDelta = authdelta
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @Enable = params['Enable']
          @MasterAuthKey = params['MasterAuthKey']
          @BackupAuthKey = params['BackupAuthKey']
          @AuthDelta = params['AuthDelta']
        end
      end

      # ModifyLivePushAuthKey返回参数结构体
      class ModifyLivePushAuthKeyResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLiveRecordTemplate请求参数结构体
      class ModifyLiveRecordTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: DescribeRecordTemplates接口获取到的模板 ID。
        # @type TemplateId: Integer
        # @param TemplateName: 模板名称。
        # @type TemplateName: String
        # @param Description: 描述信息。
        # @type Description: String
        # @param FlvParam: FLV 录制参数，开启 FLV 录制时设置。
        # @type FlvParam: :class:`Tencentcloud::Live.v20180801.models.RecordParam`
        # @param HlsParam: HLS 录制参数，开启 HLS 录制时设置。
        # @type HlsParam: :class:`Tencentcloud::Live.v20180801.models.RecordParam`
        # @param Mp4Param: MP4 录制参数，开启 MP4 录制时设置。
        # @type Mp4Param: :class:`Tencentcloud::Live.v20180801.models.RecordParam`
        # @param AacParam: AAC 录制参数，开启 AAC 录制时设置。
        # @type AacParam: :class:`Tencentcloud::Live.v20180801.models.RecordParam`
        # @param HlsSpecialParam: HLS 录制定制参数。
        # @type HlsSpecialParam: :class:`Tencentcloud::Live.v20180801.models.HlsSpecialParam`
        # @param Mp3Param: MP3 录制参数，开启 MP3 录制时设置。
        # @type Mp3Param: :class:`Tencentcloud::Live.v20180801.models.RecordParam`
        # @param RemoveWatermark: 是否去除水印，类型为慢直播时此参数无效。
        # @type RemoveWatermark: Boolean
        # @param FlvSpecialParam: FLV 录制定制参数。
        # @type FlvSpecialParam: :class:`Tencentcloud::Live.v20180801.models.FlvSpecialParam`

        attr_accessor :TemplateId, :TemplateName, :Description, :FlvParam, :HlsParam, :Mp4Param, :AacParam, :HlsSpecialParam, :Mp3Param, :RemoveWatermark, :FlvSpecialParam

        def initialize(templateid=nil, templatename=nil, description=nil, flvparam=nil, hlsparam=nil, mp4param=nil, aacparam=nil, hlsspecialparam=nil, mp3param=nil, removewatermark=nil, flvspecialparam=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @Description = description
          @FlvParam = flvparam
          @HlsParam = hlsparam
          @Mp4Param = mp4param
          @AacParam = aacparam
          @HlsSpecialParam = hlsspecialparam
          @Mp3Param = mp3param
          @RemoveWatermark = removewatermark
          @FlvSpecialParam = flvspecialparam
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @Description = params['Description']
          unless params['FlvParam'].nil?
            @FlvParam = RecordParam.new
            @FlvParam.deserialize(params['FlvParam'])
          end
          unless params['HlsParam'].nil?
            @HlsParam = RecordParam.new
            @HlsParam.deserialize(params['HlsParam'])
          end
          unless params['Mp4Param'].nil?
            @Mp4Param = RecordParam.new
            @Mp4Param.deserialize(params['Mp4Param'])
          end
          unless params['AacParam'].nil?
            @AacParam = RecordParam.new
            @AacParam.deserialize(params['AacParam'])
          end
          unless params['HlsSpecialParam'].nil?
            @HlsSpecialParam = HlsSpecialParam.new
            @HlsSpecialParam.deserialize(params['HlsSpecialParam'])
          end
          unless params['Mp3Param'].nil?
            @Mp3Param = RecordParam.new
            @Mp3Param.deserialize(params['Mp3Param'])
          end
          @RemoveWatermark = params['RemoveWatermark']
          unless params['FlvSpecialParam'].nil?
            @FlvSpecialParam = FlvSpecialParam.new
            @FlvSpecialParam.deserialize(params['FlvSpecialParam'])
          end
        end
      end

      # ModifyLiveRecordTemplate返回参数结构体
      class ModifyLiveRecordTemplateResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLiveSmartEraseTemplate请求参数结构体
      class ModifyLiveSmartEraseTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板id。</p>
        # @type TemplateId: Integer
        # @param TemplateName: <p>模板名称。长度上限：100字节。</p>
        # @type TemplateName: String
        # @param Type: <p>擦除类型，如&quot;illegal audio|illegal image|logo|privacy protection 。</p>
        # @type Type: String
        # @param AuditConfId: <p>关联的审核模板id, 表audio_conf 。</p><p>取值为DescribeAuditTemplates返回的TemplateId</p>
        # @type AuditConfId: Integer
        # @param Description: <p>描述信息。<br>长度上限：1024字节。<br>仅支持中文、英文、数字、_、-。</p>
        # @type Description: String
        # @param ImageBizType: <p>天御图片审核策略BizType Image 。</p><p>取值为DescribeAuditTemplates返回的SceneInfos下BizInfos里面的对应的StrategyType为&quot;Image&quot;的BizType值</p>
        # @type ImageBizType: String
        # @param AudioBizType: <p>天御音频审核策略BizType ShortAudio 。</p><p>取值为DescribeAuditTemplates返回的SceneInfos下BizInfos里面的对应的StrategyType为&quot;ShortAudio&quot;的BizType值</p>
        # @type AudioBizType: String
        # @param AudioTextBizType: <p>天御音频文本审核策略BizType ShortAudio</p><p>取值为DescribeAuditTemplates返回的SceneInfos下BizInfos里面的对应的StrategyType为&quot;Text&quot;的BizType值</p>
        # @type AudioTextBizType: String
        # @param DisplayMode: <p>展示模式，取值 1:延时稳态展示; 3.实时动态展示。默认1 。</p>
        # @type DisplayMode: Integer
        # @param DisplayDelayTime: <p>字幕延迟展示时间,单位毫秒。默认10000。</p>
        # @type DisplayDelayTime: Integer
        # @param PrivacyProtection: <p>擦除类型选择“隐私保护”后，该项可见</p><p>枚举值：</p><ul><li>blur face： 人脸模糊</li><li>license plate： 车牌模糊</li></ul>
        # @type PrivacyProtection: String
        # @param AudioErasureMode: <p>仅当擦除类型选择了违规音频，该项可见</p><p>枚举值：</p><ul><li>0： 静音</li><li>1： 哔音</li></ul><p>默认值：0</p>
        # @type AudioErasureMode: Integer

        attr_accessor :TemplateId, :TemplateName, :Type, :AuditConfId, :Description, :ImageBizType, :AudioBizType, :AudioTextBizType, :DisplayMode, :DisplayDelayTime, :PrivacyProtection, :AudioErasureMode

        def initialize(templateid=nil, templatename=nil, type=nil, auditconfid=nil, description=nil, imagebiztype=nil, audiobiztype=nil, audiotextbiztype=nil, displaymode=nil, displaydelaytime=nil, privacyprotection=nil, audioerasuremode=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @Type = type
          @AuditConfId = auditconfid
          @Description = description
          @ImageBizType = imagebiztype
          @AudioBizType = audiobiztype
          @AudioTextBizType = audiotextbiztype
          @DisplayMode = displaymode
          @DisplayDelayTime = displaydelaytime
          @PrivacyProtection = privacyprotection
          @AudioErasureMode = audioerasuremode
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @Type = params['Type']
          @AuditConfId = params['AuditConfId']
          @Description = params['Description']
          @ImageBizType = params['ImageBizType']
          @AudioBizType = params['AudioBizType']
          @AudioTextBizType = params['AudioTextBizType']
          @DisplayMode = params['DisplayMode']
          @DisplayDelayTime = params['DisplayDelayTime']
          @PrivacyProtection = params['PrivacyProtection']
          @AudioErasureMode = params['AudioErasureMode']
        end
      end

      # ModifyLiveSmartEraseTemplate返回参数结构体
      class ModifyLiveSmartEraseTemplateResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLiveSnapshotTemplate请求参数结构体
      class ModifyLiveSnapshotTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 ID。</p>
        # @type TemplateId: Integer
        # @param CosAppId: <p>Cos 应用 ID。<br><strong>注：此参数现在须必选。</strong></p>
        # @type CosAppId: Integer
        # @param CosBucket: <p>Cos Bucket名称。<br>注：CosBucket参数值不能包含-[appid] 部分。<br><strong>注：此参数现在须必选。</strong></p>
        # @type CosBucket: String
        # @param CosRegion: <p>Cos 地域。<br><strong>注：此参数现在须必选。</strong></p>
        # @type CosRegion: String
        # @param TemplateName: <p>模板名称。<br>长度上限：255字节。</p>
        # @type TemplateName: String
        # @param Description: <p>描述信息。<br>长度上限：1024字节。</p>
        # @type Description: String
        # @param SnapshotInterval: <p>截图间隔，单位s，默认10s。<br>范围： 5s ~ 300s。</p>
        # @type SnapshotInterval: Integer
        # @param Width: <p>截图宽度。默认：0（原始宽）。</p>
        # @type Width: Integer
        # @param Height: <p>截图高度。默认：0（原始高）。</p>
        # @type Height: Integer
        # @param PornFlag: <p>是否开启鉴黄，默认 0 。<br>0：不开启。<br>1：开启。</p>
        # @type PornFlag: Integer
        # @param CosPrefix: <p>Cos Bucket文件夹前缀。</p>
        # @type CosPrefix: String
        # @param CosFileName: <p>Cos 文件名称。</p>
        # @type CosFileName: String

        attr_accessor :TemplateId, :CosAppId, :CosBucket, :CosRegion, :TemplateName, :Description, :SnapshotInterval, :Width, :Height, :PornFlag, :CosPrefix, :CosFileName

        def initialize(templateid=nil, cosappid=nil, cosbucket=nil, cosregion=nil, templatename=nil, description=nil, snapshotinterval=nil, width=nil, height=nil, pornflag=nil, cosprefix=nil, cosfilename=nil)
          @TemplateId = templateid
          @CosAppId = cosappid
          @CosBucket = cosbucket
          @CosRegion = cosregion
          @TemplateName = templatename
          @Description = description
          @SnapshotInterval = snapshotinterval
          @Width = width
          @Height = height
          @PornFlag = pornflag
          @CosPrefix = cosprefix
          @CosFileName = cosfilename
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @CosAppId = params['CosAppId']
          @CosBucket = params['CosBucket']
          @CosRegion = params['CosRegion']
          @TemplateName = params['TemplateName']
          @Description = params['Description']
          @SnapshotInterval = params['SnapshotInterval']
          @Width = params['Width']
          @Height = params['Height']
          @PornFlag = params['PornFlag']
          @CosPrefix = params['CosPrefix']
          @CosFileName = params['CosFileName']
        end
      end

      # ModifyLiveSnapshotTemplate返回参数结构体
      class ModifyLiveSnapshotTemplateResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLiveStreamMonitor请求参数结构体
      class ModifyLiveStreamMonitorRequest < TencentCloud::Common::AbstractModel
        # @param MonitorId: 监播任务ID。
        # @type MonitorId: String
        # @param MonitorName: 监播任务的名称。长度128字节以内（一个汉字两个字节）。
        # @type MonitorName: String
        # @param OutputInfo: 监播任务输出信息。
        # @type OutputInfo: :class:`Tencentcloud::Live.v20180801.models.LiveStreamMonitorOutputInfo`
        # @param InputList: 待监播的输入流信息。
        # @type InputList: Array
        # @param NotifyPolicy: 监播事件通知策略。
        # @type NotifyPolicy: :class:`Tencentcloud::Live.v20180801.models.LiveStreamMonitorNotifyPolicy`
        # @param AsrLanguage: 智能语音识别语种：
        # 0 关闭 1 中文 2 英文 3 日文 4 韩文。
        # @type AsrLanguage: Integer
        # @param OcrLanguage: 智能文字识别语种：
        # 0 关闭 1 中、英文。
        # @type OcrLanguage: Integer
        # @param AiAsrInputIndexList: 语音识别输入流列表，1代表第一条输入流。
        # @type AiAsrInputIndexList: Array
        # @param AiOcrInputIndexList: 文字识别输入流列表，1代表第一条输入流。
        # @type AiOcrInputIndexList: Array
        # @param CheckStreamBroken: 是否开启断流检测。
        # @type CheckStreamBroken: Integer
        # @param CheckStreamLowFrameRate: 是否开启低帧率检测。
        # @type CheckStreamLowFrameRate: Integer
        # @param AllowMonitorReport: 是否存储监播事件到监播报告，以及是否允许查询监播报告。
        # @type AllowMonitorReport: Integer
        # @param AiFormatDiagnose: 是否开启格式诊断。
        # @type AiFormatDiagnose: Integer
        # @param AiQualityControl: 是否开启内容质检。
        # @type AiQualityControl: Integer

        attr_accessor :MonitorId, :MonitorName, :OutputInfo, :InputList, :NotifyPolicy, :AsrLanguage, :OcrLanguage, :AiAsrInputIndexList, :AiOcrInputIndexList, :CheckStreamBroken, :CheckStreamLowFrameRate, :AllowMonitorReport, :AiFormatDiagnose, :AiQualityControl

        def initialize(monitorid=nil, monitorname=nil, outputinfo=nil, inputlist=nil, notifypolicy=nil, asrlanguage=nil, ocrlanguage=nil, aiasrinputindexlist=nil, aiocrinputindexlist=nil, checkstreambroken=nil, checkstreamlowframerate=nil, allowmonitorreport=nil, aiformatdiagnose=nil, aiqualitycontrol=nil)
          @MonitorId = monitorid
          @MonitorName = monitorname
          @OutputInfo = outputinfo
          @InputList = inputlist
          @NotifyPolicy = notifypolicy
          @AsrLanguage = asrlanguage
          @OcrLanguage = ocrlanguage
          @AiAsrInputIndexList = aiasrinputindexlist
          @AiOcrInputIndexList = aiocrinputindexlist
          @CheckStreamBroken = checkstreambroken
          @CheckStreamLowFrameRate = checkstreamlowframerate
          @AllowMonitorReport = allowmonitorreport
          @AiFormatDiagnose = aiformatdiagnose
          @AiQualityControl = aiqualitycontrol
        end

        def deserialize(params)
          @MonitorId = params['MonitorId']
          @MonitorName = params['MonitorName']
          unless params['OutputInfo'].nil?
            @OutputInfo = LiveStreamMonitorOutputInfo.new
            @OutputInfo.deserialize(params['OutputInfo'])
          end
          unless params['InputList'].nil?
            @InputList = []
            params['InputList'].each do |i|
              livestreammonitorinputinfo_tmp = LiveStreamMonitorInputInfo.new
              livestreammonitorinputinfo_tmp.deserialize(i)
              @InputList << livestreammonitorinputinfo_tmp
            end
          end
          unless params['NotifyPolicy'].nil?
            @NotifyPolicy = LiveStreamMonitorNotifyPolicy.new
            @NotifyPolicy.deserialize(params['NotifyPolicy'])
          end
          @AsrLanguage = params['AsrLanguage']
          @OcrLanguage = params['OcrLanguage']
          @AiAsrInputIndexList = params['AiAsrInputIndexList']
          @AiOcrInputIndexList = params['AiOcrInputIndexList']
          @CheckStreamBroken = params['CheckStreamBroken']
          @CheckStreamLowFrameRate = params['CheckStreamLowFrameRate']
          @AllowMonitorReport = params['AllowMonitorReport']
          @AiFormatDiagnose = params['AiFormatDiagnose']
          @AiQualityControl = params['AiQualityControl']
        end
      end

      # ModifyLiveStreamMonitor返回参数结构体
      class ModifyLiveStreamMonitorResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLiveTimeShiftTemplate请求参数结构体
      class ModifyLiveTimeShiftTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 时移模板id。
        # @type TemplateId: Integer
        # @param TemplateName: 模板名称。
        # 仅支持中文、英文、数字、_、-。
        # @type TemplateName: String
        # @param Description: 描述信息。
        # 长度上限：1024字节。
        # 仅支持中文、英文、数字、_、-。
        # @type Description: String
        # @param Duration: 时移时长。
        # 单位：s。
        # @type Duration: Integer
        # @param ItemDuration: 分片时长。
        # 可取3-10。
        # 单位：s。
        # 默认值：5。
        # @type ItemDuration: Integer
        # @param RemoveWatermark: 是否去除水印。
        # 传true则将录制原始流。
        # 默认值：false。
        # @type RemoveWatermark: Boolean
        # @param TranscodeTemplateIds: 转码流id列表。
        # 此参数仅在 RemoveWatermark为false时生效。
        # @type TranscodeTemplateIds: Array
        # @param Area: 地域。
        # Mainland：中国大陆。
        # Overseas：海外及港澳台地区。
        # 默认值：Mainland。
        # @type Area: String

        attr_accessor :TemplateId, :TemplateName, :Description, :Duration, :ItemDuration, :RemoveWatermark, :TranscodeTemplateIds, :Area

        def initialize(templateid=nil, templatename=nil, description=nil, duration=nil, itemduration=nil, removewatermark=nil, transcodetemplateids=nil, area=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @Description = description
          @Duration = duration
          @ItemDuration = itemduration
          @RemoveWatermark = removewatermark
          @TranscodeTemplateIds = transcodetemplateids
          @Area = area
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @Description = params['Description']
          @Duration = params['Duration']
          @ItemDuration = params['ItemDuration']
          @RemoveWatermark = params['RemoveWatermark']
          @TranscodeTemplateIds = params['TranscodeTemplateIds']
          @Area = params['Area']
        end
      end

      # ModifyLiveTimeShiftTemplate返回参数结构体
      class ModifyLiveTimeShiftTemplateResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLiveTranscodeTemplate请求参数结构体
      class ModifyLiveTranscodeTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 Id。</p>
        # @type TemplateId: Integer
        # @param Vcodec: <p>视频编码：h264/h265/origin，默认origin。</p><p>origin: 保持原始编码格式</p>
        # @type Vcodec: String
        # @param Acodec: <p>音频编码。默认为自动适配</p>
        # @type Acodec: String
        # @param AudioBitrate: <p>音频码率，默认0。<br>范围：0-500。</p>
        # @type AudioBitrate: Integer
        # @param Description: <p>模板描述。</p>
        # @type Description: String
        # @param VideoBitrate: <p>视频码率。范围：0kbps - 8000kbps。<br>0为保持原始码率。<br>注: 转码模板有码率唯一要求，最终保存的码率可能与输入码率有所差别。</p>
        # @type VideoBitrate: Integer
        # @param Width: <p>宽。0-3000。<br>数值必须是2的倍数，0是原始宽度</p>
        # @type Width: Integer
        # @param NeedVideo: <p>是否保留视频，0：否，1：是。默认1。</p>
        # @type NeedVideo: Integer
        # @param NeedAudio: <p>是否保留音频，0：否，1：是。默认1。</p>
        # @type NeedAudio: Integer
        # @param Height: <p>高。0-3000。<br>数值必须是2的倍数，0是原始宽度</p>
        # @type Height: Integer
        # @param Fps: <p>帧率，默认0。<br>范围0-60</p>
        # @type Fps: Integer
        # @param Gop: <p>关键帧间隔，单位：秒。<br>范围2-6</p>
        # @type Gop: Integer
        # @param Rotate: <p>旋转角度，默认0。<br>可取值：0，90，180，270</p>
        # @type Rotate: Integer
        # @param Profile: <p>编码质量：<br>baseline/main/high。</p>
        # @type Profile: String
        # @param BitrateToOrig: <p>当设置的码率&gt;原始码率时，是否以原始码率为准。<br>0：否， 1：是<br>默认 0。</p>
        # @type BitrateToOrig: Integer
        # @param HeightToOrig: <p>当设置的高度&gt;原始高度时，是否以原始高度为准。<br>0：否， 1：是<br>默认 0。</p>
        # @type HeightToOrig: Integer
        # @param FpsToOrig: <p>当设置的帧率&gt;原始帧率时，是否以原始帧率为准。<br>0：否， 1：是<br>默认 0。</p>
        # @type FpsToOrig: Integer
        # @param AdaptBitratePercent: <p>极速高清视频码率压缩比。<br>极速高清目标码率=VideoBitrate * (1-AdaptBitratePercent)</p><p>取值范围：0.0 到 0.5<br>智能降码：0.5 到 0.9</p>
        # @type AdaptBitratePercent: Float
        # @param ShortEdgeAsHeight: <p>是否以短边作为高度，0：否，1：是。默认0。</p>
        # @type ShortEdgeAsHeight: Integer
        # @param DRMType: <p>DRM 加密类型，可选值：fairplay、normalaes、widevine。<br>不传递或者为空字符串，清空之前的DRM配置。</p>
        # @type DRMType: String
        # @param DRMTracks: <p>DRM 加密项，可选值：AUDIO、SD、HD、UHD1、UHD2，后四个为一组，同组中的内容只能选一个。<br>不传递或者为空字符串，清空之前的DRM配置。</p>
        # @type DRMTracks: String
        # @param IsAdaptiveBitRate: <p>是否创建自适应码率，默认值 0。<br>0：否。<br>1：是。</p>
        # @type IsAdaptiveBitRate: Integer
        # @param AdaptiveChildren: <p>自适应码率，子转码模板信息，当 IsAdaptiveBitRate 为 1 时有效。</p>
        # @type AdaptiveChildren: Array
        # @param HlsContainerFormat: <p>HLS 分片类型。<br>可选值：ts、fmp4。<br>注：编码方式为 H.265 时生效。</p>
        # @type HlsContainerFormat: String
        # @param HlsMp4VideoCodecTag: <p>编码标签。<br>可选值：hvc1、hev1。<br>注：HLS 分片类型选择 fmp4 时生效。</p>
        # @type HlsMp4VideoCodecTag: String
        # @param OpenFaceBlur: <p>人脸模糊功能。<br>0 或不传：关闭。<br>1：开启。</p>
        # @type OpenFaceBlur: Integer
        # @param Loudness: <p>响度。</p>
        # @type Loudness: Float
        # @param SubtitleTemplateId: <p>直播字幕模板 Id 。</p>
        # @type SubtitleTemplateId: Integer
        # @param AudienceDrivenTranscode: <p>是否智能降码，1 表示智能降码。</p>
        # @type AudienceDrivenTranscode: Integer
        # @param AudienceThreshold: <p>智能降码人数阈值，当 AudienceDrivenTranscode = 1 时生效。  取值范围：[100, 1000000]。</p>
        # @type AudienceThreshold: Integer
        # @param AudioSampleRate: <p>音频采样率</p><p>单位：Hz</p><p>仅支持枚举值 44100、48000，0表示不配置该项</p>
        # @type AudioSampleRate: Integer
        # @param AudioChannels: <p>音频声道：1/2</p><p>单位：路</p>
        # @type AudioChannels: Integer
        # @param PassthroughSEI: <p>是否透传 SEI 信息</p><p>0=否，1=是</p>
        # @type PassthroughSEI: Integer
        # @param IdleStopTime: <p>无人观看时停止时长阈值</p><p>单位：秒</p><p>范围为15 ~ 86400，0表示不配置该项；只支持普通转码跟极速高清模版  自适应码率模版不支持转码停止时长。</p>
        # @type IdleStopTime: Integer
        # @param MaxVideoBitrate: <p>视频码率上限：101 ~ 2000kbps，0表示不配置该项</p><p>单位：kbps</p>
        # @type MaxVideoBitrate: Integer

        attr_accessor :TemplateId, :Vcodec, :Acodec, :AudioBitrate, :Description, :VideoBitrate, :Width, :NeedVideo, :NeedAudio, :Height, :Fps, :Gop, :Rotate, :Profile, :BitrateToOrig, :HeightToOrig, :FpsToOrig, :AdaptBitratePercent, :ShortEdgeAsHeight, :DRMType, :DRMTracks, :IsAdaptiveBitRate, :AdaptiveChildren, :HlsContainerFormat, :HlsMp4VideoCodecTag, :OpenFaceBlur, :Loudness, :SubtitleTemplateId, :AudienceDrivenTranscode, :AudienceThreshold, :AudioSampleRate, :AudioChannels, :PassthroughSEI, :IdleStopTime, :MaxVideoBitrate

        def initialize(templateid=nil, vcodec=nil, acodec=nil, audiobitrate=nil, description=nil, videobitrate=nil, width=nil, needvideo=nil, needaudio=nil, height=nil, fps=nil, gop=nil, rotate=nil, profile=nil, bitratetoorig=nil, heighttoorig=nil, fpstoorig=nil, adaptbitratepercent=nil, shortedgeasheight=nil, drmtype=nil, drmtracks=nil, isadaptivebitrate=nil, adaptivechildren=nil, hlscontainerformat=nil, hlsmp4videocodectag=nil, openfaceblur=nil, loudness=nil, subtitletemplateid=nil, audiencedriventranscode=nil, audiencethreshold=nil, audiosamplerate=nil, audiochannels=nil, passthroughsei=nil, idlestoptime=nil, maxvideobitrate=nil)
          @TemplateId = templateid
          @Vcodec = vcodec
          @Acodec = acodec
          @AudioBitrate = audiobitrate
          @Description = description
          @VideoBitrate = videobitrate
          @Width = width
          @NeedVideo = needvideo
          @NeedAudio = needaudio
          @Height = height
          @Fps = fps
          @Gop = gop
          @Rotate = rotate
          @Profile = profile
          @BitrateToOrig = bitratetoorig
          @HeightToOrig = heighttoorig
          @FpsToOrig = fpstoorig
          @AdaptBitratePercent = adaptbitratepercent
          @ShortEdgeAsHeight = shortedgeasheight
          @DRMType = drmtype
          @DRMTracks = drmtracks
          @IsAdaptiveBitRate = isadaptivebitrate
          @AdaptiveChildren = adaptivechildren
          @HlsContainerFormat = hlscontainerformat
          @HlsMp4VideoCodecTag = hlsmp4videocodectag
          @OpenFaceBlur = openfaceblur
          @Loudness = loudness
          @SubtitleTemplateId = subtitletemplateid
          @AudienceDrivenTranscode = audiencedriventranscode
          @AudienceThreshold = audiencethreshold
          @AudioSampleRate = audiosamplerate
          @AudioChannels = audiochannels
          @PassthroughSEI = passthroughsei
          @IdleStopTime = idlestoptime
          @MaxVideoBitrate = maxvideobitrate
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @Vcodec = params['Vcodec']
          @Acodec = params['Acodec']
          @AudioBitrate = params['AudioBitrate']
          @Description = params['Description']
          @VideoBitrate = params['VideoBitrate']
          @Width = params['Width']
          @NeedVideo = params['NeedVideo']
          @NeedAudio = params['NeedAudio']
          @Height = params['Height']
          @Fps = params['Fps']
          @Gop = params['Gop']
          @Rotate = params['Rotate']
          @Profile = params['Profile']
          @BitrateToOrig = params['BitrateToOrig']
          @HeightToOrig = params['HeightToOrig']
          @FpsToOrig = params['FpsToOrig']
          @AdaptBitratePercent = params['AdaptBitratePercent']
          @ShortEdgeAsHeight = params['ShortEdgeAsHeight']
          @DRMType = params['DRMType']
          @DRMTracks = params['DRMTracks']
          @IsAdaptiveBitRate = params['IsAdaptiveBitRate']
          unless params['AdaptiveChildren'].nil?
            @AdaptiveChildren = []
            params['AdaptiveChildren'].each do |i|
              childtemplateinfo_tmp = ChildTemplateInfo.new
              childtemplateinfo_tmp.deserialize(i)
              @AdaptiveChildren << childtemplateinfo_tmp
            end
          end
          @HlsContainerFormat = params['HlsContainerFormat']
          @HlsMp4VideoCodecTag = params['HlsMp4VideoCodecTag']
          @OpenFaceBlur = params['OpenFaceBlur']
          @Loudness = params['Loudness']
          @SubtitleTemplateId = params['SubtitleTemplateId']
          @AudienceDrivenTranscode = params['AudienceDrivenTranscode']
          @AudienceThreshold = params['AudienceThreshold']
          @AudioSampleRate = params['AudioSampleRate']
          @AudioChannels = params['AudioChannels']
          @PassthroughSEI = params['PassthroughSEI']
          @IdleStopTime = params['IdleStopTime']
          @MaxVideoBitrate = params['MaxVideoBitrate']
        end
      end

      # ModifyLiveTranscodeTemplate返回参数结构体
      class ModifyLiveTranscodeTemplateResponse < TencentCloud::Common::AbstractModel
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

      # ModifyOriginStreamInfo请求参数结构体
      class ModifyOriginStreamInfoRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: <p>域名。</p>
        # @type DomainName: String
        # @param OriginStreamPlayType: <p>源站播放协议，可取值：rtmp、flv、hls、dash、hls|dash、customization。</p>
        # @type OriginStreamPlayType: String
        # @param CdnStreamPlayType: <p>播放协议，可取值：rtmp、flv、hls、dash、hls|dash、customization。<br>自定义回源协议填写 customization。</p>
        # @type CdnStreamPlayType: Array
        # @param OriginStreamType: <p>原站类型：<br>1 =&gt; 直播原站。<br>2 =&gt; mediaPackage。</p>
        # @type OriginStreamType: Integer
        # @param OriginAddress: <p>原站地址信息，每项用冒号分割域名（ip）、端口信息。<br>端口为空也要带上分号，表示取默认端口。<br>自定义回源协议填写 customization。</p>
        # @type OriginAddress: Array
        # @param OriginAddressType: <p>原站地址类型：<br>1 =&gt; IP 类型。<br>2 =&gt; 域名类型。</p>
        # @type OriginAddressType: Integer
        # @param CustomerName: <p>自定义名称</p>
        # @type CustomerName: String
        # @param OriginHost: <p>原站 host。<br>当原站播放协议为 hls 时，传递该字段才会生效。</p>
        # @type OriginHost: String
        # @param OriginTimeout: <p>超时时间，单位 ms，取值范围：1 ～ 60000，默认值：10000。</p>
        # @type OriginTimeout: Integer
        # @param OriginRetryTimes: <p>重试次数，单位 次，取值范围：1 ～ 10，默认值：10。</p>
        # @type OriginRetryTimes: Integer
        # @param PassThroughHttpHeader: <p>是否透传 http 头信息，可取值：on、off。<br>当原站播放协议为 hls 时，传递该字段才会生效。</p>
        # @type PassThroughHttpHeader: String
        # @param PassThroughResponse: <p>是否透传相应，可取值：on、off。<br>当原站播放协议为 hls 时，传递该字段才会生效。</p>
        # @type PassThroughResponse: String
        # @param PassThroughParam: <p>是否透传参数，可取值：on、off。<br>当原站播放协议为 hls 时，传递该字段才会生效。</p>
        # @type PassThroughParam: String
        # @param IndexerCache: <p>索引缓存，单位 ms，取值范围：1 ～ 60000，默认值：10000。<br>当原站播放协议为 hls 时，传递该字段才会生效。</p>
        # @type IndexerCache: Integer
        # @param FragmentCache: <p>分片缓存，单位 ms，取值范围：1 ～ 60000，默认值：10000。<br>当原站播放协议为 hls 时，传递该字段才会生效。</p>
        # @type FragmentCache: Integer
        # @param HlsPlayFragmentCount: <p>分片数，单位 个，取值范围：1 ～ 10，默认值：3。</p>
        # @type HlsPlayFragmentCount: Integer
        # @param HlsPlayFragmentDuration: <p>分片时长，单位 ms，取值范围：1 ～ 10000，默认值：3000。</p>
        # @type HlsPlayFragmentDuration: Integer
        # @param TimeJitter: <p>时间戳修正，可取值：on、off，默认值：off。<br>当原站播放协议为 rtmp、flv 时，传递该字段才会生效。</p>
        # @type TimeJitter: String
        # @param UsingHttps: <p>https 回源，可取值：on、off，默认值：off。<br>当原站播放协议为flv、hls时，传递此字段才会生效。</p>
        # @type UsingHttps: String
        # @param CacheFollowOrigin: <p>遵循原站，可取值：on、off，默认值：off。<br>当原站播放协议为hls时，传递此字段才会生效。</p>
        # @type CacheFollowOrigin: String
        # @param CacheStatusCode: <p>状态码缓存，数组元素格式：<br>cacheKey:interval<br>cacheKey 可取值：cache_400_sec、cache_403_sec、cache_404_sec、cache_405_sec、cache_500_sec、cache_503_sec、cache_504_sec。<br>interval 单位 ms。<br>当原站播放协议为hls时，传递此字段才会生效。</p>
        # @type CacheStatusCode: Array
        # @param UrlReplaceRules: <p>url改写， 格式为： url1&lt;|&gt;url2; 其中，&lt;|&gt; 为分隔符。<br>url1、url2 长度限制100，不可包含特殊字符。<br>当原站播放协议为hls时，传递此字段才会生效。</p>
        # @type UrlReplaceRules: Array
        # @param OptionsRequest: <p>options 支持，可取值：on、off，默认值：off。<br>当原站播放协议为hls时，传递此字段才会生效。</p>
        # @type OptionsRequest: String
        # @param FollowRedirect: <p>follow 301/302，可取值：on、off，默认值：off。<br>当原站播放协议为hls时，传递此字段才会生效。</p>
        # @type FollowRedirect: String
        # @param IndexerKeepParam: <p>当 OriginStreamPlayType 为 hls 时生效，设置索引缓存保留指定参数列表，最多支持 30 组，每个参数小于等于 20 字符。</p>
        # @type IndexerKeepParam: Array
        # @param FragmentKeepParam: <p>当 OriginStreamPlayType 为 hls 时生效，设置分片缓存保留指定参数列表，最多支持 30 组，每个参数小于等于 20 字符。</p>
        # @type FragmentKeepParam: Array
        # @param MediaPackageType: <p>当 OriginStreamType = 2 时有效，表示 mediapackage 具体类型：<br>media_package =&gt; 仅配置普通频道。<br>media_package_pure_ad =&gt; 仅配置广告。<br>media_package_mix_ad =&gt; 同时配置普通频道和广告。<br>注意：配置时候，优先使用 media_package。和 MediaPackageChannelTypes 字段配合使用。</p>
        # @type MediaPackageType: String
        # @param MediaPackageChannelTypes: <p>当 OriginStreamType = 2 且 MediaPackageType = media_package 时有效，表示 mediapackage 频道类型，可组合如下值：normal（频道）、ssai（广告）、linear_assembly（线性组装）。</p>
        # @type MediaPackageChannelTypes: Array
        # @param IndexerHeader: <p>当 OriginStreamPlayType 为 hls 时生效，设置索引自定义 header，最大支持 10 组，每一组参数、取值用空格分开，允许字符规则如下：<br>头部参数：由大小写字母、数字及-组成，长度支持1 ～100个字符，黑名单：Host、Connection、Content-Length、Range。<br>头部取值：不支持中文、不支持以$开头，长度支持1 ～ 100个字符，不允许有空格。</p>
        # @type IndexerHeader: Array
        # @param FragmentHeader: <p>当 OriginStreamPlayType 为 hls 时生效，设置分片自定义 header，最大支持 10 组，每一组参数、取值用空格分开，允许字符规则如下：<br>头部参数：由大小写字母、数字及-组成，长度支持1 ～100个字符，黑名单：Host、Connection、Content-Length、Range。<br>头部取值：不支持中文、不支持以$开头，长度支持1 ～ 100个字符，不允许有空格。</p>
        # @type FragmentHeader: Array
        # @param CustomizationRules: <p>自定义回源规则列表，当 OriginStreamPlayType 为 customization 时候生效。</p>
        # @type CustomizationRules: Array
        # @param CacheFormatRule: <p>缓存格式规则。<br>0：默认格式。<br>1：云直播源站格式。<br>当 OriginStreamPlayType 为 customization 时候生效。</p>
        # @type CacheFormatRule: Integer

        attr_accessor :DomainName, :OriginStreamPlayType, :CdnStreamPlayType, :OriginStreamType, :OriginAddress, :OriginAddressType, :CustomerName, :OriginHost, :OriginTimeout, :OriginRetryTimes, :PassThroughHttpHeader, :PassThroughResponse, :PassThroughParam, :IndexerCache, :FragmentCache, :HlsPlayFragmentCount, :HlsPlayFragmentDuration, :TimeJitter, :UsingHttps, :CacheFollowOrigin, :CacheStatusCode, :UrlReplaceRules, :OptionsRequest, :FollowRedirect, :IndexerKeepParam, :FragmentKeepParam, :MediaPackageType, :MediaPackageChannelTypes, :IndexerHeader, :FragmentHeader, :CustomizationRules, :CacheFormatRule

        def initialize(domainname=nil, originstreamplaytype=nil, cdnstreamplaytype=nil, originstreamtype=nil, originaddress=nil, originaddresstype=nil, customername=nil, originhost=nil, origintimeout=nil, originretrytimes=nil, passthroughhttpheader=nil, passthroughresponse=nil, passthroughparam=nil, indexercache=nil, fragmentcache=nil, hlsplayfragmentcount=nil, hlsplayfragmentduration=nil, timejitter=nil, usinghttps=nil, cachefolloworigin=nil, cachestatuscode=nil, urlreplacerules=nil, optionsrequest=nil, followredirect=nil, indexerkeepparam=nil, fragmentkeepparam=nil, mediapackagetype=nil, mediapackagechanneltypes=nil, indexerheader=nil, fragmentheader=nil, customizationrules=nil, cacheformatrule=nil)
          @DomainName = domainname
          @OriginStreamPlayType = originstreamplaytype
          @CdnStreamPlayType = cdnstreamplaytype
          @OriginStreamType = originstreamtype
          @OriginAddress = originaddress
          @OriginAddressType = originaddresstype
          @CustomerName = customername
          @OriginHost = originhost
          @OriginTimeout = origintimeout
          @OriginRetryTimes = originretrytimes
          @PassThroughHttpHeader = passthroughhttpheader
          @PassThroughResponse = passthroughresponse
          @PassThroughParam = passthroughparam
          @IndexerCache = indexercache
          @FragmentCache = fragmentcache
          @HlsPlayFragmentCount = hlsplayfragmentcount
          @HlsPlayFragmentDuration = hlsplayfragmentduration
          @TimeJitter = timejitter
          @UsingHttps = usinghttps
          @CacheFollowOrigin = cachefolloworigin
          @CacheStatusCode = cachestatuscode
          @UrlReplaceRules = urlreplacerules
          @OptionsRequest = optionsrequest
          @FollowRedirect = followredirect
          @IndexerKeepParam = indexerkeepparam
          @FragmentKeepParam = fragmentkeepparam
          @MediaPackageType = mediapackagetype
          @MediaPackageChannelTypes = mediapackagechanneltypes
          @IndexerHeader = indexerheader
          @FragmentHeader = fragmentheader
          @CustomizationRules = customizationrules
          @CacheFormatRule = cacheformatrule
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @OriginStreamPlayType = params['OriginStreamPlayType']
          @CdnStreamPlayType = params['CdnStreamPlayType']
          @OriginStreamType = params['OriginStreamType']
          @OriginAddress = params['OriginAddress']
          @OriginAddressType = params['OriginAddressType']
          @CustomerName = params['CustomerName']
          @OriginHost = params['OriginHost']
          @OriginTimeout = params['OriginTimeout']
          @OriginRetryTimes = params['OriginRetryTimes']
          @PassThroughHttpHeader = params['PassThroughHttpHeader']
          @PassThroughResponse = params['PassThroughResponse']
          @PassThroughParam = params['PassThroughParam']
          @IndexerCache = params['IndexerCache']
          @FragmentCache = params['FragmentCache']
          @HlsPlayFragmentCount = params['HlsPlayFragmentCount']
          @HlsPlayFragmentDuration = params['HlsPlayFragmentDuration']
          @TimeJitter = params['TimeJitter']
          @UsingHttps = params['UsingHttps']
          @CacheFollowOrigin = params['CacheFollowOrigin']
          @CacheStatusCode = params['CacheStatusCode']
          @UrlReplaceRules = params['UrlReplaceRules']
          @OptionsRequest = params['OptionsRequest']
          @FollowRedirect = params['FollowRedirect']
          @IndexerKeepParam = params['IndexerKeepParam']
          @FragmentKeepParam = params['FragmentKeepParam']
          @MediaPackageType = params['MediaPackageType']
          @MediaPackageChannelTypes = params['MediaPackageChannelTypes']
          @IndexerHeader = params['IndexerHeader']
          @FragmentHeader = params['FragmentHeader']
          unless params['CustomizationRules'].nil?
            @CustomizationRules = []
            params['CustomizationRules'].each do |i|
              originstreamcustomizationrule_tmp = OriginStreamCustomizationRule.new
              originstreamcustomizationrule_tmp.deserialize(i)
              @CustomizationRules << originstreamcustomizationrule_tmp
            end
          end
          @CacheFormatRule = params['CacheFormatRule']
        end
      end

      # ModifyOriginStreamInfo返回参数结构体
      class ModifyOriginStreamInfoResponse < TencentCloud::Common::AbstractModel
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

      # ModifyPullStreamConfig请求参数结构体
      class ModifyPullStreamConfigRequest < TencentCloud::Common::AbstractModel
        # @param ConfigId: <p>配置 ID。<br>获取来源：</p><ol><li>创建拉流配置接口CreatePullStreamConfig返回的配置 ID。</li><li>通过查询接口DescribePullStreamConfigs获取配置 ID。</li></ol>
        # @type ConfigId: String
        # @param FromUrl: <p>源 URL，用于拉流的地址。目前可支持直播流及点播文件。<br>注意：</p><ol><li>多个点播 URL 之间使用空格拼接。</li><li>目前上限支持10个 URL。</li><li>支持拉流文件格式：FLV，RTMP，HLS，MP4。</li><li>使用标准三层样式，如：http://test.com/live/stream.flv。</li></ol>
        # @type FromUrl: String
        # @param ToUrl: <p>目的 URL，用于推流的地址，目前限制该目标地址为腾讯域名。</p><ol><li>仅支持 RTMP 协议。</li><li>使用标准三层样式，如：http://test.com/live/stream.flv。</li></ol>
        # @type ToUrl: String
        # @param AreaId: <p>区域 ID：<br>1-深圳。<br>2-上海。<br>3-天津。<br>4-中国香港。<br>如有改动，需同时传入IspId。</p>
        # @type AreaId: Integer
        # @param IspId: <p>运营商 ID，<br>1：电信。<br>2：移动。<br>3：联通。<br>4：其他。<br>AreaId为4的时候，IspId只能为其他。如有改动，需同时传入AreaId。</p>
        # @type IspId: Integer
        # @param StartTime: <p>开始时间。<br>使用UTC格式时间，<br>例如：2019-01-08T10:00:00Z。<br>注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 <a href="https://cloud.tencent.com/document/product/266/11732#I">ISO 日期格式说明</a>。</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间，注意：</p><ol><li>结束时间必须大于开始时间；</li><li>结束时间和开始时间必须大于当前时间；</li><li>结束时间 和 开始时间 间隔必须小于七天。</li></ol><p>使用UTC格式时间，<br>例如：2019-01-08T10:00:00Z。<br>注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 <a href="https://cloud.tencent.com/document/product/266/11732#I">ISO 日期格式说明</a>。</p>
        # @type EndTime: String

        attr_accessor :ConfigId, :FromUrl, :ToUrl, :AreaId, :IspId, :StartTime, :EndTime

        def initialize(configid=nil, fromurl=nil, tourl=nil, areaid=nil, ispid=nil, starttime=nil, endtime=nil)
          @ConfigId = configid
          @FromUrl = fromurl
          @ToUrl = tourl
          @AreaId = areaid
          @IspId = ispid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
          @FromUrl = params['FromUrl']
          @ToUrl = params['ToUrl']
          @AreaId = params['AreaId']
          @IspId = params['IspId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # ModifyPullStreamConfig返回参数结构体
      class ModifyPullStreamConfigResponse < TencentCloud::Common::AbstractModel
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

      # ModifyPullStreamStatus请求参数结构体
      class ModifyPullStreamStatusRequest < TencentCloud::Common::AbstractModel
        # @param ConfigIds: 配置 ID 列表。
        # @type ConfigIds: Array
        # @param Status: 目标状态。0无效，2正在运行，4暂停。
        # @type Status: String

        attr_accessor :ConfigIds, :Status

        def initialize(configids=nil, status=nil)
          @ConfigIds = configids
          @Status = status
        end

        def deserialize(params)
          @ConfigIds = params['ConfigIds']
          @Status = params['Status']
        end
      end

      # ModifyPullStreamStatus返回参数结构体
      class ModifyPullStreamStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifySubtitleTemplate请求参数结构体
      class ModifySubtitleTemplateRequest < TencentCloud::Common::AbstractModel
        # @param SubtitleTemplate: <p>直播字幕模板。</p>
        # @type SubtitleTemplate: :class:`Tencentcloud::Live.v20180801.models.SubtitleTemplate`

        attr_accessor :SubtitleTemplate

        def initialize(subtitletemplate=nil)
          @SubtitleTemplate = subtitletemplate
        end

        def deserialize(params)
          unless params['SubtitleTemplate'].nil?
            @SubtitleTemplate = SubtitleTemplate.new
            @SubtitleTemplate.deserialize(params['SubtitleTemplate'])
          end
        end
      end

      # ModifySubtitleTemplate返回参数结构体
      class ModifySubtitleTemplateResponse < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 ID 。</p>
        # @type TemplateId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TemplateId, :RequestId

        def initialize(templateid=nil, requestid=nil)
          @TemplateId = templateid
          @RequestId = requestid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @RequestId = params['RequestId']
        end
      end

      # 监控播放数据
      class MonitorStreamPlayInfo < TencentCloud::Common::AbstractModel
        # @param PlayDomain: 播放域名。
        # @type PlayDomain: String
        # @param StreamName: 流id。
        # @type StreamName: String
        # @param Rate: 播放码率，0表示原始码率。
        # @type Rate: Integer
        # @param Protocol: 播放协议，可选值包括 Unknown，Flv，Hls，Rtmp，Huyap2p。
        # @type Protocol: String
        # @param Bandwidth: 带宽，单位是Mbps。
        # @type Bandwidth: Float
        # @param Online: 在线人数，1分钟采样一个点，统计采样点的tcp链接数目。
        # @type Online: Integer
        # @param Request: 请求数。
        # @type Request: Integer

        attr_accessor :PlayDomain, :StreamName, :Rate, :Protocol, :Bandwidth, :Online, :Request

        def initialize(playdomain=nil, streamname=nil, rate=nil, protocol=nil, bandwidth=nil, online=nil, request=nil)
          @PlayDomain = playdomain
          @StreamName = streamname
          @Rate = rate
          @Protocol = protocol
          @Bandwidth = bandwidth
          @Online = online
          @Request = request
        end

        def deserialize(params)
          @PlayDomain = params['PlayDomain']
          @StreamName = params['StreamName']
          @Rate = params['Rate']
          @Protocol = params['Protocol']
          @Bandwidth = params['Bandwidth']
          @Online = params['Online']
          @Request = params['Request']
        end
      end

      # 播放域名回源自定义协议规则。
      class OriginStreamCustomizationRule < TencentCloud::Common::AbstractModel
        # @param MatchRule: <p>匹配规则，可选项如下：<br>.m3u8、.mpd、.ts、.mp4、.m4s、.m4a、.m4i、.m4v、.m4f、.aac、.webm。</p>
        # @type MatchRule: String
        # @param OriginAddressType: <p>原站地址类型： 1 =&gt; IP 类型。 2 =&gt; 域名类型。</p>
        # @type OriginAddressType: Integer
        # @param OriginHost: <p>原站 host。</p>
        # @type OriginHost: String
        # @param OriginAddress: <p>原站地址信息，每项用冒号分割域名（ip）、端口信息。 端口为空也要带上分号，表示取默认端口。</p>
        # @type OriginAddress: Array
        # @param PassThroughHttpHeader: <p>是否透传 http 头信息，可取值：on、off。</p>
        # @type PassThroughHttpHeader: String
        # @param PassThroughResponse: <p>是否透传相应，可取值：on、off。</p>
        # @type PassThroughResponse: String
        # @param PassThroughParam: <p>是否透传参数，可取值：on、off。</p>
        # @type PassThroughParam: String
        # @param UrlReplaceRules: <p>url改写， 格式为： url1&lt;|&gt;url2; 其中，&lt;|&gt; 为分隔符。 url1、url2 长度限制100，不可包含特殊字符。</p>
        # @type UrlReplaceRules: Array
        # @param OptionsRequest: <p>options 支持，可取值：on、off，默认值：off。</p>
        # @type OptionsRequest: String
        # @param OriginTimeout: <p>回源超时时间，单位 ms，取值范围：1 ～ 60000，默认值：10000。</p>
        # @type OriginTimeout: Integer
        # @param OriginRetryTimes: <p>重试次数，单位 次，取值范围：1 ～ 10。</p>
        # @type OriginRetryTimes: Integer
        # @param CacheStatusCode: <p>状态码缓存，数组元素格式： cacheKey:interval cacheKey 可取值：cache_400_sec、cache_403_sec、cache_404_sec、cache_405_sec、cache_500_sec、cache_503_sec、cache_504_sec。 interval 单位 s。</p>
        # @type CacheStatusCode: Array
        # @param Cache: <p>缓存时间，单位 s，取值范围：0 ～ 31536000。</p>
        # @type Cache: Integer
        # @param KeepParam: <p>缓存键。</p>
        # @type KeepParam: Array
        # @param HttpHeader: <p>设置索引自定义 header，最大支持 10 组，每一组参数、取值用空格分开，允许字符规则如下： 头部参数：由大小写字母、数字及-组成，长度支持1 ～100个字符，黑名单：Host、Connection、Content-Length、Range。 头部取值：不支持中文、不支持以$开头，长度支持1 ～ 100个字符，不允许有空格。</p>
        # @type HttpHeader: Array
        # @param CustomizationCacheFollowOrigin: <p>自定义回源缓存随源配置。<br>0：不开启。<br>1：开启。</p>
        # @type CustomizationCacheFollowOrigin: Integer
        # @param KeepHttpHeader: <p>缓存 Http 头部键。</p>
        # @type KeepHttpHeader: Array

        attr_accessor :MatchRule, :OriginAddressType, :OriginHost, :OriginAddress, :PassThroughHttpHeader, :PassThroughResponse, :PassThroughParam, :UrlReplaceRules, :OptionsRequest, :OriginTimeout, :OriginRetryTimes, :CacheStatusCode, :Cache, :KeepParam, :HttpHeader, :CustomizationCacheFollowOrigin, :KeepHttpHeader

        def initialize(matchrule=nil, originaddresstype=nil, originhost=nil, originaddress=nil, passthroughhttpheader=nil, passthroughresponse=nil, passthroughparam=nil, urlreplacerules=nil, optionsrequest=nil, origintimeout=nil, originretrytimes=nil, cachestatuscode=nil, cache=nil, keepparam=nil, httpheader=nil, customizationcachefolloworigin=nil, keephttpheader=nil)
          @MatchRule = matchrule
          @OriginAddressType = originaddresstype
          @OriginHost = originhost
          @OriginAddress = originaddress
          @PassThroughHttpHeader = passthroughhttpheader
          @PassThroughResponse = passthroughresponse
          @PassThroughParam = passthroughparam
          @UrlReplaceRules = urlreplacerules
          @OptionsRequest = optionsrequest
          @OriginTimeout = origintimeout
          @OriginRetryTimes = originretrytimes
          @CacheStatusCode = cachestatuscode
          @Cache = cache
          @KeepParam = keepparam
          @HttpHeader = httpheader
          @CustomizationCacheFollowOrigin = customizationcachefolloworigin
          @KeepHttpHeader = keephttpheader
        end

        def deserialize(params)
          @MatchRule = params['MatchRule']
          @OriginAddressType = params['OriginAddressType']
          @OriginHost = params['OriginHost']
          @OriginAddress = params['OriginAddress']
          @PassThroughHttpHeader = params['PassThroughHttpHeader']
          @PassThroughResponse = params['PassThroughResponse']
          @PassThroughParam = params['PassThroughParam']
          @UrlReplaceRules = params['UrlReplaceRules']
          @OptionsRequest = params['OptionsRequest']
          @OriginTimeout = params['OriginTimeout']
          @OriginRetryTimes = params['OriginRetryTimes']
          @CacheStatusCode = params['CacheStatusCode']
          @Cache = params['Cache']
          @KeepParam = params['KeepParam']
          @HttpHeader = params['HttpHeader']
          @CustomizationCacheFollowOrigin = params['CustomizationCacheFollowOrigin']
          @KeepHttpHeader = params['KeepHttpHeader']
        end
      end

      # OutputStatisticsDataInfo
      class OutputStatisticsDataInfo < TencentCloud::Common::AbstractModel
        # @param Output: <p>输出用量</p>
        # @type Output: Integer
        # @param Time: <p>时间</p>
        # @type Time: String
        # @param ChannelId: <p>频道Id</p>
        # @type ChannelId: String
        # @param Type: <p>类型</p>
        # @type Type: String

        attr_accessor :Output, :Time, :ChannelId, :Type

        def initialize(output=nil, time=nil, channelid=nil, type=nil)
          @Output = output
          @Time = time
          @ChannelId = channelid
          @Type = type
        end

        def deserialize(params)
          @Output = params['Output']
          @Time = params['Time']
          @ChannelId = params['ChannelId']
          @Type = params['Type']
        end
      end

      # 查询当前垫片流的信息
      class PadStreamInfo < TencentCloud::Common::AbstractModel
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param AppName: 应用名称。
        # @type AppName: String
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param PadStreamType: 垫片流类型。
        # 0-自动垫片；
        # 1-手动切入垫片。
        # @type PadStreamType: String
        # @param PublishTime: 垫片流开始时间。UTC时间，示例：2025-04-10T00:01:00Z。注意：该时间与北京时间相差八小时。
        # @type PublishTime: String

        attr_accessor :StreamName, :AppName, :DomainName, :PadStreamType, :PublishTime

        def initialize(streamname=nil, appname=nil, domainname=nil, padstreamtype=nil, publishtime=nil)
          @StreamName = streamname
          @AppName = appname
          @DomainName = domainname
          @PadStreamType = padstreamtype
          @PublishTime = publishtime
        end

        def deserialize(params)
          @StreamName = params['StreamName']
          @AppName = params['AppName']
          @DomainName = params['DomainName']
          @PadStreamType = params['PadStreamType']
          @PublishTime = params['PublishTime']
        end
      end

      # 直播垫片模板。
      class PadTemplate < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板id。</p>
        # @type TemplateId: Integer
        # @param TemplateName: <p>模板名称。</p>
        # @type TemplateName: String
        # @param Url: <p>垫片内容。</p>
        # @type Url: String
        # @param CreateTime: <p>模板创建时间。</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>模板修改时间。</p>
        # @type UpdateTime: String
        # @param Description: <p>模板描述。</p>
        # @type Description: String
        # @param WaitDuration: <p>断流等待时间。<br>取值范围：0-30000。<br>单位：ms。</p>
        # @type WaitDuration: Integer
        # @param MaxDuration: <p>最大垫片时长。<br>取值范围：0 - 正无穷。<br>单位：ms。</p>
        # @type MaxDuration: Integer
        # @param Type: <p>垫片内容类型： 1：图片，2：视频。 默认值：1。</p>
        # @type Type: Integer
        # @param TriggerCondition: <p>断流垫片触发条件</p><p>枚举值：</p><ul><li>0： 主动及异常断流</li><li>1： 异常断流</li></ul><p>默认值：0</p>
        # @type TriggerCondition: Integer

        attr_accessor :TemplateId, :TemplateName, :Url, :CreateTime, :UpdateTime, :Description, :WaitDuration, :MaxDuration, :Type, :TriggerCondition

        def initialize(templateid=nil, templatename=nil, url=nil, createtime=nil, updatetime=nil, description=nil, waitduration=nil, maxduration=nil, type=nil, triggercondition=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @Url = url
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Description = description
          @WaitDuration = waitduration
          @MaxDuration = maxduration
          @Type = type
          @TriggerCondition = triggercondition
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @Url = params['Url']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Description = params['Description']
          @WaitDuration = params['WaitDuration']
          @MaxDuration = params['MaxDuration']
          @Type = params['Type']
          @TriggerCondition = params['TriggerCondition']
        end
      end

      # 播放鉴权key信息。
      class PlayAuthKeyInfo < TencentCloud::Common::AbstractModel
        # @param DomainName: 域名。
        # @type DomainName: String
        # @param Enable: 是否启用:
        # 0: 关闭。
        # 1: 启用。
        # @type Enable: Integer
        # @param AuthKey: 鉴权 Key。
        # @type AuthKey: String
        # @param AuthDelta: 有效时间，单位：秒。
        # @type AuthDelta: Integer
        # @param AuthBackKey: 鉴权 BackKey。
        # @type AuthBackKey: String

        attr_accessor :DomainName, :Enable, :AuthKey, :AuthDelta, :AuthBackKey

        def initialize(domainname=nil, enable=nil, authkey=nil, authdelta=nil, authbackkey=nil)
          @DomainName = domainname
          @Enable = enable
          @AuthKey = authkey
          @AuthDelta = authdelta
          @AuthBackKey = authbackkey
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @Enable = params['Enable']
          @AuthKey = params['AuthKey']
          @AuthDelta = params['AuthDelta']
          @AuthBackKey = params['AuthBackKey']
        end
      end

      # 各状态码的总次数，支持大多数的 HTTP 协议返回码。
      class PlayCodeTotalInfo < TencentCloud::Common::AbstractModel
        # @param Code: HTTP code，可选值包括:
        # 400，403，404，500，502，503，504。
        # @type Code: String
        # @param Num: 总次数。
        # @type Num: Integer

        attr_accessor :Code, :Num

        def initialize(code=nil, num=nil)
          @Code = code
          @Num = num
        end

        def deserialize(params)
          @Code = params['Code']
          @Num = params['Num']
        end
      end

      # 流维度的播放信息。
      class PlayDataInfoByStream < TencentCloud::Common::AbstractModel
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param TotalFlux: 总流量，单位: MB。
        # @type TotalFlux: Float

        attr_accessor :StreamName, :TotalFlux

        def initialize(streamname=nil, totalflux=nil)
          @StreamName = streamname
          @TotalFlux = totalflux
        end

        def deserialize(params)
          @StreamName = params['StreamName']
          @TotalFlux = params['TotalFlux']
        end
      end

      # 按省份运营商查询的播放信息。
      class PlayStatInfo < TencentCloud::Common::AbstractModel
        # @param Time: 数据时间点。
        # @type Time: String
        # @param Value: 带宽/流量/请求数/并发连接数/下载速度的值，若没数据返回时该值为0。
        # @type Value: Float

        attr_accessor :Time, :Value

        def initialize(time=nil, value=nil)
          @Time = time
          @Value = value
        end

        def deserialize(params)
          @Time = params['Time']
          @Value = params['Value']
        end
      end

      # 播放汇总统计信息。
      class PlaySumStatInfo < TencentCloud::Common::AbstractModel
        # @param Name: 域名或流 ID。
        # @type Name: String
        # @param AvgFluxPerSecond: 平均下载速度，
        # 单位: MB/s。
        # 计算公式: 每分钟的下载速度求平均值。
        # @type AvgFluxPerSecond: Float
        # @param TotalFlux: 总流量，单位: MB。
        # @type TotalFlux: Float
        # @param TotalRequest: 总请求数。
        # @type TotalRequest: Integer

        attr_accessor :Name, :AvgFluxPerSecond, :TotalFlux, :TotalRequest

        def initialize(name=nil, avgfluxpersecond=nil, totalflux=nil, totalrequest=nil)
          @Name = name
          @AvgFluxPerSecond = avgfluxpersecond
          @TotalFlux = totalflux
          @TotalRequest = totalrequest
        end

        def deserialize(params)
          @Name = params['Name']
          @AvgFluxPerSecond = params['AvgFluxPerSecond']
          @TotalFlux = params['TotalFlux']
          @TotalRequest = params['TotalRequest']
        end
      end

      # 播放错误码信息
      class ProIspPlayCodeDataInfo < TencentCloud::Common::AbstractModel
        # @param CountryAreaName: 国家或地区。
        # @type CountryAreaName: String
        # @param ProvinceName: 省份。
        # @type ProvinceName: String
        # @param IspName: 运营商。
        # @type IspName: String
        # @param Code2xx: 错误码为2开头的次数。
        # @type Code2xx: Integer
        # @param Code3xx: 错误码为3开头的次数。
        # @type Code3xx: Integer
        # @param Code4xx: 错误码为4开头的次数。
        # @type Code4xx: Integer
        # @param Code5xx: 错误码为5开头的次数。
        # @type Code5xx: Integer

        attr_accessor :CountryAreaName, :ProvinceName, :IspName, :Code2xx, :Code3xx, :Code4xx, :Code5xx

        def initialize(countryareaname=nil, provincename=nil, ispname=nil, code2xx=nil, code3xx=nil, code4xx=nil, code5xx=nil)
          @CountryAreaName = countryareaname
          @ProvinceName = provincename
          @IspName = ispname
          @Code2xx = code2xx
          @Code3xx = code3xx
          @Code4xx = code4xx
          @Code5xx = code5xx
        end

        def deserialize(params)
          @CountryAreaName = params['CountryAreaName']
          @ProvinceName = params['ProvinceName']
          @IspName = params['IspName']
          @Code2xx = params['Code2xx']
          @Code3xx = params['Code3xx']
          @Code4xx = params['Code4xx']
          @Code5xx = params['Code5xx']
        end
      end

      # 获取省份/运营商的播放信息。
      class ProIspPlaySumInfo < TencentCloud::Common::AbstractModel
        # @param Name: 省份/运营商/国家或地区。
        # @type Name: String
        # @param TotalFlux: 总流量，单位: MB。
        # @type TotalFlux: Float
        # @param TotalRequest: 总请求数。
        # @type TotalRequest: Integer
        # @param AvgFluxPerSecond: 平均下载流量，单位: MB/s。
        # @type AvgFluxPerSecond: Float

        attr_accessor :Name, :TotalFlux, :TotalRequest, :AvgFluxPerSecond

        def initialize(name=nil, totalflux=nil, totalrequest=nil, avgfluxpersecond=nil)
          @Name = name
          @TotalFlux = totalflux
          @TotalRequest = totalrequest
          @AvgFluxPerSecond = avgfluxpersecond
        end

        def deserialize(params)
          @Name = params['Name']
          @TotalFlux = params['TotalFlux']
          @TotalRequest = params['TotalRequest']
          @AvgFluxPerSecond = params['AvgFluxPerSecond']
        end
      end

      # 推流时间。
      class PublishTime < TencentCloud::Common::AbstractModel
        # @param PublishTime: 推流时间。
        # UTC 格式，例如：2018-06-29T19:00:00Z。
        # @type PublishTime: String

        attr_accessor :PublishTime

        def initialize(publishtime=nil)
          @PublishTime = publishtime
        end

        def deserialize(params)
          @PublishTime = params['PublishTime']
        end
      end

      # 云转推水印信息。
      class PullPushWatermarkInfo < TencentCloud::Common::AbstractModel
        # @param PictureUrl: 水印图片 URL。
        # URL中禁止包含的字符：
        # ;(){}$>`#"'|
        # @type PictureUrl: String
        # @param XPosition: 显示位置，X轴偏移，单位是百分比，默认 0。
        # @type XPosition: Integer
        # @param YPosition: 显示位置，Y轴偏移，单位是百分比，默认 0。
        # @type YPosition: Integer
        # @param Width: 水印宽度，占直播原始画面宽度百分比，建议高宽只设置一项，另外一项会自适应缩放，避免变形。默认原始宽度。
        # @type Width: Integer
        # @param Height: 水印高度，占直播原始画面高度百分比，建议高宽只设置一项，另外一项会自适应缩放，避免变形。默认原始高度。
        # @type Height: Integer
        # @param Location: 水印位置，默认 0。
        # 0：左上角。
        # 1：右上角。
        # 2：右下角。
        # 3：左下角。
        # @type Location: Integer

        attr_accessor :PictureUrl, :XPosition, :YPosition, :Width, :Height, :Location

        def initialize(pictureurl=nil, xposition=nil, yposition=nil, width=nil, height=nil, location=nil)
          @PictureUrl = pictureurl
          @XPosition = xposition
          @YPosition = yposition
          @Width = width
          @Height = height
          @Location = location
        end

        def deserialize(params)
          @PictureUrl = params['PictureUrl']
          @XPosition = params['XPosition']
          @YPosition = params['YPosition']
          @Width = params['Width']
          @Height = params['Height']
          @Location = params['Location']
        end
      end

      # 拉流配置。
      class PullStreamConfig < TencentCloud::Common::AbstractModel
        # @param ConfigId: 拉流配置 ID。
        # @type ConfigId: String
        # @param FromUrl: 源 URL。
        # @type FromUrl: String
        # @param ToUrl: 目的 URL。
        # @type ToUrl: String
        # @param AreaName: 区域名。
        # @type AreaName: String
        # @param IspName: 运营商名。
        # @type IspName: String
        # @param StartTime: 开始时间。
        # UTC格式时间，例如: 2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type StartTime: String
        # @param EndTime: 结束时间。

        # UTC格式时间，例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type EndTime: String
        # @param Status: 状态:
        # 0: 无效。
        # 1: 初始状态。
        # 2: 正在运行。
        # 3: 拉起失败。
        # 4: 暂停。
        # @type Status: String

        attr_accessor :ConfigId, :FromUrl, :ToUrl, :AreaName, :IspName, :StartTime, :EndTime, :Status

        def initialize(configid=nil, fromurl=nil, tourl=nil, areaname=nil, ispname=nil, starttime=nil, endtime=nil, status=nil)
          @ConfigId = configid
          @FromUrl = fromurl
          @ToUrl = tourl
          @AreaName = areaname
          @IspName = ispname
          @StartTime = starttime
          @EndTime = endtime
          @Status = status
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
          @FromUrl = params['FromUrl']
          @ToUrl = params['ToUrl']
          @AreaName = params['AreaName']
          @IspName = params['IspName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Status = params['Status']
        end
      end

      # 直播拉流任务信息。
      class PullStreamTaskInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: 拉流任务Id。
        # @type TaskId: String
        # @param SourceType: 拉流源的类型：
        # PullLivePushLive -直播，
        # PullVodPushLive -点播，
        # PullPicPushLive -图片。
        # @type SourceType: String
        # @param SourceUrls: 拉流源url列表。
        # SourceType为直播（PullLiveToLive）只可以填1个，
        # SourceType为点播（PullVodToLive）可以填多个，上限10个。
        # @type SourceUrls: Array
        # @param DomainName: 推流域名。
        # 将拉到的源推到该域名。
        # @type DomainName: String
        # @param AppName: 推流路径。
        # 将拉到的源推到该路径。
        # @type AppName: String
        # @param StreamName: 流名称。
        # 将拉到的源推到该流名称。
        # @type StreamName: String
        # @param PushArgs: 推流参数。
        # 推流携带的自定义参数。
        # @type PushArgs: String
        # @param StartTime: 开始时间。
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type StartTime: String
        # @param EndTime: 结束时间，注意：
        # 1. 结束时间必须大于开始时间；
        # 2. 结束时间和开始时间必须大于当前时间；
        # 3. 结束时间 和 开始时间 间隔必须小于七天。
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type EndTime: String
        # @param Region: 任务创建所在地域：
        # ap-beijing - 华北地区(北京)，
        # ap-shanghai -华东地区(上海)，
        # ap-guangzhou -华南地区(广州)，
        # ap-mumbai - 印度，
        # ap-hongkong - 香港，
        # eu-frankfurt - 德国，
        # ap-seoul - 韩国，
        # ap-bangkok - 泰国，
        # ap-singapore - 新加坡，
        # na-siliconvalley - 美西，
        # na-ashburn - 美东，
        # ap-tokyo - 日本。
        # @type Region: String
        # @param VodLoopTimes: 点播拉流转推循环次数。
        # -1：无限循环，直到任务结束。
        # 0：不循环。
        # >0：具体循环次数。次数和时间以先结束的为准。
        # 注意：拉流源为点播，该配置生效。
        # @type VodLoopTimes: Integer
        # @param VodRefreshType: 点播更新SourceUrls后的播放方式：
        # ImmediateNewSource：立即从更新的拉流源开始播放；
        # ContinueBreakPoint：从上次断流url源的断点处继续，结束后再使用新的拉流源。

        # 注意：拉流源为点播，该配置生效。
        # @type VodRefreshType: String
        # @param CreateTime: 任务创建时间。
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type CreateTime: String
        # @param UpdateTime: 任务更新时间。
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type UpdateTime: String
        # @param CreateBy: 创建任务的操作者。
        # @type CreateBy: String
        # @param UpdateBy: 最后更新任务的操作者。
        # @type UpdateBy: String
        # @param CallbackUrl: 回调地址。
        # @type CallbackUrl: String
        # @param CallbackEvents: 选择需要回调的事件：
        # TaskStart：任务启动回调，
        # TaskExit：任务停止回调，
        # VodSourceFileStart：从点播源文件开始拉流回调，
        # VodSourceFileFinish：从点播源文件拉流结束回调，
        # ResetTaskConfig：任务更新回调。
        # @type CallbackEvents: Array
        # @param CallbackInfo: 注意：该信息暂不返回。
        # 最后一次回调信息。
        # @type CallbackInfo: String
        # @param ErrorInfo: 注意：该信息暂不返回。
        # 错误信息。
        # @type ErrorInfo: String
        # @param Status: 状态。
        # enable：生效中。
        # pause：暂停中。
        # @type Status: String
        # @param RecentPullInfo: 注意：该信息仅在查询单个任务时返回。
        # 任务最新拉流信息。
        # 包含：源 url，偏移时间，上报时间。
        # @type RecentPullInfo: :class:`Tencentcloud::Live.v20180801.models.RecentPullInfo`
        # @param Comment: 任务备注信息。
        # @type Comment: String
        # @param BackupSourceType: 备源类型：
        # PullLivePushLive -直播，
        # PullVodPushLive -点播。
        # @type BackupSourceType: String
        # @param BackupSourceUrl: 备源URL。
        # @type BackupSourceUrl: String
        # @param WatermarkList: 水印信息列表。
        # @type WatermarkList: Array
        # @param VodLocalMode: 点播源是否启用本地推流模式，默认0，不启用。
        # 0 - 不启用。
        # 1 - 启用。
        # @type VodLocalMode: Integer
        # @param RecordTemplateId: 录制模板 ID。
        # @type RecordTemplateId: String
        # @param BackupToUrl: 新增的推流地址。用于单任务推两路场景。
        # @type BackupToUrl: String
        # @param TranscodeTemplateName: 直播转码模板。
        # @type TranscodeTemplateName: String

        attr_accessor :TaskId, :SourceType, :SourceUrls, :DomainName, :AppName, :StreamName, :PushArgs, :StartTime, :EndTime, :Region, :VodLoopTimes, :VodRefreshType, :CreateTime, :UpdateTime, :CreateBy, :UpdateBy, :CallbackUrl, :CallbackEvents, :CallbackInfo, :ErrorInfo, :Status, :RecentPullInfo, :Comment, :BackupSourceType, :BackupSourceUrl, :WatermarkList, :VodLocalMode, :RecordTemplateId, :BackupToUrl, :TranscodeTemplateName

        def initialize(taskid=nil, sourcetype=nil, sourceurls=nil, domainname=nil, appname=nil, streamname=nil, pushargs=nil, starttime=nil, endtime=nil, region=nil, vodlooptimes=nil, vodrefreshtype=nil, createtime=nil, updatetime=nil, createby=nil, updateby=nil, callbackurl=nil, callbackevents=nil, callbackinfo=nil, errorinfo=nil, status=nil, recentpullinfo=nil, comment=nil, backupsourcetype=nil, backupsourceurl=nil, watermarklist=nil, vodlocalmode=nil, recordtemplateid=nil, backuptourl=nil, transcodetemplatename=nil)
          @TaskId = taskid
          @SourceType = sourcetype
          @SourceUrls = sourceurls
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
          @PushArgs = pushargs
          @StartTime = starttime
          @EndTime = endtime
          @Region = region
          @VodLoopTimes = vodlooptimes
          @VodRefreshType = vodrefreshtype
          @CreateTime = createtime
          @UpdateTime = updatetime
          @CreateBy = createby
          @UpdateBy = updateby
          @CallbackUrl = callbackurl
          @CallbackEvents = callbackevents
          @CallbackInfo = callbackinfo
          @ErrorInfo = errorinfo
          @Status = status
          @RecentPullInfo = recentpullinfo
          @Comment = comment
          @BackupSourceType = backupsourcetype
          @BackupSourceUrl = backupsourceurl
          @WatermarkList = watermarklist
          @VodLocalMode = vodlocalmode
          @RecordTemplateId = recordtemplateid
          @BackupToUrl = backuptourl
          @TranscodeTemplateName = transcodetemplatename
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @SourceType = params['SourceType']
          @SourceUrls = params['SourceUrls']
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
          @PushArgs = params['PushArgs']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Region = params['Region']
          @VodLoopTimes = params['VodLoopTimes']
          @VodRefreshType = params['VodRefreshType']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @CreateBy = params['CreateBy']
          @UpdateBy = params['UpdateBy']
          @CallbackUrl = params['CallbackUrl']
          @CallbackEvents = params['CallbackEvents']
          @CallbackInfo = params['CallbackInfo']
          @ErrorInfo = params['ErrorInfo']
          @Status = params['Status']
          unless params['RecentPullInfo'].nil?
            @RecentPullInfo = RecentPullInfo.new
            @RecentPullInfo.deserialize(params['RecentPullInfo'])
          end
          @Comment = params['Comment']
          @BackupSourceType = params['BackupSourceType']
          @BackupSourceUrl = params['BackupSourceUrl']
          unless params['WatermarkList'].nil?
            @WatermarkList = []
            params['WatermarkList'].each do |i|
              pullpushwatermarkinfo_tmp = PullPushWatermarkInfo.new
              pullpushwatermarkinfo_tmp.deserialize(i)
              @WatermarkList << pullpushwatermarkinfo_tmp
            end
          end
          @VodLocalMode = params['VodLocalMode']
          @RecordTemplateId = params['RecordTemplateId']
          @BackupToUrl = params['BackupToUrl']
          @TranscodeTemplateName = params['TranscodeTemplateName']
        end
      end

      # 推流鉴权key信息。
      class PushAuthKeyInfo < TencentCloud::Common::AbstractModel
        # @param DomainName: 域名。
        # @type DomainName: String
        # @param Enable: 是否启用，0：关闭，1：启用。
        # @type Enable: Integer
        # @param MasterAuthKey: 主鉴权 Key。
        # @type MasterAuthKey: String
        # @param BackupAuthKey: 备鉴权 Key。
        # @type BackupAuthKey: String
        # @param AuthDelta: 有效时间，单位：秒。
        # @type AuthDelta: Integer

        attr_accessor :DomainName, :Enable, :MasterAuthKey, :BackupAuthKey, :AuthDelta

        def initialize(domainname=nil, enable=nil, masterauthkey=nil, backupauthkey=nil, authdelta=nil)
          @DomainName = domainname
          @Enable = enable
          @MasterAuthKey = masterauthkey
          @BackupAuthKey = backupauthkey
          @AuthDelta = authdelta
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @Enable = params['Enable']
          @MasterAuthKey = params['MasterAuthKey']
          @BackupAuthKey = params['BackupAuthKey']
          @AuthDelta = params['AuthDelta']
        end
      end

      # 推流数据信息
      class PushDataInfo < TencentCloud::Common::AbstractModel
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param AppName: 推流路径。
        # @type AppName: String
        # @param ClientIp: 推流客户端 IP。
        # @type ClientIp: String
        # @param ServerIp: 接流服务器 IP。
        # @type ServerIp: String
        # @param VideoFps: 推流视频帧率，单位: Hz。
        # @type VideoFps: Integer
        # @param VideoSpeed: 推流视频码率，单位: bps。
        # @type VideoSpeed: Integer
        # @param AudioFps: 推流音频帧率，单位: Hz。
        # @type AudioFps: Integer
        # @param AudioSpeed: 推流音频码率，单位: bps。
        # @type AudioSpeed: Integer
        # @param PushDomain: 推流域名。
        # @type PushDomain: String
        # @param BeginPushTime: 推流开始时间。
        # @type BeginPushTime: String
        # @param Acodec: 音频编码格式，
        # 例："AAC"。
        # @type Acodec: String
        # @param Vcodec: 视频编码格式，
        # 例："H264"。
        # @type Vcodec: String
        # @param Resolution: 分辨率。
        # @type Resolution: String
        # @param AsampleRate: 采样率。
        # @type AsampleRate: Integer
        # @param MetaAudioSpeed: metadata 中的音频码率，单位: bps。
        # @type MetaAudioSpeed: Integer
        # @param MetaVideoSpeed: metadata 中的视频码率，单位: bps。
        # @type MetaVideoSpeed: Integer
        # @param MetaFps: metadata 中的帧率。
        # @type MetaFps: Integer

        attr_accessor :StreamName, :AppName, :ClientIp, :ServerIp, :VideoFps, :VideoSpeed, :AudioFps, :AudioSpeed, :PushDomain, :BeginPushTime, :Acodec, :Vcodec, :Resolution, :AsampleRate, :MetaAudioSpeed, :MetaVideoSpeed, :MetaFps

        def initialize(streamname=nil, appname=nil, clientip=nil, serverip=nil, videofps=nil, videospeed=nil, audiofps=nil, audiospeed=nil, pushdomain=nil, beginpushtime=nil, acodec=nil, vcodec=nil, resolution=nil, asamplerate=nil, metaaudiospeed=nil, metavideospeed=nil, metafps=nil)
          @StreamName = streamname
          @AppName = appname
          @ClientIp = clientip
          @ServerIp = serverip
          @VideoFps = videofps
          @VideoSpeed = videospeed
          @AudioFps = audiofps
          @AudioSpeed = audiospeed
          @PushDomain = pushdomain
          @BeginPushTime = beginpushtime
          @Acodec = acodec
          @Vcodec = vcodec
          @Resolution = resolution
          @AsampleRate = asamplerate
          @MetaAudioSpeed = metaaudiospeed
          @MetaVideoSpeed = metavideospeed
          @MetaFps = metafps
        end

        def deserialize(params)
          @StreamName = params['StreamName']
          @AppName = params['AppName']
          @ClientIp = params['ClientIp']
          @ServerIp = params['ServerIp']
          @VideoFps = params['VideoFps']
          @VideoSpeed = params['VideoSpeed']
          @AudioFps = params['AudioFps']
          @AudioSpeed = params['AudioSpeed']
          @PushDomain = params['PushDomain']
          @BeginPushTime = params['BeginPushTime']
          @Acodec = params['Acodec']
          @Vcodec = params['Vcodec']
          @Resolution = params['Resolution']
          @AsampleRate = params['AsampleRate']
          @MetaAudioSpeed = params['MetaAudioSpeed']
          @MetaVideoSpeed = params['MetaVideoSpeed']
          @MetaFps = params['MetaFps']
        end
      end

      # 推流域名日志信息。
      class PushLogInfo < TencentCloud::Common::AbstractModel
        # @param LogName: 日志名称。
        # @type LogName: String
        # @param LogUrl: 日志下载地址。
        # @type LogUrl: String
        # @param LogTime: 日志时间。UTC 格式，例如：2018-11-29T19:00:00Z。
        # 注意：
        # 1. 北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type LogTime: String
        # @param FileSize: 文件大小，单位字节。
        # @type FileSize: Integer

        attr_accessor :LogName, :LogUrl, :LogTime, :FileSize

        def initialize(logname=nil, logurl=nil, logtime=nil, filesize=nil)
          @LogName = logname
          @LogUrl = logurl
          @LogTime = logtime
          @FileSize = filesize
        end

        def deserialize(params)
          @LogName = params['LogName']
          @LogUrl = params['LogUrl']
          @LogTime = params['LogTime']
          @FileSize = params['FileSize']
        end
      end

      # 某条流的推流质量详情数据。
      class PushQualityData < TencentCloud::Common::AbstractModel
        # @param Time: 数据时间，使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type Time: String
        # @param PushDomain: 推流域名。
        # @type PushDomain: String
        # @param AppName: 推流路径。
        # @type AppName: String
        # @param ClientIp: 推流客户端 IP。
        # @type ClientIp: String
        # @param BeginPushTime: 开始推流时间，格式: %Y-%m-%d %H:%M:%S.%ms，精确到毫秒级。
        # @type BeginPushTime: String
        # @param Resolution: 分辨率信息。
        # @type Resolution: String
        # @param VCodec: 视频编码格式。
        # @type VCodec: String
        # @param ACodec: 音频编码格式。
        # @type ACodec: String
        # @param Sequence: 推流序列号，用来唯一的标志一次推流。
        # @type Sequence: String
        # @param VideoFps: 视频帧率。
        # @type VideoFps: Integer
        # @param VideoRate: 视频码率，单位: bps。
        # @type VideoRate: Integer
        # @param AudioFps: 音频帧率。
        # @type AudioFps: Integer
        # @param AudioRate: 音频码率，单位: bps。
        # @type AudioRate: Integer
        # @param LocalTs: 本地流逝时间，单位: ms，音视频流逝时间与本地流逝时间的差距越大表示推流质量越差，上行卡顿越严重。
        # @type LocalTs: Integer
        # @param VideoTs: 视频流逝时间，单位: ms。
        # @type VideoTs: Integer
        # @param AudioTs: 音频流逝时间，单位: ms。
        # @type AudioTs: Integer
        # @param MetaVideoRate: metadata 中的视频码率，单位: kbps。
        # @type MetaVideoRate: Integer
        # @param MetaAudioRate: metadata 中的音频码率，单位: kbps。
        # @type MetaAudioRate: Integer
        # @param MateFps: metadata 中的帧率。
        # @type MateFps: Integer
        # @param StreamParam: 推流参数
        # @type StreamParam: String
        # @param Bandwidth: 带宽，单位Mbps。
        # @type Bandwidth: Float
        # @param Flux: 流量，单位MB。
        # @type Flux: Float
        # @param ServerIp: 推流服务端 IP。
        # @type ServerIp: String
        # @param GopSize: 关键帧间隔 GOP ，单位：ms。
        # @type GopSize: Integer

        attr_accessor :Time, :PushDomain, :AppName, :ClientIp, :BeginPushTime, :Resolution, :VCodec, :ACodec, :Sequence, :VideoFps, :VideoRate, :AudioFps, :AudioRate, :LocalTs, :VideoTs, :AudioTs, :MetaVideoRate, :MetaAudioRate, :MateFps, :StreamParam, :Bandwidth, :Flux, :ServerIp, :GopSize

        def initialize(time=nil, pushdomain=nil, appname=nil, clientip=nil, beginpushtime=nil, resolution=nil, vcodec=nil, acodec=nil, sequence=nil, videofps=nil, videorate=nil, audiofps=nil, audiorate=nil, localts=nil, videots=nil, audiots=nil, metavideorate=nil, metaaudiorate=nil, matefps=nil, streamparam=nil, bandwidth=nil, flux=nil, serverip=nil, gopsize=nil)
          @Time = time
          @PushDomain = pushdomain
          @AppName = appname
          @ClientIp = clientip
          @BeginPushTime = beginpushtime
          @Resolution = resolution
          @VCodec = vcodec
          @ACodec = acodec
          @Sequence = sequence
          @VideoFps = videofps
          @VideoRate = videorate
          @AudioFps = audiofps
          @AudioRate = audiorate
          @LocalTs = localts
          @VideoTs = videots
          @AudioTs = audiots
          @MetaVideoRate = metavideorate
          @MetaAudioRate = metaaudiorate
          @MateFps = matefps
          @StreamParam = streamparam
          @Bandwidth = bandwidth
          @Flux = flux
          @ServerIp = serverip
          @GopSize = gopsize
        end

        def deserialize(params)
          @Time = params['Time']
          @PushDomain = params['PushDomain']
          @AppName = params['AppName']
          @ClientIp = params['ClientIp']
          @BeginPushTime = params['BeginPushTime']
          @Resolution = params['Resolution']
          @VCodec = params['VCodec']
          @ACodec = params['ACodec']
          @Sequence = params['Sequence']
          @VideoFps = params['VideoFps']
          @VideoRate = params['VideoRate']
          @AudioFps = params['AudioFps']
          @AudioRate = params['AudioRate']
          @LocalTs = params['LocalTs']
          @VideoTs = params['VideoTs']
          @AudioTs = params['AudioTs']
          @MetaVideoRate = params['MetaVideoRate']
          @MetaAudioRate = params['MetaAudioRate']
          @MateFps = params['MateFps']
          @StreamParam = params['StreamParam']
          @Bandwidth = params['Bandwidth']
          @Flux = params['Flux']
          @ServerIp = params['ServerIp']
          @GopSize = params['GopSize']
        end
      end

      # 直播拉流当前正在拉的文件信息。
      class RecentPullInfo < TencentCloud::Common::AbstractModel
        # @param FileUrl: 当前正在拉的文件地址。
        # @type FileUrl: String
        # @param OffsetTime: 当前正在拉的文件偏移，单位：秒。
        # @type OffsetTime: Integer
        # @param ReportTime: 最新上报偏移信息时间。UTC格式。
        # 如：2020-07-23T03:20:39Z。
        # 注意：与北京时间相差八小时。
        # @type ReportTime: String
        # @param LoopedTimes: 已经轮播的次数。
        # @type LoopedTimes: Integer

        attr_accessor :FileUrl, :OffsetTime, :ReportTime, :LoopedTimes

        def initialize(fileurl=nil, offsettime=nil, reporttime=nil, loopedtimes=nil)
          @FileUrl = fileurl
          @OffsetTime = offsettime
          @ReportTime = reporttime
          @LoopedTimes = loopedtimes
        end

        def deserialize(params)
          @FileUrl = params['FileUrl']
          @OffsetTime = params['OffsetTime']
          @ReportTime = params['ReportTime']
          @LoopedTimes = params['LoopedTimes']
        end
      end

      # 录制模板参数。
      class RecordParam < TencentCloud::Common::AbstractModel
        # @param RecordInterval: <p>录制间隔。<br>单位秒，默认：1800。<br>FLV、MP4取值范围： 60-43200， AAC取值范围： 60-7200 。<br>此参数对 HLS 无效，当录制 HLS 时从推流到断流生成一个文件。</p>
        # @type RecordInterval: Integer
        # @param StorageTime: <p>录制存储时长。<br>单位秒，取值范围： 0 - 1500天。<br>0：表示永久存储。<br>注：此参数只对录制到VOD有效。</p>
        # @type StorageTime: Integer
        # @param Enable: <p>是否开启当前格式录制，默认值为0，0：否， 1：是。</p>
        # @type Enable: Integer
        # @param VodSubAppId: <p>点播子应用 ID。</p>
        # @type VodSubAppId: Integer
        # @param VodFileName: <p>录制文件名。<br>支持的特殊占位符有：<br>{StreamID}: 流ID<br>{StartYear}: 开始时间-年<br>{StartMonth}: 开始时间-月<br>{StartDay}: 开始时间-日<br>{StartHour}: 开始时间-小时<br>{StartMinute}: 开始时间-分钟<br>{StartSecond}: 开始时间-秒<br>{StartMillisecond}: 开始时间-毫秒<br>{EndYear}: 结束时间-年<br>{EndMonth}: 结束时间-月<br>{EndDay}: 结束时间-日<br>{EndHour}: 结束时间-小时<br>{EndMinute}: 结束时间-分钟<br>{EndSecond}: 结束时间-秒<br>{EndMillisecond}: 结束时间-毫秒</p><p>若未设置默认录制文件名为{StreamID}_{StartYear}-{StartMonth}-{StartDay}-{StartHour}-{StartMinute}-{StartSecond}_{EndYear}-{EndMonth}-{EndDay}-{EndHour}-{EndMinute}-{EndSecond}</p>
        # @type VodFileName: String
        # @param Procedure: <p>任务流</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Procedure: String
        # @param StorageMode: <p>视频存储策略。<br>normal：标准存储。<br>cold：低频存储。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageMode: String
        # @param ClassId: <p>点播应用分类</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClassId: Integer
        # @param CosBucketName: <p>存储至 cos 的 bucket 桶名称。<br>注：CosBucketName参数值不能包含-[appid] 部分。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosBucketName: String
        # @param CosBucketRegion: <p>存储至 cos 的 bucket 区域。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosBucketRegion: String
        # @param CosBucketPath: <p>存储至 cos 的 bucket 路径。<br>注意：若为输入参数，则该参数必填，且必须以斜杠（/）开头，建议至少包含 {StartYear}、{StartMonth}、{StartDay}、{StartHour}、{StartMinute}、{StartSecond} 或 {RandomID} 任意一种，否则可能出现录制文件名重复造成文件相互覆盖；若为返回参数，则此字段可能返回 null，表示取不到有效值。<br>示例值：/{RecordSource}/{Domain}/{AppName}/{StreamID}/{RecordId}-{RandomID}/{StartYear}-{StartMonth}-{StartDay}-{StartHour}-{StartMinute}-{StartSecond}</p><p>支持的特殊占位符有：<br>{RecordSource}：区分录制内容，若录制原始流、水印流则为“origin”，录制转码流时，代表转码模板ID<br>{StreamID}: 流ID<br>{RecordId}：录制任务ID，断流前后该值可能重复；<br>{RandomID}：随机数，断流前后该值不同；<br>{StartYear}: 开始时间-年<br>{StartMonth}: 开始时间-月<br>{StartDay}: 开始时间-日<br>{StartHour}: 开始时间-小时<br>{StartMinute}: 开始时间-分钟<br>{StartSecond}: 开始时间-秒<br>{StartMillisecond}: 开始时间-毫秒<br>{EndYear}: 结束时间-年<br>{EndMonth}: 结束时间-月<br>{EndDay}: 结束时间-日<br>{EndHour}: 结束时间-小时<br>{EndMinute}: 结束时间-分钟<br>{EndSecond}: 结束时间-秒<br>{EndMillisecond}: 结束时间-毫秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosBucketPath: String

        attr_accessor :RecordInterval, :StorageTime, :Enable, :VodSubAppId, :VodFileName, :Procedure, :StorageMode, :ClassId, :CosBucketName, :CosBucketRegion, :CosBucketPath

        def initialize(recordinterval=nil, storagetime=nil, enable=nil, vodsubappid=nil, vodfilename=nil, procedure=nil, storagemode=nil, classid=nil, cosbucketname=nil, cosbucketregion=nil, cosbucketpath=nil)
          @RecordInterval = recordinterval
          @StorageTime = storagetime
          @Enable = enable
          @VodSubAppId = vodsubappid
          @VodFileName = vodfilename
          @Procedure = procedure
          @StorageMode = storagemode
          @ClassId = classid
          @CosBucketName = cosbucketname
          @CosBucketRegion = cosbucketregion
          @CosBucketPath = cosbucketpath
        end

        def deserialize(params)
          @RecordInterval = params['RecordInterval']
          @StorageTime = params['StorageTime']
          @Enable = params['Enable']
          @VodSubAppId = params['VodSubAppId']
          @VodFileName = params['VodFileName']
          @Procedure = params['Procedure']
          @StorageMode = params['StorageMode']
          @ClassId = params['ClassId']
          @CosBucketName = params['CosBucketName']
          @CosBucketRegion = params['CosBucketRegion']
          @CosBucketPath = params['CosBucketPath']
        end
      end

      # 录制任务
      class RecordTask < TencentCloud::Common::AbstractModel
        # @param TaskId: 录制任务ID。
        # @type TaskId: String
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param AppName: 推流路径。
        # @type AppName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param StartTime: 任务开始时间，Unix时间戳。
        # @type StartTime: Integer
        # @param EndTime: 任务结束时间，Unix时间戳。
        # @type EndTime: Integer
        # @param TemplateId: 录制模板ID。
        # @type TemplateId: Integer
        # @param Stopped: 调用 StopRecordTask 停止任务时间，Unix时间戳。值为0表示未曾调用接口停止任务。
        # @type Stopped: Integer

        attr_accessor :TaskId, :DomainName, :AppName, :StreamName, :StartTime, :EndTime, :TemplateId, :Stopped

        def initialize(taskid=nil, domainname=nil, appname=nil, streamname=nil, starttime=nil, endtime=nil, templateid=nil, stopped=nil)
          @TaskId = taskid
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
          @StartTime = starttime
          @EndTime = endtime
          @TemplateId = templateid
          @Stopped = stopped
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @TemplateId = params['TemplateId']
          @Stopped = params['Stopped']
        end
      end

      # 录制模板信息
      class RecordTemplateInfo < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板 ID。
        # @type TemplateId: Integer
        # @param TemplateName: 模板名称。
        # @type TemplateName: String
        # @param Description: 描述信息。
        # @type Description: String
        # @param FlvParam: FLV 录制参数。
        # @type FlvParam: :class:`Tencentcloud::Live.v20180801.models.RecordParam`
        # @param HlsParam: HLS 录制参数。
        # @type HlsParam: :class:`Tencentcloud::Live.v20180801.models.RecordParam`
        # @param Mp4Param: MP4 录制参数。
        # @type Mp4Param: :class:`Tencentcloud::Live.v20180801.models.RecordParam`
        # @param AacParam: AAC 录制参数。
        # @type AacParam: :class:`Tencentcloud::Live.v20180801.models.RecordParam`
        # @param IsDelayLive: 0：普通直播，
        # 1：慢直播。
        # @type IsDelayLive: Integer
        # @param HlsSpecialParam: HLS 录制定制参数。
        # @type HlsSpecialParam: :class:`Tencentcloud::Live.v20180801.models.HlsSpecialParam`
        # @param Mp3Param: MP3 录制参数。
        # @type Mp3Param: :class:`Tencentcloud::Live.v20180801.models.RecordParam`
        # @param RemoveWatermark: 是否去除水印。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RemoveWatermark: Boolean
        # @param CosStore: 是否存储至cos
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosStore: Integer
        # @param FlvSpecialParam: FLV 录制定制参数。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FlvSpecialParam: :class:`Tencentcloud::Live.v20180801.models.FlvSpecialParam`

        attr_accessor :TemplateId, :TemplateName, :Description, :FlvParam, :HlsParam, :Mp4Param, :AacParam, :IsDelayLive, :HlsSpecialParam, :Mp3Param, :RemoveWatermark, :CosStore, :FlvSpecialParam

        def initialize(templateid=nil, templatename=nil, description=nil, flvparam=nil, hlsparam=nil, mp4param=nil, aacparam=nil, isdelaylive=nil, hlsspecialparam=nil, mp3param=nil, removewatermark=nil, cosstore=nil, flvspecialparam=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @Description = description
          @FlvParam = flvparam
          @HlsParam = hlsparam
          @Mp4Param = mp4param
          @AacParam = aacparam
          @IsDelayLive = isdelaylive
          @HlsSpecialParam = hlsspecialparam
          @Mp3Param = mp3param
          @RemoveWatermark = removewatermark
          @CosStore = cosstore
          @FlvSpecialParam = flvspecialparam
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @Description = params['Description']
          unless params['FlvParam'].nil?
            @FlvParam = RecordParam.new
            @FlvParam.deserialize(params['FlvParam'])
          end
          unless params['HlsParam'].nil?
            @HlsParam = RecordParam.new
            @HlsParam.deserialize(params['HlsParam'])
          end
          unless params['Mp4Param'].nil?
            @Mp4Param = RecordParam.new
            @Mp4Param.deserialize(params['Mp4Param'])
          end
          unless params['AacParam'].nil?
            @AacParam = RecordParam.new
            @AacParam.deserialize(params['AacParam'])
          end
          @IsDelayLive = params['IsDelayLive']
          unless params['HlsSpecialParam'].nil?
            @HlsSpecialParam = HlsSpecialParam.new
            @HlsSpecialParam.deserialize(params['HlsSpecialParam'])
          end
          unless params['Mp3Param'].nil?
            @Mp3Param = RecordParam.new
            @Mp3Param.deserialize(params['Mp3Param'])
          end
          @RemoveWatermark = params['RemoveWatermark']
          @CosStore = params['CosStore']
          unless params['FlvSpecialParam'].nil?
            @FlvSpecialParam = FlvSpecialParam.new
            @FlvSpecialParam.deserialize(params['FlvSpecialParam'])
          end
        end
      end

      # 直播域名Referer黑白名单配置
      class RefererAuthConfig < TencentCloud::Common::AbstractModel
        # @param DomainName: 域名。
        # @type DomainName: String
        # @param Enable: 是否启用，0：关闭，1：启用。
        # @type Enable: Integer
        # @param Type: 名单类型，0：黑名单，1：白名单。
        # @type Type: Integer
        # @param AllowEmpty: 是否允许空Referer，0：不允许，1：允许。
        # @type AllowEmpty: Integer
        # @param Rules: 名单列表，以分号(;)分隔。
        # @type Rules: String

        attr_accessor :DomainName, :Enable, :Type, :AllowEmpty, :Rules

        def initialize(domainname=nil, enable=nil, type=nil, allowempty=nil, rules=nil)
          @DomainName = domainname
          @Enable = enable
          @Type = type
          @AllowEmpty = allowempty
          @Rules = rules
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @Enable = params['Enable']
          @Type = params['Type']
          @AllowEmpty = params['AllowEmpty']
          @Rules = params['Rules']
        end
      end

      # ReleaseCaster请求参数结构体
      class ReleaseCasterRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer

        attr_accessor :CasterId

        def initialize(casterid=nil)
          @CasterId = casterid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
        end
      end

      # ReleaseCaster返回参数结构体
      class ReleaseCasterResponse < TencentCloud::Common::AbstractModel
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

      # RemuxStatisticsDataInfo
      class RemuxStatisticsDataInfo < TencentCloud::Common::AbstractModel
        # @param Remux: <p>转封装用量</p>
        # @type Remux: Integer
        # @param Time: <p>时间</p>
        # @type Time: String
        # @param ChannelId: <p>频道Id</p>
        # @type ChannelId: String

        attr_accessor :Remux, :Time, :ChannelId

        def initialize(remux=nil, time=nil, channelid=nil)
          @Remux = remux
          @Time = time
          @ChannelId = channelid
        end

        def deserialize(params)
          @Remux = params['Remux']
          @Time = params['Time']
          @ChannelId = params['ChannelId']
        end
      end

      # RestartLivePullStreamTask请求参数结构体
      class RestartLivePullStreamTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务 Id。
        # @type TaskId: String
        # @param Operator: 操作人备注名称。
        # @type Operator: String

        attr_accessor :TaskId, :Operator

        def initialize(taskid=nil, operator=nil)
          @TaskId = taskid
          @Operator = operator
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Operator = params['Operator']
        end
      end

      # RestartLivePullStreamTask返回参数结构体
      class RestartLivePullStreamTaskResponse < TencentCloud::Common::AbstractModel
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

      # ResumeDelayLiveStream请求参数结构体
      class ResumeDelayLiveStreamRequest < TencentCloud::Common::AbstractModel
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为live。
        # @type AppName: String
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param StreamName: 流名称。
        # @type StreamName: String

        attr_accessor :AppName, :DomainName, :StreamName

        def initialize(appname=nil, domainname=nil, streamname=nil)
          @AppName = appname
          @DomainName = domainname
          @StreamName = streamname
        end

        def deserialize(params)
          @AppName = params['AppName']
          @DomainName = params['DomainName']
          @StreamName = params['StreamName']
        end
      end

      # ResumeDelayLiveStream返回参数结构体
      class ResumeDelayLiveStreamResponse < TencentCloud::Common::AbstractModel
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

      # ResumeLiveStream请求参数结构体
      class ResumeLiveStreamRequest < TencentCloud::Common::AbstractModel
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # @type AppName: String
        # @param DomainName: 您的推流域名。
        # @type DomainName: String
        # @param StreamName: 流名称。
        # @type StreamName: String

        attr_accessor :AppName, :DomainName, :StreamName

        def initialize(appname=nil, domainname=nil, streamname=nil)
          @AppName = appname
          @DomainName = domainname
          @StreamName = streamname
        end

        def deserialize(params)
          @AppName = params['AppName']
          @DomainName = params['DomainName']
          @StreamName = params['StreamName']
        end
      end

      # ResumeLiveStream返回参数结构体
      class ResumeLiveStreamResponse < TencentCloud::Common::AbstractModel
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

      # 规则信息。
      class RuleInfo < TencentCloud::Common::AbstractModel
        # @param CreateTime: 规则创建时间。
        # 注：此字段为北京时间（UTC+8时区）。
        # @type CreateTime: String
        # @param UpdateTime: 规则更新时间。
        # 注：此字段为北京时间（UTC+8时区）。
        # @type UpdateTime: String
        # @param TemplateId: 模板 ID。
        # @type TemplateId: Integer
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param AppName: 推流路径。
        # @type AppName: String
        # @param StreamName: 流名称。
        # @type StreamName: String

        attr_accessor :CreateTime, :UpdateTime, :TemplateId, :DomainName, :AppName, :StreamName

        def initialize(createtime=nil, updatetime=nil, templateid=nil, domainname=nil, appname=nil, streamname=nil)
          @CreateTime = createtime
          @UpdateTime = updatetime
          @TemplateId = templateid
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
        end

        def deserialize(params)
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @TemplateId = params['TemplateId']
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
        end
      end

      # 场景化视频结果文件上传COS时，需传入的信息。 需创建并授权LVB_QCSRole角色。
      class SceneStoreCosParam < TencentCloud::Common::AbstractModel
        # @param CosBucketName: <p>Cos桶名称。</p>
        # @type CosBucketName: String
        # @param CosBucketRegion: <p>Cos桶地域。</p>
        # @type CosBucketRegion: String
        # @param CosBucketPath: <p>存储路径。</p>
        # @type CosBucketPath: String

        attr_accessor :CosBucketName, :CosBucketRegion, :CosBucketPath

        def initialize(cosbucketname=nil, cosbucketregion=nil, cosbucketpath=nil)
          @CosBucketName = cosbucketname
          @CosBucketRegion = cosbucketregion
          @CosBucketPath = cosbucketpath
        end

        def deserialize(params)
          @CosBucketName = params['CosBucketName']
          @CosBucketRegion = params['CosBucketRegion']
          @CosBucketPath = params['CosBucketPath']
        end
      end

      # 用于场景化创作视频时用到的扩展参数信息。
      class SceneVideoExtraParam < TencentCloud::Common::AbstractModel
        # @param Resolution: <p>指定输出分辨率。选项:720P, 1080P, 2K, 4K。</p>
        # @type Resolution: String
        # @param AspectRatio: <p>指定输出视频的宽高比，示例：16:9。</p>
        # @type AspectRatio: String
        # @param OffPeak: <p>错峰模型，仅支持的模型可使用。</p>
        # @type OffPeak: Boolean
        # @param LogoAdd: <p>自动添加水印，默认左上角添加 &quot;AI生成&quot; 标识。</p>
        # @type LogoAdd: Boolean
        # @param EnableAudio: <p>使用音画同出。</p>
        # @type EnableAudio: Boolean
        # @param EnableBgm: <p>生成背景音乐。</p>
        # @type EnableBgm: Boolean
        # @param EnablePromptEnhance: <p>对输入的Prompt进行优化。</p>
        # @type EnablePromptEnhance: Boolean
        # @param CallbackUrl: <p>回调URL。</p>
        # @type CallbackUrl: String

        attr_accessor :Resolution, :AspectRatio, :OffPeak, :LogoAdd, :EnableAudio, :EnableBgm, :EnablePromptEnhance, :CallbackUrl

        def initialize(resolution=nil, aspectratio=nil, offpeak=nil, logoadd=nil, enableaudio=nil, enablebgm=nil, enablepromptenhance=nil, callbackurl=nil)
          @Resolution = resolution
          @AspectRatio = aspectratio
          @OffPeak = offpeak
          @LogoAdd = logoadd
          @EnableAudio = enableaudio
          @EnableBgm = enablebgm
          @EnablePromptEnhance = enablepromptenhance
          @CallbackUrl = callbackurl
        end

        def deserialize(params)
          @Resolution = params['Resolution']
          @AspectRatio = params['AspectRatio']
          @OffPeak = params['OffPeak']
          @LogoAdd = params['LogoAdd']
          @EnableAudio = params['EnableAudio']
          @EnableBgm = params['EnableBgm']
          @EnablePromptEnhance = params['EnablePromptEnhance']
          @CallbackUrl = params['CallbackUrl']
        end
      end

      # 场景化视频输出信息。
      class SceneVideoOutputInfo < TencentCloud::Common::AbstractModel
        # @param Info: <p>输出信息。</p>
        # @type Info: String
        # @param Type: <p>输出类型。</p>
        # @type Type: String

        attr_accessor :Info, :Type

        def initialize(info=nil, type=nil)
          @Info = info
          @Type = type
        end

        def deserialize(params)
          @Info = params['Info']
          @Type = params['Type']
        end
      end

      # 用于场景化生视频创作的参考图片信息。
      class SceneVideoReferenceImageInfo < TencentCloud::Common::AbstractModel
        # @param ImageUrl: <p>输入的参考图Url，需外网可访问。</p>
        # @type ImageUrl: String
        # @param Text: <p>针对该参考图的Prompt描述，仅部分模型是支持。</p>
        # @type Text: String
        # @param ReferenceType: <p>参考类型。</p>
        # @type ReferenceType: String

        attr_accessor :ImageUrl, :Text, :ReferenceType

        def initialize(imageurl=nil, text=nil, referencetype=nil)
          @ImageUrl = imageurl
          @Text = text
          @ReferenceType = referencetype
        end

        def deserialize(params)
          @ImageUrl = params['ImageUrl']
          @Text = params['Text']
          @ReferenceType = params['ReferenceType']
        end
      end

      # 用于场景化视频生成的参考视频素材。
      class SceneVideoReferenceVideoInfo < TencentCloud::Common::AbstractModel
        # @param VideoUrl: <p>参考视频Url，需外网可访问。</p>
        # @type VideoUrl: String

        attr_accessor :VideoUrl

        def initialize(videourl=nil)
          @VideoUrl = videourl
        end

        def deserialize(params)
          @VideoUrl = params['VideoUrl']
        end
      end

      # 截图任务
      class ScreenshotTask < TencentCloud::Common::AbstractModel
        # @param TaskId: 截图任务ID。
        # @type TaskId: String
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param AppName: 推流路径。
        # @type AppName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param StartTime: 任务开始时间，Unix时间戳。
        # @type StartTime: Integer
        # @param EndTime: 任务结束时间，Unix时间戳。
        # @type EndTime: Integer
        # @param TemplateId: 截图模板ID。
        # @type TemplateId: Integer
        # @param Stopped: 调用 StopScreenshotTask 停止任务时间，Unix时间戳。值为0表示未曾调用接口停止任务。
        # @type Stopped: Integer

        attr_accessor :TaskId, :DomainName, :AppName, :StreamName, :StartTime, :EndTime, :TemplateId, :Stopped

        def initialize(taskid=nil, domainname=nil, appname=nil, streamname=nil, starttime=nil, endtime=nil, templateid=nil, stopped=nil)
          @TaskId = taskid
          @DomainName = domainname
          @AppName = appname
          @StreamName = streamname
          @StartTime = starttime
          @EndTime = endtime
          @TemplateId = templateid
          @Stopped = stopped
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @DomainName = params['DomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @TemplateId = params['TemplateId']
          @Stopped = params['Stopped']
        end
      end

      # SendAvatarRealtimeCommand请求参数结构体
      class SendAvatarRealtimeCommandRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是实时会话直播流ID</p>
        # @type ChannelId: String
        # @param ImageUrl: <p>切换形象时的形象图</p>
        # @type ImageUrl: String
        # @param Command: <p>实时会话切换形象命令</p><p>枚举值：</p><ul><li>switch_avatar： 切换形象</li><li>baseline_reset： 复位</li></ul>
        # @type Command: String
        # @param SwitchOnReady: <p>是否形象准备好就切</p><p>枚举值：</p><ul><li>false： 转场视频播完再切</li><li>true： 形象准备就绪就切</li></ul><p>默认值：false</p>
        # @type SwitchOnReady: String
        # @param SwitchVideos: <p>转场视频</p><p>最大支持十个转场视频</p>
        # @type SwitchVideos: Array

        attr_accessor :ChannelId, :ImageUrl, :Command, :SwitchOnReady, :SwitchVideos

        def initialize(channelid=nil, imageurl=nil, command=nil, switchonready=nil, switchvideos=nil)
          @ChannelId = channelid
          @ImageUrl = imageurl
          @Command = command
          @SwitchOnReady = switchonready
          @SwitchVideos = switchvideos
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @ImageUrl = params['ImageUrl']
          @Command = params['Command']
          @SwitchOnReady = params['SwitchOnReady']
          @SwitchVideos = params['SwitchVideos']
        end
      end

      # SendAvatarRealtimeCommand返回参数结构体
      class SendAvatarRealtimeCommandResponse < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param LiveId: <p>实时编辑会话ID</p>
        # @type LiveId: String
        # @param OperationId: <p>操作ID</p>
        # @type OperationId: String
        # @param Command: <p>命令类型</p>
        # @type Command: String
        # @param Status: <p>切换状态</p><p>枚举值：</p><ul><li>pending： 已受理</li><li>preparing： 准备中</li><li>running： 运行中</li><li>success： 成功</li><li>failed： 失败</li><li>timeout： 超时</li><li>not_found： 没找到频道</li></ul>
        # @type Status: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ChannelId, :LiveId, :OperationId, :Command, :Status, :RequestId

        def initialize(channelid=nil, liveid=nil, operationid=nil, command=nil, status=nil, requestid=nil)
          @ChannelId = channelid
          @LiveId = liveid
          @OperationId = operationid
          @Command = command
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @LiveId = params['LiveId']
          @OperationId = params['OperationId']
          @Command = params['Command']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # SendAvatarRealtimeText请求参数结构体
      class SendAvatarRealtimeTextRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是实时会话直播流ID</p>
        # @type ChannelId: String
        # @param Text: <p>如果EnableLLm为false，则数字人会口播该文本；如果EnableLLm为true，则数字人会根据文本内容进行回复</p>
        # @type Text: String
        # @param AudioUrl: <p>语音链接，会直接驱动数字人说话；与Text只用有一个有值，如果二者都有值，AudioUrl优先</p>
        # @type AudioUrl: String
        # @param ActionText: <p>控制数字人的动作</p>
        # @type ActionText: String
        # @param Interrupt: <p>是否打断前面的对话</p><p>枚举值：</p><ul><li>ture： 打断</li><li>false： 不打断</li></ul><p>默认值：false</p>
        # @type Interrupt: Boolean
        # @param Voice: <p>TTS 音色，必须传入 MiniMax 支持的VoiceId</p>
        # @type Voice: String
        # @param Speed: <p>语速</p>
        # @type Speed: String
        # @param EnableLLM: <p>是否使用大模型，如果不使用，则数字人会口播该文本；如果使用，则数字人会根据文本内容进行回复</p>
        # @type EnableLLM: Boolean

        attr_accessor :ChannelId, :Text, :AudioUrl, :ActionText, :Interrupt, :Voice, :Speed, :EnableLLM

        def initialize(channelid=nil, text=nil, audiourl=nil, actiontext=nil, interrupt=nil, voice=nil, speed=nil, enablellm=nil)
          @ChannelId = channelid
          @Text = text
          @AudioUrl = audiourl
          @ActionText = actiontext
          @Interrupt = interrupt
          @Voice = voice
          @Speed = speed
          @EnableLLM = enablellm
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @Text = params['Text']
          @AudioUrl = params['AudioUrl']
          @ActionText = params['ActionText']
          @Interrupt = params['Interrupt']
          @Voice = params['Voice']
          @Speed = params['Speed']
          @EnableLLM = params['EnableLLM']
        end
      end

      # SendAvatarRealtimeText返回参数结构体
      class SendAvatarRealtimeTextResponse < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param LiveId: <p>实时编辑会话ID</p>
        # @type LiveId: String
        # @param AudioUrl: <p>数字人口播的音频链接</p>
        # @type AudioUrl: String
        # @param DurationMs: <p>本次数字人口播时长</p><p>单位：ms</p>
        # @type DurationMs: Integer
        # @param Question: <p>选用大模型时的问题</p>
        # @type Question: String
        # @param Answer: <p>选用大模型时的答案</p>
        # @type Answer: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ChannelId, :LiveId, :AudioUrl, :DurationMs, :Question, :Answer, :RequestId

        def initialize(channelid=nil, liveid=nil, audiourl=nil, durationms=nil, question=nil, answer=nil, requestid=nil)
          @ChannelId = channelid
          @LiveId = liveid
          @AudioUrl = audiourl
          @DurationMs = durationms
          @Question = question
          @Answer = answer
          @RequestId = requestid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @LiveId = params['LiveId']
          @AudioUrl = params['AudioUrl']
          @DurationMs = params['DurationMs']
          @Question = params['Question']
          @Answer = params['Answer']
          @RequestId = params['RequestId']
        end
      end

      # SendLiveCloudEffect请求参数结构体
      class SendLiveCloudEffectRequest < TencentCloud::Common::AbstractModel
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # @type AppName: String
        # @param PushDomainName: 您的推流域名。
        # @type PushDomainName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param Id: 云端特效 ID。
        # @type Id: String
        # @param LoopTimes: 默认随系统配置，云端特效循环 少于5次。可自定义指定礼物循环次数，不超过100次。
        # @type LoopTimes: Integer
        # @param Operator: 操作人备注信息。
        # @type Operator: String
        # @param ZoomFactor: 缩小比例，默认0 不缩放。
        # 可选值：0-9， 值越大，越缩小。
        # @type ZoomFactor: Integer
        # @param XPosition: 指定云端特效渲染位置百分比。默认居中显示。
        # 原点为画面左上角，该参数指定特效渲染离原点的横向比例，可选值 0 - 100。
        # @type XPosition: String
        # @param YPosition: 指定云端特效渲染位置百分比。默认居中显示。
        # 原点为画面左上角，该参数指定特效渲染离原点的纵向比例，可选值 0 - 100。
        # @type YPosition: String

        attr_accessor :AppName, :PushDomainName, :StreamName, :Id, :LoopTimes, :Operator, :ZoomFactor, :XPosition, :YPosition

        def initialize(appname=nil, pushdomainname=nil, streamname=nil, id=nil, looptimes=nil, operator=nil, zoomfactor=nil, xposition=nil, yposition=nil)
          @AppName = appname
          @PushDomainName = pushdomainname
          @StreamName = streamname
          @Id = id
          @LoopTimes = looptimes
          @Operator = operator
          @ZoomFactor = zoomfactor
          @XPosition = xposition
          @YPosition = yposition
        end

        def deserialize(params)
          @AppName = params['AppName']
          @PushDomainName = params['PushDomainName']
          @StreamName = params['StreamName']
          @Id = params['Id']
          @LoopTimes = params['LoopTimes']
          @Operator = params['Operator']
          @ZoomFactor = params['ZoomFactor']
          @XPosition = params['XPosition']
          @YPosition = params['YPosition']
        end
      end

      # SendLiveCloudEffect返回参数结构体
      class SendLiveCloudEffectResponse < TencentCloud::Common::AbstractModel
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

      # SendTemporaryScriptToAvatarRoom请求参数结构体
      class SendTemporaryScriptToAvatarRoomRequest < TencentCloud::Common::AbstractModel
        # @param RoomId: 数字人直播间 ID。
        # @type RoomId: String
        # @param Content: 临时话术，最长不超过500字。
        # @type Content: String

        attr_accessor :RoomId, :Content

        def initialize(roomid=nil, content=nil)
          @RoomId = roomid
          @Content = content
        end

        def deserialize(params)
          @RoomId = params['RoomId']
          @Content = params['Content']
        end
      end

      # SendTemporaryScriptToAvatarRoom返回参数结构体
      class SendTemporaryScriptToAvatarRoomResponse < TencentCloud::Common::AbstractModel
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

      # 直播智能擦除模板。
      class SmartEraseTemplate < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板id。</p>
        # @type TemplateId: Integer
        # @param TemplateName: <p>模板名称。</p>
        # @type TemplateName: String
        # @param Description: <p>模板描述。</p>
        # @type Description: String
        # @param Type: <p>擦除类型，如&quot;illegal audio|illegal image|logo|privacy protection 。</p>
        # @type Type: String
        # @param AuditConfId: <p>关联的审核模板id, 表audio_conf 。</p><p>取值为DescribeAuditTemplates接口返回的AuditTemplates里面的TemplateId字段</p>
        # @type AuditConfId: Integer
        # @param ImageBizType: <p>天御图片审核策略BizType  Image 。</p><p>取值为DescribeAuditTemplates返回的SceneInfos下BizInfos里面的对应的StrategyType为&quot;Image&quot;的BizType值</p>
        # @type ImageBizType: String
        # @param AudioBizType: <p>天御音频审核策略BizType  ShortAudio 。</p><p>取值为DescribeAuditTemplates返回的SceneInfos下BizInfos里面的对应的StrategyType为&quot;ShortAudio&quot;的BizType值</p>
        # @type AudioBizType: String
        # @param AudioTextBizType: <p>天御音频文本审核策略BizType  ShortAudio 。</p><p>取值为DescribeAuditTemplates返回的SceneInfos下BizInfos里面的对应的StrategyType为&quot;Text&quot;的BizType值</p>
        # @type AudioTextBizType: String
        # @param CreateTime: <p>模板创建时间。</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>模板修改时间。</p>
        # @type UpdateTime: String
        # @param DisplayMode: <p>展示模式，取值 1:延时稳态展示; 3.实时动态展示。默认1 。</p>
        # @type DisplayMode: Integer
        # @param DisplayDelayTime: <p>字幕延迟展示时间,单位毫秒。默认10000。</p>
        # @type DisplayDelayTime: Integer
        # @param PrivacyProtection: <p>仅当擦除类型选择了违规音频，该项可见</p><p>枚举值：</p><ul><li>blur face： 人脸模糊</li><li>blur license plate： 车牌模糊</li></ul>
        # @type PrivacyProtection: String
        # @param AudioErasureMode: <p>仅当擦除类型选择了“隐私保护”后，该项可见</p><p>枚举值：</p><ul><li>0： 静音</li><li>1： 哔音</li></ul>
        # @type AudioErasureMode: Integer

        attr_accessor :TemplateId, :TemplateName, :Description, :Type, :AuditConfId, :ImageBizType, :AudioBizType, :AudioTextBizType, :CreateTime, :UpdateTime, :DisplayMode, :DisplayDelayTime, :PrivacyProtection, :AudioErasureMode

        def initialize(templateid=nil, templatename=nil, description=nil, type=nil, auditconfid=nil, imagebiztype=nil, audiobiztype=nil, audiotextbiztype=nil, createtime=nil, updatetime=nil, displaymode=nil, displaydelaytime=nil, privacyprotection=nil, audioerasuremode=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @Description = description
          @Type = type
          @AuditConfId = auditconfid
          @ImageBizType = imagebiztype
          @AudioBizType = audiobiztype
          @AudioTextBizType = audiotextbiztype
          @CreateTime = createtime
          @UpdateTime = updatetime
          @DisplayMode = displaymode
          @DisplayDelayTime = displaydelaytime
          @PrivacyProtection = privacyprotection
          @AudioErasureMode = audioerasuremode
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @Description = params['Description']
          @Type = params['Type']
          @AuditConfId = params['AuditConfId']
          @ImageBizType = params['ImageBizType']
          @AudioBizType = params['AudioBizType']
          @AudioTextBizType = params['AudioTextBizType']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @DisplayMode = params['DisplayMode']
          @DisplayDelayTime = params['DisplayDelayTime']
          @PrivacyProtection = params['PrivacyProtection']
          @AudioErasureMode = params['AudioErasureMode']
        end
      end

      # 截图模板信息。
      class SnapshotTemplateInfo < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 ID。</p>
        # @type TemplateId: Integer
        # @param TemplateName: <p>模板名称。</p>
        # @type TemplateName: String
        # @param SnapshotInterval: <p>截图时间间隔，5-300秒。</p>
        # @type SnapshotInterval: Integer
        # @param Width: <p>截图宽度，范围：0-3000。<br>0：原始宽度并适配原始比例。</p>
        # @type Width: Integer
        # @param Height: <p>截图高度，范围：0-2000。<br>0：原始高度并适配原始比例。</p>
        # @type Height: Integer
        # @param PornFlag: <p>是否开启鉴黄，0：不开启，1：开启。</p>
        # @type PornFlag: Integer
        # @param CosAppId: <p>Cos 应用 ID。</p>
        # @type CosAppId: Integer
        # @param CosBucket: <p>Cos Bucket名称。</p>
        # @type CosBucket: String
        # @param CosRegion: <p>Cos 地域。</p>
        # @type CosRegion: String
        # @param Description: <p>模板描述。</p>
        # @type Description: String
        # @param CosPrefix: <p>Cos Bucket文件夹前缀。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosPrefix: String
        # @param CosFileName: <p>Cos 文件名称。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosFileName: String
        # @param CosSecretId: <p>第三方存储时账号的SecretId</p>
        # @type CosSecretId: String
        # @param CosSecretKey: <p>第三方存储时，账号的SecretKey</p><p>当查询时，该值返回为<code>******</code></p>
        # @type CosSecretKey: String

        attr_accessor :TemplateId, :TemplateName, :SnapshotInterval, :Width, :Height, :PornFlag, :CosAppId, :CosBucket, :CosRegion, :Description, :CosPrefix, :CosFileName, :CosSecretId, :CosSecretKey

        def initialize(templateid=nil, templatename=nil, snapshotinterval=nil, width=nil, height=nil, pornflag=nil, cosappid=nil, cosbucket=nil, cosregion=nil, description=nil, cosprefix=nil, cosfilename=nil, cossecretid=nil, cossecretkey=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @SnapshotInterval = snapshotinterval
          @Width = width
          @Height = height
          @PornFlag = pornflag
          @CosAppId = cosappid
          @CosBucket = cosbucket
          @CosRegion = cosregion
          @Description = description
          @CosPrefix = cosprefix
          @CosFileName = cosfilename
          @CosSecretId = cossecretid
          @CosSecretKey = cossecretkey
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @SnapshotInterval = params['SnapshotInterval']
          @Width = params['Width']
          @Height = params['Height']
          @PornFlag = params['PornFlag']
          @CosAppId = params['CosAppId']
          @CosBucket = params['CosBucket']
          @CosRegion = params['CosRegion']
          @Description = params['Description']
          @CosPrefix = params['CosPrefix']
          @CosFileName = params['CosFileName']
          @CosSecretId = params['CosSecretId']
          @CosSecretKey = params['CosSecretKey']
        end
      end

      # StartLiveAvatarRoom请求参数结构体
      class StartLiveAvatarRoomRequest < TencentCloud::Common::AbstractModel
        # @param RoomId: <p>数字人直播间 ID。</p>
        # @type RoomId: String
        # @param Comment: <p>目标地址描述。</p>
        # @type Comment: String
        # @param ToUrl: <p>推流目标地址。</p>
        # @type ToUrl: String
        # @param Operator: <p>操作者。</p>
        # @type Operator: String
        # @param RoomType: <p>房间类型。AIGC：AIGC形象房间；PRESET：预设形象房间</p><p>枚举值：</p><ul><li>AIGC： AIGC形象房间</li><li>PRESET： 预设形象房间</li></ul>
        # @type RoomType: String
        # @param SessionProtocol: <p>交互模式下的协议，支持rtmp和trtc，默认是rtmp</p>
        # @type SessionProtocol: String
        # @param TrtcSdkAppId: <p>使用trtc协议时，在trtc的appid</p>
        # @type TrtcSdkAppId: String
        # @param TrtcUserSig: <p>进入房间时需要用UserSign来校验权限</p>
        # @type TrtcUserSig: String
        # @param TrtcRoomId: <p>要进入的房间</p>
        # @type TrtcRoomId: String

        attr_accessor :RoomId, :Comment, :ToUrl, :Operator, :RoomType, :SessionProtocol, :TrtcSdkAppId, :TrtcUserSig, :TrtcRoomId

        def initialize(roomid=nil, comment=nil, tourl=nil, operator=nil, roomtype=nil, sessionprotocol=nil, trtcsdkappid=nil, trtcusersig=nil, trtcroomid=nil)
          @RoomId = roomid
          @Comment = comment
          @ToUrl = tourl
          @Operator = operator
          @RoomType = roomtype
          @SessionProtocol = sessionprotocol
          @TrtcSdkAppId = trtcsdkappid
          @TrtcUserSig = trtcusersig
          @TrtcRoomId = trtcroomid
        end

        def deserialize(params)
          @RoomId = params['RoomId']
          @Comment = params['Comment']
          @ToUrl = params['ToUrl']
          @Operator = params['Operator']
          @RoomType = params['RoomType']
          @SessionProtocol = params['SessionProtocol']
          @TrtcSdkAppId = params['TrtcSdkAppId']
          @TrtcUserSig = params['TrtcUserSig']
          @TrtcRoomId = params['TrtcRoomId']
        end
      end

      # StartLiveAvatarRoom返回参数结构体
      class StartLiveAvatarRoomResponse < TencentCloud::Common::AbstractModel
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

      # StartLivePadStream请求参数结构体
      class StartLivePadStreamRequest < TencentCloud::Common::AbstractModel
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # @type AppName: String
        # @param PushDomainName: 您的推流域名。
        # @type PushDomainName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param Operator: 操作人备注信息。
        # @type Operator: String

        attr_accessor :AppName, :PushDomainName, :StreamName, :Operator

        def initialize(appname=nil, pushdomainname=nil, streamname=nil, operator=nil)
          @AppName = appname
          @PushDomainName = pushdomainname
          @StreamName = streamname
          @Operator = operator
        end

        def deserialize(params)
          @AppName = params['AppName']
          @PushDomainName = params['PushDomainName']
          @StreamName = params['StreamName']
          @Operator = params['Operator']
        end
      end

      # StartLivePadStream返回参数结构体
      class StartLivePadStreamResponse < TencentCloud::Common::AbstractModel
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

      # StartLiveStreamMonitor请求参数结构体
      class StartLiveStreamMonitorRequest < TencentCloud::Common::AbstractModel
        # @param MonitorId: 监播ID。
        # @type MonitorId: String
        # @param AudibleInputIndexList: 监播画面声音InputIndex,支持多个输入声音。
        # 取值范围 InputIndex必须已经存在。
        # 不填默认无声音输出。
        # @type AudibleInputIndexList: Array

        attr_accessor :MonitorId, :AudibleInputIndexList

        def initialize(monitorid=nil, audibleinputindexlist=nil)
          @MonitorId = monitorid
          @AudibleInputIndexList = audibleinputindexlist
        end

        def deserialize(params)
          @MonitorId = params['MonitorId']
          @AudibleInputIndexList = params['AudibleInputIndexList']
        end
      end

      # StartLiveStreamMonitor返回参数结构体
      class StartLiveStreamMonitorResponse < TencentCloud::Common::AbstractModel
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

      # StartLiveSubtitle请求参数结构体
      class StartLiveSubtitleRequest < TencentCloud::Common::AbstractModel
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # @type AppName: String
        # @param PushDomainName: 您的推流域名。
        # @type PushDomainName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param Operator: 操作人备注信息。
        # @type Operator: String

        attr_accessor :AppName, :PushDomainName, :StreamName, :Operator

        def initialize(appname=nil, pushdomainname=nil, streamname=nil, operator=nil)
          @AppName = appname
          @PushDomainName = pushdomainname
          @StreamName = streamname
          @Operator = operator
        end

        def deserialize(params)
          @AppName = params['AppName']
          @PushDomainName = params['PushDomainName']
          @StreamName = params['StreamName']
          @Operator = params['Operator']
        end
      end

      # StartLiveSubtitle返回参数结构体
      class StartLiveSubtitleResponse < TencentCloud::Common::AbstractModel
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

      # StopAvatarEditingLive请求参数结构体
      class StopAvatarEditingLiveRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是待编辑的直播流的源ID</p>
        # @type ChannelId: String

        attr_accessor :ChannelId

        def initialize(channelid=nil)
          @ChannelId = channelid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
        end
      end

      # StopAvatarEditingLive返回参数结构体
      class StopAvatarEditingLiveResponse < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param LiveId: <p>实时编辑会话ID</p>
        # @type LiveId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ChannelId, :LiveId, :RequestId

        def initialize(channelid=nil, liveid=nil, requestid=nil)
          @ChannelId = channelid
          @LiveId = liveid
          @RequestId = requestid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @LiveId = params['LiveId']
          @RequestId = params['RequestId']
        end
      end

      # StopAvatarRealtimeSession请求参数结构体
      class StopAvatarRealtimeSessionRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是待发起实时会话流的源ID</p>
        # @type ChannelId: String

        attr_accessor :ChannelId

        def initialize(channelid=nil)
          @ChannelId = channelid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
        end
      end

      # StopAvatarRealtimeSession返回参数结构体
      class StopAvatarRealtimeSessionResponse < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是待实时会话流的源ID</p>
        # @type ChannelId: String
        # @param LiveId: <p>实时会话ID</p>
        # @type LiveId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ChannelId, :LiveId, :RequestId

        def initialize(channelid=nil, liveid=nil, requestid=nil)
          @ChannelId = channelid
          @LiveId = liveid
          @RequestId = requestid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @LiveId = params['LiveId']
          @RequestId = params['RequestId']
        end
      end

      # StopCasterPgm请求参数结构体
      class StopCasterPgmRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer

        attr_accessor :CasterId

        def initialize(casterid=nil)
          @CasterId = casterid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
        end
      end

      # StopCasterPgm返回参数结构体
      class StopCasterPgmResponse < TencentCloud::Common::AbstractModel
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

      # StopCasterPvw请求参数结构体
      class StopCasterPvwRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: 导播台ID。
        # @type CasterId: Integer

        attr_accessor :CasterId

        def initialize(casterid=nil)
          @CasterId = casterid
        end

        def deserialize(params)
          @CasterId = params['CasterId']
        end
      end

      # StopCasterPvw返回参数结构体
      class StopCasterPvwResponse < TencentCloud::Common::AbstractModel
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

      # StopLiveAvatarRoom请求参数结构体
      class StopLiveAvatarRoomRequest < TencentCloud::Common::AbstractModel
        # @param RoomId: 数字人直播间 ID。
        # @type RoomId: String
        # @param Operator: 操作者。
        # @type Operator: String

        attr_accessor :RoomId, :Operator

        def initialize(roomid=nil, operator=nil)
          @RoomId = roomid
          @Operator = operator
        end

        def deserialize(params)
          @RoomId = params['RoomId']
          @Operator = params['Operator']
        end
      end

      # StopLiveAvatarRoom返回参数结构体
      class StopLiveAvatarRoomResponse < TencentCloud::Common::AbstractModel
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

      # StopLivePadStream请求参数结构体
      class StopLivePadStreamRequest < TencentCloud::Common::AbstractModel
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # @type AppName: String
        # @param PushDomainName: 您的推流域名。
        # @type PushDomainName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param Operator: 操作人备注信息。
        # @type Operator: String

        attr_accessor :AppName, :PushDomainName, :StreamName, :Operator

        def initialize(appname=nil, pushdomainname=nil, streamname=nil, operator=nil)
          @AppName = appname
          @PushDomainName = pushdomainname
          @StreamName = streamname
          @Operator = operator
        end

        def deserialize(params)
          @AppName = params['AppName']
          @PushDomainName = params['PushDomainName']
          @StreamName = params['StreamName']
          @Operator = params['Operator']
        end
      end

      # StopLivePadStream返回参数结构体
      class StopLivePadStreamResponse < TencentCloud::Common::AbstractModel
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

      # StopLiveRecord请求参数结构体
      class StopLiveRecordRequest < TencentCloud::Common::AbstractModel
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param TaskId: 任务ID，由CreateLiveRecord接口返回。
        # @type TaskId: Integer

        attr_accessor :StreamName, :TaskId

        def initialize(streamname=nil, taskid=nil)
          @StreamName = streamname
          @TaskId = taskid
        end

        def deserialize(params)
          @StreamName = params['StreamName']
          @TaskId = params['TaskId']
        end
      end

      # StopLiveRecord返回参数结构体
      class StopLiveRecordResponse < TencentCloud::Common::AbstractModel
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

      # StopLiveStreamMonitor请求参数结构体
      class StopLiveStreamMonitorRequest < TencentCloud::Common::AbstractModel
        # @param MonitorId: 监播ID
        # @type MonitorId: String

        attr_accessor :MonitorId

        def initialize(monitorid=nil)
          @MonitorId = monitorid
        end

        def deserialize(params)
          @MonitorId = params['MonitorId']
        end
      end

      # StopLiveStreamMonitor返回参数结构体
      class StopLiveStreamMonitorResponse < TencentCloud::Common::AbstractModel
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

      # StopLiveSubtitle请求参数结构体
      class StopLiveSubtitleRequest < TencentCloud::Common::AbstractModel
        # @param AppName: 推流路径，与推流和播放地址中的AppName保持一致，默认为 live。
        # @type AppName: String
        # @param PushDomainName: 您的推流域名。
        # @type PushDomainName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param Operator: 操作人备注信息。
        # @type Operator: String

        attr_accessor :AppName, :PushDomainName, :StreamName, :Operator

        def initialize(appname=nil, pushdomainname=nil, streamname=nil, operator=nil)
          @AppName = appname
          @PushDomainName = pushdomainname
          @StreamName = streamname
          @Operator = operator
        end

        def deserialize(params)
          @AppName = params['AppName']
          @PushDomainName = params['PushDomainName']
          @StreamName = params['StreamName']
          @Operator = params['Operator']
        end
      end

      # StopLiveSubtitle返回参数结构体
      class StopLiveSubtitleResponse < TencentCloud::Common::AbstractModel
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

      # StopRecordTask请求参数结构体
      class StopRecordTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 录制任务ID。
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # StopRecordTask返回参数结构体
      class StopRecordTaskResponse < TencentCloud::Common::AbstractModel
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

      # StopScreenshotTask请求参数结构体
      class StopScreenshotTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 截图任务ID。
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # StopScreenshotTask返回参数结构体
      class StopScreenshotTaskResponse < TencentCloud::Common::AbstractModel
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

      # 推断流事件信息。
      class StreamEventInfo < TencentCloud::Common::AbstractModel
        # @param AppName: 应用名称。
        # @type AppName: String
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param StreamStartTime: 推流开始时间。
        # UTC 格式时间，例如：2019-01-07T12:00:00Z。
        # @type StreamStartTime: String
        # @param StreamEndTime: 推流结束时间。
        # UTC 格式时间，例如：2019-01-07T15:00:00Z。
        # @type StreamEndTime: String
        # @param StopReason: 停止原因。
        # @type StopReason: String
        # @param Duration: 推流持续时长，单位：秒。
        # @type Duration: Integer
        # @param ClientIp: 主播 IP。
        # 当客户端为内网推流时，展示为: - 。
        # @type ClientIp: String
        # @param Resolution: 分辨率。
        # @type Resolution: String

        attr_accessor :AppName, :DomainName, :StreamName, :StreamStartTime, :StreamEndTime, :StopReason, :Duration, :ClientIp, :Resolution

        def initialize(appname=nil, domainname=nil, streamname=nil, streamstarttime=nil, streamendtime=nil, stopreason=nil, duration=nil, clientip=nil, resolution=nil)
          @AppName = appname
          @DomainName = domainname
          @StreamName = streamname
          @StreamStartTime = streamstarttime
          @StreamEndTime = streamendtime
          @StopReason = stopreason
          @Duration = duration
          @ClientIp = clientip
          @Resolution = resolution
        end

        def deserialize(params)
          @AppName = params['AppName']
          @DomainName = params['DomainName']
          @StreamName = params['StreamName']
          @StreamStartTime = params['StreamStartTime']
          @StreamEndTime = params['StreamEndTime']
          @StopReason = params['StopReason']
          @Duration = params['Duration']
          @ClientIp = params['ClientIp']
          @Resolution = params['Resolution']
        end
      end

      # 流名称列表。
      class StreamName < TencentCloud::Common::AbstractModel
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param AppName: 应用名称。
        # @type AppName: String
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param StreamStartTime: 推流开始时间。
        # UTC格式时间，例如：2019-01-07T12:00:00Z。
        # @type StreamStartTime: String
        # @param StreamEndTime: 推流结束时间。
        # UTC格式时间，例如：2019-01-07T15:00:00Z。
        # @type StreamEndTime: String
        # @param StopReason: 停止原因。
        # @type StopReason: String
        # @param Duration: 推流持续时长，单位：秒。
        # @type Duration: Integer
        # @param ClientIp: 主播 IP。
        # @type ClientIp: String
        # @param Resolution: 分辨率。
        # @type Resolution: String

        attr_accessor :StreamName, :AppName, :DomainName, :StreamStartTime, :StreamEndTime, :StopReason, :Duration, :ClientIp, :Resolution

        def initialize(streamname=nil, appname=nil, domainname=nil, streamstarttime=nil, streamendtime=nil, stopreason=nil, duration=nil, clientip=nil, resolution=nil)
          @StreamName = streamname
          @AppName = appname
          @DomainName = domainname
          @StreamStartTime = streamstarttime
          @StreamEndTime = streamendtime
          @StopReason = stopreason
          @Duration = duration
          @ClientIp = clientip
          @Resolution = resolution
        end

        def deserialize(params)
          @StreamName = params['StreamName']
          @AppName = params['AppName']
          @DomainName = params['DomainName']
          @StreamStartTime = params['StreamStartTime']
          @StreamEndTime = params['StreamEndTime']
          @StopReason = params['StopReason']
          @Duration = params['Duration']
          @ClientIp = params['ClientIp']
          @Resolution = params['Resolution']
        end
      end

      # 查询当前正在推流的信息
      class StreamOnlineInfo < TencentCloud::Common::AbstractModel
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param PublishTimeList: 推流时间列表
        # @type PublishTimeList: Array
        # @param AppName: 应用名称。
        # @type AppName: String
        # @param DomainName: 推流域名。
        # @type DomainName: String
        # @param PushToDelay: 流是否推送到延播。
        # 0 - 无延播，
        # 1 - 有延播。
        # @type PushToDelay: Integer

        attr_accessor :StreamName, :PublishTimeList, :AppName, :DomainName, :PushToDelay

        def initialize(streamname=nil, publishtimelist=nil, appname=nil, domainname=nil, pushtodelay=nil)
          @StreamName = streamname
          @PublishTimeList = publishtimelist
          @AppName = appname
          @DomainName = domainname
          @PushToDelay = pushtodelay
        end

        def deserialize(params)
          @StreamName = params['StreamName']
          unless params['PublishTimeList'].nil?
            @PublishTimeList = []
            params['PublishTimeList'].each do |i|
              publishtime_tmp = PublishTime.new
              publishtime_tmp.deserialize(i)
              @PublishTimeList << publishtime_tmp
            end
          end
          @AppName = params['AppName']
          @DomainName = params['DomainName']
          @PushToDelay = params['PushToDelay']
        end
      end

      # 字幕模板。
      class SubtitleTemplate < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板 ID 。 CreateSubtitleTemplate 时，此参数不传。<br>ModifySubtitleTemplate 时，此参数必传。</p>
        # @type TemplateId: Integer
        # @param TemplateName: <p>模板名称。 CreateSubtitleTemplate 必填。前缀必须为subtitle ，名称总长度为9-38字节。</p>
        # @type TemplateName: String
        # @param Description: <p>字幕描述信息。</p>
        # @type Description: String
        # @param Font: <p>字体。</p>
        # @type Font: String
        # @param FontColor: <p>字体颜色。</p>
        # @type FontColor: String
        # @param DisplayBackgroundBox: <p>是否展示背景框。0：不展示；3：展示。</p>
        # @type DisplayBackgroundBox: Integer
        # @param XPositionPercent: <p>水平距离。</p>
        # @type XPositionPercent: Integer
        # @param YPositionPercent: <p>垂直距离。</p>
        # @type YPositionPercent: Integer
        # @param MaxLines: <p>最大显示行数。</p>
        # @type MaxLines: Integer
        # @param MaxWordsPerLine: <p>每行最大字数。</p>
        # @type MaxWordsPerLine: Integer
        # @param PreviewContent: <p>预览内容。</p>
        # @type PreviewContent: String
        # @param PreviewWindowWidth: <p>预览窗口宽。</p>
        # @type PreviewWindowWidth: Integer
        # @param PreviewWindowHeight: <p>预览窗口高。</p>
        # @type PreviewWindowHeight: Integer
        # @param BackgroundBoxColor: <p>背景框颜色。</p>
        # @type BackgroundBoxColor: Integer
        # @param BackgroundBoxAlpha: <p>背景框不透明度：0表示完全透明，100表示完全不透明。</p>
        # @type BackgroundBoxAlpha: Integer
        # @param SourceLanguage: <p>音视频源的语言类型。<br>zh（中文）、en（英语）、ja（日语）、ko（韩语）。</p>
        # @type SourceLanguage: String
        # @param TargetLanguage: <p>目标语言。</p>
        # @type TargetLanguage: Array
        # @param Type: <p>int</p><p>默认值：0</p><p>模式：0.字幕、1.字幕+同声传译。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer
        # @param TranslateSubtitleFont: <p>翻译字幕字体。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TranslateSubtitleFont: String
        # @param TranslateSubtitleFontColor: <p>翻译字体的颜色。</p>
        # @type TranslateSubtitleFontColor: Integer
        # @param DisplayMode: <p>字幕展示效果。1:延时稳态展示; 2.实时动态展示。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DisplayMode: Integer
        # @param DelayTimeMS: <p>字幕延迟展示时间,单位毫秒,只当display_mode为1时生效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DelayTimeMS: Integer
        # @param HotWordsConfID: <p>热词 ID 。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HotWordsConfID: Integer
        # @param TermBaseConfID: <p>术语库id。</p>
        # @type TermBaseConfID: Integer
        # @param BackgroundType: <p>字幕背景类型, 1:预置样式, 2:自定义上传。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BackgroundType: Integer
        # @param TextBoxWidthPercent: <p>文本框的宽度占视频总宽度的百分比，范围是0-100。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TextBoxWidthPercent: Integer
        # @param BackgroudPicURL: <p>背景图片的url，图片上传到cos后的地址。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BackgroudPicURL: String
        # @param BackgroundPicXPositionPercent: <p>背景图片距 字幕内容最左侧的距离 占视频总宽度的百分比 范围是-10000-10000。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BackgroundPicXPositionPercent: Integer
        # @param BackgroundPicYPositionPercent: <p>背景图片距 字幕内容最左上角的距离 占视频总高度的百分比 范围是-10000-10000。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BackgroundPicYPositionPercent: Integer
        # @param BackgroundPicWidthPercent: <p>背景图片的宽度占字幕总宽度的百分比，范围是0-10000。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BackgroundPicWidthPercent: Integer
        # @param BackgroundPicHeightPercent: <p>背景图片的高度占字幕总高度的百分比，范围是0-10000。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BackgroundPicHeightPercent: Integer
        # @param TextBoxXPositionPercent: <p>文本框与左侧的距离占视频总宽度的百分比，范围是0-10000</p>
        # @type TextBoxXPositionPercent: Integer
        # @param TextBoxYPositionPercent: <p>文本框与底部的距离占视频总高度的百分比，范围是0-10000</p>
        # @type TextBoxYPositionPercent: Integer
        # @param AudioTranslationVoiceType: <p>实时声译音色id,具体值需要参考腾讯云语音合成(TTS)服务支持的音色id列表。1代表同声的音色。</p>
        # @type AudioTranslationVoiceType: Integer
        # @param AuditConfId: <p>绑定的审核模板id</p><p>默认值：0</p><p>默认为0，代表没有绑定审核模板</p>
        # @type AuditConfId: Integer
        # @param AudioTextBizType: <p>绑定的审核模板的biztype</p>
        # @type AudioTextBizType: String
        # @param Mode: <p>字幕模式</p><p>枚举值：</p><ul><li>hardsub： 压制字幕（硬字幕，默认）</li><li>softsub： 外挂字幕（HLS + WebVTT)</li></ul><p>默认值：hardsub</p>
        # @type Mode: String
        # @param SubtitleLangType: <p>单语或双语选项</p><p>枚举值：</p><ul><li>mono： 单语字幕</li><li>dual： 双语字幕</li></ul><p>默认值：mono</p>
        # @type SubtitleLangType: String

        attr_accessor :TemplateId, :TemplateName, :Description, :Font, :FontColor, :DisplayBackgroundBox, :XPositionPercent, :YPositionPercent, :MaxLines, :MaxWordsPerLine, :PreviewContent, :PreviewWindowWidth, :PreviewWindowHeight, :BackgroundBoxColor, :BackgroundBoxAlpha, :SourceLanguage, :TargetLanguage, :Type, :TranslateSubtitleFont, :TranslateSubtitleFontColor, :DisplayMode, :DelayTimeMS, :HotWordsConfID, :TermBaseConfID, :BackgroundType, :TextBoxWidthPercent, :BackgroudPicURL, :BackgroundPicXPositionPercent, :BackgroundPicYPositionPercent, :BackgroundPicWidthPercent, :BackgroundPicHeightPercent, :TextBoxXPositionPercent, :TextBoxYPositionPercent, :AudioTranslationVoiceType, :AuditConfId, :AudioTextBizType, :Mode, :SubtitleLangType

        def initialize(templateid=nil, templatename=nil, description=nil, font=nil, fontcolor=nil, displaybackgroundbox=nil, xpositionpercent=nil, ypositionpercent=nil, maxlines=nil, maxwordsperline=nil, previewcontent=nil, previewwindowwidth=nil, previewwindowheight=nil, backgroundboxcolor=nil, backgroundboxalpha=nil, sourcelanguage=nil, targetlanguage=nil, type=nil, translatesubtitlefont=nil, translatesubtitlefontcolor=nil, displaymode=nil, delaytimems=nil, hotwordsconfid=nil, termbaseconfid=nil, backgroundtype=nil, textboxwidthpercent=nil, backgroudpicurl=nil, backgroundpicxpositionpercent=nil, backgroundpicypositionpercent=nil, backgroundpicwidthpercent=nil, backgroundpicheightpercent=nil, textboxxpositionpercent=nil, textboxypositionpercent=nil, audiotranslationvoicetype=nil, auditconfid=nil, audiotextbiztype=nil, mode=nil, subtitlelangtype=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @Description = description
          @Font = font
          @FontColor = fontcolor
          @DisplayBackgroundBox = displaybackgroundbox
          @XPositionPercent = xpositionpercent
          @YPositionPercent = ypositionpercent
          @MaxLines = maxlines
          @MaxWordsPerLine = maxwordsperline
          @PreviewContent = previewcontent
          @PreviewWindowWidth = previewwindowwidth
          @PreviewWindowHeight = previewwindowheight
          @BackgroundBoxColor = backgroundboxcolor
          @BackgroundBoxAlpha = backgroundboxalpha
          @SourceLanguage = sourcelanguage
          @TargetLanguage = targetlanguage
          @Type = type
          @TranslateSubtitleFont = translatesubtitlefont
          @TranslateSubtitleFontColor = translatesubtitlefontcolor
          @DisplayMode = displaymode
          @DelayTimeMS = delaytimems
          @HotWordsConfID = hotwordsconfid
          @TermBaseConfID = termbaseconfid
          @BackgroundType = backgroundtype
          @TextBoxWidthPercent = textboxwidthpercent
          @BackgroudPicURL = backgroudpicurl
          @BackgroundPicXPositionPercent = backgroundpicxpositionpercent
          @BackgroundPicYPositionPercent = backgroundpicypositionpercent
          @BackgroundPicWidthPercent = backgroundpicwidthpercent
          @BackgroundPicHeightPercent = backgroundpicheightpercent
          @TextBoxXPositionPercent = textboxxpositionpercent
          @TextBoxYPositionPercent = textboxypositionpercent
          @AudioTranslationVoiceType = audiotranslationvoicetype
          @AuditConfId = auditconfid
          @AudioTextBizType = audiotextbiztype
          @Mode = mode
          @SubtitleLangType = subtitlelangtype
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @Description = params['Description']
          @Font = params['Font']
          @FontColor = params['FontColor']
          @DisplayBackgroundBox = params['DisplayBackgroundBox']
          @XPositionPercent = params['XPositionPercent']
          @YPositionPercent = params['YPositionPercent']
          @MaxLines = params['MaxLines']
          @MaxWordsPerLine = params['MaxWordsPerLine']
          @PreviewContent = params['PreviewContent']
          @PreviewWindowWidth = params['PreviewWindowWidth']
          @PreviewWindowHeight = params['PreviewWindowHeight']
          @BackgroundBoxColor = params['BackgroundBoxColor']
          @BackgroundBoxAlpha = params['BackgroundBoxAlpha']
          @SourceLanguage = params['SourceLanguage']
          @TargetLanguage = params['TargetLanguage']
          @Type = params['Type']
          @TranslateSubtitleFont = params['TranslateSubtitleFont']
          @TranslateSubtitleFontColor = params['TranslateSubtitleFontColor']
          @DisplayMode = params['DisplayMode']
          @DelayTimeMS = params['DelayTimeMS']
          @HotWordsConfID = params['HotWordsConfID']
          @TermBaseConfID = params['TermBaseConfID']
          @BackgroundType = params['BackgroundType']
          @TextBoxWidthPercent = params['TextBoxWidthPercent']
          @BackgroudPicURL = params['BackgroudPicURL']
          @BackgroundPicXPositionPercent = params['BackgroundPicXPositionPercent']
          @BackgroundPicYPositionPercent = params['BackgroundPicYPositionPercent']
          @BackgroundPicWidthPercent = params['BackgroundPicWidthPercent']
          @BackgroundPicHeightPercent = params['BackgroundPicHeightPercent']
          @TextBoxXPositionPercent = params['TextBoxXPositionPercent']
          @TextBoxYPositionPercent = params['TextBoxYPositionPercent']
          @AudioTranslationVoiceType = params['AudioTranslationVoiceType']
          @AuditConfId = params['AuditConfId']
          @AudioTextBizType = params['AudioTextBizType']
          @Mode = params['Mode']
          @SubtitleLangType = params['SubtitleLangType']
        end
      end

      # SwitchAvatarEditingScene请求参数结构体
      class SwitchAvatarEditingSceneRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param EditingType: <p>支持的编辑类型</p><p>枚举值：</p><ul><li>style_transfer： 整体风格迁移</li><li>virtual_tryon： 虚拟试穿</li><li>subject_replacement： 主体替换</li><li>background_replacement： 背景替换</li></ul>
        # @type EditingType: String
        # @param ImageUrl: <p>各种编辑场景的参考图</p>
        # @type ImageUrl: String
        # @param Model: <p>该接口支持的模型</p><p>枚举值：</p><ul><li>V-avatar-s3： avatar-s3</li><li>V-avatar-s2： avatar-s2</li></ul><p>默认值：V-avatar-s2</p>
        # @type Model: String
        # @param Prompt: <p>想编辑的内容提示词</p>
        # @type Prompt: String
        # @param Images: <p>编辑场景时的素材</p>
        # @type Images: Array
        # @param Enhance: <p>表示开启提示词增强，平台先增强提示词，再开始编辑。</p><p>枚举值：</p><ul><li>true： 开启提示词增强</li><li>false： 关闭提示词增强</li></ul><p>直接使用传入的 prompt。 省略或 null 时默认为 true； 已使用增强接口返回的 prompt 时，传 false，避免重复增强</p>
        # @type Enhance: Boolean

        attr_accessor :ChannelId, :EditingType, :ImageUrl, :Model, :Prompt, :Images, :Enhance

        def initialize(channelid=nil, editingtype=nil, imageurl=nil, model=nil, prompt=nil, images=nil, enhance=nil)
          @ChannelId = channelid
          @EditingType = editingtype
          @ImageUrl = imageurl
          @Model = model
          @Prompt = prompt
          @Images = images
          @Enhance = enhance
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @EditingType = params['EditingType']
          @ImageUrl = params['ImageUrl']
          @Model = params['Model']
          @Prompt = params['Prompt']
          @Images = params['Images']
          @Enhance = params['Enhance']
        end
      end

      # SwitchAvatarEditingScene返回参数结构体
      class SwitchAvatarEditingSceneResponse < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param LiveId: <p>实时编辑会话ID</p>
        # @type LiveId: String
        # @param SwitchId: <p>本次切换编辑场景的ID</p><p>用于查询编辑结果</p>
        # @type SwitchId: String
        # @param Status: <p>编辑状态</p><p>枚举值：</p><ul><li>pending： 已受理</li><li>success： 成功</li><li>failed： 失败</li><li>timeout： 超时</li><li>not_found： 无该 SwitchId</li></ul>
        # @type Status: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ChannelId, :LiveId, :SwitchId, :Status, :RequestId

        def initialize(channelid=nil, liveid=nil, switchid=nil, status=nil, requestid=nil)
          @ChannelId = channelid
          @LiveId = liveid
          @SwitchId = switchid
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @LiveId = params['LiveId']
          @SwitchId = params['SwitchId']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # SwitchAvatarRealtimePrompt请求参数结构体
      class SwitchAvatarRealtimePromptRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param OpType: <p>动作类型</p><p>枚举值：</p><ul><li>switch： 切换</li><li>remove： 删除</li></ul>
        # @type OpType: String
        # @param Images: <p>切换动作的具体参数</p>
        # @type Images: Array

        attr_accessor :ChannelId, :OpType, :Images

        def initialize(channelid=nil, optype=nil, images=nil)
          @ChannelId = channelid
          @OpType = optype
          @Images = images
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @OpType = params['OpType']
          unless params['Images'].nil?
            @Images = []
            params['Images'].each do |i|
              liveavatarmaterials_tmp = LiveAvatarMaterials.new
              liveavatarmaterials_tmp.deserialize(i)
              @Images << liveavatarmaterials_tmp
            end
          end
        end
      end

      # SwitchAvatarRealtimePrompt返回参数结构体
      class SwitchAvatarRealtimePromptResponse < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道ID，通常是待编辑的直播流的源ID</p>
        # @type ChannelId: String
        # @param LiveId: <p>实时编辑会话ID</p>
        # @type LiveId: String
        # @param OpType: <p>动作类型</p><p>枚举值：</p><ul><li>switch： 切换</li><li>remove： 删除</li></ul>
        # @type OpType: String
        # @param ImageNum: <p>本次操作的个数</p><p>单位：个</p>
        # @type ImageNum: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ChannelId, :LiveId, :OpType, :ImageNum, :RequestId

        def initialize(channelid=nil, liveid=nil, optype=nil, imagenum=nil, requestid=nil)
          @ChannelId = channelid
          @LiveId = liveid
          @OpType = optype
          @ImageNum = imagenum
          @RequestId = requestid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @LiveId = params['LiveId']
          @OpType = params['OpType']
          @ImageNum = params['ImageNum']
          @RequestId = params['RequestId']
        end
      end

      # SwitchBackupStream请求参数结构体
      class SwitchBackupStreamRequest < TencentCloud::Common::AbstractModel
        # @param PushDomainName: 推流域名。
        # @type PushDomainName: String
        # @param AppName: 应用名称。
        # @type AppName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param UpstreamSequence: 查询接口获取到该流所有在推的上行 Sequence。指定要切到的目标上行 Sequence。
        # @type UpstreamSequence: String

        attr_accessor :PushDomainName, :AppName, :StreamName, :UpstreamSequence

        def initialize(pushdomainname=nil, appname=nil, streamname=nil, upstreamsequence=nil)
          @PushDomainName = pushdomainname
          @AppName = appname
          @StreamName = streamname
          @UpstreamSequence = upstreamsequence
        end

        def deserialize(params)
          @PushDomainName = params['PushDomainName']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
          @UpstreamSequence = params['UpstreamSequence']
        end
      end

      # SwitchBackupStream返回参数结构体
      class SwitchBackupStreamResponse < TencentCloud::Common::AbstractModel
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

      # SwitchCasterToEmergency请求参数结构体
      class SwitchCasterToEmergencyRequest < TencentCloud::Common::AbstractModel
        # @param CasterId: <p>导播台ID。</p>
        # @type CasterId: Integer
        # @param FromBeginning: <p>是否启用从头开始播放功能，仅对单点播输入源生效</p><p>默认值：false</p>
        # @type FromBeginning: Boolean

        attr_accessor :CasterId, :FromBeginning

        def initialize(casterid=nil, frombeginning=nil)
          @CasterId = casterid
          @FromBeginning = frombeginning
        end

        def deserialize(params)
          @CasterId = params['CasterId']
          @FromBeginning = params['FromBeginning']
        end
      end

      # SwitchCasterToEmergency返回参数结构体
      class SwitchCasterToEmergencyResponse < TencentCloud::Common::AbstractModel
        # @param EmergencyStatus: <p>备播状态，范围[0,1,2]</p><ol start="0"><li>正常直播状态</li><li>备播状态</li><li>备播切换正常直播中，在配置了延播时长时出现</li></ol>
        # @type EmergencyStatus: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EmergencyStatus, :RequestId

        def initialize(emergencystatus=nil, requestid=nil)
          @EmergencyStatus = emergencystatus
          @RequestId = requestid
        end

        def deserialize(params)
          @EmergencyStatus = params['EmergencyStatus']
          @RequestId = params['RequestId']
        end
      end

      # 拉流转推任务的时长分布信息
      class TaskDurationInfo < TencentCloud::Common::AbstractModel
        # @param Time: 拉流转推任务的时间点
        # @type Time: String
        # @param Duration: 拉流转推任务的时长，单位为分钟
        # @type Duration: Integer
        # @param DurationSecond: 拉流转推任务的时长，单位为秒
        # @type DurationSecond: Integer

        attr_accessor :Time, :Duration, :DurationSecond

        def initialize(time=nil, duration=nil, durationsecond=nil)
          @Time = time
          @Duration = duration
          @DurationSecond = durationsecond
        end

        def deserialize(params)
          @Time = params['Time']
          @Duration = params['Duration']
          @DurationSecond = params['DurationSecond']
        end
      end

      # 直播拉流任务状态信息。
      class TaskStatusInfo < TencentCloud::Common::AbstractModel
        # @param FileUrl: 当前使用的源 URL。
        # @type FileUrl: String
        # @param LoopedTimes: 点播源任务的轮播次数。
        # @type LoopedTimes: Integer
        # @param OffsetTime: 点播源的播放偏移，单位：秒。
        # @type OffsetTime: Integer
        # @param ReportTime: 最新心跳上报时间。UTC时间，例如：
        # 2022-02-11T10:00:00Z。
        # 注意：UTC时间与北京时间相差八小时。
        # @type ReportTime: String
        # @param RunStatus: 实际运行状态：
        # active - 活跃，
        # inactive - 不活跃。
        # @type RunStatus: String
        # @param FileDuration: 点播源的文件时长，单位：秒。
        # @type FileDuration: Integer
        # @param NextFileUrl: 下一进度点播文件 URL。
        # @type NextFileUrl: String

        attr_accessor :FileUrl, :LoopedTimes, :OffsetTime, :ReportTime, :RunStatus, :FileDuration, :NextFileUrl

        def initialize(fileurl=nil, loopedtimes=nil, offsettime=nil, reporttime=nil, runstatus=nil, fileduration=nil, nextfileurl=nil)
          @FileUrl = fileurl
          @LoopedTimes = loopedtimes
          @OffsetTime = offsettime
          @ReportTime = reporttime
          @RunStatus = runstatus
          @FileDuration = fileduration
          @NextFileUrl = nextfileurl
        end

        def deserialize(params)
          @FileUrl = params['FileUrl']
          @LoopedTimes = params['LoopedTimes']
          @OffsetTime = params['OffsetTime']
          @ReportTime = params['ReportTime']
          @RunStatus = params['RunStatus']
          @FileDuration = params['FileDuration']
          @NextFileUrl = params['NextFileUrl']
        end
      end

      # 转码模板信息。
      class TemplateInfo < TencentCloud::Common::AbstractModel
        # @param Vcodec: <p>视频编码：h264/h265/origin，默认h264。</p><p>origin: 保持原始编码格式</p>
        # @type Vcodec: String
        # @param VideoBitrate: <p>视频码率。范围：0kbps - 8000kbps。<br>0为保持原始码率。<br>注: 转码模板有码率唯一要求，最终保存的码率可能与输入码率有所差别。</p>
        # @type VideoBitrate: Integer
        # @param Acodec: <p>音频编码。默认为自动适配</p>
        # @type Acodec: String
        # @param AudioBitrate: <p>音频码率。取值范围：0kbps - 500kbps。<br>默认0。</p>
        # @type AudioBitrate: Integer
        # @param Width: <p>宽，默认0。<br>范围[0-3000]<br>数值必须是2的倍数，0是原始宽度</p>
        # @type Width: Integer
        # @param Height: <p>高，默认0。<br>范围[0-3000]<br>数值必须是2的倍数，0是原始高度</p>
        # @type Height: Integer
        # @param Fps: <p>帧率，默认0。<br>范围0-60fps</p>
        # @type Fps: Integer
        # @param Gop: <p>关键帧间隔，单位：秒。<br>默认原始的间隔<br>范围2-6</p>
        # @type Gop: Integer
        # @param Rotate: <p>旋转角度，默认0。<br>可取值：0，90，180，270</p>
        # @type Rotate: Integer
        # @param Profile: <p>编码质量：<br>baseline/main/high。默认baseline</p>
        # @type Profile: String
        # @param BitrateToOrig: <p>当设置的码率&gt;原始码率时，是否以原始码率为准。<br>0：否， 1：是<br>默认 0。</p>
        # @type BitrateToOrig: Integer
        # @param HeightToOrig: <p>当设置的高度&gt;原始高度时，是否以原始高度为准。<br>0：否， 1：是<br>默认 0。</p>
        # @type HeightToOrig: Integer
        # @param FpsToOrig: <p>当设置的帧率&gt;原始帧率时，是否以原始帧率为准。<br>0：否， 1：是<br>默认 0。</p>
        # @type FpsToOrig: Integer
        # @param NeedVideo: <p>是否保留视频。0：否，1：是。</p>
        # @type NeedVideo: Integer
        # @param NeedAudio: <p>是否保留音频。0：否，1：是。</p>
        # @type NeedAudio: Integer
        # @param TemplateId: <p>模板 ID。</p>
        # @type TemplateId: Integer
        # @param TemplateName: <p>模板名称。</p>
        # @type TemplateName: String
        # @param Description: <p>模板描述。</p>
        # @type Description: String
        # @param AiTransCode: <p>是否是极速高清模板，0：否，1：是。默认0。</p>
        # @type AiTransCode: Integer
        # @param AdaptBitratePercent: <p>极速高清视频码率压缩比。<br>极速高清目标码率=VideoBitrate * (1-AdaptBitratePercent)</p><p>取值范围：0.0到0.5</p>
        # @type AdaptBitratePercent: Float
        # @param ShortEdgeAsHeight: <p>是否以短边作为高度，0：否，1：是。默认0。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ShortEdgeAsHeight: Integer
        # @param DRMType: <p>DRM 加密类型，可选值：fairplay、normalaes、widevine。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DRMType: String
        # @param DRMTracks: <p>DRM 加密项，多个用|分割，可选值：AUDIO、SD、HD、UHD1、UHD2，后四个为一组，同组中的内容只能选一个。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DRMTracks: String
        # @param IsAdaptiveBitRate: <p>是否创建自适应码率，默认值 0。<br>0：否。<br>1：是。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsAdaptiveBitRate: Integer
        # @param AdaptiveChildren: <p>自适应码率，子转码模板信息，当 IsAdaptiveBitRate 为 1 时有效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AdaptiveChildren: Array
        # @param AudienceDrivenTranscode: <p>是否按需转码，0 否，1 是。</p>
        # @type AudienceDrivenTranscode: Integer
        # @param AudienceThreshold: <p>按需转码人数阈值。</p>
        # @type AudienceThreshold: Integer

        attr_accessor :Vcodec, :VideoBitrate, :Acodec, :AudioBitrate, :Width, :Height, :Fps, :Gop, :Rotate, :Profile, :BitrateToOrig, :HeightToOrig, :FpsToOrig, :NeedVideo, :NeedAudio, :TemplateId, :TemplateName, :Description, :AiTransCode, :AdaptBitratePercent, :ShortEdgeAsHeight, :DRMType, :DRMTracks, :IsAdaptiveBitRate, :AdaptiveChildren, :AudienceDrivenTranscode, :AudienceThreshold

        def initialize(vcodec=nil, videobitrate=nil, acodec=nil, audiobitrate=nil, width=nil, height=nil, fps=nil, gop=nil, rotate=nil, profile=nil, bitratetoorig=nil, heighttoorig=nil, fpstoorig=nil, needvideo=nil, needaudio=nil, templateid=nil, templatename=nil, description=nil, aitranscode=nil, adaptbitratepercent=nil, shortedgeasheight=nil, drmtype=nil, drmtracks=nil, isadaptivebitrate=nil, adaptivechildren=nil, audiencedriventranscode=nil, audiencethreshold=nil)
          @Vcodec = vcodec
          @VideoBitrate = videobitrate
          @Acodec = acodec
          @AudioBitrate = audiobitrate
          @Width = width
          @Height = height
          @Fps = fps
          @Gop = gop
          @Rotate = rotate
          @Profile = profile
          @BitrateToOrig = bitratetoorig
          @HeightToOrig = heighttoorig
          @FpsToOrig = fpstoorig
          @NeedVideo = needvideo
          @NeedAudio = needaudio
          @TemplateId = templateid
          @TemplateName = templatename
          @Description = description
          @AiTransCode = aitranscode
          @AdaptBitratePercent = adaptbitratepercent
          @ShortEdgeAsHeight = shortedgeasheight
          @DRMType = drmtype
          @DRMTracks = drmtracks
          @IsAdaptiveBitRate = isadaptivebitrate
          @AdaptiveChildren = adaptivechildren
          @AudienceDrivenTranscode = audiencedriventranscode
          @AudienceThreshold = audiencethreshold
        end

        def deserialize(params)
          @Vcodec = params['Vcodec']
          @VideoBitrate = params['VideoBitrate']
          @Acodec = params['Acodec']
          @AudioBitrate = params['AudioBitrate']
          @Width = params['Width']
          @Height = params['Height']
          @Fps = params['Fps']
          @Gop = params['Gop']
          @Rotate = params['Rotate']
          @Profile = params['Profile']
          @BitrateToOrig = params['BitrateToOrig']
          @HeightToOrig = params['HeightToOrig']
          @FpsToOrig = params['FpsToOrig']
          @NeedVideo = params['NeedVideo']
          @NeedAudio = params['NeedAudio']
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @Description = params['Description']
          @AiTransCode = params['AiTransCode']
          @AdaptBitratePercent = params['AdaptBitratePercent']
          @ShortEdgeAsHeight = params['ShortEdgeAsHeight']
          @DRMType = params['DRMType']
          @DRMTracks = params['DRMTracks']
          @IsAdaptiveBitRate = params['IsAdaptiveBitRate']
          unless params['AdaptiveChildren'].nil?
            @AdaptiveChildren = []
            params['AdaptiveChildren'].each do |i|
              childtemplateinfo_tmp = ChildTemplateInfo.new
              childtemplateinfo_tmp.deserialize(i)
              @AdaptiveChildren << childtemplateinfo_tmp
            end
          end
          @AudienceDrivenTranscode = params['AudienceDrivenTranscode']
          @AudienceThreshold = params['AudienceThreshold']
        end
      end

      # 术语对
      class TermPhrase < TencentCloud::Common::AbstractModel
        # @param Source: <p>源语言。</p>
        # @type Source: String
        # @param Target: <p>目标语言。</p>
        # @type Target: String

        attr_accessor :Source, :Target

        def initialize(source=nil, target=nil)
          @Source = source
          @Target = target
        end

        def deserialize(params)
          @Source = params['Source']
          @Target = params['Target']
        end
      end

      # 时移计费明细数据。
      class TimeShiftBillData < TencentCloud::Common::AbstractModel
        # @param Domain: 推流域名。
        # @type Domain: String
        # @param Duration: 时移文件时长，单位分钟。
        # @type Duration: Float
        # @param StoragePeriod: 时移配置天数，单位天。
        # @type StoragePeriod: Float
        # @param Time: 时间点，格式: yyyy-mm-ddTHH:MM:SSZ。
        # @type Time: String
        # @param TotalDuration: 时移总时长，单位分钟。
        # @type TotalDuration: Float

        attr_accessor :Domain, :Duration, :StoragePeriod, :Time, :TotalDuration

        def initialize(domain=nil, duration=nil, storageperiod=nil, time=nil, totalduration=nil)
          @Domain = domain
          @Duration = duration
          @StoragePeriod = storageperiod
          @Time = time
          @TotalDuration = totalduration
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Duration = params['Duration']
          @StoragePeriod = params['StoragePeriod']
          @Time = params['Time']
          @TotalDuration = params['TotalDuration']
        end
      end

      # 时移录制段。
      class TimeShiftRecord < TencentCloud::Common::AbstractModel
        # @param Sid: 时移录制会话标识。
        # @type Sid: String
        # @param StartTime: 录制会话开始时间，Unix 时间戳。
        # @type StartTime: Integer
        # @param EndTime: 录制会话结束时间，Unix 时间戳。
        # @type EndTime: Integer

        attr_accessor :Sid, :StartTime, :EndTime

        def initialize(sid=nil, starttime=nil, endtime=nil)
          @Sid = sid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @Sid = params['Sid']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # 时移流。
      class TimeShiftStreamInfo < TencentCloud::Common::AbstractModel
        # @param DomainGroup: 推流域名所属组。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DomainGroup: String
        # @param Domain: 推流域名。
        # @type Domain: String
        # @param AppName: 推流路径。
        # @type AppName: String
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param StartTime: 流起始时间，Unix 时间戳。
        # @type StartTime: Integer
        # @param EndTime: 截止查询时流结束时间，Unix 时间戳。
        # @type EndTime: Integer
        # @param TransCodeId: 转码模板ID。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TransCodeId: Integer
        # @param StreamType: 流类型，取值0为原始流，1为水印流，2为转码流。
        # @type StreamType: Integer
        # @param Duration: 时移数据存储时长，单位秒。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Duration: Integer
        # @param TimeShiftSubStreams: 时移自适应码率子流列表。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeShiftSubStreams: Array

        attr_accessor :DomainGroup, :Domain, :AppName, :StreamName, :StartTime, :EndTime, :TransCodeId, :StreamType, :Duration, :TimeShiftSubStreams

        def initialize(domaingroup=nil, domain=nil, appname=nil, streamname=nil, starttime=nil, endtime=nil, transcodeid=nil, streamtype=nil, duration=nil, timeshiftsubstreams=nil)
          @DomainGroup = domaingroup
          @Domain = domain
          @AppName = appname
          @StreamName = streamname
          @StartTime = starttime
          @EndTime = endtime
          @TransCodeId = transcodeid
          @StreamType = streamtype
          @Duration = duration
          @TimeShiftSubStreams = timeshiftsubstreams
        end

        def deserialize(params)
          @DomainGroup = params['DomainGroup']
          @Domain = params['Domain']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @TransCodeId = params['TransCodeId']
          @StreamType = params['StreamType']
          @Duration = params['Duration']
          unless params['TimeShiftSubStreams'].nil?
            @TimeShiftSubStreams = []
            params['TimeShiftSubStreams'].each do |i|
              timeshiftsubstream_tmp = TimeShiftSubStream.new
              timeshiftsubstream_tmp.deserialize(i)
              @TimeShiftSubStreams << timeshiftsubstream_tmp
            end
          end
        end
      end

      # 时移自适应码率子流信息。
      class TimeShiftSubStream < TencentCloud::Common::AbstractModel
        # @param TransCodeId: 时移自适应码率子流转码模板ID。
        # @type TransCodeId: Integer

        attr_accessor :TransCodeId

        def initialize(transcodeid=nil)
          @TransCodeId = transcodeid
        end

        def deserialize(params)
          @TransCodeId = params['TransCodeId']
        end
      end

      # 直播时移模板配置
      class TimeShiftTemplate < TencentCloud::Common::AbstractModel
        # @param TemplateName: 模板名称。
        # @type TemplateName: String
        # @param Duration: 时移时长。
        # 单位：秒。
        # @type Duration: Integer
        # @param ItemDuration: 分片时长。
        # 可取3-10。
        # 单位：s。
        # 默认值：5。
        # @type ItemDuration: Integer
        # @param TemplateId: 模板id。
        # @type TemplateId: Integer
        # @param Description: 模板描述。
        # @type Description: String
        # @param Area: 地域：
        # Mainland：中国大陆；
        # Overseas：海外及港澳台地区；
        # 默认值：Mainland。
        # @type Area: String
        # @param RemoveWatermark: 是否去除水印。
        # 为true则将录制原始流。
        # 默认值：false。
        # @type RemoveWatermark: Boolean
        # @param TranscodeTemplateIds: 转码流id列表。
        # 此参数仅在 RemoveWatermark为false时生效。
        # @type TranscodeTemplateIds: Array

        attr_accessor :TemplateName, :Duration, :ItemDuration, :TemplateId, :Description, :Area, :RemoveWatermark, :TranscodeTemplateIds

        def initialize(templatename=nil, duration=nil, itemduration=nil, templateid=nil, description=nil, area=nil, removewatermark=nil, transcodetemplateids=nil)
          @TemplateName = templatename
          @Duration = duration
          @ItemDuration = itemduration
          @TemplateId = templateid
          @Description = description
          @Area = area
          @RemoveWatermark = removewatermark
          @TranscodeTemplateIds = transcodetemplateids
        end

        def deserialize(params)
          @TemplateName = params['TemplateName']
          @Duration = params['Duration']
          @ItemDuration = params['ItemDuration']
          @TemplateId = params['TemplateId']
          @Description = params['Description']
          @Area = params['Area']
          @RemoveWatermark = params['RemoveWatermark']
          @TranscodeTemplateIds = params['TranscodeTemplateIds']
        end
      end

      # 直播时移写入量数据。
      class TimeShiftWriteSizeData < TencentCloud::Common::AbstractModel
        # @param Area: 区域。
        # @type Area: String
        # @param Time: 时间，格式为：yyyy-mm-ddTHH:MM:SSZ。
        # @type Time: String
        # @param WriteSize: 写入量（单位：字节）
        # @type WriteSize: Float
        # @param Domain: 域名。
        # @type Domain: String
        # @param StorageDays: 时移天数。
        # @type StorageDays: Integer

        attr_accessor :Area, :Time, :WriteSize, :Domain, :StorageDays

        def initialize(area=nil, time=nil, writesize=nil, domain=nil, storagedays=nil)
          @Area = area
          @Time = time
          @WriteSize = writesize
          @Domain = domain
          @StorageDays = storagedays
        end

        def deserialize(params)
          @Area = params['Area']
          @Time = params['Time']
          @WriteSize = params['WriteSize']
          @Domain = params['Domain']
          @StorageDays = params['StorageDays']
        end
      end

      # 某个时间点的指标的数值是多少。
      class TimeValue < TencentCloud::Common::AbstractModel
        # @param Time: UTC 时间，时间格式：yyyy-mm-ddTHH:MM:SSZ。
        # @type Time: String
        # @param Num: 数值。
        # @type Num: Integer

        attr_accessor :Time, :Num

        def initialize(time=nil, num=nil)
          @Time = time
          @Num = num
        end

        def deserialize(params)
          @Time = params['Time']
          @Num = params['Num']
        end
      end

      # 转码详细信息。
      class TranscodeDetailInfo < TencentCloud::Common::AbstractModel
        # @param StreamName: 流名称。
        # @type StreamName: String
        # @param StartTime: 开始时间（北京时间），格式：yyyy-mm-dd HH:MM。
        # @type StartTime: String
        # @param EndTime: 结束时间（北京时间），格式：yyyy-mm-dd HH:MM。
        # @type EndTime: String
        # @param Duration: 转码时长，单位：分钟。
        # 注意：因推流过程中可能有中断重推情况，此处时长为真实转码时长累加值，并非结束时间和开始时间的间隔。
        # @type Duration: Integer
        # @param ModuleCodec: 编码方式，带模块，
        # 示例：
        # liveprocessor_ACC:  音频转码，
        # liveprocessor_H264：直播转码-H264，
        # liveprocessor_H265： 直播转码-H265，
        # topspeed_H264：极速高清-H264，
        # topspeed_H265：极速高清-H265。
        # @type ModuleCodec: String
        # @param Bitrate: 码率。
        # @type Bitrate: Integer
        # @param Type: 类型，包含：转码（Transcode），混流（MixStream），水印（WaterMark），快直播（Webrtc）。
        # @type Type: String
        # @param PushDomain: 推流域名。
        # @type PushDomain: String
        # @param Resolution: 分辨率。
        # @type Resolution: String
        # @param MainlandOrOversea: 地域：
        # Mainland：国内。
        # Overseas：海外。
        # @type MainlandOrOversea: String

        attr_accessor :StreamName, :StartTime, :EndTime, :Duration, :ModuleCodec, :Bitrate, :Type, :PushDomain, :Resolution, :MainlandOrOversea

        def initialize(streamname=nil, starttime=nil, endtime=nil, duration=nil, modulecodec=nil, bitrate=nil, type=nil, pushdomain=nil, resolution=nil, mainlandoroversea=nil)
          @StreamName = streamname
          @StartTime = starttime
          @EndTime = endtime
          @Duration = duration
          @ModuleCodec = modulecodec
          @Bitrate = bitrate
          @Type = type
          @PushDomain = pushdomain
          @Resolution = resolution
          @MainlandOrOversea = mainlandoroversea
        end

        def deserialize(params)
          @StreamName = params['StreamName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Duration = params['Duration']
          @ModuleCodec = params['ModuleCodec']
          @Bitrate = params['Bitrate']
          @Type = params['Type']
          @PushDomain = params['PushDomain']
          @Resolution = params['Resolution']
          @MainlandOrOversea = params['MainlandOrOversea']
        end
      end

      # 转码任务数。
      class TranscodeTaskNum < TencentCloud::Common::AbstractModel
        # @param Time: 时间点。
        # @type Time: String
        # @param CodeRate: 码率。
        # @type CodeRate: Integer
        # @param Num: 任务数。
        # @type Num: Integer

        attr_accessor :Time, :CodeRate, :Num

        def initialize(time=nil, coderate=nil, num=nil)
          @Time = time
          @CodeRate = coderate
          @Num = num
        end

        def deserialize(params)
          @Time = params['Time']
          @CodeRate = params['CodeRate']
          @Num = params['Num']
        end
      end

      # 转码总量数据
      class TranscodeTotalInfo < TencentCloud::Common::AbstractModel
        # @param Time: 时间点，
        # 使用UTC格式时间，
        # 例如：2019-01-08T10:00:00Z。
        # 注意：北京时间值为 UTC 时间值 + 8 小时，格式按照 ISO 8601 标准表示，详见 [ISO 日期格式说明](https://cloud.tencent.com/document/product/266/11732#I)。
        # @type Time: String
        # @param Duration: 转码时长，单位：分钟。
        # @type Duration: Integer
        # @param ModuleCodec: 编码方式，带模块，
        # 示例：
        # liveprocessor_H264 =》直播转码-H264，
        # liveprocessor_H265 =》 直播转码-H265，
        # topspeed_H264 =》极速高清-H264，
        # topspeed_H265 =》极速高清-H265。
        # @type ModuleCodec: String
        # @param Resolution: 分辨率，
        # 示例：540*480。
        # @type Resolution: String

        attr_accessor :Time, :Duration, :ModuleCodec, :Resolution

        def initialize(time=nil, duration=nil, modulecodec=nil, resolution=nil)
          @Time = time
          @Duration = duration
          @ModuleCodec = modulecodec
          @Resolution = resolution
        end

        def deserialize(params)
          @Time = params['Time']
          @Duration = params['Duration']
          @ModuleCodec = params['ModuleCodec']
          @Resolution = params['Resolution']
        end
      end

      # 转场信息
      class TransitionTypeInfo < TencentCloud::Common::AbstractModel
        # @param TransitionType: 转场名称
        # @type TransitionType: String
        # @param SourceUrl: 素材url
        # @type SourceUrl: String
        # @param Index: 转场的下标，可用来排序，从1开始递增
        # @type Index: Integer

        attr_accessor :TransitionType, :SourceUrl, :Index

        def initialize(transitiontype=nil, sourceurl=nil, index=nil)
          @TransitionType = transitiontype
          @SourceUrl = sourceurl
          @Index = index
        end

        def deserialize(params)
          @TransitionType = params['TransitionType']
          @SourceUrl = params['SourceUrl']
          @Index = params['Index']
        end
      end

      # 拉流转推任务流数据信息。
      class TurnPushInfo < TencentCloud::Common::AbstractModel
        # @param VideoFps: 视频帧率，单位fps。
        # @type VideoFps: Integer
        # @param AudioFps: 音频帧率，单位fps。
        # @type AudioFps: Integer
        # @param VideoRate: 视频码率，单位bps。
        # @type VideoRate: Integer
        # @param AudioRate: 音频码率，单位bps。
        # @type AudioRate: Integer
        # @param StreamFlag: 流标识。
        # @type StreamFlag: String
        # @param Time: 时间，utc格式：yyyy-mm-ddTHH:MM:SSZ，参考https://cloud.tencent.com/document/product/266/11732#I。
        # @type Time: String

        attr_accessor :VideoFps, :AudioFps, :VideoRate, :AudioRate, :StreamFlag, :Time

        def initialize(videofps=nil, audiofps=nil, videorate=nil, audiorate=nil, streamflag=nil, time=nil)
          @VideoFps = videofps
          @AudioFps = audiofps
          @VideoRate = videorate
          @AudioRate = audiorate
          @StreamFlag = streamflag
          @Time = time
        end

        def deserialize(params)
          @VideoFps = params['VideoFps']
          @AudioFps = params['AudioFps']
          @VideoRate = params['VideoRate']
          @AudioRate = params['AudioRate']
          @StreamFlag = params['StreamFlag']
          @Time = params['Time']
        end
      end

      # UnBindLiveDomainCert请求参数结构体
      class UnBindLiveDomainCertRequest < TencentCloud::Common::AbstractModel
        # @param DomainName: 播放域名。
        # @type DomainName: String
        # @param Type: 枚举值：
        # gray: 解绑灰度规则
        # formal(默认): 解绑正式规则

        # 不传则为formal
        # @type Type: String

        attr_accessor :DomainName, :Type

        def initialize(domainname=nil, type=nil)
          @DomainName = domainname
          @Type = type
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @Type = params['Type']
        end
      end

      # UnBindLiveDomainCert返回参数结构体
      class UnBindLiveDomainCertResponse < TencentCloud::Common::AbstractModel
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

      # UpdateLiveWatermark请求参数结构体
      class UpdateLiveWatermarkRequest < TencentCloud::Common::AbstractModel
        # @param WatermarkId: 水印 ID。
        # 在添加水印接口 [AddLiveWatermark](/document/product/267/30154) 调用返回值中获取水印 ID。
        # @type WatermarkId: Integer
        # @param PictureUrl: 水印图片 URL。
        # URL中禁止包含的字符：
        #  ;(){}$>`#"\'|
        # @type PictureUrl: String
        # @param XPosition: 显示位置，X轴偏移，单位是百分比，默认 0。
        # @type XPosition: Integer
        # @param YPosition: 显示位置，Y轴偏移，单位是百分比，默认 0。
        # @type YPosition: Integer
        # @param WatermarkName: 水印名称。
        # 最长30字节。
        # @type WatermarkName: String
        # @param Width: 水印宽度，占直播原始画面宽度百分比，建议高宽只设置一项，另外一项会自适应缩放，避免变形。默认原始宽度。
        # @type Width: Integer
        # @param Height: 水印高度，占直播原始画面宽度百分比，建议高宽只设置一项，另外一项会自适应缩放，避免变形。默认原始高度。
        # @type Height: Integer
        # @param BackgroundWidth: 背景水印宽度。默认宽度1920。
        # @type BackgroundWidth: Integer
        # @param BackgroundHeight: 背景水印高度。默认高度1080。
        # @type BackgroundHeight: Integer

        attr_accessor :WatermarkId, :PictureUrl, :XPosition, :YPosition, :WatermarkName, :Width, :Height, :BackgroundWidth, :BackgroundHeight

        def initialize(watermarkid=nil, pictureurl=nil, xposition=nil, yposition=nil, watermarkname=nil, width=nil, height=nil, backgroundwidth=nil, backgroundheight=nil)
          @WatermarkId = watermarkid
          @PictureUrl = pictureurl
          @XPosition = xposition
          @YPosition = yposition
          @WatermarkName = watermarkname
          @Width = width
          @Height = height
          @BackgroundWidth = backgroundwidth
          @BackgroundHeight = backgroundheight
        end

        def deserialize(params)
          @WatermarkId = params['WatermarkId']
          @PictureUrl = params['PictureUrl']
          @XPosition = params['XPosition']
          @YPosition = params['YPosition']
          @WatermarkName = params['WatermarkName']
          @Width = params['Width']
          @Height = params['Height']
          @BackgroundWidth = params['BackgroundWidth']
          @BackgroundHeight = params['BackgroundHeight']
        end
      end

      # UpdateLiveWatermark返回参数结构体
      class UpdateLiveWatermarkResponse < TencentCloud::Common::AbstractModel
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

      # aigc cos信息，存储用户请求时填写的cos信息，存放结果
      class VideoRedrawCosInfo < TencentCloud::Common::AbstractModel
        # @param Region: <p>cos所在地域</p>
        # @type Region: String
        # @param Bucket: <p>cos桶信息</p>
        # @type Bucket: String
        # @param Dir: <p>任务存放cos的目录</p>
        # @type Dir: String
        # @param TmpSecretId: <p>临时Cos SecretId</p>
        # @type TmpSecretId: String
        # @param TmpSecretKey: <p>临时Cos SecretKey</p>
        # @type TmpSecretKey: String
        # @param Token: <p>临时token</p>
        # @type Token: String

        attr_accessor :Region, :Bucket, :Dir, :TmpSecretId, :TmpSecretKey, :Token

        def initialize(region=nil, bucket=nil, dir=nil, tmpsecretid=nil, tmpsecretkey=nil, token=nil)
          @Region = region
          @Bucket = bucket
          @Dir = dir
          @TmpSecretId = tmpsecretid
          @TmpSecretKey = tmpsecretkey
          @Token = token
        end

        def deserialize(params)
          @Region = params['Region']
          @Bucket = params['Bucket']
          @Dir = params['Dir']
          @TmpSecretId = params['TmpSecretId']
          @TmpSecretKey = params['TmpSecretKey']
          @Token = params['Token']
        end
      end

      # 视频转绘的输入源
      class VideoRedrawInput < TencentCloud::Common::AbstractModel
        # @param Url: <p>输入待转绘的视频URL</p>
        # @type Url: String

        attr_accessor :Url

        def initialize(url=nil)
          @Url = url
        end

        def deserialize(params)
          @Url = params['Url']
        end
      end

      # Aigc 转绘、替换等任务参数
      class VideoRedrawTaskInfo < TencentCloud::Common::AbstractModel
        # @param Style: <p>转绘视频风格，如动漫、赛博朋克、水墨等</p>
        # @type Style: String

        attr_accessor :Style

        def initialize(style=nil)
          @Style = style
        end

        def deserialize(params)
          @Style = params['Style']
        end
      end

      # 水印信息。
      class WatermarkInfo < TencentCloud::Common::AbstractModel
        # @param WatermarkId: 水印 ID。
        # @type WatermarkId: Integer
        # @param PictureUrl: 水印图片 URL。
        # @type PictureUrl: String
        # @param XPosition: 显示位置，X 轴偏移。
        # @type XPosition: Integer
        # @param YPosition: 显示位置，Y 轴偏移。
        # @type YPosition: Integer
        # @param WatermarkName: 水印名称。
        # @type WatermarkName: String
        # @param Status: 当前状态。0：未使用，1:使用中。
        # @type Status: Integer
        # @param CreateTime: 添加时间。
        # 注：此字段为北京时间（UTC+8时区）。
        # @type CreateTime: String
        # @param Width: 水印宽。
        # @type Width: Integer
        # @param Height: 水印高。
        # @type Height: Integer
        # @param BackgroundWidth: 背景水印宽。
        # @type BackgroundWidth: Integer
        # @param BackgroundHeight: 背景水印高。
        # @type BackgroundHeight: Integer

        attr_accessor :WatermarkId, :PictureUrl, :XPosition, :YPosition, :WatermarkName, :Status, :CreateTime, :Width, :Height, :BackgroundWidth, :BackgroundHeight

        def initialize(watermarkid=nil, pictureurl=nil, xposition=nil, yposition=nil, watermarkname=nil, status=nil, createtime=nil, width=nil, height=nil, backgroundwidth=nil, backgroundheight=nil)
          @WatermarkId = watermarkid
          @PictureUrl = pictureurl
          @XPosition = xposition
          @YPosition = yposition
          @WatermarkName = watermarkname
          @Status = status
          @CreateTime = createtime
          @Width = width
          @Height = height
          @BackgroundWidth = backgroundwidth
          @BackgroundHeight = backgroundheight
        end

        def deserialize(params)
          @WatermarkId = params['WatermarkId']
          @PictureUrl = params['PictureUrl']
          @XPosition = params['XPosition']
          @YPosition = params['YPosition']
          @WatermarkName = params['WatermarkName']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @Width = params['Width']
          @Height = params['Height']
          @BackgroundWidth = params['BackgroundWidth']
          @BackgroundHeight = params['BackgroundHeight']
        end
      end

      # P2P流信息。
      class XP2PDetailInfo < TencentCloud::Common::AbstractModel
        # @param CdnBytes: CDN流量。
        # @type CdnBytes: Integer
        # @param P2pBytes: P2P流量。
        # @type P2pBytes: Integer
        # @param StuckPeople: 卡播人数。
        # @type StuckPeople: Integer
        # @param StuckTimes: 卡播次数。
        # @type StuckTimes: Integer
        # @param OnlinePeople: 在线人数。
        # @type OnlinePeople: Integer
        # @param Request: 起播请求次数
        # @type Request: Integer
        # @param RequestSuccess: 起播成功次数
        # @type RequestSuccess: Integer
        # @param Time: 时间，一分钟粒度，utc格式：yyyy-mm-ddTHH:MM:SSZ，参考https://cloud.tencent.com/document/product/266/11732#I。。
        # @type Time: String
        # @param Type: 类型，分live和vod两种。
        # @type Type: String
        # @param StreamName: 流ID。
        # @type StreamName: String
        # @param AppId: AppId。
        # @type AppId: String

        attr_accessor :CdnBytes, :P2pBytes, :StuckPeople, :StuckTimes, :OnlinePeople, :Request, :RequestSuccess, :Time, :Type, :StreamName, :AppId

        def initialize(cdnbytes=nil, p2pbytes=nil, stuckpeople=nil, stucktimes=nil, onlinepeople=nil, request=nil, requestsuccess=nil, time=nil, type=nil, streamname=nil, appid=nil)
          @CdnBytes = cdnbytes
          @P2pBytes = p2pbytes
          @StuckPeople = stuckpeople
          @StuckTimes = stucktimes
          @OnlinePeople = onlinepeople
          @Request = request
          @RequestSuccess = requestsuccess
          @Time = time
          @Type = type
          @StreamName = streamname
          @AppId = appid
        end

        def deserialize(params)
          @CdnBytes = params['CdnBytes']
          @P2pBytes = params['P2pBytes']
          @StuckPeople = params['StuckPeople']
          @StuckTimes = params['StuckTimes']
          @OnlinePeople = params['OnlinePeople']
          @Request = params['Request']
          @RequestSuccess = params['RequestSuccess']
          @Time = params['Time']
          @Type = params['Type']
          @StreamName = params['StreamName']
          @AppId = params['AppId']
        end
      end

    end
  end
end

