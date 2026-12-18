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
# package org.allbinary.logic.system.security

if {[info object isa class ::AbKeys]} {
    oo::define ::AbKeys superclass ::JObject
} else {
oo::class create ::AbKeys {
    superclass ::JObject
}
}

oo::define ::AbKeys {
    method initDefaults_AbKeys {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_AbKeys {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_AbKeys
        next
        my initFields_AbKeys
    }
    

    method getKey {abeClientInformation keyName} {
        my variable logUtil
        try {
            $logUtil putF [string cat "Getting Key: " $keyName] [self] "getKey"
            if {[expr {[expr {[expr {[expr {[jcompareto $keyName "DirectX 8"] == 0}] || [expr {[jcompareto $keyName "DirectX"] == 0}]}] || [expr {[jcompareto $keyName "Low Level"] == 0}]}] || [expr {[jcompareto $keyName "System Drivers"] == 0}]}]} {
                return "Temp For Input Library"
            }
            return [[[::AbeLicenseInterfaceFactory::getInstance] getLicenseInstance $abeClientInformation] getKey $keyName]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.logic.system.security.AbKeys} ::AbKeys

namespace eval ::AbKeys {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AbKeys new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::AbKeys::staticGet_instance]
    }
}


