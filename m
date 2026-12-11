Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948902;
	b=0mwMoayR5oouC06JK6ZYZ6mJQjxRdKz3m/MpQfr+77pR07kYKDwfkZi5jJ3lvVzuc6bI
	 oumpr334GmFN6Jp768hYPXmSMJplaHP9r6nqYLGTvuJ7vLOkaeBh8xXXXf/hy84m8FbHI
	 DnRghSyRS7mNTwj2WEHi8PFehcWQU36jQu1lPtSV3zjFBWp29aMIiqSjq0t58tF2KWXdg
	 3xE6k30RUeilU5FhfchuM/R/uV/LKnv4+aTi5UzFvqRrxkAWk7X6RwKLiPzitn+e1tUhp
	 Gw+ekddqJL8MWbAcCps2lOp366qNr/wm5TejsCgFZ2NHf7vzdPfQ8sS5FDrVmve7kNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948902;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gL+LvAFLbxKnHHegAiHKyxRLQMXKSH4+xX842Zoiyc4=;
	b=oeA1K67t6E7QhuMmEbYCD+K0FrdKEoUKcLdR5YlkbvtfJzdsvuX/3l//w3XTT/EAQojt
	 r29ngpbMqnRPPpRCjA7P9bILi4qdc3XFhjtU5TJqDu/ZBvYB2ZqagZA4KRD40dPR8FeIj
	 t4w8Wo73+Nnoba/jGY+YYK/QuOfVx029ARxkf2IGZdhyRM3hikZ/23JJFRUSrX5wPf/GX
	 TLrmDfkErMWz2NnxvnUniFajeLZOB4hGknBK9PWVUQx87p7hE3SHephbtvx3uOIYR4NyZ
	 7jX9RFzr7advA2rHOIPIVB9sjvFbAU96xJwaeagX0PBww2T2o+dkMq8AF6nW/qASxpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Cv85/ATZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F0B606A31A;
	Fri, 11 Dec 2026 00:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cv85/ATZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02291F0092B;
	Fri, 11 Dec 2026 00:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796948901;
	bh=gL+LvAFLbxKnHHegAiHKyxRLQMXKSH4+xX842Zoiyc4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Cv85/ATZiX7Hz2/sK8ZfwmJnNg4zYzBgnJoB+blxfsfuSDhJjgo2h09iDatlf6weq
	 JxBJlVTNt4Vud+V3I2D++xfJMiigYG2SefMbKHoe8anaElyOPmAgirNrpmnMmGrrDs
	 8s0DgtIGEtioECZGiTr9FuNctoZXmHysr+S2CDgBEo3ElA4tQJxj7U665R88t+Jpe7
	 mjor1wVVUS24oeqWDulIwwEktJ8JN9Z/y6KjYGbIsAsBKeKLHVrh9PMBN8KERLS2G3
	 TL0BkR52dzU/ChzbZMIZMDz2gvrLo6CruL37kLXwcZiCqH1YsS3K3FSgoDU8gxvYrF
	 61LxbnqEy5cuQ==
Subject: Re: [PATCH net-next 1/2] ipv4: add net.ipv4.fib_output_require_lookup
From: netdev-bot+sashiko@kernel.org
To: liamsmith827@grapheneos.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 dsahern@kernel.org, idosch@nvidia.com, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, liamsmith827@proton.me
Date: Fri, 11 Dec 2026 00:28:20 +0000
Message-ID: <179694890013.3148.8912663962798772443@kernel.org>
In-Reply-To: <20261209233331.76979-2-liamsmith827@grapheneos.org>
References: <20261209233331.76979-2-liamsmith827@grapheneos.org>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The documentation and commit message overstate what the sysctl
  guarantees.
- [Medium] Turning on net.ipv4.fib_output_require_lookup does not
  invalidate IPv4 routes that are already cached.
- [Medium] The documentation and commit message say the interface-bound
  IGMP exemption 'applies to both kernel-generated IGMP and userspace…
- [Medium] In the new require-lookup mode, the IPPROTO_IGMP exemption
  still lets an unprivileged app make the kernel send packets whose…
- [Low] Enabling the sysctl has a consequence that is not documented.

--

ipv4: add net.ipv4.fib_output_require_lookup

This adds a per-netns sysctl. When it is enabled, IPv4 output routing for
multicast and limited broadcast goes through fib_lookup() instead of the
make_route shortcuts in ip_route_output_key_hash_rcu(), and lookup errors
for bound multicast are no longer ignored. Interface-bound IGMP stays
exempt, and the on-link fallback is kept only for lookup misses on
interface-bound sends outside a VRF.

> diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
> index 671011c74e14c..5358e1c2afdc7 100644
> --- a/Documentation/networking/ip-sysctl.rst
> +++ b/Documentation/networking/ip-sysctl.rst
> @@ -280,6 +280,29 @@ fib_notify_on_flag_change - INTEGER

[ ... ]

> +	When enabled, output routing consults the rules and routes for these
> +	destinations, and restrictions (prohibit, unreachable, blackhole)
> +	are honored. The on-link fallback is limited to lookup misses for
> +	interface-bound sends outside a VRF.

[Severity: Low]
When the knob is enabled, interface-bound non-IGMP sends to 224.0.0.0/24
and 255.255.255.255 now go to the lookup label instead of make_route.

Inside a VRF, l3mdev_update_flow() sets flowi4_l3mdev from the enslaved
oif. That means a lookup miss is no longer covered by the fallback in
ip_route_output_key_hash_rcu():

    if (fl4->flowi4_oif &&
        ((!require_lookup && ipv4_is_multicast(fl4->daddr)) ||
         (!fl4->flowi4_l3mdev && err == -ESRCH))) {

The usual VRF "unreachable default" route also turns the miss into an
error.

Would OSPF and VRRP hellos, RIP, mDNS and limited broadcast sent from a
VRF slave then fail unless explicit 224.0.0.0/4 or 255.255.255.255 routes
are added to the VRF table? The same applies outside a VRF when the rule
chain ends in an unreachable or prohibit catch-all.

Could the documentation spell out this consequence?

IPv6 also differs here. vrf_link_scope_lookup() forces link-scope and
multicast output into the VRF table with RT6_LOOKUP_F_IFACE, and the
automatic per-device ff00::/8 routes keep that traffic reachable.

> +
> +	Interface-bound IGMP can still use the selected output interface
> +	directly. This applies to both kernel-generated IGMP and userspace
> +	raw IGMP sockets.

[Severity: Medium]
Does this hold for raw sockets that use IP_HDRINCL? The exemption in
ip_route_output_key_hash_rcu() checks only flowi4_proto:

    if (require_lookup && fl4->flowi4_proto != IPPROTO_IGMP)
        goto lookup;

raw_sendmsg() in net/ipv4/raw.c sets ipc.protocol = IPPROTO_RAW when
hdrincl is set. Unless an IP_PROTOCOL cmsg overrides it, the flow is then
built with:

    hdrincl ? ipc.protocol : sk->sk_protocol,

So a socket(AF_INET, SOCK_RAW, IPPROTO_IGMP) with IP_HDRINCL, or an
IPPROTO_RAW socket sending IGMP, ends up with flowi4_proto 255 and goes
through the FIB. Multicast routing daemons often build their own IP header
on the IGMP socket this way. Their IGMP could then be rejected by policy or
fail in a VRF.

Also, the exemption exists only in the explicit-oif branch. A raw IGMP send
whose oif comes from its local source address (the flowi4_oif == 0 branch
that uses __ip_dev_find()) always goes to lookup.

Should the documentation and the commit message narrow this claim, or
should the code cover these cases?

[ ... ]

> diff --git a/net/ipv4/route.c b/net/ipv4/route.c
> index 02f043e67b719..fcea627000c08 100644
> --- a/net/ipv4/route.c
> +++ b/net/ipv4/route.c

[ ... ]

> @@ -2842,6 +2848,8 @@ struct rtable *ip_route_output_key_hash_rcu(struct net *net, struct flowi4 *fl4,
>  			if (!fl4->saddr)
>  				fl4->saddr = inet_select_addr(dev_out, 0,
>  							      RT_SCOPE_LINK);
> +			if (require_lookup && fl4->flowi4_proto != IPPROTO_IGMP)
> +				goto lookup;
>  			goto make_route;
>  		}

[Severity: Medium]
With require_lookup set, the IPPROTO_IGMP exemption still lets kernel IGMP
reports skip the FIB on an interface that the application chooses.

An unprivileged application can call IP_ADD_MEMBERSHIP or
MCAST_JOIN_GROUP with an explicit imr_ifindex. It can also add source
filters with IP_ADD_SOURCE_MEMBERSHIP or MCAST_MSFILTER. This leads to:

igmp_send_report() / igmpv3_newpack()
    ip_route_output_ports(..., IPPROTO_IGMP, 0, dev->ifindex)
        ip_route_output_key_hash_rcu()
            goto make_route

As a result, prohibit rules and routes are never consulted for these
reports. The reports carry the group address the application chose (for
IGMPv2 this is also the IP destination). For IGMPv3 they also carry up to
igmp_max_msf source addresses per group, again chosen by the application.

While the kill switch is on, does this leave a covert channel out of the
non-VPN interface, visible to anyone on that link? It would also show that
the device is active there. Each join, leave or filter change produces a
new report.

The commit describes the exemption as intentional, for parity with IPv6
MLD. Should the documentation at least mention that unprivileged
applications can trigger these reports with contents they control?

> @@ -2865,12 +2873,13 @@ struct rtable *ip_route_output_key_hash_rcu(struct net *net, struct flowi4 *fl4,
>  		goto make_route;
>  	}
>  
> +lookup:
>  	err = fib_lookup(net, fl4, res, FIB_LOOKUP_REPORT_MISS);
>  	if (err) {
>  		res->fi = NULL;
>  		res->table = NULL;
>  		if (fl4->flowi4_oif &&
> -		    (ipv4_is_multicast(fl4->daddr) ||
> +		    ((!require_lookup && ipv4_is_multicast(fl4->daddr)) ||
>  		     (!fl4->flowi4_l3mdev && err == -ESRCH))) {

[Severity: Medium]
Can route-based restrictions still be bypassed here when the flow uses
link scope?

An unprivileged sender gets RT_SCOPE_LINK through MSG_DONTROUTE,
SO_DONTROUTE or a strict source route option. See ip_sendmsg_scope() in
include/net/ip.h:

    if (sock_flag(&inet->sk, SOCK_LOCALROUTE) ||
        msg->msg_flags & MSG_DONTROUTE ||
        (ipc->opt && ipc->opt->opt.is_strictroute))
        return RT_SCOPE_LINK;

In fib_table_lookup(), the scope filter runs before the reject-type error
is set:

    if (fa->fa_info->fib_scope < flp->flowi4_scope)
        continue;
    fib_alias_accessed(fa);
    err = fib_props[fa->fa_type].error;

iproute2 adds prohibit, unreachable and blackhole routes at
RT_SCOPE_UNIVERSE. They are skipped, and the lookup ends in -ESRCH.

For an interface-bound send outside a VRF, the
!fl4->flowi4_l3mdev && err == -ESRCH part of this condition still matches,
and the packet goes out on-link. The oif can come from IP_MULTICAST_IF,
IP_UNICAST_IF or IP_PKTINFO. It can also come from __ip_dev_find(saddr) in
the bind()-to-address branch, which now jumps to lookup with flowi4_oif
set.

FIB rule actions are honored regardless of scope. The Android setup in the
commit message is therefore not affected, but a policy built from routes,
such as "prohibit default" in a policy table, would be.

The documentation and the commit message say that with the knob enabled
"restrictions (prohibit, unreachable, blackhole) are honored". Should that
wording be limited to rule actions, or should the fallback handle this
case?

[ ... ]

> diff --git a/net/ipv4/sysctl_net_ipv4.c b/net/ipv4/sysctl_net_ipv4.c
> index fb0f3124836dd..9963ca748fabe 100644
> --- a/net/ipv4/sysctl_net_ipv4.c
> +++ b/net/ipv4/sysctl_net_ipv4.c
> @@ -1657,6 +1657,15 @@ static const struct ctl_table ipv4_net_table[] = {
>  		.extra1		= SYSCTL_ONE_THOUSAND,
>  		.extra2		= &tcp_rto_max_max,
>  	},
> +	{
> +		.procname	= "fib_output_require_lookup",
> +		.data		= &init_net.ipv4.sysctl_fib_output_require_lookup,
> +		.maxlen		= sizeof(u8),
> +		.mode		= 0644,
> +		.proc_handler	= proc_dou8vec_minmax,

[Severity: Medium]
Should enabling this sysctl invalidate routes that are already cached?

proc_dou8vec_minmax never calls rt_cache_flush() or bumps the route genid.
The value is only read when ip_route_output_key_hash_rcu() builds a new
route.

Cached socket dsts are re-checked by ipv4_dst_check(), which rejects them
only when they are obsolete or the genid does not match:

    if (READ_ONCE(dst->obsolete) != DST_OBSOLETE_FORCE_CHK ||
        rt_is_expired(rt))
        return NULL;
    return dst;

Take a UDP socket with SO_BROADCAST that is connected to 255.255.255.255,
with SO_BINDTODEVICE, IP_UNICAST_IF or a source chosen by bind(). It got
its dst through the make_route shortcut. udp_sendmsg() keeps connected set
for limited broadcast, so after the knob is turned on it keeps reusing the
cached dst:

    if (connected)
        rt = dst_rtable(sk_dst_check(sk, 0));

This continues until something unrelated flushes the cache. Adding rules
or routes does flush it. So if the policy is installed first and the knob
is enabled afterwards, these old routes stay in use.

Other routing-policy knobs, such as devinet_conf_proc() and
ipv4_sysctl_rtcache_flush(), call rt_cache_flush() (and fnhe_genid_bump())
when they change. Should this handler do the same?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209233331.76979-1-liamsmith827%40grapheneos.org
