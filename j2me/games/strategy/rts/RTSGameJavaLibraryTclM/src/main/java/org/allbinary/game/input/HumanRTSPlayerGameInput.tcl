# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RTSPlayerGameInput}

if {[info object isa class ::HumanRTSPlayerGameInput]} {
    oo::define ::HumanRTSPlayerGameInput superclass ::RTSPlayerGameInput
} else {
oo::class create ::HumanRTSPlayerGameInput {
    superclass ::RTSPlayerGameInput
}
}

oo::define ::HumanRTSPlayerGameInput {
    method initDefaults_HumanRTSPlayerGameInput {} {
        my jset isDragging false
        my jset gameStateFactory {}
        my jset rectangleCollisionUtil {}
        my jset touchMotionGestureFactory {}
        my jset PRESSED {}
        my jset RELEASED {}
        my jset touchButtonsBuilderFactory {}
        my jset notYoursGameNotificationEvent {}
        my jset selectedRtsLayer {}
        my jset startPoint {}
        my jset endPoint {}
        my jset POSSIBLE {}
        my jset AT {}
        my jset METHOD {}
        my jset ADDING {}
        my jset SPACE {}
        my jset multiSelectPaintable {}
    }
    method initFields_HumanRTSPlayerGameInput {} {
        my jset isDragging false
        my jset gameStateFactory [::GameStateFactory::getInstance]
        my jset rectangleCollisionUtil [::RectangleCollisionUtil::getInstance]
        my jset touchMotionGestureFactory [::TouchMotionGestureFactory::getInstance]
        my jset PRESSED [[my jget touchMotionGestureFactory] jget PRESSED]
        my jset RELEASED [[my jget touchMotionGestureFactory] jget RELEASED]
        
        
        my jset selectedRtsLayer [::CollidableDestroyableDamageableLayer::getNullInstance]
        my jset startPoint [[::PointFactory::getInstance] jget ZERO_ZERO]
        my jset endPoint [[::PointFactory::getInstance] jget ZERO_ZERO]
        my jset POSSIBLE "Possible: "
        my jset AT "At: "
        my jset METHOD "makeSelection"
        my jset ADDING "Adding: "
        my jset SPACE [[::CommonSeps::getInstance] jget SPACE]
        my jset multiSelectPaintable [::MultiSelectPaintable new]
        return
    }
    
    constructor {gameCanvas inputList playerInputId towerInfoPaintable rtsPlayerLayerInterface layerPositionFinderInterface selectRTSLayerVisitorFactoryInterface touchButtonsBuilderFactory} {
        my initDefaults_HumanRTSPlayerGameInput
        next $gameCanvas $inputList $playerInputId $towerInfoPaintable $rtsPlayerLayerInterface $layerPositionFinderInterface $selectRTSLayerVisitorFactoryInterface
        my initFields_HumanRTSPlayerGameInput
        my jset touchButtonsBuilderFactory $touchButtonsBuilderFactory
        set basicColorFactory [::BasicColorFactory::getInstance]
        my jset notYoursGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget NOT_YOURS] [[::SmallIntegerSingletonFactory::getInstance] getAt 2] [$basicColorFactory jget PINK] [[::BooleanFactory::getInstance] jget FALSE]]
        [::BasicMotionGesturesHandler::getInstance] addListenerInterface [self]
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        set geographicMapCompositeInterface $allBinaryGameLayerManager
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        [my jget notYoursGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
    }
    

    method processDraggingMotionInput {layerManager} {
        set motionGestureEvent [[my getMotionGestureInputList] get [jint [expr {[[my getMotionGestureInputList] size] - 1}]]]
        set motionGestureInput [$motionGestureEvent getMotionGesture]
        set rtsFormInput [my getSelectedRtsFormInput]
        if {[expr {$motionGestureInput eq [my jget PRESSED]}]} {
            set point [$motionGestureEvent getCurrentPoint]
            if {[[[my getRtsPlayerLayerInterface] getCurrentScrollSelectionForm] isInForm $point]} {
                my jset isDragging [$rtsFormInput processSticky [my getSelectedRtsLayer] [my getRtsPlayerLayerInterface] $layerManager $point]
            }
        } elseif {[expr {$motionGestureInput eq [my jget RELEASED]}]} {
            set point [$motionGestureEvent getCurrentPoint]
            if {[[[my getRtsPlayerLayerInterface] getCurrentScrollSelectionForm] isInForm $point]} {
                $rtsFormInput processAtPoint [my getSelectedRtsLayer] [my getRtsPlayerLayerInterface] $layerManager $point
            } elseif {[$rtsFormInput isStickyItemSelected]} {
                set previousRtsFormInput $rtsFormInput
                my select $motionGestureEvent
                [my getSelectedBuildingPlayerGameInput] selectAllPreselected
                $previousRtsFormInput processAtPoint [my getSelectedRtsLayer] [my getRtsPlayerLayerInterface] $layerManager $point
                [my getSelectedBuildingPlayerGameInput] deselectAllPreselected
            } else {
                my select $motionGestureEvent
            }
            $rtsFormInput setStickyItemSelected false
            $rtsFormInput setSelectedStickyItem [::ABCustomItem::getNullInstance]
            $rtsFormInput setSelectedStickyItemIndex [expr {-1}]
            return true
        }
        return false
    }
    

    method makeSelection {} {
        set rtsLayerList [[[my getRtsPlayerLayerInterface] getPlayerOwnedRTSLayers] jget rtsLayerList]
        set rectX1 [[my jget startPoint] getX]
        set rectY1 [[my jget startPoint] getY]
        set rectX2 [[my jget endPoint] getX]
        set rectY2 [[my jget endPoint] getY]
        if {[expr {$rectX1 > $rectX2}]} {
            set rectX2 $rectX1
            set rectX1 [[my jget endPoint] getX]
        }
        if {[expr {$rectY1 > $rectY2}]} {
            set rectY2 $rectY1
            set rectY1 [[my jget endPoint] getY]
        }
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my jget AT]
        $stringBuffer appendint $rectX1
        $stringBuffer append [my jget SPACE]
        $stringBuffer appendint $rectY1
        $stringBuffer append [my jget SPACE]
        $stringBuffer appendint $rectX2
        $stringBuffer append [my jget SPACE]
        $stringBuffer appendint $rectY2
        [my jget logUtil] putF [jstr $stringBuffer] [self] [my jget METHOD]
        set rtsLayer {}
        for {set index [jint [expr {[$rtsLayerList size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set rtsLayer [$rtsLayerList get $index]
            $stringBuffer delete 0 [$stringBuffer length]
            set viewPosition [$rtsLayer getViewPosition]
            $stringBuffer append [my jget POSSIBLE]
            $stringBuffer append [$rtsLayer getName]
            $stringBuffer append [my jget SPACE]
            $stringBuffer append [my jget AT]
            $stringBuffer appendint [jint [expr {[$viewPosition getX] + [$rtsLayer getHalfWidth]}]]
            $stringBuffer append [my jget SPACE]
            $stringBuffer appendint [jint [expr {[$viewPosition getY] + [$rtsLayer getHalfHeight]}]]
            [my jget logUtil] putF [jstr $stringBuffer] [self] [my jget METHOD]
            if {[[my jget rectangleCollisionUtil] isInside $rectX1 $rectY1 $rectX2 $rectY2 [jint [expr {[$viewPosition getX] + [$rtsLayer getHalfWidth]}]] [jint [expr {[$viewPosition getY] + [$rtsLayer getHalfHeight]}]]]} {
                [my jget logUtil] putF [jstr [[[::StringMaker new] append [my jget ADDING]] append [$rtsLayer getName]]] [self] [my jget METHOD]
                $rtsLayer select
                [my getSelectedBuildingPlayerGameInput] addSelectedRTSLayer $rtsLayer
            }
        }
        set gameLayer [[my getSelectedBuildingPlayerGameInput] getLastSelectedRtsLayer]
        if {[expr {$gameLayer ne [::CollidableDestroyableDamageableLayer::getNullInstance]}]} {
            set lastRTSLayer $gameLayer
            if {[expr {[$lastRTSLayer getScrollSelectionForm] != [::ScrollSelectionForm::getNullScrollSelectionForm]}]} {
                my updateForm [$lastRTSLayer getScrollSelectionForm] [$lastRTSLayer getRTSFormInput]
                my setSelectedRtsLayer $lastRTSLayer
            }
        }
        my updatePaintable
    }
    

    method processSelectionBoxMotionInput {layerManager} {
        for {set index [jint [expr {[[my getMotionGestureInputList] size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set motionGestureEvent [[my getMotionGestureInputList] get $index]
            set motionGestureInput [$motionGestureEvent getMotionGesture]
            set point [$motionGestureEvent getCurrentPoint]
            if {[expr {$motionGestureInput eq [[my jget touchMotionGestureFactory] jget PRESSED]}]} {
                my jset startPoint $point
                my jset endPoint $point
            } elseif {[expr {$motionGestureInput eq [[my jget touchMotionGestureFactory] jget RELEASED]}]} {
                my jset endPoint $point
                my makeSelection
                my jset startPoint [[::PointFactory::getInstance] jget ZERO_ZERO]
                my jset endPoint [[::PointFactory::getInstance] jget ZERO_ZERO]
            } else {
                my jset endPoint $point
            }
        }
    }
    

    method processMotionInput {layerManager} {
        if {[expr {[[my getMotionGestureInputList] size] > 0}]} {
            set endDrag [my processDraggingMotionInput $layerManager]
            if {[expr {![my jget isDragging]}]} {
                my processSelectionBoxMotionInput $layerManager
            }
            if {$endDrag} {
                my jset isDragging false
            }
        }
        [my getMotionGestureInputList] clear
    }
    

    method setSelectedRtsFormInput {selectedRtsFormInput} {
        set logUtil [::LogUtil::getInstance]
        [my jget logUtil] putF [jstr [[[::StringMaker new] append [[::CommonLabels::getInstance] jget START]] append [[::StringUtil::getInstance] toString1 $selectedRtsFormInput]]] [self] "setSelectedRtsFormInput"
        my [jsupermethod [self class] setSelectedRtsFormInput] $selectedRtsFormInput
        my setSelectedRtsLayer [::CollidableDestroyableDamageableLayer::getNullInstance]
    }
    

    method updateFormForLayer {rtsLayer} {
        set scrollSelectionForm [$rtsLayer getScrollSelectionForm]
        if {[expr {[expr {$scrollSelectionForm ne [::ScrollSelectionForm::getNullScrollSelectionForm]}] && [expr {[[[my getRtsPlayerLayerInterface] getGroupInterface] get 0] == [[$rtsLayer getGroupInterface] get 0]}]}]} {
            my updateForm $scrollSelectionForm [$rtsLayer getRTSFormInput]
            [my getSelectedBuildingPlayerGameInput] setSelectedRTSLayer [::CollidableDestroyableDamageableLayer::getNullInstance]
            my setSelectedRtsLayer $rtsLayer
        } else {
            [my getRtsPlayerLayerInterface] setCurrentScrollSelectionForm [[my getRtsPlayerLayerInterface] getBuildingScrollSelectionForm]
            my setSelectedRtsFormInput [[my getRtsPlayerLayerInterface] getRTSFormInput]
            [my getSelectedBuildingPlayerGameInput] setSelectedRTSLayer [::CollidableDestroyableDamageableLayer::getNullInstance]
        }
    }
    

    method updateForm {scrollSelectionForm rtfFormInput} {
        [my getRtsPlayerLayerInterface] setCurrentScrollSelectionForm $scrollSelectionForm
        my setSelectedRtsFormInput $rtfFormInput
    }
    
    method setSelectedRTSLayer {args} {
        if {[llength $args] == 2} {
            lassign $args rtSLayer geographicMapCellPosition
        if {[expr {[expr {$rtSLayer ne [::CollidableDestroyableDamageableLayer::getNullInstance]}] && [expr {[[[my getRtsPlayerLayerInterface] getGroupInterface] get 0] != [[$rtSLayer getGroupInterface] get 0]}]}]} {
            [my getRtsPlayerLayerInterface] add [::ErrorSound::getInstance]
            [::GameNotificationEventHandler::getInstance] fireEvent [my jget notYoursGameNotificationEvent]
            return
        }
        set gameCanvas [my getGameCanvas]
        if {[expr {$rtSLayer ne [::CollidableDestroyableDamageableLayer::getNullInstance]}]} {
            [my getRtsPlayerLayerInterface] add [::SelectBuildingSound::getInstance]
            set rtsLayer $rtSLayer
            $rtsLayer select
            my updateFormForLayer $rtsLayer
            if {[expr {[$gameCanvas getGameState] == [[my jget gameStateFactory] jget PLAYING_GAME_STATE]}]} {
                if {[$rtsLayer isSelfUpgradeable]} {
                    $gameCanvas updateCurrentTouchInputFactory [::RTSTouchButtonsBuilder new]
                } else {
                    $gameCanvas updateCurrentTouchInputFactory [::NoBuildingSelectedTouchButtonsBuilder new]
                }
            } else {
                set endLevelTouchButtonsBuilder [::EndLevelTouchButtonsBuilder new]
                if {[expr {[my jget touchButtonsBuilderFactory] ne {}}]} {
                    $endLevelTouchButtonsBuilder add [[my jget touchButtonsBuilderFactory] getInstance]
                }
                $gameCanvas updateCurrentTouchInputFactory $endLevelTouchButtonsBuilder
            }
        } else {
            [my jget logUtil] putF "Set Player Default Form" [self] "setSelectedRTSLayer"
            [my getRtsPlayerLayerInterface] setCurrentScrollSelectionForm [[my getRtsPlayerLayerInterface] getBuildingScrollSelectionForm]
            my setSelectedRtsFormInput [[my getRtsPlayerLayerInterface] getRTSFormInput]
            [my getSelectedBuildingPlayerGameInput] setSelectedRTSLayer [::CollidableDestroyableDamageableLayer::getNullInstance]
            if {[expr {[$gameCanvas getGameState] == [[my jget gameStateFactory] jget PLAYING_GAME_STATE]}]} {
                $gameCanvas updateCurrentTouchInputFactory [::NoBuildingSelectedTouchButtonsBuilder new]
            } else {
                set endLevelNoBuildingSelectedTouchButtonsBuilder [::EndLevelNoBuildingSelectedTouchButtonsBuilder new]
                if {[expr {[my jget touchButtonsBuilderFactory] ne {}}]} {
                    $endLevelNoBuildingSelectedTouchButtonsBuilder add [[my jget touchButtonsBuilderFactory] getInstance]
                }
                $gameCanvas updateCurrentTouchInputFactory $endLevelNoBuildingSelectedTouchButtonsBuilder
            }
        }
        [my getSelectedRtsFormInput] setSelectedGeographicCellPosition $geographicMapCellPosition
        [my getSelectedBuildingPlayerGameInput] setSelectedRTSLayer $rtSLayer
        my updatePaintable
            return
        }
        return [next {*}$args]
    }
    

    method updatePaintable {} {
        set list [[my getSelectedBuildingPlayerGameInput] getSelectedBasicArrayList]
        if {[expr {[$list size] > 1}]} {
            set geographicMapCompositeInterface [my getGameCanvas]
            set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
            [my jget multiSelectPaintable] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
            [my jget multiSelectPaintable] update $list
            [my getRTSLayerInfoPaintable] updateRTSLayerInfoSelection [my jget multiSelectPaintable]
        } elseif {[expr {[$list size] == 1}]} {
            set rtsLayer [$list get 0]
            [my getRTSLayerInfoPaintable] updateRTSLayerInfoSelection [$rtsLayer createHudPaintable]
        } else {
            [my getRTSLayerInfoPaintable] updateRTSLayerInfoInit [::NullInitUpdatePaintable::getInstance]
        }
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        my [jsupermethod [self class] paint] $graphics
        if {[expr {[expr {[my jget startPoint] ne [[::PointFactory::getInstance] jget ZERO_ZERO]}] && [expr {[my jget endPoint] ne [[::PointFactory::getInstance] jget ZERO_ZERO]}]}]} {
            $graphics setColor [junbox [[::BasicColorFactory::getInstance] jget RED] intValue]
            set rectX1 [[my jget startPoint] getX]
            set rectY1 [[my jget startPoint] getY]
            set rectX2 [[my jget endPoint] getX]
            set rectY2 [[my jget endPoint] getY]
            if {[expr {$rectX1 > $rectX2}]} {
                set rectX2 $rectX1
                set rectX1 [[my jget endPoint] getX]
            }
            if {[expr {$rectY1 > $rectY2}]} {
                set rectY2 $rectY1
                set rectY1 [[my jget endPoint] getY]
            }
            $graphics drawRect $rectX1 $rectY1 [jint [expr {$rectX2 - $rectX1}]] [jint [expr {$rectY2 - $rectY1}]]
        }
            return
        }
        return [next {*}$args]
    }
    

    method onMotionGestureEvent {motionGestureEvent} {
        [my getMotionGestureInputList] add $motionGestureEvent
    }
    

    method onScrolledMotionGestureEvent {motionGestureEvent} {
    }
    

    method getSelectedRtsLayer {} {
        return [my jget selectedRtsLayer]
    }
    

    method setSelectedRtsLayer {selectedRtsLayer} {
        my jset selectedRtsLayer $selectedRtsLayer
    }
}
jregisterclass {org.allbinary.game.input.HumanRTSPlayerGameInput} ::HumanRTSPlayerGameInput {::BaseMotionGestureEventListener}

namespace eval ::HumanRTSPlayerGameInput {
}


