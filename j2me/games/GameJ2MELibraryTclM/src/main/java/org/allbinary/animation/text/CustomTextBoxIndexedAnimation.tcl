# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.animation.text
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::IndexedAnimation}

if {[info object isa class ::CustomTextBoxIndexedAnimation]} {
    oo::define ::CustomTextBoxIndexedAnimation superclass ::IndexedAnimation
} else {
oo::class create ::CustomTextBoxIndexedAnimation {
    superclass ::IndexedAnimation
}
}

oo::define ::CustomTextBoxIndexedAnimation {
    method initDefaults_CustomTextBoxIndexedAnimation {} {
        my variable customTextBox lastText hasChanged textChangeListener
        set customTextBox {}
        set lastText {}
        set hasChanged false
        set textChangeListener {}
    }
    method initFields_CustomTextBoxIndexedAnimation {} {
        
        my jset lastText [[::StringUtil::getInstance] jget INIT_STRING]
        my jset hasChanged true
        my jset textChangeListener [::TextChangeListener::getInstance]
        return
    }
    
    constructor {customTextBox} {
        my initDefaults_CustomTextBoxIndexedAnimation
        next [::AnimationBehavior::getInstance]
        my initFields_CustomTextBoxIndexedAnimation
        my jset customTextBox $customTextBox
    }
    
    method setBasicColorP {args} {
        if {[llength $args] == 1} {
            lassign $args basicColor
        [[my jget customTextBox] getTextFieldItem] setForegroundBasicColorP $basicColor
            return
        }
        return [next {*}$args]
    }
    

    method setBackgroundBasicColorP {basicColor} {
        [[my jget customTextBox] getTextFieldItem] setBackgroundBasicColorP $basicColor
    }
    

    method setTextWithOnMeasure {text textChangeListener} {
        my setText $text
        my jset textChangeListener $textChangeListener
    }
    

    method updateMeasurement {graphics} {
        my variable textChangeListener
        set font [$graphics getFont]
        $textChangeListener onMeasure
        my jset textChangeListener [::TextChangeListener::getInstance]
    }
    

    method setText {text} {
        my variable lastText
        if {[expr {$lastText ne $text}]} {
            my jset hasChanged true
            my jset lastText $text
            [[my jget customTextBox] getTextFieldItem] setString $text
        }
    }
    

    method getText {} {
        return [[[my jget customTextBox] getTextFieldItem] getString]
    }
    

    method onEventRaw {keyCode deviceId repeated} {
        [my jget customTextBox] onEventRaw $keyCode $deviceId $repeated
    }
    

    method getFontHeight {} {
        return [[[my jget customTextBox] getTextFieldItem] getFontHeight]
    }
    

    method paintXY {graphics x y} {
        [my jget customTextBox] paintXY $graphics $x $y
    }
    

    method paintThreedXYZ {graphics x y z} {
    }
    

    method getWidth {} {
        return [my [jsupermethod [self class] getWidth]]
    }
}
jregisterclass {org.allbinary.animation.text.CustomTextBoxIndexedAnimation} ::CustomTextBoxIndexedAnimation {::RawKeyEventListener ::UpdateMyFontInterface ::TextInterface}

namespace eval ::CustomTextBoxIndexedAnimation {
}


