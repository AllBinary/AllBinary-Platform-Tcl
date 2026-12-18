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
# package org.allbinary.media.graphics.geography.pathfinding

if {[info object isa class ::StaticPathGenerator]} {
    oo::define ::StaticPathGenerator superclass ::JObject
} else {
oo::class create ::StaticPathGenerator {
    superclass ::JObject
}
}

oo::define ::StaticPathGenerator {
    method initDefaults_StaticPathGenerator {} {
        my variable logUtil basicArrayListUtil
        set logUtil {}
        set basicArrayListUtil {}
    }
    method initFields_StaticPathGenerator {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicArrayListUtil [::BasicArrayListUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_StaticPathGenerator
        next
        my initFields_StaticPathGenerator
        ::PreLogUtil::put "Using Static Path Finding" [self] [[::CommonStrings::getInstance] jget CONSTRUCTOR]
    }
    

    method init {geographicMapInterface totalPaths} {
    }
    

    method getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList {geographicMapCellPositionFactory pathList} {
        set list [::BasicArrayListD new]
        set size [$pathList size]
        set basicGeographicMapCellPosition {}
        set geographicMapCellPosition {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set basicGeographicMapCellPosition [$pathList get $index]
            set geographicMapCellPosition [$geographicMapCellPositionFactory getAt [$basicGeographicMapCellPosition getColumn] [$basicGeographicMapCellPosition getRow]]
            $list add $geographicMapCellPosition
        }
        return $list
    }
    

    method createList {geographicMapInterface geographicMapCellHistory pathFindingInfo totalPaths} {
        my variable logUtil
        set commonStrings [::CommonStrings::getInstance]
        try {
            set pathCacheFactory [::PathCacheFactory::getInstance]
            set mapIdInteger [[$geographicMapInterface getAllBinaryTiledLayer] getDataId]
            set list [$pathCacheFactory getOrCreate $mapIdInteger]
            if {[expr {$list eq [[my jget basicArrayListUtil] getImmutableInstance]}]} {
                set list [::BasicArrayListD new]
                set smallIntegerSingletonFactory [::SmallIntegerSingletonFactory::getInstance]
                set geographicMapCellPositionFactory [$geographicMapInterface getGeographicMapCellPositionFactory]
                set id [jint [expr {[[::PathData::getInstance] jget OFFSET] + [junbox $mapIdInteger intValue]}]]
                set basicList [$pathCacheFactory getOrCreate [$smallIntegerSingletonFactory getAt $id]]
                set size [$basicList size]
                set pathList {}
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set pathList [my getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList $geographicMapCellPositionFactory [$basicList get $index]]
                    $list add $pathList
                }
                $pathCacheFactory add $mapIdInteger $list
                $pathCacheFactory remove [$smallIntegerSingletonFactory getAt $id]
            }
            $logUtil putF [jstr [[[::StringMaker new] append "Using Cached Path(s): "] append [[::StringUtil::getInstance] toString1 $list]]] [self] [$commonStrings jget GET_INSTANCE]
            return $list
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
            return [::BasicArrayListD new]
        }
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.StaticPathGenerator} ::StaticPathGenerator {::PathGeneratorInterface}

namespace eval ::StaticPathGenerator {
}


