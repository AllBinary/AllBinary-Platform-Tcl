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
# package org.allbinary.logic.system.hardware.components.interfaces

if {[info object isa class ::HardwareComponentInterface]} {
    oo::define ::HardwareComponentInterface superclass ::JObject
} else {
oo::class create ::HardwareComponentInterface {
    superclass ::JObject
}
}

oo::define ::HardwareComponentInterface {
    method initDefaults_HardwareComponentInterface {} {
    }
    method initFields_HardwareComponentInterface {} {
        return
    }
    

    method compareTo {componentInterface} {
        ::error [jexception AbstractMethodError compareTo]
    }
    

    method toString {} {
        ::error [jexception AbstractMethodError toString]
    }
}
jregisterclass {org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface} ::HardwareComponentInterface

namespace eval ::HardwareComponentInterface {
}


