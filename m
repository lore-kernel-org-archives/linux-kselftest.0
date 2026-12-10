Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929158;
	b=LP4doiSg0upyMmUkCW2xygaH2fpKkbVuNx7nFkBzdXfuCkVE4DENe6z9jOuR0VS9NQOU
	 e/S6PoboAzIX1Lic4CS5FKmpUScMRrLVyE2jju5eoeyTFiDIAGflwglwEVlMAKMqQ1JaK
	 fhhqJpzR3/quWXXpYoqTVY1ZRSo1YjCt+BR8K18RX4+MfxqOYLnC4LljTLnErF6OofHpp
	 X5OmfO8Nbve0hHIsaju6tGbnx2EAUa59qYPDiMtN7crI+7jvUhs4mVEZJQ95UmsS23pyC
	 HTJltNqGJkMu0ozhivgvZgu90GHg+RC3PKsKAjb5ulMPBY3s8/YqKU8pHrF+UspMtwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929158;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kg+2FKqrT8VqvLts/iK1iCT3iKBwEhKmo9GX1wiz3Js=;
	b=l50n0Cj4uws4l5IhwSAdeLbWA2biYVeK/CobtyU6BMMHlEk6/AE3Wgq4+W+gCCiSoHSv
	 lGXoULdb1lCcfzX537nSLXkqtPvq4jliAjzJEDK87YzWlbMuPR0xyFlxyvRa+3xvwfPQj
	 WibAAfr7sHpKNY4fFmvOvi6kW0db/T7e3Fypoz1JvTfDja80A3Fd88qYzuUnXQU3yQmUj
	 wu9KfqfeKaY3FryAu1HOJ25zZhL6uOxEse1+WBYFNoCvW4p2J5NcJsREyVFznXiU1cmIb
	 NuAifz2QEDQC3paIfzIHNxYi3EDFAcIR+uF6W94c/0/sx2grfJXoyVfzhuJzJR943wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmFiuJ4C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45589606A338;
	Thu, 10 Dec 2026 18:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmFiuJ4C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53E101F00A15;
	Thu, 10 Dec 2026 18:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929158;
	bh=kg+2FKqrT8VqvLts/iK1iCT3iKBwEhKmo9GX1wiz3Js=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EmFiuJ4Ca+RLtFMA9IQbenxc01IqKhXk+hsQqsdigB323YtBzDhQyat+fnicobiWs
	 LMvaRo7FgqpI9EERLjI3ILmXt9iwQEHEnGwfNLTw88gW/xOG3UNDUO5+xuIhSx582w
	 wvGU+6CJ5UL7ea3LYm4AZ35XMzv8zvlVLhHmRg/Az3LVCf4G74hLlhxKY1U/QGlJBj
	 xhwYyUTGrFfwJ3RfNCi0kPtKD4KNnDsEdyuD0IqSemcF2dNxEhb9ZgYDUcycj5RPzf
	 mhaIAnA1srutDdf//MWuPTq9uIs7MMigZlMrVGfSXy6sYefI6fFAjourg1zXQU7Rm5
	 40g+Ol0DsEqZw==
Subject: Re: [PATCH net-next v3 2/4] selftests: drv-net: add a closed-loop
 request-response test
From: netdev-bot+sashiko@kernel.org
To: sdf.kernel@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 edumazet@kernel.org, shuah@kernel.org, bjorn@kernel.org, sdf@fomichev.me,
 maciej.fijalkowski@intel.com, willemb@google.com,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 10 Dec 2026 18:59:16 +0000
Message-ID: <179692915689.3148.593287502045851595@kernel.org>
In-Reply-To: <20261209172046.715934-3-sdf.kernel@gmail.com>
References: <20261209172046.715934-3-sdf.kernel@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] rr.py reports its eight request-response metrics without
  checking that kperf actually produced them.

--

selftests: drv-net: add a closed-loop request-response test

This adds rr.py to the drv-net perf selftests. It runs one kperf
connection with 1024 byte requests and responses for back-to-back
transactions, and reports the transaction rate, the latency percentiles
and the maximum latency as ksft metrics.

> diff --git a/tools/testing/selftests/drivers/net/perf/rr.py b/tools/testing/selftests/drivers/net/perf/rr.py
> new file mode 100755
> index 0000000000000..e426de74ef080
> --- /dev/null
> +++ b/tools/testing/selftests/drivers/net/perf/rr.py

[ ... ]

> +def _report(result) -> None:
> +    ksft_metric("rate", result.rate, goal="higher")
> +    ksft_metric("latency_p25", result.p25, goal="lower")
> +    ksft_metric("latency_p50", result.p50, goal="lower")
> +    ksft_metric("latency_p90", result.p90, goal="lower")
> +    ksft_metric("latency_p99", result.p99, goal="lower")
> +    ksft_metric("latency_p999", result.p999, goal="lower")
> +    ksft_metric("latency_p9999", result.p9999, goal="lower")
> +    ksft_metric("latency_max", result.lat_max, goal="lower")

[Severity: Medium]
What happens here if kperf didn't produce the rate or latency numbers?

In KperfResult in drivers/net/lib/py/kperf.py, all of these fields are
optional:

    rate: float | None = None
    p25: float | None = None
    ...
    lat_max: float | None = None

KperfRunner.parse() fills them only when _RPS_RE or _LAT_RE matches a
line in the Source section:

    match = _RPS_RE.search(line)
    if match:
        rr.setdefault("rate", float(match.group(1)))
    for name, value in _LAT_RE.findall(line):
        ...
        rr.setdefault(key, float(value))

The only completeness check covers the Gbps throughput lines:

    if not all(throughput.values()):
        raise ValueError("incomplete kperf result")

ksft_metric() in net/lib/py/ksft.py then serializes the value with
json.dumps(..., allow_nan=False). That rejects NaN and Inf but not None,
so the output is "value":null. Its docstring also says metrics "do not
affect the result".

Suppose kperf-client exits 0 and prints the Tx/Rx Gbps lines, but the
RPS or latency lines don't match. That could come from a kperf build
that doesn't print latencies for --time-stats 2, from latencies in a
unit other than us, or from a change in the output format.

In that case, closed_loop() reports ok and all eight metrics are null.
Anything that tracks these goals would quietly get null values.

ksft_not_none is already exported from perf/lib/py/__init__.py. Would it
make sense to check these fields with it, or raise KsftSkipEx, before
calling ksft_metric()? That would make a missing measurement visible.

> +
> +
> +def closed_loop(cfg) -> None:
> +    """Measure back-to-back transactions."""
> +    with KperfRunner(cfg) as runner:
> +        _report(runner.run(RR_ARGS))

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209172046.715934-1-sdf.kernel%40gmail.com
