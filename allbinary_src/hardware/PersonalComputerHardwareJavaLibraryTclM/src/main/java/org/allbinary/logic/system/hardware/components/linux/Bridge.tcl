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

if {[info object isa class ::Bridge]} {
    oo::define ::Bridge superclass ::JObject
} else {
oo::class create ::Bridge {
    superclass ::JObject
}
}

oo::define ::Bridge {
    method initDefaults_Bridge {} {
        my variable data
        set data {}
    }
    method initFields_Bridge {} {
        
        return
    }
    
    constructor {data} {
        my initDefaults_Bridge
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
jregisterclass {org.allbinary.logic.system.hardware.components.linux.Bridge} ::Bridge {::HardwareComponentInterface ::BridgeInterface}

namespace eval ::Bridge {
}


