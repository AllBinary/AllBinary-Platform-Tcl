# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.behavior.topview
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GeographicMapTopViewLayerBehavior}

if {[info object isa class ::GeographicMapTopViewGameLayerBehavior2]} {
    oo::define ::GeographicMapTopViewGameLayerBehavior2 superclass ::GeographicMapTopViewLayerBehavior
} else {
oo::class create ::GeographicMapTopViewGameLayerBehavior2 {
    superclass ::GeographicMapTopViewLayerBehavior
}
}

oo::define ::GeographicMapTopViewGameLayerBehavior2 {
    method initDefaults_GeographicMapTopViewGameLayerBehavior2 {} {
        my variable gravityUtil geographicMapBehavior autoStepBlocks offsetY previousGeographicMapCellPosition
        set gravityUtil {}
        set geographicMapBehavior {}
        set autoStepBlocks false
        set offsetY 0
        set previousGeographicMapCellPosition {}
    }
    method initFields_GeographicMapTopViewGameLayerBehavior2 {} {
        my jset gravityUtil [::GravityUtil::getInstance]
        my jset geographicMapBehavior [::MultiGeographicMapBehavior new]
        
        
        my jset previousGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        return
    }
    
    constructor {maxGravityActionIndex autoStepBlocks offsetY} {
        my initDefaults_GeographicMapTopViewGameLayerBehavior2
        next $maxGravityActionIndex
        my initFields_GeographicMapTopViewGameLayerBehavior2
        my jset autoStepBlocks $autoStepBlocks
        my jset offsetY $offsetY
    }
    
    method gravity {args} {
        if {[llength $args] == 4} {
            lassign $args velocityProperties geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition
        my variable gravityUtil
        if {[expr {$geographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
            [my jget geographicMapBehavior] getCellTypeAt $geographicMapInterfaceArray $geographicMapCellTypeArray $geographicMapCellPosition
            set hasSolidBlock [my hasSolidBlock $geographicMapInterfaceArray $geographicMapCellTypeArray]
            if {[expr {!$hasSolidBlock}]} {
                $gravityUtil process $velocityProperties [$gravityUtil jget GAME_GRAVITY_VELOCITY]
                $velocityProperties limitXYToForwardAndReverseMaxVelocity
                my gravity
            } else {
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method getPositionTopLeft {geographicMapInterfaceArray layer x y} {
        set xCellPosition [jint [expr {[$layer getXP] + [expr {-$x}]}]]
        set yCellPosition [jint [expr {[$layer getYP] + [expr {-$y}]}]]
        return [[$geographicMapInterfaceArray get 0] getCellPositionAtXYNoThrow $xCellPosition $yCellPosition]
    }
    

    method getPositionTopRight {geographicMapInterfaceArray layer x y} {
        set xCellPosition [jint [expr {[jint [expr {[$layer getXP] + [expr {-$x}]}]] + [$layer getWidth]}]]
        set yCellPosition [jint [expr {[$layer getYP] + [expr {-$y}]}]]
        return [[$geographicMapInterfaceArray get 0] getCellPositionAtXYNoThrow $xCellPosition $yCellPosition]
    }
    

    method getPositionBottomLeft {geographicMapInterfaceArray layer x y} {
        set xCellPosition [jint [expr {[$layer getXP] + [expr {-$x}]}]]
        set yCellPosition [jint [expr {[jint [expr {[$layer getYP] + [expr {-$y}]}]] + [$layer getHeight]}]]
        return [[$geographicMapInterfaceArray get 0] getCellPositionAtXYNoThrow $xCellPosition $yCellPosition]
    }
    

    method getPositionBottomRight {geographicMapInterfaceArray layer x y} {
        set xCellPosition [jint [expr {[jint [expr {[$layer getXP] + [expr {-$x}]}]] + [$layer getWidth]}]]
        set yCellPosition [jint [expr {[jint [expr {[$layer getYP] + [expr {-$y}]}]] + [$layer getHeight]}]]
        return [[$geographicMapInterfaceArray get 0] getCellPositionAtXYNoThrow $xCellPosition $yCellPosition]
    }
    

    method getLeftPosition {geographicMapInterfaceArray layer} {
        set xCellPosition [$layer getXP]
        set yCellPosition [jint [expr {[$layer getYP] + [$layer getHeight]}]]
        return [[$geographicMapInterfaceArray get 0] getCellPositionAtXYNoThrow $xCellPosition $yCellPosition]
    }
    

    method getRightPosition {geographicMapInterfaceArray layer} {
        set xCellPosition [jint [expr {[$layer getXP] + [$layer getWidth]}]]
        set yCellPosition [jint [expr {[$layer getYP] + [$layer getHeight]}]]
        return [[$geographicMapInterfaceArray get 0] getCellPositionAtXYNoThrow $xCellPosition $yCellPosition]
    }
    

    method getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation {geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y} {
        set geographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        set topLeftGeographicMapCellPosition [my getPositionTopLeft $geographicMapInterfaceArray $layer $x $y]
        set geographicMapCellPosition [my getGeographicMapCellPositionIfNotSolidBlockOrOffMap $geographicMapInterfaceArray $geographicMapCellTypeArray $topLeftGeographicMapCellPosition $velocityProperties $layer]
        if {[expr {$geographicMapCellPosition eq [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
            return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        }
        set topRightGeographicMapCellPosition [my getPositionTopRight $geographicMapInterfaceArray $layer $x $y]
        set geographicMapCellPosition [my getGeographicMapCellPositionIfNotSolidBlockOrOffMap $geographicMapInterfaceArray $geographicMapCellTypeArray $topRightGeographicMapCellPosition $velocityProperties $layer]
        if {[expr {$geographicMapCellPosition eq [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
            return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        }
        set bottomLeftGeographicMapCellPosition [my getPositionBottomLeft $geographicMapInterfaceArray $layer $x $y]
        set geographicMapCellPosition [my getGeographicMapCellPositionIfNotSolidBlockOrOffMap $geographicMapInterfaceArray $geographicMapCellTypeArray $bottomLeftGeographicMapCellPosition $velocityProperties $layer]
        if {[expr {$geographicMapCellPosition eq [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
            return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        }
        set bottomRightGeographicMapCellPosition [my getPositionBottomRight $geographicMapInterfaceArray $layer $x $y]
        set geographicMapCellPosition [my getGeographicMapCellPositionIfNotSolidBlockOrOffMap $geographicMapInterfaceArray $geographicMapCellTypeArray $bottomRightGeographicMapCellPosition $velocityProperties $layer]
        if {[expr {$geographicMapCellPosition eq [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
        } else {
        }
        return $geographicMapCellPosition
    }
    

    method getGeographicMapCellPositionIfNotSolidBlockOrOffMap {geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition velocityProperties layer} {
        my variable previousGeographicMapCellPosition
        if {[expr {$geographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
            set possibleStepGeographicMapCellPosition $geographicMapCellPosition
            set tiledLayer [[$geographicMapInterfaceArray get 0] getAllBinaryTiledLayer]
            if {[expr {[expr {[expr {[expr {[$possibleStepGeographicMapCellPosition getColumn] > 0}] && [expr {[$possibleStepGeographicMapCellPosition getRow] > 0}]}] && [expr {[$possibleStepGeographicMapCellPosition getColumn] < [$tiledLayer getColumns]}]}] && [expr {[$possibleStepGeographicMapCellPosition getRow] < [$tiledLayer getRows]}]}]} {
                [my jget geographicMapBehavior] getCellTypeAt $geographicMapInterfaceArray $geographicMapCellTypeArray $possibleStepGeographicMapCellPosition
                set hasSolidBlock [my hasSolidBlock $geographicMapInterfaceArray $geographicMapCellTypeArray]
                set hasOffMap [my isOffMap $geographicMapInterfaceArray $geographicMapCellTypeArray]
                if {[expr {$hasSolidBlock || $hasOffMap}]} {
                    my jset previousGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
                    return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
                } else {
                    my jset previousGeographicMapCellPosition $possibleStepGeographicMapCellPosition
                    return $possibleStepGeographicMapCellPosition
                }
            }
        } else {
        }
        my jset previousGeographicMapCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        return [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
    }
    

    method moveAndLand {geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition velocityProperties layer x y} {
        if {[expr {$geographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
            set topViewCharacterInterface $layer
            $topViewCharacterInterface terrainMove $geographicMapInterfaceArray $geographicMapCellTypeArray $x $y
        } else {
        }
    }
    
    method move {args} {
        if {[llength $args] == 6} {
            lassign $args geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y
        set geographicMapCellPosition [my getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation $geographicMapInterfaceArray $geographicMapCellTypeArray $velocityProperties $layer $x $y]
        my moveAndLand $geographicMapInterfaceArray $geographicMapCellTypeArray $geographicMapCellPosition $velocityProperties $layer $x $y
        if {[expr {$geographicMapCellPosition eq [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
            return false
        } else {
            return true
        }
            return
        }
        return [next {*}$args]
    }
    

    method left {geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer} {
        set geographicMapCellPosition [my getLeftPosition $geographicMapInterfaceArray $layer]
        if {[expr {$geographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
            set possibleStepGeographicMapCellPosition [[[$geographicMapInterfaceArray get 0] getGeographicMapCellPositionFactory] getAt [$geographicMapCellPosition getColumn] [jint [expr {[$geographicMapCellPosition getRow] - 1}]]]
            [my jget geographicMapBehavior] getCellTypeAt $geographicMapInterfaceArray $geographicMapCellTypeArray $possibleStepGeographicMapCellPosition
            set hasSolidBlock [my hasSolidBlock $geographicMapInterfaceArray $geographicMapCellTypeArray]
            if {$hasSolidBlock} {
                if {[my jget autoStepBlocks]} {
                    set topViewCharacterInterface $layer
                    $topViewCharacterInterface leftp
                } else {
                    [$velocityProperties getVelocityXBasicDecimalP] setint 0
                }
            } else {
                set topViewCharacterInterface $layer
                $topViewCharacterInterface leftp
            }
        }
    }
    

    method right {geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer} {
        set geographicMapCellPosition [my getRightPosition $geographicMapInterfaceArray $layer]
        if {[expr {$geographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
            set possibleStepGeographicMapCellPosition [[[$geographicMapInterfaceArray get 0] getGeographicMapCellPositionFactory] getAt [$geographicMapCellPosition getColumn] [jint [expr {[$geographicMapCellPosition getRow] - 1}]]]
            [my jget geographicMapBehavior] getCellTypeAt $geographicMapInterfaceArray $geographicMapCellTypeArray $possibleStepGeographicMapCellPosition
            set hasSolidBlock [my hasSolidBlock $geographicMapInterfaceArray $geographicMapCellTypeArray]
            if {$hasSolidBlock} {
                if {[my jget autoStepBlocks]} {
                    set topViewCharacterInterface $layer
                    $topViewCharacterInterface rightp
                } else {
                    [$velocityProperties getVelocityXBasicDecimalP] setint 0
                }
            } else {
                set topViewCharacterInterface $layer
                $topViewCharacterInterface rightp
            }
        }
    }
}
jregisterclass {org.allbinary.game.behavior.topview.GeographicMapTopViewGameLayerBehavior2} ::GeographicMapTopViewGameLayerBehavior2

namespace eval ::GeographicMapTopViewGameLayerBehavior2 {
}


