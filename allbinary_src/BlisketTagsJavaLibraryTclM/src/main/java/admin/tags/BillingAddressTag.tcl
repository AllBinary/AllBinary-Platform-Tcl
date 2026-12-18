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

if {[info object isa class ::BillingAddressTag]} {
    oo::define ::BillingAddressTag superclass ::TableTag
} else {
oo::class create ::BillingAddressTag {
    superclass ::TableTag
}
}

oo::define ::BillingAddressTag {
    method initDefaults_BillingAddressTag {} {
        my variable logUtil value
        set logUtil {}
        set value {}
    }
    method initFields_BillingAddressTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_BillingAddressTag
        next
        my initFields_BillingAddressTag
        my setTagHelperFactory [::BillingAddressHelperFactory new]
        my setTagRequestHelperFactory [::BillingAddressHelperFactory new]
    }
    

    method setValue {value} {
        my jset value $value
    }
    
    method set {args} {
        if {[llength $args] == 0} {
        try {
            set anyType [[::BillingAddressHelperFactory new] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set method [$addressHelperClass getMethod "set" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
            return
        }
        return [next {*}$args]
    }
    

    method setToShippingAddress {} {
        try {
            set anyType [[::BillingAddressHelperFactory new] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set method [$addressHelperClass getMethod "setToShippingAddress" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method doStartTag {} {
        try {
            if {[my isEnabled]} {
                if {[expr {[my getCommand] ne {}}]} {
                    if {[expr {[[my getCommand] compareTo [::BillingAddressData::staticGet_SELECT]] == 0}]} {
                        my set
                        return [my jget EVAL_BODY_INCLUDE]
                    } elseif {[expr {[[my getCommand] compareTo [::BillingAddressData::staticGet_SETTOSHIPPINGADDRESS]] == 0}]} {
                        my setToShippingAddress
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
jregisterclass {admin.tags.BillingAddressTag} ::BillingAddressTag

namespace eval ::BillingAddressTag {
}


