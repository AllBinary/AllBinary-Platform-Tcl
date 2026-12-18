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

if {[info object isa class ::InputProcessor]} {
    oo::define ::InputProcessor superclass ::JObject
} else {
oo::class create ::InputProcessor {
    superclass ::JObject
}
}

oo::define ::InputProcessor {
    method initDefaults_InputProcessor {} {
        my variable gameInputStrings
        set gameInputStrings {}
    }
    method initFields_InputProcessor {} {
        my jset gameInputStrings [::GameInputStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_InputProcessor
        next
        my initFields_InputProcessor
    }
    

    method keyPressedByDevice {keyCode deviceId} {
    }
    

    method keyReleasedByDevice {canvas keyCode deviceId} {
    }
}
jregisterclass {org.allbinary.game.input.InputProcessor} ::InputProcessor

namespace eval ::InputProcessor {
}


