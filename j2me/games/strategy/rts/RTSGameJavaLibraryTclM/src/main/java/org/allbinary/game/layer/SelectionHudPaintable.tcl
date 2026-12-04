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
    method initFields_SelectionHudPaintable {} {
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
        my jset y [expr {[[::CommonButtons::getInstance] jget STANDARD_BUTTON_SIZE] + 17}]
        
        my jset updateMyFontProcessor [::UpdateMyFontProcessor new [self]]
        my jset myFontProcessor [my jget updateMyFontProcessor]
        my jset x 0
        my jset textX 0
        my jset imageX 0
        my jset basicColor [[::BasicColorFactory::getInstance] jget BLACK]
        my jset color 0
        my jset width 0
        my jset height 0
        my jset name [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset animationInterface [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
        my jset backgroundColor [[[::BasicColorFactory::getInstance] jget GREY] intValue]
        return
    }
    

    constructor {} {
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
    

    method update {} {
        set commonButtons [::CommonButtons::getInstance]
        set touchButtonLocationHelper [::TouchButtonLocationHelper new]
        set displayInfoSingleton [::DisplayInfoSingleton::getInstance]
        my jset x [expr {[$commonButtons jget STANDARD_BUTTON_SIZE] + [$touchButtonLocationHelper getColumnsRemainderHalf]}]
        my jset textX [jint [expr {[my getX] + 4}]]
        my jset width [expr {[$displayInfoSingleton getLastWidth] - [jint [expr {[my getX] * 2}]]}]
        my jset imageX [expr {[expr {[my getWidth] + [$touchButtonLocationHelper getColumnsRemainderHalf]}] - 10}]
        my jset myFontProcessor [my jget updateMyFontProcessor]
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
    

    method setBasicColorP {basicColor} {
        my jset basicColor $basicColor
        my setColor [$basicColor intValue]
    }
    

    method getBasicColorP {} {
        return [my jget basicColor]
    }
    

    method setColor {color} {
        my jset color $color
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

namespace eval ::SelectionHudPaintable {
}


