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

if {[info object isa class ::BuildingPropertiesFactory]} {
    oo::define ::BuildingPropertiesFactory superclass ::JObject
} else {
oo::class create ::BuildingPropertiesFactory {
    superclass ::JObject
}
}

oo::define ::BuildingPropertiesFactory {
    method initDefaults_BuildingPropertiesFactory {} {
        my variable damageFloatersPaintableInterface
        set damageFloatersPaintableInterface {}
    }
    method initFields_BuildingPropertiesFactory {} {
        my jset damageFloatersPaintableInterface [::NullPaintable::getInstance]
        return
    }

    constructor {} {
        my initDefaults_BuildingPropertiesFactory
        next
        my initFields_BuildingPropertiesFactory
    }
    
    

    method getEfficiencyPerLevel {buildingLayer} {
        return [jint [expr {[jdiv 10000 [$buildingLayer getMaxLevel]] + [jrem 10000 [$buildingLayer getMaxLevel]]}]]
    }
    

    method getDamageFloaters {buildingLayer} {
        set damageFloaters [::DamageFloaters::getInstance]
        if {[[::Features::getInstance] isFeature [[::GameFeatureFactory::getInstance] jget DAMAGE_FLOATERS]]} {
            set damageFloaters [::PtsDamageFloaters new $buildingLayer]
            my jset damageFloatersPaintableInterface $damageFloaters
        } else {
            set damageFloaters [::DamageFloaters new]
        }
        return $damageFloaters
    }
    

    method getHealthBar {buildingLayer} {
        set healthBar [::NullPaintable::getInstance]
        if {[[::Features::getInstance] isFeature [[::GameFeatureFactory::getInstance] jget HEALTH_BARS]]} {
            set healthBar [::HealthBar new $buildingLayer [$buildingLayer getHealthInterface] [::HealthBarTwodAnimation new $buildingLayer [[::BasicHudFactory::getInstance] jget BOTTOMLEFT]] [expr {-1}]]
        }
        return $healthBar
    }
    

    method getHashtable {} {
        return [[::StdUtil::getInstance] createHashtable]
    }
    

    method getTrackingEvent {buildingLayer} {
        return [::TrackingEvent new $buildingLayer]
    }
}
jregisterclass {org.allbinary.game.layer.building.BuildingPropertiesFactory} ::BuildingPropertiesFactory

namespace eval ::BuildingPropertiesFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BuildingPropertiesFactory new]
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
        return [::BuildingPropertiesFactory::staticGet_instance]
    }
}


