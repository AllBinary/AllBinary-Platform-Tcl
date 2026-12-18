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

if {[info object isa class ::TenderTypeFactory]} {
    oo::define ::TenderTypeFactory superclass ::JObject
} else {
oo::class create ::TenderTypeFactory {
    superclass ::JObject
}
}

oo::define ::TenderTypeFactory {
    method initDefaults_TenderTypeFactory {} {
        my variable CREDITCARD CHECK ACH
        set CREDITCARD {}
        set CHECK {}
        set ACH {}
    }
    method initFields_TenderTypeFactory {} {
        my jset CREDITCARD [::TenderType new "Credit Card"]
        my jset CHECK [::TenderType new "Check"]
        my jset ACH [::TenderType new "Ach"]
        return
    }

    constructor {} {
        my initDefaults_TenderTypeFactory
        next
        my initFields_TenderTypeFactory
    }
    
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.types.TenderTypeFactory} ::TenderTypeFactory

namespace eval ::TenderTypeFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TenderTypeFactory new]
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
        return [::TenderTypeFactory::staticGet_instance]
    }
}


