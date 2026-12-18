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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TableTag}

if {[info object isa class ::PaymentGatewayTag]} {
    oo::define ::PaymentGatewayTag superclass ::TableTag
} else {
oo::class create ::PaymentGatewayTag {
    superclass ::TableTag
}
}

oo::define ::PaymentGatewayTag {
    method initDefaults_PaymentGatewayTag {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_PaymentGatewayTag {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_PaymentGatewayTag
        next
        my initFields_PaymentGatewayTag
        my setTagHelperFactory [::PaymentGatewayHelperFactory new]
        my setTagRequestHelperFactory [::PaymentGatewayHelperFactory new]
    }
    

    method process {} {
        my variable logUtil
        try {
            set anyType [[::PaymentGatewayHelperFactory new] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set helperClass [jclassname $anyType]
            set method [$helperClass getMethod [[my jget commonStrings] jget PROCESS] {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put "LicensingException" [self] [[my jget commonStrings] jget PROCESS] $e
            ::error $e
        }
    }
    

    method doStartTag {} {
        try {
            if {[my isEnabled]} {
                if {[expr {[expr {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_AUTHORIZEORDEREVALBODYONERROR]] == 0}] || [expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_AUTHORIZEORDERANDEVALBODY]] == 0}]}] || [expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_AUTHORIZEFORMEVALBODYONERROR]] == 0}]}]} {
                    set output [my process]
                    if {1} {
                        [[my jget pageContext] getOut] print [string cat $output "<br />"]
                    }
                    if {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_AUTHORIZEORDEREVALBODYONERROR]] == 0}]} {
                        return [my jget SKIP_BODY]
                    } else {
                        return [my jget EVAL_BODY_INCLUDE]
                    }
                } else {
                    return [my [jsupermethod [self class] doStartTag]]
                }
            }
            return [::TableTag::staticGet_SKIP_BODY]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagRedirect [my jget pageContext] $e
            return [::TableTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {admin.tags.PaymentGatewayTag} ::PaymentGatewayTag

namespace eval ::PaymentGatewayTag {
}


