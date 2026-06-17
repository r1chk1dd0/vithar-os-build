# Vithar OS — Tier 1 modifications
# Added to device.mk by the Vithar build script

# Tier 1.1: Custom boot animation
# A 800ms fade-in of the Vithar mark on near-black background.
# The boot animation ZIP must be at device/oneplus/avicii-vithar/bootanimation/
PRODUCT_COPY_FILES += \
    device/oneplus/avicii-vithar/bootanimation/bootanimation.zip:system/media/bootanimation.zip

# Tier 1.2: Custom shutdown sound
# A procedurally-generated soft chime, ~300ms, played on shutdown.
PRODUCT_COPY_FILES += \
    device/oneplus/avicii-vithar/bootanimation/shutdown.wav:system/media/audio/ui/shutdown.wav

# Tier 1.3: Custom notification sound for Vithar-routed messages
PRODUCT_COPY_FILES += \
    device/oneplus/avicii-vithar/bootanimation/vithar_message.ogg:system/media/audio/ui/VitharMessage.ogg

# Tier 1.4: System identity — "Vithar OS" branding
PRODUCT_PROPERTY_OVERRIDES += \
    ro.lineage.display.version=VitharOS-1.0 \
    ro.lineage.version=VitharOS-1.0 \
    ro.product.brand=Vithar \
    ro.product.manufacturer=Vithar \
    ro.product.model=Vithar \
    ro.product.name=vithar_avicii \
    ro.build.display.id=VitharOS-1.0
