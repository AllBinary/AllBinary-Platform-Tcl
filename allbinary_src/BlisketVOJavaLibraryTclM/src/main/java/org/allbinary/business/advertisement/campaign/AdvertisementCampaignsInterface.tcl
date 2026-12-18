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

if {[info object isa class ::AdvertisementCampaignsInterface]} {
    oo::define ::AdvertisementCampaignsInterface superclass ::JObject
} else {
oo::class create ::AdvertisementCampaignsInterface {
    superclass ::JObject
}
}

oo::define ::AdvertisementCampaignsInterface {
    method initDefaults_AdvertisementCampaignsInterface {} {
    }
    method initFields_AdvertisementCampaignsInterface {} {
        return
    }
    

    method add {advertisementInterface} {
        ::error [jexception AbstractMethodError add]
    }
    

    method get {index} {
        ::error [jexception AbstractMethodError get]
    }
    

    method size {} {
        ::error [jexception AbstractMethodError size]
    }
    

    method isEnabled {} {
        ::error [jexception AbstractMethodError isEnabled]
    }
}
jregisterclass {org.allbinary.business.advertisement.campaign.AdvertisementCampaignsInterface} ::AdvertisementCampaignsInterface

namespace eval ::AdvertisementCampaignsInterface {
}


