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
# package org.allbinary.logic.visual.dhtml.style.css

if {[info object isa class ::CssElementView]} {
    oo::define ::CssElementView superclass ::JObject
} else {
oo::class create ::CssElementView {
    superclass ::JObject
}
}

oo::define ::CssElementView {
    method initDefaults_CssElementView {} {
        my variable logUtil commonStrings TITLE DESCRIPTION value title description cssElementVector cssPropertyVector
        set logUtil {}
        set commonStrings {}
        set TITLE {}
        set DESCRIPTION {}
        set value {}
        set title {}
        set description {}
        set cssElementVector {}
        set cssPropertyVector {}
    }
    method initFields_CssElementView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset TITLE "title"
        my jset DESCRIPTION "description"
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_CssElementView
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_CssElementView_1 {*}$jctorArgs]
                next 
                my initFields_CssElementView
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_CssElementView_2 {*}$jctorArgs]
                next 
                my initFields_CssElementView
                break
            }
            ::error "No matching CssElementView constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_CssElementView_1 {} {
        my jset cssPropertyVector [::BasicArrayListD new]
        set stringUtil [::StringUtil::getInstance]
        my jset title [$stringUtil jget EMPTY_STRING]
        my jset description [$stringUtil jget EMPTY_STRING]
        my jset value [$stringUtil jget EMPTY_STRING]
    }
    
    method jctor_CssElementView_2 {node} {
        try {
            set valueNode [::DomSearchHelper::getNode [::DomData::staticGet_VALUE] [$node getChildNodes]]
            my jset value [::DomNodeHelper::getTextNodeValue $valueNode]
            set titleValueNode [::DomSearchHelper::getNodeNoThrow [my jget TITLE] [$node getChildNodes]]
            if {[expr {$titleValueNode ne {}}]} {
                my jset title [::DomNodeHelper::getTextNodeValue $titleValueNode]
            } else {
                set stringUtil [::StringUtil::getInstance]
                my jset title [$stringUtil jget EMPTY_STRING]
            }
            set descriptionValueNode [::DomSearchHelper::getNodeNoThrow [my jget DESCRIPTION] [$node getChildNodes]]
            if {[expr {$descriptionValueNode ne {}}]} {
                my jset description [::DomNodeHelper::getTextNodeValue $descriptionValueNode]
            } else {
                my jset description [[::StringUtil::getInstance] jget EMPTY_STRING]
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                [my jget logUtil] putF [jstr [[[[[[[::StringMaker new] append "Value: "] append [my jget value]] append "\nTitle: "] append [my jget title]] append "\nDescription: "] append [my jget description]]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            }
            set cssElementStyleNodeVector [::DomSearchHelper::getAllNodes [[::CssElementData::getInstance] jget NAME] [$node getChildNodes]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                [my jget logUtil] putF [string cat "Child Css Elements: " [jstr [$cssElementStyleNodeVector size]]] [self] "CssElementView()"
            }
            my jset cssElementVector [::CssElementsValidationFactory::getInstance $cssElementStyleNodeVector]
            set nodeList [$node getChildNodes]
            my jset cssPropertyVector [::CssPropertiesValidationFactory::getInstance $nodeList]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put [jstr [[[[[[[::StringMaker new] append "Value: "] append [my jget value]] append "\nTitle: "] append [my jget title]] append "\nDescription: "] append [my jget description]]] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
            }
            ::error [jexception Exception "CssElementView"]
        }
    }
    

    method getValue {} {
        return [my jget value]
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::DomData::staticGet_VALUE] [my jget value]
        $hashMap put [my jget TITLE] [my jget title]
        $hashMap put [my jget DESCRIPTION] [my jget description]
        return $hashMap
    }
    

    method toXmlNode {document} {
        my variable cssElementVector cssPropertyVector
        set hashMap [my toHashMap]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "CssView HashMap: " [jstr $hashMap]] [self] "toXmlNode"
        }
        set node [::ModDomHelper::createNodeWithValueNodes $document [[::CssElementData::getInstance] jget NAME] $hashMap]
        set size [$cssPropertyVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set cssPropertyDomNodeInterface [$cssPropertyVector get $index]
            $node appendChild [$cssPropertyDomNodeInterface toXmlNode $document]
        }
        set size2 [$cssElementVector size]
        for {set index 0} {[expr {$index < $size2}]} {jpostincr index 1} {
            set cssElementDomNodeInterface [$cssElementVector get $index]
            $node appendChild [$cssElementDomNodeInterface toXmlNode $document]
        }
        return $node
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.css.CssElementView} ::CssElementView {::DomNodeInterface}

namespace eval ::CssElementView {
}


