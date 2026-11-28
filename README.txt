SIGNAL SEO — single-page audit agent

START: Double-click START.bat on Windows. Requires Python 3.10+ with Tkinter.
No pip install or n8n setup required. Enter a URL and click Audit website.
Try sample runs against a clearly labeled fictional page without network access.

OUTPUT: A styled HTML report and structured JSON in reports/.
Open the report and select Print / Save PDF to create a PDF manually.

AI: Enable the checkbox and enter an OpenAI API key. The key is kept in memory
and is never written to reports. A page excerpt and audit evidence are sent to
OpenAI only when AI is enabled. API charges apply. Default model gpt-4.1-mini
can be changed in the model field. AI failures preserve the rule-based report.
The AI integration uses https://developers.openai.com/api/reference/resources/responses/methods/create

COMMAND LINE:
  python seo_agent.py https://example.com
  python seo_agent.py --demo
  python seo_agent.py https://example.com --ai
The --ai option reads OPENAI_API_KEY from your environment.
Optional: --model MODEL_NAME and --output DIRECTORY.

CHECKS: title, title length, description, description length, H1 count,
missing image alt attributes, canonical presence, viewport, language,
HTTPS, meta noindex, Open Graph title.

LIMITATIONS: MVP, one HTML page per run, no JavaScript rendering or crawling.
It does not measure rankings, traffic, Core Web Vitals, backlinks, robots.txt,
HTTP indexing headers or canonical validity. Scores and length guidelines are
heuristics. Blank alt text is valid for decorative images and needs human review.
Some sites block automated requests. Errors are shown rather than invented data.
No background schedule, automatic PDF generation, n8n integration or hosting.
