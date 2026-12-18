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

if {[info object isa class ::InventorySearch]} {
    oo::define ::InventorySearch superclass ::JObject
} else {
oo::class create ::InventorySearch {
    superclass ::JObject
}
}

oo::define ::InventorySearch {
    method initDefaults_InventorySearch {} {
        my variable logUtil commonStrings basicItemData searchRequest
        set logUtil {}
        set commonStrings {}
        set basicItemData {}
        set searchRequest {}
    }
    method initFields_InventorySearch {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        
        return
    }
    
    constructor {searchRequest} {
        my initDefaults_InventorySearch
        next
        my initFields_InventorySearch
        my jset searchRequest $searchRequest
    }
    

    method searchSingleStaticPage {} {
        my variable searchRequest
        try {
            set storeFront [$searchRequest getStoreFront]
            set searchParams [$searchRequest getParams]
            set columnValueHashMap [$searchParams get]
            set file [[::StaticPagesEntity new] getFile [$storeFront getName] [[::Replace new "-" [[::CommonSeps::getInstance] jget SPACE]] all [$columnValueHashMap get [[my jget basicItemData] jget KEYWORDS]]]]
            if {[[::StringValidationUtil::getInstance] isEmpty $file]} {
                return {}
            } else {
                set stringBuffer [::StringMaker new]
                $stringBuffer append [$storeFront getCurrentHostName]
                $stringBuffer append [$storeFront getCurrentHostNamePath]
                $stringBuffer append [$storeFront getStaticPath]
                $stringBuffer append $file
                $stringBuffer append [[$searchRequest getParams] getEndPage]
                $stringBuffer append [[::AbPathData::getInstance] jget EXTENSION_SEP]
                $stringBuffer append [[::InputOutputTypeData::getInstance] jget DEFAULT]
                set filePath [[::Replace new [[::CommonSeps::getInstance] jget SPACE] "%20"] all [jstr $stringBuffer]]
                return $filePath
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRODUCTSEARCHLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "searchSingleStaticPage" $e
            }
            ::error [jexception Exception "Failed retrieve Single Product Page Static"]
        }
    }
    

    method searchSingleDynamicPage {} {
        try {
            set str [my search]
            return [$str get [junbox [[[my jget searchRequest] getParams] getStartPageInt] intValue]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRODUCTSEARCHLOGGINGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "searchSingleDynamicPage" $e
            }
            ::error [jexception Exception "Failed retrieve Single Product Page Dynamically"]
        }
    }
    

    method search {} {
        my variable searchRequest
        set abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        set inventorySearchUtil [::InventorySearchUtil::getInstance]
        set vector [$inventorySearchUtil getBasicItemIdColumn $searchRequest]
        return [$inventorySearchUtil search $abeClientInformation $searchRequest $vector]
    }
    

    method getProduct {product} {
        set abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        return [[::InventorySearchProductUtil::getInstance] getProduct $abeClientInformation [my jget searchRequest] $product]
    }
}
jregisterclass {views.generic.inventory.InventorySearch} ::InventorySearch {::InventoryViewSearchInterface}

namespace eval ::InventorySearch {
}


