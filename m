Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796429737;
	b=msUd7OSUzF/tAe0Q4olMkdxpWJK5X0CRLnDXmVLFr8shR8E6XOkLMN3Iybbfcqy55RDp
	 1nLFjRQ/c1T8TXUeMJ2zR3kxjZ7BcYuCshzJ34wfTU/ALtu4FG/NqPtUiSBXJZrdC9BTA
	 x+flHh4kYy2f6rNIRqaelSy2KQ2MJoxf9pHTf8E6jDvfmhTrh5H3dO4qmQYgJPaZs8GkW
	 WDSqP9yMPzzVPX3qbVI2BuveCKO5t8pJx+Zr//07LjGm27TLcQ0AnfWZtaHnDWiNnjJ8q
	 yJOFUvLmJyUj8rN2+Z7Si0RALHimSjwTBwfA2sJajoSaUxXLldI9kJggr+MA/OzIBbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796429737;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Dfs7w+y6G582OxFf+Vhx6eQCBMh9j2MYtcYXJoQwgP0=;
	b=3S7HHQ9lQMOZ4yoUcvwSD6yVvlVk2451nqYGLDld0uxLUjRS8TR3V1cw/mdb0CH9z+A/
	 kLL9bJ2WJhV8hpehOX4cyu+iqWd8mZOwW3FGp50CgzVnYeC8ADM6RWyIorjXnit1xLMpp
	 rgQpPhpyKrc2ra76fYdejEPPrr1MXQY+0CiE6cAAAMEC7ibtSuTtT2odgMLo7nEfPPMMy
	 bDzw6UqG/BVHquYhGbWodTh0Ogh7cHo2UDeik0NrvWWIVtboIZ1Kr/5Fwq/PCdqupGcJX
	 VFSv9InRkLUYjIcaoSI8E3FVtb7Hq4KD/R92+peQOJzxxqbRTLUMp1t1bCfWsynmbxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1Ks2vXl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4357560A262B;
	Sat,  5 Dec 2026 00:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1Ks2vXl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540A21F00A18;
	Sat,  5 Dec 2026 00:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796429736;
	bh=Dfs7w+y6G582OxFf+Vhx6eQCBMh9j2MYtcYXJoQwgP0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=W1Ks2vXlOGgXXSIJ0Fn1bmJ+J/UO9D3QmCcpt8mPrQ5jqyoNb4DsQeT3D08JzBsdx
	 hFts9QyO3d0b030zgm+B6fjImc1QjPRQwEliA4kKRBE9/mbFhI6yblk4/Ig+vt8ang
	 FHtmk3n1n7L2PitD0KwUG1G/j2TpLhHzLLSMShLyrDZ02vLRRPh119q+atlCuXjmyn
	 zH7p8NkOGBVxWjvmCJy5/16QYElEiXwxbA83/tat6os+2FfMMt8jWk9lmeLRq0OeAB
	 69ziYlQNvuP9OQd8DjOqBFgpbPjK77uSdPyzwikoydS2DhoffxVsiJ13tBPWEbxuC2
	 Vp8kwy0sEmOJw==
Subject: Re: [PATCH net-next 10/11] selftests: drv-net: tc_flower_police: Test
 policing with ntuple steering
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 05 Dec 2026 00:15:35 +0000
Message-ID: <179642973590.3146.3354265315518170211@kernel.org>
In-Reply-To: <20261204000521.3396802-11-mohsin.bashr@gmail.com>
References: <20261204000521.3396802-11-mohsin.bashr@gmail.com>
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

- [Low] In police_with_ntuple
  (tools/testing/selftests/drivers/net/hw/tc_flower_police.py), the…
- [Low] police_with_ntuple handles a rejected second rule differently
  depending on install order.
- [Low] The commit author (From:) is Mohsin Bashir, but the first Signed-
  off-by is Jakub Kicinski's, followed by the author's, and there is no…
- [Low] selftests: premature defer() before channels_set() in
  police_with_ntuple()

--

selftests: drv-net: tc_flower_police: Test policing with ntuple steering

This commit adds a police_with_ntuple test to tc_flower_police.py. The
test installs an ntuple rule and a tc flower policer for the same flow, in
either order, then checks that the flow is rate limited and steered to the
ntuple queue. Devices that lack ntuple filters or reject the second rule
are skipped.

>     Signed-off-by: Jakub Kicinski <kuba@kernel.org>
>     Signed-off-by: Mohsin Bashir <hmohsin@meta.com>

[Severity: Low]
This isn't a bug, but the trailer order looks inconsistent. The From:
author is Mohsin Bashir, but the first Signed-off-by is Jakub Kicinski's,
and there is no Co-developed-by tag.

Documentation/process/submitting-patches.rst says the first SoB entry
signals "primary authorship of a single author". It also says any
co-author needs a Co-developed-by: line immediately followed by their
Signed-off-by:.

If both of you developed this, should there be a "Co-developed-by: Jakub
Kicinski <kuba@kernel.org>" line right before his Signed-off-by? If Jakub
is the primary author, should From: name him instead? The other patches in
the series seem to use the same trailer pattern.

> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> index 368882984411a..d0315e8bf2b2d 100755
> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py

[ ... ]

> @@ -569,6 +569,120 @@ def police_ring_size(cfg):

[ ... ]

> +def police_with_ntuple(cfg, ntuple_first):
> +    """
> +    Check that an ntuple rule and a police rule for the same flow both take
> +    effect, whichever is installed first: the flow is policed and lands on
> +    the ntuple queue only.
> +    """

[ ... ]

> +    queue = cnt - 1
> +    _set_rss_indir(cfg, ehdr, [0])
> +
> +    _check_baseline_rate(cfg)
> +    flow = f"flow-type udp6 dst-ip {dst} action {queue}"
> +    if ntuple_first:
> +        _add_ntuple(cfg, flow)
> +        added, err = _try_filter(cfg, rule, _police(RATE_MBIT), pref=10)
> +        if not added:
> +            _skip_rejected(cfg, err, 10, "Policer next to the ntuple rule")

[Severity: Low]
Should this branch check that the ntuple rule still steers the flow before
it skips?

_skip_rejected() only checks that no tc filter is left at pref 10:

    def _skip_rejected(cfg, err, pref, what):
        if _filter_info(cfg, pref) is not None:
            raise KsftFailEx(f"Rejected {what} left behind")
        ksft_pr(err)
        raise KsftSkipEx(f"{what} not offloaded")

The police_first branch below does run traffic after the second rule is
rejected ("Rejecting the ntuple rule must not break the policer"). Nothing
similar happens here.

Suppose a driver merges both rules into one classifier entry. If it breaks
the existing ntuple steering while backing out a failed policer install,
wouldn't the ntuple_first variant report SKIP rather than FAIL?

Running iperf3 and checking that delta[queue] still carries the flow
before raising the skip would make the two install orders symmetric.

> +    else:
> +        _add_filter(cfg, rule, _police(RATE_MBIT), pref=10)
> +        try:
> +            _add_ntuple(cfg, flow)
> +        except KsftSkipEx:
> +            # Rejecting the ntuple rule must not break the policer
> +            got = _iperf3(cfg, dst, OFFERED_MBIT)
> +            if _check_rate(got, RATE_MBIT, "policer after ntuple rejection"):
> +                raise
> +            return
> +
> +    before = _rx_queue_pkts(cfg)
> +    got = _iperf3(cfg, dst, OFFERED_MBIT)
> +    after = _rx_queue_pkts(cfg)
> +    _check_rate(got, RATE_MBIT, "ntuple steered flow")
> +
> +    delta = {q: after[q] - before.get(q, 0) for q in after}
> +    ksft_ge(delta.get(queue, 0), _expected_pkts(got) * 0.9,
> +            f"Policed flow not on ntuple queue {queue}: {delta}")
> +    idle = sum(delta.values()) - delta.get(0, 0) - delta.get(queue, 0)
> +    ksft_eq(idle, 0, f"Traffic on queues other than 0 and {queue}: {delta}")

[Severity: Low]
Do these checks confirm that the flow lands "on the ntuple queue only", as
the docstring and commit message say?

_set_rss_indir(cfg, ehdr, [0]) makes queue 0 the fallback for anything the
ntuple rule misses. The idle sum leaves queue 0 out, and the only check on
the ntuple queue is the 90% lower bound.

The value of got is the rate the server measured over all received
packets, including any that went to queue 0. _expected_pkts() also leaves
out the policer burst from the unmeasured -O second. So a device that
sends roughly 10% of the policed flow to queue 0 would still pass both
checks.

Leaving queue 0 out makes sense, because the iperf3 TCP control connection
and ND traffic land there. The side effect is that leaked flow packets on
queue 0 can't be told apart from that traffic.

Could the docstring and commit message be reworded, for example "mostly on
the ntuple queue and on no other non-default queue"? Alternatively, could
the test require delta[0] to stay small compared with delta[queue]?

[ ... ]

> @@ -569,6 +569,120 @@ def police_ring_size(cfg):
>      _check_rate(got, RATE_MBIT, "after ring resize")
>  
>  
> +def _set_rss_indir(cfg, ehdr, indir):
> +    try:
> +        cfg.ethnl.rss_set(ehdr | {"indir": indir})
> +    except NlError as ex:
> +        raise KsftSkipEx("Cannot change the RSS indirection table") from ex
> +    defer(cfg.ethnl.rss_set, ehdr | {"indir": None})
> +
> +
> +def _require_ntuple(cfg):
> +    feat = ethtool(f"-k {cfg.ifname}", json=True)[0]["ntuple-filters"]
> +    if not feat["active"]:
> +        if feat["fixed"]:
> +            raise KsftSkipEx("Device does not support ntuple-filters")
> +        defer(ethtool, f"-K {cfg.ifname} ntuple-filters off")
> +        cmd(f"ethtool -K {cfg.ifname} ntuple-filters on", fail=False)
> +        feat = ethtool(f"-k {cfg.ifname}", json=True)[0]["ntuple-filters"]
> +        if not feat["active"]:
> +            raise KsftSkipEx("Cannot turn ntuple-filters on")
> +
> +
> +def _rx_queue_pkts(cfg):
> +    cfg.wait_hw_stats_settle()
> +    try:
> +        stats = cfg.netdevnl.qstats_get({"ifindex": cfg.ifindex,
> +                                         "scope": ["queue"]}, dump=True)
> +    except NlError as ex:
> +        raise KsftSkipEx("Device does not report queue stats") from ex
> +    pkts = {s["queue-id"]: s["rx-packets"] for s in stats
> +            if s["queue-type"] == "rx" and "rx-packets" in s}
> +    if not pkts:
> +        raise KsftSkipEx("Device does not report RX packets per queue")
> +    return pkts
> +
> +
> +def _expected_pkts(mbit):
> +    # The client sends for -t plus the -O second
> +    return mbit * 1e6 * (MEASURE_SEC + 1) / 8 / IP6_PKT_LEN
> +
> +
> +def _add_ntuple(cfg, flow):
> +    res = cmd(f"ethtool -N {cfg.ifname} {flow}", fail=False)
> +    if res.ret:
> +        ksft_pr(res.stderr.strip())
> +        raise KsftSkipEx("ntuple rule rejected")
> +    defer(ethtool, f"-N {cfg.ifname} delete {int(res.stdout.split()[-1])}")
> +
> +
> +@ksft_variants([
> +    KsftNamedVariant("ntuple_first", True),
> +    KsftNamedVariant("police_first", False),
> +])
> +def police_with_ntuple(cfg, ntuple_first):
> +    """
> +    Check that an ntuple rule and a police rule for the same flow both take
> +    effect, whichever is installed first: the flow is policed and lands on
> +    the ntuple queue only.
> +    """
> +    _setup_clsact(cfg)
> +    rule, dst = _dst_ip_rule(cfg)
> +    _require_ntuple(cfg)
> +    _rx_queue_pkts(cfg)
> +
> +    ehdr = {"header": {"dev-index": cfg.ifindex}}
> +    try:
> +        channels = cfg.ethnl.channels_get(ehdr)
> +    except NlError as ex:
> +        raise KsftSkipEx("channel-get not supported by device") from ex
> +    cnt = channels.get("combined-count", 0)
> +    if cnt < 2:
> +        if channels.get("combined-max", 0) < 2:
> +            raise KsftSkipEx("Need at least 2 combined channels")
> +        defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
> +              lambda x: x.strip() == "1", deadline=30)
> +        defer(cfg.ethnl.channels_set, ehdr | {"combined-count": cnt})
> +        try:
> +            cfg.ethnl.channels_set(ehdr | {"combined-count": 2})
> +        except NlError as ex:
> +            raise KsftSkipEx("Cannot set 2 combined channels") from ex
> +        wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
> +                  lambda x: x.strip() == "1", deadline=30)
> +        cnt = 2
> +    queue = cnt - 1
> +    _set_rss_indir(cfg, ehdr, [0])
> +
> +    _check_baseline_rate(cfg)
> +    flow = f"flow-type udp6 dst-ip {dst} action {queue}"
> +    if ntuple_first:
> +        _add_ntuple(cfg, flow)
> +        added, err = _try_filter(cfg, rule, _police(RATE_MBIT), pref=10)
> +        if not added:
> +            _skip_rejected(cfg, err, 10, "Policer next to the ntuple rule")
> +    else:
> +        _add_filter(cfg, rule, _police(RATE_MBIT), pref=10)
> +        try:
> +            _add_ntuple(cfg, flow)
> +        except KsftSkipEx:
> +            # Rejecting the ntuple rule must not break the policer
> +            got = _iperf3(cfg, dst, OFFERED_MBIT)
> +            if _check_rate(got, RATE_MBIT, "policer after ntuple rejection"):
> +                raise
> +            return
> +
> +    before = _rx_queue_pkts(cfg)
> +    got = _iperf3(cfg, dst, OFFERED_MBIT)
> +    after = _rx_queue_pkts(cfg)
> +    _check_rate(got, RATE_MBIT, "ntuple steered flow")
> +
> +    delta = {q: after[q] - before.get(q, 0) for q in after}
> +    ksft_ge(delta.get(queue, 0), _expected_pkts(got) * 0.9,
> +            f"Policed flow not on ntuple queue {queue}: {delta}")
> +    idle = sum(delta.values()) - delta.get(0, 0) - delta.get(queue, 0)
> +    ksft_eq(idle, 0, f"Traffic on queues other than 0 and {queue}: {delta}")
> +
> +
>  def _link_down(cfg):
>      ctl_file_write("/proc/sys/net/ipv6/conf/all/keep_addr_on_down", 1)
>      ip(f"link set dev {cfg.ifname} down")

[Severity: Low]
Are these two defer() calls registered too early? They are queued
before cfg.ethnl.channels_set() to 2 has been attempted, so the skip
path right below still runs them during cleanup.

Take a device that reports a combined-count below 2 and a
combined-max of 2 or more, but where the set request fails. For
example, a driver might implement get_channels without set_channels.
In that case ethnl_set_channels_validate() returns -EOPNOTSUPP. The
test then raises KsftSkipEx("Cannot set 2 combined channels"), which
is what you want.

During teardown, ksft_flush_defer() runs the queued restore of
combined-count back to cnt. That request goes through
ethnl_default_set_doit() again and fails in set_validate() or in
ethnl_ops_begin(). Both run before ethnl_set_channels() could treat
the unchanged count as a no-op.

The NlError from the deferred callback sets KSFT_RESULT to False. The
case is then reported as "not ok ... # SKIP", and ksft_exit()
returns 1 for what should have been a clean skip.

Would it work to register both defer() callbacks only after
channels_set() to 2 succeeds? That is how _set_rss_indir() and
_add_ntuple() already handle it in this patch.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204000521.3396802-1-mohsin.bashr%40gmail.com
