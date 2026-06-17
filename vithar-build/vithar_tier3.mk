# Vithar OS — Tier 3 modifications
# Permission integration — Vithar gets the runtime permissions it
# needs at install time, so the user never sees a permission prompt.

# Tier 3.1: Default permissions granted to Vithar at install time.
# This XML file is loaded by PackageManagerService during the boot
# sequence and applied to apps that request these permissions.
PRODUCT_COPY_FILES += \
    device/oneplus/avicii-vithar/permissions/default-permissions-vithar.xml:system/etc/default-permissions/default-permissions-vithar.xml

# The XML file lists Vithar's package and which permissions it gets by default:
# - Notification access (notification-listener permission)
# - SMS read/write (READ_SMS, SEND_SMS)
# - Call screening (ANSWER_PHONE_CALLS, READ_PHONE_STATE)
# - Location (ACCESS_FINE_LOCATION)
# - Calendar (READ_CALENDAR, WRITE_CALENDAR)
# - Contacts (READ_CONTACTS)
# - Microphone (RECORD_AUDIO) — for v1.1 voice input
# - Battery optimisation exemption — keeps the bridge daemon alive

# Tier 3.2: Vithar as notification listener by default
PRODUCT_PROPERTY_OVERRIDES += \
    persist.sys.notification.default_listener=com.vithar.app/.bridge.NotificationListener
