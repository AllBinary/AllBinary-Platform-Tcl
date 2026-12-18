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

if {[info object isa class ::HtmlCell]} {
    oo::define ::HtmlCell superclass ::HtmlTag
} else {
oo::class create ::HtmlCell {
    superclass ::HtmlTag
}
}

oo::define ::HtmlCell {
    method initDefaults_HtmlCell {} {
        my variable END START ENDTAG HEIGHT WIDTH height width before body after
        set END {}
        set START {}
        set ENDTAG {}
        set HEIGHT {}
        set WIDTH {}
        set height {}
        set width {}
        set before {}
        set body {}
        set after {}
    }
    method initFields_HtmlCell {} {
        my jset END ">"
        my jset START "<td "
        my jset ENDTAG "</td>"
        my jset HEIGHT "height"
        my jset WIDTH "width"
        
        
        
        
        
        return
    }
    
    constructor {before width height after} {
        my initDefaults_HtmlCell
        next
        my initFields_HtmlCell
        my jset before [jstringfrom $before]
        my jset after [jstringfrom $after]
        my jset height [jstringfrom $height]
        my jset width [jstringfrom $width]
        my addAttribute [my jget HEIGHT] [my jget height]
        my addAttribute [my jget WIDTH] [my jget width]
    }
    

    method addText {body} {
        my jset body $body
    }
    

    method toString {} {
        set stringUtil [::StringUtil::getInstance]
        set result [$stringUtil jget EMPTY_STRING]
        set attributeKeys [[[my jget otherAttributes] keySet] toArray]
        set attributeSize [$attributeKeys length]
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
        set result [string cat $result [jstr [my jget body]]]
        set result [string cat $result [jstr [my jget ENDTAG]]]
        set result [string cat $result [jstr [my jget after]]]
        return $result
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.table.HtmlCell} ::HtmlCell

namespace eval ::HtmlCell {
}


