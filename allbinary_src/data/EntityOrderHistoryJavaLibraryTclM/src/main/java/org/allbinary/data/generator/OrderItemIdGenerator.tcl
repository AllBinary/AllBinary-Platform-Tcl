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

if {[info object isa class ::OrderItemIdGenerator]} {
    oo::define ::OrderItemIdGenerator superclass ::UniqueIdGenerator
} else {
oo::class create ::OrderItemIdGenerator {
    superclass ::UniqueIdGenerator
}
}

oo::define ::OrderItemIdGenerator {
    method initDefaults_OrderItemIdGenerator {} {
        my variable IDFILE
        set IDFILE {}
    }
    method initFields_OrderItemIdGenerator {} {
        my jset IDFILE "orderitemId.unq"
        return
    }
    
    constructor {} {
        my initDefaults_OrderItemIdGenerator
        next
        my initFields_OrderItemIdGenerator
        set stringBuffer [::StringMaker new]
        $stringBuffer append [::URLGLOBALS::getMainPath]
        $stringBuffer append [[::PATH_GLOBALS::getInstance] jget INIT_PATH]
        $stringBuffer append [my jget IDFILE]
        $stringBuffer append [::UniqueIdGenerator::staticGet_EXT]
        my [jsupermethod [self class] setFile] [jstr $stringBuffer] [my jget IDFILE]
    }
}
jregisterclass {org.allbinary.data.generator.OrderItemIdGenerator} ::OrderItemIdGenerator

namespace eval ::OrderItemIdGenerator {
}


