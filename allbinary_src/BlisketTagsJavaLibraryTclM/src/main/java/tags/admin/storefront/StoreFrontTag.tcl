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
# package tags.admin.storefront
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreValidationTransformTag}

if {[info object isa class ::StoreFrontTag]} {
    oo::define ::StoreFrontTag superclass ::StoreValidationTransformTag
} else {
oo::class create ::StoreFrontTag {
    superclass ::StoreValidationTransformTag
}
}

oo::define ::StoreFrontTag {
    method initDefaults_StoreFrontTag {} {
    }
    method initFields_StoreFrontTag {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method doStartTag {} {
        try {
            if {[expr {[my getCommand] ne {}}]} {
                if {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget INSERT]] == 0}]} {
                    my setName "Add Validation StoreFront View"
                    my setObjectFile "views.admin.storefront.AddValidationStoreFrontView"
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_VIEW]] == 0}]} {
                    ::error [jexception Exception "View not implemented"]
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_EDIT]] == 0}]} {
                    my setName "Edit Validation StoreFront View"
                    my setObjectFile "views.admin.storefront.EditValidationStoreFrontView"
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget UPDATE]] == 0}]} {
                    my setName "Update Validation StoreFront View"
                    my setObjectFile "views.admin.storefront.UpdateValidationStoreFrontView"
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget DELETE]] == 0}]} {
                    my setName "Delete Validation StoreFront View"
                    my setObjectFile "views.admin.storefront.DeleteValidationStoreFrontView"
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_BACKUP]] == 0}]} {
                    ::error [jexception Exception "View not implemented"]
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_RESTORE]] == 0}]} {
                    ::error [jexception Exception "View not implemented"]
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget DROP]] == 0}]} {
                    ::error [jexception Exception "View not implemented"]
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget CREATE]] == 0}]} {
                    ::error [jexception Exception "View not implemented"]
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
jregisterclass {tags.admin.storefront.StoreFrontTag} ::StoreFrontTag

namespace eval ::StoreFrontTag {
}


