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
# package org.allbinary.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AndroidGameStatistics}

if {[info object isa class ::ProfilingRefreshHelper]} {
    oo::define ::ProfilingRefreshHelper superclass ::AndroidGameStatistics
} else {
oo::class create ::ProfilingRefreshHelper {
    superclass ::AndroidGameStatistics
}
}

oo::define ::ProfilingRefreshHelper {
    method initDefaults_ProfilingRefreshHelper {} {
        my variable firstTime bestFrameProcessingTime worstFrameProcessingTime frameProcessingTimeElapsed
        set firstTime false
        set bestFrameProcessingTime 0
        set worstFrameProcessingTime 0
        set frameProcessingTimeElapsed 0
    }
    method initFields_ProfilingRefreshHelper {} {
        my jset firstTime true
        
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_ProfilingRefreshHelper
        next
        my initFields_ProfilingRefreshHelper
    }
    

    method initView {view} {
        my [jsupermethod [self class] initView] $view
        my jset frameProcessingTimeElapsed [[my getTimeDelayHelper] getStartTime]
        my jset bestFrameProcessingTime [::Integer::staticGet_MAX_VALUE]
        my jset worstFrameProcessingTime 0
    }
    

    method nextFrame {} {
        my variable firstTime bestFrameProcessingTime worstFrameProcessingTime frameProcessingTimeElapsed
        my jset frameProcessingTimeElapsed [jlong [expr {[clock milliseconds] - $frameProcessingTimeElapsed}]]
        if {[expr {$firstTime != true}]} {
            if {[expr {$frameProcessingTimeElapsed > $worstFrameProcessingTime}]} {
                my jset worstFrameProcessingTime [jint $frameProcessingTimeElapsed]
            }
            if {[expr {$frameProcessingTimeElapsed < $bestFrameProcessingTime}]} {
                my jset bestFrameProcessingTime [jint $frameProcessingTimeElapsed]
            }
        } else {
            my jset firstTime false
        }
        my [jsupermethod [self class] nextFrame]
    }
    

    method toString {} {
        return [jstr [[[[[[::StringMaker new] append [my [jsupermethod [self class] toString]]] append " Worst: "] appendint [my jget worstFrameProcessingTime]] append " Best: "] appendint [my jget bestFrameProcessingTime]]]
    }
}
jregisterclass {org.allbinary.canvas.ProfilingRefreshHelper} ::ProfilingRefreshHelper

namespace eval ::ProfilingRefreshHelper {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ProfilingRefreshHelper new]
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
        return [::ProfilingRefreshHelper::staticGet_instance]
    }
}


