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

if {[info object isa class ::PlayerGameInputCompositeInterface]} {
    oo::define ::PlayerGameInputCompositeInterface superclass ::JObject
} else {
oo::class create ::PlayerGameInputCompositeInterface {
    superclass ::JObject
}
}

oo::define ::PlayerGameInputCompositeInterface {
    method initDefaults_PlayerGameInputCompositeInterface {} {
    }
    method initFields_PlayerGameInputCompositeInterface {} {
        return
    }
    

    method getPlayerGameInput {} {
        ::error [jexception AbstractMethodError getPlayerGameInput]
    }
}
jregisterclass {org.allbinary.game.input.PlayerGameInputCompositeInterface} ::PlayerGameInputCompositeInterface {::GameInputInterface}

namespace eval ::PlayerGameInputCompositeInterface {
}


