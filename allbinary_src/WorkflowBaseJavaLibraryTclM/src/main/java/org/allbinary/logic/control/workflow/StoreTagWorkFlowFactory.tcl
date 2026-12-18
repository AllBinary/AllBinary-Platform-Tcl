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

if {[info object isa class ::StoreTagWorkFlowFactory]} {
    oo::define ::StoreTagWorkFlowFactory superclass ::JObject
} else {
oo::class create ::StoreTagWorkFlowFactory {
    superclass ::JObject
}
}

oo::define ::StoreTagWorkFlowFactory {
    method initDefaults_StoreTagWorkFlowFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_StoreTagWorkFlowFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_StoreTagWorkFlowFactory
        next
        my initFields_StoreTagWorkFlowFactory
    }
    

    method getInstance {abeClientInformation propertiesHashMap pageContext} {
        my variable logUtil
        try {
            set workFlowClassName [$propertiesHashMap get [::DynamicObjectData::staticGet_NAME]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Creating WorkFlow: "
                $stringBuffer append $workFlowClassName
                $stringBuffer append "->"
                $stringBuffer append [jclassname [::StoreTagWorkFlowFactory::staticGet_instance]]
                set commonStrings [::CommonStrings::getInstance]
                $logUtil putF [jstr $stringBuffer] [self] [$commonStrings jget GET_INSTANCE]
            }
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
                $stringBuffer append "Error Creating WorkFlow: "
                $stringBuffer append $workFlowClassName
                $stringBuffer append "->"
                $stringBuffer append [jclassname [::StoreTagWorkFlowFactory::staticGet_instance]]
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [jstr $stringBuffer] [self] [$commonStrings jget GET_INSTANCE] $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.logic.control.workflow.StoreTagWorkFlowFactory} ::StoreTagWorkFlowFactory

namespace eval ::StoreTagWorkFlowFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StoreTagWorkFlowFactory new]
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
        return [::StoreTagWorkFlowFactory::staticGet_instance]
    }
}


