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
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SelectionHudPaintable}

if {[info object isa class ::UpgradableRTSLayerHudPaintable]} {
    oo::define ::UpgradableRTSLayerHudPaintable superclass ::SelectionHudPaintable
} else {
oo::class create ::UpgradableRTSLayerHudPaintable {
    superclass ::SelectionHudPaintable
}
}

oo::define ::UpgradableRTSLayerHudPaintable {
    method initDefaults_UpgradableRTSLayerHudPaintable {} {
        my variable PERCENT rtsLayer costY costY1 percentCompleteX2 rtsLayerCompositePaintableLateInit charHeight charWidth percentComplete percentCompleteX percentCompleteArray currentTotalDigits
        set PERCENT {}
        set rtsLayer {}
        set costY 0
        set costY1 0
        set percentCompleteX2 0
        set rtsLayerCompositePaintableLateInit {}
        set charHeight 0
        set charWidth 0
        set percentComplete 0
        set percentCompleteX 0
        set percentCompleteArray {}
        set currentTotalDigits 0
    }
    method initFields_UpgradableRTSLayerHudPaintable {} {
        my jset PERCENT "%"
        my jset rtsLayer [::CollidableDestroyableDamageableLayer::getNullInstance]
        
        
        
        
        
        
        
        
        my jset percentCompleteArray [[::CharArrayFactory::getInstance] getZeroCharArray]
        
        return
    }
    
    
    constructor {} {
        my initDefaults_UpgradableRTSLayerHudPaintable
        next
        my initFields_UpgradableRTSLayerHudPaintable
    }
    

    method updateMeasurement {graphics} {
        my [jsupermethod [self class] updateMeasurement] $graphics
        set font [$graphics getFont]
        my jset charHeight [$font getHeight]
        my jset charWidth [::MyFontProcessor::defaultCharWidth $font]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        my variable rtsLayerCompositePaintableLateInit
        my [jsupermethod [self class] update]
        set commonButtons [::CommonButtons::getInstance]
        my jset costY [expr {[my jget y] + [$commonButtons jget STANDARD_BUTTON_SIZE]}]
        my jset costY1 [expr {[expr {[my jget y] + [$commonButtons jget STANDARD_BUTTON_SIZE]}] - [my jget charHeight]}]
        my jset percentCompleteX2 [expr {[expr {[my jget imageX] + [$commonButtons jget STANDARD_BUTTON_SIZE]}] - [my jget charWidth]}]
        set displayInfoSingleton [::DisplayInfoSingleton::getInstance]
        if {[expr {[$displayInfoSingleton getLastWidth] > 320}]} {
            my jset rtsLayerCompositePaintableLateInit [::UpgradableWideRTSLayerPaintable new [self]]
        } else {
            my jset rtsLayerCompositePaintableLateInit [::RTSLayerCompositePaintable new [self]]
        }
            return
        }
        return [next {*}$args]
    }
    

    method updateSelectionInfo {} {
        set rtsLayer [my getRtsLayer]
        [my jget rtsLayerCompositePaintableLateInit] update $rtsLayer
        my setAnimationInterface [$rtsLayer getVerticleBuildAnimationInterface]
        my setName [$rtsLayer getName]
    }
    

    method updateInfo {} {
        my variable percentComplete percentCompleteX
        set rtsLayer [my getRtsLayer]
        my jset percentComplete [$rtsLayer getPercentComplete]
        if {[expr {$percentComplete < 10}]} {
            my jset percentCompleteX 32
        } elseif {[expr {$percentComplete < 100}]} {
            my jset percentCompleteX 24
        } else {
            my jset percentCompleteX 16
        }
        my jset percentCompleteArray [[my getPrimitiveLongUtil] getCharArray $percentComplete]
        my jset currentTotalDigits [[my getPrimitiveLongUtil] getCurrentTotalDigits]
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        my variable costY
        my [jsupermethod [self class] paint] $graphics
        [my jget rtsLayerCompositePaintableLateInit] paint $graphics
        $graphics drawChars [my jget percentCompleteArray] 0 [my jget currentTotalDigits] [expr {[my jget imageX] + [my jget percentCompleteX]}] $costY 0
        $graphics drawString [my jget PERCENT] [my jget percentCompleteX2] $costY 0
        [my getAnimationInterface] paintXY $graphics [my jget imageX] [my jget y]
            return
        }
        return [next {*}$args]
    }
    

    method setRtsLayer {rtsLayer} {
        my jset rtsLayer $rtsLayer
    }
    

    method getRtsLayer {} {
        return [my jget rtsLayer]
    }
}
jregisterclass {org.allbinary.game.layer.UpgradableRTSLayerHudPaintable} ::UpgradableRTSLayerHudPaintable

namespace eval ::UpgradableRTSLayerHudPaintable {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::UpgradableRTSLayerHudPaintable new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::UpgradableRTSLayerHudPaintable::staticGet_instance]
    }
}


