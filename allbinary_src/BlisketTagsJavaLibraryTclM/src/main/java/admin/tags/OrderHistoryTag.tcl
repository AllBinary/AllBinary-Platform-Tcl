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

if {[info object isa class ::OrderHistoryTag]} {
    oo::define ::OrderHistoryTag superclass ::TableTag
} else {
oo::class create ::OrderHistoryTag {
    superclass ::TableTag
}
}

oo::define ::OrderHistoryTag {
    method initDefaults_OrderHistoryTag {} {
        my variable logUtil status
        set logUtil {}
        set status {}
    }
    method initFields_OrderHistoryTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_OrderHistoryTag
        next
        my initFields_OrderHistoryTag
        my setTagHelperFactory [::OrderHistoryHelperFactory new]
        my setTagRequestHelperFactory [::OrderHistoryRequestHelperFactory new]
    }
    

    method setStatus {value} {
        my jset status $value
    }
    

    method setOrderStatus {} {
        my variable status
        try {
            set request [[my jget pageContext] getRequest]
            set anyType [[::OrderHistoryRequestHelperFactory new] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            if {[expr {$status eq {}}]} {
                set helperClass [jclassname $anyType]
                set method [$helperClass getMethod "setOrderStatus" {}]
                set result [$method invoke $anyType {}]
                return $result
            } else {
                set helperClass [jclassname $anyType]
                set methodParams [jarrayfrom [list [jclassname $status]] {ClassOrInterfaceType}]
                set method [$helperClass getMethod "setOrderStatus" $methodParams]
                set methodArgs [jarrayfrom [list $status] {ClassOrInterfaceType}]
                set result [$method invoke $anyType $methodArgs]
                return $result
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method doStartTag {} {
        try {
            if {[my isEnabled]} {
                if {[expr {[my getCommand] ne {}}]} {
                    [my getPropertiesHashMap] put [::OrderHistoryData::staticGet_STATUS] [my jget status]
                    if {[expr {[[my getCommand] compareTo [::OrderHistoryData::staticGet_SETSTATUS]] == 0}]} {
                        my setOrderStatus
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
jregisterclass {admin.tags.OrderHistoryTag} ::OrderHistoryTag

namespace eval ::OrderHistoryTag {
}


