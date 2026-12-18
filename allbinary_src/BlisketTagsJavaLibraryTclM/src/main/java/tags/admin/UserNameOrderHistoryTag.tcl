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

if {[info object isa class ::UserNameOrderHistoryTag]} {
    oo::define ::UserNameOrderHistoryTag superclass ::StoreValidationTransformTag
} else {
oo::class create ::UserNameOrderHistoryTag {
    superclass ::StoreValidationTransformTag
}
}

oo::define ::UserNameOrderHistoryTag {
    method initDefaults_UserNameOrderHistoryTag {} {
        my variable status
        set status {}
    }
    method initFields_UserNameOrderHistoryTag {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_UserNameOrderHistoryTag
        next
    }
    

    method setStatus {value} {
        my jset status $value
    }
    

    method doStartTag {} {
        try {
            my setName "Range Order History View"
            my setObjectFile "views.admin.orderhistory.UserNameOrderHistoryView"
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
jregisterclass {tags.admin.UserNameOrderHistoryTag} ::UserNameOrderHistoryTag

namespace eval ::UserNameOrderHistoryTag {
}


