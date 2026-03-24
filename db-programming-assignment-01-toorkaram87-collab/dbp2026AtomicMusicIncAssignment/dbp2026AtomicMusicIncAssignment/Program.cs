using System;
using System.Data;
using System.Data.SqlClient;
using Microsoft.Extensions.Configuration;
using Spectre.Console;

namespace dbp2026AtomicMusicIncAssignment
{
    class Program
    {
        static IConfigurationRoot config;

        static void Main(string[] args)
        {
            SetupConfiguration();

            // Banner
            AnsiConsole.Write(
                new FigletText("Atomic Music Inc")
                    .Centered()
                    .Color(Color.Green));

            AnsiConsole.MarkupLine("[yellow]Welcome to the Atomic Music Console Application![/]\n");

            bool exit = false;

            while (!exit)
            {
                try
                {
                    var choice = AnsiConsole.Prompt(
                        new SelectionPrompt<string>()
                            .Title("[yellow]Select an action:[/]")
                            .AddChoices(
                                "Show Artist Details",
                                "Show Album Details",
                                "Show Track Details",
                                "Quit"));

                    switch (choice)
                    {
                        case "Show Artist Details":
                            ShowArtistDetails();
                            break;

                        case "Show Album Details":
                            ShowAlbumDetails();
                            break;

                        case "Show Track Details":
                            ShowTrackDetails();
                            break;

                        case "Quit":
                            exit = true;
                            AnsiConsole.MarkupLine("\n[green]Thank you! Exiting application...[/]");
                            break;
                    }
                }
                catch (SqlException ex)
                {
                    AnsiConsole.MarkupLine($"[red]Database-related Error:[/] {ex.Message}");
                }
                catch (Exception ex)
                {
                    AnsiConsole.MarkupLine($"[red]General Error:[/] {ex.Message}");
                }

                if (!exit)
                {
                    Console.WriteLine("\nPress any key to continue...");
                    Console.ReadKey();
                    Console.Clear();
                }
            }
        }

        // Read appsettings.json
        static void SetupConfiguration()
        {
            var builder = new ConfigurationBuilder()
                .SetBasePath(AppDomain.CurrentDomain.BaseDirectory)
                .AddJsonFile("appsettings.json", optional: false, reloadOnChange: true);

            config = builder.Build();
        }

        // Get data from DB
        static DataTable GetData(string sql)
        {
            string connStr = config.GetConnectionString("DefaultConnection");

            try
            {
                using SqlConnection conn = new SqlConnection(connStr);
                using SqlDataAdapter adapter = new SqlDataAdapter(sql, conn);

                DataTable dt = new DataTable();
                adapter.Fill(dt);
                return dt;
            }
            catch (SqlException ex)
            {
                Console.WriteLine($"Database-related Error: {ex.Message}");
                return null;
            }
            catch (Exception ex)
            {
                Console.WriteLine($"General Error: {ex.Message}");
                return null;
            }
        }

        // Show Artist Details
        static void ShowArtistDetails()
        {
            string sql = @"
                SELECT a.ArtistId, a.Name, COUNT(al.AlbumId) AS AlbumCount
                FROM Artists a
                LEFT JOIN Albums al ON a.ArtistId = al.ArtistId
                GROUP BY a.ArtistId, a.Name
                ORDER BY a.Name";

            DataTable dt = GetData(sql);
            if (dt == null) return;

            AnsiConsole.Write(new Rule("[green]Artist Details[/]"));

            var table = new Table();
            table.AddColumn("ID");
            table.AddColumn("Artist Name");
            table.AddColumn("# Albums");

            foreach (DataRow row in dt.Rows)
            {
                table.AddRow(
                    row["ArtistId"].ToString(),
                    row["Name"].ToString(),
                    row["AlbumCount"].ToString());
            }

            AnsiConsole.Write(table);
            Console.WriteLine($"\nTotal Artists: {dt.Rows.Count}");
        }

        // Show Album Details
        static void ShowAlbumDetails()
        {
            string sql = @"
                SELECT al.AlbumId, al.Title, ar.Name AS ArtistName,
                       COUNT(t.TrackId) AS TrackCount,
                       SUM(t.Milliseconds)/60000 AS Duration
                FROM Albums al
                JOIN Artists ar ON al.ArtistId = ar.ArtistId
                LEFT JOIN Tracks t ON al.AlbumId = t.AlbumId
                GROUP BY al.AlbumId, al.Title, ar.Name
                ORDER BY al.Title";

            DataTable dt = GetData(sql);
            if (dt == null) return;

            AnsiConsole.Write(new Rule("[green]Album Details[/]"));

            var table = new Table();
            table.AddColumn("ID");
            table.AddColumn("Title");
            table.AddColumn("Artist");
            table.AddColumn("# Tracks");
            table.AddColumn("Duration (min)");

            foreach (DataRow row in dt.Rows)
            {
                table.AddRow(
                    row["AlbumId"].ToString(),
                    row["Title"].ToString(),
                    row["ArtistName"].ToString(),
                    row["TrackCount"].ToString(),
                    row["Duration"].ToString());
            }

            AnsiConsole.Write(table);
            Console.WriteLine($"\nTotal Albums: {dt.Rows.Count}");
        }

        // Show Track Details
        static void ShowTrackDetails()
        {
            string sql = @"
                SELECT t.TrackId, t.Name AS TrackName, t.Milliseconds, t.UnitPrice,
                       al.Title AS AlbumTitle, ar.Name AS ArtistName
                FROM Tracks t
                JOIN Albums al ON t.AlbumId = al.AlbumId
                JOIN Artists ar ON al.ArtistId = ar.ArtistId
                ORDER BY ar.Name";

            DataTable dt = GetData(sql);
            if (dt == null) return;

            AnsiConsole.Write(new Rule("[green]Track Details[/]"));

            var table = new Table();
            table.AddColumn("ID");
            table.AddColumn("Track");
            table.AddColumn("Album");
            table.AddColumn("Artist");
            table.AddColumn("Length (min)");
            table.AddColumn("Price");

            foreach (DataRow row in dt.Rows)
            {
                double length = Convert.ToDouble(row["Milliseconds"]) / 60000;

                table.AddRow(
                    row["TrackId"].ToString(),
                    row["TrackName"].ToString(),
                    row["AlbumTitle"].ToString(),
                    row["ArtistName"].ToString(),
                    length.ToString("F2"),
                    Convert.ToDecimal(row["UnitPrice"]).ToString("C"));
            }

            AnsiConsole.Write(table);
            Console.WriteLine($"\nTotal Tracks: {dt.Rows.Count}");
        }
    }
}
