
using Azure.Storage.Blobs;
using Azure.Storage.Queues;
using Azure.Data.Tables;
using Microsoft.Data.SqlClient;
using System;
using System.Threading.Tasks;

Console.WriteLine("=== Azure Exam Project Ready ===");

// Тимчасовий рядок підключення для демонстрації (пуста заглушка)
string connectionString = "UseDevelopmentStorage=true"; 

try 
{
    // 5. Робота зі сховищем (Приклад створення клієнтів)
    var blobClient = new BlobServiceClient(connectionString);
    var queueClient = new QueueClient(connectionString, "myqueue");
    
    Console.WriteLine("[System] Клієнти Azure Storage ініціалізовані.");

    // 8. Робота з Cosmos DB (Tables)
    var tableClient = new TableClient(connectionString, "MyTable");
    Console.WriteLine("[System] Клієнт Cosmos DB Tables ініціалізований.");
}
catch (Exception ex)
{
    Console.WriteLine($"[Note] Потрібна активна підписка Azure для виконання операцій: {ex.Message}");
}

Console.WriteLine("================================");