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
# package org.allbinary.graphics.form.item.validation
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Visitor}

if {[info object isa class ::TextItemUserIdentifierVisitor]} {
    oo::define ::TextItemUserIdentifierVisitor superclass ::Visitor
} else {
oo::class create ::TextItemUserIdentifierVisitor {
    superclass ::Visitor
}
}

oo::define ::TextItemUserIdentifierVisitor {
    method initDefaults_TextItemUserIdentifierVisitor {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TextItemUserIdentifierVisitor {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_TextItemUserIdentifierVisitor
        next
        my initFields_TextItemUserIdentifierVisitor
    }
    

    method visit {anyType} {
        set value $anyType
        if {[expr {[string length $value] < 2}]} {
            set charValue [scan [string index $value 0] %c]
            set stringValidationUtil [::StringValidationUtil::getInstance]
            if {[$stringValidationUtil isNumber $value]} {
                return [[::BooleanFactory::getInstance] jget TRUE]
            } elseif {[my isLetter $charValue]} {
                return [[::BooleanFactory::getInstance] jget TRUE]
            } else {
                try {
                    [::TextNotificationUtil::getInstance] fireError "Only Letters & Numbers Allowed"
                } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                    set commonStrings [::CommonStrings::getInstance]
                    [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget VISIT] $e
                }
                return [[::BooleanFactory::getInstance] jget FALSE]
            }
        } else {
            return [[::BooleanFactory::getInstance] jget FALSE]
        }
    }
    

    method isLetter {charValue} {
        set value [jint $charValue]
        return [expr {[expr {[expr {$value > 64}] && [expr {$value < 91}]}] || [expr {[expr {$value > 96}] && [expr {$value < 123}]}]}]
    }
}
jregisterclass {org.allbinary.graphics.form.item.validation.TextItemUserIdentifierVisitor} ::TextItemUserIdentifierVisitor

namespace eval ::TextItemUserIdentifierVisitor {
}


