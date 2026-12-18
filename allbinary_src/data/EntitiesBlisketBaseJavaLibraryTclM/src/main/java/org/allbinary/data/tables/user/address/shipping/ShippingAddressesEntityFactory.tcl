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
# package org.allbinary.data.tables.user.address.shipping

if {[info object isa class ::ShippingAddressesEntityFactory]} {
    oo::define ::ShippingAddressesEntityFactory superclass ::JObject
} else {
oo::class create ::ShippingAddressesEntityFactory {
    superclass ::JObject
}
}

oo::define ::ShippingAddressesEntityFactory {
    method initDefaults_ShippingAddressesEntityFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_ShippingAddressesEntityFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_ShippingAddressesEntityFactory
        next
        my initFields_ShippingAddressesEntityFactory
    }
    

    method getInstance {userName} {
        try {
            return [::ShippingAddressesEntity new $userName]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "getShippingAddressesEntityInstance()" $e
            }
            return {}
        }
    }
}
jregisterclass {org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory} ::ShippingAddressesEntityFactory

namespace eval ::ShippingAddressesEntityFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ShippingAddressesEntityFactory new]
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
        return [::ShippingAddressesEntityFactory::staticGet_instance]
    }
}


