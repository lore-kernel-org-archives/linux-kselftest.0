Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790461;
	b=I2ds8AgehkXbeABm7IC8lTe8zNKP0QKkMFFOObgGqzYF4oengEuzx/KFw3HABU15e+cV
	 lrbYslO/toI12RcwDNdM1L9zSffPmxsZ/rc+2+I5qL7prxJvqqkLu13bgtRMBC254A7J/
	 OvZVcCwPRYR3T/d2Iwo3gYc9h8h9g4qfT7fQif1xG/IOqpKXo0Qt4R91qn797Zp5CKKLa
	 X6l9Hxjtec182S3xNoBkB8VFf3B4ESLu7Vep29BO6B7CKdaI1gJYtFmVWBEMYzL4fqtRG
	 yUDObFHEVW0K2vHCGb1nYfj2kfyl0UNVJptf2srYGJ3qj2ihwUzXvpe2G4Ppnd6Wj2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790461;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LJpQE0XrIZ0wAYzK/VxJ8/KzWlcVM8RupgCFhbiT5R8=;
	b=GB1x/14oyD8uawAADdCPzHtkmnvdBCKJZcDLtEKfNIiawS+3my6y/zArxBupGI0ekXol
	 0nBtIGfGAyzTj+6TaUsH94oQaa2jm4pMtjno0+BReMHU8COZ9LME32Y2367akgQwqf2cU
	 MgrK6Q4qpGBClGt+RLQ4rYPY4BCa6QFVn5xzL2eVARkS4XK9JIVfyWOjTWK9UdRx41GM/
	 oDC6Jm93GNdZTSGCp60VQj0ZVpYOX7cSHWBok2ZRDC4hSaTbnNEZKMq9J460xgDc/D6/i
	 s0OhRQTluE4+IuMmr8E20eBV2V26oMdZYGWikFKhSY0BJgdWAYjp+8g38nV8IXHICVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrKDSTl8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4E3606A31A;
	Sun, 20 Dec 2026 18:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrKDSTl8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D4AE1F000D9;
	Sun, 20 Dec 2026 18:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790460;
	bh=LJpQE0XrIZ0wAYzK/VxJ8/KzWlcVM8RupgCFhbiT5R8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mrKDSTl8mma/RxZFG1CrXFAMKn2xUvvta00MYCELIFQJGQ03Spn8cza0Tp5k8JVL2
	 nUsddlNdEeQyqV1YetW0RJT4yiA7F7ublmhAPQs7r5t7gxWQ3mfa39dE2pyISpJOCE
	 gym5BinoRsiy9vFYcwCHwb3WBSZtC+AxKy0BBX0yfstuu62z0GCnxcT/SaYngboS9j
	 pZpC9X1390LQE53AtPzmsJ2jC5VwkQFwCaJ9HYeRAQJNzB2josNoIqjt5CrlmSyytv
	 ndTv5BPLEkHuuyzHtqbvWGu48btbjWvMtghZv0fTUaxZF+WHlxkzjomkF/bgJDkeU4
	 wRaj63un5K/zg==
Subject: Re: [PATCH net 1/2] ipv6: match only unicast routes in
 addrconf_get_prefix_route()
From: netdev-bot+sashiko@kernel.org
To: miaomingc@proton.me
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, dsahern@gmail.com, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Sun, 20 Dec 2026 18:14:19 +0000
Message-ID: <179779045959.3147.15724990583663476839@kernel.org>
In-Reply-To: <20261217-fix-ipv6-prefix-route-type-v1-1-069e2edcc502@proton.me>
References: <20261217-fix-ipv6-prefix-route-type-v1-1-069e2edcc502@proton.me>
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

- [Low] The concern says the commit message of "ipv6: match only unicast
  routes in addrconf_get_prefix_route()" cites a "new fib_tests.sh…

--

ipv6: match only unicast routes in addrconf_get_prefix_route()

This commit makes addrconf_get_prefix_route() skip fib6_info entries
whose fib6_type is not RTN_UNICAST. Before this change,
modify_prefix_route() could pick up the local route, or a subnet-router
anycast route, that shares a table and device with the prefix route,
and then delete it.

Link: https://github.com/rayfish/rayfish/pull/309

> With the fix, the lookup returns a local route. The new fib_tests.sh
> prefix route test and the address metric test passed with single and
> multiple tables, including the VRF cases in the new test.

[Severity: Low]
This isn't a bug, but the commit message mentions "the new fib_tests.sh
prefix route test" and its "VRF cases". This commit doesn't add that test.
It only touches net/ipv6/addrconf.c.

The test comes from the next patch in the series, "selftests: net: check
IPv6 prefix route selection in fib_tests.sh". That patch adds
ipv6_prefix_route_check() and ipv6_prefix_route_test() to
tools/testing/selftests/net/fib_tests.sh, including the VRF branch:

	if $IP link add red up type vrf table 101 2>/dev/null; then
		set -e
		$IP link add dummy1 up master red type dummy
		set +e
		ipv6_prefix_route_check dummy1

Looked at across the whole series, the description is accurate. Would it
be clearer to name the follow-up selftest patch here, so the reference
still makes sense if this fix is read or backported on its own?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-fix-ipv6-prefix-route-type-v1-0-069e2edcc502%40proton.me
