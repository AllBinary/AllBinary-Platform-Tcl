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

if {[info object isa class ::TouchButtonsPaintable]} {
    oo::define ::TouchButtonsPaintable superclass ::Paintable
} else {
oo::class create ::TouchButtonsPaintable {
    superclass ::Paintable
}
}

oo::define ::TouchButtonsPaintable {
    method initDefaults_TouchButtonsPaintable {} {
        my variable foregroundBasicColor foregroundColor basicSetColorUtil touchButtonFactory
        set foregroundBasicColor {}
        set foregroundColor 0
        set basicSetColorUtil {}
        set touchButtonFactory {}
    }
    method initFields_TouchButtonsPaintable {} {
        
        
        my jset basicSetColorUtil [::BasicColorSetUtil::getInstance]
        my jset touchButtonFactory [::TouchButtonFactory::getInstance]
        return
    }
    
    constructor {basicColor} {
        my initDefaults_TouchButtonsPaintable
        next
        my initFields_TouchButtonsPaintable
        my jset foregroundBasicColor $basicColor
        my jset foregroundColor [junbox $basicColor intValue]
    }
    

    method paint {graphics} {
        set list [[my jget touchButtonFactory] getList]
        [my jget basicSetColorUtil] setBasicColorP3 $graphics [my jget foregroundBasicColor] [my jget foregroundColor]
        set touchButton {}
        for {set index [$list size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set touchButton [[$list jget objectArray] get $index]
            $touchButton paint $graphics
        }
        for {set index [$list size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set touchButton [[$list jget objectArray] get $index]
            $touchButton paintHint $graphics
        }
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchButtonsPaintable} ::TouchButtonsPaintable

namespace eval ::TouchButtonsPaintable {
}


