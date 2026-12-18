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
# package tags
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HelperTag}

#and hidden field removal
if {[info object isa class ::StoreWorkFlowTag]} {
    oo::define ::StoreWorkFlowTag superclass ::HelperTag
} else {
oo::class create ::StoreWorkFlowTag {
    superclass ::HelperTag
}
}

oo::define ::StoreWorkFlowTag {
    method initDefaults_StoreWorkFlowTag {} {
        my variable logUtil viewName viewFile
        set logUtil {}
        set viewName {}
        set viewFile {}
    }
    method initFields_StoreWorkFlowTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {} {
        my initDefaults_StoreWorkFlowTag
        next [::StoreTagWorkFlowHelperFactory new]
        my initFields_StoreWorkFlowTag
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    

    method setName {value} {
        my variable viewName
        my jset viewName $value
        [my getPropertiesHashMap] put [[::TransformInfoData::getInstance] jget NAME] $viewName
    }
    

    method process {} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                $logUtil putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget PROCESS]
            }
            set helperClass [jclassname [my getHelper]]
            set method [$helperClass getMethod [[my jget commonStrings] jget PROCESS] {}]
            set result [$method invoke [my getHelper] {}]
            return [junbox $result intValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget PROCESS] $e
            }
            ::error $e
        }
    }
    

    method doStartTag {} {
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget tagStrings] jget DO_START_TAG]
            }
            my setHelper
            return [my process]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagLicensingRedirect [my jget pageContext] $e
            return [::HelperTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {tags.StoreWorkFlowTag} ::StoreWorkFlowTag

namespace eval ::StoreWorkFlowTag {
}


