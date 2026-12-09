# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.waypoint

if {[info object isa class ::WaypointInfoHudPaintableSingleton]} {
    oo::define ::WaypointInfoHudPaintableSingleton superclass ::JObject
} else {
oo::class create ::WaypointInfoHudPaintableSingleton {
    superclass ::JObject
}
}

oo::define ::WaypointInfoHudPaintableSingleton {
    method initDefaults_WaypointInfoHudPaintableSingleton {} {
    }
    method initFields_WaypointInfoHudPaintableSingleton {} {
        return
    }

    constructor {} {
        my initDefaults_WaypointInfoHudPaintableSingleton
        next
        my initFields_WaypointInfoHudPaintableSingleton
    }
    
}
jregisterclass {org.allbinary.game.layer.waypoint.WaypointInfoHudPaintableSingleton} ::WaypointInfoHudPaintableSingleton

namespace eval ::WaypointInfoHudPaintableSingleton {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::WaypointInfoHudPaintable new]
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
        return [::WaypointInfoHudPaintableSingleton::staticGet_instance]
    }
}


