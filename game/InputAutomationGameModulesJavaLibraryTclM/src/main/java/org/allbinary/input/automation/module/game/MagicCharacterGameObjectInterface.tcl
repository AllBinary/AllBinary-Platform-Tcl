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

if {[info object isa class ::MagicCharacterGameObjectInterface]} {
    oo::define ::MagicCharacterGameObjectInterface superclass ::JObject
} else {
oo::class create ::MagicCharacterGameObjectInterface {
    superclass ::JObject
}
}

oo::define ::MagicCharacterGameObjectInterface {
    method initDefaults_MagicCharacterGameObjectInterface {} {
    }
    method initFields_MagicCharacterGameObjectInterface {} {
        return
    }
    

    method getHitPointGameObjectInterface {} {
        ::error [jexception AbstractMethodError getHitPointGameObjectInterface]
    }
    

    method getMagicGameObjectInterface {} {
        ::error [jexception AbstractMethodError getMagicGameObjectInterface]
    }
}
jregisterclass {org.allbinary.input.automation.module.game.MagicCharacterGameObjectInterface} ::MagicCharacterGameObjectInterface

namespace eval ::MagicCharacterGameObjectInterface {
}


