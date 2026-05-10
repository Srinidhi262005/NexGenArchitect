#!/bin/bash
# NexGen Cloud Inventory Manager - Bootstrapping Script
# This script automates the installation of the Flask API on Amazon Linux 2023

# 1. Update system packages
yum update -y
yum install -y python3-pip git gcc python3-devel

# 2. Create application directory
mkdir -p /opt/nexgen
cd /opt/nexgen

# 3. Clone application code
# In a real-world scenario, you might use a Private Key or an S3 bucket
# For this lab, we assume a public repository or pre-uploaded code
git clone ${github_repo} .

# 4. Set up Python environment
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r backend/requirements.txt

# 5. Create environment file
cat <<EOF > /opt/nexgen/backend/.env
DB_HOST=${db_host}
DB_NAME=${db_name}
DB_USER=${db_user}
DB_PASSWORD=${db_password}
DB_PORT=3306
FLASK_APP=app.py
EOF

# 6. Create systemd service
cat <<EOF > /etc/systemd/system/nexgen.service
[Unit]
Description=NexGen Flask API Service
After=network.target

[Service]
User=root
WorkingDirectory=/opt/nexgen/backend
Environment="PATH=/opt/nexgen/venv/bin"
ExecStart=/opt/nexgen/venv/bin/gunicorn --bind 0.0.0.0:5000 app:app --workers 4 --threads 2
Restart=always

[Install]
WantedBy=multi-user.target
EOF

# 7. Start and Enable Service
systemctl daemon-reload
systemctl enable nexgen
systemctl start nexgen

# 8. Install and Configure CloudWatch Agent
yum install -y amazon-cloudwatch-agent

# Fetch the config from a local file (in a real scenario, use Secrets Manager or Parameter Store)
# For this lab, we'll create a basic local config
cat <<EOF > /opt/aws/amazon-cloudwatch-agent/bin/config.json
{
  "agent": { "metrics_collection_interval": 60, "run_as_user": "root" },
  "metrics": {
    "metrics_collected": {
      "mem": { "measurement": ["mem_used_percent"] },
      "disk": { "measurement": ["used_percent"], "resources": ["/"] }
    }
  },
  "logs": {
    "logs_collected": {
      "files": {
        "collect_list": [
          {
            "file_path": "/opt/nexgen/backend/app.log",
            "log_group_name": "/aws/application/flask-api",
            "log_stream_name": "{instance_id}"
          }
        ]
      }
    }
  }
}
EOF

/opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a fetch-config -m ec2 -s -c file:/opt/aws/amazon-cloudwatch-agent/bin/config.json

echo "NexGen Application Bootstrapping Complete."
