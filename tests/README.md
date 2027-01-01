# Website Testing Suite

This directory contains comprehensive tests for the denhamparry.co.uk website.

## Test Categories

### 1. Hugo Build Tests (`hugo/`)

- Verifies Hugo builds successfully
- Checks generated file structure
- Validates HTML output
- Ensures static assets are copied correctly

### 2. Functional Tests (`functional/`)

- **Navigation Tests**: Menu, links, and page routing
- **Content Tests**: Proper rendering of talks and metadata
- **Theme Tests**: Dark/light mode switching
- **SEO Tests**: Meta tags and structured data

### 3. Accessibility Tests (`accessibility/`)

- WCAG 2.1 AA compliance
- Keyboard navigation
- Screen reader compatibility
- Colour contrast validation
- ARIA labels and semantic HTML

### 4. Spelling Tests (`cspell.json`)

- UK English spelling validation
- Technical term recognition
- Custom dictionary support for domain-specific words

## Running Tests Locally

### Prerequisites

Use Node.js 22.18 or later, Hugo, the PaperMod submodule and Chrome for
Puppeteer. Install
[Lychee 0.25.0](https://github.com/lycheeverse/lychee/releases/tag/lychee-v0.25.0)
on your PATH for link checks. CI uses the same release.

```bash
# Install dependencies
npm install
```

### Run All Tests

```bash
# Run the complete test suite
./test.sh

# Or run individual test suites
npm test                    # Hugo, functional and accessibility (server required)
npm run test:hugo          # Hugo build tests only
npm run test:functional    # Functional tests only
npm run test:accessibility # Accessibility tests only
npm run test:links        # Link validation only
npm run test:spell         # Spelling tests only
```

### Running Tests Individually

#### Hugo Build Tests

```bash
node tests/hugo/test-hugo-build.js
```

#### Functional Tests (requires Hugo server)

```bash
# Start Hugo server in one terminal
hugo server

# Run tests in another terminal
npm run test:functional
```

#### Accessibility Tests (requires Hugo server)

```bash
# Start Hugo server in one terminal
hugo server

# Run tests in another terminal
node tests/accessibility/test-accessibility.js
```

#### Spelling Tests

```bash
npm run test:spell
```

cspell checks Markdown and text files using UK English and the custom dictionary
in `.spelling.txt`.

## CI/CD Integration

Tests run automatically on:

- Every push to `main` branch
- Every pull request

GitHub Actions workflow includes:

- Hugo build verification
- Functional testing
- Accessibility testing
- Link checking
- HTML validation
- Security header checks
- Lighthouse performance audits
- Spelling validation (UK English)
- Commit message conformance

## Writing New Tests

### Adding Functional Tests

Create new test files in `tests/functional/` using Node’s test runner:

```javascript
const { describe, test } = require("node:test");
const { expect } = require("expect");

describe("Feature Name", () => {
  test("specific behavior", async () => {
    expect(1 + 1).toBe(2);
  });
});
```

### Accessibility Guidelines

When adding new features, ensure:

- All images have alt text
- Interactive elements are keyboard accessible
- Sufficient colour contrast (4.5:1 for normal text)
- Proper heading hierarchy
- Form labels are associated with inputs

## Test Results

Test results in CI are available in:

- GitHub Actions tab for each PR/commit
- Netlify preview deployments for PRs
- Lighthouse reports for performance metrics

## Troubleshooting

### Tests fail locally but pass in CI

- Ensure Hugo version matches CI (check `.github/workflows/test.yml`)
- Clear Hugo cache: `hugo mod clean`
- Rebuild: `hugo --gc`

### Accessibility test failures

- Use browser DevTools accessibility inspector
- Check axe DevTools extension for detailed reports
- Refer to specific WCAG guidelines linked in test output

### Link checker false positives

Build with `npm run build` before running `npm run test:links`. Lychee checks
generated HTML offline, resolving site URLs against `public/`. Directory links
need an index.html. CI also checks external URLs in generated HTML as an
advisory step. The monthly workflow checks external links in Markdown
separately. Review the exclusions in package.json before adding exceptions.

### Spelling test issues

Correct typos in the source file. For valid technical terms and proper nouns,
add one word per line to `.spelling.txt`, then run `npm run test:spell` again.
