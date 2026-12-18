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

if {[info object isa class ::TransactionTypeFactory]} {
    oo::define ::TransactionTypeFactory superclass ::JObject
} else {
oo::class create ::TransactionTypeFactory {
    superclass ::JObject
}
}

oo::define ::TransactionTypeFactory {
    method initDefaults_TransactionTypeFactory {} {
        my variable SALE CREDIT AUTHORIZATION DELAYEDCAPTURE VOID INQUIRY
        set SALE {}
        set CREDIT {}
        set AUTHORIZATION {}
        set DELAYEDCAPTURE {}
        set VOID {}
        set INQUIRY {}
    }
    method initFields_TransactionTypeFactory {} {
        my jset SALE [::TransactionType new "Sale"]
        my jset CREDIT [::TransactionType new "Credit"]
        my jset AUTHORIZATION [::TransactionType new "Authorization"]
        my jset DELAYEDCAPTURE [::TransactionType new "Delayed Capture"]
        my jset VOID [::TransactionType new "Void"]
        my jset INQUIRY [::TransactionType new "Inquiry"]
        return
    }

    constructor {} {
        my initDefaults_TransactionTypeFactory
        next
        my initFields_TransactionTypeFactory
    }
    
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.types.TransactionTypeFactory} ::TransactionTypeFactory

namespace eval ::TransactionTypeFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransactionTypeFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::TransactionTypeFactory::staticGet_instance]
    }
}


