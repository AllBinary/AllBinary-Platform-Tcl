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
    method initFields_PreGameSelectorPaintable {} {
        my jset title {}
        my jset canvasDrawLineString {}
        my jset preGameScrollSelectionForm {}
        
        
        
        return
    }
    

    constructor {title preGameScrollSelectionForm} {
        next
        my initFields_PreGameSelectorPaintable
        my jset title $title
        set displayInfo [::DisplayInfoSingleton::getInstance]
        my jset canvasDrawLineString [::CanvasDrawLineString new [$displayInfo getLastHalfWidth] 0]
        my jset preGameScrollSelectionForm $preGameScrollSelectionForm
    }
    

    method update {} {
        set displayInfo [::DisplayInfoSingleton::getInstance]
        my jset canvasDrawLineString [::CanvasDrawLineString new [$displayInfo getLastHalfWidth] 0]
    }
    

    method paint {graphics} {
        $graphics setColor [[[::BasicColorFactory::getInstance] jget WHITE] intValue]
        [my jget canvasDrawLineString] paint $graphics [my jget title] 0
        [my getPreGameSelectionForm] paint $graphics
    }
    

    method getPreGameSelectionForm {} {
        return [my jget preGameScrollSelectionForm]
    }
}

namespace eval ::PreGameSelectorPaintable {
}


