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
# package admin.tags
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CustomTagSupport}

if {[info object isa class ::CustomLoaderTag]} {
    oo::define ::CustomLoaderTag superclass ::CustomTagSupport
} else {
oo::class create ::CustomLoaderTag {
    superclass ::CustomTagSupport
}
}

oo::define ::CustomLoaderTag {
    method initDefaults_CustomLoaderTag {} {
        my variable logUtil command webappPath propertiesHashMap
        set logUtil {}
        set command {}
        set webappPath {}
        set propertiesHashMap {}
    }
    method initFields_CustomLoaderTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_CustomLoaderTag
        next
        my initFields_CustomLoaderTag
    }
    

    method setCommand {command} {
        my jset command $command
    }
    

    method setWebappPath {value} {
        my jset webappPath $value
    }
    

    method setCustomLoaderWebappPath {} {
        my variable webappPath
        try {
            set anyType [[::CustomLoaderHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set helperClass [jclassname $anyType]
            set methodParams [jarrayfrom [list [jclassname $webappPath]] {ClassOrInterfaceType}]
            set methodArgs [jarrayfrom [list $webappPath] {ClassOrInterfaceType}]
            set setMethod [$helperClass getMethod "setWebappPath" $methodParams]
            $setMethod invoke $anyType $methodArgs
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method doStartTag {} {
        my variable command
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget tagStrings] jget DO_START_TAG]
            }
            if {[expr {$command ne {}}]} {
                my jset propertiesHashMap [[::StdUtil::getInstance] createHashMap]
                if {[expr {[jcompareto $command [::GLOBALS2::staticGet_SET]] == 0}]} {
                    my setCustomLoaderWebappPath
                }
            }
            return [::CustomTagSupport::staticGet_SKIP_BODY]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagLicensingRedirect [my jget pageContext] $e
            return [::CustomTagSupport::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {admin.tags.CustomLoaderTag} ::CustomLoaderTag

namespace eval ::CustomLoaderTag {
}


