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

if {[info object isa class ::EthernetInterface]} {
    oo::define ::EthernetInterface superclass ::JObject
} else {
oo::class create ::EthernetInterface {
    superclass ::JObject
}
}

oo::define ::EthernetInterface {
    method initDefaults_EthernetInterface {} {
    }
    method initFields_EthernetInterface {} {
        return
    }
}
jregisterclass {org.allbinary.logic.system.hardware.components.interfaces.EthernetInterface} ::EthernetInterface

namespace eval ::EthernetInterface {
}


