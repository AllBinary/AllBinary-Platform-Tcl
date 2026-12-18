#
# AllBinary Open License Version 1
# Copyright (c) 2022 AllBinary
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
# package org.allbinary.data.tree.dom

if {[info object isa class ::AbXslHelper]} {
    oo::define ::AbXslHelper superclass ::JObject
} else {
oo::class create ::AbXslHelper {
    superclass ::JObject
}
}

oo::define ::AbXslHelper {
    method initDefaults_AbXslHelper {} {
    }
    method initFields_AbXslHelper {} {
        return
    }

    constructor {} {
        next
    }
    
    
    method translate {args} {
        if {[llength $args] == 2 && [joverload $args {AbFile AbFile}]} {
            lassign $args xslFile xmlFile
        return [my translate [$xslFile getAbsolutePath] [$xmlFile getAbsolutePath]]
            return
        }
        if {[llength $args] == 2 && [joverload $args {AbPath AbPath}]} {
            lassign $args xslPath xmlPath
        return [my translate [$xslPath getPath] [$xmlPath getPath]]
            return
        }
        if {[llength $args] == 2 && [joverload $args {String String}]} {
            lassign $args xsltFilePath xmlFilePath
        try {
            set outputStream [::ByteArrayOutputStream new]
            return [jstr [[::XslHelper::getInstance] translate [::StreamSource new $xsltFilePath] [::StreamSource new $xmlFilePath] [::StreamResult new $outputStream]]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
            return
        }
        return [next {*}$args]
    }
    
    
}
jregisterclass {org.allbinary.data.tree.dom.AbXslHelper} ::AbXslHelper

namespace eval ::AbXslHelper {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AbXslHelper new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::AbXslHelper::staticGet_instance]
    }
}


