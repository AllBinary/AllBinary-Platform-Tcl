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

if {[info object isa class ::PickedUpLayerInterfaceFactoryInterface]} {
    oo::define ::PickedUpLayerInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::PickedUpLayerInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::PickedUpLayerInterfaceFactoryInterface {
    method initDefaults_PickedUpLayerInterfaceFactoryInterface {} {
    }
    method initFields_PickedUpLayerInterfaceFactoryInterface {} {
        return
    }
    

    method getPickedUpLayerType {} {
        ::error [jexception AbstractMethodError getPickedUpLayerType]
    }
    

    method getIconLayer {} {
        ::error [jexception AbstractMethodError getIconLayer]
    }
    

    method getAnimationInterface {} {
        ::error [jexception AbstractMethodError getAnimationInterface]
    }
}
jregisterclass {org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface} ::PickedUpLayerInterfaceFactoryInterface

namespace eval ::PickedUpLayerInterfaceFactoryInterface {
}


