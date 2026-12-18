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

if {[info object isa class ::TransformInfoHttpInterface]} {
    oo::define ::TransformInfoHttpInterface superclass ::JObject
} else {
oo::class create ::TransformInfoHttpInterface {
    superclass ::JObject
}
}

oo::define ::TransformInfoHttpInterface {
    method initDefaults_TransformInfoHttpInterface {} {
    }
    method initFields_TransformInfoHttpInterface {} {
        return
    }
    

    method getWeblisketSession {} {
        ::error [jexception AbstractMethodError getWeblisketSession]
    }
    

    method getPageContext {} {
        ::error [jexception AbstractMethodError getPageContext]
    }
    

    method getPropertiesHashMap {} {
        ::error [jexception AbstractMethodError getPropertiesHashMap]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface} ::TransformInfoHttpInterface {::TransformInfoInterface}

namespace eval ::TransformInfoHttpInterface {
}


