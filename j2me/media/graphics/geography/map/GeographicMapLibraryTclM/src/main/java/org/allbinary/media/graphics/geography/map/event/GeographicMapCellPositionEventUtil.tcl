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

if {[info object isa class ::GeographicMapCellPositionEventUtil]} {
    oo::define ::GeographicMapCellPositionEventUtil superclass ::JObject
} else {
oo::class create ::GeographicMapCellPositionEventUtil {
    superclass ::JObject
}
}

oo::define ::GeographicMapCellPositionEventUtil {
    method initFields_GeographicMapCellPositionEventUtil {} {
        my jset geographicMapCellPositionEvent {}
        my jset geographicMapCellPositionEventHandler {}
        
        my jset geographicMapCellPositionEventHandler [::GeographicMapCellPositionEventHandler::getInstance]
        return
    }
    

    constructor {anyType} {
        next
        my initFields_GeographicMapCellPositionEventUtil
        my jset geographicMapCellPositionEvent [::GeographicMapCellPositionEvent new $anyType [[::CellPositionFactory::getInstance] jget NONE]]
    }
    

    method update {geographicMapCellPositionTracking} {
        [my jget geographicMapCellPositionEvent] setGeographicMapCellPosition [$geographicMapCellPositionTracking getCurrentGeographicMapCellPosition]
        [my jget geographicMapCellPositionEventHandler] fireEvent [my jget geographicMapCellPositionEvent]
    }
    

    method remove {geographicMapCellPositionTracking} {
        [my jget geographicMapCellPositionEvent] setGeographicMapCellPosition [$geographicMapCellPositionTracking getCurrentGeographicMapCellPosition]
        [my jget geographicMapCellPositionEventHandler] fireRemoveEvent [my jget geographicMapCellPositionEvent]
    }
}

namespace eval ::GeographicMapCellPositionEventUtil {
}


