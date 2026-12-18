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
# package org.allbinary.logic.communication.ftp.configuration

if {[info object isa class ::FtpConfigurationData]} {
    oo::define ::FtpConfigurationData superclass ::JObject
} else {
oo::class create ::FtpConfigurationData {
    superclass ::JObject
}
}

oo::define ::FtpConfigurationData {
    method initDefaults_FtpConfigurationData {} {
    }
    method initFields_FtpConfigurationData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData} ::FtpConfigurationData

namespace eval ::FtpConfigurationData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "FTP_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable SERVERValue {}
    variable SERVERSet 0
    proc staticGet_SERVER {} {
        variable SERVERValue
        variable SERVERSet
        if {!$SERVERSet} {
            set SERVERSet 1
            set SERVERValue "FTP_SERVER"
        }
        return $SERVERValue
    }
    proc staticSet_SERVER {value} {
        variable SERVERValue
        variable SERVERSet
        set SERVERSet 1
        set SERVERValue $value
    }
    variable PATHValue {}
    variable PATHSet 0
    proc staticGet_PATH {} {
        variable PATHValue
        variable PATHSet
        if {!$PATHSet} {
            set PATHSet 1
            set PATHValue "FTP_PATH"
        }
        return $PATHValue
    }
    proc staticSet_PATH {value} {
        variable PATHValue
        variable PATHSet
        set PATHSet 1
        set PATHValue $value
    }
    variable USERNAMEValue {}
    variable USERNAMESet 0
    proc staticGet_USERNAME {} {
        variable USERNAMEValue
        variable USERNAMESet
        if {!$USERNAMESet} {
            set USERNAMESet 1
            set USERNAMEValue "FTP_USERNAME"
        }
        return $USERNAMEValue
    }
    proc staticSet_USERNAME {value} {
        variable USERNAMEValue
        variable USERNAMESet
        set USERNAMESet 1
        set USERNAMEValue $value
    }
    variable PASSWORDValue {}
    variable PASSWORDSet 0
    proc staticGet_PASSWORD {} {
        variable PASSWORDValue
        variable PASSWORDSet
        if {!$PASSWORDSet} {
            set PASSWORDSet 1
            set PASSWORDValue "FTP_PASSWORD"
        }
        return $PASSWORDValue
    }
    proc staticSet_PASSWORD {value} {
        variable PASSWORDValue
        variable PASSWORDSet
        set PASSWORDSet 1
        set PASSWORDValue $value
    }
}


