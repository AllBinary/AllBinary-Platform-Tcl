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
# package views.generic.order.history
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::OrderHistoryView}

if {[info object isa class ::ValidationView]} {
    oo::define ::ValidationView superclass ::OrderHistoryView
} else {
oo::class create ::ValidationView {
    superclass ::OrderHistoryView
}
}

oo::define ::ValidationView {
    method initDefaults_ValidationView {} {
    }
    method initFields_ValidationView {} {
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
        return [::MESSAGES::staticGet_CONTACTADMIN]
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.generic.order.history.ValidationView} ::ValidationView {::ValidationComponentInterface}

namespace eval ::ValidationView {
}


