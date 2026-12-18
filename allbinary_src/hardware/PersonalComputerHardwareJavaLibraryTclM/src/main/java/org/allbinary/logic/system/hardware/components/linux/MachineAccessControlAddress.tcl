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
# package org.allbinary.logic.system.hardware.components.linux

if {[info object isa class ::MachineAccessControlAddress]} {
    oo::define ::MachineAccessControlAddress superclass ::JObject
} else {
oo::class create ::MachineAccessControlAddress {
    superclass ::JObject
}
}

oo::define ::MachineAccessControlAddress {
    method initDefaults_MachineAccessControlAddress {} {
    }
    method initFields_MachineAccessControlAddress {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method compareTo {componentInterface} {
        return true
    }
    

    method toString {} {
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
}
jregisterclass {org.allbinary.logic.system.hardware.components.linux.MachineAccessControlAddress} ::MachineAccessControlAddress {::HardwareComponentInterface ::MachineAccessControlAddressInterface}

namespace eval ::MachineAccessControlAddress {
}


