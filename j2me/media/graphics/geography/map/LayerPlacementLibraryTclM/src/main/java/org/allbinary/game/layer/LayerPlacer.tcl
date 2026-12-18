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
# package org.allbinary.game.layer

if {[info object isa class ::LayerPlacer]} {
    oo::define ::LayerPlacer superclass ::JObject
} else {
oo::class create ::LayerPlacer {
    superclass ::JObject
}
}

oo::define ::LayerPlacer {
    method initDefaults_LayerPlacer {} {
        my variable enumerationUtil layerInterfaceVisitor dimension
        set enumerationUtil {}
        set layerInterfaceVisitor {}
        set dimension {}
    }
    method initFields_LayerPlacer {} {
        my jset enumerationUtil [::EnumerationUtil::getInstance]
        
        
        return
    }
    
    constructor {layerInterfaceVisitor dimension} {
        my initDefaults_LayerPlacer
        next
        my initFields_LayerPlacer
        my jset layerInterfaceVisitor $layerInterfaceVisitor
        my jset dimension $dimension
    }
    

    method processList {list} {
        set size [$list size]
        set layerPlacementInterface {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set layerPlacementInterface [[$list jget objectArray] get $index]
            my process $layerPlacementInterface
        }
    }
    

    method process {layerPlacementInterface} {
        my variable enumerationUtil
        set relativePoint [my getPoint $layerPlacementInterface]
        set layerInterfaceFactory [::LayerInterfaceFactory::getInstance]
        set hashtable [$layerPlacementInterface getInstance]
        set enumeration [$hashtable keys]
        set point {}
        set layerHashtable {}
        set x 0
        set y 0
        set z 0
        set layerInterface {}
        while {[$enumerationUtil hasMoreElements $enumeration]} {
            set point [$enumerationUtil nextElement $enumeration]
            set layerHashtable [$hashtable get $point]
            set x [jint [expr {[$point getX] + [$relativePoint getX]}]]
            set y [jint [expr {[$point getY] + [$relativePoint getY]}]]
            set z [jint [expr {[$point getZ] + [$relativePoint getZ]}]]
            set layerInterface [$layerInterfaceFactory getNexInstance $layerHashtable $x $y $z]
            [my jget layerInterfaceVisitor] visit $layerInterface
        }
    }
    

    method getPoint {layerPlacementInterface} {
        my variable dimension
        set pointFactory [::PointFactory::getInstance]
        set layerPlacementType [$layerPlacementInterface getLayerType]
        if {[expr {$layerPlacementType eq [[::LayerPlacementTypeFactory::getInstance] jget MAP]}]} {
            set width [$layerPlacementInterface getWidth]
            set height [$layerPlacementInterface getHeight]
            set x [jdiv [jint [expr {[$dimension getX] - $width}]] 2]
            set y [jdiv [jint [expr {[$dimension getY] - $height}]] 2]
            return [$pointFactory createXY $x $y]
        } elseif {[expr {$layerPlacementType eq [[::LayerPlacementTypeFactory::getInstance] jget UP]}]} {
            set width [$layerPlacementInterface getWidth]
            set height [$layerPlacementInterface getHeight]
            set x [jdiv [jint [expr {[$dimension getX] - $width}]] 2]
            set y [expr {-$height}]
            return [$pointFactory createXY $x $y]
        } else {
            ::error [jexception Exception "PlacementType Not Recognized"]
        }
    }
}
jregisterclass {org.allbinary.game.layer.LayerPlacer} ::LayerPlacer

namespace eval ::LayerPlacer {
}


