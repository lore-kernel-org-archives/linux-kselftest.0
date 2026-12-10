Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867127;
	b=H3JzVvkBxbZNsvAxhbjTKEgtmWqinuzgIDJ4uJ7E2NrlvMBWomV1yjFQKigebh5skuA9
	 TN2pSN4QRDPVmhRLa3Yqv16nPPt7YiEnEETbsAMwMBNi1HbaSWjofYDzFbEiuuqt0+tvB
	 zP/8z06olcCywHTVBVaRN52U10PGK3yGzMqsALigAMPe4bdevQhLPxir+FNrC/1BnDviE
	 nIsYpobs8xIJ15XFUbivieDjcdTfVD09QWRwWRunQfmlPNbcqkB1mBhZEYT50mqUwrSh4
	 9OY6bT0xDrHV7+sd7p/Ya5jX0lMrqzJB4MGopcrY3DAVME9Yz7UX1KhOgPnIhOFtcVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867127;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DPJjx8Qrildz5yGICx8qN2lazc1a/xxiGJPMou3rexw=;
	b=0Em8tFdMqO3gN7eK1bBOEdaLcsJuxCtXehLthsjzR4rSWBxzUcZoLlK4qPo+6MQgTIW9
	 PXx03FZRrJueGkFb7KCe4ixsz8G94We+j7NnCrck9O4p3u6UDT8snAkI0C9ZU2jyDX0SL
	 +yUm/fwttn/4WfE0YH0rO3PvR9pZQau+XpVQSjvZuzNKeDc2OSwcLbMdDjCYE2Fy1AIS0
	 YPYvP9a/FBjKrt7SJ/yAWjSFGhAheFlYr8U4JTY8H/w3EzdJSOcoSJQp9ig60ofTROHfZ
	 nF6wnexAMq8UslKyAYLmM8vF6a3fbzGdkdjkTd1aOz/RXCY4KbGLJyfkd5a3B08r4Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="QF7C/vFW";
	arc=none smtp.remote-ip=91.218.175.4
Received: from mta0.migadu.com (out-4.mta0.migadu.com [91.218.175.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0369C606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 01:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0369C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QF7C/vFW
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xmlnBL9Zwzu0VK2bsEJnOP5xxWGb0I0MYy0jCSoHOqE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796867124; v=1; x=1797471924;
 b=QF7C/vFWYL86d4M6zYF5NzmvnfhmU0LmH6HiL9EC2xj4YsSfV3BX0tNvBIqwZ1OO2PP8Lqn4
 sUxfocQuSg9rYwaViM5Jcm84S6dBVx1hqi1x3TPWLtst7eoY8LzEbVaILNcx2QOCvIq3QRC8ocl
 n7v7LkN7U/PhSzI9/PhZbF+U=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 6318354513ad4296;
	Thu, 10 Dec 2026 01:45:22 +0000
X-Mizu-Trace-ID: 6318354513ad4296
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 09:45:09 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	David Ahern <dsahern@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-kselftest@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net-next 1/2] net: do not skip addresses when the dumped
 device is gone
Message-ID: <axoEJdSqM3DQEAMe@fedora>
References: <20261209072757.564319-1-yuyanghuang@google.com>
 <20261209072757.564319-2-yuyanghuang@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209072757.564319-2-yuyanghuang@google.com>

On Wed, Dec 09, 2026 at 04:27:56PM +0900, Yuyang Huang wrote:
> inet_dump_addr() and inet6_dump_addr() resume multi-part dumps from
> ctx->ifindex and ctx->ip_idx, the entry index on that device. If a
> round ends mid-device and that device is unregistered before the next
> recvmsg(), for_each_netdev_dump() moves to the next device. Because
> ctx->ip_idx is kept, the dump skips the first ip_idx entries of that
> unrelated device. If that device has ip_idx entries or fewer, the dump
> skips all of them.
> 
> This affects RTM_GETADDR and RTM_GETMULTICAST for IPv4 and IPv6, and
> IPv6 RTM_GETANYCAST. The dump is flagged with NLM_F_DUMP_INTR except
> for IPv6 RTM_GETMULTICAST and RTM_GETANYCAST, where the loss is silent.
> 
> When the loop reaches a device other than the one the dump stopped at,
> reset ctx->ip_idx. This mirrors dev_mc_dump() in commit ebff14be20c3
> ("net: add AF_PACKET multicast dumps").
> 
> Sashiko AI review found this pattern in the AF_PACKET multicast dump.
> Code inspection then found it here. Reproduced in virtme-ng: device A
> had 2000 IPv4 addresses. Deleting A after the first round of an
> RTM_GETADDR dump made the next device return 0 of 3 addresses. With
> IPv6 RTM_GETMULTICAST, it returned 0 of 2 groups without
> NLM_F_DUMP_INTR. With this patch, all entries are returned.
> 
> Link: https://lore.kernel.org/netdev/178901169340.219967.5720246601361596190@kernel.org/
> Signed-off-by: Yuyang Huang <yuyanghuang@google.com>
> ---
>  net/ipv4/devinet.c  | 7 +++++++
>  net/ipv6/addrconf.c | 7 +++++++
>  2 files changed, 14 insertions(+)
> 
> diff --git a/net/ipv4/devinet.c b/net/ipv4/devinet.c
> index 1e9d988849c9..ab56ef5ee569 100644
> --- a/net/ipv4/devinet.c
> +++ b/net/ipv4/devinet.c
> @@ -1933,6 +1933,7 @@ static int inet_dump_addr(struct sk_buff *skb, struct netlink_callback *cb,
>  		int ip_idx;
>  	} *ctx = (void *)cb->ctx;
>  	struct in_device *in_dev;
> +	unsigned long s_ifindex;
>  	struct net_device *dev;
>  	int err = 0;
>  
> @@ -1960,7 +1961,13 @@ static int inet_dump_addr(struct sk_buff *skb, struct netlink_callback *cb,
>  
>  	cb->seq = inet_base_seq(tgt_net);
>  
> +	s_ifindex = ctx->ifindex;
>  	for_each_netdev_dump(tgt_net, dev, ctx->ifindex) {
> +		/* The device the dump stopped at is gone, do not
> +		 * skip entries of the next one.
> +		 */
> +		if (dev->ifindex != s_ifindex)
> +			ctx->ip_idx = 0;
>  		in_dev = __in_dev_get_rcu(dev);
>  		if (!in_dev)
>  			continue;
> diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
> index 0c4f0a0ad451..28870650f928 100644
> --- a/net/ipv6/addrconf.c
> +++ b/net/ipv6/addrconf.c
> @@ -5500,6 +5500,7 @@ static int inet6_dump_addr(struct sk_buff *skb, struct netlink_callback *cb,
>  		unsigned long ifindex;
>  		int ip_idx;
>  	} *ctx = (void *)cb->ctx;
> +	unsigned long s_ifindex;
>  	struct net_device *dev;
>  	struct inet6_dev *idev;
>  	int err = 0;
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
>  		idev = __in6_dev_get(dev);
>  		if (!idev)
>  			continue;
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
