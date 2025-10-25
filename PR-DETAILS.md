## Overview

This PR introduces two smart contracts that track and analyze the psychological phenomenon of overidentifying with Spotify Wrapped statistics on the Stacks blockchain.

## Changes

### New Contracts

#### 1. top-artist-self-worth-correlation-engine.clar (250 lines)
A comprehensive contract that measures the identity crisis experienced when discovering your top artist is embarrassingly basic.

**Key Features:**
- User profile management with self-worth metrics
- Top artist tracking with popularity correlation
- Embarrassment score calculation based on mainstream popularity
- Identity crisis level determination
- Crisis moment history logging
- Wrapped reveal journal entries
- Artist statistics aggregation

**Public Functions:**
- `create-user-profile` - Initialize user tracking
- `record-top-artist` - Log #1 artist with popularity score
- `update-self-worth-metric` - Track emotional state changes
- `record-crisis-moment` - Document identity crisis events
- `log-wrapped-journal` - Record before/after Wrapped emotional states

**Read-Only Functions:**
- `get-user-profile` - Retrieve complete user data
- `get-identity-crisis-level` - Check current crisis intensity
- `get-embarrassment-score` - View calculated embarrassment
- `get-artist-stats` - View aggregate artist data
- `get-crisis-moment` - Retrieve specific crisis event
- `get-journal-entry` - Access Wrapped journal entries
- `get-total-users` - Global user count
- `get-global-stats` - Platform-wide statistics

#### 2. genre-diversity-pretension-calculator.clar (345 lines)
A sophisticated contract that tracks playlist curation behaviors and calculates how much users are pretending to have diverse taste for social validation.

**Key Features:**
- Playlist entry management with genre diversity tracking
- Pretension score calculation based on obscure vs mainstream balance
- Authenticity rating system
- Strategic genre addition detection
- Wrapped preparation phase tracking
- Curation behavior logging with motivation analysis

**Public Functions:**
- `initialize-user-tracking` - Start user monitoring
- `add-playlist-entry` - Record playlist with diversity metrics
- `track-genre-addition` - Log new genre with strategic intent flag
- `calculate-current-pretension-score` - Compute comprehensive pretension metrics
- `log-curation-behavior` - Document curation actions and motivations
- `start-wrapped-preparation` - Begin pre-Wrapped optimization phase

**Read-Only Functions:**
- `get-user-data` - Retrieve user playlist data
- `get-pretension-score` - View calculated pretension level
- `get-authenticity-rating` - Check authenticity score
- `get-wrapped-readiness` - Assess profile impressiveness
- `get-playlist-entry` - Access specific playlist data
- `get-genre-info` - View genre tracking details
- `get-curation-behavior` - Retrieve behavior logs
- `get-wrapped-prep` - Check preparation status
- `get-global-stats` - Platform-wide metrics
- `assess-pretension-level` - Get human-readable pretension category

## Technical Implementation

### Data Structures
Both contracts use sophisticated data mapping systems:
- Principal-based user profiles
- Composite key maps for historical tracking
- Global aggregation variables
- Multi-dimensional behavior analysis

### Algorithms
- **Embarrassment Calculation**: Popularity-based scoring with thresholds
- **Crisis Level Determination**: Multi-factor analysis combining embarrassment and self-worth
- **Pretension Scoring**: Genre diversity + obscurity bonus - mainstream penalty
- **Authenticity Rating**: Inverse correlation with pretension and strategic behavior
- **Wrapped Readiness**: Threshold-based assessment of profile impressiveness

### Security
- Principal-based access control
- Input validation on all public functions
- Error handling with descriptive error codes
- Protected map updates with proper authorization checks

## Testing
Contract syntax validated with `clarinet check` - all checks passed successfully.

## Impact
- Enables decentralized tracking of music streaming psychology
- Provides immutable records of identity formation through algorithms
- Creates transparent analysis of performative music curation
- Documents the cultural phenomenon of Wrapped anxiety

## Future Enhancements
- Social comparison features
- Trend analysis over multiple Wrapped seasons
- Community pretension leaderboards
- Recovery tracking and emotional resilience metrics
