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
# package views.admin.payment.gateway
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::GatewayValidationView]} {
    oo::define ::GatewayValidationView superclass ::HttpStoreComponentView
} else {
oo::class create ::GatewayValidationView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::GatewayValidationView {
    method initDefaults_GatewayValidationView {} {
    }
    method initFields_GatewayValidationView {} {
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
        return [[::GatewayView new [my getTransformInfoInterface]] view]
    }
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.admin.payment.gateway.GatewayValidationView} ::GatewayValidationView {::ValidationComponentInterface}

namespace eval ::GatewayValidationView {
}


