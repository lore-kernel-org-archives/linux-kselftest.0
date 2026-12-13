Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133352;
	b=jOjrXUb03srhUC0KWyC/R2Ffu3msCW0FvZmKgLruLi2Hp3sczZqPWHMuMASloSdbwiuZ
	 MiCuFZFkWeSt0PtB/6NrK0MiHS8fF6NVGy7ic0zUKyMYR61QHF0qprY88CLeKkebFWwI5
	 KTZ37BgL7Gv1nkh2akuuOnvsuwg7MU2ZuLrcqWh8EywRfZava/n79vcUWwyqT8D++7LSW
	 IaiwC8XL/4h8Z43Z6/Vd8ZZywtactSmmGzfb0xpgOPmAp+O/WOk5MY3f/drkxLQIWT7VR
	 QD74IvI8YFrVe5/PHrRY9MmhF+QMFxpCM8P5ssxrOv6HnaPA7hXHQHO4Y4J+z58E+cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133352;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=44TliDzMx0BWTFFobC7DPdthPmbP5OxJcE1e6UqoSZk=;
	b=rYqWYPc1vy/hbvSTBzH/rG0n7T7X0Lf1Jq1+AJPJG5LsFyubmWVhBgOck/C3r2+K66Uj
	 MwAC43AFEK/3SpHKSQd6nhzMoj9sO2fQrwD7o/svr6G5OpDKLtpzzFvMCc2FroNeMN8aI
	 /OeNbfKYMvXifeTgFhKOFBnDG0ul49XhW7wWAw3Faw8ySO2ljyCzVKqQ5VR9RP4po0VqR
	 0ECU8+Bfd1wHuTo7b/T+wwHJMdrQIYIU2pNXu00bAroUvo3l/I+eDYwlPLxOWjygALNIE
	 C26G9Mmd4tzMljGh/D8XS9W0K2U5q711T2gi7gyDkI/5pqmEgDggqGeWq0kztiryXAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eg6iYKa3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FA5606A334;
	Sun, 13 Dec 2026 03:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eg6iYKa3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9EC51F01566;
	Sun, 13 Dec 2026 03:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797133352;
	bh=44TliDzMx0BWTFFobC7DPdthPmbP5OxJcE1e6UqoSZk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eg6iYKa3hie55eCQhDXR7amb2kf6lM3LXxi+/F0GzozFwiT8tGKw4BG5NDDNEZGBA
	 H8+6rZXyvdaSn79ZOcS1sObBgzzvj8/Bwl2J8xQKtoRj65NZq6LoAx+aVLJUNt5ziB
	 sTeus7a7w5dkxTHZiOhuOTHUgTa33pmOdrg77fxwDzW/AMCGHjnSAmxcOviJzxNMxp
	 gkazqMKya7+pxI4vLhO0fq5nw7WhiRMKTX+RNK36RX0Js9E6SsRtfmnVOvv8Up9Xkn
	 ws7Y5+Exq5FLjvJ/UPLOf4B5WJK4qxExzs4xzGhVor0JJndkcZwCx+Q+rM55spPzSC
	 X+GF59MNOKaHA==
Subject: Re: [PATCH net v4 7/7] selftests: net: test TLS fallback after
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
Date: Sun, 13 Dec 2026 03:42:30 +0000
Message-ID: <179713335047.3136.13442718293616745447@kernel.org>
In-Reply-To: <20261209030310.1207320-8-rjethwani@purestorage.com>
References: <20261209030310.1207320-8-rjethwani@purestorage.com>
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

- [Low] In tools/testing/selftests/drivers/net/hw/tls_hw_offload.py,
  test_tls_offload_upper_reroute() moves the second half of a TLS…
- [Low] selftests: net: require_onlink_peer() misses via key for
  IPv4-via-IPv6 routes
- [Low] selftests: net: setup_macvlan() sets arp_ignore to 1 instead of 8

--

selftests: net: test TLS fallback after rerouting to an upper device

This adds test_tls_offload_upper_reroute() to tls_hw_offload.py. The test
moves an established TLS TX offloaded connection onto a bridge-mode
macvlan on the same NIC in the middle of the transfer. It then checks
that the resumed echo went through the macvlan and still matches the
original data.

> diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
> index 54ba0868e90c1..8e1da27cf1f6b 100755
> --- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
> +++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py

[ ... ]

> +def setup_macvlan(cfg):
> +    """Add a macvlan upper on the DUT NIC for the rest of the case.
> +
> +    The macvlan must never send or answer ARP: either would tie the DUT's
> +    address to the macvlan's MAC on the peer, and on any host on the
> +    segment, past the macvlan's deletion. So resolve the peer statically
> +    and set arp_ignore. The peer keeps answering to the NIC's MAC while
> +    the route points at the macvlan, so set loose rp_filter on the NIC.
> +    """
> +    ip(f"link add {MACVLAN_IFNAME} link {cfg.ifname} type macvlan "
> +       "mode bridge")

[ ... ]

> +def reroute_macvlan(cfg, _port):
> +    """Move the paused connection's route to the macvlan upper."""
> +    peer = cfg.remote_addr_v["4"]
> +    # The macvlan is unnumbered, so pin the source address.
> +    ip(f"route add {peer}/32 dev {MACVLAN_IFNAME} src {cfg.addr_v['4']}")

[Severity: Low]
Will this case report FAIL instead of SKIP when the L2 path drops frames
that carry the macvlan's source MAC?

setup_macvlan() doesn't give tlsmv0 an address, so it gets a random MAC.
A non-passthru macvlan also can't share the lower device's MAC:

drivers/net/macvlan.c:macvlan_addr_busy() {
    ...
	if (!macvlan_passthru(port) && !macvlan_addr_change(port) &&
	    ether_addr_equal_64bits(port->dev->dev_addr, addr))
		return true;
    ...
}

After this route is added, every resumed client TX frame leaves the NIC
with a source MAC that is not the NIC's. Replies still come back to the
NIC's MAC.

Some setups drop such frames:
- an SR-IOV VF with spoofchk enabled (the mlx5 legacy ingress ACL only
  allows the vport's admin MAC)
- a switch port with port-security or a MAC limit
- an eswitch or TC policy that only matches the VF MAC

require_onlink_peer() only checks routing: the peer is on-link, there is
no gateway, the route is in the main table and no /32 exists yet.
Nothing checks that frames sent from the macvlan reach the peer before
the connection is moved.

In those setups the case would fail. run_tls_test() would hit a client
I/O timeout, or the ksft_ge() on macvlan TX bytes would fail. Either
result blames TLS offload rather than the environment. The bond cases
don't depend on this because the bond master takes the slave's MAC.

Could this use an upper device that keeps the lower device's MAC, such as
ipvlan? Traffic would still go through the SW fallback, because
tls_validate_xmit_skb() exempts only the offload netdev and bond masters.

Alternatively, could the test send a probe through the macvlan before
moving the connection, and SKIP if the probe fails?

[ ... ]

> @@ -950,6 +955,90 @@ def test_tls_offload_bond_bounce(cfg, bounce, cap_rto):
>      run_tls_test(cfg, pause=bounce, cap_rto=cap_rto)
>  
>  
> +def read_tx_bytes(ifname):
> +    """TX bytes of a local interface."""
> +    link = ip(f"-s link show dev {ifname}", json=True)[0]
> +    return link["stats64"]["tx"]["bytes"]
> +
> +
> +def require_onlink_peer(cfg):
> +    """Skip unless reroute_macvlan()'s direct /32 can take over the
> +    connection's route without changing its next hop.
> +
> +    setup_macvlan() resolves the peer statically to its own MAC: a peer
> +    behind a gateway would need the gateway's. An existing /32 to the
> +    peer would clash with the one added, and a route from a table other
> +    than main would win over it.
> +    """
> +    peer, local = cfg.remote_addr_v["4"], cfg.addr_v["4"]
> +    route = ip(f"-d route get {peer} from {local}", json=True)[0]
> +    if route.get("dev") != cfg.ifname or "gateway" in route:
> +        raise KsftSkipEx(f"{peer} is not on-link through {cfg.ifname}")
> +    if route.get("table", "main") != "main":
> +        raise KsftSkipEx(f"{peer} is routed by table {route['table']}, "
> +                         f"not main")
> +    if ip(f"route show table main exact {peer}/32", json=True):
> +        raise KsftSkipEx(f"A host route to {peer} already exists")
> +
> +
> +def setup_macvlan(cfg):
> +    """Add a macvlan upper on the DUT NIC for the rest of the case.
> +
> +    The macvlan must never send or answer ARP: either would tie the DUT's
> +    address to the macvlan's MAC on the peer, and on any host on the
> +    segment, past the macvlan's deletion. So resolve the peer statically
> +    and set arp_ignore. The peer keeps answering to the NIC's MAC while
> +    the route points at the macvlan, so set loose rp_filter on the NIC.
> +    """
> +    ip(f"link add {MACVLAN_IFNAME} link {cfg.ifname} type macvlan "
> +       "mode bridge")
> +    defer(ip, f"link del {MACVLAN_IFNAME}")
> +    # Goes away with the macvlan, so nothing to restore.
> +    with open(f"/proc/sys/net/ipv4/conf/{MACVLAN_IFNAME}/arp_ignore", "w",
> +              encoding="utf-8") as fp:
> +        fp.write("1")

[Severity: Low]
Is 1 strong enough here, given what the docstring promises?

The value that takes effect is IN_DEV_ARP_IGNORE(). That macro is
built on IN_DEV_MAXCONF(), so it is
max(conf/all/arp_ignore, conf/tlsmv0/arp_ignore). On a host with
net.ipv4.conf.all.arp_ignore=3, tlsmv0 ends up in mode 3.

In mode 3, net/ipv4/arp.c:arp_ignore() clears in_dev and calls
inet_confirm_addr() with RT_SCOPE_LINK across all devices. The DUT's
global address on cfg.ifname matches, so arp_ignore() returns 0. tlsmv0
then answers ARP requests for that address with its random MAC. The
reserved values 4..7 return 0 outright.

That is the poisoning of the peer's and the segment's ARP caches that
setup_macvlan() says it is avoiding. It also outlives the macvlan's
deletion until those entries expire.

Writing 8 instead makes the max 8 for every valid setting of conf/all.
arp_ignore() then never replies on tlsmv0. Would that work for this
case?

> +    ctl_file_write(f"/proc/sys/net/ipv4/conf/{cfg.ifname}/rp_filter", 2)
> +    ip(f"link set dev {MACVLAN_IFNAME} up")
> +    wait_carrier(MACVLAN_IFNAME)
> +    ip(f"neigh add {cfg.remote_addr_v['4']} "
> +       f"lladdr {cfg.remote_dev['address']} dev {MACVLAN_IFNAME} "
> +       "nud permanent")
> +
> +
> +def reroute_macvlan(cfg, _port):
> +    """Move the paused connection's route to the macvlan upper."""
> +    peer = cfg.remote_addr_v["4"]
> +    # The macvlan is unnumbered, so pin the source address.
> +    ip(f"route add {peer}/32 dev {MACVLAN_IFNAME} src {cfg.addr_v['4']}")
> +    defer(ip, f"route del {peer}/32 dev {MACVLAN_IFNAME}")
> +    # Replies come back on the NIC, so a ping bound to the macvlan would
> +    # not see them; the neighbour is static, so there is nothing to wait
> +    # for either. Check the route instead.
> +    route = ip(f"route get {peer} from {cfg.addr_v['4']}", json=True)[0]
> +    if route.get("dev") != MACVLAN_IFNAME:
> +        raise KsftFailEx(f"{peer} still routed through {route.get('dev')}")
> +
> +
> +@ksft_disruptive
> +def test_tls_offload_upper_reroute(cfg):
> +    """Move an offloaded socket's route to an upper device of its NIC.
> +
> +    The NIC must not encrypt the SW fallback's output again.
> +    """
> +    require_tls_setup(cfg)
> +    if 'Tx' not in cfg.tls_hw_directions:
> +        raise KsftSkipEx("Upper device reroute requires DUT TLS TX offload")
> +    cfg.require_ipver("4")
> +    require_onlink_peer(cfg)
> +    setup_macvlan(cfg)
> +    before = read_tx_bytes(MACVLAN_IFNAME)
> +    run_tls_test(cfg, pause=reroute_macvlan)
> +    sent = read_tx_bytes(MACVLAN_IFNAME) - before
> +    ksft_ge(sent, RESUMED_ECHO_BYTES,
> +            comment=f"resumed echo did not go through {MACVLAN_IFNAME} "
> +                    f"({sent} bytes)")
> +
> +
>  def main() -> None:
>      """Set up the DUT/peer environment and run the offload test suites."""
>      with NetDrvEpEnv(__file__, nsim_test=False) as cfg:

[Severity: Low]
Does this treat a peer behind an IPv6 nexthop as on-link?

For an IPv4 route with an IPv6 nexthop (RFC 5549), rt_fill_info() in
net/ipv4/route.c puts the nexthop in RTA_VIA instead of RTA_GATEWAY.
The JSON from ip route get then has a "via" key and no "gateway" key.
This check only looks for "gateway", so such a peer passes.

setup_macvlan() then adds a permanent neighbour for the peer with
cfg.remote_dev['address'], not the gateway's MAC. Once
reroute_macvlan() moves the connection, the resumed records go to the
wrong L2 destination. test_tls_offload_upper_reroute() then fails
instead of skipping.

require_dedicated_port() elsewhere in this file already checks for
both "gateway" and "via". Could require_onlink_peer() do the same, for
example by testing route.keys() & {"gateway", "via"}?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209030310.1207320-1-rjethwani%40purestorage.com
