// See https://aka.ms/new-console-template for more information
using System;
using System.Diagnostics;
using System.IO;
using System.Threading;

class Program
{
    static void Main(string[] args)
    {
        Console.WriteLine("=== PCEM Manager para Windows ===");
        Console.WriteLine("1. Instalar PCEM");
        Console.WriteLine("2. Instalar 86box");
        Console.WriteLine("3. Salir");

        Console.Write("Seleccione una opción: ");
        string? option = Console.ReadLine();

        switch (option)
        {
            case "1":
                InstallPcem();
                break;
            case "2":
                Install86box();
                break;
            case "3":
                return;
            default:
                Console.WriteLine("Opción no válida");
                break;
        }
    }

    static void InstallPcem()
    {
        Console.WriteLine("=== Instalando PCEM ===");
        string tempDir = Path.Combine(Path.GetTempPath(), "pcem_install");
        
        if (Directory.Exists(tempDir))
            Directory.Delete(tempDir, true);
        
        Directory.CreateDirectory(tempDir);
        
        try
        {
            // Clonar repositorio
            Console.WriteLine("Clonando repositorio de PCEM...");
            Process.Start(new ProcessStartInfo
            {
                FileName = "git",
                Arguments = "clone https://github.com/pcem-emulator/pcem.git " + tempDir,
                UseShellExecute = false,
                RedirectStandardOutput = true,
                RedirectStandardError = true
            }).WaitForExit();
            
            Console.WriteLine("PCEM descargado en: " + tempDir);
            Console.WriteLine("Para compilar, use Visual Studio o execute 'dotnet build' en el directorio clonado.");
        }
        catch (Exception ex)
        {
            Console.WriteLine("Error al instalar PCEM: " + ex.Message);
        }
        finally
        {
            // Opcional: limpiar directorio temporal
            // Directory.Delete(tempDir, true);
        }
    }

    static void Install86box()
    {
        Console.WriteLine("=== Instalando 86box ===");
        string tempDir = Path.Combine(Path.GetTempPath(), "86box_install");
        
        if (Directory.Exists(tempDir))
            Directory.Delete(tempDir, true);
        
        Directory.CreateDirectory(tempDir);
        
        try
        {
            // Clonar repositorio
            Console.WriteLine("Clonando repositorio de 86box...");
            Process.Start(new ProcessStartInfo
            {
                FileName = "git",
                Arguments = "clone https://github.com/86box/86box.git " + tempDir,
                UseShellExecute = false,
                RedirectStandardOutput = true,
                RedirectStandardError = true
            }).WaitForExit();
            
            Console.WriteLine("86box descargado en: " + tempDir);
            Console.WriteLine("Para compilar, use Visual Studio o execute 'dotnet build' en el directorio clonado.");
        }
        catch (Exception ex)
        {
            Console.WriteLine("Error al instalar 86box: " + ex.Message);
        }
    }
}