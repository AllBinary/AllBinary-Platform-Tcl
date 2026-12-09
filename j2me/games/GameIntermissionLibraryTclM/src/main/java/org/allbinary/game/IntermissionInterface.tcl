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
# package org.allbinary.game

if {[info object isa class ::IntermissionInterface]} {
    oo::define ::IntermissionInterface superclass ::JObject
} else {
oo::class create ::IntermissionInterface {
    superclass ::JObject
}
}

oo::define ::IntermissionInterface {
    method initDefaults_IntermissionInterface {} {
    }
    method initFields_IntermissionInterface {} {
        return
    }
    

    method getTimeDelayHelper {} {
        ::error [jexception AbstractMethodError getTimeDelayHelper]
    }
    

    method isEnabled {} {
        ::error [jexception AbstractMethodError isEnabled]
    }
    

    method setEnabled {value} {
        ::error [jexception AbstractMethodError setEnabled]
    }
    

    method setListener {enableListener} {
        ::error [jexception AbstractMethodError setListener]
    }
}
jregisterclass {org.allbinary.game.IntermissionInterface} ::IntermissionInterface

namespace eval ::IntermissionInterface {
}


