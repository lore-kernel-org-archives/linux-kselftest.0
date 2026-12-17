Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511038;
	b=xiy67ycEGTDw0SRvy/Gj71WKXupbJJkD0tM6JPsHtHbUO4fsIUr8Ob2DBTAFdJ8M6cV4
	 3VUzCn079LtEd8HqLPYBWDtA8VeZ3wSCmIiV+z4CoOSWlSNMnKcdHJYxwvPTRVhTvXCyY
	 xZcdPrNwN53sHC6yjY5FsHWMicp/4nyWWqk+6AEznDSGVffa+dWxNsifBHtWJA9mR8tMt
	 fh8cg2ZFbE2hJFFpjU2n4z/bwyFhPw50QY93KHhATrrMW03voUb4m/1y9J50/IavfvdwI
	 3kHDZo2Ww1bU19HmKnF7yyLMs4vQj0wIQdzoSnO0ltUPI1vuLUM6lIku5wfwZhLUVdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511038;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=A0f0ctUGujAnAq21IHRuBEdBiidcjl2/XvndLrApsAA=;
	b=puk1voIIvlu1btqVwe3DtS/xZdNWxbIRsslWN3L+6+yxMbSIXvi+BP2p5diMcrGpd0S9
	 nWxBDbTy9d2SjMrnVvdlbuEYvkaf6qAHL+U4kOKn+OetPuhSfO8Pv6ajPeGfdbUUeiFzU
	 hr+9AowMO+ksDrkGAPdMIxgh6cEYQ1Qv7+aR73WNzmaX4YR36ZByb0Q4tHx44yPUKjlQN
	 JiJdUxeIT9B8iMDI2jAwp97qlNES9WFchvydyF6Dy9+8TCpr4LjhwBGFrvyabLE5Ye/0t
	 POLfn+SsQfx258aj69PshvuJd9og3WIOKnfoWJPfplfxZsbPKk45ofmgb4LScIr5VaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhOsnYQd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F373B606A31D;
	Thu, 17 Dec 2026 12:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhOsnYQd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D40E1F00936;
	Thu, 17 Dec 2026 12:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511037;
	bh=A0f0ctUGujAnAq21IHRuBEdBiidcjl2/XvndLrApsAA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jhOsnYQdfuwzEJ7Cj2u/fCd5zGr6InAIlNkZtjUpdq6RfHm3X/iy/PPLSuU7I6VmN
	 SNEBSz6CEg9PdbXSadbVe/PIwkGlVdYCkeMXredWlGmjbuc8bdAfTZY3CRKpIoWOO2
	 hMFAfxitfW3nJrH+qfsMmW5Vc37QPw8MRpFxLhDkIthm0FA1PUMgWBLkd2Mlq7apBx
	 XTRgPUQubZOsjWCNpXkPxF7P3bARYLYN3QnNIQGzXQcAPkYVZQ5qMMqtxRX70B8q2C
	 Jh6kRUOPlItbJmUASevEpEtPcDfz7hmOwqkby/rORPrWJ1EX1pwV7lbcL8wW56PEQS
	 m60dfheb/fTsw==
Subject: Re: [PATCH net-next v7 1/2] ipv6: Cache pmtu for all paths of a
 multipath route
From: netdev-bot+sashiko@kernel.org
To: deliran@verdict.gg
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 12:37:16 +0000
Message-ID: <179751103680.3147.11531654664156355952@kernel.org>
In-Reply-To: <20261214093428.38906-2-deliran@verdict.gg>
References: <20261214093428.38906-2-deliran@verdict.gg>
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

Critical: 0 · High: 1 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] ipv6: missing fdb_nh and family checks in
  rt6_nexthop_update_pmtu()
- [Medium] __ip6_rt_update_pmtu() used to have `if
  (!rt6_cache_allowed_for_pmtu(rt6)) { in-place update } else if (daddr)…
- [Medium] rt6_nh_update_pmtu() finds an existing exception on each
  nexthop or sibling through an RCU lookup (rt6_find_cached_rt()).

--

ipv6: Cache pmtu for all paths of a multipath route

This commit changes __ip6_rt_update_pmtu() so that a Packet Too Big
updates the PMTU on every path of a multipath route, covering both legacy
siblings and nexthop objects. On each path it either lowers the MTU of an
existing exception in place or creates a new exception, mirroring IPv4.

Link: https://lore.kernel.org/netdev/ad29493c-9e48-4a94-b327-e47af3a9d137@kernel.org/

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index 7abf78b623384..dca8f8f771e63 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -2919,12 +2919,64 @@ static bool rt6_cache_allowed_for_pmtu(const struct rt6_info *rt)

[ ... ]

> +static int rt6_nh_update_pmtu(struct fib6_nh *nh, void *_arg)
> +{
> +	struct rt6_pmtu_arg *arg = _arg;
> +	struct fib6_result *res;
> +	struct rt6_info *rt;
> +
> +	res = &arg->res;
> +	res->nh = nh;
> +	rt = rt6_find_cached_rt(res, arg->daddr, arg->saddr);
> +	if (rt) {
> +		/* Keep any gateway learned from a redirect. */
> +		if (arg->mtu < dst6_mtu(&rt->dst)) {
> +			rt6_do_update_pmtu(rt, arg->mtu);

[Severity: Medium]
Can this unlocked check-then-write race with a device MTU decrease?

rt6_find_cached_rt() finds the exception under RCU. The compare and
rt6_do_update_pmtu() then run without rt6_exception_lock. The MTU change
path does take that lock:

rt6_mtu_change()
  fib6_nh_mtu_change()
    spin_lock_bh(&rt6_exception_lock);
    rt6_exceptions_update_pmtu()
      dst_metric_set(&entry->dst, RTAX_MTU, mtu);

For example, take an exception at 1450, a PTB reporting 1400, and the
device MTU dropping to 1300 at the same time:

CPU0 (PTB)                          CPU1 (NETDEV_CHANGEMTU)
rt6_nh_update_pmtu()
  1400 < dst6_mtu() (1450)
                                    rt6_exceptions_update_pmtu()
                                      dst_metric_set(..., 1300)
  rt6_do_update_pmtu(rt, 1400)

The exception is left at 1400 on a device with a 1300 MTU. ip6_mtu()
returns the raw RTAX_MTU metric when it is set. Locally generated packets
of 1301 to 1400 bytes would then be dropped until the exception expires
(ip6_rt_mtu_expires, 10 minutes by default).

A concurrent PTB with a lower MTU can be lost in the same way. That case
recovers on the next PTB.

rt6_insert_exception() re-checks the MTU against fib6_mtu() under
rt6_exception_lock, because rt6_mtu_change() can lower it. The in-place
path here has no such check.

The held dst at the top of __ip6_rt_update_pmtu() already used this
unlocked pattern before this patch. This patch extends it to every
exception on every path of the route, including exceptions the caller
never held.

Should the in-place update be done under rt6_exception_lock with a
re-check?

> +			fib6_nh_update_exception(nh, res->f6i->fib6_src.plen,
> +						 rt);
> +		}
> +		return 0;
> +	}

[Severity: High]
Can this callback be handed a nexthop that is not an IPv6 gateway
nexthop at all?

rt6_nexthop_update_pmtu() only filters reject_nh. __ip6_rt_update_pmtu()
checks f6i->fib6_node before it walks the nexthop. After that check,
nothing keeps the nexthop's nh_info stable for this reader.

On the route delete side, fib6_purge_rt() unlinks the route from the
nexthop right away, without waiting for a grace period:

inet6_rtm_delroute()
  ip6_route_del()
    fib6_del()
      fib6_del_route()
        fib6_purge_rt()
          list_del_init(&rt->nh_list);

Once old->f6i_list is empty, fib6_check_nh_list() returns 0 early and
fib6_check_nexthop() is never called. replace_nexthop() then no longer
checks the new definition against IPv6 routes. A replace can publish
an FDB nexthop or an AF_INET nexthop through
rcu_assign_pointer(old->nh_info, newi). replace_nexthop_grp() can do
the same through old->nh_grp.

CPU0 (PTB, softirq)                 CPU1 (netlink)
__ip6_rt_update_pmtu()
  rcu_read_lock()
  f6i->fib6_node still set
                                    RTM_DELROUTE
                                      fib6_purge_rt()
                                    RTM_NEWNEXTHOP NLM_F_REPLACE
                                      replace_nexthop_single()
  nexthop_for_each_fib6_nh()
    rt6_nexthop_update_pmtu()
      reject_nh is false
      rt6_nh_update_pmtu()

For an FDB nexthop, fib6_nh_init() and nh_create_ipv4() leave
fib_nh_dev NULL. rt6_find_cached_rt() misses. When f6i->fib6_pmtu is
0, fib6_mtu() then calls __in6_dev_get(NULL). When fib6_pmtu is set
and is above the reported MTU, ip6_rt_cache_alloc() passes the NULL
device from ip6_rt_get_dev_rcu() to dev_net().

For an AF_INET nexthop, the nh_info union holds a struct fib_nh.
rt6_find_cached_rt() and rt6_insert_exception() would then read
rt6i_exception_bucket from whatever struct fib_nh stores at that
offset.

Before this patch the nexthop walk used fib6_nh_find_match(). It
compares nh->fib_nh_dev against the non-NULL dst_dev_rcu(dst) and
checks the gateway, so none of these nexthops could be selected.

RTM_DELROUTE and RTM_NEWNEXTHOP need only CAP_NET_ADMIN in the netns.
The PTB side runs in softirq from icmpv6_rcv(). This looks reachable
from an unprivileged user namespace, and it would crash the whole
host.

The comment above the callback already says a concurrent replace can
install a blackhole. Doesn't the same argument apply to FDB and IPv4
nexthops? Should rt6_nexthop_update_pmtu() also skip nexthops where
nhi->family != AF_INET6 or nhi->fdb_nh is set? Or does something else
keep these nexthops off a route that is still visible here?

[ ... ]

> @@ -2955,47 +3007,44 @@ static void __ip6_rt_update_pmtu(struct dst_entry *dst, const struct sock *sk,
>  		/* update rt6_ex->stamp for cache */
>  		if (rt6->rt6i_flags & RTF_CACHE)
>  			rt6_update_exception_stamp_rt(rt6);
> -	} else if (daddr) {
> -		struct fib6_result res = {};
> -		struct rt6_info *nrt6;
> -
> -		rcu_read_lock();
> -		res.f6i = rcu_dereference(rt6->from);
> -		if (!res.f6i)
> -			goto out_unlock;
> +	}
>  
> -		res.fib6_flags = res.f6i->fib6_flags;
> -		res.fib6_type = res.f6i->fib6_type;
> +	if (!daddr)
> +		return;
>  

[Severity: Medium]
Is the removal of the else here intended? It changes the behaviour for
RTF_CACHE dsts.

rt6_cache_allowed_for_pmtu() returns false for any RTF_CACHE dst. Before
this patch, an RTF_CACHE dst was only updated in place and never caused a
FIB exception to be created.

Now every RTF_CACHE dst that has from set also takes the exception
creation walk, keyed on iph->daddr or sk->sk_v6_daddr.

This shows up most for the uncached clone that ip6_pol_route() builds for
FLOWI_FLAG_KNOWN_NH lookups on gateway-less routes:

net/ipv6/route.c:ip6_pol_route() {
    ...
	} else if (unlikely((fl6->flowi6_flags & FLOWI_FLAG_KNOWN_NH) &&
			    !res.nh->fib_nh_gw_family)) {
		/* Create a RTF_CACHE clone which will not be
		 * owned by the fib6 tree.  It is for the special case where
		 * the daddr in the skb during the neighbor look-up is different
		 * from the fl6->daddr used to look-up route here.
		 */
		rt = ip6_rt_cache_alloc(&res, &fl6->daddr, NULL);
    ...
}

ip6_rt_cache_alloc()->ip6_rt_copy_init()->rt6_set_from() still sets
from on that clone. This path can be reached through raw IPV6_HDRINCL
sends, seg6_local End.X with nhaddr, nf_dup_ipv6/TEE and IPVS.

Suppose such a clone leaves through an ip6 tunnel. ip6_tnl_xmit() calls
skb_dst_update_pmtu_no_confirm(skb, mtu) on it, with iph pointing at the
inner header:

__ip6_rt_update_pmtu()
  rt6_nh_update_pmtu()
    rt6_find_cached_rt()       /* misses for iph->daddr */
    ip6_rt_cache_alloc(res, iph->daddr, ...)
    rt6_insert_exception()

Wouldn't this insert exceptions keyed by iph->daddr into the nexthop
bucket of the route that was looked up for fl6->daddr?

With raw HDRINCL, the user chooses iph->daddr independently of the
sendto() address. This also affects single-path routes, not just
multipath ones.

Each successful insert:

- calls fib6_update_sernum() under tb6_lock, which invalidates the cached
  dsts under that node
- adds the route to the gc list
- can evict legitimate exceptions through rt6_exception_remove_oldest()

If the mis-keyed address is not routed via f6i, its exception is never
looked up. It only occupies the bucket until it expires.

Socket-based updates (iph == NULL) are affected as well. Take a real
exception dst whose rt6i_dst differs from sk->sk_v6_daddr, for example
because of a routing header. Such an update would now create extra
exceptions keyed by the final daddr.

The commit message only describes spreading the update across the paths
of a multipath route.

Should RTF_CACHE dsts skip the exception walk as they did before? If the
change is intended, should the commit message describe it?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214093428.38906-1-deliran%40verdict.gg
