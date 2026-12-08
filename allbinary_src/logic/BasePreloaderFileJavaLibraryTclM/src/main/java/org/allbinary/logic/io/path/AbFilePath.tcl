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
# package org.allbinary.logic.io.path
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbPath}

if {[info object isa class ::AbFilePath]} {
    oo::define ::AbFilePath superclass ::AbPath
} else {
oo::class create ::AbFilePath {
    superclass ::AbPath
}
}

oo::define ::AbFilePath {
    method initDefaults_AbFilePath {} {
    }
    method initFields_AbFilePath {} {
        return
    }
    
    constructor {aPath} {
        my initDefaults_AbFilePath
        next [[::StringUtil::getInstance] jget EMPTY_STRING] [[::StringUtil::getInstance] jget EMPTY_STRING]
        my initFields_AbFilePath
        set pathData [::AbPathData::getInstance]
        set abPathUtil [::PathUtil::getInstance]
        my jset schema [my getSchema $aPath]
        my setName [$pathData getNameFromPath $aPath]
        my setPath [$abPathUtil adjust [my getPathFromPath [jstr [$abPathUtil removeNameFromPath $aPath]]]]
    }
}
jregisterclass {org.allbinary.logic.io.path.AbFilePath} ::AbFilePath

namespace eval ::AbFilePath {
}


