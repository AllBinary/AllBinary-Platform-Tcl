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

if {[info object isa class ::BasePathFindingInfoFactory]} {
    oo::define ::BasePathFindingInfoFactory superclass ::JObject
} else {
oo::class create ::BasePathFindingInfoFactory {
    superclass ::JObject
}
}

oo::define ::BasePathFindingInfoFactory {
    method initDefaults_BasePathFindingInfoFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_BasePathFindingInfoFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_BasePathFindingInfoFactory
        next
        my initFields_BasePathFindingInfoFactory
    }
    

    method init {geographicMapInterface pathFindingInfo mapArray} {
        
        [$geographicMapInterface getGeographicMapCellPositionFactory] visit [::BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor new [self] $geographicMapInterface $pathFindingInfo $mapArray]
    }
    

    method addStartPathFindingNode {pathFindingInfo startGeographicMapCellPosition} {
        $pathFindingInfo addStartPathFindingNode [::PathFindingNode new [[::NullUtil::getInstance] jget NULL_OBJECT] $startGeographicMapCellPosition]
    }
    

    method addEndPathFindingNode {pathFindingInfo endGeographicMapCellPosition} {
        $pathFindingInfo addEndPathFindingNode [::PathFindingNode new [[::NullUtil::getInstance] jget NULL_OBJECT] $endGeographicMapCellPosition]
    }
    

    method getInstancePathFindingInfo {geographicMapInterface graphArray} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory} ::BasePathFindingInfoFactory

namespace eval ::BasePathFindingInfoFactory {
}

if {[info object isa class ::BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor]} {
    oo::define ::BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor superclass ::JObject
} else {
oo::class create ::BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor {
    superclass ::JObject
}
}

oo::define ::BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor {
    method initDefaults_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor {} {
        my variable startLineId finishLineId pathFindingInfoFactory geographicMapInterface pathFindingInfo mapArray
        set startLineId 0
        set finishLineId 0
        set pathFindingInfoFactory {}
        set geographicMapInterface {}
        set pathFindingInfo {}
        set mapArray {}
    }
    method initFields_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor {} {
                
                
                
                
                
                
        return
    }
            
    constructor {pathFindingInfoFactory geographicMapInterface pathFindingInfo mapArray} {
        my initDefaults_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor
        next
                my jset pathFindingInfoFactory $pathFindingInfoFactory
                my jset geographicMapInterface $geographicMapInterface
                my jset pathFindingInfo $pathFindingInfo
                my jset mapArray $mapArray
                set raceTrackGeographicMapCellTypeFactory [$geographicMapInterface getGeographicMapCellTypeFactory]
                my jset startLineId [$raceTrackGeographicMapCellTypeFactory getStartType]
                my jset finishLineId [$raceTrackGeographicMapCellTypeFactory getEndType]
            }
            

            method visit {tiledLayer cellPosition} {
                set row [$cellPosition getRow]
                set column [$cellPosition getColumn]
                try {
                    set cellTypeId [{*}[[my jget mapArray] rowCommand $row] get $column]
                    set geographicCellType [[my jget geographicMapInterface] getCellTypeFromMapCellTypeInt $cellTypeId]
                    if {[expr {$geographicCellType == [my jget startLineId]}]} {
                        [my jget pathFindingInfoFactory] addStartPathFindingNode [my jget pathFindingInfo] $cellPosition
                    }
                    if {[expr {$geographicCellType == [my jget finishLineId]}]} {
                        if {[expr {$geographicCellType == [my jget startLineId]}]} {
                            [my jget pathFindingInfoFactory] addEndPathFindingNode [my jget pathFindingInfo] [[[my jget geographicMapInterface] getGeographicMapCellPositionFactoryInterface] getInstance [my jget geographicMapInterface] [$cellPosition getColumn] [$cellPosition getRow] [$tiledLayer getColumns] [$tiledLayer getRows] [$tiledLayer getCellWidth] [$tiledLayer getCellHeight]]
                        } else {
                            [my jget pathFindingInfoFactory] addEndPathFindingNode [my jget pathFindingInfo] $cellPosition
                        }
                    }
                    set raceTrackGeographicMapCellTypeFactory [[my jget geographicMapInterface] getGeographicMapCellTypeFactory]
                    set geographicMapCellTypeFactory [::GeographicMapCellTypeFactory::getInstance]
                    if {[$raceTrackGeographicMapCellTypeFactory isPath [$geographicMapCellTypeFactory get $geographicCellType]]} {
                        [::RaceTrackRoadsGeographicMapCellHistoryFactory::getInstance] track $cellPosition
                    } else {
                    }
                } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                    set commonSeps [::CommonSeps::getInstance]
                    [[my jget pathFindingInfoFactory] jget logUtil] put [jstr [[[[[[[[[[[[::StringMaker new] append [$commonSeps jget BRACKET_OPEN]] appendint $row] append [$commonSeps jget BRACKET_CLOSE]] append [$commonSeps jget BRACKET_OPEN]] appendint $column] append "\] in \["] appendint [[my jget mapArray] length]] append [$commonSeps jget BRACKET_CLOSE]] append [$commonSeps jget BRACKET_OPEN]] appendint [[[my jget mapArray] get 0] length]] append [$commonSeps jget BRACKET_CLOSE]]] [self] "visit" $e
                    ::error $e
                }
            }
}
jregisterclass {org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor} ::BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor {::GeographicMapCellPositionFactoryInitVisitorInterface}

namespace eval ::BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor {
}


