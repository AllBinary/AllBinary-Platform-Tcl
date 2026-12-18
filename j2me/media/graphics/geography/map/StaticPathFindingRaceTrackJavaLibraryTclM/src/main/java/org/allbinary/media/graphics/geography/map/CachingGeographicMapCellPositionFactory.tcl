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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicGeographicMapCellPositionFactory}

if {[info object isa class ::CachingGeographicMapCellPositionFactory]} {
    oo::define ::CachingGeographicMapCellPositionFactory superclass ::BasicGeographicMapCellPositionFactory
} else {
oo::class create ::CachingGeographicMapCellPositionFactory {
    superclass ::BasicGeographicMapCellPositionFactory
}
}

oo::define ::CachingGeographicMapCellPositionFactory {
    method initDefaults_CachingGeographicMapCellPositionFactory {} {
    }
    method initFields_CachingGeographicMapCellPositionFactory {} {
        return
    }
    
    constructor {geographicMapInterface} {
        next $geographicMapInterface
    }
    

    method createInstance {i_column i_row width height} {
        set hashtable [::GeographicMapCellPositionFactory::getHashtable]
        set cellPositionKey [::CellPosition::toStringColRow $i_column $i_row]
        set cellPositionCanBeNull [$hashtable get $cellPositionKey]
        if {[expr {$cellPositionCanBeNull eq {}}]} {
            set cellPositionCanBeNull [[my jget geographicMapCellPositionFactoryInterface] getInstance [my jget geographicMapInterface] $i_column $i_row [my getColumns] [my getRows] $width $height]
            {*}[[my jget geographicMapCellPositionArray] rowCommand $i_row] set $i_column $cellPositionCanBeNull
            $hashtable put $cellPositionKey $cellPositionCanBeNull
        }
        return $cellPositionCanBeNull
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.CachingGeographicMapCellPositionFactory} ::CachingGeographicMapCellPositionFactory

namespace eval ::CachingGeographicMapCellPositionFactory {
}


