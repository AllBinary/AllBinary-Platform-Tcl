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
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::PlayerGameInput}

if {[info object isa class ::ScrollMapPlayerGameInput]} {
    oo::define ::ScrollMapPlayerGameInput superclass ::PlayerGameInput
} else {
oo::class create ::ScrollMapPlayerGameInput {
    superclass ::PlayerGameInput
}
}

oo::define ::ScrollMapPlayerGameInput {
    method initFields_ScrollMapPlayerGameInput {} {
        my jset inputProcessorArray {}
        my jset border 0
        my jset inputList {}
        my jset isSingleKeyProcessing false
        my jset geographicMapInterface {}
        my jset maxBottom 0
        my jset maxRight 0
        my jset scrollMapEvent {}
        my jset inputProcessorArray [jarray [[::InputFactory::getInstance] jget MAX] {}]
        my jset border 150
        
        my jset isSingleKeyProcessing [expr {[[::Features::getInstance] isFeature [[::InputFeatureFactory::getInstance] jget SINGLE_KEY_REPEAT_PRESS]] || [[::Features::getInstance] isFeature [[::InputFeatureFactory::getInstance] jget SINGLE_KEY_PRESS]]}]
        
        my jset maxBottom 0
        my jset maxRight 0
        my jset scrollMapEvent [::ScrollMapEvent new [self]]
        return
    }
    

    constructor {geographicMapInterface list playerInputId} {
        next $list [::BasicArrayListD new] $playerInputId
        my initFields_ScrollMapPlayerGameInput
        my initInputProcessors
        my jset geographicMapInterface $geographicMapInterface
        my jset inputList $list
        my init
    }
    

    method move {dx dy} {
        set terrainTiledLayer [[my jget geographicMapInterface] getAllBinaryTiledLayer]
        $terrainTiledLayer moveDXY [expr {-$dx}] [expr {-$dy}]
        [my jget scrollMapEvent] setDxDy [expr {-$dx}] [expr {-$dy}]
        [::ScrollMapEventHandler::getInstance] fireEvent [my jget scrollMapEvent]
    }
    

    method init {} {
        my jset maxBottom [my getSpecialHeight]
        my jset maxRight [my getSpecialWidth]
    }
    

    method scrollMiddleX {} {
        set terrainTiledLayer [[my jget geographicMapInterface] getAllBinaryTiledLayer]
        set displayInfo [::DisplayInfoSingleton::getInstance]
        my move [expr {-[$terrainTiledLayer getXP]}] 0
        if {[expr {[$terrainTiledLayer getWidth] < [$displayInfo getLastWidth]}]} {
            set diffX ([expr {([expr {[$displayInfo getLastWidth] - [$terrainTiledLayer getWidth]}]) >> 1}])
            my move [expr {-$diffX}] 0
        } else {
            set diffX ([expr {([expr {[$terrainTiledLayer getWidth] - [$displayInfo getLastWidth]}]) >> 1}])
            my move $diffX 0
        }
    }
    

    method scrollY {anchor} {
        set terrainTiledLayer [[my jget geographicMapInterface] getAllBinaryTiledLayer]
        set displayInfo [::DisplayInfoSingleton::getInstance]
        if {[expr {$anchor == [::Graphics::staticGet_TOP]}]} {
            [my jget logUtil] putF "Top" [self] "scrollY"
        } elseif {[expr {$anchor == [::Graphics::staticGet_BOTTOM]}]} {
            [my jget logUtil] putF "Bottom" [self] "scrollY"
            set diffY ([expr {[$terrainTiledLayer getHeight] - [$displayInfo getLastHeight]}])
            my move 0 $diffY
        } elseif {[expr {$anchor == [::Graphics::staticGet_VCENTER]}]} {
            [my jget logUtil] putF "Center" [self] "scrollY"
            set diffY [expr {([expr {[$terrainTiledLayer getHeight] - [$displayInfo getLastHeight]}]) / 2}]
            my move 0 $diffY
        } else {
            error [jexception Exception "No Such Anchor Supported"]
        }
    }
    

    method up {} {
        set y [expr {[[[my jget geographicMapInterface] getAllBinaryTiledLayer] getYP] - 10}]
        if {[my keepOnMapMinY $y]} {
            my move 0 [expr {-10}]
        }
    }
    

    method down {} {
        set y [expr {[expr {-[[[my jget geographicMapInterface] getAllBinaryTiledLayer] getYP]}] + 10}]
        if {[my keepOnMapMaxY $y]} {
            my move 0 10
        }
    }
    

    method right {} {
        set x [expr {[[[my jget geographicMapInterface] getAllBinaryTiledLayer] getYP] + 10}]
        if {[my keepOnMapMinX $x]} {
            my move 10 0
        }
    }
    

    method left {} {
        set x [expr {[expr {-[[[my jget geographicMapInterface] getAllBinaryTiledLayer] getYP]}] - 10}]
        if {[my keepOnMapMaxX $x]} {
            my move [expr {-10}] 0
        }
    }
    

    method initInputProcessors {} {
        [my jget inputProcessorArray] set [::Canvas::staticGet_UP] [::ScrollMapUpGameInputProcessor new [self]]
        [my jget inputProcessorArray] set [::Canvas::staticGet_DOWN] [::ScrollMapDownGameInputProcessor new [self]]
        [my jget inputProcessorArray] set [::Canvas::staticGet_KEY_NUM9] [::ScrollMapRightGameInputProcessor new [self]]
        [my jget inputProcessorArray] set [::Canvas::staticGet_KEY_NUM7] [::ScrollMapLeftGameInputProcessor new [self]]
        ::GameInputProcessorUtil::init [my jget inputProcessorArray]
    }
    

    method processInputKey {key} {
        [[my jget inputProcessorArray] get $key] processEvent [::AllBinaryGameLayerManager::getNullInstance] [::GameKeyEvent::staticGet_NONE]
    }
    

    method processInput {layerManager} {
        try {
            set size [[my jget inputList] size]
            set key 0
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set gameKeyEvent [[my jget inputList] get $index]
                set key [$gameKeyEvent getKey]
                my processInputKey $key
            }
            if {[my jget isSingleKeyProcessing]} {
                my clear
            } else {
                my update
            }
        } on error {e} {
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget gameInputStrings] jget PROCESS_INPUT] $e
        }
    }
    

    method getSpecialHeight {} {
        set terrainTiledLayer [[my jget geographicMapInterface] getAllBinaryTiledLayer]
        set displayInfo [::DisplayInfoSingleton::getInstance]
        if {[expr {[$terrainTiledLayer getHeight] > [$displayInfo getLastHeight]}]} {
            return [expr {[$terrainTiledLayer getHeight] - [$displayInfo getLastHeight]}]
        } else {
            return [expr {[expr {[$displayInfo getLastHeight] - [$terrainTiledLayer getHeight]}] + [$terrainTiledLayer getCellHeight]}]
        }
    }
    

    method getSpecialWidth {} {
        set terrainTiledLayer [[my jget geographicMapInterface] getAllBinaryTiledLayer]
        set displayInfo [::DisplayInfoSingleton::getInstance]
        if {[expr {[$terrainTiledLayer getWidth] > [$displayInfo getLastWidth]}]} {
            return [expr {[$terrainTiledLayer getWidth] - [$displayInfo getLastWidth]}]
        } else {
            return [expr {[expr {[$displayInfo getLastWidth] - [$terrainTiledLayer getWidth]}] + [$terrainTiledLayer getCellWidth]}]
        }
    }
    

    method keepOnMapMaxY {newY} {
        set y [[[my jget geographicMapInterface] getAllBinaryTiledLayer] getYP]
        if {[expr {$y > [jint [expr {[my jget maxBottom] + [my jget border]}]]}]} {
            return false
        } else {
            return true
        }
    }
    

    method keepOnMapMinY {newY} {
        set y [[[my jget geographicMapInterface] getAllBinaryTiledLayer] getYP]
        if {[expr {$y < [expr {-[my jget border]}]}]} {
            return false
        } else {
            return true
        }
    }
    

    method keepOnMapMaxX {newX} {
        set x [[[my jget geographicMapInterface] getAllBinaryTiledLayer] getXP]
        if {[expr {$x < [jint [expr {[expr {-[my jget maxRight]}] - [my jget border]}]]}]} {
            return false
        } else {
            return true
        }
    }
    

    method keepOnMapMinX {newX} {
        set x [[[my jget geographicMapInterface] getAllBinaryTiledLayer] getXP]
        if {[expr {$x > [my jget border]}]} {
            return false
        } else {
            return true
        }
    }
}

namespace eval ::ScrollMapPlayerGameInput {
}


