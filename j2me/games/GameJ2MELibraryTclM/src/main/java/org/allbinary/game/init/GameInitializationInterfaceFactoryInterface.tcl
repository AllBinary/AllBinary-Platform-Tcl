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
# package org.allbinary.game.init

if {[info object isa class ::GameInitializationInterfaceFactoryInterface]} {
    oo::define ::GameInitializationInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::GameInitializationInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::GameInitializationInterfaceFactoryInterface {
    method initDefaults_GameInitializationInterfaceFactoryInterface {} {
    }
    method initFields_GameInitializationInterfaceFactoryInterface {} {
        return
    }
    

    method getInstance {} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.game.init.GameInitializationInterfaceFactoryInterface} ::GameInitializationInterfaceFactoryInterface

namespace eval ::GameInitializationInterfaceFactoryInterface {
}


