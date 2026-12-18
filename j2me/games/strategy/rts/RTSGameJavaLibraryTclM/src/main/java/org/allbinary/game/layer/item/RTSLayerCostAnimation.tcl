# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer.item
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Animation}

if {[info object isa class ::RTSLayerCostAnimation]} {
    oo::define ::RTSLayerCostAnimation superclass ::Animation
} else {
oo::class create ::RTSLayerCostAnimation {
    superclass ::Animation
}
}

oo::define ::RTSLayerCostAnimation {
    method initDefaults_RTSLayerCostAnimation {} {
        my variable logUtil primitiveLongUtil DOLLAR image layerInterfaceFactoryInterface myFontProcessor costString len adjustedCostX fontHeight
        set logUtil {}
        set primitiveLongUtil {}
        set DOLLAR {}
        set image {}
        set layerInterfaceFactoryInterface {}
        set myFontProcessor {}
        set costString {}
        set len 0
        set adjustedCostX 0
        set fontHeight 0
    }
    method initFields_RTSLayerCostAnimation {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset primitiveLongUtil [::PrimitiveLongUtil::createPowerOfTen 10000]
        my jset DOLLAR "\$"
        
        
        my jset myFontProcessor [::UpdateMyFontProcessor new [self]]
        my jset costString [[::NullUtil::getInstance] jget NULL_CHAR_ARRAY]
        
        
        my jset fontHeight 0
        return
    }
    
    constructor {image layerInterfaceFactoryInterface} {
        my initDefaults_RTSLayerCostAnimation
        next
        my initFields_RTSLayerCostAnimation
        my jset image $image
        my jset layerInterfaceFactoryInterface $layerInterfaceFactoryInterface
        my update
    }
    

    method updateMeasurement {graphics} {
        set font [$graphics getFont]
        my jset fontHeight [$font getHeight]
        my jset adjustedCostX [$font stringWidth [my jget DOLLAR]]
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    

    method onEvent {event} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onTechEvent {event} {
        try {
            my update
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "onTechEvent" $e
        }
    }
    

    method update {} {
        my variable primitiveLongUtil len
        my jset len 0
        my jset costString [$primitiveLongUtil getCharArray [[my jget layerInterfaceFactoryInterface] getCost]]
        my jset len [$primitiveLongUtil getCurrentTotalDigits]
    }
    

    method paintXY {graphics x y} {
        [my jget myFontProcessor] process $graphics
        my [jsupermethod [self class] paintXY] $graphics $x $y
        set adjustedCostY [jint [expr {[[my jget image] getHeight] - [my jget fontHeight]}]]
        set xa [jint [expr {$x + 2}]]
        $graphics drawString [my jget DOLLAR] $xa [jint [expr {$y + $adjustedCostY}]] 0
        $graphics drawChars [my jget costString] 0 [my jget len] [jint [expr {$x + [my jget adjustedCostX]}]] [jint [expr {$y + $adjustedCostY}]] 0
    }
}
jregisterclass {org.allbinary.game.layer.item.RTSLayerCostAnimation} ::RTSLayerCostAnimation {::TechEventListenerInterface ::UpdateMyFontInterface}

namespace eval ::RTSLayerCostAnimation {
}


