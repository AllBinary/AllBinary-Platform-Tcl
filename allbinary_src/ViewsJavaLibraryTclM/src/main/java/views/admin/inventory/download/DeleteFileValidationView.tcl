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
# package views.admin.inventory.download
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DownloadableInventoryItemView}

if {[info object isa class ::DeleteFileValidationView]} {
    oo::define ::DeleteFileValidationView superclass ::DownloadableInventoryItemView
} else {
oo::class create ::DeleteFileValidationView {
    superclass ::DownloadableInventoryItemView
}
}

oo::define ::DeleteFileValidationView {
    method initDefaults_DeleteFileValidationView {} {
        my variable downloadItemId
        set downloadItemId {}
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
        my jset downloadItemId [$hashMap get [::DownloadItemData::staticGet_ID]]
    }
    

    method isValid {} {
        try {
            if {[expr {[expr {[my jget id] eq {}}] || [expr {![[::StringValidationUtil::getInstance] isNumber [my jget id]]}]}]} {
                return false
            }
            set inventoryEntity [[::InventoryEntityFactory::getInstance] getInventoryEntityInstance]
            my jset itemInterface [$inventoryEntity getItem [my jget id]]
            if {[expr {[my jget itemInterface] eq {}}]} {
                return false
            }
            set downloadItemsEntity [[::DownloadItemsEntityFactory::getInstance] getDownloadItemsEntityInstance]
            set vector [$downloadItemsEntity getForItem [my jget id] [my jget downloadItemId]]
            if {[expr {[$vector size] != 1}]} {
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
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {[expr {[my jget id] eq {}}] || [expr {![[::StringValidationUtil::getInstance] isNumber [my jget id]]}]}]} {
                $stringBuffer append "Id is not valid.<br />"
            }
            if {[expr {[[[::InventoryEntityFactory::getInstance] getInventoryEntityInstance] getItem [my jget id]] eq {}}]} {
                $stringBuffer append "Item does not exist.<br />"
            }
            set downloadItemsEntity [[::DownloadItemsEntityFactory::getInstance] getDownloadItemsEntityInstance]
            set vector [$downloadItemsEntity getForItem [my jget id] [my jget downloadItemId]]
            if {[expr {[$vector size] == 0}]} {
                $stringBuffer append "DownloadItem does not exist.<br />"
            }
            if {[expr {[$vector size] > 1}]} {
                $stringBuffer append "To Many DownloadItems exist.<br />"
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
jregisterclass {views.admin.inventory.download.DeleteFileValidationView} ::DeleteFileValidationView {::ValidationComponentInterface}

namespace eval ::DeleteFileValidationView {
}


