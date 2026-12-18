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
# package org.allbinary.data.tables.user.commerce.inventory.item

if {[info object isa class ::InventoryEntityFactory]} {
    oo::define ::InventoryEntityFactory superclass ::JObject
} else {
oo::class create ::InventoryEntityFactory {
    superclass ::JObject
}
}

oo::define ::InventoryEntityFactory {
    method initDefaults_InventoryEntityFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_InventoryEntityFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_InventoryEntityFactory
        next
        my initFields_InventoryEntityFactory
    }
    

    method getInventoryEntityInstance {} {
        try {
            return [::InventoryEntity new]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "getInventoryEntityInstance()" $e
            }
            return {}
        }
    }
}
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory} ::InventoryEntityFactory

namespace eval ::InventoryEntityFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::InventoryEntityFactory new]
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
        return [::InventoryEntityFactory::staticGet_instance]
    }
}


