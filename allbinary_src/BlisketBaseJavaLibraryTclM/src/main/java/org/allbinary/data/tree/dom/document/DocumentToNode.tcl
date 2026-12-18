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
# package org.allbinary.data.tree.dom.document

if {[info object isa class ::DocumentToNode]} {
    oo::define ::DocumentToNode superclass ::JObject
} else {
oo::class create ::DocumentToNode {
    superclass ::JObject
}
}

oo::define ::DocumentToNode {
    method initDefaults_DocumentToNode {} {
    }
    method initFields_DocumentToNode {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
    
}
jregisterclass {org.allbinary.data.tree.dom.document.DocumentToNode} ::DocumentToNode

namespace eval ::DocumentToNode {
    variable XMLROOTValue {}
    variable XMLROOTSet 0
    proc staticGet_XMLROOT {} {
        variable XMLROOTValue
        variable XMLROOTSet
        if {!$XMLROOTSet} {
            set XMLROOTSet 1
            set XMLROOTValue "<?xml version=\"1.0\" encoding=\"UTF-8\"?>"
        }
        return $XMLROOTValue
    }
    proc staticSet_XMLROOT {value} {
        variable XMLROOTValue
        variable XMLROOTSet
        set XMLROOTSet 1
        set XMLROOTValue $value
    }
    variable XMLROOTSTARTValue {}
    variable XMLROOTSTARTSet 0
    proc staticGet_XMLROOTSTART {} {
        variable XMLROOTSTARTValue
        variable XMLROOTSTARTSet
        if {!$XMLROOTSTARTSet} {
            set XMLROOTSTARTSet 1
            set XMLROOTSTARTValue "<?xml"
        }
        return $XMLROOTSTARTValue
    }
    proc staticSet_XMLROOTSTART {value} {
        variable XMLROOTSTARTValue
        variable XMLROOTSTARTSet
        set XMLROOTSTARTSet 1
        set XMLROOTSTARTValue $value
    }
    variable XMLROOTENDValue {}
    variable XMLROOTENDSet 0
    proc staticGet_XMLROOTEND {} {
        variable XMLROOTENDValue
        variable XMLROOTENDSet
        if {!$XMLROOTENDSet} {
            set XMLROOTENDSet 1
            set XMLROOTENDValue "?>"
        }
        return $XMLROOTENDValue
    }
    proc staticSet_XMLROOTEND {value} {
        variable XMLROOTENDValue
        variable XMLROOTENDSet
        set XMLROOTENDSet 1
        set XMLROOTENDValue $value
    }
    variable XMLJSPROOTSTARTValue {}
    variable XMLJSPROOTSTARTSet 0
    proc staticGet_XMLJSPROOTSTART {} {
        variable XMLJSPROOTSTARTValue
        variable XMLJSPROOTSTARTSet
        if {!$XMLJSPROOTSTARTSet} {
            set XMLJSPROOTSTARTSet 1
            set XMLJSPROOTSTARTValue "<jsp:root"
        }
        return $XMLJSPROOTSTARTValue
    }
    proc staticSet_XMLJSPROOTSTART {value} {
        variable XMLJSPROOTSTARTValue
        variable XMLJSPROOTSTARTSet
        set XMLJSPROOTSTARTSet 1
        set XMLJSPROOTSTARTValue $value
    }
    variable XMLENDValue {}
    variable XMLENDSet 0
    proc staticGet_XMLEND {} {
        variable XMLENDValue
        variable XMLENDSet
        if {!$XMLENDSet} {
            set XMLENDSet 1
            set XMLENDValue ">"
        }
        return $XMLENDValue
    }
    proc staticSet_XMLEND {value} {
        variable XMLENDValue
        variable XMLENDSet
        set XMLENDSet 1
        set XMLENDValue $value
    }
    variable XMLJSPROOTENDSTARTValue {}
    variable XMLJSPROOTENDSTARTSet 0
    proc staticGet_XMLJSPROOTENDSTART {} {
        variable XMLJSPROOTENDSTARTValue
        variable XMLJSPROOTENDSTARTSet
        if {!$XMLJSPROOTENDSTARTSet} {
            set XMLJSPROOTENDSTARTSet 1
            set XMLJSPROOTENDSTARTValue "</jsp:root"
        }
        return $XMLJSPROOTENDSTARTValue
    }
    proc staticSet_XMLJSPROOTENDSTART {value} {
        variable XMLJSPROOTENDSTARTValue
        variable XMLJSPROOTENDSTARTSet
        set XMLJSPROOTENDSTARTSet 1
        set XMLJSPROOTENDSTARTValue $value
    }
    proc convertDocumentToNodeString {documentString} {
        set documentString [::DocumentToNode::remove $documentString [::DocumentToNode::staticGet_XMLJSPROOTSTART] [::DocumentToNode::staticGet_XMLEND]]
        set documentString [::DocumentToNode::remove $documentString [::DocumentToNode::staticGet_XMLJSPROOTENDSTART] [::DocumentToNode::staticGet_XMLEND]]
        set replaceXmlRoot [::Replace new [::DocumentToNode::staticGet_XMLROOT] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        return [$replaceXmlRoot all $documentString]
    }
    proc removeXmlDefinitionFromDocumentString {documentString} {
        return [::DocumentToNode::remove $documentString [::DocumentToNode::staticGet_XMLROOTSTART] [::DocumentToNode::staticGet_XMLROOTEND]]
    }
    proc remove {documentString start end} {
        set startIndex 0
        while {[expr {[set startIndex [jstringfind $documentString $start first]] != [expr {-1}]}]} {
            if {[expr {$startIndex >= 0}]} {
                set endIndex [jstringfind $documentString $end first $startIndex]
                if {[expr {$endIndex >= 0}]} {
                    set startString [jsubstring $documentString 0 $startIndex]
                    set resultString [jsubstring $documentString [jint [expr {$endIndex + 1}]]]
                    return [string cat $startString $resultString]
                }
            }
        }
        return $documentString
    }
}


