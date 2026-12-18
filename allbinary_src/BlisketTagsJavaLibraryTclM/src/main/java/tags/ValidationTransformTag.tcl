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

if {[info object isa class ::ValidationTransformTag]} {
    oo::define ::ValidationTransformTag superclass ::TransformTag
} else {
oo::class create ::ValidationTransformTag {
    superclass ::TransformTag
}
}

oo::define ::ValidationTransformTag {
    method initDefaults_ValidationTransformTag {} {
        my variable logUtil xslFile logic
        set logUtil {}
        set xslFile {}
        set logic false
    }
    method initFields_ValidationTransformTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {} {
        my initDefaults_ValidationTransformTag
        next [::ValidatedViewHelperFactory new]
        my initFields_ValidationTransformTag
        my jset logic true
    }
    

    method setXsl {value} {
        my variable xslFile
        my jset xslFile $value
        my setTemplateFile $xslFile
    }
    

    method setLogic {logic} {
        my jset logic $logic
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
    

    method validationInfo {} {
        try {
            set addressHelperClass [jclassname [my getHelper]]
            set method [$addressHelperClass getMethod "validationInfo" {}]
            set result [$method invoke [my getHelper] {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "validationInfo()" $e
            }
            ::error $e
        }
    }
    

    method doStartTag {} {
        my variable logUtil logic
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                set stringBuffer [::StringMaker new]
                set request [[my jget pageContext] getRequest]
                $stringBuffer append "ValidationViewTag Start For: "
                $stringBuffer append [my getName]
                $stringBuffer append "\nView FIle: "
                $stringBuffer append [my getObjectFile]
                $stringBuffer append "\nRequest URI: "
                $stringBuffer append [$request getRequestURI]
                $logUtil putF [jstr $stringBuffer] [self] [[my jget tagStrings] jget DO_START_TAG]
            }
            my setHelper
            if {[my isValid]} {
                my [jsupermethod [self class] doStartTag]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append "View File: "
                    $stringBuffer append [my getObjectFile]
                    $stringBuffer append "\nLogic includes body if true="
                    $stringBuffer appendboolean $logic
                    $logUtil putF [jstr $stringBuffer] [self] [[my jget tagStrings] jget DO_START_TAG]
                }
                if {$logic} {
                    return [::TransformTag::staticGet_EVAL_BODY_INCLUDE]
                } else {
                    return [::TransformTag::staticGet_SKIP_BODY]
                }
            } else {
                [[my jget pageContext] getOut] print [my validationInfo]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append "View File: "
                    $stringBuffer append [my getObjectFile]
                    $stringBuffer append "\nisValid()=false"
                    $stringBuffer append "\nLogic skips body if true="
                    $stringBuffer appendboolean $logic
                    $logUtil putF [jstr $stringBuffer] [self] [[my jget tagStrings] jget DO_START_TAG]
                }
                if {$logic} {
                    return [::TransformTag::staticGet_SKIP_BODY]
                } else {
                    return [::TransformTag::staticGet_EVAL_BODY_INCLUDE]
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagLicensingRedirect [my jget pageContext] $e
            return [::TransformTag::staticGet_SKIP_BODY]
        }
    }
    

    method doEndTag {} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
            [my jget logUtil] putF "Tag Ended" [self] "doEndTag"
        }
        my jset logic true
        return [my [jsupermethod [self class] doEndTag]]
    }
}
jregisterclass {tags.ValidationTransformTag} ::ValidationTransformTag

namespace eval ::ValidationTransformTag {
}


