Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032093;
	b=alKZlV+dXsih3g+wjfaHcnZN4XBks9+LaykWIkuzc6uZnPdoim3nFbfBUc4mkqi5Sxoe
	 xI/CCfej0mQGt9fkcyllI2CSUcKkjuMhsSycar+NzBUaLHTBG8nDaGfyFG9bM76eW4Mu6
	 Wd5pBzYY1WxY8mpH3Hw8rbXn7H/YA+2wmD4CifwYNp5+KKQfeJpaz7MMeiuWOHMR1KnHv
	 KdZ8F51GIDXT1Tsi25wXudFG0erXcrFyaAzSyD99CxsCo31+Hcy+6vnU2OS0/uDYt59kg
	 ENmZozARlcQcpWhHrRhUD4b9/1O2j9N0Z8sL1Xd9dJYvNIFvwRWLmT+YATUohYzQwdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032093;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uV30Z5jnStKIW5Qd22lXn8DB6zKIVatOzphUJeg+jto=;
	b=SDv6NjDDJ9zg9l9vFjNkC90MVQ3FP1tX0m4vvgZTqlA26Tixy1fX5RqzuI+UUFoWN4w/
	 leXlvtP5tYOYrekMBjaLR048czxfyY6uyv6jxOGqs9epyyDmADUeC/IO050m2oCg7dsDF
	 5VbHU+RG8K4hOLyO8h8RGF8rqNUhuRYjBgfdt7T+qR2ICkU5GpH9gH4kb71DBa5aF/O2H
	 mE0e95WyGUpGFQ6zRQQYizsVXAtLEG9Ou3q1NX7k6oiV+8z8FXR5RIhcZwKKtS+dRyYR2
	 4zvNir4iTpYvxqU7lb0SZyAcqaEE19ubRn+LbX266gMdVxk3upb/qEopQzKV3NwVZCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCrD6NIv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AE4606A31A;
	Wed, 23 Dec 2026 13:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCrD6NIv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84FE51F000D9;
	Wed, 23 Dec 2026 13:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798032093;
	bh=uV30Z5jnStKIW5Qd22lXn8DB6zKIVatOzphUJeg+jto=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mCrD6NIv3WLl6qi32k9JIuZzZwq1iEOl24fykqlQtWbNqagplARW7JndriZuEI/8A
	 yypj6yJkGmoNbZn+LBoLDLdTgCAiwn3I3v2moSiYt54uHEkKv3RlJr+CjRKm+1ddlf
	 c6wBd7ROFWDGLhmdSg4MJ3RtSNomwjRRB+5XFpT1a0w1mOlo5E4V7PgL+HSieSLWxt
	 TseYkwyOZ1lFNPVLOz3/grQWs1ZPSoT7vo8p2f074u72vx35/X98TegkfY6Qe8jkDd
	 Uqb8lWXbUWUK+JNmsDmS5F21SC1PyN9K47CQDu+X/etAqJ90ZiHWnQWnK1sDObIeQC
	 ioP4/BtkJaHmQ==
Subject:
 Re: [PATCH net 2/2] selftests: forwarding: add a fraglist GRO forwarding test
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 willemdebruijn.kernel@gmail.com, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, linux-kselftest@vger.kernel.org,
 steffen.klassert@secunet.com, nbd@nbd.name, kuniyu@google.com,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 13:21:32 +0000
Message-ID: <179803209205.179043.7912706551817374718@kernel.org>
In-Reply-To: <c538ba8ee13bd17404fa735a66f109bf7c5f3f40.1797599766.git.julius@bairaktaris.de>
References: <c538ba8ee13bd17404fa735a66f109bf7c5f3f40.1797599766.git.julius@bairaktaris.de>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 7

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] For the TCP subtests, the check that the router forwarded
  fraglist GRO packets cannot tell fraglist GRO from ordinary TCP GRO.
- [Medium] selftests/net/forwarding: ignored sender exit status in
  fraglist_ttl_check()
- [Low] The TCP subtests depend on the system's default TTL and hop limit
  being 64, but the test never sets or checks them.
- [Low] The test silently assumes veth offload defaults.
- [Low] feature_set() saves and restores the legacy aggregate flag `tcp-
  segmentation-offload`, which does not return $h1 to its exact original…
- [Low] tcp_stream() starts the socat listener in the background (`ip vrf
  exec "v$h2" socat -u "$listen:$PORT,reuseaddr" OPEN:/dev/null &`).
- [Low] fraglist_ttl_check() computes the router's forwarded-skb count
  from namespace-wide SNMP counters: IPv4 ForwDatagrams (column 7 of…
- [Low] The readiness check in tcp_stream() is not specific to the
  listener it just started.
- [Low] The test passes vacuously when the router ports route in
  hardware.

--

selftests: forwarding: add a fraglist GRO forwarding test

This adds a forwarding selftest for UDP and TCP over IPv4 and IPv6,
unicast and multicast. Traffic goes through a router with rx-gro-list on
the ingress port and software segmentation on the egress port. The test
checks the TTL or hop limit of every segment that reaches the receiver.
It also compares the router's forwarded datagram counter with the
packets received, to confirm that fraglist GRO packets were forwarded.

> diff --git a/tools/testing/selftests/net/forwarding/router_fraglist_gro.sh b/tools/testing/selftests/net/forwarding/router_fraglist_gro.sh
> new file mode 100755
> index 0000000000000..5b9173f4d932c
> --- /dev/null
> +++ b/tools/testing/selftests/net/forwarding/router_fraglist_gro.sh
> @@ -0,0 +1,334 @@

[ ... ]

> +router_create()
> +{

[ ... ]

> +	# Chain the packets of a flow into one fraglist GRO packet. The flush
> +	# timeout keeps GRO from flushing after each NAPI poll, so packets
> +	# sent one at a time are chained as well.
> +	feature_set "$rp1" generic-receive-offload on
> +	feature_set "$rp1" rx-gro-list on
> +	flush_timeout_set "$rp1" 1000000
> +
> +	# Segment the fraglist GRO packet in software on the way out.
> +	feature_set "$rp2" tx-gso-list off
> +}

[Severity: Low]

This setup relies on veth defaults: veth_newlink() calls
veth_disable_gro() on both peers. rx-gro-hw on $rp1 and GRO on $h2 stay
at the driver defaults.

With physical loopback NICs in NETIFS, two things can go wrong.

If $rp1 has hardware GRO on, the NIC delivers GSO skbs. Enabling
forwarding only disables LRO, not GRO_HW. In that case
tcp4_check_fraglist_gro() and tcp6_check_fraglist_gro() set this to
false:

    NAPI_GRO_CB(skb)->is_flist = !sk && !skb_is_gso(skb);

Regular TCP GRO is then used. The forwarded counter still drops below
the segment count, so wouldn't the TCP subtests pass without exercising
fraglist?

If $h2 has GRO on, the flower filters on $h2 ingress run after GRO has
aggregated the locally terminated TCP flow. good and bad then count
aggregates, not the segments that left the router. Can that make
((fwd - rev < good + bad)) fail spuriously?

Could feature_set also be called for rx-gro-hw off on $rp1 and
generic-receive-offload off on $h2?

[ ... ]

> +fwd_datagrams()
> +{
> +	local family=$1
> +
> +	if [[ $family == 4 ]]; then
> +		awk '/^Ip: [0-9]/ { print $7 }' /proc/net/snmp
> +	else
> +		awk '$1 == "Ip6OutForwDatagrams" { print $2 }' /proc/net/snmp6
> +	fi
> +}

[Severity: Low]

These are namespace-wide SNMP counters. Forwarding selftests usually run
in init_net, and forwarding_enable() turns on forwarding for the whole
namespace.

Can unrelated forwarded traffic during the snapshot window in
fraglist_ttl_check() push fwd above good + bad? The window is the sender
runtime plus sleep 1.

For UDP, good + bad is about 1000. With working fraglist GRO, the test
itself adds only a few dozen skbs. Roughly 1k packets/s of other
forwarded traffic would make the check fail with "No fraglist GRO packet
was forwarded" even though the kernel behaved correctly.

The tc counters are flow-scoped by flower, so this counter is the only
input that is not isolated. Counting forwarded skbs with a flow-scoped
filter on $rp2 egress would remove the dependency.

> +
> +# fraglist_ttl_check <4|6> <udp|tcp> <destination> <description> <sender...>
> +fraglist_ttl_check()
> +{

[ ... ]

> +	fwd=$(fwd_datagrams "$family")
> +	"$@"
> +	sleep 1
> +	fwd=$(($(fwd_datagrams "$family") - fwd))
> +
> +	good=$(tc_rule_handle_stats_get "dev $h2 ingress" 101)
> +	bad=$(tc_rule_handle_stats_get "dev $h2 ingress" 102)
> +	rev=$(tc_rule_handle_stats_get "dev $h1 ingress" 103)
> +
> +	((good + bad > 0))
> +	check_err $? "No packet was forwarded"
> +	((fwd - rev < good + bad))
> +	check_err $? "No fraglist GRO packet was forwarded"

[Severity: Medium]
Is the exit status of the sender meant to be dropped here?

tcp_stream() returns 1 when busywait never sees the listener and when
the client socat fails. Otherwise it returns the status of wait "$pid"
for the server socat. mz_udp() returns the status of mausezahn.

fraglist_ttl_check() runs the sender and then calls sleep 1 right
away. That status is lost before anything passes it to check_err.

This matters most for the TCP subtests. Suppose the connection is reset
or the client socat exits partway through the 4000000 byte transfer.
That could happen because of a bug in the fraglist GRO or segmentation
path that this test is meant to catch.

The segments that crossed the router before the failure can still
satisfy all three checks: good + bad is non-zero, fwd - rev is below
good + bad, and bad is 0. The subtest then reports [OK] for a transfer
that never completed.

When the sender fails before anything is sent, the subtest does fail.
It fails only with "No packet was forwarded", after an extra second of
sleep. The real cause is not reported, for example a listener that
never came up or a client that could not connect.

Could the status be saved right after the sender runs and checked
with check_err, with a message that points at the sender?

[Severity: Medium]

For the TCP subtests, can this check tell fraglist GRO apart from
ordinary TCP GRO?

ip_forward(), ip6_forward(), ipmr and ip6mr each bump
IPSTATS_MIB_OUTFORWDATAGRAMS once per skb. So this only shows that some
multi-segment skb was forwarded, whatever its GSO type.

For UDP that is enough. udp_gro_receive() aggregates forwarded flows only
when is_flist is set or NETIF_F_GRO_UDP_FWD is on, and the test does not
enable the latter.

For TCP, GRO aggregates forwarded flows as soon as
generic-receive-offload is on, and router_create() turns it on.
tcp4_check_fraglist_gro() and tcp6_check_fraglist_gro() fall back to
regular GRO whenever this is false, for example when the arriving skb is
already GSO:

    NAPI_GRO_CB(skb)->is_flist = !sk && !skb_is_gso(skb);

A plain SKB_GSO_TCPV4/6 packet is then segmented by skb_segment(), which
copies the head's decremented TTL into every segment. So ((bad == 0))
holds even without the inet_gso_segment()/ipv6_gso_segment() fix this
test is meant to cover.

Also, feature_set() ignores the exit status of this command and never
reads the feature back:

    ethtool -K "$dev" "$feature" "$val"

Nothing confirms that rx-gro-list was enabled on $rp1 or that
tx-gso-list was disabled on $rp2.

On the default veth topology the TCP cases do take the fraglist path.
The socket lookup fails because the listener is bound to v$h2 and iif is
$rp1, and the segments arrive non-GSO. If that stops being true, though,
the TCP subtests would still print "fraglist GRO forwarding: ... [OK]".

The commit message says:

  "The test also checks that the router forwarded fraglist GRO packets"

Could the test use a signal that only fraglist produces? Two options are
verifying the features after setting them, or comparing against a
baseline run with rx-gro-list off.

[Severity: Low]

What happens here when the router ports are switch ASIC ports with L3
offload, which forwarding.config supports?

The ASIC routes the traffic and decrements the TTL itself, for both the
unicast routes and the mroutes installed via mc_cli. napi_gro_receive()
and fraglist chaining never run. That leaves fwd and rev near 0, good
near PKTS and bad at 0.

All three checks then hold (0 < PKTS), and each subtest reports [OK]
without exercising fraglist GRO or segmentation.

Should this also require fwd - rev > 0? Right now "the kernel forwarded
nothing" is treated the same as "the kernel aggregated".

> +	((bad == 0))
> +	check_err $? "$bad of $((good + bad)) segments kept their TTL"

[ ... ]

> +tcp_listening()
> +{
> +	ss -Hltn "sport = :$PORT" | grep -q LISTEN
> +}

[Severity: Low]

Does this readiness check match only the listener that tcp_stream() just
started?

It matches any TCP listener on port 5000 in the namespace. Suppose a
listener bound to another device or VRF already exists, for example an
orphaned socat from an interrupted earlier run that is still bound to a
deleted VRF ifindex. busywait then returns immediately, and the client
can connect before the new server has called listen().

With the default tcp_l3mdev_accept=0, H2 answers the SYN with a RST, the
client fails, and tcp_stream() returns 1.

fraglist_ttl_check() ignores the return status of the sender:

    "$@"

So the subtest fails in the counter checks, typically with "No fraglist
GRO packet was forwarded", with no hint of the real cause. If the stale
listener is unbound, the VRF socat bind fails with EADDRINUSE, and that
cause is hidden the same way.

Could ss be filtered by the VRF device (for example dev v$h2), and could
the sender's exit status be propagated?

> +
> +tcp_stream()
> +{

[ ... ]

> +	ip vrf exec "v$h2" socat -u "$listen:$PORT,reuseaddr" OPEN:/dev/null &
> +	pid=$!

[Severity: Low]

Should this background listener be registered with defer, for example
defer kill_process "$pid"?

tcp_stream() only kills or reaps it on its own paths: busywait failure,
client failure, or wait "$pid". In non-interactive shells, bash ignores
SIGINT and SIGQUIT for asynchronous commands. The run can be interrupted
while tcp_stream() is active, for example by Ctrl-C, a kselftest timeout
SIGTERM, or a hung client being killed. In that case
cleanup()->defer_scopes_cleanup() tears down the VRFs but leaves socat
listening on port 5000.

Other daemons in this framework, such as the one started by
adf_mcd_start, are tied to defer cleanup. A leftover listener would also
satisfy tcp_listening() in later runs.

> +	if ! busywait "$BUSYWAIT_TIMEOUT" tcp_listening; then
> +		kill_process "$pid"
> +		return 1
> +	fi
> +	# The segments of H1's GSO packets reach the router back to back.
> +	if ! head -c 4000000 /dev/zero | \
> +	     ip vrf exec "v$h1" socat -u STDIN "$connect"; then

[Severity: Low]

Do the TCP subtests depend on the system default TTL and hop limit being
64?

The UDP sender passes ttl=$TTL or hop=$TTL to mausezahn. This socat
client instead uses net.ipv4.ip_default_ttl and the IPv6 hop_limit of
the egress device, and the script sets neither. The good counter in
fraglist_ttl_check() matches only:

    ip_ttl $((TTL - 1)) action pass

On a host with, say, ip_default_ttl=128, every TCP segment would hit
filter 102. The subtest would then fail with "N of N segments kept their
TTL", which blames the kernel rather than the environment.

Would pinning the sysctls with sysctl_set and defer, or passing socat's
ttl and ipv6-unicast-hops options, avoid this?

> +		kill_process "$pid"
> +		return 1
> +	fi
> +	wait "$pid"
> +}
> +
> +tcp4_unicast()
> +{
> +	feature_set "$h1" tcp-segmentation-offload off

[Severity: Low]

Does the deferred restore put $h1 back in its original state? The same
question applies to tcp6_unicast().

tcp-segmentation-offload is the legacy aggregate flag. For
ETHTOOL_GTSO/ETHTOOL_STSO, ethtool_get_feature_mask() returns
NETIF_F_ALL_TSO. The flag reads "on" if any TSO bit is set, and setting
it "on" enables every changeable TSO sub-feature.

register_netdevice() makes NETIF_F_TSO_MANGLEID changeable but leaves it
off:

    if (dev->hw_features & NETIF_F_TSO)
        dev->hw_features |= NETIF_F_TSO_MANGLEID;

Take a physical NIC that starts with TSO on and
tx-tcp-mangleid-segmentation off. The deferred "ethtool -K $h1
tcp-segmentation-offload on" would also turn on
tx-tcp-mangleid-segmentation. veth enables all of NETIF_F_GSO_SOFTWARE
by default, so it is not affected.

Could the individual tx-tcp*-segmentation features be saved and restored
instead?

> +	fraglist_ttl_check 4 tcp 198.51.100.2 "TCP IPv4 unicast" \
> +		tcp_stream 4 198.51.100.2
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797599766.git.julius%40bairaktaris.de
