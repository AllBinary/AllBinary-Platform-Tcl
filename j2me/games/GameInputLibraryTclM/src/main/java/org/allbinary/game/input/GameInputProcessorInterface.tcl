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
# package org.allbinary.game.input

if {[info object isa class ::GameInputProcessorInterface]} {
    oo::define ::GameInputProcessorInterface superclass ::JObject
} else {
oo::class create ::GameInputProcessorInterface {
    superclass ::JObject
}
}

oo::define ::GameInputProcessorInterface {
    method initDefaults_GameInputProcessorInterface {} {
    }
    method initFields_GameInputProcessorInterface {} {
        return
    }
    

    method onInput {list} {
        ::error [jexception AbstractMethodError onInput]
    }
}
jregisterclass {org.allbinary.game.input.GameInputProcessorInterface} ::GameInputProcessorInterface

namespace eval ::GameInputProcessorInterface {
}


