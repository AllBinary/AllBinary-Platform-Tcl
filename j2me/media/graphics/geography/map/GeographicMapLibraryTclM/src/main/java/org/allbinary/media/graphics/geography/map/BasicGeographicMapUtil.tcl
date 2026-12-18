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

if {[info object isa class ::BasicGeographicMapUtil]} {
    oo::define ::BasicGeographicMapUtil superclass ::JObject
} else {
oo::class create ::BasicGeographicMapUtil {
    superclass ::JObject
}
}

oo::define ::BasicGeographicMapUtil {
    method initDefaults_BasicGeographicMapUtil {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_BasicGeographicMapUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_BasicGeographicMapUtil
        next
        my initFields_BasicGeographicMapUtil
    }
    
    

    method getBorderingRow {direction oldGeographicMapCellPosition} {
        set LOCATION_CHANGE 1
        set switchSelector $direction
        if {$switchSelector == 0} {
                return [$oldGeographicMapCellPosition getRow]
        } elseif {$switchSelector == 1} {
                return [$oldGeographicMapCellPosition getRow]
        } elseif {$switchSelector == 2} {
                return [jint [expr {[$oldGeographicMapCellPosition getRow] + $LOCATION_CHANGE}]]
        } elseif {$switchSelector == 3} {
                return [jint [expr {[$oldGeographicMapCellPosition getRow] - $LOCATION_CHANGE}]]
        } else {
                ::error [jexception Exception "Only Four Directions"]
        }
    }
    

    method getBorderingColumn {direction oldGeographicMapCellPosition} {
        set LOCATION_CHANGE 1
        set switchSelector $direction
        if {$switchSelector == 0} {
                return [jint [expr {[$oldGeographicMapCellPosition getColumn] - $LOCATION_CHANGE}]]
        } elseif {$switchSelector == 1} {
                return [jint [expr {[$oldGeographicMapCellPosition getColumn] + $LOCATION_CHANGE}]]
        } elseif {$switchSelector == 2} {
                return [$oldGeographicMapCellPosition getColumn]
        } elseif {$switchSelector == 3} {
                return [$oldGeographicMapCellPosition getColumn]
        } else {
                ::error [jexception Exception "Only Four Directions"]
        }
    }
    

    method isSameCellPosition {fromGeographicMapCellPosition toGeographicMapCellPosition} {
        set fromColumn [$fromGeographicMapCellPosition getColumn]
        set fromRow [$fromGeographicMapCellPosition getRow]
        set goColumn [$toGeographicMapCellPosition getColumn]
        set goRow [$toGeographicMapCellPosition getRow]
        if {[expr {[expr {$fromColumn == $goColumn}] && [expr {$fromRow == $goRow}]}]} {
            return true
        } else {
            return false
        }
    }
    

    method createAllBinaryTiledLayerArray {geographicMapInterfaceArray} {
        set tiledLayerArray [jarray [$geographicMapInterfaceArray length] {} {ClassOrInterfaceType}]
        return [my getAllBinaryTiledLayerArray $geographicMapInterfaceArray $tiledLayerArray 0]
    }
    

    method getAllBinaryTiledLayerArray {geographicMapInterfaceArray tiledLayerArray startIndex} {
        set geographicMapInterface {}
        set size [$geographicMapInterfaceArray length]
        set count 0
        for {set index [jint [expr {$size + $startIndex}]]} {[expr {[jpreincr index -1] >= $startIndex}]} {} {
            set geographicMapInterface [$geographicMapInterfaceArray get $index]
            $tiledLayerArray set [jpostincr count 1] [$geographicMapInterface getAllBinaryTiledLayer]
        }
        return $tiledLayerArray
    }
    

    method move {geographicMapInterfaceArray dx dy} {
        set geographicMapInterface {}
        set size [$geographicMapInterfaceArray length]
        for {set index $size} {[expr {[jpreincr index -1] >= 0}]} {} {
            set geographicMapInterface [$geographicMapInterfaceArray get $index]
            [$geographicMapInterface getAllBinaryTiledLayer] moveDXY $dx $dy
        }
    }
    

    method setPosition {geographicMapInterfaceArray x y} {
        set geographicMapInterface {}
        set size [$geographicMapInterfaceArray length]
        for {set index $size} {[expr {[jpreincr index -1] >= 0}]} {} {
            set geographicMapInterface [$geographicMapInterfaceArray get $index]
            [$geographicMapInterface getAllBinaryTiledLayer] setPosition $x $y [[$geographicMapInterface getAllBinaryTiledLayer] getZP]
        }
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil} ::BasicGeographicMapUtil

namespace eval ::BasicGeographicMapUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BasicGeographicMapUtil new]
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
        return [::BasicGeographicMapUtil::staticGet_instance]
    }
}


