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
# package org.allbinary.media.graphics.geography.map.racetrack
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GeographicMapCellType}

if {[info object isa class ::RaceTrackGeographicMapCellType]} {
    oo::define ::RaceTrackGeographicMapCellType superclass ::GeographicMapCellType
} else {
oo::class create ::RaceTrackGeographicMapCellType {
    superclass ::GeographicMapCellType
}
}

oo::define ::RaceTrackGeographicMapCellType {
    method initFields_RaceTrackGeographicMapCellType {} {
        my jset name {}
        my jset travelCost 0
        
        
        return
    }
    

    constructor {name type travelCost reset} {
        next $type $reset
        my initFields_RaceTrackGeographicMapCellType
        my jset name $name
        my jset travelCost $travelCost
    }
    

    method getTravelCost {} {
        return [my jget travelCost]
    }
}

namespace eval ::RaceTrackGeographicMapCellType {
}


