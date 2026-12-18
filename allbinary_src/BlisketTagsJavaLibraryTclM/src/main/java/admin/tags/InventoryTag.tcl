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

if {[info object isa class ::InventoryTag]} {
    oo::define ::InventoryTag superclass ::TableTag
} else {
oo::class create ::InventoryTag {
    superclass ::TableTag
}
}

oo::define ::InventoryTag {
    method initDefaults_InventoryTag {} {
        my variable storeName
        set storeName {}
    }
    method initFields_InventoryTag {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_InventoryTag
        next
        my setTagHelperFactory [::InventoryHelperFactory new]
        my setTagRequestHelperFactory [::InventoryRequestHelperFactory new]
    }
    

    method setStoreName {value} {
        my jset storeName $value
    }
    

    method doStartTag {} {
        try {
            if {[my isEnabled]} {
                if {[expr {[my getCommand] ne {}}]} {
                    if {[expr {[expr {[expr {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_BACKUP]] != 0}] && [expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_RESTORE]] != 0}]}] && [expr {[[my getCommand] compareTo [[my jget commonStrings] jget CREATE]] != 0}]}] && [expr {[[my getCommand] compareTo [[my jget commonStrings] jget DROP]] != 0}]}]} {
                        set parentTag [my getParent]
                        [::ParentInventoryTagHelper::getInstance] isValid [self] $parentTag
                        [my getPropertiesHashMap] put [::AbTagData::staticGet_PARENT] $parentTag
                        [my getPropertiesHashMap] put [[::StoreFrontData::getInstance] jget NAME] [my jget storeName]
                    }
                    return [my [jsupermethod [self class] doStartTag]]
                }
            }
            return [::TableTag::staticGet_SKIP_BODY]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagRedirect [my jget pageContext] $e
            return [::TableTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {admin.tags.InventoryTag} ::InventoryTag

namespace eval ::InventoryTag {
}


