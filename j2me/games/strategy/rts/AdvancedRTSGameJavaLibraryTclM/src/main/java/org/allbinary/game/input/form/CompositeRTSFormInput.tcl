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
        my jset rtsFormInputArray {}
        my jset itemIndex {}
        my jset isPrimaryWaypointCreator false
    }
    method initFields_CompositeRTSFormInput {} {
        
        
        
        return
    }
    
    constructor {groupInterface isPrimaryWaypointCreator itemIndex} {
        my initDefaults_CompositeRTSFormInput
        next $groupInterface
        my initFields_CompositeRTSFormInput
        my jset itemIndex $itemIndex
        my jset isPrimaryWaypointCreator $isPrimaryWaypointCreator
        my jset rtsFormInputArray [jarray 2 {} {ClassOrInterfaceType}]
        [my jget rtsFormInputArray] set 0 [::WaypointRTSFormInput new [my jget groupInterfaceArray] $isPrimaryWaypointCreator]
        [my jget rtsFormInputArray] set 1 [::UnitRTSFormInput new [my jget groupInterfaceArray]]
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
        my [jsupermethod [self class] setAllBinaryGameLayerManager] $allBinaryGameLayerManager
        set geographicMapCompositeInterface $allBinaryGameLayerManager
        set geographicMapInterface [[$geographicMapCompositeInterface getGeographicMapInterface] get 0]
        set size [[my jget rtsFormInputArray] length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            [[my jget rtsFormInputArray] get $index] setAllBinaryGameLayerManager $allBinaryGameLayerManager
        }
    }
    

    method processAtPoint {associatedRtsLayer rtsPlayerLayerInterface layerManager point} {
        set scrollSelectionForm [$rtsPlayerLayerInterface getCurrentScrollSelectionForm]
        set index [$scrollSelectionForm getSelectedIndexForPoint $point]
        if {[expr {[my isStickyItemSelected] && [expr {$associatedRtsLayer eq [::CollidableDestroyableDamageableLayer::getNullInstance]}]}]} {
            if {[expr {[my getSelectedStickyItemIndex] <= [[my jget itemIndex] get 0]}]} {
                [[my jget rtsFormInputArray] get 0] processAtPoint $associatedRtsLayer $rtsPlayerLayerInterface $layerManager $point
            }
        } elseif {[expr {$index > [[my jget itemIndex] get 0]}]} {
            [[my jget rtsFormInputArray] get 1] processAtPoint $associatedRtsLayer $rtsPlayerLayerInterface $layerManager $point
        }
    }
    

    method processGameSpecific {associatedRtsLayer rtsPlayerLayerInterface layerManager item index} {
        set commonStrings [::CommonStrings::getInstance]
        [my jget logUtil] putF [string cat [string cat [string cat [[::CommonLabels::getInstance] jget INDEX_LABEL] [jstr $index]] " > "] [jstr [[my jget itemIndex] get 0]]] [self] [$commonStrings jget PROCESS]
        if {[expr {[my isStickyItemSelected] && [expr {$associatedRtsLayer eq [::CollidableDestroyableDamageableLayer::getNullInstance]}]}]} {
            if {[expr {[my getSelectedStickyItemIndex] <= [[my jget itemIndex] get 0]}]} {
                [[my jget rtsFormInputArray] get 0] processGameSpecific $associatedRtsLayer $rtsPlayerLayerInterface $layerManager $item $index
            }
        } elseif {[expr {$index > [[my jget itemIndex] get 0]}]} {
            [[my jget rtsFormInputArray] get 1] processGameSpecific $associatedRtsLayer $rtsPlayerLayerInterface $layerManager $item $index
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


