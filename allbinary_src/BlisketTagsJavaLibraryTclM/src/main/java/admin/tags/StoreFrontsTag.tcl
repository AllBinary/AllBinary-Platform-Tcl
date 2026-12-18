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

if {[info object isa class ::StoreFrontsTag]} {
    oo::define ::StoreFrontsTag superclass ::TableTag
} else {
oo::class create ::StoreFrontsTag {
    superclass ::TableTag
}
}

oo::define ::StoreFrontsTag {
    method initDefaults_StoreFrontsTag {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_StoreFrontsTag {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_StoreFrontsTag
        next
        my initFields_StoreFrontsTag
        my setTagHelperFactory [::StoreFrontsHelperFactory new]
        my setTagRequestHelperFactory [::StoreFrontsRequestHelperFactory new]
    }
    

    method generateSelect {} {
        try {
            set anyType [[my getTagHelperFactoryInterface] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set method [[jclassname $anyType] getMethod "generateSelect" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method install {} {
        try {
            set anyType [[my getTagRequestHelperFactoryInterface] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set method [[jclassname $anyType] getMethod "install" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method sendStoreCreatedEmails {} {
        try {
            set anyType [[my getTagRequestHelperFactoryInterface] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set method [[jclassname $anyType] getMethod "sendStoreCreatedEmails" {}]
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
                    set storeFrontData [::StoreFrontData::getInstance]
                    if {[expr {[[my getCommand] compareTo [$storeFrontData jget SELECT]] == 0}]} {
                        [[my jget pageContext] getOut] print [my generateSelect]
                    } elseif {[expr {[[my getCommand] compareTo [$storeFrontData jget INSTALL]] == 0}]} {
                        [my getPropertiesHashMap] put "current" [my getCurrent]
                        [my getPropertiesHashMap] put "total" [my getTotal]
                        if {[expr {[junbox [my getCurrent] intValue] == [junbox [my getTotal] intValue]}]} {
                            return [::TagSupport::staticGet_EVAL_BODY_INCLUDE]
                        }
                        my install
                    } elseif {[expr {[[my getCommand] compareTo [$storeFrontData jget INSTALL_COMPLETE]] == 0}]} {
                        my sendStoreCreatedEmails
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
jregisterclass {admin.tags.StoreFrontsTag} ::StoreFrontsTag

namespace eval ::StoreFrontsTag {
}


