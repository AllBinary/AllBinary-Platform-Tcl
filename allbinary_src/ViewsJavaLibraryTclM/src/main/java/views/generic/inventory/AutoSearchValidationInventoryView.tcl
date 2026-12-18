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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InventorySearch}

if {[info object isa class ::AutoSearchValidationInventoryView]} {
    oo::define ::AutoSearchValidationInventoryView superclass ::InventorySearch
} else {
oo::class create ::AutoSearchValidationInventoryView {
    superclass ::InventorySearch
}
}

oo::define ::AutoSearchValidationInventoryView {
    method initDefaults_AutoSearchValidationInventoryView {} {
    }
    method initFields_AutoSearchValidationInventoryView {} {
        return
    }
    
    constructor {searchRequest} {
        next $searchRequest
    }
    

    method isValid {} {
        return true
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method validationInfo {} {
        return {}
    }
}
jregisterclass {views.generic.inventory.AutoSearchValidationInventoryView} ::AutoSearchValidationInventoryView

namespace eval ::AutoSearchValidationInventoryView {
}


