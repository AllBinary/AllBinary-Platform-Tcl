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
# package org.allbinary.data.tables.user.commerce.money.payment

if {[info object isa class ::PaymentEntityInterface]} {
    oo::define ::PaymentEntityInterface superclass ::JObject
} else {
oo::class create ::PaymentEntityInterface {
    superclass ::JObject
}
}

oo::define ::PaymentEntityInterface {
    method initDefaults_PaymentEntityInterface {} {
    }
    method initFields_PaymentEntityInterface {} {
        return
    }
    

    method getLastId {userName} {
        ::error [jexception AbstractMethodError getLastId]
    }
    

    method setDefault {userName index} {
        ::error [jexception AbstractMethodError setDefault]
    }
    

    method getDefault {userName} {
        ::error [jexception AbstractMethodError getDefault]
    }
    

    method get {userName} {
        ::error [jexception AbstractMethodError get]
    }
    
    method add {args} {
        if {[llength $args] == 2} {
            lassign $args userName paymentInterface
        ::error [jexception AbstractMethodError add]
            return
        }
        return [next {*}$args]
    }
    
    method remove {args} {
        if {[llength $args] == 2} {
            lassign $args userName index
        ::error [jexception AbstractMethodError remove]
            return
        }
        return [next {*}$args]
    }
    

    method insert {values} {
        ::error [jexception AbstractMethodError insert]
    }
}
jregisterclass {org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityInterface} ::PaymentEntityInterface {::BasicDataTableInterface}

namespace eval ::PaymentEntityInterface {
}


