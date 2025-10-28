var builder = DistributedApplication.CreateBuilder(args);


//Look at the secrets.json file for the password
var saPassword = builder.AddParameter("sqlserverpassword", secret: true);

//Use it for environment-specific configurations if needed
var environment = builder.Environment.EnvironmentName;


var sqlServer = builder.AddSqlServer("sqlserver", password: saPassword)
                     //Lifetime can be set to any container. It is not strictly necessary and it depends on your needs
                     //The deafault is ContainerLifetime.Session -> gets deleted when the app host stops
                     .WithLifetime(ContainerLifetime.Persistent)
                     .WithDataVolume("sqldata")
                     .WithHostPort(12345);

//Initial script to create the database schema and seed dataS
var initScriptPath = Path.Join(Path.GetDirectoryName(typeof(Program).Assembly.Location), "init.sql");

var database = sqlServer.AddDatabase(name: "sqlserverdemo", databaseName: "Weather")
                        .WithCreationScript(File.ReadAllText(initScriptPath));

var apiService = builder.AddProject<Projects.Demo_Sql_ApiService>("apiservice")
    .WithHttpHealthCheck("/health")
    .WithReference(database)
    .WaitFor(database);

builder.AddProject<Projects.Demo_Sql_Web>("webfrontend")
    .WithExternalHttpEndpoints()
    .WithHttpHealthCheck("/health")
    .WithReference(apiService)
    .WaitFor(apiService);

builder.Build().Run();
