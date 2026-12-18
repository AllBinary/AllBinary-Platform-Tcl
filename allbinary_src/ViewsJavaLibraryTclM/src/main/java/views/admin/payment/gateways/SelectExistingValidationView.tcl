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
# package views.admin.payment.gateways
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::SelectExistingValidationView]} {
    oo::define ::SelectExistingValidationView superclass ::HttpStoreComponentView
} else {
oo::class create ::SelectExistingValidationView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::SelectExistingValidationView {
    method initDefaults_SelectExistingValidationView {} {
    }
    method initFields_SelectExistingValidationView {} {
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
        ::error [jexception Exception "validationInfo"]
    }
    

    method toXmlDoc {} {
        return {}
    }
    

    method toXmlNode {document} {
        return {}
    }
    

    method view {} {
        return [[::SelectExistingView new [my getTransformInfoInterface]] view]
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.admin.payment.gateways.SelectExistingValidationView} ::SelectExistingValidationView {::ValidationComponentInterface}

namespace eval ::SelectExistingValidationView {
}


