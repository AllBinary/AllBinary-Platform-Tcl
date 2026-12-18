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

if {[info object isa class ::OrderTag]} {
    oo::define ::OrderTag superclass ::CustomTagSupport
} else {
oo::class create ::OrderTag {
    superclass ::CustomTagSupport
}
}

oo::define ::OrderTag {
    method initDefaults_OrderTag {} {
        my variable logUtil command storeName propertiesHashMap
        set logUtil {}
        set command {}
        set storeName {}
        set propertiesHashMap {}
    }
    method initFields_OrderTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_OrderTag
        next
        my initFields_OrderTag
    }
    

    method setCommand {command} {
        my jset command $command
    }
    

    method setStoreName {value} {
        my jset storeName $value
    }
    

    method process {} {
        try {
            set anyType [[::OrderHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set helperClass [jclassname $anyType]
            set method [$helperClass getMethod [[my jget commonStrings] jget PROCESS] {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method setPaymentGateway {} {
        try {
            set anyType [[::OrderHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set method [$addressHelperClass getMethod "setPaymentGateway" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method doStartTag {} {
        my variable command propertiesHashMap
        try {
            if {[expr {$command ne {}}]} {
                my jset propertiesHashMap [[::StdUtil::getInstance] createHashMap]
                $propertiesHashMap put [[::StoreFrontData::getInstance] jget NAME] [my jget storeName]
                if {[expr {[jcompareto $command [::GLOBALS2::staticGet_PROCESS]] == 0}]} {
                    my process
                } elseif {[expr {[jcompareto $command [jstr [::PaymentGatewayData::staticGet_NAME]]] == 0}]} {
                    if {[expr {[my setPaymentGateway] eq true}]} {
                        return [::TagSupport::staticGet_EVAL_BODY_INCLUDE]
                    }
                }
            }
            return [::TagSupport::staticGet_SKIP_BODY]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagLicensingRedirect [my jget pageContext] $e
            return [::CustomTagSupport::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {admin.tags.OrderTag} ::OrderTag

namespace eval ::OrderTag {
}


