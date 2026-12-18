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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TransformInfoObjectConfigGenerator}

if {[info object isa class ::BasicGenerator]} {
    oo::define ::BasicGenerator superclass ::TransformInfoObjectConfigGenerator
} else {
oo::class create ::BasicGenerator {
    superclass ::TransformInfoObjectConfigGenerator
}
}

oo::define ::BasicGenerator {
    method initDefaults_BasicGenerator {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_BasicGenerator {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_BasicGenerator
        next
        my initFields_BasicGenerator
    }
    

    method process {input} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF "Processing" [self] [[my jget commonStrings] jget PROCESS]
        }
        return $input
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.objectConfig.generator.BasicGenerator} ::BasicGenerator

namespace eval ::BasicGenerator {
}


