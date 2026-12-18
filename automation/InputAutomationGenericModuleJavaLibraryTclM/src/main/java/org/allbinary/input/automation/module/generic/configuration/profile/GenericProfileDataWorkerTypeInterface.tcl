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
# package org.allbinary.input.automation.module.generic.configuration.profile

if {[info object isa class ::GenericProfileDataWorkerTypeInterface]} {
    oo::define ::GenericProfileDataWorkerTypeInterface superclass ::JObject
} else {
oo::class create ::GenericProfileDataWorkerTypeInterface {
    superclass ::JObject
}
}

oo::define ::GenericProfileDataWorkerTypeInterface {
    method initDefaults_GenericProfileDataWorkerTypeInterface {} {
    }
    method initFields_GenericProfileDataWorkerTypeInterface {} {
        return
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method setName {name} {
        ::error [jexception AbstractMethodError setName]
    }
    

    method toString {} {
        ::error [jexception AbstractMethodError toString]
    }
    

    method toXmlNode {document} {
        ::error [jexception AbstractMethodError toXmlNode]
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerTypeInterface} ::GenericProfileDataWorkerTypeInterface

namespace eval ::GenericProfileDataWorkerTypeInterface {
}


