FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src

COPY ["SurveyApp_Server.csproj", "./"]
RUN dotnet restore "SurveyApp_Server.csproj"

COPY . .
RUN dotnet build "SurveyApp_Server.csproj" -c Release -o /app/build

FROM build AS publish
RUN dotnet publish "SurveyApp_Server.csproj" -c Release -o /app/publish /p:UseAppHost=false

FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS final
WORKDIR /app
EXPOSE 8080

COPY --from=publish /app/publish .
RUN mkdir -p /app/data

ENTRYPOINT ["dotnet", "SurveyApp_Server.dll"]