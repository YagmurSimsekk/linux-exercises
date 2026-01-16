# Server Monitoring - SSL Offloading/Proxy Server

## Key Metrics to Monitor

### 1. Network I/O Metrics 
- Throughput (per NIC)
- Packet Drop Rate at NIC Level
- TCP connection states (TIME_WAIT, ESTABLISHED, CLOSE_WAIT)

**Optional**
- Bytes in/out per second 
- Packets in/out per second
- NIC queue lengths
- NIC interrupt rate

### 2. CPU Metrics
- Per-core utilization
- Context switches
- Load average (1min, 5min, 15min)
- CPU temperature
- CPU iowait 

### 3. Memory Metrics
- Total memory used vs available
- Swap usage
- Proxy Process Memory (RSS) 

### 4. Storage metrics
- Disk Utilization Percentage
- I/O Operations Per Second
- Disk Temperature 
- Disk SMART Health Status (via smartctl_exporter)
- Filesystem/System Partition Usage (via node_exporter)

### 5. System Health Metrics
- System reachability
- Uptime
- System Clock Sync Status
- Server Pending Updates    
- Kernel Updates (Reboot required status)
- System Errors/Warnings (dmesg)
- HAProxy peer status (if high availability is applicable)

### 6. SSL/TLS Metrics
- Session cache hit ratio
- Handshake rate and duration (new vs resumed)
- Handshake failures and types
- Connection queue depth
- Certificate expiration & auto-renewal status (via Certbot/Certmonger/Let's Encrypt)

**Optional**
- Cipher Suite Distribution (client side - limited actionability)

### 7. Proxy/Request Metrics
- Requests per second (current vs baseline)
- Backend Response Time
- Request latency (min, max, avg, p99)
- Error rates (4xx, 5xx)
- Request queue depth (Active/Queued Connections)
- Backend Server Status (up/down)

**Optional**
- Request Rate per Backend

## Monitoring Tools & Tech Stack

### Prometheus + Grafana + Alertmanager

**Core Components:**

* **Prometheus** - Metrics collection and storage
* **Grafana** - Visualization dashboards
* **Alertmanager** - Alert routing to Google Chat via calert (https://github.com/mr-karan/calert) or email via ELK depending on the severity.

**Exporters:**

* `node_exporter` - System metrics (CPU, memory, disk, network)
* `haproxy_exporter` - HAProxy-specific metrics (if HAProxy is being used as reverse proxy)
* `blackbox_exporter` - Backend health probes
* `x509-certificate-exporter` - SSL certificate monitoring 
* `smartctl_exporter` - Disk SMART health metrics

**Prometheus Configuration:**
- Scrape interval: 15 seconds 
- Retention: 30 days minimum (based on storage capacity)

**Note:** If using HAProxy, its native stats page (/stats) provides real-time backend health information.

#### Log Aggregation and alert via email
- **ELK Stack** - Elasticsearch, Logstash, Kibana. Filebeat to send the logs from server to avoid HDD I/O bottleneck. 

## Challenges of Monitoring Such Setup

### 1. Network Saturation
Difficult to distinguish normal high traffic from an actual congestion. As a solution, monitor packet drop rates and NIC queue depths, not just bandwidth. Alert on non-zero drops.

### 2. TCP Connection State Exhaustion
TIME_WAIT accumulation can exhaust ports. As a solution, monitor TIME_WAIT, ESTABLISHED and CLOSE_WAIT counts all together.

### 3. Metric Collection Overhead
Too frequent scraping can create massive data volume. As a solution, use 15-second scrape intervals.

### 4. CPU Saturation
SSL workloads may be unevenly distributed. As a solution, monitor per-core utilization and context switches.

### 5. HDD I/O Bottleneck
HDD has limited IOPS. Logging at 25k request per second can easily saturate the disk. As a solution, sample logging (some percentage of requests). Send logs remotely. 
