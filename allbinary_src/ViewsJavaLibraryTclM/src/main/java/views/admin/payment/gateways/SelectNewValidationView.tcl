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

if {[info object isa class ::SelectNewValidationView]} {
    oo::define ::SelectNewValidationView superclass ::HttpStoreComponentView
} else {
oo::class create ::SelectNewValidationView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::SelectNewValidationView {
    method initDefaults_SelectNewValidationView {} {
    }
    method initFields_SelectNewValidationView {} {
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
        return [[::SelectNewView new [my getTransformInfoInterface]] view]
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.admin.payment.gateways.SelectNewValidationView} ::SelectNewValidationView {::ValidationComponentInterface}

namespace eval ::SelectNewValidationView {
}


