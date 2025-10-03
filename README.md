# Privacy-Focused Homelab on Raspberry Pi 5

A complete self-hosted homelab setup running on Raspberry Pi 5 with Docker Compose, focusing on privacy, security, and simplicity.

## Features

### Core Services
- **Cosmos Cloud** - Container management dashboard
- **Homepage** - Beautiful service dashboard
- **Tailscale** - Secure remote access (no port forwarding needed)

### Privacy & Security
- **Vaultwarden** - Self-hosted password manager (Bitwarden compatible)
- **Pi-hole** - Network-wide ad blocking and DNS management

### Monitoring Stack
- **Grafana** - Visualization and dashboards
- **Loki** - Log aggregation
- **Promtail** - Log collection
- **Prometheus** - Metrics collection
- **Node Exporter** - System metrics
- **cAdvisor** - Container metrics
- **Uptime Kuma** - Service uptime monitoring
- **Dozzle** - Simple Docker log viewer

### Media & Tools
- **Immich** - Photo management (Google Photos alternative)
- **Stirling PDF** - Privacy-focused PDF tools
- **FreshRSS** - RSS feed reader

## Hardware Requirements

- **Raspberry Pi 5** (8GB RAM recommended)
- **microSD card** - 128GB+ (UHS-I U3 or A2 rated)
- **Power supply** - Official RPi 5 27W USB-C adapter
- **Case with active cooling** - Pi 5 runs hot!
- **Ethernet cable** (recommended over WiFi)

**Optional:**
- NVMe SSD + HAT for better performance and reliability

## Software Requirements

- Raspberry Pi OS Lite (64-bit)
- Docker & Docker Compose
- Tailscale account (free tier works great)

## Quick Start

### 1. Clone Repository

```bash
cd ~
git clone https://github.com/yourusername/homelab.git
cd homelab
```

### 2. Configure Environment Variables

```bash
# Copy example environment file
cp .env.example .env

# Edit with your passwords
nano .env

# Generate secure passwords:
openssl rand -base64 48  # For tokens
openssl rand -base64 24  # For passwords
```

### 3. Update Configuration

Edit `docker-compose.yml`:
- Change `FTLCONF_LOCAL_IPV4` in Pi-hole to your Pi's local IP
- Adjust timezone (`TZ`) if not in US Central

### 4. Create Required Directories

```bash
mkdir -p {loki-config,loki-data,promtail-config,prometheus-config,prometheus-data,grafana-data}

# Set permissions
sudo chown -R 472:472 grafana-data
sudo chown -R 10001:10001 loki-data
sudo chown -R 65534:65534 prometheus-data

# Copy config templates
cp configs/loki-config.yml loki-config/
cp configs/promtail-config.yml promtail-config/
cp configs/prometheus.yml prometheus-config/
```

### 5. Deploy Stack

```bash
# Deploy all services
docker-compose up -d

# Check status
docker ps
```

### 6. Access Services

Replace `100.x.x.x` with your Tailscale IP:

```
Homepage:        http://100.x.x.x:3000
Vaultwarden:     http://100.x.x.x:8001
Pi-hole:         http://100.x.x.x:8080/admin
Uptime Kuma:     http://100.x.x.x:8002
Immich:          http://100.x.x.x:8003
Grafana:         http://100.x.x.x:3001
Dozzle:          http://100.x.x.x:8888
Cosmos:          http://100.x.x.x
```

## Initial Setup Steps

### Vaultwarden (Most Important!)

1. Access: `http://your-tailscale-ip:8001`
2. Create your account with a STRONG master password
3. Edit `.env` and set `SIGNUPS_ALLOWED=false`
4. Restart: `docker-compose restart vaultwarden`
5. Install Bitwarden apps and point to your server

### Pi-hole

1. Access: `http://your-tailscale-ip:8080/admin`
2. Login with your `PIHOLE_PASSWORD`
3. Add recommended blocklists (Settings → Adlists):
   - `https://dbl.oisd.nl/`
   - `https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts`
4. Configure DNS on devices or router to use Pi's IP

### Grafana

1. Access: `http://your-tailscale-ip:3001`
2. Login: `admin` / your `GRAFANA_PASSWORD`
3. Add data sources:
   - Loki: `http://loki:3100`
   - Prometheus: `http://prometheus:9090`
4. Import dashboards:
   - Node Exporter Full (ID: 1860)
   - Docker Containers (ID: 893)
   - Loki Dashboard (ID: 13639)

### Uptime Kuma

1. Access: `http://your-tailscale-ip:8002`
2. Create admin account
3. Add monitors for your services

## Maintenance

### Update Services

```bash
cd ~/homelab
docker-compose pull
docker-compose up -d
```

### Backup

```bash
# Run backup script
./scripts/backup.sh

# Backups stored in: ~/backups/
```

### View Logs

```bash
# All services
docker-compose logs

# Specific service
docker logs vaultwarden

# Follow logs
docker logs -f grafana
```

### Restart Service

```bash
docker-compose restart vaultwarden
```

## Security Best Practices

- Use Tailscale for remote access (no port forwarding)
- Strong, unique passwords in `.env`
- Disable Vaultwarden signups after creating account
- Regular backups (automated daily at 2 AM)
- Keep services updated
- Monitor logs for suspicious activity

## Troubleshooting

### Service won't start
```bash
docker logs service-name
docker-compose restart service-name
```

### Permission errors
```bash
sudo chown -R 472:472 grafana-data
sudo chown -R 10001:10001 loki-data
```

### Can't access services
```bash
# Check Tailscale is connected
tailscale status

# Verify services are running
docker ps
```

## Resource Usage

Approximate RAM usage (idle):
- Total: ~1-1.5GB of 8GB available

## Project Structure

```
homelab/
├── docker-compose.yml       # Main service definitions
├── .env.example            # Environment template
├── .gitignore              # Git exclusions
├── README.md               # This file
├── LICENSE                 # MIT License
├── scripts/                # Utility scripts
│   └── backup.sh
└── configs/                # Config templates
    ├── loki-config.yml
    ├── promtail-config.yml
    └── prometheus.yml
```

## License

MIT License

## Acknowledgments

Built for privacy-focused self-hosting on Raspberry Pi
