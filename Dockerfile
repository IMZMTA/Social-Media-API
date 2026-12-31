# Builds and runs the Social Media API
FROM mcr.microsoft.com/dotnet/sdk:7.0 AS build
WORKDIR /src
COPY . .
RUN dotnet publish SocialMedia.Api/SocialMedia.Api.csproj -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:7.0
WORKDIR /app
COPY --from=build /app/publish .
RUN mkdir /app/data
ENV ASPNETCORE_URLS=http://+:10000
ENV ConnectionStrings__DefaultConnection="Data Source=/app/data/SocialMediaDatabase.db"
EXPOSE 10000
ENTRYPOINT ["dotnet", "SocialMedia.Api.dll"]
