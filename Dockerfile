FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY . .
RUN dotnet publish -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /app/publish .
EXPOSE 8080

# Replace LaagTaNa_.dll below with your exact .csproj name if different (e.g., LaagTaNa.dll)
CMD ["sh", "-c", "ASPNETCORE_URLS=http://+:${PORT:-8080} dotnet LaagTaNa-.dll"]
