Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654646;
	b=5mWICgVR4Jia7daEmsp/cl/BOwqLK9Q4rZ6xn//eZMuXByY03SS9A/83xff6B1tTzpUZ
	 /rr/vU/leFqh3nafLOWqv+2gEXxje6ABbsr67eqOrmLc1bj4wMjPzhZieH51SpNuESJY8
	 L7y7QO6ZqtZqlhtjF9mw5+OcdEh5ynoqLHsv7KVlrgAFEr6CLq79n02JPwH5cIAoqki6n
	 3+h1U7LpJ//zD8SnLgouyIBfhxc3pTqFsshSBxG2svDxFIlOh2/cDAZv14tdCzfjLQakv
	 8PFC8H+k9bv7bX6a1xiRfokOS/S+00dO3XItTf4LOSLRBfSVX3QOA4J0tLTJWPdPeLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654646;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GJ+5Kz44OM6Np4JI6bfr8nKLEDC0/bsj6ClXzvdoxE4=;
	b=ollIRpRKZtoUCOdyp657ZZwByoA3Nh9/b1qU8WhIYpSnrFuO9x+JFHx+YYmGaCFwSbXW
	 O0BCEgia5N7PJfyKA4Q5hObESDg2RqzTBz1XoJ35iRIi3TqmG9jJqmFx/ht9rLkG8CQbP
	 6LSDrp+Jx7gG3KvkVmuRNe7+AaEyBuSnDkZWJWycZTmrXVEoY4AC5e826kJNKoi/A3N2t
	 6YPwqcDI7CQ3SMMJgPGFpiur3bh7GT2L/IMJTFDjB02Erhnl34SZLeNEKb6N2UAu3rpkJ
	 4zrhvoEZCwze3InM6xtNRP7sPwjomAkf25KL2cNQ0wbogpjtubC42+km2tl6n0RVMWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaWC90Bg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3173606A33A;
	Sat, 19 Dec 2026 04:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaWC90Bg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE1A41F000D9;
	Sat, 19 Dec 2026 04:30:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654646;
	bh=GJ+5Kz44OM6Np4JI6bfr8nKLEDC0/bsj6ClXzvdoxE4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WaWC90BgQ+X6H3VwncTWBCLIhtm1WO8PdRqjCVJxM9s6zdh/HgZnCvXPxKruUUJ6a
	 LuMxg+w3YPHbWetjpDAgaNiqHQooSyAJs8x8jCNJbX97kFfwsl5TAOdHmctFRjEg5N
	 fPcSvc25oBLtuMclJ3yqFIx1qGWT3h9DhhKGWG193m/Rj9I0I7OBPewg6WZXraBe0j
	 ucAU4TR8VFRTDH6OVnJJugc0LUd+qw9qRsfo42hajCN8ccO+sDUCDsR9yo65ncjAaY
	 Fux8TATx0jrp1qeL8z+zU3DHJKZLKCQyaGBqOD1D+uwH1EOPbJgM9woGdKwpJIcnhg
	 QtRs4nbSRDCtg==
Subject: Re: [PATCH net-next v7 03/12] amt: key relay tunnels on a union
 amt_addr endpoint
From: netdev-bot+sashiko@kernel.org
To: omar@blockcast.net
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 horms@kernel.org, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, willemb@google.com, dsahern@kernel.org,
 idosch@nvidia.com
Date: Sat, 19 Dec 2026 04:30:45 +0000
Message-ID: <179765464541.3147.2728870653936813615@kernel.org>
In-Reply-To: <20261214233455.666983-4-omar@blockcast.net>
References: <20261214233455.666983-4-omar@blockcast.net>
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

- [Low] Not a bug once the whole series is applied; kept here only
  because this concern requires separate validation.

--

amt: key relay tunnels on a union amt_addr endpoint

This commit changes the relay tunnel endpoint from a __be32 ip4 to a
union amt_addr. It adds amt_outer_saddr() and amt_relay_mac() for the
Request and Update paths, plus amt_same_source(), which counts an IPv6
/64 as one source for the per-source tunnel cap. amt_v6() is still
false for every device, so the commit is described as having no
functional change.

> diff --git a/drivers/net/amt.c b/drivers/net/amt.c
> index f4d45781d85fe..29e5186870b90 100644
> --- a/drivers/net/amt.c
> +++ b/drivers/net/amt.c

[ ... ]

> @@ -3198,15 +3242,12 @@ static bool amt_request_handler(struct amt_dev *amt, struct sk_buff *skb)
>  	if (!have && (full || per_src >= amt_max_tunnels_per_src(amt)))
>  		return true;
>  
> -	mac = siphash_3u32((__force u32)iph->saddr,
> -			   (__force u32)udph->source,
> -			   (__force u32)amtrh->nonce,
> -			   &key) >> 16;
> +	mac = amt_relay_mac(&saddr, udph->source, amtrh->nonce, &key);
>  	if (!amtrh->p)
> -		amt_send_igmp_gq(amt, iph->saddr, udph->source, amtrh->nonce,
> +		amt_send_igmp_gq(amt, saddr.ip4, udph->source, amtrh->nonce,
>  				 mac);
>  	else
> -		amt_send_mld_gq(amt, iph->saddr, udph->source, amtrh->nonce,
> +		amt_send_mld_gq(amt, saddr.ip4, udph->source, amtrh->nonce,
>  				mac);

[Severity: Low]
saddr can now hold an IPv6 outer address. Is passing saddr.ip4 here
meant to be temporary?

amt_send_igmp_gq() and amt_send_mld_gq() still take a __be32 daddr. On
an IPv6 outer transport, the Membership Query would go to an IPv4
address built from the first four bytes of the gateway's IPv6 source.

amt_send_multicast_data() in this patch has the same pattern:

	fl4.daddr              = tunnel->addr.ip4;

None of this can run at this commit. Nothing writes amt->local_ipv6
yet, so amt_v6() is false for every device and amt_outer_saddr() always
fills .ip4. The commit message says the same.

Later patches in the series seem to fix both callers:

  - "amt: send the Membership Query over IPv6" changes
    amt_send_igmp_gq() and amt_send_mld_gq() to take a
    const union amt_addr *.

  - "amt: forward multicast data over IPv6" makes
    amt_send_multicast_data() route through amt_route6() with
    &tunnel->addr.ip6.

The netlink attribute that can make amt_v6() true comes later, in "amt:
add netlink attributes for an IPv6 outer transport". It lands after
both of those changes.

Could the commit message say that these two .ip4 users are left for
later patches? Otherwise the new struct amt_tunnel_list comment, "in
the outer family", reads as though every user already follows it.

>  
>  	return false;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214233455.666983-1-omar%40blockcast.net
