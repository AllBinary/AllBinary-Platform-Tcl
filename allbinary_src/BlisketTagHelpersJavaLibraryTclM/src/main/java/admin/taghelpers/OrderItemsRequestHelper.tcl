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

if {[info object isa class ::OrderItemsRequestHelper]} {
    oo::define ::OrderItemsRequestHelper superclass ::TagHelper
} else {
oo::class create ::OrderItemsRequestHelper {
    superclass ::TagHelper
}
}

oo::define ::OrderItemsRequestHelper {
    method initDefaults_OrderItemsRequestHelper {} {
        my variable logUtil request id groupId status
        set logUtil {}
        set request {}
        set id {}
        set groupId {}
        set status {}
    }
    method initFields_OrderItemsRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_OrderItemsRequestHelper
        next
        my initFields_OrderItemsRequestHelper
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
        if {[llength $args] == 1} {
            lassign $args newStatus
        my variable logUtil
        try {
            if {[expr {$newStatus eq {}}]} {
                set newStatus [my jget status]
            }
            set success [string cat "Status successfully set to: " $newStatus]
            [::OrderItemsEntityFactory::getInstance] setStatus [my jget id] [my jget groupId] $newStatus
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "setOrderStatus(newStatus)"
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
        if {[llength $args] == 0} {
        my variable logUtil status
        try {
            set success [string cat "Status successfully set to: " $status]
            [::OrderItemsEntityFactory::getInstance] setStatus [my jget id] [my jget groupId] $status
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "setOrderStatus(newStatus)"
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
jregisterclass {admin.taghelpers.OrderItemsRequestHelper} ::OrderItemsRequestHelper

namespace eval ::OrderItemsRequestHelper {
}


