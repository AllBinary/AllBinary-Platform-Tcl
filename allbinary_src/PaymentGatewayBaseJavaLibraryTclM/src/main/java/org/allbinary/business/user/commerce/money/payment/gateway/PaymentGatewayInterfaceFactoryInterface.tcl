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

if {[info object isa class ::PaymentGatewayInterfaceFactoryInterface]} {
    oo::define ::PaymentGatewayInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::PaymentGatewayInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::PaymentGatewayInterfaceFactoryInterface {
    method initDefaults_PaymentGatewayInterfaceFactoryInterface {} {
    }
    method initFields_PaymentGatewayInterfaceFactoryInterface {} {
        return
    }
    

    method getInstance {hashMap} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactoryInterface} ::PaymentGatewayInterfaceFactoryInterface

namespace eval ::PaymentGatewayInterfaceFactoryInterface {
}


