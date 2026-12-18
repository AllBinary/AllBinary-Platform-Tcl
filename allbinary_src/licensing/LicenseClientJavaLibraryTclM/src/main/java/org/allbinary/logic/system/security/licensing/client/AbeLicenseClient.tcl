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
# package org.allbinary.logic.system.security.licensing.client

if {[info object isa class ::AbeLicenseClient]} {
    oo::define ::AbeLicenseClient superclass ::JObject
} else {
oo::class create ::AbeLicenseClient {
    superclass ::JObject
}
}

oo::define ::AbeLicenseClient {
    method initDefaults_AbeLicenseClient {} {
        my variable logUtil commonStrings MINSERVERS
        set logUtil {}
        set commonStrings {}
        set MINSERVERS 0
    }
    method initFields_AbeLicenseClient {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset MINSERVERS 3
        return
    }
    
    constructor {} {
        my initDefaults_AbeLicenseClient
        next
        my initFields_AbeLicenseClient
    }
    

    method get {abeClientInformation} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] [$commonStrings jget GET]
            set xmlRpcAbeLicenseClient [::XmlRpcAbeLicenseRetrievalClient new $abeClientInformation]
            set abeLicenseInterface [$xmlRpcAbeLicenseClient get {}]
            set licenseId [$abeLicenseInterface getLicenseId]
            set servers [$abeLicenseInterface getServers]
            set isNewLicenseId false
            set isBetterServerList false
            set stringValidationUtil [::StringValidationUtil::getInstance]
            if {[expr {[$stringValidationUtil isEmpty [$abeClientInformation getLicenseId]] && [expr {![$abeClientInformation isSameId $licenseId]}]}]} {
                set isNewLicenseId true
            }
            if {[expr {[expr {[$servers size] >= [my jget MINSERVERS]}] && [$abeClientInformation isLargerOrDifferentServerList $servers]}]} {
                set isBetterServerList true
            }
            if {[expr {$isBetterServerList || $isNewLicenseId}]} {
                set initInfo [[::LicenseInitInfoUtil::getInstance] read]
                $initInfo setLicenseId $licenseId
                $initInfo setServerList $servers
                [::LicenseInitInfoUtil::getInstance] write $initInfo
                $abeClientInformation init
            }
            $logUtil putF [$commonStrings jget END] [self] [$commonStrings jget GET]
            return $abeLicenseInterface
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.client.AbeLicenseClient} ::AbeLicenseClient

namespace eval ::AbeLicenseClient {
}


