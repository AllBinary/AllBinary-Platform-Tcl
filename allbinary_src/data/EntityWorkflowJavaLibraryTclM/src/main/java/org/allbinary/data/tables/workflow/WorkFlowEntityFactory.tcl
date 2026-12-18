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
# package org.allbinary.data.tables.workflow

if {[info object isa class ::WorkFlowEntityFactory]} {
    oo::define ::WorkFlowEntityFactory superclass ::JObject
} else {
oo::class create ::WorkFlowEntityFactory {
    superclass ::JObject
}
}

oo::define ::WorkFlowEntityFactory {
    method initDefaults_WorkFlowEntityFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_WorkFlowEntityFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_WorkFlowEntityFactory
        next
        my initFields_WorkFlowEntityFactory
    }
    

    method create2 {} {
        try {
            return [::WorkFlowEntity new]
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
jregisterclass {org.allbinary.data.tables.workflow.WorkFlowEntityFactory} ::WorkFlowEntityFactory

namespace eval ::WorkFlowEntityFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::WorkFlowEntityFactory new]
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
        return [::WorkFlowEntityFactory::staticGet_instance]
    }
}


