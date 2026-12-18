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
# package org.allbinary.game.input.form
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RTSFormInput}

if {[info object isa class ::CompositeRTSFormInput]} {
    oo::define ::CompositeRTSFormInput superclass ::RTSFormInput
} else {
oo::class create ::CompositeRTSFormInput {
    superclass ::RTSFormInput
}
}

oo::define ::CompositeRTSFormInput {
    method initDefaults_CompositeRTSFormInput {} {
        my variable rtsFormInputArray itemIndex isPrimaryWaypointCreator
        set rtsFormInputArray {}
        set itemIndex {}
        set isPrimaryWaypointCreator false
    }
    method initFields_CompositeRTSFormInput {} {
        
        
        
        return
    }
    
    constructor {groupInterface isPrimaryWaypointCreator itemIndex} {
        my initDefaults_CompositeRTSFormInput
        next $groupInterface
        my jset itemIndex $itemIndex
        my jset isPrimaryWaypointCreator $isPrimaryWaypointCreator
        my jset rtsFormInputArray [jarray 2 {} {ClassOrInterfaceType}]
        [my jget rtsFormInputArray] set 0 [::WaypointRTSFormInput new [my jget groupInterfaceArray] $isPrimaryWaypointCreator]
        [my jget rtsFormInputArray] set 1 [::UnitRTSFormInput new [my jget groupInterfaceArray]]
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        my variable rtsFormInputArray
        my [jsupermethod [self class] setAllBinaryGameLayerManager] $allBinaryGameLayerManager
        set geographicMapCompositeInterface $allBinaryGameLayerManager
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        set size [$rtsFormInputArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            [$rtsFormInputArray get $index] setAllBinaryGameLayerManager $allBinaryGameLayerManager
        }
    }
    

    method processAtPoint {associatedRtsLayer rtsPlayerLayerInterface layerManager point} {
        my variable rtsFormInputArray itemIndex
        set scrollSelectionForm [$rtsPlayerLayerInterface getCurrentScrollSelectionForm]
        set index [$scrollSelectionForm getSelectedIndexForPoint $point]
        if {[expr {[my isStickyItemSelected] && [expr {$associatedRtsLayer eq [::CollidableDestroyableDamageableLayer::getNullInstance]}]}]} {
            if {[expr {[my getSelectedStickyItemIndex] <= [$itemIndex get 0]}]} {
                [$rtsFormInputArray get 0] processAtPoint $associatedRtsLayer $rtsPlayerLayerInterface $layerManager $point
            }
        } elseif {[expr {$index > [$itemIndex get 0]}]} {
            [$rtsFormInputArray get 1] processAtPoint $associatedRtsLayer $rtsPlayerLayerInterface $layerManager $point
        }
    }
    

    method processGameSpecific {associatedRtsLayer rtsPlayerLayerInterface layerManager item index} {
        my variable rtsFormInputArray itemIndex
        set commonStrings [::CommonStrings::getInstance]
        [my jget logUtil] putF [string cat [string cat [string cat [[::CommonLabels::getInstance] jget INDEX_LABEL] [jstr $index]] " > "] [jstr [$itemIndex get 0]]] [self] [$commonStrings jget PROCESS]
        if {[expr {[my isStickyItemSelected] && [expr {$associatedRtsLayer eq [::CollidableDestroyableDamageableLayer::getNullInstance]}]}]} {
            if {[expr {[my getSelectedStickyItemIndex] <= [$itemIndex get 0]}]} {
                [$rtsFormInputArray get 0] processGameSpecific $associatedRtsLayer $rtsPlayerLayerInterface $layerManager $item $index
            }
        } elseif {[expr {$index > [$itemIndex get 0]}]} {
            [$rtsFormInputArray get 1] processGameSpecific $associatedRtsLayer $rtsPlayerLayerInterface $layerManager $item $index
        }
    }
    

    method processSticky {associatedRtsLayer rtsPlayerLayerInterface layerManager point} {
        return [[[my jget rtsFormInputArray] get 0] processSticky $associatedRtsLayer $rtsPlayerLayerInterface $layerManager $point]
    }
    

    method processStickyGameSpecific {associatedRtsLayer rtsPlayerLayerInterface layerManager item index} {
        [[my jget rtsFormInputArray] get 0] processStickyGameSpecific $associatedRtsLayer $rtsPlayerLayerInterface $layerManager $item $index
    }
    

    method getSelectedStickyItemIndex {} {
        return [[[my jget rtsFormInputArray] get 0] getSelectedStickyItemIndex]
    }
    

    method isStickyItemSelected {} {
        return [[[my jget rtsFormInputArray] get 0] isStickyItemSelected]
    }
    

    method setStickyItemSelected {stickyItemSelected} {
        [[my jget rtsFormInputArray] get 0] setStickyItemSelected $stickyItemSelected
    }
    

    method getSelectedStickyItem {} {
        return [[[my jget rtsFormInputArray] get 0] getSelectedStickyItem]
    }
    

    method setSelectedStickyItem {selectedStickyItem} {
        [[my jget rtsFormInputArray] get 0] setSelectedStickyItem $selectedStickyItem
    }
}
jregisterclass {org.allbinary.game.input.form.CompositeRTSFormInput} ::CompositeRTSFormInput

namespace eval ::CompositeRTSFormInput {
}


