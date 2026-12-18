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
# package org.allbinary.graphics.j2me.workarea.canvas.event

if {[info object isa class ::MyCanvasEventService]} {
    oo::define ::MyCanvasEventService superclass ::JObject
} else {
oo::class create ::MyCanvasEventService {
    superclass ::JObject
}
}

oo::define ::MyCanvasEventService {
    method initDefaults_MyCanvasEventService {} {
    }
    method initFields_MyCanvasEventService {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
    
}
jregisterclass {org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService} ::MyCanvasEventService

namespace eval ::MyCanvasEventService {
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
    variable EXPLODEValue {}
    variable EXPLODESet 0
    proc staticGet_EXPLODE {} {
        variable EXPLODEValue
        variable EXPLODESet
        if {!$EXPLODESet} {
            set EXPLODESet 1
            set EXPLODEValue "explode"
        }
        return $EXPLODEValue
    }
    proc staticSet_EXPLODE {value} {
        variable EXPLODEValue
        variable EXPLODESet
        set EXPLODESet 1
        set EXPLODEValue $value
    }
    variable AUTOEXPLODEValue {}
    variable AUTOEXPLODESet 0
    proc staticGet_AUTOEXPLODE {} {
        variable AUTOEXPLODEValue
        variable AUTOEXPLODESet
        if {!$AUTOEXPLODESet} {
            set AUTOEXPLODESet 1
            set AUTOEXPLODEValue "autoExplode"
        }
        return $AUTOEXPLODEValue
    }
    proc staticSet_AUTOEXPLODE {value} {
        variable AUTOEXPLODEValue
        variable AUTOEXPLODESet
        set AUTOEXPLODESet 1
        set AUTOEXPLODEValue $value
    }
    variable CENTERValue {}
    variable CENTERSet 0
    proc staticGet_CENTER {} {
        variable CENTERValue
        variable CENTERSet
        if {!$CENTERSet} {
            set CENTERSet 1
            set CENTERValue "center"
        }
        return $CENTERValue
    }
    proc staticSet_CENTER {value} {
        variable CENTERValue
        variable CENTERSet
        set CENTERSet 1
        set CENTERValue $value
    }
    proc addListener {listener} {
        [::MyCanvasEventService::staticGet_listenerList] add [jclassname $listener] $listener
    }
    proc removeListener {listener} {
        [::MyCanvasEventService::staticGet_listenerList] remove [jclassname $listener] $listener
    }
    proc fire {evt} {
        set listeners [[::MyCanvasEventService::staticGet_listenerList] getListenerList]
        for {set i 0} {[expr {$i < [$listeners length]}]} {set i [jint [expr {$i + 2}]]} {
            if {[expr {[$listeners get $i] eq [jclassname [$listeners get [jint [expr {$i + 1}]]]]}]} {
                if {[expr {[[$evt getCommand] compareTo [::MyCanvasEventService::staticGet_DELETE]] == 0}]} {
                    [$listeners get [jint [expr {$i + 1}]]] delete $evt
                } elseif {[expr {[[$evt getCommand] compareTo [::MyCanvasEventService::staticGet_DUPLICATE]] == 0}]} {
                    [$listeners get [jint [expr {$i + 1}]]] duplicate $evt
                } elseif {[expr {[[$evt getCommand] compareTo [::MyCanvasEventService::staticGet_SELECT]] == 0}]} {
                    [$listeners get [jint [expr {$i + 1}]]] select $evt
                } elseif {[expr {[[$evt getCommand] compareTo [::MyCanvasEventService::staticGet_ROTATE]] == 0}]} {
                    [$listeners get [jint [expr {$i + 1}]]] rotate $evt
                } elseif {[expr {[[$evt getCommand] compareTo [::MyCanvasEventService::staticGet_EXPLODE]] == 0}]} {
                    [$listeners get [jint [expr {$i + 1}]]] explode $evt
                } elseif {[expr {[[$evt getCommand] compareTo [::MyCanvasEventService::staticGet_AUTOEXPLODE]] == 0}]} {
                    [$listeners get [jint [expr {$i + 1}]]] autoExplode $evt
                } elseif {[expr {[[$evt getCommand] compareTo [::MyCanvasEventService::staticGet_CENTER]] == 0}]} {
                    [$listeners get [jint [expr {$i + 1}]]] center $evt
                }
            }
        }
    }
}


