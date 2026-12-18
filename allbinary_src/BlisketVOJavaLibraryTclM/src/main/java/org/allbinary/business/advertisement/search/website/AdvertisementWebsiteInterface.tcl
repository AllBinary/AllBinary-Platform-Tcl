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
# package org.allbinary.business.advertisement.search.website

if {[info object isa class ::AdvertisementWebsiteInterface]} {
    oo::define ::AdvertisementWebsiteInterface superclass ::JObject
} else {
oo::class create ::AdvertisementWebsiteInterface {
    superclass ::JObject
}
}

oo::define ::AdvertisementWebsiteInterface {
    method initDefaults_AdvertisementWebsiteInterface {} {
    }
    method initFields_AdvertisementWebsiteInterface {} {
        return
    }
    

    method toString {} {
        ::error [jexception AbstractMethodError toString]
    }
}
jregisterclass {org.allbinary.business.advertisement.search.website.AdvertisementWebsiteInterface} ::AdvertisementWebsiteInterface

namespace eval ::AdvertisementWebsiteInterface {
}


