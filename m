Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948903;
	b=D8KhLXL6sE8v8abZVYcMuvq2Om1QO1eaJv9SPcSBosGhLbqsSlRqwJfrp1AnhCAZrJyD
	 tH+Gd5P6sNEkYLTDVFeYIlO97ljo0ehF1CD5Km2pB1xgquMcjRXzm0+OpV0JYmbS5i9zk
	 MvWf6TT4f25++XtPGQ4coaBVH7RakywY11rOCGDtM9QzbjD6KQbj6UOAeVo+SSnOscH0O
	 tc1VPt4aT538hucFwnfI+8V0pqcnEppwZE5dclRFnoI5BkJUlmYTzf7QlKbKwdTknNWM2
	 9EXmmdOxFCfT94CQDXGrvntmA0zHmj8FD/koV3iI5g8H4iBXQ4sZtmMyyJpei+ZxABA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948903;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IQaiNUbn5y7mksaiyUB7HbWiI13WbBvSzOeZ/Y0PrXE=;
	b=AFzhORfnX0j/6pn5DWNrO+AOfxryH7utN72HPMbi8b9fB3ViPEl1tvK3nyrQrfWiI4t3
	 6dHhJh9X8zLT+IuTdjlj0C0M1/+tRBiXSdpuFR/BIa25EevXeO3KNE9QgAx97YPWa3cDl
	 Fe8f0/I8CbvwdYCD7lBlRfpImoaRH/uC/eOqAlhp+D0ldSNALvKgjo91APnSt+uafG5uU
	 ofM4GCkVBqInJEBDXUuWpooP9wDCnr0jppFVXb+k+596D/rhfyUscZepWetHWnjoXatKJ
	 SIgL8p2x8dcnDSS0uApgmwyK1mBqkeOV6Os2eHcTc9gQ+rXY4Htv4/HhYbOadic8WcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/+OHy3L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C18606A338;
	Fri, 11 Dec 2026 00:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/+OHy3L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 377741F0092B;
	Fri, 11 Dec 2026 00:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796948903;
	bh=IQaiNUbn5y7mksaiyUB7HbWiI13WbBvSzOeZ/Y0PrXE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q/+OHy3LhEuGthbLQA7xe5ut6Hi/D7CVJ/w1j6KwnJXacSSjPbx8S+7P7jQgYNecP
	 UgwRjZF3PaH6iKIqUL8Sd7LUvkhSZixcKx5ppy0TpNExL5yaZFzCujXoUaj+CU+EHz
	 VQ/y+g/7kqRZpH4WXR6MGmZ6hxO95IFb7e3DdD5sp5IldtU1hHp0zPENq9zHDeG5Q8
	 UuzKene4ek7inVC7HCnW9n34nMSJDsZrivudC22nQPl8jPCxCqszBqsw1chCmTVOu0
	 ntmJYA08D7DJUr7x5JEJJqtCR7OZ3HmzL2pyVoI5IsRIZxcYXv9nTBajZhB7SN5DKp
	 8qksqGoV49V9A==
Subject: Re: [PATCH net-next 2/2] selftests: net: test
 net.ipv4.fib_output_require_lookup
From: netdev-bot+sashiko@kernel.org
To: liamsmith827@grapheneos.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 dsahern@kernel.org, idosch@nvidia.com, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, liamsmith827@proton.me
Date: Fri, 11 Dec 2026 00:28:21 +0000
Message-ID: <179694890176.3148.7540862438087775291@kernel.org>
In-Reply-To: <20261209233331.76979-3-liamsmith827@grapheneos.org>
References: <20261209233331.76979-3-liamsmith827@grapheneos.org>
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

- [Low] ipv4_output_require_lookup_test() in
  tools/testing/selftests/net/fib_tests.sh leaves several behaviours of…
- [Low] In ipv4_output_require_lookup_test()
  (tools/testing/selftests/net/fib_tests.sh), the IGMP sub-test runs…

--

selftests: net: test net.ipv4.fib_output_require_lookup

This adds ipv4_output_require_lookup_test() to fib_tests.sh. The test
installs a prohibit rule on dummy0, then runs ip route get for link-local
multicast, limited broadcast and multicast flows with the sysctl off and
on. It also checks that kernel IGMP reports bypass the FIB, and that bound
multicast still falls back to on-link delivery on a route miss.

> diff --git a/tools/testing/selftests/net/fib_tests.sh b/tools/testing/selftests/net/fib_tests.sh
> index e211ea5a945ef..28c81474b845a 100755
> --- a/tools/testing/selftests/net/fib_tests.sh
> +++ b/tools/testing/selftests/net/fib_tests.sh

[ ... ]

> @@ -3272,6 +3273,69 @@ ipv6_saddr_vrf_test()
>  	cleanup
>  }
>  
> +ipv4_output_require_lookup_test()
> +{

[ ... ]

> +	if ! command -v jq >/dev/null; then
> +		echo "SKIP: Bound IGMP test requires jq"
> +	else
> +		set -e
> +		$IP link set dev dummy0 multicast on
> +		tc_set_flower_counter "$ns1" 4 dummy0 "ip_proto 2"
> +		$IP -4 addr add 239.1.2.4/32 dev dummy0 autojoin
> +		set +e

[Severity: Low]
What happens here if tc, sch_prio, cls_flower or autojoin support is
missing? jq is the only dependency checked before this block.

tc_set_flower_counter() in lib.sh runs four tc commands that are not
checked one by one: a prio qdisc, two pfifo qdiscs and a flower filter.
sch_prio and cls_flower are both =m in the selftest config, so they can be
missing on some systems.

The main case statement calls ipv4_output_require_lookup_test() as a plain
command, so errexit is active here. A failure in this block would exit the
whole fib_tests.sh script. That skips three things:

  the final "Bound multicast falls back on a route miss" case
  any later tests selected with -t
  the Tests passed/failed summary

The existing callers, ipv4_mpath_balance_test() and
ipv6_mpath_balance_test(), call tc_set_flower_counter() without set -e. A
tc failure there only gives a failed log_test.

Could this block do the same? Another option would be to extend the skip
check to cover tc and flower.

> +
> +		slowwait 5 until_counter_is "> 0" \
> +			tc_get_flower_counter "$ns1" dummy0 >/dev/null
> +		log_test $? 0 "Bound IGMP bypasses FIB (require_lookup=1)"
> +	fi
> +
> +	$IP -4 rule del pref 100
> +	run_cmd "$IP -4 route get 239.1.2.3 oif dummy0 | grep -Fq 'dev dummy0 '"
> +	log_test $? 0 "Bound multicast falls back on a route miss (require_lookup=1)"

[Severity: Low]
After the rule is deleted, this is the only check that runs with the
sysctl at 1 and nothing blocking the flow. Does it cover the new goto
lookup branches in ip_route_output_key_hash_rcu()?

239.1.2.3 is neither link-local multicast nor limited broadcast. It
reaches lookup: the same way it did before the sysctl existed.

No check confirms that 224.0.0.9 or 255.255.255.255 still resolve to dev
dummy0 through the -ESRCH fallback once the sysctl is on. This applies to
both the "from 198.51.100.1" and "oif dummy0" forms. The loop above only
shows that these flows can be blocked.

Some other behaviour described for fib_output_require_lookup in
ip-sysctl.rst also seems untested.

The documentation says "restrictions (prohibit, unreachable, blackhole)
are honored". The test only installs:

	$IP -4 rule add pref 100 oif dummy0 prohibit

and only greps for "RTNETLINK answers: Permission denied". The unreachable
(-ENETUNREACH) and blackhole (-EINVAL) cases are never exercised.

The IGMP exemption is documented to cover both kernel-generated IGMP and
userspace raw IGMP sockets. Only the kernel IGMP report triggered by
autojoin is checked. ip route get cannot cover the raw socket case,
because rtm_getroute_parse_ip_proto() returns -EOPNOTSUPP for IGMP. That
case would need a separate helper.

With the sysctl on, the fallback condition in
ip_route_output_key_hash_rcu() becomes:

	(!fl4->flowi4_l3mdev && err == -ESRCH)

so multicast bound to a VRF slave gets no fallback. fib_tests.sh already
has VRF tests such as ipv4_mpath_oif_vrf, and the selftest config sets
CONFIG_NET_VRF=y.

Would it be possible to add positive-path checks for the link-local and
broadcast flows, plus unreachable, blackhole and VRF cases?

> +
> +	cleanup
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209233331.76979-1-liamsmith827%40grapheneos.org
