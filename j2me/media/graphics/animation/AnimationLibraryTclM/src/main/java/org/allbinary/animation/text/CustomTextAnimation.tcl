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
# package org.allbinary.animation.text
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TextAnimation}

if {[info object isa class ::CustomTextAnimation]} {
    oo::define ::CustomTextAnimation superclass ::TextAnimation
} else {
oo::class create ::CustomTextAnimation {
    superclass ::TextAnimation
}
}

oo::define ::CustomTextAnimation {
    method initDefaults_CustomTextAnimation {} {
        my variable fontDebugFactory fontSize font lastText hasChanged textWidth
        set fontDebugFactory {}
        set fontSize 0
        set font {}
        set lastText {}
        set hasChanged false
        set textWidth 0
    }
    method initFields_CustomTextAnimation {} {
        my jset fontDebugFactory [::FontDebugFactory::getInstance]
        
        
        my jset lastText [[::StringUtil::getInstance] jget INIT_STRING]
        my jset hasChanged true
        
        return
    }
    
    constructor {text fontSize animationBehavior} {
        my initDefaults_CustomTextAnimation
        next $text $animationBehavior
        my initFields_CustomTextAnimation
        my jset fontSize $fontSize
        my jset font [::Font::getFont [::Font::staticGet_FACE_SYSTEM] [::Font::staticGet_STYLE_PLAIN] $fontSize]
    }
    

    method paintXY {graphics x y} {
        my variable fontDebugFactory
        [my jget myFontProcessor] process $graphics
        set existingFont [$graphics getFont]
        $fontDebugFactory setFont [my jget font] $graphics
        my [jsupermethod [self class] paintXYNoUpdate] $graphics $x $y
        $fontDebugFactory setFont $existingFont $graphics
    }
    

    method setScale {scaleX scaleY} {
        if {[expr {$scaleX != $scaleY}]} {
            ::error [jexception RuntimeException {}]
        }
        my jset hasChanged true
        my jset font [::Font::getFont [::Font::staticGet_FACE_SYSTEM] [::Font::staticGet_STYLE_PLAIN] [jint [jd2i [expr {[expr {double([my jget fontSize])}] * $scaleX}]]]]
    }
    

    method setTextWithOnMeasure {text textChangeListener} {
        my [jsupermethod [self class] setTextWithOnMeasure] $text $textChangeListener
    }
    

    method setText {text} {
        my variable lastText
        if {[expr {$lastText ne $text}]} {
            my jset hasChanged true
            my jset lastText $text
            my [jsupermethod [self class] setText] $text
        }
    }
    

    method getText {} {
        return [my jget lastText]
    }
    

    method getWidth {} {
        my variable hasChanged textWidth
        if {$hasChanged} {
            my jset textWidth [[my jget font] stringWidth [[my jget textArrayP] get 0]]
            my jset hasChanged false
        }
        return $textWidth
    }
    

    method getFontHeight {} {
        return [[my jget font] getHeight]
    }
}
jregisterclass {org.allbinary.animation.text.CustomTextAnimation} ::CustomTextAnimation {::TextInterface}

namespace eval ::CustomTextAnimation {
}


