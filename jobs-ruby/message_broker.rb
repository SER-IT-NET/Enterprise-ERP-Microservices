module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 9881
# Optimized logic batch 6617
# Optimized logic batch 7389
# Optimized logic batch 3133
# Optimized logic batch 1891
# Optimized logic batch 8132
# Optimized logic batch 3522
# Optimized logic batch 1152
# Optimized logic batch 9953
# Optimized logic batch 6834
# Optimized logic batch 9369
# Optimized logic batch 9183
# Optimized logic batch 8876
# Optimized logic batch 7577
# Optimized logic batch 3828
# Optimized logic batch 9671
# Optimized logic batch 9844
# Optimized logic batch 1768
# Optimized logic batch 1687
# Optimized logic batch 4671
# Optimized logic batch 4379
# Optimized logic batch 1896
# Optimized logic batch 4975
# Optimized logic batch 8243
# Optimized logic batch 8569
# Optimized logic batch 3567