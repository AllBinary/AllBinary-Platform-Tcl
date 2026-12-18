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

if {[info object isa class ::BasicAdvertisementWebsite]} {
    oo::define ::BasicAdvertisementWebsite superclass ::JObject
} else {
oo::class create ::BasicAdvertisementWebsite {
    superclass ::JObject
}
}

oo::define ::BasicAdvertisementWebsite {
    method initDefaults_BasicAdvertisementWebsite {} {
        my variable websiteId
        set websiteId {}
    }
    method initFields_BasicAdvertisementWebsite {} {
        
        return
    }
    
    constructor {websiteId} {
        my initDefaults_BasicAdvertisementWebsite
        next
        my jset websiteId $websiteId
    }
    

    method toString {} {
        return [my jget websiteId]
    }
}
jregisterclass {org.allbinary.business.advertisement.search.website.BasicAdvertisementWebsite} ::BasicAdvertisementWebsite {::AdvertisementWebsiteInterface}

namespace eval ::BasicAdvertisementWebsite {
}


