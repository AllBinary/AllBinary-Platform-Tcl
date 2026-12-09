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
# package org.allbinary.game.collision

if {[info object isa class ::CollidableInterfaceCompositeInterface]} {
    oo::define ::CollidableInterfaceCompositeInterface superclass ::JObject
} else {
oo::class create ::CollidableInterfaceCompositeInterface {
    superclass ::JObject
}
}

oo::define ::CollidableInterfaceCompositeInterface {
    method initDefaults_CollidableInterfaceCompositeInterface {} {
    }
    method initFields_CollidableInterfaceCompositeInterface {} {
        return
    }
    

    method getCollidableInferface {} {
        ::error [jexception AbstractMethodError getCollidableInferface]
    }
}
jregisterclass {org.allbinary.game.collision.CollidableInterfaceCompositeInterface} ::CollidableInterfaceCompositeInterface

namespace eval ::CollidableInterfaceCompositeInterface {
}


