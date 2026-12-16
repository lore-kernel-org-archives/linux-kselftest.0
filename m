Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424532;
	b=oGzTrbb7V34RW7t7Hq8K7J29htGqr7WWfwyrNBVuLk07BRzdHYeT/po+bxx9pkz+L+AD
	 Vba4WZxhWNnu+/6VD379xagTygA/J2fiMvZTII5u+sUU0+FL3ncQdFdlMj1TXeTMfA8jB
	 cP+NVelATVpyWCxKzpQjrd9rTisl5dcfoa7m/d4lohMNlGTv7EjeS/JRyovYJOgE1+Ewv
	 dFMiuHIHwx52ogAFySs6cc6DhD8habzEUuLLfYot0gFjAVo0J+STX7JhbzQ8cbXyiM9RZ
	 bueBUhNnWYS0apraIfZWHRBfJsf9TSU0ydcaE53OcO5Bj+prynqFe5yvqH0wi3rJfvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424532;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cQQ3S6sIzW+XRdVUIDyRvGrzrglWWWpVeA+lo4t5TQU=;
	b=LH37Jz1B1wMUWhWS2kqupNnffJO4I2I0Sy5Mso5TLMoCditu562SsLupWDnZjEX6amt4
	 kkzfNgBx+BDAGCuvYy3HIa2HNpyNzNOBBf9l/0I+MVKfyVUYf49k5xmXdX39/hbp187I8
	 dPhTWuU09WuPXRP4inBn+QrWQ67nW2oO+1S/XFEenxFugtanoDeLX3SyFzrL5xQCtj6IG
	 fHHjraXwYRZ+kwzu7sccFMViUv8WXwW8LIbiasje/LB6ltoGL9dmK6v+SmBvUtbTFuyBO
	 JnjEzlPK/rjkt04V6n/O4jggWDMU8iKl2z3e0PwfH4hIlj6DIkLhQgTkpRGCFcHmfWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0aUl2t9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A21606A333;
	Wed, 16 Dec 2026 12:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0aUl2t9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91C041F00936;
	Wed, 16 Dec 2026 12:35:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424532;
	bh=cQQ3S6sIzW+XRdVUIDyRvGrzrglWWWpVeA+lo4t5TQU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=g0aUl2t91E3nI/akN1PUJmgciZVhaKx+PBWQ9zG8JrS6RSl7bg5MHDx6m+o7KhQid
	 Djq4u7vEzJrPUb7/YG0Kyc0rY2ww/M4YFCLn6m6cZMw9jN8nOSKngPCtV36TeS+TCb
	 q8mnQjdWthw4hrDNjzDC3K5xNIOgS9PKAzowmz7o+ygLWDg642AdficHh2JET5jfkN
	 eN4i3oosaxy3vnwmGbTkJj1ExB/70APaFep9mDotCbDZ4IKrKqsKNSPvnpkZs5YcrY
	 jNfI6Ta4yIyT11QM+O17uzjIIQQ3pDKRS8veEb6+7hjI0VefG4Nx79qR9skwpx3czs
	 /bMwTV9E56nsQ==
Subject: Re: [PATCH net 2/2] selftests: net: test tunnel metadata after the
 link netns of a device
From: netdev-bot+sashiko@kernel.org
To: vjardin@free.fr
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Wed, 16 Dec 2026 12:35:31 +0000
Message-ID: <179742453111.3136.2611788839263744854@kernel.org>
In-Reply-To: <20261213-vj_udp_tunnel6_md_cache_netns_v1-v1-2-99ce1c07e215@free.fr>
References: <20261213-vj_udp_tunnel6_md_cache_netns_v1-v1-2-99ce1c07e215@free.fr>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new regression test
  tools/testing/selftests/net/udp_tunnel_md_netns.sh reports `ok`…
- [Medium] selftests: net: unchecked setup() commands and missing
  ksft_skip checks
- [Low] In udp_tunnel_md_netns.sh, whether the bug triggers at all
  depends on fixed sleeps.

--

selftests: net: test tunnel metadata after the link netns of a device

This adds udp_tunnel_md_netns.sh. The script moves a bareudp device from
netns "under" to netns "over" and attaches a tc tunnel_key action with an
IPv6 remote in "over". It then deletes "under", creates and deletes more
netns until the struct net of "under" is freed, and deletes the action,
noting that only KASAN can report the bug.

> diff --git a/tools/testing/selftests/net/udp_tunnel_md_netns.sh b/tools/testing/selftests/net/udp_tunnel_md_netns.sh
> new file mode 100755
> index 0000000000000..f896df71afb93
> --- /dev/null
> +++ b/tools/testing/selftests/net/udp_tunnel_md_netns.sh
> @@ -0,0 +1,86 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Vincent Jardin <vjardin@free.fr>, Free Mobile
> +#
> +# A bareudp device that is made in the netns "under" and lives in the netns
> +# "over" sends from "under". In "over", a tc tunnel_key action gives its
> +# packets an IPv6 remote. "under" goes first, then the action: the tunnel
> +# metadata of the action must not have kept a route of "under".

[ ... ]

> +RET=0
> +
> +ip netns exec "$over" ping -q -c "$PACKETS" -i 0.2 -W 1 10.1.0.2 > /dev/null
> +(( $(tx_packets) >= PACKETS ))
> +check_err $? "the tunnel does not send"
> +
> +cleanup_ns "$under"
> +busywait "$BUSYWAIT_TIMEOUT" bash -c \
> +	"! ip -n $over link show dev bareudp0 > /dev/null 2>&1"
> +check_err $? "the device outlives its link netns"
> +
> +for ((i = 0; i < ROUNDS; i++)); do
> +	setup_ns tmp || break
> +	cleanup_ns "$tmp"
> +	sleep 2
> +done

[Severity: Low]
Does anything here confirm that the struct net of "under" has been freed
before the action is deleted?

In net/core/net_namespace.c, cleanup_net() does not free the struct net
itself. net_passive_dec() puts it on defer_free_list. The next
cleanup_net() run then frees it in net_complete_free(), after
rcu_barrier().

The busywait above only shows that cleanup_net() of "under" got as far as
bareudp_exit_rtnl_net(). cleanup_ns() in lib.sh only waits for the name to
disappear from "ip netns list".

So each round of this loop queues another cleanup_net() on netns_wq, and
the fixed sleep 2 is all that covers it.

The same applies to the sleep 2 after "tc filter del". It is the only wait
for the chained RCU callbacks that end in dst_destroy().

On a slow or loaded KASAN VM, could the bug be missed without any sign? Or
could the splat appear after the script exits, so that a harness scanning
dmesg blames the next test?

> +
> +tc -n "$over" filter del dev t0 egress
> +check_err $? "the action is not deleted"
> +sleep 2
> +
> +log_test "Tunnel metadata of a tc action after the link netns of its device"

[Severity: Medium]
Can this test fail on a kernel without the udp_tunnel6_dst_cache_usable()
fix in net/ipv6/ip6_udp_tunnel.c?

All three check_err() calls seem to pass on an unfixed kernel as well:

- the first udp_tunnel6_dst_lookup() succeeds, so tx_packets reaches
  PACKETS either way
- bareudp_exit_rtnl_net() of "under" calls __bareudp_dellink() either way,
  so bareudp0 goes away
- "tc filter del" returns 0 either way

The use-after-free happens later and asynchronously. The flower filter is
destroyed from an rcu_work, and then:

tunnel_key_release_params()
  dst_release()
    ... dst_destroy()
      metadata_dst_free()
        dst_cache_destroy()
          dst_release() of the cached IPv6 rt

A second call_rcu then runs dst_destroy() on that rt. It reads dst->ops,
which points into the freed "under" struct net. This all runs in RCU
softirq after the tc command has returned.

The script never reads dmesg. tools/testing/selftests/net/config does not
enable CONFIG_KASAN.

log_test() only checks RET, and only check_err() sets RET. With the
in-tree config, this reports success even when the fix is reverted. The
same happens on a KASAN kernel without panic_on_warn or kasan.fault=panic.

The header comment says the tunnel metadata of the action must not have
kept a route of "under". Nothing in the script checks that.

Could the script compare dmesg before and after the test for "BUG: KASAN"
or "use-after-free"? Alternatively, it could skip when KASAN is not
enabled. Either way, the result would then depend on whether the fix is
applied.

> +
> +exit "$EXIT_STATUS"

[ ... ]

> @@ -0,0 +1,86 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Vincent Jardin <vjardin@free.fr>, Free Mobile
> +#
> +# A bareudp device that is made in the netns "under" and lives in the netns
> +# "over" sends from "under". In "over", a tc tunnel_key action gives its
> +# packets an IPv6 remote. "under" goes first, then the action: the tunnel
> +# metadata of the action must not have kept a route of "under".
> +
> +# shellcheck disable=SC2154
> +source lib.sh
> +
> +PORT=6635
> +PACKETS=3
> +ROUNDS=3
> +
> +tx_packets()
> +{
> +	ip netns exec "$over" cat /sys/class/net/bareudp0/statistics/tx_packets
> +}
> +
> +setup()
> +{
> +	setup_ns under over || return
> +
> +	ip -n "$under" link add d0 type dummy
> +	ip -n "$under" link set d0 up
> +	ip -n "$under" addr add 2001:db8:1::1/64 dev d0 nodad
> +
> +	if ! ip -n "$under" link add bareudp0 type bareudp dstport "$PORT" \
> +			ethertype ip; then
> +		echo "SKIP: no bareudp device (kernel or iproute2)"
> +		return "$ksft_skip"
> +	fi
> +	ip -n "$under" link set bareudp0 netns "$over" || return
> +	ip -n "$over" link set bareudp0 up
> +
> +	ip -n "$over" link add t0 type dummy
> +	ip -n "$over" link set t0 up
> +	ip -n "$over" addr add 10.1.0.1/24 dev t0
> +	tc -n "$over" qdisc add dev t0 clsact
> +	tc -n "$over" filter add dev t0 egress protocol ip flower \
> +		action tunnel_key set src_ip 2001:db8:1::1 \
> +			dst_ip 2001:db8:1::2 id 1 \
> +		action mirred egress redirect dev bareudp0
> +}
> +
> +## Main
> +
> +require_command tc
> +
> +trap cleanup_all_ns EXIT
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
> +RET=0
> +
> +ip netns exec "$over" ping -q -c "$PACKETS" -i 0.2 -W 1 10.1.0.2 > /dev/null
> +(( $(tx_packets) >= PACKETS ))
> +check_err $? "the tunnel does not send"
> +
> +cleanup_ns "$under"
> +busywait "$BUSYWAIT_TIMEOUT" bash -c \
> +	"! ip -n $over link show dev bareudp0 > /dev/null 2>&1"
> +check_err $? "the device outlives its link netns"
> +
> +for ((i = 0; i < ROUNDS; i++)); do
> +	setup_ns tmp || break
> +	cleanup_ns "$tmp"
> +	sleep 2
> +done
> +
> +tc -n "$over" filter del dev t0 egress
> +check_err $? "the action is not deleted"
> +sleep 2
> +
> +log_test "Tunnel metadata of a tc action after the link netns of its device"
> +
> +exit "$EXIT_STATUS"
>

[Severity: Medium]
Can setup() return 0 when part of the setup has failed? And can it
return ksft_fail when a feature is simply missing?

The script does not use set -e. The only commands checked in setup()
are setup_ns, the bareudp link add and the move of bareudp0 to "over".
Everything else falls through, and setup() returns the status of its
last command, the tc filter add.

So a failure of any of these is hidden as long as the tc filter add
succeeds:

- the IPv6 address add on d0
- the link set up of bareudp0 or t0
- the 10.1.0.1/24 address add on t0

The IPv6 case is easy to hit with CONFIG_IPV6=n or ipv6.disable=1.
bareudp_create_sock() falls back to AF_INET when ipv6_mod_enabled() is
false, so bareudp0 still comes up. tunnel_key_init() builds the IPv6
metadata with __ipv6_tun_set_dst() regardless. setup() then returns 0,
and the test fails later with "the tunnel does not send", which points
away from the real cause.

In the other direction, these are all modules in the net selftests
config, just like CONFIG_BAREUDP:

- CONFIG_DUMMY
- CONFIG_NET_SCH_INGRESS
- CONFIG_NET_CLS_FLOWER
- CONFIG_NET_ACT_TUNNEL_KEY
- CONFIG_NET_ACT_MIRRED

If one of them is not available, the tc filter add fails with its own
exit code rather than ksft_skip. main then prints "FAIL: the setup of
the test failed" and exits with ksft_fail. Only a missing bareudp gets
a SKIP with a reason.

Similarly, require_command checks tc but not ping, which the test also
needs.

Would it make sense to add || return to each of these commands? A
missing IPv6, dummy or tc feature could then become a SKIP with a
reason, the way the bareudp link add already does.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-vj_udp_tunnel6_md_cache_netns_v1-v1-0-99ce1c07e215%40free.fr
