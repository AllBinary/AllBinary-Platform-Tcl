# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

if {[info object isa class ::WaypointRunnableLogHelper]} {
    oo::define ::WaypointRunnableLogHelper superclass ::JObject
} else {
oo::class create ::WaypointRunnableLogHelper {
    superclass ::JObject
}
}

oo::define ::WaypointRunnableLogHelper {
    method initDefaults_WaypointRunnableLogHelper {} {
    }
    method initFields_WaypointRunnableLogHelper {} {
        return
    }

    constructor {} {
        my initDefaults_WaypointRunnableLogHelper
        next
        my initFields_WaypointRunnableLogHelper
    }
    
    

    method start {pathFindingLayerInterface} {
    }
    

    method end {pathFindingLayerInterface} {
    }
}
jregisterclass {org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper} ::WaypointRunnableLogHelper

namespace eval ::WaypointRunnableLogHelper {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::WaypointRunnableLogHelper new]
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
        return [::WaypointRunnableLogHelper::staticGet_instance]
    }
}


