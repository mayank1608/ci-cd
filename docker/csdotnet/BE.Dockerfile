# ==========================================
# Build Stage
# ==========================================

FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build

WORKDIR /src

# Copy csproj first for caching
COPY *.csproj ./

RUN dotnet restore

# Copy source code
COPY . .

# Publish application
RUN dotnet publish \
    -c Release \
    -o /app/publish \
    --no-restore

# ==========================================
# Runtime Stage
# ==========================================

FROM mcr.microsoft.com/dotnet/aspnet:8.0

WORKDIR /app

COPY --from=build /app/publish .

EXPOSE 8080

ENV ASPNETCORE_URLS=http://+:8080

ENTRYPOINT ["dotnet","MyApi.dll"]


# Build API Image cmd
#docker build \
#-t myapi:v1 \
#-f Dockerfile .

# Run the generated Image cmd
#docker run -p 8080:8080 myapi:v1

# Runs on url: http://localhost:8080/swagger
