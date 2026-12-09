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
        my jset timeDelta 0
        my jset startTime 0
        my jset lastStartTime 0
    }
    method initFields_GameTickTimeDelayHelper {} {
        
        
        
        return
    }
    
    constructor {startTime} {
        my initDefaults_GameTickTimeDelayHelper
        next
        my initFields_GameTickTimeDelayHelper
        my jset startTime $startTime
        my jset lastStartTime 0
    }
    

    method setStartTime {} {
        my jset startTime [clock milliseconds]
        return [my jget startTime]
    }
    

    method loop {} {
        if {[expr {[my jget lastStartTime] == [::Long::staticGet_MIN_VALUE]}]} {
            my jset timeDelta 0
        } else {
            my jset timeDelta [jlong [expr {[clock milliseconds] - [my jget lastStartTime]}]]
        }
    }
    

    method getTimeFromStart {} {
        return [jlong [expr {[my jget startTime] - [my jget lastStartTime]}]]
    }
}
jregisterclass {org.allbinary.time.GameTickTimeDelayHelper} ::GameTickTimeDelayHelper

namespace eval ::GameTickTimeDelayHelper {
}


