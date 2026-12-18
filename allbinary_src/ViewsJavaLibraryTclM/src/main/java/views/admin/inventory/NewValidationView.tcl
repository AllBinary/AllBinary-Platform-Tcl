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
# package views.admin.inventory
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InventoryItemView}

if {[info object isa class ::NewValidationView]} {
    oo::define ::NewValidationView superclass ::InventoryItemView
} else {
oo::class create ::NewValidationView {
    superclass ::InventoryItemView
}
}

oo::define ::NewValidationView {
    method initDefaults_NewValidationView {} {
    }
    method initFields_NewValidationView {} {
        return
    }
    
    constructor {transformInfoInterface} {
        next $transformInfoInterface [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset itemInterface [::BasicItem new]
    }
    

    method isValid {} {
        try {
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return false
        }
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method validationInfo {} {
        return "Error Creating New Item"
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.admin.inventory.NewValidationView} ::NewValidationView {::ValidationComponentInterface}

namespace eval ::NewValidationView {
}


