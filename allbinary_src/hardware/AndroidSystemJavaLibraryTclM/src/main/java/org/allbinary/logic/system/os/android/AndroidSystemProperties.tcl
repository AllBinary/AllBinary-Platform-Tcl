#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.android

if {[info object isa class ::AndroidSystemProperties]} {
    oo::define ::AndroidSystemProperties superclass ::JObject
} else {
oo::class create ::AndroidSystemProperties {
    superclass ::JObject
}
}

oo::define ::AndroidSystemProperties {
    method initDefaults_AndroidSystemProperties {} {
        my variable commonStrings
        set commonStrings {}
    }
    method initFields_AndroidSystemProperties {} {
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    
    constructor {context} {
        my initDefaults_AndroidSystemProperties
        next
        my initFields_AndroidSystemProperties
    }
    

    method getDeviceId {} {
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
    

    method getDeviceSoftwareVersion {} {
        return [[my jget commonStrings] jget DISABLE]
    }
    

    method getLine1Number {} {
        return [[my jget commonStrings] jget DISABLE]
    }
    

    method getNetworkCountryIso {} {
        return [[my jget commonStrings] jget DISABLE]
    }
    

    method getNetworkOperator {} {
        return [[my jget commonStrings] jget DISABLE]
    }
    

    method getNetworkOperatorName {} {
        return [[my jget commonStrings] jget DISABLE]
    }
    

    method getSimCountryIso {} {
        return [[my jget commonStrings] jget DISABLE]
    }
    

    method getSimOperator {} {
        return [[my jget commonStrings] jget DISABLE]
    }
    

    method getSimOperatorName {} {
        return [[my jget commonStrings] jget DISABLE]
    }
    

    method getSimSerialNumber {} {
        return [[my jget commonStrings] jget DISABLE]
    }
    

    method getSubscriberId {} {
        return [[my jget commonStrings] jget DISABLE]
    }
    

    method getVoiceMailAlphaTag {} {
        return [[my jget commonStrings] jget DISABLE]
    }
    

    method getVoiceMailNumber {} {
        return [[my jget commonStrings] jget DISABLE]
    }
    

    method getNetworkType {} {
        return [expr {-1}]
    }
    

    method getPhoneType {} {
        return [expr {-1}]
    }
    

    method getBoard {} {
        return [::Build::staticGet_BOARD]
    }
    

    method getBrand {} {
        return [::Build::staticGet_BRAND]
    }
    

    method getDevice {} {
        return [::Build::staticGet_DEVICE]
    }
    

    method getFingerprint {} {
        return [::Build::staticGet_FINGERPRINT]
    }
    

    method getHost {} {
        return [::Build::staticGet_HOST]
    }
    

    method getId {} {
        return [::Build::staticGet_ID]
    }
    

    method getModel {} {
        return [::Build::staticGet_MODEL]
    }
    

    method getProduct {} {
        return [::Build::staticGet_PRODUCT]
    }
    

    method getTags {} {
        return [::Build::staticGet_TAGS]
    }
    

    method getTime {} {
        return [::Build::staticGet_TIME]
    }
    

    method getType {} {
        return [::Build::staticGet_TYPE]
    }
    

    method getUser {} {
        return [::Build::staticGet_USER]
    }
}
jregisterclass {org.allbinary.logic.system.os.android.AndroidSystemProperties} ::AndroidSystemProperties

namespace eval ::AndroidSystemProperties {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::AndroidSystemProperties new [[::ResourceUtil::getInstance] getContext]]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::AndroidSystemProperties::staticGet_SINGLETON]
    }
}


