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

if {[info object isa class ::FinalPositionRaceTrackFactory]} {
    oo::define ::FinalPositionRaceTrackFactory superclass ::JObject
} else {
oo::class create ::FinalPositionRaceTrackFactory {
    superclass ::JObject
}
}

oo::define ::FinalPositionRaceTrackFactory {
    method initDefaults_FinalPositionRaceTrackFactory {} {
    }
    method initFields_FinalPositionRaceTrackFactory {} {
        return
    }
    
    constructor {} {
        my initDefaults_FinalPositionRaceTrackFactory
        next
        my initFields_FinalPositionRaceTrackFactory
    }
    
    
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.FinalPositionRaceTrackFactory} ::FinalPositionRaceTrackFactory

namespace eval ::FinalPositionRaceTrackFactory {
    variable FIRST_POSITIONValue {}
    variable FIRST_POSITIONSet 0
    proc staticGet_FIRST_POSITION {} {
        variable FIRST_POSITIONValue
        variable FIRST_POSITIONSet
        if {!$FIRST_POSITIONSet} {
            set FIRST_POSITIONSet 1
            set FIRST_POSITIONValue 1
        }
        return $FIRST_POSITIONValue
    }
    proc staticSet_FIRST_POSITION {value} {
        variable FIRST_POSITIONValue
        variable FIRST_POSITIONSet
        set FIRST_POSITIONSet 1
        set FIRST_POSITIONValue $value
    }
    variable indexValue {}
    variable indexSet 0
    proc staticGet_index {} {
        variable indexValue
        variable indexSet
        if {!$indexSet} {
            set indexSet 1
            set indexValue [::FinalPositionRaceTrackFactory::staticGet_FIRST_POSITION]
        }
        return $indexValue
    }
    proc staticSet_index {value} {
        variable indexValue
        variable indexSet
        set indexSet 1
        set indexValue $value
    }
    proc getInstance {} {
        return [jstaticinc ::FinalPositionRaceTrackFactory index 1 true]
    }
    proc reset {} {
        ::FinalPositionRaceTrackFactory::staticSet_index [::FinalPositionRaceTrackFactory::staticGet_FIRST_POSITION]
    }
}


