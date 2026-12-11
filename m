Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981448;
	b=skmXE46+R5GqF6DmQLKDOa4YmMBLZN28DVizPJJbMHGKVfhS0e4LYvhVaSSt11BiCj4X
	 ruHXkhAa5Srq4vghdQa7o+gMQhNsBw7g0BBjkn/TwoBLwCTrrKedN/GD+WNdglMUpo5K8
	 GWhjpgC+InSe6EDXaHECCPcyj8opc9Vcht44D3UJIi/YXnwaBdc8wWeKD9MfIzq8ZsMlY
	 714Rysu0BohKLBQyhvFvNwMIeXS0QqviDlliw47uYDOb7D7PX3yt5Gao2Wu5RmFGJ3RqJ
	 YJ+a+WesEdwryeyoA4qzSHiv6XZESFklnhnf9iPAv5VnlK6zFTAgME6XzLhYopuZ5Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981448;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rIwQdMWEszjTUbdFfdG9NTYEbNRZTKrOvmLMk4BWe7E=;
	b=k+VTdOBJN6V8YfEtHP9eZhl4c2X5aYOOL1CKTFdbnRQaP9x9G8WNmWKfSXx5hg/sp6n9
	 fUWBdHKoyiLgMwcgaWpyHMfhC0xleyikzoUjY65TGsqTAoATdl/PtRd07lbdp0zc7GEtS
	 ffFC2nl+3MEwwsm8oJkmqdfW+keZefWGeUDQpXwidhhGnYi6oBFjmELxHPcbGCWrv5Ole
	 3Gu7Atm/LWdwqbS9zPz89ijMo3cEq0p/q4/DB6Q7POJ77rJfJxrmlgC4YtGglxVNxR/r+
	 BsyVnxEeUi6Y+H5PXPeQvJtkDlG/RHnpPopLg31iSN1TFEDptMNwozlfhTXRdRCnIow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/DdGKsG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1C1606A325;
	Fri, 11 Dec 2026 09:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/DdGKsG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06B701F00A04;
	Fri, 11 Dec 2026 09:30:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981448;
	bh=rIwQdMWEszjTUbdFfdG9NTYEbNRZTKrOvmLMk4BWe7E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A/DdGKsGolXR25DpP0+L5MpJ6ULtBd4NlLfnNPqSoYg3C5cK7AIdbGXc00Eu97nlf
	 RxdSeRcebZC6DqBJvvYWFW88JlsqngsaLGcPcAt1d03bOcHSHD9LyqiHTpVdRGsgxh
	 //VeJP8LDN+XPhMspC+MDJXqkI5kxycXZ1g27a6P0k2Ypj2bn1AQ3M27D2KjcUOV/E
	 tOhdbvoT6zRd2efgVM9qtOislF5ObMKlNqpFx2hVdC7QNcziqRXeRmROavjbnkZnk0
	 0HWTxuKY6pSB2YQU7k+qr1ctkyOFPlFIWy/fFHi6Vw2QkWEc4i6yXPTgBWh/Dq+CaC
	 kmFhmjbjwr58A==
Subject:
 Re: [PATCH net-next v6 2/2] selftests: net: pmtu: Add IPv6 multipath tests
From: netdev-bot+sashiko@kernel.org
To: deliran@verdict.gg
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Fri, 11 Dec 2026 09:30:47 +0000
Message-ID: <179698144757.3148.14514848013828107684@kernel.org>
In-Reply-To: <20261208182940.78609-3-deliran@verdict.gg>
References: <20261208182940.78609-3-deliran@verdict.gg>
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

- [Low] The IPv6 multipath PMTU tests (pmtu_ipv6_mp_exceptions and
  pmtu_ipv6_mp_asym_exceptions) only detect a missing kernel fix if the…
- [Low] selftests: net: pmtu: duplicated family setup across
  setup_multipath*()

--

selftests: net: pmtu: Add IPv6 multipath tests

This commit extends the IPv4 multipath PMTU selftests to IPv6. For the
asymmetric case it uses IPv6 flow labels to steer one ping through each
router. It also relies on ICMP datagram sockets, so that rawv6_err()
does not process a Packet Too Big a second time.

> diff --git a/tools/testing/selftests/net/pmtu.sh b/tools/testing/selftests/net/pmtu.sh
> index a5d602a453c9b..8fcf426a93ffd 100755
> --- a/tools/testing/selftests/net/pmtu.sh
> +++ b/tools/testing/selftests/net/pmtu.sh

[ ... ]

> @@ -1003,49 +1014,119 @@ setup_ovs_bridge() {

[ ... ]

>  	# Set up routers with routes to dummies
> -	run_cmd ${ns_r1} ip route add ${host4_a_addr} via ${prefix4}.${a_r1}.1
> -	run_cmd ${ns_r2} ip route add ${host4_a_addr} via ${prefix4}.${a_r2}.1
> -	run_cmd ${ns_r1} ip route add ${host4_b_addr} via ${prefix4}.${b_r1}.1
> -	run_cmd ${ns_r2} ip route add ${host4_b_addr} via ${prefix4}.${b_r2}.1
> +	run_cmd ${ns_r1} ip route add ${host_a_addr} via ${nh_r1_a}
> +	run_cmd ${ns_r2} ip route add ${host_a_addr} via ${nh_r2_a}
> +	run_cmd ${ns_r1} ip route add ${host_b_addr} via ${nh_r1_b}
> +	run_cmd ${ns_r2} ip route add ${host_b_addr} via ${nh_r2_b}
> +
> +	# Allow ping sockets for both families so IPv6 handles each PTB once.
> +	${ns_a} sysctl -q -w net.ipv4.ping_group_range="0 2147483647"

[Severity: Low]
Can pmtu_ipv6_mp_exceptions and pmtu_ipv6_mp_asym_exceptions pass on a
kernel without the preceding fix, if ping ends up using a raw socket?

This sysctl allows ping sockets, but nothing makes ping use them. It also
runs outside run_cmd, and its result is never checked.

The IPv6 tests use ${ping6}, which is chosen near the top of pmtu.sh:

  which ping6 > /dev/null 2>&1 && ping6=$(which ping6) || ping6=$(which ping)

A separate ping6 binary is preferred whenever one exists. A legacy
raw-only ping6 would still open a SOCK_RAW ICMPv6 socket.

With a raw socket, each Packet Too Big gets a second update besides the
interface-bound one in icmpv6_err():

  raw6_icmp_error()
    rawv6_err()
      ip6_sk_update_pmtu()
        ip6_update_pmtu(skb, sock_net(sk), mtu, oif, ...)

Here oif is sk->sk_bound_dev_if. That is 0, because -I binds an address
and not a device.

The flowi6 is built from the inner header and flowi6_proto is not set.
The multipath hash can therefore pick the other sibling and create the
exception there. As the commit message itself says, that can make the
test pass without the fix.

Would it make sense to verify that a datagram socket is actually in use?
That could be done through /proc/net/icmp6, ss -w, or a small probe. The
test could then skip or warn when one is not used, rather than relying on
how the installed ping chooses its socket type.

Modern iputils tries SOCK_DGRAM first, so the default setup seems to
behave as intended. With the fix applied, I don't see a false-failure
path.

>  }
>  
> +setup_multipath4() {
> +	setup_multipath 4
> +}
> +
> +setup_multipath6() {
> +	setup_multipath 6
>  }

[ ... ]

> @@ -1003,49 +1014,119 @@ setup_ovs_bridge() {
>  }
>  
>  setup_multipath_new() {
> -	# Set up host A with multipath routes to host B host4_b_addr
> -	run_cmd ${ns_a} ip addr add ${host4_a_addr} dev lo
> -	run_cmd ${ns_a} ip nexthop add id 401 via ${prefix4}.${a_r1}.2 dev veth_A-R1
> -	run_cmd ${ns_a} ip nexthop add id 402 via ${prefix4}.${a_r2}.2 dev veth_A-R2
> -	run_cmd ${ns_a} ip nexthop add id 403 group 401/402
> -	run_cmd ${ns_a} ip route add ${host4_b_addr} src ${host4_a_addr} nhid 403
> +	family=${1}
>  
> -	# Set up host B with multipath routes to host A host4_a_addr
> -	run_cmd ${ns_b} ip addr add ${host4_b_addr} dev lo
> -	run_cmd ${ns_b} ip nexthop add id 401 via ${prefix4}.${b_r1}.2 dev veth_B-R1
> -	run_cmd ${ns_b} ip nexthop add id 402 via ${prefix4}.${b_r2}.2 dev veth_B-R2
> -	run_cmd ${ns_b} ip nexthop add id 403 group 401/402
> -	run_cmd ${ns_b} ip route add ${host4_a_addr} src ${host4_b_addr} nhid 403
> +	if [ ${family} -eq 4 ]; then
> +		host_a_addr=${host4_a_addr}
> +		host_b_addr=${host4_b_addr}
> +		nodad=""
> +		nh_a_r1=${prefix4}.${a_r1}.2
> +		nh_a_r2=${prefix4}.${a_r2}.2
> +		nh_b_r1=${prefix4}.${b_r1}.2
> +		nh_b_r2=${prefix4}.${b_r2}.2
> +	else
> +		host_a_addr=${host6_a_addr}
> +		host_b_addr=${host6_b_addr}
> +		nodad="nodad"
> +		nh_a_r1=${prefix6}:${a_r1}::2
> +		nh_a_r2=${prefix6}:${a_r2}::2
> +		nh_b_r1=${prefix6}:${b_r1}::2
> +		nh_b_r2=${prefix6}:${b_r2}::2
> +	fi
> +
> +	# Set up host A with multipath routes to host B host_b_addr
> +	run_cmd ${ns_a} ip addr add ${host_a_addr} dev lo ${nodad}
> +	run_cmd ${ns_a} ip nexthop add id ${family}01 via ${nh_a_r1} dev veth_A-R1
> +	run_cmd ${ns_a} ip nexthop add id ${family}02 via ${nh_a_r2} dev veth_A-R2
> +	run_cmd ${ns_a} ip nexthop add id ${family}03 group ${family}01/${family}02
> +	run_cmd ${ns_a} ip route add ${host_b_addr} src ${host_a_addr} nhid ${family}03
> +
> +	# Set up host B with multipath routes to host A host_a_addr
> +	run_cmd ${ns_b} ip addr add ${host_b_addr} dev lo ${nodad}
> +	run_cmd ${ns_b} ip nexthop add id ${family}01 via ${nh_b_r1} dev veth_B-R1
> +	run_cmd ${ns_b} ip nexthop add id ${family}02 via ${nh_b_r2} dev veth_B-R2
> +	run_cmd ${ns_b} ip nexthop add id ${family}03 group ${family}01/${family}02
> +	run_cmd ${ns_b} ip route add ${host_a_addr} src ${host_b_addr} nhid ${family}03
>  }
>  
>  setup_multipath_old() {
> -	# Set up host A with multipath routes to host B host4_b_addr
> -	run_cmd ${ns_a} ip addr add ${host4_a_addr} dev lo
> -	run_cmd ${ns_a} ip route add ${host4_b_addr} \
> -			src ${host4_a_addr} \
> -			nexthop via ${prefix4}.${a_r1}.2 weight 1 \
> -			nexthop via ${prefix4}.${a_r2}.2 weight 1
> +	family=${1}
> +
> +	if [ ${family} -eq 4 ]; then
> +		host_a_addr=${host4_a_addr}
> +		host_b_addr=${host4_b_addr}
> +		nodad=""
> +		nh_a_r1=${prefix4}.${a_r1}.2
> +		nh_a_r2=${prefix4}.${a_r2}.2
> +		nh_b_r1=${prefix4}.${b_r1}.2
> +		nh_b_r2=${prefix4}.${b_r2}.2
> +	else
> +		host_a_addr=${host6_a_addr}
> +		host_b_addr=${host6_b_addr}
> +		nodad="nodad"
> +		nh_a_r1=${prefix6}:${a_r1}::2
> +		nh_a_r2=${prefix6}:${a_r2}::2
> +		nh_b_r1=${prefix6}:${b_r1}::2
> +		nh_b_r2=${prefix6}:${b_r2}::2
> +	fi
> +
> +	# Set up host A with multipath routes to host B host_b_addr
> +	run_cmd ${ns_a} ip addr add ${host_a_addr} dev lo ${nodad}
> +	run_cmd ${ns_a} ip route add ${host_b_addr} \
> +			src ${host_a_addr} \
> +			nexthop via ${nh_a_r1} weight 1 \
> +			nexthop via ${nh_a_r2} weight 1
>  
> -	# Set up host B with multipath routes to host A host4_a_addr
> -	run_cmd ${ns_b} ip addr add ${host4_b_addr} dev lo
> -	run_cmd ${ns_b} ip route add ${host4_a_addr} \
> -			src ${host4_b_addr} \
> -			nexthop via ${prefix4}.${b_r1}.2 weight 1 \
> -			nexthop via ${prefix4}.${b_r2}.2 weight 1
> +	# Set up host B with multipath routes to host A host_a_addr
> +	run_cmd ${ns_b} ip addr add ${host_b_addr} dev lo ${nodad}
> +	run_cmd ${ns_b} ip route add ${host_a_addr} \
> +			src ${host_b_addr} \
> +			nexthop via ${nh_b_r1} weight 1 \
> +			nexthop via ${nh_b_r2} weight 1
>  }
>  
> +
>  setup_multipath() {
> +	family="$1"
> +
> +	if [ ${family} -eq 4 ]; then
> +		host_a_addr=${host4_a_addr}
> +		host_b_addr=${host4_b_addr}
> +		nh_r1_a=${prefix4}.${a_r1}.1
> +		nh_r1_b=${prefix4}.${b_r1}.1
> +		nh_r2_a=${prefix4}.${a_r2}.1
> +		nh_r2_b=${prefix4}.${b_r2}.1
> +	else
> +		host_a_addr=${host6_a_addr}
> +		host_b_addr=${host6_b_addr}
> +		nh_r1_a=${prefix6}:${a_r1}::1
> +		nh_r1_b=${prefix6}:${b_r1}::1
> +		nh_r2_a=${prefix6}:${a_r2}::1
> +		nh_r2_b=${prefix6}:${b_r2}::1
> +	fi
> +
>  	if [ "$USE_NH" = "yes" ]; then
> -		setup_multipath_new
> +		setup_multipath_new ${family}
>  	else
> -		setup_multipath_old
> +		setup_multipath_old ${family}
>  	fi
>  
>  	# Set up routers with routes to dummies
> -	run_cmd ${ns_r1} ip route add ${host4_a_addr} via ${prefix4}.${a_r1}.1
> -	run_cmd ${ns_r2} ip route add ${host4_a_addr} via ${prefix4}.${a_r2}.1
> -	run_cmd ${ns_r1} ip route add ${host4_b_addr} via ${prefix4}.${b_r1}.1
> -	run_cmd ${ns_r2} ip route add ${host4_b_addr} via ${prefix4}.${b_r2}.1
> +	run_cmd ${ns_r1} ip route add ${host_a_addr} via ${nh_r1_a}
> +	run_cmd ${ns_r2} ip route add ${host_a_addr} via ${nh_r2_a}
> +	run_cmd ${ns_r1} ip route add ${host_b_addr} via ${nh_r1_b}
> +	run_cmd ${ns_r2} ip route add ${host_b_addr} via ${nh_r2_b}
> +
> +	# Allow ping sockets for both families so IPv6 handles each PTB once.
> +	${ns_a} sysctl -q -w net.ipv4.ping_group_range="0 2147483647"
> +}
> +
> +setup_multipath4() {
> +	setup_multipath 4
> +}
> +
> +setup_multipath6() {
> +	setup_multipath 6
>  }
>  
>  setup() {

[Severity: Low]
This is not a functional problem, but the same family conditional now
appears three times in this patch.

setup_multipath_new() and setup_multipath_old() each carry an identical
block that sets host_a_addr, host_b_addr, nodad, nh_a_r1, nh_a_r2,
nh_b_r1 and nh_b_r2. Both then add host_a_addr and host_b_addr to lo
in ns_a and ns_b in exactly the same way.

setup_multipath() is the only caller of either helper. It already
branches on family here to set host_a_addr and host_b_addr a third
time, along with the nh_r1_a, nh_r1_b, nh_r2_a and nh_r2_b router
nexthops.

Could all of the per-family variables be computed once in this block?
The two loopback ip addr add commands could move here as well, before
the USE_NH dispatch. setup_multipath_new() and setup_multipath_old()
would then only install the multipath routes. They would still use
family for the nexthop ids in the new variant.

As it stands, any later change to the multipath addressing has to be
made in two or three places and kept in sync by hand.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208182940.78609-1-deliran%40verdict.gg
