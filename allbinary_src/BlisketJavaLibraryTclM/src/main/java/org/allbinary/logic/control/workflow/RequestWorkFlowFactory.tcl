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
# package org.allbinary.logic.control.workflow

if {[info object isa class ::RequestWorkFlowFactory]} {
    oo::define ::RequestWorkFlowFactory superclass ::JObject
} else {
oo::class create ::RequestWorkFlowFactory {
    superclass ::JObject
}
}

oo::define ::RequestWorkFlowFactory {
    method initDefaults_RequestWorkFlowFactory {} {
    }
    method initFields_RequestWorkFlowFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.logic.control.workflow.RequestWorkFlowFactory} ::RequestWorkFlowFactory

namespace eval ::RequestWorkFlowFactory {
    proc getInstance {args} {
        if {[llength $args] == 4} {return [getInstance_overload0 {*}$args]}
        if {[llength $args] == 2} {return [getInstance_overload1 {*}$args]}
        if {[llength $args] ni {4 2}} {::error [jexception NoSuchMethodError "getInstance with [llength $args] arguments"]}
        ::error "No matching overload for getInstance"
    }
    proc getInstance_overload0 {request response servletConfig servletContext} {
        set httpRequest $request
        set requestCommand [$httpRequest getPathInfo]
        set index [jstringfind $requestCommand [[::AbPathData::getInstance] jget SEPARATOR] first]
        set storeName [jsubstring $requestCommand 0 $index]
        set requestName [jsubstring $requestCommand $index [string length $requestCommand]]
        return [[[::WorkFlowEntityFactory::getInstance] create2] get $requestName $storeName]
    }
    proc getInstance_overload1 {hashMap pageContext} {
        set workFlowName [[$pageContext getRequest] getParameter [[::WorkFlowData::getInstance] jget NAME]]
        set weblisketSession [::WeblisketSession new $hashMap $pageContext]
        set storeName [$weblisketSession getStoreName]
        return [[[::WorkFlowEntityFactory::getInstance] create2] get $workFlowName $storeName]
    }
}


