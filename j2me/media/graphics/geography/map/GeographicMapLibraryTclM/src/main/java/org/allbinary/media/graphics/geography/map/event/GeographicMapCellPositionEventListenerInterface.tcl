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

if {[info object isa class ::GeographicMapCellPositionEventListenerInterface]} {
    oo::define ::GeographicMapCellPositionEventListenerInterface superclass ::JObject
} else {
oo::class create ::GeographicMapCellPositionEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::GeographicMapCellPositionEventListenerInterface {
    method initDefaults_GeographicMapCellPositionEventListenerInterface {} {
    }
    method initFields_GeographicMapCellPositionEventListenerInterface {} {
        return
    }
    

    method onGeographicMapCellPositionEvent {geographicMapCellPositionEvent} {
        ::error [jexception AbstractMethodError onGeographicMapCellPositionEvent]
    }
    

    method onRemoveGeographicMapCellPositionEvent {geographicMapCellPositionEvent} {
        ::error [jexception AbstractMethodError onRemoveGeographicMapCellPositionEvent]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventListenerInterface} ::GeographicMapCellPositionEventListenerInterface {::EventListenerInterface}

namespace eval ::GeographicMapCellPositionEventListenerInterface {
}


