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
# package org.allbinary.game.ag.life

if {[info object isa class ::LifeInterfaceCompositeInterface]} {
    oo::define ::LifeInterfaceCompositeInterface superclass ::JObject
} else {
oo::class create ::LifeInterfaceCompositeInterface {
    superclass ::JObject
}
}

oo::define ::LifeInterfaceCompositeInterface {
    method initDefaults_LifeInterfaceCompositeInterface {} {
    }
    method initFields_LifeInterfaceCompositeInterface {} {
        return
    }
    

    method getLifeInterface {} {
        ::error [jexception AbstractMethodError getLifeInterface]
    }
}
jregisterclass {org.allbinary.game.ag.life.LifeInterfaceCompositeInterface} ::LifeInterfaceCompositeInterface

namespace eval ::LifeInterfaceCompositeInterface {
}


