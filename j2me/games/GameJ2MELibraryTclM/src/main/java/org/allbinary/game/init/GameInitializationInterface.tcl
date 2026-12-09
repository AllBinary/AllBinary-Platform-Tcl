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

if {[info object isa class ::GameInitializationInterface]} {
    oo::define ::GameInitializationInterface superclass ::JObject
} else {
oo::class create ::GameInitializationInterface {
    superclass ::JObject
}
}

oo::define ::GameInitializationInterface {
    method initDefaults_GameInitializationInterface {} {
    }
    method initFields_GameInitializationInterface {} {
        return
    }
    

    method init {abeClientInformation commandListener level} {
        ::error [jexception AbstractMethodError init]
    }
}
jregisterclass {org.allbinary.game.init.GameInitializationInterface} ::GameInitializationInterface

namespace eval ::GameInitializationInterface {
}


