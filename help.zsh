# help.zsh: gt's help, built from gt.1 by gen-help; don't edit it.
# The body of _gt_help_text, which sets gt's GT_MAN_VAR, GT_SYN_VAR and GT_HELP.
IFS= read -r -d '' 'GT_MAN_VAR' << GT_HELP_END
${bf}NAME${nf}
     ${bf}${gt_name}${nf} – define, maintain, and go to shortcuts to resources

${bf}SYNOPSIS${nf}
     ${bf}${gt_name}${nf} [${bf}-p${nf} | ${bf}-c${nf}] [${bf}-x${nf}] [${bf}--self${nf}] ${uf}keypath${nf} [${bf}.${nf}]
     ${bf}${gt_name}${nf} ${bf}-s${nf} [${bf}-c${nf}] [${bf}-x${nf}] [${bf}--self${nf}]
     ${bf}${gt_name}${nf} ${bf}add${nf} [${bf}-x${nf}] ${uf}key${nf} [${uf}resource${nf} [${bf}-i${nf} ${uf}resource${nf} ${uf}...${nf}] [${bf}-R${nf} | ${bf}-L${nf}]] [${bf}-a${nf} ${uf}names${nf}]
        [${bf}-u${nf} ${uf}parent${nf}] [${bf}-d${nf} ${uf}description${nf}] [${bf}-o${nf} ${uf}opener${nf}] [${bf}-O${nf} ${uf}opens${nf}]
     ${bf}${gt_name}${nf} ${bf}add${nf} [${bf}-x${nf}] ${uf}path${nf} [${bf}-i${nf} ${uf}resource${nf} ${uf}...${nf}] [${bf}-R${nf}] [${bf}-a${nf} ${uf}names${nf}] [${bf}-u${nf} ${uf}parent${nf}]
        [${bf}-d${nf} ${uf}description${nf}] [${bf}-o${nf} ${uf}opener${nf}] [${bf}-O${nf} ${uf}opens${nf}]
     ${bf}${gt_name}${nf} ${bf}edit${nf} [${bf}-x${nf}] ${uf}keypath${nf} [${bf}-k${nf} ${uf}key${nf}] [${bf}-a${nf} ${uf}names${nf}] [${bf}-A${nf} ${uf}names${nf}] [${bf}-r${nf} ${uf}resource${nf} ${uf}...${nf}
        [${bf}-R${nf} | ${bf}-L${nf}]] [${bf}-i${nf} ${uf}resource${nf} ${uf}...${nf}] [${bf}-e${nf} ${uf}resource${nf} ${uf}...${nf}] [${bf}-u${nf} ${uf}parent${nf}]
        [${bf}-d${nf} ${uf}description${nf}] [${bf}-o${nf} ${uf}opener${nf}] [${bf}-O${nf} ${uf}opens${nf}]
     ${bf}${gt_name}${nf} ${bf}rm${nf} [${bf}-x${nf}] [${bf}-r${nf}] ${uf}keypath${nf}
     ${bf}${gt_name}${nf} ${bf}show${nf} [${bf}-x${nf}] ${uf}keypath${nf}
     ${bf}${gt_name}${nf} ${bf}tree${nf} [${bf}-x${nf}] [${uf}keypath${nf}]
     ${bf}${gt_name}${nf} ${bf}check${nf} [${bf}-x${nf}] [${uf}keypath${nf}]
     ${bf}${gt_name}${nf} ${bf}find${nf} ${uf}resource${nf} [${bf}-R${nf} | ${bf}-L${nf}]
     ${bf}${gt_name}${nf} ${bf}relocate${nf} ${uf}old${nf} ${uf}new${nf}
     ${bf}${gt_name}${nf} ${bf}opener${nf} [${bf}list${nf} | ${bf}set${nf} ${uf}code${nf} ${uf}command${nf} | ${bf}ext${nf} ${uf}extension${nf} {${uf}code${nf} | ${uf}''${nf}} |
        ${bf}scheme${nf} ${uf}scheme${nf} {${uf}code${nf} | ${uf}''${nf}} | ${bf}terminal${nf} ${uf}code${nf} {${bf}on${nf} | ${bf}off${nf}} | ${bf}rm${nf} ${uf}code${nf}]
     ${bf}${gt_name}${nf} ${bf}undo${nf} [${bf}-l${nf}]
     ${bf}${gt_name}${nf} ${bf}redo${nf}
     ${bf}${gt_name}${nf} ${bf}help${nf} [${uf}command${nf}]
     ${bf}${gt_name}${nf} {${bf}-h${nf} | ${bf}--help${nf} | ${bf}-v${nf} | ${bf}--version${nf}}

${bf}DESCRIPTION${nf}
     The ${bf}${gt_name}${nf} utility lets the user create, maintain, and open shortcuts to
     local and online resources.  The command is named gt unless the line that
     sets it up gave it another name (see ${uf}SETUP${nf}).

     Each shortcut has a ${uf}key${nf}, can be nested under another shortcut, and is
     named by its ${uf}keypath${nf}: the keys from the top down to it, separated by
     spaces or '/', so ${bf}${gt_name}${nf} ${bf}work${nf} ${bf}cur${nf} and ${bf}${gt_name}${nf} ${bf}work/cur${nf} are the same.  Messages
     write a keypath with '/'.  A ${uf}key${nf} can be any string that does not contain
     a space, a comma or a '/', does not start with '-' or '.', and is not one
     of ${bf}${gt_name}${nf}'s command words (add, check, edit, find, help, opener, redo,
     relocate, rm, show, tree, undo).  A shortcut can have other names besides
     its main key (see ${bf}edit${nf} ${bf}-a${nf}); any of them matches it in a keypath, and
     messages show its main key.  Defined shortcuts are stored under
     ${uf}\${XDG${nf}${bf}_${nf}${uf}DATA${nf}${bf}_${nf}${uf}HOME:-\$HOME/.local/share}/gt/${nf} (defaults to
     ${uf}~/.local/share/gt/${nf}).  Each shortcut can have resources (one or several,
     opened together), an opener (see ${bf}${gt_name}${nf} ${bf}opener${nf}), a description, and a list of
     what it opens: itself, its children, or both.

     By default each key of a keypath is looked for anywhere below the
     shortcut matched by the key before it.  If several shortcuts match, ${bf}${gt_name}${nf}
     reports them and does nothing; with ${bf}-x${nf}, each key must match exactly one
     level down.

     ${bf}edit${nf}, ${bf}rm${nf} and ${bf}show${nf} also take several shortcuts at once: a comma-separated
     list of keypaths (${bf}${gt_name}${nf} rm work/old,home/tmp), or ${bf}-${nf} to read them from
     standard input, one or more to a line in the same form (${bf}${gt_name}${nf} find ~/old |
     ${bf}${gt_name}${nf} edit -x - -o vim).  Every one is checked before any is changed or
     shown, so one that matches nothing, or a change refused for one, does
     nothing at all, and the call is one change for ${bf}${gt_name}${nf} ${bf}undo${nf}.

     What a command was asked for (${bf}show${nf}, ${bf}tree${nf}, ${bf}check${nf}, ${bf}find${nf}, ${bf}opener${nf} ${bf}list${nf}, ${bf}-p${nf}'s
     preview, help) goes to standard output; messages about what ${bf}${gt_name}${nf} did or
     couldn't do (added, edited, removed, the table of what a plain open
     opens, warnings, errors) go to standard error, so ${bf}${gt_name}${nf} ${bf}show${nf} ${bf}work${nf} | ${bf}grep${nf} and
     ${bf}${gt_name}${nf} ${bf}work${nf} | ${bf}...${nf} see no status lines.

     Every option has a long form, and every option that takes a value takes
     exactly one: quote a value with spaces (${bf}-d${nf} 'my work folder').  A long
     option takes its value as the next word or after '='
     (${bf}--description${nf}=notes).  Options may come anywhere after the command, and
     ${bf}--${nf} ends them, so ${bf}${gt_name}${nf} ${bf}--${nf} ${bf}show${nf} opens a shortcut saved under the key show
     before show was a command; when an update adds a command that takes over
     one of your keys, ${bf}${gt_name}${nf} says so once.

${bf}COMMANDS${nf}
   ${bf}open${nf}
     ${bf}${gt_name}${nf} [${bf}-p${nf} | ${bf}-c${nf}] [${bf}-x${nf}] [${bf}--self${nf}] ${uf}keypath${nf} [${bf}.${nf}]
     ${bf}${gt_name}${nf} ${bf}-s${nf} [${bf}-c${nf}] [${bf}-x${nf}] [${bf}--self${nf}]
             Open what the shortcut at ${uf}keypath${nf} opens: its own resources, or
             what its ${uf}opens${nf} list names (see ${bf}${gt_name}${nf} ${bf}add${nf} ${bf}-O${nf}), each shortcut with its
             own opener.  When one call gives an opener several resources (one
             shortcut's, or several shortcuts'), ${bf}${gt_name}${nf} runs its -multi variant if
             one is defined, so several cd shortcuts open in Finder (cd-multi)
             and several cdl shortcuts are refused (cdl-multi=DISABLED).  ${bf}${gt_name}${nf}
             warns if the working directory changed more than once in one
             call.  A comma-separated list of keypaths (${bf}${gt_name}${nf} work,mail) opens
             each of them in one call, as ${bf}${gt_name}${nf} would open it alone; a shortcut
             listed twice opens twice.  Every one is checked before any opens,
             so one that matches nothing or is empty opens nothing at all.
             ${bf}-p${nf}, ${bf}-c${nf}, ${bf}-x${nf} and ${bf}--self${nf} apply to each; a last ${bf}.${nf} or /. applies to
             its keypath alone (${bf}${gt_name}${nf} work,mail/.).

             ${bf}-p${nf}, ${bf}--preview${nf}
                     Show what would be opened, and with which opener, but
                     open nothing.

             ${bf}-c${nf}, ${bf}--copy${nf}
                     Copy the shortcut's own resources to the pasteboard, one
                     per line, instead of opening anything, whatever its ${uf}opens${nf}
                     list says, and print them.  A relative resource (see ${bf}${gt_name}${nf}
                     ${bf}add${nf} ${bf}-R${nf}) is copied as the full path it names from the
                     current directory.

             ${bf}-s${nf}, ${bf}--secure${nf}
                     Read the ${uf}keypath${nf} (or a list of them) at a prompt, without
                     showing it as you type, so onlookers don't see which
                     shortcut you open; typed in, it stays out of the shell
                     history too.  ${bf}-c${nf}, ${bf}-x${nf}, ${bf}--self${nf} and a last ${bf}.${nf} work on the
                     command line or typed in.  ${bf}${gt_name}${nf} then prints nothing when it
                     opens and one line that says nothing about the shortcut
                     when it can't; what the opener itself shows (a directory,
                     a browser, an editor) is up to the opener.  It can't be
                     given a ${uf}keypath${nf} argument or ${bf}-p${nf}.

             ${bf}-x${nf}, ${bf}--exact${nf}
                     Match each key of ${uf}keypath${nf} exactly one level down.

             ${bf}--self${nf}, or ${bf}.${nf} after ${uf}keypath${nf} (${bf}${gt_name}${nf} work .)
                     Open only the shortcut's own resources, whatever its
                     ${uf}opens${nf} list says.

   ${bf}add${nf}
     ${bf}${gt_name}${nf} ${bf}add${nf} [${bf}-x${nf}] ${uf}key${nf} [${uf}resource${nf} [${bf}-i${nf} ${uf}resource${nf} ${uf}...${nf}] [${bf}-R${nf} | ${bf}-L${nf}]] [${bf}-a${nf} ${uf}names${nf}] [${bf}-u${nf}
             ${uf}parent${nf}] [${bf}-d${nf} ${uf}description${nf}] [${bf}-o${nf} ${uf}opener${nf}] [${bf}-O${nf} ${uf}opens${nf}]
     ${bf}${gt_name}${nf} ${bf}add${nf} [${bf}-x${nf}] ${uf}path${nf} [${bf}-i${nf} ${uf}resource${nf} ${uf}...${nf}] [${bf}-R${nf}] [${bf}-a${nf} ${uf}names${nf}] [${bf}-u${nf} ${uf}parent${nf}] [${bf}-d${nf}
             ${uf}description${nf}] [${bf}-o${nf} ${uf}opener${nf}] [${bf}-O${nf} ${uf}opens${nf}]
             Add a shortcut named ${uf}key${nf} for ${uf}resource${nf}: a file path, directory
             path, or URL.  With no ${uf}resource${nf}, the shortcut is empty, as a
             parent for others.  More go in with ${bf}-i${nf}, and the shortcut opens
             them all together with its one opener (${bf}${gt_name}${nf} add news nytimes.com -i
             bbc.co.uk), so one with a -multi variant runs it.  A path is
             saved as an absolute path, so a relative one (., file.txt,
             ../dir) names what it names in the current directory, and the
             shortcut works from anywhere.  A URL without its scheme
             (google.com) is saved with https:// in front, and a bare IPv4
             address (10.0.0.1, 10.0.0.1:8080/x) with http://, and ${bf}${gt_name}${nf} says so;
             give a file that isn't there yet as a path (./todo.txt).  Given
             only a ${uf}path${nf} (one with a / in it, or . or ..), ${bf}${gt_name}${nf} ${bf}add${nf} names the
             shortcut after the path's last name: ${bf}${gt_name}${nf} add . in ~/w/brew adds
             brew for ~/w/brew, and ${bf}${gt_name}${nf} add ./notes.md -i ./todo.md adds
             notes.md (with ${bf}-R${nf}, the last name of the path as typed).  Any
             other word without a / is a ${uf}key${nf}; a URL, a literal, or a last name
             that can't be a key (.config, a command word) needs one given.

             ${bf}-i${nf}, ${bf}--include${nf} ${uf}resource${nf}
                     Add another ${uf}resource${nf} after the first, read the same way;
                     give it once for each (as ${bf}${gt_name}${nf} ${bf}edit${nf} ${bf}-i${nf} does).  None can be
                     given twice.

             ${bf}-a${nf}, ${bf}--add-name${nf} ${uf}names${nf}
                     Give the shortcut other names besides its ${uf}key${nf}, one or a
                     comma-separated list (${bf}${gt_name}${nf} add hotmail hotmail.com -a
                     hot,outlook), as ${bf}${gt_name}${nf} ${bf}edit${nf} ${bf}-a${nf} does.

             ${bf}-R${nf}, ${bf}--relative${nf}
                     Save ${uf}resource${nf} (each of them) as a path relative to
                     wherever you are when the shortcut opens (${bf}${gt_name}${nf} add build
                     build/ -R).  It is saved as typed and resolved from the
                     current directory each time the shortcut opens, which is
                     also when its opener is picked: if it isn't there, ${bf}${gt_name}${nf}
                     says so and opens nothing (${bf}-p${nf} warns), unless the opener
                     was set with ${bf}-o${nf}.  It can't be absolute, and is never read
                     as a URL: notes.md is the file notes.md.  ${bf}show${nf} and ${bf}tree${nf}
                     mark it relative.

             ${bf}-L${nf}, ${bf}--literal${nf}
                     Save ${uf}resource${nf} (each of them) exactly as typed, and hand
                     it to its opener as typed: it is never read as a path,
                     gets no scheme, and isn't checked to exist (${bf}${gt_name}${nf} add box
                     'me@box.lan' -L -o myssh).  With a scheme (ssh://box),
                     its opener is picked by the scheme, as for a URL; without
                     one, give it with ${bf}-o${nf}.  A digit after the colon is a port,
                     not a scheme: box:22 needs ${bf}-o${nf}.  An opener built on open
                     (open -a Safari) reads a literal with no scheme as a file
                     in the current directory, so 10.0.0.1 fails as a missing
                     file: give a host or address to such an opener as a URL,
                     without ${bf}-L${nf} (${bf}${gt_name}${nf} add box 10.0.0.1 saves http://10.0.0.1) or
                     as a literal with its scheme.  ${bf}show${nf} and ${bf}tree${nf} mark it
                     literal.

             ${bf}-u${nf}, ${bf}--under${nf} ${uf}parent${nf}
                     Put the shortcut under the shortcut at the keypath ${uf}parent${nf}
                     (work/cur, or 'work cur'); ${bf}/${nf} is the top level.

             ${bf}-d${nf}, ${bf}--description${nf} ${uf}description${nf}
                     Describe the shortcut.

             ${bf}-o${nf}, ${bf}--opener${nf} ${uf}opener${nf}
                     How to open the resource: an opener code that ${bf}${gt_name}${nf} ${bf}opener${nf}
                     ${bf}list${nf} lists; any other code is refused.  Without ${bf}-o${nf}, or
                     with ${bf}-o${nf} '', ${bf}${gt_name}${nf} picks the opener each time the shortcut
                     opens, for the resource type (directory → cd;
                     extensionless or executable file → vim; other file →
                     extension lookup; URL → scheme lookup); a file or
                     directory that isn't there opens nothing (${bf}-p${nf} warns).
                     Several resources must all pick the same opener, else
                     give it with ${bf}-o${nf}.  Messages mark a picked opener (auto).

             ${bf}-O${nf}, ${bf}--opens${nf} ${uf}opens${nf}
                     What ${bf}${gt_name}${nf} ${uf}keypath${nf} opens: a comma-separated list of the
                     shortcut's first-level children, by any of their names,
                     and ${bf}.${nf} for the shortcut itself, opened in that order
                     (-O .,notes,repo).  Each child opens what its own list
                     says.  A key listed twice opens twice (${bf}${gt_name}${nf} warns), and a
                     key with no such child fails when opening.  Without ${bf}-O${nf},
                     or with ${bf}-O${nf} ${bf}.${nf} or ${bf}-O${nf} '', the shortcut opens just itself.

             ${bf}-x${nf}, ${bf}--exact${nf}
                     Match the keys of ${uf}parent${nf} exactly one level down.

   ${bf}edit${nf}
     ${bf}${gt_name}${nf} ${bf}edit${nf} [${bf}-x${nf}] ${uf}keypath${nf} [${bf}-k${nf} ${uf}key${nf}] [${bf}-a${nf} ${uf}names${nf}] [${bf}-A${nf} ${uf}names${nf}] [${bf}-r${nf} ${uf}resource${nf} ${uf}...${nf} [${bf}-R${nf}
             | ${bf}-L${nf}]] [${bf}-i${nf} ${uf}resource${nf} ${uf}...${nf}] [${bf}-e${nf} ${uf}resource${nf} ${uf}...${nf}] [${bf}-u${nf} ${uf}parent${nf}] [${bf}-d${nf}
             ${uf}description${nf}] [${bf}-o${nf} ${uf}opener${nf}] [${bf}-O${nf} ${uf}opens${nf}]
             Change the shortcut at ${uf}keypath${nf}: give at least one option.  ${bf}-r${nf},
             ${bf}-R${nf}, ${bf}-L${nf}, ${bf}-u${nf}, ${bf}-d${nf}, ${bf}-o${nf} and ${bf}-O${nf} take what they take for ${bf}${gt_name}${nf} ${bf}add${nf}; ''
             given to ${bf}-r${nf}, ${bf}-d${nf}, ${bf}-o${nf} or ${bf}-O${nf} clears that field, as if the shortcut
             had been added without it.  ${bf}-r${nf}, ${bf}-i${nf} and ${bf}-e${nf} may each be given
             several times, one ${uf}resource${nf} each.  Several shortcuts at once (a
             comma-separated list of keypaths, or - to read them from standard
             input) take only ${bf}-u${nf}, ${bf}-d${nf}, ${bf}-o${nf} and ${bf}-O${nf} ''; with ${bf}-u${nf}, none of them can
             be under another, and no two can share a name.

             ${bf}-k${nf}, ${bf}--key${nf} ${uf}key${nf}
                     Change the shortcut's main key to ${uf}key${nf}; its other names
                     stay.  If ${uf}key${nf} is one of its other names, the two swap:
                     ${uf}key${nf} becomes the main key and the old main key another
                     name.

             ${bf}-a${nf}, ${bf}--add-name${nf} ${uf}names${nf}
                     Give the shortcut other names, one or a comma-separated
                     list (${bf}${gt_name}${nf} edit hotmail -a hot,outlook); each matches it in
                     a keypath just as its main key does.  The names are kept
                     in the name of the shortcut's directory (main,other,...),
                     so they move, change, and go with the shortcut.  No two
                     shortcuts under the same parent may share a name.

             ${bf}-A${nf}, ${bf}--remove-name${nf} ${uf}names${nf}
                     Remove other names, one or a comma-separated list.  Given
                     with ${bf}-a${nf}, they are removed first.  The main key can't be
                     removed; change it with ${bf}-k${nf}.

             ${bf}-r${nf}, ${bf}--resource${nf} ${uf}resource${nf}
                     Replace the resources with the ones given, saved as with
                     ${bf}${gt_name}${nf} ${bf}add${nf} (${bf}-R${nf} for relative paths, ${bf}-L${nf} for literals); '' alone
                     clears them.  It can't go with ${bf}-i${nf} or ${bf}-e${nf}.

             ${bf}-i${nf}, ${bf}--include${nf} ${uf}resource${nf}
                     Add ${uf}resource${nf} after the shortcut's others, read as they
                     were: as typed for literals, relative for relative paths,
                     else as ${bf}${gt_name}${nf} ${bf}add${nf} reads it.  One it already has, matched as
                     for ${bf}-e${nf}, is refused.

             ${bf}-e${nf}, ${bf}--exclude${nf} ${uf}resource${nf}
                     Remove ${uf}resource${nf}, read as for ${bf}-i${nf} and matched as ${bf}${gt_name}${nf} ${bf}find${nf}
                     matches (google.com is https://google.com).  One it
                     doesn't have is refused.  Given with ${bf}-i${nf}, it is removed
                     first.

             ${bf}-u${nf}, ${bf}--under${nf} ${uf}parent${nf}
                     Move the shortcut, with everything under it, under the
                     shortcut at ${uf}parent${nf}, or to the top level with ${bf}/${nf}.

             ${bf}-o${nf}, ${bf}--opener${nf} ${uf}opener${nf}
                     Change the opener.  '' has ${bf}${gt_name}${nf} pick it when the shortcut
                     opens, as with ${bf}${gt_name}${nf} ${bf}add${nf}; a code is kept whatever the
                     resource.

             ${bf}-x${nf}, ${bf}--exact${nf}
                     Match the keys of ${uf}keypath${nf} and ${uf}parent${nf} exactly one level
                     down.

   ${bf}rm${nf}
     ${bf}${gt_name}${nf} ${bf}rm${nf} [${bf}-x${nf}] [${bf}-r${nf}] ${uf}keypath${nf}
             Remove the shortcut at ${uf}keypath${nf}.  Its children are not removed but
             move up to its parent.  ${bf}${gt_name}${nf} first shows what will be removed or
             moved and asks for confirmation, reading the answer from standard
             input (so ‘print y | ${bf}${gt_name}${nf} rm ${uf}keypath${nf}’ works in scripts); any answer
             other than ${bf}y${nf}, or no answer, removes nothing and exits 1.  Several
             shortcuts at once (a comma-separated list of keypaths, or - to
             read them from standard input) are shown together and asked about
             once; none of them can be under another, and no two children can
             move up onto one name.  With ${bf}-${nf}, standard input holds the
             keypaths, so the answer is read from the terminal, and without
             one ${bf}${gt_name}${nf} ${bf}rm${nf} ${bf}-${nf} removes nothing.

             ${bf}-r${nf}, ${bf}--recursive${nf}
                     Remove every shortcut under it too.

   ${bf}show${nf}
     ${bf}${gt_name}${nf} ${bf}show${nf} [${bf}-x${nf}] ${uf}keypath${nf}
             Show everything about the shortcut at ${uf}keypath${nf}; several (a comma-
             separated list of keypaths, or - to read them from standard
             input) are shown in turn, a blank line between them.

   ${bf}tree${nf}
     ${bf}${gt_name}${nf} ${bf}tree${nf} [${bf}-x${nf}] [${uf}keypath${nf}]
             Display the shortcuts as a tree with the description, if any, of
             each shortcut, and its other names, if any, in parentheses after
             its main key.  With ${uf}keypath${nf}, start at that shortcut; ${bf}/${nf} is the top
             level.

   ${bf}check${nf}
     ${bf}${gt_name}${nf} ${bf}check${nf} [${bf}-x${nf}] [${uf}keypath${nf}]
             List the broken shortcuts, each by its keypath with what's wrong
             with it: each file or directory resource (an absolute path) that
             doesn't exist, an opener code with no opener, or a key in its
             ${uf}opens${nf} list that no child has.  URLs, with or without a scheme,
             relative paths (${bf}-R${nf}), which resolve wherever the shortcut is
             opened, and literals (${bf}-L${nf}) aren't checked.  With ${uf}keypath${nf}, check
             only that shortcut and those under it; ${bf}/${nf} is the top level.
             Nothing is changed; fix a shortcut with ${bf}${gt_name}${nf} ${bf}edit${nf} or remove it with
             ${bf}${gt_name}${nf} ${bf}rm${nf}.  Exits 0 whether or not any are broken.

   ${bf}find${nf}
     ${bf}${gt_name}${nf} ${bf}find${nf} ${uf}resource${nf} [${bf}-R${nf} | ${bf}-L${nf}]
             List the keypath of every shortcut with the resource ${uf}resource${nf}
             (one of its resources, if it has several), one per line.
             ${uf}resource${nf} is read as ${bf}${gt_name}${nf} ${bf}add${nf} reads it: a URL, or a path from the
             current directory (., file.txt, ../dir), so type it as you would
             to add it.  Only that very resource matches, never what is inside
             a directory; a path reached through a symlink matches the same
             file or directory, and google.com finds a shortcut saved as
             google.com before ${bf}${gt_name}${nf} ${bf}add${nf} gave a URL its https://.  Relative and
             literal shortcuts (${bf}${gt_name}${nf} ${bf}add${nf} ${bf}-R${nf}, ${bf}-L${nf}) aren't matched.  Exits 1 if no
             shortcut has it.

             ${bf}-R${nf}, ${bf}--relative${nf}
                     Match only relative shortcuts, by the path they store, as
                     typed to ${bf}${gt_name}${nf} ${bf}add${nf} ${bf}-R${nf} (build/).

             ${bf}-L${nf}, ${bf}--literal${nf}
                     Match only literal shortcuts, whose resource is exactly
                     ${uf}resource${nf} as typed to ${bf}${gt_name}${nf} ${bf}add${nf} ${bf}-L${nf}.

   ${bf}relocate${nf}
     ${bf}${gt_name}${nf} ${bf}relocate${nf} ${uf}old${nf} ${uf}new${nf}
             Point every resource that is ${uf}old${nf}, or a path or URL under it, at
             the same place under ${uf}new${nf}, in every shortcut that has one, as when
             a folder or a site moves (${bf}${gt_name}${nf} relocate ~/work ~/archive/work, ${bf}${gt_name}${nf}
             relocate https://old.example.com https://new.example.com).  ${uf}old${nf}
             and ${uf}new${nf} are read as ${bf}${gt_name}${nf} ${bf}add${nf} reads a resource, so a relative path
             names what it names in the current directory, and ${uf}old${nf} need not
             exist any more; a path reached through a symlink matches too, as
             for ${bf}${gt_name}${nf} ${bf}find${nf}, but a shortcut whose resource is itself a symlink
             into ${uf}old${nf} is left as it is.  ~/work matches ~/work/a but not
             ~/workshop.  A URL matches up to a '/', '?', '#' or the end, or a
             port when ${uf}old${nf} and ${uf}new${nf} are both just a scheme and host
             (https://old.example.com matches https://old.example.com:8080/x);
             its scheme and host match in any case, the rest exactly, and http
             never matches https.  Relative and literal shortcuts (${bf}${gt_name}${nf} ${bf}add${nf} ${bf}-R${nf},
             ${bf}-L${nf}) are left alone, and a path can't be relocated to a URL or the
             reverse.  ${bf}${gt_name}${nf} first shows each shortcut's resource as it is and as
             it will be, and asks for confirmation as ${bf}${gt_name}${nf} ${bf}rm${nf} does (print y | ${bf}${gt_name}${nf}
             relocate ${uf}old${nf} ${uf}new${nf}); every shortcut changes, or none, as one change
             for ${bf}${gt_name}${nf} ${bf}undo${nf}.  Exits 1 if no shortcut has such a resource.

   ${bf}opener${nf}
     ${bf}${gt_name}${nf} ${bf}opener${nf} [${bf}list${nf} | ${bf}set${nf} ${uf}code${nf} ${uf}command${nf} | ${bf}ext${nf} ${uf}extension${nf} {${uf}code${nf} | ${uf}''${nf}} | ${bf}scheme${nf}
             ${uf}scheme${nf} {${uf}code${nf} | ${uf}''${nf}} | ${bf}terminal${nf} ${uf}code${nf} {${bf}on${nf} | ${bf}off${nf}} | ${bf}rm${nf} ${uf}code${nf}]
             Manage openers, the commands that open resources, each named by a
             ${uf}code${nf}.  Without a command, ${bf}${gt_name}${nf} lists the openers and prompts for
             changes.  Built in are open (open \$@), vim (vim -p \$@), cd (cd
             \$@) and cdl (cd \$@ && ls -lh).  Your changes are saved in
             ${uf}\${XDG${nf}${bf}_${nf}${uf}CONFIG${nf}${bf}_${nf}${uf}HOME:-\$HOME/.config}/gt/openers.conf${nf}, which only ${bf}${gt_name}${nf}
             ${bf}opener${nf} should edit; it rewrites the file whole, listing any hand-
             added lines it removes, and keeps a line it can't read, which a
             newer ${bf}${gt_name}${nf} may have written.  A code may use letters, digits, '_',
             '.' and '-' (not first), and can't be n or terminal.

             ${bf}list${nf}
                     Show the openers, the extension and URL scheme mappings,
                     and the terminal openers; * marks your changes.

             ${bf}set${nf} ${uf}code${nf} ${uf}command${nf}
                     Add or change an opener.  ${bf}\$@${nf} in ${uf}command${nf} is replaced by
                     the resources, so quote ${uf}command${nf}.  Openers run in the
                     current shell, so one can chain shell commands:

                           ${bf}${gt_name}${nf} opener set proj 'cd \$@ && source .venv/bin/activate && nvim .'

                     ${uf}code${nf}${bf}-multi${nf} runs instead of ${uf}code${nf} when one call gives ${uf}code${nf}
                     several resources, and needs ${uf}code${nf} to exist.  Its command
                     may be ${bf}DISABLED${nf}, which makes ${uf}code${nf} refuse several
                     resources; no other opener may be DISABLED.  Built in:
                     cd-multi (open -a Finder \$@) and cdl-multi (DISABLED).

             ${bf}ext${nf} ${uf}extension${nf} {${uf}code${nf} | ${uf}''${nf}}
                     Have ${bf}${gt_name}${nf} pick ${uf}code${nf} for files ending in .${uf}extension${nf}; ''
                     removes your mapping.  Built in: csv → vim, txt → open,
                     md → open.  A shortcut whose opener ${bf}${gt_name}${nf} picks (no ${bf}-o${nf})
                     picks it when it opens, so it follows the change.

             ${bf}scheme${nf} ${uf}scheme${nf} {${uf}code${nf} | ${uf}''${nf}}
                     Have ${bf}${gt_name}${nf} pick ${uf}code${nf} for URLs starting with ${uf}scheme${nf}:
                     (https://..., mailto:...), whatever their path ends in;
                     '' removes your mapping.  A URL whose scheme isn't mapped
                     gets open.  Built in: http → open, https → open.  A
                     shortcut whose opener ${bf}${gt_name}${nf} picks follows the change, as
                     with ${bf}ext${nf}.

             ${bf}terminal${nf} ${uf}code${nf} {${bf}on${nf} | ${bf}off${nf}}
                     Mark or unmark ${uf}code${nf} as an opener that takes over the
                     terminal; those open after all others.  Built in: vim,
                     nvim.

             ${bf}rm${nf} ${uf}code${nf}
                     Remove an opener you added, with its -multi variant and
                     its place among the terminal openers, or put back a
                     built-in one you changed.  An opener that a shortcut,
                     extension mapping, or scheme mapping still uses is not
                     removed.

   ${bf}undo,${nf} ${bf}redo${nf}
     ${bf}${gt_name}${nf} ${bf}undo${nf} [${bf}-l${nf}]
     ${bf}${gt_name}${nf} ${bf}redo${nf}
             Take back the last change that ${bf}${gt_name}${nf} ${bf}add${nf}, ${bf}edit${nf}, ${bf}rm${nf}, ${bf}relocate${nf} or
             ${bf}opener${nf} made; run it again to take back the one before, up to the
             last 50 changes, newest first.  ${bf}${gt_name}${nf} ${bf}redo${nf} makes the last undone
             change again; a new change leaves nothing to redo.  Before each
             change, ${bf}${gt_name}${nf} saves the shortcuts and openers.conf under
             ${uf}\${XDG${nf}${bf}_${nf}${uf}STATE${nf}${bf}_${nf}${uf}HOME:-\$HOME/.local/state}/gt/${nf}, and an undo puts them
             back as they were then.  A whole interactive ${bf}${gt_name}${nf} ${bf}opener${nf} session is
             one change.  A change that fails partway, or is interrupted, is
             put back as it was, and there is nothing to undo; in an
             interactive ${bf}${gt_name}${nf} ${bf}opener${nf} session, only the step that failed.

             ${bf}-l${nf}, ${bf}--list${nf}
                     List the changes ${bf}${gt_name}${nf} ${bf}undo${nf} can take back, newest first:
                     when each was made, and its command.

   ${bf}help${nf}
     ${bf}${gt_name}${nf} ${bf}help${nf} [${uf}command${nf}], ${bf}${gt_name}${nf} ${bf}-h${nf}, ${bf}${gt_name}${nf} ${bf}--help${nf}
             Print this page, or only the part about ${uf}command${nf} (open for opening
             a keypath); ${bf}${gt_name}${nf} ${uf}command${nf} ${bf}-h${nf} does the same.

     ${bf}${gt_name}${nf} ${bf}-v${nf}, ${bf}${gt_name}${nf} ${bf}--version${nf}
             Print the version of ${bf}${gt_name}${nf}.

${bf}SETUP${nf}
     ${bf}${gt_name}${nf} is a zsh function, defined by a line in ${uf}~/.zshrc${nf}, where ${uf}dir${nf} is the
     folder its files are installed in:

           source ${uf}dir${nf}/init.zsh [${uf}name${nf}]

     The command is named ${uf}name${nf}, gt if none is given, and nothing else is
     defined under gt, so it can be installed alongside another gt
     (Graphite's, say); its messages, help and completion use that name.  The
     line can go before or after compinit.

${bf}COMPLETION${nf}
     The zsh completion completes commands, options, keys and option values
     with TAB.  Its group headings, and the value a field has now that ${bf}${gt_name}${nf} ${bf}edit${nf}
     shows in them (opener (now: vim)), appear only when zsh's descriptions
     format is set.  To turn them on, add this line to ${uf}~/.zshrc${nf}:

           zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'

     To turn them off, remove that line, or run:

           zstyle -d ':completion:*:descriptions' format

${bf}EXIT${nf} ${bf}STATUS${nf}
     The ${bf}${gt_name}${nf} utility exits with one of the following values; the error message
     says what went wrong:

     0       Success.
     1       ${bf}${gt_name}${nf} couldn't do it: the keypath matches no shortcut or several, a
             change was refused, an opener failed, or a file couldn't be read
             or written.
     2       Usage error: an unknown option, an option missing its value or
             given twice, or missing or extra arguments.

${bf}EXAMPLES${nf}
     In the folder holding your work files, add a shortcut to it named ‘work’,
     described as ‘my work folder’:

           \$ ${bf}${gt_name}${nf} add work . -d 'my work folder'

     In the folder holding file.txt, add a shortcut to it named ‘current’
     under ‘work’.  file.txt doesn't have to be in the work folder: ‘current’
     is under ‘work’ only in the shortcut tree.

           \$ ${bf}${gt_name}${nf} add current file.txt -u work

     Show the shortcuts under ‘work’.  ${bf}${gt_name}${nf} completes keys with TAB.

           \$ ${bf}${gt_name}${nf} tree work

     Rename ‘current’ to ‘latest’ and point it at file2.txt in the current
     folder.

           \$ ${bf}${gt_name}${nf} edit work/current -k latest -r file2.txt
GT_HELP_END
IFS= read -r -d '' 'GT_SYN_VAR' << GT_HELP_END
     ${bf}${gt_name}${nf} [${bf}-p${nf} | ${bf}-c${nf}] [${bf}-x${nf}] [${bf}--self${nf}] ${uf}keypath${nf} [${bf}.${nf}]
     ${bf}${gt_name}${nf} ${bf}-s${nf} [${bf}-c${nf}] [${bf}-x${nf}] [${bf}--self${nf}]
     ${bf}${gt_name}${nf} ${bf}add${nf} [${bf}-x${nf}] ${uf}key${nf} [${uf}resource${nf} [${bf}-i${nf} ${uf}resource${nf} ${uf}...${nf}] [${bf}-R${nf} | ${bf}-L${nf}]] [${bf}-a${nf} ${uf}names${nf}]
        [${bf}-u${nf} ${uf}parent${nf}] [${bf}-d${nf} ${uf}description${nf}] [${bf}-o${nf} ${uf}opener${nf}] [${bf}-O${nf} ${uf}opens${nf}]
     ${bf}${gt_name}${nf} ${bf}add${nf} [${bf}-x${nf}] ${uf}path${nf} [${bf}-i${nf} ${uf}resource${nf} ${uf}...${nf}] [${bf}-R${nf}] [${bf}-a${nf} ${uf}names${nf}] [${bf}-u${nf} ${uf}parent${nf}]
        [${bf}-d${nf} ${uf}description${nf}] [${bf}-o${nf} ${uf}opener${nf}] [${bf}-O${nf} ${uf}opens${nf}]
     ${bf}${gt_name}${nf} ${bf}edit${nf} [${bf}-x${nf}] ${uf}keypath${nf} [${bf}-k${nf} ${uf}key${nf}] [${bf}-a${nf} ${uf}names${nf}] [${bf}-A${nf} ${uf}names${nf}] [${bf}-r${nf} ${uf}resource${nf} ${uf}...${nf}
        [${bf}-R${nf} | ${bf}-L${nf}]] [${bf}-i${nf} ${uf}resource${nf} ${uf}...${nf}] [${bf}-e${nf} ${uf}resource${nf} ${uf}...${nf}] [${bf}-u${nf} ${uf}parent${nf}]
        [${bf}-d${nf} ${uf}description${nf}] [${bf}-o${nf} ${uf}opener${nf}] [${bf}-O${nf} ${uf}opens${nf}]
     ${bf}${gt_name}${nf} ${bf}rm${nf} [${bf}-x${nf}] [${bf}-r${nf}] ${uf}keypath${nf}
     ${bf}${gt_name}${nf} ${bf}show${nf} [${bf}-x${nf}] ${uf}keypath${nf}
     ${bf}${gt_name}${nf} ${bf}tree${nf} [${bf}-x${nf}] [${uf}keypath${nf}]
     ${bf}${gt_name}${nf} ${bf}check${nf} [${bf}-x${nf}] [${uf}keypath${nf}]
     ${bf}${gt_name}${nf} ${bf}find${nf} ${uf}resource${nf} [${bf}-R${nf} | ${bf}-L${nf}]
     ${bf}${gt_name}${nf} ${bf}relocate${nf} ${uf}old${nf} ${uf}new${nf}
     ${bf}${gt_name}${nf} ${bf}opener${nf} [${bf}list${nf} | ${bf}set${nf} ${uf}code${nf} ${uf}command${nf} | ${bf}ext${nf} ${uf}extension${nf} {${uf}code${nf} | ${uf}''${nf}} |
        ${bf}scheme${nf} ${uf}scheme${nf} {${uf}code${nf} | ${uf}''${nf}} | ${bf}terminal${nf} ${uf}code${nf} {${bf}on${nf} | ${bf}off${nf}} | ${bf}rm${nf} ${uf}code${nf}]
     ${bf}${gt_name}${nf} ${bf}undo${nf} [${bf}-l${nf}]
     ${bf}${gt_name}${nf} ${bf}redo${nf}
     ${bf}${gt_name}${nf} ${bf}help${nf} [${uf}command${nf}]
     ${bf}${gt_name}${nf} {${bf}-h${nf} | ${bf}--help${nf} | ${bf}-v${nf} | ${bf}--version${nf}}
GT_HELP_END
IFS= read -r -d '' 'GT_HELP[open]' << GT_HELP_END
     ${bf}${gt_name}${nf} [${bf}-p${nf} | ${bf}-c${nf}] [${bf}-x${nf}] [${bf}--self${nf}] ${uf}keypath${nf} [${bf}.${nf}]
     ${bf}${gt_name}${nf} ${bf}-s${nf} [${bf}-c${nf}] [${bf}-x${nf}] [${bf}--self${nf}]
             Open what the shortcut at ${uf}keypath${nf} opens: its own resources, or
             what its ${uf}opens${nf} list names (see ${bf}${gt_name}${nf} ${bf}add${nf} ${bf}-O${nf}), each shortcut with its
             own opener.  When one call gives an opener several resources (one
             shortcut's, or several shortcuts'), ${bf}${gt_name}${nf} runs its -multi variant if
             one is defined, so several cd shortcuts open in Finder (cd-multi)
             and several cdl shortcuts are refused (cdl-multi=DISABLED).  ${bf}${gt_name}${nf}
             warns if the working directory changed more than once in one
             call.  A comma-separated list of keypaths (${bf}${gt_name}${nf} work,mail) opens
             each of them in one call, as ${bf}${gt_name}${nf} would open it alone; a shortcut
             listed twice opens twice.  Every one is checked before any opens,
             so one that matches nothing or is empty opens nothing at all.
             ${bf}-p${nf}, ${bf}-c${nf}, ${bf}-x${nf} and ${bf}--self${nf} apply to each; a last ${bf}.${nf} or /. applies to
             its keypath alone (${bf}${gt_name}${nf} work,mail/.).

             ${bf}-p${nf}, ${bf}--preview${nf}
                     Show what would be opened, and with which opener, but
                     open nothing.

             ${bf}-c${nf}, ${bf}--copy${nf}
                     Copy the shortcut's own resources to the pasteboard, one
                     per line, instead of opening anything, whatever its ${uf}opens${nf}
                     list says, and print them.  A relative resource (see ${bf}${gt_name}${nf}
                     ${bf}add${nf} ${bf}-R${nf}) is copied as the full path it names from the
                     current directory.

             ${bf}-s${nf}, ${bf}--secure${nf}
                     Read the ${uf}keypath${nf} (or a list of them) at a prompt, without
                     showing it as you type, so onlookers don't see which
                     shortcut you open; typed in, it stays out of the shell
                     history too.  ${bf}-c${nf}, ${bf}-x${nf}, ${bf}--self${nf} and a last ${bf}.${nf} work on the
                     command line or typed in.  ${bf}${gt_name}${nf} then prints nothing when it
                     opens and one line that says nothing about the shortcut
                     when it can't; what the opener itself shows (a directory,
                     a browser, an editor) is up to the opener.  It can't be
                     given a ${uf}keypath${nf} argument or ${bf}-p${nf}.

             ${bf}-x${nf}, ${bf}--exact${nf}
                     Match each key of ${uf}keypath${nf} exactly one level down.

             ${bf}--self${nf}, or ${bf}.${nf} after ${uf}keypath${nf} (${bf}${gt_name}${nf} work .)
                     Open only the shortcut's own resources, whatever its
                     ${uf}opens${nf} list says.
GT_HELP_END
IFS= read -r -d '' 'GT_HELP[add]' << GT_HELP_END
     ${bf}${gt_name}${nf} ${bf}add${nf} [${bf}-x${nf}] ${uf}key${nf} [${uf}resource${nf} [${bf}-i${nf} ${uf}resource${nf} ${uf}...${nf}] [${bf}-R${nf} | ${bf}-L${nf}]] [${bf}-a${nf} ${uf}names${nf}] [${bf}-u${nf}
             ${uf}parent${nf}] [${bf}-d${nf} ${uf}description${nf}] [${bf}-o${nf} ${uf}opener${nf}] [${bf}-O${nf} ${uf}opens${nf}]
     ${bf}${gt_name}${nf} ${bf}add${nf} [${bf}-x${nf}] ${uf}path${nf} [${bf}-i${nf} ${uf}resource${nf} ${uf}...${nf}] [${bf}-R${nf}] [${bf}-a${nf} ${uf}names${nf}] [${bf}-u${nf} ${uf}parent${nf}] [${bf}-d${nf}
             ${uf}description${nf}] [${bf}-o${nf} ${uf}opener${nf}] [${bf}-O${nf} ${uf}opens${nf}]
             Add a shortcut named ${uf}key${nf} for ${uf}resource${nf}: a file path, directory
             path, or URL.  With no ${uf}resource${nf}, the shortcut is empty, as a
             parent for others.  More go in with ${bf}-i${nf}, and the shortcut opens
             them all together with its one opener (${bf}${gt_name}${nf} add news nytimes.com -i
             bbc.co.uk), so one with a -multi variant runs it.  A path is
             saved as an absolute path, so a relative one (., file.txt,
             ../dir) names what it names in the current directory, and the
             shortcut works from anywhere.  A URL without its scheme
             (google.com) is saved with https:// in front, and a bare IPv4
             address (10.0.0.1, 10.0.0.1:8080/x) with http://, and ${bf}${gt_name}${nf} says so;
             give a file that isn't there yet as a path (./todo.txt).  Given
             only a ${uf}path${nf} (one with a / in it, or . or ..), ${bf}${gt_name}${nf} ${bf}add${nf} names the
             shortcut after the path's last name: ${bf}${gt_name}${nf} add . in ~/w/brew adds
             brew for ~/w/brew, and ${bf}${gt_name}${nf} add ./notes.md -i ./todo.md adds
             notes.md (with ${bf}-R${nf}, the last name of the path as typed).  Any
             other word without a / is a ${uf}key${nf}; a URL, a literal, or a last name
             that can't be a key (.config, a command word) needs one given.

             ${bf}-i${nf}, ${bf}--include${nf} ${uf}resource${nf}
                     Add another ${uf}resource${nf} after the first, read the same way;
                     give it once for each (as ${bf}${gt_name}${nf} ${bf}edit${nf} ${bf}-i${nf} does).  None can be
                     given twice.

             ${bf}-a${nf}, ${bf}--add-name${nf} ${uf}names${nf}
                     Give the shortcut other names besides its ${uf}key${nf}, one or a
                     comma-separated list (${bf}${gt_name}${nf} add hotmail hotmail.com -a
                     hot,outlook), as ${bf}${gt_name}${nf} ${bf}edit${nf} ${bf}-a${nf} does.

             ${bf}-R${nf}, ${bf}--relative${nf}
                     Save ${uf}resource${nf} (each of them) as a path relative to
                     wherever you are when the shortcut opens (${bf}${gt_name}${nf} add build
                     build/ -R).  It is saved as typed and resolved from the
                     current directory each time the shortcut opens, which is
                     also when its opener is picked: if it isn't there, ${bf}${gt_name}${nf}
                     says so and opens nothing (${bf}-p${nf} warns), unless the opener
                     was set with ${bf}-o${nf}.  It can't be absolute, and is never read
                     as a URL: notes.md is the file notes.md.  ${bf}show${nf} and ${bf}tree${nf}
                     mark it relative.

             ${bf}-L${nf}, ${bf}--literal${nf}
                     Save ${uf}resource${nf} (each of them) exactly as typed, and hand
                     it to its opener as typed: it is never read as a path,
                     gets no scheme, and isn't checked to exist (${bf}${gt_name}${nf} add box
                     'me@box.lan' -L -o myssh).  With a scheme (ssh://box),
                     its opener is picked by the scheme, as for a URL; without
                     one, give it with ${bf}-o${nf}.  A digit after the colon is a port,
                     not a scheme: box:22 needs ${bf}-o${nf}.  An opener built on open
                     (open -a Safari) reads a literal with no scheme as a file
                     in the current directory, so 10.0.0.1 fails as a missing
                     file: give a host or address to such an opener as a URL,
                     without ${bf}-L${nf} (${bf}${gt_name}${nf} add box 10.0.0.1 saves http://10.0.0.1) or
                     as a literal with its scheme.  ${bf}show${nf} and ${bf}tree${nf} mark it
                     literal.

             ${bf}-u${nf}, ${bf}--under${nf} ${uf}parent${nf}
                     Put the shortcut under the shortcut at the keypath ${uf}parent${nf}
                     (work/cur, or 'work cur'); ${bf}/${nf} is the top level.

             ${bf}-d${nf}, ${bf}--description${nf} ${uf}description${nf}
                     Describe the shortcut.

             ${bf}-o${nf}, ${bf}--opener${nf} ${uf}opener${nf}
                     How to open the resource: an opener code that ${bf}${gt_name}${nf} ${bf}opener${nf}
                     ${bf}list${nf} lists; any other code is refused.  Without ${bf}-o${nf}, or
                     with ${bf}-o${nf} '', ${bf}${gt_name}${nf} picks the opener each time the shortcut
                     opens, for the resource type (directory → cd;
                     extensionless or executable file → vim; other file →
                     extension lookup; URL → scheme lookup); a file or
                     directory that isn't there opens nothing (${bf}-p${nf} warns).
                     Several resources must all pick the same opener, else
                     give it with ${bf}-o${nf}.  Messages mark a picked opener (auto).

             ${bf}-O${nf}, ${bf}--opens${nf} ${uf}opens${nf}
                     What ${bf}${gt_name}${nf} ${uf}keypath${nf} opens: a comma-separated list of the
                     shortcut's first-level children, by any of their names,
                     and ${bf}.${nf} for the shortcut itself, opened in that order
                     (-O .,notes,repo).  Each child opens what its own list
                     says.  A key listed twice opens twice (${bf}${gt_name}${nf} warns), and a
                     key with no such child fails when opening.  Without ${bf}-O${nf},
                     or with ${bf}-O${nf} ${bf}.${nf} or ${bf}-O${nf} '', the shortcut opens just itself.

             ${bf}-x${nf}, ${bf}--exact${nf}
                     Match the keys of ${uf}parent${nf} exactly one level down.
GT_HELP_END
IFS= read -r -d '' 'GT_HELP[edit]' << GT_HELP_END
     ${bf}${gt_name}${nf} ${bf}edit${nf} [${bf}-x${nf}] ${uf}keypath${nf} [${bf}-k${nf} ${uf}key${nf}] [${bf}-a${nf} ${uf}names${nf}] [${bf}-A${nf} ${uf}names${nf}] [${bf}-r${nf} ${uf}resource${nf} ${uf}...${nf} [${bf}-R${nf}
             | ${bf}-L${nf}]] [${bf}-i${nf} ${uf}resource${nf} ${uf}...${nf}] [${bf}-e${nf} ${uf}resource${nf} ${uf}...${nf}] [${bf}-u${nf} ${uf}parent${nf}] [${bf}-d${nf}
             ${uf}description${nf}] [${bf}-o${nf} ${uf}opener${nf}] [${bf}-O${nf} ${uf}opens${nf}]
             Change the shortcut at ${uf}keypath${nf}: give at least one option.  ${bf}-r${nf},
             ${bf}-R${nf}, ${bf}-L${nf}, ${bf}-u${nf}, ${bf}-d${nf}, ${bf}-o${nf} and ${bf}-O${nf} take what they take for ${bf}${gt_name}${nf} ${bf}add${nf}; ''
             given to ${bf}-r${nf}, ${bf}-d${nf}, ${bf}-o${nf} or ${bf}-O${nf} clears that field, as if the shortcut
             had been added without it.  ${bf}-r${nf}, ${bf}-i${nf} and ${bf}-e${nf} may each be given
             several times, one ${uf}resource${nf} each.  Several shortcuts at once (a
             comma-separated list of keypaths, or - to read them from standard
             input) take only ${bf}-u${nf}, ${bf}-d${nf}, ${bf}-o${nf} and ${bf}-O${nf} ''; with ${bf}-u${nf}, none of them can
             be under another, and no two can share a name.

             ${bf}-k${nf}, ${bf}--key${nf} ${uf}key${nf}
                     Change the shortcut's main key to ${uf}key${nf}; its other names
                     stay.  If ${uf}key${nf} is one of its other names, the two swap:
                     ${uf}key${nf} becomes the main key and the old main key another
                     name.

             ${bf}-a${nf}, ${bf}--add-name${nf} ${uf}names${nf}
                     Give the shortcut other names, one or a comma-separated
                     list (${bf}${gt_name}${nf} edit hotmail -a hot,outlook); each matches it in
                     a keypath just as its main key does.  The names are kept
                     in the name of the shortcut's directory (main,other,...),
                     so they move, change, and go with the shortcut.  No two
                     shortcuts under the same parent may share a name.

             ${bf}-A${nf}, ${bf}--remove-name${nf} ${uf}names${nf}
                     Remove other names, one or a comma-separated list.  Given
                     with ${bf}-a${nf}, they are removed first.  The main key can't be
                     removed; change it with ${bf}-k${nf}.

             ${bf}-r${nf}, ${bf}--resource${nf} ${uf}resource${nf}
                     Replace the resources with the ones given, saved as with
                     ${bf}${gt_name}${nf} ${bf}add${nf} (${bf}-R${nf} for relative paths, ${bf}-L${nf} for literals); '' alone
                     clears them.  It can't go with ${bf}-i${nf} or ${bf}-e${nf}.

             ${bf}-i${nf}, ${bf}--include${nf} ${uf}resource${nf}
                     Add ${uf}resource${nf} after the shortcut's others, read as they
                     were: as typed for literals, relative for relative paths,
                     else as ${bf}${gt_name}${nf} ${bf}add${nf} reads it.  One it already has, matched as
                     for ${bf}-e${nf}, is refused.

             ${bf}-e${nf}, ${bf}--exclude${nf} ${uf}resource${nf}
                     Remove ${uf}resource${nf}, read as for ${bf}-i${nf} and matched as ${bf}${gt_name}${nf} ${bf}find${nf}
                     matches (google.com is https://google.com).  One it
                     doesn't have is refused.  Given with ${bf}-i${nf}, it is removed
                     first.

             ${bf}-u${nf}, ${bf}--under${nf} ${uf}parent${nf}
                     Move the shortcut, with everything under it, under the
                     shortcut at ${uf}parent${nf}, or to the top level with ${bf}/${nf}.

             ${bf}-o${nf}, ${bf}--opener${nf} ${uf}opener${nf}
                     Change the opener.  '' has ${bf}${gt_name}${nf} pick it when the shortcut
                     opens, as with ${bf}${gt_name}${nf} ${bf}add${nf}; a code is kept whatever the
                     resource.

             ${bf}-x${nf}, ${bf}--exact${nf}
                     Match the keys of ${uf}keypath${nf} and ${uf}parent${nf} exactly one level
                     down.
GT_HELP_END
IFS= read -r -d '' 'GT_HELP[rm]' << GT_HELP_END
     ${bf}${gt_name}${nf} ${bf}rm${nf} [${bf}-x${nf}] [${bf}-r${nf}] ${uf}keypath${nf}
             Remove the shortcut at ${uf}keypath${nf}.  Its children are not removed but
             move up to its parent.  ${bf}${gt_name}${nf} first shows what will be removed or
             moved and asks for confirmation, reading the answer from standard
             input (so ‘print y | ${bf}${gt_name}${nf} rm ${uf}keypath${nf}’ works in scripts); any answer
             other than ${bf}y${nf}, or no answer, removes nothing and exits 1.  Several
             shortcuts at once (a comma-separated list of keypaths, or - to
             read them from standard input) are shown together and asked about
             once; none of them can be under another, and no two children can
             move up onto one name.  With ${bf}-${nf}, standard input holds the
             keypaths, so the answer is read from the terminal, and without
             one ${bf}${gt_name}${nf} ${bf}rm${nf} ${bf}-${nf} removes nothing.

             ${bf}-r${nf}, ${bf}--recursive${nf}
                     Remove every shortcut under it too.
GT_HELP_END
IFS= read -r -d '' 'GT_HELP[show]' << GT_HELP_END
     ${bf}${gt_name}${nf} ${bf}show${nf} [${bf}-x${nf}] ${uf}keypath${nf}
             Show everything about the shortcut at ${uf}keypath${nf}; several (a comma-
             separated list of keypaths, or - to read them from standard
             input) are shown in turn, a blank line between them.
GT_HELP_END
IFS= read -r -d '' 'GT_HELP[tree]' << GT_HELP_END
     ${bf}${gt_name}${nf} ${bf}tree${nf} [${bf}-x${nf}] [${uf}keypath${nf}]
             Display the shortcuts as a tree with the description, if any, of
             each shortcut, and its other names, if any, in parentheses after
             its main key.  With ${uf}keypath${nf}, start at that shortcut; ${bf}/${nf} is the top
             level.
GT_HELP_END
IFS= read -r -d '' 'GT_HELP[check]' << GT_HELP_END
     ${bf}${gt_name}${nf} ${bf}check${nf} [${bf}-x${nf}] [${uf}keypath${nf}]
             List the broken shortcuts, each by its keypath with what's wrong
             with it: each file or directory resource (an absolute path) that
             doesn't exist, an opener code with no opener, or a key in its
             ${uf}opens${nf} list that no child has.  URLs, with or without a scheme,
             relative paths (${bf}-R${nf}), which resolve wherever the shortcut is
             opened, and literals (${bf}-L${nf}) aren't checked.  With ${uf}keypath${nf}, check
             only that shortcut and those under it; ${bf}/${nf} is the top level.
             Nothing is changed; fix a shortcut with ${bf}${gt_name}${nf} ${bf}edit${nf} or remove it with
             ${bf}${gt_name}${nf} ${bf}rm${nf}.  Exits 0 whether or not any are broken.
GT_HELP_END
IFS= read -r -d '' 'GT_HELP[find]' << GT_HELP_END
     ${bf}${gt_name}${nf} ${bf}find${nf} ${uf}resource${nf} [${bf}-R${nf} | ${bf}-L${nf}]
             List the keypath of every shortcut with the resource ${uf}resource${nf}
             (one of its resources, if it has several), one per line.
             ${uf}resource${nf} is read as ${bf}${gt_name}${nf} ${bf}add${nf} reads it: a URL, or a path from the
             current directory (., file.txt, ../dir), so type it as you would
             to add it.  Only that very resource matches, never what is inside
             a directory; a path reached through a symlink matches the same
             file or directory, and google.com finds a shortcut saved as
             google.com before ${bf}${gt_name}${nf} ${bf}add${nf} gave a URL its https://.  Relative and
             literal shortcuts (${bf}${gt_name}${nf} ${bf}add${nf} ${bf}-R${nf}, ${bf}-L${nf}) aren't matched.  Exits 1 if no
             shortcut has it.

             ${bf}-R${nf}, ${bf}--relative${nf}
                     Match only relative shortcuts, by the path they store, as
                     typed to ${bf}${gt_name}${nf} ${bf}add${nf} ${bf}-R${nf} (build/).

             ${bf}-L${nf}, ${bf}--literal${nf}
                     Match only literal shortcuts, whose resource is exactly
                     ${uf}resource${nf} as typed to ${bf}${gt_name}${nf} ${bf}add${nf} ${bf}-L${nf}.
GT_HELP_END
IFS= read -r -d '' 'GT_HELP[relocate]' << GT_HELP_END
     ${bf}${gt_name}${nf} ${bf}relocate${nf} ${uf}old${nf} ${uf}new${nf}
             Point every resource that is ${uf}old${nf}, or a path or URL under it, at
             the same place under ${uf}new${nf}, in every shortcut that has one, as when
             a folder or a site moves (${bf}${gt_name}${nf} relocate ~/work ~/archive/work, ${bf}${gt_name}${nf}
             relocate https://old.example.com https://new.example.com).  ${uf}old${nf}
             and ${uf}new${nf} are read as ${bf}${gt_name}${nf} ${bf}add${nf} reads a resource, so a relative path
             names what it names in the current directory, and ${uf}old${nf} need not
             exist any more; a path reached through a symlink matches too, as
             for ${bf}${gt_name}${nf} ${bf}find${nf}, but a shortcut whose resource is itself a symlink
             into ${uf}old${nf} is left as it is.  ~/work matches ~/work/a but not
             ~/workshop.  A URL matches up to a '/', '?', '#' or the end, or a
             port when ${uf}old${nf} and ${uf}new${nf} are both just a scheme and host
             (https://old.example.com matches https://old.example.com:8080/x);
             its scheme and host match in any case, the rest exactly, and http
             never matches https.  Relative and literal shortcuts (${bf}${gt_name}${nf} ${bf}add${nf} ${bf}-R${nf},
             ${bf}-L${nf}) are left alone, and a path can't be relocated to a URL or the
             reverse.  ${bf}${gt_name}${nf} first shows each shortcut's resource as it is and as
             it will be, and asks for confirmation as ${bf}${gt_name}${nf} ${bf}rm${nf} does (print y | ${bf}${gt_name}${nf}
             relocate ${uf}old${nf} ${uf}new${nf}); every shortcut changes, or none, as one change
             for ${bf}${gt_name}${nf} ${bf}undo${nf}.  Exits 1 if no shortcut has such a resource.
GT_HELP_END
IFS= read -r -d '' 'GT_HELP[opener]' << GT_HELP_END
     ${bf}${gt_name}${nf} ${bf}opener${nf} [${bf}list${nf} | ${bf}set${nf} ${uf}code${nf} ${uf}command${nf} | ${bf}ext${nf} ${uf}extension${nf} {${uf}code${nf} | ${uf}''${nf}} | ${bf}scheme${nf}
             ${uf}scheme${nf} {${uf}code${nf} | ${uf}''${nf}} | ${bf}terminal${nf} ${uf}code${nf} {${bf}on${nf} | ${bf}off${nf}} | ${bf}rm${nf} ${uf}code${nf}]
             Manage openers, the commands that open resources, each named by a
             ${uf}code${nf}.  Without a command, ${bf}${gt_name}${nf} lists the openers and prompts for
             changes.  Built in are open (open \$@), vim (vim -p \$@), cd (cd
             \$@) and cdl (cd \$@ && ls -lh).  Your changes are saved in
             ${uf}\${XDG${nf}${bf}_${nf}${uf}CONFIG${nf}${bf}_${nf}${uf}HOME:-\$HOME/.config}/gt/openers.conf${nf}, which only ${bf}${gt_name}${nf}
             ${bf}opener${nf} should edit; it rewrites the file whole, listing any hand-
             added lines it removes, and keeps a line it can't read, which a
             newer ${bf}${gt_name}${nf} may have written.  A code may use letters, digits, '_',
             '.' and '-' (not first), and can't be n or terminal.

             ${bf}list${nf}
                     Show the openers, the extension and URL scheme mappings,
                     and the terminal openers; * marks your changes.

             ${bf}set${nf} ${uf}code${nf} ${uf}command${nf}
                     Add or change an opener.  ${bf}\$@${nf} in ${uf}command${nf} is replaced by
                     the resources, so quote ${uf}command${nf}.  Openers run in the
                     current shell, so one can chain shell commands:

                           ${bf}${gt_name}${nf} opener set proj 'cd \$@ && source .venv/bin/activate && nvim .'

                     ${uf}code${nf}${bf}-multi${nf} runs instead of ${uf}code${nf} when one call gives ${uf}code${nf}
                     several resources, and needs ${uf}code${nf} to exist.  Its command
                     may be ${bf}DISABLED${nf}, which makes ${uf}code${nf} refuse several
                     resources; no other opener may be DISABLED.  Built in:
                     cd-multi (open -a Finder \$@) and cdl-multi (DISABLED).

             ${bf}ext${nf} ${uf}extension${nf} {${uf}code${nf} | ${uf}''${nf}}
                     Have ${bf}${gt_name}${nf} pick ${uf}code${nf} for files ending in .${uf}extension${nf}; ''
                     removes your mapping.  Built in: csv → vim, txt → open,
                     md → open.  A shortcut whose opener ${bf}${gt_name}${nf} picks (no ${bf}-o${nf})
                     picks it when it opens, so it follows the change.

             ${bf}scheme${nf} ${uf}scheme${nf} {${uf}code${nf} | ${uf}''${nf}}
                     Have ${bf}${gt_name}${nf} pick ${uf}code${nf} for URLs starting with ${uf}scheme${nf}:
                     (https://..., mailto:...), whatever their path ends in;
                     '' removes your mapping.  A URL whose scheme isn't mapped
                     gets open.  Built in: http → open, https → open.  A
                     shortcut whose opener ${bf}${gt_name}${nf} picks follows the change, as
                     with ${bf}ext${nf}.

             ${bf}terminal${nf} ${uf}code${nf} {${bf}on${nf} | ${bf}off${nf}}
                     Mark or unmark ${uf}code${nf} as an opener that takes over the
                     terminal; those open after all others.  Built in: vim,
                     nvim.

             ${bf}rm${nf} ${uf}code${nf}
                     Remove an opener you added, with its -multi variant and
                     its place among the terminal openers, or put back a
                     built-in one you changed.  An opener that a shortcut,
                     extension mapping, or scheme mapping still uses is not
                     removed.
GT_HELP_END
IFS= read -r -d '' 'GT_HELP[undo]' << GT_HELP_END
     ${bf}${gt_name}${nf} ${bf}undo${nf} [${bf}-l${nf}]
     ${bf}${gt_name}${nf} ${bf}redo${nf}
             Take back the last change that ${bf}${gt_name}${nf} ${bf}add${nf}, ${bf}edit${nf}, ${bf}rm${nf}, ${bf}relocate${nf} or
             ${bf}opener${nf} made; run it again to take back the one before, up to the
             last 50 changes, newest first.  ${bf}${gt_name}${nf} ${bf}redo${nf} makes the last undone
             change again; a new change leaves nothing to redo.  Before each
             change, ${bf}${gt_name}${nf} saves the shortcuts and openers.conf under
             ${uf}\${XDG${nf}${bf}_${nf}${uf}STATE${nf}${bf}_${nf}${uf}HOME:-\$HOME/.local/state}/gt/${nf}, and an undo puts them
             back as they were then.  A whole interactive ${bf}${gt_name}${nf} ${bf}opener${nf} session is
             one change.  A change that fails partway, or is interrupted, is
             put back as it was, and there is nothing to undo; in an
             interactive ${bf}${gt_name}${nf} ${bf}opener${nf} session, only the step that failed.

             ${bf}-l${nf}, ${bf}--list${nf}
                     List the changes ${bf}${gt_name}${nf} ${bf}undo${nf} can take back, newest first:
                     when each was made, and its command.
GT_HELP_END
GT_HELP[redo]=${GT_HELP[undo]}
IFS= read -r -d '' 'GT_HELP[help]' << GT_HELP_END
     ${bf}${gt_name}${nf} ${bf}help${nf} [${uf}command${nf}], ${bf}${gt_name}${nf} ${bf}-h${nf}, ${bf}${gt_name}${nf} ${bf}--help${nf}
             Print this page, or only the part about ${uf}command${nf} (open for opening
             a keypath); ${bf}${gt_name}${nf} ${uf}command${nf} ${bf}-h${nf} does the same.

     ${bf}${gt_name}${nf} ${bf}-v${nf}, ${bf}${gt_name}${nf} ${bf}--version${nf}
             Print the version of ${bf}${gt_name}${nf}.
GT_HELP_END
return 0
