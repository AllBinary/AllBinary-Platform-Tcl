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

if {[info object isa class ::PickupProcessorInterface]} {
    oo::define ::PickupProcessorInterface superclass ::JObject
} else {
oo::class create ::PickupProcessorInterface {
    superclass ::JObject
}
}

oo::define ::PickupProcessorInterface {
    method initDefaults_PickupProcessorInterface {} {
    }
    method initFields_PickupProcessorInterface {} {
        return
    }
    

    method process {sourceLayerInterface} {
        ::error [jexception AbstractMethodError process]
    }
}
jregisterclass {org.allbinary.game.layer.pickup.PickupProcessorInterface} ::PickupProcessorInterface

namespace eval ::PickupProcessorInterface {
}


