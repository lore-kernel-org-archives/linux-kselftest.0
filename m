Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380446;
	b=TFvqX1EgC4JdJ7UE0oOhbJOdupST5TIGsRUiAZzhX12ywgDQelrHktvKFmN286s2Y6xX
	 f99srcRTGWHy4Q284VHUL1scXmWEyvG//dmj8M4FFEYMlSJUZl3QJIMKenWuDnqZipHS1
	 TyOEZ4d2xoMJH3OmPhsMH6CdBxYNIkBPIS8kyh/Xv2dpcihPpWIANFmMnwGUKw27q+JYm
	 t6HF12x66qd09q7CfOHn8epFvBLT1wDSzv7LFv6CSm5vtQ1BknZFDvPn/AvB56gFBlLFH
	 ycN+7A1rKdNRVbwFKrE7q0BUpCqawpRYp/IANV5yjvosdsb8srbSSpjlgXNrXgqMIQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380446;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dAFkeNQ9e3RyiL0GmklOsZQh26+0wLVkJGj3/28sd8s=;
	b=G9NXOR/Z2gW76bP0e7CPUL0FgyzR4U2JJAo95vqJKBGlVZ4cLVO+O9g7tntNqioGZ9t7
	 dsQITEottAtEhajG0q+lzeT1RsUitIAbTcnSrTz4N904tCQeNaX2+l+GpN4ae51/9xj2y
	 wmEi1uO9c7kQkwblrU2akGpi8N9MXcwJ8pKs/DDd8S15zwCd0DLsQWM6U8su/S6lunA+V
	 i7BGj8zYbU7GsGdP/1pta2zmAoO/KINr+e5scfvG4hf4hKjV3oboqDoCm7m0+HySuhAwv
	 DCbDB1+JrxBmkLmJwwXpVnSiM0Y3LGgQwf2z7mERg8Rnb1NpDyrCE3YSUSExLhxCLCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWGfb413;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91298606A31F;
	Wed, 16 Dec 2026 00:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWGfb413
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A9761F00936;
	Wed, 16 Dec 2026 00:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380446;
	bh=dAFkeNQ9e3RyiL0GmklOsZQh26+0wLVkJGj3/28sd8s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XWGfb413XxhAchZaZromA2C6Epf/YR8grDDKfEvjsbADL53J40feGsAVGOdxEsp/o
	 XHaqTv7yIy43+pG9d3XLoAPFEXOg1w2mgX0I9WFtlQeuFfd7CVnq7Dd/auUs1YkQr4
	 CD7llVJZRXYlkfI7A/NMezm5xZKYUBxv1U6b7qPpebANGtBlWbAa7KLtdgBlVOLjBU
	 Y9UQDYDSkl77WuCLwgJh5HS21azFDTLjS9a+xYb0s61iSQyJ0/gLYDN9rZA6VEzho4
	 G4WxojDcByf5Hs76ujz0TMgt6vMe38aEf/myN974uD8nYNZtaDjtqlDaq4qrkpXKML
	 bQEyNvwX05RyA==
Subject:
 Re: [PATCH net-next 1/2] ip_tunnel: add a dst cache to the ip6 lwtunnel state
From: netdev-bot+sashiko@kernel.org
To: vjardin@free.fr
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Wed, 16 Dec 2026 00:20:45 +0000
Message-ID: <179738044505.3136.17167988231965990085@kernel.org>
In-Reply-To: <20261213-vj_ip6_tun_dst_cache_v1-v1-1-46cc060776f6@free.fr>
References: <20261213-vj_ip6_tun_dst_cache_v1-v1-1-46cc060776f6@free.fr>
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

Critical: 0 · High: 1 (1) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: ip6_dst_ops UAF in netns exit via LWTUNNEL_ENCAP_IP6
  dst_cache
- [Medium] The commit message describes only half of the patch.
- [Medium] In udp_tunnel6_dst_lookup() (net/ipv6/ip6_udp_tunnel.c), the
  new check runs only before an entry is stored (lines 201-203).

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  documents the hazard and guards against it only for IPv6, so the IPv4…

--

ip_tunnel: add a dst cache to the ip6 lwtunnel state

The patch allocates a per-CPU dst_cache in ip6_tun_build_state() for
"encap ip6" lwtunnel states and wires up ip_tun_destroy_state() as the
destroy hook. Metadata-mode UDP tunnels can then reuse cached IPv6 underlay
routes. It also adds udp_tunnel6_dst_cacheable(), which limits which routes
udp_tunnel6_dst_lookup() stores in the lwt state's cache.

> It'll improve performance. Currrent, thec ost of the route to the
> remote, for each packet is: O(R + L + A), where:

[ ... ]

> Thanks to the cache, it becomes O(1): a per-CPU pointer and the check
> that its route is valid

[Severity: Medium]
The commit message covers the cache allocation but not the new
udp_tunnel6_dst_cacheable() filter in net/ipv6/ip6_udp_tunnel.c. That
filter refuses to store into the lwt state's cache when:

  - the skb's route device is not the transmitting device (tc/BPF redirect)
  - the tunnel's underlay netns (vxlan->net, geneve->net, bareudp->net)
    differs from dev_net(dev)
  - the underlay route has its own lwtstate
  - the underlay route is an xfrm bundle

In those cases every packet still goes through ip6_dst_lookup_flow(). The
O(1) claim therefore only holds for same-netns, non-IPsec, non-lwt
underlays.

Could the message describe the filter and the lifetime reasoning behind
it? That reasoning is that IPv6 dst_ops are per-netns, and states could pin
each other through lwtstate or bundle references.

The message also leaves out a change users can see. Before this patch,
each IPv6 lwt packet was looked up with its own fl6_sport. Now one per-CPU
cached rt6_info is reused for all flows that use the state.

With net.ipv6.fib_multipath_hash_policy=1, rt6_multipath_hash() uses
fl6->fl6_sport. ECMP spreading of vxlan/geneve/bareudp traffic would then
become per-CPU sticky. IPv4 lwt already behaves this way, but it is new for
IPv6. Would it be worth noting this in the commit message?

There are also typos in "Currrent, thec ost". Are there measurements that
could back the performance claim?

> diff --git a/net/ipv6/ip6_udp_tunnel.c b/net/ipv6/ip6_udp_tunnel.c
> index 32525a051a6f0..0fd0a99383bc0 100644
> --- a/net/ipv6/ip6_udp_tunnel.c
> +++ b/net/ipv6/ip6_udp_tunnel.c
> @@ -113,6 +113,31 @@ void udp_tunnel6_xmit_skb(struct dst_entry *dst, struct sock *sk,
>  }
>  EXPORT_SYMBOL_GPL(udp_tunnel6_xmit_skb);
>  
> +#ifdef CONFIG_DST_CACHE
> +/* The dst cache of a lightweight tunnel state lives as long as a dst of the
> + * route of that state. It only takes a route of the netns of the state, the
> + * one of the device when the state is on a route to the device: another
> + * netns may be freed before. And a route that keeps nothing: with a state or
> + * a bundle, two states could keep each other.
> + */
> +static bool udp_tunnel6_dst_cacheable(const struct sk_buff *skb,
> +				      const struct net_device *dev,
> +				      const struct net *net,
> +				      const struct dst_entry *dst,
> +				      const struct dst_cache *dst_cache)
> +{
> +	const struct dst_entry *orig = skb_dst(skb);
> +
> +	if (!orig || !orig->lwtstate ||
> +	    orig->lwtstate->type != LWTUNNEL_ENCAP_IP6 ||
> +	    dst_cache != &lwt_tun_info(orig->lwtstate)->dst_cache)
> +		return true;
> +
> +	return dst_dev(orig) == dev && net_eq(net, dev_net(dev)) &&
> +	       !dst->lwtstate && !dst_xfrm(dst);

[Severity: High]
This isn't a bug introduced by this patch, but the IPv4 path seems to have
the same problem. The comment above says a route that carries a state or a
bundle must not be cached because "two states could keep each other". The
guard enforces this only for IPv6. Does the IPv4 "encap ip" state have the
same reference cycle?

ip_tun_build_state() allocates the same ip_tunnel_info::dst_cache, and only
ip_tun_destroy_state() releases it. Three places fill it without any
lwtstate, xfrm or device check: udp_tunnel_dst_lookup(),
ip_md_tunnel_xmit(), and the md path of ip_tunnel_xmit().

net/ipv4/udp_tunnel_core.c:udp_tunnel_dst_lookup() {
    ...
#ifdef CONFIG_DST_CACHE
	if (dst_cache)
		dst_cache_set_ip4(dst_cache, &rt->dst, fl4.saddr);
#endif
    ...
}

ip_tunnel_dst_cache_usable() only checks skb->mark and
IP_TUNNEL_NOCACHE_BIT.

Take two collect_md devices, bu0 and bu1, in the same netns, with these
routes:

  R_A: X encap ip dst Y dev bu0   (state A)
  R_B: Y encap ip dst X dev bu1   (state B)

Sending one packet to X gives:

bu0: udp_tunnel_dst_lookup(Y)
  -> gets an R_B rtable (dev bu1 != bu0, so no ELOOP)
  -> dst_cache_set_ip4() holds it in A's cache
     (rt_set_nexthop() did rt->dst.lwtstate = lwtstate_get(B))

output via R_B to bu1: udp_tunnel_dst_lookup(X)
  -> gets an R_A rtable (dev bu0 != bu1)
  -> dst_cache_set_ip4() holds it in B's cache, and that rtable holds A

When the routes and devices are deleted, rt_fibinfo_free_cpus() and
dst_dev_put() only move dst->dev to blackhole_netdev and drop the FIB's
own references. Nothing drops the lwtstate or dst_cache references.

Wouldn't the two lwtstates, their per-CPU dst_cache areas and the rtables
then leak permanently? This only needs CAP_NET_ADMIN in a user-owned netns,
so an unprivileged user could repeat it.

Should the lwtstate/xfrm part of this rule also apply to the IPv4 lwt
path? That could go in the shared ip_tunnel_dst_cache_usable() or in an
equivalent check. The netns part of the reasoning doesn't carry over to
IPv4, since ipv4_dst_ops is global, but the reference loop part does.

> +}
> +#endif
> +

[ ... ]

> @@ -173,7 +198,8 @@ struct dst_entry *udp_tunnel6_dst_lookup(struct sk_buff *skb,
>  		return ERR_PTR(-ELOOP);
>  	}
>  #ifdef CONFIG_DST_CACHE
> -	if (dst_cache)
> +	if (dst_cache &&
> +	    udp_tunnel6_dst_cacheable(skb, dev, net, dst, dst_cache))
>  		dst_cache_set_ip6(dst_cache, dst, &fl6.saddr);

[Severity: High]
Can caching counted IPv6 routes in the lwt state lead to a
use-after-free during netns teardown?

With this patch, udp_tunnel6_dst_lookup() can store an rt6_info in
tun_info->dst_cache. That route can be counted against
net->ipv6.ip6_dst_ops. One example is an exception route from
ip6_rt_cache_alloc(), created after a PMTU update or an ICMPv6
redirect.

The cached reference is dropped only when the lwtstate itself is
freed:

  ip_tun_destroy_state()
    -> dst_cache_destroy()
    -> dst_release()
    -> dst_count_dec()

The lwtstate is normally freed from dst_destroy() of a route that
carries it. dst_release() defers that work to dst_destroy_rcu() via
call_rcu_hurry(). Only metadata dsts of type METADATA_IP_TUNNEL get a
synchronous dst_cache_reset_now() in dst_release().

In cleanup_net(), ops_exit_list() runs the exit hooks of pernet
subsystems registered after ip6_route_net_ops, and only then runs
ip6_route_net_exit(). Suppose one of those hooks drops the last
reference to the lwt route, for example:

  nf_tables_exit_net()
    -> nf_flow_table_free()
    -> flow_offload_free()
    -> dst_release()

The lwtstate destruction is then queued to RCU. Next,
ip6_route_net_exit() calls dst_entries_destroy() on
net->ipv6.ip6_dst_ops, with no rcu_barrier() in between. When
dst_destroy_rcu() finally runs, dst_count_dec() on the cached dst
reaches percpu_counter_add_batch() on the freed pcpuc_entries.

This is the same failure mode that was already fixed for
METADATA_IP_TUNNEL dsts. IPv4 "encap ip" states avoid it only because
ipv4_dst_ops is global and never destroyed. The netns check in
udp_tunnel6_dst_cacheable() doesn't help either, because the cached
route belongs to the state's own netns. Reaching this needs
CAP_NET_ADMIN in the netns, which a user-owned netns provides.

How do you want to handle this? One option is for dst_release() to
drain the lwt state's cache synchronously, as it already does for
METADATA_IP_TUNNEL dsts. Another is for IPv6 teardown to flush these
caches before dst_entries_destroy() runs. Or is there a reason the
cached dst can't outlive ip6_route_net_exit() that I'm missing?

[Severity: Medium]
The new check runs only before a store. The read at the top of
udp_tunnel6_dst_lookup() is unchanged. It returns any cached dst, and it
does so before the circular route check:

net/ipv6/ip6_udp_tunnel.c:udp_tunnel6_dst_lookup() {
    ...
#ifdef CONFIG_DST_CACHE
	if (dst_cache) {
		dst = dst_cache_get_ip6(dst_cache, saddr);
		if (dst)
			return dst;
	}
#endif
    ...
}

Before this patch, dst_cache_get_ip6() always returned NULL for "encap
ip6" states. Now ip6_tun_build_state() allocates a real cache. Can a
device that the guard won't let store still read what another device
stored?

For example:

1. collect_md geneve0, whose underlay netns matches its own, transmits an
   skb on a route "encap ip6 ... dev geneve0". This fills the state's cache
   with a route looked up in geneve0's netns, socket and oif.

2. tc mirred or bpf_redirect on geneve0 sends later skbs to another
   collect_md device, geneve1. Those skbs keep the same skb_dst and
   lwtstate, and geneve1 has a different underlay netns, bound socket or
   oif.

3. geneve1 hits the cache and transmits with geneve0's route. It never
   runs its own ip6_dst_lookup_flow() in geneve->net.

The dst_dev(orig) == dev and net_eq(net, dev_net(dev)) conditions suggest
the redirect case was considered. Should the same checks also gate the
dst_cache_get_ip6() read? IPv4 "encap ip" states already behave this way,
but it is new for IPv6 lwt traffic.

>  #endif
>  	*saddr = fl6.saddr;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-vj_ip6_tun_dst_cache_v1-v1-0-46cc060776f6%40free.fr
