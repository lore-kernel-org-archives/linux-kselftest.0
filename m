Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431815;
	b=SsZWM3KhjsXTxfl6lBbwEHlbBniyiNUNQw7XC0EosW41EOHhfMxwPZSBfMXx+uoI50pf
	 zJIYwGOU1qgtzupagB3cT3sjlmPtisoIt8bLYBtmTXEUu1EkiXPrgXIyPd+hf+/KISHtC
	 IQ9RufcJhcd9IisRXsbbE+YiySA8tjLupulMsej3uqQFAf7uNlPQgSq7AAo2yzF2HhStE
	 W3xnPgyciMkI+6HPkgfanETmH5JoQyaSmEUM4rCrE73ahLf/nG0J7qYdzKR23H5eyVyR0
	 /b5OilOx4HYwDiH4w0BQmYEqUrqddTBaRakxGHqtLeIpVrOOU8eSGqYZGXOu/+WcDwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431815;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+Oz6KHR0PyV9xEDmgxecQ925IRKBwGHUo4jeGy8J9z8=;
	b=3rcyS8dQpoZ7oBqpCX3+Tws1dl2OZX4WjQEkEZKmcTrGkW7clo1z2Vi45pC9TLSJOGSx
	 pRbhDHufqBGQ+KLSUHulMi7r5Uo2ZcVpInKOx3GhMMsIDqo7wFoHE4T35/aaudHRw6Cx9
	 /gxh63znIqrIFO6AlbJv8ISrsbQ9xGefq3aXIHpiR5/ivYx1abcClLRRj0Mob9XM82dn5
	 FruL3k68M7cjn39iD7t7sQ99hbGpqMwxFGyd2yb9HB6kf38z0V0Af2lNq1wQNCIE6WqPn
	 c78ceT/yzznEjkjoHufYw7yrDTzBZg40N7t9VGZYUDfGw9QEt9DTrDAUS7Hfi6TYQvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmQJgt7W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC7F606A33B;
	Wed, 16 Dec 2026 14:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmQJgt7W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008E01F01566;
	Wed, 16 Dec 2026 14:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431815;
	bh=+Oz6KHR0PyV9xEDmgxecQ925IRKBwGHUo4jeGy8J9z8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YmQJgt7WX8naZvpXTQv3YpoX9DLMG4Dteb0Xn5IJ5KTSnrXo9CutwzEnF5mvbJBSc
	 Sp6dd/6OhNbIjNj0FitN4GqCmoCX+ghSth4Z6oABs3xfiUhHfnItYjw5rMNOCZUK92
	 1TyLC/26ul3wU6SrtLqzfq15jZZpjimgqfs+C35APg7fWAdDUGIBj6nsuIzxq3XWPG
	 KNwd8PoEW5rXvcn8VDw405J01/ErnQOIg6AMwlGzIrRfF9G5yR2Cipmc0MlUjnKTGY
	 gCJk2eMQOwVfI6G2MtANX5Lovnrj6AMvjEnVCj3YgrIu2IZJMA9aZnBw7+7JdPFj4l
	 b0i1vKAYMo0SA==
Subject: Re: [PATCH ipsec v4 2/2] selftests: net: add vxlan over xfrm tunnel
 MTU exceeded test
From: netdev-bot+sashiko@kernel.org
To: rmustafin@cloudlinux.com
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org,
 netdev@vger.kernel.org, ipsec@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 14:36:54 +0000
Message-ID: <179743181455.3136.16247710532776431380@kernel.org>
In-Reply-To: <20261215134256.1953484-2-rmustafin@cloudlinux.com>
References: <20261215134256.1953484-2-rmustafin@cloudlinux.com>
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

- [Medium] The new selftest test_mtu_ipv6_vxlan_s1
  (tools/testing/selftests/net/xfrm_state.sh) passes on any kernel that…
- [Low] selftests/net: use run_cmd_err() for expected failures in vxlan
  xfrm test

--

selftests: net: add vxlan over xfrm tunnel MTU exceeded test

This adds a test case, mtu_ipv6_vxlan_s1, to xfrm_state.sh. The test
forwards an oversized IPv6 packet into a vxlan device whose UDP traffic
goes through an ESP tunnel. It then checks that host a receives a Packet
Too Big from the gateway.

> diff --git a/tools/testing/selftests/net/xfrm_state.sh b/tools/testing/selftests/net/xfrm_state.sh
> index f6c54a6496d71..f6dda22f020af 100755
> --- a/tools/testing/selftests/net/xfrm_state.sh
> +++ b/tools/testing/selftests/net/xfrm_state.sh

[ ... ]

> @@ -548,6 +597,16 @@ test_mtu_ipv6_r3() {
>  	return "${rc}"
>  }
>  
> +test_mtu_ipv6_vxlan_s1() {
> +	setup ns_set_v6x namespaces network icmpv6_filter vxlan_xfrm || return "$ksft_skip"
> +	run_cmd "${ns_a[@]}" ping -W 5 -w 4 -c 1 fc00:7::2
> +	# shellcheck disable=SC1010 # -M do: do = dont-fragment, not shell keyword
> +	run_cmd "${ns_a[@]}" ping -M do -s 1400 -W 5 -w 4 -c 3 fc00:7::2 || true
> +	rc=0
> +	echo -e "$out" | grep -q -E "From fc00:2::2 icmp_seq=.* Packet too big: mtu=1360" || rc=1

[Severity: Low]
Should these two new call sites use run_cmd_err() instead of
run_cmd()?

In xfrm_state.sh, run_cmd() is defined as run_cmd_err "$@" || exit 1.
The existing tests use run_cmd_err() for commands that are expected to
fail. Both new call sites instead rely on run_cmd() handing back a
non-zero status.

In setup_vxlan_xfrm(), the vxlan probe goes through run_cmd() and then
checks $rc. On failure it prints "vxlan not supported" and returns 1,
so that test_mtu_ipv6_vxlan_s1() reports ksft_skip. If run_cmd() ever
takes its exit 1 path, the $rc check is never reached. A kernel
without CONFIG_VXLAN would then report a failure rather than a skip.

The same applies to the oversized ping in test_mtu_ipv6_vxlan_s1().
That ping is expected to fail. The trailing || true does not help,
because the exit 1 happens inside run_cmd() itself. It would end the
test subshell before the grep for "Packet too big" runs.

This only works today because run_cmd_err() appears to always return
0, so the || exit 1 in run_cmd() never fires. Once that helper is
fixed, both of these call sites break.

[Severity: Medium]

Does this grep see the Packet Too Big from the __xfrm6_output() branch
that the companion fix changes?

The commit message says the test will "check that the gateway sends a
Packet Too Big". The companion fix "xfrm: use the frame's own socket in
the too big checks" says the forwarded frame "then reaches
ip6_fragment(), which sends an ICMPv6 Packet Too Big". The PTB matched
here looks like a different one.

For icmp_seq 1, ip6_forward() accepts the 1448 byte inner frame because
vx0 has an mtu6 of 1500. Then vxlan_xmit_one() calls:

drivers/net/vxlan/vxlan_core.c:vxlan_xmit_one() {
    ...
	err = skb_tunnel_check_pmtu(skb, ndst,
			    vxlan_headroom((flags & VXLAN_F_GPE) | VXLAN_F_IPV6),
			    netif_is_any_bridge_port(dev));
    ...
}

The ESP bundle MTU is 1430, so this sets a 1360 PMTU exception on the
inner route to fc00:7::2. vx0 is not a bridge port, so reply is false
and no ICMP is sent from here.

Next, skb_scrub_packet() clears ignore_df. The outer 1518 byte UDP frame
(fc00:3::1 -> fc00:4::2) then reaches __xfrm6_output(). With the fix
applied, it goes to ip6_fragment():

net/ipv6/xfrm6_output.c:__xfrm6_output() {
    ...
	} else if (!skb->ignore_df && toobig && sk && skb_to_full_sk(skb)) {
		xfrm_local_error(skb, mtu);
		kfree_skb(skb);
		return -EMSGSIZE;
	}

	if (toobig)
		return ip6_fragment(net, sk, skb,
				    __xfrm6_output_finish);
    ...
}

ip6_fragment()->icmpv6_send() sends that PTB (mtu=1430) to the outer
source fc00:3::1. That address is s1 itself, so host a never sees it.

For icmp_seq 2 and later, __ip6_finish_output() rejects the inner frame
against the 1360 exception. That is what produces "From fc00:2::2 ...
Packet too big: mtu=1360". It would also explain why -c 3 is needed.

Wouldn't the test still pass if the fixed branch in __xfrm6_output()
silently dropped the frame? The same seems true of any other change
that avoids the NULL dereference in xfrm_local_error().

The other half of the fix, calling xfrm6_local_rxpmtu() only when sk is
the frame's own socket (an IPV6_DONTFRAG tunnel socket), does not seem
to be exercised either.

The test does reproduce the oops on an unfixed kernel. Could the commit
message say what the test actually verifies? Alternatively, could the
test check the PTB produced by the fixed path?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215134256.1953484-1-rmustafin%40cloudlinux.com
