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
# package org.allbinary.game.layer.building
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SelectionHudPaintable ::NumberStringHud}

if {[info object isa class ::BuildingInfoHudPaintable]} {
    oo::define ::BuildingInfoHudPaintable superclass ::SelectionHudPaintable
} else {
oo::class create ::BuildingInfoHudPaintable {
    superclass ::SelectionHudPaintable
}
}

oo::define ::BuildingInfoHudPaintable {
    method initFields_BuildingInfoHudPaintable {} {
        my jset logUtil {}
        my jset HEALTH {}
        my jset productivityHud {}
        my jset efficiencyHud {}
        my jset healthHud {}
        my jset maxHealthHud {}
        my jset rtsLayer {}
        my jset currentHealth 0
        my jset logUtil [::LogUtil::getInstance]
        my jset HEALTH "Health:"
        
        
        
        
        my jset rtsLayer [::NullPathFindingLayer::staticGet_NULL_PATH_FINDING_LAYER]
        my jset currentHealth 0
        return
    }
    
    

    constructor {} {
        next
        my initFields_BuildingInfoHudPaintable
        set numberStringHudFactory [::NumberStringHudFactory::getInstance]
        set productivityHud [$numberStringHudFactory jget NULL_NUMBER_STRING_HUD]
        set efficiencyHud [$numberStringHudFactory jget NULL_NUMBER_STRING_HUD]
        set healthHud [$numberStringHudFactory jget NULL_NUMBER_STRING_HUD]
        set maxHealthHud [$numberStringHudFactory jget NULL_NUMBER_STRING_HUD]
        try {
            set basicHudFactory [::BasicHudFactory::getInstance]
            set basicColor [my getBasicColorP]
            set textX [my jget textX]
            set y [my jget y]
            set productivityHud [::BuildingInfoHudPaintable_BuildingNumberHud new "Productivity:" 999 $basicHudFactory $basicColor $textX $y 1 0 true]
            set efficiencyHud [::BuildingInfoHudPaintable_BuildingNumberHud new "Efficiency:" 999 $basicHudFactory $basicColor $textX $y 2 0 false]
            set healthHud [::BuildingInfoHudPaintable_BuildingNumberHud new [my jget HEALTH] 99999 $basicHudFactory $basicColor $textX $y 3 0 true]
            set maxHealthHud [::BuildingInfoHudPaintable_BuildingNumberHud new "/ " 99999 $basicHudFactory $basicColor $textX $y 3 [jint [expr {[string length [my jget HEALTH]] + 1}]] false]
        } on error {e} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget CONSTRUCTOR] $e
        }
        my jset productivityHud $productivityHud
        my jset efficiencyHud $efficiencyHud
        my jset healthHud $healthHud
        my jset maxHealthHud $maxHealthHud
    }
    

    method updateMeasurement {graphics} {
        set font [$graphics getFont]
        set totalLength [expr {[string length [my jget HEALTH]] + [[::MathUtil::getInstance] getTotalDigits [my jget currentHealth]]}]
        [my jget maxHealthHud] setX [expr {[my jget textX] + [::MyFontProcessor::defaultStringWidth $font $totalLength]}]
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    

    method setBasicColorP {basicColor} {
        next $basicColor
        [my jget productivityHud] setBasicColorP $basicColor
        [my jget efficiencyHud] setBasicColorP $basicColor
        [my jget healthHud] setBasicColorP $basicColor
        [my jget maxHealthHud] setBasicColorP $basicColor
    }
    

    method paint {graphics} {
        next $graphics
        [my jget myFontProcessor] process $graphics
        [my jget productivityHud] paint $graphics
        [my jget efficiencyHud] paint $graphics
        [my jget healthHud] paint $graphics
        [my jget maxHealthHud] paint $graphics
        [my getAnimationInterface] paintXY $graphics [my jget imageX] [my jget y]
    }
    

    method updateSelectionInfo {} {
        set buildingLayer [my jget rtsLayer]
        my setName [$buildingLayer getName]
        my setAnimationInterface [$buildingLayer getVerticleBuildAnimationInterface]
        [my jget productivityHud] set [$buildingLayer getProductivity]
        [my jget efficiencyHud] set [expr {[$buildingLayer getEfficiency] / 100}]
        my jset currentHealth [[$buildingLayer getHealthInterface] getHealth]
        [my jget healthHud] set [my jget currentHealth]
        my jset myFontProcessor [my jget updateMyFontProcessor]
        [my jget maxHealthHud] set [[$buildingLayer getHealthInterface] getMaxHealth]
    }
    

    method setRtsLayer {rtsLayer} {
        my jset rtsLayer $rtsLayer
    }
}

namespace eval ::BuildingInfoHudPaintable {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BuildingInfoHudPaintable new]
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
        return [::BuildingInfoHudPaintable::staticGet_instance]
    }
}

if {[info object isa class ::BuildingInfoHudPaintable_BuildingNumberHud]} {
    oo::define ::BuildingInfoHudPaintable_BuildingNumberHud superclass ::NumberStringHud
} else {
oo::class create ::BuildingInfoHudPaintable_BuildingNumberHud {
    superclass ::NumberStringHud
}
}

oo::define ::BuildingInfoHudPaintable_BuildingNumberHud {
    method initFields_BuildingInfoHudPaintable_BuildingNumberHud {} {
        my jset baseTextX 0
        my jset baseY 0
        my jset row 0
        my jset prefixLength 0
        my jset positionBeforeMeasurement false
            
            
            
            
            
        return
    }
        

        constructor {label maximum basicHudFactory basicColor baseTextX baseY row prefixLength positionBeforeMeasurement} {
            next $label $maximum [$basicHudFactory jget ABSOLUTE] [$basicHudFactory jget HORIZONTAL] 0 $basicColor
            my initFields_BuildingInfoHudPaintable_BuildingNumberHud
            my jset baseTextX $baseTextX
            my jset baseY $baseY
            my jset row $row
            my jset prefixLength $prefixLength
            my jset positionBeforeMeasurement $positionBeforeMeasurement
        }
        

        method updateMeasurement {graphics} {
            if {[expr {![my jget positionBeforeMeasurement]}]} {
                next $graphics
            }
            set font [$graphics getFont]
            my jset updateMaxWidth [expr {[my jget baseTextX] + [expr {[my jget prefixLength] * [$font getHeight]}]}]
            my jset updateMaxHeight [expr {[my jget baseY] + [expr {[my jget row] * [$font getHeight]}]}]
            if {[my jget positionBeforeMeasurement]} {
                next $graphics
            }
        }
}

namespace eval ::BuildingInfoHudPaintable_BuildingNumberHud {
}


