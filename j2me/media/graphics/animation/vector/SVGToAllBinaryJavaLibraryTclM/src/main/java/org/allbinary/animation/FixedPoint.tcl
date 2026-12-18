# Generated Code Do Not Modify
# package org.allbinary.animation

if {[info object isa class ::FixedPoint]} {
    oo::define ::FixedPoint superclass ::JObject
} else {
oo::class create ::FixedPoint {
    superclass ::JObject
}
}

oo::define ::FixedPoint {
    method initDefaults_FixedPoint {} {
        my variable ONE
        set ONE 0
    }
    method initFields_FixedPoint {} {
        my jset ONE [jint [expr {1 << 16}]]
        return
    }

    constructor {} {
        my initDefaults_FixedPoint
        next
        my initFields_FixedPoint
    }
    
    
    method toFixed {args} {
        if {[llength $args] == 1 && [joverload $args {DOUBLE}]} {
            lassign $args val
        return [jint [jd2i [expr {$val * 65536.0}]]]
            return
        }
        if {[llength $args] == 1 && [joverload $args {FLOAT}]} {
            lassign $args val
        return [jint [jd2i [expr {$val * 65536.0}]]]
            return
        }
        return [next {*}$args]
    }
    
    

    method mul {a b} {
        return [jint [expr {[jlong [expr {$a * $b}]] >> 16}]]
    }
    

    method div {a b} {
        return [jint [jdiv [jlong [expr {$a << 16}]] $b]]
    }
    

    method toInt {fixed} {
        return [expr {$fixed >> 16}]
    }
}
jregisterclass {org.allbinary.animation.FixedPoint} ::FixedPoint

namespace eval ::FixedPoint {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::FixedPoint new]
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
        return [::FixedPoint::staticGet_instance]
    }
}


