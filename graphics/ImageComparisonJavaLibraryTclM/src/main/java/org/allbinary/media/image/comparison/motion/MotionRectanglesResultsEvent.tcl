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
# package org.allbinary.media.image.comparison.motion
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::MotionRectanglesResultsEvent]} {
    oo::define ::MotionRectanglesResultsEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::MotionRectanglesResultsEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::MotionRectanglesResultsEvent {
    method initDefaults_MotionRectanglesResultsEvent {} {
        my variable frame motionRectangles
        set frame {}
        set motionRectangles {}
    }
    method initFields_MotionRectanglesResultsEvent {} {
        
        
        return
    }
    
    constructor {anyType frame motionRectangles} {
        my initDefaults_MotionRectanglesResultsEvent
        next $anyType
        my jset frame $frame
        my setMotionRectangles $motionRectangles
    }
    

    method getMotionRectangles {} {
        return [my jget motionRectangles]
    }
    

    method setMotionRectangles {motionRectangles} {
        my jset motionRectangles $motionRectangles
    }
    

    method getFrame {} {
        return [my jget frame]
    }
}
jregisterclass {org.allbinary.media.image.comparison.motion.MotionRectanglesResultsEvent} ::MotionRectanglesResultsEvent

namespace eval ::MotionRectanglesResultsEvent {
}


