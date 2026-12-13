Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127953;
	b=hlv6GVJkXGTPhOlflCwpg8KfuUAKEdrBgyvfIx7RarhoiDkc/7J48VvfDwGHIReTUXLs
	 P6QgRkVuA5OhgyXkhhQ/J6PD6A4si/g9VN+7btEvhhA+1RL3ITsLWNzrd4cFOI1bZegl+
	 umFguO/nHb/psXiq/2KiWbSgc7/95xdCr2/WNGtN8/pwt6mU4/yLA8/B4LI+TZHJUCAMx
	 bL7H+j21NW83WGCAEPhX11zC6rrGT65YqY7eiMYhN7bCh+yxH2vA31lLi326R+zRrMxCA
	 gXu/VztPdiVL1Ne9wlxinwc9hPYDOzQoTbGZqLXiBDx0HSiXrcn83fNeLt3yN1V3IBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127953;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7s0SMrmkM5JN80zpXwYvtbOCxQmqiscDBj0rdCQoN60=;
	b=NiOYKWQF0V0mJvqlynCYWXwF4qDdZCBp3j2bu4G9D03fPSyPY87iEQsNWaLz84EidzbA
	 R9W/HoCjr3UxBycvxTfgovpTxQBRa6F1S94of/gn4mgDHOrLTXHG6fn4tyg27WHFkb15S
	 Nsst5fC8gP40oERoWCse24oARwFjsbL4BFxMNBqJO8DhbXAfahx78jG/XaEkRBIIJsUKv
	 NN/9f+56KKGGAzUG73KxY7uGveVe9mUhNAxMMBRbP9mOn9tkwfNUUEHcYcdcAzDSH2H1H
	 s3N5v9kkDIwLgE0Nt6GOKbPGLi8p2O/i35Sa2EwVBdaL3wVrWIW9o71r7A28SKiZVrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdMWbFJ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40576606A31A;
	Sun, 13 Dec 2026 02:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdMWbFJ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF6E91F00936;
	Sun, 13 Dec 2026 02:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797127952;
	bh=7s0SMrmkM5JN80zpXwYvtbOCxQmqiscDBj0rdCQoN60=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bdMWbFJ35dDSb1M7zClHdvI8EeujINYHLLvgPcas502/4rlV2A/FH05vMCecTHI7B
	 C39CnOY/H5vjpm1IWrJVPADxsDebw06CKAa1fA6QrR/v9fcCw9uc3sIH0FOpE+mEb1
	 IRvo75g8o4EhBc+9thBJut6Ve8YZTRmz/dvtp8v08ND0Co9D/Ou0ZjzL9K0yB0T+6B
	 WosoPNvCrh2hSJImkIez9FPeyOlIXHEk1C11kJIzbYaVWPlrnolufPyf/nWQMTSmzv
	 DoVoTuzIpCcF18+HWr6lv+TaUtDrsNwll1mMJqCxcJqMaK81CLtVxaoWq6AzR8WMLf
	 4uEIE+unCKexw==
Subject: Re: [PATCH net-next v2 1/2] net: ipv6: add strict RFC 4861 6.3.6
 default router selection
From: netdev-bot+sashiko@kernel.org
To: florian.fainelli@broadcom.com
Cc: netdev@vger.kernel.org, angus.peng@broadcom.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 yoshfuji@linux-ipv6.org, dsahern@kernel.org, shuah@kernel.org,
 kuniyu@google.com, jiayuan.chen@linux.dev, maoyi.xie@ntu.edu.sg,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 bcm-kernel-feedback-list@broadcom.com
Date: Sun, 13 Dec 2026 02:12:31 +0000
Message-ID: <179712795134.3136.3659183212662187490@kernel.org>
In-Reply-To: <4025f41d449c78f793a4c8b9e6d59b7de142414f.1796431651.git.florian.fainelli@broadcom.com>
References: <4025f41d449c78f793a4c8b9e6d59b7de142414f.1796431651.git.florian.fainelli@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 6 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] With net.ipv6.route.strict_router_selection=1, static ECMP
  routes stop load-balancing.
- [Medium] The new ip-sysctl.rst entry and the comment block above
  rt6_strict_router_select() claim too much for routes that use nexthop-…
- [Medium] bpf_ipv6_fib_lookup() does not use strict router selection, so
  on a forwarding box it can pick a different gateway than the kernel…
- [Medium] With strict_router_selection=1 on a forwarding node, per-
  packet forwarding lookups can now take the table-wide tb6_lock and…
- [Medium] ipv6: rt6_strict_reach_rank() scores uncached NOARP/P2P
  gateways unreachable
- [Medium] ipv6: strict mode NUD_FAILED DO_RR blocks metric failover and
  backtracking
- [Low] Submission hygiene.

--

net: ipv6: add strict RFC 4861 6.3.6 default router selection

This commit adds a net.ipv6.route.strict_router_selection sysctl. When it
is set, ip6_pol_route() uses neighbour reachability to pick a route even
with forwarding enabled. rt6_score_route() then ranks gateways by
neighbour state (VALID, then INCOMPLETE, then everything else), and that
rank counts for more than the device and RFC 4191 preference scores.
RFC 4191 router probing is turned off in this mode.

>     This is RFC 4861 host behavior with the RFC 4191 reachability
>     assumptions turned off, and differs from the RFCs in a few places:
>      - RFC 4191 has a host without information about a router's
>        reachability assume it reachable, which 3630d40067a2 relies on. In

[ ... ]

>     Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
>     Change-Id: Iebfa11626f30ab6ccec5310cb5986a3588a0d750

[Severity: Low]
This isn't a bug, but the Change-Id trailer is an internal Gerrit tag.
checkpatch asks for it to be dropped before upstream submission, and
netdev does not take it. The follow-up patch "selftests: net: add test
for ipv6 strict_router_selection" has one as well.

The bare SHA here, and in the comment above rt6_strict_router_select()
("see 3630d40067a2"), would normally be written as:

  commit 3630d40067a2 ("ipv6: rt6_check_neigh should successfully verify
  neigh if no NUD information are available")

The follow-up patch adds
tools/testing/selftests/net/ipv6_strict_router_select.sh, so a selftest
for this change does exist.

> diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
> index 671011c74e14c..9312ca7fab95a 100644
> --- a/Documentation/networking/ip-sysctl.rst
> +++ b/Documentation/networking/ip-sysctl.rst
> @@ -2586,6 +2586,52 @@ skip_notify_on_dev_down - BOOLEAN

[ ... ]

> +	When enabled, reachability is also considered when forwarding is
> +	enabled, for example on a CPE that learns its default routers from
> +	Router Advertisements on the WAN. This applies to every route with
> +	a gateway in the network namespace, not only to default routes,
> +	including the siblings of multipath routes. Siblings are picked
> +	by flow hash, so among them only the ones whose neighbour entry
> +	is missing or failed are skipped: the ranking by neighbour state
> +	and by router preference described below does not apply to them.

[Severity: Medium]
Is this also true for routes that use nexthop objects (ip -6 nexthop
groups)? For those routes, fib6_select_path() returns before
rt6_score_route() is called on the hashed leg:

net/ipv6/route.c:fib6_select_path() {
    ...
	if (unlikely(match->nh)) {
		nexthop_path_fib6_result(res, fl6->mp_hash);
		return;
	}
    ...
}

nexthop_select_path_hthr() then filters the leg with ipv6_good_nh(),
which does not look at the sysctl:

net/ipv4/nexthop.c:ipv6_good_nh() {
	int state = NUD_REACHABLE;
	...
	n = __ipv6_neigh_lookup_noref(nh->fib_nh_dev, &nh->fib_nh_gw6);
	if (n)
		state = READ_ONCE(n->nud_state);
	...
	return !!(state & NUD_VALID);
}

So a leg with no neighbour entry counts as good and an INCOMPLETE leg
counts as bad. That is the reverse of the order documented here.
Resilient groups (nexthop_select_path_res()) do not check neighbour state
at all.

Take a group with leg A (VALID) and leg B (no neighbour entry).
rt6_select() ranks the group route using A's rank, but hashed flows can
still be sent to B.

The commit message limits the claim to "legacy multipath routes". This
text and the comment above rt6_strict_router_select() do not ("It
applies to every route with a gateway in the netns"). Should
nexthop-object groups be excluded here explicitly?

[ ... ]

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index d3c77941d2cf8..5c35917d88d94 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c

[ ... ]

> @@ -786,7 +859,27 @@ static int rt6_score_route(const struct fib6_nh *nh, u32 fib6_flags, int oif,
>  #endif
>  	if ((strict & RT6_LOOKUP_F_REACHABLE) &&
>  	    !(fib6_flags & RTF_NONEXTHOP) && nh->fib_nh_gw_family) {
> -		int n = rt6_check_neigh(nh);
> +		int n;
> +
> +		/* Strict mode replaces the rt6_check_neigh() verdict with a
> +		 * reachability rank ORed above the device and preference
> +		 * scores (single neighbour lookup, no state races between
> +		 * two reads).  Rank 0 means not reachable: hand back
> +		 * FAIL_DO_RR so find_match() scores the candidate 0 and
> +		 * round-robin applies (RFC 4861 6.3.6 rule 2).  A non-zero
> +		 * rank (VALID or INCOMPLETE) outranks every DO_RR candidate.
> +		 * fib6_select_path() also treats a negative score as an
> +		 * unusable ECMP sibling.
> +		 */
> +		if (strict & RT6_LOOKUP_F_STRICT_RTR) {
> +			int rank = rt6_strict_reach_rank(nh);
> +
> +			if (!rank)
> +				return RT6_NUD_FAIL_DO_RR;

[Severity: Medium]
Does returning RT6_NUD_FAIL_DO_RR for a NUD_FAILED gateway stop the
lookup from falling over to higher-metric or less-specific routes?

find_match() turns RT6_NUD_FAIL_DO_RR into a score of 0. That beats
the initial mpri of -1 in find_rr_leaf(), so a FAILED gateway is
accepted as a match. find_rr_leaf() then returns before it looks at
the routes with the next metric:

net/ipv6/route.c:find_rr_leaf() {
    ...
	if (res->f6i || !cont)
		return;
    ...
}

Because rt6_select() did not return fib6_null_entry,
fib6_table_lookup() never calls fib6_backtrack() either.

Without the sysctl, rt6_check_neigh() returns RT6_NUD_FAIL_PROBE
(CONFIG_IPV6_ROUTER_PREF=y) or RT6_NUD_FAIL_HARD (=n) for a FAILED
entry. Neither passes the m > *mpri test, so the lookup moves on to
the next metric and then backtracks to shorter prefixes. Only if that
finds nothing does fib6_table_lookup() clear RT6_LOOKUP_F_REACHABLE
and retry.

Take a dual-WAN CPE with default routes at different metrics, for
example set with ra_defrtr_metric. When the primary router goes
FAILED, traffic stays on it instead of moving to the reachable backup.
Each new packet moves the entry back to INCOMPLETE, so the dead router
never leaves the selection. The round-robin in rt6_select() only
rotates within one metric, so it does not help here.

The same happens when a more-specific route from an RFC 4191 Route
Information Option points to a failed router while the default router
is reachable.

This seems to be the opposite of what the sysctl is meant to do.
Would it be better to return RT6_NUD_FAIL_HARD or RT6_NUD_FAIL_PROBE
for a FAILED entry, and keep RT6_NUD_FAIL_DO_RR for a missing or
NUD_NONE entry? The existing fallback in fib6_table_lookup() would
then handle the case where every router has failed. That gives up
round-robin among routers that have all failed, so I'm not sure which
trade-off you want.

[Severity: Medium]
Can this make static ECMP routes collapse onto the first sibling that
gets resolved?

fib6_select_path() uses the hashed sibling only when its score is
non-negative:

net/ipv6/route.c:fib6_select_path() {
    ...
		if (rt6_score_route(nh, sibling->fib6_flags, oif, strict) < 0)
			break;
		match = sibling;
    ...
}

A sibling whose gateway has no neighbour entry, or one in NUD_NONE or
NUD_FAILED, therefore falls back to the rt6_select() winner.

At startup every sibling scores RT6_NUD_FAIL_DO_RR. rt6_select() rotates
until one gateway goes INCOMPLETE and then VALID. After that, that
sibling always wins, and flows hashed to the other siblings go to it.

In strict mode find_match() no longer calls rt6_probe(), and the skipped
siblings never carry output traffic, so their neighbour entries are
never created. They stay skipped unless the peer happens to send an NS,
or an RA with an SLLAO.

Before this patch, forwarding=1 never set RT6_LOOKUP_F_REACHABLE, so each
sibling got its hashed share of traffic. The sysctl is netns-wide, so
enabling it for RA-learned default routers would also reduce N-way
static ECMP to roughly one next hop.

The ip-sysctl.rst text ("Siblings are picked by flow hash, so among them
only the ones whose neighbour entry is missing or failed are skipped")
reads as if hash load-balancing still works.

Is this collapse intended? If so, could the documentation say so?

> +			return m | rank;
> +		}
> +
> +		n = rt6_check_neigh(nh);
>  		if (n < 0)
>  			return n;
>  	}

[ ... ]

> @@ -2283,7 +2380,13 @@ struct rt6_info *ip6_pol_route(struct net *net, struct fib6_table *table,
>  
>  	strict |= flags & RT6_LOOKUP_F_IFACE;
>  	strict |= flags & RT6_LOOKUP_F_IGNORE_LINKSTATE;
> -	if (READ_ONCE(net->ipv6.devconf_all->forwarding) == 0)
> +	/* Strict mode applies reachability-based selection also with
> +	 * forwarding enabled, see rt6_strict_router_select(). Sample the
> +	 * sysctl once for the whole lookup.
> +	 */
> +	if (rt6_strict_router_select(net))
> +		strict |= RT6_LOOKUP_F_REACHABLE | RT6_LOOKUP_F_STRICT_RTR;

[Severity: Medium]
Should bpf_ipv6_fib_lookup() make the same selection? It builds its own
strict value, which never gets the new flags:

net/core/filter.c:bpf_ipv6_fib_lookup() {
	int strict = 0;
	...
		err = fib6_lookup(net, oif, &fl6, &res, strict);
	...
	fib6_select_path(net, &res, &fl6, fl6.flowi6_oif,
			 fl6.flowi6_oif != 0, NULL, strict);
	...
}

bpf_ipv6_fib_lookup() returns BPF_FIB_LKUP_RET_FWD_DISABLED unless
forwarding is on. Before this patch the two paths therefore agreed,
since neither set RT6_LOOKUP_F_REACHABLE with forwarding=1.

With the sysctl on, they can disagree. Suppose router A is first in leaf
order (or rr_ptr points to it) and its neighbour is missing, NONE,
FAILED or INCOMPLETE, while router B is VALID. ip6_pol_route() picks B,
but bpf_fib_lookup picks A and ends up here:

	if (!neigh || !(READ_ONCE(neigh->nud_state) & NUD_VALID))
		return BPF_FIB_LKUP_RET_NO_NEIGH;

The BPF path never moves rr_ptr or changes neighbour state. While B is
valid, the stack does not rotate away from A either, so the mismatch
lasts. An XDP/TC forwarder would then do one of these:

- fall back to the slow path for every such packet;
- black-hole the traffic if it drops on NO_NEIGH;
- send traffic to the unreachable router A if it uses
  BPF_FIB_LOOKUP_SKIP_NEIGH with bpf_redirect_neigh().

[Severity: Medium]
Does this put tb6_lock on the per-packet forwarding path? With
forwarding on, every forwarded packet goes through:

ip6_route_input()->fib6_rule_lookup()->ip6_pol_route_input()->ip6_pol_route()

With RT6_LOOKUP_F_STRICT_RTR set, any gateway that is missing, NONE or
FAILED returns RT6_NUD_FAIL_DO_RR. If no same-metric gateway is VALID or
INCOMPLETE, rt6_select() then runs this on every lookup:

net/ipv6/route.c:rt6_select() {
    ...
		if (next != rt0) {
			spin_lock_bh(&leaf->fib6_table->tb6_lock);
			/* make sure next is not being deleted from the tree */
			if (next->fib6_node)
				rcu_assign_pointer(fn->rr_ptr, next);
			spin_unlock_bh(&leaf->fib6_table->tb6_lock);
		}
    ...
}

Before this patch the forwarding path never reached this branch.

Normal traffic usually moves the selected router to INCOMPLETE quickly,
which stops the rotation. Rotation continues on every packet when
packets are dropped after the route lookup but before neighbour output:

- hop_limit <= 1 packets dropped in ip6_forward();
- packets dropped by a netfilter FORWARD rule;
- packets for which neighbour creation fails because the ND table is
  full.

As the commit message notes, concurrent lookups on several CPUs also
rotate before the neighbour entry exists.

In those cases, for example a WAN outage with every router FAILED, could
a LAN host make every RX CPU contend on the table lock and bounce the
fn->rr_ptr cache line on every packet? Route add/delete and FIB GC take
the same lock.

The commit message calls the rotation harmless but does not mention
this cost.

> +	else if (READ_ONCE(net->ipv6.devconf_all->forwarding) == 0)
>  		strict |= RT6_LOOKUP_F_REACHABLE;
>  
>  	rcu_read_lock();

[Severity: Medium]
Does this treat gateways on devices that never run Neighbour Discovery
as unreachable whenever their neighbour entry is not cached?

ndisc_constructor() puts every entry on a device without header_ops,
or with IFF_NOARP, IFF_LOOPBACK or IFF_POINTOPOINT set, straight into
NUD_NOARP:

net/ipv6/ndisc.c:ndisc_constructor() {
    ...
	if (!dev->header_ops) {
		neigh->nud_state = NUD_NOARP;
    ...
		} else if (dev->flags&IFF_POINTOPOINT) {
			neigh->nud_state = NUD_NOARP;
    ...
}

NUD_NOARP is part of NUD_VALID, so such a gateway gets
RT6_STRICT_RANK_VALID once the entry exists. The entry only exists,
though, after ip6_finish_output2() has created it for a transmitted
packet, or after an RA has created it. neigh_forced_gc() also evicts
NUD_NOARP entries when the table is under pressure.

When __ipv6_neigh_lookup_noref() returns NULL, rt6_strict_reach_rank()
returns RT6_STRICT_RANK_UNREACH and rt6_score_route() returns
RT6_NUD_FAIL_DO_RR. The same PPPoE, tun, WireGuard, GRE, sit or
ip6ip6 gateway therefore flips between the highest rank and the
lowest one, depending only on whether its entry is in the cache.

This matters as soon as such a route competes with another gateway
route of the same metric, or sits in a legacy multipath group. If the
other gateway is VALID or INCOMPLETE, the point-to-point route loses
in find_match() and is skipped by fib6_select_path(). It then carries
no traffic, and rt6_probe() is not called in strict mode.

The documentation says such a router is used again once it sends an
NS or an RA with an SLLAO. Neither exists on these links. A static
gateway route over a tunnel has nothing that recreates the entry, and
on PPPoE recovery depends on the peer sending another RA. Until then
the route stays unused while the other gateway is up.

These links are common on the WAN side of a CPE, which is the use
case the commit message targets. Should rt6_strict_reach_rank() rank a
gateway as VALID when fib_nh_dev is a device for which
ndisc_constructor() would create a NUD_NOARP entry, rather than rely
on the entry being cached?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796431651.git.florian.fainelli%40broadcom.com
