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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryTiledLayer}

if {[info object isa class ::AllBinaryJ2METiledLayer]} {
    oo::define ::AllBinaryJ2METiledLayer superclass ::AllBinaryTiledLayer
} else {
oo::class create ::AllBinaryJ2METiledLayer {
    superclass ::AllBinaryTiledLayer
}
}

oo::define ::AllBinaryJ2METiledLayer {
    method initDefaults_AllBinaryJ2METiledLayer {} {
        my jset tiledLayerP {}
        my jset debugColor 0
        my jset font2 {}
    }
    method initFields_AllBinaryJ2METiledLayer {} {
        
        
        my jset font2 [::Font::getFont [::Font::staticGet_FACE_SYSTEM] [::Font::staticGet_STYLE_PLAIN] 4]
        return
    }
    
    constructor {dataId tiledLayer mapTwoDArray debugColor} {
        my initDefaults_AllBinaryJ2METiledLayer
        next $dataId [$tiledLayer getWidth] [$tiledLayer getHeight] [$tiledLayer getCellWidth] [$tiledLayer getCellHeight]
        my initFields_AllBinaryJ2METiledLayer
        my jset tiledLayerP $tiledLayer
        my jset debugColor $debugColor
        my setCells $mapTwoDArray
    }
    

    method paint {graphics} {
        [my jget tiledLayerP] paint $graphics
    }
    

    method paintDebug {graphics} {
        set font [$graphics getFont]
        $graphics setFont [my jget font2]
        $graphics setColor [my jget debugColor]
        set x [[my jget tiledLayerP] getX]
        set y [[my jget tiledLayerP] getY]
        set firstColumn 0
        set firstRow 0
        set totalColumns [[my jget tiledLayerP] getColumns]
        set totalRows [[my jget tiledLayerP] getRows]
        set x0 $x
        set tile 0
        set tileHeight [[my jget tiledLayerP] getCellHeight]
        set tileWidth [[my jget tiledLayerP] getCellWidth]
        set commonSeps [::CommonSeps::getInstance]
        set stringMaker [::StringMaker new]
        for {set rowIndex $firstRow} {[expr {$rowIndex < $totalRows}]} {jpostincr rowIndex 1; set y [jint [expr {$y + $tileHeight}]]} {
            set x $x0
            for {set columnIndex $firstColumn} {[expr {$columnIndex < $totalColumns}]} {jpostincr columnIndex 1; set x [jint [expr {$x + $tileWidth}]]} {
                set tile [[my jget tiledLayerP] getCell $columnIndex $rowIndex]
                if {[expr {$tile < 0}]} {
                    set tile [[my jget tiledLayerP] getAnimatedTile $tile]
                }
                if {[expr {$tile == 0}]} {
                    continue
                }
                jpostincr tile -1
                $stringMaker delete 0 [$stringMaker length]
                $graphics drawString [jstr [[[[[$stringMaker appendint $columnIndex] append [$commonSeps jget COMMA]] appendint $rowIndex] append [$commonSeps jget COLON]] appendint $tile]] [jint [expr {$x + 5}]] [jint [expr {$y + 10}]] 0
            }
        }
        $graphics setFont $font
    }
    

    method moveDXY {dx dy} {
        [my jget tiledLayerP] move $dx $dy
        my [jsupermethod [self class] moveDXY] [expr {-$dx}] [expr {-$dy}]
    }
    
    method setPosition {args} {
        if {[llength $args] == 3} {
            lassign $args x y z
        [my jget tiledLayerP] setPosition $x $y
        my [jsupermethod [self class] setPosition] [expr {-$x}] [expr {-$y}] $z
            return
        }
        return [next {*}$args]
    }
    

    method getTiledLayer {} {
        return [my jget tiledLayerP]
    }
    

    method getCellWidth {} {
        return [[my jget tiledLayerP] getCellWidth]
    }
    

    method getCellHeight {} {
        return [[my jget tiledLayerP] getCellHeight]
    }
    

    method getCell {col row} {
        return [[my jget tiledLayerP] getCell $col $row]
    }
    

    method getColumns {} {
        return [[my jget tiledLayerP] getColumns]
    }
    

    method getRows {} {
        return [[my jget tiledLayerP] getRows]
    }
    

    method setCell {col row index} {
        [my jget tiledLayerP] setCell $col $row $index
    }
    

    method getAnimatedTile {animationTileIndex} {
        return [[my jget tiledLayerP] getAnimatedTile $animationTileIndex]
    }
}
jregisterclass {org.allbinary.game.layer.AllBinaryJ2METiledLayer} ::AllBinaryJ2METiledLayer

namespace eval ::AllBinaryJ2METiledLayer {
}


