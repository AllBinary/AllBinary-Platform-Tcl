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
# package org.allbinary.business.advertisement

if {[info object isa class ::AdvertisementProcessorInterface]} {
    oo::define ::AdvertisementProcessorInterface superclass ::JObject
} else {
oo::class create ::AdvertisementProcessorInterface {
    superclass ::JObject
}
}

oo::define ::AdvertisementProcessorInterface {
    method initDefaults_AdvertisementProcessorInterface {} {
    }
    method initFields_AdvertisementProcessorInterface {} {
        return
    }

    constructor {} {
        my initDefaults_AdvertisementProcessorInterface
        next
        my initFields_AdvertisementProcessorInterface
    }
    

    method process {} {
    }
    

    method start {} {
    }
    

    method stop {} {
    }
}
jregisterclass {org.allbinary.business.advertisement.AdvertisementProcessorInterface} ::AdvertisementProcessorInterface

namespace eval ::AdvertisementProcessorInterface {
}


