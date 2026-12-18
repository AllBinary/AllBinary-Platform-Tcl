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

if {[info object isa class ::FedExShippingModule]} {
    oo::define ::FedExShippingModule superclass ::JObject
} else {
oo::class create ::FedExShippingModule {
    superclass ::JObject
}
}

oo::define ::FedExShippingModule {
    method initDefaults_FedExShippingModule {} {
        my variable name description
        set name {}
        set description {}
    }
    method initFields_FedExShippingModule {} {
        my jset name "FedEx"
        my jset description "Fast Mail"
        return
    }
    
    constructor {} {
        my initDefaults_FedExShippingModule
        next
        my initFields_FedExShippingModule
    }
    

    method getCost {order} {
        return [::Money new]
    }
    

    method getDescription {} {
        return [my jget description]
    }
    

    method getName {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.business.user.commerce.shipping.modules.FedExShippingModule} ::FedExShippingModule {::ShippingInterface}

namespace eval ::FedExShippingModule {
}


