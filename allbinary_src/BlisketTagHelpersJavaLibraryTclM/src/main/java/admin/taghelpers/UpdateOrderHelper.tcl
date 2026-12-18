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

if {[info object isa class ::UpdateOrderHelper]} {
    oo::define ::UpdateOrderHelper superclass ::TagHelper
} else {
oo::class create ::UpdateOrderHelper {
    superclass ::TagHelper
}
}

oo::define ::UpdateOrderHelper {
    method initDefaults_UpdateOrderHelper {} {
        my variable logUtil request entryId orderId userName storeName shipDate orderDate transDate cancelDate status paymentMethod name type expiration number encryption billingName billingStreet billingCity billingState billingCode billingCountry shippingName shippingStreet shippingCity shippingState shippingCode shippingCountry shippingMethodName subTotal shippingCost tax total special userComment userCancelComment storeComment storeCancelComment
        set logUtil {}
        set request {}
        set entryId {}
        set orderId {}
        set userName {}
        set storeName {}
        set shipDate {}
        set orderDate {}
        set transDate {}
        set cancelDate {}
        set status {}
        set paymentMethod {}
        set name {}
        set type {}
        set expiration {}
        set number {}
        set encryption {}
        set billingName {}
        set billingStreet {}
        set billingCity {}
        set billingState {}
        set billingCode {}
        set billingCountry {}
        set shippingName {}
        set shippingStreet {}
        set shippingCity {}
        set shippingState {}
        set shippingCode {}
        set shippingCountry {}
        set shippingMethodName {}
        set subTotal {}
        set shippingCost {}
        set tax {}
        set total {}
        set special {}
        set userComment {}
        set userCancelComment {}
        set storeComment {}
        set storeCancelComment {}
    }
    method initFields_UpdateOrderHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_UpdateOrderHelper
        next
        my initFields_UpdateOrderHelper
        my jset request [$pageContext getRequest]
        my getFormData
    }
    

    method getFormData {} {
        my variable request
        my jset entryId [$request getParameter [[::EntryData::getInstance] jget ID]]
        my jset orderId [$request getParameter [::OrderData::staticGet_ID]]
        my jset userName [$request getParameter [::UserData::staticGet_USERNAME]]
        my jset storeName [$request getParameter [[::StoreFrontData::getInstance] jget NAME]]
        my jset shipDate [$request getParameter [::OrderHistoryData::staticGet_SHIPPEDDATE]]
        my jset orderDate [$request getParameter [::OrderHistoryData::staticGet_ORDERDATE]]
        my jset transDate [$request getParameter [::OrderHistoryData::staticGet_TRANSDATE]]
        my jset cancelDate [$request getParameter [::OrderHistoryData::staticGet_CANCELDATE]]
        my jset status [$request getParameter [::OrderHistoryData::staticGet_STATUS]]
        my jset paymentMethod [$request getParameter [::PaymentData::staticGet_METHOD]]
        my jset name [$request getParameter [::PaymentData::staticGet_NAME]]
        my jset type [$request getParameter [::PaymentData::staticGet_TYPE]]
        my jset expiration [$request getParameter [::PaymentData::staticGet_EXPIRATION]]
        my jset number [$request getParameter [::PaymentData::staticGet_NUMBER]]
        my jset encryption [$request getParameter [[::EntryData::getInstance] jget ENCRYPTION]]
        my jset billingName [$request getParameter [::BillingAddressData::staticGet_NAME]]
        my jset billingStreet [$request getParameter [::BillingAddressData::staticGet_STREET]]
        my jset billingCity [$request getParameter [::BillingAddressData::staticGet_CITY]]
        my jset billingState [$request getParameter [::BillingAddressData::staticGet_STATE]]
        my jset billingCode [$request getParameter [::BillingAddressData::staticGet_CODE]]
        my jset billingCountry [$request getParameter [::BillingAddressData::staticGet_COUNTRY]]
        my jset shippingName [$request getParameter [::ShippingAddressData::staticGet_NAME]]
        my jset shippingStreet [$request getParameter [::ShippingAddressData::staticGet_STREET]]
        my jset shippingCity [$request getParameter [::ShippingAddressData::staticGet_CITY]]
        my jset shippingState [$request getParameter [::ShippingAddressData::staticGet_STATE]]
        my jset shippingCode [$request getParameter [::ShippingAddressData::staticGet_CODE]]
        my jset shippingCountry [$request getParameter [::ShippingAddressData::staticGet_COUNTRY]]
        my jset shippingMethodName [$request getParameter [::ShippingMethodData::staticGet_NAME]]
        my jset subTotal [$request getParameter [::OrderHistoryData::staticGet_SUBTOTAL]]
        my jset shippingCost [$request getParameter [::OrderHistoryData::staticGet_SHIPPINGCOST]]
        my jset tax [$request getParameter [::OrderHistoryData::staticGet_TAX]]
        my jset total [$request getParameter [::OrderHistoryData::staticGet_TOTAL]]
        my jset special [$request getParameter [[::EntryData::getInstance] jget SPECIAL]]
        my jset userComment [$request getParameter [::OrderData::staticGet_CUSTOMERCOMMENT]]
        my jset userCancelComment [$request getParameter [::OrderData::staticGet_CUSTOMERCANCELCOMMENT]]
        my jset storeComment [$request getParameter [::OrderData::staticGet_STORECOMMENT]]
        my jset storeCancelComment [$request getParameter [::OrderData::staticGet_STORECANCELCOMMENT]]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        my variable logUtil orderId
        try {
            set success "Successful update"
            set orderHashMap [[::StdUtil::getInstance] createHashMap]
            set whereHashMap [[::StdUtil::getInstance] createHashMap]
            $orderHashMap put [[::EntryData::getInstance] jget ID] [my jget entryId]
            $orderHashMap put [::OrderData::staticGet_ID] $orderId
            $orderHashMap put [::UserData::staticGet_USERNAME] [my jget userName]
            $orderHashMap put [[::StoreFrontData::getInstance] jget NAME] [my jget storeName]
            $orderHashMap put [::OrderHistoryData::staticGet_SHIPPEDDATE] [my jget shipDate]
            $orderHashMap put [::OrderHistoryData::staticGet_ORDERDATE] [my jget orderDate]
            $orderHashMap put [::OrderHistoryData::staticGet_TRANSDATE] [my jget transDate]
            $orderHashMap put [::OrderHistoryData::staticGet_CANCELDATE] [my jget cancelDate]
            $orderHashMap put [::OrderHistoryData::staticGet_STATUS] [my jget status]
            $orderHashMap put [::PaymentData::staticGet_METHOD] [my jget paymentMethod]
            $orderHashMap put [::PaymentData::staticGet_NAME] [my jget name]
            $orderHashMap put [::PaymentData::staticGet_TYPE] [my jget type]
            $orderHashMap put [::PaymentData::staticGet_EXPIRATION] [my jget expiration]
            $orderHashMap put [::BillingAddressData::staticGet_NAME] [my jget billingName]
            $orderHashMap put [::BillingAddressData::staticGet_STREET] [my jget billingStreet]
            $orderHashMap put [::BillingAddressData::staticGet_CITY] [my jget billingCity]
            $orderHashMap put [::BillingAddressData::staticGet_STATE] [my jget billingState]
            $orderHashMap put [::BillingAddressData::staticGet_CODE] [my jget billingCode]
            $orderHashMap put [::BillingAddressData::staticGet_COUNTRY] [my jget billingCountry]
            $orderHashMap put [::ShippingAddressData::staticGet_NAME] [my jget shippingName]
            $orderHashMap put [::ShippingAddressData::staticGet_STREET] [my jget shippingStreet]
            $orderHashMap put [::ShippingAddressData::staticGet_CITY] [my jget shippingCity]
            $orderHashMap put [::ShippingAddressData::staticGet_STATE] [my jget shippingState]
            $orderHashMap put [::ShippingAddressData::staticGet_CODE] [my jget shippingCode]
            $orderHashMap put [::ShippingAddressData::staticGet_COUNTRY] [my jget shippingCountry]
            $orderHashMap put [::ShippingMethodData::staticGet_NAME] [my jget shippingMethodName]
            $orderHashMap put [::OrderHistoryData::staticGet_SUBTOTAL] [my jget subTotal]
            $orderHashMap put [::OrderHistoryData::staticGet_SHIPPINGCOST] [my jget shippingCost]
            $orderHashMap put [::OrderHistoryData::staticGet_TAX] [my jget tax]
            $orderHashMap put [::OrderHistoryData::staticGet_TOTAL] [my jget total]
            $orderHashMap put [[::EntryData::getInstance] jget SPECIAL] [my jget special]
            $orderHashMap put [::OrderData::staticGet_CUSTOMERCOMMENT] [my jget userComment]
            $orderHashMap put [::OrderData::staticGet_CUSTOMERCANCELCOMMENT] [my jget userCancelComment]
            $orderHashMap put [::OrderData::staticGet_STORECOMMENT] [my jget storeComment]
            $orderHashMap put [::OrderData::staticGet_STORECANCELCOMMENT] [my jget storeCancelComment]
            $whereHashMap put [::OrderData::staticGet_ID] $orderId
            [::OrderHistoryEntityFactory::getInstance] update $whereHashMap $orderHashMap
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "update()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to update order table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "update()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {admin.taghelpers.UpdateOrderHelper} ::UpdateOrderHelper

namespace eval ::UpdateOrderHelper {
}


