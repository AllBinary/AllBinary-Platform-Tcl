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
# package org.allbinary.media.graphics.geography.map.topview

if {[info object isa class ::BasicTopViewGeographicMapCellType]} {
    oo::define ::BasicTopViewGeographicMapCellType superclass ::JObject
} else {
oo::class create ::BasicTopViewGeographicMapCellType {
    superclass ::JObject
}
}

oo::define ::BasicTopViewGeographicMapCellType {
    method initDefaults_BasicTopViewGeographicMapCellType {} {
        my variable logUtil name cost types
        set logUtil {}
        set name {}
        set cost 0
        set types {}
    }
    method initFields_BasicTopViewGeographicMapCellType {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    
    constructor {name types cost} {
        my initDefaults_BasicTopViewGeographicMapCellType
        next
        my initFields_BasicTopViewGeographicMapCellType
        set size [$types size]
        set typeArray [jarray $size 0 {INT}]
        set typeAsInteger {}
        set type 0
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set typeAsInteger [$types get $index]
            set type [junbox $typeAsInteger intValue]
            if {[expr {[[[::GeographicMapCellTypeFactory::getInstance] getGeographicMapCellTypeArray] get $type] eq {}}]} {
                ::RaceTrackGeographicMapCellType new $name $type $cost 0
            } else {
            }
            $typeArray set $index $type
        }
        my jset name $name
        my jset cost $cost
        my jset types $typeArray
    }
    

    method isType {type} {
        return [my hasType [$type getType]]
    }
    

    method hasType {type} {
        my variable types
        set size [$types length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            if {[expr {[$types get $index] == $type}]} {
                return true
            }
        }
        return false
    }
    

    method getTypes {} {
        return [my jget types]
    }
    

    method toString {} {
        my variable types
        set stringMaker [::StringMaker new]
        set size [$types length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            [$stringMaker appendint [$types get $index]] append [[::CommonSeps::getInstance] jget COMMA]
        }
        return [jstr $stringMaker]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType} ::BasicTopViewGeographicMapCellType

namespace eval ::BasicTopViewGeographicMapCellType {
    proc createType {name type cost} {
        set types [::BasicArrayListS new 1]
        $types add $type
        return [::BasicTopViewGeographicMapCellType new $name $types $cost]
    }
}


