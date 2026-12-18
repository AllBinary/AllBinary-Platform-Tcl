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
# package org.allbinary.business.advertisement.search

if {[info object isa class ::AdvertisementSearchData]} {
    oo::define ::AdvertisementSearchData superclass ::JObject
} else {
oo::class create ::AdvertisementSearchData {
    superclass ::JObject
}
}

oo::define ::AdvertisementSearchData {
    method initDefaults_AdvertisementSearchData {} {
        my variable TITLE PRICE RELEVANCY POPULARITY
        set TITLE {}
        set PRICE {}
        set RELEVANCY {}
        set POPULARITY {}
    }
    method initFields_AdvertisementSearchData {} {
        my jset TITLE "AFFILIATE_TITLE"
        my jset PRICE "AFFILIATE_PRICE"
        my jset RELEVANCY "AFFILIATE_RELEVANCY"
        my jset POPULARITY "AFFILIATE_POPULARITY"
        return
    }
    
    
    constructor {} {
        my initDefaults_AdvertisementSearchData
        next
        my initFields_AdvertisementSearchData
    }
}
jregisterclass {org.allbinary.business.advertisement.search.AdvertisementSearchData} ::AdvertisementSearchData

namespace eval ::AdvertisementSearchData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AdvertisementSearchData new]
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
        return [::AdvertisementSearchData::staticGet_instance]
    }
}


