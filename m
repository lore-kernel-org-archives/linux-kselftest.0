Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762088;
	b=POH041J6va5Lj+iceyHdUGmgPxJczucHyJ3uU/te284BpE5AfHpLAEJtO1BQP2XVaJbg
	 TbXrEfe6dwwPH2fo6ZXe7oYrKEKHiKFbPPMVnV59hNSdH9JLjewFCuGh5T7qA+UtevKM/
	 Te/IZpg4GV5PvddfKPokHSbAAldOUclo3ouyLH6KnpqFMjKTxvopeGCDUQuXjrtFVcgDW
	 RZmNLsquQL9pZNi8bSat6xIyFIUor4IMCGGMny3kiaKwrGD2Iva/Ntqx60LKghZ5iEUzx
	 pUCQvXiIRreTKDs1BltPHnTvfHPdkiY2ezYVDv2TBf19t54OZolCVSfv/upSvx93e0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762088;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RRQI6RQb8SGQyGSkTrODIf7PRAc98Jtj2E1T7b74uGg=;
	b=CGfKMy5ML1rgy/GCmTWhELX4NdWTWv6rBRRJc8v8DqOYWpPqbAAgdxVqhe9E4XhRmkQG
	 89ivtkNSsiFj6xPhzg2nu58C7qFnIJfrF3svFkEB2VM6HsN8R2c21X90eP78K2KU/8BvL
	 2CUbV7TlvwKNW76ABAxlSmrpHqvZTBpAq0/iuxrEAWTmi/ZSDKu9mbTlcrEm9RO60U6iW
	 AxL7M/vj0d/mjxOGL/G5M/jALfQcs/WI7Gbn9d3TvEOC6Vty7M29t1QVz9zGstl0+sSP7
	 YLc+W1BAJ7auuV8T6j8N9ONOV0ifPkAYB7qi4zMoBLtkaVAnJQAktbmbCz3F7qcMsug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdqeC8s8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8F0606A696;
	Tue,  8 Dec 2026 20:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdqeC8s8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B11C31F00A18;
	Tue,  8 Dec 2026 20:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762088;
	bh=RRQI6RQb8SGQyGSkTrODIf7PRAc98Jtj2E1T7b74uGg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BdqeC8s8NlFh3byzxjsBa1c26muipD5lJuiFR69wjS1q0WOkQmb9jI8CnTa+mPZC6
	 7NMsFjk9pL2hrMzlBVJh8vlqOfsxK52Ehl7/+BeuYfdzSxG1tGilnnaMKlMyu7+I8L
	 EZsrWOsXOiMdVK9YybP4Vaa55CxXyICJs/x5AwNq0YadPWVSY57mcOXl6HtV3JADSs
	 t0na09mS8EF71+P2y8+chxIDi8gTuZmisqCbCALgRiUESdp9rzYHktZThtMvPNanH6
	 mm63s5L3mz2FGDk9IYvWIKITtxDpuaGgh2z5mrbIJ9k64F2jN8uci8XaVNC5P9je4O
	 2s1XxPqbk2Gdg==
Subject: Re: [PATCH net-next v2 06/11] selftests: drv-net: tc_flower_police:
 Test police parameters
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 20:34:47 +0000
Message-ID: <179676208725.3148.2889622465715637499@kernel.org>
In-Reply-To: <20261207053305.1619757-7-mohsin.bashr@gmail.com>
References: <20261207053305.1619757-7-mohsin.bashr@gmail.com>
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

- [Low] In police_params()
  (tools/testing/selftests/drivers/net/hw/tc_flower_police.py, lines…
- [Low] The peakrate variant of police_params (tc_flower_police.py, lines
  339-342) sets rate = OFFERED_MBIT*2 = 400mbit and peakrate = RATE_MBIT…
- [Low] The commit message says 'A rejected rule must not be left
  behind'.

--

selftests: drv-net: tc_flower_police: Test police parameters

This adds a police_params test to tc_flower_police.py. Its variants cover
the pipe exceed action, peakrate, overhead and packet rate. If the device
offloads the rule, the measured rate is checked against the expected value.
If the device rejects it, the test checks that no filter was left behind and
then skips.

> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> index 6d99fe036ae6b..c1ec94af638c5 100755
> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py

[ ... ]

> @@ -330,6 +331,44 @@ def police_dst_prefix(cfg):
>          ksft_pr("LOCAL_PREFIX_V6 is a /120, shorter masks not checked")
>  
>  
> +@ksft_variants([
> +    KsftNamedVariant("exceed_pipe",
> +                     f"{_police(RATE_MBIT, exceed='pipe')} "
> +                     f"{_police(RATE_MBIT // 2)}",
> +                     RATE_MBIT + RATE_MBIT // 2),
> +    KsftNamedVariant("peakrate",
> +                     _police(OFFERED_MBIT * 2,
> +                             extra=f"peakrate {RATE_MBIT}mbit mtu 65535"),
> +                     RATE_MBIT),

[Severity: Low]
Can this variant tell correct tc peakrate semantics apart from a trTCM
style meter?

Here rate is OFFERED_MBIT * 2 (400mbit) and peakrate is RATE_MBIT
(100mbit), and 200 Mbit/s is offered. In tcf_police_act(), a packet
conforms only if every bucket is non-negative:

net/sched/act_police.c:tcf_police_act() {
    ...
	if ((toks | ptoks | ppstoks) >= 0) {
    ...
}

So the expected result is about min(rate, peakrate), which is 100 Mbit/s.

A color-blind RFC 2698 meter with CIR=400 and PIR=100 that forwards
yellow packets also passes about 100 Mbit/s here. Traffic above PIR is red
and the rest is green.

In the more common rate < peakrate < offered setup, the two
implementations would give clearly different rates. That setup is not
tested.

RFC 2698 also requires PIR >= CIR. Hardware that enforces this would
reject the rule, and the case would skip instead of measuring peakrate.

Today every in-tree driver that inspects act->police.peakrate_bytes_ps
rejects it (mlx5, mlxsw, nfp, otx2, ocelot, sparx5, lan966x, enetc,
sja1105, cxgb4, airoha, motorcomm, cpsw, am65-cpsw). So the variant
always skips for now, and this only matters for future drivers.

Would setting rate below peakrate, and peakrate below the offered load,
cover this better?

> +    KsftNamedVariant("overhead",
> +                     _police(RATE_MBIT, extra=f"overhead {UDP_PAYLOAD}"),
> +                     RATE_MBIT * IP6_PKT_LEN / (IP6_PKT_LEN + UDP_PAYLOAD)),
> +    KsftNamedVariant("pkts_rate",
> +                     "action police pkts_rate 1000 pkts_burst 100 "
> +                     "conform-exceed drop/ok", 1000 * IP6_PKT_LEN * 8 / 1e6),
> +])
> +def police_params(cfg, action, expect):
> +    """
> +    Check police parameters beyond the rate and burst. A device that
> +    offloads the rule must limit the traffic as configured. A device may
> +    reject it, and the case is then skipped.
> +    """
> +    _setup_clsact(cfg)
> +    rule, dst = _dst_ip_rule(cfg)
> +
> +    _check_baseline_rate(cfg)
> +    added, err = _try_filter(cfg, rule, action, pref=10)
> +    if added:
> +        got = _iperf3(cfg, dst, OFFERED_MBIT)
> +        _check_rate(got, expect, "policed flow")
> +        return
> +
> +    if _filter_info(cfg, 10) is not None:
> +        raise KsftFailEx(f"Rejected filter left behind: {err}")

[Severity: Low]
The commit message says:

  A rejected rule must not be left behind.

Can this check fail because of anything the driver does?

_filter_info() reads tc's software filter list. With skip_sw, a failed
offload never gets into that list:

net/sched/cls_flower.c:fl_change() {
    ...
	if (!tc_skip_hw(fnew->flags)) {
		err = fl_hw_replace_filter(tp, fnew, rtnl_held, extack);
		if (err)
			goto errout_ht;
	}
    ...
}

fl_hw_replace_filter() also calls fl_hw_destroy_filter() when
tc_setup_cb_add() fails. It returns -EINVAL when skip_sw is set and the
filter is not in hardware.

So it looks like the "Rejected filter left behind" branch can only fire on
a tc core regression.

A driver might program part of the device before rejecting the rule, and
then not release it on FLOW_CLS_DESTROY. For example, in exceed_pipe it
could allocate a meter for the first police action and then reject the
second. That leftover state would not be detected.

police_no_leak only covers single-police rules that were accepted, so no
test in the file catches this case.

> +    reason = err.partition("\n")[0]
> +    raise KsftSkipEx(f"Not offloaded: {reason}")

[Severity: Low]
Should every _try_filter() failure count as a device skip here? The
docstring says the device may reject the rule. This path is also taken
when the tc core or iproute2 rejects the action.

tcf_police_init() in net/sched/act_police.c returns -EINVAL before any
driver is called, with messages such as:

  "Both or neither packet-per-second burst and rate must be provided"
  "packet-per-second and byte-per-second rate limits not allowed in same action"

A qdisc_get_rtab() failure for the peakrate table and the police_policy
netlink limits also fail early.

tc_setup_offload_action() can fail in the core before the driver callback
runs. An iproute2 too old to parse pkts_rate or overhead also exits
non-zero.

All of these are reported as "Not offloaded: ...". A broken core or tc for
pipe, peakrate, overhead or pkts_rate would then look like a driver
limitation instead of a failure.

offload_flags() in the same file already checks the software path on its
own by adding a skip_hw rule:

    tc(f"filter add dev {cfg.ifname} ingress pref 11 {_ctrl_rule(cfg, 1)} "
       f"skip_hw {_police(100)}")

Could police_params() first add the same action with skip_hw, and only
treat a later skip_sw failure as a device rejection?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207053305.1619757-1-mohsin.bashr%40gmail.com
