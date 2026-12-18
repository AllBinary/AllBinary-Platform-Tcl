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
    method initDefaults_GeographicMapCellPositionEventUtil {} {
        my variable geographicMapCellPositionEvent geographicMapCellPositionEventHandler
        set geographicMapCellPositionEvent {}
        set geographicMapCellPositionEventHandler {}
    }
    method initFields_GeographicMapCellPositionEventUtil {} {
        
        my jset geographicMapCellPositionEventHandler [::GeographicMapCellPositionEventHandler::getInstance]
        return
    }
    
    constructor {anyType} {
        my initDefaults_GeographicMapCellPositionEventUtil
        next
        my initFields_GeographicMapCellPositionEventUtil
        my jset geographicMapCellPositionEvent [::GeographicMapCellPositionEvent new $anyType [[::CellPositionFactory::getInstance] jget NONE]]
    }
    

    method update {geographicMapCellPositionTracking} {
        my variable geographicMapCellPositionEvent
        $geographicMapCellPositionEvent setGeographicMapCellPosition [$geographicMapCellPositionTracking getCurrentGeographicMapCellPosition]
        [my jget geographicMapCellPositionEventHandler] fireEvent $geographicMapCellPositionEvent
    }
    

    method remove {geographicMapCellPositionTracking} {
        my variable geographicMapCellPositionEvent
        $geographicMapCellPositionEvent setGeographicMapCellPosition [$geographicMapCellPositionTracking getCurrentGeographicMapCellPosition]
        [my jget geographicMapCellPositionEventHandler] fireRemoveEvent $geographicMapCellPositionEvent
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventUtil} ::GeographicMapCellPositionEventUtil

namespace eval ::GeographicMapCellPositionEventUtil {
}


