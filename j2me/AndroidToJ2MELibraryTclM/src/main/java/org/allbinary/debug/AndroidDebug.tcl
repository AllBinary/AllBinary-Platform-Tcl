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
# package org.allbinary.debug

if {[info object isa class ::AndroidDebug]} {
    oo::define ::AndroidDebug superclass ::JObject
} else {
oo::class create ::AndroidDebug {
    superclass ::JObject
}
}

oo::define ::AndroidDebug {
    method initDefaults_AndroidDebug {} {
        my variable startTime running bufferSize
        set startTime 0
        set running false
        set bufferSize 0
    }
    method initFields_AndroidDebug {} {
        my jset startTime [::Long::staticGet_MAX_VALUE]
        my jset running false
        my jset bufferSize [jint [expr {[jint [expr {32 * 1024}]] * 1024}]]
        return
    }

    constructor {} {
        my initDefaults_AndroidDebug
        next
        my initFields_AndroidDebug
    }
    

    method start {} {
        my setStartTime [clock milliseconds]
        ::Debug::startMethodTracing "trace" [my jget bufferSize]
        my setRunning true
    }
    

    method stop {} {
        my jset startTime [::Long::staticGet_MAX_VALUE]
        ::Debug::stopMethodTracing
        my setRunning false
    }
    

    method getMaxTime {} {
        return 120000
    }
    

    method setStartTime {startTime} {
        my jset startTime $startTime
    }
    

    method getStartTime {} {
        return [my jget startTime]
    }
    

    method setRunning {running} {
        my jset running $running
    }
    

    method isRunning {} {
        return [my jget running]
    }
}
jregisterclass {org.allbinary.debug.AndroidDebug} ::AndroidDebug {::DebugInterface}

namespace eval ::AndroidDebug {
}


