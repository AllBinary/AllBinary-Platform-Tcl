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

if {[info object isa class ::TagWorkFlowFactory]} {
    oo::define ::TagWorkFlowFactory superclass ::JObject
} else {
oo::class create ::TagWorkFlowFactory {
    superclass ::JObject
}
}

oo::define ::TagWorkFlowFactory {
    method initDefaults_TagWorkFlowFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TagWorkFlowFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_TagWorkFlowFactory
        next
        my initFields_TagWorkFlowFactory
    }
    

    method getInstance {abeClientInformation propertiesHashMap pageContext} {
        my variable logUtil
        try {
            set workFlowClassName [$propertiesHashMap get [::DynamicObjectData::staticGet_NAME]]
            set params [jarray 2 {} {ClassOrInterfaceType}]
            set classes [jarray 2 {} {ClassOrInterfaceType}]
            $classes set 0 [jclassname $propertiesHashMap]
            $classes set 1 [[::AbeFactory::getInstance] getClass $abeClientInformation "javax.servlet.jsp.PageContext"]
            $params set 0 $propertiesHashMap
            $params set 1 $pageContext
            return [[::AbeFactory::getInstance] getInstance $abeClientInformation $workFlowClassName $classes $params]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                set workFlowClassName [$propertiesHashMap get [::DynamicObjectData::staticGet_NAME]]
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Failed To Get Instance: "
                $stringBuffer append $workFlowClassName
                $stringBuffer append "->"
                $stringBuffer append [jclassname [::TagWorkFlowFactory::staticGet_instance]]
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [jstr $stringBuffer] [self] [$commonStrings jget GET_INSTANCE] $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.logic.control.workflow.TagWorkFlowFactory} ::TagWorkFlowFactory

namespace eval ::TagWorkFlowFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TagWorkFlowFactory new]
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
        return [::TagWorkFlowFactory::staticGet_instance]
    }
}


