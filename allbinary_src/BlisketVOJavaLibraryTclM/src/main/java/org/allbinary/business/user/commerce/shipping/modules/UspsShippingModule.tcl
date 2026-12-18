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

if {[info object isa class ::UspsShippingModule]} {
    oo::define ::UspsShippingModule superclass ::JObject
} else {
oo::class create ::UspsShippingModule {
    superclass ::JObject
}
}

oo::define ::UspsShippingModule {
    method initDefaults_UspsShippingModule {} {
        my variable name description
        set name {}
        set description {}
    }
    method initFields_UspsShippingModule {} {
        my jset name "USPS"
        my jset description "Snail Mail"
        return
    }
    
    constructor {} {
        my initDefaults_UspsShippingModule
        next
        my initFields_UspsShippingModule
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
jregisterclass {org.allbinary.business.user.commerce.shipping.modules.UspsShippingModule} ::UspsShippingModule {::ShippingInterface}

namespace eval ::UspsShippingModule {
}


