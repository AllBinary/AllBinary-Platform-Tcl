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

if {[info object isa class ::AdvertisementCampaign]} {
    oo::define ::AdvertisementCampaign superclass ::JObject
} else {
oo::class create ::AdvertisementCampaign {
    superclass ::JObject
}
}

oo::define ::AdvertisementCampaign {
    method initDefaults_AdvertisementCampaign {} {
        my variable hashMap
        set hashMap {}
    }
    method initFields_AdvertisementCampaign {} {
        
        return
    }
    
    constructor {hashMap} {
        my initDefaults_AdvertisementCampaign
        next
        my jset hashMap $hashMap
    }
    

    method getComponent {} {
        return {}
    }
    

    method getName {} {
        return [[my jget hashMap] get [[::AdvertisementCampaignData::getInstance] jget NAME]]
    }
    

    method setComponentName {name} {
        [my jget hashMap] put [::DynamicObjectData::staticGet_NAME] $name
    }
    

    method setName {name} {
        [my jget hashMap] put [[::AdvertisementCampaignData::getInstance] jget NAME] $name
    }
    

    method search {advertisementSearchInterface} {
        return {}
    }
}
jregisterclass {org.allbinary.business.advertisement.campaign.AdvertisementCampaign} ::AdvertisementCampaign {::AdvertisementCampaignInterface}

namespace eval ::AdvertisementCampaign {
}


