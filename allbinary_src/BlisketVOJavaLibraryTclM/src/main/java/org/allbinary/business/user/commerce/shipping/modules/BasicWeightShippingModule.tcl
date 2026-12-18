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
# package org.allbinary.business.user.commerce.shipping.modules

if {[info object isa class ::BasicWeightShippingModule]} {
    oo::define ::BasicWeightShippingModule superclass ::JObject
} else {
oo::class create ::BasicWeightShippingModule {
    superclass ::JObject
}
}

oo::define ::BasicWeightShippingModule {
    method initDefaults_BasicWeightShippingModule {} {
        my variable commonStrings name description
        set commonStrings {}
        set name {}
        set description {}
    }
    method initFields_BasicWeightShippingModule {} {
        my jset commonStrings [::CommonStrings::getInstance]
        my jset name "Basic Shipping (5 to 7 working days)"
        my jset description "We will soon provide a variety of shipping methods."
        return
    }
    
    constructor {} {
        my initDefaults_BasicWeightShippingModule
        next
        my initFields_BasicWeightShippingModule
    }
    

    method getCost {order} {
        set basket [$order getBasket]
        set money [::Money new]
        $money add [$basket getTotalWeight]
        $money multiply 1
        $money add "3.50"
        return $money
    }
    

    method getDescription {} {
        return [my jget description]
    }
    

    method getName {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModule} ::BasicWeightShippingModule {::ShippingInterface}

namespace eval ::BasicWeightShippingModule {
}


