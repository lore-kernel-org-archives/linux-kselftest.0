Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929156;
	b=bG5JT9+whCzCeAT7Amq7WVnAwaDlddP3XVHnvJyu5TKLOgE2x3JZ+qFgMqEgxwepbi3t
	 C1bunKa0G4UQHDyb6h+eVkhugSdpcplght9e0LuYCzu7R4hWNWP0QjoH/DI1IUjTtSARz
	 iVpYpDGnE5DVpsFKudTIHaukg8xdmyQTs7bSZlsT8eOuyY1XajZtsfcKt60N2ufoJ7O5D
	 DlFJpK0Bxho0qMf1YeFCtrT5DpI1Q8iPW2Lz8hK1/81zyFYTDer1j4jTsHLo+2v4SyDxV
	 Qy36jws3bBjEs6rAyQcrURhnE2Hmrs3zYmV1SqRW21wg1IPGZT1SFem2Qh5Yh8QtHGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929156;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uco1DAdJ9RT1MQJq2kPTLQGXNJjFZYaWku78qTfjewk=;
	b=g+W5x84QoUCegMqXtVeukMBcwTXFwy1IuHbXpSluiJdbEJDWyetUbJhKkpexZGgyUYB/
	 LlJZDiC0Z7GPfyVNDYi69XUvah0MDHLChR5HbQZT/QEYz5suNvQnAXF4T3PafPkOWmQLY
	 3m0LLXImMdoUO3E/bJBu5mz5NX3UsCT0Pl71sYIEWfkyuLjgBtDWKOGXoZs8I5ghI2maA
	 R2uBP1mu2v3qTnqOtp4oDcpvVt8gX6CsymAmBlzsywQ1jVmS4EFEG+jEqrMRssLQmjgCb
	 cn5rLW3R6PeV52VswW2TWsRLyZn1mAR+VVlCF6zlDIhMhV5DvlutkvUQU6ta3zF/SyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1W5GUvW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FBE606A31D;
	Thu, 10 Dec 2026 18:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1W5GUvW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE7C51F00936;
	Thu, 10 Dec 2026 18:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929156;
	bh=uco1DAdJ9RT1MQJq2kPTLQGXNJjFZYaWku78qTfjewk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=n1W5GUvW9zIBne994RjcJRHfxLozDbUvA3E6hR2VXa6ALl2qLgPAFz2LefTmzg/9u
	 ibg9Mi0oSS6Pc2Ghx1NZ/eAG19RUFsTv83tyFx6fLxS2cGkgOCFJnunZ4siKs19pEH
	 GjJqfEjbEMrCpnOsuYUsLLtwln/Y2flo6C9XAMQJq6XjsAixIXTsN2qnJEyB0KuyxQ
	 ZxEs5u3fBalkUeSWf3BgZpxfw5HlJ9RVFZuPax5vDoZNUEp+6DmUuEXkwUaBjmUniQ
	 MKgWSEGQGUiJlNGiPfdnNYYSIpTy2MQnvujpDtu2ykAPZfgeXZxYCjPT6HRO1d2tPH
	 15c0xOdHff/vg==
Subject: Re: [PATCH net-next v3 1/4] selftests: drv-net: kperf: support
 request-response tests
From: netdev-bot+sashiko@kernel.org
To: sdf.kernel@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 edumazet@kernel.org, shuah@kernel.org, bjorn@kernel.org, sdf@fomichev.me,
 maciej.fijalkowski@intel.com, willemb@google.com,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 10 Dec 2026 18:59:15 +0000
Message-ID: <179692915545.3148.14060264434580118600@kernel.org>
In-Reply-To: <20261209172046.715934-2-sdf.kernel@gmail.com>
References: <20261209172046.715934-2-sdf.kernel@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] KperfRunner.parse() checks only the throughput values.
- [Low] The commit message and the new KperfResult docstring explain the
  single-connection limit with garbled wording.

--

selftests: drv-net: kperf: support request-response tests

This commit makes KperfResult also report the request-response
transaction rate. When --time-stats 2 is used, it also reports the latency
percentiles and the maximum seen by the source side. KperfRunner.parse()
collects these from the Source section and keeps the first value of each
metric.

> diff --git a/tools/testing/selftests/drivers/net/lib/py/kperf.py b/tools/testing/selftests/drivers/net/lib/py/kperf.py
> index 8ee8c5ba2ff7b..3092d3c56b7f7 100644
> --- a/tools/testing/selftests/drivers/net/lib/py/kperf.py
> +++ b/tools/testing/selftests/drivers/net/lib/py/kperf.py

[ ... ]

> @@ -13,14 +15,29 @@ from lib.py import cmd, ksft_pr, rand_port, wait_port_listen
>  
>  _SECTION_RE = re.compile(r"==\s+(Source|Target)\b")
>  _RATE_RE = re.compile(r"\b(Tx|Rx)\s*([0-9]+(?:\.[0-9]+)?)\s+Gbps\b")
> +_RPS_RE = re.compile(r"\b([0-9]+(?:\.[0-9]+)?) RPS\b")
> +_LAT_RE = re.compile(
> +    r"\b(p25|p50|p90|p99|p999|p9999|max):([0-9]+(?:\.[0-9]+)?)us\b")
>  
>  
>  @dataclass
>  class KperfResult:
> -    """Aggregate throughput (Gbps) of both endpoints."""
> +    """Aggregate throughput (Gbps) of both endpoints. Request-response tests
> +    also tell the rate (per second) of the source, which sends the requests,
> +    and with --time-stats 2 its latencies (usec). They should run one
> +    connection: of more, the first value kperf reports for each is kept.

[Severity: Low]
This isn't a bug, but "of more" looks like a typo for "if more" (or "with
more connections"). The same wording is in the commit message:

  Request-response tests should run one connection; of more,
  the first value kperf reports for each metric is kept.

> +    """

[ ... ]

> @@ -149,9 +167,20 @@ class KperfRunner:
>                  if (section, direction) in (("Source", "Tx"),
>                                               ("Target", "Rx")):
>                      throughput[section].append(float(value))
> +            if section != "Source":
> +                continue
> +
> +            # Request-response tests run one connection, keep the first
> +            # value kperf reports for each metric
> +            match = _RPS_RE.search(line)
> +            if match:
> +                rr.setdefault("rate", float(match.group(1)))
> +            for name, value in _LAT_RE.findall(line):
> +                key = "lat_max" if name == "max" else name
> +                rr.setdefault(key, float(value))
>  
>          if not all(throughput.values()):
>              raise ValueError("incomplete kperf result")
>  
>          return KperfResult(sum(throughput["Source"]),
> -                           sum(throughput["Target"]), **rr)
> +                           sum(throughput["Target"]), **rr)

[Severity: Low]
Should KperfRunner.parse() also check the request-response metrics?

When throughput is missing, parse() raises ValueError("incomplete kperf
result"). Nothing in rr is checked. If the Source section has no " RPS"
or "pNN:<num>us" tokens, KperfResult is still built and rate and
p25..lat_max stay None.

The new regexes are also stricter than _RATE_RE:

  _RPS_RE = re.compile(r"\b([0-9]+(?:\.[0-9]+)?) RPS\b")

This accepts exactly one literal space and no unit prefix, while
_RATE_RE uses \s* and \s+. Also, _LAT_RE keeps the first "max:<num>us"
it finds on any Source line. That may not be the latency maximum if
another microsecond max statistic is printed in that section.

The only user in the series is _report() in perf/rr.py, added in
"selftests: drv-net: add a closed-loop request-response test":

  ksft_metric("rate", result.rate, goal="higher")

ksft_metric() prints None as "value":null and does not fail. So a parse
miss would show up as a null metric while the test still passes. A
missing throughput, by contrast, fails the test.

Could parse() raise when a request-response run produces no rate (or no
latencies with --time-stats 2), the same way it does for throughput?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209172046.715934-1-sdf.kernel%40gmail.com
