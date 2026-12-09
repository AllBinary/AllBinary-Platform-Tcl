# Generated Code Do Not Modify
# package org.allbinary.animation
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::IndexedAnimation}

if {[info object isa class ::NullIndexedAnimation]} {
    oo::define ::NullIndexedAnimation superclass ::IndexedAnimation
} else {
oo::class create ::NullIndexedAnimation {
    superclass ::IndexedAnimation
}
}

oo::define ::NullIndexedAnimation {
    method initDefaults_NullIndexedAnimation {} {
    }
    method initFields_NullIndexedAnimation {} {
        return
    }
    
    constructor {animationBehavior} {
        my initDefaults_NullIndexedAnimation
        next $animationBehavior
        my initFields_NullIndexedAnimation
    }
    

    method getAnimationSize {} {
        return 0
    }
}
jregisterclass {org.allbinary.animation.NullIndexedAnimation} ::NullIndexedAnimation

namespace eval ::NullIndexedAnimation {
}


