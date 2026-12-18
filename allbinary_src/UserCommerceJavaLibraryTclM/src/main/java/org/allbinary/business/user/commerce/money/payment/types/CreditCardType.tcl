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

if {[info object isa class ::CreditCardType]} {
    oo::define ::CreditCardType superclass ::JObject
} else {
oo::class create ::CreditCardType {
    superclass ::JObject
}
}

oo::define ::CreditCardType {
    method initDefaults_CreditCardType {} {
        my variable name
        set name {}
    }
    method initFields_CreditCardType {} {
        
        return
    }
    
    constructor {cardType} {
        my initDefaults_CreditCardType
        next
        my jset name $cardType
    }
    

    method toString {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.types.CreditCardType} ::CreditCardType

namespace eval ::CreditCardType {
    variable MAXLENValue {}
    variable MAXLENSet 0
    proc staticGet_MAXLEN {} {
        variable MAXLENValue
        variable MAXLENSet
        if {!$MAXLENSet} {
            set MAXLENSet 1
            set MAXLENValue 19
        }
        return $MAXLENValue
    }
    proc staticSet_MAXLEN {value} {
        variable MAXLENValue
        variable MAXLENSet
        set MAXLENSet 1
        set MAXLENValue $value
    }
}


