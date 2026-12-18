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
# package org.allbinary.data.generator
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::UniqueIdGenerator}

if {[info object isa class ::PaymentGatewayIdGenerator]} {
    oo::define ::PaymentGatewayIdGenerator superclass ::UniqueIdGenerator
} else {
oo::class create ::PaymentGatewayIdGenerator {
    superclass ::UniqueIdGenerator
}
}

oo::define ::PaymentGatewayIdGenerator {
    method initDefaults_PaymentGatewayIdGenerator {} {
        my variable IDFILE
        set IDFILE {}
    }
    method initFields_PaymentGatewayIdGenerator {} {
        my jset IDFILE "paymentgatewayId"
        return
    }
    
    constructor {} {
        my initDefaults_PaymentGatewayIdGenerator
        next
        my initFields_PaymentGatewayIdGenerator
        set stringBuffer [::StringMaker new]
        $stringBuffer append [::URLGLOBALS::getMainPath]
        $stringBuffer append [[::PATH_GLOBALS::getInstance] jget INIT_PATH]
        $stringBuffer append [my jget IDFILE]
        $stringBuffer append [::UniqueIdGenerator::staticGet_EXT]
        my [jsupermethod [self class] setFile] [jstr $stringBuffer] [my jget IDFILE]
    }
}
jregisterclass {org.allbinary.data.generator.PaymentGatewayIdGenerator} ::PaymentGatewayIdGenerator

namespace eval ::PaymentGatewayIdGenerator {
}


