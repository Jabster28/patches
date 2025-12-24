group = "lol.mace"

patches {
    about {
        name = "mace.lol patches"
        description = "A collection of patches for ReVanced"
        // source = "git@github.com:revanced/revanced-patches-template.git"
        author = "joob"
        // contact = "contact@revanced.app"
        website = "https://mace.lol"
        license = "GNU General Public License v3.0"
    }
}

tasks.withType<org.jetbrains.kotlin.gradle.tasks.KotlinCompile> {
    kotlinOptions {
        jvmTarget = "11" // Or "11", depending on your setup
        freeCompilerArgs = freeCompilerArgs + "-Xcontext-receivers"
    }
}
