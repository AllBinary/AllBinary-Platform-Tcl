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

if {[info object isa class ::PickUpShippingModule]} {
    oo::define ::PickUpShippingModule superclass ::JObject
} else {
oo::class create ::PickUpShippingModule {
    superclass ::JObject
}
}

oo::define ::PickUpShippingModule {
    method initDefaults_PickUpShippingModule {} {
        my variable commonStrings name description
        set commonStrings {}
        set name {}
        set description {}
    }
    method initFields_PickUpShippingModule {} {
        my jset commonStrings [::CommonStrings::getInstance]
        my jset name "No Shipping (For Pickup Orders Only)"
        my jset description "This shipping method is for pickup orders only."
        return
    }
    
    constructor {} {
        my initDefaults_PickUpShippingModule
        next
        my initFields_PickUpShippingModule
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
jregisterclass {org.allbinary.business.user.commerce.shipping.modules.PickUpShippingModule} ::PickUpShippingModule {::ShippingInterface}

namespace eval ::PickUpShippingModule {
}


