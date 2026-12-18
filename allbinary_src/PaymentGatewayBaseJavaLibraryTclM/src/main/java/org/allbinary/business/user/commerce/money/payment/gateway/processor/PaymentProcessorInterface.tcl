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

if {[info object isa class ::PaymentProcessorInterface]} {
    oo::define ::PaymentProcessorInterface superclass ::JObject
} else {
oo::class create ::PaymentProcessorInterface {
    superclass ::JObject
}
}

oo::define ::PaymentProcessorInterface {
    method initDefaults_PaymentProcessorInterface {} {
    }
    method initFields_PaymentProcessorInterface {} {
        return
    }
    

    method process {} {
        ::error [jexception AbstractMethodError process]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterface} ::PaymentProcessorInterface {::DomNodeInterface}

namespace eval ::PaymentProcessorInterface {
}


