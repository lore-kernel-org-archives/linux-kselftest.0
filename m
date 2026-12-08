Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762092;
	b=YvvMtcBKGYZIBZoLHrdpwAWJaJthNblNyXAxGnl0uNgST/8SwRVhefbuV2OeCVpuz4iU
	 ivgD+Ju9PVAMzgc6L2s+JPraxlDwIR3GtNO6rWazLaOzZ4rU3M4y8lVfBBuR81Xe+IY3K
	 qJEgPkRoOR+deXTVnYrTgsZsBKhziScUB26vjX6rFEU9v02C0zJYPAegLWerEOjr28h19
	 zalo4l7+AIlpoR3BQpVWd8bhEcDp2Di/InkCUTUzPwOanQ7kdzBBHbcwqCfrrCxyR0sf1
	 OSL0wT6NyoDLN/z8WLykAvYSjQ+r8hHdfDJZhQrLkspN1gfAQfPtZ0MYI02S3yJPXuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762092;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hj8uptVu2Gfm/AgE+rIdKg5p/N0ba+fYxgy5Kng09mc=;
	b=SeQjZt1g2VnSKPjSA8KbgZ4ptY3NM/LMJPC3wmBZkhca3rNuQh7f0MUZ7lbjP04TqR0A
	 aGVmfoLu9W8wpSoJUfj6FhTrS5xwj1MtArgLZ4bAwP46i7vR+HE1CELWAtTWKXNX0J9g3
	 WKyk05qzx6HetZSrLXkAnssOMjOl+qK7KO/IcCCwLbyLbRJinK7/9aPe5CJXSKg0d/NN4
	 s1Rf+6iFqJDd/V97LAUfvrGzv+M1nP98+NXLQlfwMn3hSIHCD+evWyK3m9eTcLu1Sir5L
	 L18fpCSyqr9VxTUyfIULFKLzkHtmNyTH9ccuLNLcFlYoTBc4TT1xI64lQKM+SNn7MPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVG2j9oa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B13D60A2604;
	Tue,  8 Dec 2026 20:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVG2j9oa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F2A71F00A3F;
	Tue,  8 Dec 2026 20:34:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762091;
	bh=hj8uptVu2Gfm/AgE+rIdKg5p/N0ba+fYxgy5Kng09mc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VVG2j9oa1t196cmPOnklgt05/KtI6SFHU6AXD9j5DOmN4oJ1Sfvu2t6aTlDIXc7Jf
	 5NmePT316A/ZvGj7Y6bvL0CpuePBt2zjjlXzD3MScu2rvgQeFz37x1qYAClsldtZma
	 XO5/ZnvrxJWPySH15H/YQjA7owrV2BC8YxcC/1rstLzsjm1isb0SDaIxjgqPqBRO49
	 zB2Nzewx3TWh+ZWJAlsgePEQGzmA4vCqTJwaYc+zIBu2PmadSMsr41O1nY9sWHFpvT
	 QYUEHvnLISHqzZKIKJooN0T6vs/3tQv2Keed41pQEgqnFl2q2XsJABrZVKIVfclzk3
	 oSK8OGmsY/xGw==
Subject: Re: [PATCH net-next v2 11/11] selftests: drv-net: tc_flower_police:
 Test policing with RSS contexts
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 20:34:50 +0000
Message-ID: <179676209078.3148.9261946087657635658@kernel.org>
In-Reply-To: <20261207053305.1619757-12-mohsin.bashr@gmail.com>
References: <20261207053305.1619757-12-mohsin.bashr@gmail.com>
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

- [Low] police_rss_ctx() in
  tools/testing/selftests/drivers/net/hw/tc_flower_police.py never sends…
- [Low] The police_rss_ctx() docstring says each flow 'stays on the
  queues of its context', but the queue checks do not verify this.
- [Low] selftests: drv-net: police_rss_ctx() queues defer() before
  channels_set()

--

selftests: drv-net: tc_flower_police: Test policing with RSS contexts

This adds police_rss_ctx to tc_flower_police.py. It creates two RSS
contexts, uses ntuple rules to steer a secondary address to each one,
attaches a flower policer with a different rate to each flow, and checks
the rate and the queue placement of each flow.

> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> index 77da58d6989c5..d58e194ac0e86 100755
> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> @@ -678,6 +678,70 @@ def police_with_ntuple(cfg, ntuple_first):
>      ksft_eq(idle, 0, f"Traffic on queues other than 0 and {queue}: {delta}")
>
>
> +def police_rss_ctx(cfg):
> +    """
> +    Check policing of flows steered to RSS contexts: each flow is limited
> +    to its own rate and stays on the queues of its context.
> +    """

[ ... ]

> +    _check_baseline_rate(cfg)
> +    for i, (rule, _, limit, _) in enumerate(flows):
> +        _add_filter(cfg, rule, _police(limit), pref=10 + i)
> +
> +    for i, (_, dst, limit, queues) in enumerate(flows):
> +        other = flows[1 - i][3]
> +        before = _rx_queue_pkts(cfg)
> +        got = _iperf3(cfg, dst, OFFERED_MBIT)

[Severity: Low]
Should the two context flows run at the same time here?

The loop measures flow 0 (50 Mbit/s policer, queues [2, 3]) and then
flow 1 (100 Mbit/s policer, queues [4, 5]). The other context is idle
during each run.

The commit message describes containers that each have their own RSS
context, and says the test checks that "the policers of two such
containers limit their own traffic at their own rate". Those containers
would normally carry traffic at the same time.

police_independent() in the same file checks a similar "two rules, each
at its own rate" property, and it loads both flows at once:

    got1, got2 = _iperf3_flows(cfg, [dst1, dst2], OFFERED_MBIT // 2)

Because the two rates differ, the sequential runs here would still catch
a shared or swapped policer. They would not catch a driver that only
misbehaves when both context policers carry load at the same time. Would
using _iperf3_flows() for the two context destinations match the
described scenario more closely?

> +        after = _rx_queue_pkts(cfg)
> +        delta = {q: after[q] - before.get(q, 0) for q in after}
> +        expected = _expected_pkts(got)
> +        _check_rate(got, limit, f"context {i}")
> +        ksft_ge(sum(delta.get(q, 0) for q in queues), expected * 0.9,
> +                f"Context {i} traffic not on queues {queues}: {delta}")
> +        ksft_eq(sum(delta.get(q, 0) for q in other), 0,
> +                f"Context {i} traffic on the other context: {delta}")

[Severity: Low]
Do these checks prove the docstring's claim that each flow "stays on the
queues of its context"?

They assert only two things: the flow's own context queues get at least
90% of the expected packets, and the other context's queues get none.
Nothing checks queues 0/1 or any queue at 6 and above.

If the device already has more than 6 combined channels, the test keeps
that count. Queues 6 and above then exist, and with the default
indirection table set to [0, 1] they should see no traffic. Any part of
the flow that lands there, or on queues 0/1, would not be flagged unless
the own-context count falls more than 10% short.

police_with_ntuple(), just above, uses a stricter check:

    idle = sum(delta.values()) - delta.get(0, 0) - delta.get(queue, 0)
    ksft_eq(idle, 0, f"Traffic on queues other than 0 and {queue}: {delta}")

Could police_rss_ctx() use a similar check, so that traffic on any queue
outside the flow's own context is treated as a failure?

[ ... ]

> @@ -678,6 +678,70 @@ def police_with_ntuple(cfg, ntuple_first):
>      ksft_eq(idle, 0, f"Traffic on queues other than 0 and {queue}: {delta}")
>  
>  
> +def police_rss_ctx(cfg):
> +    """
> +    Check policing of flows steered to RSS contexts: each flow is limited
> +    to its own rate and stays on the queues of its context.
> +    """
> +    _setup_clsact(cfg)
> +    _require_ntuple(cfg)
> +    _rx_queue_pkts(cfg)
> +
> +    ehdr = {"header": {"dev-index": cfg.ifindex}}
> +    try:
> +        channels = cfg.ethnl.channels_get(ehdr)
> +    except NlError as ex:
> +        raise KsftSkipEx("channel-get not supported by device") from ex
> +    cnt = channels.get("combined-count", 0)
> +    if cnt < 6:
> +        if channels.get("combined-max", 0) < 6:
> +            raise KsftSkipEx("Need 6 combined channels")
> +        defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
> +              lambda x: x.strip() == "1", deadline=30)
> +        defer(cfg.ethnl.channels_set, ehdr | {"combined-count": cnt})
> +        try:
> +            cfg.ethnl.channels_set(ehdr | {"combined-count": 6})
> +        except NlError as ex:
> +            raise KsftSkipEx("Cannot set 6 combined channels") from ex
> +        wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
> +                  lambda x: x.strip() == "1", deadline=30)
> +
> +    # Steer all other traffic to the default queues 0 and 1
> +    _set_rss_indir(cfg, ehdr, [0, 1])
> +    flows = []
> +    for i in range(2):
> +        queues = [2 + 2 * i, 3 + 2 * i]
> +        try:
> +            ctx = cfg.ethnl.rss_create_act(ehdr | {"indir": queues})["context"]
> +        except NlError as ex:
> +            raise KsftSkipEx("RSS context not created") from ex
> +        defer(cfg.ethnl.rss_delete_act, ehdr | {"context": ctx})
> +
> +        dst = _add_secondary_addr(cfg)
> +        _add_ntuple(cfg, f"flow-type ip6 dst-ip {dst} context {ctx}")
> +
> +        rule = f"protocol ipv6 flower dst_ip {dst}"
> +        limit = RATE_MBIT // 2 * (i + 1)
> +        flows.append((rule, dst, limit, queues))
> +
> +    _check_baseline_rate(cfg)
> +    for i, (rule, _, limit, _) in enumerate(flows):
> +        _add_filter(cfg, rule, _police(limit), pref=10 + i)
> +
> +    for i, (_, dst, limit, queues) in enumerate(flows):
> +        other = flows[1 - i][3]
> +        before = _rx_queue_pkts(cfg)
> +        got = _iperf3(cfg, dst, OFFERED_MBIT)
> +        after = _rx_queue_pkts(cfg)
> +        delta = {q: after[q] - before.get(q, 0) for q in after}
> +        expected = _expected_pkts(got)
> +        _check_rate(got, limit, f"context {i}")
> +        ksft_ge(sum(delta.get(q, 0) for q in queues), expected * 0.9,
> +                f"Context {i} traffic not on queues {queues}: {delta}")
> +        ksft_eq(sum(delta.get(q, 0) for q in other), 0,
> +                f"Context {i} traffic on the other context: {delta}")
> +
> +
>  def _link_down(cfg):
>      ctl_file_write("/proc/sys/net/ipv6/conf/all/keep_addr_on_down", 1)
>      ip(f"link set dev {cfg.ifname} down")

[Severity: Low]
Should these two defer() calls be registered only after the switch to 6
combined channels has succeeded?

Right now both cleanups are queued before cfg.ethnl.channels_set() is
tried. If that call fails with NlError, police_rss_ctx() raises
KsftSkipEx. The queued cleanup still runs from ksft_flush_defer().

The deferred restore to cnt channels is not a guaranteed no-op in that
case. ethnl_default_set_doit() calls set_validate(),
netdev_reconfig_start() and ethnl_ops_begin() before it reaches the
!mod early return in ethnl_set_channels(). Whatever made the first
request fail can therefore make the restore fail too. The deferred
wait_file() on the carrier file can also time out after 30 seconds if
the link is down.

Any exception from a deferred callback makes ksft_flush_defer() print
a traceback and set KSFT_RESULT to False. ksft_run() then reports the
case as "not ok" with a SKIP comment, and ksft_exit() returns 1. So a
skip turns into a failure. Even when the restore works, it undoes a
change that never happened.

Other code in this file only calls defer() after the change has been
applied. Examples are _set_rss_indir() and the rss_create_act() loop
below, and toeplitz.py does the same. Could both defer() calls move
below the successful channels_set()? Keeping wait_file() queued first
would still make it run after the channel count is restored.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207053305.1619757-1-mohsin.bashr%40gmail.com
