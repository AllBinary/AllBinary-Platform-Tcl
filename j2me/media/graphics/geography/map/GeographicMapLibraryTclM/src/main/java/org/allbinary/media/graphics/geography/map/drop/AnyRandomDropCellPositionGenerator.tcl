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
# package org.allbinary.media.graphics.geography.map.drop
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseDropCellPositionGenerator}

if {[info object isa class ::AnyRandomDropCellPositionGenerator]} {
    oo::define ::AnyRandomDropCellPositionGenerator superclass ::BaseDropCellPositionGenerator
} else {
oo::class create ::AnyRandomDropCellPositionGenerator {
    superclass ::BaseDropCellPositionGenerator
}
}

oo::define ::AnyRandomDropCellPositionGenerator {
    method initDefaults_AnyRandomDropCellPositionGenerator {} {
        my variable list geographicMapInterface
        set list {}
        set geographicMapInterface {}
    }
    method initFields_AnyRandomDropCellPositionGenerator {} {
        my jset list [::BasicArrayListD new]
        my jset geographicMapInterface [[::NullUtil::getInstance] jget NULL_OBJECT]
        return
    }

    constructor {} {
        my initDefaults_AnyRandomDropCellPositionGenerator
        next
        my initFields_AnyRandomDropCellPositionGenerator
    }
    
    method update {args} {
        if {[llength $args] == 2} {
            lassign $args allBinaryGameLayerManager geographicMapInterface
        my jset geographicMapInterface $geographicMapInterface
        set basicGeographicMapCellPositionFactory [$geographicMapInterface getGeographicMapCellPositionFactory]
        set randomFactory [::MyRandomFactory::getInstance]
        set tiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        set total [jint [expr {[$tiledLayer getColumns] * [$tiledLayer getRows]}]]
        set randomColumn 0
        set randomRow 0
        set geographicMapCellPosition {}
        for {set index $total} {[expr {[jpreincr index -1] >= 0}]} {} {
            set randomColumn [$randomFactory getAbsoluteNextInt [$tiledLayer getColumns]]
            set randomRow [$randomFactory getAbsoluteNextInt [$tiledLayer getRows]]
            set geographicMapCellPosition [$basicGeographicMapCellPositionFactory getAt $randomColumn $randomRow]
            if {[my isDropAllowedAt $geographicMapCellPosition]} {
                [my jget list] add $geographicMapCellPosition
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method processTick {allBinaryLayerManager} {
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.drop.AnyRandomDropCellPositionGenerator} ::AnyRandomDropCellPositionGenerator

namespace eval ::AnyRandomDropCellPositionGenerator {
}


