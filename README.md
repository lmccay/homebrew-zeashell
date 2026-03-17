# Homebrew Tap for ZeaShell

This is the Homebrew tap for [ZeaShell](https://github.com/open-tempest-labs/zeashell), a DataFrame shell for modern file formats.

## Installation

```bash
# Add the tap
brew tap lmccay/zeashell

# Install ZeaShell
brew install zeashell
```

## Updating

```bash
brew update
brew upgrade zeashell
```

## What is ZeaShell?

ZeaShell is a production-ready Go CLI for data processing with an embedded ZeaFrame DataFrame library. It supports:

- **Multi-format**: CSV, TSV, JSON, JSONL, XML, Parquet
- **HTTP/HTTPS**: Load data directly from URLs
- **Path-based columns**: Nested structures flattened automatically
- **Powerful filtering**: SQL-like expressions with wildcards
- **Unix pipes**: Full pipe compatibility

## Quick Example

```bash
# Load and filter data
zea load sales.csv | zea filter "amount > 100"

# Load from URL
zea load "https://example.com/data.csv" | zea group region --sum=amount

# Cross-format conversion
zea load data.csv | zea store output.parquet
```

## Links

- **GitHub**: https://github.com/open-tempest-labs/zeashell
- **Releases**: https://github.com/open-tempest-labs/zeashell/releases
- **Issues**: https://github.com/open-tempest-labs/zeashell/issues
