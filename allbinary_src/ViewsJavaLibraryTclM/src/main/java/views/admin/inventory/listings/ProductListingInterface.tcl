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
# package views.admin.inventory.listings

if {[info object isa class ::ProductListingInterface]} {
    oo::define ::ProductListingInterface superclass ::JObject
} else {
oo::class create ::ProductListingInterface {
    superclass ::JObject
}
}

oo::define ::ProductListingInterface {
    method initDefaults_ProductListingInterface {} {
    }
    method initFields_ProductListingInterface {} {
        return
    }
    
    method generateAll {args} {
        if {[llength $args] == 0} {
        ::error [jexception AbstractMethodError generateAll]
            return
        }
        if {[llength $args] == 1} {
            lassign $args storeName
        ::error [jexception AbstractMethodError generateAll]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {views.admin.inventory.listings.ProductListingInterface} ::ProductListingInterface

namespace eval ::ProductListingInterface {
}


