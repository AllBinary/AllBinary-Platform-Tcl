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

if {[info object isa class ::QuoteRequestTag]} {
    oo::define ::QuoteRequestTag superclass ::TableTag
} else {
oo::class create ::QuoteRequestTag {
    superclass ::TableTag
}
}

oo::define ::QuoteRequestTag {
    method initDefaults_QuoteRequestTag {} {
        my variable logUtil storeName
        set logUtil {}
        set storeName {}
    }
    method initFields_QuoteRequestTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_QuoteRequestTag
        next
        my initFields_QuoteRequestTag
        my setTagHelperFactory [::QuoteHelperFactory new]
        my setTagRequestHelperFactory [::QuoteRequestHelperFactory new]
    }
    

    method setStoreName {storeName} {
        my jset storeName $storeName
    }
    

    method email {} {
        try {
            set anyType [[::QuoteHelperFactory new] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set helperClass [jclassname $anyType]
            set method [$helperClass getMethod "email" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method doStartTag {} {
        try {
            if {[expr {[my getCommand] ne {}}]} {
                [my getPropertiesHashMap] put [[::StoreFrontData::getInstance] jget NAME] [my jget storeName]
                if {[expr {[[my getCommand] compareTo "EMAIL"] == 0}]} {
                    my email
                    return [my jget EVAL_BODY_INCLUDE]
                } else {
                    return [my [jsupermethod [self class] doStartTag]]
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
jregisterclass {admin.tags.QuoteRequestTag} ::QuoteRequestTag

namespace eval ::QuoteRequestTag {
}


