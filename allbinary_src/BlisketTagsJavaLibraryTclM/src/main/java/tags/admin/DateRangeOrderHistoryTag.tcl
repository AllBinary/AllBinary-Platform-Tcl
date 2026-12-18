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
# package tags.admin
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreValidationTransformTag}

if {[info object isa class ::DateRangeOrderHistoryTag]} {
    oo::define ::DateRangeOrderHistoryTag superclass ::StoreValidationTransformTag
} else {
oo::class create ::DateRangeOrderHistoryTag {
    superclass ::StoreValidationTransformTag
}
}

oo::define ::DateRangeOrderHistoryTag {
    method initDefaults_DateRangeOrderHistoryTag {} {
        my variable logUtil status
        set logUtil {}
        set status {}
    }
    method initFields_DateRangeOrderHistoryTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_DateRangeOrderHistoryTag
        next
        my initFields_DateRangeOrderHistoryTag
    }
    

    method setStatus {value} {
        my jset status $value
    }
    

    method doStartTag {} {
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                [my jget logUtil] putF "Tag Start" [self] [[my jget tagStrings] jget DO_START_TAG]
            }
            my setName "Range Order History View"
            my setObjectFile "views.admin.orderhistory.DateRangeOrderHistoryView"
            if {[expr {[my getCommand] ne {}}]} {
                if {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_VIEW]] == 0}]} {
                } else {
                    ::error [jexception Exception [string cat "No Such View Command: " [jstr [my getCommand]]]]
                }
                return [my [jsupermethod [self class] doStartTag]]
            }
            ::error [jexception Exception "Command Null"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagRedirect [my jget pageContext] $e
            return [::StoreValidationTransformTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {tags.admin.DateRangeOrderHistoryTag} ::DateRangeOrderHistoryTag

namespace eval ::DateRangeOrderHistoryTag {
}


