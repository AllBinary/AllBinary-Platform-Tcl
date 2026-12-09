# Generated Code Do Not Modify
# package org.allbinary.animation

if {[info object isa class ::PGUtil]} {
    oo::define ::PGUtil superclass ::JObject
} else {
oo::class create ::PGUtil {
    superclass ::JObject
}
}

oo::define ::PGUtil {
    method initDefaults_PGUtil {} {
    }
    method initFields_PGUtil {} {
        return
    }

    constructor {} {
        my initDefaults_PGUtil
        next
        my initFields_PGUtil
    }
    
    

    method flattenCubicBezier {x0 y0 x1 y1 x2 y2 x3 y3 outX outY count maxPoints} {
        set fixedPoint [::FixedPoint::getInstance]
        set steps 10
        for {set i 1} {[expr {$i <= $steps}]} {jpostincr i 1} {
            set t [$fixedPoint div [$fixedPoint toFixed [expr {double($i)}]] [$fixedPoint toFixed $steps]]
            set mt [jint [expr {[$fixedPoint jget ONE] - $t}]]
            set mt3 [$fixedPoint mul [$fixedPoint mul $mt $mt] $mt]
            set mt2t3 [jint [expr {3 * [$fixedPoint mul [$fixedPoint mul $mt $mt] $t]}]]
            set mtt23 [jint [expr {3 * [$fixedPoint mul [$fixedPoint mul $mt $t] $t]}]]
            set t3 [$fixedPoint mul [$fixedPoint mul $t $t] $t]
            set x [jint [expr {[jint [expr {[jint [expr {[$fixedPoint mul $mt3 $x0] + [$fixedPoint mul $mt2t3 $x1]}]] + [$fixedPoint mul $mtt23 $x2]}]] + [$fixedPoint mul $t3 $x3]}]]
            set y [jint [expr {[jint [expr {[jint [expr {[$fixedPoint mul $mt3 $y0] + [$fixedPoint mul $mt2t3 $y1]}]] + [$fixedPoint mul $mtt23 $y2]}]] + [$fixedPoint mul $t3 $y3]}]]
            if {[expr {[$count get 0] < $maxPoints}]} {
                $outX set [$count get 0] $x
                $outY set [$count get 0] $y
                $count postinc 0 1
            }
        }
    }
}
jregisterclass {org.allbinary.animation.PGUtil} ::PGUtil

namespace eval ::PGUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PGUtil new]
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
        return [::PGUtil::staticGet_instance]
    }
}


