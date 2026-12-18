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

if {[info object isa class ::AdvertisementCampaignData]} {
    oo::define ::AdvertisementCampaignData superclass ::JObject
} else {
oo::class create ::AdvertisementCampaignData {
    superclass ::JObject
}
}

oo::define ::AdvertisementCampaignData {
    method initDefaults_AdvertisementCampaignData {} {
        my variable NAME DESCRIPTION CONFIG
        set NAME {}
        set DESCRIPTION {}
        set CONFIG {}
    }
    method initFields_AdvertisementCampaignData {} {
        my jset NAME "ADVERTISEMENTCAMPAIGN_NAME"
        my jset DESCRIPTION "ADVERTISEMENTCAMPAIGN_DESCRIPTION"
        my jset CONFIG "ADVERTISEMENTCAMPAIGN_CONFIG"
        return
    }
    
    
    constructor {} {
        my initDefaults_AdvertisementCampaignData
        next
        my initFields_AdvertisementCampaignData
    }
}
jregisterclass {org.allbinary.business.advertisement.campaign.AdvertisementCampaignData} ::AdvertisementCampaignData

namespace eval ::AdvertisementCampaignData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AdvertisementCampaignData new]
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
        return [::AdvertisementCampaignData::staticGet_instance]
    }
}


