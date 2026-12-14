Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277141;
	b=XrwtC3VL/9L94T5oBqMcYbtgwMVIfUfo/tPV/Ke0A9PDf+cNhBwrL0u0cFeRbYJCQ3g0
	 pWIqe3NMZrSMNeqLkVcMPSDHWO0nhWvuCHFNjzoLgVQnO6xIiHxYmQQEI6HhZxl41X7Or
	 7PoOSF3NZiCr7tnS3LMkVm1E0TiTOrsgz0wkkauaT2BjTKWzc4XTKE9sVt7smq4lLkzax
	 0/SYK2Em/Tr2hGQYygJgu+vGBCSwdWrY7IJhVDsrLEHfzkiFGowTt8OeRtL1xniBaRm1Q
	 PxL9vtx+EsIG6+Q9yONEL2Hl4Lut5EzYeQ0LGqPoUhEalJm77QJjlLgeAXzNC226Yiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277141;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gInJrh3vjMtk05+hZxgmkH4eMI2moTeJ9T0nV6rx4D4=;
	b=mwKigg1rULdf7av9DZXUc5VbuT25Qkm8gTRkbMlZ2EWQG0ABgGqKC22MWHkH6CuBRWBI
	 q64bVQm6eYSAZcAsUloucUOj+rrkzmJVp/RRYzjVFmrzZyvBGqfU3pDygz6wyIjK753Uj
	 bNP/SRRWqIK5e3ABAs6DB38TKQ8gT9qKMQtNJxoyuA10L8GiE0iuGC9bmgDqnQNvpjohj
	 xRR+x5koAh5RDuX3EsWsL91o5cNaVUdAOoJWrduLSwQG766AC8xY+/EvdDGuDKLcgLIHL
	 SSqTlX7la8YyLt+CR2isJDdt1Bey26Eja2das65tHFNGvPwZ8iHDCNoObS8+I2Mnzdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hK8tnm2d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D2E606A69A;
	Mon, 14 Dec 2026 19:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hK8tnm2d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57C891F01573;
	Mon, 14 Dec 2026 19:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277140;
	bh=gInJrh3vjMtk05+hZxgmkH4eMI2moTeJ9T0nV6rx4D4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hK8tnm2doE5K489cgHX5lpck5hHQWxuPv+OVZWSgPCXDGS+Bj10eemY3jwZYxFbWK
	 xgQsbMWqaSSzSu0+KJ3yADjMVCR3zyNvNg1/CsDlx5bu/w7k5U2rJVhh9J/HIpARrq
	 yCDMoRwgkXJhIi91wfLh5baU6qdA/IzjLqvNMGUo90UNYG/Bzu5DOtYhUIYIldbuxp
	 /BU+LKapI4v9meoWB3mGCR1iDrQBdrf39eM7+KaDdI5YGT0jT/DPSLeI7GjnmaG+sA
	 bHz113yyOyq+coP3dy4+qRJinHjftVTQJLdU2dHxmu1co5iLtu+SQeP4mAl7qvOWG1
	 Snh9chZQK3BtQ==
Subject: Re: [PATCH net v5 7/8] selftests: net: test TLS fallback after
 rerouting to an upper device
From: netdev-bot+sashiko@kernel.org
To: rjethwani@purestorage.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, sd@queasysnail.net,
 john.fastabend@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, tariqt@nvidia.com, skhan@linuxfoundation.org,
 corbet@lwn.net, sdf@fomichev.me, joe@dama.to, alice.kernel@fastmail.im,
 rdunlap@infradead.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, shuah@kernel.org
Date: Mon, 14 Dec 2026 19:38:58 +0000
Message-ID: <179727713891.3136.8615397109344516442@kernel.org>
In-Reply-To: <20261210184843.1791918-8-rjethwani@purestorage.com>
References: <20261210184843.1791918-8-rjethwani@purestorage.com>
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

- [Medium] test_tls_offload_upper_reroute() in
  tools/testing/selftests/drivers/net/hw/tls_hw_offload.py assumes the…
- [Low] selftests: net: setup_macvlan() sets arp_ignore to 1 instead of 8

--

selftests: net: test TLS fallback after rerouting to an upper device

This adds test_tls_offload_upper_reroute() to tls_hw_offload.py. Partway
through the stream, the test reroutes an offloaded TLS connection through
a macvlan on the same NIC. The socket stays offloaded, so the NIC has to
send the software fallback output unchanged. The test then checks that
the echo matches and that the resumed echo went through the macvlan.

> diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
> index 9f3f299937a58..75e269effe791 100755
> --- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
> +++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py

[ ... ]

> +def setup_macvlan(cfg):
> +    """Keep peers from learning the temporary macvlan's MAC for the DUT.
> +
> +    A static neighbour and arp_ignore suppress ARP on the macvlan. Replies
> +    still arrive on the lower NIC, which needs loose reverse-path filtering.
> +    """
> +    ip(f"link add {MACVLAN_IFNAME} link {cfg.ifname} type macvlan "
> +       "mode bridge")

[Severity: Medium]
Will the rerouted traffic reach the peer on NICs that filter TX frames by
source MAC?

No address is passed here, so macvlan_common_newlink() gives tlsmv0 a
random MAC:

drivers/net/macvlan.c:macvlan_common_newlink() {
    ...
	if (!tb[IFLA_ADDRESS])
		eth_hw_addr_random(dev);
    ...
}

After reroute_macvlan() installs the /32 route, every segment of the
resumed echo leaves the lower NIC with that random source MAC. Some
setups only allow the assigned MAC. Examples are a VF with spoofchk on
(such as the mlx5 legacy e-switch ingress ACL), a vNIC or vport limited
to its assigned MAC, and switch port security. Wouldn't those setups
silently drop these frames?

Neither reroute_macvlan() nor the final check would catch this.
reroute_macvlan() only looks at the "ip route get" result. The ksft_ge()
check reads the macvlan's software tx_bytes counter, and
macvlan_start_xmit() increments that counter as soon as the frame is
queued:

drivers/net/macvlan.c:macvlan_start_xmit() {
    ...
	ret = macvlan_queue_xmit(skb, dev);

	if (likely(ret == NET_XMIT_SUCCESS || ret == NET_XMIT_CN)) {
		...
		u64_stats_add(&pcpu_stats->tx_bytes, len);
    ...
}

In that case the connection stalls until the helper's PAUSE_IO_TIMEOUT_S
(about 72 seconds) or the bkg() budget runs out. The case is then
reported as FAIL rather than SKIP, which looks the same as a broken TLS
fallback or a second encryption by the NIC.

Neither the commit message nor the README says that the NIC must accept
a second source MAC.

Could an L2-mode ipvlan be used instead? It is still an upper device that
triggers the fallback, but it transmits with the lower device's MAC.

Another option is to send a probe through the new route and raise
KsftSkipEx if no reply arrives.

> +    defer(ip, f"link del {MACVLAN_IFNAME}")
> +    with open(f"/proc/sys/net/ipv4/conf/{MACVLAN_IFNAME}/arp_ignore", "w",
> +              encoding="utf-8") as fp:
> +        fp.write("1")

[Severity: Low]
Does writing 1 here keep tlsmv0 quiet on every host?

The per-device value does not override the global one.
IN_DEV_ARP_IGNORE() is built on IN_DEV_MAXCONF(), so arp_ignore() in
net/ipv4/arp.c switches on the larger of conf/all/arp_ignore and
conf/tlsmv0/arp_ignore:

include/linux/inetdevice.h:
#define IN_DEV_ARP_IGNORE(in_dev)	IN_DEV_MAXCONF((in_dev), ARP_IGNORE)

Suppose the DUT already has net.ipv4.conf.all.arp_ignore=3, which is a
documented setting. The effective mode on tlsmv0 is then 3, not 1.
That case clears in_dev and calls inet_confirm_addr() with
RT_SCOPE_LINK. It finds LOCAL_V4 on cfg.ifname, so arp_ignore()
returns 0. The reserved values 4..7 return 0 unconditionally.

In bridge mode, macvlan floods broadcast ARP requests from the lower
NIC up to tlsmv0. With any of those global settings, tlsmv0 can answer
a request for LOCAL_V4 with its random MAC. The setup_macvlan()
docstring says this code prevents exactly that.

The peer, and anything else on the segment, can then cache tlsmv0's
MAC for the DUT address. Once the deferred "link del" runs, the lower
NIC no longer accepts that MAC. Traffic to the DUT can then be lost
until the neighbour entry is resolved again.

This case now runs before test_tls_offload_bond and
test_tls_offload_bond_bounce. Wouldn't those later cases be the ones
that fail, with nothing pointing back at this test?

Writing 8 ("do not reply") makes the effective value 8 for every valid
global setting, so tlsmv0 never replies whatever the host
configuration is. Is there a reason to prefer 1 here?

[ ... ]

> +def reroute_macvlan(cfg, _port):
> +    """Pin the source address because the macvlan is unnumbered."""
> +    peer = cfg.remote_addr_v["4"]
> +    ip(f"route add {peer}/32 dev {MACVLAN_IFNAME} src {cfg.addr_v['4']}")
> +    defer(ip, f"route del {peer}/32 dev {MACVLAN_IFNAME}")
> +    # A ping bound to the macvlan would miss replies arriving on the NIC.
> +    route = ip(f"route get {peer} from {cfg.addr_v['4']}", json=True)[0]
> +    if route.get("dev") != MACVLAN_IFNAME:
> +        raise KsftFailEx(f"{peer} still routed through {route.get('dev')}")
> +
> +
> +@ksft_disruptive
> +def test_tls_offload_upper_reroute(cfg):

[ ... ]

> +    setup_macvlan(cfg)
> +    before = read_tx_bytes(MACVLAN_IFNAME)
> +    run_tls_test(cfg, pause=reroute_macvlan)
> +    sent = read_tx_bytes(MACVLAN_IFNAME) - before
> +    ksft_ge(sent, RESUMED_ECHO_BYTES,
> +            comment=f"resumed echo did not go through {MACVLAN_IFNAME} "
> +                    f"({sent} bytes)")

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210184843.1791918-1-rjethwani%40purestorage.com
