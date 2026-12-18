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
# package org.allbinary.business.context.modules.storefront

if {[info object isa class ::StoreFrontsData]} {
    oo::define ::StoreFrontsData superclass ::JObject
} else {
oo::class create ::StoreFrontsData {
    superclass ::JObject
}
}

oo::define ::StoreFrontsData {
    method initDefaults_StoreFrontsData {} {
        my variable TYPE RETAIL SUBSCRIPTION AUCTION NEWS BLOG FORUM
        set TYPE {}
        set RETAIL {}
        set SUBSCRIPTION {}
        set AUCTION {}
        set NEWS {}
        set BLOG {}
        set FORUM {}
    }
    method initFields_StoreFrontsData {} {
        my jset TYPE "STOREFRONTS_TYPE"
        my jset RETAIL "STOREFRONTS_RETAIL"
        my jset SUBSCRIPTION "STOREFRONTS_SUBSCRIPTION"
        my jset AUCTION "STOREFRONTS_AUCTION"
        my jset NEWS "STOREFRONTS_NEWS"
        my jset BLOG "STOREFRONTS_BLOG"
        my jset FORUM "STOREFRONTS_FORUM"
        return
    }

    constructor {} {
        my initDefaults_StoreFrontsData
        next
        my initFields_StoreFrontsData
    }
    
}
jregisterclass {org.allbinary.business.context.modules.storefront.StoreFrontsData} ::StoreFrontsData

namespace eval ::StoreFrontsData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StoreFrontsData new]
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
        return [::StoreFrontsData::staticGet_instance]
    }
}


