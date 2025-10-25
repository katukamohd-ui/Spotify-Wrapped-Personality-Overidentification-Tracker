# Spotify-Wrapped-Personality-Overidentification-Tracker

A blockchain-based system that chronicles how deeply you read into algorithm-generated listening statistics and measures your music identity crisis.

## Overview

This project uses Clarity smart contracts to track and analyze the psychological phenomenon of overidentifying with Spotify Wrapped statistics. It provides two core systems:

1. **Top Artist Self-Worth Correlation Engine** - Measures the identity crisis experienced when your #1 artist is embarrassingly basic
2. **Genre Diversity Pretension Calculator** - Tracks how you curate playlists to appear cooler for next year's Wrapped

## Features

### Top Artist Self-Worth Correlation Engine
- Track user listening patterns and top artist rankings
- Calculate correlation between artist popularity and self-worth metrics
- Record identity crisis moments when discovering your music taste is "basic"
- Store historical data for year-over-year comparison
- Generate embarrassment scores based on mainstream popularity

### Genre Diversity Pretension Calculator
- Monitor playlist curation behaviors
- Track genre diversity improvements over time
- Calculate pretension scores based on obscure artist additions
- Measure authenticity vs. social performance in music choices
- Record strategic playlist adjustments before Wrapped season

## Technical Stack

- **Blockchain**: Stacks
- **Smart Contract Language**: Clarity
- **Development Framework**: Clarinet
- **Testing**: Clarinet test suite with Vitest

## Project Structure

```
├── contracts/
│   ├── top-artist-self-worth-correlation-engine.clar
│   └── genre-diversity-pretension-calculator.clar
├── tests/
│   ├── top-artist-self-worth-correlation-engine.test.ts
│   └── genre-diversity-pretension-calculator.test.ts
├── settings/
│   ├── Devnet.toml
│   ├── Testnet.toml
│   └── Mainnet.toml
├── Clarinet.toml
├── package.json
└── README.md
```

## Getting Started

### Prerequisites

- [Clarinet](https://docs.hiro.so/clarinet/getting-started) installed
- Node.js and npm (for testing)

### Installation

1. Clone the repository:
```bash
git clone https://github.com/katukamohd-ui/Spotify-Wrapped-Personality-Overidentification-Tracker.git
cd Spotify-Wrapped-Personality-Overidentification-Tracker
```

2. Install dependencies:
```bash
npm install
```

3. Check contracts:
```bash
clarinet check
```

### Running Tests

```bash
npm test
```

### Deployment

Deploy to Devnet:
```bash
clarinet deploy --devnet
```

Deploy to Testnet:
```bash
clarinet deploy --testnet
```

## Contract Details

### top-artist-self-worth-correlation-engine.clar

Handles the tracking and analysis of how your top artist choices correlate with your sense of self-worth.

**Key Functions:**
- `record-top-artist` - Log your #1 artist
- `calculate-embarrassment-score` - Compute how basic your taste is
- `get-identity-crisis-level` - Retrieve your current crisis status
- `update-self-worth-metric` - Track emotional responses to Wrapped reveals

### genre-diversity-pretension-calculator.clar

Manages the calculation of how much you're pretending to have diverse taste just to look cool.

**Key Functions:**
- `add-playlist-entry` - Record playlist curation decisions
- `calculate-pretension-score` - Measure authenticity vs. performance
- `track-genre-addition` - Log strategic genre diversification
- `get-wrapped-readiness` - Check if your profile looks impressive enough

## Use Cases

1. **Self-Awareness Tool**: Track your emotional investment in algorithmic validation
2. **Social Commentary**: Document the performative aspects of music streaming culture
3. **Behavioral Analysis**: Study patterns in music taste curation before Wrapped season
4. **Historical Archive**: Maintain immutable records of your music identity evolution

## Contributing

Contributions are welcome! Please feel free to submit pull requests or open issues for bugs and feature requests.

## License

MIT License - See LICENSE file for details

## Acknowledgments

Built with Clarity on Stacks blockchain, documenting the very real phenomenon of Spotify Wrapped anxiety in a decentralized, permanent way.
