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
# package org.allbinary.business.category.properties

if {[info object isa class ::CategoryPropertiesFactoryInterface]} {
    oo::define ::CategoryPropertiesFactoryInterface superclass ::JObject
} else {
oo::class create ::CategoryPropertiesFactoryInterface {
    superclass ::JObject
}
}

oo::define ::CategoryPropertiesFactoryInterface {
    method initDefaults_CategoryPropertiesFactoryInterface {} {
    }
    method initFields_CategoryPropertiesFactoryInterface {} {
        return
    }
    

    method getInstance {} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface} ::CategoryPropertiesFactoryInterface

namespace eval ::CategoryPropertiesFactoryInterface {
}


