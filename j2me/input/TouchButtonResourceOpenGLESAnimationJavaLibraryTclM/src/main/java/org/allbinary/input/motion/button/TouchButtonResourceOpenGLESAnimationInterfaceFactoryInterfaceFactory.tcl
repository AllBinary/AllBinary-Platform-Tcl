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
# package org.allbinary.input.motion.button
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory}

if {[info object isa class ::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory]} {
    oo::define ::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory superclass ::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
} else {
oo::class create ::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory {
    superclass ::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
}
}

oo::define ::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory {
    method initDefaults_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory {} {
    }
    method initFields_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory {} {
        return
    }
    
    constructor {} {
        my initDefaults_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory
        next "OpenGL TouchButton Animations"
        my initFields_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory
    }
    
    method init {args} {
        if {[llength $args] == 1} {
            lassign $args level
        my [jsupermethod [self class] initImageCache] [::OpenGLImageCacheFactory::getInstance] $level
            return
        }
        return [next {*}$args]
    }
    
    method isFeature {args} {
        if {[llength $args] == 0} {
        if {[[::Features::getInstance] isDefault [[::OpenGLFeatureFactory::getInstance] jget OPENGL]]} {
            return true
        } else {
            return false
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory} ::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory

namespace eval ::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory {
}


