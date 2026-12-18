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
# package org.allbinary.game.media.graphics.geography.map.racetrack
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasePathFindingInfoFactory}

if {[info object isa class ::PathFindingInfoFactory]} {
    oo::define ::PathFindingInfoFactory superclass ::BasePathFindingInfoFactory
} else {
oo::class create ::PathFindingInfoFactory {
    superclass ::BasePathFindingInfoFactory
}
}

oo::define ::PathFindingInfoFactory {
    method initDefaults_PathFindingInfoFactory {} {
    }
    method initFields_PathFindingInfoFactory {} {
        return
    }
    
    
    constructor {} {
        next
    }
    

    method getInstancePathFindingInfo {geographicMapInterface graphArray} {
        set commonStrings [::CommonStrings::getInstance]
        ::PreLogUtil::put [$commonStrings jget START] [self] [$commonStrings jget GET_INSTANCE]
        set pathFindingInfo [::PathFindingInfo new [::PathFindingNodeCostInfoFactoryBase new] [::BasicArrayListS new 1] [::BasicArrayListS new 1]]
        [::RaceTrackRoadsGeographicMapCellHistoryFactory::getInstance] init
        my init $geographicMapInterface $pathFindingInfo $graphArray
        return $pathFindingInfo
    }
}
jregisterclass {org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory} ::PathFindingInfoFactory

namespace eval ::PathFindingInfoFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PathFindingInfoFactory new]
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
        return [::PathFindingInfoFactory::staticGet_instance]
    }
}


