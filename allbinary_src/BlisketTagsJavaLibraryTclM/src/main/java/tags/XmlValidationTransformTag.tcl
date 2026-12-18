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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TransformTag}

if {[info object isa class ::XmlValidationTransformTag]} {
    oo::define ::XmlValidationTransformTag superclass ::TransformTag
} else {
oo::class create ::XmlValidationTransformTag {
    superclass ::TransformTag
}
}

oo::define ::XmlValidationTransformTag {
    method initDefaults_XmlValidationTransformTag {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_XmlValidationTransformTag {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_XmlValidationTransformTag
        next
        my initFields_XmlValidationTransformTag
    }
    

    method isValid {} {
        try {
            set helperClass [jclassname [my getHelper]]
            set method [$helperClass getMethod [[my jget commonStrings] jget IS_VALID] {}]
            set result [$method invoke [my getHelper] {}]
            return [junbox $result booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            ::error $e
        }
    }
    

    method doStartTag {} {
        try {
            my setHelper
            if {[my isValid]} {
                my [jsupermethod [self class] doStartTag]
                return [my jget EVAL_BODY_INCLUDE]
            } else {
                my [jsupermethod [self class] doStartTag]
                return [my jget SKIP_BODY]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagLicensingRedirect [my jget pageContext] $e
            return [::TransformTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {tags.XmlValidationTransformTag} ::XmlValidationTransformTag

namespace eval ::XmlValidationTransformTag {
}


