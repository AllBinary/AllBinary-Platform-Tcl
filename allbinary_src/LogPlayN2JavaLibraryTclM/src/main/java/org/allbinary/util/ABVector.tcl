# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.util
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Vector}

if {[info object isa class ::ABVector]} {
    oo::define ::ABVector superclass ::Vector
} else {
oo::class create ::ABVector {
    superclass ::Vector
}
}

oo::define ::ABVector {
    method initDefaults_ABVector {} {
    }
    method initFields_ABVector {} {
        return
    }

    constructor {} {
        next
    }
    

    method ensureCapacity {minCapacity} {
        my [jsupermethod [self class] ensureCapacity] $minCapacity
    }
    

    method capacity {} {
        return [my [jsupermethod [self class] capacity]]
    }
    

    method size {} {
        return [my [jsupermethod [self class] size]]
    }
    

    method isEmpty {} {
        return [my [jsupermethod [self class] isEmpty]]
    }
    

    method contains {obj} {
        return [my [jsupermethod [self class] contains] $obj]
    }
    
    method indexOf {args} {
        if {[llength $args] == 1} {
            lassign $args obj
        return [my [jsupermethod [self class] indexOf] $obj]
            return
        }
        return [next {*}$args]
    }
    
    method lastIndexOf {args} {
        if {[llength $args] == 1} {
            lassign $args obj
        return [my [jsupermethod [self class] lastIndexOf] $obj]
            return
        }
        return [next {*}$args]
    }
    

    method elementAt {index} {
        return [my [jsupermethod [self class] elementAt] $index]
    }
    

    method firstElement {} {
        return [my [jsupermethod [self class] firstElement]]
    }
    

    method lastElement {} {
        return [my [jsupermethod [self class] lastElement]]
    }
    

    method setElementAt {obj index} {
        my [jsupermethod [self class] setElementAt] $obj $index
    }
    

    method removeElementAt {index} {
        my [jsupermethod [self class] removeElementAt] $index
    }
    

    method addElement {obj} {
        my [jsupermethod [self class] addElement] $obj
    }
    

    method insertElementAt {obj index} {
        my [jsupermethod [self class] insertElementAt] $obj $index
    }
    

    method removeElement {obj} {
        return [my [jsupermethod [self class] removeElement] $obj]
    }
    

    method removeAllElements {} {
        my [jsupermethod [self class] removeAllElements]
    }
    

    method clone {} {
        return [my [jsupermethod [self class] clone]]
    }
    

    method toArray {} {
        return [my [jsupermethod [self class] toArray]]
    }
    
    method set {args} {
        if {[llength $args] == 2} {
            lassign $args index element
        return [my [jsupermethod [self class] set] $index $element]
            return
        }
        return [next {*}$args]
    }
    
    method add {args} {
        if {[llength $args] == 1} {
            lassign $args element
        return [my [jsupermethod [self class] add] $element]
            return
        }
        if {[llength $args] == 2} {
            lassign $args index element
        my [jsupermethod [self class] add] $index $element
            return
        }
        return [next {*}$args]
    }
    
    method remove {args} {
        if {[llength $args] == 1 && [joverload $args {Any}]} {
            lassign $args obj
        return [my [jsupermethod [self class] remove] $obj]
            return
        }
        if {[llength $args] == 1 && [joverload $args {INT}]} {
            lassign $args index
        return [my [jsupermethod [self class] remove] $index]
            return
        }
        return [next {*}$args]
    }
    
    
    

    method clear {} {
        my [jsupermethod [self class] clear]
    }
    

    method equals {obj} {
        return [my [jsupermethod [self class] equals] $obj]
    }
    

    method hashCode {} {
        return [my [jsupermethod [self class] hashCode]]
    }
    

    method toString {} {
        return [my [jsupermethod [self class] toString]]
    }
    

    method removeRange {fromIndex toIndex} {
        my [jsupermethod [self class] removeRange] $fromIndex $toIndex
    }
}
jregisterclass {org.allbinary.util.ABVector} ::ABVector

namespace eval ::ABVector {
}


