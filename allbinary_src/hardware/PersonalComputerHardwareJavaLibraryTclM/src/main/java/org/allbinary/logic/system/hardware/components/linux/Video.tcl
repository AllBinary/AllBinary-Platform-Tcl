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

if {[info object isa class ::Video]} {
    oo::define ::Video superclass ::JObject
} else {
oo::class create ::Video {
    superclass ::JObject
}
}

oo::define ::Video {
    method initDefaults_Video {} {
        my variable data
        set data {}
    }
    method initFields_Video {} {
        
        return
    }
    
    constructor {data} {
        my initDefaults_Video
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
jregisterclass {org.allbinary.logic.system.hardware.components.linux.Video} ::Video {::HardwareComponentInterface ::VideoInterface}

namespace eval ::Video {
}


