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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RaceTracksPathPrinter}

if {[info object isa class ::DynamicRaceTracksPathPrinter]} {
    oo::define ::DynamicRaceTracksPathPrinter superclass ::RaceTracksPathPrinter
} else {
oo::class create ::DynamicRaceTracksPathPrinter {
    superclass ::RaceTracksPathPrinter
}
}

oo::define ::DynamicRaceTracksPathPrinter {
    method initDefaults_DynamicRaceTracksPathPrinter {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_DynamicRaceTracksPathPrinter {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_DynamicRaceTracksPathPrinter
        next
        my initFields_DynamicRaceTracksPathPrinter
    }
    

    method printAllPaths {raceTrackGeographicMapInterfaceFactoryInterface pathFindingInfo size} {
        try {
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set geographicMapInterface [$raceTrackGeographicMapInterfaceFactoryInterface getTrackInstance [[::SmallIntegerSingletonFactory::getInstance] getAt $index]]
                set list [[::PathGenerator::getInstance] createList $geographicMapInterface [::RaceTrackRoadsGeographicMapCellHistoryFactory::getInstance] $pathFindingInfo 10]
                puts [jstr [string cat "Track " [jstr $index]]]
                my printPaths $list
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget PROCESS] $e
        }
    }
}
jregisterclass {org.allbinary.game.media.graphics.geography.map.racetrack.DynamicRaceTracksPathPrinter} ::DynamicRaceTracksPathPrinter

namespace eval ::DynamicRaceTracksPathPrinter {
}


