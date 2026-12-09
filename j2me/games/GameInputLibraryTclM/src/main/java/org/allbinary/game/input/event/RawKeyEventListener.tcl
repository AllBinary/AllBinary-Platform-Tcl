# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.input.event

if {[info object isa class ::RawKeyEventListener]} {
    oo::define ::RawKeyEventListener superclass ::JObject
} else {
oo::class create ::RawKeyEventListener {
    superclass ::JObject
}
}

oo::define ::RawKeyEventListener {
    method initDefaults_RawKeyEventListener {} {
    }
    method initFields_RawKeyEventListener {} {
        return
    }
    

    method onEventRaw {keyCode deviceId repeated} {
        ::error [jexception AbstractMethodError onEventRaw]
    }
}
jregisterclass {org.allbinary.game.input.event.RawKeyEventListener} ::RawKeyEventListener

namespace eval ::RawKeyEventListener {
}


