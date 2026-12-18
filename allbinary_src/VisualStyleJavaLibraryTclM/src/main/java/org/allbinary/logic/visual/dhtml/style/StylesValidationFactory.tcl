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
# package org.allbinary.logic.visual.dhtml.style

if {[info object isa class ::StylesValidationFactory]} {
    oo::define ::StylesValidationFactory superclass ::JObject
} else {
oo::class create ::StylesValidationFactory {
    superclass ::JObject
}
}

oo::define ::StylesValidationFactory {
    method initDefaults_StylesValidationFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_StylesValidationFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_StylesValidationFactory
        next
        my initFields_StylesValidationFactory
    }
    

    method getInstance {document} {
        my variable logUtil
        set commonStrings [::CommonStrings::getInstance]
        set nodeList [$document getElementsByTagName [[::StylesData::getInstance] jget NAME]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF [string cat "Style Present: " [::XmlDocumentHelper::toString1 $document]] [self] [$commonStrings jget GET_INSTANCE]
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF [string cat "Styles Present: " [jstr [$nodeList getLength]]] [self] [$commonStrings jget GET_INSTANCE]
        }
        for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
            set stylesNode [$nodeList item $index]
            set styleNodeList [::DomSearchHelper::getAllNodes [[::StyleData::getInstance] jget NAME] [$stylesNode getChildNodes]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "Number Of Style Nodes Present: " [jstr [$styleNodeList size]]] [self] [$commonStrings jget GET_INSTANCE]
            }
            for {set styleNodesIndex 0} {[expr {$styleNodesIndex < [$styleNodeList size]}]} {jpostincr styleNodesIndex 1} {
                set styleNode [$styleNodeList get $styleNodesIndex]
                set cssElementStyleNodeList [::DomSearchHelper::getAllNodes [[::CssElementData::getInstance] jget NAME] [$styleNode getChildNodes]]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF [string cat "Number Of Element Nodes Present: " [jstr [$cssElementStyleNodeList size]]] [self] [$commonStrings jget GET_INSTANCE]
                }
                return [::CssElementsValidationFactory::getInstance $cssElementStyleNodeList]
            }
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF "No Style Present" [self] [$commonStrings jget GET_INSTANCE]
        }
        return [::BasicArrayListD new]
    }
    
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.StylesValidationFactory} ::StylesValidationFactory

namespace eval ::StylesValidationFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StylesValidationFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {args} {
        if {[llength $args] == 0} {return [getInstance_overload0 {*}$args]}
        if {[llength $args] == 1} {return [getInstance_overload1 {*}$args]}
        if {[llength $args] ni {0 1}} {::error [jexception NoSuchMethodError "getInstance with [llength $args] arguments"]}
        ::error "No matching overload for getInstance"
    }
    proc getInstance_overload0 {} {
        return [::StylesValidationFactory::staticGet_instance]
    }
    proc getInstance_overload1 {hashMap} {
        set stylesDocument [$hashMap get [::NameSpaceRequestParamData::staticGet_DOCUMENT]]
        return [[::StylesValidationFactory::getInstance] getInstance $stylesDocument]
    }
}


