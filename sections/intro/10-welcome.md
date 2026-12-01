# Welcome To The Course

Welcome, and thank you for joining. This course answers three questions that every Git user asks sooner or later: how do I take back a change I have not committed, how do I undo a commit, and how do I get back a commit I thought was gone? You will run every command yourself on a practice machine, and you will see the real output of each one.

This page tells you who the course is for, what you will be able to do, and how the course works. Read it once before you start. It takes about five minutes.

## Who this course is for

This course is for people who have taken the earlier Git Fundamentals courses, or who already use Git for everyday work. You should be able to make commits, read `git status` and `git log`, and use the staging area. You do not need to be a programmer. The course explains every new Git term the first time it appears.

The course is part of the Git Fundamentals track. At the end of the whole track, you can track a project with Git, work on branches, merge them, fix your own mistakes and send your work to a shared server. This part is about fixing your own mistakes.

## What you will be able to do

When you finish this course, you will be able to:

- Discard changes in your files and take files out of the staging area, without touching what you want to keep.
- Fix the message or the content of your last commit.
- Undo a commit with `git revert` or `git reset`, and choose the right one for shared and local commits.
- Find commits that seem lost in the reflog and bring them back.

## Words you will see

A few words come back on almost every page. The course uses the real Git terms, because these are the words you meet in Git's output, in its help pages and in other people's projects.

- **Working tree:** the files in your project folder, as you see and edit them.
- **Staging area:** the list of changes Git puts into the next commit. `git add` puts a change there.
- **Commit:** a saved snapshot of the files in a repository, with a message, an author and a date.
- **Branch:** a name that points at a commit, such as `main`. Each new commit moves it forward.

Each module defines the other terms it needs when they first appear.

## The examples

The examples use a few small, made-up projects with short names: `shuttle`, `rover`, `lander`, `comet` and `beacon`. The people who make commits in the examples have made-up names too, such as Nova Reyes and Kai Okafor. The names have no technical meaning. They are just easy to tell apart in a command or in Git's output.

In a lab, the project folder gets a number at the end, for example `shuttle-133-010-01-01`, so that each lab has its own folder.

## How the course is laid out

The course has one section with a short introduction and a few modules. Each module covers one topic. A module has four kinds of pages. The landing page lists the goals, what you should know first and the order of the parts. The parts do the real teaching, one idea per part. A graded lab comes right after the part it practises. The summary page closes the module and repeats the key ideas.

Each module comes with a playground. A playground is a private, ungraded practice machine that runs on your computer. It is a small Linux virtual machine (a complete computer simulated by a program on your real computer) with Git already installed. You use it to follow the hands-on steps in the parts. Labs run in their own separate machine, so you can try things in the playground without any risk to your lab score.

## How to read a page

Each part reads like a short chapter of a book. It opens with the problem it solves, explains how Git handles it, and then shows it on the playground. You run each command yourself and compare your output with the output on the page. Allow about 15 minutes per part, including the hands-on steps.

Each part ends with a "Common pitfalls" box. It lists the mistakes people make most often with that topic. Read it carefully, because the labs check exactly these details.

When you reach a lab, try to solve the task on your own first. The task says what you start with, what to do and how you know you are done. The platform checks your work when you submit. Open the solution only when you are done or truly stuck.

Ready? The next page shows you how to set up your machine for the course.
