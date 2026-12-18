# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.time

if {[info object isa class ::GameTickTimeDelayHelper]} {
    oo::define ::GameTickTimeDelayHelper superclass ::JObject
} else {
oo::class create ::GameTickTimeDelayHelper {
    superclass ::JObject
}
}

oo::define ::GameTickTimeDelayHelper {
    method initDefaults_GameTickTimeDelayHelper {} {
        my variable timeDelta startTime lastStartTime
        set timeDelta 0
        set startTime 0
        set lastStartTime 0
    }
    method initFields_GameTickTimeDelayHelper {} {
        
        
        
        return
    }
    
    constructor {startTime} {
        my initDefaults_GameTickTimeDelayHelper
        next
        my jset startTime $startTime
        my jset lastStartTime 0
    }
    

    method setStartTime {} {
        my variable startTime
        my jset startTime [clock milliseconds]
        return $startTime
    }
    

    method loop {} {
        my variable timeDelta lastStartTime
        if {[expr {$lastStartTime == [::Long::staticGet_MIN_VALUE]}]} {
            my jset timeDelta 0
        } else {
            my jset timeDelta [jlong [expr {[clock milliseconds] - $lastStartTime}]]
        }
    }
    

    method getTimeFromStart {} {
        return [jlong [expr {[my jget startTime] - [my jget lastStartTime]}]]
    }
}
jregisterclass {org.allbinary.time.GameTickTimeDelayHelper} ::GameTickTimeDelayHelper

namespace eval ::GameTickTimeDelayHelper {
}


