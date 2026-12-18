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
# package tags.admin.payment.gateways
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreValidationTransformTag}

if {[info object isa class ::ViewExistingTag]} {
    oo::define ::ViewExistingTag superclass ::StoreValidationTransformTag
} else {
oo::class create ::ViewExistingTag {
    superclass ::StoreValidationTransformTag
}
}

oo::define ::ViewExistingTag {
    method initDefaults_ViewExistingTag {} {
    }
    method initFields_ViewExistingTag {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method doStartTag {} {
        try {
            if {[expr {[my getCommand] ne {}}]} {
                if {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_VIEW]] == 0}]} {
                    my setName "Validation User View"
                    my setObjectFile "views.admin.payment.gateways.SelectExistingValidationView"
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
jregisterclass {tags.admin.payment.gateways.ViewExistingTag} ::ViewExistingTag

namespace eval ::ViewExistingTag {
}


