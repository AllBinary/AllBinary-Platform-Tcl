# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layer

if {[info object isa class ::AdvancedRTSProperties]} {
    oo::define ::AdvancedRTSProperties superclass ::JObject
} else {
oo::class create ::AdvancedRTSProperties {
    superclass ::JObject
}
}

oo::define ::AdvancedRTSProperties {
    method initDefaults_AdvancedRTSProperties {} {
        my variable shakeListener vibration duration waypointBehaviorBase
        set shakeListener {}
        set vibration {}
        set duration 0
        set waypointBehaviorBase {}
    }
    method initFields_AdvancedRTSProperties {} {
        
        
        
        
        return
    }
    
    
    
    constructor {shakeListener vibration duration waypointBehaviorBase} {
        my initDefaults_AdvancedRTSProperties
        next
        my jset shakeListener $shakeListener
        my jset vibration $vibration
        my jset duration $duration
        my jset waypointBehaviorBase $waypointBehaviorBase
    }
}
jregisterclass {org.allbinary.game.layer.AdvancedRTSProperties} ::AdvancedRTSProperties

namespace eval ::AdvancedRTSProperties {
    proc createPropertiesSimulated {} {
        return [::AdvancedRTSProperties new [::NoShakeAnimationListener::staticGet_NO_SHAKE_ANIMATION_LISTENER] [::AllBinaryNoVibration::staticGet_NO_VIBRATION] 0 [::WaypointBehaviorBase new]]
    }
    proc createProperties {} {
        return [::AdvancedRTSProperties new [::ShakeAnimationListenerFactory::getInstance] [::AllBinaryVibration::getInstance] [expr {[junbox [[[::GameConfigurationCentral::getInstance] jget VIBRATION] getValue] intValue] * 100}] [::WaypointBehaviorBase new]]
    }
}


