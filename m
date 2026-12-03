Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272399;
	b=qhtwbSRir66oFDozlfmEeXCoDueHfzlv4vYFQlOHtgNue/goVaFqFGKgfJYgcQr2f5Oy
	 TjhXoo92ZWQPREKn7V0G+ayU2VzHKc7MbZTrtDOGerQfDxOG3kbiRhoGq00sh3v0gzJmt
	 XrDpcIulrjpZlWlRWLlsnS11sqF8/s8uh7FKMOIgFRtEn6FilQsDGJFeN5PtAW98HLwce
	 evZ7o7bQdi5pGyOUQoYRLsEqe9PwYTb15n3NymA2uyrogFSLfWWL027i91GK3MZCAoshc
	 d6deCUbhi4E1A5n3KOj7a2HY0Bmy417g18ci6y6jTOzGkI9WGylbvwY0QswdihxE/hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272399;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wBd5XV692QrIaucyNkr374vVKSMY4QotocoNJOftSmc=;
	b=sVnZxt9YX6c82s+AMst3R9iSOchRk2ki47aP4y5z18zbEjBS5EvsgUH+ELF0OevjvNr6
	 vUZaiCqunbCBfzt9txMqa77NIh6IW9Hf1p0XU9xKFnOhmj7K8tYAPpn9UBh6eF3mXSdIx
	 p6GWKNeqynxTIUeXr3tU3QNHjVVURbsG+e0TERHjOKMjO/IQgM15fDL5Fx3LQCC395rHr
	 U7iICEyLhcFwwgpgyIsWx69jHji/4Q0ReSlmJoc34DHvlx+wilHcMq9M/EyVy2JlaZmdf
	 cfV6WEHGrKmHg+fhpkDpqBJMvO2Jx2sl5HXyEr/tzLlIJ84YH85F3TVXbmVLwlkHvwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Crm7diFW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F33CF606A33F;
	Thu,  3 Dec 2026 04:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Crm7diFW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC2E61F000C1;
	Thu,  3 Dec 2026 04:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796272398;
	bh=wBd5XV692QrIaucyNkr374vVKSMY4QotocoNJOftSmc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Crm7diFW4MMm6b+xbdmwCLnwMpsSRs9XO0uBX2CbwBDGF5vaNNd+kvc3L+965DckZ
	 wz55TCqLdQsmYfszrAlI7w8r0R2FbzCdGlGFWedkVrr49tewO2cRaRrQR+O5oilWXh
	 aZEN/8EFolorVHUOme/wWgTE8yxVqc9Qn1O5gGHAXnx9JUpbc9N5ddKh67WmEEdHTf
	 8nImaO3xGT/x9eUS0w6LdoMjYfZT33tR0+ReZsFrOrQhYl/r1a2Wv0h/1NhV5L2MyH
	 YHbmLPjUoidZyqfex9b27XoD1OYyr0YmfIBTGULMyOwlxZV/LSEomSOv1NxJVRRxtP
	 +bZZAqv7YKNlw==
Subject:
 Re: [PATCH net-next v6 04/12] amt: send the Membership Query over IPv6
From: netdev-bot+sashiko@kernel.org
To: omar@blockcast.net
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 horms@kernel.org, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, willemb@google.com, dsahern@kernel.org,
 idosch@nvidia.com
Date: Thu, 03 Dec 2026 04:33:17 +0000
Message-ID: <179627239740.3146.11347377511518606801@kernel.org>
In-Reply-To: <20261202043200.286260-5-omar@blockcast.net>
References: <20261202043200.286260-5-omar@blockcast.net>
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

- [Low] amt_udp_xmit() in drivers/net/amt.c takes a `dscp_t dscp`
  argument, but only the IPv4 branch uses it (`fl4.flowi4_dscp = dscp;`,…

--

amt: send the Membership Query over IPv6

This commit moves the route lookup and transmit step of
amt_send_membership_query() into a new helper, amt_udp_xmit(). The helper
sends over IPv4 or IPv6 depending on the device's outer family.
amt_send_igmp_gq() and amt_send_mld_gq() now take the gateway endpoint as a
union amt_addr.

> diff --git a/drivers/net/amt.c b/drivers/net/amt.c
> index bfdce6897f7cd..1f4914a635f48 100644
> --- a/drivers/net/amt.c
> +++ b/drivers/net/amt.c

[ ... ]

> @@ -1232,6 +1237,63 @@ static void amt_req_work(struct work_struct *work)
>  				 msecs_to_jiffies(100));
>  }
>  
> +/* Route and send an AMT message to @daddr over the device's family. Over
> + * IPv6 @dst may hold the route already looked up; it is consumed.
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

[ ... ]

> +	memset(&fl4, 0, sizeof(struct flowi4));
> +	fl4.flowi4_oif         = amt->stream_dev->ifindex;
> +	fl4.daddr              = daddr->ip4;
> +	fl4.saddr              = amt->local_ip;
> +	fl4.flowi4_dscp        = dscp;

[Severity: Low]
Is it intended that amt_udp_xmit() ignores its dscp argument over IPv6?

Only the IPv4 branch uses dscp. The IPv6 branch calls amt_route6() without
it, and amt_route6() always routes on AMT_TOS:

drivers/net/amt.c:amt_route6() {
    ...
	/* Route on AMT_TOS too, for a policy rule that matches the DSCP. */
	fl6.flowlabel		= ip6_make_flowinfo(AMT_TOS, 0);
    ...
}

In this commit the only caller is amt_send_membership_query(). It passes
inet_dsfield_to_dscp(AMT_TOS), so both families route the same way for now.

The commit message says the Multicast Data and Membership Update will go
through this helper later. Later in the series, amt_send_multicast_data()
calls:

    amt_udp_xmit(..., tunnel->source_port, 0, dst)

Over IPv4, Multicast Data is routed with DSCP 0, as it was before the
series. Over IPv6, the dst comes from amt_route6() with AMT_TOS, and the 0
is ignored.

A DSCP-keyed policy rule (ip rule ... dsfield) would then match IPv6
Multicast Data but not IPv4 Multicast Data, even though both carry AMT_TOS
on the wire.

Could the IPv6 path pass dscp through to amt_route6(), or could the
parameter be dropped so that both families route the same way?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202043200.286260-1-omar%40blockcast.net
