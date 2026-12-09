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
# package org.allbinary.graphics.displayable

if {[info object isa class ::StateControlledInterface]} {
    oo::define ::StateControlledInterface superclass ::JObject
} else {
oo::class create ::StateControlledInterface {
    superclass ::JObject
}
}

oo::define ::StateControlledInterface {
    method initDefaults_StateControlledInterface {} {
    }
    method initFields_StateControlledInterface {} {
        return
    }
    

    method setState {state} {
        ::error [jexception AbstractMethodError setState]
    }
}
jregisterclass {org.allbinary.graphics.displayable.StateControlledInterface} ::StateControlledInterface

namespace eval ::StateControlledInterface {
}


