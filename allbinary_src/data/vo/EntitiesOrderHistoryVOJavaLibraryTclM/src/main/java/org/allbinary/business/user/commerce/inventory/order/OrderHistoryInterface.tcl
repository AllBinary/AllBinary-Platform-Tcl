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

if {[info object isa class ::OrderHistoryInterface]} {
    oo::define ::OrderHistoryInterface superclass ::JObject
} else {
oo::class create ::OrderHistoryInterface {
    superclass ::JObject
}
}

oo::define ::OrderHistoryInterface {
    method initDefaults_OrderHistoryInterface {} {
    }
    method initFields_OrderHistoryInterface {} {
        return
    }
    

    method setUserName {value} {
        ::error [jexception AbstractMethodError setUserName]
    }
    

    method setDefaultShippingAddress {shippingAddress} {
        ::error [jexception AbstractMethodError setDefaultShippingAddress]
    }
    

    method setBillingAddress {billingAddress} {
        ::error [jexception AbstractMethodError setBillingAddress]
    }
    

    method setPaymentInfo {payment} {
        ::error [jexception AbstractMethodError setPaymentInfo]
    }
    

    method setShipDate {value} {
        ::error [jexception AbstractMethodError setShipDate]
    }
    

    method setOrderDate {value} {
        ::error [jexception AbstractMethodError setOrderDate]
    }
    

    method setTransDate {value} {
        ::error [jexception AbstractMethodError setTransDate]
    }
    

    method setCancelDate {value} {
        ::error [jexception AbstractMethodError setCancelDate]
    }
    

    method setStatus {value} {
        ::error [jexception AbstractMethodError setStatus]
    }
    

    method setSubTotal {value} {
        ::error [jexception AbstractMethodError setSubTotal]
    }
    

    method setShippingCost {value} {
        ::error [jexception AbstractMethodError setShippingCost]
    }
    

    method setTaxes {value} {
        ::error [jexception AbstractMethodError setTaxes]
    }
    

    method setTotal {value} {
        ::error [jexception AbstractMethodError setTotal]
    }
    

    method getUserName {} {
        ::error [jexception AbstractMethodError getUserName]
    }
    

    method getShippingAddress {} {
        ::error [jexception AbstractMethodError getShippingAddress]
    }
    

    method getBillingAddress {} {
        ::error [jexception AbstractMethodError getBillingAddress]
    }
    

    method getPaymentInfo {} {
        ::error [jexception AbstractMethodError getPaymentInfo]
    }
    

    method getShipDate {} {
        ::error [jexception AbstractMethodError getShipDate]
    }
    

    method getOrderDate {} {
        ::error [jexception AbstractMethodError getOrderDate]
    }
    

    method getTransDate {} {
        ::error [jexception AbstractMethodError getTransDate]
    }
    

    method getCancelDate {} {
        ::error [jexception AbstractMethodError getCancelDate]
    }
    

    method getStatus {} {
        ::error [jexception AbstractMethodError getStatus]
    }
    

    method getSubTotal {} {
        ::error [jexception AbstractMethodError getSubTotal]
    }
    

    method getShippingCost {} {
        ::error [jexception AbstractMethodError getShippingCost]
    }
    

    method getTaxes {} {
        ::error [jexception AbstractMethodError getTaxes]
    }
    

    method getTotal {} {
        ::error [jexception AbstractMethodError getTotal]
    }
    

    method getPaymentMethod {} {
        ::error [jexception AbstractMethodError getPaymentMethod]
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface} ::OrderHistoryInterface

namespace eval ::OrderHistoryInterface {
}


