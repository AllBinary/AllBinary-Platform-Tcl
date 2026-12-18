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
# package org.allbinary.logic.communication.log

if {[info object isa class ::LogBuffer]} {
    oo::define ::LogBuffer superclass ::JObject
} else {
oo::class create ::LogBuffer {
    superclass ::JObject
}
}

oo::define ::LogBuffer {
    method initDefaults_LogBuffer {} {
        my variable logUtil logEntryVector
        set logUtil {}
        set logEntryVector {}
    }
    method initFields_LogBuffer {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_LogBuffer
        next
        my initFields_LogBuffer
        my jset logEntryVector [::BasicArrayListD new]
    }
    

    method add {log} {
        [my jget logEntryVector] add $log
    }
    

    method logAll {} {
        my variable logEntryVector
        set size [$logEntryVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set log [$logEntryVector get $index]
            [my jget logUtil] putL $log
        }
    }
}
jregisterclass {org.allbinary.logic.communication.log.LogBuffer} ::LogBuffer

namespace eval ::LogBuffer {
}


