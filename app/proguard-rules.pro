# WizardClip release rules.
# R8 minification + resource shrinking are on for release builds. The
# app is plain Compose + Room with no reflection over app classes, so
# the default AndroidX/Room consumer rules cover it; nothing
# app-specific needs keeping. Add rules here only with a comment
# saying why.
