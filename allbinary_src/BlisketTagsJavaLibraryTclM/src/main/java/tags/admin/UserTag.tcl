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

if {[info object isa class ::UserTag]} {
    oo::define ::UserTag superclass ::StoreValidationTransformTag
} else {
oo::class create ::UserTag {
    superclass ::StoreValidationTransformTag
}
}

oo::define ::UserTag {
    method initDefaults_UserTag {} {
        my variable role
        set role {}
    }
    method initFields_UserTag {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_UserTag
        next
    }
    

    method setRole {value} {
        my variable role
        my jset role $value
        [my getPropertiesHashMap] put [::UserRoleData::staticGet_NAME] $role
    }
    

    method doStartTag {} {
        try {
            if {[expr {[my getCommand] ne {}}]} {
                if {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_NEW]] == 0}]} {
                    my setName "New User View"
                    my setObjectFile "views.admin.user.NewUserView"
                } elseif {[expr {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget INSERT]] == 0}] || [expr {[[my getCommand] compareTo [[::SqlStrings::getInstance] jget INSERT_INTO]] == 0}]}]} {
                    my setName "Add Validation User View"
                    my setObjectFile "views.admin.user.AddValidationUserView"
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_VIEW]] == 0}]} {
                    my setName "Validation User View"
                    my setObjectFile "views.admin.user.ViewValidationUserView"
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_EDIT]] == 0}]} {
                    my setName "Validation User View"
                    my setObjectFile "views.admin.user.EditValidationUserView"
                } elseif {[expr {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget UPDATE]] == 0}] || [expr {[[my getCommand] compareTo [[::SqlStrings::getInstance] jget UPDATE]] == 0}]}]} {
                    my setName "Update Validation User View"
                    my setObjectFile "views.admin.user.UpdateValidationUserView"
                } elseif {[expr {[[my getCommand] compareTo [[my jget commonStrings] jget DELETE]] == 0}]} {
                    my setName "Delete Validation User View"
                    my setObjectFile "views.admin.user.DeleteValidationUserView"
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
            ::AbResponseHandler::sendJspTagRedirect [my jget pageContext] $e
            return [::StoreValidationTransformTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {tags.admin.UserTag} ::UserTag

namespace eval ::UserTag {
}


