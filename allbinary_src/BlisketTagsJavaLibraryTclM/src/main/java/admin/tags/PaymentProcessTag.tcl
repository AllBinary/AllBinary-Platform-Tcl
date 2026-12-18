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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreValidationTransformTag}

if {[info object isa class ::PaymentProcessTag]} {
    oo::define ::PaymentProcessTag superclass ::StoreValidationTransformTag
} else {
oo::class create ::PaymentProcessTag {
    superclass ::StoreValidationTransformTag
}
}

oo::define ::PaymentProcessTag {
    method initDefaults_PaymentProcessTag {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_PaymentProcessTag {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_PaymentProcessTag
        next
        my initFields_PaymentProcessTag
    }
    

    method process {} {
        my variable logUtil
        try {
            set anyType [[::PaymentProcessHelperFactory new] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set helperClass [jclassname $anyType]
            set method [$helperClass getMethod [[my jget commonStrings] jget PROCESS] {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget LICENSINGERROR]]} {
                $logUtil put "LicensingException" [self] [[my jget commonStrings] jget PROCESS] $e
            }
            ::error $e
        }
    }
    

    method doStartTag {} {
        try {
            if {[expr {[expr {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_AUTHORIZEORDEREVALBODYONERROR]] == 0}] || [expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_AUTHORIZEORDERANDEVALBODY]] == 0}]}] || [expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_AUTHORIZEFORMEVALBODYONERROR]] == 0}]}]} {
                [[my jget pageContext] getOut] print [string cat [jstr [my process]] "<br />"]
                if {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_AUTHORIZEORDEREVALBODYONERROR]] == 0}]} {
                    return [my jget SKIP_BODY]
                } else {
                    return [my jget EVAL_BODY_INCLUDE]
                }
            } else {
                ::error [jexception Exception "No Such Payment Processing Command"]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagRedirect [my jget pageContext] $e
            return [::StoreValidationTransformTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {admin.tags.PaymentProcessTag} ::PaymentProcessTag

namespace eval ::PaymentProcessTag {
}


