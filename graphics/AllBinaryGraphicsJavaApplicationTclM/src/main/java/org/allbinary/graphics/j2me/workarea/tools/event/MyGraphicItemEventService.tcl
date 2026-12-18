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
# package org.allbinary.graphics.j2me.workarea.tools.event

if {[info object isa class ::MyGraphicItemEventService]} {
    oo::define ::MyGraphicItemEventService superclass ::JObject
} else {
oo::class create ::MyGraphicItemEventService {
    superclass ::JObject
}
}

oo::define ::MyGraphicItemEventService {
    method initDefaults_MyGraphicItemEventService {} {
    }
    method initFields_MyGraphicItemEventService {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
    
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService} ::MyGraphicItemEventService

namespace eval ::MyGraphicItemEventService {
    variable listenerListValue {}
    variable listenerListSet 0
    proc staticGet_listenerList {} {
        variable listenerListValue
        variable listenerListSet
        if {!$listenerListSet} {
            set listenerListSet 1
            set listenerListValue [::EventListenerList new]
        }
        return $listenerListValue
    }
    proc staticSet_listenerList {value} {
        variable listenerListValue
        variable listenerListSet
        set listenerListSet 1
        set listenerListValue $value
    }
    variable DELETEValue {}
    variable DELETESet 0
    proc staticGet_DELETE {} {
        variable DELETEValue
        variable DELETESet
        if {!$DELETESet} {
            set DELETESet 1
            set DELETEValue "delete"
        }
        return $DELETEValue
    }
    proc staticSet_DELETE {value} {
        variable DELETEValue
        variable DELETESet
        set DELETESet 1
        set DELETEValue $value
    }
    variable DESELECTValue {}
    variable DESELECTSet 0
    proc staticGet_DESELECT {} {
        variable DESELECTValue
        variable DESELECTSet
        if {!$DESELECTSet} {
            set DESELECTSet 1
            set DESELECTValue "deselect"
        }
        return $DESELECTValue
    }
    proc staticSet_DESELECT {value} {
        variable DESELECTValue
        variable DESELECTSet
        set DESELECTSet 1
        set DESELECTValue $value
    }
    variable SELECTValue {}
    variable SELECTSet 0
    proc staticGet_SELECT {} {
        variable SELECTValue
        variable SELECTSet
        if {!$SELECTSet} {
            set SELECTSet 1
            set SELECTValue "select"
        }
        return $SELECTValue
    }
    proc staticSet_SELECT {value} {
        variable SELECTValue
        variable SELECTSet
        set SELECTSet 1
        set SELECTValue $value
    }
    variable DUPLICATEValue {}
    variable DUPLICATESet 0
    proc staticGet_DUPLICATE {} {
        variable DUPLICATEValue
        variable DUPLICATESet
        if {!$DUPLICATESet} {
            set DUPLICATESet 1
            set DUPLICATEValue "duplicate"
        }
        return $DUPLICATEValue
    }
    proc staticSet_DUPLICATE {value} {
        variable DUPLICATEValue
        variable DUPLICATESet
        set DUPLICATESet 1
        set DUPLICATEValue $value
    }
    variable ROTATEValue {}
    variable ROTATESet 0
    proc staticGet_ROTATE {} {
        variable ROTATEValue
        variable ROTATESet
        if {!$ROTATESet} {
            set ROTATESet 1
            set ROTATEValue "rotate"
        }
        return $ROTATEValue
    }
    proc staticSet_ROTATE {value} {
        variable ROTATEValue
        variable ROTATESet
        set ROTATESet 1
        set ROTATEValue $value
    }
    proc addListener {listener} {
        [::MyGraphicItemEventService::staticGet_listenerList] add [jclassname $listener] $listener
    }
    proc removeListener {listener} {
        [::MyGraphicItemEventService::staticGet_listenerList] remove [jclassname $listener] $listener
    }
    proc fire {evt} {
        set listeners [[::MyGraphicItemEventService::staticGet_listenerList] getListenerList]
        for {set i 0} {[expr {$i < [$listeners length]}]} {set i [jint [expr {$i + 2}]]} {
            if {[expr {[$listeners get $i] eq [jclassname [$listeners get [jint [expr {$i + 1}]]]]}]} {
                if {[expr {[[$evt getCommand] compareTo [::MyGraphicItemEventService::staticGet_SELECT]] == 0}]} {
                    [$listeners get [jint [expr {$i + 1}]]] highlight $evt
                } elseif {[expr {[[$evt getCommand] compareTo [::MyGraphicItemEventService::staticGet_DESELECT]] == 0}]} {
                    [$listeners get [jint [expr {$i + 1}]]] deselect $evt
                } elseif {[expr {[[$evt getCommand] compareTo [::MyGraphicItemEventService::staticGet_DELETE]] == 0}]} {
                    [$listeners get [jint [expr {$i + 1}]]] delete $evt
                } elseif {[expr {[[$evt getCommand] compareTo [::MyGraphicItemEventService::staticGet_DUPLICATE]] == 0}]} {
                    [$listeners get [jint [expr {$i + 1}]]] duplicate $evt
                } elseif {[expr {[[$evt getCommand] compareTo [::MyGraphicItemEventService::staticGet_ROTATE]] == 0}]} {
                    [$listeners get [jint [expr {$i + 1}]]] rotate $evt
                }
            }
        }
    }
}


