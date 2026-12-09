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

if {[info object isa class ::GameKeyEventSourceInterface]} {
    oo::define ::GameKeyEventSourceInterface superclass ::JObject
} else {
oo::class create ::GameKeyEventSourceInterface {
    superclass ::JObject
}
}

oo::define ::GameKeyEventSourceInterface {
    method initDefaults_GameKeyEventSourceInterface {} {
    }
    method initFields_GameKeyEventSourceInterface {} {
        return
    }
    

    method getSourceId {} {
        ::error [jexception AbstractMethodError getSourceId]
    }
}
jregisterclass {org.allbinary.game.input.GameKeyEventSourceInterface} ::GameKeyEventSourceInterface

namespace eval ::GameKeyEventSourceInterface {
}


