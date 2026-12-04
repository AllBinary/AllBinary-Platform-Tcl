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
    method initFields_CollisionProcessor {} {
        return
    }

    constructor {} {
        next
        my initFields_CollisionProcessor
    }
    

    method isCollision {myLayer myLayer2} {
        return false
    }
}

namespace eval ::CollisionProcessor {
}


