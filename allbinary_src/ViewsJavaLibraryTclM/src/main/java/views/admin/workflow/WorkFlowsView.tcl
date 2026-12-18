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
# package views.admin.workflow
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::WorkFlowsView]} {
    oo::define ::WorkFlowsView superclass ::HttpStoreComponentView
} else {
oo::class create ::WorkFlowsView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::WorkFlowsView {
    method initDefaults_WorkFlowsView {} {
        my variable logUtil workFlowsVector
        set logUtil {}
        set workFlowsVector {}
    }
    method initFields_WorkFlowsView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_WorkFlowsView
        next $transformInfoInterface
        my initFields_WorkFlowsView
        my jset workFlowsVector [[[::WorkFlowEntityFactory::getInstance] create2] get [[my getWeblisketSession] getStoreName]]
    }
    

    method addDomNodeInterfaces {} {
        my addDomNodeInterface [self]
    }
    

    method view {} {
        try {
            my addDomNodeInterfaces
            return [my [jsupermethod [self class] view]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
    

    method toXmlNode {document} {
        my variable workFlowsVector
        try {
            set node [$document createElement [[::WorkFlowData::getInstance] jget WORKFLOWS]]
            set size [$workFlowsVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set workFlowInterface [$workFlowsVector get $index]
            }
            return $node
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "toXmlNode()" $e
            }
            return {}
        }
    }
}
jregisterclass {views.admin.workflow.WorkFlowsView} ::WorkFlowsView {::DomNodeInterface}

namespace eval ::WorkFlowsView {
}


