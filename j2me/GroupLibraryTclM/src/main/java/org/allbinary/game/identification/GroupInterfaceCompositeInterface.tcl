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
# package org.allbinary.game.identification

if {[info object isa class ::GroupInterfaceCompositeInterface]} {
    oo::define ::GroupInterfaceCompositeInterface superclass ::JObject
} else {
oo::class create ::GroupInterfaceCompositeInterface {
    superclass ::JObject
}
}

oo::define ::GroupInterfaceCompositeInterface {
    method initDefaults_GroupInterfaceCompositeInterface {} {
    }
    method initFields_GroupInterfaceCompositeInterface {} {
        return
    }
    

    method getGroupInterface {} {
        ::error [jexception AbstractMethodError getGroupInterface]
    }
}
jregisterclass {org.allbinary.game.identification.GroupInterfaceCompositeInterface} ::GroupInterfaceCompositeInterface

namespace eval ::GroupInterfaceCompositeInterface {
}


