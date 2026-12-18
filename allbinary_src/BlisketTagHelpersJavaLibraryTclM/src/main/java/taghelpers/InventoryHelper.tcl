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
# package taghelpers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TagHelper}

if {[info object isa class ::InventoryHelper]} {
    oo::define ::InventoryHelper superclass ::TagHelper
} else {
oo::class create ::InventoryHelper {
    superclass ::TagHelper
}
}

oo::define ::InventoryHelper {
    method initDefaults_InventoryHelper {} {
        my variable logUtil basicItemData weblisketSession response request streetAddress id searchRequest
        set logUtil {}
        set basicItemData {}
        set weblisketSession {}
        set response {}
        set request {}
        set streetAddress {}
        set id {}
        set searchRequest {}
    }
    method initFields_InventoryHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        
        
        
        
        
        
        return
    }
    
    constructor {propertiesHashMap pageContext} {
        my initDefaults_InventoryHelper
        next
        my initFields_InventoryHelper
        my jset response [$pageContext getResponse]
        my jset request [$pageContext getRequest]
        set storeName [$propertiesHashMap get [[::StoreFrontData::getInstance] jget NAME]]
        set xslFile [$propertiesHashMap get [[::TransformInfoData::getInstance] jget TEMPLATEFILENAME]]
        if {[expr {$storeName ne {}}]} {
            set storeFrontInterface [::StoreFrontFactory::getInstance $storeName]
            set contentType [[::AcceptableResponseGenerator::getInstance] get [my jget request]]
            set searchParams [::SearchParams new [my jget request]]
            my jset searchRequest [::SearchRequest new $storeFrontInterface $searchParams $xslFile $contentType $propertiesHashMap $pageContext]
        }
        my getFormData
    }
    
    method getFormData {args} {
        if {[llength $args] == 0} {
        my jset id [[my jget request] getParameter [[my jget basicItemData] jget ID]]
            return
        }
        return [next {*}$args]
    }
    

    method viewSummary {} {
        my variable logUtil
        try {
            set inventoryViewSearchInterface [::InventoryViewFactory::getInstance [my jget searchRequest]]
            set result [$inventoryViewSearchInterface getProduct [my jget id]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF "Successfull Inventory View Summary" [self] "viewSummary()"
            }
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to View Summary"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "viewSummary()" $e
            }
            return [string cat [string cat [string cat [string cat $error "<br>"] "Exception: "] [jstr $e]] "<br>"]
        }
    }
    

    method search {} {
        my variable logUtil searchRequest
        try {
            set stringUtil [::StringUtil::getInstance]
            set keywords [[[$searchRequest getParams] get] get [[my jget basicItemData] jget KEYWORDS]]
            if {[expr {[expr {$keywords eq {}}] || [expr {[jcompareto $keywords [$stringUtil jget EMPTY_STRING]] == 0}]}]} {
                return "Please enter a keyword in the search field above the Search button."
            }
            set inventoryViewSearchInterface [::InventoryViewFactory::getInstance $searchRequest]
            set result [$inventoryViewSearchInterface searchSingleDynamicPage]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF "Successful Inventory Dynamic Search" [self] "searchSingleDynamicPage()"
            }
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to search Inventory by keyword"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "searchSingleDynamicPage()" $e
            }
            return [string cat [string cat [string cat [string cat $error "<br>"] "Exception: "] [jstr $e]] "<br>"]
        }
    }
}
jregisterclass {taghelpers.InventoryHelper} ::InventoryHelper

namespace eval ::InventoryHelper {
}


