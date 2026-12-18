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
# package tags.generic.order.history
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreValidationTransformTag}

if {[info object isa class ::OrderHistoryTag]} {
    oo::define ::OrderHistoryTag superclass ::StoreValidationTransformTag
} else {
oo::class create ::OrderHistoryTag {
    superclass ::StoreValidationTransformTag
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
    }
    

    method setStatus {value} {
        my jset status $value
    }
    

    method setOrderStatus {} {
        try {
            set anyType [[::OrderHistoryHelperFactory new] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set helperClass [jclassname $anyType]
            set method [$helperClass getMethod "setOrderStatus" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method doStartTag {} {
        try {
            my setName "Basic Order History View"
            my setObjectFile "views.generic.order.history.ValidationView"
            if {[expr {[my getCommand] ne {}}]} {
                if {[expr {[[my getCommand] compareTo [::OrderHistoryData::staticGet_SETSTATUS]] == 0}]} {
                    [my getPropertiesHashMap] put [::OrderHistoryData::staticGet_STATUS] [my jget status]
                    [[my jget pageContext] getOut] print [my setOrderStatus]
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_VIEW]] == 0}]} {
                } else {
                    ::error [jexception Exception [string cat "No Such View Command: " [jstr [my getCommand]]]]
                }
                return [my [jsupermethod [self class] doStartTag]]
            }
            ::error [jexception Exception "Command Null"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagLicensingRedirect [my jget pageContext] $e
            return [::StoreValidationTransformTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {tags.generic.order.history.OrderHistoryTag} ::OrderHistoryTag

namespace eval ::OrderHistoryTag {
}


