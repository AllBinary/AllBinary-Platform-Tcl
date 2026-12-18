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
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PlayerOwnedRTSLayers}

if {[info object isa class ::AdvancedPlayerOwnedRTSLayers]} {
    oo::define ::AdvancedPlayerOwnedRTSLayers superclass ::PlayerOwnedRTSLayers
} else {
oo::class create ::AdvancedPlayerOwnedRTSLayers {
    superclass ::PlayerOwnedRTSLayers
}
}

oo::define ::AdvancedPlayerOwnedRTSLayers {
    method initDefaults_AdvancedPlayerOwnedRTSLayers {} {
        my variable unitsList waypointsList buildingList baseList garrisonList houseList labList factoryList
        set unitsList {}
        set waypointsList {}
        set buildingList {}
        set baseList {}
        set garrisonList {}
        set houseList {}
        set labList {}
        set factoryList {}
    }
    method initFields_AdvancedPlayerOwnedRTSLayers {} {
        my jset unitsList [::BasicArrayListD new]
        my jset waypointsList [::BasicArrayListD new]
        my jset buildingList [::BasicArrayListD new]
        my jset baseList [::BasicArrayListD new]
        my jset garrisonList [::BasicArrayListD new]
        my jset houseList [::BasicArrayListD new]
        my jset labList [::BasicArrayListD new]
        my jset factoryList [::BasicArrayListD new]
        return
    }

    constructor {} {
        my initDefaults_AdvancedPlayerOwnedRTSLayers
        next
        my initFields_AdvancedPlayerOwnedRTSLayers
    }
    

    method addUnit {rtsLayer} {
        [my jget unitsList] add $rtsLayer
        [my jget rtsLayerList] add $rtsLayer
    }
    

    method addWaypoint {rtsLayer} {
        [my jget waypointsList] add $rtsLayer
        [my jget rtsLayerList] add $rtsLayer
    }
    

    method addBase {rtsLayer} {
        [my jget baseList] add $rtsLayer
        [my jget buildingList] add $rtsLayer
        [my jget rtsLayerList] add $rtsLayer
    }
    

    method addGarrison {rtsLayer} {
        [my jget garrisonList] add $rtsLayer
        [my jget buildingList] add $rtsLayer
        [my jget rtsLayerList] add $rtsLayer
    }
    

    method addHouse {rtsLayer} {
        [my jget houseList] add $rtsLayer
        [my jget buildingList] add $rtsLayer
        [my jget rtsLayerList] add $rtsLayer
    }
    

    method addLab {rtsLayer} {
        [my jget labList] add $rtsLayer
        [my jget buildingList] add $rtsLayer
        [my jget rtsLayerList] add $rtsLayer
    }
    

    method addFactory {rtsLayer} {
        [my jget factoryList] add $rtsLayer
        [my jget buildingList] add $rtsLayer
        [my jget rtsLayerList] add $rtsLayer
    }
    

    method removeUnit {gameLayer} {
        [my jget unitsList] remove $gameLayer
        [my jget rtsLayerList] remove $gameLayer
    }
    
    method removeWaypoint {args} {
        if {[llength $args] == 1} {
            lassign $args gameLayer
        [my jget waypointsList] remove $gameLayer
        [my jget rtsLayerList] remove $gameLayer
            return
        }
        return [next {*}$args]
    }
    

    method getUnitsList {} {
        return [my jget unitsList]
    }
    

    method getWaypointsList {} {
        return [my jget waypointsList]
    }
    

    method getBaseList {} {
        return [my jget baseList]
    }
    

    method getGarrisonList {} {
        return [my jget garrisonList]
    }
    

    method getHouseList {} {
        return [my jget houseList]
    }
    

    method getLabList {} {
        return [my jget labList]
    }
    

    method getFactoryList {} {
        return [my jget factoryList]
    }
    

    method getTotalBuildings {} {
        return [jint [expr {[jint [expr {[jint [expr {[jint [expr {[[my jget baseList] size] + [[my jget garrisonList] size]}]] + [[my jget houseList] size]}]] + [[my jget labList] size]}]] + [[my jget factoryList] size]}]]
    }
    

    method removeBuilding {layerInterface} {
        [my jget buildingList] add $layerInterface
        if {[[my getBaseList] remove $layerInterface]} {
            [my jget rtsLayerList] remove $layerInterface
        } elseif {[[my getFactoryList] remove $layerInterface]} {
            [my jget rtsLayerList] remove $layerInterface
        } elseif {[[my getGarrisonList] remove $layerInterface]} {
            [my jget rtsLayerList] remove $layerInterface
        } elseif {[[my getLabList] remove $layerInterface]} {
            [my jget rtsLayerList] remove $layerInterface
        } elseif {[[my getHouseList] remove $layerInterface]} {
            [my jget rtsLayerList] remove $layerInterface
        }
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my [jsupermethod [self class] toString]]
        $stringBuffer append " Bases: "
        $stringBuffer appendint [[my getBaseList] size]
        $stringBuffer append " Factory: "
        $stringBuffer appendint [[my getFactoryList] size]
        $stringBuffer append " Garrison: "
        $stringBuffer appendint [[my getGarrisonList] size]
        $stringBuffer append " Labs: "
        $stringBuffer appendint [[my getLabList] size]
        $stringBuffer append " Houses: "
        $stringBuffer appendint [[my getHouseList] size]
        $stringBuffer append " Waypoints: "
        $stringBuffer appendint [[my getWaypointsList] size]
        $stringBuffer append " Units: "
        $stringBuffer appendint [[my getUnitsList] size]
        return [jstr $stringBuffer]
    }
    

    method getBuildingList {} {
        return [my jget buildingList]
    }
}
jregisterclass {org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers} ::AdvancedPlayerOwnedRTSLayers

namespace eval ::AdvancedPlayerOwnedRTSLayers {
}


