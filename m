Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654645;
	b=McY+Jpsjf37WACGnF1nfwH3Wpg3lagh7CsZCxefRKnu54n2M1Hltm8Li7TxdqcK5PQlS
	 Scpy+KXjehXC2ROLKOhUeLboAci37q6bF4VsQEQKvN2RfOBPR180awfZG5/e8lubN0tqi
	 JomOs5HloZubZI0fzdkUqP9HgSEVDFQ0Dn/QoaYUBibJ3qFcKbQCsjR0tNnCZzlsyVUrl
	 U4EwdzkrUFMKBdQ/dYhRxq8Y7TgOcI1YgTaEQ8TRWmSABbTnKnf4NfLpWH3iJ/Tfn3jZg
	 5HQsPmdq2L8etZSUhoNJUf2hJ+O3rKqxSMie6PmMs2RllUTPbewcDQwhmGweSUmH10g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654645;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PVg+/FX0Z8xqodO2VaYqJZCeQl3hxeqebhMVcMO4f90=;
	b=n7z3mSgM2zo1LEWZ2QRzM/6MWPjdsQvxMc1vZTQxvq5i3uTA1zLqh9hVs+j/35y2CJlH
	 bYYPPfWBx3sRlrWPgM/vZgQHLrxjSx4DxhuXKxhZ3KMXMeIVOFpi30wzXL3nOl2Rgja55
	 rlO36Z00QKTdZYHhRNXZJ4XgvRnr34PhjDNpefOJ5TVqJhAIyRJOitFoa7u+NEi6ckMvq
	 DQWV7Hb/G/dcGmZwtIRR5NO3GeKCMinMOBYq/atxmGKbFrZjgBs0j9Z/rEwMhQC1A8hr7
	 iDj3uY8TDZd8GP+z+ZYPxj+tJzkUAh5HOxYWGZNv/JzXWgTEJTOu4AO6eJsZv5c1bgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q51v2qfS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E39606A32F;
	Sat, 19 Dec 2026 04:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q51v2qfS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F5E91F000D9;
	Sat, 19 Dec 2026 04:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654645;
	bh=PVg+/FX0Z8xqodO2VaYqJZCeQl3hxeqebhMVcMO4f90=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q51v2qfS30PoM4MM7SotumllAPlSE9X4NkntF1YBcf83dl5bPvYqoNgb7h67n9Rxm
	 d8Giiuw9QvjyOZx13I4nP8WIfl8d1So3tgX/OOmwrSHYejuXGxypo1+xgYlIQ5pb4e
	 50+lMN+//2Lsb7XtcXANq4MZbsk8ygUoO/t4OD908imzCbsXoXKXnIek4YF9eUGqnO
	 STKBGEmdJF331lRv33EPQSTvL+5sJSF29UxFkUOloFbxeP20qQi3VoqZKZkpC+CK50
	 gA7XE+HYaHnoEj9JC2zekwpZLzqKbT7VRp0uO/hAdbHfQXQ/jDyS0svLk2kTysoN0L
	 86Y3dHIImlTbw==
Subject:
 Re: [PATCH net-next v7 02/12] amt: send the Relay Advertisement over IPv6
From: netdev-bot+sashiko@kernel.org
To: omar@blockcast.net
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 horms@kernel.org, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, willemb@google.com, dsahern@kernel.org,
 idosch@nvidia.com
Date: Sat, 19 Dec 2026 04:30:44 +0000
Message-ID: <179765464404.3147.16607814434183500497@kernel.org>
In-Reply-To: <20261214233455.666983-3-omar@blockcast.net>
References: <20261214233455.666983-3-omar@blockcast.net>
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

- [Low] amt: missing unspecified daddr check in amt_discovery_handler()

--

> diff --git a/drivers/net/amt.c b/drivers/net/amt.c
> --- a/drivers/net/amt.c
> +++ b/drivers/net/amt.c
> @@ -3024,6 +3110,25 @@ static bool amt_discovery_handler(struct amt_dev *amt, struct sk_buff *skb)
>  	if (amtd->reserved || amtd->version)
>  		return true;
>  
> +	/* The form follows the Discovery's family (RFC 7450 s5.3.3.2), and the
> +	 * source is the address it was sent to, perhaps an anycast one.
> +	 */
> +	if (amt_v6(amt)) {
> +		struct in6_addr saddr = ipv6_hdr(skb)->saddr;
> +		struct in6_addr daddr = ipv6_hdr(skb)->daddr;
> +
> +		/* No answer to a Discovery sent to a group, as a multicast
> +		 * address cannot be a source (RFC 4291 s2.7), or from ::.
> +		 */
> +		if (ipv6_addr_is_multicast(&daddr) ||
> +		    ipv6_addr_any(&saddr))
> +			return true;
> +
> +		amt_send_advertisement_v6(amt, amtd->nonce, &daddr, &saddr,
> +					  udph->source);
> +		return false;
> +	}
> +
>  	amt_send_advertisement(amt, amtd->nonce, iph->saddr, udph->source);
>  
>  	return false;

[Severity: Low]
This rejects a multicast destination and an unspecified source, but
not an unspecified destination. ip6_rcv_core() does not drop a packet
sent to ::. So on a host with a local route covering :: (an AnyIP or
TPROXY style local ::/0), such a Discovery reaches
amt_discovery_handler(), and &daddr == :: is passed as the source to
amt_send_advertisement_v6() and amt_send_ctrl_v6().

amt_route6() copies it into its on-stack fl6.
ip6_dst_lookup_flow() -> ip6_dst_lookup_tail() then sees an
unspecified saddr and picks a real local address with
ip6_route_get_saddr(). The route and any xfrm policy are resolved for
that address, but the selected address is thrown away when
amt_route6() returns.

udp_tunnel6_xmit_skb() is then called with the original saddr, so the
Advertisement goes out with source :: and a UDP checksum computed over
::. RFC 4291 s2.5.2 forbids :: as a source, and the packet no longer
matches the source the route and policy were looked up for. The
gateway would not accept it anyway, since it only takes an
Advertisement from the address it sent the Discovery to.

This needs the IPv6 relay enabled later in the series plus an unusual
local route, so the impact is small. Still, it seems simplest to also
return true for ipv6_addr_any(&daddr) here, next to the multicast
check, and mention it in the comment above. Or would you rather have
amt_send_ctrl_v6() refuse an unspecified saddr, so the later IPv6
senders are covered as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214233455.666983-1-omar%40blockcast.net
