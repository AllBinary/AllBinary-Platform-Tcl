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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InventoryView}

if {[info object isa class ::AutoValidationInventoryView]} {
    oo::define ::AutoValidationInventoryView superclass ::InventoryView
} else {
oo::class create ::AutoValidationInventoryView {
    superclass ::InventoryView
}
}

oo::define ::AutoValidationInventoryView {
    method initDefaults_AutoValidationInventoryView {} {
    }
    method initFields_AutoValidationInventoryView {} {
        return
    }
    
    constructor {transformInfoInterface} {
        next $transformInfoInterface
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
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.generic.inventory.AutoValidationInventoryView} ::AutoValidationInventoryView {::ValidationComponentInterface}

namespace eval ::AutoValidationInventoryView {
}


