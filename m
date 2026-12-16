Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431814;
	b=0Gr4nCNx+p4emoQrGxWjkgrBMAIylZkT/14XKc+0KKy6mBorc4UJ1Rl43XpgVrhyb0AP
	 mYoPO4Uth1txiYu5lSPHHsgftGnREOmGFP1X6ba2vYbg2vueDBvq8Onn5mHhOp/l66pF6
	 YGWuwUfkovzPfDCcWIkeAVP96gVa3Q2VoV2vzUxrL6LgFEP+3p38ZWOZ8qETJxnDQkBlL
	 C94zqgeIUpuGKZDkfuXVorLrFwPOoohW7srnM4obcFRRBE5zw9NSejLQr/c73t7pVZuzO
	 ctWvU/OeMT4JrYHap3IY+itCYo3LnMQ2R3NMB0X93VYJHFs0B4RsEFOdoL7JRV59mdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431814;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nsJZSjGbcq7hvkYKbd+OQs9zX0ltkq1DFpy/u9BwLv0=;
	b=vbEZoqjuSH0nTgcn4wJf/tKsKvC/vaDfyKSq2aiD5ePhcLwogQpouHGa8rY+foy2uSM7
	 BS0Liqtf1AyKuX6sjsOrd1rAj4V2dv9nnvwExb0x2tCh8wCz5RcvjeS3nGeP5hs1ROjCJ
	 RnZljQYDrr8xPQcri1XVKss7NBKJwLaE3nm73w9wu9gP1GnwIvpG1RjdvIxmoY2+IuJcG
	 72X6Nvj1+kzKwb/vc1YWicIY0rg4xtwDZSYmh3T3lZBEuyOPfyrXBsRz2ljRR15zF9hZy
	 4mTw1fzfPdmbhcCLVnyFjKgiM82VygQKvFEpBDlD07A+/UeoGMGH6DdMJB/g39oZJOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpH9VWkJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8216E606A334;
	Wed, 16 Dec 2026 14:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpH9VWkJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9B851F01566;
	Wed, 16 Dec 2026 14:36:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431814;
	bh=nsJZSjGbcq7hvkYKbd+OQs9zX0ltkq1DFpy/u9BwLv0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MpH9VWkJTCBE2/V2zmz9NRMkEMYXHIiruvC4ovkCwzYYYCOMAetDEJKC2x6GcfRuo
	 QvhdNgCNfI5dDgxtA66tg/eNgREgq2pC7hsZ8Nn3hZOAD8kJGTwmEk9bkqurF/680z
	 YpYCm8dmpLwKwO168tKZp6lmbND263WIcf2XcXIl+ZA5WqJvzzNhHj/+T6IsectHP+
	 9sPPNUuwH6hxAGJ1yqq0aDCpyvc/tiZ2+2EnHrDlatjJIgxyMV6rO9/uia5SfpxfkG
	 eDsZk4Srzy4iF3gp3ovGuGxR04JNaccHIajpCjrSl9RicO3tQG2VxsjqlO25BHoG7D
	 dpYOM0JBKc66Q==
Subject: Re: [PATCH ipsec v4 1/2] xfrm: use the frame's own socket in the too
 big checks
From: netdev-bot+sashiko@kernel.org
To: rmustafin@cloudlinux.com
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org,
 netdev@vger.kernel.org, ipsec@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 14:36:53 +0000
Message-ID: <179743181323.3136.10687788406212516070@kernel.org>
In-Reply-To: <20261215134256.1953484-1-rmustafin@cloudlinux.com>
References: <20261215134256.1953484-1-rmustafin@cloudlinux.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix leaves the same NULL dereference reachable in xfrm.
- [Medium] The patch says xfrm6_local_rxpmtu() should be called only when
  sk is the frame's own socket.
- [Medium] The commit says that before the patch 'a local sender could
  get the tunnel endpoint address'.
- [Low] The commit message understates what the change to the
  IPV6_DONTFRAG branch fixes.

--

xfrm: use the frame's own socket in the too big checks

This changes __xfrm6_output() so that xfrm_local_error() is only called
when the frame has its own socket. That avoids a NULL dereference of
skb->sk for frames forwarded through a UDP tunnel such as vxlan. It also
limits the IPV6_DONTFRAG / xfrm6_local_rxpmtu() path to the case where
the passed-in sk is the frame's own socket.

> Call xfrm6_local_rxpmtu() only when sk is the frame's own socket. Before,
> if the tunnel socket had IPV6_DONTFRAG set, a forwarded frame was silently
> dropped, and a local sender could get the tunnel endpoint address.

[Severity: Low]
Is this description complete? It looks like the old code could also go
through an invalid ipv6_pinfo here.

The old first branch tested xfrm6_local_dontfrag() on the tunnel socket.
xfrm6_local_rxpmtu() then uses the frame's own socket:

net/ipv6/xfrm6_output.c:xfrm6_local_rxpmtu() {
	struct sock *sk = skb_to_full_sk(skb);
	...
	ipv6_local_rxpmtu(sk, &fl6, mtu);
}

ipv6_local_rxpmtu() then uses inet6_sk(sk) without a family check:

net/ipv6/datagram.c:ipv6_local_rxpmtu() {
	struct ipv6_pinfo *np = inet6_sk(sk);
	...
	if (!np->rxopt.bits.rxpmtu)
	...
	skb = xchg(&np->rxpmtu, skb);
}

Take L2TP over a user-supplied UDPv6 socket that has IPV6_DONTFRAG set.
An IPv4 application sending through an l2tpeth device keeps skb->sk, and
l2tp_xmit_queue() calls inet6_csk_xmit() with the tunnel socket. That
reaches __xfrm6_output() with sk set to the tunnel socket.

If the owner is an AF_INET socket, pinet6 is NULL, so this is a NULL
dereference. If the owner is a PPPoL2TP socket, it has no inet_sock
layout, so the read and the xchg() land in an unrelated structure.

The new sk == skb_to_full_sk(skb) check closes this. Could the commit
message say so, so stable triage doesn't treat this half of the change
as only an address leak?

> diff --git a/net/ipv6/xfrm6_output.c b/net/ipv6/xfrm6_output.c
> index 44b221a09a0c8..0c13591555997 100644
> --- a/net/ipv6/xfrm6_output.c
> +++ b/net/ipv6/xfrm6_output.c
> @@ -88,14 +88,14 @@ static int __xfrm6_output(struct net *net, struct sock *sk, struct sk_buff *skb)
>  
>  	toobig = skb->len > mtu && !skb_is_gso(skb);
>  
> -	if (toobig && xfrm6_local_dontfrag(sk)) {
> +	if (toobig && sk == skb_to_full_sk(skb) && xfrm6_local_dontfrag(sk)) {
>  		xfrm6_local_rxpmtu(skb, mtu);
>  		kfree_skb(skb);
>  		return -EMSGSIZE;

[Severity: Medium]
The v4 notes say that keying DONTFRAG on skb_to_full_sk(skb) alone could
report the tunnel endpoint address to the sender. Doesn't
xfrm6_tunnel_check_size(), on the same output path, still use that rule?

net/xfrm/xfrm_output.c:xfrm6_tunnel_check_size() {
	struct sock *sk = skb_to_full_sk(skb);
	...
		if (xfrm6_local_dontfrag(sk))
			xfrm6_local_rxpmtu(skb, mtu);
		else if (sk)
			xfrm_local_error(skb, mtu);
	...
}

xfrm6_local_rxpmtu() always reports ipv6_hdr(skb)->daddr. Unlike
xfrm6_local_error(), it never looks at inner_ipv6_hdr().

Because GSO frames skip the toobig check in __xfrm6_output(), consider a
local AF_INET6 UDP sender that uses IPV6_DONTFRAG and UDP_SEGMENT,
sending through vxlan over an IPv6 ESP tunnel mode SA. vxlan keeps GSO,
and skb_scrub_packet() keeps skb->sk. The segments then go through:

xfrm_output()
  xfrm_output_gso()     (segments keep sk via __udp_gso_segment())
    ...
      xfrm6_prepare_output()
        ...
          xfrm6_extract_output()
            xfrm6_tunnel_check_size()
              xfrm6_local_rxpmtu()

If a segment is larger than the bundle's dst_mtu, the sender gets
IPV6_PATHMTU with the vxlan outer daddr (the tunnel endpoint) and the
outer xfrm MTU. Is this the same leak the patch says it closes?

>  	} else if (toobig && xfrm6_noneed_fragment(skb)) {
>  		skb->ignore_df = 1;
>  		goto skip_frag;
> -	} else if (!skb->ignore_df && toobig && sk) {
> +	} else if (!skb->ignore_df && toobig && sk && skb_to_full_sk(skb)) {
>  		xfrm_local_error(skb, mtu);
>  		kfree_skb(skb);
>  		return -EMSGSIZE;

[Severity: High]
Can the same oops still happen through IPTFS? The subject says this
fixes "the too big checks", but only __xfrm6_output() changes.

For IPTFS SAs, xfrm_bundle_create() sends output straight to the mode
callback and skips __xfrm6_output():

net/xfrm/xfrm_policy.c:xfrm_bundle_create() {
	...
	dst1->output = xfrm[i]->mode_cbs->output;
	...
}

iptfs_output_collect() passes the dst_output() sk into
iptfs_is_too_big(), and that function only checks the caller's sk:

net/xfrm/xfrm_iptfs.c:iptfs_is_too_big() {
	...
	if (sk)
		xfrm_local_error(skb, pmtu);
	...
}

xfrm_local_error() still dereferences skb->sk for IPv6 frames:

	else if (skb->protocol == htons(ETH_P_IPV6) &&
		 skb->sk->sk_family == AF_INET6)

A forwarded frame (skb->sk == NULL) sent through vxlan over an IPTFS SA
with dont-frag configured would follow this path:

vxlan_xmit_one()
  udp_tunnel6_xmit_skb(..., sock6->sk, ...)
    ip6tunnel_xmit()
      ip6_local_out()     (sets skb->protocol = ETH_P_IPV6)
        dst_output()
          iptfs_output_collect(net, vxlan_sk, skb)
            iptfs_is_too_big()
              xfrm_local_error()

If skb->len is larger than pmtu, this looks like the same NULL
dereference shown in the commit message. With an IPv4 vxlan underlay,
xfrm4_local_error() returns early because skb_to_full_sk() is NULL, so
the frame is dropped without any ICMP.

The v4 notes say this was raised in two earlier reviews. Would it be
simpler to add a NULL check for skb->sk in xfrm_local_error() itself, or
to add the same skb_to_full_sk(skb) check in iptfs_is_too_big()?

[Severity: Medium]
The commit message says that before the patch "a local sender could get
the tunnel endpoint address". When sk (the tunnel socket) differs from
the frame's owner, the frame now reaches this xfrm_local_error() branch
instead of the rxpmtu one. Can it leak the same address here?

xfrm6_local_error() picks the header based on skb->encapsulation:

net/ipv6/xfrm6_output.c:xfrm6_local_error() {
	...
	hdr = skb->encapsulation ? inner_ipv6_hdr(skb) : ipv6_hdr(skb);
	...
}

iptunnel_handle_offloads() clears skb->encapsulation for non-GSO frames
that are not CHECKSUM_PARTIAL. That covers corked or MSG_MORE UDP, raw
sockets, and devices without checksum offload:

net/ipv4/ip_tunnel_core.c:iptunnel_handle_offloads() {
	...
	if (skb->ip_summed != CHECKSUM_PARTIAL) {
		skb->ip_summed = CHECKSUM_NONE;
		...
		skb->encapsulation = 0;
	}
	...
}

vxlan's skb_scrub_packet() also clears ignore_df. For such a frame, the
condition above is true and ipv6_local_error() queues EMSGSIZE to the
AF_INET6 sender. The offender address is the outer tunnel destination,
and ee_info is the outer xfrm MTU.

The v4 notes list this case as unchanged, but the commit log reads as if
the leak is closed. Could the log say that this patch only closes the
rxpmtu side of it?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215134256.1953484-1-rmustafin%40cloudlinux.com
