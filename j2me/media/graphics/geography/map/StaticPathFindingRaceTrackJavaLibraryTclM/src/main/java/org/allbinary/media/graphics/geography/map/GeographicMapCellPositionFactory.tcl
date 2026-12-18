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
# package org.allbinary.media.graphics.geography.map
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GeographicMapCellPositionBaseFactory}

if {[info object isa class ::GeographicMapCellPositionFactory]} {
    oo::define ::GeographicMapCellPositionFactory superclass ::GeographicMapCellPositionBaseFactory
} else {
oo::class create ::GeographicMapCellPositionFactory {
    superclass ::GeographicMapCellPositionBaseFactory
}
}

oo::define ::GeographicMapCellPositionFactory {
    method initDefaults_GeographicMapCellPositionFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_GeographicMapCellPositionFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_GeographicMapCellPositionFactory
        next
        my initFields_GeographicMapCellPositionFactory
    }
    
    method getInstance {args} {
        if {[llength $args] == 1} {
            lassign $args geographicMapInterface
        my variable logUtil
        set commonStrings [::CommonStrings::getInstance]
        set allBinaryTiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        set geographicMapCellPositionFactoryCanBeNull [[::GeographicMapCellPositionFactory::staticGet_hashtable] get [$allBinaryTiledLayer getDataId]]
        if {[expr {$geographicMapCellPositionFactoryCanBeNull eq {}}]} {
            $logUtil putF [jstr [[[::StringMaker new] append "Creating GeographicMapCellPositionFactory for TileLayer: "] appendint [junbox [$allBinaryTiledLayer getDataId] intValue]]] [self] [$commonStrings jget GET_INSTANCE]
            set geographicMapCellPositionFactoryCanBeNull [::BasicGeographicMapCellPositionFactory new $geographicMapInterface]
            [::GeographicMapCellPositionFactory::staticGet_hashtable] put [$allBinaryTiledLayer getDataId] $geographicMapCellPositionFactoryCanBeNull
            return $geographicMapCellPositionFactoryCanBeNull
        } else {
            $logUtil putF [jstr [[[::StringMaker new] append "Reusing GeographicMapCellPositionFactory for TileLayer: "] appendint [junbox [$allBinaryTiledLayer getDataId] intValue]]] [self] [$commonStrings jget GET_INSTANCE]
            return $geographicMapCellPositionFactoryCanBeNull
        }
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactory} ::GeographicMapCellPositionFactory

namespace eval ::GeographicMapCellPositionFactory {
    variable hashtableValue {}
    variable hashtableSet 0
    proc staticGet_hashtable {} {
        variable hashtableValue
        variable hashtableSet
        if {!$hashtableSet} {
            set hashtableSet 1
            set hashtableValue [[::StdUtil::getInstance] createHashtable]
        }
        return $hashtableValue
    }
    proc staticSet_hashtable {value} {
        variable hashtableValue
        variable hashtableSet
        set hashtableSet 1
        set hashtableValue $value
    }
    proc getHashtable {} {
        return [::GeographicMapCellPositionFactory::staticGet_hashtable]
    }
}


