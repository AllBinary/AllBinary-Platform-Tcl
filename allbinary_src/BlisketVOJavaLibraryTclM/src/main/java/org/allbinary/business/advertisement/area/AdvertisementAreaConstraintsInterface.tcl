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

if {[info object isa class ::AdvertisementAreaConstraintsInterface]} {
    oo::define ::AdvertisementAreaConstraintsInterface superclass ::JObject
} else {
oo::class create ::AdvertisementAreaConstraintsInterface {
    superclass ::JObject
}
}

oo::define ::AdvertisementAreaConstraintsInterface {
    method initDefaults_AdvertisementAreaConstraintsInterface {} {
    }
    method initFields_AdvertisementAreaConstraintsInterface {} {
        return
    }
    

    method getDisplayInBrowserContraints {} {
        ::error [jexception AbstractMethodError getDisplayInBrowserContraints]
    }
    

    method getTwoDimensionContraints {} {
        ::error [jexception AbstractMethodError getTwoDimensionContraints]
    }
}
jregisterclass {org.allbinary.business.advertisement.area.AdvertisementAreaConstraintsInterface} ::AdvertisementAreaConstraintsInterface

namespace eval ::AdvertisementAreaConstraintsInterface {
}


