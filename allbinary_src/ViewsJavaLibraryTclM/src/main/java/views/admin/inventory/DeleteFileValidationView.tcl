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

if {[info object isa class ::DeleteFileValidationView]} {
    oo::define ::DeleteFileValidationView superclass ::InventoryItemView
} else {
oo::class create ::DeleteFileValidationView {
    superclass ::InventoryItemView
}
}

oo::define ::DeleteFileValidationView {
    method initDefaults_DeleteFileValidationView {} {
        my variable id
        set id {}
    }
    method initFields_DeleteFileValidationView {} {
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_DeleteFileValidationView
        next $transformInfoInterface [[::StringUtil::getInstance] jget EMPTY_STRING]
        my getFormData
    }
    

    method getFormData {} {
        set hashMap [[::RequestParams new [my jget request]] toHashMap]
        if {[expr {$hashMap eq {}}]} {
            ::error [jexception Exception "No Request Params Found"]
        }
        my jset id [$hashMap get [[my jget basicItemData] jget ID]]
    }
    

    method isValid {} {
        my variable id
        try {
            if {[expr {[expr {$id eq {}}] || [expr {![[::StringValidationUtil::getInstance] isNumber $id]}]}]} {
                return false
            }
            my jset itemInterface [[[::InventoryEntityFactory::getInstance] getInventoryEntityInstance] getItem $id]
            if {[expr {[my jget itemInterface] eq {}}]} {
                return false
            }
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
        my variable id
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {[expr {$id eq {}}] || [expr {![[::StringValidationUtil::getInstance] isNumber $id]}]}]} {
                $stringBuffer append "Id is not valid.<br />"
            }
            if {[expr {[[[::InventoryEntityFactory::getInstance] getInventoryEntityInstance] getItem $id] eq {}}]} {
                $stringBuffer append "Item does not exist.<br />"
            }
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return "Unkown Validation Error.<br />"
        }
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.admin.inventory.DeleteFileValidationView} ::DeleteFileValidationView {::ValidationComponentInterface}

namespace eval ::DeleteFileValidationView {
}


