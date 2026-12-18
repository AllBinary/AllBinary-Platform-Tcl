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

if {[info object isa class ::ActivityFractureInputUtilFactory]} {
    oo::define ::ActivityFractureInputUtilFactory superclass ::JObject
} else {
oo::class create ::ActivityFractureInputUtilFactory {
    superclass ::JObject
}
}

oo::define ::ActivityFractureInputUtilFactory {
    method initDefaults_ActivityFractureInputUtilFactory {} {
    }
    method initFields_ActivityFractureInputUtilFactory {} {
        return
    }

    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.android.input.motion.ActivityFractureInputUtilFactory} ::ActivityFractureInputUtilFactory

namespace eval ::ActivityFractureInputUtilFactory {
    proc getInstance {} {
        set SDK_VERSION [[::AndroidInfoFactory::getInstance] getVersion]
        if {[expr {$SDK_VERSION <= 4}]} {
            return [::ActivityFractureUtilAPI1::getInstance]
        } elseif {[expr {$SDK_VERSION <= 15}]} {
            return [::ActivityFractureUtilAPI5::getInstance]
        } elseif {[expr {$SDK_VERSION <= 16}]} {
            return [::ActivityFractureUtilAPI16::getInstance]
        } else {
            return [::ActivityFractureUtilAPI19::getInstance]
        }
    }
}


