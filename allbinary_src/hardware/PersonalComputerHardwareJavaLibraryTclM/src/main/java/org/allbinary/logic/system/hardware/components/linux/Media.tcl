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

if {[info object isa class ::Media]} {
    oo::define ::Media superclass ::JObject
} else {
oo::class create ::Media {
    superclass ::JObject
}
}

oo::define ::Media {
    method initDefaults_Media {} {
        my variable data
        set data {}
    }
    method initFields_Media {} {
        
        return
    }
    
    constructor {data} {
        my initDefaults_Media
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
jregisterclass {org.allbinary.logic.system.hardware.components.linux.Media} ::Media {::HardwareComponentInterface ::MediaInterface}

namespace eval ::Media {
}


