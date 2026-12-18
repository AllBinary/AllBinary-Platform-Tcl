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
# package org.allbinary.logic.visual.transform.info.objectConfig

if {[info object isa class ::TransformInfoObjectConfigAndManipulatorFactoryInterface]} {
    oo::define ::TransformInfoObjectConfigAndManipulatorFactoryInterface superclass ::JObject
} else {
oo::class create ::TransformInfoObjectConfigAndManipulatorFactoryInterface {
    superclass ::JObject
}
}

oo::define ::TransformInfoObjectConfigAndManipulatorFactoryInterface {
    method initDefaults_TransformInfoObjectConfigAndManipulatorFactoryInterface {} {
    }
    method initFields_TransformInfoObjectConfigAndManipulatorFactoryInterface {} {
        return
    }
    
    method getInstance {args} {
        if {[llength $args] == 3 && [joverload $args {AbeClientInformationInterface TransformInfoInterface AbPath}]} {
            lassign $args abeClientInformation transformInfoInterface objectConfigFileAbPath
        ::error [jexception AbstractMethodError getInstance]
            return
        }
        if {[llength $args] == 2} {
            lassign $args abeClientInformation transformInfoInterface
        ::error [jexception AbstractMethodError getInstance]
            return
        }
        if {[llength $args] == 3 && [joverload $args {AbeClientInformationInterface TransformInfoInterface Document}]} {
            lassign $args abeClientInformation transformInfoInterface document
        ::error [jexception AbstractMethodError getInstance]
            return
        }
        return [next {*}$args]
    }
    
    
}
jregisterclass {org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactoryInterface} ::TransformInfoObjectConfigAndManipulatorFactoryInterface

namespace eval ::TransformInfoObjectConfigAndManipulatorFactoryInterface {
}


