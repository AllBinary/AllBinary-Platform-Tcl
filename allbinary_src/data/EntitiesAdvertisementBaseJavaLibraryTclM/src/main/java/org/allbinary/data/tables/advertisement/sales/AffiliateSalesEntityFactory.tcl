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
# package org.allbinary.data.tables.advertisement.sales

if {[info object isa class ::AffiliateSalesEntityFactory]} {
    oo::define ::AffiliateSalesEntityFactory superclass ::JObject
} else {
oo::class create ::AffiliateSalesEntityFactory {
    superclass ::JObject
}
}

oo::define ::AffiliateSalesEntityFactory {
    method initDefaults_AffiliateSalesEntityFactory {} {
    }
    method initFields_AffiliateSalesEntityFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.data.tables.advertisement.sales.AffiliateSalesEntityFactory} ::AffiliateSalesEntityFactory

namespace eval ::AffiliateSalesEntityFactory {
    variable CLASSNAMEValue {}
    variable CLASSNAMESet 0
    proc staticGet_CLASSNAME {} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        if {!$CLASSNAMESet} {
            set CLASSNAMESet 1
            set CLASSNAMEValue "org.allbinary.data.tables.AffiliatesSalesEntity"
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
            return [::AffiliateSalesEntity new]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] "AffiliateEntityFactory" [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}


