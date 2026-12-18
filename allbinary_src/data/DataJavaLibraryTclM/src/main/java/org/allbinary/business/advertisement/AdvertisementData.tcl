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

if {[info object isa class ::AdvertisementData]} {
    oo::define ::AdvertisementData superclass ::JObject
} else {
oo::class create ::AdvertisementData {
    superclass ::JObject
}
}

oo::define ::AdvertisementData {
    method initDefaults_AdvertisementData {} {
        my variable NAME DESCRIPTION
        set NAME {}
        set DESCRIPTION {}
    }
    method initFields_AdvertisementData {} {
        my jset NAME "ADVERTISEMENT_NAME"
        my jset DESCRIPTION "ADVERTISEMENT_DESCRIPTION"
        return
    }
    
    
    constructor {} {
        my initDefaults_AdvertisementData
        next
        my initFields_AdvertisementData
    }
}
jregisterclass {org.allbinary.business.advertisement.AdvertisementData} ::AdvertisementData

namespace eval ::AdvertisementData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AdvertisementData new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::AdvertisementData::staticGet_instance]
    }
}


