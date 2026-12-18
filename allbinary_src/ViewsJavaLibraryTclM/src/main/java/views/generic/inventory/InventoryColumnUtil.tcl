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
# package views.generic.inventory

if {[info object isa class ::InventoryColumnUtil]} {
    oo::define ::InventoryColumnUtil superclass ::JObject
} else {
oo::class create ::InventoryColumnUtil {
    superclass ::JObject
}
}

oo::define ::InventoryColumnUtil {
    method initDefaults_InventoryColumnUtil {} {
        my variable logUtil basicItemData
        set logUtil {}
        set basicItemData {}
    }
    method initFields_InventoryColumnUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        return
    }

    constructor {} {
        my initDefaults_InventoryColumnUtil
        next
        my initFields_InventoryColumnUtil
    }
    
    

    method getColumnWhereLike {inventoryEntity category column} {
        [my jget logUtil] putF [string cat "Start Category: " $category] [self] "getKeywords"
        set keywords [::BasicArrayListD new]
        set vectorOfHashMaps [$inventoryEntity getAllRows]
        set size [$vectorOfHashMaps size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set hashMap [$vectorOfHashMaps get $index]
            set categoryName [$hashMap get [[my jget basicItemData] jget CATEGORY]]
            if {[expr {[expr {![[::StringValidationUtil::getInstance] isEmpty $categoryName]}] && [jstartswith $categoryName $category]}]} {
                $keywords add [$hashMap get $column]
            }
        }
        return $keywords
    }
}
jregisterclass {views.generic.inventory.InventoryColumnUtil} ::InventoryColumnUtil

namespace eval ::InventoryColumnUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::InventoryColumnUtil new]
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
        return [::InventoryColumnUtil::staticGet_instance]
    }
}


