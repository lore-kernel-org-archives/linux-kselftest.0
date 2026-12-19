Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654648;
	b=ZiROkIuY8bjiXU8LgIZZF4MgvmIJuL1rAPODjRayqjdnW+iY5qP6CAWf4U+0ZLht1JIp
	 X/hyVEzVwkUEkyVlo9xWdYie77qHqNw7t+g7+RycDnRaKlcyopo76HlezuwOfy1sJgs+0
	 CfG47pYfa9hehUrZOsaHhxNjjcUTq/obE6B0nMbAi1Sj1oqWpGnQbbI93a2hEYVCCxtRP
	 L+XcsPDHKmwZPSjo01io3inMS0AVI0qU/SJleV9VeUbTOmp7b5NayFj/Nd41IB2AEnfze
	 KixsHdE2u+LLXgX5tdVEKuTinR+PVlGA0+xrylrsDy9tuIF4xEqR19jTPXuF4qeCzJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654648;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8uYSPdM4hHl1NIIB4NHsX7/zQPDpnbBVJaGi4xUbeLQ=;
	b=VT+AmuVU5JMyWdD+ak4wYjpFHXOE6S1ACgsljUQveThSmAzuOtG4VlG946Fb7xlAPJGL
	 xQWVuBtzaOD/WrZ+O9iOSx8pH+6i+gACAOQfV3s3HVQ/LuRNuzDcYs+u0U42eizkGH3bB
	 WCb+hy2zkqEQlOBTvVCwjeIjeE56L4GG+ebiflKCY1Z0RE6wxUnbwvf8aNsBWSDY8zoYd
	 gVpfU/m9LGVLPC5xFZxwmQALZSwB6nrm2W7fQBpW61mO8+7rs7/d3pLD2DeNoRcEe4j4y
	 tHQ4KMdoK2tXx/IWwVL6/ZqohUo9jhEPw+7nZ07t381m2NkGEdVq105d2+OcomwAEXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEf2XfvC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E3B606A680;
	Sat, 19 Dec 2026 04:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEf2XfvC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321B31F000D9;
	Sat, 19 Dec 2026 04:30:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654648;
	bh=8uYSPdM4hHl1NIIB4NHsX7/zQPDpnbBVJaGi4xUbeLQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EEf2XfvCcFHs7j7KnOm2QOXkFxQyDbldVTVz/46gZoY8TiPAlQDBpDE11jnSgGsTp
	 XpOk4M772vg7bYJ69bcDsa+/qRS/UuqRw8QPPjECLz4K9Uwdt6RjPSV7EJvHt4kgGp
	 IF6jny4HCzy+xIOds7DNpOnE1RLf+uah3m2xe0D0dI86/CeHIfxBG2pO7HIdfWr5hS
	 bugUe2QbSoUGn1UJVUdEtS/izZfd9H8f/ZmxvT0BHX7Z0hxTomNW5X4qHPkX1m/RiZ
	 isIyt5q2uQyVjb4FglzFEMRciZT+wMiglbau8bCpKWTOBVWd3a0G93NgyQ6nrVxEpB
	 SsYhalla+QWEA==
Subject:
 Re: [PATCH net-next v7 04/12] amt: send the Membership Query over IPv6
From: netdev-bot+sashiko@kernel.org
To: omar@blockcast.net
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 horms@kernel.org, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, willemb@google.com, dsahern@kernel.org,
 idosch@nvidia.com
Date: Sat, 19 Dec 2026 04:30:46 +0000
Message-ID: <179765464674.3147.13132397301933260039@kernel.org>
In-Reply-To: <20261214233455.666983-5-omar@blockcast.net>
References: <20261214233455.666983-5-omar@blockcast.net>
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

- [Low] The two IPv6 send paths in drivers/net/amt.c follow different tx-
  stats rules for AMT control messages.

--

amt: send the Membership Query over IPv6

This moves the routing and sending of the relay's Membership Query into
a new amt_udp_xmit() helper. The helper sends over IPv4 or IPv6
depending on the device's outer family. amt_send_igmp_gq() and
amt_send_mld_gq() now take the gateway's endpoint as a union amt_addr.

> diff --git a/drivers/net/amt.c b/drivers/net/amt.c
> index 29e5186870b90..537557c6686eb 100644
> --- a/drivers/net/amt.c
> +++ b/drivers/net/amt.c

[ ... ]

> @@ -1235,6 +1240,63 @@ static void amt_req_work(struct work_struct *work)
>  				 msecs_to_jiffies(100));
>  }
>  
> +/* Route and send an AMT message to @daddr over the device's family. @dscp is
> + * for the IPv4 lookup only: IPv6 always routes on AMT_TOS.
> + */
> +static int amt_udp_xmit(struct amt_dev *amt, struct sock *sk,
> +			struct sk_buff *skb, const union amt_addr *daddr,
> +			__be16 sport, __be16 dport, dscp_t dscp)
> +{
> +	struct rtable *rt;
> +	struct flowi4 fl4;
> +
> +	if (amt_v6(amt)) {
> +		struct dst_entry *dst;
> +
> +		dst = amt_route6(amt, sk, &amt->local_ipv6, &daddr->ip6,
> +				 sport, dport);
> +		if (IS_ERR(dst)) {
> +			netdev_dbg(amt->dev, "no route to %pI6c\n",
> +				   &daddr->ip6);
> +			return PTR_ERR(dst);
> +		}
> +		/* Unlike iptunnel_xmit(), udp_tunnel6_xmit_skb() does not scrub
> +		 * the skb.
> +		 */
> +		skb_scrub_packet(skb, false);
> +		udp_tunnel6_xmit_skb(dst, sk, skb, amt->dev, &amt->local_ipv6,
> +				     &daddr->ip6, AMT_TOS,
> +				     ip6_dst_hoplimit(dst), 0, sport, dport,
> +				     false, 0);

[Severity: Low]
This passes amt->dev to udp_tunnel6_xmit_skb() for the Membership Query.
Does that conflict with the comment in amt_send_ctrl_v6()?

drivers/net/amt.c:amt_send_ctrl_v6() {
    ...
	/* No netdev: control messages stay out of the tx stats, and a drop
	 * after this call, which returns void, is not counted.
	 */
	udp_tunnel6_xmit_skb(dst, sk, skb, NULL, saddr, daddr, AMT_TOS,
			     ip6_dst_hoplimit(dst), 0, sport, dport, false, 0);
    ...
}

The Query is also an AMT control message. With a non-NULL dev,
ip6tunnel_xmit() in include/net/ip6_tunnel.h counts it:

	if (dev) {
		if (unlikely(net_xmit_eval(err)))
			pkt_len = -1;
		iptunnel_xmit_stats(dev, pkt_len);
	}

The recursion-limit path also increments tx_errors on dev. So when
amt_v6() is true, the IPv6 Query ends up in amt->dev's tx stats through
amt_request_handler()->amt_send_igmp_gq()/amt_send_mld_gq()->
amt_send_membership_query()->amt_udp_xmit().

The IPv4 Query was already counted through iptunnel_xmit(), so passing
amt->dev here keeps IPv4 and IPv6 consistent. That leaves the comment in
amt_send_ctrl_v6() describing a driver-wide rule that only holds for
messages sent through that helper.

Should that comment be narrowed, or should NULL be passed here for the
Query? The mismatch is still present at the end of the series, and
amt_send_membership_update() also sends through amt_udp_xmit() in a
later patch.

> +		return 0;
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214233455.666983-1-omar%40blockcast.net
