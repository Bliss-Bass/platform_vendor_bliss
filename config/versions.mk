# Versioning System For Bliss
# Bliss RELEASE VERSION
BLISS_VERSION_MAJOR = 15
BLISS_VERSION_MINOR = 9
BLISS_CODENAME = Arcadia
#BLISS_VERSION_MAINTENANCE = Beta

ifeq ($(BLISS_PRODUCTION_BUILD),true)
# Flavor and signing

# If vendor/bliss/config/signing/releasekey exists, then we can apply the properties
ifneq ($(wildcard vendor/bliss/config/signing/releasekey),)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.bliss.releasetype=RELEASE \

SIGNING_KEYS := vendor/bliss/config/signing

PRODUCT_DEFAULT_DEV_CERTIFICATE := vendor/bliss/config/signing/releasekey
PRODUCT_OTA_PUBLIC_KEYS := vendor/bliss/config/signing/platform
PRODUCT_EXTRA_RECOVERY_KEYS := vendor/bliss/config/signing/platform
endif

endif

ifneq ($(SIGNING_KEYS),)
    PRODUCT_DEFAULT_DEV_CERTIFICATE := $(SIGNING_KEYS)/releasekey
endif

# Bliss Android version
BLISS_VERSION_STATIC = 12.1

# Set Bliss Build Variant
BLISS_BUILD_VARIANT ?= vanilla

#ifdef BLISS_VERSION_MAINTENANCE
#    VERSION := $(BLISS_VERSION_MAJOR).$(BLISS_VERSION_MINOR)-$(BLISS_VERSION_MAINTENANCE)
#else
    VERSION := $(BLISS_VERSION_MAJOR).$(BLISS_VERSION_MINOR)
#endif

TARGET_PRODUCT_SHORT := $(subst bliss_,,$(BLISS_BUILDTYPE))

# Set BLISS_BUILDTYPE
ifdef BLISS_NIGHTLY
    BLISS_BUILDTYPE := NIGHTLY
endif
ifdef BLISS_EXPERIMENTAL
    BLISS_BUILDTYPE := EXPERIMENTAL
endif
#ifdef BLISS_MAINTENANCE
#    BLISS_BUILDTYPE := MAINTENANCE
#endif
# Set Unofficial if no buildtype set (Buildtype should ONLY be set by BLISS Devs!)
ifdef BLISS_BUILDTYPE
else
    BLISS_BUILDTYPE := UNOFFICIAL
endif

# See if RELEASE_OS_TITLE is defined, and if not, use the current title
ifeq ($(RELEASE_OS_TITLE),)
RELEASE_OS_TITLE := Bliss
else
RELEASE_OS_TITLE := $(RELEASE_OS_TITLE)
endif

BLISS_TYPE_NAME := $(RELEASE_OS_TITLE)$(BLISS_SPECIAL_VARIANT)

# Set BLISS version
ifdef BLISS_RELEASE
    BLISS_BUILD_ZIP := $(BLISS_TYPE_NAME)-v$(VERSION)
else
    BLISS_BUILD_ZIP := $(BLISS_TYPE_NAME)-v$(VERSION)-$(BLISS_BUILD)-$(BLISS_BUILDTYPE)-$(BLISS_BUILD_VARIANT)-$(shell date +%Y%m%d%H)
endif

# Set Security Patch Level
BLISS_SECURITY_PATCH := 2023-12-05

BLISS_DEVICE := $(BLISS_BUILD)
BLISS_VERSION := $(VERSION)
BLISS_DISPLAY_BUILDTYPE := $(BLISS_BUILDTYPE)
BLISS_FINGERPRINT := $(BLISS_TYPE_NAME)/$(VERSION)/$(TARGET_PRODUCT_SHORT)/$(shell date +%Y%m%d%H%M)
BLISS_BUILD_TIMESTAMP := $(shell date +%Y%m%d%H%M)
