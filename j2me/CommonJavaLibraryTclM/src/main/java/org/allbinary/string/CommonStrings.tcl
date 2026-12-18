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
# package org.allbinary.string

if {[info object isa class ::CommonStrings]} {
    oo::define ::CommonStrings superclass ::JObject
} else {
oo::class create ::CommonStrings {
    superclass ::JObject
}
}

oo::define ::CommonStrings {
    method initDefaults_CommonStrings {} {
        my variable EMPTY CREATE_IMAGE PLEASE_WAIT PLEASE_WAIT_FOR_SERVER PERIODS LOADING CONSTRUCTOR START END EXCEPTION EXCEPTION_LABEL CLEANUP INIT CLOSE UP DOWN LEFT RIGHT DIRECTION_NAME CREATE REMOVE UPDATE DELETE delete LOAD SAVE ADD DROP INSERT VISIT START_METHOD_NAME END_METHOD_NAME GET PROCESS GET_INSTANCE GET_LIST RUN START_RUNNABLE RUNNING END_RUNNABLE DISABLE ENABLE SUCCESS FAILURE NOT_IMPLEMENTED UNKNOWN ON_EVENT IS_VALID TOSTRING ADD_LISTENER REMOVE_LISTENER SIZE
        set EMPTY {}
        set CREATE_IMAGE {}
        set PLEASE_WAIT {}
        set PLEASE_WAIT_FOR_SERVER {}
        set PERIODS {}
        set LOADING {}
        set CONSTRUCTOR {}
        set START {}
        set END {}
        set EXCEPTION {}
        set EXCEPTION_LABEL {}
        set CLEANUP {}
        set INIT {}
        set CLOSE {}
        set UP {}
        set DOWN {}
        set LEFT {}
        set RIGHT {}
        set DIRECTION_NAME {}
        set CREATE {}
        set REMOVE {}
        set UPDATE {}
        set DELETE {}
        set delete {}
        set LOAD {}
        set SAVE {}
        set ADD {}
        set DROP {}
        set INSERT {}
        set VISIT {}
        set START_METHOD_NAME {}
        set END_METHOD_NAME {}
        set GET {}
        set PROCESS {}
        set GET_INSTANCE {}
        set GET_LIST {}
        set RUN {}
        set START_RUNNABLE {}
        set RUNNING {}
        set END_RUNNABLE {}
        set DISABLE {}
        set ENABLE {}
        set SUCCESS {}
        set FAILURE {}
        set NOT_IMPLEMENTED {}
        set UNKNOWN {}
        set ON_EVENT {}
        set IS_VALID {}
        set TOSTRING {}
        set ADD_LISTENER {}
        set REMOVE_LISTENER {}
        set SIZE {}
    }
    method initFields_CommonStrings {} {
        my jset EMPTY "Empty"
        my jset CREATE_IMAGE "createImage"
        my jset PLEASE_WAIT "Please Wait"
        my jset PLEASE_WAIT_FOR_SERVER "Please Wait Getting Data From Server..."
        my jset PERIODS "..."
        my jset LOADING "Loading..."
        my jset CONSTRUCTOR "Constructor"
        my jset START "Start"
        my jset END "End"
        my jset EXCEPTION "Exception"
        my jset EXCEPTION_LABEL "Exception: "
        my jset CLEANUP "cleanup"
        my jset INIT "init"
        my jset CLOSE "close"
        my jset UP "up"
        my jset DOWN "down"
        my jset LEFT "left"
        my jset RIGHT "right"
        my jset DIRECTION_NAME [jarrayfrom [list [my jget DOWN] [my jget LEFT] [my jget RIGHT] [my jget UP]] {ClassOrInterfaceType}]
        my jset CREATE "Create"
        my jset REMOVE "Remove"
        my jset UPDATE "Update"
        my jset DELETE "Delete"
        my jset delete "delete"
        my jset LOAD "load"
        my jset SAVE "save"
        my jset ADD "Add"
        my jset DROP "Drop"
        my jset INSERT "Insert"
        my jset VISIT "visit"
        my jset START_METHOD_NAME [my jget START]
        my jset END_METHOD_NAME "end"
        my jset GET "get"
        my jset PROCESS "process"
        my jset GET_INSTANCE "getInstance"
        my jset GET_LIST "getList"
        my jset RUN "run"
        my jset START_RUNNABLE "Start Runnable"
        my jset RUNNING "Running"
        my jset END_RUNNABLE "End Runnable"
        my jset DISABLE "disable"
        my jset ENABLE "enable"
        my jset SUCCESS "Command Success"
        my jset FAILURE "Command Failed"
        my jset NOT_IMPLEMENTED "Not Implemented"
        my jset UNKNOWN "Unknown"
        my jset ON_EVENT "onEvent"
        my jset IS_VALID "isValid"
        my jset TOSTRING "toString"
        my jset ADD_LISTENER "addListener"
        my jset REMOVE_LISTENER "removeListener"
        my jset SIZE "size"
        return
    }

    constructor {} {
        my initDefaults_CommonStrings
        next
        my initFields_CommonStrings
    }
    
}
jregisterclass {org.allbinary.string.CommonStrings} ::CommonStrings

namespace eval ::CommonStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CommonStrings new]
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
        return [::CommonStrings::staticGet_instance]
    }
}


