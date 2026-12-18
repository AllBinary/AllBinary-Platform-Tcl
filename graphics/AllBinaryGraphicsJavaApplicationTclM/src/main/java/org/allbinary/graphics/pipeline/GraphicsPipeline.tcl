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
# package org.allbinary.graphics.pipeline
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicGraphicsPipeline}

if {[info object isa class ::GraphicsPipeline]} {
    oo::define ::GraphicsPipeline superclass ::BasicGraphicsPipeline
} else {
oo::class create ::GraphicsPipeline {
    superclass ::BasicGraphicsPipeline
}
}

oo::define ::GraphicsPipeline {
    method initDefaults_GraphicsPipeline {} {
    }
    method initFields_GraphicsPipeline {} {
        return
    }
    
    constructor {points} {
        next $points
    }
    

    method rotateTheta {aTheta} {
        set newVector [::BasicArrayListD new]
        set size [[my jget pointBasicArrayList] size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set secondPoint [[my jget pointBasicArrayList] get $index]
            set secondX [expr {[expr {[expr {double([$secondPoint getX])}] * [expr {cos($aTheta)}]}] - [expr {[expr {double([$secondPoint getY])}] * [expr {sin($aTheta)}]}]}]
            set secondY [expr {[expr {[expr {double([$secondPoint getX])}] * [expr {sin($aTheta)}]}] + [expr {[expr {double([$secondPoint getY])}] * [expr {cos($aTheta)}]}]}]
            set point [[::PointFactory::getInstance] createXY [jint [jd2i $secondX]] [jint [jd2i $secondY]]]
            $newVector add $point
        }
        my jset pointBasicArrayList $newVector
    }
}
jregisterclass {org.allbinary.graphics.pipeline.GraphicsPipeline} ::GraphicsPipeline

namespace eval ::GraphicsPipeline {
}


