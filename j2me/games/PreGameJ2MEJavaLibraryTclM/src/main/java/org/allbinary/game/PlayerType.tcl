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
# package org.allbinary.game

if {[info object isa class ::PlayerType]} {
    oo::define ::PlayerType superclass ::JObject
} else {
oo::class create ::PlayerType {
    superclass ::JObject
}
}

oo::define ::PlayerType {
    method initDefaults_PlayerType {} {
        my variable id name
        set id 0
        set name {}
    }
    method initFields_PlayerType {} {
        
        my jset name [[::StringUtil::getInstance] jget EMPTY_STRING]
        return
    }
    
    constructor {name value} {
        my initDefaults_PlayerType
        next
        my initFields_PlayerType
        my jset name $name
        my jset id $value
    }
    

    method getId {} {
        return [my jget id]
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method toString {} {
        return [my getName]
    }
}
jregisterclass {org.allbinary.game.PlayerType} ::PlayerType

namespace eval ::PlayerType {
}


