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
# package org.allbinary.animation.vector

if {[info object isa class ::VectorCenterGenerator]} {
    oo::define ::VectorCenterGenerator superclass ::JObject
} else {
oo::class create ::VectorCenterGenerator {
    superclass ::JObject
}
}

oo::define ::VectorCenterGenerator {
    method initDefaults_VectorCenterGenerator {} {
        my variable logUtil commonStrings minX minY maxX maxY dx dy width height
        set logUtil {}
        set commonStrings {}
        set minX 0
        set minY 0
        set maxX 0
        set maxY 0
        set dx 0
        set dy 0
        set width 0
        set height 0
    }
    method initFields_VectorCenterGenerator {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset minX [::Integer::staticGet_MAX_VALUE]
        my jset minY [::Integer::staticGet_MAX_VALUE]
        my jset maxX [::Integer::staticGet_MIN_VALUE]
        my jset maxY [::Integer::staticGet_MIN_VALUE]
        my jset dx 0
        my jset dy 0
        
        
        return
    }
    
    constructor {} {
        my initDefaults_VectorCenterGenerator
        next
        my initFields_VectorCenterGenerator
    }
    

    method calculate {hashMap} {
        my variable logUtil commonStrings minX minY maxX maxY
        set graphicItemArray [[$hashMap keySet] toArray]
        set size [$graphicItemArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set item [$hashMap get [$graphicItemArray get $index]]
            if {[expr {[$item getName] eq [::LinesGraphicItem::getStaticName]}]} {
                my getInstance [[$item getPointsInterface] getPoints]
            }
        }
        $logUtil putF [string cat [string cat [string cat [string cat [string cat [string cat [string cat "minX: " [jstr $minX]] " minY: "] [jstr $minY]] " maxX: "] [jstr $maxX]] " maxY: "] [jstr $maxY]] [self] [$commonStrings jget GET_INSTANCE]
        my setWidth [jint [expr {$maxX - $minX}]]
        my setHeight [jint [expr {$maxY - $minY}]]
        set max [my getWidth]
        if {[expr {[my getHeight] > $max}]} {
            set max [my getHeight]
        }
        set middle [jdiv $max 2]
        set commonLabels [::CommonLabels::getInstance]
        set s [jstr [[[[[[[[[::StringMaker new] append [$commonLabels jget WIDTH_LABEL]] appendint [my getWidth]] append [$commonLabels jget HEIGHT_LABEL]] appendint [my getHeight]] append " max: "] appendint $max] append " middle: "] appendint $middle]]
        $logUtil putF $s [self] [$commonStrings jget GET_INSTANCE]
        set currentMiddleX [jint [expr {$minX + [jdiv [my getWidth] 2]}]]
        set currentMiddleY [jint [expr {$minY + [jdiv [my getHeight] 2]}]]
        my jset dx [jint [expr {$middle - $currentMiddleX}]]
        my jset dy [jint [expr {$middle - $currentMiddleY}]]
    }
    

    method transform {hashMap} {
        my variable dx dy
        my calculate $hashMap
        [my jget logUtil] putF [jstr [[[[[::StringMaker new] append " dx: "] appendint $dx] append " dy: "] appendint $dy]] [self] [[my jget commonStrings] jget GET_INSTANCE]
        set graphicItemArray [[$hashMap keySet] toArray]
        set size [$graphicItemArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set item [$hashMap get [$graphicItemArray get $index]]
            set list [::VectorCenterGenerator::translate [[$item getPointsInterface] getPoints] $dx $dy]
            set newPoints [::Points new]
            $newPoints addPoints $list
            $item setPointsInterface $newPoints
        }
    }
    

    method getInstance {pointVector} {
        my variable commonStrings minX minY maxX maxY
        try {
            set size [$pointVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set point [$pointVector get $index]
                if {[expr {[$point getX] < $minX}]} {
                    my jset minX [$point getX]
                }
                if {[expr {[$point getX] > $maxX}]} {
                    my jset maxX [$point getX]
                }
                if {[expr {[$point getY] < $minY}]} {
                    my jset minY [$point getY]
                }
                if {[expr {[$point getY] > $maxY}]} {
                    my jset maxY [$point getY]
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
            ::error $e
        }
    }
    
    

    method getWidth {} {
        return [my jget width]
    }
    

    method setWidth {width} {
        my jset width $width
    }
    

    method getHeight {} {
        return [my jget height]
    }
    

    method setHeight {height} {
        my jset height $height
    }
}
jregisterclass {org.allbinary.animation.vector.VectorCenterGenerator} ::VectorCenterGenerator

namespace eval ::VectorCenterGenerator {
    proc translate {list x y} {
        set graphicsPipe [::BasicGraphicsPipeline new $list]
        $graphicsPipe createMatrix
        $graphicsPipe translate $x $y
        return [$graphicsPipe getMatrix]
    }
}


