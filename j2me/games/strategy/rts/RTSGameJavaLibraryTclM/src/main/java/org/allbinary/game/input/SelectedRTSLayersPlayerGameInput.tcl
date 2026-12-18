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
        my variable inputProcessorArray list isSingleKeyProcessing selectedRTSLayersList preSelectedRTSLayersList paintSelectedRTSLayersList rtsPlayerLayerInterface selectRTSLayerVisitorInterface upgradeGameNotificationEvent noMoneyGameNotificationEvent downgradeGameNotificationEvent
        set inputProcessorArray {}
        set list {}
        set isSingleKeyProcessing false
        set selectedRTSLayersList {}
        set preSelectedRTSLayersList {}
        set paintSelectedRTSLayersList {}
        set rtsPlayerLayerInterface {}
        set selectRTSLayerVisitorInterface {}
        set upgradeGameNotificationEvent {}
        set noMoneyGameNotificationEvent {}
        set downgradeGameNotificationEvent {}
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
        my variable selectedRTSLayersList rtsPlayerLayerInterface
        set anyChanged false
        for {set index [jint [expr {[$selectedRTSLayersList size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set rtsLayer [$selectedRTSLayersList get $index]
            if {[$rtsLayer isUpgradeable]} {
                set capital [$rtsPlayerLayerInterface getCapital]
                set upgradeCost [$rtsLayer getUpgradeCost]
                if {[expr {$upgradeCost <= [$capital getTotalMoney]}]} {
                    set anyChanged true
                    $rtsPlayerLayerInterface add [::UpgradeSound::getInstance]
                    $rtsLayer upgrade
                    $capital removeMoney $upgradeCost
                    if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                        [::GameNotificationEventHandler::getInstance] fireEvent [my jget upgradeGameNotificationEvent]
                    }
                } else {
                    $rtsPlayerLayerInterface add [::ErrorSound::getInstance]
                    if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                        [::GameNotificationEventHandler::getInstance] fireEvent [my jget noMoneyGameNotificationEvent]
                    }
                }
            }
        }
        if {$anyChanged} {
            set rtsPlayerGameInput [$rtsPlayerLayerInterface getPlayerGameInput]
            $rtsPlayerGameInput updatePaintable
        }
            return
        }
        return [next {*}$args]
    }
    
    method downgrade {args} {
        if {[llength $args] == 0} {
        my variable selectedRTSLayersList rtsPlayerLayerInterface
        set anyChanged false
        for {set index [$selectedRTSLayersList size]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set rtsLayer [$selectedRTSLayersList get $index]
            if {[$rtsLayer isDowngradeable]} {
                set anyChanged true
                $rtsPlayerLayerInterface add [::DowngradeSound::getInstance]
                set downgradeCost [$rtsLayer getDowngradeCost]
                $rtsLayer downgrade
                set capital [$rtsPlayerLayerInterface getCapital]
                $capital addMoney $downgradeCost
                if {[expr {![$rtsPlayerLayerInterface implmentsArtificialIntelligenceCompositeInterface]}]} {
                    [::GameNotificationEventHandler::getInstance] fireEvent [my jget downgradeGameNotificationEvent]
                }
            }
        }
        if {$anyChanged} {
            set rtsPlayerGameInput [$rtsPlayerLayerInterface getPlayerGameInput]
            $rtsPlayerGameInput updatePaintable
        }
            return
        }
        return [next {*}$args]
    }
    

    method initInputProcessors {} {
        my variable inputProcessorArray
        $inputProcessorArray set [::Canvas::staticGet_KEY_NUM1] [::SelectedRTSLayersPlayerUpgradeGameInputProcessor new [self]]
        $inputProcessorArray set [::Canvas::staticGet_KEY_NUM3] [::SelectedRTSLayersPlayerDowngradeGameInputProcessor new [self]]
        ::GameInputProcessorUtil::init $inputProcessorArray
    }
    

    method processInputKey {key} {
        if {[expr {[my jget selectedRTSLayersList] ne {}}]} {
            [[my jget inputProcessorArray] get $key] processEvent [::AllBinaryGameLayerManager::getNullInstance] [::GameKeyEvent::staticGet_NONE]
        }
    }
    

    method processInput {layerManager} {
        my variable list
        try {
            set size [$list size]
            set key 0
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set gameKeyEvent [$list get $index]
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
        my variable selectedRTSLayersList paintSelectedRTSLayersList
        my jset paintSelectedRTSLayersList [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        if {[expr {$selectedLayer eq [::CollidableDestroyableDamageableLayer::getNullInstance]}]} {
            my deselectAll
            $selectedRTSLayersList clear
        } else {
            if {[expr {![$selectedRTSLayersList contains $selectedLayer]}]} {
                $selectedRTSLayersList add $selectedLayer
            }
        }
        my jset paintSelectedRTSLayersList $selectedRTSLayersList
    }
    
    method setSelectedRTSLayer {args} {
        if {[llength $args] == 1} {
            lassign $args selectedLayer
        my variable selectedRTSLayersList preSelectedRTSLayersList paintSelectedRTSLayersList
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Selected Layer: "
        if {[expr {$selectedLayer ne {}}]} {
            $stringBuffer append [$selectedLayer getName]
        }
        [my jget logUtil] putF [jstr $stringBuffer] [self] "setSelectedRTSLayer"
        my jset paintSelectedRTSLayersList [[::BasicArrayListUtil::getInstance] getImmutableInstance]
        [my jget selectRTSLayerVisitorInterface] visit $selectedLayer
        my deselectAll
        if {[expr {[$selectedRTSLayersList size] > 0}]} {
            [my getPreSelectedRTSLayersList] clear
            set tempList [my getPreSelectedRTSLayersList]
            my jset preSelectedRTSLayersList $selectedRTSLayersList
            my jset selectedRTSLayersList $tempList
            [my jget logUtil] putF [jstr [[[::StringMaker new] append "Preselected: "] append [jstr $preSelectedRTSLayersList]]] [self] "setSelectedRTSLayer"
        }
        if {[expr {$selectedLayer ne [::CollidableDestroyableDamageableLayer::getNullInstance]}]} {
            $selectedRTSLayersList add $selectedLayer
        }
        my jset paintSelectedRTSLayersList $selectedRTSLayersList
            return
        }
        return [next {*}$args]
    }
    

    method getLastSelectedRtsLayer {} {
        my variable selectedRTSLayersList
        if {[my isAnyRTSLayerSelected]} {
            return [$selectedRTSLayersList get [jint [expr {[$selectedRTSLayersList size] - 1}]]]
        } else {
            return [::CollidableDestroyableDamageableLayer::getNullInstance]
        }
    }
    

    method selectAllPreselected {} {
        my variable preSelectedRTSLayersList
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Select all Preselected: "
        $stringBuffer append [jstr $preSelectedRTSLayersList]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "selectAllPreselected"
        for {set index [jint [expr {[$preSelectedRTSLayersList size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set rtsLayer [$preSelectedRTSLayersList get $index]
            $rtsLayer select
        }
    }
    

    method deselectAllPreselected {} {
        my variable preSelectedRTSLayersList
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Deselect all Preselected: "
        $stringBuffer append [jstr $preSelectedRTSLayersList]
        [my jget logUtil] putF [jstr $stringBuffer] [self] "deselectAllPreselected"
        for {set index [jint [expr {[$preSelectedRTSLayersList size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set rtsLayer [$preSelectedRTSLayersList get $index]
            $rtsLayer deselect
        }
        $preSelectedRTSLayersList clear
    }
    

    method deselectAll {} {
        my variable selectedRTSLayersList
        for {set index [jint [expr {[$selectedRTSLayersList size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set rtsLayer [$selectedRTSLayersList get $index]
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


