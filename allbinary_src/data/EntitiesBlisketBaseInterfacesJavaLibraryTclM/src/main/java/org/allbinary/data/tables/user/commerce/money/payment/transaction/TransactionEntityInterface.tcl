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
# package org.allbinary.data.tables.user.commerce.money.payment.transaction

if {[info object isa class ::TransactionEntityInterface]} {
    oo::define ::TransactionEntityInterface superclass ::JObject
} else {
oo::class create ::TransactionEntityInterface {
    superclass ::JObject
}
}

oo::define ::TransactionEntityInterface {
    method initDefaults_TransactionEntityInterface {} {
    }
    method initFields_TransactionEntityInterface {} {
        return
    }
    
    method remove {args} {
        if {[llength $args] == 2} {
            lassign $args userName orderNumber
        ::error [jexception AbstractMethodError remove]
            return
        }
        return [next {*}$args]
    }
    
    method add {args} {
        if {[llength $args] == 3} {
            lassign $args userName orderNumber paymentTransactionInterface
        ::error [jexception AbstractMethodError add]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionEntityInterface} ::TransactionEntityInterface {::BasicDataTableInterface}

namespace eval ::TransactionEntityInterface {
}


