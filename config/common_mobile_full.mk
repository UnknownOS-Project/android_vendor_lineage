# Inherit common Lineage stuff
$(call inherit-product, vendor/lineage/config/common_mobile.mk)

PRODUCT_SIZE := full

# Include GoogleSansFlex font
$(call inherit-product-if-exists, external/google-fonts/google-sans-flex/fonts.mk)

# Apps
PRODUCT_PACKAGES += \
    Camelot \
    Etar \
    Profiles \
    Recorder \
    Seedvault

# UnknownOS: U Cam (vendor/unknown/ucam) replaces Aperture
ifneq ($(PRODUCT_NO_CAMERA),true)
$(call inherit-product-if-exists, vendor/unknown/ucam/ucam.mk)
endif

# UnknownOS: U plugins, installs .u files
$(call inherit-product, vendor/unknown/plugins/plugins.mk)

# UnknownOS: preinstalled Tor Browser on the Pixel 8 (arm64)
ifneq (,$(filter lineage_shiba,$(TARGET_PRODUCT)))
$(call inherit-product-if-exists, vendor/unknown/tor/tor_arm64.mk)
endif

ifneq ($(TARGET_EXCLUDES_AUDIOFX),true)
PRODUCT_PACKAGES += \
    AudioFX
endif

# Extra cmdline tools
PRODUCT_PACKAGES += \
    unrar \
    zstd

# Fonts
PRODUCT_PACKAGES += \
    fonts_customization.xml \
    FontGoogleSansFlexOverlay

# Include Lineage LatinIME dictionaries
PRODUCT_PACKAGE_OVERLAYS += vendor/lineage/overlay/dictionaries
PRODUCT_ENFORCE_RRO_EXCLUDED_OVERLAYS += vendor/lineage/overlay/dictionaries
