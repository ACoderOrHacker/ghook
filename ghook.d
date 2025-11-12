#!/usr/bin/env rdmd

import std;

enum GHOOK_VERSION = "0.1.0";

void setHooks(string workingDir, string hooksDir)
{
    auto status = execute([
        "git", "--git-dir=" ~ buildPath(workingDir, ".git"), "config", "core.hooksPath",
        hooksDir
    ]);

    if (status.status != 0)
    {
        writeln("error: run failed");
        writeln("detail output: ");
        writeln(status.output);
    }
}

int main(string[] args)
{
    if (args.length == 1) /* no arguments */
    {
        writeln("type `ghook help` to get more information");
        return 1;
    }

    string command = args[1];
    if (command == "help") /* command `help` */
    {
        writeln(
            "ghook, a simple git hooks manager\n" ~
                "version " ~ GHOOK_VERSION ~ "\n" ~
                "usage: ghook [help | version | install | uninstall] args...\n" ~
                "commands: \n" ~
                "    help:         display help information about ghook\n" ~
                "    version:      diplay help information about ghook\n" ~
                "    install:      install .ghook hooks for git repository\n" ~
                "        <working-dir>: the working directory\n" ~
                "    uninstall:    uninstall .ghook hooks for git repository\n" ~
                "        <working-dir>: the working directory\n"
        );

        return 0;
    }
    else if (command == "version") /* command `version` */
    {
        writeln(GHOOK_VERSION);
        return 0;
    }
    else if (command == "install") /* command `install` */
    {
        string workingDir = getcwd();
        if (args.length > 2)
        {
            workingDir = args[2];
        }
        setHooks(workingDir, buildPath(workingDir, ".ghook"));
        return 0;
    }
    else if (command == "uninstall") /* command `uninstall` */
    {
        string workingDir = getcwd();
        if (args.length > 2)
        {
            workingDir = args[2];
        }
        setHooks(workingDir, buildPath(workingDir, ".git", "hooks"));
        return 0;
    }
    else /* unknown command */
    {
        writeln("error: unknown command");
        return 1;
    }

    return 0;
}
