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
# package org.allbinary.business.advertisement.product

if {[info object isa class ::AdvertisementProductInterface]} {
    oo::define ::AdvertisementProductInterface superclass ::JObject
} else {
oo::class create ::AdvertisementProductInterface {
    superclass ::JObject
}
}

oo::define ::AdvertisementProductInterface {
    method initDefaults_AdvertisementProductInterface {} {
    }
    method initFields_AdvertisementProductInterface {} {
        return
    }
    

    method getType {} {
        ::error [jexception AbstractMethodError getType]
    }
    

    method getLink {} {
        ::error [jexception AbstractMethodError getLink]
    }
    

    method getNumber {} {
        ::error [jexception AbstractMethodError getNumber]
    }
    

    method getTwoDimensionalConstraint {} {
        ::error [jexception AbstractMethodError getTwoDimensionalConstraint]
    }
}
jregisterclass {org.allbinary.business.advertisement.product.AdvertisementProductInterface} ::AdvertisementProductInterface

namespace eval ::AdvertisementProductInterface {
}


