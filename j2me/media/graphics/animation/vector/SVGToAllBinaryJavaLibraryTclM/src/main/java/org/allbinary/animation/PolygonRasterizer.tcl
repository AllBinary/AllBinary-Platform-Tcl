# Generated Code Do Not Modify
# package org.allbinary.animation

if {[info object isa class ::PolygonRasterizer]} {
    oo::define ::PolygonRasterizer superclass ::JObject
} else {
oo::class create ::PolygonRasterizer {
    superclass ::JObject
}
}

oo::define ::PolygonRasterizer {
    method initDefaults_PolygonRasterizer {} {
    }
    method initFields_PolygonRasterizer {} {
        return
    }

    constructor {} {
        my initDefaults_PolygonRasterizer
        next
        my initFields_PolygonRasterizer
    }
    
    

    method getPixelBuffer {svgPath pathX pathY pixelBuffer width height} {
        set pointCount [::PathParser::parsePath $svgPath $pathX $pathY [$pathX length]]
        for {set i 0} {[expr {$i < [$pixelBuffer length]}]} {jpostincr i 1} {
            $pixelBuffer set $i 0xFFFFFFFF
        }
        [::PolygonRasterizer::getInstance] fillPolygon $pathX $pathY $pointCount $pixelBuffer $width $height 0xFFFF00FF
        return $pixelBuffer
    }
    

    method fillPolygon {polyX polyY numPoints buffer width height colorRGB} {
        if {[expr {$numPoints < 3}]} {
            return
        }
        set fixedPoint [::FixedPoint::getInstance]
        set x [jarray $numPoints 0 {INT}]
        set y [jarray $numPoints 0 {INT}]
        set minY $height
        set maxY 0
        for {set i 0} {[expr {$i < $numPoints}]} {jpostincr i 1} {
            $x set $i [$fixedPoint toInt [$polyX get $i]]
            $y set $i [$fixedPoint toInt [$polyY get $i]]
            if {[expr {[$y get $i] < $minY}]} {
                set minY [$y get $i]
            }
            if {[expr {[$y get $i] > $maxY}]} {
                set maxY [$y get $i]
            }
        }
        if {[expr {$minY < 0}]} {
            set minY 0
        }
        if {[expr {$maxY >= $height}]} {
            set maxY [jint [expr {$height - 1}]]
        }
        set scanlineX [jarray $numPoints 0 {INT}]
        for {set scanY $minY} {[expr {$scanY <= $maxY}]} {jpostincr scanY 1} {
            set intersectCount 0
            for {set i 0} {[expr {$i < $numPoints}]} {jpostincr i 1} {
                set next [jrem [jint [expr {$i + 1}]] $numPoints]
                set x1 [$x get $i]
                set y1 [$y get $i]
                set x2 [$x get $next]
                set y2 [$y get $next]
                if {[expr {[expr {[expr {$y1 < $scanY}] && [expr {$y2 >= $scanY}]}] || [expr {[expr {$y2 < $scanY}] && [expr {$y1 >= $scanY}]}]}]} {
                    if {[expr {$y2 != $y1}]} {
                        set interX [jint [expr {$x1 + [jdiv [jint [expr {[jint [expr {$scanY - $y1}]] * [jint [expr {$x2 - $x1}]]}]] [jint [expr {$y2 - $y1}]]]}]]
                        $scanlineX set [jpostincr intersectCount 1] $interX
                    }
                }
            }
            for {set i 0} {[expr {$i < [jint [expr {$intersectCount - 1}]]}]} {jpostincr i 1} {
                for {set j [jint [expr {$i + 1}]]} {[expr {$j < $intersectCount}]} {jpostincr j 1} {
                    if {[expr {[$scanlineX get $i] > [$scanlineX get $j]}]} {
                        set temp [$scanlineX get $i]
                        $scanlineX set $i [$scanlineX get $j]
                        $scanlineX set $j $temp
                    }
                }
            }
            for {set i 0} {[expr {$i < $intersectCount}]} {set i [jint [expr {$i + 2}]]} {
                if {[expr {[jint [expr {$i + 1}]] >= $intersectCount}]} {
                    break
                }
                set startX [$scanlineX get $i]
                set endX [$scanlineX get [jint [expr {$i + 1}]]]
                if {[expr {$startX < 0}]} {
                    set startX 0
                }
                if {[expr {$endX >= $width}]} {
                    set endX [jint [expr {$width - 1}]]
                }
                set rowOffset [jint [expr {$scanY * $width}]]
                for {set pixelX $startX} {[expr {$pixelX <= $endX}]} {jpostincr pixelX 1} {
                    $buffer set [jint [expr {$rowOffset + $pixelX}]] $colorRGB
                }
            }
        }
    }
    

    method main {args} {
        set width 100
        set height 100
        set pathX [jarray 200 0 {INT}]
        set pathY [jarray 200 0 {INT}]
        set pixelBuffer [jarray [jint [expr {$width * $height}]] 0 {INT}]
        set svgPath "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z"
        [::PolygonRasterizer::getInstance] getPixelBuffer $svgPath $pathX $pathY $pixelBuffer $width $height
    }
}
jregisterclass {org.allbinary.animation.PolygonRasterizer} ::PolygonRasterizer

namespace eval ::PolygonRasterizer {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PolygonRasterizer new]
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
        return [::PolygonRasterizer::staticGet_instance]
    }
}


