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
# package org.allbinary.data.tables.advertisement.areas

if {[info object isa class ::AdvertisementAreasEntityFactory]} {
    oo::define ::AdvertisementAreasEntityFactory superclass ::JObject
} else {
oo::class create ::AdvertisementAreasEntityFactory {
    superclass ::JObject
}
}

oo::define ::AdvertisementAreasEntityFactory {
    method initDefaults_AdvertisementAreasEntityFactory {} {
    }
    method initFields_AdvertisementAreasEntityFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntityFactory} ::AdvertisementAreasEntityFactory

namespace eval ::AdvertisementAreasEntityFactory {
    variable CLASSNAMEValue {}
    variable CLASSNAMESet 0
    proc staticGet_CLASSNAME {} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        if {!$CLASSNAMESet} {
            set CLASSNAMESet 1
            set CLASSNAMEValue "org.allbinary.data.tables.AdvertisementEntity"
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
            return [::AdvertisementAreasEntity new]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] "AdvertisementAreasEntityFactory" [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}


