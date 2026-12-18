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
# package org.allbinary.game.paint
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::PressStartMenuPaintable]} {
    oo::define ::PressStartMenuPaintable superclass ::Paintable
} else {
oo::class create ::PressStartMenuPaintable {
    superclass ::Paintable
}
}

oo::define ::PressStartMenuPaintable {
    method initDefaults_PressStartMenuPaintable {} {
        my variable displayInfo PRESS_START KEY_START MENU_START myFontProcessor startString timeDelayHelper flash anchor beginWidth line
        set displayInfo {}
        set PRESS_START {}
        set KEY_START {}
        set MENU_START {}
        set myFontProcessor {}
        set startString {}
        set timeDelayHelper {}
        set flash false
        set anchor 0
        set beginWidth 0
        set line 0
    }
    method initFields_PressStartMenuPaintable {} {
        my jset displayInfo [::DisplayInfoSingleton::getInstance]
        my jset PRESS_START "Press Screen To Start"
        my jset KEY_START "Press or Click F2 To Begin"
        my jset MENU_START "Press Start From The Menu To Begin"
        my jset myFontProcessor [::UpdateMyFontProcessor new [self]]
        my jset startString [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset timeDelayHelper [::TimeDelayHelper new 1100]
        
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        
        
        return
    }
    
    constructor {} {
        my initDefaults_PressStartMenuPaintable
        next
        my initFields_PressStartMenuPaintable
        if {[[::TouchScreenFactory::getInstance] isTouch]} {
            my jset startString [my jget PRESS_START]
        } elseif {[::AppletUtil::isAppletLoader [self]]} {
            my jset startString [my jget KEY_START]
        } else {
            my jset startString [my jget MENU_START]
        }
    }
    

    method updateMeasurement {graphics} {
        set font [$graphics getFont]
        my jset beginWidth [expr {[[$graphics getFont] stringWidth [my jget startString]] >> 1}]
        my jset line [jint [expr {[jint [expr {4 * [::MyFontProcessor::defaultCharWidth $font]}]] + [expr {[$font getHeight] >> 1}]}]]
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    

    method paint {graphics} {
        my variable displayInfo
        if {[[my jget timeDelayHelper] isTimeTNT]} {
            if {[my isFlash]} {
                my setFlash false
            } else {
                my setFlash true
            }
        }
        if {[my isFlash]} {
            [my jget myFontProcessor] process $graphics
            $graphics drawString [my jget startString] [jint [expr {[$displayInfo getLastHalfWidth] - [my jget beginWidth]}]] [jint [expr {[$displayInfo getLastHeight] - [my jget line]}]] [my jget anchor]
        }
    }
    

    method setFlash {flash} {
        my jset flash $flash
    }
    

    method isFlash {} {
        return [my jget flash]
    }
}
jregisterclass {org.allbinary.game.paint.PressStartMenuPaintable} ::PressStartMenuPaintable {::UpdateMyFontInterface}

namespace eval ::PressStartMenuPaintable {
}


