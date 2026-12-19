Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654649;
	b=p8ha0MgOvI6qdeNgYP341/ZkjOHWuJAPwHoMYmN78dJ7syc+bSb/AQ3E5vu7ub9Z7ps2
	 pk9o/mLIl/blSC37hZPQsmVVZ1S2ZHg/WwUGDmHlgprI0UjINIcMTUsYi0NHe341N1dob
	 CeDoasG/5pxlGLPpK91eJWX+BR6IJ6uj4N2SqjtY6r7pi2qmsty7m4fvc2iby23Bqjy4A
	 VPr6r4rHCFQfPsvreogVWSUc3atlUYXA98swUWPIGQZGKURrV9R9pjmAOciQClbIlyVgm
	 TIS93OwEhNIF03untCAxozNU4KdbSQfbcvcbk/ZJpO4O/O/TeyjPkz6ZgFQvuPx25BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654649;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bIkoMsnvXOWqVU1o4AcKI/+Dyw2KwjTHbdMt0Ne+UTI=;
	b=S8rOkfMPrfXO29ZWHFNfIBZV6fH0cNDMESbGTuzVfWWOK4ScUaMz2dIf2HUkGJ5Q0YDR
	 8IA1ROZCLZxKeH/7+gHUEPs9RHfvfi++qwewI1td4+MMiOY+1t8th83n+hGCSz9N5kzmD
	 d/cBFHP2vMbALDhWslA299VDylTM3ji6PtMgKtkXhZKI3KuO2qLZqAbMPt19McrhPUFMX
	 4zV05aT74Vtt/EHyKlcNm/pP0B9+72i/Oe70lXr0Axp77TkMnmG1rHFtIF3lujr9JgG9R
	 BY7Df/iQd1EoDRHkRwIU7h6DyERWaX66jRmuHmU2ZtlGpNOs/HihnBGbMTFa/zq0CsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WUXQEiq/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3A3606A687;
	Sat, 19 Dec 2026 04:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUXQEiq/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9435D1F000D9;
	Sat, 19 Dec 2026 04:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654649;
	bh=bIkoMsnvXOWqVU1o4AcKI/+Dyw2KwjTHbdMt0Ne+UTI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WUXQEiq/Ptbz0BobmD0Mdc1tkJEC8bBuy4pBiy4S1VIMPgfA0jp4ROo+Tx3he+6eX
	 CRRxvMb6TO7MUYVwOeJhJ84A7PRe31ucalxo9a6KcE6egVbUX3dwaDfxTsdY8hWyEn
	 FpFl8nEFvy+mkhDYlN6mmrigwxhbYzkxQ418WPzuNhH+XIjRpr7yN0193oxaeNl0GA
	 /jPTbi2Nj6cIRO1ENRcuHDqEWn8K4LhXRljgWjzgD1/yaqA7JGu3E1+pW9w79LQlrL
	 FoCizOZo1mZ1OhFqVn6wixfl9e3E22ri2UkZwRGVNwiSwn6mVZSeo4jvkXxuGYgUlQ
	 uCd4+1Q3z4d3Q==
Subject: Re: [PATCH net-next v7 05/12] amt: forward multicast data over IPv6
From: netdev-bot+sashiko@kernel.org
To: omar@blockcast.net
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 horms@kernel.org, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, willemb@google.com, dsahern@kernel.org,
 idosch@nvidia.com
Date: Sat, 19 Dec 2026 04:30:48 +0000
Message-ID: <179765464817.3147.11044195859860148679@kernel.org>
In-Reply-To: <20261214233455.666983-6-omar@blockcast.net>
References: <20261214233455.666983-6-omar@blockcast.net>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] With an IPv6 outer transport, the tunnel MTU is read directly
  from the route to each gateway: amt_tmtu() returns dst_mtu(dst) - 50…
- [Medium] amt: missing ip_check_csum_start() check in amt_send_frags4()

Pre-existing issues:
- [Low] Discarded as pre-existing and low impact.

--

amt: forward multicast data over IPv6

This patch makes amt_send_multicast_data() route the relay's copy of a
multicast packet over the outer family and send it through
amt_udp_xmit(). Over IPv6, the payload is checked against a tunnel MTU
taken from the route. IPv4 payloads with DF clear are fragmented. Other
oversized payloads are dropped, and the source of an SSM group gets one
Packet Too Big.

> diff --git a/drivers/net/amt.c b/drivers/net/amt.c
> index 537557c6686eb..87d89420f4a83 100644
> --- a/drivers/net/amt.c
> +++ b/drivers/net/amt.c

[ ... ]

> @@ -1410,17 +1421,134 @@ static void amt_send_multicast_data(struct amt_dev *amt,
>  		skb_set_inner_protocol(skb, htons(ETH_P_IP));
>  	else
>  		skb_set_inner_protocol(skb, htons(ETH_P_IPV6));
> -	udp_tunnel_xmit_skb(rt, sk, skb,
> -			    fl4.saddr,
> -			    fl4.daddr,
> -			    AMT_TOS,
> -			    ip4_dst_hoplimit(&rt->dst),
> -			    0,
> -			    amt->relay_port,
> -			    tunnel->source_port,
> -			    false,
> -			    false,
> -			    0);
> +	err = amt_udp_xmit(amt, sk, skb, &tunnel->addr, amt->relay_port,
> +			   tunnel->source_port, 0, dst);

[Severity: Low]
This issue is pre-existing and was not introduced by this patch.
amt_send_data() passes a dscp of 0 to amt_udp_xmit(), while
amt_send_membership_query() passes inet_dsfield_to_dscp(AMT_TOS).

On an IPv4 relay, amt_udp_xmit() routes on that argument:

	fl4.flowi4_dscp        = dscp;

The packet itself is always marked AMT_TOS. amt_route6() already routes
on AMT_TOS for IPv6:

	fl6.flowlabel		= ip6_make_flowinfo(AMT_TOS, 0);

Should IPv4 Multicast Data also be routed on AMT_TOS? Then DSCP-based
policy rules (ip rule ... dsfield) would match the value the packet
carries.

The old amt_send_multicast_data() had the same behaviour. It cleared
fl4 with memset and never set flowi4_dscp, so this patch keeps it
rather than introducing it.

> +	if (err) {
> +		DEV_STATS_INC(amt->dev, tx_dropped);
> +		kfree_skb_reason(skb, SKB_DROP_REASON_IP_OUTNOROUTES);
> +	}
> +}

[ ... ]

> +static void amt_send_multicast_data(struct amt_dev *amt,
> +				    const struct sk_buff *oskb,
> +				    struct amt_tunnel_list *tunnel,
> +				    bool v6, u32 *ptb)
> +{

[ ... ]

> +	if (amt_v6(amt)) {
> +		dst = amt_route6(amt, sk, &amt->local_ipv6, &tunnel->addr.ip6,
> +				 amt->relay_port, tunnel->source_port);

[ ... ]

> +		tmtu = amt_tmtu(dst);
> +		if (amt_tmtu_exceeded(oskb, tmtu)) {
> +			if (amt_can_frag4(oskb, v6, tmtu)) {
> +				frag = true;
> +			} else {
> +				dst_release(dst);
> +				/* A Packet Too Big below IPV6_MIN_MTU is
> +				 * ignored.
> +				 */
> +				if (tmtu >= IPV6_MIN_MTU &&
> +				    (!*ptb || tmtu < *ptb))
> +					*ptb = tmtu;
> +				DEV_STATS_INC(amt->dev, tx_dropped);
> +				return;
> +			}
> +		}
> +	}

[Severity: Medium]
With an IPv6 outer transport, amt_tmtu() takes the tunnel MTU directly
from the route to each gateway:

	u32 mtu = dst_mtu(dst);

	return mtu > hlen ? mtu - hlen : 0;

Anyone who can send ICMPv6 to the relay can lower that route exception.
udpv6_err() records the PMTU before it looks up a socket:

udpv6_err()
  udpv6_err_update_exception()
    ip6_update_pmtu()

icmpv6_err() updates the PMTU the same way, also without a socket. A
forged Packet Too Big therefore only needs the relay and gateway
addresses. The AMT socket cannot reject it through pmtudisc.

Can a remote, unauthenticated sender use this to drop every payload
above the forged tunnel MTU (as low as 1230) toward a chosen gateway?
The drop would last as long as the route exception, which is 10 minutes
by default and can be renewed.

For an ff3x::/32 group with tmtu >= IPV6_MIN_MTU, amt_dev_xmit() then
sends the value collected here to the multicast source:

	icmpv6_ndo_send(skb, ICMPV6_PKT_TOOBIG, 0, ptb);

*ptb is the minimum over all matching tunnels. One forged path, or an
unauthenticated gateway that lowers its own path MTU on purpose, can
therefore set the MTU reported to the source for the whole group. That
could lower the source's PMTU for every receiver of the group.

The commit message acknowledges this. It also notes that RFC 7450
s5.3.3.6.1 and s6.1 ask for a way to turn this PMTU-driven behaviour
off, and the series adds none. The code is unchanged at the end of the
series, where "amt: add netlink attributes for an IPv6 outer transport"
makes it reachable.

Would it make sense to add a per-device control, such as a fixed tunnel
MTU or an option to ignore the route PMTU, before the IPv6 outer
transport is exposed?

[ ... ]

> @@ -1410,17 +1421,134 @@ static void amt_send_multicast_data(struct amt_dev *amt,
>  		skb_set_inner_protocol(skb, htons(ETH_P_IP));
>  	else
>  		skb_set_inner_protocol(skb, htons(ETH_P_IPV6));
> -	udp_tunnel_xmit_skb(rt, sk, skb,
> -			    fl4.saddr,
> -			    fl4.daddr,
> -			    AMT_TOS,
> -			    ip4_dst_hoplimit(&rt->dst),
> -			    0,
> -			    amt->relay_port,
> -			    tunnel->source_port,
> -			    false,
> -			    false,
> -			    0);
> +	err = amt_udp_xmit(amt, sk, skb, &tunnel->addr, amt->relay_port,
> +			   tunnel->source_port, 0, dst);
> +	if (err) {
> +		DEV_STATS_INC(amt->dev, tx_dropped);
> +		kfree_skb_reason(skb, SKB_DROP_REASON_IP_OUTNOROUTES);
> +	}
> +}
> +
> +/* RFC 7450 s5.3.3.6.2.1 has the relay fragment an IPv4 datagram with DF
> + * clear. Not done for one with IP options, which need ip_options_fragment(),
> + * or for a GSO skb, whose segments are not split here: those are dropped.
> + */
> +static bool amt_can_frag4(const struct sk_buff *skb, bool v6, u32 tmtu)
> +{
> +	const struct iphdr *iph = ip_hdr(skb);
> +
> +	return !v6 && !skb_is_gso(skb) && iph->ihl == 5 &&
> +	       !(iph->frag_off & htons(IP_DF)) &&
> +	       tmtu >= sizeof(*iph) + 8;
> +}
> +
> +/* Fragment @skb, an IPv4 datagram with DF clear, to the tunnel MTU @tmtu and
> + * send each fragment as one Multicast Data message. @skb is the caller's
> + * private copy, consumed here with the reference to @dst; each fragment is
> + * consumed by amt_send_data(), which holds a reference of its own.
> + */
> +static void amt_send_frags4(struct amt_dev *amt, struct sock *sk,
> +			    struct sk_buff *skb, struct amt_tunnel_list *tunnel,
> +			    u32 tmtu, struct dst_entry *dst)
> +{
> +	unsigned int hlen = sizeof(struct iphdr);
> +	struct ip_frag_state state;
> +	struct sk_buff *frag;
> +	int err = 0;
> +
> +	/* The fragments are copies, so an unfinished checksum is done first. */
> +	if (skb->ip_summed == CHECKSUM_PARTIAL && skb_checksum_help(skb)) {
> +		err = -EINVAL;
> +		goto out;
> +	}
> +	/* The copy inherits oskb's cb, which is not an IPCB here. */
> +	memset(IPCB(skb), 0, sizeof(*IPCB(skb)));
> +	ip_frag_init(skb, hlen, amt_ip_hlen(amt) + sizeof(struct udphdr) +
> +		     sizeof(struct amt_header_mcast_data), tmtu - hlen, false,
> +		     &state);
> +	while (state.left > 0) {
> +		frag = ip_frag_next(skb, &state);
> +		if (IS_ERR(frag)) {
> +			err = PTR_ERR(frag);
> +			break;
> +		}
> +		dst_hold(dst);
> +		amt_send_data(amt, sk, frag, tunnel, false, dst);
> +	}
> +out:
> +	dst_release(dst);
> +	if (err) {
> +		DEV_STATS_INC(amt->dev, tx_dropped);
> +		kfree_skb(skb);
> +	} else {
> +		consume_skb(skb);
> +	}
> +}
> +
> +/* Send the relay's copy to one gateway. Over IPv6 a payload above the tunnel
> + * MTU is fragmented if it is an IPv4 datagram with DF clear. Any other is
> + * dropped and *@ptb lowered to that MTU, for amt_dev_xmit() to send one
> + * Packet Too Big after walking every tunnel.
> + */
> +static void amt_send_multicast_data(struct amt_dev *amt,
> +				    const struct sk_buff *oskb,
> +				    struct amt_tunnel_list *tunnel,
> +				    bool v6, u32 *ptb)
> +{
> +	struct dst_entry *dst = NULL;
> +	struct sk_buff *skb;
> +	bool frag = false;
> +	struct sock *sk;
> +	u32 tmtu = 0;
> +
> +	sk = rcu_dereference_bh(amt->sk);
> +	if (!sk)
> +		return;
> +
> +	if (amt_v6(amt)) {
> +		dst = amt_route6(amt, sk, &amt->local_ipv6, &tunnel->addr.ip6,
> +				 amt->relay_port, tunnel->source_port);
> +		if (IS_ERR(dst)) {
> +			netdev_dbg(amt->dev, "no route to %pI6c\n",
> +				   &tunnel->addr.ip6);
> +			DEV_STATS_INC(amt->dev, tx_dropped);
> +			return;
> +		}
> +
> +		/* The tunnel MTU is that of this tunnel's route, so each copy
> +		 * is checked, and fragmented, on its own.
> +		 */
> +		tmtu = amt_tmtu(dst);
> +		if (amt_tmtu_exceeded(oskb, tmtu)) {
> +			if (amt_can_frag4(oskb, v6, tmtu)) {
> +				frag = true;
> +			} else {
> +				dst_release(dst);
> +				/* A Packet Too Big below IPV6_MIN_MTU is
> +				 * ignored.
> +				 */
> +				if (tmtu >= IPV6_MIN_MTU &&
> +				    (!*ptb || tmtu < *ptb))
> +					*ptb = tmtu;
> +				DEV_STATS_INC(amt->dev, tx_dropped);
> +				return;
> +			}
> +		}
> +	}
> +
> +	skb = skb_copy_expand(oskb, sizeof(struct amt_header_mcast_data) +
> +			      amt_ip_hlen(amt) + sizeof(struct udphdr), 0,
> +			      GFP_ATOMIC);
> +	if (!skb) {
> +		dst_release(dst);
> +		DEV_STATS_INC(amt->dev, tx_dropped);
> +		return;
> +	}
> +
> +	if (frag)
> +		amt_send_frags4(amt, sk, skb, tunnel, tmtu, dst);
> +	else
> +		amt_send_data(amt, sk, skb, tunnel, v6, dst);
>  }
>  
>  /* Send a Membership Query in reply to an unauthenticated Request.

[Severity: Medium]
amt_send_frags4() completes a CHECKSUM_PARTIAL skb with
skb_checksum_help() without first checking where csum_start points.
skb_checksum_help() writes the folded checksum at csum_start +
csum_offset. Nothing on this path guarantees that is past the IPv4
header.

Once NETIF_F_HW_CSUM is enabled, validate_xmit_skb() passes
CHECKSUM_PARTIAL skbs straight to amt_dev_xmit(). It is not on by
default, but amt_link_setup() offers it in dev->hw_features.

A frame injected through AF_PACKET with PACKET_VNET_HDR, or through
tun/tap with IFF_VNET_HDR, gets only one check in
__virtio_net_hdr_to_skb(). It requires the transport offset to be at
least sizeof(struct iphdr), measured from the start of the frame,
Ethernet header included. So csum_start can point 6 to 19 bytes into
the IPv4 header. ip_mc_check_igmp() does not look at csum_start, and
skb_copy_expand() preserves it on the copy.

skb_checksum_help() then overwrites two bytes of the IPv4 header, such
as frag_off, ttl/protocol or one of the addresses. ip_frag_init()
reads frag_off after that. ip_frag_next() copies the modified header
into every fragment and gives each a valid header checksum. The
gateways therefore receive fragments whose header was silently
rewritten.

The other IPv4 fragmentation paths guard against this. ip_do_fragment()
does:

	err = ip_check_csum_start(skb);
	if (!err)
		err = skb_checksum_help(skb);

and nf_br_ip_fragment() does the same. Should amt_send_frags4() call
ip_check_csum_start() before skb_checksum_help() and drop the copy
when it fails?

This path needs an IPv6 outer transport, which later in the series
becomes configurable. The code is unchanged at the end of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214233455.666983-1-omar%40blockcast.net
