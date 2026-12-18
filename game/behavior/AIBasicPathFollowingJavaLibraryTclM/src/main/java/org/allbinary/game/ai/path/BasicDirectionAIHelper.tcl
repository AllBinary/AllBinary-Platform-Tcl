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
# package org.allbinary.game.ai.path

if {[info object isa class ::BasicDirectionAIHelper]} {
    oo::define ::BasicDirectionAIHelper superclass ::JObject
} else {
oo::class create ::BasicDirectionAIHelper {
    superclass ::JObject
}
}

oo::define ::BasicDirectionAIHelper {
    method initDefaults_BasicDirectionAIHelper {} {
        my variable name angleInfo
        set name {}
        set angleInfo {}
    }
    method initFields_BasicDirectionAIHelper {} {
        
        
        return
    }
    
    constructor {name angleInfo} {
        my initDefaults_BasicDirectionAIHelper
        next
        my jset name $name
        my jset angleInfo $angleInfo
    }
    

    method turnAI {frame} {
        my variable angleInfo
        set keyDirection [expr {-1}]
        set directionAngle [[$angleInfo getAngleIncrementInfo] getFrameAngle $frame]
        set angle [$angleInfo getAngle]
        set degrees [expr {abs([jint [expr {$directionAngle - [jint $angle]}]])}]
        if {[expr {$degrees < 180}]} {
            if {[expr {[jint $angle] > $directionAngle}]} {
                set keyDirection [::Canvas::staticGet_LEFT]
            } elseif {[expr {[jint $angle] < $directionAngle}]} {
                set keyDirection [::Canvas::staticGet_RIGHT]
            }
        } else {
            if {[expr {[jint $angle] > $directionAngle}]} {
                set keyDirection [::Canvas::staticGet_RIGHT]
            } elseif {[expr {[jint $angle] < $directionAngle}]} {
                set keyDirection [::Canvas::staticGet_LEFT]
            }
        }
        return $keyDirection
    }
    

    method getAIKeyPressed {frame} {
        my variable angleInfo
        set angle [jshort [[$angleInfo getAngleIncrementInfo] getFrameAngle [junbox $frame intValue]]]
        if {[expr {[$angleInfo getAngle] != $angle}]} {
            return [my turnAI [junbox $frame intValue]]
        } else {
            return [::Canvas::staticGet_UP]
        }
    }
    

    method getAIKeyPressedFromDirection {geographicMapDirectionData} {
        set keyDirection [expr {-1}]
        set angleIncrementInfo [[my jget angleInfo] getAngleIncrementInfo]
        set directionFactory [::DirectionFactory::getInstance]
        if {[expr {$geographicMapDirectionData eq [$directionFactory jget DOWN]}]} {
            set keyDirection [my getAIKeyPressed [$angleIncrementInfo jget DOWN_FRAME]]
        } elseif {[expr {$geographicMapDirectionData eq [$directionFactory jget UP]}]} {
            set keyDirection [my getAIKeyPressed [$angleIncrementInfo jget UP_FRAME]]
        } elseif {[expr {$geographicMapDirectionData eq [$directionFactory jget LEFT]}]} {
            set keyDirection [my getAIKeyPressed [$angleIncrementInfo jget LEFT_FRAME]]
        } elseif {[expr {$geographicMapDirectionData eq [$directionFactory jget RIGHT]}]} {
            set keyDirection [my getAIKeyPressed [$angleIncrementInfo jget RIGHT_FRAME]]
        }
        return $keyDirection
    }
    

    method getAngleInfoP {} {
        return [my jget angleInfo]
    }
    

    method getName {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.game.ai.path.BasicDirectionAIHelper} ::BasicDirectionAIHelper

namespace eval ::BasicDirectionAIHelper {
}


