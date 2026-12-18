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
# package org.allbinary.business.user.commerce.money.payment.gateway

if {[info object isa class ::PaymentGatewayPrimaryKey]} {
    oo::define ::PaymentGatewayPrimaryKey superclass ::JObject
} else {
oo::class create ::PaymentGatewayPrimaryKey {
    superclass ::JObject
}
}

oo::define ::PaymentGatewayPrimaryKey {
    method initDefaults_PaymentGatewayPrimaryKey {} {
        my variable storeName name
        set storeName {}
        set name {}
    }
    method initFields_PaymentGatewayPrimaryKey {} {
        
        
        return
    }
    
    constructor {storeName gatewayName} {
        my initDefaults_PaymentGatewayPrimaryKey
        next
        my setStoreName $storeName
        my setName $gatewayName
    }
    

    method getStoreName {} {
        return [my jget storeName]
    }
    

    method setStoreName {storeName} {
        my jset storeName $storeName
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method setName {name} {
        my jset name $name
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [{::PaymentGatewayPrimaryKey} getName]
        $stringBuffer append [{::StoreFront} getName]
        $stringBuffer append " ="
        $stringBuffer append [my getStoreName]
        $stringBuffer append [[::CommonSeps::getInstance] jget SPACE]
        $stringBuffer append [{::PaymentGateway} getName]
        $stringBuffer append "="
        $stringBuffer append [my getName]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey} ::PaymentGatewayPrimaryKey {::Serializable}

namespace eval ::PaymentGatewayPrimaryKey {
}


