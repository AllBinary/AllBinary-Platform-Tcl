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

if {[info object isa class ::PaymentTransactionInterface]} {
    oo::define ::PaymentTransactionInterface superclass ::JObject
} else {
oo::class create ::PaymentTransactionInterface {
    superclass ::JObject
}
}

oo::define ::PaymentTransactionInterface {
    method initDefaults_PaymentTransactionInterface {} {
    }
    method initFields_PaymentTransactionInterface {} {
        return
    }
    

    method getOrderHistory {} {
        ::error [jexception AbstractMethodError getOrderHistory]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterface} ::PaymentTransactionInterface {::TableMappingInterface ::DomNodeInterface}

namespace eval ::PaymentTransactionInterface {
}


