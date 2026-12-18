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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

if {[info object isa class ::PaymentTransactionInterfaceFactoryInterface]} {
    oo::define ::PaymentTransactionInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::PaymentTransactionInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::PaymentTransactionInterfaceFactoryInterface {
    method initDefaults_PaymentTransactionInterfaceFactoryInterface {} {
    }
    method initFields_PaymentTransactionInterfaceFactoryInterface {} {
        return
    }
    

    method getInstance {orderHistory} {
        ::error [jexception AbstractMethodError getInstance]
    }
    

    method getSaleTransaction {tenderType} {
        ::error [jexception AbstractMethodError getSaleTransaction]
    }
    

    method getCreditTransaction {tenderType} {
        ::error [jexception AbstractMethodError getCreditTransaction]
    }
    

    method getAuthorizationTransaction {tenderType} {
        ::error [jexception AbstractMethodError getAuthorizationTransaction]
    }
    

    method getCaptureDelayedTransaction {tenderType} {
        ::error [jexception AbstractMethodError getCaptureDelayedTransaction]
    }
    

    method getVoidTransaction {tenderType} {
        ::error [jexception AbstractMethodError getVoidTransaction]
    }
    

    method getInquiryTransaction {tenderType} {
        ::error [jexception AbstractMethodError getInquiryTransaction]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactoryInterface} ::PaymentTransactionInterfaceFactoryInterface

namespace eval ::PaymentTransactionInterfaceFactoryInterface {
}


