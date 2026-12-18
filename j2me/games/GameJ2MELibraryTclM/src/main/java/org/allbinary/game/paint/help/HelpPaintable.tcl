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
# package org.allbinary.game.paint.help
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::HelpPaintable]} {
    oo::define ::HelpPaintable superclass ::Paintable
} else {
oo::class create ::HelpPaintable {
    superclass ::Paintable
}
}

oo::define ::HelpPaintable {
    method initDefaults_HelpPaintable {} {
        my variable displayInfo updateMyFontProcessor myFontProcessor anchor title inputInfo basicColor titleBeginWidth beginWidthArray charHeight
        set displayInfo {}
        set updateMyFontProcessor {}
        set myFontProcessor {}
        set anchor 0
        set title {}
        set inputInfo {}
        set basicColor {}
        set titleBeginWidth 0
        set beginWidthArray {}
        set charHeight 0
    }
    method initFields_HelpPaintable {} {
        my jset displayInfo [::DisplayInfoSingleton::getInstance]
        my jset updateMyFontProcessor [::UpdateMyFontProcessor new [self]]
        my jset myFontProcessor [my jget updateMyFontProcessor]
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        
        my jset inputInfo [[::StringUtil::getInstance] getArrayInstance]
        
        
        my jset beginWidthArray [[::NullUtil::getInstance] jget NULL_INT_ARRAY]
        
        return
    }
    
    constructor {title backgroundBasicColor basicColor} {
        my initDefaults_HelpPaintable
        next
        my initFields_HelpPaintable
        my jset title $title
        my jset basicColor $basicColor
    }
    

    method updateMeasurement {graphics} {
        my variable inputInfo
        set font [$graphics getFont]
        my jset titleBeginWidth [expr {[$font stringWidth [my jget title]] >> 1}]
        my jset charHeight [$font getHeight]
        set size [$inputInfo length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            [my jget beginWidthArray] set $index [expr {[$font stringWidth [$inputInfo get $index]] >> 1}]
        }
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    

    method setInputInfoP {inputInfo} {
        my jset inputInfo $inputInfo
        my jset beginWidthArray [jarray [[my jget inputInfo] length] 0 {INT}]
        my jset myFontProcessor [my jget updateMyFontProcessor]
    }
    

    method paint {graphics} {
        my variable anchor inputInfo charHeight
        [my jget myFontProcessor] process $graphics
        set halfWidth [[my jget displayInfo] getLastHalfWidth]
        $graphics setColor [junbox [my jget basicColor] intValue]
        $graphics drawString [my jget title] [jint [expr {$halfWidth - [my jget titleBeginWidth]}]] $charHeight $anchor
        set size [$inputInfo length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            $graphics drawString [$inputInfo get $index] [jint [expr {$halfWidth - [[my jget beginWidthArray] get $index]}]] [jint [expr {[jint [expr {$index + 3}]] * $charHeight}]] $anchor
        }
    }
}
jregisterclass {org.allbinary.game.paint.help.HelpPaintable} ::HelpPaintable {::UpdateMyFontInterface}

namespace eval ::HelpPaintable {
}


