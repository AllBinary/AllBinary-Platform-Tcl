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

#import org.allbinary.logic.system.hardware.components.interfaces.MediaInterface;
if {[info object isa class ::Unknown]} {
    oo::define ::Unknown superclass ::JObject
} else {
oo::class create ::Unknown {
    superclass ::JObject
}
}

oo::define ::Unknown {
    method initDefaults_Unknown {} {
        my variable data
        set data {}
    }
    method initFields_Unknown {} {
        
        return
    }
    
    constructor {data} {
        my initDefaults_Unknown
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
jregisterclass {org.allbinary.logic.system.hardware.components.linux.Unknown} ::Unknown {::HardwareComponentInterface}

namespace eval ::Unknown {
}


