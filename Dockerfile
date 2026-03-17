FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY SqlTrainer.sln ./
COPY SqlTrainer.Api/SqlTrainer.Api.csproj SqlTrainer.Api/
RUN dotnet restore SqlTrainer.Api/SqlTrainer.Api.csproj
COPY . .
RUN dotnet publish SqlTrainer.Api/SqlTrainer.Api.csproj -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app
ENV ASPNETCORE_URLS=http://0.0.0.0:8080
ENV ASPNETCORE_ENVIRONMENT=Production
EXPOSE 8080
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "SqlTrainer.Api.dll"]
