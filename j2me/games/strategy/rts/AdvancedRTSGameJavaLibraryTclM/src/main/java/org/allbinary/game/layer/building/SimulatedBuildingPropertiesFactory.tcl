# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layer.building
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BuildingPropertiesFactory}

if {[info object isa class ::SimulatedBuildingPropertiesFactory]} {
    oo::define ::SimulatedBuildingPropertiesFactory superclass ::BuildingPropertiesFactory
} else {
oo::class create ::SimulatedBuildingPropertiesFactory {
    superclass ::BuildingPropertiesFactory
}
}

oo::define ::SimulatedBuildingPropertiesFactory {
    method initDefaults_SimulatedBuildingPropertiesFactory {} {
    }
    method initFields_SimulatedBuildingPropertiesFactory {} {
        return
    }

    constructor {} {
        my initDefaults_SimulatedBuildingPropertiesFactory
        next
        my initFields_SimulatedBuildingPropertiesFactory
    }
    
    

    method getEfficiencyPerLevel {buildingLayer} {
        return 0
    }
    

    method getDamageFloaters {buildingLayer} {
        set damageFloaters [::DamageFloaters::getInstance]
        my jset damageFloatersPaintableInterface $damageFloaters
        return $damageFloaters
    }
    

    method getHealthBar {buildingLayer} {
        return [::NullPaintable::getInstance]
    }
    

    method getHashtable {} {
        return [[::StdUtil::getInstance] jget NULL_TABLE]
    }
    
    method getTrackingEvent {args} {
        if {[llength $args] == 1} {
            lassign $args buildingLayer
        return [::TrackingEvent new [::TrackingEventHandler::getInstance]]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.layer.building.SimulatedBuildingPropertiesFactory} ::SimulatedBuildingPropertiesFactory

namespace eval ::SimulatedBuildingPropertiesFactory {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::SimulatedBuildingPropertiesFactory new]
        }
        return $instanceCValue
    }
    proc staticSet_instanceC {value} {
        variable instanceCValue
        variable instanceCSet
        set instanceCSet 1
        set instanceCValue $value
    }
    proc getInstance {} {
        return [::SimulatedBuildingPropertiesFactory::staticGet_instanceC]
    }
}


