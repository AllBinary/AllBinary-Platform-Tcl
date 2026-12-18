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
# package org.allbinary.business.user.commerce.inventory.order
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Order}

if {[info object isa class ::OrderHistory]} {
    oo::define ::OrderHistory superclass ::Order
} else {
oo::class create ::OrderHistory {
    superclass ::Order
}
}

oo::define ::OrderHistory {
    method initDefaults_OrderHistory {} {
        my variable userName shippingAddress billingAddress payment shipDate orderDate transDate cancelDate status subTotal shippingCost taxes total
        set userName {}
        set shippingAddress {}
        set billingAddress {}
        set payment {}
        set shipDate {}
        set orderDate {}
        set transDate {}
        set cancelDate {}
        set status {}
        set subTotal {}
        set shippingCost {}
        set taxes {}
        set total {}
    }
    method initFields_OrderHistory {} {
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_OrderHistory
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs basketInterface
                lappend jctorCalls [list jctor_OrderHistory_1 {*}$jctorArgs]
                next $basketInterface
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {BasketInterface OrderHistory}]} {
                lassign $jctorArgs basketInterface orderHistory
                lappend jctorCalls [list jctor_OrderHistory_2 {*}$jctorArgs]
                next [$orderHistory getStoreName] $basketInterface [$orderHistory getId] [$orderHistory getShippingMethod] [$orderHistory getSpecial] [$orderHistory getPaymentMethod]
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {BasketInterface HashMap}]} {
                lassign $jctorArgs basketInterface orderHistoryHashMap
                lappend jctorCalls [list jctor_OrderHistory_3 {*}$jctorArgs]
                next [$orderHistoryHashMap get [[::StoreFrontData::getInstance] jget NAME]] $basketInterface [$orderHistoryHashMap get [::OrderData::staticGet_ID]] [$orderHistoryHashMap get [::ShippingMethodData::staticGet_NAME]] [$orderHistoryHashMap get [[::EntryData::getInstance] jget SPECIAL]] [$orderHistoryHashMap get [::PaymentData::staticGet_METHOD]]
                break
            }
            ::error "No matching OrderHistory constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_OrderHistory_1 {basketInterface} {
        
    }
    
    method jctor_OrderHistory_2 {basketInterface orderHistory} {
        
        my jset userName [$orderHistory getUserName]
        my jset shippingAddress [$orderHistory getShippingAddress]
        my jset billingAddress [$orderHistory getBillingAddress]
        my jset payment [$orderHistory getPaymentInfo]
        my jset shipDate [$orderHistory getShipDate]
        my jset orderDate [$orderHistory getOrderDate]
        my jset transDate [$orderHistory getTransDate]
        my jset cancelDate [$orderHistory getCancelDate]
        my jset status [$orderHistory getStatus]
        my jset subTotal [$orderHistory getSubTotal]
        my jset shippingCost [$orderHistory getShippingCost]
        my jset taxes [$orderHistory getTaxes]
        my jset total [$orderHistory getTotal]
        my [jsupermethod [self class] setUserComments] [$orderHistory getUserComments]
        my [jsupermethod [self class] setUserCancelComments] [$orderHistory getUserCancelComments]
        my [jsupermethod [self class] setStoreComments] [$orderHistory getStoreComments]
        my [jsupermethod [self class] setStoreCancelComments] [$orderHistory getStoreCancelComments]
    }
    
    method jctor_OrderHistory_3 {basketInterface orderHistoryHashMap} {
        
        my jset shippingAddress [::StreetAddress new [$orderHistoryHashMap get [::ShippingAddressData::staticGet_NAME]] [$orderHistoryHashMap get [::ShippingAddressData::staticGet_STREET]] [$orderHistoryHashMap get [::ShippingAddressData::staticGet_CITY]] [$orderHistoryHashMap get [::ShippingAddressData::staticGet_STATE]] [$orderHistoryHashMap get [::ShippingAddressData::staticGet_CODE]] [$orderHistoryHashMap get [::ShippingAddressData::staticGet_COUNTRY]]]
        my jset billingAddress [::StreetAddress new [$orderHistoryHashMap get [::BillingAddressData::staticGet_NAME]] [$orderHistoryHashMap get [::BillingAddressData::staticGet_STREET]] [$orderHistoryHashMap get [::BillingAddressData::staticGet_CITY]] [$orderHistoryHashMap get [::BillingAddressData::staticGet_STATE]] [$orderHistoryHashMap get [::BillingAddressData::staticGet_CODE]] [$orderHistoryHashMap get [::BillingAddressData::staticGet_COUNTRY]]]
        my jset payment [::Payment new $orderHistoryHashMap]
        my jset userName [$orderHistoryHashMap get [::UserData::staticGet_USERNAME]]
        my jset orderDate [$orderHistoryHashMap get [::OrderHistoryData::staticGet_ORDERDATE]]
        my jset shipDate [$orderHistoryHashMap get [::OrderHistoryData::staticGet_SHIPPEDDATE]]
        my jset transDate [$orderHistoryHashMap get [::OrderHistoryData::staticGet_TRANSDATE]]
        my jset cancelDate [$orderHistoryHashMap get [::OrderHistoryData::staticGet_CANCELDATE]]
        my jset status [$orderHistoryHashMap get [::OrderHistoryData::staticGet_STATUS]]
        my jset subTotal [::Money new [$orderHistoryHashMap get [::OrderHistoryData::staticGet_SUBTOTAL]]]
        my jset total [::Money new [$orderHistoryHashMap get [::OrderHistoryData::staticGet_TOTAL]]]
        my jset shippingCost [::Money new [$orderHistoryHashMap get [::OrderHistoryData::staticGet_SHIPPINGCOST]]]
        my jset taxes [::Money new [$orderHistoryHashMap get [::OrderHistoryData::staticGet_TAX]]]
        my [jsupermethod [self class] setUserComments] [$orderHistoryHashMap get [::OrderData::staticGet_CUSTOMERCOMMENT]]
        my [jsupermethod [self class] setUserCancelComments] [$orderHistoryHashMap get [::OrderData::staticGet_CUSTOMERCANCELCOMMENT]]
        my [jsupermethod [self class] setStoreComments] [$orderHistoryHashMap get [::OrderData::staticGet_STORECOMMENT]]
        my [jsupermethod [self class] setStoreCancelComments] [$orderHistoryHashMap get [::OrderData::staticGet_STORECANCELCOMMENT]]
    }
    

    method setUserName {value} {
        my jset userName $value
    }
    

    method setDefaultShippingAddress {shippingAddress} {
        my jset shippingAddress $shippingAddress
    }
    

    method setBillingAddress {billingAddress} {
        my jset billingAddress $billingAddress
    }
    

    method setPaymentInfo {payment} {
        my jset payment $payment
    }
    

    method setShipDate {value} {
        my jset shipDate $value
    }
    

    method setOrderDate {value} {
        my jset orderDate $value
    }
    

    method setTransDate {value} {
        my jset transDate $value
    }
    

    method setCancelDate {value} {
        my jset cancelDate $value
    }
    

    method setStatus {value} {
        my jset status $value
    }
    

    method setSubTotal {value} {
        my jset subTotal $value
    }
    

    method setShippingCost {value} {
        my jset shippingCost $value
    }
    

    method setTaxes {value} {
        my jset taxes $value
    }
    

    method setTotal {value} {
        my jset total $value
    }
    

    method getUserName {} {
        return [my jget userName]
    }
    

    method getShippingAddress {} {
        return [my jget shippingAddress]
    }
    

    method getBillingAddress {} {
        return [my jget billingAddress]
    }
    

    method getPaymentInfo {} {
        return [my jget payment]
    }
    

    method getShipDate {} {
        return [my jget shipDate]
    }
    

    method getOrderDate {} {
        return [my jget orderDate]
    }
    

    method getTransDate {} {
        return [my jget transDate]
    }
    

    method getCancelDate {} {
        return [my jget cancelDate]
    }
    

    method getStatus {} {
        return [my jget status]
    }
    

    method getSubTotal {} {
        return [my jget subTotal]
    }
    

    method getShippingCost {} {
        return [my jget shippingCost]
    }
    

    method getTaxes {} {
        return [my jget taxes]
    }
    

    method getTotal {} {
        return [my jget total]
    }
    

    method toHashMap {} {
        my variable shipDate orderDate transDate cancelDate
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::UserData::staticGet_USERNAME] [my jget userName]
        $hashMap put [::OrderHistoryData::staticGet_ORDERDATE] $orderDate
        $hashMap put [::OrderHistoryData::staticGet_SHIPPEDDATE] $shipDate
        $hashMap put [::OrderHistoryData::staticGet_TRANSDATE] $transDate
        $hashMap put [::OrderHistoryData::staticGet_CANCELDATE] $cancelDate
        $hashMap put [::OrderHistoryData::staticGet_ORDERDATEFORMATTED] [jstr [::Date new [junbox $orderDate longValue]]]
        $hashMap put [::OrderHistoryData::staticGet_SHIPPEDDATEFORMATTED] [jstr [::Date new [junbox $shipDate longValue]]]
        $hashMap put [::OrderHistoryData::staticGet_TRANSDATEFORMATTED] [jstr [::Date new [junbox $transDate longValue]]]
        $hashMap put [::OrderHistoryData::staticGet_CANCELDATEFORMATTED] [jstr [::Date new [junbox $cancelDate longValue]]]
        $hashMap put [::OrderHistoryData::staticGet_STATUS] [my jget status]
        $hashMap put [::OrderHistoryData::staticGet_SUBTOTAL] [jstr [my jget subTotal]]
        $hashMap put [::OrderHistoryData::staticGet_TOTAL] [jstr [my jget total]]
        $hashMap put [::OrderHistoryData::staticGet_SHIPPINGCOST] [jstr [my jget shippingCost]]
        $hashMap put [::OrderHistoryData::staticGet_TAX] [jstr [my jget taxes]]
        return $hashMap
    }
    

    method toXmlNode {document} {
        set hashMap [my toHashMap]
        set keySet [$hashMap keySet]
        set keyArray [$keySet toArray]
        set size [$keyArray length]
        set node [$document createElement [::OrderHistoryData::staticGet_ORDERHISTORY]]
        $node appendChild [my [jsupermethod [self class] toXmlNode] $document]
        set billingAddressNode [$document createElement [::BillingAddressData::staticGet_BILLINGADDRESS]]
        $billingAddressNode appendChild [[my jget billingAddress] toXmlNode $document]
        set shippingAddressNode [$document createElement [::ShippingAddressData::staticGet_SHIPPINGADDRESS]]
        $shippingAddressNode appendChild [[my jget shippingAddress] toXmlNode $document]
        $node appendChild $billingAddressNode
        $node appendChild $shippingAddressNode
        $node appendChild [[my jget payment] toXmlNode $document]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set name [$keyArray get $i]
            set value [$hashMap get $name]
            set value [[::StringUtil::getInstance] getNonNull $value]
            $node appendChild [::ModDomHelper::createNameValueNodes $document $name $value]
        }
        return $node
    }
    

    method getPaymentMethod {} {
        return [my [jsupermethod [self class] getPaymentMethod]]
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.order.OrderHistory} ::OrderHistory {::OrderHistoryInterface}

namespace eval ::OrderHistory {
}


