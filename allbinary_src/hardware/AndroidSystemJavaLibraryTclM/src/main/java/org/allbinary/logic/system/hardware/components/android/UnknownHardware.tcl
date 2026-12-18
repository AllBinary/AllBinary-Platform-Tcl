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
# package org.allbinary.logic.system.hardware.components.android

if {[info object isa class ::UnknownHardware]} {
    oo::define ::UnknownHardware superclass ::JObject
} else {
oo::class create ::UnknownHardware {
    superclass ::JObject
}
}

oo::define ::UnknownHardware {
    method initDefaults_UnknownHardware {} {
        my variable data
        set data {}
    }
    method initFields_UnknownHardware {} {
        
        return
    }
    
    constructor {data} {
        my initDefaults_UnknownHardware
        next
        my jset data $data
    }
    

    method compareTo {componentInterface} {
        return true
    }
    

    method toString {} {
        return [my jget data]
    }
}
jregisterclass {org.allbinary.logic.system.hardware.components.android.UnknownHardware} ::UnknownHardware {::HardwareComponentInterface}

namespace eval ::UnknownHardware {
}


