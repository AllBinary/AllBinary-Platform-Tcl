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
# package org.allbinary.input.automation.module.generic

if {[info object isa class ::CaptureWorkerUtil]} {
    oo::define ::CaptureWorkerUtil superclass ::JObject
} else {
oo::class create ::CaptureWorkerUtil {
    superclass ::JObject
}
}

oo::define ::CaptureWorkerUtil {
    method initDefaults_CaptureWorkerUtil {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_CaptureWorkerUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_CaptureWorkerUtil
        next
        my initFields_CaptureWorkerUtil
    }
    
}
jregisterclass {org.allbinary.input.automation.module.generic.CaptureWorkerUtil} ::CaptureWorkerUtil

namespace eval ::CaptureWorkerUtil {
    proc processProfileActionConditions {vector frame} {
        set logUtil [::LogUtil::getInstance]
        set commonStrings [::CommonStrings::getInstance]
        $logUtil putF [$commonStrings jget START] "CaptureWorkerUtil" "processProfileActionConditions"
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set profileActionConditionInterface [$vector get $index]
            if {[$profileActionConditionInterface shouldProcess $frame]} {
                $profileActionConditionInterface process $frame
            } else {
            }
        }
    }
}


