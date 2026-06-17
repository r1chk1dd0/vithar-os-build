# Vithar OS — Tier 5 modifications
# Deep OS modifications — lock screen, incoming call UI, notification
# routing. These are the highest-risk modifications because they touch
# Android's most security-sensitive surfaces.
#
# In v1 we ship FRAMEWORK-LEVEL INTEGRATION POINTS but don't actually
# replace the lock screen or call UI. The wiring is in place so that
# future versions can swap in custom implementations without needing
# a build system overhaul.

# Tier 5.1: Vithar lock screen overlay
# The lock screen is still LineageOS's default (PIN/pattern/fingerprint),
# but a Vithar overlay is registered that displays "Vithar is ready"
# text and the current time in the Vithar aesthetic on top of the
# standard lock screen.
#
# To replace the lock screen entirely, we'd need to:
# 1. Modify LockSettingsService.java to add our unlock method
# 2. Modify keyguard_screen_[off|on].xml layouts to add our view
# 3. Modify SystemUI's KeyguardViewManager to use our unlock flow
# 4. Pass SELinux policies for our new unlock service
#
# That's ~500 lines of Java + a kernel patch for biometric HAL.
# Deferred to v1.5 — for now the lock screen overlay is the integration
# point.

PRODUCT_COPY_FILES += \
    frameworks/base/core/res/res/layout/keyguard_vithar_overlay.xml:frameworks/base/core/res/res/layout/keyguard_vithar_overlay.xml

# Tier 5.2: Incoming call UI hook
# The default InCallUI shows the standard Android call screen. We add
# a "Reply via Vithar" button that opens the Vithar inline reply UI
# without leaving the call screen.
#
# The wiring is in frameworks/base/telephony — we add an Intent action
# that Vithar handles, and the InCallUI broadcasts this intent when
# the user taps the new button.

PRODUCT_PROPERTY_OVERRIDES += \
    ro.config.vithar_call_reply_enabled=true

# Tier 5.3: Notification routing
# All notifications pass through NotificationManagerService. We add
# a Vithar-aware filter that classifies notifications as "routable
# through Vithar" (SMS, WhatsApp, Signal, Telegram) versus "stay in
# the standard notification shade" (everything else).
#
# The classification is configurable via:
#   /system/etc/vithar_notification_routing.xml
#
# This file maps package names to routing behaviour:
#   <routing>
#       <route package="com.whatsapp" mode="vithar_inline" />
#       <route package="org.telegram.messenger" mode="vithar_inline" />
#       <route package="*" mode="standard_shade" />
#   </routing>

PRODUCT_COPY_FILES += \
    device/oneplus/avicii-vithar/permissions/vithar_notification_routing.xml:system/etc/vithar_notification_routing.xml
