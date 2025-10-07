# Security Policy

## Supported Versions

We provide security updates for the following versions:

| Version | Supported          |
| ------- | ------------------ |
| latest  | ✅ Yes             |

## Reporting a Vulnerability

If you discover a security vulnerability, please report it to us as soon as possible. We take all security vulnerabilities seriously and will respond quickly to verify, address, and provide fixes for confirmed issues.

### How to Report

**Do not** create a public GitHub issue for security vulnerabilities.

Instead, please report security issues by sending an email to:
- blaine.winslow@gmail.com

### Information to Include

When reporting a security vulnerability, please include:

- A description of the vulnerability
- Steps to reproduce the issue
- Potential impact of the vulnerability
- Your contact information for follow-up
- Any suggested remediation, if applicable

### Response Timeline

We will acknowledge receipt of your vulnerability report within 48 hours and will send a more detailed response within 7 days, indicating the next steps in handling your report.

After the initial reply, we will endeavor to keep you informed of the progress towards a fix and full announcement, and may ask for additional information or guidance.

## Security Best Practices

When using this project, please follow these security best practices:

### For Users
- Keep container images updated with the latest security patches
- Use non-default passwords and rotate them regularly
- Limit network access to necessary ports only
- Monitor container logs for suspicious activity
- Use environment variables for sensitive configuration
- Regularly backup persistent data

### For Contributors
- Ensure all containers run with minimal privileges
- Validate and sanitize all external inputs
- Use secure default configurations
- Keep dependencies updated
- Follow Docker security best practices

## Known Security Considerations

### Default Configurations
- Default passwords should be changed in production
- Authentication may be disabled by default for ease of use
- Network access may be broad by default for compatibility

### Container Security
- All containers run as non-root users where possible
- Base images are regularly updated
- Minimal packages installed to reduce attack surface

## Security Updates

Security updates are released as part of our regular release cycle. We recommend:

- Monitoring the repository for new releases
- Using specific version tags instead of `latest` in production
- Regularly rebuilding containers to include security updates
- Subscribing to security advisories if available

## Contact

For security-related inquiries:
- Email: blaine.winslow@gmail.com
- GitHub: [https://github.com/cbwinslow](https://github.com/cbwinslow)

We appreciate your efforts to responsibly disclose your findings and will make every effort to acknowledge your contributions.