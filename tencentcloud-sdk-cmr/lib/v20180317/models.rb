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
  module Cmr
    module V20180317
      # Credit使用情况。该结构用于 CreditUsageSet 数组中的逐周期用量。
      class CreditUsage < TencentCloud::Common::AbstractModel
        # @param BudgetDuration: <p>Budget刷新周期。</p><p>枚举值：</p><ul><li>1d：按天刷新</li><li>7d：按周刷新</li><li>30d：按月刷新</li></ul><p>仅在 CreditUsageSet 数组元素中返回。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BudgetDuration: String
        # @param BudgetResetAt: <p>下次刷新时间。</p><p>用户组关联Budget且Budget设置重置周期时返回；未关联Budget或未设置重置周期时为空。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BudgetResetAt: String
        # @param Limit: <p>Credit上限。</p><p>用户组关联Budget且Budget设置最大预算时返回；未设置最大预算时为空。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Limit: Float
        # @param Used: <p>用户组已使用的Credit数量。</p>
        # @type Used: Float

        attr_accessor :BudgetDuration, :BudgetResetAt, :Limit, :Used

        def initialize(budgetduration=nil, budgetresetat=nil, limit=nil, used=nil)
          @BudgetDuration = budgetduration
          @BudgetResetAt = budgetresetat
          @Limit = limit
          @Used = used
        end

        def deserialize(params)
          @BudgetDuration = params['BudgetDuration']
          @BudgetResetAt = params['BudgetResetAt']
          @Limit = params['Limit']
          @Used = params['Used']
        end
      end

      # DescribeKeys请求参数结构体
      class DescribeKeysRequest < TencentCloud::Common::AbstractModel
        # @param ModelRouterId: <p>模型路由实例ID</p>
        # @type ModelRouterId: String
        # @param Filters: <p>过滤列表</p><p>支持：KeyName、BudgetId、tag-key、tag:&lt;tag-key&gt;。</p>
        # @type Filters: Array
        # @param KeyIds: <p>API Key的ID列表</p>
        # @type KeyIds: Array
        # @param Limit: <p>本次查询限制的数量</p><p>取值范围：[1, 100]</p><p>默认值：20</p>
        # @type Limit: Integer
        # @param Offset: <p>本次查询偏移量</p>
        # @type Offset: Integer

        attr_accessor :ModelRouterId, :Filters, :KeyIds, :Limit, :Offset

        def initialize(modelrouterid=nil, filters=nil, keyids=nil, limit=nil, offset=nil)
          @ModelRouterId = modelrouterid
          @Filters = filters
          @KeyIds = keyids
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @ModelRouterId = params['ModelRouterId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @KeyIds = params['KeyIds']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeKeys返回参数结构体
      class DescribeKeysResponse < TencentCloud::Common::AbstractModel
        # @param Keys: <p>API Key列表</p>
        # @type Keys: Array
        # @param TotalCount: <p>符合条件的总数</p>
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
              keyinfo_tmp = KeyInfo.new
              keyinfo_tmp.deserialize(i)
              @Keys << keyinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # 过滤器条件
      class Filter < TencentCloud::Common::AbstractModel
        # @param Name: <p>过滤器的名称</p>
        # @type Name: String
        # @param Values: <p>过滤器的值数组</p>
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

      # Key信息
      class KeyInfo < TencentCloud::Common::AbstractModel
        # @param Blocked: <p>是否禁用Key</p>
        # @type Blocked: Boolean
        # @param BudgetId: <p>Key关联的Budget ID。</p><p>未关联Budget时返回空字符串。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BudgetId: String
        # @param BudgetName: <p>Key关联的Budget名称。</p><p>未关联Budget时返回空字符串。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BudgetName: String
        # @param CreatedTime: <p>创建时间</p>
        # @type CreatedTime: String
        # @param CreditUsageSet: <p>Key按Budget刷新周期划分的Credit使用情况。</p><p>当关联Budget配置多个刷新周期时，按1d、7d、30d顺序返回各周期用量；未关联Budget时返回空数组。</p>
        # @type CreditUsageSet: Array
        # @param Key: <p>Key的值</p>
        # @type Key: String
        # @param KeyId: <p>Key的ID</p>
        # @type KeyId: String
        # @param KeyName: <p>Key名称</p>
        # @type KeyName: String
        # @param ModifiedTime: <p>修改时间</p>
        # @type ModifiedTime: String
        # @param RateLimitConfig: <p>限速信息</p>
        # @type RateLimitConfig: :class:`Tencentcloud::Cmr.v20180317.models.RateLimitConfigForKey`
        # @param Status: <p>Key状态</p><p>枚举值：</p><ul><li>Active： 正常</li></ul>
        # @type Status: String
        # @param Tags: <p>标签</p>
        # @type Tags: Array
        # @param UserGroupId: <p>所属的用户组ID</p>
        # @type UserGroupId: String
        # @param UserGroupName: <p>所属的用户组名称</p>
        # @type UserGroupName: String

        attr_accessor :Blocked, :BudgetId, :BudgetName, :CreatedTime, :CreditUsageSet, :Key, :KeyId, :KeyName, :ModifiedTime, :RateLimitConfig, :Status, :Tags, :UserGroupId, :UserGroupName

        def initialize(blocked=nil, budgetid=nil, budgetname=nil, createdtime=nil, creditusageset=nil, key=nil, keyid=nil, keyname=nil, modifiedtime=nil, ratelimitconfig=nil, status=nil, tags=nil, usergroupid=nil, usergroupname=nil)
          @Blocked = blocked
          @BudgetId = budgetid
          @BudgetName = budgetname
          @CreatedTime = createdtime
          @CreditUsageSet = creditusageset
          @Key = key
          @KeyId = keyid
          @KeyName = keyname
          @ModifiedTime = modifiedtime
          @RateLimitConfig = ratelimitconfig
          @Status = status
          @Tags = tags
          @UserGroupId = usergroupid
          @UserGroupName = usergroupname
        end

        def deserialize(params)
          @Blocked = params['Blocked']
          @BudgetId = params['BudgetId']
          @BudgetName = params['BudgetName']
          @CreatedTime = params['CreatedTime']
          unless params['CreditUsageSet'].nil?
            @CreditUsageSet = []
            params['CreditUsageSet'].each do |i|
              creditusage_tmp = CreditUsage.new
              creditusage_tmp.deserialize(i)
              @CreditUsageSet << creditusage_tmp
            end
          end
          @Key = params['Key']
          @KeyId = params['KeyId']
          @KeyName = params['KeyName']
          @ModifiedTime = params['ModifiedTime']
          unless params['RateLimitConfig'].nil?
            @RateLimitConfig = RateLimitConfigForKey.new
            @RateLimitConfig.deserialize(params['RateLimitConfig'])
          end
          @Status = params['Status']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @Tags << taginfo_tmp
            end
          end
          @UserGroupId = params['UserGroupId']
          @UserGroupName = params['UserGroupName']
        end
      end

      # 限速配置
      class RateLimitConfigForKey < TencentCloud::Common::AbstractModel
        # @param MaxParallelRequest: <p>最大并发请求数量</p><p>单位：次</p>
        # @type MaxParallelRequest: Integer
        # @param RPM: <p>每分钟限制的请求数量</p><p>单位：次/分钟</p>
        # @type RPM: Integer
        # @param TPM: <p>每分钟限制的Token数量</p><p>单位：个/分钟</p>
        # @type TPM: Integer

        attr_accessor :MaxParallelRequest, :RPM, :TPM

        def initialize(maxparallelrequest=nil, rpm=nil, tpm=nil)
          @MaxParallelRequest = maxparallelrequest
          @RPM = rpm
          @TPM = tpm
        end

        def deserialize(params)
          @MaxParallelRequest = params['MaxParallelRequest']
          @RPM = params['RPM']
          @TPM = params['TPM']
        end
      end

      # 模型路由实例的标签信息
      class TagInfo < TencentCloud::Common::AbstractModel
        # @param TagKey: 标签的键
        # @type TagKey: String
        # @param TagValue: 标签的值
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

    end
  end
end

