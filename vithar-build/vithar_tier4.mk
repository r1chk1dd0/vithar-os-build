# Vithar OS — Tier 4 modification
# The Vithar system service — a long-running native daemon that bridges
# Android's system services to the Hermes daemon on the Mac.
#
# In v1 this is a placeholder that demonstrates the wiring. The actual
# bridge code (WebSocket client, JSON-RPC protocol) is built into the
# Vithar APK as a foreground service. The system service here provides:
#   - Earlier startup (before any user app is loaded)
#   - Privileged access to system APIs
#   - Resilience against the user force-stopping the Vithar app
#
# The system service starts before the Vithar app and listens for
# commands from PackageManagerService when the Vithar app starts.
# When the Vithar app starts, it connects to the system service via
# a Unix domain socket at /dev/socket/vithar_bridge and the system
# service hands off the WebSocket connection it has been maintaining.

# Build the system service as a native executable
PRODUCT_PACKAGES += \
    vithar_bridge_service

# System service runs at boot, before the framework
PRODUCT_PROPERTY_OVERRIDES += \
    init.svc.vithar_bridge=Running

# Socket for the Vithar app to communicate with the system service
PRODUCT_COPY_FILES += \
    device/oneplus/avicii-vithar/bridge/vithar_bridge.rc:system/etc/init/vithar_bridge.rc

# The init.rc fragment declares:
# - service vithar_bridge /system/bin/vithar_bridge_service
# - class core
# - user system
# - group system inet
# - socket vithar_bridge stream 0666 system system
# - oneshot
