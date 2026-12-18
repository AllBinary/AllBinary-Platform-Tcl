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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PlayerGameInput}

if {[info object isa class ::RTSPlayerGameInput]} {
    oo::define ::RTSPlayerGameInput superclass ::PlayerGameInput
} else {
oo::class create ::RTSPlayerGameInput {
    superclass ::PlayerGameInput
}
}

oo::define ::RTSPlayerGameInput {
    method initDefaults_RTSPlayerGameInput {} {
        my variable inputProcessorArray removeInputProcessorArray inputList isSingleKeyProcessing gameCanvas motionGestureInputList scrollPlayerGameInput selectedRTSLayerPlayerGameInput towerInfoPaintable rtsPlayerLayerInterface layerPositionFinderInterface selectedRtsFormInput
        set inputProcessorArray {}
        set removeInputProcessorArray {}
        set inputList {}
        set isSingleKeyProcessing false
        set gameCanvas {}
        set motionGestureInputList {}
        set scrollPlayerGameInput {}
        set selectedRTSLayerPlayerGameInput {}
        set towerInfoPaintable {}
        set rtsPlayerLayerInterface {}
        set layerPositionFinderInterface {}
        set selectedRtsFormInput {}
    }
    method initFields_RTSPlayerGameInput {} {
        my jset inputProcessorArray [jarray [[::InputFactory::getInstance] jget MAX] {} {ClassOrInterfaceType}]
        my jset removeInputProcessorArray [jarray [[::InputFactory::getInstance] jget MAX] {} {ClassOrInterfaceType}]
        
        my jset isSingleKeyProcessing [expr {[[::Features::getInstance] isFeature [[::InputFeatureFactory::getInstance] jget SINGLE_KEY_REPEAT_PRESS]] || [[::Features::getInstance] isFeature [[::InputFeatureFactory::getInstance] jget SINGLE_KEY_PRESS]]}]
        
        my jset motionGestureInputList [::BasicArrayListD new]
        
        
        
        
        
        my jset selectedRtsFormInput [::NullRTSFormInputFactory::getInstance]
        return
    }
    
    constructor {gameCanvas inputList playerInputId towerInfoPaintable rtsPlayerLayerInterface layerPositionFinderInterface selectRTSLayerVisitorFactoryInterface} {
        my initDefaults_RTSPlayerGameInput
        next $inputList [::BasicArrayListD new] $playerInputId
        my initFields_RTSPlayerGameInput
        my initInputProcessors
        my jset gameCanvas $gameCanvas
        my jset inputList $inputList
        my jset towerInfoPaintable $towerInfoPaintable
        my jset rtsPlayerLayerInterface $rtsPlayerLayerInterface
        my jset selectedRTSLayerPlayerGameInput [::SelectedRTSLayersPlayerGameInput new [my getRTSLayerInfoPaintable] [my getRtsPlayerLayerInterface] [my jget inputList] $playerInputId $selectRTSLayerVisitorFactoryInterface]
        if {[expr {[my jget rtsPlayerLayerInterface] ne [::NullRTSLayer::staticGet_NULL_RTS_LAYER]}]} {
            my setSelectedRtsFormInput [[my jget rtsPlayerLayerInterface] getRTSFormInput]
        }
        set geographicMapCompositeInterface [[my jget gameCanvas] getLayerManager]
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        my jset scrollPlayerGameInput [::ScrollMapPlayerGameInput new $geographicMapInterface [my jget inputList] $playerInputId]
        my jset layerPositionFinderInterface $layerPositionFinderInterface
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        my variable selectedRtsFormInput
        [my jget selectedRTSLayerPlayerGameInput] setAllBinaryGameLayerManager $allBinaryGameLayerManager
        if {[expr {$selectedRtsFormInput ne [::NullRTSFormInputFactory::getInstance]}]} {
            $selectedRtsFormInput setAllBinaryGameLayerManager $allBinaryGameLayerManager
        }
    }
    
    method onDisplayChangeEvent {args} {
        if {[llength $args] == 1} {
            lassign $args displayChangeEvent
        try {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "onDisplayChangeEvent"
            [my getRTSLayerInfoPaintable] update
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "onDisplayChangeEvent" $e
        }
            return
        }
        return [next {*}$args]
    }
    

    method left {} {
        [[my jget rtsPlayerLayerInterface] getCurrentScrollSelectionForm] processInputKey [::Canvas::staticGet_LEFT]
    }
    

    method right {} {
        [[my jget rtsPlayerLayerInterface] getCurrentScrollSelectionForm] processInputKey [::Canvas::staticGet_RIGHT]
    }
    

    method initInputProcessors {} {
        my variable inputProcessorArray removeInputProcessorArray
        $inputProcessorArray set [::Canvas::staticGet_LEFT] [::RTSPlayerLeftGameInputProcessor new [self]]
        $inputProcessorArray set [::Canvas::staticGet_KEY_NUM0] [$inputProcessorArray get [::Canvas::staticGet_LEFT]]
        $inputProcessorArray set [::Canvas::staticGet_RIGHT] [::RTSPlayerRightGameInputProcessor new [self]]
        $inputProcessorArray set [::Canvas::staticGet_KEY_POUND] [$inputProcessorArray get [::Canvas::staticGet_RIGHT]]
        $removeInputProcessorArray set [::Canvas::staticGet_KEY_NUM1] [::RTSPlayerFireGameInputProcessor new [self]]
        $removeInputProcessorArray set [::Canvas::staticGet_KEY_NUM3] [$removeInputProcessorArray get [::Canvas::staticGet_KEY_NUM1]]
        $removeInputProcessorArray set [::Canvas::staticGet_KEY_NUM3] [$removeInputProcessorArray get [::Canvas::staticGet_KEY_NUM1]]
        $removeInputProcessorArray set [::Canvas::staticGet_LEFT] [$removeInputProcessorArray get [::Canvas::staticGet_KEY_NUM1]]
        $removeInputProcessorArray set [::Canvas::staticGet_RIGHT] [$removeInputProcessorArray get [::Canvas::staticGet_KEY_NUM1]]
        $removeInputProcessorArray set [::Canvas::staticGet_KEY_NUM0] [$removeInputProcessorArray get [::Canvas::staticGet_KEY_NUM1]]
        $removeInputProcessorArray set [::Canvas::staticGet_KEY_POUND] [$removeInputProcessorArray get [::Canvas::staticGet_KEY_NUM1]]
        ::GameInputProcessorUtil::init $inputProcessorArray
        ::GameInputProcessorUtil::init $removeInputProcessorArray
    }
    

    method processInput {layerManager} {
        my variable inputList
        try {
            my processMotionInput $layerManager
            set size [$inputList size]
            set key 0
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set gameKeyEvent [$inputList get $index]
                set key [$gameKeyEvent getKey]
                [my getScrollPlayerGameInput] processInputKey $key
                [my getSelectedBuildingPlayerGameInput] processInputKey $key
                [[my jget inputProcessorArray] get $key] processEvent $layerManager $gameKeyEvent
                [[my jget removeInputProcessorArray] get $key] processEvent $layerManager $gameKeyEvent
            }
            if {[my isIsSingleKeyProcessing]} {
                my clear
            } else {
                my update
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget gameInputStrings] jget PROCESS_INPUT] $e
        }
    }
    

    method processMotionInput {layerManager} {
    }
    
    method select {args} {
        if {[llength $args] == 1} {
            lassign $args motionGestureEvent
        set point [$motionGestureEvent getCurrentPoint]
        set geographicMapCompositeInterface [[my jget gameCanvas] getLayerManager]
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        set allBinaryTiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        set x [jint [expr {[$point getX] + [$allBinaryTiledLayer getXP]}]]
        set y [jint [expr {[$point getY] + [$allBinaryTiledLayer getYP]}]]
        set geographicMapCellPosition [$geographicMapInterface getCellPositionAtXYNoThrow $x $y]
        if {[expr {$geographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
            [::SecondaryPlayerQueueFactory::getInstance] add [::SelectSound::getInstance]
            set layer [[my jget layerPositionFinderInterface] getLayerInterface $geographicMapCellPosition]
            if {[expr {$layer eq [::AllBinaryLayer::staticGet_NULL_ALLBINARY_LAYER]}]} {
                set layer [::CollidableDestroyableDamageableLayer::getNullInstance]
            } else {
                set geographicMapCellPosition [$geographicMapInterface getCellPositionAtXY [$layer getXP] [$layer getYP]]
            }
            set foundRTSLayer $layer
            my setSelectedRTSLayer $foundRTSLayer $geographicMapCellPosition
        } else {
            set commonLabels [::CommonLabels::getInstance]
            [my jget logUtil] putF [jstr [[[[[[::StringMaker new] append "Off Of Map -"] append [$commonLabels jget WIDTH_LABEL]] appendint [$allBinaryTiledLayer getWidth]] append [$commonLabels jget HEIGHT_LABEL]] appendint [$allBinaryTiledLayer getHeight]]] [self] "select"
        }
            return
        }
        return [next {*}$args]
    }
    
    method setSelectedRTSLayer {args} {
        if {[llength $args] == 2} {
            lassign $args rtsLayer geographicMapCellPosition
        [my getSelectedBuildingPlayerGameInput] setSelectedRTSLayer $rtsLayer
            return
        }
        return [next {*}$args]
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        set geographicMapCellPosition [[my getSelectedRtsFormInput] getSelectedGeographicCellPosition]
        set geographicMapCompositeInterface [[my jget gameCanvas] getLayerManager]
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        set allBinaryTiledLayer [$geographicMapInterface getAllBinaryTiledLayer]
        $graphics setColor [junbox [[::BasicColorFactory::getInstance] jget GREEN] intValue]
        set list [[my getSelectedBuildingPlayerGameInput] getPaintSelectedRTSLayersList]
        set width 0
        set height 0
        if {[expr {[$list size] > 0}]} {
            for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
                set rtsLayer [$list get $index]
                set width [$rtsLayer getWidth]
                set height [$rtsLayer getHeight]
                $graphics drawRect [jint [expr {[$rtsLayer getXP] - [$allBinaryTiledLayer getXP]}]] [jint [expr {[$rtsLayer getYP] - [$allBinaryTiledLayer getYP]}]] $width $height
            }
        } elseif {[expr {$geographicMapCellPosition ne [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]}]} {
            set point [$geographicMapCellPosition getPoint]
            set width [$allBinaryTiledLayer getCellWidth]
            set height [$allBinaryTiledLayer getCellHeight]
            $graphics drawRect [jint [expr {[$point getX] - [$allBinaryTiledLayer getXP]}]] [jint [expr {[$point getY] - [$allBinaryTiledLayer getYP]}]] $width $height
        }
            return
        }
        return [next {*}$args]
    }
    

    method updatePaintable {} {
    }
    

    method getSelectedBuildingPlayerGameInput {} {
        return [my jget selectedRTSLayerPlayerGameInput]
    }
    

    method getSelectedRtsFormInput {} {
        return [my jget selectedRtsFormInput]
    }
    

    method setSelectedRtsFormInput {selectedRtsFormInput} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "RTSFormInput: "] append [[::StringUtil::getInstance] toString1 $selectedRtsFormInput]]] [self] "setSelectedRtsFormInput"
        my jset selectedRtsFormInput $selectedRtsFormInput
    }
    

    method getRtsPlayerLayerInterface {} {
        return [my jget rtsPlayerLayerInterface]
    }
    

    method getRTSLayerInfoPaintable {} {
        return [my jget towerInfoPaintable]
    }
    

    method getMotionGestureInputList {} {
        return [my jget motionGestureInputList]
    }
    

    method getGameCanvas {} {
        return [my jget gameCanvas]
    }
    

    method isIsSingleKeyProcessing {} {
        return [my jget isSingleKeyProcessing]
    }
    

    method getScrollPlayerGameInput {} {
        return [my jget scrollPlayerGameInput]
    }
}
jregisterclass {org.allbinary.game.input.RTSPlayerGameInput} ::RTSPlayerGameInput

namespace eval ::RTSPlayerGameInput {
}


