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

if {[info object isa class ::RestGameObjectInterface]} {
    oo::define ::RestGameObjectInterface superclass ::JObject
} else {
oo::class create ::RestGameObjectInterface {
    superclass ::JObject
}
}

oo::define ::RestGameObjectInterface {
    method initDefaults_RestGameObjectInterface {} {
    }
    method initFields_RestGameObjectInterface {} {
        return
    }
    

    method isRestNeeded {} {
        ::error [jexception AbstractMethodError isRestNeeded]
    }
    

    method isAGoodTimeToRest {} {
        ::error [jexception AbstractMethodError isAGoodTimeToRest]
    }
}
jregisterclass {org.allbinary.input.automation.module.game.RestGameObjectInterface} ::RestGameObjectInterface

namespace eval ::RestGameObjectInterface {
}


