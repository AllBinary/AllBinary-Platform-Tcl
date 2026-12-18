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
# package org.allbinary.input.motion.button
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::TouchButton]} {
    oo::define ::TouchButton superclass ::Paintable
} else {
oo::class create ::TouchButton {
    superclass ::Paintable
}
}

oo::define ::TouchButton {
    method initDefaults_TouchButton {} {
        my variable logUtil commonStrings touchButtonInput animationInterface hintAnimationInterface rawRectangle xBorder yBorder rectangleP cellPositionP animationX animationY hintAnimationY
        set logUtil {}
        set commonStrings {}
        set touchButtonInput {}
        set animationInterface {}
        set hintAnimationInterface {}
        set rawRectangle {}
        set xBorder 0
        set yBorder 0
        set rectangleP {}
        set cellPositionP {}
        set animationX 0
        set animationY 0
        set hintAnimationY 0
    }
    method initFields_TouchButton {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        my jset rectangleP [::RectangleFactory::staticGet_SINGLETON]
        
        
        
        
        return
    }
    
    
    constructor {touchButtonInput animationInterface hintAnimationInterface rawRectangle cellPosition xBorder yBorder} {
        my initDefaults_TouchButton
        next
        my initFields_TouchButton
        my jset touchButtonInput $touchButtonInput
        my jset animationInterface $animationInterface
        my jset hintAnimationInterface $hintAnimationInterface
        my jset rawRectangle $rawRectangle
        my jset cellPositionP $cellPosition
        my jset xBorder $xBorder
        my jset yBorder $yBorder
        my updateRectangle
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "Created: "] append [jstr [self]]]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
    }
    

    method paintHint {graphics} {
        [my jget hintAnimationInterface] paintXY $graphics [my jget animationX] [my jget hintAnimationY]
    }
    

    method paint {graphics} {
        [my jget animationInterface] paintXY $graphics [my jget animationX] [my jget animationY]
    }
    

    method updateRectangle {} {
        my variable rawRectangle rectangleP cellPositionP animationY
        try {
            set pointFactory [::PointFactory::getInstance]
            set x [jint [expr {[$rawRectangle getWidth] * [$cellPositionP getColumn]}]]
            set y [jint [expr {[$rawRectangle getHeight] * [$cellPositionP getRow]}]]
            my jset rectangleP [::Rectangle new [$pointFactory createXY [jint [expr {$x + [my jget xBorder]}]] [jint [expr {$y + [my jget yBorder]}]]] [$rawRectangle getWidth] [$rawRectangle getHeight]]
            set point [$rectangleP getPoint]
            my jset animationX [$point getX]
            my jset animationY [$point getY]
            my jset hintAnimationY [jint [expr {$animationY - 32}]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "updateRectangle" $e
        }
    }
    

    method getCellPosition {} {
        return [my jget cellPositionP]
    }
    
    method getRectangle {args} {
        if {[llength $args] == 0} {
        return [my jget rectangleP]
            return
        }
        return [next {*}$args]
    }
    

    method getTouchButtonInput {} {
        return [my jget touchButtonInput]
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        set stringUtil [::StringUtil::getInstance]
        $stringBuffer append "TouchButton: "
        $stringBuffer append [$stringUtil toString1 [my getRectangle]]
        $stringBuffer append " CellPosition: "
        $stringBuffer append [$stringUtil toString1 [my jget cellPositionP]]
        $stringBuffer append " xBorder: "
        $stringBuffer appendint [my jget xBorder]
        $stringBuffer append " yBorder: "
        $stringBuffer appendint [my jget yBorder]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchButton} ::TouchButton

namespace eval ::TouchButton {
    proc createButton {touchButtonInput touchButtonResource rawRectangle cellPosition xBorder yBorder} {
        return [::TouchButton new $touchButtonInput [[[::FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance] get [$touchButtonResource jget RESOURCE]] getInstance 0] [[[::FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance] get [$touchButtonResource jget HINT]] getInstance 0] $rawRectangle $cellPosition $xBorder $yBorder]
    }
}


