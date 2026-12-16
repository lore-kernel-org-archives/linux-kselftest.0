Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424531;
	b=tzxkwqWewvfgwPxs3uCJvl6Eep6c5oWlYWJRw1SKPbM39DSMdNEd10RjvXqIRTpl7TWF
	 ITVx4AHnvVUQA3RkO6ebchIUp6ealcKtWhdG9dOaydKic7/bZhqrPdcq7vVa/7ALIR46E
	 9x7Bw32juJD3gzWlOSUuibFwxcasau8vEActyD00qB9nn23aZhpAVyJ4lI+QqIRwpcODJ
	 w8XjSR/OZrKjSu/3rbGyIdSs2HkPJ2bqRDsz/h3iTpAA+Co8bI9SbilDcpNMzOqfMaWD/
	 xj4C0JtERvVvABc05BuYBJyq+poz1r3HbxIv9OnixEYqCUhnficEOClPMDjrrq/RxrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424531;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aNi6sFYS+jAeqsRq8CeB82t7KM+Zt7xu0zdeZ95hGUA=;
	b=E12SVbZrVIS8Gshlq88Pp1XG6xyK5N8+yVfQfNw3Y3r1O8IQXzLjGQjv5aozhR96Qm05
	 KefW/zDBqawq5Z8ZlvRJc1Csm4S23x+AldPYYeXZvv/knJIMsRDzOezaQlVXontwG3KqY
	 Rr0T8seBJH0MeUIcrZMP9UOlZHBI3ZzKpUeZ4gv9IITazCOWmarRoq+JFJLT0/jho6zGy
	 RdcbZ/jh78Uo3VUVAIkvxUY1IO3dgjzqUZfIZvJmtlDBA8DaBg9Bv6eZVn9aYKxjcTPLj
	 fX4EQ4E1Q7rvGMekeW1ZiOeoueswcpNQo3IRsKksKRL79S+fGQRd9cvS0Gfri94JXRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cltuaK+8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48810606A31D;
	Wed, 16 Dec 2026 12:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cltuaK+8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DB811F00936;
	Wed, 16 Dec 2026 12:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424530;
	bh=aNi6sFYS+jAeqsRq8CeB82t7KM+Zt7xu0zdeZ95hGUA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cltuaK+8n8LL2p/QgSMcvTrvbrCNKLzUkOg2vgdWlA9aoDSpg9EYlE9QYefxUQtBY
	 R8fvjpEzwdgT5mDrNm+n6FOQe5CNzK4NmGx6Kt5qYpCHv9hepQNjKZoXS2mGRjUq1G
	 8hIXkAj3+gZZj6P7jDMD5Yj4AWglzZulF9283+KbUIuPGyy9/nw4usBJD5Lba78O9k
	 H90JKsoji6Xot9lFFkZpD3qemuXuJ7eQKpTzOnRcpaJ0uuVIhNSp9kEQP0jJgqjrRa
	 PtLv3NK2qN/NNMg/zy8jpoK2huofEVeHahSVf6QYv5z20Umar6n61/3nNuTx9iIg9e
	 GjhIEQw8ly70w==
Subject: Re: [PATCH net 1/2] udp_tunnel: do not cache a route of another netns
 in tunnel metadata
From: netdev-bot+sashiko@kernel.org
To: vjardin@free.fr
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Wed, 16 Dec 2026 12:35:29 +0000
Message-ID: <179742452967.3136.17913905687835436202@kernel.org>
In-Reply-To: <20261213-vj_udp_tunnel6_md_cache_netns_v1-v1-1-99ce1c07e215@free.fr>
References: <20261213-vj_udp_tunnel6_md_cache_netns_v1-v1-1-99ce1c07e215@free.fr>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix only covers IPv6.
- [High] The new udp_tunnel6_dst_cache_usable() skips the check whenever
  net_eq(net, dev_net(dev)).
- [Low] The kernel-doc of udp_tunnel6_dst_lookup() in
  net/ipv6/ip6_udp_tunnel.c conflicts with the new code.

--

udp_tunnel: do not cache a route of another netns in tunnel metadata

This commit adds udp_tunnel6_dst_cache_usable() and changes
udp_tunnel6_dst_lookup() to skip the dst_cache in two cases: when the cache
is the one embedded in the skb's tunnel metadata, and when the link netns is
neither the device's netns nor init_net. The goal is to stop tunnel metadata
from keeping an IPv6 route whose dst_ops live in a link netns that can be
freed first.

> diff --git a/net/ipv6/ip6_udp_tunnel.c b/net/ipv6/ip6_udp_tunnel.c
> index 32525a051a6f0..7e6d6d3a63ffc 100644
> --- a/net/ipv6/ip6_udp_tunnel.c
> +++ b/net/ipv6/ip6_udp_tunnel.c

[ ... ]

> @@ -113,6 +114,23 @@ void udp_tunnel6_xmit_skb(struct dst_entry *dst, struct sock *sk,
>  }
>  EXPORT_SYMBOL_GPL(udp_tunnel6_xmit_skb);
>  
> +#ifdef CONFIG_DST_CACHE
> +static bool udp_tunnel6_dst_cache_usable(const struct sk_buff *skb,
> +					 const struct net_device *dev,
> +					 const struct net *net,
> +					 const struct dst_cache *dst_cache)
> +{
> +	const struct ip_tunnel_info *info;
> +
> +	if (net_eq(net, dev_net(dev)) || net_eq(net, &init_net))
> +		return true;

[Severity: High]
Is dev_net(dev) the right netns to compare against here? The netns that
owns the metadata, and so info->dst_cache, does not have to be
dev_net(dev).

For example, macvlan_queue_xmit() passes the skb to its lower device
without scrubbing it or dropping its dst:

drivers/net/macvlan.c:macvlan_queue_xmit() {
    ...
	skb->dev = vlan->lowerdev;
	return dev_queue_xmit_accel(skb,
				    netdev_get_sb_channel(dev) ? dev : NULL);
}

Consider this setup:

  - a metadata-mode vxlan0 (or geneve) in netns A, with link netns A
  - a macvlan on top of vxlan0, moved to netns X
  - a tc filter in X doing tunnel_key set with an IPv6 remote, then
    mirred redirect to the macvlan

vxlan_xmit_one() sets dst_cache = &info->dst_cache and calls
udp_tunnel6_dst_lookup(skb, dev, vxlan->net, ...). Here
net == dev_net(dev) == A, so the helper returns true. An rt6_info from
netns A, with dst->ops == &A->ipv6.ip6_dst_ops, is then cached in metadata
owned by the tc action in X.

Deleting netns A tears down vxlan0 and the macvlan, but the action in X
survives. When it is deleted later,
dst_cache_destroy()->dst_release()->dst_destroy() reads dst->ops from the
freed struct net A.

Is that the same use-after-free this patch is trying to fix? The condition
that matters seems to be whether the netns owning the tun_info is the link
netns, and dev_net(dev) doesn't stand in for that.

> +
> +	info = skb_tunnel_info(skb);
> +
> +	return !info || dst_cache != &info->dst_cache;
> +}
> +#endif
> +
>  /**
>   *      udp_tunnel6_dst_lookup - perform route lookup on UDP tunnel
>   *      @skb: Packet for which lookup is done
> @@ -146,6 +164,9 @@ struct dst_entry *udp_tunnel6_dst_lookup(struct sk_buff *skb,
>  	struct flowi6 fl6;
>  
>  #ifdef CONFIG_DST_CACHE
> +	if (!udp_tunnel6_dst_cache_usable(skb, dev, net, dst_cache))
> +		dst_cache = NULL;
> +

[Severity: High]
Does the IPv4 path need the same treatment? udp_tunnel_dst_lookup() in
net/ipv4/udp_tunnel_core.c still reads and fills the metadata-owned cache
with no netns check:

net/ipv4/udp_tunnel_core.c:udp_tunnel_dst_lookup() {
    ...
	if (dst_cache) {
		rt = dst_cache_get_ip4(dst_cache, saddr);
    ...
	rt = ip_route_output_key(net, &fl4);
    ...
	if (dst_cache)
		dst_cache_set_ip4(dst_cache, &rt->dst, fl4.saddr);
    ...
}

vxlan_xmit_one(), geneve and bareudp all pass it &info->dst_cache with the
link netns (vxlan->net, geneve->net, bareudp->net), the same way they call
udp_tunnel6_dst_lookup().

The commit message says the problem is an IPv6 dst pointing into struct
net. An IPv4 dst can do the same once IPsec is involved.
fl4.flowi4_proto is IPPROTO_UDP, so ip_route_output_flow() calls
xfrm_lookup_route(). If a policy and SA in the link netns match, the
result is an xfrm bundle from xfrm_alloc_dst():

net/xfrm/xfrm_policy.c:xfrm_alloc_dst() {
    ...
		dst_ops = &net->xfrm.xfrm4_dst_ops;
    ...
}

xfrm4_fill_dst() puts the bundle on the uncached list with
rt_add_uncached_list(). rt_flush_dev() then moves the bundle's device
reference to blackhole_netdev, so cleanup_net() can free struct net while
the bundle is still in the tunnel metadata. When the metadata is released
later:

metadata_dst_free()
  dst_cache_destroy()
    dst_release()
      dst_destroy()
        dst->ops->destroy(dst)   <- ops inside the freed struct net

Wouldn't that produce the same KASAN report as in the commit message, but
with an IPv4 remote?

ip_md_tunnel_xmit() in net/ipv4/ip_tunnel.c follows the same pattern for
GRE/IPIP collect_md. It caches routes looked up in tunnel->net into
tun_info->dst_cache, and those IPPROTO_GRE/IPIP lookups also go through
xfrm.

udp_tunnel6_dst_cache_usable() is static in the IPv6 file, so none of
these IPv4 users can call it. Could this be a shared check used by both
address families and by ip_md_tunnel_xmit()?

>  	if (dst_cache) {
>  		dst = dst_cache_get_ip6(dst_cache, saddr);
>  		if (dst)

[Severity: Low]
This isn't a bug, but the kernel-doc for udp_tunnel6_dst_lookup() now
conflicts with the new check:

 *      @net: Network namespace of tunnel device
 ...
 *      @dst_cache: The dst cache to use for lookup

If @net really were the tunnel device's netns, net_eq(net, dev_net(dev))
would always be true and udp_tunnel6_dst_cache_usable() would never return
false. All current callers pass the link netns (vxlan->net, geneve->net,
bareudp->net).

Could the doc say that @net is the link netns, and that the given
dst_cache may be bypassed?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-vj_udp_tunnel6_md_cache_netns_v1-v1-0-99ce1c07e215%40free.fr
