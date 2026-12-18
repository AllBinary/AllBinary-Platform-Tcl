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

if {[info object isa class ::CreditCardTypeFactory]} {
    oo::define ::CreditCardTypeFactory superclass ::JObject
} else {
oo::class create ::CreditCardTypeFactory {
    superclass ::JObject
}
}

oo::define ::CreditCardTypeFactory {
    method initDefaults_CreditCardTypeFactory {} {
        my variable VISA MASTERCARD DISCOVER AMERICANEXPRESS
        set VISA {}
        set MASTERCARD {}
        set DISCOVER {}
        set AMERICANEXPRESS {}
    }
    method initFields_CreditCardTypeFactory {} {
        my jset VISA [::CreditCardType new "Visa"]
        my jset MASTERCARD [::CreditCardType new "MasterCard"]
        my jset DISCOVER [::CreditCardType new "Discover"]
        my jset AMERICANEXPRESS [::CreditCardType new "AMX"]
        return
    }

    constructor {} {
        my initDefaults_CreditCardTypeFactory
        next
        my initFields_CreditCardTypeFactory
    }
    
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.types.CreditCardTypeFactory} ::CreditCardTypeFactory

namespace eval ::CreditCardTypeFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CreditCardTypeFactory new]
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
        return [::CreditCardTypeFactory::staticGet_instance]
    }
}


