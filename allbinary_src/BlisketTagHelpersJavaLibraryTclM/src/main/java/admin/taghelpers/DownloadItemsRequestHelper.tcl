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
# package admin.taghelpers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ModifyTable}

if {[info object isa class ::DownloadItemsRequestHelper]} {
    oo::define ::DownloadItemsRequestHelper superclass ::ModifyTable
} else {
oo::class create ::DownloadItemsRequestHelper {
    superclass ::ModifyTable
}
}

oo::define ::DownloadItemsRequestHelper {
    method initDefaults_DownloadItemsRequestHelper {} {
        my variable logUtil downloadableItem
        set logUtil {}
        set downloadableItem {}
    }
    method initFields_DownloadItemsRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_DownloadItemsRequestHelper
        next
        my initFields_DownloadItemsRequestHelper
        set inventoryTag [$hashMap get [::AbTagData::staticGet_PARENT]]
        set inventoryItemViewParentTagHelper [::InventoryItemViewParentTagHelper::getInstance]
        set downloadableInventoryItemView [$inventoryItemViewParentTagHelper getDownloadableInventoryItemView $inventoryTag]
        my jset downloadableItem [$downloadableInventoryItemView getDownloadableItem]
    }
    
    method insert {args} {
        if {[llength $args] == 0} {
        my variable logUtil downloadableItem
        try {
            set vector [$downloadableItem toVector]
            [[::DownloadItemsEntityFactory::getInstance] getDownloadItemsEntityInstance] insert $vector
            set success [string cat [string cat "Successfully inserted " [$downloadableItem getId]] " into downloaditems table"]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "insert()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error [string cat [string cat "Failed to insert " [$downloadableItem getId]] " into downloaditems table"]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "inserts()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method delete {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            [[::DownloadItemsEntityFactory::getInstance] getDownloadItemsEntityInstance] delete [[my jget downloadableItem] getId]
            set success "Successfully deleted"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "delete()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to delete"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "delete()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        my variable logUtil downloadableItem
        try {
            set success "Update Successful"
            set values [$downloadableItem toHashMap]
            [[::DownloadItemsEntityFactory::getInstance] getDownloadItemsEntityInstance] update $values
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF [string cat [string cat [$downloadableItem getId] [[::CommonSeps::getInstance] jget SPACE]] $success] [self] "update()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error [string cat "Failed to update: " [$downloadableItem getId]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "update()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {admin.taghelpers.DownloadItemsRequestHelper} ::DownloadItemsRequestHelper

namespace eval ::DownloadItemsRequestHelper {
}


