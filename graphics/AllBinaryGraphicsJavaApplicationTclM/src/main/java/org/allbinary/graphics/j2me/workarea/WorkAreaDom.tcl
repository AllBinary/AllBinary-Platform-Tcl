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
# package org.allbinary.graphics.j2me.workarea

if {[info object isa class ::WorkAreaDom]} {
    oo::define ::WorkAreaDom superclass ::JObject
} else {
oo::class create ::WorkAreaDom {
    superclass ::JObject
}
}

oo::define ::WorkAreaDom {
    method initDefaults_WorkAreaDom {} {
        my variable name canvasNodeList
        set name {}
        set canvasNodeList {}
    }
    method initFields_WorkAreaDom {} {
        
        
        return
    }
    
    constructor {document} {
        my initDefaults_WorkAreaDom
        next
        set workAreaNodeList [$document getElementsByTagName [::WorkAreaDom::staticGet_WORKAREA]]
        if {[expr {$workAreaNodeList ne {}}]} {
            set numberOfworkAreas [$workAreaNodeList getLength]
            if {[expr {$numberOfworkAreas == 1}]} {
                set numberOfNodes [$workAreaNodeList getLength]
                set nameNode [[::DomHelper::getInstance] searchNodeList [::WorkAreaDom::staticGet_NAME] [[$workAreaNodeList item 0] getChildNodes]]
                set nameTextNode [$nameNode getFirstChild]
                my jset name [$nameTextNode getNodeValue]
            } else {
                ::error [jexception Exception [string cat "Wrong Number of WorkAreas: " [jstr $numberOfworkAreas]]]
            }
            my jset canvasNodeList [[::DomHelper::getInstance] getChildrenWithoutTextNodes [::WorkAreaDom::staticGet_FRAMES] [[$workAreaNodeList item 0] getChildNodes]]
        } else {
            ::error [jexception Exception "workArea Node Not Found"]
        }
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method getCanvasNodes {} {
        return [my jget canvasNodeList]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.WorkAreaDom} ::WorkAreaDom

namespace eval ::WorkAreaDom {
    variable WORKAREAValue {}
    variable WORKAREASet 0
    proc staticGet_WORKAREA {} {
        variable WORKAREAValue
        variable WORKAREASet
        if {!$WORKAREASet} {
            set WORKAREASet 1
            set WORKAREAValue "workArea"
        }
        return $WORKAREAValue
    }
    proc staticSet_WORKAREA {value} {
        variable WORKAREAValue
        variable WORKAREASet
        set WORKAREASet 1
        set WORKAREAValue $value
    }
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "name"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable FRAMESValue {}
    variable FRAMESSet 0
    proc staticGet_FRAMES {} {
        variable FRAMESValue
        variable FRAMESSet
        if {!$FRAMESSet} {
            set FRAMESSet 1
            set FRAMESValue "frames"
        }
        return $FRAMESValue
    }
    proc staticSet_FRAMES {value} {
        variable FRAMESValue
        variable FRAMESSet
        set FRAMESSet 1
        set FRAMESValue $value
    }
}


