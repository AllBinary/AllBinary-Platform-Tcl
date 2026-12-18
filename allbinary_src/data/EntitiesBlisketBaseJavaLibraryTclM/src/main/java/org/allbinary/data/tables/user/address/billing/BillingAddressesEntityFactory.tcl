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
# package org.allbinary.data.tables.user.address.billing

if {[info object isa class ::BillingAddressesEntityFactory]} {
    oo::define ::BillingAddressesEntityFactory superclass ::JObject
} else {
oo::class create ::BillingAddressesEntityFactory {
    superclass ::JObject
}
}

oo::define ::BillingAddressesEntityFactory {
    method initDefaults_BillingAddressesEntityFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_BillingAddressesEntityFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_BillingAddressesEntityFactory
        next
        my initFields_BillingAddressesEntityFactory
    }
    

    method getInstance {userName} {
        try {
            return [::BillingAddressesEntity new $userName]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}
jregisterclass {org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory} ::BillingAddressesEntityFactory

namespace eval ::BillingAddressesEntityFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BillingAddressesEntityFactory new]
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
        return [::BillingAddressesEntityFactory::staticGet_instance]
    }
}


