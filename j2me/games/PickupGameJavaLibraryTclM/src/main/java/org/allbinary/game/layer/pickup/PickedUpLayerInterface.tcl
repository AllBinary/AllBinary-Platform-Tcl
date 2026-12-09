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

if {[info object isa class ::PickedUpLayerInterface]} {
    oo::define ::PickedUpLayerInterface superclass ::JObject
} else {
oo::class create ::PickedUpLayerInterface {
    superclass ::JObject
}
}

oo::define ::PickedUpLayerInterface {
    method initDefaults_PickedUpLayerInterface {} {
    }
    method initFields_PickedUpLayerInterface {} {
        return
    }
    

    method getPickedUpLayerInterfaceFactoryInterface {} {
        ::error [jexception AbstractMethodError getPickedUpLayerInterfaceFactoryInterface]
    }
    

    method setPickedUp {} {
        ::error [jexception AbstractMethodError setPickedUp]
    }
}
jregisterclass {org.allbinary.game.layer.pickup.PickedUpLayerInterface} ::PickedUpLayerInterface {::LayerInterface}

namespace eval ::PickedUpLayerInterface {
}


