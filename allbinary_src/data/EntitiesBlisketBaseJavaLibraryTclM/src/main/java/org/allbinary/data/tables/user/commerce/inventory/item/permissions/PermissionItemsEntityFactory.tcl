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
# package org.allbinary.data.tables.user.commerce.inventory.item.permissions

if {[info object isa class ::PermissionItemsEntityFactory]} {
    oo::define ::PermissionItemsEntityFactory superclass ::JObject
} else {
oo::class create ::PermissionItemsEntityFactory {
    superclass ::JObject
}
}

oo::define ::PermissionItemsEntityFactory {
    method initDefaults_PermissionItemsEntityFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_PermissionItemsEntityFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_PermissionItemsEntityFactory
        next
        my initFields_PermissionItemsEntityFactory
    }
    
}
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntityFactory} ::PermissionItemsEntityFactory

namespace eval ::PermissionItemsEntityFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PermissionItemsEntityFactory new]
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
        return [::PermissionItemsEntityFactory::staticGet_instance]
    }
    proc getPermissionItemsEntityInstance {} {
        set logUtil [::LogUtil::getInstance]
        try {
            return [::PermissionItemsEntity new]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] "PermissionItemsEntityFactory" [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}


