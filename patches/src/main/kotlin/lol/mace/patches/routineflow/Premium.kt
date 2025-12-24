package lol.mace.patches.routineflow


import app.revanced.patcher.extensions.InstructionExtensions.addInstructions
import app.revanced.patcher.patch.bytecodePatch



@Suppress("unused")
val premiumPatch = bytecodePatch(
    name = "Unlock Premium",
    description = "Unlocks all premium features"
) {
    compatibleWith("app.routineflow.routineflow")

    execute {
       isActiveFingerprint.method.addInstructions(
        0,
        """
            const/4 v0, 0x1
            return v0
        """,
        )
    }
}
