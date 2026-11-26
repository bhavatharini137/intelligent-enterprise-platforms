# Salesforce Platform Engineering

A source-controlled Salesforce application development workspace focused on CRM architecture, platform automation, Apex development, Lightning Web Components and enterprise integrations.

## Engineering Scope

This workspace contains implementations covering:

- Salesforce data modelling and CRM configuration
- Business process automation using Salesforce Flow
- Apex classes, triggers and automated tests
- Lightning Web Components
- REST API integrations
- Enterprise integration patterns with MuleSoft

## Project Structure

```text
SalesforcePlatform/
├── force-app/
│   └── main/default/
├── config/
├── manifest/
├── scripts/
├── sfdx-project.json
└── package.json
```

## Development Environment

- Salesforce CLI
- Visual Studio Code
- Salesforce Developer Edition
- Git and GitHub

## Development Commands

Authorize an org:

```bash
sf org login web --alias dev-org --instance-url https://login.salesforce.com --set-default
```

Check connected orgs:

```bash
sf org list
```

Deploy source:

```bash
sf project deploy start --source-dir force-app/main/default --target-org dev-org
```

Run Apex tests:

```bash
sf apex run test --target-org dev-org --wait 10
```

## Engineering Principles

- Maintainable and modular code
- Bulk-safe Apex implementations
- Automated test coverage
- Secure data access
- Reusable integration components
- Version-controlled metadata

## Project Status

Development environment initialized. Application features and implementation documentation will be added as they are developed and validated.