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
# package org.allbinary.logic.visual.dhtml.html.select
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HtmlTag}

if {[info object isa class ::HtmlSelect]} {
    oo::define ::HtmlSelect superclass ::HtmlTag
} else {
oo::class create ::HtmlSelect {
    superclass ::HtmlTag
}
}

oo::define ::HtmlSelect {
    method initDefaults_HtmlSelect {} {
        my variable END STARTSELECT ENDSELECT SIZE NAME STARTOPTION SELETED ENDOPTION before name after size selected options multiple isMultipleSelect
        set END {}
        set STARTSELECT {}
        set ENDSELECT {}
        set SIZE {}
        set NAME {}
        set STARTOPTION {}
        set SELETED {}
        set ENDOPTION {}
        set before {}
        set name {}
        set after {}
        set size {}
        set selected {}
        set options {}
        set multiple {}
        set isMultipleSelect false
    }
    method initFields_HtmlSelect {} {
        my jset END ">"
        my jset STARTSELECT "<SELECT "
        my jset ENDSELECT "</SELECT>"
        my jset SIZE "SIZE=\""
        my jset NAME "NAME=\""
        my jset STARTOPTION "<OPTION"
        my jset SELETED "SELECTED"
        my jset ENDOPTION "</OPTION>"
        
        
        
        
        
        
        my jset multiple "multiple"
        my jset isMultipleSelect false
        return
    }
    
    constructor {before size name after} {
        my initDefaults_HtmlSelect
        next
        my initFields_HtmlSelect
        my jset before $before
        my jset size $size
        my jset name $name
        my jset after $after
        my jset options [::BasicArrayListD new]
    }
    

    method addOption {key} {
        [my jget options] add $key
    }
    

    method addOptions {fileName} {
        try {
            set lineReader [::LineReader new $fileName]
            while {[$lineReader hasNext]} {
                set option [$lineReader next]
                my addOption $option
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            my addOption "Error"
        }
    }
    

    method setSelected {selected} {
        my jset selected $selected
    }
    

    method isMultiple {} {
        return [my jget isMultipleSelect]
    }
    

    method setMultiple {value} {
        my jset isMultipleSelect $value
    }
    

    method getOptions {} {
        set stringUtil [::StringUtil::getInstance]
        set result [$stringUtil jget EMPTY_STRING]
        set optionsArray [[my jget options] toArray]
        set optionsSize [$optionsArray length]
        for {set i 0} {[expr {$i < $optionsSize}]} {jpostincr i 1} {
            set value [$optionsArray get $i]
            if {[expr {[expr {$value ne {}}] && [expr {[jcompareto $value [$stringUtil jget EMPTY_STRING]] != 0}]}]} {
                set result [string cat $result [jstr [my jget STARTOPTION]]]
                set result [string cat $result [jstr [my jget END]]]
                set result [string cat $result [jstr $value]]
                set result [string cat $result [jstr [my jget ENDOPTION]]]
            }
        }
        return $result
    }
    

    method toString {} {
        set stringUtil [::StringUtil::getInstance]
        set result [$stringUtil jget EMPTY_STRING]
        set attributeKeys [[[my jget otherAttributes] keySet] toArray]
        set attributeSize [$attributeKeys length]
        set result [my jget before]
        set result [string cat $result [jstr [my jget STARTSELECT]]]
        set result [string cat $result [jstr [my jget NAME]]]
        set result [string cat $result [jstr [my jget name]]]
        set result [string cat $result [jstr "\" "]]
        set result [string cat $result [jstr [my jget SIZE]]]
        set result [string cat $result [jstr [my jget size]]]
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
        if {[my isMultiple]} {
            set result [string cat $result [jstr [string cat [string cat " " [my jget multiple]] " "]]]
        }
        set result [string cat $result [jstr [my jget END]]]
        set result [string cat $result [jstr [my getOptions]]]
        set result [string cat $result [jstr [my jget ENDSELECT]]]
        set result [string cat $result [jstr [my jget after]]]
        return $result
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.select.HtmlSelect} ::HtmlSelect

namespace eval ::HtmlSelect {
}


