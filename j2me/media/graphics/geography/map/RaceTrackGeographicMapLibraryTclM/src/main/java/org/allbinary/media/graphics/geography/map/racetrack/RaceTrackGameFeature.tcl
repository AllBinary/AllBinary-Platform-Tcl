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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GameFeature}

if {[info object isa class ::RaceTrackGameFeature]} {
    oo::define ::RaceTrackGameFeature superclass ::GameFeature
} else {
oo::class create ::RaceTrackGameFeature {
    superclass ::GameFeature
}
}

oo::define ::RaceTrackGameFeature {
    method initDefaults_RaceTrackGameFeature {} {
    }
    method initFields_RaceTrackGameFeature {} {
        return
    }
    
    constructor {name} {
        my initDefaults_RaceTrackGameFeature
        next $name
        my initFields_RaceTrackGameFeature
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGameFeature} ::RaceTrackGameFeature

namespace eval ::RaceTrackGameFeature {
    variable MINI_MAPValue {}
    variable MINI_MAPSet 0
    proc staticGet_MINI_MAP {} {
        variable MINI_MAPValue
        variable MINI_MAPSet
        if {!$MINI_MAPSet} {
            set MINI_MAPSet 1
            set MINI_MAPValue [::RaceTrackGameFeature new "Mini Map"]
        }
        return $MINI_MAPValue
    }
    proc staticSet_MINI_MAP {value} {
        variable MINI_MAPValue
        variable MINI_MAPSet
        set MINI_MAPSet 1
        set MINI_MAPValue $value
    }
    variable AUTO_FINISH_AIValue {}
    variable AUTO_FINISH_AISet 0
    proc staticGet_AUTO_FINISH_AI {} {
        variable AUTO_FINISH_AIValue
        variable AUTO_FINISH_AISet
        if {!$AUTO_FINISH_AISet} {
            set AUTO_FINISH_AISet 1
            set AUTO_FINISH_AIValue [::RaceTrackGameFeature new "Auto Finish AI"]
        }
        return $AUTO_FINISH_AIValue
    }
    proc staticSet_AUTO_FINISH_AI {value} {
        variable AUTO_FINISH_AIValue
        variable AUTO_FINISH_AISet
        set AUTO_FINISH_AISet 1
        set AUTO_FINISH_AIValue $value
    }
}


