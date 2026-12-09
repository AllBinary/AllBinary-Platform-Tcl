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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseResourceAnimationInterfaceFactoryInterfaceFactory}

if {[info object isa class ::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory]} {
    oo::define ::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory superclass ::BaseResourceAnimationInterfaceFactoryInterfaceFactory
} else {
oo::class create ::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory {
    superclass ::BaseResourceAnimationInterfaceFactoryInterfaceFactory
}
}

oo::define ::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory {
    method initDefaults_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory {} {
    }
    method initFields_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory {} {
        return
    }
    
    
    constructor {name} {
        my initDefaults_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
        next $name [[::StdUtil::getInstance] createHashtable] [[::StdUtil::getInstance] createHashtable] [[::StdUtil::getInstance] createHashtable]
        my initFields_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
    }
    
    method init {args} {
        if {[llength $args] == 1} {
            lassign $args level
        my initImageCache [::ImageCacheFactory::getInstance] $level
            return
        }
        return [next {*}$args]
    }
    

    method initImageCache {imageCache level} {
        if {[my isInitialized]} {
            return
        }
        my [jsupermethod [self class] init] $level
    }
    

    method isLoadingLevel {level} {
        set resourceLoadingLevelFactory [::ResourceLoadingLevelFactory::getInstance]
        if {[expr {$level == [[$resourceLoadingLevelFactory jget LOAD_TOUCH] getLevel]}]} {
            return true
        } else {
            return [my [jsupermethod [self class] isLoadingLevel] $level]
        }
    }
    
    method isFeature {args} {
        if {[llength $args] == 0} {
        if {[expr {![[::Features::getInstance] isDefault [[::OpenGLFeatureFactory::getInstance] jget OPENGL]]}]} {
            return true
        } else {
            return false
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory} ::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory

namespace eval ::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory {
    proc createFactory {} {
        return [::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory new "TouchButton Animations"]
    }
}


