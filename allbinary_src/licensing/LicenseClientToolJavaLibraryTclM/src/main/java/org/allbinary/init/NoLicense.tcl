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
# package org.allbinary.init

if {[info object isa class ::NoLicense]} {
    oo::define ::NoLicense superclass ::JObject
} else {
oo::class create ::NoLicense {
    superclass ::JObject
}
}

oo::define ::NoLicense {
    method initDefaults_NoLicense {} {
    }
    method initFields_NoLicense {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.init.NoLicense} ::NoLicense

namespace eval ::NoLicense {
    proc init {classLoader pathString} {
        ::Globals::init $classLoader $pathString
    }
}


