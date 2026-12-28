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
  module Kms
    module V20190118
      # 算法的名称 和 标识
      class AlgorithmInfo < TencentCloud::Common::AbstractModel
        # @param KeyUsage: 算法的标识
        # @type KeyUsage: String
        # @param Algorithm: 算法的名称
        # @type Algorithm: String

        attr_accessor :KeyUsage, :Algorithm

        def initialize(keyusage=nil, algorithm=nil)
          @KeyUsage = keyusage
          @Algorithm = algorithm
        end

        def deserialize(params)
          @KeyUsage = params['KeyUsage']
          @Algorithm = params['Algorithm']
        end
      end

      # ArchiveKey请求参数结构体
      class ArchiveKeyRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: CMK唯一标识符
        # @type KeyId: String
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :KeyId, :MemberAccount

        def initialize(keyid=nil, memberaccount=nil)
          @KeyId = keyid
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # ArchiveKey返回参数结构体
      class ArchiveKeyResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # AsymmetricRsaDecrypt请求参数结构体
      class AsymmetricRsaDecryptRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>CMK的唯一标识</p>
        # @type KeyId: String
        # @param Ciphertext: <p>使用PublicKey加密的密文，Base64编码</p>
        # @type Ciphertext: String
        # @param Algorithm: <p>在使用公钥加密时对应的算法：当前支持RSAES_OAEP_SHA_1、RSAES_OAEP_SHA_256</p>
        # @type Algorithm: String

        attr_accessor :KeyId, :Ciphertext, :Algorithm

        def initialize(keyid=nil, ciphertext=nil, algorithm=nil)
          @KeyId = keyid
          @Ciphertext = ciphertext
          @Algorithm = algorithm
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @Ciphertext = params['Ciphertext']
          @Algorithm = params['Algorithm']
        end
      end

      # AsymmetricRsaDecrypt返回参数结构体
      class AsymmetricRsaDecryptResponse < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>CMK的唯一标识</p>
        # @type KeyId: String
        # @param Plaintext: <p>解密后的明文，base64编码</p>
        # @type Plaintext: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyId, :Plaintext, :RequestId

        def initialize(keyid=nil, plaintext=nil, requestid=nil)
          @KeyId = keyid
          @Plaintext = plaintext
          @RequestId = requestid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @Plaintext = params['Plaintext']
          @RequestId = params['RequestId']
        end
      end

      # AsymmetricSm2Decrypt请求参数结构体
      class AsymmetricSm2DecryptRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: CMK的唯一标识
        # @type KeyId: String
        # @param Ciphertext: 使用PublicKey加密的密文，Base64编码，原始密文格式需要为C1C3C2_ASN1。原始密文长度不能超过256字节。
        # @type Ciphertext: String

        attr_accessor :KeyId, :Ciphertext

        def initialize(keyid=nil, ciphertext=nil)
          @KeyId = keyid
          @Ciphertext = ciphertext
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @Ciphertext = params['Ciphertext']
        end
      end

      # AsymmetricSm2Decrypt返回参数结构体
      class AsymmetricSm2DecryptResponse < TencentCloud::Common::AbstractModel
        # @param KeyId: CMK的唯一标识
        # @type KeyId: String
        # @param Plaintext: 解密后的明文，base64编码
        # @type Plaintext: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyId, :Plaintext, :RequestId

        def initialize(keyid=nil, plaintext=nil, requestid=nil)
          @KeyId = keyid
          @Plaintext = plaintext
          @RequestId = requestid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @Plaintext = params['Plaintext']
          @RequestId = params['RequestId']
        end
      end

      # BindCloudResource请求参数结构体
      class BindCloudResourceRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: cmk的ID
        # @type KeyId: String
        # @param ProductId: 云产品的唯一性标识符
        # @type ProductId: String
        # @param ResourceId: 资源/实例ID，由调用方根据自己的云产品特征来定义，以字符串形式做存储。
        # @type ResourceId: String

        attr_accessor :KeyId, :ProductId, :ResourceId

        def initialize(keyid=nil, productid=nil, resourceid=nil)
          @KeyId = keyid
          @ProductId = productid
          @ResourceId = resourceid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @ProductId = params['ProductId']
          @ResourceId = params['ResourceId']
        end
      end

      # BindCloudResource返回参数结构体
      class BindCloudResourceResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # CancelDataKeyDeletion请求参数结构体
      class CancelDataKeyDeletionRequest < TencentCloud::Common::AbstractModel
        # @param DataKeyId: 数据密钥的唯一标志符
        # @type DataKeyId: String
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :DataKeyId, :MemberAccount

        def initialize(datakeyid=nil, memberaccount=nil)
          @DataKeyId = datakeyid
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @DataKeyId = params['DataKeyId']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # CancelDataKeyDeletion返回参数结构体
      class CancelDataKeyDeletionResponse < TencentCloud::Common::AbstractModel
        # @param DataKeyId: 唯一标志被计划删除的数据密钥
        # @type DataKeyId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataKeyId, :RequestId

        def initialize(datakeyid=nil, requestid=nil)
          @DataKeyId = datakeyid
          @RequestId = requestid
        end

        def deserialize(params)
          @DataKeyId = params['DataKeyId']
          @RequestId = params['RequestId']
        end
      end

      # CancelKeyArchive请求参数结构体
      class CancelKeyArchiveRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: CMK唯一标识符
        # @type KeyId: String
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :KeyId, :MemberAccount

        def initialize(keyid=nil, memberaccount=nil)
          @KeyId = keyid
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # CancelKeyArchive返回参数结构体
      class CancelKeyArchiveResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # CancelKeyDeletion请求参数结构体
      class CancelKeyDeletionRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: 需要被取消删除的CMK的唯一标志
        # @type KeyId: String
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :KeyId, :MemberAccount

        def initialize(keyid=nil, memberaccount=nil)
          @KeyId = keyid
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # CancelKeyDeletion返回参数结构体
      class CancelKeyDeletionResponse < TencentCloud::Common::AbstractModel
        # @param KeyId: 唯一标志被取消删除的CMK。
        # @type KeyId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyId, :RequestId

        def initialize(keyid=nil, requestid=nil)
          @KeyId = keyid
          @RequestId = requestid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @RequestId = params['RequestId']
        end
      end

      # CreateKey请求参数结构体
      class CreateKeyRequest < TencentCloud::Common::AbstractModel
        # @param Alias: <p>作为密钥更容易辨识，更容易被人看懂的别名， 不可为空，1-60个字母数字 - _ 的组合，首字符必须为字母或者数字。以 kms- 作为前缀的用于云产品使用，Alias 不可重复。</p>
        # @type Alias: String
        # @param Description: <p>CMK 的描述，最大1024字节</p>
        # @type Description: String
        # @param KeyUsage: <p>指定key的用途，默认为  &quot;ENCRYPT_DECRYPT&quot; 表示创建对称加解密密钥，其它支持用途 “ASYMMETRIC_DECRYPT_RSA_2048” 表示创建用于加解密的RSA2048非对称密钥，“ASYMMETRIC_DECRYPT_RSA_3072”表示创建用于加解密的RSA3072非对称密钥，“ASYMMETRIC_DECRYPT_RSA_4096”表示创建用于加解密的RSA4096非对称密钥，“ASYMMETRIC_DECRYPT_SM2” 表示创建用于加解密的SM2非对称密钥，“ASYMMETRIC_SIGN_VERIFY_SM2” 表示创建用于签名验签的SM2非对称密钥，“ASYMMETRIC_SIGN_VERIFY_ECC” 表示创建用于签名验签的ECC非对称密钥，“ASYMMETRIC_SIGN_VERIFY_RSA_2048” 表示创建用于签名验签的RSA_2048非对称密钥，“ASYMMETRIC_SIGN_VERIFY_RSA_3072” 表示创建用于签名验签的RSA_3072非对称密钥，“ASYMMETRIC_SIGN_VERIFY_RSA_4096” 表示创建用于签名验签的RSA_4096非对称密钥，“ASYMMETRIC_SIGN_VERIFY_ECDSA384”表示创建用于签名验签的 ECDSA384 非对称密钥，<br>“ASYMMETRIC_SIGN_VERIFY_EC_SECP256K1”表示创建用于签名验签的 ECC_SECG_P256K1 非对称密钥，<br>“ASYMMETRIC_SIGN_VERIFY_EC_P521”表示创建用于签名验签的 ECC_NIST_P521 非对称密钥，<br>“ASYMMETRIC_SIGN_VERIFY_ED25519”表示创建用于签名验签的 ED25519 非对称密钥，<br>&quot;ASYMMETRIC_SIGN_VERIFY_ML_DSA_44&quot;表示创建用户签名验签的ML_DSA_44非对称密钥，<br>&quot;ASYMMETRIC_SIGN_VERIFY_ML_DSA_65&quot;表示创建用户签名验签的ML_DSA_65非对称密钥，<br>&quot;ASYMMETRIC_SIGN_VERIFY_ML_DSA_87&quot;表示创建用户签名验签的ML_DSA_87非对称密钥。完整的密钥用途与算法支持列表可通过 ListAlgorithms 接口获取。</p>
        # @type KeyUsage: String
        # @param Type: <p>指定key类型，默认为1，1表示默认类型，由KMS创建CMK密钥，2 表示EXTERNAL 类型，该类型需要用户导入密钥材料，参考 GetParametersForImport 和 ImportKeyMaterial 接口</p>
        # @type Type: Integer
        # @param Tags: <p>标签列表</p>
        # @type Tags: Array
        # @param HsmClusterId: <p>KMS 高级版对应的 HSM 集群 ID（仅对 KMS 独占版/托管版服务实例有效）。可通过查询 HSM 集群列表接口获取或在控制台查看</p>
        # @type HsmClusterId: String

        attr_accessor :Alias, :Description, :KeyUsage, :Type, :Tags, :HsmClusterId

        def initialize(_alias=nil, description=nil, keyusage=nil, type=nil, tags=nil, hsmclusterid=nil)
          @Alias = _alias
          @Description = description
          @KeyUsage = keyusage
          @Type = type
          @Tags = tags
          @HsmClusterId = hsmclusterid
        end

        def deserialize(params)
          @Alias = params['Alias']
          @Description = params['Description']
          @KeyUsage = params['KeyUsage']
          @Type = params['Type']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @HsmClusterId = params['HsmClusterId']
        end
      end

      # CreateKey返回参数结构体
      class CreateKeyResponse < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>CMK的全局唯一标识符</p>
        # @type KeyId: String
        # @param Alias: <p>作为密钥更容易辨识，更容易被人看懂的别名</p>
        # @type Alias: String
        # @param CreateTime: <p>密钥创建时间，unix时间戳</p>
        # @type CreateTime: Integer
        # @param Description: <p>CMK的描述</p>
        # @type Description: String
        # @param KeyState: <p>CMK的状态</p>
        # @type KeyState: String
        # @param KeyUsage: <p>CMK的用途</p>
        # @type KeyUsage: String
        # @param TagCode: <p>标签操作的返回码. 0: 成功；1: 内部错误；2: 业务处理错误</p>
        # @type TagCode: Integer
        # @param TagMsg: <p>标签操作的返回信息</p>
        # @type TagMsg: String
        # @param HsmClusterId: <p>HSM 集群 ID（仅对 KMS 独占版/托管版服务实例有效）</p>
        # @type HsmClusterId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyId, :Alias, :CreateTime, :Description, :KeyState, :KeyUsage, :TagCode, :TagMsg, :HsmClusterId, :RequestId

        def initialize(keyid=nil, _alias=nil, createtime=nil, description=nil, keystate=nil, keyusage=nil, tagcode=nil, tagmsg=nil, hsmclusterid=nil, requestid=nil)
          @KeyId = keyid
          @Alias = _alias
          @CreateTime = createtime
          @Description = description
          @KeyState = keystate
          @KeyUsage = keyusage
          @TagCode = tagcode
          @TagMsg = tagmsg
          @HsmClusterId = hsmclusterid
          @RequestId = requestid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @Alias = params['Alias']
          @CreateTime = params['CreateTime']
          @Description = params['Description']
          @KeyState = params['KeyState']
          @KeyUsage = params['KeyUsage']
          @TagCode = params['TagCode']
          @TagMsg = params['TagMsg']
          @HsmClusterId = params['HsmClusterId']
          @RequestId = params['RequestId']
        end
      end

      # CreateKmsInstance请求参数结构体
      class CreateKmsInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceChargeType: <p>实例付费类型(PREPAID)</p>
        # @type InstanceChargeType: String
        # @param ProductVersion: <p>版本类型</p><p>枚举值：</p><ul><li>professional： 专业版</li></ul>
        # @type ProductVersion: String
        # @param InstanceChargePrepaid: <p>预付费实例信息</p>
        # @type InstanceChargePrepaid: :class:`Tencentcloud::Kms.v20190118.models.InstanceChargePrepaid`
        # @param ClientToken: <p>可重入客户端ID</p>
        # @type ClientToken: String
        # @param Tags: <p>实例标签</p>
        # @type Tags: Array

        attr_accessor :InstanceChargeType, :ProductVersion, :InstanceChargePrepaid, :ClientToken, :Tags

        def initialize(instancechargetype=nil, productversion=nil, instancechargeprepaid=nil, clienttoken=nil, tags=nil)
          @InstanceChargeType = instancechargetype
          @ProductVersion = productversion
          @InstanceChargePrepaid = instancechargeprepaid
          @ClientToken = clienttoken
          @Tags = tags
        end

        def deserialize(params)
          @InstanceChargeType = params['InstanceChargeType']
          @ProductVersion = params['ProductVersion']
          unless params['InstanceChargePrepaid'].nil?
            @InstanceChargePrepaid = InstanceChargePrepaid.new
            @InstanceChargePrepaid.deserialize(params['InstanceChargePrepaid'])
          end
          @ClientToken = params['ClientToken']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
        end
      end

      # CreateKmsInstance返回参数结构体
      class CreateKmsInstanceResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param DealName: <p>计费订单号</p>
        # @type DealName: String
        # @param BillId: <p>计费冻结流水号</p>
        # @type BillId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceId, :DealName, :BillId, :RequestId

        def initialize(instanceid=nil, dealname=nil, billid=nil, requestid=nil)
          @InstanceId = instanceid
          @DealName = dealname
          @BillId = billid
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @DealName = params['DealName']
          @BillId = params['BillId']
          @RequestId = params['RequestId']
        end
      end

      # CreateWhiteBoxKey请求参数结构体
      class CreateWhiteBoxKeyRequest < TencentCloud::Common::AbstractModel
        # @param Alias: 作为密钥更容易辨识，更容易被人看懂的别名， 不可为空，1-60个字母数字 - _ 的组合，首字符必须为字母或者数字。Alias不可重复。
        # @type Alias: String
        # @param Algorithm: 创建密钥所有的算法类型，支持的取值：AES_256,SM4
        # @type Algorithm: String
        # @param Description: 密钥的描述，最大1024字节
        # @type Description: String
        # @param Tags: 标签列表
        # @type Tags: Array

        attr_accessor :Alias, :Algorithm, :Description, :Tags

        def initialize(_alias=nil, algorithm=nil, description=nil, tags=nil)
          @Alias = _alias
          @Algorithm = algorithm
          @Description = description
          @Tags = tags
        end

        def deserialize(params)
          @Alias = params['Alias']
          @Algorithm = params['Algorithm']
          @Description = params['Description']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
        end
      end

      # CreateWhiteBoxKey返回参数结构体
      class CreateWhiteBoxKeyResponse < TencentCloud::Common::AbstractModel
        # @param EncryptKey: 用于加密的密钥，base64编码
        # @type EncryptKey: String
        # @param DecryptKey: 用于解密的密钥，base64编码
        # @type DecryptKey: String
        # @param KeyId: 白盒密钥的全局唯一标识符
        # @type KeyId: String
        # @param TagCode: 标签操作的返回码. 0: 成功；1: 内部错误；2: 业务处理错误
        # @type TagCode: Integer
        # @param TagMsg: 标签操作的返回信息
        # @type TagMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EncryptKey, :DecryptKey, :KeyId, :TagCode, :TagMsg, :RequestId

        def initialize(encryptkey=nil, decryptkey=nil, keyid=nil, tagcode=nil, tagmsg=nil, requestid=nil)
          @EncryptKey = encryptkey
          @DecryptKey = decryptkey
          @KeyId = keyid
          @TagCode = tagcode
          @TagMsg = tagmsg
          @RequestId = requestid
        end

        def deserialize(params)
          @EncryptKey = params['EncryptKey']
          @DecryptKey = params['DecryptKey']
          @KeyId = params['KeyId']
          @TagCode = params['TagCode']
          @TagMsg = params['TagMsg']
          @RequestId = params['RequestId']
        end
      end

      # 数据密钥属性
      class DataKey < TencentCloud::Common::AbstractModel
        # @param DataKeyId: DataKey的全局唯一标识。
        # @type DataKeyId: String

        attr_accessor :DataKeyId

        def initialize(datakeyid=nil)
          @DataKeyId = datakeyid
        end

        def deserialize(params)
          @DataKeyId = params['DataKeyId']
        end
      end

      # 数据密钥属性信息
      class DataKeyMetadata < TencentCloud::Common::AbstractModel
        # @param DataKeyId: <p>DataKey的全局唯一标识</p>
        # @type DataKeyId: String
        # @param KeyId: <p>CMK的全局唯一标识</p>
        # @type KeyId: String
        # @param KeyName: <p>CMK的名称</p>
        # @type KeyName: String
        # @param DataKeyName: <p>作为密钥更容易辨识，更容易被人看懂的数据密钥名称</p>
        # @type DataKeyName: String
        # @param NumberOfBytes: <p>数据密钥的长度,单位字节</p>
        # @type NumberOfBytes: Integer
        # @param CreateTime: <p>密钥创建时间</p>
        # @type CreateTime: Integer
        # @param Description: <p>DataKey的描述</p>
        # @type Description: String
        # @param KeyState: <p>DataKey的状态， 取值为：Enabled | Disabled | PendingDelete</p>
        # @type KeyState: String
        # @param CreatorUin: <p>创建者</p>
        # @type CreatorUin: Integer
        # @param Owner: <p>数据密钥的创建者，用户创建的为 user，授权各云产品自动创建的为对应的产品名</p>
        # @type Owner: String
        # @param DeletionDate: <p>计划删除的时间</p>
        # @type DeletionDate: Integer
        # @param Origin: <p>DataKey 密钥材料类型，由KMS创建的为： TENCENT_KMS， 由用户导入的类型为：EXTERNAL</p>
        # @type Origin: String
        # @param HsmClusterId: <p>HSM 集群 ID（仅对 KMS 独占版/托管版服务实例有效）</p>
        # @type HsmClusterId: String
        # @param ResourceId: <p>资源ID，格式：creatorUin/$creatorUin/$dataKeyId</p>
        # @type ResourceId: String
        # @param IsSyncReplica: <p>密钥是否是主副本。0:主本，1:同步副本。</p>
        # @type IsSyncReplica: Integer
        # @param SourceRegion: <p>同步的原始地域</p>
        # @type SourceRegion: String
        # @param SyncStatus: <p>密钥同步的状态，0:未同步，1:同步成功，2:同步失败，3:同步中。</p>
        # @type SyncStatus: Integer
        # @param SyncMessages: <p>同步的结果描述</p>
        # @type SyncMessages: String
        # @param SyncStartTime: <p>同步的开始时间</p>
        # @type SyncStartTime: Integer
        # @param SyncEndTime: <p>同步的结束时间</p>
        # @type SyncEndTime: Integer
        # @param SourceHsmClusterId: <p>同步的原始集群，如果为空，是公有云公共集群</p>
        # @type SourceHsmClusterId: String
        # @param AccountAppId: <p>成员账号appId</p>
        # @type AccountAppId: Integer
        # @param AccountUin: <p>成员账号uin</p>
        # @type AccountUin: Integer
        # @param AccountName: <p>成员账号名称</p>
        # @type AccountName: String
        # @param CreatorUinString: <p>创建者UIN</p>
        # @type CreatorUinString: String

        attr_accessor :DataKeyId, :KeyId, :KeyName, :DataKeyName, :NumberOfBytes, :CreateTime, :Description, :KeyState, :CreatorUin, :Owner, :DeletionDate, :Origin, :HsmClusterId, :ResourceId, :IsSyncReplica, :SourceRegion, :SyncStatus, :SyncMessages, :SyncStartTime, :SyncEndTime, :SourceHsmClusterId, :AccountAppId, :AccountUin, :AccountName, :CreatorUinString

        def initialize(datakeyid=nil, keyid=nil, keyname=nil, datakeyname=nil, numberofbytes=nil, createtime=nil, description=nil, keystate=nil, creatoruin=nil, owner=nil, deletiondate=nil, origin=nil, hsmclusterid=nil, resourceid=nil, issyncreplica=nil, sourceregion=nil, syncstatus=nil, syncmessages=nil, syncstarttime=nil, syncendtime=nil, sourcehsmclusterid=nil, accountappid=nil, accountuin=nil, accountname=nil, creatoruinstring=nil)
          @DataKeyId = datakeyid
          @KeyId = keyid
          @KeyName = keyname
          @DataKeyName = datakeyname
          @NumberOfBytes = numberofbytes
          @CreateTime = createtime
          @Description = description
          @KeyState = keystate
          @CreatorUin = creatoruin
          @Owner = owner
          @DeletionDate = deletiondate
          @Origin = origin
          @HsmClusterId = hsmclusterid
          @ResourceId = resourceid
          @IsSyncReplica = issyncreplica
          @SourceRegion = sourceregion
          @SyncStatus = syncstatus
          @SyncMessages = syncmessages
          @SyncStartTime = syncstarttime
          @SyncEndTime = syncendtime
          @SourceHsmClusterId = sourcehsmclusterid
          @AccountAppId = accountappid
          @AccountUin = accountuin
          @AccountName = accountname
          @CreatorUinString = creatoruinstring
        end

        def deserialize(params)
          @DataKeyId = params['DataKeyId']
          @KeyId = params['KeyId']
          @KeyName = params['KeyName']
          @DataKeyName = params['DataKeyName']
          @NumberOfBytes = params['NumberOfBytes']
          @CreateTime = params['CreateTime']
          @Description = params['Description']
          @KeyState = params['KeyState']
          @CreatorUin = params['CreatorUin']
          @Owner = params['Owner']
          @DeletionDate = params['DeletionDate']
          @Origin = params['Origin']
          @HsmClusterId = params['HsmClusterId']
          @ResourceId = params['ResourceId']
          @IsSyncReplica = params['IsSyncReplica']
          @SourceRegion = params['SourceRegion']
          @SyncStatus = params['SyncStatus']
          @SyncMessages = params['SyncMessages']
          @SyncStartTime = params['SyncStartTime']
          @SyncEndTime = params['SyncEndTime']
          @SourceHsmClusterId = params['SourceHsmClusterId']
          @AccountAppId = params['AccountAppId']
          @AccountUin = params['AccountUin']
          @AccountName = params['AccountName']
          @CreatorUinString = params['CreatorUinString']
        end
      end

      # Decrypt请求参数结构体
      class DecryptRequest < TencentCloud::Common::AbstractModel
        # @param CiphertextBlob: <p>待解密的密文数据</p>
        # @type CiphertextBlob: String
        # @param EncryptionContext: <p>key/value对的json字符串，如果Encrypt指定了该参数，则在调用Decrypt API时需要提供同样的参数，最大支持1024字符</p>
        # @type EncryptionContext: String
        # @param EncryptionPublicKey: <p>PEM 格式公钥字符串，如果是ML-KEM算法的公钥则为原始 ML-KEM 公钥字节的 RFC 4648 标准 Base64，支持 RSA2048，RSA3072，RSA4096 ，ML_KEM_768，ML_KEM_1024 和 SM2 公钥，用于对返回数据中的 Plaintext 值进行加密。若为空，则不对 Plaintext 值加密。</p>
        # @type EncryptionPublicKey: String
        # @param EncryptionAlgorithm: <p>非对称加密算法，配合 EncryptionPublicKey 对返回数据进行加密。目前支持：SM2（以 C1C3C2 格式返回密文），SM2_C1C3C2_ASN1 （以 C1C3C2 ASN1 格式返回密文），RSAES_OAEP_SHA_1，RSAES_OAEP_SHA_256，ML_KEM_768，ML_KEM_1024。若为空，则默认为 SM2。</p>
        # @type EncryptionAlgorithm: String
        # @param KemKdf: <p>该字段只对ML-KEM算法场景有效，ML-KEM 共享秘密的密钥派生算法，只对 ML-KEM 算法场景有效，仅在 EncryptionAlgorithm 为 ML_KEM_768 或 ML_KEM_1024 时有效。当前仅支持 HKDF-SHA256，未指定时默认使用该算法。</p><p>客户端先使用与 KemAlgorithm 匹配的 ML-KEM 私钥解封装响应中的 KemCiphertext，得到 32 字节共享秘密：<br>shared_secret = ML-KEM-Decapsulate(<br>    private_key,<br>    Base64Decode(KemCiphertext)<br>)</p><p>再按以下固定参数派生 KEK：<br>KEK = HKDF-SHA256(<br>    IKM    = shared_secret,<br>    salt   = 未提供,<br>    info   = ASCII(&quot;tencent-kms-dek-delivery-ml-kem&quot;),<br>    length = 32 或 16<br>)</p><p>DekWrapAlgorithm=AES_256_GCM 时，KEK 长度为 32 字节。<br>DekWrapAlgorithm=SM4_GCM 时，KEK 长度为 16 字节。<br>salt目前不需要提供，Python 中 salt=None，Go 中传 nil。<br>info区分大小写，固定为&quot;tencent-kms-dek-delivery-ml-kem&quot;。<br>共享秘密和 KEK 不得持久化、传输或记录到日志中。</p>
        # @type KemKdf: String
        # @param DekWrapAlgorithm: <p>该字段只对ML-KEM算法场景有效，ML-KEM 场景下保护返回数据密钥 DEK 的算法，可选 AES_256_GCM 或 SM4_GCM；未指定时默认使用 AES_256_GCM。</p><p>客户端执行 GCM 认证解密前，必须按以下字节协议计算 AAD。|| 表示字节拼接，u32be(n) 表示 4 字节无符号大端整数：</p><p>AAD = u32be(len(F1)) || F1<br>   || u32be(len(F2)) || F2<br>   || u32be(len(F3)) || F3<br>   || u32be(len(F4)) || F4</p><p>F1 = UTF8(请求中的 KeyId)<br>F2 = ASCII(响应中的 KemAlgorithm)<br>F3 = ASCII(响应中的 DekWrapAlgorithm)<br>F4 = UTF8(请求中 EncryptionContext 解码后的原始字符串值)<br>len(Fn) 是字段编码后的字节长度，不是字符数量。未传 EncryptionContext 时，F4 为零长度字节串，但仍须写入 u32be(0)。EncryptionContext 不得重新格式化或重新序列化，否则会导致 AAD 不一致和 GCM 认证失败。</p>
        # @type DekWrapAlgorithm: String

        attr_accessor :CiphertextBlob, :EncryptionContext, :EncryptionPublicKey, :EncryptionAlgorithm, :KemKdf, :DekWrapAlgorithm

        def initialize(ciphertextblob=nil, encryptioncontext=nil, encryptionpublickey=nil, encryptionalgorithm=nil, kemkdf=nil, dekwrapalgorithm=nil)
          @CiphertextBlob = ciphertextblob
          @EncryptionContext = encryptioncontext
          @EncryptionPublicKey = encryptionpublickey
          @EncryptionAlgorithm = encryptionalgorithm
          @KemKdf = kemkdf
          @DekWrapAlgorithm = dekwrapalgorithm
        end

        def deserialize(params)
          @CiphertextBlob = params['CiphertextBlob']
          @EncryptionContext = params['EncryptionContext']
          @EncryptionPublicKey = params['EncryptionPublicKey']
          @EncryptionAlgorithm = params['EncryptionAlgorithm']
          @KemKdf = params['KemKdf']
          @DekWrapAlgorithm = params['DekWrapAlgorithm']
        end
      end

      # Decrypt返回参数结构体
      class DecryptResponse < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>CMK的全局唯一标识</p>
        # @type KeyId: String
        # @param Plaintext: <p>若调用时未提供 EncryptionPublicKey，该字段值为生成的数据密钥 DataKey 的 Base64 编码的明文，需进行 Base64 解码以获取 DataKey 明文；若调用时提供了RSA或者SM2的 EncryptionPublicKey，则该字段值为使用 EncryptionPublicKey 公钥进行非对称加密后的 Base64 编码的密文。需在 Base64 解码后，使用用户上传的公钥对应的私钥进行进一步解密，以获取 DataKey 明文；如果EncryptionPublicKey 是 ML-KEM 算法公钥，客户端须先执行标准 Base64 解码，并按以下格式拆分：<br>wrapped   = Base64Decode(Plaintext)<br>wrapped   = nonce[12] || ciphertext || tag[16]<br>nonce       = wrapped[0:12]<br>ciphertext = wrapped[12:-16]<br>tag            = wrapped[-16:]</p><p>最后使用 KemKdf 派生的 KEK（派生方法详见KemKdf字段描述）和计算的 AAD （派生方法详见DekWrapAlgorithm字段描述中AAD计算方法）执行认证解密：<br>DEK = GCM-Decrypt(<br>    algorithm  = AES-256 或 SM4,<br>    key        = KEK,<br>    nonce      = nonce,<br>    ciphertext = ciphertext,<br>    tag        = tag,<br>    aad        = AAD<br>)<br>AES-GCM 和 SM4-GCM 均不使用填充。认证失败时必须终止处理，不得忽略 AAD 重试或使用未认证的输出。</p>
        # @type Plaintext: String
        # @param KemCiphertext: <p>ML-KEM 封装密文的 Base64 编码，用于接收方解封装共享密钥。</p>
        # @type KemCiphertext: String
        # @param KemAlgorithm: <p>实际使用的 ML-KEM 算法（ML_KEM_768 或 ML_KEM_1024）。</p>
        # @type KemAlgorithm: String
        # @param DekWrapAlgorithm: <p>ML-KEM 交付时实际用于加密返回数据的算法（AES_256_GCM 或 SM4_GCM）。</p>
        # @type DekWrapAlgorithm: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyId, :Plaintext, :KemCiphertext, :KemAlgorithm, :DekWrapAlgorithm, :RequestId

        def initialize(keyid=nil, plaintext=nil, kemciphertext=nil, kemalgorithm=nil, dekwrapalgorithm=nil, requestid=nil)
          @KeyId = keyid
          @Plaintext = plaintext
          @KemCiphertext = kemciphertext
          @KemAlgorithm = kemalgorithm
          @DekWrapAlgorithm = dekwrapalgorithm
          @RequestId = requestid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @Plaintext = params['Plaintext']
          @KemCiphertext = params['KemCiphertext']
          @KemAlgorithm = params['KemAlgorithm']
          @DekWrapAlgorithm = params['DekWrapAlgorithm']
          @RequestId = params['RequestId']
        end
      end

      # DeleteImportedKeyMaterial请求参数结构体
      class DeleteImportedKeyMaterialRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>指定需要删除密钥材料的EXTERNAL CMK。可通过查询主密钥列表接口获取或在控制台 CMK 列表查看。</p>
        # @type KeyId: String

        attr_accessor :KeyId

        def initialize(keyid=nil)
          @KeyId = keyid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
        end
      end

      # DeleteImportedKeyMaterial返回参数结构体
      class DeleteImportedKeyMaterialResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteWhiteBoxKey请求参数结构体
      class DeleteWhiteBoxKeyRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: 白盒密钥的全局唯一标识符
        # @type KeyId: String

        attr_accessor :KeyId

        def initialize(keyid=nil)
          @KeyId = keyid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
        end
      end

      # DeleteWhiteBoxKey返回参数结构体
      class DeleteWhiteBoxKeyResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DescribeDataKey请求参数结构体
      class DescribeDataKeyRequest < TencentCloud::Common::AbstractModel
        # @param DataKeyId: 数据密钥全局唯一标识符
        # @type DataKeyId: String
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :DataKeyId, :MemberAccount

        def initialize(datakeyid=nil, memberaccount=nil)
          @DataKeyId = datakeyid
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @DataKeyId = params['DataKeyId']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # DescribeDataKey返回参数结构体
      class DescribeDataKeyResponse < TencentCloud::Common::AbstractModel
        # @param DataKeyMetadata: 数据密钥属性信息
        # @type DataKeyMetadata: :class:`Tencentcloud::Kms.v20190118.models.DataKeyMetadata`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataKeyMetadata, :RequestId

        def initialize(datakeymetadata=nil, requestid=nil)
          @DataKeyMetadata = datakeymetadata
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataKeyMetadata'].nil?
            @DataKeyMetadata = DataKeyMetadata.new
            @DataKeyMetadata.deserialize(params['DataKeyMetadata'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDataKeys请求参数结构体
      class DescribeDataKeysRequest < TencentCloud::Common::AbstractModel
        # @param DataKeyIds: <p>查询DataKey的ID列表，批量查询一次最多支持100个DataKeyId。可通过数据密钥列表接口获取或在控制台查看。</p>
        # @type DataKeyIds: Array
        # @param MemberAccount: <p>可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。</p>
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :DataKeyIds, :MemberAccount

        def initialize(datakeyids=nil, memberaccount=nil)
          @DataKeyIds = datakeyids
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @DataKeyIds = params['DataKeyIds']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # DescribeDataKeys返回参数结构体
      class DescribeDataKeysResponse < TencentCloud::Common::AbstractModel
        # @param DataKeyMetadatas: <p>返回数据密钥属性信息列表</p>
        # @type DataKeyMetadatas: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataKeyMetadatas, :RequestId

        def initialize(datakeymetadatas=nil, requestid=nil)
          @DataKeyMetadatas = datakeymetadatas
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataKeyMetadatas'].nil?
            @DataKeyMetadatas = []
            params['DataKeyMetadatas'].each do |i|
              datakeymetadata_tmp = DataKeyMetadata.new
              datakeymetadata_tmp.deserialize(i)
              @DataKeyMetadatas << datakeymetadata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeKey请求参数结构体
      class DescribeKeyRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: CMK全局唯一标识符
        # @type KeyId: String
        # @param MemberAccount: 可信服务成员账号信息
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :KeyId, :MemberAccount

        def initialize(keyid=nil, memberaccount=nil)
          @KeyId = keyid
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # DescribeKey返回参数结构体
      class DescribeKeyResponse < TencentCloud::Common::AbstractModel
        # @param KeyMetadata: 密钥属性信息。
        # @type KeyMetadata: :class:`Tencentcloud::Kms.v20190118.models.KeyMetadata`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyMetadata, :RequestId

        def initialize(keymetadata=nil, requestid=nil)
          @KeyMetadata = keymetadata
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['KeyMetadata'].nil?
            @KeyMetadata = KeyMetadata.new
            @KeyMetadata.deserialize(params['KeyMetadata'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeKeys请求参数结构体
      class DescribeKeysRequest < TencentCloud::Common::AbstractModel
        # @param KeyIds: <p>查询CMK的ID列表，批量查询一次最多支持100个KeyId。可通过查询主密钥列表接口获取或在控制台 CMK 列表查看。</p>
        # @type KeyIds: Array
        # @param MemberAccount: <p>可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。</p>
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :KeyIds, :MemberAccount

        def initialize(keyids=nil, memberaccount=nil)
          @KeyIds = keyids
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @KeyIds = params['KeyIds']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # DescribeKeys返回参数结构体
      class DescribeKeysResponse < TencentCloud::Common::AbstractModel
        # @param KeyMetadatas: <p>返回的属性信息列表</p>
        # @type KeyMetadatas: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyMetadatas, :RequestId

        def initialize(keymetadatas=nil, requestid=nil)
          @KeyMetadatas = keymetadatas
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['KeyMetadatas'].nil?
            @KeyMetadatas = []
            params['KeyMetadatas'].each do |i|
              keymetadata_tmp = KeyMetadata.new
              keymetadata_tmp.deserialize(i)
              @KeyMetadatas << keymetadata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeWhiteBoxDecryptKey请求参数结构体
      class DescribeWhiteBoxDecryptKeyRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>白盒密钥的全局唯一标识符</p>
        # @type KeyId: String

        attr_accessor :KeyId

        def initialize(keyid=nil)
          @KeyId = keyid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
        end
      end

      # DescribeWhiteBoxDecryptKey返回参数结构体
      class DescribeWhiteBoxDecryptKeyResponse < TencentCloud::Common::AbstractModel
        # @param DecryptKey: <p>白盒解密密钥，base64编码</p>
        # @type DecryptKey: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DecryptKey, :RequestId

        def initialize(decryptkey=nil, requestid=nil)
          @DecryptKey = decryptkey
          @RequestId = requestid
        end

        def deserialize(params)
          @DecryptKey = params['DecryptKey']
          @RequestId = params['RequestId']
        end
      end

      # DescribeWhiteBoxDeviceFingerprints请求参数结构体
      class DescribeWhiteBoxDeviceFingerprintsRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: 白盒密钥ID
        # @type KeyId: String

        attr_accessor :KeyId

        def initialize(keyid=nil)
          @KeyId = keyid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
        end
      end

      # DescribeWhiteBoxDeviceFingerprints返回参数结构体
      class DescribeWhiteBoxDeviceFingerprintsResponse < TencentCloud::Common::AbstractModel
        # @param DeviceFingerprints: 设备指纹列表
        # @type DeviceFingerprints: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DeviceFingerprints, :RequestId

        def initialize(devicefingerprints=nil, requestid=nil)
          @DeviceFingerprints = devicefingerprints
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DeviceFingerprints'].nil?
            @DeviceFingerprints = []
            params['DeviceFingerprints'].each do |i|
              devicefingerprint_tmp = DeviceFingerprint.new
              devicefingerprint_tmp.deserialize(i)
              @DeviceFingerprints << devicefingerprint_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeWhiteBoxKeyDetails请求参数结构体
      class DescribeWhiteBoxKeyDetailsRequest < TencentCloud::Common::AbstractModel
        # @param KeyStatus: 过滤条件：密钥的状态，0：disabled，1：enabled
        # @type KeyStatus: Integer
        # @param Offset: 含义跟 SQL 查询的 Offset 一致，表示本次获取从按一定顺序排列数组的第 Offset 个元素开始，缺省为0
        # @type Offset: Integer
        # @param Limit: 含义跟 SQL 查询的 Limit 一致，表示本次最多获取 Limit 个元素。缺省值为0, 表示不分页
        # @type Limit: Integer
        # @param TagFilters: 标签过滤条件
        # @type TagFilters: Array

        attr_accessor :KeyStatus, :Offset, :Limit, :TagFilters

        def initialize(keystatus=nil, offset=nil, limit=nil, tagfilters=nil)
          @KeyStatus = keystatus
          @Offset = offset
          @Limit = limit
          @TagFilters = tagfilters
        end

        def deserialize(params)
          @KeyStatus = params['KeyStatus']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfilter_tmp = TagFilter.new
              tagfilter_tmp.deserialize(i)
              @TagFilters << tagfilter_tmp
            end
          end
        end
      end

      # DescribeWhiteBoxKeyDetails返回参数结构体
      class DescribeWhiteBoxKeyDetailsResponse < TencentCloud::Common::AbstractModel
        # @param KeyInfos: 白盒密钥信息列表。
        # @type KeyInfos: Array
        # @param TotalCount: 白盒密钥总数。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyInfos, :TotalCount, :RequestId

        def initialize(keyinfos=nil, totalcount=nil, requestid=nil)
          @KeyInfos = keyinfos
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['KeyInfos'].nil?
            @KeyInfos = []
            params['KeyInfos'].each do |i|
              whiteboxkeyinfo_tmp = WhiteboxKeyInfo.new
              whiteboxkeyinfo_tmp.deserialize(i)
              @KeyInfos << whiteboxkeyinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeWhiteBoxKey请求参数结构体
      class DescribeWhiteBoxKeyRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: 白盒密钥的全局唯一标识符
        # @type KeyId: String

        attr_accessor :KeyId

        def initialize(keyid=nil)
          @KeyId = keyid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
        end
      end

      # DescribeWhiteBoxKey返回参数结构体
      class DescribeWhiteBoxKeyResponse < TencentCloud::Common::AbstractModel
        # @param KeyInfo: 白盒密钥信息
        # @type KeyInfo: :class:`Tencentcloud::Kms.v20190118.models.WhiteboxKeyInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyInfo, :RequestId

        def initialize(keyinfo=nil, requestid=nil)
          @KeyInfo = keyinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['KeyInfo'].nil?
            @KeyInfo = WhiteboxKeyInfo.new
            @KeyInfo.deserialize(params['KeyInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeWhiteBoxServiceStatus请求参数结构体
      class DescribeWhiteBoxServiceStatusRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeWhiteBoxServiceStatus返回参数结构体
      class DescribeWhiteBoxServiceStatusResponse < TencentCloud::Common::AbstractModel
        # @param ServiceEnabled: 用户的白盒密钥服务是否可用
        # @type ServiceEnabled: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ServiceEnabled, :RequestId

        def initialize(serviceenabled=nil, requestid=nil)
          @ServiceEnabled = serviceenabled
          @RequestId = requestid
        end

        def deserialize(params)
          @ServiceEnabled = params['ServiceEnabled']
          @RequestId = params['RequestId']
        end
      end

      # 同步任务的目标地域列表，包括地域和集群信息。如果集群为空，表示公有云共享集群，如果集群不为空，表示独享集群。
      class DestinationSyncConfig < TencentCloud::Common::AbstractModel
        # @param DestinationRegion: 同步任务的目标地域
        # @type DestinationRegion: String
        # @param HsmClusterId: HsmClusterId为空表示公有云共享版，如果不为空表示地域下独享版集群。
        # @type HsmClusterId: String

        attr_accessor :DestinationRegion, :HsmClusterId

        def initialize(destinationregion=nil, hsmclusterid=nil)
          @DestinationRegion = destinationregion
          @HsmClusterId = hsmclusterid
        end

        def deserialize(params)
          @DestinationRegion = params['DestinationRegion']
          @HsmClusterId = params['HsmClusterId']
        end
      end

      # 设备指纹
      class DeviceFingerprint < TencentCloud::Common::AbstractModel
        # @param Identity: <p>指纹信息，由设备指纹采集工具采集获得，格式满足正则表达式：^[0-9a-f]{8}[-][0-9a-f]{14}[-][0-9a-f]{14}[-][0-9a-f]{14}[-][0-9a-f]{16}$</p>
        # @type Identity: String
        # @param Description: <p>描述信息，如：IP，设备名称等，最大1024字节</p>
        # @type Description: String

        attr_accessor :Identity, :Description

        def initialize(identity=nil, description=nil)
          @Identity = identity
          @Description = description
        end

        def deserialize(params)
          @Identity = params['Identity']
          @Description = params['Description']
        end
      end

      # DisableDataKey请求参数结构体
      class DisableDataKeyRequest < TencentCloud::Common::AbstractModel
        # @param DataKeyId: 数据密钥唯一标识符
        # @type DataKeyId: String
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :DataKeyId, :MemberAccount

        def initialize(datakeyid=nil, memberaccount=nil)
          @DataKeyId = datakeyid
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @DataKeyId = params['DataKeyId']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # DisableDataKey返回参数结构体
      class DisableDataKeyResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DisableDataKeys请求参数结构体
      class DisableDataKeysRequest < TencentCloud::Common::AbstractModel
        # @param DataKeyIds: 需要批量禁用的DataKey Id 列表，数据密钥数量最大支持100
        # @type DataKeyIds: Array
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :DataKeyIds, :MemberAccount

        def initialize(datakeyids=nil, memberaccount=nil)
          @DataKeyIds = datakeyids
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @DataKeyIds = params['DataKeyIds']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # DisableDataKeys返回参数结构体
      class DisableDataKeysResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DisableKey请求参数结构体
      class DisableKeyRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: CMK唯一标识符
        # @type KeyId: String
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :KeyId, :MemberAccount

        def initialize(keyid=nil, memberaccount=nil)
          @KeyId = keyid
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # DisableKey返回参数结构体
      class DisableKeyResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DisableKeyRotation请求参数结构体
      class DisableKeyRotationRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: CMK唯一标识符
        # @type KeyId: String
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :KeyId, :MemberAccount

        def initialize(keyid=nil, memberaccount=nil)
          @KeyId = keyid
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # DisableKeyRotation返回参数结构体
      class DisableKeyRotationResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DisableKeys请求参数结构体
      class DisableKeysRequest < TencentCloud::Common::AbstractModel
        # @param KeyIds: 需要批量禁用的CMK Id 列表，CMK数量最大支持100
        # @type KeyIds: Array
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :KeyIds, :MemberAccount

        def initialize(keyids=nil, memberaccount=nil)
          @KeyIds = keyids
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @KeyIds = params['KeyIds']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # DisableKeys返回参数结构体
      class DisableKeysResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DisableWhiteBoxKey请求参数结构体
      class DisableWhiteBoxKeyRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: 白盒密钥的全局唯一标识符
        # @type KeyId: String

        attr_accessor :KeyId

        def initialize(keyid=nil)
          @KeyId = keyid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
        end
      end

      # DisableWhiteBoxKey返回参数结构体
      class DisableWhiteBoxKeyResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DisableWhiteBoxKeys请求参数结构体
      class DisableWhiteBoxKeysRequest < TencentCloud::Common::AbstractModel
        # @param KeyIds: 白盒密钥的全局唯一标识符列表。注意：要确保所有提供的KeyId是格式有效的，没有重复，个数不超过50个，并且都是有效存在的。
        # @type KeyIds: Array

        attr_accessor :KeyIds

        def initialize(keyids=nil)
          @KeyIds = keyids
        end

        def deserialize(params)
          @KeyIds = params['KeyIds']
        end
      end

      # DisableWhiteBoxKeys返回参数结构体
      class DisableWhiteBoxKeysResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # EnableDataKey请求参数结构体
      class EnableDataKeyRequest < TencentCloud::Common::AbstractModel
        # @param DataKeyId: 数据密钥唯一标识符
        # @type DataKeyId: String
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :DataKeyId, :MemberAccount

        def initialize(datakeyid=nil, memberaccount=nil)
          @DataKeyId = datakeyid
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @DataKeyId = params['DataKeyId']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # EnableDataKey返回参数结构体
      class EnableDataKeyResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # EnableDataKeys请求参数结构体
      class EnableDataKeysRequest < TencentCloud::Common::AbstractModel
        # @param DataKeyIds: 需要批量启用的DataKey Id 列表， 数据密钥数量最大支持100
        # @type DataKeyIds: Array
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :DataKeyIds, :MemberAccount

        def initialize(datakeyids=nil, memberaccount=nil)
          @DataKeyIds = datakeyids
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @DataKeyIds = params['DataKeyIds']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # EnableDataKeys返回参数结构体
      class EnableDataKeysResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # EnableKey请求参数结构体
      class EnableKeyRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: CMK唯一标识符
        # @type KeyId: String
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :KeyId, :MemberAccount

        def initialize(keyid=nil, memberaccount=nil)
          @KeyId = keyid
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # EnableKey返回参数结构体
      class EnableKeyResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # EnableKeyRotation请求参数结构体
      class EnableKeyRotationRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: CMK唯一标识符
        # @type KeyId: String
        # @param RotateDays: 密钥轮转周期，单位天，允许范围 7 ~ 365，默认值 365。
        # @type RotateDays: Integer
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :KeyId, :RotateDays, :MemberAccount

        def initialize(keyid=nil, rotatedays=nil, memberaccount=nil)
          @KeyId = keyid
          @RotateDays = rotatedays
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @RotateDays = params['RotateDays']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # EnableKeyRotation返回参数结构体
      class EnableKeyRotationResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # EnableKeys请求参数结构体
      class EnableKeysRequest < TencentCloud::Common::AbstractModel
        # @param KeyIds: 需要批量启用的CMK Id 列表， CMK数量最大支持100
        # @type KeyIds: Array
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :KeyIds, :MemberAccount

        def initialize(keyids=nil, memberaccount=nil)
          @KeyIds = keyids
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @KeyIds = params['KeyIds']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # EnableKeys返回参数结构体
      class EnableKeysResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # EnableWhiteBoxKey请求参数结构体
      class EnableWhiteBoxKeyRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: 白盒密钥的全局唯一标识符
        # @type KeyId: String

        attr_accessor :KeyId

        def initialize(keyid=nil)
          @KeyId = keyid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
        end
      end

      # EnableWhiteBoxKey返回参数结构体
      class EnableWhiteBoxKeyResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # EnableWhiteBoxKeys请求参数结构体
      class EnableWhiteBoxKeysRequest < TencentCloud::Common::AbstractModel
        # @param KeyIds: <p>白盒密钥的全局唯一标识符列表。注意：要确保所有提供的KeyId是格式有效的，没有重复，个数不超过50个，并且都是有效存在的。</p>
        # @type KeyIds: Array

        attr_accessor :KeyIds

        def initialize(keyids=nil)
          @KeyIds = keyids
        end

        def deserialize(params)
          @KeyIds = params['KeyIds']
        end
      end

      # EnableWhiteBoxKeys返回参数结构体
      class EnableWhiteBoxKeysResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # EncryptByWhiteBox请求参数结构体
      class EncryptByWhiteBoxRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: 白盒密钥的全局唯一标识符
        # @type KeyId: String
        # @param PlainText: 待加密的文本， base64编码，文本的原始长度最大不超过4KB
        # @type PlainText: String
        # @param InitializationVector: 初始化向量，大小为 16 Bytes，加密算法会使用到, base64编码；如果不传，则由后端服务随机生成。用户需要自行保存该值，作为解密的参数。
        # @type InitializationVector: String

        attr_accessor :KeyId, :PlainText, :InitializationVector

        def initialize(keyid=nil, plaintext=nil, initializationvector=nil)
          @KeyId = keyid
          @PlainText = plaintext
          @InitializationVector = initializationvector
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @PlainText = params['PlainText']
          @InitializationVector = params['InitializationVector']
        end
      end

      # EncryptByWhiteBox返回参数结构体
      class EncryptByWhiteBoxResponse < TencentCloud::Common::AbstractModel
        # @param InitializationVector: 初始化向量，加密算法会使用到, base64编码。如果由调用方在入参中传入，则原样返回。如果调用方没有传入，则后端服务随机生成，并返回
        # @type InitializationVector: String
        # @param CipherText: 加密后的密文，base64编码
        # @type CipherText: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InitializationVector, :CipherText, :RequestId

        def initialize(initializationvector=nil, ciphertext=nil, requestid=nil)
          @InitializationVector = initializationvector
          @CipherText = ciphertext
          @RequestId = requestid
        end

        def deserialize(params)
          @InitializationVector = params['InitializationVector']
          @CipherText = params['CipherText']
          @RequestId = params['RequestId']
        end
      end

      # Encrypt请求参数结构体
      class EncryptRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: 调用CreateKey生成的CMK全局唯一标识符
        # @type KeyId: String
        # @param Plaintext: 被加密的明文数据，该字段必须使用base64编码，原文最大长度支持4K
        # @type Plaintext: String
        # @param EncryptionContext: key/value对的json字符串，如果指定了该参数，则在调用Decrypt API时需要提供同样的参数，最大支持1024个字符
        # @type EncryptionContext: String

        attr_accessor :KeyId, :Plaintext, :EncryptionContext

        def initialize(keyid=nil, plaintext=nil, encryptioncontext=nil)
          @KeyId = keyid
          @Plaintext = plaintext
          @EncryptionContext = encryptioncontext
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @Plaintext = params['Plaintext']
          @EncryptionContext = params['EncryptionContext']
        end
      end

      # Encrypt返回参数结构体
      class EncryptResponse < TencentCloud::Common::AbstractModel
        # @param CiphertextBlob: 加密后的密文，base64编码。注意：本字段中打包了密文和密钥的相关信息，不是对明文的直接加密结果，只有将该字段作为Decrypt接口的输入参数，才可以解密出原文。
        # @type CiphertextBlob: String
        # @param KeyId: 加密使用的CMK的全局唯一标识
        # @type KeyId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CiphertextBlob, :KeyId, :RequestId

        def initialize(ciphertextblob=nil, keyid=nil, requestid=nil)
          @CiphertextBlob = ciphertextblob
          @KeyId = keyid
          @RequestId = requestid
        end

        def deserialize(params)
          @CiphertextBlob = params['CiphertextBlob']
          @KeyId = params['KeyId']
          @RequestId = params['RequestId']
        end
      end

      # 独享版集群
      class ExclusiveHSM < TencentCloud::Common::AbstractModel
        # @param HsmClusterId: <p>独享集群Id</p>
        # @type HsmClusterId: String
        # @param HsmClusterName: <p>独享集群名称</p>
        # @type HsmClusterName: String
        # @param CmkUserCount: <p>根密钥的使用量</p><p>单位：个</p>
        # @type CmkUserCount: Integer
        # @param CmkLimit: <p>根密钥的额度</p><p>单位：个</p>
        # @type CmkLimit: Integer

        attr_accessor :HsmClusterId, :HsmClusterName, :CmkUserCount, :CmkLimit

        def initialize(hsmclusterid=nil, hsmclustername=nil, cmkusercount=nil, cmklimit=nil)
          @HsmClusterId = hsmclusterid
          @HsmClusterName = hsmclustername
          @CmkUserCount = cmkusercount
          @CmkLimit = cmklimit
        end

        def deserialize(params)
          @HsmClusterId = params['HsmClusterId']
          @HsmClusterName = params['HsmClusterName']
          @CmkUserCount = params['CmkUserCount']
          @CmkLimit = params['CmkLimit']
        end
      end

      # GenerateDataKey请求参数结构体
      class GenerateDataKeyRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>CMK全局唯一标识符</p>
        # @type KeyId: String
        # @param KeySpec: <p>指定生成Datakey的加密算法以及Datakey大小，AES_128或者AES_256。KeySpec 和 NumberOfBytes 必须指定一个</p>
        # @type KeySpec: String
        # @param NumberOfBytes: <p>生成的DataKey的长度，同时指定NumberOfBytes和KeySpec时，以NumberOfBytes为准。最小值为1， 最大值为1024。KeySpec 和 NumberOfBytes 必须指定一个</p>
        # @type NumberOfBytes: Integer
        # @param EncryptionContext: <p>key/value对的json字符串，如果使用该字段，则返回的DataKey在解密时需要填入相同的字符串</p>
        # @type EncryptionContext: String
        # @param EncryptionPublicKey: <p>PEM 格式公钥字符串，ML-KEM 的公钥为 RFC 4648 标准 Base64格式，支持 RSA2048，RSA3072，RSA4096，ML_KEM_768，ML_KEM_1024 和 SM2 公钥，用于对返回数据中的 Plaintext 值进行加密。若为空，则不对 Plaintext 值加密。</p>
        # @type EncryptionPublicKey: String
        # @param EncryptionAlgorithm: <p>非对称加密算法，配合 EncryptionPublicKey 对返回数据进行加密。目前支持：SM2（以 C1C3C2 格式返回密文），SM2_C1C3C2_ASN1 （以 C1C3C2 ASN1 格式返回密文），RSAES_OAEP_SHA_1，RSAES_OAEP_SHA_256，ML_KEM_768，ML_KEM_1024。若为空，则默认为 SM2。</p>
        # @type EncryptionAlgorithm: String
        # @param IsHostedByKms: <p>表示生成的数据密钥是否被KMS托管。1:表示被KMS托管保存,0:表示KMS不托管。</p>
        # @type IsHostedByKms: Integer
        # @param DataKeyName: <p>数据密钥的名称，当IsHostedByKms为1时,必须填写。当IsHostedByKms为0时,可以不填，KMS不托管。</p>
        # @type DataKeyName: String
        # @param Description: <p>数据密钥 的描述，最大100字节</p>
        # @type Description: String
        # @param HsmClusterId: <p>KMS 独享版对应的 HSM 集群 ID。如果指定HsmClusterId，表明根密钥在此集群里，会校验KeyId是否和HsmClusterId对应。</p>
        # @type HsmClusterId: String
        # @param Tags: <p>标签列表,当参数IsHostedByKms=1，数据密钥托管到kms时有效.</p>
        # @type Tags: Array
        # @param KemKdf: <p>该字段只对ML-KEM算法场景有效，ML-KEM 共享秘密的密钥派生算法，仅在 EncryptionAlgorithm 为 ML_KEM_768 或 ML_KEM_1024 时有效。当前仅支持 HKDF-SHA256，未指定时默认使用该算法。</p><p>客户端先使用与 KemAlgorithm 匹配的 ML-KEM 私钥解封装响应中的 KemCiphertext，得到 32 字节共享秘密：<br>shared_secret = ML-KEM-Decapsulate(<br>    private_key,<br>    Base64Decode(KemCiphertext)<br>)</p><p>再按以下固定参数派生 KEK：<br>KEK = HKDF-SHA256(<br>    IKM    = shared_secret,<br>    salt   = 未提供,<br>    info   = ASCII(&quot;tencent-kms-dek-delivery-ml-kem&quot;),<br>    length = 32 或 16<br>)</p><p>DekWrapAlgorithm=AES_256_GCM 时，KEK 长度为 32 字节。<br>DekWrapAlgorithm=SM4_GCM 时，KEK 长度为 16 字节。<br>salt目前不需要提供，Python 中 salt=None，Go 中传 nil。<br>info区分大小写，固定为&quot;tencent-kms-dek-delivery-ml-kem&quot;。<br>共享秘密和 KEK 不得持久化、传输或记录到日志中。</p>
        # @type KemKdf: String
        # @param DekWrapAlgorithm: <p>该字段只对ML-KEM算法场景有效，ML-KEM 场景下保护返回数据密钥 DEK 的算法，可选 AES_256_GCM 或 SM4_GCM；未指定时默认使用 AES_256_GCM。</p><p>客户端执行 GCM 认证解密前，必须按以下字节协议计算 AAD。|| 表示字节拼接，u32be(n) 表示 4 字节无符号大端整数：</p><p>AAD = u32be(len(F1)) || F1<br>   || u32be(len(F2)) || F2<br>   || u32be(len(F3)) || F3<br>   || u32be(len(F4)) || F4</p><p>F1 = UTF8(请求中的 KeyId)<br>F2 = ASCII(响应中的 KemAlgorithm)<br>F3 = ASCII(响应中的 DekWrapAlgorithm)<br>F4 = UTF8(请求中 EncryptionContext 解码后的原始字符串值)<br>len(Fn) 是字段编码后的字节长度，不是字符数量。未传 EncryptionContext 时，F4 为零长度字节串，但仍须写入 u32be(0)。EncryptionContext 不得重新格式化或重新序列化，否则会导致 AAD 不一致和 GCM 认证失败。</p>
        # @type DekWrapAlgorithm: String

        attr_accessor :KeyId, :KeySpec, :NumberOfBytes, :EncryptionContext, :EncryptionPublicKey, :EncryptionAlgorithm, :IsHostedByKms, :DataKeyName, :Description, :HsmClusterId, :Tags, :KemKdf, :DekWrapAlgorithm

        def initialize(keyid=nil, keyspec=nil, numberofbytes=nil, encryptioncontext=nil, encryptionpublickey=nil, encryptionalgorithm=nil, ishostedbykms=nil, datakeyname=nil, description=nil, hsmclusterid=nil, tags=nil, kemkdf=nil, dekwrapalgorithm=nil)
          @KeyId = keyid
          @KeySpec = keyspec
          @NumberOfBytes = numberofbytes
          @EncryptionContext = encryptioncontext
          @EncryptionPublicKey = encryptionpublickey
          @EncryptionAlgorithm = encryptionalgorithm
          @IsHostedByKms = ishostedbykms
          @DataKeyName = datakeyname
          @Description = description
          @HsmClusterId = hsmclusterid
          @Tags = tags
          @KemKdf = kemkdf
          @DekWrapAlgorithm = dekwrapalgorithm
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @KeySpec = params['KeySpec']
          @NumberOfBytes = params['NumberOfBytes']
          @EncryptionContext = params['EncryptionContext']
          @EncryptionPublicKey = params['EncryptionPublicKey']
          @EncryptionAlgorithm = params['EncryptionAlgorithm']
          @IsHostedByKms = params['IsHostedByKms']
          @DataKeyName = params['DataKeyName']
          @Description = params['Description']
          @HsmClusterId = params['HsmClusterId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @KemKdf = params['KemKdf']
          @DekWrapAlgorithm = params['DekWrapAlgorithm']
        end
      end

      # GenerateDataKey返回参数结构体
      class GenerateDataKeyResponse < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>CMK的全局唯一标识</p>
        # @type KeyId: String
        # @param Plaintext: <p>若调用时未提供 EncryptionPublicKey，该字段值为生成的数据密钥 DataKey 的 Base64 编码的明文，需进行 Base64 解码以获取 DataKey 明文；若调用时提供了RSA或者SM2的 EncryptionPublicKey，则该字段值为使用 EncryptionPublicKey 公钥进行非对称加密后的 Base64 编码的密文。需在 Base64 解码后，使用用户上传的公钥对应的私钥进行进一步解密，以获取 DataKey 明文；如果EncryptionPublicKey 是 ML-KEM 算法公钥，客户端须先执行标准 Base64 解码，并按以下格式拆分：<br>wrapped   = Base64Decode(Plaintext)<br>wrapped   = nonce[12] || ciphertext || tag[16]<br>nonce       = wrapped[0:12]<br>ciphertext = wrapped[12:-16]<br>tag            = wrapped[-16:]</p><p>最后使用 KemKdf 派生的 KEK（派生方法详见KemKdf字段描述）和计算的 AAD （派生方法详见DekWrapAlgorithm字段描述中AAD计算方法）执行认证解密：<br>DEK = GCM-Decrypt(<br>    algorithm  = AES-256 或 SM4,<br>    key        = KEK,<br>    nonce      = nonce,<br>    ciphertext = ciphertext,<br>    tag        = tag,<br>    aad        = AAD<br>)<br>AES-GCM 和 SM4-GCM 均不使用填充。认证失败时必须终止处理，不得忽略 AAD 重试或使用未认证的输出。</p>
        # @type Plaintext: String
        # @param CiphertextBlob: <p>数据密钥DataKey加密后的密文，用户需要自行保存该密文，KMS不托管用户的数据密钥。可以通过Decrypt接口从CiphertextBlob中获取数据密钥DataKey明文</p>
        # @type CiphertextBlob: String
        # @param DataKeyId: <p>DataKey的全局唯一标识,当KMS托管数据密钥时返回。</p>
        # @type DataKeyId: String
        # @param TagCode: <p>标签操作的返回码. 0: 成功；1: 内部错误；2: 业务处理错误</p>
        # @type TagCode: Integer
        # @param TagMsg: <p>标签操作的返回信息</p>
        # @type TagMsg: String
        # @param KemCiphertext: <p>ML-KEM 封装密文的 Base64 编码，用于接收方解封装共享密钥。</p>
        # @type KemCiphertext: String
        # @param KemAlgorithm: <p>实际使用的 ML-KEM 算法（ML_KEM_768 或 ML_KEM_1024）。</p>
        # @type KemAlgorithm: String
        # @param DekWrapAlgorithm: <p>实际用于加密数据密钥的算法（AES_256_GCM 或 SM4_GCM）。</p>
        # @type DekWrapAlgorithm: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyId, :Plaintext, :CiphertextBlob, :DataKeyId, :TagCode, :TagMsg, :KemCiphertext, :KemAlgorithm, :DekWrapAlgorithm, :RequestId

        def initialize(keyid=nil, plaintext=nil, ciphertextblob=nil, datakeyid=nil, tagcode=nil, tagmsg=nil, kemciphertext=nil, kemalgorithm=nil, dekwrapalgorithm=nil, requestid=nil)
          @KeyId = keyid
          @Plaintext = plaintext
          @CiphertextBlob = ciphertextblob
          @DataKeyId = datakeyid
          @TagCode = tagcode
          @TagMsg = tagmsg
          @KemCiphertext = kemciphertext
          @KemAlgorithm = kemalgorithm
          @DekWrapAlgorithm = dekwrapalgorithm
          @RequestId = requestid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @Plaintext = params['Plaintext']
          @CiphertextBlob = params['CiphertextBlob']
          @DataKeyId = params['DataKeyId']
          @TagCode = params['TagCode']
          @TagMsg = params['TagMsg']
          @KemCiphertext = params['KemCiphertext']
          @KemAlgorithm = params['KemAlgorithm']
          @DekWrapAlgorithm = params['DekWrapAlgorithm']
          @RequestId = params['RequestId']
        end
      end

      # GenerateRandom请求参数结构体
      class GenerateRandomRequest < TencentCloud::Common::AbstractModel
        # @param NumberOfBytes: 生成的随机数的长度。最小值为1， 最大值为1024。
        # @type NumberOfBytes: Integer

        attr_accessor :NumberOfBytes

        def initialize(numberofbytes=nil)
          @NumberOfBytes = numberofbytes
        end

        def deserialize(params)
          @NumberOfBytes = params['NumberOfBytes']
        end
      end

      # GenerateRandom返回参数结构体
      class GenerateRandomResponse < TencentCloud::Common::AbstractModel
        # @param Plaintext: 生成的随机数的明文，该明文使用base64编码，用户需要使用base64解码得到明文。
        # @type Plaintext: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Plaintext, :RequestId

        def initialize(plaintext=nil, requestid=nil)
          @Plaintext = plaintext
          @RequestId = requestid
        end

        def deserialize(params)
          @Plaintext = params['Plaintext']
          @RequestId = params['RequestId']
        end
      end

      # GetDataKeyCiphertextBlob请求参数结构体
      class GetDataKeyCiphertextBlobRequest < TencentCloud::Common::AbstractModel
        # @param DataKeyId: 数据密钥的唯一标志符
        # @type DataKeyId: String
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :DataKeyId, :MemberAccount

        def initialize(datakeyid=nil, memberaccount=nil)
          @DataKeyId = datakeyid
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @DataKeyId = params['DataKeyId']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # GetDataKeyCiphertextBlob返回参数结构体
      class GetDataKeyCiphertextBlobResponse < TencentCloud::Common::AbstractModel
        # @param CiphertextBlob: 数据密钥的密文
        # @type CiphertextBlob: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CiphertextBlob, :RequestId

        def initialize(ciphertextblob=nil, requestid=nil)
          @CiphertextBlob = ciphertextblob
          @RequestId = requestid
        end

        def deserialize(params)
          @CiphertextBlob = params['CiphertextBlob']
          @RequestId = params['RequestId']
        end
      end

      # GetDataKeyPlaintext请求参数结构体
      class GetDataKeyPlaintextRequest < TencentCloud::Common::AbstractModel
        # @param DataKeyId: <p>数据密钥的唯一标志符</p>
        # @type DataKeyId: String
        # @param EncryptionPublicKey: <p>PEM 格式公钥字符串，如果是ML-KEM算法的公钥则为原始 ML-KEM 公钥字节的 RFC 4648 标准 Base64，支持 RSA2048，RSA3072，RSA4096 ，ML_KEM_768，ML_KEM_1024 和 SM2 公钥，用于对返回数据中的 Plaintext 值进行加密。若为空，则不对 Plaintext 值加密。</p>
        # @type EncryptionPublicKey: String
        # @param EncryptionAlgorithm: <p>非对称加密算法，配合 EncryptionPublicKey 对返回数据进行加密。目前支持：SM2（以 C1C3C2 格式返回密文），SM2_C1C3C2_ASN1 （以 C1C3C2 ASN1 格式返回密文），RSAES_OAEP_SHA_1，RSAES_OAEP_SHA_256，ML_KEM_768，ML_KEM_1024。若为空，则默认为 SM2。</p>
        # @type EncryptionAlgorithm: String
        # @param KemKdf: <p>该字段只对ML-KEM算法场景有效，ML-KEM 共享秘密的密钥派生算法，仅在 EncryptionAlgorithm 为 ML_KEM_768 或 ML_KEM_1024 时有效。当前仅支持 HKDF-SHA256，未指定时默认使用该算法。</p><p>客户端先使用与 KemAlgorithm 匹配的 ML-KEM 私钥解封装响应中的 KemCiphertext，得到 32 字节共享秘密：<br>shared_secret = ML-KEM-Decapsulate(<br>    private_key,<br>    Base64Decode(KemCiphertext)<br>)</p><p>再按以下固定参数派生 KEK：<br>KEK = HKDF-SHA256(<br>    IKM    = shared_secret,<br>    salt   = 未提供,<br>    info   = ASCII(&quot;tencent-kms-dek-delivery-ml-kem&quot;),<br>    length = 32 或 16<br>)</p><p>DekWrapAlgorithm=AES_256_GCM 时，KEK 长度为 32 字节。<br>DekWrapAlgorithm=SM4_GCM 时，KEK 长度为 16 字节。<br>salt目前不需要提供，Python 中 salt=None，Go 中传 nil。<br>info区分大小写，固定为&quot;tencent-kms-dek-delivery-ml-kem&quot;。<br>共享秘密和 KEK 不得持久化、传输或记录到日志中。</p>
        # @type KemKdf: String
        # @param DekWrapAlgorithm: <p>该字段只对ML-KEM算法场景有效，ML-KEM 场景下保护返回数据密钥 DEK 的算法，可选 AES_256_GCM 或 SM4_GCM；未指定时默认使用 AES_256_GCM。</p><p>客户端执行 GCM 认证解密前，必须按以下字节协议计算 AAD。|| 表示字节拼接，u32be(n) 表示 4 字节无符号大端整数：</p><p>AAD = u32be(len(F1)) || F1<br>   || u32be(len(F2)) || F2<br>   || u32be(len(F3)) || F3<br>   || u32be(len(F4)) || F4</p><p>F1 = UTF8(请求中的 KeyId)<br>F2 = ASCII(响应中的 KemAlgorithm)<br>F3 = ASCII(响应中的 DekWrapAlgorithm)<br>F4 = UTF8(请求中 EncryptionContext 解码后的原始字符串值)<br>len(Fn) 是字段编码后的字节长度，不是字符数量。未传 EncryptionContext 时，F4 为零长度字节串，但仍须写入 u32be(0)。EncryptionContext 不得重新格式化或重新序列化，否则会导致 AAD 不一致和 GCM 认证失败。</p>
        # @type DekWrapAlgorithm: String

        attr_accessor :DataKeyId, :EncryptionPublicKey, :EncryptionAlgorithm, :KemKdf, :DekWrapAlgorithm

        def initialize(datakeyid=nil, encryptionpublickey=nil, encryptionalgorithm=nil, kemkdf=nil, dekwrapalgorithm=nil)
          @DataKeyId = datakeyid
          @EncryptionPublicKey = encryptionpublickey
          @EncryptionAlgorithm = encryptionalgorithm
          @KemKdf = kemkdf
          @DekWrapAlgorithm = dekwrapalgorithm
        end

        def deserialize(params)
          @DataKeyId = params['DataKeyId']
          @EncryptionPublicKey = params['EncryptionPublicKey']
          @EncryptionAlgorithm = params['EncryptionAlgorithm']
          @KemKdf = params['KemKdf']
          @DekWrapAlgorithm = params['DekWrapAlgorithm']
        end
      end

      # GetDataKeyPlaintext返回参数结构体
      class GetDataKeyPlaintextResponse < TencentCloud::Common::AbstractModel
        # @param Plaintext: <p>若调用时未提供 EncryptionPublicKey，该字段值为生成的数据密钥 DataKey 的 Base64 编码的明文，需进行 Base64 解码以获取 DataKey 明文；若调用时提供了RSA或者SM2的 EncryptionPublicKey，则该字段值为使用 EncryptionPublicKey 公钥进行非对称加密后的 Base64 编码的密文。需在 Base64 解码后，使用用户上传的公钥对应的私钥进行进一步解密，以获取 DataKey 明文；如果EncryptionPublicKey 是 ML-KEM 算法公钥，客户端须先执行标准 Base64 解码，并按以下格式拆分：<br>wrapped   = Base64Decode(Plaintext)<br>wrapped   = nonce[12] || ciphertext || tag[16]<br>nonce       = wrapped[0:12]<br>ciphertext = wrapped[12:-16]<br>tag            = wrapped[-16:]</p><p>最后使用 KemKdf 派生的 KEK（派生方法详见KemKdf字段描述）和计算的 AAD （派生方法详见DekWrapAlgorithm字段描述中AAD计算方法）执行认证解密：<br>DEK = GCM-Decrypt(<br>    algorithm  = AES-256 或 SM4,<br>    key        = KEK,<br>    nonce      = nonce,<br>    ciphertext = ciphertext,<br>    tag        = tag,<br>    aad        = AAD<br>)<br>AES-GCM 和 SM4-GCM 均不使用填充。认证失败时必须终止处理，不得忽略 AAD 重试或使用未认证的输出。</p>
        # @type Plaintext: String
        # @param KemCiphertext: <p>ML-KEM 封装密文的 Base64 编码，用于接收方解封装共享密钥。</p>
        # @type KemCiphertext: String
        # @param KemAlgorithm: <p>实际使用的 ML-KEM 算法（ML_KEM_768 或 ML_KEM_1024）。</p>
        # @type KemAlgorithm: String
        # @param DekWrapAlgorithm: <p>实际使用的 ML-KEM 算法（ML_KEM_768 或 ML_KEM_1024）。</p>
        # @type DekWrapAlgorithm: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Plaintext, :KemCiphertext, :KemAlgorithm, :DekWrapAlgorithm, :RequestId

        def initialize(plaintext=nil, kemciphertext=nil, kemalgorithm=nil, dekwrapalgorithm=nil, requestid=nil)
          @Plaintext = plaintext
          @KemCiphertext = kemciphertext
          @KemAlgorithm = kemalgorithm
          @DekWrapAlgorithm = dekwrapalgorithm
          @RequestId = requestid
        end

        def deserialize(params)
          @Plaintext = params['Plaintext']
          @KemCiphertext = params['KemCiphertext']
          @KemAlgorithm = params['KemAlgorithm']
          @DekWrapAlgorithm = params['DekWrapAlgorithm']
          @RequestId = params['RequestId']
        end
      end

      # GetKeyRotationStatus请求参数结构体
      class GetKeyRotationStatusRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: CMK唯一标识符
        # @type KeyId: String
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :KeyId, :MemberAccount

        def initialize(keyid=nil, memberaccount=nil)
          @KeyId = keyid
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # GetKeyRotationStatus返回参数结构体
      class GetKeyRotationStatusResponse < TencentCloud::Common::AbstractModel
        # @param KeyRotationEnabled: 密钥轮换是否开启
        # @type KeyRotationEnabled: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyRotationEnabled, :RequestId

        def initialize(keyrotationenabled=nil, requestid=nil)
          @KeyRotationEnabled = keyrotationenabled
          @RequestId = requestid
        end

        def deserialize(params)
          @KeyRotationEnabled = params['KeyRotationEnabled']
          @RequestId = params['RequestId']
        end
      end

      # GetParametersForImport请求参数结构体
      class GetParametersForImportRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>CMK的唯一标识，获取密钥参数的CMK必须是EXTERNAL类型，即在CreateKey时指定Type=2 类型的CMK。</p>
        # @type KeyId: String
        # @param WrappingAlgorithm: <p>指定加密密钥材料的算法，目前支持RSAES_OAEP_SHA_1、RSAES_OAEP_SHA_256</p>
        # @type WrappingAlgorithm: String
        # @param WrappingKeySpec: <p>指定加密密钥材料的类型，目前只支持RSA_2048</p>
        # @type WrappingKeySpec: String

        attr_accessor :KeyId, :WrappingAlgorithm, :WrappingKeySpec

        def initialize(keyid=nil, wrappingalgorithm=nil, wrappingkeyspec=nil)
          @KeyId = keyid
          @WrappingAlgorithm = wrappingalgorithm
          @WrappingKeySpec = wrappingkeyspec
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @WrappingAlgorithm = params['WrappingAlgorithm']
          @WrappingKeySpec = params['WrappingKeySpec']
        end
      end

      # GetParametersForImport返回参数结构体
      class GetParametersForImportResponse < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>CMK的唯一标识，用于指定目标导入密钥材料的CMK。</p>
        # @type KeyId: String
        # @param ImportToken: <p>导入密钥材料需要的token，用于作为 ImportKeyMaterial 的参数。</p>
        # @type ImportToken: String
        # @param PublicKey: <p>用于加密密钥材料的RSA公钥，base64编码。使用PublicKey base64解码后的公钥将导入密钥进行加密后作为 ImportKeyMaterial 的参数。</p>
        # @type PublicKey: String
        # @param ParametersValidTo: <p>该导出token和公钥的有效期，超过该时间后无法导入，需要重新调用GetParametersForImport获取。</p>
        # @type ParametersValidTo: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyId, :ImportToken, :PublicKey, :ParametersValidTo, :RequestId

        def initialize(keyid=nil, importtoken=nil, publickey=nil, parametersvalidto=nil, requestid=nil)
          @KeyId = keyid
          @ImportToken = importtoken
          @PublicKey = publickey
          @ParametersValidTo = parametersvalidto
          @RequestId = requestid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @ImportToken = params['ImportToken']
          @PublicKey = params['PublicKey']
          @ParametersValidTo = params['ParametersValidTo']
          @RequestId = params['RequestId']
        end
      end

      # GetPublicKey请求参数结构体
      class GetPublicKeyRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>CMK的唯一标识。</p>
        # @type KeyId: String

        attr_accessor :KeyId

        def initialize(keyid=nil)
          @KeyId = keyid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
        end
      end

      # GetPublicKey返回参数结构体
      class GetPublicKeyResponse < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>CMK的唯一标识。</p>
        # @type KeyId: String
        # @param PublicKey: <p>经过base64编码的公钥内容。</p>
        # @type PublicKey: String
        # @param PublicKeyPem: <p>PEM格式的公钥内容。</p>
        # @type PublicKeyPem: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyId, :PublicKey, :PublicKeyPem, :RequestId

        def initialize(keyid=nil, publickey=nil, publickeypem=nil, requestid=nil)
          @KeyId = keyid
          @PublicKey = publickey
          @PublicKeyPem = publickeypem
          @RequestId = requestid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @PublicKey = params['PublicKey']
          @PublicKeyPem = params['PublicKeyPem']
          @RequestId = params['RequestId']
        end
      end

      # GetRegions请求参数结构体
      class GetRegionsRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # GetRegions返回参数结构体
      class GetRegionsResponse < TencentCloud::Common::AbstractModel
        # @param Regions: 可用region列表
        # @type Regions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Regions, :RequestId

        def initialize(regions=nil, requestid=nil)
          @Regions = regions
          @RequestId = requestid
        end

        def deserialize(params)
          @Regions = params['Regions']
          @RequestId = params['RequestId']
        end
      end

      # GetServiceStatus请求参数结构体
      class GetServiceStatusRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # GetServiceStatus返回参数结构体
      class GetServiceStatusResponse < TencentCloud::Common::AbstractModel
        # @param ServiceEnabled: <p>KMS服务是否开通， true 表示已开通</p>
        # @type ServiceEnabled: Boolean
        # @param InvalidType: <p>服务不可用类型： 0-未购买，1-正常， 2-欠费停服， 3-资源释放</p>
        # @type InvalidType: Integer
        # @param UserLevel: <p>0-普通版，1-旗舰版</p>
        # @type UserLevel: Integer
        # @param ProExpireTime: <p>旗舰版到期时间（Epoch Unix Timestamp）。</p>
        # @type ProExpireTime: Integer
        # @param ProRenewFlag: <p>旗舰版是否自动续费：0-不自动续费，1-自动续费</p>
        # @type ProRenewFlag: Integer
        # @param ProResourceId: <p>旗舰版购买记录的唯一性标识。如果未开通旗舰版，则返回值为空</p>
        # @type ProResourceId: String
        # @param ExclusiveVSMEnabled: <p>是否开通 KMS 托管版</p>
        # @type ExclusiveVSMEnabled: Boolean
        # @param ExclusiveHSMEnabled: <p>是否开通 KMS 独享版</p>
        # @type ExclusiveHSMEnabled: Boolean
        # @param SubscriptionInfo: <p>KMS 订阅信息。</p>
        # @type SubscriptionInfo: String
        # @param CmkUserCount: <p>返回KMS用户密钥使用数量</p>
        # @type CmkUserCount: Integer
        # @param CmkLimit: <p>返回KMS用户密钥规格数量</p>
        # @type CmkLimit: Integer
        # @param ExclusiveHSMList: <p>返回独享集群组</p>
        # @type ExclusiveHSMList: Array
        # @param IsAllowedDataKeyHosted: <p>是否支持数据密钥托管。1:支持，0:不支持。</p>
        # @type IsAllowedDataKeyHosted: Boolean
        # @param DataKeyLimit: <p>IsAllowedDataKeyHosted为1时有效，数据密钥的购买额度</p>
        # @type DataKeyLimit: Integer
        # @param FreeDataKeyLimit: <p>IsAllowedDataKeyHosted为1时有效，数据密钥免费额度。</p>
        # @type FreeDataKeyLimit: Integer
        # @param DataKeyUsedCount: <p>IsAllowedDataKeyHosted为1时有效，已使用的数据密钥数量。</p>
        # @type DataKeyUsedCount: Integer
        # @param SyncTaskList: <p>同步任务的目标地域信息</p>
        # @type SyncTaskList: Array
        # @param IsAllowedSync: <p>是否支持同步任务。true:支持，false:不支持。</p>
        # @type IsAllowedSync: Boolean
        # @param QpsLimit: <p>地域下的QPS</p>
        # @type QpsLimit: Integer
        # @param QpsTotalLimit: <p>总的QPS值</p>
        # @type QpsTotalLimit: Integer
        # @param RegionsQps: <p>地域下的QPS</p>
        # @type RegionsQps: Array
        # @param ResourceZone: <p>资源的地域信息</p>
        # @type ResourceZone: Integer
        # @param ResourceRegion: <p>资源的地域可用区信息</p>
        # @type ResourceRegion: Integer
        # @param MultiAccountLimit: <p>多账号开通额度</p><p>单位：个数</p>
        # @type MultiAccountLimit: Integer
        # @param MultiAccountUsedCount: <p>多账号启用个数</p><p>单位：个数</p>
        # @type MultiAccountUsedCount: Integer
        # @param CmkExtPackCount: <p>根密钥的扩展包数量</p><p>单位：个</p>
        # @type CmkExtPackCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ServiceEnabled, :InvalidType, :UserLevel, :ProExpireTime, :ProRenewFlag, :ProResourceId, :ExclusiveVSMEnabled, :ExclusiveHSMEnabled, :SubscriptionInfo, :CmkUserCount, :CmkLimit, :ExclusiveHSMList, :IsAllowedDataKeyHosted, :DataKeyLimit, :FreeDataKeyLimit, :DataKeyUsedCount, :SyncTaskList, :IsAllowedSync, :QpsLimit, :QpsTotalLimit, :RegionsQps, :ResourceZone, :ResourceRegion, :MultiAccountLimit, :MultiAccountUsedCount, :CmkExtPackCount, :RequestId

        def initialize(serviceenabled=nil, invalidtype=nil, userlevel=nil, proexpiretime=nil, prorenewflag=nil, proresourceid=nil, exclusivevsmenabled=nil, exclusivehsmenabled=nil, subscriptioninfo=nil, cmkusercount=nil, cmklimit=nil, exclusivehsmlist=nil, isalloweddatakeyhosted=nil, datakeylimit=nil, freedatakeylimit=nil, datakeyusedcount=nil, synctasklist=nil, isallowedsync=nil, qpslimit=nil, qpstotallimit=nil, regionsqps=nil, resourcezone=nil, resourceregion=nil, multiaccountlimit=nil, multiaccountusedcount=nil, cmkextpackcount=nil, requestid=nil)
          @ServiceEnabled = serviceenabled
          @InvalidType = invalidtype
          @UserLevel = userlevel
          @ProExpireTime = proexpiretime
          @ProRenewFlag = prorenewflag
          @ProResourceId = proresourceid
          @ExclusiveVSMEnabled = exclusivevsmenabled
          @ExclusiveHSMEnabled = exclusivehsmenabled
          @SubscriptionInfo = subscriptioninfo
          @CmkUserCount = cmkusercount
          @CmkLimit = cmklimit
          @ExclusiveHSMList = exclusivehsmlist
          @IsAllowedDataKeyHosted = isalloweddatakeyhosted
          @DataKeyLimit = datakeylimit
          @FreeDataKeyLimit = freedatakeylimit
          @DataKeyUsedCount = datakeyusedcount
          @SyncTaskList = synctasklist
          @IsAllowedSync = isallowedsync
          @QpsLimit = qpslimit
          @QpsTotalLimit = qpstotallimit
          @RegionsQps = regionsqps
          @ResourceZone = resourcezone
          @ResourceRegion = resourceregion
          @MultiAccountLimit = multiaccountlimit
          @MultiAccountUsedCount = multiaccountusedcount
          @CmkExtPackCount = cmkextpackcount
          @RequestId = requestid
        end

        def deserialize(params)
          @ServiceEnabled = params['ServiceEnabled']
          @InvalidType = params['InvalidType']
          @UserLevel = params['UserLevel']
          @ProExpireTime = params['ProExpireTime']
          @ProRenewFlag = params['ProRenewFlag']
          @ProResourceId = params['ProResourceId']
          @ExclusiveVSMEnabled = params['ExclusiveVSMEnabled']
          @ExclusiveHSMEnabled = params['ExclusiveHSMEnabled']
          @SubscriptionInfo = params['SubscriptionInfo']
          @CmkUserCount = params['CmkUserCount']
          @CmkLimit = params['CmkLimit']
          unless params['ExclusiveHSMList'].nil?
            @ExclusiveHSMList = []
            params['ExclusiveHSMList'].each do |i|
              exclusivehsm_tmp = ExclusiveHSM.new
              exclusivehsm_tmp.deserialize(i)
              @ExclusiveHSMList << exclusivehsm_tmp
            end
          end
          @IsAllowedDataKeyHosted = params['IsAllowedDataKeyHosted']
          @DataKeyLimit = params['DataKeyLimit']
          @FreeDataKeyLimit = params['FreeDataKeyLimit']
          @DataKeyUsedCount = params['DataKeyUsedCount']
          unless params['SyncTaskList'].nil?
            @SyncTaskList = []
            params['SyncTaskList'].each do |i|
              destinationsyncconfig_tmp = DestinationSyncConfig.new
              destinationsyncconfig_tmp.deserialize(i)
              @SyncTaskList << destinationsyncconfig_tmp
            end
          end
          @IsAllowedSync = params['IsAllowedSync']
          @QpsLimit = params['QpsLimit']
          @QpsTotalLimit = params['QpsTotalLimit']
          unless params['RegionsQps'].nil?
            @RegionsQps = []
            params['RegionsQps'].each do |i|
              regionqps_tmp = RegionQps.new
              regionqps_tmp.deserialize(i)
              @RegionsQps << regionqps_tmp
            end
          end
          @ResourceZone = params['ResourceZone']
          @ResourceRegion = params['ResourceRegion']
          @MultiAccountLimit = params['MultiAccountLimit']
          @MultiAccountUsedCount = params['MultiAccountUsedCount']
          @CmkExtPackCount = params['CmkExtPackCount']
          @RequestId = params['RequestId']
        end
      end

      # ImportDataKey请求参数结构体
      class ImportDataKeyRequest < TencentCloud::Common::AbstractModel
        # @param DataKeyName: <p>数据密钥的名称</p>
        # @type DataKeyName: String
        # @param ImportKeyMaterial: <p>如果导入的是明文数据密钥，则是base64 转换后的明文数据密钥，  如果导入的是密文数据密钥，则是由KMS GenerateDataKey接口生成的密文数据密钥。</p>
        # @type ImportKeyMaterial: String
        # @param ImportType: <p>1:密文导入(由KMS接口生成的密文数据密钥)，2:明文导入。</p>
        # @type ImportType: Integer
        # @param Description: <p>数据密钥 的描述，最大100字节</p>
        # @type Description: String
        # @param KeyId: <p>当导入密文数据密钥时，无需传入根密钥,如果传入会校验此KeyId是否和密文中一致。<br>当导入明文数据密钥，KeyId 不能为空，会根据指定的根密钥加密数据密钥。</p>
        # @type KeyId: String
        # @param HsmClusterId: <p>KMS 独享版对应的 HSM 集群 ID。如果指定HsmClusterId，表明根密钥在此集群里，会校验KeyId是否和HsmClusterId对应。HsmClusterId可通过查询 HSM 集群列表接口获取或在控制台查看</p>
        # @type HsmClusterId: String
        # @param Tags: <p>标签列表</p>
        # @type Tags: Array

        attr_accessor :DataKeyName, :ImportKeyMaterial, :ImportType, :Description, :KeyId, :HsmClusterId, :Tags

        def initialize(datakeyname=nil, importkeymaterial=nil, importtype=nil, description=nil, keyid=nil, hsmclusterid=nil, tags=nil)
          @DataKeyName = datakeyname
          @ImportKeyMaterial = importkeymaterial
          @ImportType = importtype
          @Description = description
          @KeyId = keyid
          @HsmClusterId = hsmclusterid
          @Tags = tags
        end

        def deserialize(params)
          @DataKeyName = params['DataKeyName']
          @ImportKeyMaterial = params['ImportKeyMaterial']
          @ImportType = params['ImportType']
          @Description = params['Description']
          @KeyId = params['KeyId']
          @HsmClusterId = params['HsmClusterId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
        end
      end

      # ImportDataKey返回参数结构体
      class ImportDataKeyResponse < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>CMK的全局唯一标识</p>
        # @type KeyId: String
        # @param DataKeyId: <p>DataKey的全局唯一标识</p>
        # @type DataKeyId: String
        # @param TagCode: <p>标签操作的返回码. 0: 成功；1: 内部错误；2: 业务处理错误</p>
        # @type TagCode: Integer
        # @param TagMsg: <p>标签操作的返回信息</p>
        # @type TagMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyId, :DataKeyId, :TagCode, :TagMsg, :RequestId

        def initialize(keyid=nil, datakeyid=nil, tagcode=nil, tagmsg=nil, requestid=nil)
          @KeyId = keyid
          @DataKeyId = datakeyid
          @TagCode = tagcode
          @TagMsg = tagmsg
          @RequestId = requestid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @DataKeyId = params['DataKeyId']
          @TagCode = params['TagCode']
          @TagMsg = params['TagMsg']
          @RequestId = params['RequestId']
        end
      end

      # ImportKeyMaterial请求参数结构体
      class ImportKeyMaterialRequest < TencentCloud::Common::AbstractModel
        # @param EncryptedKeyMaterial: <p>使用GetParametersForImport 返回的PublicKey加密后的密钥材料base64编码。对于国密版本region的KMS，导入的密钥材料长度要求为 128 bit，FIPS 140-2版本region的KMS， 导入的密钥材料长度要求为 256 bit。</p>
        # @type EncryptedKeyMaterial: String
        # @param ImportToken: <p>通过调用GetParametersForImport获得的导入令牌。</p>
        # @type ImportToken: String
        # @param KeyId: <p>指定导入密钥材料的CMK，需要和GetParametersForImport 指定的CMK相同。</p>
        # @type KeyId: String
        # @param ValidTo: <p>密钥材料过期时间 unix 时间戳，不指定或者 0 表示密钥材料不会过期，若指定过期时间，需要大于当前时间点，最大支持 2147443200。</p>
        # @type ValidTo: Integer

        attr_accessor :EncryptedKeyMaterial, :ImportToken, :KeyId, :ValidTo

        def initialize(encryptedkeymaterial=nil, importtoken=nil, keyid=nil, validto=nil)
          @EncryptedKeyMaterial = encryptedkeymaterial
          @ImportToken = importtoken
          @KeyId = keyid
          @ValidTo = validto
        end

        def deserialize(params)
          @EncryptedKeyMaterial = params['EncryptedKeyMaterial']
          @ImportToken = params['ImportToken']
          @KeyId = params['KeyId']
          @ValidTo = params['ValidTo']
        end
      end

      # ImportKeyMaterial返回参数结构体
      class ImportKeyMaterialResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 预付费计费信息
      class InstanceChargePrepaid < TencentCloud::Common::AbstractModel
        # @param Period: <p>按月购买时长（1～100）月</p>
        # @type Period: Integer
        # @param RenewFlag: <p>续费标记（0:用户未设置，1:自动续费 2:不自动续费）</p>
        # @type RenewFlag: Integer

        attr_accessor :Period, :RenewFlag

        def initialize(period=nil, renewflag=nil)
          @Period = period
          @RenewFlag = renewflag
        end

        def deserialize(params)
          @Period = params['Period']
          @RenewFlag = params['RenewFlag']
        end
      end

      # 返回CMK列表信息
      class Key < TencentCloud::Common::AbstractModel
        # @param KeyId: CMK的全局唯一标识。
        # @type KeyId: String

        attr_accessor :KeyId

        def initialize(keyid=nil)
          @KeyId = keyid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
        end
      end

      # CMK属性信息
      class KeyMetadata < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>CMK的全局唯一标识</p>
        # @type KeyId: String
        # @param Alias: <p>作为密钥更容易辨识，更容易被人看懂的别名</p>
        # @type Alias: String
        # @param CreateTime: <p>密钥创建时间</p>
        # @type CreateTime: Integer
        # @param Description: <p>CMK的描述</p>
        # @type Description: String
        # @param KeyState: <p>CMK的状态， 取值为：Enabled | Disabled | PendingDelete | PendingImport | Archived</p>
        # @type KeyState: String
        # @param KeyUsage: <p>CMK用途，取值为: ENCRYPT_DECRYPT | ASYMMETRIC_DECRYPT_RSA_2048 | ASYMMETRIC_DECRYPT_SM2 | ASYMMETRIC_SIGN_VERIFY_SM2 | ASYMMETRIC_SIGN_VERIFY_RSA_2048 | ASYMMETRIC_SIGN_VERIFY_ECC</p>
        # @type KeyUsage: String
        # @param Type: <p>CMK类型，2 表示符合FIPS 140-2标准，4表示符合国密标准</p><p>枚举值：</p><ul><li>2： 表示符合FIPS 140-2标准</li><li>4： 表示符合国密标准</li></ul>
        # @type Type: Integer
        # @param CreatorUin: <p>创建者</p>
        # @type CreatorUin: Integer
        # @param KeyRotationEnabled: <p>是否开启了密钥轮换功能</p>
        # @type KeyRotationEnabled: Boolean
        # @param Owner: <p>CMK的创建者，用户创建的为 user，授权各云产品自动创建的为对应的产品名</p>
        # @type Owner: String
        # @param NextRotateTime: <p>在密钥轮换开启状态下，下次轮换的时间</p>
        # @type NextRotateTime: Integer
        # @param DeletionDate: <p>计划删除的时间</p>
        # @type DeletionDate: Integer
        # @param Origin: <p>CMK 密钥材料类型，由KMS创建的为： TENCENT_KMS， 由用户导入的类型为：EXTERNAL</p>
        # @type Origin: String
        # @param ValidTo: <p>在Origin为  EXTERNAL 时有效，表示密钥材料的有效日期， 0 表示不过期</p>
        # @type ValidTo: Integer
        # @param ResourceId: <p>资源ID，格式：creatorUin/$creatorUin/$keyId</p>
        # @type ResourceId: String
        # @param HsmClusterId: <p>HSM 集群 ID（仅对 KMS 独占版/托管版服务实例有效）</p>
        # @type HsmClusterId: String
        # @param RotateDays: <p>密钥轮转周期（天）</p>
        # @type RotateDays: Integer
        # @param LastRotateTime: <p>上次轮转时间（Unix timestamp）</p>
        # @type LastRotateTime: Integer
        # @param IsSyncReplica: <p>密钥是否是主副本。0:主本，1:同步副本。</p>
        # @type IsSyncReplica: Integer
        # @param SourceRegion: <p>同步的原始地域</p>
        # @type SourceRegion: String
        # @param SyncStatus: <p>密钥同步的状态，0:未同步,1:同步成功,2:同步失败,3:同步中。</p>
        # @type SyncStatus: Integer
        # @param SyncMessages: <p>同步的结果描述</p>
        # @type SyncMessages: String
        # @param SyncStartTime: <p>同步的开始时间</p>
        # @type SyncStartTime: Integer
        # @param SyncEndTime: <p>同步的结束时间</p>
        # @type SyncEndTime: Integer
        # @param SourceHsmClusterId: <p>同步的原始集群，如果为空，是公有云公共集群</p>
        # @type SourceHsmClusterId: String
        # @param AccountAppId: <p>成员账号appId</p>
        # @type AccountAppId: Integer
        # @param AccountUin: <p>成员账号uin</p>
        # @type AccountUin: Integer
        # @param AccountName: <p>成员账号名称</p>
        # @type AccountName: String
        # @param CreatorUinString: <p>创建者UIN</p>
        # @type CreatorUinString: String

        attr_accessor :KeyId, :Alias, :CreateTime, :Description, :KeyState, :KeyUsage, :Type, :CreatorUin, :KeyRotationEnabled, :Owner, :NextRotateTime, :DeletionDate, :Origin, :ValidTo, :ResourceId, :HsmClusterId, :RotateDays, :LastRotateTime, :IsSyncReplica, :SourceRegion, :SyncStatus, :SyncMessages, :SyncStartTime, :SyncEndTime, :SourceHsmClusterId, :AccountAppId, :AccountUin, :AccountName, :CreatorUinString

        def initialize(keyid=nil, _alias=nil, createtime=nil, description=nil, keystate=nil, keyusage=nil, type=nil, creatoruin=nil, keyrotationenabled=nil, owner=nil, nextrotatetime=nil, deletiondate=nil, origin=nil, validto=nil, resourceid=nil, hsmclusterid=nil, rotatedays=nil, lastrotatetime=nil, issyncreplica=nil, sourceregion=nil, syncstatus=nil, syncmessages=nil, syncstarttime=nil, syncendtime=nil, sourcehsmclusterid=nil, accountappid=nil, accountuin=nil, accountname=nil, creatoruinstring=nil)
          @KeyId = keyid
          @Alias = _alias
          @CreateTime = createtime
          @Description = description
          @KeyState = keystate
          @KeyUsage = keyusage
          @Type = type
          @CreatorUin = creatoruin
          @KeyRotationEnabled = keyrotationenabled
          @Owner = owner
          @NextRotateTime = nextrotatetime
          @DeletionDate = deletiondate
          @Origin = origin
          @ValidTo = validto
          @ResourceId = resourceid
          @HsmClusterId = hsmclusterid
          @RotateDays = rotatedays
          @LastRotateTime = lastrotatetime
          @IsSyncReplica = issyncreplica
          @SourceRegion = sourceregion
          @SyncStatus = syncstatus
          @SyncMessages = syncmessages
          @SyncStartTime = syncstarttime
          @SyncEndTime = syncendtime
          @SourceHsmClusterId = sourcehsmclusterid
          @AccountAppId = accountappid
          @AccountUin = accountuin
          @AccountName = accountname
          @CreatorUinString = creatoruinstring
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @Alias = params['Alias']
          @CreateTime = params['CreateTime']
          @Description = params['Description']
          @KeyState = params['KeyState']
          @KeyUsage = params['KeyUsage']
          @Type = params['Type']
          @CreatorUin = params['CreatorUin']
          @KeyRotationEnabled = params['KeyRotationEnabled']
          @Owner = params['Owner']
          @NextRotateTime = params['NextRotateTime']
          @DeletionDate = params['DeletionDate']
          @Origin = params['Origin']
          @ValidTo = params['ValidTo']
          @ResourceId = params['ResourceId']
          @HsmClusterId = params['HsmClusterId']
          @RotateDays = params['RotateDays']
          @LastRotateTime = params['LastRotateTime']
          @IsSyncReplica = params['IsSyncReplica']
          @SourceRegion = params['SourceRegion']
          @SyncStatus = params['SyncStatus']
          @SyncMessages = params['SyncMessages']
          @SyncStartTime = params['SyncStartTime']
          @SyncEndTime = params['SyncEndTime']
          @SourceHsmClusterId = params['SourceHsmClusterId']
          @AccountAppId = params['AccountAppId']
          @AccountUin = params['AccountUin']
          @AccountName = params['AccountName']
          @CreatorUinString = params['CreatorUinString']
        end
      end

      # ListAlgorithms请求参数结构体
      class ListAlgorithmsRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # ListAlgorithms返回参数结构体
      class ListAlgorithmsResponse < TencentCloud::Common::AbstractModel
        # @param SymmetricAlgorithms: 本地区支持的对称加密算法
        # @type SymmetricAlgorithms: Array
        # @param AsymmetricAlgorithms: 本地区支持的非对称加密算法
        # @type AsymmetricAlgorithms: Array
        # @param AsymmetricSignVerifyAlgorithms: 本地区支持的非对称签名验签算法
        # @type AsymmetricSignVerifyAlgorithms: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SymmetricAlgorithms, :AsymmetricAlgorithms, :AsymmetricSignVerifyAlgorithms, :RequestId

        def initialize(symmetricalgorithms=nil, asymmetricalgorithms=nil, asymmetricsignverifyalgorithms=nil, requestid=nil)
          @SymmetricAlgorithms = symmetricalgorithms
          @AsymmetricAlgorithms = asymmetricalgorithms
          @AsymmetricSignVerifyAlgorithms = asymmetricsignverifyalgorithms
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SymmetricAlgorithms'].nil?
            @SymmetricAlgorithms = []
            params['SymmetricAlgorithms'].each do |i|
              algorithminfo_tmp = AlgorithmInfo.new
              algorithminfo_tmp.deserialize(i)
              @SymmetricAlgorithms << algorithminfo_tmp
            end
          end
          unless params['AsymmetricAlgorithms'].nil?
            @AsymmetricAlgorithms = []
            params['AsymmetricAlgorithms'].each do |i|
              algorithminfo_tmp = AlgorithmInfo.new
              algorithminfo_tmp.deserialize(i)
              @AsymmetricAlgorithms << algorithminfo_tmp
            end
          end
          unless params['AsymmetricSignVerifyAlgorithms'].nil?
            @AsymmetricSignVerifyAlgorithms = []
            params['AsymmetricSignVerifyAlgorithms'].each do |i|
              algorithminfo_tmp = AlgorithmInfo.new
              algorithminfo_tmp.deserialize(i)
              @AsymmetricSignVerifyAlgorithms << algorithminfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # ListDataKeyDetail请求参数结构体
      class ListDataKeyDetailRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>含义跟 SQL 查询的 Offset 一致，表示本次获取从按一定顺序排列数组的第 Offset 个元素开始，缺省为0</p>
        # @type Offset: Integer
        # @param Limit: <p>含义跟 SQL 查询的 Limit 一致，表示本次最多获取 Limit 个元素。缺省值为10，最大值为200</p>
        # @type Limit: Integer
        # @param Role: <p>根据创建者角色筛选，默认 0 表示用户自己创建的数据密钥， 1 表示授权其它云产品自动创建的数据密钥</p>
        # @type Role: Integer
        # @param OrderType: <p>根据DataKey创建时间排序， 0 表示按照降序排序，1表示按照升序排序</p>
        # @type OrderType: Integer
        # @param KeyState: <p>根据DataKey状态筛选， 0表示全部DataKey， 1 表示仅查询Enabled DataKey， 2 表示仅查询Disabled DataKey，3 表示查询PendingDelete 状态的DataKey(处于计划删除状态的Key)。</p>
        # @type KeyState: Integer
        # @param SearchKeyAlias: <p>根据DataKeyId或者DataKeyName进行模糊匹配查询</p>
        # @type SearchKeyAlias: String
        # @param Origin: <p>根据DateKey类型筛选， &quot;TENCENT_KMS&quot; 表示筛选密钥材料由KMS创建的数据密钥， &quot;EXTERNAL&quot; 表示筛选密钥材料需要用户导入的 EXTERNAL类型数据密钥，&quot;ALL&quot; 或者不设置表示两种类型都查询，大小写敏感。</p>
        # @type Origin: String
        # @param HsmClusterId: <p>KMS 高级版对应的 HSM 集群 ID。当指定集群ID时查询集群的密钥列表；当指定default时,查询公有云共享版的密钥列表；当为空，默认查询所有的密钥列表包括集群和非集群。可通过查询 HSM 集群列表接口获取或在控制台集群页查看。</p>
        # @type HsmClusterId: String
        # @param KeyId: <p>根密钥全局唯一标识符</p>
        # @type KeyId: String
        # @param DataKeyLen: <p>数据密钥的长度</p>
        # @type DataKeyLen: Integer
        # @param TagFilters: <p>标签过滤条件</p>
        # @type TagFilters: Array
        # @param MemberAccounts: <p>成员账号信息数组</p>
        # @type MemberAccounts: Array

        attr_accessor :Offset, :Limit, :Role, :OrderType, :KeyState, :SearchKeyAlias, :Origin, :HsmClusterId, :KeyId, :DataKeyLen, :TagFilters, :MemberAccounts

        def initialize(offset=nil, limit=nil, role=nil, ordertype=nil, keystate=nil, searchkeyalias=nil, origin=nil, hsmclusterid=nil, keyid=nil, datakeylen=nil, tagfilters=nil, memberaccounts=nil)
          @Offset = offset
          @Limit = limit
          @Role = role
          @OrderType = ordertype
          @KeyState = keystate
          @SearchKeyAlias = searchkeyalias
          @Origin = origin
          @HsmClusterId = hsmclusterid
          @KeyId = keyid
          @DataKeyLen = datakeylen
          @TagFilters = tagfilters
          @MemberAccounts = memberaccounts
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Role = params['Role']
          @OrderType = params['OrderType']
          @KeyState = params['KeyState']
          @SearchKeyAlias = params['SearchKeyAlias']
          @Origin = params['Origin']
          @HsmClusterId = params['HsmClusterId']
          @KeyId = params['KeyId']
          @DataKeyLen = params['DataKeyLen']
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfilter_tmp = TagFilter.new
              tagfilter_tmp.deserialize(i)
              @TagFilters << tagfilter_tmp
            end
          end
          unless params['MemberAccounts'].nil?
            @MemberAccounts = []
            params['MemberAccounts'].each do |i|
              memberaccount_tmp = MemberAccount.new
              memberaccount_tmp.deserialize(i)
              @MemberAccounts << memberaccount_tmp
            end
          end
        end
      end

      # ListDataKeyDetail返回参数结构体
      class ListDataKeyDetailResponse < TencentCloud::Common::AbstractModel
        # @param DataKeyMetadatas: <p>返回的属性信息列表。</p>
        # @type DataKeyMetadatas: Array
        # @param TotalCount: <p>DataKey的总数量</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataKeyMetadatas, :TotalCount, :RequestId

        def initialize(datakeymetadatas=nil, totalcount=nil, requestid=nil)
          @DataKeyMetadatas = datakeymetadatas
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataKeyMetadatas'].nil?
            @DataKeyMetadatas = []
            params['DataKeyMetadatas'].each do |i|
              datakeymetadata_tmp = DataKeyMetadata.new
              datakeymetadata_tmp.deserialize(i)
              @DataKeyMetadatas << datakeymetadata_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # ListDataKeys请求参数结构体
      class ListDataKeysRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>含义跟 SQL 查询的 Offset 一致，表示本次获取从按一定顺序排列数组的第 Offset 个元素开始，缺省为0</p>
        # @type Offset: Integer
        # @param Limit: <p>含义跟 SQL 查询的 Limit 一致，表示本次最多获取 Limit 个元素。缺省值为10，最大值为200</p>
        # @type Limit: Integer
        # @param Role: <p>根据创建者角色筛选，默认 0 表示用户自己创建的数据密钥， 1 表示授权其它云产品自动创建的数据密钥</p>
        # @type Role: Integer
        # @param HsmClusterId: <p>KMS 高级版对应的 HSM 集群 ID（仅对 KMS 独占版/托管版服务实例有效）。可通过查询 HSM 集群列表接口获取或在控制台集群页查看。</p>
        # @type HsmClusterId: String

        attr_accessor :Offset, :Limit, :Role, :HsmClusterId

        def initialize(offset=nil, limit=nil, role=nil, hsmclusterid=nil)
          @Offset = offset
          @Limit = limit
          @Role = role
          @HsmClusterId = hsmclusterid
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Role = params['Role']
          @HsmClusterId = params['HsmClusterId']
        end
      end

      # ListDataKeys返回参数结构体
      class ListDataKeysResponse < TencentCloud::Common::AbstractModel
        # @param DataKeys: <p>数据密钥Id列表数组</p>
        # @type DataKeys: Array
        # @param TotalCount: <p>数据密钥的总数量</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataKeys, :TotalCount, :RequestId

        def initialize(datakeys=nil, totalcount=nil, requestid=nil)
          @DataKeys = datakeys
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataKeys'].nil?
            @DataKeys = []
            params['DataKeys'].each do |i|
              datakey_tmp = DataKey.new
              datakey_tmp.deserialize(i)
              @DataKeys << datakey_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # ListKeyDetail请求参数结构体
      class ListKeyDetailRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>含义跟 SQL 查询的 Offset 一致，表示本次获取从按一定顺序排列数组的第 Offset 个元素开始，缺省为0</p>
        # @type Offset: Integer
        # @param Limit: <p>含义跟 SQL 查询的 Limit 一致，表示本次最多获取 Limit 个元素。缺省值为10，最大值为200</p>
        # @type Limit: Integer
        # @param Role: <p>根据创建者角色筛选，默认 0 表示用户自己创建的cmk， 1 表示授权其它云产品自动创建的cmk</p>
        # @type Role: Integer
        # @param OrderType: <p>根据CMK创建时间排序， 0 表示按照降序排序，1表示按照升序排序</p>
        # @type OrderType: Integer
        # @param KeyState: <p>根据CMK状态筛选， 0表示全部CMK， 1 表示仅查询Enabled CMK， 2 表示仅查询Disabled CMK，3 表示查询PendingDelete 状态的CMK(处于计划删除状态的Key)，4 表示查询 PendingImport 状态的CMK，5 表示查询 Archived 状态的 CMK</p>
        # @type KeyState: Integer
        # @param SearchKeyAlias: <p>根据KeyId或者Alias进行模糊匹配查询</p>
        # @type SearchKeyAlias: String
        # @param Origin: <p>根据CMK类型筛选， &quot;TENCENT_KMS&quot; 表示筛选密钥材料由KMS创建的CMK， &quot;EXTERNAL&quot; 表示筛选密钥材料需要用户导入的 EXTERNAL类型CMK，&quot;ALL&quot; 或者不设置表示两种类型都查询，大小写敏感。</p>
        # @type Origin: String
        # @param KeyUsage: <p>根据CMK的KeyUsage筛选，ALL表示筛选全部，可使用的参数为：ALL 或 ENCRYPT_DECRYPT 或 ASYMMETRIC_DECRYPT_RSA_2048 或 ASYMMETRIC_DECRYPT_SM2 或 ASYMMETRIC_SIGN_VERIFY_SM2 或 ASYMMETRIC_SIGN_VERIFY_RSA_2048 或 ASYMMETRIC_SIGN_VERIFY_ECC，为空则默认筛选ENCRYPT_DECRYPT类型</p>
        # @type KeyUsage: String
        # @param TagFilters: <p>标签过滤条件</p>
        # @type TagFilters: Array
        # @param HsmClusterId: <p>KMS 高级版对应的 HSM 集群 ID（仅对 KMS 独占版/托管版服务实例有效）。当指定集群ID时查询集群的密钥列表；当指定default时,查询公有云共享版的密钥列表；当为空，默认查询所有的密钥列表包括集群和非集群。可通过查询 HSM 集群列表接口获取或在控制台集群页查看。</p>
        # @type HsmClusterId: String
        # @param MemberAccounts: <p>可信服务成员账号信息数组</p>
        # @type MemberAccounts: Array

        attr_accessor :Offset, :Limit, :Role, :OrderType, :KeyState, :SearchKeyAlias, :Origin, :KeyUsage, :TagFilters, :HsmClusterId, :MemberAccounts

        def initialize(offset=nil, limit=nil, role=nil, ordertype=nil, keystate=nil, searchkeyalias=nil, origin=nil, keyusage=nil, tagfilters=nil, hsmclusterid=nil, memberaccounts=nil)
          @Offset = offset
          @Limit = limit
          @Role = role
          @OrderType = ordertype
          @KeyState = keystate
          @SearchKeyAlias = searchkeyalias
          @Origin = origin
          @KeyUsage = keyusage
          @TagFilters = tagfilters
          @HsmClusterId = hsmclusterid
          @MemberAccounts = memberaccounts
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Role = params['Role']
          @OrderType = params['OrderType']
          @KeyState = params['KeyState']
          @SearchKeyAlias = params['SearchKeyAlias']
          @Origin = params['Origin']
          @KeyUsage = params['KeyUsage']
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfilter_tmp = TagFilter.new
              tagfilter_tmp.deserialize(i)
              @TagFilters << tagfilter_tmp
            end
          end
          @HsmClusterId = params['HsmClusterId']
          unless params['MemberAccounts'].nil?
            @MemberAccounts = []
            params['MemberAccounts'].each do |i|
              memberaccount_tmp = MemberAccount.new
              memberaccount_tmp.deserialize(i)
              @MemberAccounts << memberaccount_tmp
            end
          end
        end
      end

      # ListKeyDetail返回参数结构体
      class ListKeyDetailResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>CMK的总数量</p>
        # @type TotalCount: Integer
        # @param KeyMetadatas: <p>返回的属性信息列表。</p>
        # @type KeyMetadatas: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :KeyMetadatas, :RequestId

        def initialize(totalcount=nil, keymetadatas=nil, requestid=nil)
          @TotalCount = totalcount
          @KeyMetadatas = keymetadatas
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['KeyMetadatas'].nil?
            @KeyMetadatas = []
            params['KeyMetadatas'].each do |i|
              keymetadata_tmp = KeyMetadata.new
              keymetadata_tmp.deserialize(i)
              @KeyMetadatas << keymetadata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # ListKeys请求参数结构体
      class ListKeysRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>含义跟 SQL 查询的 Offset 一致，表示本次获取从按一定顺序排列数组的第 Offset 个元素开始，缺省为0</p>
        # @type Offset: Integer
        # @param Limit: <p>含义跟 SQL 查询的 Limit 一致，表示本次最多获取 Limit 个元素。缺省值为10，最大值为200</p>
        # @type Limit: Integer
        # @param Role: <p>根据创建者角色筛选，默认 0 表示用户自己创建的cmk， 1 表示授权其它云产品自动创建的cmk</p>
        # @type Role: Integer
        # @param HsmClusterId: <p>KMS 高级版对应的 HSM 集群 ID（仅对 KMS 独占版/托管版服务实例有效）。可通过查询 HSM 集群列表接口获取或在控制台集群页查看。</p>
        # @type HsmClusterId: String

        attr_accessor :Offset, :Limit, :Role, :HsmClusterId

        def initialize(offset=nil, limit=nil, role=nil, hsmclusterid=nil)
          @Offset = offset
          @Limit = limit
          @Role = role
          @HsmClusterId = hsmclusterid
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Role = params['Role']
          @HsmClusterId = params['HsmClusterId']
        end
      end

      # ListKeys返回参数结构体
      class ListKeysResponse < TencentCloud::Common::AbstractModel
        # @param Keys: <p>CMK列表数组</p>
        # @type Keys: Array
        # @param TotalCount: <p>CMK的总数量</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Keys, :TotalCount, :RequestId

        def initialize(keys=nil, totalcount=nil, requestid=nil)
          @Keys = keys
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Keys'].nil?
            @Keys = []
            params['Keys'].each do |i|
              key_tmp = Key.new
              key_tmp.deserialize(i)
              @Keys << key_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # 共享成员账号信息
      class MemberAccount < TencentCloud::Common::AbstractModel
        # @param MemberAppId: 成员账号appid
        # @type MemberAppId: Integer
        # @param MemberUin: 成员账号uin
        # @type MemberUin: Integer

        attr_accessor :MemberAppId, :MemberUin

        def initialize(memberappid=nil, memberuin=nil)
          @MemberAppId = memberappid
          @MemberUin = memberuin
        end

        def deserialize(params)
          @MemberAppId = params['MemberAppId']
          @MemberUin = params['MemberUin']
        end
      end

      # OverwriteWhiteBoxDeviceFingerprints请求参数结构体
      class OverwriteWhiteBoxDeviceFingerprintsRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: 白盒密钥ID
        # @type KeyId: String
        # @param DeviceFingerprints: 设备指纹列表，如果列表为空，则表示删除该密钥对应的所有指纹信息。列表最大长度不超过200。
        # @type DeviceFingerprints: Array

        attr_accessor :KeyId, :DeviceFingerprints

        def initialize(keyid=nil, devicefingerprints=nil)
          @KeyId = keyid
          @DeviceFingerprints = devicefingerprints
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          unless params['DeviceFingerprints'].nil?
            @DeviceFingerprints = []
            params['DeviceFingerprints'].each do |i|
              devicefingerprint_tmp = DeviceFingerprint.new
              devicefingerprint_tmp.deserialize(i)
              @DeviceFingerprints << devicefingerprint_tmp
            end
          end
        end
      end

      # OverwriteWhiteBoxDeviceFingerprints返回参数结构体
      class OverwriteWhiteBoxDeviceFingerprintsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # PostQuantumCryptoDecrypt请求参数结构体
      class PostQuantumCryptoDecryptRequest < TencentCloud::Common::AbstractModel
        # @param CiphertextBlob: <p>待解密的密文数据</p>
        # @type CiphertextBlob: String
        # @param EncryptionPublicKey: <p>PEM 格式公钥字符串，支持 RSA2048 和 SM2 公钥，用于对返回数据中的 Plaintext 值进行加密。若为空，则不对 Plaintext 值加密。</p>
        # @type EncryptionPublicKey: String
        # @param EncryptionAlgorithm: <p>非对称加密算法，配合 EncryptionPublicKey 对返回数据进行加密。目前支持：SM2（以 C1C3C2 格式返回密文），SM2_C1C3C2_ASN1 （以 C1C3C2 ASN1 格式返回密文），RSAES_OAEP_SHA_1，RSAES_OAEP_SHA_256。若为空，则默认为 SM2。</p>
        # @type EncryptionAlgorithm: String

        attr_accessor :CiphertextBlob, :EncryptionPublicKey, :EncryptionAlgorithm

        def initialize(ciphertextblob=nil, encryptionpublickey=nil, encryptionalgorithm=nil)
          @CiphertextBlob = ciphertextblob
          @EncryptionPublicKey = encryptionpublickey
          @EncryptionAlgorithm = encryptionalgorithm
        end

        def deserialize(params)
          @CiphertextBlob = params['CiphertextBlob']
          @EncryptionPublicKey = params['EncryptionPublicKey']
          @EncryptionAlgorithm = params['EncryptionAlgorithm']
        end
      end

      # PostQuantumCryptoDecrypt返回参数结构体
      class PostQuantumCryptoDecryptResponse < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>CMK的全局唯一标识</p>
        # @type KeyId: String
        # @param PlainText: <p>若调用时未提供 EncryptionPublicKey，该字段值为 Base64 编码的明文，需进行 Base64 解码以获取明文。<br>若调用时提供了 EncryptionPublicKey，则该字段值为使用 EncryptionPublicKey 公钥进行非对称加密后的 Base64 编码的密文。需在 Base64 解码后，使用用户上传的公钥对应的私钥进行进一步解密，以获取明文。</p>
        # @type PlainText: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyId, :PlainText, :RequestId

        def initialize(keyid=nil, plaintext=nil, requestid=nil)
          @KeyId = keyid
          @PlainText = plaintext
          @RequestId = requestid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @PlainText = params['PlainText']
          @RequestId = params['RequestId']
        end
      end

      # PostQuantumCryptoEncrypt请求参数结构体
      class PostQuantumCryptoEncryptRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: 调用CreateKey生成的CMK全局唯一标识符
        # @type KeyId: String
        # @param PlainText: 被加密的明文数据，该字段必须使用base64编码，原文最大长度支持4K
        # @type PlainText: String

        attr_accessor :KeyId, :PlainText

        def initialize(keyid=nil, plaintext=nil)
          @KeyId = keyid
          @PlainText = plaintext
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @PlainText = params['PlainText']
        end
      end

      # PostQuantumCryptoEncrypt返回参数结构体
      class PostQuantumCryptoEncryptResponse < TencentCloud::Common::AbstractModel
        # @param CiphertextBlob: 加密后的密文，base64编码。注意：本字段中打包了密文和密钥的相关信息，不是对明文的直接加密结果，只有将该字段作为PostQuantumCryptoDecrypt接口的输入参数，才可以解密出原文。
        # @type CiphertextBlob: String
        # @param KeyId: 加密使用的CMK的全局唯一标识
        # @type KeyId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CiphertextBlob, :KeyId, :RequestId

        def initialize(ciphertextblob=nil, keyid=nil, requestid=nil)
          @CiphertextBlob = ciphertextblob
          @KeyId = keyid
          @RequestId = requestid
        end

        def deserialize(params)
          @CiphertextBlob = params['CiphertextBlob']
          @KeyId = params['KeyId']
          @RequestId = params['RequestId']
        end
      end

      # PostQuantumCryptoSign请求参数结构体
      class PostQuantumCryptoSignRequest < TencentCloud::Common::AbstractModel
        # @param Message: Base64 编码的消息原文。消息原文的长度（Base64编码前的长度）不超过4096字节。
        # @type Message: String
        # @param KeyId: 密钥的唯一标识
        # @type KeyId: String

        attr_accessor :Message, :KeyId

        def initialize(message=nil, keyid=nil)
          @Message = message
          @KeyId = keyid
        end

        def deserialize(params)
          @Message = params['Message']
          @KeyId = params['KeyId']
        end
      end

      # PostQuantumCryptoSign返回参数结构体
      class PostQuantumCryptoSignResponse < TencentCloud::Common::AbstractModel
        # @param Signature: 签名值，Base64编码。可使用 PostQuantumCryptoVerify接口对签名值进行验证。
        # @type Signature: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Signature, :RequestId

        def initialize(signature=nil, requestid=nil)
          @Signature = signature
          @RequestId = requestid
        end

        def deserialize(params)
          @Signature = params['Signature']
          @RequestId = params['RequestId']
        end
      end

      # PostQuantumCryptoVerify请求参数结构体
      class PostQuantumCryptoVerifyRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: 密钥的唯一标识
        # @type KeyId: String
        # @param SignatureValue: 签名值，通过调用KMS PostQuantumCryptoSign签名接口生成
        # @type SignatureValue: String
        # @param Message: Base64 编码的消息原文，消息原文的长度（Base64编码前的长度）不超过4096字节。
        # @type Message: String

        attr_accessor :KeyId, :SignatureValue, :Message

        def initialize(keyid=nil, signaturevalue=nil, message=nil)
          @KeyId = keyid
          @SignatureValue = signaturevalue
          @Message = message
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @SignatureValue = params['SignatureValue']
          @Message = params['Message']
        end
      end

      # PostQuantumCryptoVerify返回参数结构体
      class PostQuantumCryptoVerifyResponse < TencentCloud::Common::AbstractModel
        # @param SignatureValid: 签名是否有效。true：签名有效，false：签名无效。
        # @type SignatureValid: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SignatureValid, :RequestId

        def initialize(signaturevalid=nil, requestid=nil)
          @SignatureValid = signaturevalid
          @RequestId = requestid
        end

        def deserialize(params)
          @SignatureValid = params['SignatureValid']
          @RequestId = params['RequestId']
        end
      end

      # ReEncrypt请求参数结构体
      class ReEncryptRequest < TencentCloud::Common::AbstractModel
        # @param CiphertextBlob: 需要重新加密的密文
        # @type CiphertextBlob: String
        # @param DestinationKeyId: 重新加密使用的CMK，如果为空，则使用密文原有的CMK重新加密（若密钥没有轮换则密文不会刷新）
        # @type DestinationKeyId: String
        # @param SourceEncryptionContext: CiphertextBlob 密文加密时使用的key/value对的json字符串。如果加密时未使用，则为空
        # @type SourceEncryptionContext: String
        # @param DestinationEncryptionContext: 重新加密使用的key/value对的json字符串，如果使用该字段，则返回的新密文在解密时需要填入相同的字符串
        # @type DestinationEncryptionContext: String

        attr_accessor :CiphertextBlob, :DestinationKeyId, :SourceEncryptionContext, :DestinationEncryptionContext

        def initialize(ciphertextblob=nil, destinationkeyid=nil, sourceencryptioncontext=nil, destinationencryptioncontext=nil)
          @CiphertextBlob = ciphertextblob
          @DestinationKeyId = destinationkeyid
          @SourceEncryptionContext = sourceencryptioncontext
          @DestinationEncryptionContext = destinationencryptioncontext
        end

        def deserialize(params)
          @CiphertextBlob = params['CiphertextBlob']
          @DestinationKeyId = params['DestinationKeyId']
          @SourceEncryptionContext = params['SourceEncryptionContext']
          @DestinationEncryptionContext = params['DestinationEncryptionContext']
        end
      end

      # ReEncrypt返回参数结构体
      class ReEncryptResponse < TencentCloud::Common::AbstractModel
        # @param CiphertextBlob: 重新加密后的密文
        # @type CiphertextBlob: String
        # @param KeyId: 重新加密使用的CMK
        # @type KeyId: String
        # @param SourceKeyId: 重新加密前密文使用的CMK
        # @type SourceKeyId: String
        # @param ReEncrypted: true表示密文已经重新加密。同一个CMK进行重加密，在密钥没有发生轮换的情况下不会进行实际重新加密操作，返回原密文
        # @type ReEncrypted: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CiphertextBlob, :KeyId, :SourceKeyId, :ReEncrypted, :RequestId

        def initialize(ciphertextblob=nil, keyid=nil, sourcekeyid=nil, reencrypted=nil, requestid=nil)
          @CiphertextBlob = ciphertextblob
          @KeyId = keyid
          @SourceKeyId = sourcekeyid
          @ReEncrypted = reencrypted
          @RequestId = requestid
        end

        def deserialize(params)
          @CiphertextBlob = params['CiphertextBlob']
          @KeyId = params['KeyId']
          @SourceKeyId = params['SourceKeyId']
          @ReEncrypted = params['ReEncrypted']
          @RequestId = params['RequestId']
        end
      end

      # 地域的QPS扩展包
      class RegionQps < TencentCloud::Common::AbstractModel
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param Qps: <p>qps的大小</p>
        # @type Qps: Integer

        attr_accessor :Region, :Qps

        def initialize(region=nil, qps=nil)
          @Region = region
          @Qps = qps
        end

        def deserialize(params)
          @Region = params['Region']
          @Qps = params['Qps']
        end
      end

      # RotateKey请求参数结构体
      class RotateKeyRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>CMK的全局唯一标识符</p>
        # @type KeyId: String
        # @param MemberAccount: <p>成员账号信息，用于多账号场景</p>
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :KeyId, :MemberAccount

        def initialize(keyid=nil, memberaccount=nil)
          @KeyId = keyid
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # RotateKey返回参数结构体
      class RotateKeyResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>轮转任务ID，用于标识本次轮转任务。可以通过调用DescribeKey，返回上次轮转时间和下次轮转时间，判断是否轮转成功。</p>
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

      # ScheduleDataKeyDeletion请求参数结构体
      class ScheduleDataKeyDeletionRequest < TencentCloud::Common::AbstractModel
        # @param DataKeyId: 数据密钥的唯一标志符
        # @type DataKeyId: String
        # @param PendingWindowInDays: 计划删除时间区间[7,30]
        # @type PendingWindowInDays: Integer
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :DataKeyId, :PendingWindowInDays, :MemberAccount

        def initialize(datakeyid=nil, pendingwindowindays=nil, memberaccount=nil)
          @DataKeyId = datakeyid
          @PendingWindowInDays = pendingwindowindays
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @DataKeyId = params['DataKeyId']
          @PendingWindowInDays = params['PendingWindowInDays']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # ScheduleDataKeyDeletion返回参数结构体
      class ScheduleDataKeyDeletionResponse < TencentCloud::Common::AbstractModel
        # @param DeletionDate: 计划删除执行时间
        # @type DeletionDate: Integer
        # @param DataKeyId: 唯一标志被计划删除的数据密钥
        # @type DataKeyId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DeletionDate, :DataKeyId, :RequestId

        def initialize(deletiondate=nil, datakeyid=nil, requestid=nil)
          @DeletionDate = deletiondate
          @DataKeyId = datakeyid
          @RequestId = requestid
        end

        def deserialize(params)
          @DeletionDate = params['DeletionDate']
          @DataKeyId = params['DataKeyId']
          @RequestId = params['RequestId']
        end
      end

      # ScheduleKeyDeletion请求参数结构体
      class ScheduleKeyDeletionRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: CMK的唯一标志
        # @type KeyId: String
        # @param PendingWindowInDays: 计划删除时间区间[7,30]
        # @type PendingWindowInDays: Integer
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :KeyId, :PendingWindowInDays, :MemberAccount

        def initialize(keyid=nil, pendingwindowindays=nil, memberaccount=nil)
          @KeyId = keyid
          @PendingWindowInDays = pendingwindowindays
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @PendingWindowInDays = params['PendingWindowInDays']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # ScheduleKeyDeletion返回参数结构体
      class ScheduleKeyDeletionResponse < TencentCloud::Common::AbstractModel
        # @param DeletionDate: 计划删除执行时间
        # @type DeletionDate: Integer
        # @param KeyId: 唯一标志被计划删除的CMK
        # @type KeyId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DeletionDate, :KeyId, :RequestId

        def initialize(deletiondate=nil, keyid=nil, requestid=nil)
          @DeletionDate = deletiondate
          @KeyId = keyid
          @RequestId = requestid
        end

        def deserialize(params)
          @DeletionDate = params['DeletionDate']
          @KeyId = params['KeyId']
          @RequestId = params['RequestId']
        end
      end

      # SignByAsymmetricKey请求参数结构体
      class SignByAsymmetricKeyRequest < TencentCloud::Common::AbstractModel
        # @param Algorithm: <p>签名算法，支持的算法：SM2DSA，ECC_P256_R1，ECDSA384_SHA384，RSA_PSS_SHA_256，RSA_PKCS1_SHA_256，RSA_PSS_SHA_384，RSA_PKCS1_SHA_384，RSA_PSS_SHA_512，RSA_PKCS1_SHA_512 ，ECC_SECG_P256K1，ECC_NIST_P521，ED25519，ML_DSA_SHAKE_256（用于ML-DSA的签名验签算法）等。更多支持的算法可通过 ListAlgorithms 接口进行查询。</p>
        # @type Algorithm: String
        # @param Message: <p>消息原文或消息摘要。如果提供的是消息原文，则消息原文的长度（Base64编码前的长度）不超过4096字节。如果提供的是消息摘要，消息摘要长度（Base64编码前的长度）必须等于32字节。如果消息类型是 EXTERNAL_MU 则为64字节（Base64编码前的长度）的外部μ 签名。</p>
        # @type Message: String
        # @param KeyId: <p>密钥的唯一标识</p>
        # @type KeyId: String
        # @param MessageType: <p>消息类型：RAW，DIGEST，EXTERNAL_MU；其中EXTERNAL_MU为64字节的外部μ 签名，仅对ML_DSA_SHAKE_256算法有效，ML_DSA_SHAKE_256算法支持的消息类型为RAW和EXTERNAL_MU；EXTERNAL_MU计算方式如下：<br>M′ = 0x00 || 0x00 || M<br>μ = SHAKE256(SHAKE256(pk_raw, 64) || 0x00 || 0x00 || M, 64)</p><p>两个零字节分别代表域分隔符和空 context 的长度；M 为消息字节；pk_raw：FIPS 204 的 pkEncode(ρ, t1) 输出，即完整的 32 字节 ρ 与全部 t1 多项式的规范打包编码拼接。它是从 SPKI 中提取的完整原始公钥字节 || 为字节拼接，SHAKE256(X, 64) 表示输出 64 字节。如果不传，默认为RAW，表示消息原文。</p>
        # @type MessageType: String

        attr_accessor :Algorithm, :Message, :KeyId, :MessageType

        def initialize(algorithm=nil, message=nil, keyid=nil, messagetype=nil)
          @Algorithm = algorithm
          @Message = message
          @KeyId = keyid
          @MessageType = messagetype
        end

        def deserialize(params)
          @Algorithm = params['Algorithm']
          @Message = params['Message']
          @KeyId = params['KeyId']
          @MessageType = params['MessageType']
        end
      end

      # SignByAsymmetricKey返回参数结构体
      class SignByAsymmetricKeyResponse < TencentCloud::Common::AbstractModel
        # @param Signature: <p>签名，Base64编码</p>
        # @type Signature: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Signature, :RequestId

        def initialize(signature=nil, requestid=nil)
          @Signature = signature
          @RequestId = requestid
        end

        def deserialize(params)
          @Signature = params['Signature']
          @RequestId = params['RequestId']
        end
      end

      # 标签键和标签值
      class Tag < TencentCloud::Common::AbstractModel
        # @param TagKey: 标签键
        # @type TagKey: String
        # @param TagValue: 标签值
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

      # 标签过滤器
      class TagFilter < TencentCloud::Common::AbstractModel
        # @param TagKey: <p>标签键</p>
        # @type TagKey: String
        # @param TagValue: <p>标签值</p>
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

      # UnbindCloudResource请求参数结构体
      class UnbindCloudResourceRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: cmk的ID
        # @type KeyId: String
        # @param ProductId: 云产品的唯一性标识符
        # @type ProductId: String
        # @param ResourceId: 资源/实例ID，由调用方根据自己的云产品特征来定义，以字符串形式做存储。
        # @type ResourceId: String

        attr_accessor :KeyId, :ProductId, :ResourceId

        def initialize(keyid=nil, productid=nil, resourceid=nil)
          @KeyId = keyid
          @ProductId = productid
          @ResourceId = resourceid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @ProductId = params['ProductId']
          @ResourceId = params['ResourceId']
        end
      end

      # UnbindCloudResource返回参数结构体
      class UnbindCloudResourceResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateAlias请求参数结构体
      class UpdateAliasRequest < TencentCloud::Common::AbstractModel
        # @param Alias: 新的别名，1-60个字符或数字的组合
        # @type Alias: String
        # @param KeyId: CMK的全局唯一标识符
        # @type KeyId: String
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :Alias, :KeyId, :MemberAccount

        def initialize(_alias=nil, keyid=nil, memberaccount=nil)
          @Alias = _alias
          @KeyId = keyid
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @Alias = params['Alias']
          @KeyId = params['KeyId']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # UpdateAlias返回参数结构体
      class UpdateAliasResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateDataKeyDescription请求参数结构体
      class UpdateDataKeyDescriptionRequest < TencentCloud::Common::AbstractModel
        # @param DataKeyId: 数据密钥的唯一标志符
        # @type DataKeyId: String
        # @param Description: 数据密钥 的描述，最大100字节
        # @type Description: String
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :DataKeyId, :Description, :MemberAccount

        def initialize(datakeyid=nil, description=nil, memberaccount=nil)
          @DataKeyId = datakeyid
          @Description = description
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @DataKeyId = params['DataKeyId']
          @Description = params['Description']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # UpdateDataKeyDescription返回参数结构体
      class UpdateDataKeyDescriptionResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateDataKeyName请求参数结构体
      class UpdateDataKeyNameRequest < TencentCloud::Common::AbstractModel
        # @param DataKeyId: 数据密钥的唯一标志符
        # @type DataKeyId: String
        # @param DataKeyName: 数据密钥的名称
        # @type DataKeyName: String
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :DataKeyId, :DataKeyName, :MemberAccount

        def initialize(datakeyid=nil, datakeyname=nil, memberaccount=nil)
          @DataKeyId = datakeyid
          @DataKeyName = datakeyname
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @DataKeyId = params['DataKeyId']
          @DataKeyName = params['DataKeyName']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # UpdateDataKeyName返回参数结构体
      class UpdateDataKeyNameResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateKeyDescription请求参数结构体
      class UpdateKeyDescriptionRequest < TencentCloud::Common::AbstractModel
        # @param Description: 新的描述信息，最大支持1024字节
        # @type Description: String
        # @param KeyId: 需要修改描述信息的CMK ID
        # @type KeyId: String
        # @param MemberAccount: 可信服务成员账号信息,当前账号时管理员或者委派管理员时有效。
        # @type MemberAccount: :class:`Tencentcloud::Kms.v20190118.models.MemberAccount`

        attr_accessor :Description, :KeyId, :MemberAccount

        def initialize(description=nil, keyid=nil, memberaccount=nil)
          @Description = description
          @KeyId = keyid
          @MemberAccount = memberaccount
        end

        def deserialize(params)
          @Description = params['Description']
          @KeyId = params['KeyId']
          unless params['MemberAccount'].nil?
            @MemberAccount = MemberAccount.new
            @MemberAccount.deserialize(params['MemberAccount'])
          end
        end
      end

      # UpdateKeyDescription返回参数结构体
      class UpdateKeyDescriptionResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # VerifyByAsymmetricKey请求参数结构体
      class VerifyByAsymmetricKeyRequest < TencentCloud::Common::AbstractModel
        # @param KeyId: <p>密钥的唯一标识</p>
        # @type KeyId: String
        # @param SignatureValue: <p>签名值，通过调用KMS签名接口生成</p>
        # @type SignatureValue: String
        # @param Message: <p>消息原文或消息摘要。如果提供的是消息原文，则消息原文的长度（Base64编码前的长度）不超过4096字节。如果提供的是消息摘要，消息摘要长度（Base64编码前的长度）必须等于32字节。如果消息类型是 EXTERNAL_MU 则为64字节（Base64编码前的长度）的外部μ 签名。</p>
        # @type Message: String
        # @param Algorithm: <p>签名算法，支持的算法：SM2DSA，ECC_P256_R1，ECDSA384_SHA384，RSA_PSS_SHA_256，RSA_PKCS1_SHA_256，RSA_PSS_SHA_384，RSA_PKCS1_SHA_384，RSA_PSS_SHA_512，RSA_PKCS1_SHA_512 ,ECC_SECG_P256K1，ECC_NIST_P521，ED25519，ML_DSA_SHAKE_256（ML-DSA 签名算法）等。更多支持的算法可通过 ListAlgorithms 接口进行查询</p>
        # @type Algorithm: String
        # @param MessageType: <p>消息类型：RAW，DIGEST，EXTERNAL_MU；其中EXTERNAL_MU为64字节的外部μ 签名，仅对ML_DSA_SHAKE_256算法有效，ML_DSA_SHAKE_256算法支持的消息类型为RAW和EXTERNAL_MU；EXTERNAL_MU计算方式如下：<br>M′ = 0x00 || 0x00 || M<br>μ = SHAKE256(SHAKE256(pk_raw, 64) || 0x00 || 0x00 || M, 64)</p><p>两个零字节分别代表域分隔符和空 context 的长度；M 为消息字节；pk_raw：FIPS 204 的 pkEncode(ρ, t1) 输出，即完整的 32 字节 ρ 与全部 t1 多项式的规范打包编码拼接。它是从 SPKI 中提取的完整原始公钥字节 || 为字节拼接，SHAKE256(X, 64) 表示输出 64 字节。如果不传，默认为RAW，表示消息原文。</p>
        # @type MessageType: String

        attr_accessor :KeyId, :SignatureValue, :Message, :Algorithm, :MessageType

        def initialize(keyid=nil, signaturevalue=nil, message=nil, algorithm=nil, messagetype=nil)
          @KeyId = keyid
          @SignatureValue = signaturevalue
          @Message = message
          @Algorithm = algorithm
          @MessageType = messagetype
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @SignatureValue = params['SignatureValue']
          @Message = params['Message']
          @Algorithm = params['Algorithm']
          @MessageType = params['MessageType']
        end
      end

      # VerifyByAsymmetricKey返回参数结构体
      class VerifyByAsymmetricKeyResponse < TencentCloud::Common::AbstractModel
        # @param SignatureValid: <p>签名是否有效。true：签名有效，false：签名无效。</p>
        # @type SignatureValid: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SignatureValid, :RequestId

        def initialize(signaturevalid=nil, requestid=nil)
          @SignatureValid = signaturevalid
          @RequestId = requestid
        end

        def deserialize(params)
          @SignatureValid = params['SignatureValid']
          @RequestId = params['RequestId']
        end
      end

      # 白盒密钥信息
      class WhiteboxKeyInfo < TencentCloud::Common::AbstractModel
        # @param KeyId: 白盒密钥的全局唯一标识符
        # @type KeyId: String
        # @param Alias: 作为密钥更容易辨识，更容易被人看懂的别名， 不可为空，1-60个字母数字 - _ 的组合，首字符必须为字母或者数字. 不可重复
        # @type Alias: String
        # @param CreatorUin: 创建者
        # @type CreatorUin: Integer
        # @param Description: 密钥的描述信息
        # @type Description: String
        # @param CreateTime: 密钥创建时间，Unix时间戳
        # @type CreateTime: Integer
        # @param Status: 白盒密钥的状态， 取值为：Enabled | Disabled
        # @type Status: String
        # @param OwnerUin: 创建者
        # @type OwnerUin: Integer
        # @param Algorithm: 密钥所用的算法类型
        # @type Algorithm: String
        # @param EncryptKey: 白盒加密密钥，base64编码
        # @type EncryptKey: String
        # @param DecryptKey: 白盒解密密钥，base64编码
        # @type DecryptKey: String
        # @param ResourceId: 资源ID，格式：creatorUin/$creatorUin/$keyId
        # @type ResourceId: String
        # @param DeviceFingerprintBind: 是否有设备指纹与当前密钥绑定
        # @type DeviceFingerprintBind: Boolean

        attr_accessor :KeyId, :Alias, :CreatorUin, :Description, :CreateTime, :Status, :OwnerUin, :Algorithm, :EncryptKey, :DecryptKey, :ResourceId, :DeviceFingerprintBind

        def initialize(keyid=nil, _alias=nil, creatoruin=nil, description=nil, createtime=nil, status=nil, owneruin=nil, algorithm=nil, encryptkey=nil, decryptkey=nil, resourceid=nil, devicefingerprintbind=nil)
          @KeyId = keyid
          @Alias = _alias
          @CreatorUin = creatoruin
          @Description = description
          @CreateTime = createtime
          @Status = status
          @OwnerUin = owneruin
          @Algorithm = algorithm
          @EncryptKey = encryptkey
          @DecryptKey = decryptkey
          @ResourceId = resourceid
          @DeviceFingerprintBind = devicefingerprintbind
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @Alias = params['Alias']
          @CreatorUin = params['CreatorUin']
          @Description = params['Description']
          @CreateTime = params['CreateTime']
          @Status = params['Status']
          @OwnerUin = params['OwnerUin']
          @Algorithm = params['Algorithm']
          @EncryptKey = params['EncryptKey']
          @DecryptKey = params['DecryptKey']
          @ResourceId = params['ResourceId']
          @DeviceFingerprintBind = params['DeviceFingerprintBind']
        end
      end

    end
  end
end

