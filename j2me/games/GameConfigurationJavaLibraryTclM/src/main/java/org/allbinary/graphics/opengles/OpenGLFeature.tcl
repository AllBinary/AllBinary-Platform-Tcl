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
# package org.allbinary.graphics.opengles
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Feature}

if {[info object isa class ::OpenGLFeature]} {
    oo::define ::OpenGLFeature superclass ::Feature
} else {
oo::class create ::OpenGLFeature {
    superclass ::Feature
}
}

oo::define ::OpenGLFeature {
    method initDefaults_OpenGLFeature {} {
    }
    method initFields_OpenGLFeature {} {
        return
    }
    
    constructor {name} {
        my initDefaults_OpenGLFeature
        next $name
        my initFields_OpenGLFeature
    }
}
jregisterclass {org.allbinary.graphics.opengles.OpenGLFeature} ::OpenGLFeature

namespace eval ::OpenGLFeature {
}


