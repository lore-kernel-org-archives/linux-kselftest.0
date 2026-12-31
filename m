Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705611;
	b=wdxA9AtIa90ezts5Q4m33fIWnGoX/uzHQPhuI2L55wd+5mGTDWDCrBv1+V5O1WWIGjOo
	 U/JGAA0HON9GmCFrvDz6Bt4ccD8IXwgVz64BoLMGj0e7MGb/aLoIPbW2A9Cy+pqSYChm6
	 sez5aeIHXpXX+2oxjzp936vaAlv/znNJY4jgZpCD6F8198HIaD93PhWXXgUb/qZTBTm6t
	 74rVJCitUnOiJrNHica/4dPOUDCR0wZYd690rLP750TRJX4uGTcB26FmK96Wf2b8SNUfw
	 Td/lylBRng3rZzLoH7VLrsZU1vv5PDFuNtFsXzblYp2G8AB8n4F6CZ4nIIoSJMEmNKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705611;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=F5kIEjhwiuCo7XUEGiJwHH/fi6fBkxSR09MRglNSJWg=;
	b=SVeMNOs9jsWVaeyWaZYo4ht3l88BT4EsHVe5DwqZmjK9Qm3RbRaaesy1qzs4UMjItGeP
	 5jyODOfRBRUus+7SeGLkOMlsWQyCJhYmiVpf3P4+Q4g/EhQo3HOrhMSqyUMOc059YlKow
	 FtHW8umPQBonkJTdSZiYhYNZCLRGciRNVhI+Bj6uOrnU1xd6HR4QvMI+CtVcGTYwyHdSL
	 CZCNt8yJEnhBs5vN3f88vK3IYKKcb+xuVSRLsdnunv8pWjWZ2pzuBrcpc7j1h/uvPaRmh
	 2FhJBgR1IrG2I30n2TeC89g2EysTAIvflBIl6MI8gt8/l0lVeaBGoG1e7TLU26O95Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFpQTBKz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD77606A691;
	Thu, 31 Dec 2026 08:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFpQTBKz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 800F21F000E7;
	Thu, 31 Dec 2026 08:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705611;
	bh=F5kIEjhwiuCo7XUEGiJwHH/fi6fBkxSR09MRglNSJWg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dFpQTBKzusSTmFWZLmR8fLuvvslCpoP5LhrWHqv5K1z7m4lR9hP5Vrxijdtv0FPyv
	 JsXOgyG9bUDmJxtGrU7lixvtnJoqaB5WkGSaION4CUevpvglAdBxUt5yOMXFzfdm88
	 Gv2DJb2NI97D/ADIf+g/py64tiKmWv+JeRH92Q1hCHUZDHOTk2xaV26dBrxTIRc3tN
	 Gc6XHZMljpKgarE15TeHAAquqNF2ipySQAlQknh/mrv0uOtnFlE1kcgCYKTi9KJJfY
	 qGjvUFe8iW5Fgt2mLjSqpbkl9IWgLVjbIZpv65KT4VrzJO1BffqqMHXiy5bH5AQx3W
	 6/enEJXP78oDg==
Subject: Re: [PATCH ipsec-next v4 2/3] xfrm: do not take a decapsulated packet
 for an encapsulated one
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, shuah@kernel.org, cratiu@nvidia.com,
 z2ad0nam@gmail.com, antony@phenome.org, lucien.xin@gmail.com,
 netdev@vger.kernel.org, ipsec@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 31 Dec 2026 08:26:50 +0000
Message-ID: <179870561007.2435140.5523586749923281007@kernel.org>
In-Reply-To: <fd6a8d88ffa3fd810e4d8df31b6edb3ea8930e54.1798466595.git.julius@bairaktaris.de>
References: <fd6a8d88ffa3fd810e4d8df31b6edb3ea8930e54.1798466595.git.julius@bairaktaris.de>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 (2) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The fix in xfrm_output() (net/xfrm/xfrm_output.c:816) only
  clears inner_protocol when skb->encapsulation is 0.
- [Low] The comment added in xfrm_output() (net/xfrm/xfrm_output.c:815,
  "A removed tunnel leaves inner_protocol set.") and the changelog treat…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  iptunnel_pull_offloads() (include/net/ip_tunnels.h:672) clears…
- [Medium] This problem wasn't introduced by this patch, but for packets
  that are still encapsulated (skb->encapsulation == 1, inner_protocol…

--

xfrm: do not take a decapsulated packet for an encapsulated one

This commit makes xfrm_output() clear skb->inner_protocol when
skb->encapsulation is not set. The aim is that a decapsulated GSO packet
forwarded into a tunnel mode SA with ESP offload is no longer segmented
before ESP.

> diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
> index 3a0e8ab44b388..2a5c3a853c8a8 100644
> --- a/net/xfrm/xfrm_output.c
> +++ b/net/xfrm/xfrm_output.c
> @@ -812,6 +812,9 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
>  		sp->xvec[sp->len++] = x;
>  		xfrm_state_hold(x);
>  
> +		/* A removed tunnel leaves inner_protocol set. */

[Severity: Low]
Is this comment complete? Packets whose tunnel header is still present can
also reach xfrm_output() with encapsulation == 0 and inner_protocol set.

For a non-GSO skb without CHECKSUM_PARTIAL, iptunnel_handle_offloads() in
net/ipv4/ip_tunnel_core.c does:

	if (skb->ip_summed != CHECKSUM_PARTIAL) {
		skb->ip_summed = CHECKSUM_NONE;
		...
		skb->encapsulation = 0;
	}

vxlan_build_skb() in drivers/net/vxlan/vxlan_core.c then still sets
inner_protocol through udp_tunnel_set_inner_protocol(). It also clears
encapsulation itself in its non-GSO remote checksum offload branch.

For these live VXLAN-over-ESP packets, inner_protocol is now zeroed in every
SA mode. That changes the result of checks such as this one in
xfrm4_tunnel_encap_add():

	if (!skb->inner_protocol) {
		skb_set_inner_network_header(skb, skb_network_offset(skb));
		skb_set_inner_transport_header(skb, skb_transport_offset(skb));
	}

The inner offsets now describe the VXLAN packet's own IP/UDP headers instead
of the headers inside VXLAN. Drivers such as mlx5 program these offsets into
hardware in mlx5e_ipsec_set_swp().

No harm was found from this, and for mlx5 the new offsets look like an
improvement. The changelog only describes forwarded, decapsulated GSO packets
in tunnel mode, though.

Could the comment and the changelog also mention the still-encapsulated
non-GSO case?

> +		if (!skb->encapsulation)

[Severity: High]
Can a decapsulated packet still get here with skb->encapsulation set? The
changelog says "A tunnel that decapsulates a packet clears
skb->encapsulation", but the netfilter flowtable IPIP/IP6IP6 fast path does
not appear to do that.

nf_flow_ip_tunnel_pop() in net/netfilter/nf_flow_table_ip.c only does:

	skb_pull(skb, ctx->tun.hdr_size);
	skb_reset_network_header(skb);

	if (ctx->tun.inner_proto == IPPROTO_IPIP)
		skb->protocol = htons(ETH_P_IP);
	else
		skb->protocol = htons(ETH_P_IPV6);

For a packet built by GRO, ipip_gro_complete() or ip6ip6_gro_complete() has
set encapsulation, and inner_protocol is set as well. Both survive the pop,
as do the SKB_GSO_IPXIP4/6 bits.

If the egress of the flow is an xfrm dst, the skb then goes through:

nf_flow_queue_xmit4() or nf_flow_queue_xmit6()
  nf_flow_xmit_xfrm()
    dst_output()
      xfrm_output()

It arrives with encapsulation == 1 and inner_protocol != 0, so the new check
does not fire. With a tunnel mode SA accepted by xfrm_dev_offload_ok(), this
condition still selects segmentation before ESP:

	if (skb->inner_protocol && x->props.mode == XFRM_MODE_TUNNEL)
		return xfrm_output_gso(net, sk, skb);

Should nf_flow_ip_tunnel_pop() reset the tunnel offload state the way
iptunnel_pull_offloads() does? Otherwise, could the changelog limit its claim
to tunnels that decapsulate through iptunnel_pull_offloads()?

> +			skb->inner_protocol = 0;

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but would
it make sense to clear inner_protocol in iptunnel_pull_offloads()
(include/net/ip_tunnels.h) instead? That helper clears skb->encapsulation and
leaves inner_protocol stale, and xfrm_output() is not the only place that
trusts the value.

skb_mpls_push() in net/core/skbuff.c rejects packets with encapsulation set,
but then does:

	if (!skb->inner_protocol) {
		skb_set_inner_network_header(skb, skb_network_offset(skb));
		skb_set_inner_protocol(skb, skb->protocol);
	}

Take a GSO packet that was VXLAN-encapsulated on the same host, crossed a
veth and was decapsulated. It still has inner_protocol == ETH_P_TEB. If
act_mpls or Open vSwitch then pushes a label, the stale value is kept.

When the egress device needs software MPLS segmentation, mpls_gso_segment()
in net/mpls/mpls_gso.c does:

	skb->protocol = skb->inner_protocol;

skb_network_protocol() would then read an Ethernet header where the inner IP
header is. Does that leave skb_mac_gso_segment() without a matching handler,
so that the packet is dropped? This was traced in the code and not
reproduced.

skb_mpls_pop() already clears inner_protocol for a similar reason. Doing the
same in iptunnel_pull_offloads() would cover the MPLS case, and also the
xfrm_output() case for tunnels that use that helper.

>  		xfrm_get_inner_ipproto(skb, x);

[Severity: Medium]
This isn't a bug introduced by this patch, but can the inner L4 type and the
inner header offsets describe different headers for packets that are still
encapsulated?

Consider a locally generated CHECKSUM_PARTIAL TCP packet sent over VXLAN into
a tunnel mode SA with crypto offload on mlx5. Here encapsulation is 1 and
inner_protocol is kept.

xfrm_get_inner_ipproto() in net/xfrm/xfrm_output.c records the protocol of
the VXLAN outer IP header, which is IPPROTO_UDP:

	xo->inner_ipproto = ip_hdr(skb)->protocol;

xfrm4_tunnel_encap_add() and xfrm6_tunnel_encap_add() skip updating the inner
offsets because inner_protocol is set. The offsets keep pointing at the
innermost IP and TCP headers.

mlx5e_ipsec_set_swp() in
drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c then combines
the two:

	case IPPROTO_UDP:
		eseg->swp_flags |= MLX5_ETH_WQE_SWP_INNER_L4_UDP;
		fallthrough;
	case IPPROTO_TCP:
		/* IP | ESP | IP | [TCP | UDP] */
		eseg->swp_inner_l4_offset = skb_inner_transport_offset(skb) / 2;

mlx5e_ipsec_txwqe_build_eseg_csum() also requests MLX5_ETH_WQE_L4_INNER_CSUM
based on inner_ipproto alone.

If the device follows these fields literally, could it write a UDP checksum
into the TCP header before encryption? The mismatch is visible in the code,
but the effect on hardware is inferred and was not tested.

>  		skb->encapsulation = 1;
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1798466594.git.julius%40bairaktaris.de
