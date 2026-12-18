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
# package org.allbinary.logic.system.security.licensing

if {[info object isa class ::AbeLicenseInterfaceFactory]} {
    oo::define ::AbeLicenseInterfaceFactory superclass ::JObject
} else {
oo::class create ::AbeLicenseInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::AbeLicenseInterfaceFactory {
    method initDefaults_AbeLicenseInterfaceFactory {} {
        my variable logUtil commonStrings time check checkPeriod abeLicenseInterface
        set logUtil {}
        set commonStrings {}
        set time 0
        set check false
        set checkPeriod 0
        set abeLicenseInterface {}
    }
    method initFields_AbeLicenseInterfaceFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset time 0
        my jset check false
        my jset checkPeriod 36000000
        my jset abeLicenseInterface {}
        return
    }
    
    
    constructor {} {
        my initDefaults_AbeLicenseInterfaceFactory
        next
        my initFields_AbeLicenseInterfaceFactory
    }
    

    method getLicenseInstance {abeClientInformation} {
        if {[my isTimeToGetKey]} {
            return [my get $abeClientInformation]
        } else {
            return [my jget abeLicenseInterface]
        }
    }
    

    method get {abeClientInformation} {
        my variable logUtil commonStrings abeLicenseInterface
        try {
            $logUtil putF "Getting Keys" [self] [$commonStrings jget GET]
            my jset abeLicenseInterface [::AbeNoLicense::getInstance]
            set licenseClient [::AbeLicenseClient new]
            my jset abeLicenseInterface [$licenseClient get $abeClientInformation]
            if {[expr {$abeLicenseInterface ne {}}]} {
                $logUtil putF [string cat "Default Key: " [$abeLicenseInterface getKey [[::AbeClientInformationData::getInstance] jget KEY]]] [self] [$commonStrings jget GET]
            }
            return $abeLicenseInterface
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put "Licensing IO Error" [self] [$commonStrings jget GET] $e
            ::error [::LicensingException new "License Server Connection Error"]
        }
    }
    

    method isTimeToGetKey {} {
        my variable time abeLicenseInterface
        set calendar [::Calendar::getInstance]
        set currentTime [$calendar getTimeInMillis]
        if {[expr {[expr {[expr {[expr {[expr {$abeLicenseInterface eq {}}] || [expr {$abeLicenseInterface eq [::AbeNoLicense::getInstance]}]}] || [expr {![$abeLicenseInterface hasKey]}]}] || [my isCheck]}] || [expr {[jlong [expr {$currentTime - [my jget checkPeriod]}]] > $time}]}]} {
            my jset abeLicenseInterface {}
            my jset time $currentTime
            return true
        } else {
            return false
        }
    }
    

    method setCheck {check} {
        my jset check $check
    }
    

    method isCheck {} {
        return [my jget check]
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory} ::AbeLicenseInterfaceFactory

namespace eval ::AbeLicenseInterfaceFactory {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::AbeLicenseInterfaceFactory new]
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
        return [::AbeLicenseInterfaceFactory::staticGet_SINGLETON]
    }
}


