Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511039;
	b=QMKjmiivMuJzV/rABwkArKW+jITKiEZQCTigzPUAnw0+syiR4A2JU+dtNmctirRp7x03
	 DKZz7bAtIgJHlbc++xMmltwm+iwBB6mVC6EWWmu9iKo8QSCU4mPNS7NlnRQIYdxo3ijEY
	 5J2U3wxn9UTnvrJsgFkMxd6VxxJdS9oJcfh3R3PuJ6056bB7SfKkLLfWAzClSIr8q6QXr
	 KWPKMgzhc7cduevOAPDwXHHHHRAwx2jmRCRi/075rpNogXFVroMgGVYrx6hs3FvftBGEn
	 LVau0zE+vuQy78nl7Zx5pCkdUU9vQJMWcKR+QA4lejM5I5yjK25kV8VFzkrOv/9wyyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511039;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=T8xjIggv1WPh+UYAWSI3hEBik0vZMkvo2rITdDHek18=;
	b=lZUtzwSX5/ob4y4zOrtY6YRCUsKSOUGROmviz5CdUwj0KE2Aqh0VuuTv1ey1XCtwUYKa
	 RWXwoaeIqFXjfhl2p61Cwf8Ius27CN/wfEJXeDzPOfkSApSjDMxsn2TgN/y6X75BSENZZ
	 SRYQw+lBtgfFNFUXZe1Z4SYnocNiKFoMck9PXgCyOTlVC4kffXBUw0dYXMvGwoYNRYib0
	 fk8tFUQYxF2KOZi5kdkDw2/1pApJTNvQJ2e1UhRP2cUConYlXopR94Hl1L3ujI5jxb0vk
	 JZ6sm4JHmevRyyahbVu69faBug8QqY2uFdNQ7rjYZGjJgXdF4QNHElyK1C1FUNd0zSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGUxs3k8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CA4606A336;
	Thu, 17 Dec 2026 12:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGUxs3k8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 686DA1F01566;
	Thu, 17 Dec 2026 12:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511039;
	bh=T8xjIggv1WPh+UYAWSI3hEBik0vZMkvo2rITdDHek18=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VGUxs3k8wlcZI4ktD3y0OcATIClGPewWNh6FOszGm8ktAvB44TYLqtZEBa+nTC50T
	 Oes5D8q1SWE6RD+xnFdoikEJW+QOpBwD9IJwQQXhtT40nGzBQ2uLPp9yZyJ0zp1iLR
	 OHSCS7bJ1CGhcMFsDeUiw+H3H2AKrc+3+STRlvHfx6QWOoCD6zHdZ6lDuvxwNP6z7J
	 7nex7GsBi4TDCKDJ+ft2oaVXN7ObXdNT3VXjtKmjT7dz3LIv/CJgeeViVPzWnA7GZL
	 YlD2CHyh57samDWM3PSDC1HynqU2TpqcWznIR5vtmP6dSuLTgbdTih+yloyrIn639X
	 MYqMD0ModaQsw==
Subject:
 Re: [PATCH net-next v7 2/2] selftests: net: pmtu: Add IPv6 multipath tests
From: netdev-bot+sashiko@kernel.org
To: deliran@verdict.gg
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 12:37:18 +0000
Message-ID: <179751103801.3147.8199434941576765134@kernel.org>
In-Reply-To: <20261214093428.38906-3-deliran@verdict.gg>
References: <20261214093428.38906-3-deliran@verdict.gg>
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

- [Medium] The IPv6 multipath PMTU tests only catch a regression of the
  preceding fix if ping uses an ICMP datagram socket, and the test never…

--

selftests: net: pmtu: Add IPv6 multipath tests

This commit shares the IPv4 multipath PMTU selftests with IPv6 and adds
pmtu_ipv6_mp_exceptions and pmtu_ipv6_mp_asym_exceptions. The asymmetric
test uses IPv6 flow labels to send one ping through each router. It also
enables ICMP datagram ping sockets, so that rawv6_err() does not handle
the same Packet Too Big a second time.

> diff --git a/tools/testing/selftests/net/pmtu.sh b/tools/testing/selftests/net/pmtu.sh
> index a5d602a453c9b..fe55605b43622 100755
> --- a/tools/testing/selftests/net/pmtu.sh
> +++ b/tools/testing/selftests/net/pmtu.sh

[ ... ]

> @@ -1042,10 +1080,21 @@ setup_multipath() {
>  	fi
>  
>  	# Set up routers with routes to dummies

[ ... ]

> +	run_cmd ${ns_r1} ip route add ${host_a_addr} via ${nh_r1_a}
> +	run_cmd ${ns_r2} ip route add ${host_a_addr} via ${nh_r2_a}
> +	run_cmd ${ns_r1} ip route add ${host_b_addr} via ${nh_r1_b}
> +	run_cmd ${ns_r2} ip route add ${host_b_addr} via ${nh_r2_b}
> +
> +	# Allow ping sockets for both families so IPv6 handles each PTB once.
> +	${ns_a} sysctl -q -w net.ipv4.ping_group_range="0 2147483647"

[Severity: Medium]
Does this make sure the IPv6 tests really use an ICMP datagram socket?

The commit message says:

  Use ICMP datagram sockets for ping. With a raw socket, rawv6_err() can
  process the same Packet Too Big a second time. Its lookup can select the
  other path and make the test pass without the fix.

This sysctl write does not go through run_cmd and its exit status is
ignored. Nothing reads the value back either.

The socket type also depends on which binary the global selection finds:

which ping6 > /dev/null 2>&1 && ping6=$(which ping6) || ping6=$(which ping)

Running as root with CAP_NET_RAW, iputils ping quietly falls back to
SOCK_RAW if it cannot create a datagram socket. Separate legacy ping6
binaries and busybox ping use raw sockets too. iputils also sets
IPV6_RECVERR, so rawv6_err() gets past its early return and updates the
PMTU on the raw socket:

net/ipv6/raw.c:rawv6_err() {
    ...
	harderr = icmpv6_err_convert(type, code, &err);
	if (type == ICMPV6_PKT_TOOBIG) {
		ip6_sk_update_pmtu(skb, sk, info);
    ...
}

On a datagram socket, ping_err() in net/ipv4/ping.c only calls
pingv6_ops.icmpv6_err_convert() for IPv6 and never updates the PMTU.

In those environments, could pmtu_ipv6_mp_exceptions and
pmtu_ipv6_mp_asym_exceptions pass on a kernel without the preceding fix,
with no warning?

If so, this statement from the commit message would depend on the test
environment:

  Without the preceding fix, both IPv6 tests fail with legacy nexthops and
  with nexthop objects.

Would it be worth checking the sysctl result, or confirming that ping
uses a datagram socket, and skipping if it does not?

> +}
> +
> +setup_multipath4() {
> +	setup_multipath 4
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214093428.38906-1-deliran%40verdict.gg
