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
# package org.allbinary.osgi

if {[info object isa class ::OSGIServiceInterface]} {
    oo::define ::OSGIServiceInterface superclass ::JObject
} else {
oo::class create ::OSGIServiceInterface {
    superclass ::JObject
}
}

oo::define ::OSGIServiceInterface {
    method initDefaults_OSGIServiceInterface {} {
    }
    method initFields_OSGIServiceInterface {} {
        return
    }
}
jregisterclass {org.allbinary.osgi.OSGIServiceInterface} ::OSGIServiceInterface

namespace eval ::OSGIServiceInterface {
}


