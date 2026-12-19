Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654652;
	b=x+jNnlVC3S2CgbpSAKQUAQqGUQprahLNdP/auQN3qAD/w2jm3jVosGvqFpV/HoODq3aQ
	 +HyliynqNhMLtsnENRD2UOE/oxqCS4q8nC7JMXse+i3pux7sCNct89o4CnkaokVV4sRRW
	 +KtNW/Rv8/2QkaxRlR+cTD0N96Ysg9OjUp0MhbBb7Dy46IC9kt0NsuWAY/x45+4eruEAT
	 Y6qogINbameIHLDe59/jFk5lcrEG07fjoAMhhwFM/uh0jn6UfsXrkILA4axaUYH4Pb0Wa
	 X4JaujczEVd8Zy04uyrFjYaDBhm1bIXocVg4SDYi3lD1sRWTdbtY97rMDsrgWNq8XLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654652;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FwZlYtHvIT3Hz3/4q+X2V+pIyiXpZEGOlbZ0nwB9VqI=;
	b=ZQx2SYr54IP0wW2vf2e7xsvTRmOwHwalwr7ECGMyiIwCiFG6Qwqqi/LJoimYLbuxuDQQ
	 m5xHB5/1aghrTwACi/pEIBU9MS1PsujCuakgcv73uvTq/vXjHAQAfR/CuOSMPIdZT/R3G
	 Gnar4AmreX+kT3LgzbcN/7MFsaa99mg8rHmSzvWnwz/QpDZWrYqUch0D5VvP8zqxf1rFl
	 7JDEWzkSrU+QNWMk5BGCkhsrTCGHwxaOKxebPyjBdSz6RNaaXQ+SywpmI/z7OzMNJcrIE
	 44VArfAi1V/JV+1XFZOWrJKlunOxgXFJPEI2G1irU6PENM1DiImMQPnAfg/W2yFTkUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQrAMA6T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B78606A6AD;
	Sat, 19 Dec 2026 04:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQrAMA6T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F9191F000D9;
	Sat, 19 Dec 2026 04:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654652;
	bh=FwZlYtHvIT3Hz3/4q+X2V+pIyiXpZEGOlbZ0nwB9VqI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kQrAMA6T3tgMLOp3TuAVlljK0mM3F8mwAol85SEeIyEdeWAMNiCIiGNsAqeRr7xuD
	 JlZFidb/DR5Ys9QeybD7PI7McqEV9tCw4ctAgaCzhrAcO/JwnEK7D6oiJjpry5Er64
	 jZMHwhGP8gY3r5IEByI8pxjjFqHSSBsGRcFRSfQIzas89MqtKj0oKQ/IINbu3+1xPn
	 wIvG7FrN5hK/PtP0T30KdUpYqO8J2g6o14vEBbVE3Mvg8y6RbKXm/rjkTp5AVgymDS
	 Jy2/EBRQnEy0wyp1yhikS+SvOG4CreIRGNvB8yj1nd7Rzc7FP8CsNI+7r9w/8o9SFu
	 jriFWTW8JTezA==
Subject: Re: [PATCH net-next v7 08/12] amt: receive the AMT gateway control
 plane over IPv6
From: netdev-bot+sashiko@kernel.org
To: omar@blockcast.net
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 horms@kernel.org, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, willemb@google.com, dsahern@kernel.org,
 idosch@nvidia.com
Date: Sat, 19 Dec 2026 04:30:50 +0000
Message-ID: <179765465095.3147.9288158586505134667@kernel.org>
In-Reply-To: <20261214233455.666983-9-omar@blockcast.net>
References: <20261214233455.666983-9-omar@blockcast.net>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] On an IPv6 relay, amt_rcv() (drivers/net/amt.c) is supposed to
  drop a Discovery or Request whose source is local to the host.

--

amt: receive the AMT gateway control plane over IPv6

This patch lets amt_rcv() and amt_advertisement_handler() handle the
gateway control plane over an IPv6 outer transport. The learned IPv6
relay address is now published under a seqlock. On an IPv6 relay,
amt_rcv() drops a Discovery or Request whose source is one of the
host's own addresses.

> diff --git a/drivers/net/amt.c b/drivers/net/amt.c
> index 40c58ed0c07df..69e0be4e1685a 100644
> --- a/drivers/net/amt.c
> +++ b/drivers/net/amt.c

[ ... ]

> +/* A unicast address is looked up in the stream device's L3 domain (a
> + * link-local one only on the device itself), an anycast address in the
> + * whole namespace. A gateway has no reason to send from either.
> + */
> +static bool amt_saddr_is_local(const struct amt_dev *amt,
> +			       const struct in6_addr *a)
> +{
> +	return ipv6_chk_addr(amt->net, a, amt->stream_dev, 0) ||
> +	       ipv6_chk_acast_addr(amt->net, NULL, a);
> +}

[ ... ]

> @@ -3506,10 +3594,28 @@ static int amt_rcv(struct sock *sk, struct sk_buff *skb)
>  		kfree_skb(skb);
>  		goto out;
>  	}
> -	remote_ip = READ_ONCE(amt->remote_ip);
>
>  	skb->dev = amt->dev;
> -	saddr = ip_hdr(skb)->saddr;
> +	/* Snapshot the outer source before amt_parse_type() pulls. */
> +	amt_outer_saddr(amt, skb, &saddr);
> +	/* IPv6 input delivers a packet from ::. */
> +	if (amt_v6(amt) && ipv6_addr_any(&saddr.ip6)) {
> +		err = true;
> +		goto drop;
> +	}
> +	/* IPv4 input refuses a source that is one of this host's own addresses
> +	 * as a martian, IPv6 input does not. Answering a forged one would send
> +	 * to ourselves over lo. A packet over lo is from this host, as for
> +	 * IPv4, so a gateway on the relay's host still works; in a VRF the
> +	 * incoming interface is the VRF device, so that exception cannot apply
> +	 * there.
> +	 */
> +	if (amt_v6(amt) && amt->mode == AMT_MODE_RELAY &&
> +	    skb->skb_iif != amt->net->loopback_dev->ifindex &&
> +	    amt_saddr_is_local(amt, &saddr.ip6)) {
> +		err = true;
> +		goto drop;
> +	}

[Severity: High]
Does this filter miss a source that is local only through a route?

amt_saddr_is_local() searches only the configured unicast and anycast
address lists. A prefix can also be local through a route alone, for
example an AnyIP route:

    ip -6 route add local 2001:db8::/64 dev <stream_dev>

That prefix has no inet6_ifaddr entry. A spoofed Discovery from
2001:db8::5 arriving on stream_dev would get past both
ipv6_chk_addr() and ipv6_chk_acast_addr(). The relay then answers it
to the attacker-chosen source and UDP source port:

drivers/net/amt.c:amt_discovery_handler() {
    ...
		amt_send_advertisement_v6(amt, amtd->nonce, &daddr, &saddr,
					  udph->source);
    ...
}

In amt_route6(), the strict oif lookup (flowi6_oif = stream_dev)
matches the RTF_LOCAL route on stream_dev. ip6_rt_get_dev_rcu() then
makes the dst device loopback_dev. The Advertisement, or the
Membership Query for a Request, would go out over lo to a port the
attacker picks.

That looks like the reflection the commit message says this closes:

    so a forged one from the relay's own address would make it send to
    itself over lo, where a rule such as "-i lo -j ACCEPT" lets it in.

The comment and the commit message also say this behaves "as for
IPv4". On the IPv4 side, __fib_validate_source() in
net/ipv4/fib_frontend.c falls back to a full FIB check when custom
local routes or rules exist:

    if (net->ipv4.fib_has_custom_local_routes ||
        fib4_has_custom_rules(net))
        goto full_check;

The IPv6 check has nothing equivalent.

Would a route or dst based check cover every way a source can be local?
For example, the reply could be refused when the dst that amt_route6()
returns is RTF_LOCAL or uses loopback_dev, unless the request came in
over lo. Later patches in the series do not appear to change
amt_saddr_is_local() or this check.

>  	type = amt_parse_type(skb);
>  	if (type == -1) {
>  		err = true;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214233455.666983-1-omar%40blockcast.net
