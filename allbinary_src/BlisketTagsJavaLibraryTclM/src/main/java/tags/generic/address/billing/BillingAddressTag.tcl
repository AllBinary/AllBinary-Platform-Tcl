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
# package tags.generic.address.billing
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreValidationTransformTag}

if {[info object isa class ::BillingAddressTag]} {
    oo::define ::BillingAddressTag superclass ::StoreValidationTransformTag
} else {
oo::class create ::BillingAddressTag {
    superclass ::StoreValidationTransformTag
}
}

oo::define ::BillingAddressTag {
    method initDefaults_BillingAddressTag {} {
    }
    method initFields_BillingAddressTag {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method doStartTag {} {
        try {
            if {[expr {[my getCommand] ne {}}]} {
                if {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_VIEW]] == 0}]} {
                    my setName "Basic Billing Address View"
                    my setObjectFile "views.generic.address.billing.ValidationView"
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_EDIT]] == 0}]} {
                    my setName "Basic Billing Address View"
                    my setObjectFile "views.generic.address.billing.EditValidationView"
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_NEW]] == 0}]} {
                    my setName "Basic Billing Address View"
                    my setObjectFile "views.generic.address.billing.NewValidationView"
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget INSERT]] == 0}]} {
                    my setName "Basic Billing Address View"
                    my setObjectFile "views.generic.address.billing.AddValidationView"
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget DELETE]] == 0}]} {
                    my setName "Basic Billing Address View"
                    my setObjectFile "views.generic.address.billing.DeleteValidationView"
                } elseif {[expr {[[my getCommand] compareTo [::BillingAddressData::staticGet_SELECT]] == 0}]} {
                    my setName "Basic Billing Address View"
                    my setObjectFile "views.generic.address.billing.SelectValidationView"
                } elseif {[expr {[[my getCommand] compareTo [::BillingAddressData::staticGet_SETTOSHIPPINGADDRESS]] == 0}]} {
                    my setName "Basic Billing Address View"
                    my setObjectFile "views.generic.address.billing.SetValidationView"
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
jregisterclass {tags.generic.address.billing.BillingAddressTag} ::BillingAddressTag

namespace eval ::BillingAddressTag {
}


