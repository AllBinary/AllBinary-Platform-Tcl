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
        my variable logUtil commonStrings touchButtonInput animationInterface rawRectangle xBorder yBorder rectangle cellPosition animationX animationY
        set logUtil {}
        set commonStrings {}
        set touchButtonInput {}
        set animationInterface {}
        set rawRectangle {}
        set xBorder 0
        set yBorder 0
        set rectangle {}
        set cellPosition {}
        set animationX 0
        set animationY 0
    }
    method initFields_TouchButton {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        my jset rectangle [::RectangleFactory::staticGet_SINGLETON]
        
        
        
        return
    }
    
    constructor {touchButtonInput animationInterface rawRectangle cellPosition xBorder yBorder} {
        my initDefaults_TouchButton
        next
        my initFields_TouchButton
        my jset touchButtonInput $touchButtonInput
        my jset animationInterface $animationInterface
        my jset rawRectangle $rawRectangle
        my jset cellPosition $cellPosition
        my jset xBorder $xBorder
        my jset yBorder $yBorder
        my updateRectangle
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "Created: "] append [jstr [self]]]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
    }
    

    method paint {graphics} {
        [my jget animationInterface] paintXY $graphics [my jget animationX] [my jget animationY]
    }
    

    method updateRectangle {} {
        my variable rawRectangle rectangle cellPosition
        try {
            set x [jint [expr {[$rawRectangle getWidth] * [$cellPosition getColumn]}]]
            set y [jint [expr {[$rawRectangle getHeight] * [$cellPosition getRow]}]]
            set pointFactory [::PointFactory::getInstance]
            my jset rectangle [::Rectangle new [$pointFactory createXY [jint [expr {$x + [my jget xBorder]}]] [jint [expr {$y + [my jget yBorder]}]]] [$rawRectangle getWidth] [$rawRectangle getHeight]]
            set point [$rectangle getPoint]
            my jset animationX [$point getX]
            my jset animationY [$point getY]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "updateRectangle" $e
        }
    }
    

    method getCellPositionP {} {
        return [my jget cellPosition]
    }
    

    method getRectangleP {} {
        return [my jget rectangle]
    }
    

    method getTouchButtonInput {} {
        return [my jget touchButtonInput]
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        set stringUtil [::StringUtil::getInstance]
        $stringBuffer append "TouchButton: "
        $stringBuffer append [$stringUtil toString1 [my jget rectangle]]
        $stringBuffer append " CellPosition: "
        $stringBuffer append [$stringUtil toString1 [my jget cellPosition]]
        $stringBuffer append " xBorder: "
        $stringBuffer appendint [my jget xBorder]
        $stringBuffer append " yBorder: "
        $stringBuffer appendint [my jget yBorder]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchButton} ::TouchButton

namespace eval ::TouchButton {
}


