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
# package org.allbinary.logic.system.hardware

if {[info object isa class ::HardwareFactoryInterface]} {
    oo::define ::HardwareFactoryInterface superclass ::JObject
} else {
oo::class create ::HardwareFactoryInterface {
    superclass ::JObject
}
}

oo::define ::HardwareFactoryInterface {
    method initDefaults_HardwareFactoryInterface {} {
    }
    method initFields_HardwareFactoryInterface {} {
        return
    }
}
jregisterclass {org.allbinary.logic.system.hardware.HardwareFactoryInterface} ::HardwareFactoryInterface

namespace eval ::HardwareFactoryInterface {
}


