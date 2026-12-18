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
# package org.allbinary.data.tables.user.commerce.inventory.item.special

if {[info object isa class ::SpecialItemsEntityFactory]} {
    oo::define ::SpecialItemsEntityFactory superclass ::JObject
} else {
oo::class create ::SpecialItemsEntityFactory {
    superclass ::JObject
}
}

oo::define ::SpecialItemsEntityFactory {
    method initDefaults_SpecialItemsEntityFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_SpecialItemsEntityFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_SpecialItemsEntityFactory
        next
        my initFields_SpecialItemsEntityFactory
    }
    

    method getSpecialItemsEntityInstance {} {
        try {
            return [::SpecialItemsEntity new]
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
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.item.special.SpecialItemsEntityFactory} ::SpecialItemsEntityFactory

namespace eval ::SpecialItemsEntityFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SpecialItemsEntityFactory new]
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
        return [::SpecialItemsEntityFactory::staticGet_instance]
    }
}


