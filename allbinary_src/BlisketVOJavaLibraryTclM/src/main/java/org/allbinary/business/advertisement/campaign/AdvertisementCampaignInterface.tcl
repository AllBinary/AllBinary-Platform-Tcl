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

if {[info object isa class ::AdvertisementCampaignInterface]} {
    oo::define ::AdvertisementCampaignInterface superclass ::JObject
} else {
oo::class create ::AdvertisementCampaignInterface {
    superclass ::JObject
}
}

oo::define ::AdvertisementCampaignInterface {
    method initDefaults_AdvertisementCampaignInterface {} {
    }
    method initFields_AdvertisementCampaignInterface {} {
        return
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method getComponent {} {
        ::error [jexception AbstractMethodError getComponent]
    }
    

    method setName {name} {
        ::error [jexception AbstractMethodError setName]
    }
    

    method setComponentName {name} {
        ::error [jexception AbstractMethodError setComponentName]
    }
    

    method search {advertisementSearchInterface} {
        ::error [jexception AbstractMethodError search]
    }
}
jregisterclass {org.allbinary.business.advertisement.campaign.AdvertisementCampaignInterface} ::AdvertisementCampaignInterface

namespace eval ::AdvertisementCampaignInterface {
}


