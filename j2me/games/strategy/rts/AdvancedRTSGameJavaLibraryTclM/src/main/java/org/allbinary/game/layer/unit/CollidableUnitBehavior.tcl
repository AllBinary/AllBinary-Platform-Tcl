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
# package org.allbinary.game.layer.unit
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CollidableRTSBehavior ::SteeringVisitor}

if {[info object isa class ::CollidableUnitBehavior]} {
    oo::define ::CollidableUnitBehavior superclass ::CollidableRTSBehavior
} else {
oo::class create ::CollidableUnitBehavior {
    superclass ::CollidableRTSBehavior
}
}

oo::define ::CollidableUnitBehavior {
    method initDefaults_CollidableUnitBehavior {} {
        my variable layerPartialCellPositionsUtil simpleSteeringVisitor
        set layerPartialCellPositionsUtil {}
        set simpleSteeringVisitor {}
    }
    method initFields_CollidableUnitBehavior {} {
        my jset layerPartialCellPositionsUtil [::LayerPartialCellPositionsUtil::getInstance]
        my jset simpleSteeringVisitor [::CollidableUnitBehavior_SimpleSteeringVisitor new [self]]
        return
    }
    
    constructor {collidable} {
        my initDefaults_CollidableUnitBehavior
        next $collidable
        my initFields_CollidableUnitBehavior
    }
    

    method collideNone {ownerLayer collidableInterfaceCompositeInterface} {
        my chase $ownerLayer $collidableInterfaceCompositeInterface
        set rtsLayer $collidableInterfaceCompositeInterface
        if {[expr {[$rtsLayer getType] == [::UnitLayer::getStaticType]}]} {
            my collideUnit $ownerLayer $rtsLayer
        }
    }
    

    method steer {ownerLayer collidableInterfaceCompositeInterface} {
        set ownerUnitLayer $ownerLayer
        set unitLayer $collidableInterfaceCompositeInterface
        set angleInfo2 [[$unitLayer getRotationAnimationInterface] getAngleInfoP]
        set angleInfo [[$ownerUnitLayer getRotationAnimationInterface] getAngleInfoP]
        set angle [jint [expr {[$angleInfo getAngle] - [$angleInfo2 getAngle]}]]
        if {[expr {[expr {$angle < 90}] || [expr {$angle > 270}]}]} {
            return true
        } elseif {[expr {[expr {$angle >= 90}] || [expr {$angle <= 270}]}]} {
            [$ownerUnitLayer getGameKeyEventList] add [[::GameKeyEventFactory::getInstance] getInstanceForKey $ownerUnitLayer [::Canvas::staticGet_RIGHT]]
            return false
        }
        ::error [jexception Exception "Error"]
    }
    

    method chase {ownerLayer collidableInterfaceCompositeInterface} {
        my variable simpleSteeringVisitor
        set rtsLayer $collidableInterfaceCompositeInterface
        if {[expr {[$rtsLayer getType] == [::UnitLayer::getStaticType]}]} {
            if {[expr {![[$simpleSteeringVisitor getList] contains $collidableInterfaceCompositeInterface]}]} {
                [$simpleSteeringVisitor getList] add $collidableInterfaceCompositeInterface
            }
            set ownerUnitLayer $ownerLayer
            set list [[$ownerUnitLayer getUnitWaypointBehavior] getSteeringVisitorList]
            if {[expr {![$list contains $simpleSteeringVisitor]}]} {
                $list add $simpleSteeringVisitor
            }
        }
    }
    

    method collideUnit {ownerLayer unitLayer} {
        my variable layerPartialCellPositionsUtil
        set ownerUnitLayer $ownerLayer
        set partialPositionList [::UnitLayer::getPartialpositionlist]
        set geographicMapCompositeInterface [$ownerUnitLayer jget allBinaryGameLayerManagerP]
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        set basicGeographicMap $geographicMapInterface
        set dropCellPositionHistory [::DropCellPositionHistory::getInstance]
        set tiledLayerUtil [::TiledLayerUtil::getInstance]
        set tiledLayer [$basicGeographicMap getAllBinaryTiledLayer]
        if {[expr {[expr {[$ownerLayer getXP] < [$unitLayer getXP]}] && [expr {[$ownerLayer getX2] > [$unitLayer getXP]}]}]} {
            set diff [jint [expr {[$ownerLayer getWidth] + 1}]]
            $layerPartialCellPositionsUtil getAllDXY $basicGeographicMap $ownerLayer [expr {-$diff}] 0 $partialPositionList
            if {[expr {![$dropCellPositionHistory anyCellPositionWithDrop $partialPositionList]}]} {
                set x [jint [expr {[$unitLayer getXP] - $diff}]]
                set y [$ownerLayer getYP]
                set x [$tiledLayerUtil keepOnMapX $tiledLayer $x [$ownerLayer getWidth]]
                set y [$tiledLayerUtil keepOnMapY $tiledLayer $y [$ownerLayer getHeight]]
                $ownerLayer setPosition $x $y [$ownerLayer getZP]
            }
            $layerPartialCellPositionsUtil getAllDXY $basicGeographicMap $unitLayer $diff 0 $partialPositionList
            if {[expr {![$dropCellPositionHistory anyCellPositionWithDrop $partialPositionList]}]} {
                set x [jint [expr {[$unitLayer getXP] + $diff}]]
                set y [$unitLayer getYP]
                set x [$tiledLayerUtil keepOnMapX $tiledLayer $x [$unitLayer getWidth]]
                set y [$tiledLayerUtil keepOnMapY $tiledLayer $y [$unitLayer getHeight]]
                $unitLayer setPosition $x $y [$unitLayer getZP]
            }
        }
        if {[expr {[expr {[$ownerLayer getYP] < [$unitLayer getYP]}] && [expr {[$ownerLayer getY2] > [$unitLayer getYP]}]}]} {
            set diff [jint [expr {[$ownerLayer getHeight] + 1}]]
            $layerPartialCellPositionsUtil getAllDXY $basicGeographicMap $ownerLayer 0 [expr {-$diff}] $partialPositionList
            if {[expr {![$dropCellPositionHistory anyCellPositionWithDrop $partialPositionList]}]} {
                set x [$ownerLayer getXP]
                set y [jint [expr {[$unitLayer getYP] - $diff}]]
                set x [$tiledLayerUtil keepOnMapX $tiledLayer $x [$ownerLayer getWidth]]
                set y [$tiledLayerUtil keepOnMapY $tiledLayer $y [$ownerLayer getHeight]]
                $ownerLayer setPosition $x $y [$ownerLayer getZP]
            }
            $layerPartialCellPositionsUtil getAllDXY $basicGeographicMap $unitLayer 0 $diff $partialPositionList
            if {[expr {![$dropCellPositionHistory anyCellPositionWithDrop $partialPositionList]}]} {
                set x [$unitLayer getXP]
                set y [jint [expr {[$unitLayer getYP] + $diff}]]
                set x [$tiledLayerUtil keepOnMapX $tiledLayer $x [$unitLayer getWidth]]
                set y [$tiledLayerUtil keepOnMapY $tiledLayer $y [$unitLayer getHeight]]
                $unitLayer setPosition $x $y [$unitLayer getZP]
            }
        }
    }
}
jregisterclass {org.allbinary.game.layer.unit.CollidableUnitBehavior} ::CollidableUnitBehavior

namespace eval ::CollidableUnitBehavior {
}

if {[info object isa class ::CollidableUnitBehavior_SimpleSteeringVisitor]} {
    oo::define ::CollidableUnitBehavior_SimpleSteeringVisitor superclass ::SteeringVisitor
} else {
oo::class create ::CollidableUnitBehavior_SimpleSteeringVisitor {
    superclass ::SteeringVisitor
}
}

oo::define ::CollidableUnitBehavior_SimpleSteeringVisitor {
    method initDefaults_CollidableUnitBehavior_SimpleSteeringVisitor {} {
        my variable jouter
        set jouter {}
    }
    method initFields_CollidableUnitBehavior_SimpleSteeringVisitor {} {
            
        return
    }
        

        method visit {anyType} {
            set logUtil [::LogUtil::getInstance]
            try {
                set ownerLayer $anyType
                if {[expr {[[my getList] size] > 0}]} {
                    set allbinaryLayer [[my getList] get 0]
                    set clear [[my jget jouter] steer $ownerLayer $allbinaryLayer]
                    if {$clear} {
                        [my getList] clear
                        return [[::NullUtil::getInstance] jget NULL_OBJECT]
                    }
                    return [[::BooleanFactory::getInstance] jget TRUE]
                }
                return [[::NullUtil::getInstance] jget NULL_OBJECT]
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] [self] "visit" $e
                return [[::NullUtil::getInstance] jget NULL_OBJECT]
            }
        }
        
    constructor {jouter} {
        my initDefaults_CollidableUnitBehavior_SimpleSteeringVisitor
        next
            my jset jouter $jouter
        }
}
jregisterclass {org.allbinary.game.layer.unit.CollidableUnitBehavior_SimpleSteeringVisitor} ::CollidableUnitBehavior_SimpleSteeringVisitor

namespace eval ::CollidableUnitBehavior_SimpleSteeringVisitor {
}


