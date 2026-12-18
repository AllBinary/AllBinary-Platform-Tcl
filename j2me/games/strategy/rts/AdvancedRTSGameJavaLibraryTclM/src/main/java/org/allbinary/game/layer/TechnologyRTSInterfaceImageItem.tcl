# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ABCustomImageItem}

if {[info object isa class ::TechnologyRTSInterfaceImageItem]} {
    oo::define ::TechnologyRTSInterfaceImageItem superclass ::ABCustomImageItem
} else {
oo::class create ::TechnologyRTSInterfaceImageItem {
    superclass ::ABCustomImageItem
}
}

oo::define ::TechnologyRTSInterfaceImageItem {
    method initDefaults_TechnologyRTSInterfaceImageItem {} {
        my variable rtsInterface primitiveLongUtil LEVEL COST DOLLAR myFontProcessor costString costLength levelString levelLength adjustedCostLabelY adjustedCostX adjustedCostY adjustedLevelX adjustedLevelY
        set rtsInterface {}
        set primitiveLongUtil {}
        set LEVEL {}
        set COST {}
        set DOLLAR {}
        set myFontProcessor {}
        set costString {}
        set costLength 0
        set levelString {}
        set levelLength 0
        set adjustedCostLabelY 0
        set adjustedCostX 0
        set adjustedCostY 0
        set adjustedLevelX 0
        set adjustedLevelY 0
    }
    method initFields_TechnologyRTSInterfaceImageItem {} {
        
        my jset primitiveLongUtil [::PrimitiveLongUtil::createPowerOfTen 10000]
        my jset LEVEL "Level"
        my jset COST "Cost"
        my jset DOLLAR "\$"
        my jset myFontProcessor [::UpdateMyFontProcessor new [self]]
        my jset costString [[::CharArrayFactory::getInstance] getZeroCharArray]
        
        my jset levelString [[::CharArrayFactory::getInstance] getZeroCharArray]
        
        
        
        
        
        
        return
    }
    
    constructor {label img layout altText basicColor rtsInterface} {
        my initDefaults_TechnologyRTSInterfaceImageItem
        next $label $img $layout $altText $basicColor 0
        my initFields_TechnologyRTSInterfaceImageItem
        my jset rtsInterface $rtsInterface
        my update
    }
    

    method updateMeasurement {graphics} {
        set font [$graphics getFont]
        set fontHeight [$font getHeight]
        set imageHeight 0
        set image [my getImage]
        if {[expr {$image ne [::NullImage::staticGet_NULL_IMAGE]}]} {
            set imageHeight [$image getHeight]
        }
        my jset adjustedCostLabelY [expr {[expr {[expr {-[my jget yOffset]}] + $imageHeight}] - [jint [expr {3 * $fontHeight}]]}]
        my jset adjustedCostY [expr {[expr {[expr {-[my jget yOffset]}] + $imageHeight}] - [jint [expr {2 * $fontHeight}]]}]
        my jset adjustedCostX [jint [expr {2 + [jint [expr {[string length [my jget DOLLAR]] * [jint [expr {$fontHeight - 1}]]}]]}]]
        my jset adjustedLevelY [expr {[expr {[expr {-[my jget yOffset]}] + $imageHeight}] - $fontHeight}]
        my jset adjustedLevelX [jint [expr {2 + [jint [expr {[string length [my jget LEVEL]] * [jint [expr {$fontHeight - 1}]]}]]}]]
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    

    method getRtsInterface {} {
        return [my jget rtsInterface]
    }
    

    method update {} {
        my variable primitiveLongUtil
        my jset costString [$primitiveLongUtil getCharArray [[my getRtsInterface] getUpgradeCost]]
        my jset levelString [$primitiveLongUtil getCharArray [[my getRtsInterface] getLevel]]
    }
    

    method paintXY {graphics x y} {
        my variable adjustedCostY adjustedLevelY
        [my jget myFontProcessor] process $graphics
        my [jsupermethod [self class] paintXY] $graphics $x $y
        set xa [jint [expr {$x + 2}]]
        $graphics drawString [my jget COST] $xa [jint [expr {$y + [my jget adjustedCostLabelY]}]] 0
        $graphics drawString [my jget DOLLAR] $xa [jint [expr {$y + $adjustedCostY}]] 0
        $graphics drawChars [my jget costString] 0 [my jget costLength] [jint [expr {$x + [my jget adjustedCostX]}]] [jint [expr {$y + $adjustedCostY}]] 0
        $graphics drawString [my jget LEVEL] $xa [jint [expr {$y + $adjustedLevelY}]] 0
        $graphics drawChars [my jget levelString] 0 [my jget levelLength] [jint [expr {$x + [my jget adjustedLevelX]}]] [jint [expr {$y + $adjustedLevelY}]] 0
    }
}
jregisterclass {org.allbinary.game.layer.TechnologyRTSInterfaceImageItem} ::TechnologyRTSInterfaceImageItem {::UpdateMyFontInterface}

namespace eval ::TechnologyRTSInterfaceImageItem {
}


