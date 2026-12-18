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
# package org.allbinary.business.advertisement.campaign

if {[info object isa class ::AdvertisementCampaigns]} {
    oo::define ::AdvertisementCampaigns superclass ::JObject
} else {
oo::class create ::AdvertisementCampaigns {
    superclass ::JObject
}
}

oo::define ::AdvertisementCampaigns {
    method initDefaults_AdvertisementCampaigns {} {
        my variable advertisementsVector
        set advertisementsVector {}
    }
    method initFields_AdvertisementCampaigns {} {
        
        return
    }
    
    constructor {vector} {
        my initDefaults_AdvertisementCampaigns
        next
        my jset advertisementsVector [my jget advertisementsVector]
    }
    

    method add {advertisementInterface} {
        [my jget advertisementsVector] add $advertisementInterface
    }
    

    method get {index} {
        return [[my jget advertisementsVector] get $index]
    }
    

    method size {} {
        return [[my jget advertisementsVector] size]
    }
    

    method isEnabled {} {
        return true
    }
    

    method search {advertisementSearchInterface} {
        return {}
    }
}
jregisterclass {org.allbinary.business.advertisement.campaign.AdvertisementCampaigns} ::AdvertisementCampaigns {::AdvertisementCampaignsInterface}

namespace eval ::AdvertisementCampaigns {
}


