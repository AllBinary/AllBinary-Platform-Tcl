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

if {[info object isa class ::PaymentTransactionKeys]} {
    oo::define ::PaymentTransactionKeys superclass ::JObject
} else {
oo::class create ::PaymentTransactionKeys {
    superclass ::JObject
}
}

oo::define ::PaymentTransactionKeys {
    method initDefaults_PaymentTransactionKeys {} {
        my variable key
        set key {}
    }
    method initFields_PaymentTransactionKeys {} {
        
        return
    }
    
    constructor {value} {
        my initDefaults_PaymentTransactionKeys
        next
        my jset key $value
    }
    

    method toString {} {
        return [my jget key]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeys} ::PaymentTransactionKeys

namespace eval ::PaymentTransactionKeys {
}


