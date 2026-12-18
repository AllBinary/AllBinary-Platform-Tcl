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

if {[info object isa class ::InventorySearchProductUtil]} {
    oo::define ::InventorySearchProductUtil superclass ::JObject
} else {
oo::class create ::InventorySearchProductUtil {
    superclass ::JObject
}
}

oo::define ::InventorySearchProductUtil {
    method initDefaults_InventorySearchProductUtil {} {
        my variable logUtil commonStrings ITEM_NOT_FOUND
        set logUtil {}
        set commonStrings {}
        set ITEM_NOT_FOUND {}
    }
    method initFields_InventorySearchProductUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset ITEM_NOT_FOUND "Item Not Found."
        return
    }

    constructor {} {
        my initDefaults_InventorySearchProductUtil
        next
        my initFields_InventorySearchProductUtil
    }
    
    

    method getProduct {abeClientInformation searchRequest product} {
        try {
            set inventoryEntityInterface [[::InventoryEntityFactory::getInstance] getInventoryEntityInstance]
            set itemInterface [$inventoryEntityInterface getItem $product]
            if {[expr {$itemInterface ne {}}]} {
                set viewDocumentInterface [::TransformStoreDocumentFactory::getInstance $searchRequest]
                [$viewDocumentInterface getBaseNode] appendChild [[::BasicItemView new $itemInterface [::BasicArrayListD new]] toXmlNode [$viewDocumentInterface getDoc]]
                set success [::XmlDocumentHelper::toString1 [$viewDocumentInterface getDoc]]
                set outputStr [[::StoreTransformer new $abeClientInformation [::TransformInfoHttpSearch new $searchRequest]] translate $success]
                return $outputStr
            } else {
                return [my jget ITEM_NOT_FOUND]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRODUCTSEARCHLOGGINGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "getProduct" $e
            }
            ::error [jexception Exception "Failed to getProduct"]
        }
    }
}
jregisterclass {views.generic.inventory.InventorySearchProductUtil} ::InventorySearchProductUtil

namespace eval ::InventorySearchProductUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::InventorySearchProductUtil new]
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
        return [::InventorySearchProductUtil::staticGet_instance]
    }
}


