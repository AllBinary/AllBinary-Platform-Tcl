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
# package org.allbinary.data.tables.log

if {[info object isa class ::LogTableEntityFactory]} {
    oo::define ::LogTableEntityFactory superclass ::JObject
} else {
oo::class create ::LogTableEntityFactory {
    superclass ::JObject
}
}

oo::define ::LogTableEntityFactory {
    method initDefaults_LogTableEntityFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_LogTableEntityFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_LogTableEntityFactory
        next
        my initFields_LogTableEntityFactory
    }
    

    method getLogTableEntityInstance {} {
        try {
            return [::LogTableEntity new]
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
jregisterclass {org.allbinary.data.tables.log.LogTableEntityFactory} ::LogTableEntityFactory

namespace eval ::LogTableEntityFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LogTableEntityFactory new]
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
        return [::LogTableEntityFactory::staticGet_instance]
    }
}


