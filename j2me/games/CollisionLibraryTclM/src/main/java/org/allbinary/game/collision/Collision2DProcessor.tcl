# Generated Code Do Not Modify
# package org.allbinary.game.collision
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CollisionProcessor}

if {[info object isa class ::Collision2DProcessor]} {
    oo::define ::Collision2DProcessor superclass ::CollisionProcessor
} else {
oo::class create ::Collision2DProcessor {
    superclass ::CollisionProcessor
}
}

oo::define ::Collision2DProcessor {
    method initDefaults_Collision2DProcessor {} {
    }
    method initFields_Collision2DProcessor {} {
        return
    }

    constructor {} {
        my initDefaults_Collision2DProcessor
        next
        my initFields_Collision2DProcessor
    }
    

    method isCollision {myLayer myLayer2} {
        if {[expr {[expr {[expr {[expr {[$myLayer2 getXP] >= [$myLayer getX2]}] || [expr {[$myLayer2 getYP] >= [$myLayer getY2]}]}] || [expr {[$myLayer2 getX2] <= [$myLayer getXP]}]}] || [expr {[$myLayer2 getY2] <= [$myLayer getYP]}]}]} {
            return false
        } else {
            return true
        }
    }
}
jregisterclass {org.allbinary.game.collision.Collision2DProcessor} ::Collision2DProcessor

namespace eval ::Collision2DProcessor {
}


