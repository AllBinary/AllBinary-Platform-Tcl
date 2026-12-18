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
# package org.allbinary.business.user.commerce.money.payment.gateway

if {[info object isa class ::PaymentGatewayEncryptedMapping]} {
    oo::define ::PaymentGatewayEncryptedMapping superclass ::JObject
} else {
oo::class create ::PaymentGatewayEncryptedMapping {
    superclass ::JObject
}
}

oo::define ::PaymentGatewayEncryptedMapping {
    method initDefaults_PaymentGatewayEncryptedMapping {} {
        my variable paymentGatewayInterface
        set paymentGatewayInterface {}
    }
    method initFields_PaymentGatewayEncryptedMapping {} {
        
        return
    }
    
    constructor {paymentGatewayInterface} {
        my initDefaults_PaymentGatewayEncryptedMapping
        next
        my jset paymentGatewayInterface $paymentGatewayInterface
    }
    

    method toHashMap {} {
        return [[my jget paymentGatewayInterface] toHashMap true]
    }
    

    method toVector {} {
        return [[my jget paymentGatewayInterface] toVector true]
    }
    

    method getKey {} {
        return [[my jget paymentGatewayInterface] getKey]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayEncryptedMapping} ::PaymentGatewayEncryptedMapping {::TableMappingInterface}

namespace eval ::PaymentGatewayEncryptedMapping {
}


