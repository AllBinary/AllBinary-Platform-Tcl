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
# package org.allbinary.data.tables.context.module.storefronts

if {[info object isa class ::StoreFrontsEntityFactory]} {
    oo::define ::StoreFrontsEntityFactory superclass ::JObject
} else {
oo::class create ::StoreFrontsEntityFactory {
    superclass ::JObject
}
}

oo::define ::StoreFrontsEntityFactory {
    method initDefaults_StoreFrontsEntityFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_StoreFrontsEntityFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_StoreFrontsEntityFactory
        next
        my initFields_StoreFrontsEntityFactory
    }
    

    method getStoreFrontsEntityInstance {} {
        try {
            return [::StoreFrontsEntity new]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}
jregisterclass {org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory} ::StoreFrontsEntityFactory

namespace eval ::StoreFrontsEntityFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StoreFrontsEntityFactory new]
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
        return [::StoreFrontsEntityFactory::staticGet_instance]
    }
}


