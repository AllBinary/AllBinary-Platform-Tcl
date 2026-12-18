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
# package org.allbinary.logic.visual.dhtml.html.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HtmlTag}

if {[info object isa class ::HtmlInput]} {
    oo::define ::HtmlInput superclass ::HtmlTag
} else {
oo::class create ::HtmlInput {
    superclass ::HtmlTag
}
}

oo::define ::HtmlInput {
    method initDefaults_HtmlInput {} {
        my variable END STARTINPUT ENDINPUT TYPE NAME before type name after
        set END {}
        set STARTINPUT {}
        set ENDINPUT {}
        set TYPE {}
        set NAME {}
        set before {}
        set type {}
        set name {}
        set after {}
    }
    method initFields_HtmlInput {} {
        my jset END ">"
        my jset STARTINPUT "<INPUT "
        my jset ENDINPUT "</INPUT>"
        my jset TYPE "TYPE=\""
        my jset NAME "NAME=\""
        
        
        
        
        return
    }
    
    constructor {before type name after} {
        my initDefaults_HtmlInput
        next
        my initFields_HtmlInput
        my jset before $before
        my jset type $type
        my jset name $name
        my jset after $after
    }
    

    method toString {} {
        set stringUtil [::StringUtil::getInstance]
        set result [$stringUtil jget EMPTY_STRING]
        set attributeKeys [[[my jget otherAttributes] keySet] toArray]
        set attributeSize [$attributeKeys length]
        set result [my jget before]
        set result [string cat $result [jstr [my jget STARTINPUT]]]
        set result [string cat $result [jstr [my jget TYPE]]]
        set result [string cat $result [jstr [my jget type]]]
        set result [string cat $result [jstr "\" "]]
        set result [string cat $result [jstr [my jget NAME]]]
        set result [string cat $result [jstr [my jget name]]]
        set result [string cat $result [jstr "\" "]]
        for {set i 0} {[expr {$i < $attributeSize}]} {jpostincr i 1} {
            set key [$attributeKeys get $i]
            set value [[my jget otherAttributes] get $key]
            if {[expr {[expr {$value ne {}}] && [expr {[jcompareto $value [$stringUtil jget EMPTY_STRING]] != 0}]}]} {
                set result [string cat $result [jstr $key]]
                set result [string cat $result [jstr "=\""]]
                set result [string cat $result [jstr $value]]
                set result [string cat $result [jstr "\" "]]
            }
        }
        set result [string cat $result [jstr [my jget END]]]
        set result [string cat $result [jstr [my jget ENDINPUT]]]
        set result [string cat $result [jstr [my jget after]]]
        return $result
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.input.HtmlInput} ::HtmlInput

namespace eval ::HtmlInput {
}


