# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.identification

if {[info object isa class ::GroupCommonFactory]} {
    oo::define ::GroupCommonFactory superclass ::JObject
} else {
oo::class create ::GroupCommonFactory {
    superclass ::JObject
}
}

oo::define ::GroupCommonFactory {
    method initDefaults_GroupCommonFactory {} {
        my variable ID GROUP_NAME_LABEL ID_LABEL ADDING_LABEL TO_LABEL
        set ID {}
        set GROUP_NAME_LABEL {}
        set ID_LABEL {}
        set ADDING_LABEL {}
        set TO_LABEL {}
    }
    method initFields_GroupCommonFactory {} {
        my jset ID [[::SmallIntegerSingletonFactory::getInstance] getAt 10]
        my jset GROUP_NAME_LABEL "Group Name: "
        my jset ID_LABEL " Id: "
        my jset ADDING_LABEL "Adding: "
        my jset TO_LABEL " to: "
        return
    }

    constructor {} {
        my initDefaults_GroupCommonFactory
        next
        my initFields_GroupCommonFactory
    }
    
}
jregisterclass {org.allbinary.game.identification.GroupCommonFactory} ::GroupCommonFactory

namespace eval ::GroupCommonFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [[::NullUtil::getInstance] jget NULL_OBJECT]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        if {[expr {[::GroupCommonFactory::staticGet_instance] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::GroupCommonFactory::staticSet_instance [::GroupCommonFactory new]
        }
        return [::GroupCommonFactory::staticGet_instance]
    }
}


