Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762089;
	b=KIQZUhw+f07+P5eQQ4zYJsWhi+0fWeG9bqhCPX/ccUYOGZHMIO7ttDkVs4qmei5wyvL0
	 u0zx3AudbbnaS9zXUAttFO536R3UViYJl9mJQQkGTdeSyHCeEVQ2tpl3WsR+UzyIi7Zb4
	 F024shwuvfTvF6FcuugbdPFgltVA/RwQQ5zS/zwHcRpkJj0U6VUKdPQE9Cd1Ta1Rh6yL/
	 BHA49aEHUGCl7ExdW2Gh7EA0J5tgh9XUCQIKhhe5a7lixa/bavcDQGK6iWx2+vnyh1NZC
	 JvlUviGrx/DWv8K8gs18QyBpP8CQYrX/iycsQhBRyfN53OFKBDkVBkefHS34xE9udzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762089;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NewqDagI7E1V7tTJqmN5GHCIos6dnvanaktEFszdruE=;
	b=TaVXmNmZE/5gmDRsQDye/AviqNSj3C1PNI1urgkIMrqv+kV9XXA6hED7Y+mPHGCM2KB+
	 +FwOYisr+4btaqc1t77vRnEr3ji+trhpn1DHZXaq9M8JA4mp2Jik8Y+X3mwdOaPlzPpU6
	 0YQf/7PtKGJKDhyBmhIXygcUrvHnGtk74v+LLOGgR816AzUdocqUe3hxXPwdnUsQtfTpU
	 zRFB3Jq32r0KKN361dgyOkU/HU2Yh4LKR1+j47v3BZxn1bWULDK0a/mDITtZL9L9XmjCY
	 KCBL5IsWRDoEx21oT8UBIURCxsJpKg5l8aMaP1V+zYlvq9grpQp82JVf6nAeT76YvzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6fe7BIW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73CF606A69C;
	Tue,  8 Dec 2026 20:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6fe7BIW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCB621F00936;
	Tue,  8 Dec 2026 20:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762089;
	bh=NewqDagI7E1V7tTJqmN5GHCIos6dnvanaktEFszdruE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=K6fe7BIWR4XjHmBg5SNlueGpa+fwCzlC5kWWXrWGJvD4g8Czm14FJPUpRwa0pqBos
	 li088OV4IDGQET2Gaut7qA+73gSwiac/E/8EA7fV8fxVu+Y7f6urAK7+X4IhRPRF4B
	 l384zvqiOihxDEAcfIkc/IcEFkQ4wne29u9dgAhlE+hqXhEOebWpc17JzgSnEl7LMK
	 3m49OuTDV/QgR2FVlGSc6Z4WQ1QYXZ4oo3xryo++t/6fIJsUyK7DYzjzHk+qeQeMCr
	 WlQEclgseHcszGPZVN2HVEKNSgPUiqoroi3M0hESxCZlHcsdNSTtRsVC5TtPEPyIR2
	 30ej5aAOIU2aw==
Subject: Re: [PATCH net-next v2 09/11] selftests: drv-net: tc_flower_police:
 Test policing across reconfiguration
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 20:34:48 +0000
Message-ID: <179676208845.3148.3665003690291604874@kernel.org>
In-Reply-To: <20261207053305.1619757-10-mohsin.bashr@gmail.com>
References: <20261207053305.1619757-10-mohsin.bashr@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] police_ring_size() in
  tools/testing/selftests/drivers/net/hw/tc_flower_police.py computes…
- [Medium] selftests: drv-net: premature defer() in
  police_channels()/police_ring_size()

--

selftests: drv-net: tc_flower_police: Test policing across reconfiguration

This commit adds four tests to tc_flower_police.py. They check that a
policing rule keeps limiting traffic after the channel count changes,
after the RX ring size changes, and after a link flap. A fourth test
checks that a rule added while the link is down takes effect once the
link comes back up.

> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> index ee58885579f65..f6e966f998d45 100755
> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py

[ ... ]

> +def police_ring_size(cfg):
> +    """
> +    Check that a police rule keeps working after the RX ring size changes.
> +    """
> +    _setup_clsact(cfg)
> +    ehdr = {"header": {"dev-index": cfg.ifindex}}
> +    try:
> +        rings = cfg.ethnl.rings_get(ehdr)
> +    except NlError as ex:
> +        raise KsftSkipEx("ring-get not supported by device") from ex
> +    if "rx" not in rings or "rx-max" not in rings:
> +        raise KsftSkipEx("Device does not report its RX ring size")
> +    cur = rings["rx"]
> +    new = cur * 2 if cur * 2 <= rings["rx-max"] else cur // 2
> +    if not new:
> +        raise KsftSkipEx("Cannot change the RX ring size")
> +
> +    rule, dst = _dst_ip_rule(cfg)
> +    _check_baseline_rate(cfg)
> +    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
> +    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
> +          lambda x: x.strip() == "1", deadline=30)
> +    defer(cfg.ethnl.rings_set, ehdr | {"rx": cur})
> +    try:
> +        cfg.ethnl.rings_set(ehdr | {"rx": new})
> +    except NlError as ex:
> +        raise KsftSkipEx(f"Cannot change the RX ring size to {new}: "
> +                         f"{ex}") from ex
> +    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
> +              lambda x: x.strip() == "1", deadline=30)
> +    ksft_eq(cfg.ethnl.rings_get(ehdr)["rx"], new, "RX ring size")

[Severity: Medium]
Can the restore queued here turn an intended skip into a failure?

Both defer() calls are registered before channels_set(new) is known to
have succeeded. Take a device whose driver implements get_channels but
not set_channels. channels_get() succeeds, channels_set(new) fails with
-EOPNOTSUPP, and the except NlError path raises KsftSkipEx as intended.

ksft_run() then calls ksft_flush_defer(), which runs the queued
channels_set(ehdr | {"combined-count": cnt}). Even though cnt is the
unchanged value, this is not a no-op. ethnl_default_set_doit() calls
ops->set_validate() before ops->set(), and ethnl_set_channels_validate()
returns -EOPNOTSUPP whenever set_channels is NULL, so the restore fails
the same way.

ksft_flush_defer() catches that NlError, prints a Defer Exception
traceback and sets KSFT_RESULT = False. The test then shows up as
"not ok ... # SKIP" and ksft_exit() returns 1, although the commit
message says a device that refuses the change is skipped.

police_ring_size() has the same ordering with rings_set() and
ethnl_set_rings_validate(). enetc is one example: it provides
get_ringparam without set_ringparam and supports police offload, so
this would trigger on every default run, since police_ring_size() is
not marked @ksft_disruptive.

Could both defer() calls move below the try/except, so the restore and
the carrier wait are only queued once the new value has actually been
applied?

       ^^^^

[Severity: Medium]
Does this produce a false failure on NICs that round the ring size up to
a descriptor multiple?

The target is computed as cur * 2 or cur // 2 with no regard for the
device's required multiple. Some drivers don't reject a misaligned
rx_pending. They round it up, apply it and return success, so the
NlError skip path never runs:

drivers/net/ethernet/intel/i40e/i40e_ethtool.c:i40e_set_ringparam() {
    ...
	new_rx_count = ALIGN(ring->rx_pending, I40E_REQ_DESCRIPTOR_MULTIPLE);
    ...
}

drivers/net/ethernet/intel/ice/ice_ethtool.c:ice_set_ringparam() {
    ...
	new_rx_cnt = ALIGN(ring->rx_pending, ICE_REQ_DESC_MULTIPLE);
    ...
}

For example, XL710 (i40e) and E810 (ice) report rx-max = 8160 and need
a multiple of 32. With the ring at its maximum, cur = 8160 gives
new = 4080. The driver programs ALIGN(4080, 32) = 4096 and reports 4096
back, so ksft_eq(4096, 4080) fails.

E830 reports rx-max = 8096. There cur = 8096 gives new = 4048, and the
device ends up at 4064.

In general, any aligned cur above rx-max / 2 where cur / 32 is odd hits
this. police_ring_size() is not marked @ksft_disruptive, so it runs by
default on this hardware. When the ksft_eq() fails, the
_check_rate(got, RATE_MBIT, "after ring resize") check, which the test
exists for, is never reached.

Could the test accept a readback that differs from the request, for
example by checking only that it differs from cur? Another option is to
pick the new size so that it stays aligned to the current one.

> +    got = _iperf3(cfg, dst, OFFERED_MBIT)
> +    _check_rate(got, RATE_MBIT, "after ring resize")

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207053305.1619757-1-mohsin.bashr%40gmail.com
