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
# package org.allbinary.bundle.logic.preloader

if {[info object isa class ::AllBinaryPreloaderActivator]} {
    oo::define ::AllBinaryPreloaderActivator superclass ::JObject
} else {
oo::class create ::AllBinaryPreloaderActivator {
    superclass ::JObject
}
}

oo::define ::AllBinaryPreloaderActivator {
    method initDefaults_AllBinaryPreloaderActivator {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_AllBinaryPreloaderActivator {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_AllBinaryPreloaderActivator
        next
        my initFields_AllBinaryPreloaderActivator
    }
    
    

    method start {context} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] "start"
            ::AllBinaryPreloaderActivator::staticSet_context $context
            my registerAsService
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] "start" $e
            ::error $e
        }
    }
    

    method registerAsService {} {
        set properties [[::StdUtil::getInstance] createHashtable]
        set serviceRegistration [[::AllBinaryPreloaderActivator::staticGet_context] registerService [::AllBinaryPreloaderActivator::staticGet_CRYPT_REGISTRY_NAME] [::CryptServiceFactory new] $properties]
        set serviceReference [$serviceRegistration getReference]
        set serviceReference [[::AllBinaryPreloaderActivator::staticGet_context] getServiceReference [::AllBinaryPreloaderActivator::staticGet_CRYPT_REGISTRY_NAME]]
        if {[expr {$serviceReference eq {}}]} {
            ::error [jexception Exception "No Such Service Reference"]
        }
    }
    

    method stop {context} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "stop"
    }
}
jregisterclass {org.allbinary.bundle.logic.preloader.AllBinaryPreloaderActivator} ::AllBinaryPreloaderActivator {::BundleActivator}

namespace eval ::AllBinaryPreloaderActivator {
    variable contextValue {}
    variable contextSet 0
    proc staticGet_context {} {
        variable contextValue
        variable contextSet
        if {!$contextSet} {
            set contextSet 1
            set contextValue {}
        }
        return $contextValue
    }
    proc staticSet_context {value} {
        variable contextValue
        variable contextSet
        set contextSet 1
        set contextValue $value
    }
    variable CRYPT_REGISTRY_NAMEValue {}
    variable CRYPT_REGISTRY_NAMESet 0
    proc staticGet_CRYPT_REGISTRY_NAME {} {
        variable CRYPT_REGISTRY_NAMEValue
        variable CRYPT_REGISTRY_NAMESet
        if {!$CRYPT_REGISTRY_NAMESet} {
            set CRYPT_REGISTRY_NAMESet 1
            set CRYPT_REGISTRY_NAMEValue "bundle.abcs.logic.system.loader.CryptService"
        }
        return $CRYPT_REGISTRY_NAMEValue
    }
    proc staticSet_CRYPT_REGISTRY_NAME {value} {
        variable CRYPT_REGISTRY_NAMEValue
        variable CRYPT_REGISTRY_NAMESet
        set CRYPT_REGISTRY_NAMESet 1
        set CRYPT_REGISTRY_NAMEValue $value
    }
    proc getBundleContext {} {
        return [::AllBinaryPreloaderActivator::staticGet_context]
    }
}


