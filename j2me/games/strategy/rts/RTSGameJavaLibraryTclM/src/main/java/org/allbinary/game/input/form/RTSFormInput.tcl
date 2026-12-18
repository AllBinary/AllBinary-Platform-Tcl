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
# package org.allbinary.game.input.form

if {[info object isa class ::RTSFormInput]} {
    oo::define ::RTSFormInput superclass ::JObject
} else {
oo::class create ::RTSFormInput {
    superclass ::JObject
}
}

oo::define ::RTSFormInput {
    method initDefaults_RTSFormInput {} {
        my variable logUtil groupCommonFactory hashtable newUnconstructedRTSLayerInterfaceArray groupInterfaceArray selectedGeographicCellPosition stickyItemSelected selectedStickyItemIndex selectedStickyItem
        set logUtil {}
        set groupCommonFactory {}
        set hashtable {}
        set newUnconstructedRTSLayerInterfaceArray {}
        set groupInterfaceArray {}
        set selectedGeographicCellPosition {}
        set stickyItemSelected false
        set selectedStickyItemIndex 0
        set selectedStickyItem {}
    }
    method initFields_RTSFormInput {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset groupCommonFactory [::GroupCommonFactory::getInstance]
        my jset hashtable [[::StdUtil::getInstance] createHashtable]
        my jset newUnconstructedRTSLayerInterfaceArray [jarray 7 {} {ClassOrInterfaceType}]
        
        my jset selectedGeographicCellPosition [::SimpleGeographicMapCellPositionFactory::staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION]
        
        
        my jset selectedStickyItem [::ABCustomItem::getNullInstance]
        return
    }
    
    constructor {groupInterfaceArray} {
        my initDefaults_RTSFormInput
        next
        my initFields_RTSFormInput
        set size [[my jget newUnconstructedRTSLayerInterfaceArray] length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            [my jget newUnconstructedRTSLayerInterfaceArray] set $index [::CollidableDestroyableDamageableLayer::getNullInstance]
        }
        my jset groupInterfaceArray $groupInterfaceArray
        [my jget hashtable] put [[::DirectionFactory::getInstance] jget NAME] [[::DirectionFactory::getInstance] jget DOWN]
        if {[expr {$groupInterfaceArray ne {}}]} {
            [my jget hashtable] put [[my jget groupCommonFactory] jget ID] $groupInterfaceArray
        }
    }
    

    method setAllBinaryGameLayerManager {allBinaryGameLayerManager} {
    }
    

    method processAtPoint {associatedRtsLayer rtsPlayerLayerInterface layerManager point} {
        set index [my getIndexAt $rtsPlayerLayerInterface $point]
        if {[expr {$index < 0}]} {
            return
        }
        set scrollSelectionForm [$rtsPlayerLayerInterface getCurrentScrollSelectionForm]
        set item [$scrollSelectionForm get $index]
        if {[expr {$item eq {}}]} {
            return
        }
        my processGameSpecific $associatedRtsLayer $rtsPlayerLayerInterface $layerManager $item $index
    }
    

    method process {layerManager} {
        my setAllBinaryGameLayerManager $layerManager
    }
    

    method processGameSpecific {associatedRtsLayer rtsPlayerLayerInterface layerManager item index} {
    }
    

    method processSticky {associatedRtsLayer rtsPlayerLayerInterface layerManager point} {
        set index [my getIndexAt $rtsPlayerLayerInterface $point]
        if {[expr {$index < 0}]} {
            return false
        }
        set scrollSelectionForm [$rtsPlayerLayerInterface getCurrentScrollSelectionForm]
        set item [$scrollSelectionForm get $index]
        if {[expr {$item eq {}}]} {
            return false
        }
        my processStickyGameSpecific $associatedRtsLayer $rtsPlayerLayerInterface $layerManager $item $index
        return true
    }
    

    method processStickyGameSpecific {associatedRtsLayer rtsPlayerLayerInterface layerManager item index} {
    }
    

    method getItemAt {rtsPlayerLayerInterface point} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "Point: "] append [[::StringUtil::getInstance] toString1 $point]]] [self] "getItemAt"
        set scrollSelectionForm [$rtsPlayerLayerInterface getCurrentScrollSelectionForm]
        return [$scrollSelectionForm getSelectedItem $point]
    }
    

    method getIndexAt {rtsPlayerLayerInterface point} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "Point: "] append [[::StringUtil::getInstance] toString1 $point]]] [self] "getItemAt"
        set scrollSelectionForm [$rtsPlayerLayerInterface getCurrentScrollSelectionForm]
        return [$scrollSelectionForm getSelectedIndexForPoint $point]
    }
    

    method getInstance {layerManager aItem geographicMapCellPosition} {
        set item $aItem
        set layerInterfaceFactoryInterface [$item getLayerInterfaceFactoryInterface]
        set cellPoint [$geographicMapCellPosition getPoint]
        if {[expr {$layerInterfaceFactoryInterface ne {}}]} {
            [my jget hashtable] put [::AllBinaryGameLayerManager::staticGet_ID] $layerManager
            return [$layerInterfaceFactoryInterface getNextInstance [my getHashtable] [$cellPoint getX] [$cellPoint getY] [$cellPoint getZ]]
        }
        return [::CollidableDestroyableDamageableLayer::getNullInstance]
    }
    

    method getSelectedGeographicCellPosition {} {
        return [my jget selectedGeographicCellPosition]
    }
    

    method setSelectedGeographicCellPosition {selectedGeographicCellPosition} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "Selected GeographicMapCellPosition: "] append [jstr $selectedGeographicCellPosition]]] [self] "setSelectedGeographicCellPosition"
        my jset selectedGeographicCellPosition $selectedGeographicCellPosition
    }
    

    method isStickyItemSelected {} {
        return [my jget stickyItemSelected]
    }
    

    method setStickyItemSelected {stickyItemSelected} {
        my jset stickyItemSelected $stickyItemSelected
    }
    

    method getSelectedStickyItem {} {
        return [my jget selectedStickyItem]
    }
    

    method setSelectedStickyItem {selectedStickyItem} {
        my jset selectedStickyItem $selectedStickyItem
    }
    

    method getSelectedStickyItemIndex {} {
        return [my jget selectedStickyItemIndex]
    }
    

    method setSelectedStickyItemIndex {selectedStickyItemIndex} {
        my jset selectedStickyItemIndex $selectedStickyItemIndex
    }
    

    method getHashtable {} {
        return [my jget hashtable]
    }
}
jregisterclass {org.allbinary.game.input.form.RTSFormInput} ::RTSFormInput

namespace eval ::RTSFormInput {
}


