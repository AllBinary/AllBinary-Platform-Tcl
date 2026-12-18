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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title

if {[info object isa class ::TitleView]} {
    oo::define ::TitleView superclass ::JObject
} else {
oo::class create ::TitleView {
    superclass ::JObject
}
}

oo::define ::TitleView {
    method initDefaults_TitleView {} {
        my variable logUtil commonStrings title
        set logUtil {}
        set commonStrings {}
        set title {}
    }
    method initFields_TitleView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_TitleView
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_TitleView_1 {*}$jctorArgs]
                next 
                my initFields_TitleView
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_TitleView_2 {*}$jctorArgs]
                next 
                my initFields_TitleView
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_TitleView_3 {*}$jctorArgs]
                next 
                my initFields_TitleView
                break
            }
            ::error "No matching TitleView constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TitleView_1 {} {
        my jset title [::TitleView::staticGet_NAME]
    }
    
    method jctor_TitleView_2 {node} {
        set titleTextNode [::DomSearchHelper::getNode [[::TitleData::getInstance] jget TEXT] [$node getChildNodes]]
        set valueNode [::DomSearchHelper::getNode [::DomData::staticGet_VALUE] [$titleTextNode getChildNodes]]
        my jset title [::DomNodeHelper::getTextNodeValue $valueNode]
        if {[[::StringValidationUtil::getInstance] isEmpty [my jget title]]} {
            my jset title [::TitleView::staticGet_NAME]
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "Title: " [jstr [my getTitle]]] [self] "Consructor()"
        }
    }
    
    method jctor_TitleView_3 {hashMap} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "HashMap: " [jstr $hashMap]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        my getFormData $hashMap
    }
    

    method getTitle {} {
        return [my jget title]
    }
    

    method getFormData {hashMap} {
        my variable title
        my jset title [$hashMap get [[::TitleData::getInstance] jget TEXT]]
        if {[[::StringValidationUtil::getInstance] isEmpty $title]} {
            my jset title [::TitleView::staticGet_NAME]
        }
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [[::TitleData::getInstance] jget TEXT] [my getTitle]
        return $hashMap
    }
    

    method toXmlNode {document} {
        set hashMap [my toHashMap]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "TitleView HashMap: " [jstr $hashMap]] [self] "toXmlNode()"
        }
        return [::ModDomHelper::createNameValueNodes $document [[::TitleData::getInstance] jget NAME] $hashMap]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleView} ::TitleView {::DomNodeInterface}

namespace eval ::TitleView {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "None"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
}


