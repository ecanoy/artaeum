//  Purpose:
//      The root of the entire Quickshell configuration, qs. Declares the components used to compose the Minerva desktop environment.
//  Consumes:
//      Quickshell::ShellRoot
//      "components/topbar"::Topbar
//      "components/wallpaper"::SolidNavyBlue
//      "components/terminal_overlay"::Terminal

import Quickshell
import "components/topbar"
import "components/wallpaper"
import "components/terminal_overlay"

ShellRoot {
    Topbar {}
    SolidNavyBlue {}
    Terminal {}
}
