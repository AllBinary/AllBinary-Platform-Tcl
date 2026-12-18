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

if {[info object isa class ::UnitItemArrayFactory]} {
    oo::define ::UnitItemArrayFactory superclass ::JObject
} else {
oo::class create ::UnitItemArrayFactory {
    superclass ::JObject
}
}

oo::define ::UnitItemArrayFactory {
    method initDefaults_UnitItemArrayFactory {} {
        my variable commonSeps basicColor resources
        set commonSeps {}
        set basicColor {}
        set resources {}
    }
    method initFields_UnitItemArrayFactory {} {
        my jset commonSeps [::CommonSeps::getInstance]
        my jset basicColor [[::BasicColorFactory::getInstance] jget WHITE]
        
        return
    }
    
    constructor {resources} {
        my initDefaults_UnitItemArrayFactory
        next
        my initFields_UnitItemArrayFactory
        my jset resources $resources
    }
    

    method createFlagItem {flagResources layerInterfaceFactoryInterface} {
        set name [$flagResources jget NAME]
        set index [jstringfind $name [[my jget commonSeps] jget SPACE] first]
        if {[expr {$index >= 0}]} {
            set name [jsubstring $name $index]
        }
        return [my createNamedFlagItem $flagResources $name $layerInterfaceFactoryInterface]
    }
    

    method createNamedFlagItem {flagResources name layerInterfaceFactoryInterface} {
        set IMAGE_CACHE [::GameFeatureImageCacheFactory::getInstance]
        set image [$IMAGE_CACHE getWithKey [$flagResources jget RESOURCE_ICON]]
        set item [::LayerInterfaceFactoryImageItem new $name $image [::ImageItem::staticGet_LAYOUT_DEFAULT] [$flagResources jget NAME] [my jget basicColor] [jarrayfrom [list [::RTSLayerTextAnimation new [[::RTSGameStrings::getInstance] jget DRAGGABLE] $image]] {ClassOrInterfaceType}] $layerInterfaceFactoryInterface]
        return $item
    }
    

    method getItems {} {
        return [::UnitItemArrayFactory::staticGet_ITEMS]
    }
    

    method getResources {} {
        return [my jget resources]
    }
    

    method indexOf {basicGameResources} {
        my variable resources
        for {set index [jint [expr {[$resources length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            if {[expr {[$resources get $index] eq $basicGameResources}]} {
                return $index
            }
        }
        return [expr {-1}]
    }
}
jregisterclass {org.allbinary.game.layer.unit.UnitItemArrayFactory} ::UnitItemArrayFactory {::ItemArraySingletonFactoryInterface}

namespace eval ::UnitItemArrayFactory {
    variable ITEMSValue {}
    variable ITEMSSet 0
    proc staticGet_ITEMS {} {
        variable ITEMSValue
        variable ITEMSSet
        if {!$ITEMSSet} {
            set ITEMSSet 1
            set ITEMSValue [[::CustomItemUtil::getInstance] jget CUSTOM_ITEM_ARRAY]
        }
        return $ITEMSValue
    }
    proc staticSet_ITEMS {value} {
        variable ITEMSValue
        variable ITEMSSet
        set ITEMSSet 1
        set ITEMSValue $value
    }
}


