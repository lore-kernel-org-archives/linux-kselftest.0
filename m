Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952601;
	b=CskvudnRmjP4VyJJ2jf0iHL5kf4mM6+L/uibe48QMRZ8Boi76UdK7eIYLDL8GMZLRZxx
	 NUxMEfNHdf33i0Dejh09/UdqoKNj07xktwyUxxfsTXtxP8gyDlb5o7cmFfDnyPovGZ3Hv
	 iYZltFE/zXJ+MRSswiiS2aYSkbh5WD8kDxabSZtJXM8RsOtWoYRZMvAYFzkDDUt7Q5Cbk
	 ZnObfW5S9ZCz4Rv20aPViF5ptSFzqzJZQavDae0U85PBbca7LwEe3slazQN/fbUKRDRsm
	 3u0Pl1vxtojsK4Rdha+URioY3KTYBd4TKPnMCqc2Rvlq6P8TAJbejdf9X6IYTOG4mkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952601;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u4nKHKRBuw7n1pRCKjSOeGAzqGyxwDrbXOskY6mqGaE=;
	b=IN9mXbTz4ROnH4QjJ0E64/lPDBpUIl+yzyiiTW4xlMX8hSwKuEDAEjmRPzbm/Cyc7tiv
	 rUs++MLocq4NDaH4Zc+Wvi/wtBeNxSke4mewINdYNABjMmx8Nu27YzoStn1FV021b4aAY
	 7WNr1mcbHFDFRHLMySPd6FQ+gJEAyAGtj5FWsUYUOivwwlsPjIReZjKrkyDleqBAisOWS
	 6pe2HvMuum/9u7Hepj07+Bkk3lG0estoFdnJIaFiFNl/qF8jFUuvAeTAz3FyqW5P77erd
	 SlI1a4Okl6d93rOwU/V1+WtUfMFS45I+D+wrIJmqK0HyUFEdottWAloOEcJV3mBu+ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+NZ02eS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5776F606A329;
	Fri, 11 Dec 2026 01:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+NZ02eS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01D5A1F0093B;
	Fri, 11 Dec 2026 01:29:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796952601;
	bh=u4nKHKRBuw7n1pRCKjSOeGAzqGyxwDrbXOskY6mqGaE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=C+NZ02eSf1C49w9+gE5Yol5Ak+BnRKMXTjFcy4ocM6gibFwVXE9npxKV6omomY8Dm
	 eUC81Q5grNeFdMeDriXVp5yXP4C/5EF0dbYJSNTHB7Wr8gtFCo08MW72SEUjXdTeex
	 1zFIj/S8jz7zgThALyLHOdqWNCpwtRk0MBSJWkUmvhTzTEviDvUYUP0c15gNxm8He4
	 bdVPDSnCCTCg5/bThVNjCkO/AjqbAPcmKflNgrLMOItdvibsAN2vFviB0WRD4bvhTt
	 XxPQbyvUu2sIoapZQbq9XgDeh7AGsLewUiFz9Ww7edC68rvpBwLeUnQiXSqPc8Jk14
	 Ekwd8e8ADLflQ==
Subject: Re: [PATCH net-next 1/2] net: do not skip addresses when the dumped
 device is gone
From: netdev-bot+sashiko@kernel.org
To: yuyanghuang@google.com
Cc: davem@davemloft.net, dsahern@kernel.org, edumazet@kernel.org,
 idosch@nvidia.com, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 horms@kernel.org, willemb@google.com, linux-kselftest@vger.kernel.org,
 netdev@vger.kernel.org
Date: Fri, 11 Dec 2026 01:29:59 +0000
Message-ID: <179695259953.3148.10266089508851948200@kernel.org>
In-Reply-To: <20261209072757.564319-2-yuyanghuang@google.com>
References: <20261209072757.564319-2-yuyanghuang@google.com>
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

- [Medium] The new reset in inet_dump_addr() and inet6_dump_addr()
  decides whether the device has changed by comparing ifindex values…
- [Low] The commit fixes a user-visible loss of entries in RTM_GETADDR
  and RTM_GETMULTICAST dumps (IPv4 and IPv6) and in IPv6 RTM_GETANYCAST…

--

net: do not skip addresses when the dumped device is gone

inet_dump_addr() and inet6_dump_addr() resume dumps from ctx->ifindex and
ctx->ip_idx. If the device the dump stopped at is unregistered, the
leftover ip_idx used to be applied to the next device. This patch resets
ctx->ip_idx when the loop reaches a device whose ifindex differs from the
one saved at the start of the round.

Link: https://lore.kernel.org/netdev/178901169340.219967.5720246601361596190@kernel.org/

> Link: https://lore.kernel.org/netdev/178901169340.219967.5720246601361596190@kernel.org/
> Signed-off-by: Yuyang Huang <yuyanghuang@google.com>

[Severity: Low]
This patch fixes entries that go missing from RTM_GETADDR,
RTM_GETMULTICAST and RTM_GETANYCAST dumps, but it has no Fixes: tag.

The per-device reset of the index was removed when these loops were
converted to for_each_netdev_dump():

  cdb2f80f1c10 ("inet: use xa_array iterator to implement inet_dump_ifaddr()")
  9cc4cc329d30 ("ipv6: use xa_array iterator to implement inet6_dump_addr()")

Both commits deleted this reset:

	if (h > s_h || idx > s_idx)
		s_ip_idx = 0;

Could Fixes: tags for these two commits be added? Stable trees that carry
them (v6.9 and later) would then pick up this fix.

[ ... ]

> diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
> index 0c4f0a0ad4517..28870650f928d 100644
> --- a/net/ipv6/addrconf.c
> +++ b/net/ipv6/addrconf.c

[ ... ]

> @@ -5528,7 +5529,13 @@ static int inet6_dump_addr(struct sk_buff *skb, struct netlink_callback *cb,
>  	}
>  
>  	cb->seq = inet6_base_seq(tgt_net);
> +	s_ifindex = ctx->ifindex;
>  	for_each_netdev_dump(tgt_net, dev, ctx->ifindex) {
> +		/* The device the dump stopped at is gone, do not
> +		 * skip entries of the next one.
> +		 */
> +		if (dev->ifindex != s_ifindex)
> +			ctx->ip_idx = 0;

[Severity: Medium]
Does comparing only ifindex values catch every case where the device has
changed? The commit message says:

  When the loop reaches a device other than the one the dump stopped at,
  reset ctx->ip_idx.

Here is a sequence where a different device sits at the same index. A
round ends partway through device A at ifindex K, with ctx->ip_idx = M.
Before the next recvmsg(), A is unregistered, and unlist_netdevice()
frees slot K right away:

net/core/dev.c:unlist_netdevice() {
    ...
	xa_erase(&net->dev_by_index, dev->ifindex);
    ...
}

A new device B can then take index K. One way is "ip link add ... index
K", which goes through dev_index_reserve():

	err = xa_insert(&net->dev_by_index, ifindex, NULL, GFP_KERNEL);

Another way is moving a device that already has ifindex K into the netns.

In the next round xa_find() returns B at K. Because dev->ifindex ==
s_ifindex, ctx->ip_idx stays at M. in6_dump_addrs() then skips the first
M entries of B, which is the same loss this patch fixes. The new check in
inet_dump_addr() in net/ipv4/devinet.c behaves the same way.

The IPv4 dumps and IPv6 RTM_GETADDR still get NLM_F_DUMP_INTR from the
dev_base_seq change.

IPv6 RTM_GETMULTICAST and RTM_GETANYCAST are different. The
MULTICAST_ADDR and ANYCAST_ADDR loops in in6_dump_addrs() never call
nl_dump_check_consistent():

	case MULTICAST_ADDR:
		...
			if (ip_idx < *s_ip_idx)
				continue;
			err = inet6_fill_ifmcaddr(skb, ifmca, fillargs);
			if (err < 0)
				break;
		}

As a result, cb->prev_seq stays 0 and nothing sets NLM_F_DUMP_INTR. Is the
silent loss described in the commit message still reachable this way,
through ifindex reuse?

dev_mc_dump(), which this patch says it mirrors, uses the same ifindex
test. However, it calls nl_dump_check_consistent() at the end of every
round, so the same case is at least flagged there.

Would it make sense to also add nl_dump_check_consistent() calls to the
IPv6 MULTICAST_ADDR and ANYCAST_ADDR loops, or an end-of-round check like
the one in dev_mc_dump()? The reused-ifindex case would then set
NLM_F_DUMP_INTR.

>  		idev = __in6_dev_get(dev);
>  		if (!idev)
>  			continue;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209072757.564319-1-yuyanghuang%40google.com
