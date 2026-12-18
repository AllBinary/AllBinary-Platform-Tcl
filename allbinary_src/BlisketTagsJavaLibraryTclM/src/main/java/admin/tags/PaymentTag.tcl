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

if {[info object isa class ::PaymentTag]} {
    oo::define ::PaymentTag superclass ::TableTag
} else {
oo::class create ::PaymentTag {
    superclass ::TableTag
}
}

oo::define ::PaymentTag {
    method initDefaults_PaymentTag {} {
        my variable logUtil storeName propertiesHashMap
        set logUtil {}
        set storeName {}
        set propertiesHashMap {}
    }
    method initFields_PaymentTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {} {
        my initDefaults_PaymentTag
        next
        my initFields_PaymentTag
        my setTagHelperFactory [::PaymentHelperFactory new]
        my setTagRequestHelperFactory [::PaymentHelperFactory new]
    }
    

    method setStoreName {value} {
        my jset storeName $value
    }
    

    method select {} {
        try {
            set anyType [[::PaymentHelperFactory new] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set method [$addressHelperClass getMethod "select" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method doStartTag {} {
        my variable propertiesHashMap
        try {
            if {[my isEnabled]} {
                my jset propertiesHashMap [[::StdUtil::getInstance] createHashMap]
                $propertiesHashMap put [[::StoreFrontData::getInstance] jget NAME] [my jget storeName]
                if {[expr {[my getCommand] ne {}}]} {
                    if {[expr {[[my getCommand] compareTo [::PaymentData::staticGet_SELECT]] == 0}]} {
                        set output [my select]
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGEXTRAOUTPUT]]} {
                            [[my jget pageContext] getOut] print [string cat $output "<br />"]
                        }
                        return [my jget EVAL_BODY_INCLUDE]
                    } else {
                        return [my [jsupermethod [self class] doStartTag]]
                    }
                }
            }
            return [::TableTag::staticGet_SKIP_BODY]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagLicensingRedirect [my jget pageContext] $e
            return [::TableTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {admin.tags.PaymentTag} ::PaymentTag

namespace eval ::PaymentTag {
}


