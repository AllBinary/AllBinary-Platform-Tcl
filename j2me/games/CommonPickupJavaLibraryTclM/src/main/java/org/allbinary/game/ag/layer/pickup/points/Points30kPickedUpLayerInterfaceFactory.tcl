#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.game.ag.layer.pickup.points
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PickedUpLayerInterfaceFactory}

if {[info object isa class ::Points30kPickedUpLayerInterfaceFactory]} {
    oo::define ::Points30kPickedUpLayerInterfaceFactory superclass ::PickedUpLayerInterfaceFactory
} else {
oo::class create ::Points30kPickedUpLayerInterfaceFactory {
    superclass ::PickedUpLayerInterfaceFactory
}
}

oo::define ::Points30kPickedUpLayerInterfaceFactory {
    method initDefaults_Points30kPickedUpLayerInterfaceFactory {} {
        my variable pool
        set pool {}
    }
    method initFields_Points30kPickedUpLayerInterfaceFactory {} {
        my jset pool [::PointsLayerCircularStaticPool new [::PointsLayerFactory new [jint [expr {[[::GameConfigurationUtil::getInstance] getCompetitionValue] * 30000}]]] 1]
        return
    }
    
    
    constructor {} {
        my initDefaults_Points30kPickedUpLayerInterfaceFactory
        next [[::PickedUpLayerTypeFactory::getInstance] jget POINTS] [::IconLayerFactory::getInstance [[[::FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance] get [[::PointsResources::getInstance] jget RESOURCE_3]] getInstance 0] 10 10] [[[::FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance] get [[::PointsResources::getInstance] jget RESOURCE_3]] getInstance 0]
        my initFields_Points30kPickedUpLayerInterfaceFactory
    }
    

    method getTotal {} {
        return 1
    }
    
    

    method process {sourceLayerInterface} {
        [my jget pool] visit $sourceLayerInterface
    }
}
jregisterclass {org.allbinary.game.ag.layer.pickup.points.Points30kPickedUpLayerInterfaceFactory} ::Points30kPickedUpLayerInterfaceFactory {::PickupProcessorInterface}

namespace eval ::Points30kPickedUpLayerInterfaceFactory {
    variable pickedUpLayerInterfaceFactoryInterfaceValue {}
    variable pickedUpLayerInterfaceFactoryInterfaceSet 0
    proc staticGet_pickedUpLayerInterfaceFactoryInterface {} {
        variable pickedUpLayerInterfaceFactoryInterfaceValue
        variable pickedUpLayerInterfaceFactoryInterfaceSet
        if {!$pickedUpLayerInterfaceFactoryInterfaceSet} {
            set pickedUpLayerInterfaceFactoryInterfaceSet 1
            set pickedUpLayerInterfaceFactoryInterfaceValue [::CountedPickedUpLayerInterfaceFactory::staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY]
        }
        return $pickedUpLayerInterfaceFactoryInterfaceValue
    }
    proc staticSet_pickedUpLayerInterfaceFactoryInterface {value} {
        variable pickedUpLayerInterfaceFactoryInterfaceValue
        variable pickedUpLayerInterfaceFactoryInterfaceSet
        set pickedUpLayerInterfaceFactoryInterfaceSet 1
        set pickedUpLayerInterfaceFactoryInterfaceValue $value
    }
    proc init {} {
        ::Points30kPickedUpLayerInterfaceFactory::staticSet_pickedUpLayerInterfaceFactoryInterface [::Points30kPickedUpLayerInterfaceFactory new]
    }
    proc getInstance {} {
        return [::Points30kPickedUpLayerInterfaceFactory::staticGet_pickedUpLayerInterfaceFactoryInterface]
    }
}


