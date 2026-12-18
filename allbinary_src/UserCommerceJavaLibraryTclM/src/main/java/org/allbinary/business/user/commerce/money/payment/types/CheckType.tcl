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

if {[info object isa class ::CheckType]} {
    oo::define ::CheckType superclass ::JObject
} else {
oo::class create ::CheckType {
    superclass ::JObject
}
}

oo::define ::CheckType {
    method initDefaults_CheckType {} {
        my variable types
        set types {}
    }
    method initFields_CheckType {} {
        my jset types [jarrayfrom [list "Check" "Money Order" "Cashiers Check"] {ClassOrInterfaceType}]
        return
    }
    
    constructor {} {
        my initDefaults_CheckType
        next
        my initFields_CheckType
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.types.CheckType} ::CheckType

namespace eval ::CheckType {
}


