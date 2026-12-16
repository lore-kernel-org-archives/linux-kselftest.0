Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380447;
	b=iaYEj5duJ9l9ndqV5GEqie87WDIK2cRFPQULoztTRuslM9AcMZInrW9HX3ZHcNvrngh9
	 DhyD4VgU4g+IUD+Q3nNk9ENalOPk5SZll/+JyzmPaLL1znwHGRK/Z59DdOcJA+0gifykW
	 Z8p9WcFdNP+OBbFuNG7qGRtLirJXh4UJH/6bnzDamPhPL0fjMXjjscO0aernUwcuWwfJy
	 PUC5WEbILs9b5LgqY9WQG07nauTnC5bXNGPLvgsaX+jwq4mx3wEvZ+r9RMZXA29J0bDme
	 JrYzS2P6DzN34YAhn1KJEa+m5AfpjfYS6yZrNYyS3DmODIFQ3OOtA79Rcn9oRq5ynYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380447;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Sp2oaUtokL2MYfbjUOSqTGnw+1yZIsYcc6cl2rtnK+E=;
	b=A9653wdjwP94l6uSXdTiYyvOIlOR+axrFihWzTkAq5E2qHykAItmj9m+w5xcha6BVNEf
	 MlKuzFu0UHl0DgG2DXdhz/qwE/lgDOcXE26fcFsWzR17gQx3liFtE0soZCDLHwc2wf++K
	 dZaz6LECgK1FmAKf9d/fxc91HBN3eBQQqnnV3zIw3aha8gUYW871SwPjK2cmK04ySmOmi
	 h9djYo94jPwBh7vA+0rAm3uszMml8AN4lSKwTVUE6TTcPWL1nHdZiobxRdH82cWSIIY6x
	 YCAwcGfhxtLPWcRGmbLI3QSAjIgYYLXYwLi2YlpFyjO+84rT4GY1oOBTM2cIZCDoBHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7EGsozj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D776F606A339;
	Wed, 16 Dec 2026 00:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7EGsozj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C14A61F00936;
	Wed, 16 Dec 2026 00:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380447;
	bh=Sp2oaUtokL2MYfbjUOSqTGnw+1yZIsYcc6cl2rtnK+E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Y7EGsozjRXkcbSAU4Y3M9ds7xntwdyhdiBkQ7clBx5MldjEZHKr9lO8bSfxn99g1g
	 1SIOYdfctOZyJEfKTxQCVc8vSYBNfQsHQxfrm9gLNTpL7aS4siv2zQP890tU+AP+uK
	 sQkXPHrBWfvrWklpLdXhMh0Hsfycs85YUp5ZxzJtnmSFm68zNLEwZg11a4uu4LFDhj
	 ghvn92aepklBZblIil4xNSoM0w7ItEzw1FgL4lEVYyuFwK0numJMQfggiFVJ3pbDld
	 wn33yEeBd6NoGPXSdZzaw3VBhwwN3RcHvpmS4S19iO8x72aPc/c6iW4d2/NT4gqOuj
	 9Ed7cTA9bKESg==
Subject: Re: [PATCH net-next 2/2] selftests: net: test the dst cache of the ip
 lwtunnel states
From: netdev-bot+sashiko@kernel.org
To: vjardin@free.fr
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Wed, 16 Dec 2026 00:20:46 +0000
Message-ID: <179738044637.3136.1772731756526671920@kernel.org>
In-Reply-To: <20261213-vj_ip6_tun_dst_cache_v1-v1-2-46cc060776f6@free.fr>
References: <20261213-vj_ip6_tun_dst_cache_v1-v1-2-46cc060776f6@free.fr>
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

- [Medium] selftests: net: flood_ms() swallows tunnel_ping() errors in
  lwt_ip_dst_cache
- [Low] In tools/testing/selftests/net/lwt_ip_dst_cache.sh (line 44), the
  upper bound on FIB lookups with the cache is `LOOKUPS_MAX=$((2 *…

--

selftests: net: test the dst cache of the ip lwtunnel states

This adds a selftest, lwt_ip_dst_cache.sh, that sends packets through a
bareudp device using routes with "encap ip" and "encap ip6" states. It
uses the fib and fib6 tracepoints to check that the dst cache is used.
It also checks cross-netns behaviour, route changes, and state churn.

> diff --git a/tools/testing/selftests/net/lwt_ip_dst_cache.sh b/tools/testing/selftests/net/lwt_ip_dst_cache.sh
> new file mode 100755
> index 0000000000000..8f3aab6365d92
> --- /dev/null
> +++ b/tools/testing/selftests/net/lwt_ip_dst_cache.sh

[ ... ]

> +# A cached route is looked up once per CPU, in two tables for IPv6 without
> +# policy rule: the local one and the main one.
> +LOOKUPS_MAX=$((2 * $(nproc)))

[Severity: Low]
Can this bound end up lower than the number of CPUs ping actually runs
on?

GNU coreutils nproc, when called without --all, honours the
OMP_NUM_THREADS and OMP_THREAD_LIMIT environment variables. If the test
runs in a CI or build shell that exports OMP_NUM_THREADS=1, LOOKUPS_MAX
becomes 2, even though ping can still be scheduled on any CPU in its
affinity mask.

The dst_cache of the state is per-CPU, and bareudp is IFF_NO_QUEUE, so
the tunnel xmit runs in ping's sendmsg context on the current CPU. Each
CPU that ping uses during the flood costs one fib_table_lookup for
encap ip, or two fib6_table_lookup calls for encap ip6.

If ping migrates once during the encap ip6 flood, or twice during the
encap ip flood, this check in cache_encap_test() would then fail:

	(( cached <= LOOKUPS_MAX ))
	check_err $? "the route to the remote is not cached"

That would be a false failure, since the kernel is behaving correctly.

Would nproc --all, getconf _NPROCESSORS_ONLN, or an affinity count that
ignores the OMP_* variables keep the bound valid here?

> +(( PACKETS > LOOKUPS_MAX )) || PACKETS=$((2 * LOOKUPS_MAX))

[ ... ]

> @@ -0,0 +1,425 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Vincent Jardin <vjardin@free.fr>, Free Mobile
> +#
> +# Test the dst cache of the lightweight tunnel states "encap ip" and
> +# "encap ip6"
> +#
> +# A bareudp device carries 10.1.0.1 <-> 10.2.0.1 between two netns that two
> +# paths connect.
> +#
> +#   local                                          remote
> +#   lo      203.0.113.1, 2001:db8:9::1             203.0.113.2, 2001:db8:9::2
> +#   veth_a  192.0.2.1, 2001:db8:a::1    ---------  192.0.2.2, 2001:db8:a::2
> +#   veth_b  198.51.100.1, 2001:db8:b::1 ---------  198.51.100.2, 2001:db8:b::2
> +#
> +# A second bareudp device, made in "local", is in the netns "over", where it
> +# carries 10.1.1.1 <-> 10.2.0.1
> +#
> +# PACKETS: the number of packets of a measure
> +# STATES: the number of states of the churn test
> +# ADDRS: the number of IPv6 addresses to add to the path
> +
> +# shellcheck disable=SC2154
> +source lib.sh
> +
> +: "${PACKETS:=1000}"
> +: "${STATES:=256}"
> +: "${ADDRS:=0}"
> +
> +ALL_TESTS="
> +	cache_test
> +	xnet_test
> +	path_test
> +	churn_test
> +"
> +
> +PORT=6635
> +XNET_PORT=6636
> +# A packet with a mark does not use the cache.
> +MARK=1
> +
> +# A cached route is looked up once per CPU, in two tables for IPv6 without
> +# policy rule: the local one and the main one.
> +LOOKUPS_MAX=$((2 * $(nproc)))
> +(( PACKETS > LOOKUPS_MAX )) || PACKETS=$((2 * LOOKUPS_MAX))
> +
> +LOCAL4=203.0.113.1
> +LOCAL6=2001:db8:9::1
> +REMOTE4=203.0.113.2
> +REMOTE6=2001:db8:9::2
> +
> +TRACEFS=/sys/kernel/tracing
> +TRACE=
> +TRACING=
> +TRACEFS_MOUNTED=
> +
> +## Helpers
> +
> +tunnel_ping()
> +{
> +	local ns=$1; shift
> +
> +	ip netns exec "$ns" ping -q -W 2 "$@" 10.2.0.1
> +}
> +
> +# The time that ping reports, for a flood of PACKETS packets.
> +flood_ms()
> +{
> +	local ns=$1; shift
> +
> +	tunnel_ping "$ns" -f -c "$PACKETS" "$@" |
> +		sed -n 's/.* time \([0-9]*\)ms.*/\1/p'
> +}
> +
> +tx_packets()
> +{
> +	local dev=$1; shift
> +
> +	ip netns exec "$local" cat "/sys/class/net/$dev/statistics/tx_packets"
> +}
> +
> +# The FIB lookups of a tunnel for its remote.
> +lookups()
> +{
> +	local remote=$1; shift
> +	local port=$1; shift
> +
> +	grep -c -- "-> $remote/$port " "$TRACE/trace"
> +}
> +
> +remote_of()
> +{
> +	local encap=$1; shift
> +
> +	if [[ $encap == ip ]]; then
> +		echo "$REMOTE4"
> +	else
> +		echo "$REMOTE6"
> +	fi
> +}
> +
> +endpoint_routes()
> +{
> +	local path=$1; shift
> +	local net4=192.0.2
> +	local net6=2001:db8:a:
> +
> +	if [[ $path == b ]]; then
> +		net4=198.51.100
> +		net6=2001:db8:b:
> +	fi
> +
> +	ip -n "$local" route replace "$REMOTE4" via "$net4.2"
> +	ip -n "$local" -6 route replace "$REMOTE6" via "$net6:2"
> +	ip -n "$remote" route replace "$LOCAL4" via "$net4.1"
> +	ip -n "$remote" -6 route replace "$LOCAL6" via "$net6:1"
> +}
> +
> +path_add()
> +{
> +	local path=$1; shift
> +	local net4=$1; shift
> +	local net6=$1; shift
> +	local dev=veth_$path
> +
> +	ip link add "$dev" netns "$local" type veth \
> +		peer name "$dev" netns "$remote" || return
> +	ip -n "$local" addr add "$net4.1/30" dev "$dev"
> +	ip -n "$local" addr add "$net6:1/64" dev "$dev" nodad
> +	ip -n "$local" link set "$dev" up
> +	ip -n "$remote" addr add "$net4.2/30" dev "$dev"
> +	ip -n "$remote" addr add "$net6:2/64" dev "$dev" nodad
> +	ip -n "$remote" link set "$dev" up
> +}
> +
> +tunnel_routes()
> +{
> +	local encap=$1; shift
> +
> +	if [[ $encap == ip ]]; then
> +		ip -n "$local" route replace 10.2.0.1 \
> +			encap ip dst "$REMOTE4" dev bareudp0
> +		ip -n "$remote" route replace 10.1.0.1 \
> +			encap ip dst "$LOCAL4" dev bareudp0
> +	else
> +		ip -n "$local" route replace 10.2.0.1 \
> +			encap ip6 dst "$REMOTE6" dev bareudp0
> +		ip -n "$remote" route replace 10.1.0.1 \
> +			encap ip6 dst "$LOCAL6" dev bareudp0
> +	fi
> +}
> +
> +trace_setup()
> +{
> +	local event
> +
> +	if [[ ! -d $TRACEFS/instances ]]; then
> +		mount -t tracefs nodev "$TRACEFS" 2> /dev/null || return
> +		TRACEFS_MOUNTED=yes
> +	fi
> +
> +	TRACE=$(mktemp -d "$TRACEFS/instances/lwt_ip_dst_cache.XXXXXX") ||
> +		return
> +	echo $((PACKETS / 2 + 1)) > "$TRACE/buffer_size_kb" || return
> +	for event in fib/fib_table_lookup fib6/fib6_table_lookup; do
> +		echo "dport == $PORT || dport == $XNET_PORT" \
> +			> "$TRACE/events/$event/filter" || return
> +		echo 1 > "$TRACE/events/$event/enable" || return
> +	done
> +}
> +
> +## Setup
> +
> +bareudp_add()
> +{
> +	local ns=$1; shift
> +	local dev=$1; shift
> +	local port=$1; shift
> +
> +	if ! ip -n "$ns" link add "$dev" type bareudp dstport "$port" \
> +			ethertype ip; then
> +		echo "SKIP: no bareudp device (kernel or iproute2)"
> +		return "$ksft_skip"
> +	fi
> +}
> +
> +setup()
> +{
> +	local ns
> +	local i
> +
> +	setup_ns local remote over || return
> +
> +	for ns in "$local" "$remote" "$over"; do
> +		ip netns exec "$ns" sysctl -wq net.ipv6.conf.all.accept_dad=0
> +		ip netns exec "$ns" sysctl -wq \
> +			net.ipv6.conf.default.accept_dad=0
> +	done
> +
> +	path_add a 192.0.2 2001:db8:a: || return
> +	path_add b 198.51.100 2001:db8:b: || return
> +
> +	ip -n "$local" addr add "$LOCAL4/32" dev lo
> +	ip -n "$local" addr add "$LOCAL6/128" dev lo
> +	ip -n "$remote" addr add "$REMOTE4/32" dev lo
> +	ip -n "$remote" addr add "$REMOTE6/128" dev lo
> +	endpoint_routes a
> +
> +	for ((i = 0; i < ADDRS; i++)); do
> +		printf 'addr add 2001:db8:a:0:1::%x/64 dev veth_a nodad\n' "$i"
> +	done | ip -n "$local" -batch -
> +
> +	bareudp_add "$local" bareudp0 "$PORT" || return
> +	bareudp_add "$remote" bareudp0 "$PORT" || return
> +	bareudp_add "$local" bareudp1 "$XNET_PORT" || return
> +	bareudp_add "$remote" bareudp1 "$XNET_PORT" || return
> +	ip -n "$local" link set bareudp1 netns "$over" || return
> +
> +	ip -n "$local" link set bareudp0 up
> +	ip -n "$local" addr add 10.1.0.1/32 dev bareudp0
> +	ip -n "$over" link set bareudp1 up
> +	ip -n "$over" addr add 10.1.1.1/32 dev bareudp1
> +	ip -n "$remote" link set bareudp0 up
> +	ip -n "$remote" link set bareudp1 up
> +	ip -n "$remote" addr add 10.2.0.1/32 dev bareudp0
> +}
> +
> +cleanup()
> +{
> +	[[ -n $TRACE ]] && rmdir "$TRACE"
> +	[[ -n $TRACEFS_MOUNTED ]] && umount "$TRACEFS"
> +	cleanup_all_ns
> +}
> +
> +## Tests
> +
> +cache_encap_test()
> +{
> +	local encap=$1; shift
> +	local remote_addr
> +	local cached_ms
> +	local marked_ms
> +	local cached
> +	local marked
> +
> +	RET=0
> +	remote_addr=$(remote_of "$encap")
> +	tunnel_routes "$encap"
> +
> +	tunnel_ping "$local" -c 1 > /dev/null
> +	check_err $? "no answer through the tunnel"
> +
> +	echo > "$TRACE/trace"
> +	cached_ms=$(flood_ms "$local")
> +	cached=$(lookups "$remote_addr" "$PORT")
> +	echo > "$TRACE/trace"
> +	marked_ms=$(flood_ms "$local" -m "$MARK")
> +	marked=$(lookups "$remote_addr" "$PORT")
> +
> +	(( marked >= PACKETS ))
> +	check_err $? "the FIB lookups of the tunnel are not traced"
> +	(( cached <= LOOKUPS_MAX ))
> +	check_err $? "the route to the remote is not cached"
> +
> +	log_test "encap $encap: the route to the remote is cached"
> +	log_info "$PACKETS packets: $cached FIB lookups in $cached_ms ms, \
> +$marked in $marked_ms ms without the cache"
> +}
> +
> +cache_test()
> +{
> +	if [[ -z $TRACING ]]; then
> +		log_test_skip "the route to the remote is cached" \
> +			"no tracing of the FIB lookups (tracefs, fib events)"
> +		return
> +	fi
> +
> +	cache_encap_test ip
> +	cache_encap_test ip6
> +}
> +
> +xnet_test()
> +{
> +	local count
> +
> +	if [[ -z $TRACING ]]; then
> +		log_test_skip "no route of another netns is cached" \
> +			"no tracing of the FIB lookups (tracefs, fib events)"
> +		return
> +	fi
> +
> +	RET=0
> +	ip -n "$over" route replace 10.2.0.1 \
> +		encap ip6 dst "$REMOTE6" dev bareudp1
> +	ip -n "$remote" route replace 10.1.1.1 \
> +		encap ip6 dst "$LOCAL6" dev bareudp1
> +
> +	tunnel_ping "$over" -c 1 > /dev/null
> +	check_err $? "no answer through the tunnel"
> +
> +	echo > "$TRACE/trace"
> +	flood_ms "$over" > /dev/null
> +	count=$(lookups "$REMOTE6" "$XNET_PORT")
> +	(( count >= PACKETS ))
> +	check_err $? "a state keeps a route of another netns"
> +
> +	log_test "encap ip6: no route of another netns is cached"
> +}
> +
> +path_encap_test()
> +{
> +	local encap=$1; shift
> +	local before
> +
> +	RET=0
> +	tunnel_routes "$encap"
> +
> +	tunnel_ping "$local" -c 1 > /dev/null
> +	check_err $? "no answer through the path a"
> +
> +	before=$(tx_packets veth_b)
> +	endpoint_routes b
> +	tunnel_ping "$local" -f -c "$PACKETS" > /dev/null
> +	check_err $? "no answer once the route to the remote changed"
> +	(( $(tx_packets veth_b) - before >= PACKETS ))
> +	check_err $? "the packets do not follow the route to the remote"
> +
> +	endpoint_routes a
> +	tunnel_ping "$local" -c 1 > /dev/null
> +	check_err $? "no answer once the route is back on the path a"
> +
> +	log_test "encap $encap: the route to the remote changes"
> +}
> +
> +path_test()
> +{
> +	path_encap_test ip
> +	path_encap_test ip6
> +}
> +
> +churn_routes()
> +{
> +	local cmd=$1; shift
> +	local encap=$1; shift
> +	local id=$1; shift
> +	local i
> +
> +	for ((i = 0; i < STATES; i++)); do
> +		echo "route $cmd 10.3.$((i / 256)).$((i % 256))" \
> +			"encap $encap id $((id + i))" \
> +			"dst $(remote_of "$encap") dev bareudp0"
> +	done
> +}
> +
> +churn_send()
> +{
> +	ip netns exec "$local" bash -c "
> +		for ((i = 0; i < $STATES; i++)); do
> +			echo > /dev/udp/10.3.\$((i / 256)).\$((i % 256))/9
> +		done
> +	" 2> /dev/null
> +}
> +
> +churn_encap_test()
> +{
> +	local encap=$1; shift
> +	local before
> +
> +	RET=0
> +	tunnel_routes "$encap"
> +
> +	churn_routes add "$encap" 1 | ip -n "$local" -batch -
> +	check_err $? "the states are not installed"
> +	before=$(tx_packets veth_a)
> +	churn_send
> +	(( $(tx_packets veth_a) - before >= STATES ))
> +	check_err $? "the states do not send"
> +
> +	churn_routes replace "$encap" $((STATES + 1)) |
> +		ip -n "$local" -batch -
> +	check_err $? "the states are not replaced"
> +	churn_send
> +
> +	ip -n "$local" link del veth_a
> +	path_add a 192.0.2 2001:db8:a:
> +	endpoint_routes a
> +	slowwait 5 tunnel_ping "$local" -c 1 > /dev/null
> +	check_err $? "no answer once the path is back"
> +	before=$(tx_packets veth_a)
> +	churn_send
> +	(( $(tx_packets veth_a) - before >= STATES ))
> +	check_err $? "the states do not send once the path is back"
> +
> +	churn_routes del "$encap" $((STATES + 1)) | ip -n "$local" -batch -
> +	check_err $? "the states are not deleted"
> +
> +	log_test "encap $encap: $STATES states replaced and deleted"
> +}
> +
> +churn_test()
> +{
> +	churn_encap_test ip
> +	churn_encap_test ip6
> +}
> +
> +## Main
> +
> +require_command ping
> +
> +trap cleanup EXIT
> +
> +setup
> +ret=$?
> +if (( ret == ksft_skip )); then
> +	exit "$ksft_skip"
> +elif (( ret )); then
> +	echo "FAIL: the setup of the test failed"
> +	exit "$ksft_fail"
> +fi
> +
> +trace_setup && TRACING=yes
> +
> +tests_run
> +
> +exit "$EXIT_STATUS"
>

[Severity: Medium]
Does this hide a failing flood from its callers?

Neither lib.sh nor this script sets pipefail. The exit status of
flood_ms() is therefore the status of sed, which is always 0. Whatever
happens to the ping -f run inside it, cache_encap_test() and
xnet_test() cannot see it. Neither of them checks how many replies
came back either.

In cache_encap_test(), only the single ping before the flood is
checked. Suppose a regression makes the cached dst send packets
nowhere once the cache is warm. The cached flood then loses its
replies, but cached stays at or below LOOKUPS_MAX. It can even be 0,
since no lookup happens at all. The marked flood bypasses the cache
and still does one lookup per packet, so marked >= PACKETS holds. The
test then reports OK for exactly the kind of bug it is meant to
catch.

xnet_test() has the same pattern with flood_ms "$over" > /dev/null.
A flood that fails is only noticed indirectly through the lookup
count, if at all.

If I read iputils correctly, ping with -c and without -w exits 0 as
long as at least one reply came back. Propagating PIPESTATUS[0] alone
would then only catch a total loss.

Would it make sense for flood_ms() to return the ping status and also
check that all PACKETS replies were received? For instance, it could
parse the received count from the ping summary. Both tests could then
call check_err on that result.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-vj_ip6_tun_dst_cache_v1-v1-0-46cc060776f6%40free.fr
