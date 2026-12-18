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
# package org.allbinary.media.graphics.geography.map.event
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::GeographicMapCellPositionEvent]} {
    oo::define ::GeographicMapCellPositionEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::GeographicMapCellPositionEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::GeographicMapCellPositionEvent {
    method initDefaults_GeographicMapCellPositionEvent {} {
        my variable geographicMapCellPosition
        set geographicMapCellPosition {}
    }
    method initFields_GeographicMapCellPositionEvent {} {
        my jset geographicMapCellPosition [[::CellPositionFactory::getInstance] jget NONE]
        return
    }
    
    constructor {anyType geographicMapCellPosition} {
        my initDefaults_GeographicMapCellPositionEvent
        next $anyType
        my initFields_GeographicMapCellPositionEvent
        my jset geographicMapCellPosition $geographicMapCellPosition
    }
    
    method init {args} {
        if {[llength $args] == 1} {
            lassign $args anyType
        my setSource $anyType
            return
        }
        return [next {*}$args]
    }
    

    method setGeographicMapCellPosition {geographicMapCellPosition} {
        my jset geographicMapCellPosition $geographicMapCellPosition
    }
    

    method getGeographicMapCellPosition {} {
        return [my jget geographicMapCellPosition]
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "CellPositionEvent: "
        $stringBuffer append "\nGeographicMapCellPosition: "
        $stringBuffer append [[::StringUtil::getInstance] toString1 [my getGeographicMapCellPosition]]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent} ::GeographicMapCellPositionEvent

namespace eval ::GeographicMapCellPositionEvent {
}


