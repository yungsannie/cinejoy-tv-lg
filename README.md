# Cinejoy for LG webOS TV — 2.0.0

A packaged webOS TV catalogue interface for the LG 55UN70006LA / webOS 5.x target.

## Included
- 1920×1080 TV-first layout
- TMDB trending, popular and top-rated movie/TV rows
- Search across movies and TV
- Provider browsing using the Netherlands (`NL`) watch-provider region
- Genre browsing
- Title detail pages with overview, rating, genres and cast
- TV season and episode information
- Cinejoy title-page handoff (`/movie/{TMDB_ID}` or `/series/{TMDB_ID}`)
- D-pad spatial focus navigation, OK/click activation, pointer focus and Back handling

## First launch: TMDB token required
TMDB requires application authentication. On first launch, open Settings and paste your **TMDB API Read Access Token**. The app validates it against `/configuration` and stores it in local storage on the TV. No token is bundled in this package.

Create a free non-commercial developer account at https://www.themoviedb.org/ and request an API key from Account Settings → API. Copy the **API Read Access Token** (not the shorter API key) from the API settings page. TMDB's API is free for non-commercial use subject to its terms and attribution requirements.

## Install
Install `com.sander.cinejoy_2.0.0_all.ipk` using the same Homebrew/IPK installation method that worked for the previous Cinejoy package. If your installer only accepts a ZIP, use `Cinejoy-webOS-2.0.0.zip` and select the included `.ipk` inside it; do not install the source folder.

## Important limitations
- The catalogue metadata comes from TMDB, not Cinejoy. Provider availability is queried for the Netherlands and can differ from what Cinejoy lists.
- Selecting **Open on Cinejoy** navigates to the matching Cinejoy movie/series page. It does not guarantee that Cinejoy provides a working stream for every title.
- This package has been syntax-checked and its IPK archive structure has been verified, but it has **not** been installed or tested on a physical LG TV in this environment.
- The TV needs internet access to reach `api.themoviedb.org`, TMDB image CDN, and `cinejoy.pk`.

## Source
The editable web app is in `app/`. The IPK contains the same app files.

## Attribution
This product uses the TMDB API but is not endorsed or certified by TMDB. Movie and TV metadata and images are provided by TMDB.
