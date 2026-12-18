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

if {[info object isa class ::MeteredGameObjectInterface]} {
    oo::define ::MeteredGameObjectInterface superclass ::JObject
} else {
oo::class create ::MeteredGameObjectInterface {
    superclass ::JObject
}
}

oo::define ::MeteredGameObjectInterface {
    method initDefaults_MeteredGameObjectInterface {} {
    }
    method initFields_MeteredGameObjectInterface {} {
        return
    }
    

    method getRatios {} {
        ::error [jexception AbstractMethodError getRatios]
    }
    

    method isGood {} {
        ::error [jexception AbstractMethodError isGood]
    }
    

    method isDropping {} {
        ::error [jexception AbstractMethodError isDropping]
    }
}
jregisterclass {org.allbinary.input.automation.module.game.MeteredGameObjectInterface} ::MeteredGameObjectInterface

namespace eval ::MeteredGameObjectInterface {
}


