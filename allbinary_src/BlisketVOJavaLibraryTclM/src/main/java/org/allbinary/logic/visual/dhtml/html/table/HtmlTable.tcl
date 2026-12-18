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

if {[info object isa class ::HtmlTable]} {
    oo::define ::HtmlTable superclass ::HtmlTag
} else {
oo::class create ::HtmlTable {
    superclass ::HtmlTag
}
}

oo::define ::HtmlTable {
    method initDefaults_HtmlTable {} {
        my variable END START ENDTAG CLASS DIRECTION ID LANG UNITS BORDER CELLPADDING CELLSPACING COLS FLOAT FRAME RULES STYLE BORDERCOLLAPSE numberOfColumns before border cellpadding cellspacing style name after htmlRowsVector
        set END {}
        set START {}
        set ENDTAG {}
        set CLASS {}
        set DIRECTION {}
        set ID {}
        set LANG {}
        set UNITS {}
        set BORDER {}
        set CELLPADDING {}
        set CELLSPACING {}
        set COLS {}
        set FLOAT {}
        set FRAME {}
        set RULES {}
        set STYLE {}
        set BORDERCOLLAPSE {}
        set numberOfColumns 0
        set before {}
        set border {}
        set cellpadding {}
        set cellspacing {}
        set style {}
        set name {}
        set after {}
        set htmlRowsVector {}
    }
    method initFields_HtmlTable {} {
        my jset END ">"
        my jset START "<table "
        my jset ENDTAG "</table>"
        my jset CLASS "class"
        my jset DIRECTION "dir"
        my jset ID "id"
        my jset LANG "lang"
        my jset UNITS "units"
        my jset BORDER "border"
        my jset CELLPADDING "cellpadding"
        my jset CELLSPACING "cellspacing"
        my jset COLS "cols"
        my jset FLOAT "float"
        my jset FRAME "frame"
        my jset RULES "rules"
        my jset STYLE "style"
        my jset BORDERCOLLAPSE "border-collapse: collapse"
        my jset numberOfColumns 0
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {before cellpadding cellspacing after} {
        my initDefaults_HtmlTable
        next
        my initFields_HtmlTable
        my jset before $before
        my jset cellpadding $cellpadding
        my jset cellspacing $cellspacing
        my jset after $after
        my jset htmlRowsVector [::BasicArrayListD new]
        my addAttribute [my jget BORDER] [[::CommonPhoneStrings::getInstance] jget ZERO]
        my addAttribute [my jget CELLPADDING] [my jget cellpadding]
        my addAttribute [my jget CELLSPACING] [my jget cellspacing]
        my addAttribute [my jget STYLE] [my jget BORDERCOLLAPSE]
    }
    

    method addRow {htmlRow} {
        my variable numberOfColumns
        if {[expr {$numberOfColumns < [$htmlRow getNumberOfColumns]}]} {
            my jset numberOfColumns [$htmlRow getNumberOfColumns]
        }
        [my jget htmlRowsVector] add $htmlRow
    }
    

    method toString {} {
        my variable htmlRowsVector
        set stringUtil [::StringUtil::getInstance]
        set result [$stringUtil jget EMPTY_STRING]
        set attributeKeys [[[my jget otherAttributes] keySet] toArray]
        set result [my jget before]
        set result [string cat $result [jstr [my jget START]]]
        set result [string cat $result [jstr " "]]
        for {set i 0} {[expr {$i < [$attributeKeys length]}]} {jpostincr i 1} {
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
        set size [$htmlRowsVector size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set result [string cat $result [jstr [jstr [$htmlRowsVector get $i]]]]
            set result [string cat $result [jstr " "]]
        }
        set result [string cat $result [jstr [my jget ENDTAG]]]
        set result [string cat $result [jstr [my jget after]]]
        return $result
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.table.HtmlTable} ::HtmlTable

namespace eval ::HtmlTable {
}


