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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TransformInfo}

if {[info object isa class ::CustomTransformInfo]} {
    oo::define ::CustomTransformInfo superclass ::TransformInfo
} else {
oo::class create ::CustomTransformInfo {
    superclass ::TransformInfo
}
}

oo::define ::CustomTransformInfo {
    method initDefaults_CustomTransformInfo {} {
    }
    method initFields_CustomTransformInfo {} {
        return
    }
    
    constructor {outputTypeName inputOutputTypeName inputOutputTypeFile name objectFileName objectConfigFileName templateFileName dataFileName} {
        next
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.CustomTransformInfo} ::CustomTransformInfo {::TransformInfoInterface}

namespace eval ::CustomTransformInfo {
}


