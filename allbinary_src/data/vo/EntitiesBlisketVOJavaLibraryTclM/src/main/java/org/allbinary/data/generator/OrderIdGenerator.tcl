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

if {[info object isa class ::OrderIdGenerator]} {
    oo::define ::OrderIdGenerator superclass ::UniqueIdGenerator
} else {
oo::class create ::OrderIdGenerator {
    superclass ::UniqueIdGenerator
}
}

oo::define ::OrderIdGenerator {
    method initDefaults_OrderIdGenerator {} {
        my variable IDFILE
        set IDFILE {}
    }
    method initFields_OrderIdGenerator {} {
        my jset IDFILE "orderId"
        return
    }
    
    constructor {} {
        my initDefaults_OrderIdGenerator
        next
        my initFields_OrderIdGenerator
        set stringBuffer [::StringMaker new]
        $stringBuffer append [::URLGLOBALS::getMainPath]
        $stringBuffer append [[::PATH_GLOBALS::getInstance] jget INIT_PATH]
        $stringBuffer append [my jget IDFILE]
        $stringBuffer append [::UniqueIdGenerator::staticGet_EXT]
        my [jsupermethod [self class] setFile] [jstr $stringBuffer] [my jget IDFILE]
    }
}
jregisterclass {org.allbinary.data.generator.OrderIdGenerator} ::OrderIdGenerator

namespace eval ::OrderIdGenerator {
}


