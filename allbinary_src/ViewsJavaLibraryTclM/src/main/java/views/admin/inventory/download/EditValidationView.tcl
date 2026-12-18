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

if {[info object isa class ::EditValidationView]} {
    oo::define ::EditValidationView superclass ::DownloadableInventoryItemView
} else {
oo::class create ::EditValidationView {
    superclass ::DownloadableInventoryItemView
}
}

oo::define ::EditValidationView {
    method initDefaults_EditValidationView {} {
        my variable downloadItemId
        set downloadItemId {}
    }
    method initFields_EditValidationView {} {
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_EditValidationView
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
        if {[expr {[expr {[my jget id] eq {}}] || [expr {![[::StringValidationUtil::getInstance] isNumber [my jget id]]}]}]} {
            return false
        }
        my jset itemInterface [[[::InventoryEntityFactory::getInstance] getInventoryEntityInstance] getItem [my jget id]]
        if {[expr {[my jget itemInterface] eq {}}]} {
            return false
        }
        set downloadable [string trim [[my jget itemInterface] getDownloads]]
        if {[expr {$downloadable != 0}]} {
            set downloadItemsEntity [[::DownloadItemsEntityFactory::getInstance] getDownloadItemsEntityInstance]
            set vector [$downloadItemsEntity getForItem [my jget id] [my jget downloadItemId]]
            if {[expr {[$vector size] != 1}]} {
                return false
            }
            my jset downloadableItem [$vector get 0]
        } else {
            return false
        }
        return true
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method validationInfo {} {
        set stringBuffer [::StringMaker new]
        if {[expr {[expr {[my jget id] eq {}}] || [expr {![[::StringValidationUtil::getInstance] isNumber [my jget id]]}]}]} {
            $stringBuffer append "Id is not valid.<br />"
        }
        if {[expr {[[[::InventoryEntityFactory::getInstance] getInventoryEntityInstance] getItem [my jget id]] eq {}}]} {
            $stringBuffer append "Item does not exist.<br />"
        }
        set downloadable [string trim [[my jget itemInterface] getDownloads]]
        if {[expr {$downloadable != 0}]} {
            if {[expr {[my jget downloadableItem] eq {}}]} {
                $stringBuffer append "DownloadableItem does not exist for item.<br />"
            }
        } else {
            $stringBuffer append "Item should not have DownloadableItem.<br />"
        }
        return [jstr $stringBuffer]
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.admin.inventory.download.EditValidationView} ::EditValidationView {::ValidationComponentInterface}

namespace eval ::EditValidationView {
}


