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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InitUpdatePaintable}

if {[info object isa class ::SelectionHudPaintable]} {
    oo::define ::SelectionHudPaintable superclass ::InitUpdatePaintable
} else {
oo::class create ::SelectionHudPaintable {
    superclass ::InitUpdatePaintable
}
}

oo::define ::SelectionHudPaintable {
    method initDefaults_SelectionHudPaintable {} {
        my jset y 0
        my jset primitiveLongUtil {}
        my jset updateMyFontProcessor {}
        my jset myFontProcessor {}
        my jset x 0
        my jset textX 0
        my jset imageX 0
        my jset basicColor {}
        my jset color 0
        my jset width 0
        my jset height 0
        my jset name {}
        my jset animationInterface {}
        my jset backgroundColor 0
    }
    method initFields_SelectionHudPaintable {} {
        my jset y [jint [expr {[[::CommonButtons::getInstance] jget STANDARD_BUTTON_SIZE] + 17}]]
        
        my jset updateMyFontProcessor [::UpdateMyFontProcessor new [self]]
        my jset myFontProcessor [my jget updateMyFontProcessor]
        
        
        
        my jset basicColor [[::BasicColorFactory::getInstance] jget BLACK]
        
        
        
        my jset name [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset animationInterface [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
        my jset backgroundColor [junbox [[::BasicColorFactory::getInstance] jget GREY] intValue]
        return
    }
    
    constructor {} {
        my initDefaults_SelectionHudPaintable
        next
        my initFields_SelectionHudPaintable
        my update
        my jset primitiveLongUtil [::PrimitiveLongUtil::createPowerOfTen 10000]
    }
    

    method updateMeasurement {graphics} {
        set commonButtons [::CommonButtons::getInstance]
        set font [$graphics getFont]
        my setHeight [expr {[$commonButtons jget STANDARD_BUTTON_SIZE] + [$font getHeight]}]
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        set commonButtons [::CommonButtons::getInstance]
        set touchButtonLocationHelper [::TouchButtonLocationHelper new]
        set displayInfoSingleton [::DisplayInfoSingleton::getInstance]
        my jset x [jint [expr {[$commonButtons jget STANDARD_BUTTON_SIZE] + [$touchButtonLocationHelper getColumnsRemainderHalf]}]]
        my jset textX [jint [expr {[my getX] + 4}]]
        my jset width [jint [expr {[$displayInfoSingleton getLastWidth] - [jint [expr {[my getX] * 2}]]}]]
        my jset imageX [jint [expr {[jint [expr {[my getWidth] + [$touchButtonLocationHelper getColumnsRemainderHalf]}]] - 10}]]
        my jset myFontProcessor [my jget updateMyFontProcessor]
            return
        }
        return [next {*}$args]
    }
    

    method updateSelectionInfo {} {
    }
    

    method updateInfo {} {
    }
    

    method getPrimitiveLongUtil {} {
        return [my jget primitiveLongUtil]
    }
    

    method setAnimationInterface {animationInterface} {
        my jset animationInterface $animationInterface
    }
    

    method getAnimationInterface {} {
        return [my jget animationInterface]
    }
    

    method setName {name} {
        my jset name $name
    }
    

    method getName {} {
        return [my jget name]
    }
    
    method setBasicColorP {args} {
        if {[llength $args] == 1} {
            lassign $args basicColor
        my jset basicColor $basicColor
        my setColor [junbox $basicColor intValue]
            return
        }
        return [next {*}$args]
    }
    

    method getBasicColorP {} {
        return [my jget basicColor]
    }
    
    method setColor {args} {
        if {[llength $args] == 1} {
            lassign $args color
        my jset color $color
            return
        }
        return [next {*}$args]
    }
    

    method getColor {} {
        return [my jget color]
    }
    

    method getWidth {} {
        return [my jget width]
    }
    

    method setHeight {height} {
        my jset height $height
    }
    

    method getHeight {} {
        return [my jget height]
    }
    

    method getX {} {
        return [my jget x]
    }
    

    method paint {graphics} {
        [my jget myFontProcessor] process $graphics
        $graphics setColor [my jget backgroundColor]
        $graphics drawRect [my getX] [my jget y] [my getWidth] [my getHeight]
        $graphics setColor [my getColor]
        $graphics drawString [my getName] [my jget textX] [my jget y] 0
    }
}
jregisterclass {org.allbinary.game.layer.SelectionHudPaintable} ::SelectionHudPaintable {::UpdateMyFontInterface}

namespace eval ::SelectionHudPaintable {
}


