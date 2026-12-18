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
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InitUpdatePaintable}

if {[info object isa class ::StartIntermissionPaintable]} {
    oo::define ::StartIntermissionPaintable superclass ::InitUpdatePaintable
} else {
oo::class create ::StartIntermissionPaintable {
    superclass ::InitUpdatePaintable
}
}

oo::define ::StartIntermissionPaintable {
    method initDefaults_StartIntermissionPaintable {} {
        my variable fontDebugFactory basicSetColorUtil gameCanvas stringArray fontSize font lastWidth updateMyFontProcessor myFontProcessor basicColor color lineYOffsetArray hasChanged anchor fontHeightP BEGIN_LEVEL EMPTY_STRING
        set fontDebugFactory {}
        set basicSetColorUtil {}
        set gameCanvas {}
        set stringArray {}
        set fontSize 0
        set font {}
        set lastWidth {}
        set updateMyFontProcessor {}
        set myFontProcessor {}
        set basicColor {}
        set color 0
        set lineYOffsetArray {}
        set hasChanged false
        set anchor 0
        set fontHeightP 0
        set BEGIN_LEVEL {}
        set EMPTY_STRING {}
    }
    method initFields_StartIntermissionPaintable {} {
        my jset fontDebugFactory [::FontDebugFactory::getInstance]
        my jset basicSetColorUtil [::BasicColorSetUtil::getInstance]
        
        
        
        
        
        my jset updateMyFontProcessor [::UpdateMyFontProcessor new [self]]
        my jset myFontProcessor [my jget updateMyFontProcessor]
        my jset basicColor [[::BasicColorFactory::getInstance] jget BLACK]
        
        my jset lineYOffsetArray [[::NullUtil::getInstance] jget NULL_INT_ARRAY]
        my jset hasChanged true
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        
        my jset BEGIN_LEVEL "Begin Level "
        my jset EMPTY_STRING [[::StringUtil::getInstance] jget EMPTY_STRING]
        return
    }
    
    constructor {gameCanvas stringArray basicColor font} {
        my initDefaults_StartIntermissionPaintable
        next
        my initFields_StartIntermissionPaintable
        my jset gameCanvas $gameCanvas
        my jset stringArray $stringArray
        my jset lastWidth [jarray [[my jget stringArray] length] 0 {INT}]
        my setBasicColorP $basicColor
        my jset color [junbox $basicColor intValue]
        my jset fontSize [$font getSize]
        my jset font $font
    }
    

    method updateMeasurement {graphics} {
        set font [$graphics getFont]
        my jset fontHeightP [$font getHeight]
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        my variable fontDebugFactory stringArray lastWidth lineYOffsetArray hasChanged
        [my jget myFontProcessor] process $graphics
        set existingFont [$graphics getFont]
        $fontDebugFactory setFont [my jget font] $graphics
        set displayInfo [::DisplayInfoSingleton::getInstance]
        [my jget basicSetColorUtil] setBasicColorP3 $graphics [my jget basicColor] [my jget color]
        set beginWidth 0
        for {set index [jint [expr {[$lineYOffsetArray length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            if {$hasChanged} {
                $lastWidth set $index [expr {[[$graphics getFont] stringWidth [$stringArray get $index]] >> 1}]
            }
            set beginWidth [$lastWidth get $index]
            $graphics drawString [$stringArray get $index] [jint [expr {[$displayInfo getLastHalfWidth] - $beginWidth}]] [jint [expr {[$displayInfo getLastHalfHeight] - [$lineYOffsetArray get $index]}]] [my jget anchor]
        }
        my jset hasChanged false
        $fontDebugFactory setFont $existingFont $graphics
            return
        }
        return [next {*}$args]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        my variable stringArray
        set level [[[[my jget gameCanvas] getLayerManager] getGameInfo] getCurrentLevel]
        $stringArray set 0 [jstr [[[::StringMaker new] append [my jget BEGIN_LEVEL]] appendint $level]]
        for {set index [jint [expr {[$stringArray length] - 1}]]} {[expr {$index >= 1}]} {jpostincr index -1} {
            $stringArray set $index [my jget EMPTY_STRING]
        }
            return
        }
        return [next {*}$args]
    }
    
    method setBasicColorP {args} {
        if {[llength $args] == 1} {
            lassign $args basicColor
        my jset basicColor $basicColor
            return
        }
        return [next {*}$args]
    }
    

    method getBasicColorP {} {
        return [my jget basicColor]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.StartIntermissionPaintable} ::StartIntermissionPaintable {::UpdateMyFontInterface}

namespace eval ::StartIntermissionPaintable {
}


