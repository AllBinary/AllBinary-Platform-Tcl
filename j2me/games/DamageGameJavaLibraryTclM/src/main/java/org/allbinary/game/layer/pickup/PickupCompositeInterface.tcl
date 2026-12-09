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

if {[info object isa class ::PickupCompositeInterface]} {
    oo::define ::PickupCompositeInterface superclass ::JObject
} else {
oo::class create ::PickupCompositeInterface {
    superclass ::JObject
}
}

oo::define ::PickupCompositeInterface {
    method initDefaults_PickupCompositeInterface {} {
    }
    method initFields_PickupCompositeInterface {} {
        return
    }
    

    method getPickupBehavior {} {
        ::error [jexception AbstractMethodError getPickupBehavior]
    }
    

    method setPickupBehavior {pickupBehavior} {
        ::error [jexception AbstractMethodError setPickupBehavior]
    }
}
jregisterclass {org.allbinary.game.layer.pickup.PickupCompositeInterface} ::PickupCompositeInterface

namespace eval ::PickupCompositeInterface {
}


