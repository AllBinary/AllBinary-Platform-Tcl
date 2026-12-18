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
# package tags.generic.inventory
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StoreValidationTransformTag}

if {[info object isa class ::InventoryTag]} {
    oo::define ::InventoryTag superclass ::StoreValidationTransformTag
} else {
oo::class create ::InventoryTag {
    superclass ::StoreValidationTransformTag
}
}

oo::define ::InventoryTag {
    method initDefaults_InventoryTag {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_InventoryTag {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_InventoryTag
        next
        my initFields_InventoryTag
    }
    

    method search {} {
        my variable logUtil
        try {
            set anyType [[::InventoryHelperFactory new] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set method [$addressHelperClass getMethod "search" {}]
            set result [$method invoke $anyType {}]
            [[my jget pageContext] getOut] print $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method viewSummary {} {
        my variable logUtil
        try {
            set anyType [[::InventoryHelperFactory new] getInstance [my getPropertiesHashMap] [my jget pageContext]]
            set helperClass [jclassname $anyType]
            set method [$helperClass getMethod "viewSummary" {}]
            set result [$method invoke $anyType {}]
            [[my jget pageContext] getOut] print $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method doStartTag {} {
        try {
            if {[expr {[my getCommand] ne {}}]} {
                if {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_SEARCH]] == 0}]} {
                    my setName "Basic Search Inventory View"
                    my setObjectFile "views.generic.inventory.AutoSearchValidationInventoryView"
                    my search
                    return [::StoreValidationTransformTag::staticGet_EVAL_BODY_INCLUDE]
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_VIEWSUMMARY]] == 0}]} {
                    my setName "Basic Inventory View"
                    my setObjectFile "views.generic.inventory.AutoValidationInventoryView"
                    my viewSummary
                    return [::StoreValidationTransformTag::staticGet_EVAL_BODY_INCLUDE]
                } elseif {[expr {[[my getCommand] compareTo [::GLOBALS2::staticGet_VIEW]] == 0}]} {
                    my setName "Basic Inventory View"
                    my setObjectFile "views.generic.inventory.AutoValidationInventoryView"
                    return [my [jsupermethod [self class] doStartTag]]
                } else {
                    ::error [jexception Exception [string cat "No Such View Command: " [jstr [my getCommand]]]]
                }
            }
            ::error [jexception Exception "Command Null"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagLicensingRedirect [my jget pageContext] $e
            return [::StoreValidationTransformTag::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {tags.generic.inventory.InventoryTag} ::InventoryTag

namespace eval ::InventoryTag {
}


