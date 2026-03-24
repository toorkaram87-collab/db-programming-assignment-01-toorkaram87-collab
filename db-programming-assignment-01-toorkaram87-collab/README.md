[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/WpwJBxZy)
# (PROG1340A) DB Programming Assignment 1 - Atomic Music Inc

<!-- markdownlint-disable MD007 -->
<!-- markdownlint-disable MD029 -->

<p align="center">
  <img src="./IMG/atomic-music-ban.webp" width=90%/>
</p>

## Github Creation / Initialization

1. Accept the GITHUB Classroom Assignment via the **Invitation URL** (provided via BrightSpace).  All work for this assignment must be submitted via Commits / Pushes to this accepted/cloned repository. **No substitutions will be accepted.**
2. Add an appropriate .gitignore file for this repository.
3. Create a **new Visual Studio Solution for a Console Application in .NET** (use the appropriate configuration as demonstrated within our in-class demos).  Name this project **dbp2026AtomicMusicIncAssignment**.
4. Ensure you configure your project with the correct NuGet packages (using latest Stable & Compatible versions) to support:

  - ADO.NET support for SQL Server (Legacy)
  - .NET Configuration Manager (Legacy)
  - Spectre Console

5. Make sure that you commit and push regularly.  **I will not accept any code that was sent to me in any other form than pushing to the repository that you created..ie:  slack, email, brightspace, etc.  If the code is not in this Github repository then it will not be marked.**

## General Instructions

Using the provided walkthru video, build the application shown in using the specs below to guide your design and implementation:

### Setup

1. Execute the `AtomicMusicDB.sql` file to create the database.

2. Within your **`Program.cs`** file, ensure to add Authoring Comments as previously demonstrated.

2. Within your **`Program`** class, create a static **GetData** method that accepts a **string** parameter called **sql** and returns a **DataTable**.

3. Within your **`Program`**  class, create static methods for which return void and take no parameters named:

  - *`ShowArtistDetails`*
  - *`ShowAlbumDetails`*
  - *`ShowTrackDetails`*

4. Ensure you application allows for the ADO.NET configuration to be retrieved from a flexible configuration file (and define one appropriate to the provided DB Script)

### Execution of `Main(...)`

Create a menu prompt system that allows the user to make selections (based upon those demonstrated within the walkthru video), and invokes the correct user-specified action(s).  Once these action(s) have been performed, the application should return to the menu prompt system (and allow for the next action).

If any errors occur within the execution of the program, ensure that you have the appropriate error handling framework in place to manage this within `Main(...)`.  These issues should be managed as one of two types: **Sql-Related** errors should be managed separately from all other types of errors.  
If a Sql-Related error is identified, it should have the Error Message:
  
  - ***Database-related Error: (`and the error details`)***

All other errors should have the Error Message:

  - ***General Error: (`and the error details`)***

### Show Artist Details

This will invoke the correct method defined above, which will show all available Artists from the Data Source (as well as the ## of Albums that they have).   Ensure the top Banner of Artist statistics (for overall number of Artists) is also present.

Pay attention to the formatting, and ensure that the content is displayed in the same format (within a Table, using the demonstrated styling).

### Show Album Details

This will invoke the correct method defined above, which will show all available Albums from the Data Source (with the Artist Name, Album Title, Release Date as well as the Track Count and overall Album Length).  All albums should be displayed.  Ensure the top Banner of Album statistics (for overall number of Albums and Duration) is also present.

Pay attention to the formatting, and ensure that the content is displayed in the same format (within a Table, using the demonstrated styling).

### Show Track Details

This will invoke the correct method defined above, which will show all available Tracks from the Data Source (with the Artist Name, Album Title, Track #, Track Name as well as the Track Length and Track Price).   Ensure the top Banner of Track statistics (for overall number of Tracks, Albums, Artists and Value) is also present.

Pay attention to the formatting, and ensure that the content is displayed in the same format (within a Table, using the demonstrated styling).

### Terminating the Application

Once complete performing their actions, the user will be able to terminate the application via the Quit option from the Menu Prompt System.  Ensure that you recreate the Prompts for application starting / ending (as they are demonstrated).

### SQL

Any and all SQL that is consumed within your application should be pre-written (and pre-tested) within a `.SQL` file (or several) that are then saved within your repository (at the appropriate location).
