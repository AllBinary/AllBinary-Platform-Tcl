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
# package org.allbinary.animation
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::VectorBaseRotationAnimation}

if {[info object isa class ::VectorRotationAnimation]} {
    oo::define ::VectorRotationAnimation superclass ::VectorBaseRotationAnimation
} else {
oo::class create ::VectorRotationAnimation {
    superclass ::VectorBaseRotationAnimation
}
}

oo::define ::VectorRotationAnimation {
    method initDefaults_VectorRotationAnimation {} {
    }
    method initFields_VectorRotationAnimation {} {
        return
    }
    
    constructor {currentPoints basicColor animationBehavior} {
        my initDefaults_VectorRotationAnimation
        next [::AngleInfo::getInstance [jshort [jdiv [jint [[::AngleFactory::getInstance] jget TOTAL_ANGLE]] [$currentPoints length]]]] $currentPoints $basicColor $animationBehavior
        my initFields_VectorRotationAnimation
        [my jget angleInfo] adjustAngle [my getFrame]
    }
    

    method setFrameByDirection {direction} {
        set angle [[my jget directionUtil] getFrameAngle $direction]
        my adjustFrameToAngle $angle
    }
    

    method setFrameToAngle {angle} {
        my adjustFrameToAngle $angle
    }
    

    method setFrame {index} {
        my [jsupermethod [self class] setFrame] $index
        [my jget angleInfo] adjustAngle [my getFrame]
    }
    

    method adjustFrame {newAngle} {
        my setFrame [[my jget frameUtil] getFrameForAngle $newAngle [jint [[[my jget angleInfo] getAngleIncrementInfo] getAngleIncrement]]]
    }
    

    method adjustFrameToAngle {newAngle} {
        my adjustFrame [$newAngle getValue]
    }
}
jregisterclass {org.allbinary.animation.VectorRotationAnimation} ::VectorRotationAnimation

namespace eval ::VectorRotationAnimation {
}


