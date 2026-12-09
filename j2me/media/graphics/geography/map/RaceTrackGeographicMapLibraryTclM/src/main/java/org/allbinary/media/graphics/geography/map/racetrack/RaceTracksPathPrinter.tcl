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

if {[info object isa class ::RaceTracksPathPrinter]} {
    oo::define ::RaceTracksPathPrinter superclass ::JObject
} else {
oo::class create ::RaceTracksPathPrinter {
    superclass ::JObject
}
}

oo::define ::RaceTracksPathPrinter {
    method initDefaults_RaceTracksPathPrinter {} {
    }
    method initFields_RaceTracksPathPrinter {} {
        return
    }

    constructor {} {
        my initDefaults_RaceTracksPathPrinter
        next
        my initFields_RaceTracksPathPrinter
    }
    

    method printPath {list} {
        set size [$list size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set anyType [$list get $index]
            ::PreLogUtil::put [jstr [[[[::StringMaker new] append "pathList.add(cellPositionFactory.getInstance"] append [jstr $anyType]] append ");"]] [self] "printPath"
        }
    }
    

    method printPaths {list} {
        set size [$list size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            puts [jstr [jstr [[[[::StringMaker new] append " Path "] appendint $index] append [[::CommonLabels::getInstance] jget COLON_SEP]]]]
            my printPath [$list get $index]
        }
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.RaceTracksPathPrinter} ::RaceTracksPathPrinter

namespace eval ::RaceTracksPathPrinter {
}


