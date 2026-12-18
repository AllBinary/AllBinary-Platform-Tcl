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
# package views.generic.inventory
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::InventoryView]} {
    oo::define ::InventoryView superclass ::HttpStoreComponentView
} else {
oo::class create ::InventoryView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::InventoryView {
    method initDefaults_InventoryView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_InventoryView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_InventoryView
        next $transformInfoInterface
        my initFields_InventoryView
    }
    

    method toXmlNode {document} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF "Starting" [self] "toXmlNode"
            }
            set inventoryEntityInterface [[::InventoryEntityFactory::getInstance] getInventoryEntityInstance]
            set inventoryNode [$document createElement [::InventoryData::staticGet_INVENTORY]]
            set itemVector [$inventoryEntityInterface getItems [::StoreFrontFactory::getInstance [[my getTransformInfoInterface] getStoreName]]]
            $inventoryNode appendChild [::ModDomHelper::createNameValueNodes $document [::SearchData::staticGet_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE] [jstr [$itemVector size]]]
            set size [$itemVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set itemInterface [$itemVector get $index]
                if {[expr {$itemInterface ne {}}]} {
                    set node [[::BasicItemView new $itemInterface [::BasicArrayListD new]] toXmlNode $document]
                    $inventoryNode appendChild $node
                } else {
                    $logUtil putF "Inventory" [self] "toXmlNode"
                }
            }
            return $inventoryNode
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "toXmlNode" $e
            }
            ::error $e
        }
    }
    

    method addDomNodeInterfaces {} {
        my addDomNodeInterface [self]
    }
    

    method view {} {
        try {
            my addDomNodeInterfaces
            return [my [jsupermethod [self class] view]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to view Inventory"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            return $error
        }
    }
}
jregisterclass {views.generic.inventory.InventoryView} ::InventoryView {::DomNodeInterface}

namespace eval ::InventoryView {
}


