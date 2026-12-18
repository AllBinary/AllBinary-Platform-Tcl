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
# package org.allbinary.business.user.commerce.money.payment.types

if {[info object isa class ::TransactionType]} {
    oo::define ::TransactionType superclass ::JObject
} else {
oo::class create ::TransactionType {
    superclass ::JObject
}
}

oo::define ::TransactionType {
    method initDefaults_TransactionType {} {
        my variable name
        set name {}
    }
    method initFields_TransactionType {} {
        
        return
    }
    
    constructor {name} {
        my initDefaults_TransactionType
        next
        my jset name $name
    }
    

    method isEqual {transactionType} {
        if {[expr {[jcompareto [jstr [self]] [jstr $transactionType]] == 0}]} {
            return true
        } else {
            return false
        }
    }
    

    method toString {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.types.TransactionType} ::TransactionType

namespace eval ::TransactionType {
}


