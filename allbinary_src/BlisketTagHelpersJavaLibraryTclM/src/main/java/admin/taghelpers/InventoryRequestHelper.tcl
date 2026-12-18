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

if {[info object isa class ::InventoryRequestHelper]} {
    oo::define ::InventoryRequestHelper superclass ::ModifyTable
} else {
oo::class create ::InventoryRequestHelper {
    superclass ::ModifyTable
}
}

oo::define ::InventoryRequestHelper {
    method initDefaults_InventoryRequestHelper {} {
        my variable logUtil basicItemData itemInterface
        set logUtil {}
        set basicItemData {}
        set itemInterface {}
    }
    method initFields_InventoryRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        
        return
    }
    
    constructor {propertiesHashMap pageContext} {
        my initDefaults_InventoryRequestHelper
        next
        my initFields_InventoryRequestHelper
        set inventoryTag [$propertiesHashMap get [::AbTagData::staticGet_PARENT]]
        set itemView [[::InventoryItemViewParentTagHelper::getInstance] getInventoryItemView $inventoryTag]
        my jset itemInterface [$itemView getItemInterface]
    }
    
    method insert {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set dataMappingInterface [my getItemInterface]
            set values [$dataMappingInterface toVector]
            [[::InventoryEntityFactory::getInstance] getInventoryEntityInstance] insert $values
            set success "Successfully Added Product"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "insert()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to add item to Inventory"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "insert()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method delete {args} {
        if {[llength $args] == 0} {
        my variable logUtil basicItemData
        try {
            set dataMappingInterface [my getItemInterface]
            set id [$dataMappingInterface getKey]
            [[::InventoryEntityFactory::getInstance] getInventoryEntityInstance] deleteWhere [$basicItemData jget ID] $id
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Successfully Removed the item with "
            $stringBuffer append [$basicItemData jget ID]
            $stringBuffer append "="
            $stringBuffer append $id
            $stringBuffer append " from to the Inventory table"
            set success [jstr $stringBuffer]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] [[my jget tagStrings] jget DO_START_TAG]
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to remove item with from Inventory"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget tagStrings] jget DO_START_TAG] $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            my delete
            my insert
            set success "Item Successfully Updated"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "update()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed To Update Item"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "update()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    

    method getItemInterface {} {
        return [my jget itemInterface]
    }
}
jregisterclass {admin.taghelpers.InventoryRequestHelper} ::InventoryRequestHelper

namespace eval ::InventoryRequestHelper {
}


