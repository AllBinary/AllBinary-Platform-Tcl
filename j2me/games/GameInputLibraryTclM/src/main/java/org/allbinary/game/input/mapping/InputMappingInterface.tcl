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
# package org.allbinary.game.input.mapping

if {[info object isa class ::InputMappingInterface]} {
    oo::define ::InputMappingInterface superclass ::JObject
} else {
oo::class create ::InputMappingInterface {
    superclass ::JObject
}
}

oo::define ::InputMappingInterface {
    method initDefaults_InputMappingInterface {} {
    }
    method initFields_InputMappingInterface {} {
        return
    }
    

    method processInputMapping {gameKey input} {
        ::error [jexception AbstractMethodError processInputMapping]
    }
}
jregisterclass {org.allbinary.game.input.mapping.InputMappingInterface} ::InputMappingInterface

namespace eval ::InputMappingInterface {
}


