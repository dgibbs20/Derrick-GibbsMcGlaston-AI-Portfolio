# AI-Based Stock News Sentiment Tracker
## Automated Financial News Analysis Using Generative AI

**Course**: ITAI-2372 – Artificial Intelligence Applications  
**Student**: Derrick K. Gibbs-McGlaston  
**Assignment**: In-Class Project – Web Crawler & NLP

---

## Problem Overview

Investors are constantly influenced by financial news, but it is **not realistic** to read and interpret hundreds of articles every day.

News about:
- Earnings reports
- Forward guidance
- Regulatory changes
- Market conditions

...can quickly change how investors feel about a stock.

**The Challenge**: How do you stay informed without drowning in information?

**The Solution**: Use AI to automatically analyze financial news and summarize overall market sentiment for selected stocks.

---

## Project Goal

Demonstrate how **generative AI** can:
1. Identify whether news coverage around a stock is mostly positive, negative, or neutral
2. Explain *why* that sentiment exists
3. Provide actionable insights for investors

---

## Selected Stocks

For this project, the following five well-known stocks were analyzed:

| Ticker | Company |
|--------|---------|
| **MSFT** | Microsoft |
| **GOOGL** | Alphabet (Google) |
| **AAPL** | Apple |
| **TSLA** | Tesla |
| **META** | Meta Platforms |

**Why these companies?**  
They receive frequent media coverage and are commonly discussed in financial news, providing rich data for sentiment analysis.

---

## Data Collection (News Crawling)

### Sources

Financial news articles are collected from **trusted public sources**:
- Yahoo Finance
- Reuters
- CNBC

### Crawling Process

For each stock, recent articles are gathered by searching for:
- Company name (e.g., "Microsoft")
- Stock ticker (e.g., "MSFT")

### Data Extracted

From each article, the following information is collected:
1. **Headline** – The article title
2. **Main article text** – Full body content
3. **Stock association** – Which company the article is about

**Important**: Only **recent articles** are used so that the sentiment reflects **current market conditions**.

---

## Use of Generative AI

A **generative AI language model** (e.g., GPT-based) is used to analyze the news articles.

The AI reads the article text and performs **three tasks**:

### 1. Sentiment Classification

Each article is labeled as:
- ✅ **Positive**
- ⚠️ **Neutral**
- ❌ **Negative**

### 2. Keyword Identification

The AI extracts **important words or phrases** that explain the sentiment, such as:
- "Earnings beat expectations"
- "Revenue growth accelerating"
- "Regulatory concerns mounting"
- "Demand softening"

### 3. Insight Generation

Based on the sentiment and keywords, the AI generates a **short explanation** describing what is driving the sentiment for each stock.

**Example**:  
*"Apple sentiment was positive due to strong earnings results and continued growth in its services business."*

---

## Daily Sentiment Scoring

To calculate **daily sentiment** for each stock, a simple scoring system is used:

| Sentiment | Score |
|-----------|-------|
| Positive  | +1    |
| Neutral   | 0     |
| Negative  | -1    |

All article scores for the same stock on the same day are **averaged** to produce a **daily sentiment score**.

This makes it easy to compare sentiment between different stocks.

---

## Output Example

### Daily Sentiment Summary

| Stock | Daily Sentiment Score |
|-------|-----------------------|
| AAPL  | +0.8 (Positive)       |
| TSLA  | -0.6 (Negative)       |
| MSFT  | +0.1 (Neutral)        |
| GOOGL | +0.7 (Positive)       |
| META  | 0.0 (Neutral)         |

---

### Generated Insights

**AAPL (Apple)**: Sentiment was **positive** due to strong earnings results and continued growth in its services business.

**TSLA (Tesla)**: Sentiment turned **negative** following earnings concerns and pressure on vehicle pricing.

**MSFT (Microsoft)**: Sentiment remained **neutral** as positive AI investments were balanced by stable but slower cloud growth.

**GOOGL (Alphabet)**: Sentiment was **positive** after improvements in advertising revenue and continued AI development.

**META (Meta Platforms)**: Sentiment stayed **neutral** as advertising growth was offset by higher operating costs.

---

## Technical Architecture

### Step 1: Web Crawling
- **Tool**: Python (BeautifulSoup, Scrapy, or Selenium)
- **Task**: Scrape headlines and article text from Yahoo Finance, Reuters, CNBC
- **Output**: Structured data (headline, text, stock ticker, date)

### Step 2: Text Preprocessing
- Remove HTML tags
- Filter out irrelevant content (ads, navigation links)
- Normalize text (lowercase, remove special characters)

### Step 3: AI Sentiment Analysis
- **Model**: Generative AI language model (e.g., GPT-4, Claude)
- **Prompt Engineering**: Carefully crafted prompts to ensure consistent sentiment classification
- **Output**: Sentiment label (Positive/Neutral/Negative) + keywords + explanation

### Step 4: Aggregation & Scoring
- Group articles by stock and date
- Calculate daily sentiment score (average of article scores)
- Generate summary insights

### Step 5: Visualization (Optional)
- Line chart showing sentiment trends over time
- Heatmap comparing sentiment across stocks
- Word cloud of most common keywords

---

## Why This Matters

### For Individual Investors
- **Save time**: No need to read hundreds of articles manually
- **Reduce bias**: AI provides objective sentiment analysis
- **Spot trends**: Identify when sentiment is shifting before prices react

### For Institutional Investors
- **Scalability**: Analyze sentiment for hundreds or thousands of stocks simultaneously
- **Real-time monitoring**: Track sentiment changes intraday
- **Alpha generation**: Use sentiment data as a signal in quantitative trading models

### For AI Practitioners
- **NLP application**: Practical use case for natural language processing
- **Data pipeline**: Experience building end-to-end systems (crawling → processing → analysis → output)
- **Real-world impact**: Financial markets are data-rich environments where AI adds measurable value

---

## Challenges & Limitations

### 1. Data Quality
**Problem**: Not all news sources are equally reliable. Some articles are opinion pieces, not factual reporting.

**Solution**: Filter sources carefully. Prioritize trusted financial news outlets.

---

### 2. Sentiment Nuance
**Problem**: Financial news can be nuanced. An article might have positive earnings but negative forward guidance.

**Solution**: Use advanced NLP models that can detect mixed sentiment and context.

---

### 3. Market Timing
**Problem**: Sentiment analysis is a lagging indicator. By the time news is published, the market may have already reacted.

**Solution**: Combine sentiment analysis with real-time price/volume data for more timely signals.

---

### 4. Overfitting to Headlines
**Problem**: Headlines are often sensationalized. The body text may tell a different story.

**Solution**: Analyze the full article text, not just headlines.

---

## Real-World Application: Connection to Aitherium

This sentiment tracker is a **proof of concept** for a module that could be integrated into **Aitherium Trading System**.

**How it would work**:
1. Aitherium's stock trading module monitors sentiment scores in real time
2. If sentiment shifts sharply (e.g., from +0.8 to -0.3 in one day), it triggers additional analysis
3. The system adjusts position sizing or exits trades before market sentiment fully reflects in price

**Example**:
- Tesla earnings report drops at 4 PM (after market close)
- Sentiment tracker analyzes articles overnight
- Sentiment score: -0.7 (very negative)
- Aitherium pre-market: Sells TSLA position before market opens and price drops

**The edge**: Acting on sentiment *before* the broader market reacts.

---

## Conclusion

This project demonstrates how **generative AI** can be used to:
- Automatically analyze financial news
- Summarize market sentiment
- Provide actionable insights for investors

By combining:
- **Web crawling** (data collection)
- **NLP** (sentiment analysis)
- **Simple scoring** (quantification)

The system provides an **easy-to-understand daily view** of how investors may be reacting to recent events.

**The benefit**: Investors can save time and better understand overall market mood without reading every article individually.

**The future**: This type of sentiment analysis will become standard in AI-powered trading systems, risk management platforms, and investment research tools.

---

**Author**: Derrick K. Gibbs-McGlaston  
**Course**: ITAI-2372 – Artificial Intelligence Applications  
**Institution**: Houston Community College  
**Instructor**: Prof. Anna Devarakonda
