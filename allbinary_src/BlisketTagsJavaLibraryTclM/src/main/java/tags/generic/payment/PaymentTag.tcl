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
# package tags.generic.payment
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreValidationTransformTag}

if {[info object isa class ::PaymentTag]} {
    oo::define ::PaymentTag superclass ::StoreValidationTransformTag
} else {
oo::class create ::PaymentTag {
    superclass ::StoreValidationTransformTag
}
}

oo::define ::PaymentTag {
    method initDefaults_PaymentTag {} {
    }
    method initFields_PaymentTag {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method doStartTag {} {
        try {
            my setName "Basic Payment View"
            my setObjectFile "views.generic.payment.ValidationView"
            if {[expr {[my getCommand] ne {}}]} {
                if {[expr {[expr {[expr {[[my getCommand] compareTo [::PaymentData::staticGet_VIEW]] == 0}] || [expr {[[my getCommand] compareTo [::PaymentData::staticGet_CHANGE]] == 0}]}] || [expr {[[my getCommand] compareTo [::PaymentData::staticGet_ADDNEW]] == 0}]}]} {
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget INSERT]] == 0}]} {
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget DELETE]] == 0}]} {
                    return [my jget EVAL_BODY_INCLUDE]
                } elseif {[expr {[[my getCommand] compareTo [::PaymentData::staticGet_SELECT]] == 0}]} {
                    return [my jget EVAL_BODY_INCLUDE]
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
jregisterclass {tags.generic.payment.PaymentTag} ::PaymentTag

namespace eval ::PaymentTag {
}


