# Log Parsing and Visualization Demo

A complete, production-ready logging infrastructure demo showcasing **Fluent Bit** and **OpenObserve** for log ingestion, processing, and visualization.

## 📖 Article

This demo accompanies the comprehensive guide: **[Fluent Bit + OpenObserve: The Ultimate Guide to Log Ingestion and Visualization](https://mirzabilal.com/fluent-bit-openobserve-the-ultimate-guide-to-log-ingestion-and-visualization)**

## 🏗️ Architecture Overview

![Architecture Overview](resources/architecture.png)

This demo implements a complete logging pipeline where:
- **Nginx** generates access and error logs
- **Fluent Bit** tails, parses, and processes the logs
- **OpenObserve** ingests, stores, and visualizes the data
- **PostgreSQL** serves as the metadata store
- **LogRotate** handles log rotation and retention

## 🚀 Quick Start

### Prerequisites
- Docker and Docker Compose
- At least 2GB of available RAM
- Ports 8080, 5080, and 5432 available

### 1. Clone and Navigate
```bash
cd source-code
```

### 2. Start the Infrastructure
```bash
docker-compose up -d
```

### 3. Access the Services
- **Nginx Demo Server**: http://localhost:8080
- **OpenObserve Dashboard**: http://localhost:5080
  - Username: `test@mirzabilal.com`
  - Password: `test1234`

### 4. Generate Sample Logs
Visit http://localhost:8080 a few times to generate Nginx access logs, then check OpenObserve to see the data flowing in real-time.

## 📁 Project Structure

```
source-code/
├── config/
│   ├── fluent-bit.conf      # Main Fluent Bit configuration
│   ├── parsers.conf         # Log parsing rules
│   ├── nginx.conf          # Nginx server configuration
│   ├── html/
│   │   └── index.html      # Demo web page
│   └── scripts/
│       └── normalize_time.lua  # Timestamp normalization
├── data/                    # Persistent data storage
├── docker-compose.yml       # Container orchestration
└── resources/
    └── architecture.png     # System architecture diagram
```

## ⚙️ Configuration Details

### Fluent Bit Configuration
The `fluent-bit.conf` sets up:
- **Inputs**: Tail Nginx access and error logs
- **Parsers**: Transform raw logs into structured JSON
- **Filters**: Enrich data with metadata and normalize timestamps
- **Output**: Send processed logs to OpenObserve via HTTP API

### Log Parsing
The `parsers.conf` defines regex patterns to extract structured fields from:
- **Nginx Access Logs**: IP, method, path, status, user agent, etc.
- **Nginx Error Logs**: Timestamp, error message, client IP, server info

### Advanced Features
- **Lua Scripting**: Timestamp normalization for consistent data format
- **Gzip Compression**: Efficient data transmission
- **Persistent Buffering**: Prevents data loss during restarts
- **Log Rotation**: Automatic log management with LogRotate

## 🔧 Customization

### Adjusting Data Retention
Modify the retention period in `docker-compose.yml`:
```yaml
environment:
  - ZO_COMPACT_DATA_RETENTION_DAYS=30  # Change from 14 to desired days
```

### Adding More Log Sources
Extend `fluent-bit.conf` with additional inputs:
```conf
[INPUT]
    Name   tail
    Path   /var/log/host/application.log
    Tag    app.logs
    Parser json
```

### Custom Parsers
Add new parsing rules in `parsers.conf` for different log formats.

## 🐛 Troubleshooting

### Common Issues

1. **Port Conflicts**: Ensure ports 8080, 5080, and 5432 are available
2. **Permission Errors**: Check Docker volume permissions
3. **Memory Issues**: Increase Docker memory allocation if needed

### Debug Commands
```bash
# Check container status
docker-compose ps

# View Fluent Bit logs
docker-compose logs fluent-bit

# Access container shell
docker-compose exec fluent-bit sh
```

## 🔒 Security Considerations

### Production Deployment
- Use environment variables for sensitive credentials
- Implement proper network segmentation
- Enable TLS encryption for data transmission
- Use secrets management (AWS Secrets Manager, HashiCorp Vault, etc.)

### Current Demo
This demo uses default credentials for demonstration purposes. **Never use these in production!**

## 📊 Monitoring and Metrics

The setup includes:
- Fluent Bit metrics and health checks
- OpenObserve built-in monitoring
- Container health status via Docker Compose

## 🤝 Contributing

Feel free to submit issues, feature requests, or pull requests to improve this demo.

## 📄 License

This project is open source and available under the MIT License.

## ⭐ Support

If you find this demo helpful:
1. Star the repository
2. Share it with your team
3. Check out the [full article](https://mirzabilal.com/fluent-bit-openobserve-the-ultimate-guide-to-log-ingestion-and-visualization) for detailed explanations

---

**Built with ❤️ by [Mirza Bilal](https://mirzabilal.com)**
