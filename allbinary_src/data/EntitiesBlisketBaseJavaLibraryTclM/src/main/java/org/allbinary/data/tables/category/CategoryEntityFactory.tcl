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
# package org.allbinary.data.tables.category

if {[info object isa class ::CategoryEntityFactory]} {
    oo::define ::CategoryEntityFactory superclass ::JObject
} else {
oo::class create ::CategoryEntityFactory {
    superclass ::JObject
}
}

oo::define ::CategoryEntityFactory {
    method initDefaults_CategoryEntityFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_CategoryEntityFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_CategoryEntityFactory
        next
        my initFields_CategoryEntityFactory
    }
    

    method getCategoryEntityInstance {} {
        try {
            return [::CategoryEntity new]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget ENTITYFACTORYERROR]]} {
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "getCategoryEntityInstance()" $e
            }
            return {}
        }
    }
}
jregisterclass {org.allbinary.data.tables.category.CategoryEntityFactory} ::CategoryEntityFactory

namespace eval ::CategoryEntityFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CategoryEntityFactory new]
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
        return [::CategoryEntityFactory::staticGet_instance]
    }
}


