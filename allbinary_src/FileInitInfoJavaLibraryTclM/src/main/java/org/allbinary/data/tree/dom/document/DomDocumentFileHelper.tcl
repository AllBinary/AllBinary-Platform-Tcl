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

if {[info object isa class ::DomDocumentFileHelper]} {
    oo::define ::DomDocumentFileHelper superclass ::JObject
} else {
oo::class create ::DomDocumentFileHelper {
    superclass ::JObject
}
}

oo::define ::DomDocumentFileHelper {
    method initDefaults_DomDocumentFileHelper {} {
    }
    method initFields_DomDocumentFileHelper {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.data.tree.dom.document.DomDocumentFileHelper} ::DomDocumentFileHelper

namespace eval ::DomDocumentFileHelper {
    proc createDocument {xmlFile} {
        try {
            return [::DomDocumentHelper::create [::AbFileInputStream::createFromAbFile $xmlFile]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    proc save {file document} {
        set dataOutputStream {}
        try {
            set copyTransformerFactory [::TransformerFactory::newInstance]
            set copyTransformer [$copyTransformerFactory newTransformer]
            set domSource [::DOMSource new $document]
            if {[$file isFile]} {
                $file delete
            }
            $file createNewFile
            set dataOutputStream [[::DataOutputStreamFactory::getInstance] getInstanceForAbFile $file]
            set streamResult [::StreamResult new $dataOutputStream]
            $copyTransformer transform $domSource $streamResult
            $dataOutputStream flush
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        } finally {
            [::StreamUtil::getInstance] close $dataOutputStream
        }
    }
}


