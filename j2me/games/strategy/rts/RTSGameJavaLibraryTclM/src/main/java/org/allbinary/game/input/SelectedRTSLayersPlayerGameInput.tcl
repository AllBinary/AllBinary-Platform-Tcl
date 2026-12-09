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

if {[info object isa class ::SelectedRTSLayersPlayerGameInput]} {
    oo::define ::SelectedRTSLayersPlayerGameInput superclass ::PlayerGameInput
} else {
oo::class create ::SelectedRTSLayersPlayerGameInput {
    superclass ::PlayerGameInput
}
}

oo::define ::SelectedRTSLayersPlayerGameInput {
    method initDefaults_SelectedRTSLayersPlayerGameInput {} {
        my jset inputProcessorArray {}
        my jset list {}
        my jset isSingleKeyProcessing false
        my jset selectedRTSLayersList {}
        my jset preSelectedRTSLayersList {}
        my jset paintSelectedRTSLayersList {}
        my jset rtsPlayerLayerInterface {}
        my jset selectRTSLayerVisitorInterface {}
        my jset upgradeGameNotificationEvent {}
        my jset noMoneyGameNotificationEvent {}
        my jset downgradeGameNotificationEvent {}
    }
    method initFields_SelectedRTSLayersPlayerGameInput {} {
        my jset inputProcessorArray [jarray [[::InputFactory::getInstance] jget MAX] {} {ClassOrInterfaceType}]
        
        my jset isSingleKeyProcessing [expr {[[::Features::getInstance] isFeature [[::InputFeatureFactory::getInstance] jget SINGLE_KEY_REPEAT_PRESS]] || [[::Features::getInstance] isFeature [[::InputFeatureFactory::getInstance] jget SINGLE_KEY_PRESS]]}]
        my jset selectedRTSLayersList [::BasicArrayListD new]
        my jset preSelectedRTSLayersList [::BasicArrayListD new]
        my jset paintSelectedRTSLayersList [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        
        
        
        
        
        return
    }
    
    constructor {towerInfoPaintable rtsPlayerLayerInterface list playerInputId selectRTSLayerVisitorFactoryInterface} {
        my initDefaults_SelectedRTSLayersPlayerGameInput
        next $list [::BasicArrayListD new] $playerInputId
        my initFields_SelectedRTSLayersPlayerGameInput
        my initInputProcessors
        my jset rtsPlayerLayerInterface $rtsPlayerLayerInterface
        my jset list $list
        my jset selectRTSLayerVisitorInterface [$selectRTSLayerVisitorFactoryInterface create [self]]
        set smallIntegerSingletonFactory [::SmallIntegerSingletonFactory::getInstance]
        set basicColorFactory [::BasicColorFactory::getInstance]
        my jset upgradeGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget UPGRADE] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget PINK] [[::BooleanFactory::getInstance] jget FALSE]]
        my jset noMoneyGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget NO_MONEY] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget PINK] [[::BooleanFactory::getInstance] jget FALSE]]
        my jset downgradeGameNotificationEvent [::GameNotificationEvent new [self] [[::RTSGameStrings::getInstance] jget DOWNGRADE] [$smallIntegerSingletonFactory getAt 2] [$basicColorFactory jget PINK] [[::BooleanFactory::getInstance] jget FALSE]]
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        set geographicMapCompositeInterface $allBinaryGameLayerManager
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        [my jget upgradeGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
        [my jget noMoneyGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
        [my jget downgradeGameNotificationEvent] setBasicColorP [$geographicMapInterface getForegroundBasicColor]
    }
    
    method isSelected {args} {
        if {[llength $args] == 1} {
            lassign $args rtsLayer
        if {[[my jget selectedRTSLayersList] contains $rtsLayer]} {
            return true
        } else {
            return false
        }
            return
        }
        return [next {*}$args]
    }
    
    method upgrade {args} {
        if {[llength $args] == 0} {
        set anyChanged false
        for {set index [jint [expr {[[my jget selectedRTSLayersList] size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set rtsLayer [[my jget selectedRTSLayersList] get $index]
            if {[$rtsLayer isUpgradeable]} {
                set capital [[my jget rtsPlayerLayerInterface] getCapital]
                set upgradeCost [$rtsLayer getUpgradeCost]
                if {[expr {$upgradeCost <= [$capital getTotalMoney]}]} {
                    set anyChanged true
                    [my jget rtsPlayerLayerInterface] add [::UpgradeSound::getInstance]
                    $rtsLayer upgrade
                    $capital removeMoney $upgradeCost
                    if {[expr {![[my jget rtsPlayerLayerInterface] implmentsArtificialIntelligenceCompositeInterface]}]} {
                        [::GameNotificationEventHandler::getInstance] fireEvent [my jget upgradeGameNotificationEvent]
                    }
                } else {
                    [my jget rtsPlayerLayerInterface] add [::ErrorSound::getInstance]
                    if {[expr {![[my jget rtsPlayerLayerInterface] implmentsArtificialIntelligenceCompositeInterface]}]} {
                        [::GameNotificationEventHandler::getInstance] fireEvent [my jget noMoneyGameNotificationEvent]
                    }
                }
            }
        }
        if {$anyChanged} {
            set rtsPlayerGameInput [[my jget rtsPlayerLayerInterface] getPlayerGameInput]
            $rtsPlayerGameInput updatePaintable
        }
            return
        }
        return [next {*}$args]
    }
    
    method downgrade {args} {
        if {[llength $args] == 0} {
        set anyChanged false
        for {set index [[my jget selectedRTSLayersList] size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set rtsLayer [[my jget selectedRTSLayersList] get $index]
            if {[$rtsLayer isDowngradeable]} {
                set anyChanged true
                [my jget rtsPlayerLayerInterface] add [::DowngradeSound::getInstance]
                set downgradeCost [$rtsLayer getDowngradeCost]
                $rtsLayer downgrade
                set capital [[my jget rtsPlayerLayerInterface] getCapital]
                $capital addMoney $downgradeCost
                if {[expr {![[my jget rtsPlayerLayerInterface] implmentsArtificialIntelligenceCompositeInterface]}]} {
                    [::GameNotificationEventHandler::getInstance] fireEvent [my jget downgradeGameNotificationEvent]
                }
            }
        }
        if {$anyChanged} {
            set rtsPlayerGameInput [[my jget rtsPlayerLayerInterface] getPlayerGameInput]
            $rtsPlayerGameInput updatePaintable
        }
            return
        }
        return [next {*}$args]
    }
    

    method initInputProcessors {} {
        [my jget inputProcessorArray] set [::Canvas::staticGet_KEY_NUM1] [::SelectedRTSLayersPlayerUpgradeGameInputProcessor new [self]]
        [my jget inputProcessorArray] set [::Canvas::staticGet_KEY_NUM3] [::SelectedRTSLayersPlayerDowngradeGameInputProcessor new [self]]
        ::GameInputProcessorUtil::init [my jget inputProcessorArray]
    }
    

    method processInputKey {key} {
        if {[expr {[my jget selectedRTSLayersList] ne {}}]} {
            [[my jget inputProcessorArray] get $key] processEvent [::AllBinaryGameLayerManager::getNullInstance] [::GameKeyEvent::staticGet_NONE]
        }
    }
    

    method processInput {layerManager} {
        try {
            set size [[my jget list] size]
            set key 0
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set gameKeyEvent [[my jget list] get $index]
                set key [$gameKeyEvent getKey]
                my processInputKey $key
            }
            if {[my jget isSingleKeyProcessing]} {
                my clear
            } else {
                my update
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget gameInputStrings] jget PROCESS_INPUT] $e
        }
    }
    

    method getSelectedBasicArrayList {} {
        return [my jget selectedRTSLayersList]
    }
    

    method addSelectedRTSLayer {selectedLayer} {
        my jset paintSelectedRTSLayersList [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        if {[expr {$selectedLayer eq [::CollidableDestroyableDamageableLayer::getNullInstance]}]} {
            my deselectAll
            [my jget selectedRTSLayersList] clear
        } else {
            if {[expr {![[my jget selectedRTSLayersList] contains $selectedLayer]}]} {
                [my jget selectedRTSLayersList] add $selectedLayer
            }
        }
        my jset paintSelectedRTSLayersList [my jget selectedRTSLayersList]
    }
    
    method setSelectedRTSLayer {args} {
        if {[llength $args] == 1} {
            lassign $args selectedLayer
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Selected Layer: "
        if {[expr {$selectedLayer ne {}}]} {
            $stringBuffer append [$selectedLayer getName]
        }
        [my jget logUtil] putF [jstr $stringBuffer] [self] "setSelectedRTSLayer"
        my jset paintSelectedRTSLayersList [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        [my jget selectRTSLayerVisitorInterface] visit $selectedLayer
        my deselectAll
        if {[expr {[[my jget selectedRTSLayersList] size] > 0}]} {
            [my getPreSelectedRTSLayersList] clear
            set tempList [my getPreSelectedRTSLayersList]
            my jset preSelectedRTSLayersList [my jget selectedRTSLayersList]
            my jset selectedRTSLayersList $tempList
            [my jget logUtil] putF [jstr [[[::StringMaker new] append "Preselected: "] append [jstr [my jget preSelectedRTSLayersList]]]] [self] "setSelectedRTSLayer"
        }
        if {[expr {$selectedLayer ne [::CollidableDestroyableDamageableLayer::getNullInstance]}]} {
            [my jget selectedRTSLayersList] add $selectedLayer
        }
        my jset paintSelectedRTSLayersList [my jget selectedRTSLayersList]
            return
        }
        return [next {*}$args]
    }
    

    method getLastSelectedRtsLayer {} {
        if {[my isAnyRTSLayerSelected]} {
            return [[my jget selectedRTSLayersList] get [jint [expr {[[my jget selectedRTSLayersList] size] - 1}]]]
        } else {
            return [::CollidableDestroyableDamageableLayer::getNullInstance]
        }
    }
    

    method selectAllPreselected {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Select all Preselected: "
        $stringBuffer append [jstr [my jget preSelectedRTSLayersList]]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "selectAllPreselected"
        for {set index [jint [expr {[[my jget preSelectedRTSLayersList] size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set rtsLayer [[my jget preSelectedRTSLayersList] get $index]
            $rtsLayer select
        }
    }
    

    method deselectAllPreselected {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Deselect all Preselected: "
        $stringBuffer append [jstr [my jget preSelectedRTSLayersList]]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "deselectAllPreselected"
        for {set index [jint [expr {[[my jget preSelectedRTSLayersList] size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set rtsLayer [[my jget preSelectedRTSLayersList] get $index]
            $rtsLayer deselect
        }
        [my jget preSelectedRTSLayersList] clear
    }
    

    method deselectAll {} {
        for {set index [jint [expr {[[my jget selectedRTSLayersList] size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set rtsLayer [[my jget selectedRTSLayersList] get $index]
            $rtsLayer deselect
        }
    }
    

    method isAnyRTSLayerSelected {} {
        if {[expr {[[my jget selectedRTSLayersList] size] == 0}]} {
            return false
        }
        return true
    }
    

    method getPaintSelectedRTSLayersList {} {
        return [my jget paintSelectedRTSLayersList]
    }
    

    method getPreSelectedRTSLayersList {} {
        return [my jget preSelectedRTSLayersList]
    }
}
jregisterclass {org.allbinary.game.input.SelectedRTSLayersPlayerGameInput} ::SelectedRTSLayersPlayerGameInput

namespace eval ::SelectedRTSLayersPlayerGameInput {
}


