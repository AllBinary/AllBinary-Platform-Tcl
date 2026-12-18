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
# package org.allbinary.logic.visual.transform.info
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TransformInfoDomNode}

if {[info object isa class ::TransformInfoDomNodeView]} {
    oo::define ::TransformInfoDomNodeView superclass ::TransformInfoDomNode
} else {
oo::class create ::TransformInfoDomNodeView {
    superclass ::TransformInfoDomNode
}
}

oo::define ::TransformInfoDomNodeView {
    method initDefaults_TransformInfoDomNodeView {} {
    }
    method initFields_TransformInfoDomNodeView {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {TransformInfoInterface String}]} {
                lassign $jctorArgs transformInfoInterface mapping
                lappend jctorCalls [list jctor_TransformInfoDomNodeView_1 {*}$jctorArgs]
                next $transformInfoInterface $mapping
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {TransformInfoInterface}]} {
                lassign $jctorArgs transformInfoInterface
                lappend jctorCalls [list jctor_TransformInfoDomNodeView_2 {*}$jctorArgs]
                next $transformInfoInterface
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {String String}]} {
                lassign $jctorArgs name mappedName
                lappend jctorCalls [list jctor_TransformInfoDomNodeView_3 {*}$jctorArgs]
                next $name $mappedName
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {String}]} {
                lassign $jctorArgs name
                lappend jctorCalls [list jctor_TransformInfoDomNodeView_4 {*}$jctorArgs]
                next $name {}
                break
            }
            ::error "No matching TransformInfoDomNodeView constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TransformInfoDomNodeView_1 {transformInfoInterface mapping} {
        
    }
    
    method jctor_TransformInfoDomNodeView_2 {transformInfoInterface} {
        
    }
    
    method jctor_TransformInfoDomNodeView_3 {name mappedName} {
        
    }
    
    method jctor_TransformInfoDomNodeView_4 {name} {
        
    }
    

    method toXmlNode {document} {
        set transformInfoData [::TransformInfoData::getInstance]
        set subViewNode [$document createElement [$transformInfoData jget NAME]]
        set viewNameAttr [$document createAttribute [$transformInfoData jget NAME]]
        $viewNameAttr setValue [[my getTransformInfoInterface] getName]
        set componentNodeAttributes [$subViewNode getAttributes]
        $componentNodeAttributes setNamedItem $viewNameAttr
        if {[expr {[my getMappedName] ne {}}]} {
            set mappedNameAttr [$document createAttribute [$transformInfoData jget MAPPED]]
            $mappedNameAttr setValue [my getMappedName]
            $componentNodeAttributes setNamedItem $mappedNameAttr
        }
        return $subViewNode
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoDomNodeView} ::TransformInfoDomNodeView {::DomNodeInterface}

namespace eval ::TransformInfoDomNodeView {
}


