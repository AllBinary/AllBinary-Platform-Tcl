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
# package workflows.template.data

if {[info object isa class ::BasicWorkFlow]} {
    oo::define ::BasicWorkFlow superclass ::JObject
} else {
oo::class create ::BasicWorkFlow {
    superclass ::JObject
}
}

oo::define ::BasicWorkFlow {
    method initDefaults_BasicWorkFlow {} {
        my variable logUtil commonStrings abeClientInformation validationDomNodeInterface propertiesHashMap pageContext
        set logUtil {}
        set commonStrings {}
        set abeClientInformation {}
        set validationDomNodeInterface {}
        set propertiesHashMap {}
        set pageContext {}
    }
    method initFields_BasicWorkFlow {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        
        
        
        return
    }
    
    constructor {propertiesHashMap pageContext} {
        my initDefaults_BasicWorkFlow
        next
        my initFields_BasicWorkFlow
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget WORKFLOW]]} {
            [my jget logUtil] putF [string cat "Properties: " [jstr $propertiesHashMap]] [self] "BasicWorkFlow()"
        }
        my jset propertiesHashMap $propertiesHashMap
        my jset pageContext $pageContext
        my jset validationDomNodeInterface [[::TransformFactory::getInstance] getInstance [my jget abeClientInformation] $propertiesHashMap $pageContext]
    }
    

    method getName {} {
        return [[my getPropertiesHashMap] get [[::WorkFlowData::getInstance] jget NAME]]
    }
    

    method getPropertiesHashMap {} {
        return [my jget propertiesHashMap]
    }
    

    method getPageContext {} {
        return [my jget pageContext]
    }
    

    method process {} {
        my variable commonStrings validationDomNodeInterface pageContext
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget WORKFLOW]]} {
            [my jget logUtil] putF [$commonStrings jget START] [self] [$commonStrings jget PROCESS]
        }
        if {[junbox [$validationDomNodeInterface isValid] booleanValue]} {
            [$pageContext getOut] print [$validationDomNodeInterface view]
            return [jstr [::TagSupport::staticGet_EVAL_BODY_INCLUDE]]
        } else {
            [$pageContext getOut] print [$validationDomNodeInterface validationInfo]
            return [jstr [::TagSupport::staticGet_SKIP_BODY]]
        }
    }
}
jregisterclass {workflows.template.data.BasicWorkFlow} ::BasicWorkFlow {::WorkFlowInterface}

namespace eval ::BasicWorkFlow {
}


