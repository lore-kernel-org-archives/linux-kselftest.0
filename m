Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981447;
	b=exJKdljRZD8KwlY/PPmsD448eMcfUDX8RPOwim4EtB9DaqTna1X3vPIBnQwGSFt+EyCv
	 N5ECTukJv7hTSfTh3tVvTkL+ijHCuQyqcoDzQGwE7Zz07XWwDVSdjMyYksl3OsZpd28Tc
	 pVqqIuvtBsi9kDgHkiD1jYhzdR13NFsHtLUjvkmJDjR6YONi1pXKqbgkCESRqXOYPDpU7
	 ZWA5puBJNLv/XG1zaE077Ulk4KKcKpwkJWjXKUxBb/4je4arz2xe7my3L/bnWJro+ZQvk
	 rUlxU9F+9n/uKRC2Wb9iKGGDx+13mp4V44j8p/I5pfndc3eLqq/lpHbdSRGjIExS5Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981447;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8cNrc58aHPU8SoPQen/buv5nUluXO0FVVWP0uaA6w9w=;
	b=4NcVaPRknMmQNJTuowVxRvjuHOIR9FzC+DKpZoQVd2WsIpEPPYl1CSwNltBXDXWIvQgx
	 nmNtxeHO2IG8si/lInXFD3EVDH+pXpbZp3NDbX8WlMIqU0XKJqf3qxIwFbSLOOL6WluFB
	 t4NPvb2I3Id+l0KE5uV8TLj+iZRfuEWcqajFJ0PRMkOwqNhx1lJnb3FOprC3/v/dw/nDA
	 RGUvqeDWZZPegf/c7mzXGjfK8j+QMr/XQUPIyYKa/MCP5KfVDXZ6WZmtaP73RK4ojW1VN
	 TAcef0Ksh+aIeekGySo8e5RUEeBf8BuBfo+qcYYxIqXfkJryH2yAifN7eC4ZuGF9iwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrGFE1ga;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F94606A31A;
	Fri, 11 Dec 2026 09:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrGFE1ga
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A93811F00A06;
	Fri, 11 Dec 2026 09:30:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981447;
	bh=8cNrc58aHPU8SoPQen/buv5nUluXO0FVVWP0uaA6w9w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BrGFE1gaukDirCfyfZ0NTW3rmaP0zSPWzvZ1fDuBjktawk2AiF0/mZUpfeMojrEgL
	 ZFUjp2vG26umVpblRn+TgpqTk3unVdASFAO6vMnZXjw7xztBoLw6bI9DsCZBCHZB/s
	 f/7g1qnJaf2Czf2+udrEa5TkLdrbWX9hlw8lE3gk5wkoMDBSaFzqO1eRGL8IrIambu
	 ykjaptDAxyVRp9mzguwBTbUYvC0di7rGoFL3KG2lL41lCwykxEhZPEzFE05yKZiGIU
	 BjGHNS1BYP9eBnq5wwgIPY8JoD/5AEdk53clLNA4Wu9zT581ig+R7VImA7D7R5ef05
	 GllCMkdlhgWoA==
Subject: Re: [PATCH net-next v6 1/2] ipv6: Cache pmtu for all paths of a
 multipath route
From: netdev-bot+sashiko@kernel.org
To: deliran@verdict.gg
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Fri, 11 Dec 2026 09:30:46 +0000
Message-ID: <179698144620.3148.2664627778530970650@kernel.org>
In-Reply-To: <20261208182940.78609-2-deliran@verdict.gg>
References: <20261208182940.78609-2-deliran@verdict.gg>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] ipv6: per-path rt6_insert_exception() repeats tb6_lock and
  fn_sernum bumps
- [Medium] ipv6: rt6_nh_update_pmtu() can cache unreachable reject dst
  exception
- [Medium] ipv6: per-path PMTU exceptions in rt6_nh_update_pmtu()
  saturate gc_thresh
- [Low] __ip6_rt_update_pmtu() (net/ipv6/route.c) no longer has the `else
  if (daddr)` that kept RTF_CACHE dsts out of exception creation.
- [Low] In the new update-existing branch of rt6_nh_update_pmtu()
  (net/ipv6/route.c), the exception is found with rt6_find_cached_rt(),…
- [Low] rt6_nh_update_pmtu() (net/ipv6/route.c) chooses between 'update
  the existing exception in place' and 'allocate and insert' based on…

--

ipv6: Cache pmtu for all paths of a multipath route

This commit changes __ip6_rt_update_pmtu() to update or create PMTU
exceptions on every path of a multipath route, for both legacy sibling
routes and nexthop objects, matching IPv4. Existing exceptions are updated
in place to keep redirect-learned gateways, and new exceptions are created
when none exist.

Link: https://lore.kernel.org/netdev/ad29493c-9e48-4a94-b327-e47af3a9d137@kernel.org/

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index d3c77941d2cf8..818a07b986d67 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -2918,12 +2918,64 @@ static bool rt6_cache_allowed_for_pmtu(const struct rt6_info *rt)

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

[Severity: Low]
Can this in-place update race with a device MTU decrease on a sibling
path?

The exception was found with rt6_find_cached_rt() under RCU only. The
check and the rt6_do_update_pmtu() write both run without
rt6_exception_lock.

A device MTU change writes the same metric while holding that lock, via
rt6_mtu_change_route()->fib6_nh_mtu_change()->rt6_exceptions_update_pmtu():

net/ipv6/route.c:rt6_exceptions_update_pmtu() {
    ...
			if (dst_metric_raw(&entry->dst, RTAX_MTU) &&
			    rt6_mtu_change_route_allowed(idev, entry, mtu))
				dst_metric_set(&entry->dst, RTAX_MTU, mtu);
    ...
}

A possible interleaving:

CPU0 (PTB, RCU only)
  rt6_nh_update_pmtu()
    arg->mtu < dst6_mtu(&rt->dst)      /* passes */

CPU1 (MTU change, rt6_exception_lock held)
  rt6_exceptions_update_pmtu()
    dst_metric_set(&entry->dst, RTAX_MTU, mtu)   /* new device MTU */

CPU0
    rt6_do_update_pmtu(rt, arg->mtu)   /* stale, larger PTB MTU */

The exception then has a PMTU larger than the egress device MTU, and
ip6_mtu() returns the raw metric without clamping. Would flows on that
path then send oversized packets that get dropped until the exception
expires (ip6_rt_mtu_expires)?

For new entries, rt6_insert_exception() re-checks against fib6_mtu() under
the lock ("rt6_mtu_change() might lower mtu on f6i"). The in-place branch
has no such check.

The RTF_CACHE in-place block that already exists in __ip6_rt_update_pmtu()
uses the same lockless pattern for the caller's own dst. This patch
extends it to the exceptions of every sibling and nexthop group member.

> +			fib6_nh_update_exception(nh, res->f6i->fib6_src.plen,
> +						 rt);
> +		}
> +		return 0;
> +	}
> +
> +	if (arg->mtu >= fib6_mtu(res))
> +		return 0;
> +
> +	rt = ip6_rt_cache_alloc(res, arg->daddr, arg->saddr);
> +	if (rt) {
> +		rt6_do_update_pmtu(rt, arg->mtu);
> +		if (rt6_insert_exception(rt, res))
> +			dst_release_immediate(&rt->dst);
> +	}

[Severity: Medium]
Have the dst accounting effects of one exception per path been
considered?

Each exception created here comes from ip6_rt_cache_alloc(), which
calls ip6_dst_alloc(dev_net(dev), dev, 0) without DST_NOCOUNT, so every
one counts against ip6_dst_ops. rt6_do_update_pmtu() gives it
RTF_EXPIRES with ip6_rt_mtu_expires (ten minutes by default). GC only
removes such an exception once it has expired, regardless of the gc
timeout:

net/ipv6/route.c:rt6_age_examine_exception() {
    ...
	if (!(rt->rt6i_flags & RTF_EXPIRES)) {
		if (time_after_eq(now, READ_ONCE(rt->dst.lastuse) +
				       gc_args->timeout)) {
    ...
	} else if (time_after(jiffies, READ_ONCE(rt->dst.expires))) {
		pr_debug("purging expired route %p\n", rt);
		rt6_remove_exception(bucket, rt6_ex);
		return;
	}
    ...
}

With the default gc_thresh of 1024, an N-way route now goes over the
threshold after PTBs for roughly 1024 / N destinations (17 on a 64-way
route). GC cannot bring the count back below it until those exceptions
expire.

While over the threshold, dst_alloc() calls ip6_dst_gc() on every
counted allocation. That includes the later iterations of this walk,
icmp6_dst_alloc() and ip6_create_rt_rcu(). Each call decays
ip6_rt_gc_expire, which shortens the lifetime of non-expiring
exceptions such as redirects. Every ip6_rt_gc_min_interval (500ms by
default), fib6_gc_all() runs under tb6_lock and rt6_exception_lock. It
scans the exception buckets of all N nexthops without being able to
free the PMTU entries.

The first PTB for a given route also does N 16 KiB GFP_ATOMIC bucket
allocations in softirq while holding rt6_exception_lock.

The IPv4 commit referenced in the changelog does not have this problem,
because a fib_nh_exception is not a dst and ipv4_dst_ops has no gc
threshold. The changelog says one PTB can create up to one exception
per path, but not that each of them counts against gc_thresh.

Is raising net.ipv6.route.gc_thresh the expected answer for wide ECMP
setups? Or should the walk avoid allocating counted dsts on paths that
carry no traffic to the destination? Either way, could the changelog
mention this trade-off?

[Severity: Medium]
Can this cache an unreachable dst as a PMTU exception on a path whose
device has lost its inet6_dev?

Nothing between the fib6_mtu() check and rt6_insert_exception() looks
at the dst returned by ip6_rt_cache_alloc(). If the nexthop device has
no inet6_dev, ip6_rt_copy_init() leaves rt6i_idev NULL and
ip6_rt_init_dst() turns the clone into a reject route:

net/ipv6/route.c:ip6_rt_init_dst() {
    ...
	if (!rt->rt6i_idev) {
		ip6_rt_init_dst_reject(rt, RTN_UNREACHABLE);
		return;
	}
    ...
}

fib6_mtu() does not catch this when the route carries an explicit MTU,
because it returns res->f6i->fib6_pmtu without looking at
__in6_dev_get().

One way to get there, with a nexthop group {nh1 via eth0, nh2 via eth1}
used by a route that has an RTAX_MTU metric:

  - eth1's MTU is lowered below IPV6_MIN_MTU. addrconf_notify() calls
    addrconf_ifdown(), which clears eth1->ip6_ptr. nh_netdev_event()
    only handles IPv4 for NETDEV_CHANGEMTU and fib6_ifdown() skips
    routes using nexthop objects, so nh2 stays in the group.
  - A PTB arrives reporting an MTU below fib6_pmtu, and the lookup in
    ip6_update_pmtu() lands on nh1.
  - rt6_nexthop_update_pmtu() only checks reject_nh, so
    rt6_nh_update_pmtu() runs for nh2, allocates the reject clone,
    gives it RTF_EXPIRES through rt6_do_update_pmtu() and inserts it
    into nh2->rt6i_exception_bucket.

When eth1's MTU is restored, addrconf_notify() allocates a fresh
inet6_dev, but nothing removes the exception. ip6_pol_route() consults
rt6_find_cached_rt() before the pcpu route and that only checks expiry,
so wouldn't flows hashing to nh2 keep getting -EHOSTUNREACH from
ip6_pkt_discard_out() for up to ip6_rt_mtu_expires? A later PTB with a
lower MTU also refreshes the expiry through the in-place branch.

Before this patch only the looked-up path got a new exception, and
ip6_update_pmtu() skips __ip6_rt_update_pmtu() when that dst has an
error, so this did not come up.

Should rt6_nh_update_pmtu() drop the clone instead of inserting it when
rt->dst.error is set or rt->rt6i_idev is NULL, or skip such a path
before allocating at all?

[Severity: Medium]
Does this need to run the whole rt6_insert_exception() epilogue once
per path?

When the insert succeeds, rt6_insert_exception() finishes with:

net/ipv6/route.c:rt6_insert_exception() {
    ...
	if (!err) {
		spin_lock_bh(&f6i->fib6_table->tb6_lock);
		fib6_update_sernum(net, f6i);
		fib6_add_gc_list(f6i);
		spin_unlock_bh(&f6i->fib6_table->tb6_lock);
		fib6_force_start_gc(net);
	}
    ...
}

Before this patch that ran at most once per Packet Too Big. Now
__ip6_rt_update_pmtu() calls rt6_nh_update_pmtu() for every member of
f6i->nh or every live sibling. A PTB that creates new exceptions on an
N-way route therefore takes rt6_exception_lock and tb6_lock N times
and bumps the sernum N times.

For a route using a nexthop object every iteration has the same f6i, so
all fib6_update_sernum() and fib6_add_gc_list() calls after the first
are redundant. Legacy siblings are separate fib6_info entries, but they
sit on the same fib6_node, so fib6_update_sernum() keeps rewriting the
same fn->fn_sernum.

That value is what ip6_dst_check() compares against via rt6_check() and
rt6_dst_from_check(), so each bump invalidates the cached dst of every
socket using this route. Because the bumps are spread across the walk,
a transmitting CPU can revalidate after iteration k and be invalidated
again by iteration k + 1. On a wide ECMP default route, can one PTB
then cause up to N relookup waves for every flow through it?

This runs in softirq for any received PTB, for example via
icmpv6_rcv()->icmpv6_notify()->udpv6_err()->
udpv6_err_update_exception()->ip6_update_pmtu().

Could the insertion be split from the sernum and GC epilogue? Then
__ip6_rt_update_pmtu() could bump fn_sernum and kick GC once after the
walk if any exception was added. The IPv4 commit referenced in the
changelog does not pay this cost, since update_or_create_fnhe() only
takes fnhe_lock and marks the cached routes of that one nexthop stale.

[Severity: Low]
Is there a window here where an exception inserted concurrently gets
replaced?

The choice between updating in place and inserting depends on the
RCU-only rt6_find_cached_rt() lookup above. The insert happens later under
rt6_exception_lock, and rt6_insert_exception() removes any exception that
already exists for the key without checking it:

net/ipv6/route.c:rt6_insert_exception() {
    ...
	rt6_ex = __rt6_find_exception_spinlock(&bucket, &nrt->rt6i_dst.addr,
					       src_key);
	if (rt6_ex)
		rt6_remove_exception(bucket, rt6_ex);
    ...
}

Suppose rt6_do_redirect() on another CPU inserts a redirect exception for
the same daddr on this nexthop between the lookup and the insert. The new
PMTU-only exception then replaces it. ip6_rt_cache_alloc() copies the
nexthop's configured gateway, so the redirect-learned gateway is lost.
That seems to contradict the commit message:

  "update the existing exception in place to preserve any gateway
  learned from a redirect"

The same thing can happen with two concurrent PTBs: if the larger MTU is
inserted second, it replaces the smaller one.

This lookup-then-insert race already existed before this patch for the
selected path, where a pcpu dst always took the insert path. This patch
adds it for every sibling and nexthop group member.

> +
> +	return 0;
> +}

[ ... ]

> @@ -2954,47 +3006,44 @@ static void __ip6_rt_update_pmtu(struct dst_entry *dst, const struct sock *sk,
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
> -		if (res.f6i->nh) {
> -			struct fib6_nh_match_arg arg = {
> -				.dev = dst_dev_rcu(dst),
> -				.gw = &rt6->rt6i_gateway,
> -			};
> +	rcu_read_lock();
> +	f6i = rcu_dereference(rt6->from);
> +	/* A route on its way out of the tree takes no exceptions */
> +	if (!f6i || !rcu_access_pointer(f6i->fib6_node))
> +		goto out;

[Severity: Low]
Without the else if (daddr), an RTF_CACHE dst now falls through into the
exception walk whenever its ->from is still in the tree. Is that intended
for the uncached RTF_CACHE clones that ip6_pol_route() builds for
FLOWI_FLAG_KNOWN_NH lookups with no gateway?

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

These clones are created by raw IPV6_HDRINCL, seg6_local End.X with nh6,
nf_dup_ipv6/TEE and IPVS. If such a clone points at an ip6tnl, sit or vti6
device, ip6_tnl_xmit() calls skb_dst_update_pmtu_no_confirm() on the inner
skb. The daddr here is then ipv6_hdr(skb)->daddr, not the address that the
route was looked up for.

Before this patch, only the clone was updated in place. Now
rt6_nh_update_pmtu() also calls ip6_rt_cache_alloc() and
rt6_insert_exception() for that skb daddr, on f6i and on every sibling or
nexthop group member.

If the route does not cover the skb daddr, can any lookup ever find that
exception? It still uses a bucket slot and can evict the oldest entry in
the chain. It also bumps the sernum, which invalidates cached dsts, and
kicks GC.

The goal of commit 0d3f6d297bfb ("ipv6: Avoid creating RTF_CACHE from a
rt that is not managed by fib6 tree") still seems to be covered by the new
fib6_node check.

The gateway KNOWN_NH case returns pcpu routes, and it could already create
exceptions keyed on a different skb daddr before this patch. So the new
exposure is limited to the gateway-less clone.

Could the commit message say that RTF_CACHE dsts now feed exception
creation? Alternatively, this case could be excluded explicitly, for
example by requiring RTF_PCPU or an in-tree exception.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208182940.78609-1-deliran%40verdict.gg
