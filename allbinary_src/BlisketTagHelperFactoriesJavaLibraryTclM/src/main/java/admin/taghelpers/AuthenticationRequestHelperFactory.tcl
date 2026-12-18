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
# package admin.taghelpers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TagHelperFactory}

if {[info object isa class ::AuthenticationRequestHelperFactory]} {
    oo::define ::AuthenticationRequestHelperFactory superclass ::TagHelperFactory
} else {
oo::class create ::AuthenticationRequestHelperFactory {
    superclass ::TagHelperFactory
}
}

oo::define ::AuthenticationRequestHelperFactory {
    method initDefaults_AuthenticationRequestHelperFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_AuthenticationRequestHelperFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_AuthenticationRequestHelperFactory
        next
        my initFields_AuthenticationRequestHelperFactory
    }
    
    method getInstance {args} {
        if {[llength $args] == 2 && [joverload $args {HashMap PageContext}]} {
            lassign $args hashMap pageContext
        try {
            return [::AuthenticationRequestHelper new $hashMap $pageContext]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget GET_INSTANCE] $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 2 && [joverload $args {HashMap HttpServletRequest}]} {
            lassign $args hashMap httpServletRequest
        try {
            return [::AuthenticationRequestHelper new $hashMap $httpServletRequest]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget GET_INSTANCE] $e
            }
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {admin.taghelpers.AuthenticationRequestHelperFactory} ::AuthenticationRequestHelperFactory

namespace eval ::AuthenticationRequestHelperFactory {
}


