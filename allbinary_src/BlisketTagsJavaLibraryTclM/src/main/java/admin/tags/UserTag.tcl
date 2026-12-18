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
# package admin.tags
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TableTag}

if {[info object isa class ::UserTag]} {
    oo::define ::UserTag superclass ::TableTag
} else {
oo::class create ::UserTag {
    superclass ::TableTag
}
}

oo::define ::UserTag {
    method initDefaults_UserTag {} {
        my variable role enable
        set role {}
        set enable {}
    }
    method initFields_UserTag {} {
        
        
        return
    }
    
    constructor {} {
        my initDefaults_UserTag
        next
        my setTagHelperFactory [::UserHelperFactory new]
        my setTagRequestHelperFactory [::UserHelperFactory new]
    }
    

    method setRole {value} {
        my variable role
        my jset role $value
        [my getPropertiesHashMap] put [::UserRoleData::staticGet_NAME] $role
    }
    

    method setEnable {value} {
        my variable enable
        my jset enable $value
        [my getPropertiesHashMap] put [[::EntryData::getInstance] jget ENABLE] $enable
    }
    

    method doStartTag {} {
        try {
            if {[my isEnabled]} {
                return [my [jsupermethod [self class] doStartTag]]
            }
            return [::TableTag::staticGet_SKIP_BODY]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagRedirect [my jget pageContext] $e
            return [::TableTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {admin.tags.UserTag} ::UserTag

namespace eval ::UserTag {
}


