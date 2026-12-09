# Generated Code Do Not Modify
# package org.allbinary.game.collision

if {[info object isa class ::CollisionProcessor]} {
    oo::define ::CollisionProcessor superclass ::JObject
} else {
oo::class create ::CollisionProcessor {
    superclass ::JObject
}
}

oo::define ::CollisionProcessor {
    method initDefaults_CollisionProcessor {} {
    }
    method initFields_CollisionProcessor {} {
        return
    }

    constructor {} {
        my initDefaults_CollisionProcessor
        next
        my initFields_CollisionProcessor
    }
    

    method isCollision {myLayer myLayer2} {
        return false
    }
}
jregisterclass {org.allbinary.game.collision.CollisionProcessor} ::CollisionProcessor

namespace eval ::CollisionProcessor {
}


