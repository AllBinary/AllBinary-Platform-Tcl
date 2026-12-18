# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt.file

if {[info object isa class ::CryptFileWriter]} {
    oo::define ::CryptFileWriter superclass ::JObject
} else {
oo::class create ::CryptFileWriter {
    superclass ::JObject
}
}

oo::define ::CryptFileWriter {
    method initDefaults_CryptFileWriter {} {
    }
    method initFields_CryptFileWriter {} {
        return
    }
    
    constructor {decryptedExtension encryptedExtension} {
        next
    }
    

    method write {fileAbPath document} {
    }
}
jregisterclass {org.allbinary.logic.control.crypt.file.CryptFileWriter} ::CryptFileWriter

namespace eval ::CryptFileWriter {
}


