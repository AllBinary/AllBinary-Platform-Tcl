# Generated Code Do Not Modify
# package org.allbinary.logic.math.permutations
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Visitor}

if {[info object isa class ::ObjectPermutationVisitor]} {
    oo::define ::ObjectPermutationVisitor superclass ::Visitor
} else {
oo::class create ::ObjectPermutationVisitor {
    superclass ::Visitor
}
}

oo::define ::ObjectPermutationVisitor {
    method initDefaults_ObjectPermutationVisitor {} {
        my jset data {}
        my jset stringBuilder {}
    }
    method initFields_ObjectPermutationVisitor {} {
        
        my jset stringBuilder [::StringMaker new]
        return
    }
    
    constructor {data} {
        my initDefaults_ObjectPermutationVisitor
        next
        my initFields_ObjectPermutationVisitor
        my jset data $data
    }
    

    method visit {anyType} {
        [my jget stringBuilder] delete 0 [[my jget stringBuilder] length]
        my print [my jget data] [my jget stringBuilder]
        return [[::NullUtil::getInstance] jget NULL_OBJECT]
    }
    
    method print {args} {
        if {[llength $args] == 1} {
            lassign $args data
        set stringBuilder [::StringMaker new]
        my print $data $stringBuilder
            return
        }
        if {[llength $args] == 2} {
            lassign $args data stringBuilder
        set tsUtil [::TsUtil::getInstance]
        set size [$data length]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            $stringBuilder appendint [$tsUtil hashCode1 [$data get $i]]
            $stringBuilder append [[::CommonSeps::getInstance] jget SPACE]
        }
        puts [jstr [jstr $stringBuilder]]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.logic.math.permutations.ObjectPermutationVisitor} ::ObjectPermutationVisitor

namespace eval ::ObjectPermutationVisitor {
}


