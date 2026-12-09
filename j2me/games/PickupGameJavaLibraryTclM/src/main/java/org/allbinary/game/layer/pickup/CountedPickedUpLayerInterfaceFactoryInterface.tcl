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

if {[info object isa class ::CountedPickedUpLayerInterfaceFactoryInterface]} {
    oo::define ::CountedPickedUpLayerInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::CountedPickedUpLayerInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::CountedPickedUpLayerInterfaceFactoryInterface {
    method initDefaults_CountedPickedUpLayerInterfaceFactoryInterface {} {
    }
    method initFields_CountedPickedUpLayerInterfaceFactoryInterface {} {
        return
    }
    

    method getId {} {
        ::error [jexception AbstractMethodError getId]
    }
    

    method getTotal {} {
        ::error [jexception AbstractMethodError getTotal]
    }
}
jregisterclass {org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface} ::CountedPickedUpLayerInterfaceFactoryInterface {::PickedUpLayerInterfaceFactoryInterface ::LayerInterfaceFactoryInterface}

namespace eval ::CountedPickedUpLayerInterfaceFactoryInterface {
}


