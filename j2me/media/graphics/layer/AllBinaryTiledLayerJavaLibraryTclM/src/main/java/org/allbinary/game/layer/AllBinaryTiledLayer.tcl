# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Layer}

if {[info object isa class ::AllBinaryTiledLayer]} {
    oo::define ::AllBinaryTiledLayer superclass ::Layer
} else {
oo::class create ::AllBinaryTiledLayer {
    superclass ::Layer
}
}

oo::define ::AllBinaryTiledLayer {
    method initDefaults_AllBinaryTiledLayer {} {
        my variable cellWidth cellHeight halfWidth halfHeight halfCellWidth halfCellHeight dataId
        set cellWidth 0
        set cellHeight 0
        set halfWidth 0
        set halfHeight 0
        set halfCellWidth 0
        set halfCellHeight 0
        set dataId {}
    }
    method initFields_AllBinaryTiledLayer {} {
        
        
        
        
        
        
        
        return
    }
    
    constructor {dataId width height cellWidth cellHeight} {
        my initDefaults_AllBinaryTiledLayer
        next 0 0
        my jset dataId $dataId
        my setLayerWidth $width
        my setLayerHeight $height
        my [jsupermethod [self class] setPosition] 0 0 0
        my jset cellWidth $cellWidth
        my jset cellHeight $cellHeight
        my jset halfWidth [expr {[my getWidth] >> 1}]
        my jset halfHeight [expr {[my getHeight] >> 1}]
        my jset halfCellWidth [expr {$cellWidth >> 1}]
        my jset halfCellHeight [expr {$cellHeight >> 1}]
    }
    

    method setCells {mapTwoDArray} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Start: r: "
        $stringBuffer appendint [$mapTwoDArray length]
        $stringBuffer append " c: "
        $stringBuffer appendint [[$mapTwoDArray get 0] length]
        $stringBuffer append " rows: "
        $stringBuffer appendint [my getRows]
        $stringBuffer append " columns: "
        $stringBuffer appendint [my getColumns]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "setCells"
        set rows [my getRows]
        set columns [my getColumns]
        for {set col 0} {[expr {$col < $columns}]} {jpostincr col 1} {
            for {set row 0} {[expr {$row < $rows}]} {jpostincr row 1} {
                my setCell $col $row [{*}[$mapTwoDArray rowCommand $row] get $col]
            }
        }
    }
    

    method updateCells {mapTwoDArray fromTileId toTileId} {
        set rows [my getRows]
        set columns [my getColumns]
        for {set col 0} {[expr {$col < $columns}]} {jpostincr col 1} {
            for {set row 0} {[expr {$row < $rows}]} {jpostincr row 1} {
                if {[expr {$fromTileId == [{*}[$mapTwoDArray rowCommand $row] get $col]}]} {
                    {*}[$mapTwoDArray rowCommand $row] set $col $toTileId
                    my setCell $col $row [{*}[$mapTwoDArray rowCommand $row] get $col]
                }
            }
        }
    }
    

    method getName {} {
        return [jclassname [self]]
    }
    

    method paint {graphics} {
    }
    

    method paintThreed {graphics} {
    }
    

    method getX2 {} {
        return [expr {[my jget x] + [my getWidth]}]
    }
    

    method getY2 {} {
        return [expr {[my jget y] + [my getHeight]}]
    }
    

    method getZ2 {} {
        return [jint [expr {[my jget z] + [my getDepth]}]]
    }
    

    method getCellWidth {} {
        return [my jget cellWidth]
    }
    

    method getCellHeight {} {
        return [my jget cellHeight]
    }
    

    method getCell {col row} {
        return [expr {-1}]
    }
    

    method getColumns {} {
        return [expr {-1}]
    }
    

    method getRows {} {
        return [expr {-1}]
    }
    

    method setCell {col row tileIndex} {
    }
    

    method getHalfWidth {} {
        return [my jget halfWidth]
    }
    

    method getHalfHeight {} {
        return [my jget halfHeight]
    }
    

    method getDataId {} {
        return [my jget dataId]
    }
    

    method getHalfCellWidth {} {
        return [my jget halfCellWidth]
    }
    

    method getHalfCellHeight {} {
        return [my jget halfCellHeight]
    }
    

    method isOnTileLayer {column row} {
        if {[expr {[expr {[expr {[expr {[my getColumns] > $column}] && [expr {[my getRows] > $row}]}] && [expr {$row >= 0}]}] && [expr {$column >= 0}]}]} {
            return true
        } else {
            return false
        }
    }
    

    method getAnimatedTile {animationTileIndex} {
        return $animationTileIndex
    }
}
jregisterclass {org.allbinary.game.layer.AllBinaryTiledLayer} ::AllBinaryTiledLayer {::NamedInterface ::PaintableInterface}

namespace eval ::AllBinaryTiledLayer {
}


