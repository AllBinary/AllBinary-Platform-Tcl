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
# package tags.generic.address.shipping
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreValidationTransformTag}

if {[info object isa class ::TaxAddressTag]} {
    oo::define ::TaxAddressTag superclass ::StoreValidationTransformTag
} else {
oo::class create ::TaxAddressTag {
    superclass ::StoreValidationTransformTag
}
}

oo::define ::TaxAddressTag {
    method initDefaults_TaxAddressTag {} {
    }
    method initFields_TaxAddressTag {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method doStartTag {} {
        try {
            if {[expr {[my getCommand] ne {}}]} {
                if {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_VIEW]] == 0}]} {
                    my setName "Basic Shipping Address View"
                    my setObjectFile "views.generic.address.shipping.TaxValidationView"
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_NEW]] == 0}]} {
                    my setName "Basic Shipping Address View"
                    my setObjectFile "views.generic.address.shipping.NewValidationView"
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget INSERT]] == 0}]} {
                    my setName "Basic Shipping Address View"
                    my setObjectFile "views.generic.address.shipping.AddTaxValidationView"
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget UPDATE]] == 0}]} {
                    my setName "Basic Shipping Address View"
                    my setObjectFile "views.generic.address.shipping.UpdateTaxValidationView"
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
jregisterclass {tags.generic.address.shipping.TaxAddressTag} ::TaxAddressTag

namespace eval ::TaxAddressTag {
}


