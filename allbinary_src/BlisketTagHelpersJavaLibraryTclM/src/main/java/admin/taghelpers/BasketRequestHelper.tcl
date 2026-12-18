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
# package admin.taghelpers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TagHelper}

if {[info object isa class ::BasketRequestHelper]} {
    oo::define ::BasketRequestHelper superclass ::TagHelper
} else {
oo::class create ::BasketRequestHelper {
    superclass ::TagHelper
}
}

oo::define ::BasketRequestHelper {
    method initDefaults_BasketRequestHelper {} {
        my variable logUtil basicItemData weblisketSession storeFrontInterface propertiesHashMap pageContext request id num MAX
        set logUtil {}
        set basicItemData {}
        set weblisketSession {}
        set storeFrontInterface {}
        set propertiesHashMap {}
        set pageContext {}
        set request {}
        set id {}
        set num {}
        set MAX 0
    }
    method initFields_BasketRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        
        
        
        
        
        
        
        my jset MAX 200
        return
    }
    
    constructor {propertiesHashMap pageContext} {
        my initDefaults_BasketRequestHelper
        next
        my initFields_BasketRequestHelper
        my jset propertiesHashMap $propertiesHashMap
        my jset pageContext $pageContext
        my jset request [$pageContext getRequest]
        set storeName [$propertiesHashMap get [[::StoreFrontData::getInstance] jget NAME]]
        if {[expr {$storeName ne {}}]} {
            my jset storeFrontInterface [::StoreFrontFactory::getInstance $storeName]
        } else {
            my jset storeFrontInterface [::StoreFront new]
        }
        my jset weblisketSession [::WeblisketSession new $propertiesHashMap $pageContext]
        my getFormData
    }
    
    method getFormData {args} {
        if {[llength $args] == 0} {
        my variable request
        my jset id [$request getParameter [[my jget basicItemData] jget ID]]
        my jset num [$request getParameter [::BasketData::staticGet_ITEMTOTALINBASKET]]
            return
        }
        return [next {*}$args]
    }
    

    method addItemToBasket {} {
        my variable logUtil id num
        try {
            if {[expr {[expr {$id ne {}}] && [expr {$num ne {}}]}]} {
                set basket [[[my jget weblisketSession] getOrder] getBasket]
                if {[expr {[[[::InventoryEntityFactory::getInstance] getInventoryEntityInstance] getItem $id] eq {}}]} {
                    return false
                }
                $basket addItem $id $num
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF "Successfully added item to Basket" [self] "addItemToBasket()"
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "addItemToBasket()" $e
            }
            return false
        }
    }
    

    method removeItemFromBasket {} {
        my variable logUtil id
        try {
            if {[expr {$id ne {}}]} {
                set basket [[[my jget weblisketSession] getOrder] getBasket]
                $basket removeItem $id
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF "Successfully removed item from Basket" [self] "removeItemFromBasket()"
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "removeItemFromBasket()" $e
            }
            return false
        }
    }
    

    method adjustBasket {} {
        my variable logUtil id num
        try {
            set basket [[[my jget weblisketSession] getOrder] getBasket]
            if {[expr {[expr {$id ne {}}] && [expr {$num ne {}}]}]} {
                $basket adjustItem $id $num
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF "Successfull Adjusted Basket" [self] "adjustBasket()"
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "adjustBasket()" $e
            }
            return false
        }
    }
}
jregisterclass {admin.taghelpers.BasketRequestHelper} ::BasketRequestHelper

namespace eval ::BasketRequestHelper {
}


