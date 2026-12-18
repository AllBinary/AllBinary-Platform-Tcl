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
# package org.allbinary.android.input.motion

if {[info object isa class ::AnalogControllerHelper]} {
    oo::define ::AnalogControllerHelper superclass ::JObject
} else {
oo::class create ::AnalogControllerHelper {
    superclass ::JObject
}
}

oo::define ::AnalogControllerHelper {
    method initDefaults_AnalogControllerHelper {} {
        my variable reduceTimeFactor SCALE_VALUE rightTimeElapsedHelper leftTimeElapsedHelper downTimeElapsedHelper upTimeElapsedHelper
        set reduceTimeFactor 0
        set SCALE_VALUE 0
        set rightTimeElapsedHelper {}
        set leftTimeElapsedHelper {}
        set downTimeElapsedHelper {}
        set upTimeElapsedHelper {}
    }
    method initFields_AnalogControllerHelper {} {
        
        my jset SCALE_VALUE [[::AnalogControllerConfigurationFactory::getInstance] jget SCALE_VALUE]
        my jset rightTimeElapsedHelper [::TimeDelayHelper new 0]
        my jset leftTimeElapsedHelper [::TimeDelayHelper new 0]
        my jset downTimeElapsedHelper [::TimeDelayHelper new 0]
        my jset upTimeElapsedHelper [::TimeDelayHelper new 0]
        return
    }
    
    constructor {reduceTimeFactor} {
        my initDefaults_AnalogControllerHelper
        next
        my initFields_AnalogControllerHelper
        my jset reduceTimeFactor $reduceTimeFactor
    }
    

    method right {collidableDestroyableDamageableLayer xAnalogValue} {
        my variable rightTimeElapsedHelper
        $rightTimeElapsedHelper jset delay [expr {[jint [expr {[my jget SCALE_VALUE] - $xAnalogValue}]] >> [my jget reduceTimeFactor]}]
        if {[$rightTimeElapsedHelper isTimeTNT]} {
            $collidableDestroyableDamageableLayer right
        }
    }
    

    method left {collidableDestroyableDamageableLayer xAnalogValue} {
        my variable leftTimeElapsedHelper
        $leftTimeElapsedHelper jset delay [expr {[jint [expr {[my jget SCALE_VALUE] + $xAnalogValue}]] >> [my jget reduceTimeFactor]}]
        if {[$leftTimeElapsedHelper isTimeTNT]} {
            $collidableDestroyableDamageableLayer left
        }
    }
    

    method up {collidableDestroyableDamageableLayer xAnalogValue} {
        my variable upTimeElapsedHelper
        $upTimeElapsedHelper jset delay [expr {[jint [expr {[my jget SCALE_VALUE] - $xAnalogValue}]] >> [my jget reduceTimeFactor]}]
        if {[$upTimeElapsedHelper isTimeTNT]} {
            $collidableDestroyableDamageableLayer up
        }
    }
    

    method down {collidableDestroyableDamageableLayer xAnalogValue} {
        my variable downTimeElapsedHelper
        $downTimeElapsedHelper jset delay [expr {[jint [expr {[my jget SCALE_VALUE] + $xAnalogValue}]] >> [my jget reduceTimeFactor]}]
        if {[$downTimeElapsedHelper isTimeTNT]} {
            $collidableDestroyableDamageableLayer down
        }
    }
}
jregisterclass {org.allbinary.android.input.motion.AnalogControllerHelper} ::AnalogControllerHelper

namespace eval ::AnalogControllerHelper {
}


