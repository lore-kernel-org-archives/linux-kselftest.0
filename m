Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762090;
	b=JO4pPy9mwEKOERs4S6Ak1SRdqHrXjoIT6uvQAafNYI78GwYdPj8uPc8l/qpCYOGoQLho
	 oFtGjrZqVhWgQIgWFxEtw7fCI2uvCsGXUxuM0UL7J4xjcPojIxiyKY1VpOlE12fuB2Zj2
	 mYaRzUBAb47Y2CHr0QhL/XPnIr2tJ58P+AdokffirMu0nlN2i3b3r9RrTjuVD6/4+g8Ib
	 CWbTOVLm12pzV+M+aCO2QI3rdXejE5umYAl/ZWWNPb07OzA3X1kaKaez3ZqTR8IdugHjY
	 VX5XXkROa+pXwz8mEUlCFMHBcy4BX3yBrbiylrPaG14WEjYLV2psEsDqqBSkTMr05gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762090;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zIE3NYAQxTJ2G0f0Iv8Uu1mhUUx5iLKhSFLmF7pDW/0=;
	b=T2cot3LP4V8+GeDKGi5HJEEiupPvAYb8TDb4AOupvqJarOLsSt7T0cjYzoTIU7+R0t3h
	 KZM1ewBcqAkqxIoh+JThOPEJF/EvXemSiIkYM4sdFp6DkxSMVmDNUms+rDwbmyBQjxtxv
	 IqS/olOniublSMIFQ7qkFCHfVgOtDXOXGm4EHtgh+qMvuOEZO8BE0gurdCim8iZ0X6MX4
	 VBNgF4VlBMU7xv659NqsCj07lSOppyUO5488eV3qt/ezPtKkR4m/Ys8YTyBJEqta5G9cX
	 8zCxnm3Lx7GJuO/qu2CZRwJteRYRWJRGmxN0XCk0F5edC170/x4caqcGCpRRqoExIyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQVO7paU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D7D606A6A9;
	Tue,  8 Dec 2026 20:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQVO7paU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 128B51F00A1F;
	Tue,  8 Dec 2026 20:34:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762090;
	bh=zIE3NYAQxTJ2G0f0Iv8Uu1mhUUx5iLKhSFLmF7pDW/0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WQVO7paUcwklqZKXewwz7hXNCYchBHozlmgU233SdKMh1xHbtSGVvzK0j8JiJp+CL
	 ZK6R0JFA2i6TIll64Hq3pdEFLG0L8cMhjZKOdnX1KXtCr+nivuNnpI7xDQvqgN9+PX
	 FIIJyY/ru56/HYdXO3FN2cUFo6nKzpgwZPg31LGeysxt9bHqayi8VQQPFb5m6FB4q4
	 kpevWqqVyGNE0KtELkGSzMbdOe04PWrHrdlkbAqOXsV+ZGLYDjfheHwVdUM1c3qWnW
	 uhmxS+aplGhoQNQs+3cQTr3ntj80jT3UR3a4W3Rf5phRHoTH27tlawS+Alkar+SsDz
	 OZPb1ffFCXBHg==
Subject: Re: [PATCH net-next v2 10/11] selftests: drv-net: tc_flower_police:
 Test policing with ntuple steering
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 20:34:49 +0000
Message-ID: <179676208961.3148.3528084234816973853@kernel.org>
In-Reply-To: <20261207053305.1619757-11-mohsin.bashr@gmail.com>
References: <20261207053305.1619757-11-mohsin.bashr@gmail.com>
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

- [Low] In police_with_ntuple()
  (tools/testing/selftests/drivers/net/hw/tc_flower_police.py), the…
- [Low] police_with_ntuple() handles a rejected second rule differently
  in its two install-order variants.
- [Low] _require_ntuple()
  (tools/testing/selftests/drivers/net/hw/tc_flower_police.py, lines…
- [Low] police_with_ntuple() requires exactly zero RX packets on every
  queue except 0 and the ntuple target (`ksft_eq(idle, 0, ...)`, line…
- [Low] selftests: drv-net: premature defer() in police_with_ntuple()

--

selftests: drv-net: tc_flower_police: Test policing with ntuple steering

This adds a police_with_ntuple test with two variants. Each installs an
ntuple rule and a flower police rule for the same flow, in one of the two
orders, then checks that the flow is rate limited. It also uses per-queue
netdev qstats, with the RSS indirection table pointed at queue 0, to check
that the flow lands on the ntuple queue.

> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> index f6e966f998d45..77da58d6989c5 100755
> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py

[ ... ]

> @@ -564,6 +564,120 @@ def police_ring_size(cfg):

[ ... ]

> +def _require_ntuple(cfg):
> +    feat = ethtool(f"-k {cfg.ifname}", json=True)[0]["ntuple-filters"]
> +    if not feat["active"]:
> +        if feat["fixed"]:
> +            raise KsftSkipEx("Device does not support ntuple-filters")
> +        defer(ethtool, f"-K {cfg.ifname} ntuple-filters off")
> +        cmd(f"ethtool -K {cfg.ifname} ntuple-filters on", fail=False)

[Severity: Low]
Can toggling ntuple-filters here reset the device with no matching carrier
wait?

On i40e, i40e_set_features() does:

    need_reset = i40e_set_ntuple(pf, features);

    if (need_reset)
        i40e_do_reset(pf, I40E_PF_RESET_FLAG, true);

After that reset the link comes back asynchronously. bnxt also calls
bnxt_reinit_features() when BNXT_FLAG_RFS changes, though bnxt restores the
carrier synchronously.

In police_with_ntuple(), the only carrier waits are in the cnt < 2 channel
branch. If the device already has 2 or more combined channels,
_check_baseline_rate(), the rule installs and _iperf3() can run while the
link is still recovering.

On cleanup, the ntuple-filters off defer is registered before the channel
defers. It therefore runs after the channel carrier wait, and nothing waits
for it. Could police_link_flap then start with the carrier down?

Should the toggle and its deferred undo wait on
/sys/class/net/<ifname>/carrier, the same way the channel change does?

> +        feat = ethtool(f"-k {cfg.ifname}", json=True)[0]["ntuple-filters"]
> +        if not feat["active"]:
> +            raise KsftSkipEx("Cannot turn ntuple-filters on")

[ ... ]

> +def police_with_ntuple(cfg, ntuple_first):
> +    """
> +    Check that an ntuple rule and a police rule for the same flow both take
> +    effect, whichever is installed first: the flow is policed and lands on
> +    the ntuple queue only.
> +    """

[ ... ]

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

[Severity: Low]
Can a device that refuses the channel change turn this skip into a
failure?

Both defer() calls are queued before cfg.ethnl.channels_set() with
combined-count 2 is attempted. If that call raises NlError, the test
raises KsftSkipEx, but ksft_flush_defer() still runs the queued restore
of combined-count cnt.

That restore does not short-circuit on an unchanged count. In
ethnl_default_set_doit(), ops->set_validate() runs before ops->set().
ethnl_set_channels_validate() returns -EOPNOTSUPP when the driver has
get_channels but no set_channels. netdev_reconfig_start() and
ethnl_ops_begin() also run before ops->set(). So the
if (!mod) return 0 check in ethnl_set_channels() is never reached.

The restore then fails the same way the original call did.
ksft_flush_defer() catches the exception, prints a Defer Exception
traceback and sets KSFT_RESULT to False. The case is reported as
"not ok ... # SKIP", and ksft_exit() returns 1 for the whole run. The
carrier wait_file() defer also runs for a link that was never touched.

Would it be better to register both defers only after channels_set()
to 2 succeeds, the same way _set_rss_indir() and _add_ntuple() do?

[Severity: Low]
The two install orders seem to handle a rejected second rule differently.

In police_first, a rejected ntuple rule is followed by an iperf3 run and
_check_rate(). A broken policer is then reported as a failure.

Here, a rejected policer goes to _skip_rejected(). That only checks that no
tc filter was left behind, then raises KsftSkipEx. Nothing checks that the
ntuple rule installed first still steers the flow to queue.

The commit message mentions devices that implement both rules with a single
classifier lookup. On such a device, could a rejected policer that damages
the shared entry and breaks steering be reported as SKIP here? The same kind
of damage in the other order is reported as FAIL.

The commit message also says:

    A device without ntuple filters, or one that rejects the second rule,
    is skipped.

The police_first path can fail instead of skipping. Should that sentence be
adjusted?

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
The commit message and docstring say the flow "lands on the ntuple queue
only". Does this check actually enforce that?

_set_rss_indir(cfg, ehdr, [0]) sends all non-steered traffic to queue 0, and
the idle sum always leaves queue 0 out.

If the device starts with fewer than 2 combined channels, the test sets
exactly 2, so queue is 1. The queue-scope qstats dump only reports the real
RX queues, so delta only has keys 0 and 1. idle is then always 0 and this
ksft_eq() can never fail.

With any channel count, the only limit on policed packets landing on queue 0
is the ksft_ge() against 90% of _expected_pkts(got). The police burst adds
roughly 840 more packets. A device that steers about 10% of the policed flow
to the RSS default queue would therefore still pass.

Should the wording describe what is actually checked? That is: mostly on the
ntuple queue, and nothing on other non-default queues when there are more
than 2. Or should the test require at least 3 queues, or put a limit on
queue 0 traffic?

[Severity: Low]
Could this zero-tolerance check give a false failure on devices that steer
traffic in other ways?

The test relies only on the RSS indirection table [0] to place non-ntuple
traffic. Two other mechanisms ignore that table:

- aRFS, which turning ntuple-filters on also enables on mlx5, ice, bnxt and
  sfc when RFS is configured.
- ATR on i40e and ixgbe, which samples TCP flows by default.

With either active, the iperf3 TCP control connection could be steered to a
queue other than 0 or the ntuple target. So could a remote control ssh
connection over NETIF in single-interface setups. Those packets would count
as idle traffic even though ntuple steering and the policer both work.

Should the test disable these mechanisms or check for them, for example via
rps_sock_flow_entries or the ATR priv flag?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207053305.1619757-1-mohsin.bashr%40gmail.com
