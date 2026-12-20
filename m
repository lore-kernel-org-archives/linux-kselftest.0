Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790462;
	b=rEqmoqq9bmCLmwBBXXRKDvu5wvrcfjwztodTV8i9F/gnEF+K34KXYtrKp9MA2sdu2ORR
	 dyN/4BrCfaQ3LZTtZP0ZhgYnvfprr70+cmeoydsekTjZ1RDXfsF3seBrNO1MWLLgwEJZC
	 F7IevQy9wa7dn3jlx3MqKBR9fOGfhYwWyjGW74N7IYbxHzVumihqnsaMxXqz3ekXOB4KC
	 To7+4U7Eh8DuAu55MwZ2a94RW67Wr5iPDoPNiwdcT6ZrfhXMGqsVKF4MYWhzJcTc83iyv
	 5rFO8D57CjTG1UfAwcS4a1d0XHT4F9orMml4Wgi17hQYZ7s8d/E0kvxJjUD1qR3AvXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790462;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=koRFV/UYEniCYbIajnnIC3as1vJS8Cxa7eeU2TM9a7w=;
	b=a/DHa5mLq80BCsv5zXHMppDUJo3/xxr5koDrF04uuLqYVit8oPxQlnDOUngEy4wAGPyG
	 UWOLTmEv76acs6peJ3Io3uuFWRsBpnpFErWKmbnYDnJ9mOv8x1OfCaVnJVAu/7304UtDD
	 Jf12SdIUYgEBTT0zX+7vCHrbzclMNRCZMGPsFOETPQVYyuNVwWro1lKq3vnbymlVIQZGV
	 QGOgKczN9PlIPu6ygVJThRjRyt0rpbcbyIys7jOnoNI0+/dGYIB6tu9uhZH1WRtNYseHy
	 rCbtyl5XC/PAy6mOlMyrxO8goNgvO8i9iE+QJZ4coEkMFDmD+uZB+WuwyaGavx++98Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxEJ21a6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC08606A334;
	Sun, 20 Dec 2026 18:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxEJ21a6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 551191F000D9;
	Sun, 20 Dec 2026 18:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790462;
	bh=koRFV/UYEniCYbIajnnIC3as1vJS8Cxa7eeU2TM9a7w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JxEJ21a6cr9Vl8M++Q5DtrexTx/E3/jviarWWKk63100K4QQjJ6/NPCXNbr6Cujpu
	 ZCkHDto0e9WzMVtv7ZXWBlqhEsfSyjmndxy0f5XYDnD3nrLu8YGv7iUeuTnuxD127E
	 C3hufpog+tvyNXvi94INboA6auvAkSsibBBxmEEw5c40LfrjEOicRrBWsVurFg+WAK
	 A1KytaiMtDPe48aF0MOvIk1UP2XaHRy2YibXyWn+Sn46I7z1bbXORV5scmHf5p4nTh
	 nKt8rCt8kx3aFwp0YAAgBsRYt7Yd2He/Soq8YIrbhJNNKup9uydbYRXP9B4+j48eSW
	 QPTGfVhdCCM6w==
Subject: Re: [PATCH net 2/2] selftests: net: check IPv6 prefix route selection
 in fib_tests.sh
From: netdev-bot+sashiko@kernel.org
To: miaomingc@proton.me
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, dsahern@gmail.com, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Sun, 20 Dec 2026 18:14:20 +0000
Message-ID: <179779046085.3147.16562281594383690975@kernel.org>
In-Reply-To: <20261217-fix-ipv6-prefix-route-type-v1-2-069e2edcc502@proton.me>
References: <20261217-fix-ipv6-prefix-route-type-v1-2-069e2edcc502@proton.me>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new test can abort the whole fib_tests.sh run without
  saying why.

--

selftests: net: check IPv6 prefix route selection in fib_tests.sh

This adds an ipv6_prefix_route test to fib_tests.sh. It checks three
things: replacing a /128 address keeps its local and prefix routes,
noprefixroute removes only the unicast route, and deleting a peer whose
address matches a subnet-router anycast address keeps the anycast route.
The checks run on dummy0 and also, when a VRF can be created, on a dummy
device in that VRF.

> diff --git a/tools/testing/selftests/net/fib_tests.sh b/tools/testing/selftests/net/fib_tests.sh
> index e211ea5a945ef..a9ffb68d6fb95 100755
> --- a/tools/testing/selftests/net/fib_tests.sh
> +++ b/tools/testing/selftests/net/fib_tests.sh

[ ... ]

> @@ -1477,6 +1477,76 @@ ipv6_addr_metric_test()
>  	cleanup
>  }
>  
> +ipv6_prefix_route_check()
> +{
> +	local dev=$1
> +	local addr=2001:db8:101::1
> +	local peer=2001:db8:102::
> +	local routes="$IP -6 route show table all dev $dev"
> +	local out
> +
> +	set -e
> +	$IP -6 addr add $addr/128 dev $dev nodad
> +	$routes type local exact $addr/128 | grep -q .

[Severity: Medium]
Can this check run before the kernel has installed the local route?

For a nodad address, inet6_addr_add() adds only the unicast prefix route
itself. It skips ipv6_ifa_notify() and calls addrconf_dad_start(), which
only queues work on addrconf_wq:

    addrconf_dad_start()
        addrconf_mod_dad_work(ifp, 0);

The local route is added later by that work item, once it has taken
rtnl_net_lock:

addrconf_dad_work()
  addrconf_dad_begin()
    addrconf_dad_completed()
      ipv6_ifa_notify(RTM_NEWADDR, ifp)
        __ipv6_ifa_notify()
          ip6_ins_rt(net, ifp->rt);

Nothing makes the next ip -6 route show wait for that work. If the dump
runs first, grep -q . returns 1 while errexit is on.

ipv6_prefix_route_test() is called from the main test loop, not inside an
if, && or || that would suspend errexit. So the whole script would exit
with status 1 through trap cleanup EXIT. No log_test line would explain
the failure, and every test after ipv6_prefix_route in $TESTS would be
skipped.

The same applies to three other checks that run under set -e:

- the local route check for 2001:db8:101::2
- the anycast route check after adding 2001:db8:103::1 peer
  2001:db8:102::/128
- the peer route check after that same add

The anycast and peer routes are also added only from __ipv6_ifa_notify(),
through addrconf_join_anycast(ifp) and
addrconf_prefix_route(&ifp->peer_addr, 128, ...).

The existing peer route checks in ipv6_addr_metric_test() depend on the
same work item, but they report through log_test instead of errexit.

Could the test wait for these routes before asserting? slowwait or
busywait from lib.sh, or a short retry loop, would work. Reporting these
precondition failures through log_test, or skipping the case, instead of
relying on set -e would also stop a miss from aborting the rest of the
run.

> +	$routes type unicast exact $addr/128 | grep -q .
> +	$IP -6 addr replace $addr/128 dev $dev nodad
> +	set +e

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-fix-ipv6-prefix-route-type-v1-0-069e2edcc502%40proton.me
