# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

if {[info object isa class ::KeyInterface]} {
    oo::define ::KeyInterface superclass ::JObject
} else {
oo::class create ::KeyInterface {
    superclass ::JObject
}
}

oo::define ::KeyInterface {
    method initDefaults_KeyInterface {} {
    }
    method initFields_KeyInterface {} {
        return
    }
    

    method keyPressed {keyCode} {
        ::error [jexception AbstractMethodError keyPressed]
    }
    

    method keyReleased {keyCode} {
        ::error [jexception AbstractMethodError keyReleased]
    }
    

    method keyPressedByDevice {keyCode deviceId} {
        ::error [jexception AbstractMethodError keyPressedByDevice]
    }
    

    method keyReleasedByDevice {keyCode deviceId} {
        ::error [jexception AbstractMethodError keyReleasedByDevice]
    }
}
jregisterclass {org.allbinary.game.input.KeyInterface} ::KeyInterface

namespace eval ::KeyInterface {
}


