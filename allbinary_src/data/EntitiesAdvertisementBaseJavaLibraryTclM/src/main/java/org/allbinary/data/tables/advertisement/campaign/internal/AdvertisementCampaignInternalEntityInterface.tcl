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
# package org.allbinary.data.tables.advertisement.campaign.internal

if {[info object isa class ::AdvertisementCampaignInternalEntityInterface]} {
    oo::define ::AdvertisementCampaignInternalEntityInterface superclass ::JObject
} else {
oo::class create ::AdvertisementCampaignInternalEntityInterface {
    superclass ::JObject
}
}

oo::define ::AdvertisementCampaignInternalEntityInterface {
    method initDefaults_AdvertisementCampaignInternalEntityInterface {} {
    }
    method initFields_AdvertisementCampaignInternalEntityInterface {} {
        return
    }
    

    method delete {value} {
        ::error [jexception AbstractMethodError delete]
    }
    

    method insert {values} {
        ::error [jexception AbstractMethodError insert]
    }
    

    method update {updatedValues} {
        ::error [jexception AbstractMethodError update]
    }
}
jregisterclass {org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntityInterface} ::AdvertisementCampaignInternalEntityInterface {::BasicDataTableInterface}

namespace eval ::AdvertisementCampaignInternalEntityInterface {
}


