# Vithar OS — Tier 2 modifications
# Pre-installation of Vithar as a system app, plus useful defaults.

# Tier 2.1: Vithar app pre-installed in /system/priv-app/
# This makes it a system app — can't be uninstalled by the user.
PRODUCT_PACKAGES += \
    VitharApp

# Vithar's source code lives in packages/apps/Vithar/ within the build tree.
# We declare it as a prebuilt for now since building from source requires
# the Vithar source to be present in the build. The APK we ship is the
# one we built previously (release-key signed, not debug).
PRODUCT_COPY_FILES += \
    device/oneplus/avicii-vithar/prebuilt/Vithar.apk:system/priv-app/Vithar/Vithar.apk

# Tier 2.2: Useful companion apps pre-installed
PRODUCT_PACKAGES += \
    FDroid \
    Markup

# Tier 2.3: Default apps removed — we don't want the LineageOS browser,
# email, gallery etc. cluttering the experience.
PRODUCT_REMOVE_PACKAGES := \
    Browser \
    Email \
    Gallery2 \
    LockClock

# Tier 2.4: Vithar as default launcher
PRODUCT_PROPERTY_OVERRIDES += \
    ro.homeos.default.app=Vithar \
    persist.sys.default.launcher=com.vithar.app

# Tier 2.5: Disable system app suggestions that compete with Vithar
PRODUCT_PROPERTY_OVERRIDES += \
    ro.config.notification_history=false \
    persist.sys.appsearch.enabled=false
