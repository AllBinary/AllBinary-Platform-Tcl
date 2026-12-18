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
# package org.allbinary.game.layer.pickup
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PickedUpLayerInterfaceFactoryBase}

if {[info object isa class ::PickedUpLayerInterfaceFactory]} {
    oo::define ::PickedUpLayerInterfaceFactory superclass ::PickedUpLayerInterfaceFactoryBase
} else {
oo::class create ::PickedUpLayerInterfaceFactory {
    superclass ::PickedUpLayerInterfaceFactoryBase
}
}

oo::define ::PickedUpLayerInterfaceFactory {
    method initDefaults_PickedUpLayerInterfaceFactory {} {
        my variable pickedUpLayerType iconLayer animationInterface
        set pickedUpLayerType {}
        set iconLayer {}
        set animationInterface {}
    }
    method initFields_PickedUpLayerInterfaceFactory {} {
        
        
        
        return
    }
    
    constructor {pickeUpLayerType iconLayer animationInterface} {
        my initDefaults_PickedUpLayerInterfaceFactory
        next
        my jset pickedUpLayerType $pickeUpLayerType
        my jset animationInterface $animationInterface
        my jset iconLayer $iconLayer
    }
    

    method getIconLayer {} {
        return [my jget iconLayer]
    }
    

    method getAnimationInterface {} {
        return [my jget animationInterface]
    }
    

    method getPickedUpLayerType {} {
        return [my jget pickedUpLayerType]
    }
}
jregisterclass {org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactory} ::PickedUpLayerInterfaceFactory

namespace eval ::PickedUpLayerInterfaceFactory {
}


