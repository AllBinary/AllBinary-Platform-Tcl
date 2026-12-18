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

if {[info object isa class ::NoShippingModule]} {
    oo::define ::NoShippingModule superclass ::JObject
} else {
oo::class create ::NoShippingModule {
    superclass ::JObject
}
}

oo::define ::NoShippingModule {
    method initDefaults_NoShippingModule {} {
        my variable commonStrings name description
        set commonStrings {}
        set name {}
        set description {}
    }
    method initFields_NoShippingModule {} {
        my jset commonStrings [::CommonStrings::getInstance]
        my jset name "No Shipping"
        my jset description "This shipping method is for items that are not shipped."
        return
    }
    
    constructor {} {
        my initDefaults_NoShippingModule
        next
        my initFields_NoShippingModule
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
jregisterclass {org.allbinary.business.user.commerce.shipping.modules.NoShippingModule} ::NoShippingModule {::ShippingInterface}

namespace eval ::NoShippingModule {
}


