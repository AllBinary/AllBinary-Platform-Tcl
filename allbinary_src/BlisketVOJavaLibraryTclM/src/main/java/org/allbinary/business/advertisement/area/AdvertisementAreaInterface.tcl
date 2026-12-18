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
# package org.allbinary.business.advertisement.area

if {[info object isa class ::AdvertisementAreaInterface]} {
    oo::define ::AdvertisementAreaInterface superclass ::JObject
} else {
oo::class create ::AdvertisementAreaInterface {
    superclass ::JObject
}
}

oo::define ::AdvertisementAreaInterface {
    method initDefaults_AdvertisementAreaInterface {} {
    }
    method initFields_AdvertisementAreaInterface {} {
        return
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method getStoreName {} {
        ::error [jexception AbstractMethodError getStoreName]
    }
    

    method getDescription {} {
        ::error [jexception AbstractMethodError getDescription]
    }
    

    method getConstraints {} {
        ::error [jexception AbstractMethodError getConstraints]
    }
    

    method getCampaign {} {
        ::error [jexception AbstractMethodError getCampaign]
    }
    

    method setName {name} {
        ::error [jexception AbstractMethodError setName]
    }
    

    method setStoreName {storeName} {
        ::error [jexception AbstractMethodError setStoreName]
    }
    

    method setDescription {description} {
        ::error [jexception AbstractMethodError setDescription]
    }
    

    method setConstraints {advertisementConstraintsInterface} {
        ::error [jexception AbstractMethodError setConstraints]
    }
    

    method setCampaign {campaign} {
        ::error [jexception AbstractMethodError setCampaign]
    }
}
jregisterclass {org.allbinary.business.advertisement.area.AdvertisementAreaInterface} ::AdvertisementAreaInterface

namespace eval ::AdvertisementAreaInterface {
}


