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

if {[info object isa class ::AdvertisementAreaData]} {
    oo::define ::AdvertisementAreaData superclass ::JObject
} else {
oo::class create ::AdvertisementAreaData {
    superclass ::JObject
}
}

oo::define ::AdvertisementAreaData {
    method initDefaults_AdvertisementAreaData {} {
        my variable NAME DESCRIPTION CONSTRAINTS
        set NAME {}
        set DESCRIPTION {}
        set CONSTRAINTS {}
    }
    method initFields_AdvertisementAreaData {} {
        my jset NAME "ADVERTISEMENT_NAME"
        my jset DESCRIPTION "ADVERTISEMENT_DESCRIPTION"
        my jset CONSTRAINTS "ADVERTISEMENT_CONSTRAINTS"
        return
    }
    
    
    constructor {} {
        my initDefaults_AdvertisementAreaData
        next
        my initFields_AdvertisementAreaData
    }
}
jregisterclass {org.allbinary.business.advertisement.area.AdvertisementAreaData} ::AdvertisementAreaData

namespace eval ::AdvertisementAreaData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AdvertisementAreaData new]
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
        return [::AdvertisementAreaData::staticGet_instance]
    }
}


