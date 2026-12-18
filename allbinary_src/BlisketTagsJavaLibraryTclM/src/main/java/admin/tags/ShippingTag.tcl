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

if {[info object isa class ::ShippingTag]} {
    oo::define ::ShippingTag superclass ::CustomTagSupport
} else {
oo::class create ::ShippingTag {
    superclass ::CustomTagSupport
}
}

oo::define ::ShippingTag {
    method initDefaults_ShippingTag {} {
        my variable logUtil command storeName propertiesHashMap
        set logUtil {}
        set command {}
        set storeName {}
        set propertiesHashMap {}
    }
    method initFields_ShippingTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_ShippingTag
        next
        my initFields_ShippingTag
    }
    

    method setCommand {command} {
        my jset command $command
    }
    

    method setStoreName {value} {
        my jset storeName $value
    }
    

    method setShippingType {} {
        try {
            set anyType [[::ShippingHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set method [$addressHelperClass getMethod "setShippingType" {}]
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
                if {[expr {[jcompareto $command [::GLOBALS2::staticGet_SETSHIPPINGTYPE]] == 0}]} {
                    my setShippingType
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
jregisterclass {admin.tags.ShippingTag} ::ShippingTag

namespace eval ::ShippingTag {
}


