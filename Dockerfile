FROM mcr.microsoft.com/dotnet/sdk:8.0

ARG NUGET_TOKEN

WORKDIR /app
COPY . .

RUN dotnet nuget add source https://nuget.pkg.github.com/acme-health/index.json \
      --name acme --username ci --password $NUGET_TOKEN --store-password-in-clear-text
RUN dotnet restore src/ReportingWorker
RUN dotnet publish src/ReportingWorker -c Release -o /app/out

ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080

ENTRYPOINT ["dotnet", "/app/out/ReportingWorker.dll"]
