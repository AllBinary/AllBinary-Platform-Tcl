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

if {[info object isa class ::AdvertisementCampaignInternalEntityFactory]} {
    oo::define ::AdvertisementCampaignInternalEntityFactory superclass ::JObject
} else {
oo::class create ::AdvertisementCampaignInternalEntityFactory {
    superclass ::JObject
}
}

oo::define ::AdvertisementCampaignInternalEntityFactory {
    method initDefaults_AdvertisementCampaignInternalEntityFactory {} {
    }
    method initFields_AdvertisementCampaignInternalEntityFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntityFactory} ::AdvertisementCampaignInternalEntityFactory

namespace eval ::AdvertisementCampaignInternalEntityFactory {
    variable CLASSNAMEValue {}
    variable CLASSNAMESet 0
    proc staticGet_CLASSNAME {} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        if {!$CLASSNAMESet} {
            set CLASSNAMESet 1
            set CLASSNAMEValue "org.allbinary.data.tables.AdvertisementCampaignEntity"
        }
        return $CLASSNAMEValue
    }
    proc staticSet_CLASSNAME {value} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        set CLASSNAMESet 1
        set CLASSNAMEValue $value
    }
    proc getInstance {} {
        set logUtil [::LogUtil::getInstance]
        try {
            return [::AdvertisementCampaignInternalEntity new]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] "AdvertisementCampaignEntityFactory" [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}


