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
# package org.allbinary.time

if {[info object isa class ::TimeDelayHelper]} {
    oo::define ::TimeDelayHelper superclass ::JObject
} else {
oo::class create ::TimeDelayHelper {
    superclass ::JObject
}
}

oo::define ::TimeDelayHelper {
    method initDefaults_TimeDelayHelper {} {
        my variable startTime elapsedTimeAtPause delay
        set startTime 0
        set elapsedTimeAtPause 0
        set delay 0
    }
    method initFields_TimeDelayHelper {} {
        my jset startTime [expr {-1}]
        my jset elapsedTimeAtPause [::Long::staticGet_MIN_VALUE]
        
        return
    }
    
    constructor {delay} {
        my initDefaults_TimeDelayHelper
        next
        my initFields_TimeDelayHelper
        my jset delay $delay
        my setStartTimeTNT
    }
    

    method isTimeTNT {} {
        my variable startTime
        set currentTime [clock milliseconds]
        if {[expr {[jlong [expr {$currentTime - $startTime}]] > [my jget delay]}]} {
            my jset startTime $currentTime
            return true
        }
        return false
    }
    

    method isTimeSinceTNT {delay} {
        my variable startTime
        set currentTime [clock milliseconds]
        if {[expr {[jlong [expr {$currentTime - $startTime}]] > $delay}]} {
            my jset startTime $currentTime
            return true
        }
        return false
    }
    

    method isTime {currentTime} {
        my variable startTime
        if {[expr {[jlong [expr {$currentTime - $startTime}]] > [my jget delay]}]} {
            my jset startTime $currentTime
            return true
        }
        return false
    }
    

    method isTimeWithoutReset {currentTime} {
        if {[expr {[jlong [expr {$currentTime - [my jget startTime]}]] > [my jget delay]}]} {
            return true
        }
        return false
    }
    

    method isTimeSince {delay currentTime} {
        my variable startTime
        if {[expr {[jlong [expr {$currentTime - $startTime}]] > [my jget delay]}]} {
            my jset startTime $currentTime
            return true
        }
        return false
    }
    

    method getElapsedTNT {} {
        return [jlong [expr {[clock milliseconds] - [my jget startTime]}]]
    }
    

    method getElapsed {currentTime} {
        return [jlong [expr {$currentTime - [my jget startTime]}]]
    }
    

    method isElapsed {currentTime time} {
        if {[expr {[my getElapsed $currentTime] > $time}]} {
            return true
        } else {
            return false
        }
    }
    

    method isElapsedTNT {time} {
        if {[expr {[my getElapsedTNT] > $time}]} {
            return true
        } else {
            return false
        }
    }
    

    method setStartTime {startTime} {
        my jset startTime $startTime
    }
    

    method getStartTime {} {
        return [my jget startTime]
    }
    

    method setStartTimeTNT {} {
        my jset startTime [clock milliseconds]
    }
    

    method pause {} {
        my jset elapsedTimeAtPause [my getElapsedTNT]
        my jset startTime [::Long::staticGet_MAX_VALUE]
    }
    

    method resume {} {
        my variable elapsedTimeAtPause
        if {[expr {$elapsedTimeAtPause != [::Long::staticGet_MIN_VALUE]}]} {
            my jset startTime [jlong [expr {[clock milliseconds] + $elapsedTimeAtPause}]]
            my jset elapsedTimeAtPause [::Long::staticGet_MIN_VALUE]
            my setStartTimeTNT
            return true
        }
        return false
    }
    

    method toStringAt {currentTime} {
        set elapsed [my getElapsed $currentTime]
        if {[expr {$elapsed > 0}]} {
            set commonLabels [::CommonLabels::getInstance]
            set elapsedAsString [jstr $elapsed]
            return [jstr [[[[[[[::StringMaker new] append [$commonLabels jget START]] appendlong [my jget startTime]] append [$commonLabels jget CURRENT]] appendlong $currentTime] append [$commonLabels jget ELAPSED]] append $elapsedAsString]]
        } else {
            return [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
    }
    

    method toString {} {
        set currentTime [clock milliseconds]
        set elapsed [my getElapsed $currentTime]
        if {[expr {$elapsed > 0}]} {
            set commonLabels [::CommonLabels::getInstance]
            set elapsedAsString [jstr $elapsed]
            return [jstr [[[[[[[::StringMaker new] append [$commonLabels jget START]] appendlong [my jget startTime]] append [$commonLabels jget CURRENT]] appendlong $currentTime] append [$commonLabels jget ELAPSED]] append $elapsedAsString]]
        } else {
            return [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
    }
}
jregisterclass {org.allbinary.time.TimeDelayHelper} ::TimeDelayHelper

namespace eval ::TimeDelayHelper {
}


