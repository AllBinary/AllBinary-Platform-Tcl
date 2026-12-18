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
# package tags.generic.user
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreValidationTransformTag}

if {[info object isa class ::UsersTag]} {
    oo::define ::UsersTag superclass ::StoreValidationTransformTag
} else {
oo::class create ::UsersTag {
    superclass ::StoreValidationTransformTag
}
}

oo::define ::UsersTag {
    method initDefaults_UsersTag {} {
        my variable role
        set role {}
    }
    method initFields_UsersTag {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_UsersTag
        next
    }
    

    method setRole {value} {
        my jset role $value
    }
    

    method doStartTag {} {
        try {
            my setName "Generic Users View"
            my setObjectFile "views.generic.user.UsersValidationView"
            if {[expr {[my getCommand] ne {}}]} {
                [my getPropertiesHashMap] put [::UserRoleData::staticGet_NAME] [my jget role]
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
jregisterclass {tags.generic.user.UsersTag} ::UsersTag

namespace eval ::UsersTag {
}


