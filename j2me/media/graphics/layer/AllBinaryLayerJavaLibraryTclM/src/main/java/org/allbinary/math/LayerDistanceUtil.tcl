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
# package org.allbinary.math

if {[info object isa class ::LayerDistanceUtil]} {
    oo::define ::LayerDistanceUtil superclass ::JObject
} else {
oo::class create ::LayerDistanceUtil {
    superclass ::JObject
}
}

oo::define ::LayerDistanceUtil {
    method initDefaults_LayerDistanceUtil {} {
        my variable mathUtil
        set mathUtil {}
    }
    method initFields_LayerDistanceUtil {} {
        my jset mathUtil [::MathUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_LayerDistanceUtil
        next
        my initFields_LayerDistanceUtil
    }
    
    

    method getDistance {layerInterface layerInterface2} {
        set dx [jint [expr {[jint [expr {[$layerInterface getXP] + [$layerInterface getHalfWidth]}]] - [jint [expr {[$layerInterface2 getXP] + [$layerInterface2 getHalfWidth]}]]}]]
        set dy [jint [expr {[jint [expr {[$layerInterface getYP] + [$layerInterface getHalfHeight]}]] - [jint [expr {[$layerInterface2 getYP] + [$layerInterface2 getHalfHeight]}]]}]]
        return [[my jget mathUtil] sqrt [jint [expr {[jint [expr {$dx * $dx}]] + [jint [expr {$dy * $dy}]]}]]]
    }
    

    method getDistance3D {layerInterface layerInterface2} {
        set dx [jint [expr {[jint [expr {[$layerInterface getXP] + [$layerInterface getHalfWidth]}]] - [jint [expr {[$layerInterface2 getXP] + [$layerInterface2 getHalfWidth]}]]}]]
        set dy [jint [expr {[jint [expr {[$layerInterface getYP] + [$layerInterface getHalfHeight]}]] - [jint [expr {[$layerInterface2 getYP] + [$layerInterface2 getHalfHeight]}]]}]]
        set dz [jint [expr {[jint [expr {[$layerInterface getZP] + [$layerInterface getHalfDepth]}]] - [jint [expr {[$layerInterface2 getZP] + [$layerInterface2 getHalfDepth]}]]}]]
        return [[my jget mathUtil] sqrt [jint [expr {[jint [expr {[jint [expr {$dx * $dx}]] + [jint [expr {$dy * $dy}]]}]] + [jint [expr {$dz * $dz}]]}]]]
    }
    

    method getDistanceAt {layerInterface point} {
        set dx [jint [expr {[$layerInterface getXP] - [$point getX]}]]
        set dy [jint [expr {[$layerInterface getYP] - [$point getY]}]]
        return [[my jget mathUtil] sqrt [jint [expr {[jint [expr {$dx * $dx}]] + [jint [expr {$dy * $dy}]]}]]]
    }
}
jregisterclass {org.allbinary.math.LayerDistanceUtil} ::LayerDistanceUtil

namespace eval ::LayerDistanceUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LayerDistanceUtil new]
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
        return [::LayerDistanceUtil::staticGet_instance]
    }
}


