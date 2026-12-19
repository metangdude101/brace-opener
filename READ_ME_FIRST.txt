DAFO opener project (moved by email-safe zip)

1. Start with DAFO_DESIGN.md. Read the section called "HANDOFF" first. It lists what is built, what is not, and the decisions already made.
2. To continue with Claude: tell it "Read DAFO_DESIGN.md, starting with the HANDOFF section, and continue."

RENAMED FILES (so email does not block them). Every file ending in .txt below was originally the name WITHOUT .txt.
The full list is in RENAMED_FILES.txt. To restore them all on a Mac/Linux terminal, from this folder:

    for f in $(cat RENAMED_FILES.txt); do mv "$f.txt" "$f"; done

(The original extensions were .py, .js, .sh and .html. README.txt files really are .txt and are not in the list.)

NOT INCLUDED: the 16 MB scan file brace-scan1.stl (only needed to re-run the scan registration scripts), the older illustrations v1..v6, and the discarded rail-tray designs.

Tools needed to rerun things: Python 3, Node.js, and OpenSCAD 2021.01 (the CAD in cad/ is OpenSCAD; cad/build.sh shows the commands, with the macOS path to OpenSCAD inside).
