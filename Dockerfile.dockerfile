FROM alpine:3.19

WORKDIR /app

# Download latest pocketbase release (check for newer version)
RUN wget https://github.com/pocketbase/pocketbase/releases/download/v0.30.0/pocketbase_0.30.0_linux_amd64.zip \
    && unzip pocketbase_0.30.0_linux_amd64.zip \
    && rm pocketbase_0.30.0_linux_amd64.zip

# Create data directory
RUN mkdir pb_data

# Add volume for data persistence
VOLUME ["/app/pb_data"]

EXPOSE 8080

CMD ["./pocketbase", "serve", "--http=0.0.0.0:8080"]