# Generated Code Do Not Modify
# package org.allbinary.animation
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RotationAnimation}

if {[info object isa class ::NullRotationAnimation]} {
    oo::define ::NullRotationAnimation superclass ::RotationAnimation
} else {
oo::class create ::NullRotationAnimation {
    superclass ::RotationAnimation
}
}

oo::define ::NullRotationAnimation {
    method initDefaults_NullRotationAnimation {} {
    }
    method initFields_NullRotationAnimation {} {
        return
    }
    
    
    
    constructor {angleInfo circularIndexUtil animationBehavior} {
        my initDefaults_NullRotationAnimation
        next $angleInfo $circularIndexUtil $animationBehavior
        my initFields_NullRotationAnimation
    }
    

    method getAnimationSize {} {
        return 0
    }
}
jregisterclass {org.allbinary.animation.NullRotationAnimation} ::NullRotationAnimation

namespace eval ::NullRotationAnimation {
    proc createTotalAngle {angleInfo totalAngle animationBehavior} {
        return [::NullRotationAnimation new $angleInfo [::CircularIndexUtil::createInstance [jdiv $totalAngle [[$angleInfo getAngleIncrementInfo] getAngleIncrement]]] $animationBehavior]
    }
    proc createQuarter {animationBehavior} {
        return [::NullRotationAnimation new [::AngleInfo::getInstance [[::AngleFactory::getInstance] jget QUARTER_TOTAL_ANGLE]] [::CircularIndexUtil::createInstance 4] $animationBehavior]
    }
}


