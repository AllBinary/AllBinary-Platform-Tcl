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

if {[info object isa class ::InventoryItemViewParentTagHelper]} {
    oo::define ::InventoryItemViewParentTagHelper superclass ::JObject
} else {
oo::class create ::InventoryItemViewParentTagHelper {
    superclass ::JObject
}
}

oo::define ::InventoryItemViewParentTagHelper {
    method initDefaults_InventoryItemViewParentTagHelper {} {
    }
    method initFields_InventoryItemViewParentTagHelper {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method getInventoryItemView {inventoryTag} {
        if {[expr {$inventoryTag ne {}}]} {
            my checkForValidationViewHelper [$inventoryTag getHelper]
            set validationViewHelper [$inventoryTag getHelper]
            set viewObject [$validationViewHelper getViewObject]
            if {[expr {[$viewObject getTypeId] != [::InventoryItemView::staticGet_TYPE_ID]}]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Must have "
                $stringBuffer append "InventoryItemView and not: "
                $stringBuffer append [jclassname [$inventoryTag getHelper]]
                ::error [jexception Exception [jstr $stringBuffer]]
            }
            return $viewObject
        } else {
            ::error [jexception Exception "Must have parent tag."]
        }
    }
    

    method getDownloadableInventoryItemView {inventoryTag} {
        if {[expr {$inventoryTag ne {}}]} {
            my checkForValidationViewHelper [$inventoryTag getHelper]
            set validationViewHelper [$inventoryTag getHelper]
            set viewObject [$validationViewHelper getViewObject]
            if {[expr {[$viewObject getTypeId] != [::DownloadableInventoryItemView::staticGet_TYPE_ID]}]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Must have "
                $stringBuffer append "DownloadableInventoryItemView and not: "
                $stringBuffer append [jclassname [$inventoryTag getHelper]]
                ::error [jexception Exception [jstr $stringBuffer]]
            }
            return $viewObject
        } else {
            ::error [jexception Exception "Must have parent tag."]
        }
    }
    

    method getRequestMapInterface {inventoryTag} {
        if {[expr {$inventoryTag ne {}}]} {
            my checkForValidationViewHelper [$inventoryTag getHelper]
            set validationViewHelper [$inventoryTag getHelper]
            set viewObject [$validationViewHelper getViewObject]
            if {[expr {[expr {[$viewObject getTypeId] != [::InventoryItemView::staticGet_TYPE_ID]}] && [expr {[$viewObject getTypeId] != [::DownloadableInventoryItemView::staticGet_TYPE_ID]}]}]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Must have "
                $stringBuffer append "specific TYPE_ID and not: "
                $stringBuffer append [jclassname [$inventoryTag getHelper]]
                ::error [jexception Exception [jstr $stringBuffer]]
            }
            return $viewObject
        } else {
            ::error [jexception Exception "Must have parent tag."]
        }
    }
    

    method checkForValidationViewHelper {helperObject} {
        if {[expr {![jinstanceof $helperObject ::ValidationViewHelper]}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Must have "
            $stringBuffer append "ValidationViewHelper"
            $stringBuffer append "and not: "
            $stringBuffer append [jclassname $helperObject]
            ::error [jexception Exception [jstr $stringBuffer]]
        }
    }
}
jregisterclass {admin.taghelpers.InventoryItemViewParentTagHelper} ::InventoryItemViewParentTagHelper

namespace eval ::InventoryItemViewParentTagHelper {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::InventoryItemViewParentTagHelper new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::InventoryItemViewParentTagHelper::staticGet_instance]
    }
}


