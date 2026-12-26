# Tech Fest Website on AWS

Terraform builds the infrastructure and Ansible configures the web servers.

## Architecture
```mermaid
flowchart TD
  U[Visitor] -->|HTTP 80| ALB[Application Load Balancer]
  subgraph VPC[VPC 10.0.0.0/16, ap-south-1]
    ALB --> W1[web1: public subnet 10.0.1.0/24]
    ALB --> W2[web2: public subnet 10.0.2.0/24]
  end
  L[My laptop] -->|SSH 22, my IP only| W1
  L -->|SSH 22, my IP only| W2
  TF[Terraform] -.state.-> S3[(S3 bucket)]
```

## Decisions
- Network: a /16 VPC with two public /24 subnets in different zones. No private subnets or NAT gateway, to keep it simple and cheap.
- Web server: Nginx, which is lightweight. The page is sent with the Ansible template module.
- Load balancer: AWS ALB, so no extra server has to be maintained.
- Secrets: keys and tfvars are ignored by Git. State is in an encrypted, versioned S3 bucket with locking.
- SSH host key checking is off because the lab servers are short-lived.
- Cost: t3.micro, resource tags, and terraform destroy after use.
- Extra feature: GitHub Actions runs Terraform format and validate checks.

## Run
1. Create the S3 state bucket (once) and set my_ip in terraform/terraform.tfvars.
2. In terraform: terraform init, then terraform apply.
3. Regenerate ansible/inventory.ini from the server_public_ips output.
4. In ansible: ansible-playbook playbook.yml.
5. Open the website_url output.
6. In terraform: terraform destroy. The state bucket is kept.
