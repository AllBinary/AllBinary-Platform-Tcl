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
# package org.allbinary.logic.visual.transform.template

if {[info object isa class ::TransformTemplateInterface]} {
    oo::define ::TransformTemplateInterface superclass ::JObject
} else {
oo::class create ::TransformTemplateInterface {
    superclass ::JObject
}
}

oo::define ::TransformTemplateInterface {
    method initDefaults_TransformTemplateInterface {} {
    }
    method initFields_TransformTemplateInterface {} {
        return
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.TransformTemplateInterface} ::TransformTemplateInterface

namespace eval ::TransformTemplateInterface {
}


