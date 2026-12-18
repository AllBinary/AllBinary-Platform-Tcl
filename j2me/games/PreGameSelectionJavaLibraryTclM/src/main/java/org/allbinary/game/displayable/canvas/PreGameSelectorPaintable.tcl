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
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InitUpdatePaintable}

if {[info object isa class ::PreGameSelectorPaintable]} {
    oo::define ::PreGameSelectorPaintable superclass ::InitUpdatePaintable
} else {
oo::class create ::PreGameSelectorPaintable {
    superclass ::InitUpdatePaintable
}
}

oo::define ::PreGameSelectorPaintable {
    method initDefaults_PreGameSelectorPaintable {} {
        my variable title canvasDrawLineString preGameScrollSelectionForm
        set title {}
        set canvasDrawLineString {}
        set preGameScrollSelectionForm {}
    }
    method initFields_PreGameSelectorPaintable {} {
        
        
        
        return
    }
    
    constructor {title preGameScrollSelectionForm} {
        my initDefaults_PreGameSelectorPaintable
        next
        my jset title $title
        set displayInfo [::DisplayInfoSingleton::getInstance]
        my jset canvasDrawLineString [::CanvasDrawLineString new [$displayInfo getLastHalfWidth] 0]
        my jset preGameScrollSelectionForm $preGameScrollSelectionForm
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        set displayInfo [::DisplayInfoSingleton::getInstance]
        my jset canvasDrawLineString [::CanvasDrawLineString new [$displayInfo getLastHalfWidth] 0]
            return
        }
        return [next {*}$args]
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        $graphics setColor [junbox [[::BasicColorFactory::getInstance] jget WHITE] intValue]
        [my jget canvasDrawLineString] paint $graphics [my jget title] 0
        [my getPreGameSelectionForm] paint $graphics
            return
        }
        return [next {*}$args]
    }
    

    method getPreGameSelectionForm {} {
        return [my jget preGameScrollSelectionForm]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.PreGameSelectorPaintable} ::PreGameSelectorPaintable

namespace eval ::PreGameSelectorPaintable {
}


