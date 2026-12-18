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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SelectionHudPaintable}

if {[info object isa class ::MultiSelectPaintable]} {
    oo::define ::MultiSelectPaintable superclass ::SelectionHudPaintable
} else {
oo::class create ::MultiSelectPaintable {
    superclass ::SelectionHudPaintable
}
}

oo::define ::MultiSelectPaintable {
    method initDefaults_MultiSelectPaintable {} {
        my variable rootNameList totalCharArray rootNamesString TOTAL backgroundColor totalWidth textLine2Y
        set rootNameList {}
        set totalCharArray {}
        set rootNamesString {}
        set TOTAL {}
        set backgroundColor 0
        set totalWidth 0
        set textLine2Y 0
    }
    method initFields_MultiSelectPaintable {} {
        my jset rootNameList [::BasicArrayListD new]
        my jset totalCharArray [[::NullUtil::getInstance] jget NULL_CHAR_ARRAY]
        my jset rootNamesString [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset TOTAL "Total Selected: "
        my jset backgroundColor [junbox [[::BasicColorFactory::getInstance] jget GREY] intValue]
        
        
        return
    }
    
    constructor {} {
        my initDefaults_MultiSelectPaintable
        next
        my initFields_MultiSelectPaintable
    }
    

    method updateMeasurement {graphics} {
        my [jsupermethod [self class] updateMeasurement] $graphics
        set font [$graphics getFont]
        my jset totalWidth [$font stringWidth [my jget TOTAL]]
        my jset textLine2Y [expr {[my jget y] + [$font getHeight]}]
    }
    
    method update {args} {
        if {[llength $args] == 1} {
            lassign $args list
        my variable rootNameList
        my clear
        set size [$list size]
        my jset totalCharArray [[my getPrimitiveLongUtil] getCharArray $size]
        for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set rtsLayer [$list get $index]
            if {[expr {![$rootNameList contains [$rtsLayer getRootName]]}]} {
                $rootNameList add [$rtsLayer getRootName]
            }
        }
        set COMMA_SEP [[::CommonSeps::getInstance] jget COMMA_SEP]
        set stringBuffer [::StringMaker new]
        for {set index [jint [expr {[$rootNameList size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set rootName [$rootNameList get $index]
            $stringBuffer append $rootName
            if {[expr {$index != 0}]} {
                $stringBuffer append $COMMA_SEP
            }
        }
        my jset rootNamesString [jstr $stringBuffer]
            return
        }
        return [next {*}$args]
    }
    

    method clear {} {
        [my jget rootNameList] clear
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        $graphics setColor [my jget backgroundColor]
        $graphics drawRect [my getX] [my jget y] [my getWidth] [my getHeight]
        $graphics setColor [my getColor]
        $graphics drawString [my jget TOTAL] [my jget textX] [my jget y] 0
        $graphics drawChars [my jget totalCharArray] 0 [[my getPrimitiveLongUtil] getCurrentTotalDigits] [expr {[my jget textX] + [my jget totalWidth]}] [my jget y] 0
        $graphics drawString [my jget rootNamesString] [my jget textX] [my jget textLine2Y] 0
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.layer.MultiSelectPaintable} ::MultiSelectPaintable

namespace eval ::MultiSelectPaintable {
}


