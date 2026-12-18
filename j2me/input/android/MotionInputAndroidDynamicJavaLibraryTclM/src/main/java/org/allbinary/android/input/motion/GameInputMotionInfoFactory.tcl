#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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
# package org.allbinary.android.input.motion

if {[info object isa class ::GameInputMotionInfoFactory]} {
    oo::define ::GameInputMotionInfoFactory superclass ::JObject
} else {
oo::class create ::GameInputMotionInfoFactory {
    superclass ::JObject
}
}

oo::define ::GameInputMotionInfoFactory {
    method initDefaults_GameInputMotionInfoFactory {} {
    }
    method initFields_GameInputMotionInfoFactory {} {
        return
    }

    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.android.input.motion.GameInputMotionInfoFactory} ::GameInputMotionInfoFactory

namespace eval ::GameInputMotionInfoFactory {
    proc getInstance {} {
        set SDK_VERSION [[::AndroidInfoFactory::getInstance] getVersion]
        if {[expr {$SDK_VERSION <= 4}]} {
            return [::GameInputMotionInfoAPI1::getInstance]
        } else {
            return [::GameInputMotionInfoAPI5::getInstance]
        }
    }
}


