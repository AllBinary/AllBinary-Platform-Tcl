# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Visitor}

if {[info object isa class ::SelectRTSLayerVisitor]} {
    oo::define ::SelectRTSLayerVisitor superclass ::Visitor
} else {
oo::class create ::SelectRTSLayerVisitor {
    superclass ::Visitor
}
}

oo::define ::SelectRTSLayerVisitor {
    method initDefaults_SelectRTSLayerVisitor {} {
    }
    method initFields_SelectRTSLayerVisitor {} {
        return
    }
    
    constructor {} {
        my initDefaults_SelectRTSLayerVisitor
        next
        my initFields_SelectRTSLayerVisitor
    }
}
jregisterclass {org.allbinary.game.input.SelectRTSLayerVisitor} ::SelectRTSLayerVisitor

namespace eval ::SelectRTSLayerVisitor {
}


