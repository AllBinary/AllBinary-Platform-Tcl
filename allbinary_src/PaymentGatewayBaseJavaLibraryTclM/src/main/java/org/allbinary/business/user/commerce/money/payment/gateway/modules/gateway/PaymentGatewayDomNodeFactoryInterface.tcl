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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway

if {[info object isa class ::PaymentGatewayDomNodeFactoryInterface]} {
    oo::define ::PaymentGatewayDomNodeFactoryInterface superclass ::JObject
} else {
oo::class create ::PaymentGatewayDomNodeFactoryInterface {
    superclass ::JObject
}
}

oo::define ::PaymentGatewayDomNodeFactoryInterface {
    method initDefaults_PaymentGatewayDomNodeFactoryInterface {} {
    }
    method initFields_PaymentGatewayDomNodeFactoryInterface {} {
        return
    }
    

    method getInstance {paymentGatewayInterface} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway.PaymentGatewayDomNodeFactoryInterface} ::PaymentGatewayDomNodeFactoryInterface

namespace eval ::PaymentGatewayDomNodeFactoryInterface {
}


