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
# package org.allbinary.business.advertisement.image

if {[info object isa class ::AdvertisementImageInterface]} {
    oo::define ::AdvertisementImageInterface superclass ::JObject
} else {
oo::class create ::AdvertisementImageInterface {
    superclass ::JObject
}
}

oo::define ::AdvertisementImageInterface {
    method initDefaults_AdvertisementImageInterface {} {
    }
    method initFields_AdvertisementImageInterface {} {
        return
    }
    

    method getFileName {} {
        ::error [jexception AbstractMethodError getFileName]
    }
    

    method getUrl {} {
        ::error [jexception AbstractMethodError getUrl]
    }
    

    method getTwoDimensionalConstraint {} {
        ::error [jexception AbstractMethodError getTwoDimensionalConstraint]
    }
}
jregisterclass {org.allbinary.business.advertisement.image.AdvertisementImageInterface} ::AdvertisementImageInterface

namespace eval ::AdvertisementImageInterface {
}


