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
# package org.allbinary.logic.visual.transform.info

if {[info object isa class ::TransformInfoFactoryInterface]} {
    oo::define ::TransformInfoFactoryInterface superclass ::JObject
} else {
oo::class create ::TransformInfoFactoryInterface {
    superclass ::JObject
}
}

oo::define ::TransformInfoFactoryInterface {
    method initDefaults_TransformInfoFactoryInterface {} {
    }
    method initFields_TransformInfoFactoryInterface {} {
        return
    }
    

    method getInstance {databaseHashMap propertiesHashMap pageContext} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoFactoryInterface} ::TransformInfoFactoryInterface

namespace eval ::TransformInfoFactoryInterface {
}


