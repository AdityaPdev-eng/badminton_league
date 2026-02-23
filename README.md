# README

# Badminton League Manager

A simple web application to manage a badminton league, track players, record matches, and view rankings.

## Features

- **Player Management**: Add and remove players (can't remove players who have played matches)
- **Match Tracking**: Record match results between players with timestamps
- **Leaderboard**: View player rankings based on wins, with win percentages

## Tech Stack

- Ruby on Rails
- PostgreSQL
- Basic HTML/CSS (no frameworks)

## Setup

1. Clone the repository
2. Install dependencies: `bundle install`
3. Create database: `rails db:create`
4. Run migrations: `rails db:migrate`
5. (Optional) Load seed data: `rails db:seed`
6. Start server: `rails server`
7. Visit `http://localhost:3000`

## Usage

1. **Add Players**: Navigate to Players → Add New Player
2. **Record Matches**: Go to Matches → Record New Match (select winner and loser)
3. **View Rankings**: Check the Leaderboard page for standings
