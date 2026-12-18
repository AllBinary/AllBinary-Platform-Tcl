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
# package org.allbinary.business.user.commerce.money.payment

if {[info object isa class ::PaymentInterface]} {
    oo::define ::PaymentInterface superclass ::JObject
} else {
oo::class create ::PaymentInterface {
    superclass ::JObject
}
}

oo::define ::PaymentInterface {
    method initDefaults_PaymentInterface {} {
    }
    method initFields_PaymentInterface {} {
        return
    }
    

    method setName {value} {
        ::error [jexception AbstractMethodError setName]
    }
    

    method setType {value} {
        ::error [jexception AbstractMethodError setType]
    }
    

    method setExpiration {value} {
        ::error [jexception AbstractMethodError setExpiration]
    }
    

    method setNumber {value} {
        ::error [jexception AbstractMethodError setNumber]
    }
    

    method getId {} {
        ::error [jexception AbstractMethodError getId]
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method getType {} {
        ::error [jexception AbstractMethodError getType]
    }
    

    method getExpiration {} {
        ::error [jexception AbstractMethodError getExpiration]
    }
    

    method getEncryption {} {
        ::error [jexception AbstractMethodError getEncryption]
    }
    

    method getNumber {} {
        ::error [jexception AbstractMethodError getNumber]
    }
    

    method getLastFour {} {
        ::error [jexception AbstractMethodError getLastFour]
    }
    

    method isDefault {} {
        ::error [jexception AbstractMethodError isDefault]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.PaymentInterface} ::PaymentInterface

namespace eval ::PaymentInterface {
}


