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
# package org.allbinary.bundle.logic.system.loader

if {[info object isa class ::CryptService]} {
    oo::define ::CryptService superclass ::JObject
} else {
oo::class create ::CryptService {
    superclass ::JObject
}
}

oo::define ::CryptService {
    method initDefaults_CryptService {} {
        my variable logUtil commonStrings abCryptUtil
        set logUtil {}
        set commonStrings {}
        set abCryptUtil {}
    }
    method initFields_CryptService {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset abCryptUtil [::AbCryptUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_CryptService
        next
        my initFields_CryptService
        [::Globals::getInstance] init [::ClassLoader::getSystemClassLoader] "./"
        [my jget logUtil] putF [string cat "Set Globals: " [::URLGLOBALS::getWebappPath]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
    }
    

    method getDecryptedInputStream {abeClientInformation name inputStream} {
        try {
            set key [[::AbKeys::getInstance] getKey $abeClientInformation $name]
            set decrypted [[my jget abCryptUtil] decrypt $inputStream $key]
            return [::ByteArrayInputStream new $decrypted]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            my showLicenseDialog $abeClientInformation $e
        }
        return {}
    }
    

    method showLicenseDialog {abeClientInformation e} {
        my variable logUtil commonStrings
        try {
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget INIT] $e
            set basicTextJDialog [::BasicTextJDialog new [$e getMessage]]
            try {
                set abeLicenseInterface [[::AbeLicenseInterfaceFactory::getInstance] getLicenseInstance $abeClientInformation]
                if {[expr {$abeLicenseInterface ne [::AbeNoLicense::getInstance]}]} {
                    if {[$abeLicenseInterface isValid]} {
                        $basicTextJDialog setText "Subscription Invalid"
                    }
                }
            } on error {e2 jcatchOptions} {
            set e2 [jcaughtThrowable $e2 $jcatchOptions]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget INIT] $e2
            }
            $basicTextJDialog addCloseListener [::ExitCloseListener new]
            $basicTextJDialog setVisible true
        } on error {e3 jcatchOptions} {
            set e3 [jcaughtThrowable $e3 $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget INIT] $e3
        }
    }
}
jregisterclass {org.allbinary.bundle.logic.system.loader.CryptService} ::CryptService

namespace eval ::CryptService {
}


