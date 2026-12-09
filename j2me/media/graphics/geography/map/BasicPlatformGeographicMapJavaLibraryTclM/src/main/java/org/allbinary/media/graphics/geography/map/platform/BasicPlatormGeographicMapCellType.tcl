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
# package org.allbinary.media.graphics.geography.map.platform

if {[info object isa class ::BasicPlatormGeographicMapCellType]} {
    oo::define ::BasicPlatormGeographicMapCellType superclass ::JObject
} else {
oo::class create ::BasicPlatormGeographicMapCellType {
    superclass ::JObject
}
}

oo::define ::BasicPlatormGeographicMapCellType {
    method initDefaults_BasicPlatormGeographicMapCellType {} {
        my jset types {}
    }
    method initFields_BasicPlatormGeographicMapCellType {} {
        
        return
    }
    
    
    constructor {types} {
        my initDefaults_BasicPlatormGeographicMapCellType
        next
        my initFields_BasicPlatormGeographicMapCellType
        set size [$types size]
        set typeArray [jarray $size 0 {INT}]
        set typeAsInteger {}
        set type 0
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set typeAsInteger [$types get $index]
            set type [junbox $typeAsInteger intValue]
            ::GeographicMapCellType new $type 0
            $typeArray set $index $type
        }
        my jset types $typeArray
    }
    

    method isType {type} {
        return [my hasType [$type getType]]
    }
    

    method hasType {type} {
        set size [[my jget types] length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            if {[expr {[[my jget types] get $index] == $type}]} {
                return true
            }
        }
        return false
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellType} ::BasicPlatormGeographicMapCellType

namespace eval ::BasicPlatormGeographicMapCellType {
    proc createType {type} {
        set types [::BasicArrayListS new 1]
        $types add [[::SmallIntegerSingletonFactory::getInstance] getAt $type]
        set basicPlatormGeographicMapCellType [::BasicPlatormGeographicMapCellType new $types]
        return $basicPlatormGeographicMapCellType
    }
}


