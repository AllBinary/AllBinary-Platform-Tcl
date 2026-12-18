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

if {[info object isa class ::EditValidationView]} {
    oo::define ::EditValidationView superclass ::InventoryItemView
} else {
oo::class create ::EditValidationView {
    superclass ::InventoryItemView
}
}

oo::define ::EditValidationView {
    method initDefaults_EditValidationView {} {
        my variable id
        set id {}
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
    }
    

    method isValid {} {
        my variable id
        if {[expr {[expr {$id eq {}}] || [expr {![[::StringValidationUtil::getInstance] isNumber $id]}]}]} {
            return false
        }
        my jset itemInterface [[[::InventoryEntityFactory::getInstance] getInventoryEntityInstance] getItem $id]
        if {[expr {[my jget itemInterface] eq {}}]} {
            return false
        }
        set downloadable [string trim [[my jget itemInterface] getDownloads]]
        if {[expr {$downloadable != 0}]} {
            set downloadItemsEntity [[::DownloadItemsEntityFactory::getInstance] getDownloadItemsEntityInstance]
            my jset downloadableItemVector [$downloadItemsEntity getForItem [[my jget itemInterface] getId]]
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
        my variable id
        set stringBuffer [::StringMaker new]
        if {[expr {[expr {$id eq {}}] || [expr {![[::StringValidationUtil::getInstance] isNumber $id]}]}]} {
            $stringBuffer append "Id is not valid.<br />"
        }
        if {[expr {[[[::InventoryEntityFactory::getInstance] getInventoryEntityInstance] getItem $id] eq {}}]} {
            $stringBuffer append "Item does not exist.<br />"
        }
        return [jstr $stringBuffer]
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.admin.inventory.EditValidationView} ::EditValidationView {::ValidationComponentInterface}

namespace eval ::EditValidationView {
}


