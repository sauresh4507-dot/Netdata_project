# Data Analyst Internship - Task 7: System Resource Monitoring with Netdata

## 📋 Task Overview
This task involves installing Netdata, a free and open-source monitoring tool, to visualize system and application performance metrics in real-time.

## 🎯 Objective
Monitor system resources using Netdata and understand lightweight monitoring solutions for servers and applications.

## 🛠️ Tools Used
- **Netdata**: Open-source real-time monitoring tool
- **Docker**: Container platform for running Netdata
- **Web Browser**: To access the Netdata dashboard

## 📦 Installation Steps

### Step 1: Install Docker (if not already installed)
```bash
# For Ubuntu/Debian
sudo apt update
sudo apt install docker.io -y
sudo systemctl start docker
sudo systemctl enable docker

# Verify Docker installation
docker --version
```

### Step 2: Run Netdata Container
```bash
# Pull and run Netdata using Docker
docker run -d \
  --name=netdata \
  -p 19999:19999 \
  -v netdataconfig:/etc/netdata \
  -v netdatalib:/var/lib/netdata \
  -v netdatacache:/var/cache/netdata \
  -v /etc/passwd:/host/etc/passwd:ro \
  -v /etc/group:/host/etc/group:ro \
  -v /proc:/host/proc:ro \
  -v /sys:/host/sys:ro \
  -v /etc/os-release:/host/etc/os-release:ro \
  --restart unless-stopped \
  --cap-add SYS_PTRACE \
  --security-opt apparmor=unconfined \
  netdata/netdata
```

### Step 3: Access Netdata Dashboard
Open your web browser and navigate to:
```
http://localhost:19999
```

### Step 4: Verify Container is Running
```bash
# Check if Netdata container is running
docker ps | grep netdata

# View container logs
docker logs netdata
```

## 📊 What Netdata Monitors

Netdata provides real-time monitoring for:

1. **System Metrics**
   - CPU usage (per core and overall)
   - Memory usage (RAM, swap)
   - Disk I/O and usage
   - Network traffic

2. **Application Metrics**
   - Docker containers
   - Running processes
   - System services

3. **Performance Metrics**
   - Load average
   - Context switches
   - File descriptors
   - Interrupts

## 🖼️ Dashboard Features Explored

### Key Panels Monitored:
- **CPU Usage**: Real-time CPU utilization per core
- **Memory**: RAM and swap usage with breakdowns
- **Disk**: I/O operations, read/write speeds, space usage
- **Network**: Bandwidth usage, packets sent/received
- **Docker Containers**: Container-specific resource consumption

### Alert Configuration:
Netdata comes with pre-configured alerts for:
- High CPU usage (>80%)
- High memory usage (>90%)
- Disk space warnings
- Network anomalies

## 📝 Key Concepts Learned

### 1. Real-time Monitoring
Netdata updates metrics every second, providing instant visibility into system health.

### 2. Collectors
Netdata uses collectors to gather metrics from various sources:
- **Internal plugins**: Built-in collectors for system metrics
- **External plugins**: Custom collectors for specific applications
- **Chart plugins**: For visualization

### 3. Performance KPIs
Important metrics to monitor:
- CPU utilization percentage
- Memory usage and available memory
- Disk I/O wait time
- Network throughput
- Container resource limits

### 4. Zero-configuration Monitoring
Netdata requires no configuration to start monitoring - it automatically detects and monitors available metrics.

## 📂 Log Files Location

Netdata logs can be found at:
```bash
# Inside the container
docker exec -it netdata bash
cd /var/log/netdata

# View logs from host
docker logs netdata
```

## 🔍 Interview Questions & Answers

### 1. What does Netdata monitor?
Netdata monitors system resources including CPU, memory, disk I/O, network traffic, running processes, system services, and containerized applications. It provides real-time metrics with per-second granularity.

### 2. How do you view real-time metrics?
Access the Netdata web dashboard at `http://localhost:19999`. The dashboard updates automatically every second, displaying interactive charts for all monitored metrics. You can hover over charts for detailed values and zoom into specific time ranges.

### 3. How is Netdata different from Prometheus?
**Netdata:**
- Zero-configuration, auto-detection
- Real-time (per-second) monitoring
- Built-in visualization dashboard
- Lightweight, minimal resource usage
- Best for single-node monitoring

**Prometheus:**
- Requires configuration
- Time-series database with longer retention
- Pull-based metric collection
- Requires separate visualization (Grafana)
- Better for multi-node, distributed systems

### 4. What is a collector?
A collector is a plugin that gathers metrics from a specific source. Netdata has:
- **Internal collectors**: Built-in plugins for system metrics (CPU, memory, disk)
- **External collectors**: Scripts/programs that collect custom metrics
- **Orchestrators**: Manage multiple collector instances

### 5. What are some performance KPIs to watch?
Critical KPIs include:
- **CPU Usage**: Should be <80% consistently
- **Memory Usage**: Watch for memory leaks (>85% sustained)
- **Disk I/O Wait**: High values indicate bottlenecks
- **Network Errors**: Packet loss or retransmissions
- **Load Average**: Should be ≤ number of CPU cores
- **Response Time**: Application latency metrics

### 6. How to deploy Netdata on a VM?
```bash
# Method 1: Docker (recommended)
docker run -d --name=netdata -p 19999:19999 netdata/netdata

# Method 2: Direct installation
bash <(curl -Ss https://my-netdata.io/kickstart.sh)

# Method 3: Package manager
sudo apt install netdata  # Ubuntu/Debian
sudo yum install netdata  # CentOS/RHEL
```

### 7. How does Netdata alerting work?
Netdata has a built-in alerting engine:
- **Health checks**: Pre-configured alert conditions
- **Notification methods**: Email, Slack, PagerDuty, webhooks
- **Alert states**: Warning, critical, cleared
- Configuration files in `/etc/netdata/health.d/`
- Alerts are evaluated every second

### 8. What is a dashboard in this context?
A dashboard is a web-based interface that visualizes monitored metrics in real-time. Netdata's dashboard features:
- Interactive charts with drill-down capabilities
- Customizable time ranges
- Chart filtering and search
- Multi-node support
- Embedded charts capability
- Responsive design for mobile devices

## 🎯 Key Takeaways

1. **Lightweight Monitoring**: Netdata uses minimal resources while providing comprehensive metrics
2. **Real-time Visibility**: Per-second updates enable immediate issue detection
3. **No Configuration Required**: Auto-detection makes setup effortless
4. **Distributed Monitoring**: Can monitor multiple nodes from a single dashboard
5. **Alerting**: Built-in health checks for proactive monitoring

## 📸 Screenshots

Screenshots of the Netdata dashboard are included in the `/screenshots` directory:
- `dashboard-overview.png`: Main dashboard view
- `cpu-metrics.png`: CPU usage details
- `memory-metrics.png`: Memory consumption
- `docker-containers.png`: Container monitoring
- `alerts-panel.png`: Alert configuration

## 🧹 Cleanup Commands

To stop and remove the Netdata container:
```bash
# Stop the container
docker stop netdata

# Remove the container
docker rm netdata

# Remove volumes (optional)
docker volume rm netdataconfig netdatalib netdatacache
```

## 📚 Additional Resources

- [Netdata Documentation](https://learn.netdata.cloud/)
- [Netdata GitHub Repository](https://github.com/netdata/netdata)
- [Docker Hub - Netdata](https://hub.docker.com/r/netdata/netdata)

## 👤 Author
**Data Analyst Internship - Task 7**  
Completed as part of the internship program

## 📅 Completion Date
October 2, 2025

---

**Note**: This task was completed using Docker on a local machine. All screenshots and configurations are documented in this repository.