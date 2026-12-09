# Generated Code Do Not Modify
# package org.allbinary.game.terrain

if {[info object isa class ::TerrainEventListener]} {
    oo::define ::TerrainEventListener superclass ::JObject
} else {
oo::class create ::TerrainEventListener {
    superclass ::JObject
}
}

oo::define ::TerrainEventListener {
    method initDefaults_TerrainEventListener {} {
        my jset list {}
    }
    method initFields_TerrainEventListener {} {
        my jset list [::BasicArrayListD new]
        return
    }

    constructor {} {
        my initDefaults_TerrainEventListener
        next
        my initFields_TerrainEventListener
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onTerrainEvent {terrainEvent} {
        [my jget list] clear
        [my jget list] add $terrainEvent
    }
    

    method getList {} {
        return [my jget list]
    }
}
jregisterclass {org.allbinary.game.terrain.TerrainEventListener} ::TerrainEventListener {::TerrainEventListenerInterface}

namespace eval ::TerrainEventListener {
}


