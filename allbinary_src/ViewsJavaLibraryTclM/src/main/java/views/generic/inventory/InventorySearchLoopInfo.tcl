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

if {[info object isa class ::InventorySearchLoopInfo]} {
    oo::define ::InventorySearchLoopInfo superclass ::JObject
} else {
oo::class create ::InventorySearchLoopInfo {
    superclass ::JObject
}
}

oo::define ::InventorySearchLoopInfo {
    method initDefaults_InventorySearchLoopInfo {} {
        my variable lastPage currentPage numberOfResultsOnCurrentPage numberOfResults CURRENT NUM LAST
        set lastPage 0
        set currentPage 0
        set numberOfResultsOnCurrentPage 0
        set numberOfResults 0
        set CURRENT {}
        set NUM {}
        set LAST {}
    }
    method initFields_InventorySearchLoopInfo {} {
        my jset lastPage [expr {-1}]
        my jset currentPage [expr {-1}]
        my jset numberOfResultsOnCurrentPage 0
        my jset numberOfResults 0
        my jset CURRENT "current: "
        my jset NUM " num: "
        my jset LAST " last: "
        return
    }

    constructor {} {
        my initDefaults_InventorySearchLoopInfo
        next
        my initFields_InventorySearchLoopInfo
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my jget CURRENT]
        $stringBuffer appendint [my jget currentPage]
        $stringBuffer append [my jget NUM]
        $stringBuffer appendint [my jget numberOfResults]
        $stringBuffer append [my jget LAST]
        $stringBuffer appendint [my jget lastPage]
        return [jstr $stringBuffer]
    }
}
jregisterclass {views.generic.inventory.InventorySearchLoopInfo} ::InventorySearchLoopInfo

namespace eval ::InventorySearchLoopInfo {
}


