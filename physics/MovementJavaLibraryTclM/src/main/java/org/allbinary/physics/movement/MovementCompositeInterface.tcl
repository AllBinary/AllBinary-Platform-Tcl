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
# package org.allbinary.physics.movement

if {[info object isa class ::MovementCompositeInterface]} {
    oo::define ::MovementCompositeInterface superclass ::JObject
} else {
oo::class create ::MovementCompositeInterface {
    superclass ::JObject
}
}

oo::define ::MovementCompositeInterface {
    method initDefaults_MovementCompositeInterface {} {
    }
    method initFields_MovementCompositeInterface {} {
        return
    }
    

    method getMovement {} {
        ::error [jexception AbstractMethodError getMovement]
    }
}
jregisterclass {org.allbinary.physics.movement.MovementCompositeInterface} ::MovementCompositeInterface

namespace eval ::MovementCompositeInterface {
}


