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
# package org.allbinary.game.health
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HealthBarAnimation}

if {[info object isa class ::HealthBarThreedAnimation]} {
    oo::define ::HealthBarThreedAnimation superclass ::HealthBarAnimation
} else {
oo::class create ::HealthBarThreedAnimation {
    superclass ::HealthBarAnimation
}
}

oo::define ::HealthBarThreedAnimation {
    method initDefaults_HealthBarThreedAnimation {} {
        my variable rectangle basicColorFactory object3dProcessor
        set rectangle {}
        set basicColorFactory {}
        set object3dProcessor {}
    }
    method initFields_HealthBarThreedAnimation {} {
        
        my jset basicColorFactory [::BasicColorFactory::getInstance]
        my jset object3dProcessor [[::Object3dProcessorUtil::getInstance] getInstanceObject3dProcessor]
        return
    }
    
    constructor {layerInterface location} {
        my initDefaults_HealthBarThreedAnimation
        next $layerInterface $location
        my initFields_HealthBarThreedAnimation
        my jset basicColor [[my jget basicColorFactory] jget GREEN]
        my jset colorP [junbox [my jget basicColor] intValue]
        my jset rectangle [::Rectangle new 0 0 1 1 [my jget basicColor]]
        [my jget rectangle] setDoubleSidedEnabled true
        [my jget rectangle] setNormalsEnabled false
        [my jget rectangle] setTexturesEnabled false
    }
    

    method updateColor {} {
        set colorBufferList [[[my jget rectangle] getVertices] getColor4BufferList]
        set size [$colorBufferList size]
        for {set index $size} {[expr {[jpreincr index -1] >= 0}]} {} {
            $colorBufferList set $index [my jget basicColor]
        }
    }
    

    method updateSize {} {
        set number3dBufferList [[[my jget rectangle] getVertices] getPointsOnFacesNumber3dBufferList]
        set width [my jget x2]
        set height [expr {[my jget thickness] * 2}]
        set segsH 1
        set segsW 1
        set row 0
        set col 0
        set w [expr {double([jdiv $width $segsW])}]
        set h [expr {double([jdiv $height $segsH])}]
        set width5 [expr {[expr {double($width)}] / 2.0}]
        set height5 [expr {[expr {double($height)}] / 2.0}]
        set index 0
        for {set row 0} {[expr {$row <= $segsH}]} {jpostincr row 1} {
            for {set col 0} {[expr {$col <= $segsW}]} {jpostincr col 1} {
                $number3dBufferList set [jpostincr index 1] [expr {[expr {[expr {double($col)}] * $w}] - $width5}] [expr {[expr {[expr {double($row)}] * $h}] - $height5}] 0.0
            }
        }
    }
    

    method onHealthChange {newX2} {
        my [jsupermethod [self class] onHealthChange] $newX2
        my updateColor
        my updateSize
    }
    

    method paintThreedXYZ {graphics x y z} {
        my variable rectangle
        set openGLESGraphics $graphics
        set gl [$openGLESGraphics getGl10]
        set viewPosition [[my jget allbinaryLayer] getViewPosition]
        set positionNumber3d [$rectangle getPosition]
        $positionNumber3d jset x [expr {-[expr {double([$viewPosition getX])}]}]
        $positionNumber3d jset z [expr {-[expr {double([$viewPosition getY])}]}]
        $positionNumber3d jset y [expr {double([jint [expr {[$viewPosition getZ] + [[my jget allbinaryLayer] getHeight]}]])}]
        [my jget object3dProcessor] drawObject $gl $rectangle
    }
}
jregisterclass {org.allbinary.game.health.HealthBarThreedAnimation} ::HealthBarThreedAnimation

namespace eval ::HealthBarThreedAnimation {
}


