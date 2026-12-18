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

if {[info object isa class ::OrderHistoryRequestHelper]} {
    oo::define ::OrderHistoryRequestHelper superclass ::TagHelper
} else {
oo::class create ::OrderHistoryRequestHelper {
    superclass ::TagHelper
}
}

oo::define ::OrderHistoryRequestHelper {
    method initDefaults_OrderHistoryRequestHelper {} {
        my variable logUtil abeClientInformation request id groupId status
        set logUtil {}
        set abeClientInformation {}
        set request {}
        set id {}
        set groupId {}
        set status {}
    }
    method initFields_OrderHistoryRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_OrderHistoryRequestHelper
        next
        my initFields_OrderHistoryRequestHelper
        my jset request [$pageContext getRequest]
        my getFormData
    }
    

    method getFormData {} {
        my variable request
        my jset id [$request getParameter [::OrderData::staticGet_ID]]
        my jset groupId [$request getParameter [::ShippingMethodData::staticGet_GROUP]]
        my jset status [$request getParameter [::OrderHistoryData::staticGet_STATUS]]
    }
    
    method setOrderStatus {args} {
        if {[llength $args] == 0} {
        my variable logUtil id status
        try {
            if {[expr {[jcompareto [my jget groupId] [[::CommonPhoneStrings::getInstance] jget ZERO]] != 0}]} {
                if {[[::OrderItemsEntityFactory::getInstance] isEverythingShipped $id]} {
                    my jset status [::OrderHistoryData::staticGet_SHIPPED]
                } else {
                    my jset status [::OrderHistoryData::staticGet_PARTIALLYSHIPPED]
                }
            }
            set success [string cat "Status successfully set to: " $status]
            [::OrderHistoryEntityFactory::getInstance] setStatus $id $status
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF "Success" [self] "setOrderStatus()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to set order status"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "setOrderStatus()" $e
            }
            return $error
        }
            return
        }
        if {[llength $args] == 1} {
            lassign $args newStatus
        my variable logUtil id
        try {
            if {[expr {$newStatus eq {}}]} {
                set newStatus [my jget status]
            }
            set success [string cat "Status successfully set to: " $newStatus]
            [::OrderHistoryEntityFactory::getInstance] setStatus $id $newStatus
            set orderHistory [[::OrderHistoryEntityFactory::getInstance] getOrder $id]
            [::OrderStatusEmail new [my jget abeClientInformation] $orderHistory] process
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF "Success" [self] "setOrderStatus()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to view order table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "setOrderStatus(newStatus)" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {admin.taghelpers.OrderHistoryRequestHelper} ::OrderHistoryRequestHelper

namespace eval ::OrderHistoryRequestHelper {
}


