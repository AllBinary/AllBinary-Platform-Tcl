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
# package org.allbinary.input.automation.module.game

if {[info object isa class ::MagicGameObjectInterface]} {
    oo::define ::MagicGameObjectInterface superclass ::JObject
} else {
oo::class create ::MagicGameObjectInterface {
    superclass ::JObject
}
}

oo::define ::MagicGameObjectInterface {
    method initDefaults_MagicGameObjectInterface {} {
    }
    method initFields_MagicGameObjectInterface {} {
        return
    }
}
jregisterclass {org.allbinary.input.automation.module.game.MagicGameObjectInterface} ::MagicGameObjectInterface {::MeteredGameObjectInterface}

namespace eval ::MagicGameObjectInterface {
}


