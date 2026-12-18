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

if {[info object isa class ::PaymentTransactionHelperFactory]} {
    oo::define ::PaymentTransactionHelperFactory superclass ::TagHelperFactory
} else {
oo::class create ::PaymentTransactionHelperFactory {
    superclass ::TagHelperFactory
}
}

oo::define ::PaymentTransactionHelperFactory {
    method initDefaults_PaymentTransactionHelperFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_PaymentTransactionHelperFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_PaymentTransactionHelperFactory
        next
        my initFields_PaymentTransactionHelperFactory
    }
    

    method getInstance {hashMap pageContext} {
        try {
            return [::PaymentTransactionHelper new $hashMap $pageContext]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget GET_INSTANCE] $e
            }
            return {}
        }
    }
}
jregisterclass {admin.taghelpers.PaymentTransactionHelperFactory} ::PaymentTransactionHelperFactory

namespace eval ::PaymentTransactionHelperFactory {
}


