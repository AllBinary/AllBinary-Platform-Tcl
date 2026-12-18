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
# package org.allbinary.data.tables.user.commerce.money.payment.gateway

if {[info object isa class ::PaymentGatewayEntityInterface]} {
    oo::define ::PaymentGatewayEntityInterface superclass ::JObject
} else {
oo::class create ::PaymentGatewayEntityInterface {
    superclass ::JObject
}
}

oo::define ::PaymentGatewayEntityInterface {
    method initDefaults_PaymentGatewayEntityInterface {} {
    }
    method initFields_PaymentGatewayEntityInterface {} {
        return
    }
    

    method getPaymentGatewayInterface {storeName paymentType} {
        ::error [jexception AbstractMethodError getPaymentGatewayInterface]
    }
    

    method findPaymentTypeVectorByStore {storeName} {
        ::error [jexception AbstractMethodError findPaymentTypeVectorByStore]
    }
    
    method remove {args} {
        if {[llength $args] == 2} {
            lassign $args storeName paymentType
        ::error [jexception AbstractMethodError remove]
            return
        }
        return [next {*}$args]
    }
    

    method add {paymentGatewayInterface} {
        ::error [jexception AbstractMethodError add]
    }
    

    method update {paymentGatewayInterface} {
        ::error [jexception AbstractMethodError update]
    }
}
jregisterclass {org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityInterface} ::PaymentGatewayEntityInterface {::BasicDataTableInterface}

namespace eval ::PaymentGatewayEntityInterface {
}


