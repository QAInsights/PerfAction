# 🚀 PerfAction 

[![](https://img.shields.io/badge/dev.to-Actions%20Hackathon-blue)](https://dev.to/qainsights/perfaction-run-jmeter-performance-tests-191)
[![saythanks](https://img.shields.io/badge/say-thanks-1EAEDB.svg)](https://saythanks.io/to/catch.nkn%40gmail.com)
[![](https://img.shields.io/badge/license-MIT-0a0a0a.svg?style=flat&colorA=1EAEDB)](https://qainsights.com)
[![](https://img.shields.io/badge/%E2%9D%A4-QAInsights-0a0a0a.svg?style=flat&colorA=1EAEDB)](https://qainsights.com)
[![](https://img.shields.io/badge/%E2%9D%A4-YouTube%20Channel-0a0a0a.svg?style=flat&colorA=1EAEDB)](https://www.youtube.com/user/QAInsights?sub_confirmation=1)

This GitHub Action helps to automate performance testing using [Apache JMeter](https://jmeter.apache.org/) and its [plugins](https://jmeter-plugins.org/). 

Authoring a test plan before running it in CI? Try [Feather Wand Free](https://jmeter.ai/feather-wand-free/), a JMeter AI agent plugin that's free to start with no API key. See [Feather Wand on GitHub](https://github.com/QAInsights/jmeter-ai) for installation and docs.

PerfAction also featured in `LoadTestWorld 2021` conference.

![PerfAction for JMeter](./assets/Banner.jpg)

# 🤔 How to use this GitHub Action?

## Prerequisites

Following are the prerequisites for this GitHub Action:

* `test-plan-path`
  * Mandatory
  * JMeter test plan and its dependencies such as test data, plugins etc
* `args`
  * Optional
  * Additional arguments you can pass it to your test plan execution
* `results-file`
  * Optional
  * If you want your result to have a different extension than jtl such as `.csv` default value `result.jtl`.
* `plugins`
  * Optional
  * Comma-separated [JMeter plugins](https://jmeter-plugins.org/) to install before the test, e.g. `jpgc-casutg,bzm-parallel=0.11`

PerfAction runs on the [`qainsights/jmeter:5.6.3-plugins`](https://hub.docker.com/r/qainsights/jmeter) image (Apache JMeter 5.6.3 on Java 21). It already includes `jpgc-udp`, `jpgc-standard`, `jpgc-graphs-basic`, `jpgc-graphs-additional`, `bzm-parallel` and `bzm-random-csv`. The step fails when JMeter exits with an error.

## 👇 Usage

### Example #1 with no arguments 

```yaml
- name: JMeter Test
  uses: QAInsights/PerfAction@v5.6.3
  with:
    test-plan-path: ./TestPlans/S01_SimpleExample/S01_SimpleExample.jmx
    args: ""
- name: Upload Results
  uses: actions/upload-artifact@v4
  with:
    name: jmeter-results
    path: result.jtl
    if-no-files-found: error
```

### Example #2 with arguments

```yaml
- name: JMeter Test
  uses: QAInsights/PerfAction@v5.6.3
  with:
    test-plan-path: ./TestPlans/S01_SimpleExample/S01_SimpleExample.jmx
    args: "-H my.proxy.server -P 8000"
    
- name: Upload Results
  uses: actions/upload-artifact@v4
  with:
    name: jmeter-results
    path: result.jtl
    if-no-files-found: error
```
### Example #3 with arguments to Generate HTML Reports

Please make sure that you create a directory where you want to generate HTML report.

```yaml
- name: Create reports directory
  run: mkdir reports

- name: JMeter Test
  uses: QAInsights/PerfAction@v5.6.3
  with:
    test-plan-path: ./TestPlans/S01_SimpleExample/S01_SimpleExample.jmx
    args: "-e -o ./reports/html/"
    
- name: Upload Results
  uses: actions/upload-artifact@v4
  with:
    name: jmeter-results
    path: result.jtl
    if-no-files-found: error

- name: Upload HTML Reports
  uses: actions/upload-artifact@v4
  with:
    name: jmeter-html-reports
    path: reports
    if-no-files-found: error
```

## 📥 Download JMeter Test Results

By default, this GitHub Action will log the performance statistics under `result.jtl`. After the execution, it will be uploaded to the GitHub artifacts.

To download the JMeter results, go to your `Actions` and then click on the executed workflow, then click on `jmeter-results` link which will download the zip file.

![Download-JMeter-Results](./assets/Download-JMeter-Results.jpg)
