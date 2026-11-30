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
  module Ctem
    module V20231128
      # CreateApp请求参数结构体
      class CreateAppRequest < TencentCloud::Common::AbstractModel
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Name: 移动端名称
        # @type Name: String
        # @param Logo: 图片地址
        # @type Logo: String
        # @param Platform: 平台，ios或android
        # @type Platform: String
        # @param AppVersion: 版本
        # @type AppVersion: String
        # @param DownloadUrl: 下载地址
        # @type DownloadUrl: String
        # @param PackageName: 安装包名
        # @type PackageName: String
        # @param Developer: 开发者
        # @type Developer: String
        # @param ServerUrl: 移动端地址
        # @type ServerUrl: String
        # @param Description: 描述
        # @type Description: String
        # @param EnterpriseUid: 子公司ID
        # @type EnterpriseUid: String

        attr_accessor :CustomerId, :Name, :Logo, :Platform, :AppVersion, :DownloadUrl, :PackageName, :Developer, :ServerUrl, :Description, :EnterpriseUid

        def initialize(customerid=nil, name=nil, logo=nil, platform=nil, appversion=nil, downloadurl=nil, packagename=nil, developer=nil, serverurl=nil, description=nil, enterpriseuid=nil)
          @CustomerId = customerid
          @Name = name
          @Logo = logo
          @Platform = platform
          @AppVersion = appversion
          @DownloadUrl = downloadurl
          @PackageName = packagename
          @Developer = developer
          @ServerUrl = serverurl
          @Description = description
          @EnterpriseUid = enterpriseuid
        end

        def deserialize(params)
          @CustomerId = params['CustomerId']
          @Name = params['Name']
          @Logo = params['Logo']
          @Platform = params['Platform']
          @AppVersion = params['AppVersion']
          @DownloadUrl = params['DownloadUrl']
          @PackageName = params['PackageName']
          @Developer = params['Developer']
          @ServerUrl = params['ServerUrl']
          @Description = params['Description']
          @EnterpriseUid = params['EnterpriseUid']
        end
      end

      # CreateApp返回参数结构体
      class CreateAppResponse < TencentCloud::Common::AbstractModel
        # @param Id: Id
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

      # CreateAsset请求参数结构体
      class CreateAssetRequest < TencentCloud::Common::AbstractModel
        # @param Ip: IP地址
        # @type Ip: String
        # @param CustomerId: 企业Id
        # @type CustomerId: Integer
        # @param Os: 类型
        # @type Os: String
        # @param Country: 国家
        # @type Country: String
        # @param Province: 省份
        # @type Province: String
        # @param City: 城市
        # @type City: String
        # @param Isp: 运营商
        # @type Isp: String
        # @param EnterpriseUid: 子公司Id
        # @type EnterpriseUid: String

        attr_accessor :Ip, :CustomerId, :Os, :Country, :Province, :City, :Isp, :EnterpriseUid

        def initialize(ip=nil, customerid=nil, os=nil, country=nil, province=nil, city=nil, isp=nil, enterpriseuid=nil)
          @Ip = ip
          @CustomerId = customerid
          @Os = os
          @Country = country
          @Province = province
          @City = city
          @Isp = isp
          @EnterpriseUid = enterpriseuid
        end

        def deserialize(params)
          @Ip = params['Ip']
          @CustomerId = params['CustomerId']
          @Os = params['Os']
          @Country = params['Country']
          @Province = params['Province']
          @City = params['City']
          @Isp = params['Isp']
          @EnterpriseUid = params['EnterpriseUid']
        end
      end

      # CreateAsset返回参数结构体
      class CreateAssetResponse < TencentCloud::Common::AbstractModel
        # @param Id: Id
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

      # CreateCheck请求参数结构体
      class CreateCheckRequest < TencentCloud::Common::AbstractModel
        # @param VulId: <p>漏洞情报ID</p>
        # @type VulId: String
        # @param CustomerId: <p>企业ID</p>
        # @type CustomerId: Integer

        attr_accessor :VulId, :CustomerId

        def initialize(vulid=nil, customerid=nil)
          @VulId = vulid
          @CustomerId = customerid
        end

        def deserialize(params)
          @VulId = params['VulId']
          @CustomerId = params['CustomerId']
        end
      end

      # CreateCheck返回参数结构体
      class CreateCheckResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # CreateCustomer请求参数结构体
      class CreateCustomerRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>企业名称</p>
        # @type Name: String
        # @param ScanType: <p>资产收集、漏洞信息、弱口令、目录爆破、暗网泄露、Github泄露、文库网盘泄露、敏感信息泄露，其中资产收集必包含，多个用英文逗号隔离，例如：资产收集,漏洞信息</p>
        # @type ScanType: String
        # @param Percent: <p>百分比取值范围为30-100</p>
        # @type Percent: Integer
        # @param ScanCron: <p>周期测绘时间</p>
        # @type ScanCron: String
        # @param IsScanNow: <p>是否立即启动</p>
        # @type IsScanNow: Boolean
        # @param EnableCron: <p>是否启用周期测绘</p>
        # @type EnableCron: Boolean
        # @param EnableScanSubEnterprise: <p>是否扫描子公司</p>
        # @type EnableScanSubEnterprise: Boolean
        # @param EnableAuth: <p>是否授权</p>
        # @type EnableAuth: Boolean
        # @param AuthStartAt: <p>授权开始时间</p>
        # @type AuthStartAt: String
        # @param AuthEndAt: <p>授权结束时间</p>
        # @type AuthEndAt: String
        # @param AuthFile: <p>授权文件id</p>
        # @type AuthFile: String
        # @param ScanTime: <p>测绘时间配置项，采用json字符串格式</p>
        # @type ScanTime: String
        # @param Keywords: <p>企业相关的关键字</p>
        # @type Keywords: String
        # @param Icon: <p>图标</p>
        # @type Icon: String
        # @param Qps: <p>并发设置</p>
        # @type Qps: Integer
        # @param SubCompanyLevel: <p>限制子公司层级，-1表示不限制</p>
        # @type SubCompanyLevel: Integer
        # @param IsIncludeFullScan: <p>是否以企业名称为起点做完整扫描(包含手动上传),如只想扫描特定的某几个域名，则传false。</p>
        # @type IsIncludeFullScan: Boolean
        # @param PortScanQps: <p>端口扫描 QPS，默认 100，下限 10，保守值 200，上限 5000</p><p>默认值：100</p>
        # @type PortScanQps: Integer
        # @param SingleIPTaskLimit: <p>单 IP 任务并发数，默认 1，下限 1，保守值 3，上限 10</p><p>默认值：1</p>
        # @type SingleIPTaskLimit: Integer
        # @param HighRiskAck: <p>任一速率超过保守值时必须为 true，否则参数错误</p>
        # @type HighRiskAck: Boolean
        # @param ScanRateAckChecklist: <p>知情同意勾选清单，用于审计回放</p>
        # @type ScanRateAckChecklist: Array
        # @param ScanPriority: <p>扫描优先级配置</p>
        # @type ScanPriority: :class:`Tencentcloud::Ctem.v20231128.models.ScanPriorityReq`

        attr_accessor :Name, :ScanType, :Percent, :ScanCron, :IsScanNow, :EnableCron, :EnableScanSubEnterprise, :EnableAuth, :AuthStartAt, :AuthEndAt, :AuthFile, :ScanTime, :Keywords, :Icon, :Qps, :SubCompanyLevel, :IsIncludeFullScan, :PortScanQps, :SingleIPTaskLimit, :HighRiskAck, :ScanRateAckChecklist, :ScanPriority

        def initialize(name=nil, scantype=nil, percent=nil, scancron=nil, isscannow=nil, enablecron=nil, enablescansubenterprise=nil, enableauth=nil, authstartat=nil, authendat=nil, authfile=nil, scantime=nil, keywords=nil, icon=nil, qps=nil, subcompanylevel=nil, isincludefullscan=nil, portscanqps=nil, singleiptasklimit=nil, highriskack=nil, scanrateackchecklist=nil, scanpriority=nil)
          @Name = name
          @ScanType = scantype
          @Percent = percent
          @ScanCron = scancron
          @IsScanNow = isscannow
          @EnableCron = enablecron
          @EnableScanSubEnterprise = enablescansubenterprise
          @EnableAuth = enableauth
          @AuthStartAt = authstartat
          @AuthEndAt = authendat
          @AuthFile = authfile
          @ScanTime = scantime
          @Keywords = keywords
          @Icon = icon
          @Qps = qps
          @SubCompanyLevel = subcompanylevel
          @IsIncludeFullScan = isincludefullscan
          @PortScanQps = portscanqps
          @SingleIPTaskLimit = singleiptasklimit
          @HighRiskAck = highriskack
          @ScanRateAckChecklist = scanrateackchecklist
          @ScanPriority = scanpriority
        end

        def deserialize(params)
          @Name = params['Name']
          @ScanType = params['ScanType']
          @Percent = params['Percent']
          @ScanCron = params['ScanCron']
          @IsScanNow = params['IsScanNow']
          @EnableCron = params['EnableCron']
          @EnableScanSubEnterprise = params['EnableScanSubEnterprise']
          @EnableAuth = params['EnableAuth']
          @AuthStartAt = params['AuthStartAt']
          @AuthEndAt = params['AuthEndAt']
          @AuthFile = params['AuthFile']
          @ScanTime = params['ScanTime']
          @Keywords = params['Keywords']
          @Icon = params['Icon']
          @Qps = params['Qps']
          @SubCompanyLevel = params['SubCompanyLevel']
          @IsIncludeFullScan = params['IsIncludeFullScan']
          @PortScanQps = params['PortScanQps']
          @SingleIPTaskLimit = params['SingleIPTaskLimit']
          @HighRiskAck = params['HighRiskAck']
          @ScanRateAckChecklist = params['ScanRateAckChecklist']
          unless params['ScanPriority'].nil?
            @ScanPriority = ScanPriorityReq.new
            @ScanPriority.deserialize(params['ScanPriority'])
          end
        end
      end

      # CreateCustomer返回参数结构体
      class CreateCustomerResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # CreateDomain请求参数结构体
      class CreateDomainRequest < TencentCloud::Common::AbstractModel
        # @param CustomerId: 企业Id
        # @type CustomerId: Integer
        # @param Domain: 主域名
        # @type Domain: String
        # @param ICP: ICP
        # @type ICP: String
        # @param RegisteredTime: 注册时间
        # @type RegisteredTime: String
        # @param ExpiredTime: 过期时间
        # @type ExpiredTime: String
        # @param Company: 公司
        # @type Company: String
        # @param EnterpriseUid: 子公司
        # @type EnterpriseUid: String

        attr_accessor :CustomerId, :Domain, :ICP, :RegisteredTime, :ExpiredTime, :Company, :EnterpriseUid

        def initialize(customerid=nil, domain=nil, icp=nil, registeredtime=nil, expiredtime=nil, company=nil, enterpriseuid=nil)
          @CustomerId = customerid
          @Domain = domain
          @ICP = icp
          @RegisteredTime = registeredtime
          @ExpiredTime = expiredtime
          @Company = company
          @EnterpriseUid = enterpriseuid
        end

        def deserialize(params)
          @CustomerId = params['CustomerId']
          @Domain = params['Domain']
          @ICP = params['ICP']
          @RegisteredTime = params['RegisteredTime']
          @ExpiredTime = params['ExpiredTime']
          @Company = params['Company']
          @EnterpriseUid = params['EnterpriseUid']
        end
      end

      # CreateDomain返回参数结构体
      class CreateDomainResponse < TencentCloud::Common::AbstractModel
        # @param Id: Id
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

      # CreateEnterprise请求参数结构体
      class CreateEnterpriseRequest < TencentCloud::Common::AbstractModel
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Name: 名称
        # @type Name: String
        # @param ParentEnterpriseUid: 上一级企业
        # @type ParentEnterpriseUid: String
        # @param CreditCode: 统一社会信用代码
        # @type CreditCode: String
        # @param Status: 企业状态:存续、已注销
        # @type Status: String
        # @param RegisteredCapital: 注册资本（单位:元）
        # @type RegisteredCapital: String
        # @param ShareholdingRatio: 持股比例
        # @type ShareholdingRatio: String
        # @param LegalPerson: 法人代表
        # @type LegalPerson: String
        # @param Type: 类型
        # @type Type: String
        # @param Industry: 行业类型
        # @type Industry: String
        # @param EnterpriseUid: 子公司ID
        # @type EnterpriseUid: String

        attr_accessor :CustomerId, :Name, :ParentEnterpriseUid, :CreditCode, :Status, :RegisteredCapital, :ShareholdingRatio, :LegalPerson, :Type, :Industry, :EnterpriseUid

        def initialize(customerid=nil, name=nil, parententerpriseuid=nil, creditcode=nil, status=nil, registeredcapital=nil, shareholdingratio=nil, legalperson=nil, type=nil, industry=nil, enterpriseuid=nil)
          @CustomerId = customerid
          @Name = name
          @ParentEnterpriseUid = parententerpriseuid
          @CreditCode = creditcode
          @Status = status
          @RegisteredCapital = registeredcapital
          @ShareholdingRatio = shareholdingratio
          @LegalPerson = legalperson
          @Type = type
          @Industry = industry
          @EnterpriseUid = enterpriseuid
        end

        def deserialize(params)
          @CustomerId = params['CustomerId']
          @Name = params['Name']
          @ParentEnterpriseUid = params['ParentEnterpriseUid']
          @CreditCode = params['CreditCode']
          @Status = params['Status']
          @RegisteredCapital = params['RegisteredCapital']
          @ShareholdingRatio = params['ShareholdingRatio']
          @LegalPerson = params['LegalPerson']
          @Type = params['Type']
          @Industry = params['Industry']
          @EnterpriseUid = params['EnterpriseUid']
        end
      end

      # CreateEnterprise返回参数结构体
      class CreateEnterpriseResponse < TencentCloud::Common::AbstractModel
        # @param Id: Id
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

      # CreateHttp请求参数结构体
      class CreateHttpRequest < TencentCloud::Common::AbstractModel
        # @param CustomerId: 企业Id
        # @type CustomerId: Integer
        # @param Url: Url
        # @type Url: String
        # @param EnterpriseUid: 子公司
        # @type EnterpriseUid: String
        # @param Title: 标题
        # @type Title: String
        # @param ContentLength: 报文长度
        # @type ContentLength: Integer
        # @param Content: 报文内容
        # @type Content: String
        # @param ScreenshotUrl: 缩略图Url
        # @type ScreenshotUrl: String
        # @param Tags: 标签
        # @type Tags: String
        # @param Code: 状态码
        # @type Code: Integer
        # @param Ip: 解析的IP
        # @type Ip: String
        # @param Ssl: 证书信息
        # @type Ssl: String
        # @param SslExpiredTime: ssl证书过期时间
        # @type SslExpiredTime: String

        attr_accessor :CustomerId, :Url, :EnterpriseUid, :Title, :ContentLength, :Content, :ScreenshotUrl, :Tags, :Code, :Ip, :Ssl, :SslExpiredTime

        def initialize(customerid=nil, url=nil, enterpriseuid=nil, title=nil, contentlength=nil, content=nil, screenshoturl=nil, tags=nil, code=nil, ip=nil, ssl=nil, sslexpiredtime=nil)
          @CustomerId = customerid
          @Url = url
          @EnterpriseUid = enterpriseuid
          @Title = title
          @ContentLength = contentlength
          @Content = content
          @ScreenshotUrl = screenshoturl
          @Tags = tags
          @Code = code
          @Ip = ip
          @Ssl = ssl
          @SslExpiredTime = sslexpiredtime
        end

        def deserialize(params)
          @CustomerId = params['CustomerId']
          @Url = params['Url']
          @EnterpriseUid = params['EnterpriseUid']
          @Title = params['Title']
          @ContentLength = params['ContentLength']
          @Content = params['Content']
          @ScreenshotUrl = params['ScreenshotUrl']
          @Tags = params['Tags']
          @Code = params['Code']
          @Ip = params['Ip']
          @Ssl = params['Ssl']
          @SslExpiredTime = params['SslExpiredTime']
        end
      end

      # CreateHttp返回参数结构体
      class CreateHttpResponse < TencentCloud::Common::AbstractModel
        # @param Id: Id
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

      # CreateJobRecord请求参数结构体
      class CreateJobRecordRequest < TencentCloud::Common::AbstractModel
        # @param CustomerId: <p>企业ID</p>
        # @type CustomerId: Integer
        # @param TaskType: <p>任务类型：即时任务</p>
        # @type TaskType: String
        # @param ScanType: <p>资产收集、漏洞信息、弱口令、目录爆破、暗网泄露、Github泄露、文库网盘泄露、敏感信息泄露，其中资产收集必包含，多个用英文逗号隔离，例如：资产收集,漏洞信息</p>
        # @type ScanType: String
        # @param Qps: <p>qps设置</p>
        # @type Qps: Integer
        # @param IsIncludeFullScan: <p>是否包含完整扫描</p>
        # @type IsIncludeFullScan: Boolean
        # @param PortScanQps: <p>端口扫描 QPS，默认 100，下限 10，保守值 200，上限 5000</p><p>默认值：100</p>
        # @type PortScanQps: Integer
        # @param SingleIPTaskLimit: <p>单 IP 任务并发数，默认 1，下限 1，保守值 3，上限 10</p><p>默认值：1</p>
        # @type SingleIPTaskLimit: Integer
        # @param HighRiskAck: <p>任一速率超过保守值时必须为 true，否则参数错误</p>
        # @type HighRiskAck: Boolean
        # @param ScanRateAckChecklist: <p>知情同意勾选清单，用于审计回放</p>
        # @type ScanRateAckChecklist: Array
        # @param ScanPriority: <p>扫描优先级配置</p>
        # @type ScanPriority: :class:`Tencentcloud::Ctem.v20231128.models.ScanPriorityReq`

        attr_accessor :CustomerId, :TaskType, :ScanType, :Qps, :IsIncludeFullScan, :PortScanQps, :SingleIPTaskLimit, :HighRiskAck, :ScanRateAckChecklist, :ScanPriority

        def initialize(customerid=nil, tasktype=nil, scantype=nil, qps=nil, isincludefullscan=nil, portscanqps=nil, singleiptasklimit=nil, highriskack=nil, scanrateackchecklist=nil, scanpriority=nil)
          @CustomerId = customerid
          @TaskType = tasktype
          @ScanType = scantype
          @Qps = qps
          @IsIncludeFullScan = isincludefullscan
          @PortScanQps = portscanqps
          @SingleIPTaskLimit = singleiptasklimit
          @HighRiskAck = highriskack
          @ScanRateAckChecklist = scanrateackchecklist
          @ScanPriority = scanpriority
        end

        def deserialize(params)
          @CustomerId = params['CustomerId']
          @TaskType = params['TaskType']
          @ScanType = params['ScanType']
          @Qps = params['Qps']
          @IsIncludeFullScan = params['IsIncludeFullScan']
          @PortScanQps = params['PortScanQps']
          @SingleIPTaskLimit = params['SingleIPTaskLimit']
          @HighRiskAck = params['HighRiskAck']
          @ScanRateAckChecklist = params['ScanRateAckChecklist']
          unless params['ScanPriority'].nil?
            @ScanPriority = ScanPriorityReq.new
            @ScanPriority.deserialize(params['ScanPriority'])
          end
        end
      end

      # CreateJobRecord返回参数结构体
      class CreateJobRecordResponse < TencentCloud::Common::AbstractModel
        # @param Id: <p>任务Id</p>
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

      # CreateManage请求参数结构体
      class CreateManageRequest < TencentCloud::Common::AbstractModel
        # @param CustomerId: 企业Id
        # @type CustomerId: Integer
        # @param Url: Url
        # @type Url: String
        # @param Title: 标题
        # @type Title: String
        # @param Screenshot: Screenshot
        # @type Screenshot: String
        # @param Code: 状态码
        # @type Code: Integer
        # @param EnterpriseUid: 子公司
        # @type EnterpriseUid: String

        attr_accessor :CustomerId, :Url, :Title, :Screenshot, :Code, :EnterpriseUid

        def initialize(customerid=nil, url=nil, title=nil, screenshot=nil, code=nil, enterpriseuid=nil)
          @CustomerId = customerid
          @Url = url
          @Title = title
          @Screenshot = screenshot
          @Code = code
          @EnterpriseUid = enterpriseuid
        end

        def deserialize(params)
          @CustomerId = params['CustomerId']
          @Url = params['Url']
          @Title = params['Title']
          @Screenshot = params['Screenshot']
          @Code = params['Code']
          @EnterpriseUid = params['EnterpriseUid']
        end
      end

      # CreateManage返回参数结构体
      class CreateManageResponse < TencentCloud::Common::AbstractModel
        # @param Id: Id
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

      # CreatePort请求参数结构体
      class CreatePortRequest < TencentCloud::Common::AbstractModel
        # @param CustomerId: 企业Id
        # @type CustomerId: Integer
        # @param Port: 端口
        # @type Port: Integer
        # @param Asset: IP或域名地址
        # @type Asset: String
        # @param IsHighRisk: 是否高危
        # @type IsHighRisk: Boolean
        # @param EnterpriseUid: 子公司
        # @type EnterpriseUid: String
        # @param Banner: base64编码后的指纹
        # @type Banner: String
        # @param Ip: 解析的IP
        # @type Ip: String
        # @param App: 组件名称
        # @type App: String
        # @param Service: 服务名称
        # @type Service: String

        attr_accessor :CustomerId, :Port, :Asset, :IsHighRisk, :EnterpriseUid, :Banner, :Ip, :App, :Service

        def initialize(customerid=nil, port=nil, asset=nil, ishighrisk=nil, enterpriseuid=nil, banner=nil, ip=nil, app=nil, service=nil)
          @CustomerId = customerid
          @Port = port
          @Asset = asset
          @IsHighRisk = ishighrisk
          @EnterpriseUid = enterpriseuid
          @Banner = banner
          @Ip = ip
          @App = app
          @Service = service
        end

        def deserialize(params)
          @CustomerId = params['CustomerId']
          @Port = params['Port']
          @Asset = params['Asset']
          @IsHighRisk = params['IsHighRisk']
          @EnterpriseUid = params['EnterpriseUid']
          @Banner = params['Banner']
          @Ip = params['Ip']
          @App = params['App']
          @Service = params['Service']
        end
      end

      # CreatePort返回参数结构体
      class CreatePortResponse < TencentCloud::Common::AbstractModel
        # @param Id: Id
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

      # CreateScan请求参数结构体
      class CreateScanRequest < TencentCloud::Common::AbstractModel
        # @param VulId: <p>漏洞情报ID</p>
        # @type VulId: String
        # @param CustomerId: <p>企业ID</p>
        # @type CustomerId: Integer

        attr_accessor :VulId, :CustomerId

        def initialize(vulid=nil, customerid=nil)
          @VulId = vulid
          @CustomerId = customerid
        end

        def deserialize(params)
          @VulId = params['VulId']
          @CustomerId = params['CustomerId']
        end
      end

      # CreateScan返回参数结构体
      class CreateScanResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # CreateSeeds请求参数结构体
      class CreateSeedsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerId: <p>企业ID</p>
        # @type CustomerId: Integer
        # @param Ips: <p>ip种子数组</p>
        # @type Ips: Array
        # @param Icons: <p>icon种子数组</p>
        # @type Icons: Array
        # @param Domains: <p>主域名种子数组</p>
        # @type Domains: Array
        # @param Titles: <p>title种子数组</p>
        # @type Titles: Array
        # @param SubDomains: <p>子域名种子数组</p>
        # @type SubDomains: Array
        # @param Keywords: <p>关键词种子数组</p>
        # @type Keywords: Array
        # @param ParentCompanies: <p>母公司种子数组</p>
        # @type ParentCompanies: Array
        # @param KeywordPurposes: <p>关键词用途：leakage_code代码泄露/leakage_data其他泄露/wechat_applet微信小程序/wechat_official_account微信公众号，不填=全部用途</p>
        # @type KeywordPurposes: Array

        attr_accessor :CustomerId, :Ips, :Icons, :Domains, :Titles, :SubDomains, :Keywords, :ParentCompanies, :KeywordPurposes

        def initialize(customerid=nil, ips=nil, icons=nil, domains=nil, titles=nil, subdomains=nil, keywords=nil, parentcompanies=nil, keywordpurposes=nil)
          @CustomerId = customerid
          @Ips = ips
          @Icons = icons
          @Domains = domains
          @Titles = titles
          @SubDomains = subdomains
          @Keywords = keywords
          @ParentCompanies = parentcompanies
          @KeywordPurposes = keywordpurposes
        end

        def deserialize(params)
          @CustomerId = params['CustomerId']
          @Ips = params['Ips']
          @Icons = params['Icons']
          @Domains = params['Domains']
          @Titles = params['Titles']
          @SubDomains = params['SubDomains']
          @Keywords = params['Keywords']
          @ParentCompanies = params['ParentCompanies']
          @KeywordPurposes = params['KeywordPurposes']
        end
      end

      # CreateSeeds返回参数结构体
      class CreateSeedsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # CreateSubDomain请求参数结构体
      class CreateSubDomainRequest < TencentCloud::Common::AbstractModel
        # @param CustomerId: <p>企业Id</p>
        # @type CustomerId: Integer
        # @param SubDomain: <p>子域名</p>
        # @type SubDomain: String
        # @param Ip: <p>Ip</p>
        # @type Ip: String
        # @param Country: <p>国家</p>
        # @type Country: String
        # @param Province: <p>省</p>
        # @type Province: String
        # @param City: <p>城市</p>
        # @type City: String
        # @param Isp: <p>Isp</p>
        # @type Isp: String
        # @param EnterpriseUid: <p>子公司</p>
        # @type EnterpriseUid: String
        # @param DnsType: <p>DNS解析类型。A、AAAA、CNAME等</p>
        # @type DnsType: String
        # @param DnsValue: <p>DNS解析值。域名或者ip</p>
        # @type DnsValue: String

        attr_accessor :CustomerId, :SubDomain, :Ip, :Country, :Province, :City, :Isp, :EnterpriseUid, :DnsType, :DnsValue

        def initialize(customerid=nil, subdomain=nil, ip=nil, country=nil, province=nil, city=nil, isp=nil, enterpriseuid=nil, dnstype=nil, dnsvalue=nil)
          @CustomerId = customerid
          @SubDomain = subdomain
          @Ip = ip
          @Country = country
          @Province = province
          @City = city
          @Isp = isp
          @EnterpriseUid = enterpriseuid
          @DnsType = dnstype
          @DnsValue = dnsvalue
        end

        def deserialize(params)
          @CustomerId = params['CustomerId']
          @SubDomain = params['SubDomain']
          @Ip = params['Ip']
          @Country = params['Country']
          @Province = params['Province']
          @City = params['City']
          @Isp = params['Isp']
          @EnterpriseUid = params['EnterpriseUid']
          @DnsType = params['DnsType']
          @DnsValue = params['DnsValue']
        end
      end

      # CreateSubDomain返回参数结构体
      class CreateSubDomainResponse < TencentCloud::Common::AbstractModel
        # @param Id: <p>Id</p>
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

      # CreateSuspiciousAsset请求参数结构体
      class CreateSuspiciousAssetRequest < TencentCloud::Common::AbstractModel
        # @param CustomerId: 企业Id
        # @type CustomerId: Integer
        # @param Url: Url
        # @type Url: String
        # @param EnterpriseUid: 子公司
        # @type EnterpriseUid: String
        # @param Title: 标题
        # @type Title: String
        # @param Tags: 标签
        # @type Tags: String
        # @param Owner: 所属者
        # @type Owner: String
        # @param SourceType: 来源类型
        # @type SourceType: String
        # @param SourceValue: 来源值
        # @type SourceValue: String
        # @param Trusted: 是否信任
        # @type Trusted: Boolean

        attr_accessor :CustomerId, :Url, :EnterpriseUid, :Title, :Tags, :Owner, :SourceType, :SourceValue, :Trusted

        def initialize(customerid=nil, url=nil, enterpriseuid=nil, title=nil, tags=nil, owner=nil, sourcetype=nil, sourcevalue=nil, trusted=nil)
          @CustomerId = customerid
          @Url = url
          @EnterpriseUid = enterpriseuid
          @Title = title
          @Tags = tags
          @Owner = owner
          @SourceType = sourcetype
          @SourceValue = sourcevalue
          @Trusted = trusted
        end

        def deserialize(params)
          @CustomerId = params['CustomerId']
          @Url = params['Url']
          @EnterpriseUid = params['EnterpriseUid']
          @Title = params['Title']
          @Tags = params['Tags']
          @Owner = params['Owner']
          @SourceType = params['SourceType']
          @SourceValue = params['SourceValue']
          @Trusted = params['Trusted']
        end
      end

      # CreateSuspiciousAsset返回参数结构体
      class CreateSuspiciousAssetResponse < TencentCloud::Common::AbstractModel
        # @param Id: Id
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

      # CreateWechatApplet请求参数结构体
      class CreateWechatAppletRequest < TencentCloud::Common::AbstractModel
        # @param CustomerId: 企业Id
        # @type CustomerId: Integer
        # @param Name: 名称
        # @type Name: String
        # @param Logo: 图片地址
        # @type Logo: String
        # @param AccountId: 账号
        # @type AccountId: String
        # @param QrCode: 二维码
        # @type QrCode: String
        # @param Description: 描述
        # @type Description: String
        # @param EnterpriseUid: 子公司
        # @type EnterpriseUid: String
        # @param AccountAppid: 账号Appid
        # @type AccountAppid: String
        # @param RecordSubject: 认证主体
        # @type RecordSubject: String

        attr_accessor :CustomerId, :Name, :Logo, :AccountId, :QrCode, :Description, :EnterpriseUid, :AccountAppid, :RecordSubject

        def initialize(customerid=nil, name=nil, logo=nil, accountid=nil, qrcode=nil, description=nil, enterpriseuid=nil, accountappid=nil, recordsubject=nil)
          @CustomerId = customerid
          @Name = name
          @Logo = logo
          @AccountId = accountid
          @QrCode = qrcode
          @Description = description
          @EnterpriseUid = enterpriseuid
          @AccountAppid = accountappid
          @RecordSubject = recordsubject
        end

        def deserialize(params)
          @CustomerId = params['CustomerId']
          @Name = params['Name']
          @Logo = params['Logo']
          @AccountId = params['AccountId']
          @QrCode = params['QrCode']
          @Description = params['Description']
          @EnterpriseUid = params['EnterpriseUid']
          @AccountAppid = params['AccountAppid']
          @RecordSubject = params['RecordSubject']
        end
      end

      # CreateWechatApplet返回参数结构体
      class CreateWechatAppletResponse < TencentCloud::Common::AbstractModel
        # @param Id: Id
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

      # CreateWechatOfficialAccount请求参数结构体
      class CreateWechatOfficialAccountRequest < TencentCloud::Common::AbstractModel
        # @param CustomerId: 企业Id
        # @type CustomerId: Integer
        # @param Name: 名称
        # @type Name: String
        # @param Logo: 图片地址
        # @type Logo: String
        # @param AccountId: 账号
        # @type AccountId: String
        # @param QrCode: 二维码
        # @type QrCode: String
        # @param Description: 描述
        # @type Description: String
        # @param EnterpriseUid: 子公司
        # @type EnterpriseUid: String
        # @param RecordSubject: 认证主体
        # @type RecordSubject: String

        attr_accessor :CustomerId, :Name, :Logo, :AccountId, :QrCode, :Description, :EnterpriseUid, :RecordSubject

        def initialize(customerid=nil, name=nil, logo=nil, accountid=nil, qrcode=nil, description=nil, enterpriseuid=nil, recordsubject=nil)
          @CustomerId = customerid
          @Name = name
          @Logo = logo
          @AccountId = accountid
          @QrCode = qrcode
          @Description = description
          @EnterpriseUid = enterpriseuid
          @RecordSubject = recordsubject
        end

        def deserialize(params)
          @CustomerId = params['CustomerId']
          @Name = params['Name']
          @Logo = params['Logo']
          @AccountId = params['AccountId']
          @QrCode = params['QrCode']
          @Description = params['Description']
          @EnterpriseUid = params['EnterpriseUid']
          @RecordSubject = params['RecordSubject']
        end
      end

      # CreateWechatOfficialAccount返回参数结构体
      class CreateWechatOfficialAccountResponse < TencentCloud::Common::AbstractModel
        # @param Id: Id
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

      # 企业详情
      class Customer < TencentCloud::Common::AbstractModel
        # @param Id: <p>企业ID</p>
        # @type Id: Integer
        # @param Name: <p>企业名称</p>
        # @type Name: String
        # @param Percent: <p>股权占比</p>
        # @type Percent: Integer
        # @param ScanType: <p>资产收集、漏洞信息、弱口令、目录爆破、暗网泄露、Github泄露、文库网盘泄露、敏感信息泄露，其中资产收集必包含，多个用英文逗号隔离，例如：资产收集,漏洞信息</p>
        # @type ScanType: String
        # @param Creator: <p>创建账号</p>
        # @type Creator: String
        # @param AppId: <p>腾讯云客户AppId</p>
        # @type AppId: Integer
        # @param Uin: <p>腾讯云客户Uin</p>
        # @type Uin: String
        # @param CreateAt: <p>创建时间</p>
        # @type CreateAt: String
        # @param UpdateAt: <p>更新时间</p>
        # @type UpdateAt: String
        # @param ScanCron: <p>周期测绘时间</p>
        # @type ScanCron: String
        # @param EnableCron: <p>是否启用周期测绘</p>
        # @type EnableCron: Boolean
        # @param EnableScanSubEnterprise: <p>是否扫描子公司</p>
        # @type EnableScanSubEnterprise: Boolean
        # @param EnableAuth: <p>是否授权</p>
        # @type EnableAuth: Boolean
        # @param AuthStartAt: <p>授权开始时间</p>
        # @type AuthStartAt: String
        # @param AuthEndAt: <p>授权结束时间</p>
        # @type AuthEndAt: String
        # @param AuthFile: <p>授权文件id</p>
        # @type AuthFile: String
        # @param ScanTime: <p>测绘时间配置项</p>
        # @type ScanTime: String
        # @param Icon: <p>图标</p>
        # @type Icon: String
        # @param Keywords: <p>关键字</p>
        # @type Keywords: String
        # @param Qps: <p>Qps设置，10-500，默认100</p>
        # @type Qps: Integer
        # @param SubCompanyLevel: <p>子公司拓展层次</p>
        # @type SubCompanyLevel: Integer
        # @param IsIncludeFullScan: <p>是否包含完整扫描</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsIncludeFullScan: Boolean
        # @param EnableGroupMemberDiscovered: <p>是否识别集团成员</p>
        # @type EnableGroupMemberDiscovered: Boolean
        # @param SingleIPTaskLimit: <p>单 IP 任务并发数，默认 1，下限 1，保守值 3，上限 10</p>
        # @type SingleIPTaskLimit: Integer
        # @param PortScanQps: <p>端口扫描 QPS，默认 100，下限 10，保守值 200，上限 5000</p>
        # @type PortScanQps: Integer
        # @param ScanPriority: <p>扫描优先级配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScanPriority: :class:`Tencentcloud::Ctem.v20231128.models.ScanPriorityDisplay`

        attr_accessor :Id, :Name, :Percent, :ScanType, :Creator, :AppId, :Uin, :CreateAt, :UpdateAt, :ScanCron, :EnableCron, :EnableScanSubEnterprise, :EnableAuth, :AuthStartAt, :AuthEndAt, :AuthFile, :ScanTime, :Icon, :Keywords, :Qps, :SubCompanyLevel, :IsIncludeFullScan, :EnableGroupMemberDiscovered, :SingleIPTaskLimit, :PortScanQps, :ScanPriority

        def initialize(id=nil, name=nil, percent=nil, scantype=nil, creator=nil, appid=nil, uin=nil, createat=nil, updateat=nil, scancron=nil, enablecron=nil, enablescansubenterprise=nil, enableauth=nil, authstartat=nil, authendat=nil, authfile=nil, scantime=nil, icon=nil, keywords=nil, qps=nil, subcompanylevel=nil, isincludefullscan=nil, enablegroupmemberdiscovered=nil, singleiptasklimit=nil, portscanqps=nil, scanpriority=nil)
          @Id = id
          @Name = name
          @Percent = percent
          @ScanType = scantype
          @Creator = creator
          @AppId = appid
          @Uin = uin
          @CreateAt = createat
          @UpdateAt = updateat
          @ScanCron = scancron
          @EnableCron = enablecron
          @EnableScanSubEnterprise = enablescansubenterprise
          @EnableAuth = enableauth
          @AuthStartAt = authstartat
          @AuthEndAt = authendat
          @AuthFile = authfile
          @ScanTime = scantime
          @Icon = icon
          @Keywords = keywords
          @Qps = qps
          @SubCompanyLevel = subcompanylevel
          @IsIncludeFullScan = isincludefullscan
          @EnableGroupMemberDiscovered = enablegroupmemberdiscovered
          @SingleIPTaskLimit = singleiptasklimit
          @PortScanQps = portscanqps
          @ScanPriority = scanpriority
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Percent = params['Percent']
          @ScanType = params['ScanType']
          @Creator = params['Creator']
          @AppId = params['AppId']
          @Uin = params['Uin']
          @CreateAt = params['CreateAt']
          @UpdateAt = params['UpdateAt']
          @ScanCron = params['ScanCron']
          @EnableCron = params['EnableCron']
          @EnableScanSubEnterprise = params['EnableScanSubEnterprise']
          @EnableAuth = params['EnableAuth']
          @AuthStartAt = params['AuthStartAt']
          @AuthEndAt = params['AuthEndAt']
          @AuthFile = params['AuthFile']
          @ScanTime = params['ScanTime']
          @Icon = params['Icon']
          @Keywords = params['Keywords']
          @Qps = params['Qps']
          @SubCompanyLevel = params['SubCompanyLevel']
          @IsIncludeFullScan = params['IsIncludeFullScan']
          @EnableGroupMemberDiscovered = params['EnableGroupMemberDiscovered']
          @SingleIPTaskLimit = params['SingleIPTaskLimit']
          @PortScanQps = params['PortScanQps']
          unless params['ScanPriority'].nil?
            @ScanPriority = ScanPriorityDisplay.new
            @ScanPriority.deserialize(params['ScanPriority'])
          end
        end
      end

      # DeleteApps请求参数结构体
      class DeleteAppsRequest < TencentCloud::Common::AbstractModel
        # @param Ids: ID列表
        # @type Ids: Array

        attr_accessor :Ids

        def initialize(ids=nil)
          @Ids = ids
        end

        def deserialize(params)
          @Ids = params['Ids']
        end
      end

      # DeleteApps返回参数结构体
      class DeleteAppsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteAssets请求参数结构体
      class DeleteAssetsRequest < TencentCloud::Common::AbstractModel
        # @param Ids: ID列表
        # @type Ids: Array

        attr_accessor :Ids

        def initialize(ids=nil)
          @Ids = ids
        end

        def deserialize(params)
          @Ids = params['Ids']
        end
      end

      # DeleteAssets返回参数结构体
      class DeleteAssetsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteDomains请求参数结构体
      class DeleteDomainsRequest < TencentCloud::Common::AbstractModel
        # @param Ids: ID列表
        # @type Ids: Array

        attr_accessor :Ids

        def initialize(ids=nil)
          @Ids = ids
        end

        def deserialize(params)
          @Ids = params['Ids']
        end
      end

      # DeleteDomains返回参数结构体
      class DeleteDomainsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteEnterprises请求参数结构体
      class DeleteEnterprisesRequest < TencentCloud::Common::AbstractModel
        # @param Ids: ID列表
        # @type Ids: Array

        attr_accessor :Ids

        def initialize(ids=nil)
          @Ids = ids
        end

        def deserialize(params)
          @Ids = params['Ids']
        end
      end

      # DeleteEnterprises返回参数结构体
      class DeleteEnterprisesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteHttps请求参数结构体
      class DeleteHttpsRequest < TencentCloud::Common::AbstractModel
        # @param Ids: ID列表
        # @type Ids: Array
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean

        attr_accessor :Ids, :CustomerIdList, :IsAggregation

        def initialize(ids=nil, customeridlist=nil, isaggregation=nil)
          @Ids = ids
          @CustomerIdList = customeridlist
          @IsAggregation = isaggregation
        end

        def deserialize(params)
          @Ids = params['Ids']
          @CustomerIdList = params['CustomerIdList']
          @IsAggregation = params['IsAggregation']
        end
      end

      # DeleteHttps返回参数结构体
      class DeleteHttpsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteManages请求参数结构体
      class DeleteManagesRequest < TencentCloud::Common::AbstractModel
        # @param Ids: ID列表
        # @type Ids: Array
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean

        attr_accessor :Ids, :CustomerIdList, :IsAggregation

        def initialize(ids=nil, customeridlist=nil, isaggregation=nil)
          @Ids = ids
          @CustomerIdList = customeridlist
          @IsAggregation = isaggregation
        end

        def deserialize(params)
          @Ids = params['Ids']
          @CustomerIdList = params['CustomerIdList']
          @IsAggregation = params['IsAggregation']
        end
      end

      # DeleteManages返回参数结构体
      class DeleteManagesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeletePorts请求参数结构体
      class DeletePortsRequest < TencentCloud::Common::AbstractModel
        # @param Ids: ID列表
        # @type Ids: Array
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean

        attr_accessor :Ids, :CustomerIdList, :IsAggregation

        def initialize(ids=nil, customeridlist=nil, isaggregation=nil)
          @Ids = ids
          @CustomerIdList = customeridlist
          @IsAggregation = isaggregation
        end

        def deserialize(params)
          @Ids = params['Ids']
          @CustomerIdList = params['CustomerIdList']
          @IsAggregation = params['IsAggregation']
        end
      end

      # DeletePorts返回参数结构体
      class DeletePortsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteSeeds请求参数结构体
      class DeleteSeedsRequest < TencentCloud::Common::AbstractModel
        # @param Ids: ID列表
        # @type Ids: Array

        attr_accessor :Ids

        def initialize(ids=nil)
          @Ids = ids
        end

        def deserialize(params)
          @Ids = params['Ids']
        end
      end

      # DeleteSeeds返回参数结构体
      class DeleteSeedsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteSubDomains请求参数结构体
      class DeleteSubDomainsRequest < TencentCloud::Common::AbstractModel
        # @param Ids: ID列表
        # @type Ids: Array
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean

        attr_accessor :Ids, :CustomerIdList, :IsAggregation

        def initialize(ids=nil, customeridlist=nil, isaggregation=nil)
          @Ids = ids
          @CustomerIdList = customeridlist
          @IsAggregation = isaggregation
        end

        def deserialize(params)
          @Ids = params['Ids']
          @CustomerIdList = params['CustomerIdList']
          @IsAggregation = params['IsAggregation']
        end
      end

      # DeleteSubDomains返回参数结构体
      class DeleteSubDomainsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteSuspiciousAssets请求参数结构体
      class DeleteSuspiciousAssetsRequest < TencentCloud::Common::AbstractModel
        # @param Ids: ID列表
        # @type Ids: Array
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean

        attr_accessor :Ids, :CustomerIdList, :IsAggregation

        def initialize(ids=nil, customeridlist=nil, isaggregation=nil)
          @Ids = ids
          @CustomerIdList = customeridlist
          @IsAggregation = isaggregation
        end

        def deserialize(params)
          @Ids = params['Ids']
          @CustomerIdList = params['CustomerIdList']
          @IsAggregation = params['IsAggregation']
        end
      end

      # DeleteSuspiciousAssets返回参数结构体
      class DeleteSuspiciousAssetsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteWechatApplets请求参数结构体
      class DeleteWechatAppletsRequest < TencentCloud::Common::AbstractModel
        # @param Ids: ID列表
        # @type Ids: Array

        attr_accessor :Ids

        def initialize(ids=nil)
          @Ids = ids
        end

        def deserialize(params)
          @Ids = params['Ids']
        end
      end

      # DeleteWechatApplets返回参数结构体
      class DeleteWechatAppletsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteWechatOfficialAccounts请求参数结构体
      class DeleteWechatOfficialAccountsRequest < TencentCloud::Common::AbstractModel
        # @param Ids: ID列表
        # @type Ids: Array

        attr_accessor :Ids

        def initialize(ids=nil)
          @Ids = ids
        end

        def deserialize(params)
          @Ids = params['Ids']
        end
      end

      # DeleteWechatOfficialAccounts返回参数结构体
      class DeleteWechatOfficialAccountsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DescribeApiSecs请求参数结构体
      class DescribeApiSecsRequest < TencentCloud::Common::AbstractModel
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param CustomerId: <p>企业ID</p>
        # @type CustomerId: Integer
        # @param OrderBy: <p>排序方式</p>
        # @type OrderBy: String

        attr_accessor :IsAggregation, :Offset, :Limit, :Ignored, :UpdateAtEnd, :CreateAtEnd, :UpdateAtStart, :CreateAtStart, :Format, :IsNew, :CustomerIdList, :EnterpriseUidList, :Filters, :CustomerId, :OrderBy

        def initialize(isaggregation=nil, offset=nil, limit=nil, ignored=nil, updateatend=nil, createatend=nil, updateatstart=nil, createatstart=nil, format=nil, isnew=nil, customeridlist=nil, enterpriseuidlist=nil, filters=nil, customerid=nil, orderby=nil)
          @IsAggregation = isaggregation
          @Offset = offset
          @Limit = limit
          @Ignored = ignored
          @UpdateAtEnd = updateatend
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @CreateAtStart = createatstart
          @Format = format
          @IsNew = isnew
          @CustomerIdList = customeridlist
          @EnterpriseUidList = enterpriseuidlist
          @Filters = filters
          @CustomerId = customerid
          @OrderBy = orderby
        end

        def deserialize(params)
          @IsAggregation = params['IsAggregation']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Ignored = params['Ignored']
          @UpdateAtEnd = params['UpdateAtEnd']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @CreateAtStart = params['CreateAtStart']
          @Format = params['Format']
          @IsNew = params['IsNew']
          @CustomerIdList = params['CustomerIdList']
          @EnterpriseUidList = params['EnterpriseUidList']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @CustomerId = params['CustomerId']
          @OrderBy = params['OrderBy']
        end
      end

      # DescribeApiSecs返回参数结构体
      class DescribeApiSecsResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>总数</p>
        # @type Total: Integer
        # @param List: <p>API安全数组</p>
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
              displayapisec_tmp = DisplayApiSec.new
              displayapisec_tmp.deserialize(i)
              @List << displayapisec_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeApps请求参数结构体
      class DescribeAppsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :EnterpriseUidList, :IsNew, :CustomerId, :Limit, :Offset, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, enterpriseuidlist=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @EnterpriseUidList = enterpriseuidlist
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @EnterpriseUidList = params['EnterpriseUidList']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeApps返回参数结构体
      class DescribeAppsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 移动资产数组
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
              displayapp_tmp = DisplayApp.new
              displayapp_tmp.deserialize(i)
              @List << displayapp_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAssets请求参数结构体
      class DescribeAssetsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeAssets返回参数结构体
      class DescribeAssetsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 主机资产数组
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
              displayasset_tmp = DisplayAsset.new
              displayasset_tmp.deserialize(i)
              @List << displayasset_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBannerAssetData请求参数结构体
      class DescribeBannerAssetDataRequest < TencentCloud::Common::AbstractModel
        # @param VulId: <p>漏洞情报ID</p>
        # @type VulId: String
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer

        attr_accessor :VulId, :Offset, :Limit

        def initialize(vulid=nil, offset=nil, limit=nil)
          @VulId = vulid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @VulId = params['VulId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeBannerAssetData返回参数结构体
      class DescribeBannerAssetDataResponse < TencentCloud::Common::AbstractModel
        # @param List: <p>数组</p>
        # @type List: Array
        # @param Total: <p>总数</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :List, :Total, :RequestId

        def initialize(list=nil, total=nil, requestid=nil)
          @List = list
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              intelligenceresult_tmp = IntelligenceResult.new
              intelligenceresult_tmp.deserialize(i)
              @List << intelligenceresult_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeConfigs请求参数结构体
      class DescribeConfigsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean
        # @param OrderBy: 支持按照响应长度排序，例如：+ContentLength或-ContentLength，+是递增，-是递减
        # @type OrderBy: String

        attr_accessor :CustomerIdList, :IsAggregation, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored, :OrderBy

        def initialize(customeridlist=nil, isaggregation=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil, orderby=nil)
          @CustomerIdList = customeridlist
          @IsAggregation = isaggregation
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
          @OrderBy = orderby
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsAggregation = params['IsAggregation']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
          @OrderBy = params['OrderBy']
        end
      end

      # DescribeConfigs返回参数结构体
      class DescribeConfigsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
        # @type List: Array
        # @param AllConfigNum: 全部路径数量
        # @type AllConfigNum: Integer
        # @param HighRiskConfigNum: 高风险路径数量
        # @type HighRiskConfigNum: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :List, :AllConfigNum, :HighRiskConfigNum, :RequestId

        def initialize(total=nil, list=nil, allconfignum=nil, highriskconfignum=nil, requestid=nil)
          @Total = total
          @List = list
          @AllConfigNum = allconfignum
          @HighRiskConfigNum = highriskconfignum
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              displayconfig_tmp = DisplayConfig.new
              displayconfig_tmp.deserialize(i)
              @List << displayconfig_tmp
            end
          end
          @AllConfigNum = params['AllConfigNum']
          @HighRiskConfigNum = params['HighRiskConfigNum']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCustomers请求参数结构体
      class DescribeCustomersRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Keyword: <p>企业名称模糊搜索</p>
        # @type Keyword: String

        attr_accessor :Limit, :Offset, :Filters, :Keyword

        def initialize(limit=nil, offset=nil, filters=nil, keyword=nil)
          @Limit = limit
          @Offset = offset
          @Filters = filters
          @Keyword = keyword
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Keyword = params['Keyword']
        end
      end

      # DescribeCustomers返回参数结构体
      class DescribeCustomersResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>总数</p>
        # @type Total: Integer
        # @param List: <p>企业列表</p>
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
              customer_tmp = Customer.new
              customer_tmp.deserialize(i)
              @List << customer_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDarkWebs请求参数结构体
      class DescribeDarkWebsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeDarkWebs返回参数结构体
      class DescribeDarkWebsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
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
              displaydarkweb_tmp = DisplayDarkWeb.new
              displaydarkweb_tmp.deserialize(i)
              @List << displaydarkweb_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDomains请求参数结构体
      class DescribeDomainsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeDomains返回参数结构体
      class DescribeDomainsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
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
              displaydomain_tmp = DisplayDomain.new
              displaydomain_tmp.deserialize(i)
              @List << displaydomain_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeEnterprises请求参数结构体
      class DescribeEnterprisesRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean
        # @param IsShowStatistics: 是否展示统计数据
        # @type IsShowStatistics: Boolean

        attr_accessor :CustomerIdList, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored, :IsShowStatistics

        def initialize(customeridlist=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil, isshowstatistics=nil)
          @CustomerIdList = customeridlist
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
          @IsShowStatistics = isshowstatistics
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
          @IsShowStatistics = params['IsShowStatistics']
        end
      end

      # DescribeEnterprises返回参数结构体
      class DescribeEnterprisesResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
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
              displayenterprise_tmp = DisplayEnterprise.new
              displayenterprise_tmp.deserialize(i)
              @List << displayenterprise_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeFakeApps请求参数结构体
      class DescribeFakeAppsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeFakeApps返回参数结构体
      class DescribeFakeAppsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 仿冒应用
        # 注意：此字段可能返回 null，表示取不到有效值。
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
              displayfakeapp_tmp = DisplayFakeApp.new
              displayfakeapp_tmp.deserialize(i)
              @List << displayfakeapp_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeFakeMiniPrograms请求参数结构体
      class DescribeFakeMiniProgramsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeFakeMiniPrograms返回参数结构体
      class DescribeFakeMiniProgramsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 仿冒小程序
        # 注意：此字段可能返回 null，表示取不到有效值。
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
              displayfakeminiprogram_tmp = DisplayFakeMiniProgram.new
              displayfakeminiprogram_tmp.deserialize(i)
              @List << displayfakeminiprogram_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeFakeWebsites请求参数结构体
      class DescribeFakeWebsitesRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeFakeWebsites返回参数结构体
      class DescribeFakeWebsitesResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 仿冒网站
        # 注意：此字段可能返回 null，表示取不到有效值。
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
              displayfakewebsite_tmp = DisplayFakeWebsite.new
              displayfakewebsite_tmp.deserialize(i)
              @List << displayfakewebsite_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeFakeWechatOfficials请求参数结构体
      class DescribeFakeWechatOfficialsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeFakeWechatOfficials返回参数结构体
      class DescribeFakeWechatOfficialsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 仿冒公众号
        # 注意：此字段可能返回 null，表示取不到有效值。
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
              displayfakewechatofficial_tmp = DisplayFakeWechatOfficial.new
              displayfakewechatofficial_tmp.deserialize(i)
              @List << displayfakewechatofficial_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeGithubs请求参数结构体
      class DescribeGithubsRequest < TencentCloud::Common::AbstractModel
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeGithubs返回参数结构体
      class DescribeGithubsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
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
              displaygithub_tmp = DisplayGithub.new
              displaygithub_tmp.deserialize(i)
              @List << displaygithub_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeHttps请求参数结构体
      class DescribeHttpsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean
        # @param IsShowChange: 是否显示变更
        # @type IsShowChange: Boolean
        # @param HasExpirationRisk: 是否仅显示过期风险资产
        # @type HasExpirationRisk: Boolean
        # @param OnlyOffline: 是否只查询离线网站
        # @type OnlyOffline: Boolean

        attr_accessor :CustomerIdList, :IsAggregation, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored, :IsShowChange, :HasExpirationRisk, :OnlyOffline

        def initialize(customeridlist=nil, isaggregation=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil, isshowchange=nil, hasexpirationrisk=nil, onlyoffline=nil)
          @CustomerIdList = customeridlist
          @IsAggregation = isaggregation
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
          @IsShowChange = isshowchange
          @HasExpirationRisk = hasexpirationrisk
          @OnlyOffline = onlyoffline
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsAggregation = params['IsAggregation']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
          @IsShowChange = params['IsShowChange']
          @HasExpirationRisk = params['HasExpirationRisk']
          @OnlyOffline = params['OnlyOffline']
        end
      end

      # DescribeHttps返回参数结构体
      class DescribeHttpsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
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
              displayhttp_tmp = DisplayHttp.new
              displayhttp_tmp.deserialize(i)
              @List << displayhttp_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeIntelligences请求参数结构体
      class DescribeIntelligencesRequest < TencentCloud::Common::AbstractModel
        # @param CustomerId: <p>企业ID</p>
        # @type CustomerId: Integer
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param IsActual: <p>是否筛选有效情报</p>
        # @type IsActual: Boolean

        attr_accessor :CustomerId, :Filters, :Limit, :Offset, :IsActual

        def initialize(customerid=nil, filters=nil, limit=nil, offset=nil, isactual=nil)
          @CustomerId = customerid
          @Filters = filters
          @Limit = limit
          @Offset = offset
          @IsActual = isactual
        end

        def deserialize(params)
          @CustomerId = params['CustomerId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Limit = params['Limit']
          @Offset = params['Offset']
          @IsActual = params['IsActual']
        end
      end

      # DescribeIntelligences返回参数结构体
      class DescribeIntelligencesResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>总数</p>
        # @type Total: Integer
        # @param List: <p>数组</p>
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
              intelligencedesc_tmp = IntelligenceDesc.new
              intelligencedesc_tmp.deserialize(i)
              @List << intelligencedesc_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeJobRecordDetails请求参数结构体
      class DescribeJobRecordDetailsRequest < TencentCloud::Common::AbstractModel
        # @param Module: <p>数据类型，包括：enterprise(企业架构)，domain(主域名)，sub_domain(子域名)，asset(主机资产)，port(端口服务)，http(网站资产)，vul(漏洞信息)，app(APP)，wechat_applet(微信小程序)，wechat_official_account(微信公众号)，github(Github泄露)，manage(后台识别)，config(目录爆破)，dark_web(暗网泄露)，net_disk(文库网盘泄露)，social_engineering(员工信息)，supply_chain(供应链信息)，weak_password(弱口令)，sensitive_info(敏感信息泄露)，suspicious_asset(影子资产)</p>
        # @type Module: String
        # @param Id: <p>结果id</p>
        # @type Id: Integer
        # @param JobRecordId: <p>任务id</p>
        # @type JobRecordId: Integer

        attr_accessor :Module, :Id, :JobRecordId

        def initialize(_module=nil, id=nil, jobrecordid=nil)
          @Module = _module
          @Id = id
          @JobRecordId = jobrecordid
        end

        def deserialize(params)
          @Module = params['Module']
          @Id = params['Id']
          @JobRecordId = params['JobRecordId']
        end
      end

      # DescribeJobRecordDetails返回参数结构体
      class DescribeJobRecordDetailsResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>总数</p>
        # @type Total: Integer
        # @param List: <p>数组</p>
        # @type List: Array
        # @param EnterpriseEquityPath: <p>持股路径</p>
        # @type EnterpriseEquityPath: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :List, :EnterpriseEquityPath, :RequestId

        def initialize(total=nil, list=nil, enterpriseequitypath=nil, requestid=nil)
          @Total = total
          @List = list
          @EnterpriseEquityPath = enterpriseequitypath
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              displayjobrecorddetail_tmp = DisplayJobRecordDetail.new
              displayjobrecorddetail_tmp.deserialize(i)
              @List << displayjobrecorddetail_tmp
            end
          end
          unless params['EnterpriseEquityPath'].nil?
            @EnterpriseEquityPath = []
            params['EnterpriseEquityPath'].each do |i|
              equity_tmp = Equity.new
              equity_tmp.deserialize(i)
              @EnterpriseEquityPath << equity_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeJobRecords请求参数结构体
      class DescribeJobRecordsRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param Filters: 查询数组
        # @type Filters: Array

        attr_accessor :Limit, :Offset, :Filters

        def initialize(limit=nil, offset=nil, filters=nil)
          @Limit = limit
          @Offset = offset
          @Filters = filters
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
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

      # DescribeJobRecords返回参数结构体
      class DescribeJobRecordsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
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
              displayjobrecord_tmp = DisplayJobRecord.new
              displayjobrecord_tmp.deserialize(i)
              @List << displayjobrecord_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLeakageCodes请求参数结构体
      class DescribeLeakageCodesRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsAggregation, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isaggregation=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsAggregation = isaggregation
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsAggregation = params['IsAggregation']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeLeakageCodes返回参数结构体
      class DescribeLeakageCodesResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
        # 注意：此字段可能返回 null，表示取不到有效值。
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
              displayleakagecode_tmp = DisplayLeakageCode.new
              displayleakagecode_tmp.deserialize(i)
              @List << displayleakagecode_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLeakageDatas请求参数结构体
      class DescribeLeakageDatasRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsAggregation, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isaggregation=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsAggregation = isaggregation
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsAggregation = params['IsAggregation']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeLeakageDatas返回参数结构体
      class DescribeLeakageDatasResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
        # 注意：此字段可能返回 null，表示取不到有效值。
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
              displayleakagedata_tmp = DisplayLeakageData.new
              displayleakagedata_tmp.deserialize(i)
              @List << displayleakagedata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLeakageEmails请求参数结构体
      class DescribeLeakageEmailsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsAggregation, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isaggregation=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsAggregation = isaggregation
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsAggregation = params['IsAggregation']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeLeakageEmails返回参数结构体
      class DescribeLeakageEmailsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
        # 注意：此字段可能返回 null，表示取不到有效值。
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
              displayleakageemail_tmp = DisplayLeakageEmail.new
              displayleakageemail_tmp.deserialize(i)
              @List << displayleakageemail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeManages请求参数结构体
      class DescribeManagesRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsAggregation, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isaggregation=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsAggregation = isaggregation
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsAggregation = params['IsAggregation']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeManages返回参数结构体
      class DescribeManagesResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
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
              displaymanage_tmp = DisplayManage.new
              displaymanage_tmp.deserialize(i)
              @List << displaymanage_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeNetDisks请求参数结构体
      class DescribeNetDisksRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeNetDisks返回参数结构体
      class DescribeNetDisksResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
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
              displaynetdisk_tmp = DisplayNetDisk.new
              displaynetdisk_tmp.deserialize(i)
              @List << displaynetdisk_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePocAssetData请求参数结构体
      class DescribePocAssetDataRequest < TencentCloud::Common::AbstractModel
        # @param VulId: <p>漏洞情报ID</p>
        # @type VulId: String
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer

        attr_accessor :VulId, :Limit, :Offset

        def initialize(vulid=nil, limit=nil, offset=nil)
          @VulId = vulid
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @VulId = params['VulId']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribePocAssetData返回参数结构体
      class DescribePocAssetDataResponse < TencentCloud::Common::AbstractModel
        # @param List: <p>数组</p>
        # @type List: Array
        # @param Total: <p>总数</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :List, :Total, :RequestId

        def initialize(list=nil, total=nil, requestid=nil)
          @List = list
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              intelligenceresult_tmp = IntelligenceResult.new
              intelligenceresult_tmp.deserialize(i)
              @List << intelligenceresult_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribePorts请求参数结构体
      class DescribePortsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsAggregation, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isaggregation=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsAggregation = isaggregation
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsAggregation = params['IsAggregation']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribePorts返回参数结构体
      class DescribePortsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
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
              displayport_tmp = DisplayPort.new
              displayport_tmp.deserialize(i)
              @List << displayport_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSeeds请求参数结构体
      class DescribeSeedsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Filters: 查询数组
        # @type Filters: Array

        attr_accessor :CustomerId, :CreateAtStart, :CreateAtEnd, :Offset, :Limit, :Filters

        def initialize(customerid=nil, createatstart=nil, createatend=nil, offset=nil, limit=nil, filters=nil)
          @CustomerId = customerid
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @CustomerId = params['CustomerId']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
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

      # DescribeSeeds返回参数结构体
      class DescribeSeedsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 种子列表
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
              displayseed_tmp = DisplaySeed.new
              displayseed_tmp.deserialize(i)
              @List << displayseed_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSensitiveInfos请求参数结构体
      class DescribeSensitiveInfosRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsAggregation, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isaggregation=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsAggregation = isaggregation
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsAggregation = params['IsAggregation']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeSensitiveInfos返回参数结构体
      class DescribeSensitiveInfosResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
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
              displaysensitiveinfo_tmp = DisplaySensitiveInfo.new
              displaysensitiveinfo_tmp.deserialize(i)
              @List << displaysensitiveinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSubDomains请求参数结构体
      class DescribeSubDomainsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean
        # @param OnlyOffline: 是否只查询离线子域名
        # @type OnlyOffline: Boolean

        attr_accessor :CustomerIdList, :IsNew, :CustomerId, :IsAggregation, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored, :OnlyOffline

        def initialize(customeridlist=nil, isnew=nil, customerid=nil, isaggregation=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil, onlyoffline=nil)
          @CustomerIdList = customeridlist
          @IsNew = isnew
          @CustomerId = customerid
          @IsAggregation = isaggregation
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
          @OnlyOffline = onlyoffline
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @IsAggregation = params['IsAggregation']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
          @OnlyOffline = params['OnlyOffline']
        end
      end

      # DescribeSubDomains返回参数结构体
      class DescribeSubDomainsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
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
              displaysubdomain_tmp = DisplaySubDomain.new
              displaysubdomain_tmp.deserialize(i)
              @List << displaysubdomain_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSuspiciousAssets请求参数结构体
      class DescribeSuspiciousAssetsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsAggregation, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isaggregation=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsAggregation = isaggregation
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsAggregation = params['IsAggregation']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeSuspiciousAssets返回参数结构体
      class DescribeSuspiciousAssetsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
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
              displaysuspiciousasset_tmp = DisplaySuspiciousAsset.new
              displaysuspiciousasset_tmp.deserialize(i)
              @List << displaysuspiciousasset_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeVuls请求参数结构体
      class DescribeVulsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeVuls返回参数结构体
      class DescribeVulsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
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
              displayvul_tmp = DisplayVul.new
              displayvul_tmp.deserialize(i)
              @List << displayvul_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeWeakPasswords请求参数结构体
      class DescribeWeakPasswordsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeWeakPasswords返回参数结构体
      class DescribeWeakPasswordsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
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
              displayweakpassword_tmp = DisplayWeakPassword.new
              displayweakpassword_tmp.deserialize(i)
              @List << displayweakpassword_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeWechatApplets请求参数结构体
      class DescribeWechatAppletsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :CustomerId, :IsNew, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, customerid=nil, isnew=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @CustomerId = customerid
          @IsNew = isnew
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @CustomerId = params['CustomerId']
          @IsNew = params['IsNew']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeWechatApplets返回参数结构体
      class DescribeWechatAppletsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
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
              displaywechatapplet_tmp = DisplayWechatApplet.new
              displaywechatapplet_tmp.deserialize(i)
              @List << displaywechatapplet_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeWechatOfficialAccounts请求参数结构体
      class DescribeWechatOfficialAccountsRequest < TencentCloud::Common::AbstractModel
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsNew: 是否新增数据
        # @type IsNew: Boolean
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param EnterpriseUidList: 子公司ID列表
        # @type EnterpriseUidList: Array
        # @param Format: 数据输出格式：json、file，默认不填为json
        # @type Format: String
        # @param CreateAtStart: 创建时间-开始
        # @type CreateAtStart: String
        # @param CreateAtEnd: 创建时间-结束
        # @type CreateAtEnd: String
        # @param UpdateAtStart: 更新时间-开始
        # @type UpdateAtStart: String
        # @param UpdateAtEnd: 更新时间-结束
        # @type UpdateAtEnd: String
        # @param Filters: 查询数组
        # @type Filters: Array
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean

        attr_accessor :CustomerIdList, :IsNew, :CustomerId, :Limit, :Offset, :EnterpriseUidList, :Format, :CreateAtStart, :CreateAtEnd, :UpdateAtStart, :UpdateAtEnd, :Filters, :Ignored

        def initialize(customeridlist=nil, isnew=nil, customerid=nil, limit=nil, offset=nil, enterpriseuidlist=nil, format=nil, createatstart=nil, createatend=nil, updateatstart=nil, updateatend=nil, filters=nil, ignored=nil)
          @CustomerIdList = customeridlist
          @IsNew = isnew
          @CustomerId = customerid
          @Limit = limit
          @Offset = offset
          @EnterpriseUidList = enterpriseuidlist
          @Format = format
          @CreateAtStart = createatstart
          @CreateAtEnd = createatend
          @UpdateAtStart = updateatstart
          @UpdateAtEnd = updateatend
          @Filters = filters
          @Ignored = ignored
        end

        def deserialize(params)
          @CustomerIdList = params['CustomerIdList']
          @IsNew = params['IsNew']
          @CustomerId = params['CustomerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @EnterpriseUidList = params['EnterpriseUidList']
          @Format = params['Format']
          @CreateAtStart = params['CreateAtStart']
          @CreateAtEnd = params['CreateAtEnd']
          @UpdateAtStart = params['UpdateAtStart']
          @UpdateAtEnd = params['UpdateAtEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Ignored = params['Ignored']
        end
      end

      # DescribeWechatOfficialAccounts返回参数结构体
      class DescribeWechatOfficialAccountsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param List: 数组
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
              displaywechatofficialaccount_tmp = DisplayWechatOfficialAccount.new
              displaywechatofficialaccount_tmp.deserialize(i)
              @List << displaywechatofficialaccount_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # API安全详情
      class DisplayApiSec < TencentCloud::Common::AbstractModel
        # @param Id: <p>主键ID</p>
        # @type Id: Integer
        # @param DisplayToolCommon: <p>公共字段</p>
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Url: <p>Url</p>
        # @type Url: String
        # @param Host: <p>Host地址</p>
        # @type Host: String
        # @param Path: <p>Path路径</p>
        # @type Path: String
        # @param Method: <p>方法：POST、GET、DELETE等</p>
        # @type Method: String
        # @param Status: <p>修复状态：unrepaired:未修复，repaired:已修复, ignore:已忽略,checking:复测中</p>
        # @type Status: String
        # @param Code: <p>状态码</p>
        # @type Code: Integer
        # @param Request: <p>请求体</p>
        # @type Request: String
        # @param Response: <p>响应体</p>
        # @type Response: String
        # @param IsRiskAPI: <p>是否风险API</p>
        # @type IsRiskAPI: Boolean
        # @param AggregationCount: <p>聚合视角下该组真实子项总数；非聚合视角为 0</p>
        # @type AggregationCount: Integer
        # @param LastCheckTime: <p>最近复测时间</p>
        # @type LastCheckTime: String

        attr_accessor :Id, :DisplayToolCommon, :Url, :Host, :Path, :Method, :Status, :Code, :Request, :Response, :IsRiskAPI, :AggregationCount, :LastCheckTime

        def initialize(id=nil, displaytoolcommon=nil, url=nil, host=nil, path=nil, method=nil, status=nil, code=nil, request=nil, response=nil, isriskapi=nil, aggregationcount=nil, lastchecktime=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @Url = url
          @Host = host
          @Path = path
          @Method = method
          @Status = status
          @Code = code
          @Request = request
          @Response = response
          @IsRiskAPI = isriskapi
          @AggregationCount = aggregationcount
          @LastCheckTime = lastchecktime
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Url = params['Url']
          @Host = params['Host']
          @Path = params['Path']
          @Method = params['Method']
          @Status = params['Status']
          @Code = params['Code']
          @Request = params['Request']
          @Response = params['Response']
          @IsRiskAPI = params['IsRiskAPI']
          @AggregationCount = params['AggregationCount']
          @LastCheckTime = params['LastCheckTime']
        end
      end

      # 移动资产详情
      class DisplayApp < TencentCloud::Common::AbstractModel
        # @param Id: 主键ID
        # @type Id: Integer
        # @param DisplayToolCommon: 公共字段
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Name: APP名称
        # @type Name: String
        # @param Description: 描述
        # @type Description: String
        # @param Developer: 开发者
        # @type Developer: String
        # @param DownloadUrl: 下载地址
        # @type DownloadUrl: String
        # @param Logo: 图片
        # @type Logo: String
        # @param PackageName: 包名
        # @type PackageName: String
        # @param Platform: 平台
        # @type Platform: String
        # @param ServerUrl: 服务端地址
        # @type ServerUrl: String
        # @param AppVersion: app版本
        # @type AppVersion: String

        attr_accessor :Id, :DisplayToolCommon, :Name, :Description, :Developer, :DownloadUrl, :Logo, :PackageName, :Platform, :ServerUrl, :AppVersion

        def initialize(id=nil, displaytoolcommon=nil, name=nil, description=nil, developer=nil, downloadurl=nil, logo=nil, packagename=nil, platform=nil, serverurl=nil, appversion=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @Name = name
          @Description = description
          @Developer = developer
          @DownloadUrl = downloadurl
          @Logo = logo
          @PackageName = packagename
          @Platform = platform
          @ServerUrl = serverurl
          @AppVersion = appversion
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Name = params['Name']
          @Description = params['Description']
          @Developer = params['Developer']
          @DownloadUrl = params['DownloadUrl']
          @Logo = params['Logo']
          @PackageName = params['PackageName']
          @Platform = params['Platform']
          @ServerUrl = params['ServerUrl']
          @AppVersion = params['AppVersion']
        end
      end

      # 主机资产详情
      class DisplayAsset < TencentCloud::Common::AbstractModel
        # @param Id: 主机资产Id
        # @type Id: Integer
        # @param Os: 操作系统类型
        # @type Os: String
        # @param Ip: 主机地址
        # @type Ip: String
        # @param Country: 国家
        # @type Country: String
        # @param Province: 省份
        # @type Province: String
        # @param City: 地域
        # @type City: String
        # @param Isp: 运营商
        # @type Isp: String
        # @param DisplayToolCommon: 公共字段
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Ports: 端口数据
        # @type Ports: String
        # @param Services: 服务数据
        # @type Services: String
        # @param Domains: 域名数据
        # @type Domains: String
        # @param LastModify: 端口和服务最近更新时间
        # @type LastModify: String
        # @param IsCloudAsset: 是否为云资产
        # @type IsCloudAsset: Integer
        # @param CloudAssetStatus: 云资产状态，-1为下线
        # @type CloudAssetStatus: Integer

        attr_accessor :Id, :Os, :Ip, :Country, :Province, :City, :Isp, :DisplayToolCommon, :Ports, :Services, :Domains, :LastModify, :IsCloudAsset, :CloudAssetStatus

        def initialize(id=nil, os=nil, ip=nil, country=nil, province=nil, city=nil, isp=nil, displaytoolcommon=nil, ports=nil, services=nil, domains=nil, lastmodify=nil, iscloudasset=nil, cloudassetstatus=nil)
          @Id = id
          @Os = os
          @Ip = ip
          @Country = country
          @Province = province
          @City = city
          @Isp = isp
          @DisplayToolCommon = displaytoolcommon
          @Ports = ports
          @Services = services
          @Domains = domains
          @LastModify = lastmodify
          @IsCloudAsset = iscloudasset
          @CloudAssetStatus = cloudassetstatus
        end

        def deserialize(params)
          @Id = params['Id']
          @Os = params['Os']
          @Ip = params['Ip']
          @Country = params['Country']
          @Province = params['Province']
          @City = params['City']
          @Isp = params['Isp']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Ports = params['Ports']
          @Services = params['Services']
          @Domains = params['Domains']
          @LastModify = params['LastModify']
          @IsCloudAsset = params['IsCloudAsset']
          @CloudAssetStatus = params['CloudAssetStatus']
        end
      end

      # 目录爆破详情
      class DisplayConfig < TencentCloud::Common::AbstractModel
        # @param Id: <p>主键Id</p>
        # @type Id: Integer
        # @param Url: <p>地址</p>
        # @type Url: String
        # @param Title: <p>站点标题</p>
        # @type Title: String
        # @param Code: <p>状态码</p>
        # @type Code: Integer
        # @param ContentLength: <p>响应长度</p>
        # @type ContentLength: Integer
        # @param DisplayToolCommon: <p>公共字段</p>
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Ip: <p>Ip数据</p>
        # @type Ip: String
        # @param AIRating: <p>AI评分</p>
        # @type AIRating: Integer
        # @param AIAnalysis: <p>AI分析</p>
        # @type AIAnalysis: String
        # @param RiskLevel: <p>风险等级: 1-低危, 2-中危, 3-高危, 4-危级, 5-误报</p>
        # @type RiskLevel: Integer
        # @param Suggestion: <p>建议</p>
        # @type Suggestion: String
        # @param IsCloudAsset: <p>是否为云资产</p>
        # @type IsCloudAsset: Integer
        # @param CloudAssetStatus: <p>云资产状态，-1为下线</p>
        # @type CloudAssetStatus: Integer
        # @param AggregationCount: <p>聚合视角下该组真实子项总数；非聚合视角为 0</p>
        # @type AggregationCount: Integer
        # @param Status: <p>状态</p>
        # @type Status: String
        # @param LastCheckTime: <p>最近检测时间</p>
        # @type LastCheckTime: String

        attr_accessor :Id, :Url, :Title, :Code, :ContentLength, :DisplayToolCommon, :Ip, :AIRating, :AIAnalysis, :RiskLevel, :Suggestion, :IsCloudAsset, :CloudAssetStatus, :AggregationCount, :Status, :LastCheckTime

        def initialize(id=nil, url=nil, title=nil, code=nil, contentlength=nil, displaytoolcommon=nil, ip=nil, airating=nil, aianalysis=nil, risklevel=nil, suggestion=nil, iscloudasset=nil, cloudassetstatus=nil, aggregationcount=nil, status=nil, lastchecktime=nil)
          @Id = id
          @Url = url
          @Title = title
          @Code = code
          @ContentLength = contentlength
          @DisplayToolCommon = displaytoolcommon
          @Ip = ip
          @AIRating = airating
          @AIAnalysis = aianalysis
          @RiskLevel = risklevel
          @Suggestion = suggestion
          @IsCloudAsset = iscloudasset
          @CloudAssetStatus = cloudassetstatus
          @AggregationCount = aggregationcount
          @Status = status
          @LastCheckTime = lastchecktime
        end

        def deserialize(params)
          @Id = params['Id']
          @Url = params['Url']
          @Title = params['Title']
          @Code = params['Code']
          @ContentLength = params['ContentLength']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Ip = params['Ip']
          @AIRating = params['AIRating']
          @AIAnalysis = params['AIAnalysis']
          @RiskLevel = params['RiskLevel']
          @Suggestion = params['Suggestion']
          @IsCloudAsset = params['IsCloudAsset']
          @CloudAssetStatus = params['CloudAssetStatus']
          @AggregationCount = params['AggregationCount']
          @Status = params['Status']
          @LastCheckTime = params['LastCheckTime']
        end
      end

      # 暗网详情
      class DisplayDarkWeb < TencentCloud::Common::AbstractModel
        # @param Id: 主键ID
        # @type Id: Integer
        # @param Content: 内容
        # @type Content: String
        # @param MatchedKeywords: 命中关键字
        # @type MatchedKeywords: String
        # @param Url: APP地址
        # @type Url: String
        # @param DisplayToolCommon: 公共字段
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Status: 状态：unrepaired:未修复，repaired:已修复，ignore:已忽略
        # @type Status: String

        attr_accessor :Id, :Content, :MatchedKeywords, :Url, :DisplayToolCommon, :Status

        def initialize(id=nil, content=nil, matchedkeywords=nil, url=nil, displaytoolcommon=nil, status=nil)
          @Id = id
          @Content = content
          @MatchedKeywords = matchedkeywords
          @Url = url
          @DisplayToolCommon = displaytoolcommon
          @Status = status
        end

        def deserialize(params)
          @Id = params['Id']
          @Content = params['Content']
          @MatchedKeywords = params['MatchedKeywords']
          @Url = params['Url']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Status = params['Status']
        end
      end

      # 主域名详情
      class DisplayDomain < TencentCloud::Common::AbstractModel
        # @param Id: <p>主键ID</p>
        # @type Id: Integer
        # @param Domain: <p>主域名</p>
        # @type Domain: String
        # @param ICP: <p>ICP</p>
        # @type ICP: String
        # @param RegisteredTime: <p>注册时间</p>
        # @type RegisteredTime: String
        # @param ExpiredTime: <p>过期时间</p>
        # @type ExpiredTime: String
        # @param Company: <p>公司</p>
        # @type Company: String
        # @param DisplayToolCommon: <p>公共字段</p>
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param IsCloudAsset: <p>是否为云资产</p>
        # @type IsCloudAsset: Integer
        # @param CloudAssetStatus: <p>云资产状态，-1为下线</p>
        # @type CloudAssetStatus: Integer

        attr_accessor :Id, :Domain, :ICP, :RegisteredTime, :ExpiredTime, :Company, :DisplayToolCommon, :IsCloudAsset, :CloudAssetStatus

        def initialize(id=nil, domain=nil, icp=nil, registeredtime=nil, expiredtime=nil, company=nil, displaytoolcommon=nil, iscloudasset=nil, cloudassetstatus=nil)
          @Id = id
          @Domain = domain
          @ICP = icp
          @RegisteredTime = registeredtime
          @ExpiredTime = expiredtime
          @Company = company
          @DisplayToolCommon = displaytoolcommon
          @IsCloudAsset = iscloudasset
          @CloudAssetStatus = cloudassetstatus
        end

        def deserialize(params)
          @Id = params['Id']
          @Domain = params['Domain']
          @ICP = params['ICP']
          @RegisteredTime = params['RegisteredTime']
          @ExpiredTime = params['ExpiredTime']
          @Company = params['Company']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @IsCloudAsset = params['IsCloudAsset']
          @CloudAssetStatus = params['CloudAssetStatus']
        end
      end

      # 企业架构详情
      class DisplayEnterprise < TencentCloud::Common::AbstractModel
        # @param Id: 主键Id
        # @type Id: Integer
        # @param DisplayToolCommon: 公共字段
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param ParentEnterpriseUid: 子公司上级
        # @type ParentEnterpriseUid: String
        # @param Name: 企业名称
        # @type Name: String
        # @param Abbreviation: 公司简称
        # @type Abbreviation: String
        # @param CreditCode: 统一社会信用代码
        # @type CreditCode: String
        # @param Status: 企业状态
        # @type Status: String
        # @param RegisteredCapital: 注册资本
        # @type RegisteredCapital: String
        # @param ShareholdingRatio: 持股比例
        # @type ShareholdingRatio: String
        # @param LegalPerson: 法人代表
        # @type LegalPerson: String
        # @param Type: 类型
        # @type Type: String
        # @param Industry: 行业类型
        # @type Industry: String
        # @param EnterpriseUid: 子公司唯一uid
        # @type EnterpriseUid: String
        # @param DomainCount: 主域名数量
        # @type DomainCount: Integer
        # @param SubDomainCount: 子域名数量
        # @type SubDomainCount: Integer
        # @param HttpCount: 网站数量
        # @type HttpCount: Integer
        # @param VulCount: 漏洞数量
        # @type VulCount: Integer

        attr_accessor :Id, :DisplayToolCommon, :ParentEnterpriseUid, :Name, :Abbreviation, :CreditCode, :Status, :RegisteredCapital, :ShareholdingRatio, :LegalPerson, :Type, :Industry, :EnterpriseUid, :DomainCount, :SubDomainCount, :HttpCount, :VulCount

        def initialize(id=nil, displaytoolcommon=nil, parententerpriseuid=nil, name=nil, abbreviation=nil, creditcode=nil, status=nil, registeredcapital=nil, shareholdingratio=nil, legalperson=nil, type=nil, industry=nil, enterpriseuid=nil, domaincount=nil, subdomaincount=nil, httpcount=nil, vulcount=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @ParentEnterpriseUid = parententerpriseuid
          @Name = name
          @Abbreviation = abbreviation
          @CreditCode = creditcode
          @Status = status
          @RegisteredCapital = registeredcapital
          @ShareholdingRatio = shareholdingratio
          @LegalPerson = legalperson
          @Type = type
          @Industry = industry
          @EnterpriseUid = enterpriseuid
          @DomainCount = domaincount
          @SubDomainCount = subdomaincount
          @HttpCount = httpcount
          @VulCount = vulcount
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @ParentEnterpriseUid = params['ParentEnterpriseUid']
          @Name = params['Name']
          @Abbreviation = params['Abbreviation']
          @CreditCode = params['CreditCode']
          @Status = params['Status']
          @RegisteredCapital = params['RegisteredCapital']
          @ShareholdingRatio = params['ShareholdingRatio']
          @LegalPerson = params['LegalPerson']
          @Type = params['Type']
          @Industry = params['Industry']
          @EnterpriseUid = params['EnterpriseUid']
          @DomainCount = params['DomainCount']
          @SubDomainCount = params['SubDomainCount']
          @HttpCount = params['HttpCount']
          @VulCount = params['VulCount']
        end
      end

      # 仿冒应用详情
      class DisplayFakeApp < TencentCloud::Common::AbstractModel
        # @param Id: 主键ID
        # @type Id: Integer
        # @param DisplayToolCommon: 公共字段
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param AppName: 仿冒应用名称
        # @type AppName: String
        # @param PackageName: 仿冒应用包名称
        # @type PackageName: String
        # @param DownloadUrl: 下载链接
        # @type DownloadUrl: String
        # @param HandlingStatus: 处置状态：0-待处理 1-处理中 2-已处理
        # @type HandlingStatus: Integer
        # @param ShutdownStatus: 关停状态：0-(默认状态) 1-关停审核中 2-已拦截 3-已拒绝 4-下线流程中 5-已下线 6-下线失败
        # @type ShutdownStatus: Integer
        # @param ShutdownTime: 关停时间
        # @type ShutdownTime: String

        attr_accessor :Id, :DisplayToolCommon, :AppName, :PackageName, :DownloadUrl, :HandlingStatus, :ShutdownStatus, :ShutdownTime

        def initialize(id=nil, displaytoolcommon=nil, appname=nil, packagename=nil, downloadurl=nil, handlingstatus=nil, shutdownstatus=nil, shutdowntime=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @AppName = appname
          @PackageName = packagename
          @DownloadUrl = downloadurl
          @HandlingStatus = handlingstatus
          @ShutdownStatus = shutdownstatus
          @ShutdownTime = shutdowntime
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @AppName = params['AppName']
          @PackageName = params['PackageName']
          @DownloadUrl = params['DownloadUrl']
          @HandlingStatus = params['HandlingStatus']
          @ShutdownStatus = params['ShutdownStatus']
          @ShutdownTime = params['ShutdownTime']
        end
      end

      # 仿冒小程序详情
      class DisplayFakeMiniProgram < TencentCloud::Common::AbstractModel
        # @param Id: 主键ID
        # @type Id: Integer
        # @param DisplayToolCommon: 公共字段
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param ProgramName: 仿冒小程序名称
        # @type ProgramName: String
        # @param ProgramId: 小程序ID
        # @type ProgramId: String
        # @param Category: 类别
        # @type Category: String
        # @param QrCode: 二维码
        # @type QrCode: String
        # @param HandlingStatus: 处置状态：0-待处理 1-处理中 2-已处理
        # @type HandlingStatus: Integer
        # @param ShutdownStatus: 关停状态：0-(默认状态) 1-关停审核中 2-已拦截 3-已拒绝 4-下线流程中 5-已下线 6-下线失败
        # @type ShutdownStatus: Integer
        # @param ShutdownTime: 关停时间
        # @type ShutdownTime: String

        attr_accessor :Id, :DisplayToolCommon, :ProgramName, :ProgramId, :Category, :QrCode, :HandlingStatus, :ShutdownStatus, :ShutdownTime

        def initialize(id=nil, displaytoolcommon=nil, programname=nil, programid=nil, category=nil, qrcode=nil, handlingstatus=nil, shutdownstatus=nil, shutdowntime=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @ProgramName = programname
          @ProgramId = programid
          @Category = category
          @QrCode = qrcode
          @HandlingStatus = handlingstatus
          @ShutdownStatus = shutdownstatus
          @ShutdownTime = shutdowntime
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @ProgramName = params['ProgramName']
          @ProgramId = params['ProgramId']
          @Category = params['Category']
          @QrCode = params['QrCode']
          @HandlingStatus = params['HandlingStatus']
          @ShutdownStatus = params['ShutdownStatus']
          @ShutdownTime = params['ShutdownTime']
        end
      end

      # 仿冒网站详情
      class DisplayFakeWebsite < TencentCloud::Common::AbstractModel
        # @param Id: 主键ID
        # @type Id: Integer
        # @param DisplayToolCommon: 公共字段
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Website: 仿冒网站
        # @type Website: String
        # @param IPLocation: ip位置
        # @type IPLocation: String
        # @param Screenshot: 截图
        # @type Screenshot: String
        # @param HandlingStatus: 处置状态：0-待处理 1-处理中 2-已处理
        # @type HandlingStatus: Integer
        # @param ShutdownStatus: 关停状态：0-(默认状态) 1-关停审核中 2-已拦截 3-已拒绝 4-下线流程中 5-已下线 6-下线失败
        # @type ShutdownStatus: Integer
        # @param ShutdownTime: 关停时间
        # @type ShutdownTime: String

        attr_accessor :Id, :DisplayToolCommon, :Website, :IPLocation, :Screenshot, :HandlingStatus, :ShutdownStatus, :ShutdownTime

        def initialize(id=nil, displaytoolcommon=nil, website=nil, iplocation=nil, screenshot=nil, handlingstatus=nil, shutdownstatus=nil, shutdowntime=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @Website = website
          @IPLocation = iplocation
          @Screenshot = screenshot
          @HandlingStatus = handlingstatus
          @ShutdownStatus = shutdownstatus
          @ShutdownTime = shutdowntime
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Website = params['Website']
          @IPLocation = params['IPLocation']
          @Screenshot = params['Screenshot']
          @HandlingStatus = params['HandlingStatus']
          @ShutdownStatus = params['ShutdownStatus']
          @ShutdownTime = params['ShutdownTime']
        end
      end

      # 仿冒公众号详情
      class DisplayFakeWechatOfficial < TencentCloud::Common::AbstractModel
        # @param Id: 主键ID
        # @type Id: Integer
        # @param DisplayToolCommon: 公共字段
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param AccountName: 仿冒公众号名称
        # @type AccountName: String
        # @param WechatId: 公众号ID
        # @type WechatId: String
        # @param Avatar: 头像
        # @type Avatar: String
        # @param QrCode: 二维码
        # @type QrCode: String
        # @param HandlingStatus: 处置状态：0-待处理 1-处理中 2-已处理
        # @type HandlingStatus: Integer
        # @param ShutdownStatus: 关停状态：0-(默认状态) 1-关停审核中 2-已拦截 3-已拒绝 4-下线流程中 5-已下线 6-下线失败
        # @type ShutdownStatus: Integer
        # @param ShutdownTime: 关停时间
        # @type ShutdownTime: String

        attr_accessor :Id, :DisplayToolCommon, :AccountName, :WechatId, :Avatar, :QrCode, :HandlingStatus, :ShutdownStatus, :ShutdownTime

        def initialize(id=nil, displaytoolcommon=nil, accountname=nil, wechatid=nil, avatar=nil, qrcode=nil, handlingstatus=nil, shutdownstatus=nil, shutdowntime=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @AccountName = accountname
          @WechatId = wechatid
          @Avatar = avatar
          @QrCode = qrcode
          @HandlingStatus = handlingstatus
          @ShutdownStatus = shutdownstatus
          @ShutdownTime = shutdowntime
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @AccountName = params['AccountName']
          @WechatId = params['WechatId']
          @Avatar = params['Avatar']
          @QrCode = params['QrCode']
          @HandlingStatus = params['HandlingStatus']
          @ShutdownStatus = params['ShutdownStatus']
          @ShutdownTime = params['ShutdownTime']
        end
      end

      # Github泄露详情
      class DisplayGithub < TencentCloud::Common::AbstractModel
        # @param Id: 主键ID
        # @type Id: Integer
        # @param Content: 内容
        # @type Content: String
        # @param MatchedKeywords: 命中关键字
        # @type MatchedKeywords: String
        # @param Url: 泄露地址
        # @type Url: String
        # @param Status: 状态
        # @type Status: String
        # @param DisplayToolCommon: 公共字段
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`

        attr_accessor :Id, :Content, :MatchedKeywords, :Url, :Status, :DisplayToolCommon

        def initialize(id=nil, content=nil, matchedkeywords=nil, url=nil, status=nil, displaytoolcommon=nil)
          @Id = id
          @Content = content
          @MatchedKeywords = matchedkeywords
          @Url = url
          @Status = status
          @DisplayToolCommon = displaytoolcommon
        end

        def deserialize(params)
          @Id = params['Id']
          @Content = params['Content']
          @MatchedKeywords = params['MatchedKeywords']
          @Url = params['Url']
          @Status = params['Status']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
        end
      end

      # Http详情
      class DisplayHttp < TencentCloud::Common::AbstractModel
        # @param Id: <p>主键ID</p>
        # @type Id: Integer
        # @param DisplayToolCommon: <p>公共字段</p>
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Url: <p>Url</p>
        # @type Url: String
        # @param Title: <p>标题</p>
        # @type Title: String
        # @param ContentLength: <p>报文长度</p>
        # @type ContentLength: Integer
        # @param Content: <p>报文内容</p>
        # @type Content: String
        # @param ScreenshotThumbUrl: <p>截图缩略图URL</p>
        # @type ScreenshotThumbUrl: String
        # @param ScreenshotUrl: <p>截图URL</p>
        # @type ScreenshotUrl: String
        # @param Code: <p>状态码</p>
        # @type Code: Integer
        # @param Api: <p>Api地址</p>
        # @type Api: String
        # @param Ip: <p>解析的IP</p>
        # @type Ip: String
        # @param Ssl: <p>证书信息</p>
        # @type Ssl: String
        # @param SslExpiredTime: <p>ssl证书过期时间</p>
        # @type SslExpiredTime: String
        # @param IsChange: <p>资产是否发生变动</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsChange: Boolean
        # @param IsCloudAsset: <p>是否为云资产：0-非云资产 1-是云资产</p>
        # @type IsCloudAsset: Integer
        # @param CloudAssetStatus: <p>云资产是否下线：-1-已下线 0-正常</p>
        # @type CloudAssetStatus: Integer
        # @param AvailabilityRate: <p>可用率（百分比）</p>
        # @type AvailabilityRate: Integer
        # @param AvailabilityState: <p>可用状态 1:异常 0:正常</p>
        # @type AvailabilityState: Integer
        # @param ResponseTime: <p>平均响应时间：单位ms</p>
        # @type ResponseTime: Integer
        # @param AnalysisState: <p>域名解析状态 1:异常 0:正常</p>
        # @type AnalysisState: Integer
        # @param AggregationCount: <p>聚合视角下该组真实子项总数；非聚合视角为 0</p>
        # @type AggregationCount: Integer
        # @param AvailabilityTag: <p>可用性标签：解析已失效/端口连接超时/网站请求超时/服务错误（5xx）/高延迟（非宕机）</p>
        # @type AvailabilityTag: String

        attr_accessor :Id, :DisplayToolCommon, :Url, :Title, :ContentLength, :Content, :ScreenshotThumbUrl, :ScreenshotUrl, :Code, :Api, :Ip, :Ssl, :SslExpiredTime, :IsChange, :IsCloudAsset, :CloudAssetStatus, :AvailabilityRate, :AvailabilityState, :ResponseTime, :AnalysisState, :AggregationCount, :AvailabilityTag

        def initialize(id=nil, displaytoolcommon=nil, url=nil, title=nil, contentlength=nil, content=nil, screenshotthumburl=nil, screenshoturl=nil, code=nil, api=nil, ip=nil, ssl=nil, sslexpiredtime=nil, ischange=nil, iscloudasset=nil, cloudassetstatus=nil, availabilityrate=nil, availabilitystate=nil, responsetime=nil, analysisstate=nil, aggregationcount=nil, availabilitytag=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @Url = url
          @Title = title
          @ContentLength = contentlength
          @Content = content
          @ScreenshotThumbUrl = screenshotthumburl
          @ScreenshotUrl = screenshoturl
          @Code = code
          @Api = api
          @Ip = ip
          @Ssl = ssl
          @SslExpiredTime = sslexpiredtime
          @IsChange = ischange
          @IsCloudAsset = iscloudasset
          @CloudAssetStatus = cloudassetstatus
          @AvailabilityRate = availabilityrate
          @AvailabilityState = availabilitystate
          @ResponseTime = responsetime
          @AnalysisState = analysisstate
          @AggregationCount = aggregationcount
          @AvailabilityTag = availabilitytag
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Url = params['Url']
          @Title = params['Title']
          @ContentLength = params['ContentLength']
          @Content = params['Content']
          @ScreenshotThumbUrl = params['ScreenshotThumbUrl']
          @ScreenshotUrl = params['ScreenshotUrl']
          @Code = params['Code']
          @Api = params['Api']
          @Ip = params['Ip']
          @Ssl = params['Ssl']
          @SslExpiredTime = params['SslExpiredTime']
          @IsChange = params['IsChange']
          @IsCloudAsset = params['IsCloudAsset']
          @CloudAssetStatus = params['CloudAssetStatus']
          @AvailabilityRate = params['AvailabilityRate']
          @AvailabilityState = params['AvailabilityState']
          @ResponseTime = params['ResponseTime']
          @AnalysisState = params['AnalysisState']
          @AggregationCount = params['AggregationCount']
          @AvailabilityTag = params['AvailabilityTag']
        end
      end

      # 任务详情
      class DisplayJobRecord < TencentCloud::Common::AbstractModel
        # @param Id: 任务Id
        # @type Id: Integer
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param CustomerName: 企业名称
        # @type CustomerName: String
        # @param Crontab: 周期任务详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Crontab: String
        # @param Status: 状态：2-错误/已停止，3-进行中，1-已完成, 4-停止
        # @type Status: Integer
        # @param NewCount: 新增数据
        # @type NewCount: Integer
        # @param CreateAt: 创建时间
        # @type CreateAt: String
        # @param UpdateAt: 更新时间
        # @type UpdateAt: String
        # @param Progress: 子任务进度
        # @type Progress: :class:`Tencentcloud::Ctem.v20231128.models.JobRecordProgress`
        # @param Qps: 并发设置
        # @type Qps: Integer
        # @param TaskType: 任务类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskType: String
        # @param Uin: 客户Uin
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Uin: String
        # @param AppId: 客户appid
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: Integer

        attr_accessor :Id, :CustomerId, :CustomerName, :Crontab, :Status, :NewCount, :CreateAt, :UpdateAt, :Progress, :Qps, :TaskType, :Uin, :AppId

        def initialize(id=nil, customerid=nil, customername=nil, crontab=nil, status=nil, newcount=nil, createat=nil, updateat=nil, progress=nil, qps=nil, tasktype=nil, uin=nil, appid=nil)
          @Id = id
          @CustomerId = customerid
          @CustomerName = customername
          @Crontab = crontab
          @Status = status
          @NewCount = newcount
          @CreateAt = createat
          @UpdateAt = updateat
          @Progress = progress
          @Qps = qps
          @TaskType = tasktype
          @Uin = uin
          @AppId = appid
        end

        def deserialize(params)
          @Id = params['Id']
          @CustomerId = params['CustomerId']
          @CustomerName = params['CustomerName']
          @Crontab = params['Crontab']
          @Status = params['Status']
          @NewCount = params['NewCount']
          @CreateAt = params['CreateAt']
          @UpdateAt = params['UpdateAt']
          unless params['Progress'].nil?
            @Progress = JobRecordProgress.new
            @Progress.deserialize(params['Progress'])
          end
          @Qps = params['Qps']
          @TaskType = params['TaskType']
          @Uin = params['Uin']
          @AppId = params['AppId']
        end
      end

      # 链路详情
      class DisplayJobRecordDetail < TencentCloud::Common::AbstractModel
        # @param TimeAt: 发现时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeAt: String
        # @param Module: 模块
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Module: String
        # @param ModuleName: 模块名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModuleName: String
        # @param JobRecordId: 任务id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobRecordId: Integer
        # @param Data: 目标
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array

        attr_accessor :TimeAt, :Module, :ModuleName, :JobRecordId, :Data

        def initialize(timeat=nil, _module=nil, modulename=nil, jobrecordid=nil, data=nil)
          @TimeAt = timeat
          @Module = _module
          @ModuleName = modulename
          @JobRecordId = jobrecordid
          @Data = data
        end

        def deserialize(params)
          @TimeAt = params['TimeAt']
          @Module = params['Module']
          @ModuleName = params['ModuleName']
          @JobRecordId = params['JobRecordId']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              idndvalue_tmp = IdndValue.new
              idndvalue_tmp.deserialize(i)
              @Data << idndvalue_tmp
            end
          end
        end
      end

      # 代码泄露详情
      class DisplayLeakageCode < TencentCloud::Common::AbstractModel
        # @param Id: <p>主键ID</p>
        # @type Id: Integer
        # @param DisplayToolCommon: <p>公共字段</p>
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Name: <p>事件名称</p>
        # @type Name: String
        # @param Description: <p>事件描述</p>
        # @type Description: String
        # @param Source: <p>数据源</p>
        # @type Source: String
        # @param RiskLevel: <p>风险等级：1-低危 2-中危 3-高危 4-严重 5-误报</p>
        # @type RiskLevel: Integer
        # @param HubName: <p>仓库名称</p>
        # @type HubName: String
        # @param Url: <p>链接</p>
        # @type Url: String
        # @param Screenshot: <p>截图</p>
        # @type Screenshot: String
        # @param Suggestion: <p>建议</p>
        # @type Suggestion: String
        # @param Keyword: <p>关键词</p>
        # @type Keyword: String
        # @param HandlingStatus: <p>处置状态</p><p>枚举值：</p><ul><li>0： 待处理</li><li>1： 处理中</li><li>2： 已处理</li><li>3： 误报</li></ul>
        # @type HandlingStatus: Integer
        # @param Remark: <p>备注</p>
        # @type Remark: String
        # @param RepoNamespace: <p>仓库命名空间</p>
        # @type RepoNamespace: String
        # @param RepoName: <p>仓库名称</p>
        # @type RepoName: String
        # @param AuthorName: <p>作者名称</p>
        # @type AuthorName: String

        attr_accessor :Id, :DisplayToolCommon, :Name, :Description, :Source, :RiskLevel, :HubName, :Url, :Screenshot, :Suggestion, :Keyword, :HandlingStatus, :Remark, :RepoNamespace, :RepoName, :AuthorName

        def initialize(id=nil, displaytoolcommon=nil, name=nil, description=nil, source=nil, risklevel=nil, hubname=nil, url=nil, screenshot=nil, suggestion=nil, keyword=nil, handlingstatus=nil, remark=nil, reponamespace=nil, reponame=nil, authorname=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @Name = name
          @Description = description
          @Source = source
          @RiskLevel = risklevel
          @HubName = hubname
          @Url = url
          @Screenshot = screenshot
          @Suggestion = suggestion
          @Keyword = keyword
          @HandlingStatus = handlingstatus
          @Remark = remark
          @RepoNamespace = reponamespace
          @RepoName = reponame
          @AuthorName = authorname
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Name = params['Name']
          @Description = params['Description']
          @Source = params['Source']
          @RiskLevel = params['RiskLevel']
          @HubName = params['HubName']
          @Url = params['Url']
          @Screenshot = params['Screenshot']
          @Suggestion = params['Suggestion']
          @Keyword = params['Keyword']
          @HandlingStatus = params['HandlingStatus']
          @Remark = params['Remark']
          @RepoNamespace = params['RepoNamespace']
          @RepoName = params['RepoName']
          @AuthorName = params['AuthorName']
        end
      end

      # 数据泄露详情
      class DisplayLeakageData < TencentCloud::Common::AbstractModel
        # @param Id: 主键ID
        # @type Id: Integer
        # @param DisplayToolCommon: 公共字段
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Name: 事件名称
        # @type Name: String
        # @param Description: 事件描述
        # @type Description: String
        # @param Source: 数据源
        # @type Source: String
        # @param RiskLevel: 风险等级：1-低危 2-中危 3-高危 4-严重 5-误报
        # @type RiskLevel: Integer
        # @param Url: 链接
        # @type Url: String
        # @param Screenshot: 截图
        # @type Screenshot: String
        # @param Suggestion: 建议
        # @type Suggestion: String
        # @param Keyword: 关键词
        # @type Keyword: String
        # @param HandlingStatus: 处置状态：0-待处理 1-处理中 2-已处理
        # @type HandlingStatus: Integer
        # @param Remark: 备注
        # @type Remark: String

        attr_accessor :Id, :DisplayToolCommon, :Name, :Description, :Source, :RiskLevel, :Url, :Screenshot, :Suggestion, :Keyword, :HandlingStatus, :Remark

        def initialize(id=nil, displaytoolcommon=nil, name=nil, description=nil, source=nil, risklevel=nil, url=nil, screenshot=nil, suggestion=nil, keyword=nil, handlingstatus=nil, remark=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @Name = name
          @Description = description
          @Source = source
          @RiskLevel = risklevel
          @Url = url
          @Screenshot = screenshot
          @Suggestion = suggestion
          @Keyword = keyword
          @HandlingStatus = handlingstatus
          @Remark = remark
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Name = params['Name']
          @Description = params['Description']
          @Source = params['Source']
          @RiskLevel = params['RiskLevel']
          @Url = params['Url']
          @Screenshot = params['Screenshot']
          @Suggestion = params['Suggestion']
          @Keyword = params['Keyword']
          @HandlingStatus = params['HandlingStatus']
          @Remark = params['Remark']
        end
      end

      # 邮箱泄露详情
      class DisplayLeakageEmail < TencentCloud::Common::AbstractModel
        # @param Id: 主键ID
        # @type Id: Integer
        # @param DisplayToolCommon: 公共字段
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Email: 邮箱
        # @type Email: String
        # @param Username: 用户名
        # @type Username: String
        # @param Source: 数据源
        # @type Source: String
        # @param RiskLevel: 风险等级：1-低危 2-中危 3-高危 4-严重 5-误报
        # @type RiskLevel: Integer
        # @param Suggestion: 建议
        # @type Suggestion: String
        # @param Keyword: 关键词
        # @type Keyword: String
        # @param HandlingStatus: 处置状态：0-待处理 1-处理中 2-已处理
        # @type HandlingStatus: Integer
        # @param Remark: 备注
        # @type Remark: String

        attr_accessor :Id, :DisplayToolCommon, :Email, :Username, :Source, :RiskLevel, :Suggestion, :Keyword, :HandlingStatus, :Remark

        def initialize(id=nil, displaytoolcommon=nil, email=nil, username=nil, source=nil, risklevel=nil, suggestion=nil, keyword=nil, handlingstatus=nil, remark=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @Email = email
          @Username = username
          @Source = source
          @RiskLevel = risklevel
          @Suggestion = suggestion
          @Keyword = keyword
          @HandlingStatus = handlingstatus
          @Remark = remark
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Email = params['Email']
          @Username = params['Username']
          @Source = params['Source']
          @RiskLevel = params['RiskLevel']
          @Suggestion = params['Suggestion']
          @Keyword = params['Keyword']
          @HandlingStatus = params['HandlingStatus']
          @Remark = params['Remark']
        end
      end

      # 后台详情
      class DisplayManage < TencentCloud::Common::AbstractModel
        # @param Id: <p>主键ID</p>
        # @type Id: Integer
        # @param DisplayToolCommon: <p>公共字段</p>
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Url: <p>Url</p>
        # @type Url: String
        # @param Title: <p>标题</p>
        # @type Title: String
        # @param Icon: <p>Icon</p>
        # @type Icon: String
        # @param Screenshot: <p>缩略图</p>
        # @type Screenshot: String
        # @param Code: <p>状态码</p>
        # @type Code: Integer
        # @param Host: <p>后台Host</p>
        # @type Host: String
        # @param Status: <p>状态：not_converged:未收敛, converged:已收敛, ignore:已忽略</p>
        # @type Status: String
        # @param IsCloudAsset: <p>是否为云资产：0-非云资产 1-是云资产</p>
        # @type IsCloudAsset: Integer
        # @param CloudAssetStatus: <p>云资产是否下线：-1-已下线 0-正常</p>
        # @type CloudAssetStatus: Integer
        # @param AggregationCount: <p>聚合视角下该组真实子项总数；非聚合视角为 0</p>
        # @type AggregationCount: Integer

        attr_accessor :Id, :DisplayToolCommon, :Url, :Title, :Icon, :Screenshot, :Code, :Host, :Status, :IsCloudAsset, :CloudAssetStatus, :AggregationCount

        def initialize(id=nil, displaytoolcommon=nil, url=nil, title=nil, icon=nil, screenshot=nil, code=nil, host=nil, status=nil, iscloudasset=nil, cloudassetstatus=nil, aggregationcount=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @Url = url
          @Title = title
          @Icon = icon
          @Screenshot = screenshot
          @Code = code
          @Host = host
          @Status = status
          @IsCloudAsset = iscloudasset
          @CloudAssetStatus = cloudassetstatus
          @AggregationCount = aggregationcount
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Url = params['Url']
          @Title = params['Title']
          @Icon = params['Icon']
          @Screenshot = params['Screenshot']
          @Code = params['Code']
          @Host = params['Host']
          @Status = params['Status']
          @IsCloudAsset = params['IsCloudAsset']
          @CloudAssetStatus = params['CloudAssetStatus']
          @AggregationCount = params['AggregationCount']
        end
      end

      # 网盘泄露详情
      class DisplayNetDisk < TencentCloud::Common::AbstractModel
        # @param Id: 主键ID
        # @type Id: Integer
        # @param Content: 内容
        # @type Content: String
        # @param MatchedKeywords: 命中关键字
        # @type MatchedKeywords: String
        # @param Url: 泄露地址
        # @type Url: String
        # @param Status: 状态
        # @type Status: String
        # @param DisplayToolCommon: 公共字段
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Platform: 泄露平台
        # @type Platform: String

        attr_accessor :Id, :Content, :MatchedKeywords, :Url, :Status, :DisplayToolCommon, :Platform

        def initialize(id=nil, content=nil, matchedkeywords=nil, url=nil, status=nil, displaytoolcommon=nil, platform=nil)
          @Id = id
          @Content = content
          @MatchedKeywords = matchedkeywords
          @Url = url
          @Status = status
          @DisplayToolCommon = displaytoolcommon
          @Platform = platform
        end

        def deserialize(params)
          @Id = params['Id']
          @Content = params['Content']
          @MatchedKeywords = params['MatchedKeywords']
          @Url = params['Url']
          @Status = params['Status']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Platform = params['Platform']
        end
      end

      # 端口详情
      class DisplayPort < TencentCloud::Common::AbstractModel
        # @param Id: <p>主键ID</p>
        # @type Id: Integer
        # @param DisplayToolCommon: <p>公共字段</p>
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Asset: <p>IP或域名地址</p>
        # @type Asset: String
        # @param Ip: <p>解析的IP</p>
        # @type Ip: String
        # @param Port: <p>端口</p>
        # @type Port: Integer
        # @param IsHighRisk: <p>是否高危</p>
        # @type IsHighRisk: Boolean
        # @param App: <p>组件名称</p>
        # @type App: String
        # @param Service: <p>服务名称</p>
        # @type Service: String
        # @param Banner: <p>端口响应详情</p>
        # @type Banner: String
        # @param LastCheckTime: <p>上次检测时间</p>
        # @type LastCheckTime: String
        # @param Status: <p>状态，close:连接超时，端口可能已关闭，open:端口开放, checking:复测中, ignore:已忽略</p>
        # @type Status: String
        # @param IsCloudAsset: <p>是否为云资产：0-非云资产 1-是云资产</p>
        # @type IsCloudAsset: Integer
        # @param CloudAssetStatus: <p>云资产是否下线：-1-已下线 0-正常</p>
        # @type CloudAssetStatus: Integer
        # @param AnalysisState: <p>域名解析状态 1:异常 0:正常</p>
        # @type AnalysisState: Integer
        # @param AggregationCount: <p>聚合视角下该组真实子项总数；非聚合视角为 0</p>
        # @type AggregationCount: Integer

        attr_accessor :Id, :DisplayToolCommon, :Asset, :Ip, :Port, :IsHighRisk, :App, :Service, :Banner, :LastCheckTime, :Status, :IsCloudAsset, :CloudAssetStatus, :AnalysisState, :AggregationCount

        def initialize(id=nil, displaytoolcommon=nil, asset=nil, ip=nil, port=nil, ishighrisk=nil, app=nil, service=nil, banner=nil, lastchecktime=nil, status=nil, iscloudasset=nil, cloudassetstatus=nil, analysisstate=nil, aggregationcount=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @Asset = asset
          @Ip = ip
          @Port = port
          @IsHighRisk = ishighrisk
          @App = app
          @Service = service
          @Banner = banner
          @LastCheckTime = lastchecktime
          @Status = status
          @IsCloudAsset = iscloudasset
          @CloudAssetStatus = cloudassetstatus
          @AnalysisState = analysisstate
          @AggregationCount = aggregationcount
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Asset = params['Asset']
          @Ip = params['Ip']
          @Port = params['Port']
          @IsHighRisk = params['IsHighRisk']
          @App = params['App']
          @Service = params['Service']
          @Banner = params['Banner']
          @LastCheckTime = params['LastCheckTime']
          @Status = params['Status']
          @IsCloudAsset = params['IsCloudAsset']
          @CloudAssetStatus = params['CloudAssetStatus']
          @AnalysisState = params['AnalysisState']
          @AggregationCount = params['AggregationCount']
        end
      end

      # 种子详情
      class DisplaySeed < TencentCloud::Common::AbstractModel
        # @param Id: <p>主键ID</p>
        # @type Id: Integer
        # @param CustomerId: <p>企业ID</p>
        # @type CustomerId: Integer
        # @param Category: <p>分类，包括：domain(主域名)、icon(图标)、ip(IP)、<br>keyword(关键词)、parent_company(母公司)、sub_domain(子域名)、title(标题)</p>
        # @type Category: String
        # @param Value: <p>值</p>
        # @type Value: String
        # @param Md5: <p>md5值</p>
        # @type Md5: String
        # @param Source: <p>来源</p>
        # @type Source: String
        # @param CreateAt: <p>创建时间</p>
        # @type CreateAt: String
        # @param IsValid: <p>是否可信</p>
        # @type IsValid: Boolean
        # @param Purposes: <p>关键词用途，可多选：leakage_code代码泄露/leakage_data其他泄露/wechat_applet微信小程序/wechat_official_account微信公众号；不填=全部用途</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Purposes: Array

        attr_accessor :Id, :CustomerId, :Category, :Value, :Md5, :Source, :CreateAt, :IsValid, :Purposes

        def initialize(id=nil, customerid=nil, category=nil, value=nil, md5=nil, source=nil, createat=nil, isvalid=nil, purposes=nil)
          @Id = id
          @CustomerId = customerid
          @Category = category
          @Value = value
          @Md5 = md5
          @Source = source
          @CreateAt = createat
          @IsValid = isvalid
          @Purposes = purposes
        end

        def deserialize(params)
          @Id = params['Id']
          @CustomerId = params['CustomerId']
          @Category = params['Category']
          @Value = params['Value']
          @Md5 = params['Md5']
          @Source = params['Source']
          @CreateAt = params['CreateAt']
          @IsValid = params['IsValid']
          @Purposes = params['Purposes']
        end
      end

      # 敏感信息泄露数据
      class DisplaySensitiveInfo < TencentCloud::Common::AbstractModel
        # @param Id: <p>主键Id</p>
        # @type Id: Integer
        # @param Type: <p>类型</p>
        # @type Type: String
        # @param Source: <p>来源</p>
        # @type Source: String
        # @param Value: <p>值</p>
        # @type Value: String
        # @param DisplayToolCommon: <p>公共字段</p>
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param IsCloudAsset: <p>是否为云资产：0-非云资产 1-是云资产</p>
        # @type IsCloudAsset: Integer
        # @param CloudAssetStatus: <p>云资产是否下线：-1-已下线 0-正常</p>
        # @type CloudAssetStatus: Integer
        # @param AggregationCount: <p>聚合视角下该组真实子项总数；非聚合视角为 0</p>
        # @type AggregationCount: Integer
        # @param Status: <p>状态</p>
        # @type Status: String
        # @param LastCheckTime: <p>最近检测时间</p>
        # @type LastCheckTime: String

        attr_accessor :Id, :Type, :Source, :Value, :DisplayToolCommon, :IsCloudAsset, :CloudAssetStatus, :AggregationCount, :Status, :LastCheckTime

        def initialize(id=nil, type=nil, source=nil, value=nil, displaytoolcommon=nil, iscloudasset=nil, cloudassetstatus=nil, aggregationcount=nil, status=nil, lastchecktime=nil)
          @Id = id
          @Type = type
          @Source = source
          @Value = value
          @DisplayToolCommon = displaytoolcommon
          @IsCloudAsset = iscloudasset
          @CloudAssetStatus = cloudassetstatus
          @AggregationCount = aggregationcount
          @Status = status
          @LastCheckTime = lastchecktime
        end

        def deserialize(params)
          @Id = params['Id']
          @Type = params['Type']
          @Source = params['Source']
          @Value = params['Value']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @IsCloudAsset = params['IsCloudAsset']
          @CloudAssetStatus = params['CloudAssetStatus']
          @AggregationCount = params['AggregationCount']
          @Status = params['Status']
          @LastCheckTime = params['LastCheckTime']
        end
      end

      # 子域名详情
      class DisplaySubDomain < TencentCloud::Common::AbstractModel
        # @param Id: <p>主键ID</p>
        # @type Id: Integer
        # @param SubDomain: <p>子域名</p>
        # @type SubDomain: String
        # @param Ip: <p>Ip</p>
        # @type Ip: String
        # @param Country: <p>国家</p>
        # @type Country: String
        # @param Province: <p>省份</p>
        # @type Province: String
        # @param City: <p>城市</p>
        # @type City: String
        # @param Isp: <p>互联网服务提供商</p>
        # @type Isp: String
        # @param DisplayToolCommon: <p>公共字段</p>
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param IsCloudAsset: <p>是否为云资产：0-非云资产 1-是云资产</p>
        # @type IsCloudAsset: Integer
        # @param CloudAssetStatus: <p>云资产是否下线：-1-已下线 0-正常</p>
        # @type CloudAssetStatus: Integer
        # @param AvailabilityRate: <p>可用率（百分比）</p>
        # @type AvailabilityRate: Integer
        # @param AvailabilityState: <p>可用状态 1:异常 0:正常</p>
        # @type AvailabilityState: Integer
        # @param AnalysisState: <p>域名解析状态 1:异常 0:正常</p>
        # @type AnalysisState: Integer
        # @param AverageDelay: <p>平均时延：单位ms</p>
        # @type AverageDelay: Integer
        # @param LossRate: <p>丢包率（百分比）</p>
        # @type LossRate: Integer
        # @param DnsType: <p>DNS解析类型</p><p>A、AAAA、MX、CNAME、NX</p>
        # @type DnsType: String
        # @param DnsValue: <p>DNS解析值</p>
        # @type DnsValue: String
        # @param AggregationCount: <p>聚合视角下该组真实子项总数；非聚合视角为 0</p>
        # @type AggregationCount: Integer
        # @param AvailabilityTag: <p>可用性标签：解析已失效/端口连接超时/网站请求超时/服务错误（5xx）/高延迟（非宕机）</p>
        # @type AvailabilityTag: String

        attr_accessor :Id, :SubDomain, :Ip, :Country, :Province, :City, :Isp, :DisplayToolCommon, :IsCloudAsset, :CloudAssetStatus, :AvailabilityRate, :AvailabilityState, :AnalysisState, :AverageDelay, :LossRate, :DnsType, :DnsValue, :AggregationCount, :AvailabilityTag

        def initialize(id=nil, subdomain=nil, ip=nil, country=nil, province=nil, city=nil, isp=nil, displaytoolcommon=nil, iscloudasset=nil, cloudassetstatus=nil, availabilityrate=nil, availabilitystate=nil, analysisstate=nil, averagedelay=nil, lossrate=nil, dnstype=nil, dnsvalue=nil, aggregationcount=nil, availabilitytag=nil)
          @Id = id
          @SubDomain = subdomain
          @Ip = ip
          @Country = country
          @Province = province
          @City = city
          @Isp = isp
          @DisplayToolCommon = displaytoolcommon
          @IsCloudAsset = iscloudasset
          @CloudAssetStatus = cloudassetstatus
          @AvailabilityRate = availabilityrate
          @AvailabilityState = availabilitystate
          @AnalysisState = analysisstate
          @AverageDelay = averagedelay
          @LossRate = lossrate
          @DnsType = dnstype
          @DnsValue = dnsvalue
          @AggregationCount = aggregationcount
          @AvailabilityTag = availabilitytag
        end

        def deserialize(params)
          @Id = params['Id']
          @SubDomain = params['SubDomain']
          @Ip = params['Ip']
          @Country = params['Country']
          @Province = params['Province']
          @City = params['City']
          @Isp = params['Isp']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @IsCloudAsset = params['IsCloudAsset']
          @CloudAssetStatus = params['CloudAssetStatus']
          @AvailabilityRate = params['AvailabilityRate']
          @AvailabilityState = params['AvailabilityState']
          @AnalysisState = params['AnalysisState']
          @AverageDelay = params['AverageDelay']
          @LossRate = params['LossRate']
          @DnsType = params['DnsType']
          @DnsValue = params['DnsValue']
          @AggregationCount = params['AggregationCount']
          @AvailabilityTag = params['AvailabilityTag']
        end
      end

      # 影子资产详情
      class DisplaySuspiciousAsset < TencentCloud::Common::AbstractModel
        # @param Id: <p>主键ID</p>
        # @type Id: Integer
        # @param DisplayToolCommon: <p>公共字段</p>
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Url: <p>Url</p>
        # @type Url: String
        # @param Title: <p>标题</p>
        # @type Title: String
        # @param ContentLength: <p>报文长度</p>
        # @type ContentLength: Integer
        # @param Content: <p>报文内容</p>
        # @type Content: String
        # @param ScreenshotThumbUrl: <p>截图缩略图URL</p>
        # @type ScreenshotThumbUrl: String
        # @param ScreenshotUrl: <p>截图URL</p>
        # @type ScreenshotUrl: String
        # @param Code: <p>状态码</p>
        # @type Code: Integer
        # @param Api: <p>Api</p>
        # @type Api: String
        # @param Ip: <p>解析的IP</p>
        # @type Ip: String
        # @param Ssl: <p>证书信息</p>
        # @type Ssl: String
        # @param SslExpiredTime: <p>ssl证书过期时间</p>
        # @type SslExpiredTime: String
        # @param SourceType: <p>来源类型</p>
        # @type SourceType: String
        # @param SourceValue: <p>来源值</p>
        # @type SourceValue: String
        # @param Trusted: <p>是否信任</p>
        # @type Trusted: Boolean
        # @param Owner: <p>所属者</p>
        # @type Owner: String
        # @param RootDomain: <p>根域名</p>
        # @type RootDomain: String
        # @param AggregationCount: <p>聚合视角下该组真实子项总数；非聚合视角为 0</p>
        # @type AggregationCount: Integer

        attr_accessor :Id, :DisplayToolCommon, :Url, :Title, :ContentLength, :Content, :ScreenshotThumbUrl, :ScreenshotUrl, :Code, :Api, :Ip, :Ssl, :SslExpiredTime, :SourceType, :SourceValue, :Trusted, :Owner, :RootDomain, :AggregationCount

        def initialize(id=nil, displaytoolcommon=nil, url=nil, title=nil, contentlength=nil, content=nil, screenshotthumburl=nil, screenshoturl=nil, code=nil, api=nil, ip=nil, ssl=nil, sslexpiredtime=nil, sourcetype=nil, sourcevalue=nil, trusted=nil, owner=nil, rootdomain=nil, aggregationcount=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @Url = url
          @Title = title
          @ContentLength = contentlength
          @Content = content
          @ScreenshotThumbUrl = screenshotthumburl
          @ScreenshotUrl = screenshoturl
          @Code = code
          @Api = api
          @Ip = ip
          @Ssl = ssl
          @SslExpiredTime = sslexpiredtime
          @SourceType = sourcetype
          @SourceValue = sourcevalue
          @Trusted = trusted
          @Owner = owner
          @RootDomain = rootdomain
          @AggregationCount = aggregationcount
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Url = params['Url']
          @Title = params['Title']
          @ContentLength = params['ContentLength']
          @Content = params['Content']
          @ScreenshotThumbUrl = params['ScreenshotThumbUrl']
          @ScreenshotUrl = params['ScreenshotUrl']
          @Code = params['Code']
          @Api = params['Api']
          @Ip = params['Ip']
          @Ssl = params['Ssl']
          @SslExpiredTime = params['SslExpiredTime']
          @SourceType = params['SourceType']
          @SourceValue = params['SourceValue']
          @Trusted = params['Trusted']
          @Owner = params['Owner']
          @RootDomain = params['RootDomain']
          @AggregationCount = params['AggregationCount']
        end
      end

      # 数据管理公共字段
      class DisplayToolCommon < TencentCloud::Common::AbstractModel
        # @param EnterpriseUid: <p>子公司ID</p>
        # @type EnterpriseUid: String
        # @param EnterpriseName: <p>子公司名称</p>
        # @type EnterpriseName: String
        # @param JobId: <p>主任务ID</p>
        # @type JobId: Integer
        # @param JobStageId: <p>单任务ID</p>
        # @type JobStageId: Integer
        # @param Ignored: <p>是否忽略</p>
        # @type Ignored: Boolean
        # @param JobRecordId: <p>子任务ID</p>
        # @type JobRecordId: Integer
        # @param CustomerId: <p>企业ID</p>
        # @type CustomerId: Integer
        # @param CustomerName: <p>企业名称</p>
        # @type CustomerName: String
        # @param Detail: <p>详情</p>
        # @type Detail: String
        # @param Md5: <p>Md5值</p>
        # @type Md5: String
        # @param CreateAt: <p>创建时间</p>
        # @type CreateAt: String
        # @param UpdateAt: <p>更新时间</p>
        # @type UpdateAt: String
        # @param Labels: <p>标签列表，json格式：{"tag1":["责任人xxx"],"tag2":["测试站"]}</p>
        # @type Labels: String
        # @param IsPlainTextInDemo: <p>演示模式是否明文展示</p><p>枚举值：</p><ul><li>0： 否</li><li>1： 是</li></ul>
        # @type IsPlainTextInDemo: Integer

        attr_accessor :EnterpriseUid, :EnterpriseName, :JobId, :JobStageId, :Ignored, :JobRecordId, :CustomerId, :CustomerName, :Detail, :Md5, :CreateAt, :UpdateAt, :Labels, :IsPlainTextInDemo

        def initialize(enterpriseuid=nil, enterprisename=nil, jobid=nil, jobstageid=nil, ignored=nil, jobrecordid=nil, customerid=nil, customername=nil, detail=nil, md5=nil, createat=nil, updateat=nil, labels=nil, isplaintextindemo=nil)
          @EnterpriseUid = enterpriseuid
          @EnterpriseName = enterprisename
          @JobId = jobid
          @JobStageId = jobstageid
          @Ignored = ignored
          @JobRecordId = jobrecordid
          @CustomerId = customerid
          @CustomerName = customername
          @Detail = detail
          @Md5 = md5
          @CreateAt = createat
          @UpdateAt = updateat
          @Labels = labels
          @IsPlainTextInDemo = isplaintextindemo
        end

        def deserialize(params)
          @EnterpriseUid = params['EnterpriseUid']
          @EnterpriseName = params['EnterpriseName']
          @JobId = params['JobId']
          @JobStageId = params['JobStageId']
          @Ignored = params['Ignored']
          @JobRecordId = params['JobRecordId']
          @CustomerId = params['CustomerId']
          @CustomerName = params['CustomerName']
          @Detail = params['Detail']
          @Md5 = params['Md5']
          @CreateAt = params['CreateAt']
          @UpdateAt = params['UpdateAt']
          @Labels = params['Labels']
          @IsPlainTextInDemo = params['IsPlainTextInDemo']
        end
      end

      # 漏洞详情
      class DisplayVul < TencentCloud::Common::AbstractModel
        # @param Id: 主键ID
        # @type Id: Integer
        # @param DisplayToolCommon: 公共字段
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Ip: 解析的IP
        # @type Ip: String
        # @param Port: 端口
        # @type Port: Integer
        # @param Url: Url地址
        # @type Url: String
        # @param Level: 风险等级：1：提示, 2:低危, 3:中危, 4:高危, 5: 严重
        # @type Level: Integer
        # @param Name: 漏洞名称
        # @type Name: String
        # @param RepairStatus: 是否修复，0:未修复，1:已修复
        # @type RepairStatus: Integer
        # @param Suggestion: 建议
        # @type Suggestion: String
        # @param DiscoverTime: 发现时间
        # @type DiscoverTime: String
        # @param AiJudge: AI研判
        # @type AiJudge: String
        # @param Status: 状态：unrepaired:未修复，repaired:已修复, offline:资产已下线, ignore:已忽略
        # @type Status: String
        # @param LastCheckTime: 上次复测时间
        # @type LastCheckTime: String
        # @param IsCloudAsset: 是否为云资产：0-非云资产 1-是云资产
        # @type IsCloudAsset: Integer
        # @param CloudAssetStatus: 云资产是否下线：-1-已下线 0-正常
        # @type CloudAssetStatus: Integer
        # @param AnalysisState: 域名解析状态 1:异常 0:正常
        # @type AnalysisState: Integer

        attr_accessor :Id, :DisplayToolCommon, :Ip, :Port, :Url, :Level, :Name, :RepairStatus, :Suggestion, :DiscoverTime, :AiJudge, :Status, :LastCheckTime, :IsCloudAsset, :CloudAssetStatus, :AnalysisState

        def initialize(id=nil, displaytoolcommon=nil, ip=nil, port=nil, url=nil, level=nil, name=nil, repairstatus=nil, suggestion=nil, discovertime=nil, aijudge=nil, status=nil, lastchecktime=nil, iscloudasset=nil, cloudassetstatus=nil, analysisstate=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @Ip = ip
          @Port = port
          @Url = url
          @Level = level
          @Name = name
          @RepairStatus = repairstatus
          @Suggestion = suggestion
          @DiscoverTime = discovertime
          @AiJudge = aijudge
          @Status = status
          @LastCheckTime = lastchecktime
          @IsCloudAsset = iscloudasset
          @CloudAssetStatus = cloudassetstatus
          @AnalysisState = analysisstate
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Ip = params['Ip']
          @Port = params['Port']
          @Url = params['Url']
          @Level = params['Level']
          @Name = params['Name']
          @RepairStatus = params['RepairStatus']
          @Suggestion = params['Suggestion']
          @DiscoverTime = params['DiscoverTime']
          @AiJudge = params['AiJudge']
          @Status = params['Status']
          @LastCheckTime = params['LastCheckTime']
          @IsCloudAsset = params['IsCloudAsset']
          @CloudAssetStatus = params['CloudAssetStatus']
          @AnalysisState = params['AnalysisState']
        end
      end

      # 弱口令详情
      class DisplayWeakPassword < TencentCloud::Common::AbstractModel
        # @param Id: 主键ID
        # @type Id: Integer
        # @param DisplayToolCommon: 公共字段
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Ip: 解析的IP
        # @type Ip: String
        # @param Port: 端口
        # @type Port: Integer
        # @param Url: Url地址
        # @type Url: String
        # @param Type: 弱口令类型
        # @type Type: String
        # @param Account: 弱口令账号
        # @type Account: String
        # @param Password: 弱口令密码
        # @type Password: String
        # @param IsHoneypot: 是否为蜜罐
        # @type IsHoneypot: Boolean
        # @param ScreenshotUrl: 截图
        # @type ScreenshotUrl: String
        # @param Status: 状态：unrepaired:未修复，repaired:已修复, offline:资产已下线, ignore:已忽略, checking:复测中
        # @type Status: String
        # @param LastCheckTime: 上次复测时间
        # @type LastCheckTime: String
        # @param IsCloudAsset: 是否为云资产：0-非云资产 1-是云资产
        # @type IsCloudAsset: Integer
        # @param CloudAssetStatus: 云资产是否下线：-1-已下线 0-正常
        # @type CloudAssetStatus: Integer

        attr_accessor :Id, :DisplayToolCommon, :Ip, :Port, :Url, :Type, :Account, :Password, :IsHoneypot, :ScreenshotUrl, :Status, :LastCheckTime, :IsCloudAsset, :CloudAssetStatus

        def initialize(id=nil, displaytoolcommon=nil, ip=nil, port=nil, url=nil, type=nil, account=nil, password=nil, ishoneypot=nil, screenshoturl=nil, status=nil, lastchecktime=nil, iscloudasset=nil, cloudassetstatus=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @Ip = ip
          @Port = port
          @Url = url
          @Type = type
          @Account = account
          @Password = password
          @IsHoneypot = ishoneypot
          @ScreenshotUrl = screenshoturl
          @Status = status
          @LastCheckTime = lastchecktime
          @IsCloudAsset = iscloudasset
          @CloudAssetStatus = cloudassetstatus
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Ip = params['Ip']
          @Port = params['Port']
          @Url = params['Url']
          @Type = params['Type']
          @Account = params['Account']
          @Password = params['Password']
          @IsHoneypot = params['IsHoneypot']
          @ScreenshotUrl = params['ScreenshotUrl']
          @Status = params['Status']
          @LastCheckTime = params['LastCheckTime']
          @IsCloudAsset = params['IsCloudAsset']
          @CloudAssetStatus = params['CloudAssetStatus']
        end
      end

      # 微信小程序详情
      class DisplayWechatApplet < TencentCloud::Common::AbstractModel
        # @param Id: 主键ID
        # @type Id: Integer
        # @param DisplayToolCommon: 公共字段
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Name: 名称
        # @type Name: String
        # @param Logo: 图片地址
        # @type Logo: String
        # @param AccountId: 账号
        # @type AccountId: String
        # @param QrCode: 二维码
        # @type QrCode: String
        # @param Description: 描述
        # @type Description: String
        # @param RecordSubject: 认证主体
        # @type RecordSubject: String
        # @param AccountAppid: 账号Appid
        # @type AccountAppid: String

        attr_accessor :Id, :DisplayToolCommon, :Name, :Logo, :AccountId, :QrCode, :Description, :RecordSubject, :AccountAppid

        def initialize(id=nil, displaytoolcommon=nil, name=nil, logo=nil, accountid=nil, qrcode=nil, description=nil, recordsubject=nil, accountappid=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @Name = name
          @Logo = logo
          @AccountId = accountid
          @QrCode = qrcode
          @Description = description
          @RecordSubject = recordsubject
          @AccountAppid = accountappid
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Name = params['Name']
          @Logo = params['Logo']
          @AccountId = params['AccountId']
          @QrCode = params['QrCode']
          @Description = params['Description']
          @RecordSubject = params['RecordSubject']
          @AccountAppid = params['AccountAppid']
        end
      end

      # 微信公众号详情
      class DisplayWechatOfficialAccount < TencentCloud::Common::AbstractModel
        # @param Id: 主键ID
        # @type Id: Integer
        # @param DisplayToolCommon: 公共字段
        # @type DisplayToolCommon: :class:`Tencentcloud::Ctem.v20231128.models.DisplayToolCommon`
        # @param Name: 名称
        # @type Name: String
        # @param Logo: 图片地址
        # @type Logo: String
        # @param AccountId: 账号
        # @type AccountId: String
        # @param QrCode: 二维码
        # @type QrCode: String
        # @param Description: 描述
        # @type Description: String
        # @param RecordSubject: 认证主体
        # @type RecordSubject: String

        attr_accessor :Id, :DisplayToolCommon, :Name, :Logo, :AccountId, :QrCode, :Description, :RecordSubject

        def initialize(id=nil, displaytoolcommon=nil, name=nil, logo=nil, accountid=nil, qrcode=nil, description=nil, recordsubject=nil)
          @Id = id
          @DisplayToolCommon = displaytoolcommon
          @Name = name
          @Logo = logo
          @AccountId = accountid
          @QrCode = qrcode
          @Description = description
          @RecordSubject = recordsubject
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['DisplayToolCommon'].nil?
            @DisplayToolCommon = DisplayToolCommon.new
            @DisplayToolCommon.deserialize(params['DisplayToolCommon'])
          end
          @Name = params['Name']
          @Logo = params['Logo']
          @AccountId = params['AccountId']
          @QrCode = params['QrCode']
          @Description = params['Description']
          @RecordSubject = params['RecordSubject']
        end
      end

      # 股权路径
      class Equity < TencentCloud::Common::AbstractModel
        # @param EnterpriseUid: <p>企业ID</p>
        # @type EnterpriseUid: String
        # @param Name: <p>名称</p>
        # @type Name: String
        # @param ShareholdingRatio: <p>持股比例</p>
        # @type ShareholdingRatio: String

        attr_accessor :EnterpriseUid, :Name, :ShareholdingRatio

        def initialize(enterpriseuid=nil, name=nil, shareholdingratio=nil)
          @EnterpriseUid = enterpriseuid
          @Name = name
          @ShareholdingRatio = shareholdingratio
        end

        def deserialize(params)
          @EnterpriseUid = params['EnterpriseUid']
          @Name = params['Name']
          @ShareholdingRatio = params['ShareholdingRatio']
        end
      end

      # 支持按照各字段过滤
      class Filter < TencentCloud::Common::AbstractModel
        # @param Name: 要搜索的字段
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Values: 目标值列表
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

      # 链路详情扫描目标和ID
      class IdndValue < TencentCloud::Common::AbstractModel
        # @param Id: 详情ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: Integer
        # @param Value: 目标
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: String

        attr_accessor :Id, :Value

        def initialize(id=nil, value=nil)
          @Id = id
          @Value = value
        end

        def deserialize(params)
          @Id = params['Id']
          @Value = params['Value']
        end
      end

      # IgnoreData请求参数结构体
      class IgnoreDataRequest < TencentCloud::Common::AbstractModel
        # @param Ids: ID列表
        # @type Ids: Array
        # @param Module: 模块，包括：enterprise：企业架构，domain：主域名，sub_domain：子域名，asset：IP资产，port：端口服务，http：HTTP资产，vul：漏洞信息，app：APP，wechat_applet：微信小程序，wechat_official_account：微信公众号，github：Github信息泄露，manage：管理后台暴露，config：目录爆破，dark_web：暗网泄露，net_disk：文库网盘泄露，supply_chain：供应链，weak_password：弱口令，sensitive_info：敏感信息泄露
        # @type Module: String
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean
        # @param Ignored: 是否显示被忽略的数据
        # @type Ignored: Boolean
        # @param IsAffectOther: 是否忽略全部
        # @type IsAffectOther: Boolean

        attr_accessor :Ids, :Module, :CustomerIdList, :IsAggregation, :Ignored, :IsAffectOther

        def initialize(ids=nil, _module=nil, customeridlist=nil, isaggregation=nil, ignored=nil, isaffectother=nil)
          @Ids = ids
          @Module = _module
          @CustomerIdList = customeridlist
          @IsAggregation = isaggregation
          @Ignored = ignored
          @IsAffectOther = isaffectother
        end

        def deserialize(params)
          @Ids = params['Ids']
          @Module = params['Module']
          @CustomerIdList = params['CustomerIdList']
          @IsAggregation = params['IsAggregation']
          @Ignored = params['Ignored']
          @IsAffectOther = params['IsAffectOther']
        end
      end

      # IgnoreData返回参数结构体
      class IgnoreDataResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 漏洞情报详情
      class IntelligenceDesc < TencentCloud::Common::AbstractModel
        # @param VulId: <p>情报ID</p>
        # @type VulId: String
        # @param VulName: <p>情报名称</p>
        # @type VulName: String
        # @param VulOverview: <p>情报概述</p>
        # @type VulOverview: String
        # @param InsertTime: <p>录入时间</p>
        # @type InsertTime: String
        # @param RiskLevel: <p>漏洞风险等级 1：低风险，2：中风险，3：高风险</p>
        # @type RiskLevel: Integer
        # @param Tags: <p>标签</p>
        # @type Tags: String
        # @param VulComponents: <p>关联组件</p>
        # @type VulComponents: String
        # @param BannerCount: <p>相关指纹数量</p>
        # @type BannerCount: Integer
        # @param VulAssetCount: <p>漏洞资产数量</p>
        # @type VulAssetCount: Integer
        # @param LastTaskStatus: <p>最新任务状态:todo/doing/done，如果为空表示没有任务</p>
        # @type LastTaskStatus: String
        # @param LastTaskInstanceId: <p>任务id</p>
        # @type LastTaskInstanceId: String
        # @param XscanBannerPluginId: <p>xscan指纹插件id</p>
        # @type XscanBannerPluginId: String
        # @param XscanPocPluginId: <p>xscan poc插件id</p>
        # @type XscanPocPluginId: String
        # @param LastScanTime: <p>上一次扫描时间</p>
        # @type LastScanTime: String

        attr_accessor :VulId, :VulName, :VulOverview, :InsertTime, :RiskLevel, :Tags, :VulComponents, :BannerCount, :VulAssetCount, :LastTaskStatus, :LastTaskInstanceId, :XscanBannerPluginId, :XscanPocPluginId, :LastScanTime

        def initialize(vulid=nil, vulname=nil, vuloverview=nil, inserttime=nil, risklevel=nil, tags=nil, vulcomponents=nil, bannercount=nil, vulassetcount=nil, lasttaskstatus=nil, lasttaskinstanceid=nil, xscanbannerpluginid=nil, xscanpocpluginid=nil, lastscantime=nil)
          @VulId = vulid
          @VulName = vulname
          @VulOverview = vuloverview
          @InsertTime = inserttime
          @RiskLevel = risklevel
          @Tags = tags
          @VulComponents = vulcomponents
          @BannerCount = bannercount
          @VulAssetCount = vulassetcount
          @LastTaskStatus = lasttaskstatus
          @LastTaskInstanceId = lasttaskinstanceid
          @XscanBannerPluginId = xscanbannerpluginid
          @XscanPocPluginId = xscanpocpluginid
          @LastScanTime = lastscantime
        end

        def deserialize(params)
          @VulId = params['VulId']
          @VulName = params['VulName']
          @VulOverview = params['VulOverview']
          @InsertTime = params['InsertTime']
          @RiskLevel = params['RiskLevel']
          @Tags = params['Tags']
          @VulComponents = params['VulComponents']
          @BannerCount = params['BannerCount']
          @VulAssetCount = params['VulAssetCount']
          @LastTaskStatus = params['LastTaskStatus']
          @LastTaskInstanceId = params['LastTaskInstanceId']
          @XscanBannerPluginId = params['XscanBannerPluginId']
          @XscanPocPluginId = params['XscanPocPluginId']
          @LastScanTime = params['LastScanTime']
        end
      end

      # 漏洞情报扫描结果
      class IntelligenceResult < TencentCloud::Common::AbstractModel
        # @param CustomerId: <p>客户ID</p>
        # @type CustomerId: Integer
        # @param CustomerName: <p>客户名称</p>
        # @type CustomerName: String
        # @param Title: <p>标题</p>
        # @type Title: String
        # @param Banner: <p>指纹</p>
        # @type Banner: String
        # @param ScreenshotUrl: <p>截图预览</p>
        # @type ScreenshotUrl: String
        # @param IsAffected: <p>是否受影响</p>
        # @type IsAffected: Boolean
        # @param Url: <p>网址</p>
        # @type Url: String

        attr_accessor :CustomerId, :CustomerName, :Title, :Banner, :ScreenshotUrl, :IsAffected, :Url

        def initialize(customerid=nil, customername=nil, title=nil, banner=nil, screenshoturl=nil, isaffected=nil, url=nil)
          @CustomerId = customerid
          @CustomerName = customername
          @Title = title
          @Banner = banner
          @ScreenshotUrl = screenshoturl
          @IsAffected = isaffected
          @Url = url
        end

        def deserialize(params)
          @CustomerId = params['CustomerId']
          @CustomerName = params['CustomerName']
          @Title = params['Title']
          @Banner = params['Banner']
          @ScreenshotUrl = params['ScreenshotUrl']
          @IsAffected = params['IsAffected']
          @Url = params['Url']
        end
      end

      # 子任务进度
      class JobRecordProgress < TencentCloud::Common::AbstractModel
        # @param Doing: 正在执行的任务数
        # @type Doing: Integer
        # @param Done: 已完成的任务数
        # @type Done: Integer
        # @param Error: 发生错误的任务数
        # @type Error: Integer
        # @param Timeout: 超时
        # @type Timeout: Integer
        # @param Stop: 停止
        # @type Stop: Integer
        # @param Todo: 暂停
        # @type Todo: Integer

        attr_accessor :Doing, :Done, :Error, :Timeout, :Stop, :Todo

        def initialize(doing=nil, done=nil, error=nil, timeout=nil, stop=nil, todo=nil)
          @Doing = doing
          @Done = done
          @Error = error
          @Timeout = timeout
          @Stop = stop
          @Todo = todo
        end

        def deserialize(params)
          @Doing = params['Doing']
          @Done = params['Done']
          @Error = params['Error']
          @Timeout = params['Timeout']
          @Stop = params['Stop']
          @Todo = params['Todo']
        end
      end

      # ModifyCustomer请求参数结构体
      class ModifyCustomerRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>企业名称</p>
        # @type Name: String
        # @param Percent: <p>百分比取值范围为30-100</p>
        # @type Percent: Integer
        # @param ScanType: <p>资产收集、漏洞信息、弱口令、目录爆破、暗网泄露、Github泄露、文库网盘泄露、敏感信息泄露，其中资产收集必包含，多个用英文逗号隔离，例如：资产收集,漏洞信息</p>
        # @type ScanType: String
        # @param Id: <p>企业ID</p>
        # @type Id: Integer
        # @param ScanCron: <p>周期测绘时间</p>
        # @type ScanCron: String
        # @param IsScanNow: <p>是否立即启动</p>
        # @type IsScanNow: Boolean
        # @param EnableCron: <p>是否启用周期测绘</p>
        # @type EnableCron: Boolean
        # @param EnableScanSubEnterprise: <p>是否扫描子公司</p>
        # @type EnableScanSubEnterprise: Boolean
        # @param EnableAuth: <p>是否授权</p>
        # @type EnableAuth: Boolean
        # @param AuthStartAt: <p>授权开始时间</p>
        # @type AuthStartAt: String
        # @param AuthEndAt: <p>授权结束时间</p>
        # @type AuthEndAt: String
        # @param AuthFile: <p>授权文件id</p>
        # @type AuthFile: String
        # @param ScanTime: <p>测绘时间配置项，采用json字符串格式</p>
        # @type ScanTime: String
        # @param Icon: <p>企业图标</p>
        # @type Icon: String
        # @param Qps: <p>并发</p>
        # @type Qps: Integer
        # @param SubCompanyLevel: <p>子公司拓展层次</p>
        # @type SubCompanyLevel: Integer
        # @param IsIncludeFullScan: <p>是否包含完整的扫描</p>
        # @type IsIncludeFullScan: Boolean
        # @param PortScanQps: <p>端口扫描 QPS，默认 100，下限 10，保守值 200，上限 5000</p><p>默认值：100</p>
        # @type PortScanQps: Integer
        # @param SingleIPTaskLimit: <p>单 IP 任务并发数，默认 1，下限 1，保守值 3，上限 10</p><p>默认值：1</p>
        # @type SingleIPTaskLimit: Integer
        # @param HighRiskAck: <p>任一速率超过保守值时必须为 true，否则参数错误</p>
        # @type HighRiskAck: Boolean
        # @param ScanRateAckChecklist: <p>知情同意勾选清单，用于审计回放</p>
        # @type ScanRateAckChecklist: Array
        # @param ScanPriority: <p>扫描优先级配置</p>
        # @type ScanPriority: :class:`Tencentcloud::Ctem.v20231128.models.ScanPriorityReq`

        attr_accessor :Name, :Percent, :ScanType, :Id, :ScanCron, :IsScanNow, :EnableCron, :EnableScanSubEnterprise, :EnableAuth, :AuthStartAt, :AuthEndAt, :AuthFile, :ScanTime, :Icon, :Qps, :SubCompanyLevel, :IsIncludeFullScan, :PortScanQps, :SingleIPTaskLimit, :HighRiskAck, :ScanRateAckChecklist, :ScanPriority

        def initialize(name=nil, percent=nil, scantype=nil, id=nil, scancron=nil, isscannow=nil, enablecron=nil, enablescansubenterprise=nil, enableauth=nil, authstartat=nil, authendat=nil, authfile=nil, scantime=nil, icon=nil, qps=nil, subcompanylevel=nil, isincludefullscan=nil, portscanqps=nil, singleiptasklimit=nil, highriskack=nil, scanrateackchecklist=nil, scanpriority=nil)
          @Name = name
          @Percent = percent
          @ScanType = scantype
          @Id = id
          @ScanCron = scancron
          @IsScanNow = isscannow
          @EnableCron = enablecron
          @EnableScanSubEnterprise = enablescansubenterprise
          @EnableAuth = enableauth
          @AuthStartAt = authstartat
          @AuthEndAt = authendat
          @AuthFile = authfile
          @ScanTime = scantime
          @Icon = icon
          @Qps = qps
          @SubCompanyLevel = subcompanylevel
          @IsIncludeFullScan = isincludefullscan
          @PortScanQps = portscanqps
          @SingleIPTaskLimit = singleiptasklimit
          @HighRiskAck = highriskack
          @ScanRateAckChecklist = scanrateackchecklist
          @ScanPriority = scanpriority
        end

        def deserialize(params)
          @Name = params['Name']
          @Percent = params['Percent']
          @ScanType = params['ScanType']
          @Id = params['Id']
          @ScanCron = params['ScanCron']
          @IsScanNow = params['IsScanNow']
          @EnableCron = params['EnableCron']
          @EnableScanSubEnterprise = params['EnableScanSubEnterprise']
          @EnableAuth = params['EnableAuth']
          @AuthStartAt = params['AuthStartAt']
          @AuthEndAt = params['AuthEndAt']
          @AuthFile = params['AuthFile']
          @ScanTime = params['ScanTime']
          @Icon = params['Icon']
          @Qps = params['Qps']
          @SubCompanyLevel = params['SubCompanyLevel']
          @IsIncludeFullScan = params['IsIncludeFullScan']
          @PortScanQps = params['PortScanQps']
          @SingleIPTaskLimit = params['SingleIPTaskLimit']
          @HighRiskAck = params['HighRiskAck']
          @ScanRateAckChecklist = params['ScanRateAckChecklist']
          unless params['ScanPriority'].nil?
            @ScanPriority = ScanPriorityReq.new
            @ScanPriority.deserialize(params['ScanPriority'])
          end
        end
      end

      # ModifyCustomer返回参数结构体
      class ModifyCustomerResponse < TencentCloud::Common::AbstractModel
        # @param Id: <p>企业ID</p>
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

      # ModifyLabel请求参数结构体
      class ModifyLabelRequest < TencentCloud::Common::AbstractModel
        # @param Module: 模块，包括：enterprise：企业架构，domain：主域名，sub_domain：子域名，asset：IP资产，port：端口服务，http：HTTP资产，vul：漏洞信息，app：APP，wechat_applet：微信小程序，wechat_official_account：微信公众号，github：Github信息泄露，manage：管理后台暴露，config：目录爆破，dark_web：暗网泄露，net_disk：文库网盘泄露，supply_chain：供应链，weak_password：弱口令，sensitive_info：敏感信息泄露
        # @type Module: String
        # @param CustomerIdList: 企业ID列表，可多选
        # @type CustomerIdList: Array
        # @param Id: 资产或风险主键ID
        # @type Id: Integer
        # @param CustomerId: 企业ID，在企业管理页面查看
        # @type CustomerId: Integer
        # @param IsAggregation: 是否聚合数据
        # @type IsAggregation: Boolean
        # @param Labels: 标签详情
        # @type Labels: String
        # @param Ids: 资产或风险主键ID列表
        # @type Ids: Array

        attr_accessor :Module, :CustomerIdList, :Id, :CustomerId, :IsAggregation, :Labels, :Ids

        def initialize(_module=nil, customeridlist=nil, id=nil, customerid=nil, isaggregation=nil, labels=nil, ids=nil)
          @Module = _module
          @CustomerIdList = customeridlist
          @Id = id
          @CustomerId = customerid
          @IsAggregation = isaggregation
          @Labels = labels
          @Ids = ids
        end

        def deserialize(params)
          @Module = params['Module']
          @CustomerIdList = params['CustomerIdList']
          @Id = params['Id']
          @CustomerId = params['CustomerId']
          @IsAggregation = params['IsAggregation']
          @Labels = params['Labels']
          @Ids = params['Ids']
        end
      end

      # ModifyLabel返回参数结构体
      class ModifyLabelResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifySeedStatus请求参数结构体
      class ModifySeedStatusRequest < TencentCloud::Common::AbstractModel
        # @param Id: ID
        # @type Id: Integer
        # @param IsValid: 是否可信
        # @type IsValid: Boolean

        attr_accessor :Id, :IsValid

        def initialize(id=nil, isvalid=nil)
          @Id = id
          @IsValid = isvalid
        end

        def deserialize(params)
          @Id = params['Id']
          @IsValid = params['IsValid']
        end
      end

      # ModifySeedStatus返回参数结构体
      class ModifySeedStatusResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 优先级出参
      class ScanPriorityDisplay < TencentCloud::Common::AbstractModel
        # @param OnlyScanNewAsset: <p>只对新增资产进行漏洞扫描</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OnlyScanNewAsset: Boolean
        # @param PriorityRules: <p>启用的优先级规则(有序):new_asset,high_risk_port,admin_panel,high_risk_fingerprint</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PriorityRules: Array

        attr_accessor :OnlyScanNewAsset, :PriorityRules

        def initialize(onlyscannewasset=nil, priorityrules=nil)
          @OnlyScanNewAsset = onlyscannewasset
          @PriorityRules = priorityrules
        end

        def deserialize(params)
          @OnlyScanNewAsset = params['OnlyScanNewAsset']
          @PriorityRules = params['PriorityRules']
        end
      end

      # 优先级入参
      class ScanPriorityReq < TencentCloud::Common::AbstractModel
        # @param OnlyScanNewAsset: <p>只对新增资产进行漏洞扫描</p>
        # @type OnlyScanNewAsset: Boolean
        # @param PriorityRules: <p>启用的优先级规则(有序):new_asset,high_risk_port,admin_panel,high_risk_fingerprint</p>
        # @type PriorityRules: Array

        attr_accessor :OnlyScanNewAsset, :PriorityRules

        def initialize(onlyscannewasset=nil, priorityrules=nil)
          @OnlyScanNewAsset = onlyscannewasset
          @PriorityRules = priorityrules
        end

        def deserialize(params)
          @OnlyScanNewAsset = params['OnlyScanNewAsset']
          @PriorityRules = params['PriorityRules']
        end
      end

      # StopJobRecord请求参数结构体
      class StopJobRecordRequest < TencentCloud::Common::AbstractModel
        # @param CustomerId: 企业ID
        # @type CustomerId: Integer
        # @param JobRecordId: 任务ID
        # @type JobRecordId: Integer

        attr_accessor :CustomerId, :JobRecordId

        def initialize(customerid=nil, jobrecordid=nil)
          @CustomerId = customerid
          @JobRecordId = jobrecordid
        end

        def deserialize(params)
          @CustomerId = params['CustomerId']
          @JobRecordId = params['JobRecordId']
        end
      end

      # StopJobRecord返回参数结构体
      class StopJobRecordResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

    end
  end
end

