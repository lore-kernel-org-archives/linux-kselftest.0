Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788883;
	b=eLLQ496AAJwizQwHz2KxlJ84YKUy9+JxC7PIePhpyYnzaI6J/t82IzUod0mStqt0Phlq
	 nxWf5VQFupxc7scn4MNKVmRfKBuk6XcNHEpi1Bn6ahmpLlvA31JEaXle8cokUzk7kRryR
	 t3LSXETh3TZ+7Fz8hi/1n2aBQWnF0LBFeXoaL+OUrTPlY4TOAFiCiV3n1Cser2a9H0li8
	 UKyUhAguwNisBDJyyDoH4PwMpCijWuEvxanlp6yHCJmjyQefjLBDcHlX4pX+hbXgh0Dxu
	 vHkOIxIJRTnYJk23B7vtY8uC3ClsBnWSjAzugtJ5qzp4rkeIuIOJhAHTXmsWRiL8U7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788883;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+2RLYGZ8fnCqn8NvK0aFOScrcJFcUR627lHeYZT4NFU=;
	b=hQ6prQEW2uVSQ7c1WGBwavrGrD+A4l12I8Jl+GiiJz534UySS7xQWsGT/p6nbLFEcc6+
	 RKcQrz4DT6yDsyPRRgzgBhXsg4j1uZkbMCR7yc4Shz0tBkjCSQfet6Ehz8HOaDWIFvK1B
	 nSiEb3hZxUUXjKbSdLmbj0QNOdx/C3KkrF1R1iVNuLBJ3U30EXa+UchBFXQoFsFKwpuTy
	 cPQIlLIf5x7ifqVXV/Vm73k7O/DAig/aY3y8L9WmA94iZNrI5rZzbcIsN+zOWAwCpBwkP
	 PSqbdwweZlh9OLCwcmtAkWvAapdw9d+t4L3ptMQvYobon369xEW6FlLpfLSuxqKVfbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFobry8I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907DE606A31F;
	Fri,  1 Jan 2027 07:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFobry8I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 579B11F000C4;
	Fri,  1 Jan 2027 07:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798788883;
	bh=+2RLYGZ8fnCqn8NvK0aFOScrcJFcUR627lHeYZT4NFU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NFobry8IIkXsey2JYUt2teyyl7n5Fwuoh969AGdkxHWIaFaWrzRMVVty8IzgxRxPq
	 HSQuQrKDkF+x4P/1PqMkDotIAu97fBiwH5SVM0LVjvMYJjl1+hmUajC9O2fj4utvBL
	 xClNs4c6CHPHzM/LxgssjEu+RT1hYtGWohrCx9reMtNvhusO2vpl0d3BQNUfv32YXO
	 mHmP5Z4/xWdwbj2sUwL+RHgLsdG5+3Cd/8LAl9im0Jxw6BmrXfLno2UJ8xx8l6AFTn
	 howycTuMN5Ol5MqcE08r2fuGRTCqRK0T46HtPfSFptYfD0my8SXmlZ/MyvEJ9hUMxD
	 kqJ1Jethd/hUw==
Subject:
 Re: [PATCH net v4 3/3] selftests: net: add CBS link change notifier test
From: netdev-bot+sashiko@kernel.org
To: zhiqizhangg@gmail.com
Cc: vinicius.gomes@intel.com, netdev@vger.kernel.org, xuanqiang.luo@linux.dev,
 victor@mojatatu.com, jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Fri, 01 Jan 2027 07:34:41 +0000
Message-ID: <179878888187.2435140.17135790227387704846@kernel.org>
In-Reply-To: <f9e111d445ebed2cd0280df9ca393e1e9c9795b4.1798609869.git.zhiqizhangg@gmail.com>
References: <f9e111d445ebed2cd0280df9ca393e1e9c9795b4.1798609869.git.zhiqizhangg@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The retry condition in _measure_dev() does not match the pass
  criteria in _check_rates() in…
- [Low] test_cbs_notifier() in
  tools/testing/selftests/net/cbs_notifier.py never places an unrelated…
- [Low] _open_tap() in tools/testing/selftests/net/cbs_notifier.py does
  not treat EACCES from os.open("/dev/net/tun") as an unavailable…
- [Low] The patch adds CONFIG_NET_SCH_CBS=m to
  tools/testing/selftests/net/config but not the other options…
- [Low] _measure() in tools/testing/selftests/net/cbs_notifier.py waits
  at most 2 s for the sender thread, but that thread can be blocked in…

--

selftests: net: add CBS link change notifier test

This commit adds cbs_notifier.py, a Python selftest that creates two software
CBS qdiscs on a TAP device plus a CBS control instance on a second TAP device.
It changes the advertised link speed and measures shaped throughput after
NETDEV_UP and NETDEV_CHANGE. The test is added to TEST_PROGS and
CONFIG_NET_SCH_CBS=m is added to the net selftests config.

> diff --git a/tools/testing/selftests/net/cbs_notifier.py b/tools/testing/selftests/net/cbs_notifier.py
> new file mode 100755
> index 0000000000000..49ce2f398f156
> --- /dev/null
> +++ b/tools/testing/selftests/net/cbs_notifier.py
> @@ -0,0 +1,306 @@

[ ... ]

> +def _open_tap(ns: str, dev: str, stack: contextlib.ExitStack) -> TapDev:
> +    """Create a TAP device in ns and disable IPv6 on it."""
> +    with NetNSEnter(ns):
> +        try:
> +            fd = os.open("/dev/net/tun", os.O_RDWR | os.O_CLOEXEC)
> +        except OSError as exc:
> +            if exc.errno in (errno.ENOENT, errno.ENODEV,
> +                             errno.ENXIO, errno.EPERM):
> +                raise KsftSkipEx("needs /dev/net/tun") from exc
> +            raise

[Severity: Low]
Should errno.EACCES also be in this list in _open_tap()?

If /dev/net/tun sits on a nodev mount, for example in a container, the open
fails with EACCES even for root:

fs/namei.c:may_open() {
    ...
	case S_IFBLK:
	case S_IFCHR:
		if (!may_open_dev(path))
			return -EACCES;
    ...
}

The geteuid() check in _check_prereqs() doesn't catch this. The
PermissionError is then re-raised, and ksft_run() reports a failure because
only KsftSkipEx is treated as a skip.

The commit message says the test skips when /dev/net/tun is unavailable.

[ ... ]

> +def _open_packet_sock(ns: str, tap: TapDev, band: int) -> socket.socket:

[ ... ]

> +        try:
> +            tx.settimeout(MEASURE_TIMEOUT_S)
> +            tx.bind((tap.name, 0))

[ ... ]

> +def _send_loop(tx: socket.socket, frame: bytes, count: int,
> +               state: dict, stop: threading.Event) -> None:
> +    """Record t0 just before sending count frames."""
> +    state["t0"] = time.monotonic_ns()
> +    for _ in range(count):
> +        if stop.is_set():
> +            return
> +        try:
> +            sent = tx.send(frame)

[ ... ]

> +def _measure(ns: str, tap: TapDev, band: int, phase: str,
> +             count: int = FRAME_COUNT) -> float:

[ ... ]

> +    with _open_packet_sock(ns, tap, band) as tx:
> +        sender = threading.Thread(target=_send_loop, daemon=True,
> +                                  args=(tx, frame, count, state, stop))

[ ... ]

> +                if time.monotonic() >= deadline:
> +                    raise TimeoutError(
> +                        f"TAP timeout after {received}/{count} frames")

[ ... ]

> +        finally:
> +            stop.set()
> +            sender.join(timeout=2.0)
> +        _raise_if_error(state)

[Severity: Low]
Can the sender thread still be running when _measure() closes tx?

_open_packet_sock() sets a 10 second timeout on each send, and _send_loop()
only checks the stop event between sends. The join here waits at most
2 seconds.

If shaping is very slow and the reader raises TimeoutError, a sender blocked
in tx.send() may outlast the join:

_measure()
    raise TimeoutError
    stop.set()
    sender.join(timeout=2.0)    <- can expire, is_alive() is not checked
    leaving the with block closes tx while _send_loop() is using it

The final _raise_if_error(state) is also skipped on this path, so would a
sender error recorded late or during the join be lost?

Could the send timeout be made shorter than the join timeout, and the join
result be checked?

[ ... ]

> +def _measure_dev(ns: str, tap: TapDev, band: int, phase: str,
> +                 slow: bool) -> float:
> +    """Measure DEV throughput; retry once on slow-machine dips."""
> +    rate = _measure(ns, tap, band, phase)
> +    if slow and rate < 15.0:
> +        ksft_pr(f"retrying slow sample: phase={phase} band={band}")
> +        rate = max(rate, _measure(ns, tap, band, f"{phase}_retry"))
> +    return rate
> +
> +
> +def _check_rates(notified: list[float], refreshed: list[float],
> +                 control: tuple[float, float], slow: bool) -> None:
> +    """Validate absolute and relative target and control rates."""
> +    min_rate, ratio, min_ctrl = (15.0, 0.5, 2.0) if slow else (20.0, 0.6, 3.0)
> +    for band, (n_rate, r_rate) in enumerate(zip(notified, refreshed), 1):

[ ... ]

> +        ksft_gt(n_rate, r_rate * ratio, f"band {band} notified below ratio")
> +        ksft_lt(n_rate, r_rate / ratio, f"band {band} notified above ratio")

[Severity: Medium]
Can a scheduling stall make these ratio checks fail on a correct kernel?

With KSFT_MACHINE_SLOW=yes, _measure_dev() only re-measures samples below
15.0 Mbit/s, while _check_rates() also requires the two rates to be within a
factor of 0.5 of each other. These pairs pass the absolute bounds and are
never retried, but fail here:

    notified=20 refreshed=45:  20 > 22.5 is false
    notified=45 refreshed=20:  45 < 40 is false

Without KSFT_MACHINE_SLOW there is no retry at all. The 0.6 ratio raises the
effective minimum to about 30 Mbit/s when the other sample is near
50 Mbit/s, which is well above the 20 Mbit/s min_rate.

FRAME_COUNT is 400 frames of 1500 bytes, so the window at 50 Mbit/s is only
about 96 ms. A net stall of about 64 ms in one of the two runs is enough to
bring that sample down to 30 Mbit/s.

A stale 10 Mbit/s port_rate would give roughly 9 Mbit/s, which already fails
min_rate in both modes. Could the ratio checks be dropped, or the retry be
driven by the same conditions that _check_rates() applies?

[ ... ]

> +def test_cbs_notifier(change: bool) -> None:

[ ... ]

> +        # Create control between band 1 and band 2 so head-inserted cbs_list
> +        # is band2 -> control -> band1, exercising skips after a match.
> +        _cbs_qdisc("add", 1, ns)
> +        ctrl = _open_tap(ns, CONTROL_DEV, stack)
> +        _setup_dev(ns, CONTROL_DEV, bring_up=True)
> +        _tc_add_qdisc(f"dev {CONTROL_DEV} parent 1:1 handle 10: cbs "
> +                      "idleslope 5000 sendslope -5000 "
> +                      "hicredit 750 locredit -750 offload 0", ns, "cbs")
> +        _cbs_qdisc("add", 2, ns)

[Severity: Low]
The commit message says "the test checks that unrelated devices are skipped
both before and after a match". Is the "before" case covered by
test_cbs_notifier()?

cbs_init() inserts at the head of cbs_list, so with this creation order
cbs_dev_notifier() walks:

    band2 (match) -> control (skip) -> band1 (match)

The first entry the test creates that is visited always belongs to DEV, so
found is already true when the control instance is skipped:

net/sched/sch_cbs.c:cbs_dev_notifier() {
    ...
	list_for_each_entry(q, &cbs_list, cbs_list) {
		if (qdisc_dev(q->watchdog.qdisc) != dev)
			continue;
    ...
}

A notifier that stopped at a leading unrelated entry would still pass both
the netdev_up and netdev_change variants. The in-file comment only mentions
skips after a match.

Would adding another control instance after band 2 close the gap?

[ ... ]

> diff --git a/tools/testing/selftests/net/config b/tools/testing/selftests/net/config
> index 18dfb45fb914e..81b8313cb006b 100644
> --- a/tools/testing/selftests/net/config
> +++ b/tools/testing/selftests/net/config
> @@ -106,6 +106,7 @@ CONFIG_NET_L3_MASTER_DEV=y
>  CONFIG_NET_NS=y
>  CONFIG_NET_NSH=m
>  CONFIG_NET_PKTGEN=m
> +CONFIG_NET_SCH_CBS=m
>  CONFIG_NET_SCH_ETF=m

[Severity: Low]
Does this fragment also need CONFIG_HIGH_RES_TIMERS=y and CONFIG_NET_SCHED=y?

Neither option is in tools/testing/selftests/net/config. _check_prereqs() in
cbs_notifier.py skips the whole test when the clock resolution is too coarse,
which is the case without CONFIG_HIGH_RES_TIMERS:

    if time.clock_getres(time.CLOCK_MONOTONIC) > 1e-4:
        raise KsftSkipEx("high-resolution timers unavailable")

NET_SCH_CBS and NET_SCH_PRIO are both inside "if NET_SCHED" in
net/sched/Kconfig, so they can't be enabled without CONFIG_NET_SCHED.

If the base config lacks either option, merging this fragment leaves both
variants skipped. Documentation/dev-tools/kselftest.rst asks for options
needed by a test to be enabled in the config file of the test directory.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1798609869.git.zhiqizhangg%40gmail.com
