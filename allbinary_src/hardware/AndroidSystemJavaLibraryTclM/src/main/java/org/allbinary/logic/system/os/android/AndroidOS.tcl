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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GenericOperatingSystem}

if {[info object isa class ::AndroidOS]} {
    oo::define ::AndroidOS superclass ::GenericOperatingSystem
} else {
oo::class create ::AndroidOS {
    superclass ::GenericOperatingSystem
}
}

oo::define ::AndroidOS {
    method initDefaults_AndroidOS {} {
        my variable stringBuffer DEVICE_ID DEVICE_SOFTWARE_VERSION LINE_1_NUMBER OUYA
        set stringBuffer {}
        set DEVICE_ID {}
        set DEVICE_SOFTWARE_VERSION {}
        set LINE_1_NUMBER {}
        set OUYA {}
    }
    method initFields_AndroidOS {} {
        my jset stringBuffer [::StringMaker new]
        my jset DEVICE_ID "DeviceId"
        my jset DEVICE_SOFTWARE_VERSION "DeviceSoftwareVersion"
        my jset LINE_1_NUMBER "Line1Number"
        my jset OUYA "ouya"
        return
    }
    
    constructor {} {
        my initDefaults_AndroidOS
        next
        my initFields_AndroidOS
        set SDK_VERSION [[::AndroidInfoFactory::getInstance] getVersion]
        if {[expr {$SDK_VERSION > 10}]} {
            my jset scalable true
        }
        set properties [::AndroidSystemProperties::getInstance]
        set commonStrings [::CommonSeps::getInstance]
        [my jget stringBuffer] append [my jget DEVICE_ID]
        [my jget stringBuffer] append [$commonStrings jget EQUALS]
        [my jget stringBuffer] append [$properties getDeviceId]
        [my jget stringBuffer] append [$commonStrings jget SPACE]
        [my jget stringBuffer] append [my jget DEVICE_SOFTWARE_VERSION]
        [my jget stringBuffer] append [$commonStrings jget EQUALS]
        [my jget stringBuffer] append [$properties getDeviceSoftwareVersion]
        [my jget stringBuffer] append [$commonStrings jget SPACE]
        [my jget stringBuffer] append [my jget LINE_1_NUMBER]
        [my jget stringBuffer] append [$commonStrings jget EQUALS]
        [my jget stringBuffer] append [$properties getLine1Number]
        [my jget stringBuffer] append [$commonStrings jget SPACE]
        [my jget stringBuffer] append "NetworkCountryIso"
        [my jget stringBuffer] append [$commonStrings jget EQUALS]
        [my jget stringBuffer] append [$properties getNetworkCountryIso]
        [my jget stringBuffer] append [$commonStrings jget SPACE]
        [my jget stringBuffer] append "NetworkOperator"
        [my jget stringBuffer] append [$commonStrings jget EQUALS]
        [my jget stringBuffer] append [$properties getNetworkOperator]
        [my jget stringBuffer] append [$commonStrings jget SPACE]
        [my jget stringBuffer] append "NetworkOperatorName"
        [my jget stringBuffer] append [$commonStrings jget EQUALS]
        [my jget stringBuffer] append [$properties getNetworkOperatorName]
        [my jget stringBuffer] append [$commonStrings jget SPACE]
        [my jget stringBuffer] append "NetworkType"
        [my jget stringBuffer] append [$commonStrings jget EQUALS]
        [my jget stringBuffer] appendint [$properties getNetworkType]
        [my jget stringBuffer] append [$commonStrings jget SPACE]
        [my jget stringBuffer] append "PhoneType"
        [my jget stringBuffer] append [$commonStrings jget EQUALS]
        [my jget stringBuffer] appendint [$properties getPhoneType]
        [my jget stringBuffer] append [$commonStrings jget SPACE]
        [my jget stringBuffer] append "SimCountryIso"
        [my jget stringBuffer] append [$commonStrings jget EQUALS]
        [my jget stringBuffer] append [$properties getSimCountryIso]
        [my jget stringBuffer] append [$commonStrings jget SPACE]
        [my jget stringBuffer] append "SimOperator"
        [my jget stringBuffer] append [$commonStrings jget EQUALS]
        [my jget stringBuffer] append [$properties getSimOperator]
        [my jget stringBuffer] append [$commonStrings jget SPACE]
        [my jget stringBuffer] append "SimOperatorName"
        [my jget stringBuffer] append [$commonStrings jget EQUALS]
        [my jget stringBuffer] append [$properties getSimOperatorName]
        [my jget stringBuffer] append [$commonStrings jget SPACE]
        [my jget stringBuffer] append "SimSerialNumber"
        [my jget stringBuffer] append [$commonStrings jget EQUALS]
        [my jget stringBuffer] append [$properties getSimSerialNumber]
        [my jget stringBuffer] append [$commonStrings jget SPACE]
        [my jget stringBuffer] append "SubscriberId"
        [my jget stringBuffer] append [$commonStrings jget EQUALS]
        [my jget stringBuffer] append [$properties getSubscriberId]
        [my jget stringBuffer] append [$commonStrings jget SPACE]
        [my jget stringBuffer] append "VoiceMailAlphaTag"
        [my jget stringBuffer] append [$commonStrings jget EQUALS]
        [my jget stringBuffer] append [$properties getVoiceMailAlphaTag]
        [my jget stringBuffer] append [$commonStrings jget SPACE]
        [my jget stringBuffer] append "VoiceMailNumber"
        [my jget stringBuffer] append [$commonStrings jget EQUALS]
        [my jget stringBuffer] append [$properties getVoiceMailNumber]
        [my jget stringBuffer] append [$commonStrings jget SPACE]
    }
    

    method isOverScan {} {
        set properties [::AndroidSystemProperties::getInstance]
        if {[expr {[jstringfind [[$properties getDevice] toLowerCase] [my jget OUYA] first] >= 0}]} {
            return true
        }
        return false
    }
    

    method getOverScanXPercent {} {
        return 90
    }
    

    method getOverScanYPercent {} {
        return 90
    }
    

    method toString {} {
        set osBuffer [::StringMaker new]
        $osBuffer append [my [jsupermethod [self class] toString]]
        $osBuffer append [[::CommonSeps::getInstance] jget SPACE]
        $osBuffer append "Other System Info: \n"
        $osBuffer append [jstr [my jget stringBuffer]]
        return [jstr $osBuffer]
    }
}
jregisterclass {org.allbinary.logic.system.os.android.AndroidOS} ::AndroidOS

namespace eval ::AndroidOS {
}


