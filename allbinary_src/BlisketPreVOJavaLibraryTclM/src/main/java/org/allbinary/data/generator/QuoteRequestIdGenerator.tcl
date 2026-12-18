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

if {[info object isa class ::QuoteRequestIdGenerator]} {
    oo::define ::QuoteRequestIdGenerator superclass ::UniqueIdGenerator
} else {
oo::class create ::QuoteRequestIdGenerator {
    superclass ::UniqueIdGenerator
}
}

oo::define ::QuoteRequestIdGenerator {
    method initDefaults_QuoteRequestIdGenerator {} {
        my variable IDFILE
        set IDFILE {}
    }
    method initFields_QuoteRequestIdGenerator {} {
        my jset IDFILE "quoterequestId"
        return
    }
    
    constructor {} {
        my initDefaults_QuoteRequestIdGenerator
        next
        my initFields_QuoteRequestIdGenerator
        set stringBuffer [::StringMaker new]
        $stringBuffer append [::URLGLOBALS::getMainPath]
        $stringBuffer append [[::PATH_GLOBALS::getInstance] jget INIT_PATH]
        $stringBuffer append [my jget IDFILE]
        $stringBuffer append [::UniqueIdGenerator::staticGet_EXT]
        my [jsupermethod [self class] setFile] [jstr $stringBuffer] [my jget IDFILE]
    }
}
jregisterclass {org.allbinary.data.generator.QuoteRequestIdGenerator} ::QuoteRequestIdGenerator

namespace eval ::QuoteRequestIdGenerator {
}


