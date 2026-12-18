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
# package org.allbinary.business.context.modules.storefronts

if {[info object isa class ::BasicStoreFrontFactory]} {
    oo::define ::BasicStoreFrontFactory superclass ::JObject
} else {
oo::class create ::BasicStoreFrontFactory {
    superclass ::JObject
}
}

oo::define ::BasicStoreFrontFactory {
    method initDefaults_BasicStoreFrontFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_BasicStoreFrontFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_BasicStoreFrontFactory
        next
        my initFields_BasicStoreFrontFactory
    }
    

    method getInstance {storeName} {
        try {
            set storeFronts [::BasicStoreFrontsEntity new]
            return [$storeFronts getStoreFrontInterface $storeName]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget FACTORYERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}
jregisterclass {org.allbinary.business.context.modules.storefronts.BasicStoreFrontFactory} ::BasicStoreFrontFactory

namespace eval ::BasicStoreFrontFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BasicStoreFrontFactory new]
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
        return [::BasicStoreFrontFactory::staticGet_instance]
    }
}


