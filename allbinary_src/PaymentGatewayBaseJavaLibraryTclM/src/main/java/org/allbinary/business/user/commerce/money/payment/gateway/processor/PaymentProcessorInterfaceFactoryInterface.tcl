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
# package org.allbinary.business.user.commerce.money.payment.gateway.processor

if {[info object isa class ::PaymentProcessorInterfaceFactoryInterface]} {
    oo::define ::PaymentProcessorInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::PaymentProcessorInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::PaymentProcessorInterfaceFactoryInterface {
    method initDefaults_PaymentProcessorInterfaceFactoryInterface {} {
    }
    method initFields_PaymentProcessorInterfaceFactoryInterface {} {
        return
    }
    

    method getInstance {transformInfoInterface paymentTransactionInterface} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterfaceFactoryInterface} ::PaymentProcessorInterfaceFactoryInterface

namespace eval ::PaymentProcessorInterfaceFactoryInterface {
}


