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

if {[info object isa class ::BasketHelper]} {
    oo::define ::BasketHelper superclass ::TagHelper
} else {
oo::class create ::BasketHelper {
    superclass ::TagHelper
}
}

oo::define ::BasketHelper {
    method initDefaults_BasketHelper {} {
        my variable logUtil weblisketSession storeFrontInterface propertiesHashMap pageContext MAX
        set logUtil {}
        set weblisketSession {}
        set storeFrontInterface {}
        set propertiesHashMap {}
        set pageContext {}
        set MAX 0
    }
    method initFields_BasketHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        my jset MAX 200
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_BasketHelper
        next
        my initFields_BasketHelper
        my jset propertiesHashMap $hashMap
        my jset pageContext $pageContext
        set storeName [[my jget propertiesHashMap] get [[::StoreFrontData::getInstance] jget NAME]]
        if {[expr {$storeName ne {}}]} {
            my jset storeFrontInterface [::StoreFrontFactory::getInstance $storeName]
        }
        my jset weblisketSession [::WeblisketSession new $hashMap $pageContext]
    }
    

    method isBasketEmpty {} {
        try {
            set basket [[[my jget weblisketSession] getOrder] getBasket]
            if {[expr {[junbox [$basket getNumberOfItems] intValue] <= 0}]} {
                return true
            } else {
                return false
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "isBasketEmpty()" $e
            }
            return true
        }
    }
}
jregisterclass {admin.taghelpers.BasketHelper} ::BasketHelper

namespace eval ::BasketHelper {
}


