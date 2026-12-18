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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TagHelper}

if {[info object isa class ::PaymentProcessHelper]} {
    oo::define ::PaymentProcessHelper superclass ::TagHelper
} else {
oo::class create ::PaymentProcessHelper {
    superclass ::TagHelper
}
}

oo::define ::PaymentProcessHelper {
    method initDefaults_PaymentProcessHelper {} {
        my variable paymentProcessorComponent
        set paymentProcessorComponent {}
    }
    method initFields_PaymentProcessHelper {} {
        
        return
    }
    
    constructor {propertiesHashMap pageContext} {
        my initDefaults_PaymentProcessHelper
        next
        set transformInfoInterface [::TransformInfoHttpFactory::getInstance $propertiesHashMap $pageContext]
        my jset paymentProcessorComponent [::PaymentProcessorComponent new $transformInfoInterface]
    }
    

    method process {} {
        return [[my jget paymentProcessorComponent] view]
    }
}
jregisterclass {admin.taghelpers.PaymentProcessHelper} ::PaymentProcessHelper

namespace eval ::PaymentProcessHelper {
}


