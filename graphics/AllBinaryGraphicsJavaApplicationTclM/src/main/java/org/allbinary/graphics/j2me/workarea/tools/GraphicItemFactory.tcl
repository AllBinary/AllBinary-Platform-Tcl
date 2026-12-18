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
# package org.allbinary.graphics.j2me.workarea.tools

if {[info object isa class ::GraphicItemFactory]} {
    oo::define ::GraphicItemFactory superclass ::JObject
} else {
oo::class create ::GraphicItemFactory {
    superclass ::JObject
}
}

oo::define ::GraphicItemFactory {
    method initDefaults_GraphicItemFactory {} {
        my variable graphicItems DEFAULT
        set graphicItems {}
        set DEFAULT {}
    }
    method initFields_GraphicItemFactory {} {
        
        my jset DEFAULT [::SelectionToolFactory new]
        return
    }
    
    
    constructor {} {
        my initDefaults_GraphicItemFactory
        next
        my initFields_GraphicItemFactory
        my jset graphicItems [[::StdUtil::getInstance] createHashMap]
        [my jget graphicItems] put [::LinesGraphicItem::getStaticName] [::LinesGraphicItemFactory new]
    }
    
    method getInstance {args} {
        if {[llength $args] == 1 && [joverload $args {String}]} {
            lassign $args itemName
        set graphicsItemInterfaceFactoryInterface [[my jget graphicItems] get $itemName]
        if {[expr {$graphicsItemInterfaceFactoryInterface eq {}}]} {
            set graphicsItemInterfaceFactoryInterface [my jget DEFAULT]
        }
        return $graphicsItemInterfaceFactoryInterface
            return
        }
        if {[llength $args] == 1 && [joverload $args {BasicArrayList}]} {
            lassign $args graphicItemNodeList
        set numberOfItems [$graphicItemNodeList size]
        set graphicItemHashMap [[::StdUtil::getInstance] createHashMap]
        if {[::LOGGING::contains [::LOGGING::staticGet_MENUEVENT]]} {
        }
        for {set index 0} {[expr {$index < $numberOfItems}]} {jpostincr index 1} {
            set graphicItem [::GraphicItemBuilder::getInstance [$graphicItemNodeList get $index]]
            $graphicItemHashMap put [$graphicItem getTreeNode] $graphicItem
        }
        return $graphicItemHashMap
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory} ::GraphicItemFactory

namespace eval ::GraphicItemFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GraphicItemFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::GraphicItemFactory::staticGet_instance]
    }
}


