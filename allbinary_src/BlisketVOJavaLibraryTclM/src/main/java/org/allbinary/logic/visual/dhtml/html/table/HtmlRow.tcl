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
# package org.allbinary.logic.visual.dhtml.html.table
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HtmlTag}

if {[info object isa class ::HtmlRow]} {
    oo::define ::HtmlRow superclass ::HtmlTag
} else {
oo::class create ::HtmlRow {
    superclass ::HtmlTag
}
}

oo::define ::HtmlRow {
    method initDefaults_HtmlRow {} {
        my variable END START ENDTAG numberOfColumns before after htmlCellsVector
        set END {}
        set START {}
        set ENDTAG {}
        set numberOfColumns 0
        set before {}
        set after {}
        set htmlCellsVector {}
    }
    method initFields_HtmlRow {} {
        my jset END ">"
        my jset START "<tr "
        my jset ENDTAG "</tr>"
        my jset numberOfColumns 0
        
        
        
        return
    }
    
    constructor {before after} {
        my initDefaults_HtmlRow
        next
        my initFields_HtmlRow
        my jset before [jstringfrom $before]
        my jset after [jstringfrom $after]
        my jset htmlCellsVector [::BasicArrayListD new]
    }
    

    method addCell {htmlCell} {
        [my jget htmlCellsVector] add $htmlCell
        my jpostinc numberOfColumns 1
    }
    

    method getNumberOfColumns {} {
        return [my jget numberOfColumns]
    }
    

    method toString {} {
        my variable htmlCellsVector
        set stringUtil [::StringUtil::getInstance]
        set result [$stringUtil jget EMPTY_STRING]
        set attributeKeys [[[my jget otherAttributes] keySet] toArray]
        set attributeSize [$attributeKeys length]
        set cellSize [$htmlCellsVector size]
        set result [my jget before]
        set result [string cat $result [jstr [my jget START]]]
        set result [string cat $result [jstr " "]]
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
        for {set i 0} {[expr {$i < $cellSize}]} {jpostincr i 1} {
            set result [string cat $result [jstr [jstr [$htmlCellsVector get $i]]]]
            set result [string cat $result [jstr " "]]
        }
        set result [string cat $result [jstr [my jget ENDTAG]]]
        set result [string cat $result [jstr [my jget after]]]
        return $result
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.table.HtmlRow} ::HtmlRow

namespace eval ::HtmlRow {
}


