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
# package org.allbinary.logic.visual.transform.info.objectConfig.generator

if {[info object isa class ::TransformInfoObjectConfigGeneratorInterface]} {
    oo::define ::TransformInfoObjectConfigGeneratorInterface superclass ::JObject
} else {
oo::class create ::TransformInfoObjectConfigGeneratorInterface {
    superclass ::JObject
}
}

oo::define ::TransformInfoObjectConfigGeneratorInterface {
    method initDefaults_TransformInfoObjectConfigGeneratorInterface {} {
    }
    method initFields_TransformInfoObjectConfigGeneratorInterface {} {
        return
    }
    

    method process {input} {
        ::error [jexception AbstractMethodError process]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorInterface} ::TransformInfoObjectConfigGeneratorInterface

namespace eval ::TransformInfoObjectConfigGeneratorInterface {
}


