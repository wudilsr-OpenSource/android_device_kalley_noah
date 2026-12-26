// SPDX-License-Identifier: Apache-2.0

#include <memory>
#include <string_view>
#include <utility>

#include <health/utils.h>
#include <health2impl/Health.h>

namespace android::hardware::health::V2_1::implementation {

class NoahHealth final : public Health {
  public:
    using Health::Health;

  private:
    void UpdateHealthInfo(HealthInfo* info) override {
        // The stock gauge reports 1780 mAh as 178000 instead of 1780000 uAh.
        if (info->batteryFullChargeDesignCapacityUah == 178000) {
            info->batteryFullChargeDesignCapacityUah = 1780000;
        }
    }
};

extern "C" IHealth* HIDL_FETCH_IHealth(const char* instance) {
    if (!instance || std::string_view(instance) != "default") {
        return nullptr;
    }

    auto config = std::make_unique<healthd_config>();
    InitHealthdConfig(config.get());
    return new NoahHealth(std::move(config));
}

}  // namespace android::hardware::health::V2_1::implementation
