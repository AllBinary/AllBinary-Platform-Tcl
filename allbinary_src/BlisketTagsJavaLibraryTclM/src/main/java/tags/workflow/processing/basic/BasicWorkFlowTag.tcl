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
# package tags.workflow.processing.basic
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreWorkFlowTag}

#and remove the hidden fields
if {[info object isa class ::BasicWorkFlowTag]} {
    oo::define ::BasicWorkFlowTag superclass ::StoreWorkFlowTag
} else {
oo::class create ::BasicWorkFlowTag {
    superclass ::StoreWorkFlowTag
}
}

oo::define ::BasicWorkFlowTag {
    method initDefaults_BasicWorkFlowTag {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_BasicWorkFlowTag {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_BasicWorkFlowTag
        next
        my initFields_BasicWorkFlowTag
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    

    method doStartTag {} {
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget tagStrings] jget DO_START_TAG]
            }
            [my getPropertiesHashMap] put [::DynamicObjectData::staticGet_NAME] "workflows.template.data.BasicStoreWorkFlow"
            return [my [jsupermethod [self class] doStartTag]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagRedirect [my jget pageContext] $e
            return [::StoreWorkFlowTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {tags.workflow.processing.basic.BasicWorkFlowTag} ::BasicWorkFlowTag

namespace eval ::BasicWorkFlowTag {
}


