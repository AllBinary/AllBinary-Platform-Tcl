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

if {[info object isa class ::BasicGeographicMapCellPositionFactory]} {
    oo::define ::BasicGeographicMapCellPositionFactory superclass ::JObject
} else {
oo::class create ::BasicGeographicMapCellPositionFactory {
    superclass ::JObject
}
}

oo::define ::BasicGeographicMapCellPositionFactory {
    method initDefaults_BasicGeographicMapCellPositionFactory {} {
        my variable logUtil geographicMapCellPositionArray geographicMapInterface geographicMapCellPositionFactoryInterface columns rows tiledLayer
        set logUtil {}
        set geographicMapCellPositionArray {}
        set geographicMapInterface {}
        set geographicMapCellPositionFactoryInterface {}
        set columns 0
        set rows 0
        set tiledLayer {}
    }
    method initFields_BasicGeographicMapCellPositionFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        return
    }
    
    constructor {geographicMapInterface} {
        my initDefaults_BasicGeographicMapCellPositionFactory
        next
        my initFields_BasicGeographicMapCellPositionFactory
        my jset geographicMapInterface $geographicMapInterface
        my jset geographicMapCellPositionFactoryInterface [[my jget geographicMapInterface] getGeographicMapCellPositionFactoryInterface]
        my jset tiledLayer [[my jget geographicMapInterface] getAllBinaryTiledLayer]
        my jset columns [[my jget tiledLayer] getColumns]
        my jset rows [[my jget tiledLayer] getRows]
        my jset geographicMapCellPositionArray [jarrayof [my jget rows] {jarray [my jget columns] {}}]
        my init
    }
    

    method init {} {
        set tiledLayer [my jget tiledLayer]
        set columns [my getColumns]
        set rows [my getRows]
        set width [$tiledLayer getCellWidth]
        set height [$tiledLayer getCellHeight]
        for {set column 0} {[expr {$column < $columns}]} {jpostincr column 1} {
            for {set row 0} {[expr {$row < $rows}]} {jpostincr row 1} {
                my createInstance $column $row $width $height
            }
        }
    }
    

    method visit {geographicMapCelPositionFactoryInitVisitorInterface} {
        set tiledLayer [my jget tiledLayer]
        set columns [my getColumns]
        set rows [my getRows]
        try {
            set cellPosition {}
            for {set column 0} {[expr {$column < $columns}]} {jpostincr column 1} {
                for {set row 0} {[expr {$row < $rows}]} {jpostincr row 1} {
                    set cellPosition [my getAt $column $row]
                    $geographicMapCelPositionFactoryInitVisitorInterface visit $tiledLayer $cellPosition
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonSeps [::CommonSeps::getInstance]
            [my jget logUtil] put [jstr [[[[[[[::StringMaker new] append [$commonSeps jget BRACKET_OPEN]] appendint $rows] append [$commonSeps jget BRACKET_CLOSE]] append [$commonSeps jget BRACKET_OPEN]] appendint $columns] append [$commonSeps jget BRACKET_CLOSE]]] [self] "visit" $e
            ::error $e
        }
    }
    

    method getAt {i_column i_row} {
        return [{*}[[my jget geographicMapCellPositionArray] rowCommand $i_row] get $i_column]
    }
    

    method getInstance {anotherMapGeographicMapCellPosition} {
        return [my getAt [$anotherMapGeographicMapCellPosition getColumn] [$anotherMapGeographicMapCellPosition getRow]]
    }
    

    method createInstance {i_column i_row width height} {
        my variable geographicMapCellPositionArray
        set cellPositionCanBeNull [{*}[$geographicMapCellPositionArray rowCommand $i_row] get $i_column]
        if {[expr {$cellPositionCanBeNull eq {}}]} {
            set cellPositionCanBeNull [[my jget geographicMapCellPositionFactoryInterface] getInstance [my jget geographicMapInterface] $i_column $i_row [my jget columns] [my jget rows] $width $height]
            {*}[$geographicMapCellPositionArray rowCommand $i_row] set $i_column $cellPositionCanBeNull
        }
        return $cellPositionCanBeNull
    }
    

    method getColumns {} {
        return [my jget columns]
    }
    

    method getRows {} {
        return [my jget rows]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory} ::BasicGeographicMapCellPositionFactory

namespace eval ::BasicGeographicMapCellPositionFactory {
}


