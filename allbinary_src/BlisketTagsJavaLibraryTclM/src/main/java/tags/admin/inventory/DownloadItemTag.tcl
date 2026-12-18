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
# package tags.admin.inventory
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreValidationTransformTag}

if {[info object isa class ::DownloadItemTag]} {
    oo::define ::DownloadItemTag superclass ::StoreValidationTransformTag
} else {
oo::class create ::DownloadItemTag {
    superclass ::StoreValidationTransformTag
}
}

oo::define ::DownloadItemTag {
    method initDefaults_DownloadItemTag {} {
    }
    method initFields_DownloadItemTag {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method doStartTag {} {
        try {
            if {[expr {[my getCommand] ne {}}]} {
                if {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_VIEW]] == 0}]} {
                    ::error [jexception Exception [string cat "No Such View Command: " [jstr [my getCommand]]]]
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget INSERT]] == 0}]} {
                    my setName "Add Inventory Item Validation View"
                    my setObjectFile "views.admin.inventory.download.AddFileValidationView"
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget DELETE]] == 0}]} {
                    my setName "Delete Inventory Item Validation View"
                    my setObjectFile "views.admin.inventory.download.DeleteFileValidationView"
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_EDIT]] == 0}]} {
                    my setName "Edit Inventory Item Validation View"
                    my setObjectFile "views.admin.inventory.download.EditValidationView"
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_NEW]] == 0}]} {
                    my setName "New Inventory Item Validation View"
                    my setObjectFile "views.admin.inventory.download.NewValidationView"
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget UPDATE]] == 0}]} {
                    my setName "Update Inventory Item Validation View"
                    my setObjectFile "views.admin.inventory.download.UpdateFileValidationView"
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
jregisterclass {tags.admin.inventory.DownloadItemTag} ::DownloadItemTag

namespace eval ::DownloadItemTag {
}


