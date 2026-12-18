# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

if {[info object isa class ::RTSGameStrings]} {
    oo::define ::RTSGameStrings superclass ::JObject
} else {
oo::class create ::RTSGameStrings {
    superclass ::JObject
}
}

oo::define ::RTSGameStrings {
    method initDefaults_RTSGameStrings {} {
        my variable DRAG_TO_SPOT NOT_YOURS NEW_UNIT NEW_WAYPOINT BUILDING UPGRADE DOWNGRADE NO_MONEY SPOT_TAKEN BUILDING_COLLISION STRUCTURE_TO_CLOSE MAP_EDGE ROAD_COLLISION SELECT_BUILD_SPOT BUILD_ON_PATH DRAGGABLE
        set DRAG_TO_SPOT {}
        set NOT_YOURS {}
        set NEW_UNIT {}
        set NEW_WAYPOINT {}
        set BUILDING {}
        set UPGRADE {}
        set DOWNGRADE {}
        set NO_MONEY {}
        set SPOT_TAKEN {}
        set BUILDING_COLLISION {}
        set STRUCTURE_TO_CLOSE {}
        set MAP_EDGE {}
        set ROAD_COLLISION {}
        set SELECT_BUILD_SPOT {}
        set BUILD_ON_PATH {}
        set DRAGGABLE {}
    }
    method initFields_RTSGameStrings {} {
        my jset DRAG_TO_SPOT "Please Drag"
        my jset NOT_YOURS "Not Yours"
        my jset NEW_UNIT "New Unit"
        my jset NEW_WAYPOINT "New Waypoint"
        my jset BUILDING "Building"
        my jset UPGRADE "Upgrading"
        my jset DOWNGRADE "Downgrading"
        my jset NO_MONEY "Not Enough Money"
        my jset SPOT_TAKEN "Spot Taken"
        my jset BUILDING_COLLISION "Building Collision"
        my jset STRUCTURE_TO_CLOSE "Building To Close"
        my jset MAP_EDGE "Map Edge"
        my jset ROAD_COLLISION "Road Collision"
        my jset SELECT_BUILD_SPOT "Select Build Spot"
        my jset BUILD_ON_PATH "Not On Path"
        my jset DRAGGABLE "Draggable"
        return
    }

    constructor {} {
        my initDefaults_RTSGameStrings
        next
        my initFields_RTSGameStrings
    }
    
}
jregisterclass {org.allbinary.game.layer.RTSGameStrings} ::RTSGameStrings

namespace eval ::RTSGameStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::RTSGameStrings new]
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
        return [::RTSGameStrings::staticGet_instance]
    }
}


