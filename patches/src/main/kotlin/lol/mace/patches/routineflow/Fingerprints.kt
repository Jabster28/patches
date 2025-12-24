package lol.mace.patches.routineflow

import com.android.tools.smali.dexlib2.Opcode
import com.android.tools.smali.dexlib2.AccessFlags


import app.revanced.patcher.fingerprint

internal val isActiveFingerprint = fingerprint {
    accessFlags(AccessFlags.PUBLIC, AccessFlags.FINAL)
    returns("Z")
    parameters()
    opcodes(
        Opcode.IGET_BOOLEAN,
        Opcode.RETURN
    )
    custom { method, classDef -> classDef.endsWith("Lcom/revenuecat/purchases/EntitlementInfo;") && method.name == "isActive"}
}
