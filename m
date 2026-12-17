Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518613;
	b=x5Ugk78df2USKltkgYTBBwBQWklP+T3bjhpe/e+xHP/pXp7v5e+qLSqHaeuwB5vyd49M
	 59LTEaT3tB54T0hArknPAxqqgmQAwhKhNlxj6ZPEdU2Gqy10s94eIypVJbYBZrJYEMXot
	 W767mdTQNOj6YzPSFWJP+HO8XMUFpaGIO0r1kme89vcPuwNL0oMIV5nRm7AQOHwBSDMh5
	 KYEH8D0a0aAvxK4qZDJrxroSgK5fTbFpE3JbPyCUvjpaT0weRw9OjpHCPVPF2r7JSmNf6
	 1nYTkPz8slLZTL+KXX8pJ7hocvkSIgG4jlg9tnCbig2k9yOAU8KSRDyeyT0FVsJD5Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518613;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9ZZEFCDFs3WoD2SIwyWi/ePchm5uX0socYTvTqsdQbU=;
	b=pHB09yKe8665uSR8xcvbb4jVjE5yV/HoOzZnI518Nu4ZBgB+HfkyR6wSvdXmklnEPS+j
	 +pJ7PmMeRwXvC7tAKKD/5WIpxnf83dAFVf6rZzlRWJOKfrAMbXJLLVdGbOtXbJtM2PhXk
	 9ZUzUstUviDy207qnSxwT8N8NoszT6xUzy4EvHVZ4n/g2X1K0wJtUCZxRQJNoLngkryUx
	 IhyHbcljRaai37XwAhlEzvj86VJeYVrIdz6IppHOHm3kcnk3XthhxaHD7bfMCQnTzh0s/
	 uhme37s9JcVFcQOmr0tEFtsZC1KlV7ymlnZVZOlaDYrKiPSc1qeq+patD9CBThbdqHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqwTVvGM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55AE606A68D;
	Thu, 17 Dec 2026 14:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqwTVvGM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F03121F01573;
	Thu, 17 Dec 2026 14:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518613;
	bh=9ZZEFCDFs3WoD2SIwyWi/ePchm5uX0socYTvTqsdQbU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nqwTVvGMsy4n5p/FJH8CLyQO1lXnMTeuF1OabIdITNm9HpMURmIfMQwIBaUhd1eV6
	 3FZEVRWO9Xmd7nPd5jOl4PbkArVrhAmra05HV3JztA/46/tLaB/nAWhxmEdwTdTsl2
	 k69fUPI5xK56lpPQSuNGPoaJFTBIWrlZzJ7UFmHm3RogzpbEkhBtnjYjrmu9TncOTm
	 VzWR0HA5t0euG/wDdGl0qbHxJJJwbS1YSbK7RMCfMmzr4yyC7kW2nE5aEuNKs8NHlN
	 yV96aE2ROz8MymIHHxlV9djiMggqQVvBpTh62aIq2k8TKtHP3jhHCWMQ6KVWm5FBAk
	 8sAc/rhMw3xhg==
Subject: Re: [PATCH net-next v3 09/11] selftests: drv-net: tc_flower_police:
 Test policing across reconfiguration
From: netdev-bot+sashiko@kernel.org
To: mohsin.bashr@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 14:43:32 +0000
Message-ID: <179751861251.3147.4921095422360279164@kernel.org>
In-Reply-To: <20261215234136.574254-10-mohsin.bashr@gmail.com>
References: <20261215234136.574254-10-mohsin.bashr@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In tools/testing/selftests/drivers/net/hw/tc_flower_police.py,
  police_ring_size() computes the new RX ring size as `cur * 2`.
- [Low] selftests: drv-net: unretried ping in _link_up() fails on
  transient IPv6 errors

--

selftests: drv-net: tc_flower_police: Test policing across reconfiguration

This adds tc_flower_police test cases that check a policing rule still
limits traffic after a channel count change, an RX ring resize, and a link
flap. It also checks that a rule added while the link is down takes effect
once the link comes back up. A device that refuses a reconfiguration is
reported as an expected failure.

> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> index 2dbe10eb9535d..be4f1e204870e 100755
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
> +        raise KsftXfailEx("ring-get not supported by device") from ex
> +    if "rx" not in rings or "rx-max" not in rings:
> +        raise KsftXfailEx("Device does not report its RX ring size")
> +    cur = rings["rx"]
> +    new = cur * 2 if cur * 2 <= rings["rx-max"] else cur // 2
> +    if not new:
> +        raise KsftXfailEx("Cannot change the RX ring size")
> +
> +    rule, dst = _dst_ip_rule(cfg)
> +    _check_baseline_rate(cfg)
> +    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
> +    try:
> +        cfg.ethnl.rings_set(ehdr | {"rx": new})
> +    except NlError as ex:
> +        raise KsftXfailEx(f"Cannot change the RX ring size to {new}: "
> +                          f"{ex}") from ex
> +    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
> +          lambda x: x.strip() == "1", deadline=30)
> +    defer(cfg.ethnl.rings_set, ehdr | {"rx": cur})
> +    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
> +              lambda x: x.strip() == "1", deadline=30)
> +    ksft_eq(cfg.ethnl.rings_get(ehdr)["rx"], new, "RX ring size")

[Severity: Low]
Can this single ping give a false failure right after the link comes
back?

_link_up() only waits for carrier to read 1 and then runs one ping with
-w 10. The -w deadline covers lost echo replies. It does not help if
ping cannot pick a source address or find a route when it starts. In
that case it exits straight away with ENETUNREACH or EADDRNOTAVAIL and
never uses the rest of the 10 seconds.

That state is easy to hit just after ifup. addrconf_ifdown() flushes
the routes via rt6_disable_ip() and drops the link-local address, even
with keep_addr_on_down set. It also marks any permanent address without
IFA_F_NODAD as tentative again, and NetDrvEpEnv only warns when
LOCAL_V6 lacks nodad.

Until DAD finishes, LOCAL_V6 can't be used as a source. Also,
addrconf_rs_timer() won't send a router solicitation until the
link-local address is no longer tentative. So on a routed setup that
learns the route to REMOTE_V6 from an RA, there is no route yet either.

In both cases police_link_flap() and police_add_while_down() raise
"Cannot reach the remote after the link flap" on a device that works
fine, and the policing check never runs.

test_rss_context_persist_ifupdown() in rss_ctx.py handles the same
situation by retrying a short ping in a loop, with a sleep between
attempts. Would something like that work here?

[Severity: Medium]
Will this ksft_eq() give a false failure on drivers that round the
requested ring size up to a descriptor multiple?

The cur // 2 fallback ignores any step the hardware needs. Some drivers
accept a request that isn't aligned, round it up, and return success, so
the KsftXfailEx path above never runs. For example:

drivers/net/ethernet/intel/i40e/i40e_ethtool.c:i40e_set_ringparam() {
    ...
	new_rx_count = ALIGN(ring->rx_pending, I40E_REQ_DESCRIPTOR_MULTIPLE);
    ...
}

drivers/net/ethernet/intel/ice/ice_ethtool.c:ice_set_ringparam() {
    ...
	new_rx_cnt = ALIGN(ring->rx_pending, ICE_REQ_DESC_MULTIPLE);
	if (new_rx_cnt != ring->rx_pending)
		netdev_info(netdev, "Requested Rx descriptor count rounded up to %d\n",
    ...
}

Both multiples are 32.

Take an XL710 or E810 port with the RX ring set to the maximum of 8160.
Doubling would go over rx-max, so the test asks for 4080. The driver
programs 4096 and returns 0. rings_get() then reports 4096, and
ksft_eq(4096, 4080) fails before any policing traffic is sent. E830 does
the same thing: its max is 8096, the test asks for 4048, and the driver
programs 4064.

In general, any ring size above rx-max / 2 that is an odd multiple of 32
hits this. The result is a FAIL unrelated to police offload, and the check
that the policer survives the resize never runs.

Could the test compare against the size the device reports after the set,
or pick a new size that is still aligned?

> +    got = _iperf3(cfg, dst, OFFERED_MBIT)
> +    _check_rate(got, RATE_MBIT, "after ring resize")

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215234136.574254-1-mohsin.bashr%40gmail.com
