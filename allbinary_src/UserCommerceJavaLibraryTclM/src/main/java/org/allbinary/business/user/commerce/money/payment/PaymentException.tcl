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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Exception}

if {[info object isa class ::PaymentException]} {
    oo::define ::PaymentException superclass ::Exception
} else {
oo::class create ::PaymentException {
    superclass ::Exception
}
}

oo::define ::PaymentException {
    method initDefaults_PaymentException {} {
    }
    method initFields_PaymentException {} {
        return
    }
    
    constructor {error} {
        next $error
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.PaymentException} ::PaymentException

namespace eval ::PaymentException {
}


