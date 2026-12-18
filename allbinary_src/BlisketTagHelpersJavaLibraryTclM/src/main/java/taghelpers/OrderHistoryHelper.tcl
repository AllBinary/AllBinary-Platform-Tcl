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

if {[info object isa class ::OrderHistoryHelper]} {
    oo::define ::OrderHistoryHelper superclass ::TagHelper
} else {
oo::class create ::OrderHistoryHelper {
    superclass ::TagHelper
}
}

oo::define ::OrderHistoryHelper {
    method initDefaults_OrderHistoryHelper {} {
        my variable logUtil weblisketSession storeFrontInterface propertiesHashMap pageContext request streetAddress id groupId status newStatus
        set logUtil {}
        set weblisketSession {}
        set storeFrontInterface {}
        set propertiesHashMap {}
        set pageContext {}
        set request {}
        set streetAddress {}
        set id {}
        set groupId {}
        set status {}
        set newStatus {}
    }
    method initFields_OrderHistoryHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {propertiesHashMap pageContext} {
        my initDefaults_OrderHistoryHelper
        next
        my initFields_OrderHistoryHelper
        my jset propertiesHashMap $propertiesHashMap
        my jset pageContext $pageContext
        my jset request [$pageContext getRequest]
        set storeName [$propertiesHashMap get [[::StoreFrontData::getInstance] jget NAME]]
        my jset newStatus [$propertiesHashMap get [::OrderHistoryData::staticGet_STATUS]]
        if {[expr {$storeName ne {}}]} {
            my jset storeFrontInterface [::StoreFrontFactory::getInstance $storeName]
        }
        my getFormData
    }
    
    method getFormData {args} {
        if {[llength $args] == 0} {
        my variable request newStatus
        my jset id [$request getParameter [::OrderData::staticGet_ID]]
        my jset groupId [$request getParameter [::ShippingMethodData::staticGet_GROUP]]
        if {[expr {$newStatus eq {}}]} {
            my jset newStatus [$request getParameter [::OrderHistoryData::staticGet_STATUS]]
        }
            return
        }
        return [next {*}$args]
    }
    

    method setOrderStatus {} {
        my variable logUtil id
        try {
            set success [string cat "Status successfully set to: " [my jget status]]
            set orderReviewInterface [::OrderHistoryFactory::getInstance $id]
            set status [$orderReviewInterface getStatus]
            if {[expr {[jcompareto $status [::OrderHistoryData::staticGet_CANCELLED]] == 0}]} {
                return [string cat [string cat "Order " $id] " Already Cancelled<br/>"]
            } elseif {[expr {[jcompareto $status [::OrderHistoryData::staticGet_SHIPPED]] == 0}]} {
                return [string cat [string cat "Order " $id] " Already Shipped. You can't cancel a shipped order.<br/>"]
            } elseif {[expr {[jcompareto $status [::OrderHistoryData::staticGet_PREPROCESSING]] == 0}]} {
                return [string cat [string cat "Order " $id] " has been cancelled.<br/>"]
            } elseif {[expr {[jcompareto $status [::OrderHistoryData::staticGet_PARTIALLYSHIPPED]] == 0}]} {
                return [string cat [string cat "Order " $id] " Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>"]
            } elseif {[expr {[jcompareto $status [::OrderHistoryData::staticGet_PROCESSING]] == 0}]} {
                set orderHistoryEntityInterface [::OrderHistoryEntityFactory::getInstance]
                $orderHistoryEntityInterface setStatus $id [my jget newStatus]
                return [string cat [string cat "Order " $id] " has been cancelled.<br/>"]
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "setOrderStatus()"
            }
            return "Error Setting Order Status"
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to set order status"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "setOrderStatus()" $e
            }
            return [string cat [string cat [string cat [string cat $error "<br/>"] "Exception: "] [jstr $e]] "<br/>"]
        }
    }
}
jregisterclass {taghelpers.OrderHistoryHelper} ::OrderHistoryHelper

namespace eval ::OrderHistoryHelper {
}


