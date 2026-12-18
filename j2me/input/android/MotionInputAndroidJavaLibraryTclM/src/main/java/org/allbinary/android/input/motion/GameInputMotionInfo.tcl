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

if {[info object isa class ::GameInputMotionInfo]} {
    oo::define ::GameInputMotionInfo superclass ::JObject
} else {
oo::class create ::GameInputMotionInfo {
    superclass ::JObject
}
}

oo::define ::GameInputMotionInfo {
    method initDefaults_GameInputMotionInfo {} {
        my variable MAX_API MAX_POINTERS
        set MAX_API 0
        set MAX_POINTERS 0
    }
    method initFields_GameInputMotionInfo {} {
        
        
        return
    }
    
    constructor {maxApi maxPointers} {
        my initDefaults_GameInputMotionInfo
        next
        my jset MAX_API $maxApi
        my jset MAX_POINTERS $maxPointers
    }
}
jregisterclass {org.allbinary.android.input.motion.GameInputMotionInfo} ::GameInputMotionInfo

namespace eval ::GameInputMotionInfo {
}


