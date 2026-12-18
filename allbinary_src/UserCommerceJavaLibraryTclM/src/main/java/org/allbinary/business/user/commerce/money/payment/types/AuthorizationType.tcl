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

if {[info object isa class ::AuthorizationType]} {
    oo::define ::AuthorizationType superclass ::JObject
} else {
oo::class create ::AuthorizationType {
    superclass ::JObject
}
}

oo::define ::AuthorizationType {
    method initDefaults_AuthorizationType {} {
        my variable name
        set name {}
    }
    method initFields_AuthorizationType {} {
        
        return
    }
    
    constructor {name} {
        my initDefaults_AuthorizationType
        next
        my jset name $name
    }
    

    method toString {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.types.AuthorizationType} ::AuthorizationType

namespace eval ::AuthorizationType {
}


