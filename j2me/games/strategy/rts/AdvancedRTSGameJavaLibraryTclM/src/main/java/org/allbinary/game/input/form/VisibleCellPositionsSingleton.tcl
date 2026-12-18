# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.input.form

if {[info object isa class ::VisibleCellPositionsSingleton]} {
    oo::define ::VisibleCellPositionsSingleton superclass ::JObject
} else {
oo::class create ::VisibleCellPositionsSingleton {
    superclass ::JObject
}
}

oo::define ::VisibleCellPositionsSingleton {
    method initDefaults_VisibleCellPositionsSingleton {} {
        my variable stationaryVisibleCellPositions visibleCellPositions currentlyVisibleCellPositions ALL_VISIBLE_TILEDLAYER simpleTiledLayer paintSimpleTiledLayer currentIndex
        set stationaryVisibleCellPositions {}
        set visibleCellPositions {}
        set currentlyVisibleCellPositions {}
        set ALL_VISIBLE_TILEDLAYER {}
        set simpleTiledLayer {}
        set paintSimpleTiledLayer {}
        set currentIndex 0
    }
    method initFields_VisibleCellPositionsSingleton {} {
        my jset stationaryVisibleCellPositions [[::NullUtil::getInstance] jget NULL_SHORT_ARRAY_ARRAY]
        my jset visibleCellPositions [[::NullUtil::getInstance] jget NULL_SHORT_ARRAY_ARRAY]
        my jset currentlyVisibleCellPositions [[::NullUtil::getInstance] jget NULL_SHORT_ARRAY_ARRAY]
        my jset ALL_VISIBLE_TILEDLAYER [::SimpleTiledLayer new 0 0 0 0]
        my jset simpleTiledLayer [my jget ALL_VISIBLE_TILEDLAYER]
        my jset paintSimpleTiledLayer [my jget ALL_VISIBLE_TILEDLAYER]
        
        return
    }
    
    
    constructor {} {
        my initDefaults_VisibleCellPositionsSingleton
        next
        my initFields_VisibleCellPositionsSingleton
        [::LocalPlayerBuildingEventHandler::getInstance] addListenerInterface [self]
        [::ScrollMapEventHandler::getInstance] addListenerInterface [self]
    }
    

    method init {simpleTiledLayer} {
        my jset paintSimpleTiledLayer [my jget ALL_VISIBLE_TILEDLAYER]
        my jset currentIndex 0
        set rows [$simpleTiledLayer getRows]
        set columns [$simpleTiledLayer getColumns]
        my jset stationaryVisibleCellPositions [jmatrix 0 {SHORT} $rows $columns]
        my jset visibleCellPositions [jmatrix 0 {SHORT} $rows $columns]
        my jset currentlyVisibleCellPositions [jmatrix 0 {SHORT} $rows $columns]
        my setSimpleTiledLayer $simpleTiledLayer
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onBuildingEvent {event} {
        my jset paintSimpleTiledLayer [my jget simpleTiledLayer]
    }
    

    method onMoveEvent {scrollMapEvent} {
        my move [$scrollMapEvent getDx] [$scrollMapEvent getDy]
    }
    

    method addStationaryCellPositions {list} {
        for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set cellPosition [$list get $index]
            [[my jget stationaryVisibleCellPositions] get [$cellPosition getRow]] postinc [$cellPosition getColumn] 1
        }
    }
    

    method removeStationaryCellPositions {list} {
        for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set cellPosition [$list get $index]
            [[my jget stationaryVisibleCellPositions] get [$cellPosition getRow]] postinc [$cellPosition getColumn] -1
        }
    }
    

    method update {} {
        my variable visibleCellPositions currentlyVisibleCellPositions currentIndex
        if {[expr {$currentIndex == 0}]} {
            set temp $currentlyVisibleCellPositions
            my jset currentlyVisibleCellPositions $visibleCellPositions
            my jset visibleCellPositions $temp
            for {set index [jint [expr {[$visibleCellPositions length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
                for {set index2 [jint [expr {[[$visibleCellPositions get 0] length] - 1}]]} {[expr {$index2 >= 0}]} {jpostincr index2 -1} {
                    {*}[$visibleCellPositions rowCommand $index] set $index2 [{*}[[my jget stationaryVisibleCellPositions] rowCommand $index] get $index2]
                }
            }
        }
        my jpostinc currentIndex 1
        if {[expr {$currentIndex > 10}]} {
            my jset currentIndex 0
        }
    }
    

    method shouldProcess {} {
        if {[expr {[my jget currentIndex] == 0}]} {
            return true
        } else {
            return false
        }
    }
    

    method addCellPositions {list} {
        for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set cellPosition [$list get $index]
            [[my jget visibleCellPositions] get [$cellPosition getRow]] postinc [$cellPosition getColumn] 1
        }
    }
    

    method isVisible {cellPosition} {
        if {[expr {[{*}[[my jget visibleCellPositions] rowCommand [$cellPosition getRow]] get [$cellPosition getColumn]] > 0}]} {
            return true
        } else {
            return false
        }
    }
    

    method move {dx dy} {
        [my getSimpleTiledLayer] moveDXY $dx $dy
    }
    

    method paint {graphics} {
        [my jget paintSimpleTiledLayer] paint $graphics [my jget currentlyVisibleCellPositions]
    }
    

    method setSimpleTiledLayer {simpleTiledLayer} {
        my jset simpleTiledLayer $simpleTiledLayer
    }
    

    method getSimpleTiledLayer {} {
        return [my jget simpleTiledLayer]
    }
}
jregisterclass {org.allbinary.game.input.form.VisibleCellPositionsSingleton} ::VisibleCellPositionsSingleton {::BuildingEventListenerInterface ::ScrollMapEventListenerInterface}

namespace eval ::VisibleCellPositionsSingleton {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::VisibleCellPositionsSingleton new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::VisibleCellPositionsSingleton::staticGet_instance]
    }
}


