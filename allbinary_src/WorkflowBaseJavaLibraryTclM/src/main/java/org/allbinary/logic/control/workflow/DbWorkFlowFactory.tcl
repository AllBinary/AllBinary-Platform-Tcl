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
# package org.allbinary.logic.control.workflow

if {[info object isa class ::DbWorkFlowFactory]} {
    oo::define ::DbWorkFlowFactory superclass ::JObject
} else {
oo::class create ::DbWorkFlowFactory {
    superclass ::JObject
}
}

oo::define ::DbWorkFlowFactory {
    method initDefaults_DbWorkFlowFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_DbWorkFlowFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_DbWorkFlowFactory
        next
        my initFields_DbWorkFlowFactory
    }
    

    method getInstance {abeClientInformation hashMap} {
        my variable logUtil
        try {
            set className [$hashMap get [::DynamicObjectData::staticGet_NAME]]
            set params [jarray 1 {} {ClassOrInterfaceType}]
            set classes [jarray 1 {} {ClassOrInterfaceType}]
            $classes set 0 [jclassname $hashMap]
            $params set 0 $hashMap
            set anyType [[::AbeFactory::getInstance] getInstance $abeClientInformation $className $classes $params]
            return [::WorkFlowWrapper new $anyType]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] [self] "getInstance(HashMap)" $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.logic.control.workflow.DbWorkFlowFactory} ::DbWorkFlowFactory

namespace eval ::DbWorkFlowFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::DbWorkFlowFactory new]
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
        return [::DbWorkFlowFactory::staticGet_instance]
    }
}


