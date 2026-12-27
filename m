Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798345344;
	b=FliZ3djhDJgFMrqXoLXbSOPeFh9+liZhIjnsY0s1If/ziHMKeVxHjYNslKuLXAssXtjd
	 gueXFZWb384mvZj9IhwogDaia53vjm24hxKi8DaZv6mNko+qqCogtPtt2GElX/l9lTJT3
	 8gagvUPThS07NamQsBkRzZbI0vmXLtn+Mr+UhQIYWD8fGI81Ke1cNj0hWxhnqMY7R8K2X
	 EVbmopiS7Al6fJcMNSeH6R3OSvCzrVmZebAxQ713wxGYrMs25zOKbXt6El8ojGXuzSTrc
	 ZA4mbeq3cwVPQowj7MVgHlfdXuEInLUzIcU06jUxYAky29Shd+lTmiMy0GIv2fne52w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798345344;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=T1V0vrmYe/hcHJ06znmT+K8PnQabE24I8gCsa/4xPdE=;
	b=r6OOtcHvXYAEaH3DbOGP9QDLKSiz6rtmFjevEL9IVJMO0IdI4CbS4eDdqK9S68zliAfp
	 SkXbaKyraQDETPe8BuVFBUIkgFMfCsSsV1vf/8Cm3SnPVzPYbUbFtWIJkvoB4IUg317dR
	 3yxxyCAlT82LgR2q8t4D+enFP2ce5CoLVA7izgNOLKswy9iXpOcdc3L9E3swjmLbJijXd
	 nylbDdnFefZrF4YcV1PeOmnDw1n5i0ExsxAeMXSY64D14Caffc01wRUGN9JIT7V4Jdv9q
	 9NRj2A1vKD/7dNqnNTlAant0gDoK1lNTLHpIJHmIK7pE7/Y/ZCpolvRLFppiFvbw8HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gq4cV9zP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF57606A31A;
	Sun, 27 Dec 2026 04:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gq4cV9zP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03FD31F000D9;
	Sun, 27 Dec 2026 04:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798345343;
	bh=T1V0vrmYe/hcHJ06znmT+K8PnQabE24I8gCsa/4xPdE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gq4cV9zPEAhHOK2kK7jQO2Gi/Myjbco+LE4HkUuGWoW0DebzvFe6FwQhH3C9BI40W
	 D00T6CY3n/esHrEv0TcwqvZKhU4Kc6xUqCBnGoktzALyMDg88rCRu9y4UDyMVsx5B2
	 n38N5lOusEJGj5RlyQc4Db5nlOfXeUZno6Ht2apUT+vDNQehE5+f4RS9Qhbg1lRiuC
	 iiYs6doGsIstGwy971WGBKNnFlxQ0qQ1Ka3he6mh2WCEqCp3f5NblQjM306BoUFUJG
	 oUP0/c1EIKiLVPSqCiDDC5njtpsGjeY1Xf4Nw0g+oxhmmFKIJm/JmqpOlxIYPqbO0q
	 WcIQtK7jbE7Jw==
Subject: Re: [PATCH net v9 1/2] vxlan: reset the remote's dst cache when
 snooping moves a MAC
From: netdev-bot+sashiko@kernel.org
To: ilskdw@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kuniyu@google.com, mschiffer@universe-factory.net, nicolas.dichtel@6wind.com,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 wangliang.w@bytedance.com
Date: Sun, 27 Dec 2026 04:22:22 +0000
Message-ID: <179834534255.179043.1543741093118618101@kernel.org>
In-Reply-To: <20261223040634.68930-2-ilskdw@gmail.com>
References: <20261223040634.68930-2-ilskdw@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 5 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] vxlan_snoop_move() (drivers/net/vxlan/vxlan_core.c) resets the
  dst_cache and then rewrites remote_ip and remote_ifindex in place,…
- [Medium] vxlan_snoop_move() in drivers/net/vxlan/vxlan_core.c stores
  ifindex into rdst->remote_ifindex unconditionally.
- [Medium] vxlan_snoop() refreshes f->updated before it knows whether a
  move will succeed.
- [Medium] vxlan_snoop_move() (drivers/net/vxlan/vxlan_core.c) clears
  rdst->offloaded before the switch has replaced its FDB record.
- [Medium] The patch serializes writers of remote_ip and remote_ifindex
  with hash_lock, but vxlan_xmit_one() reads both fields without that…
- [Medium] vxlan_snoop_move() (drivers/net/vxlan/vxlan_core.c) writes the
  new remote into the live vxlan_rdst before the switchdev notifier has…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but on a collect-
  metadata VXLAN device with learning enabled, a remote peer can make…
- [Medium] This problem wasn't introduced by this patch, but the
  rewritten comparison in vxlan_snoop_should_move()…
- [Medium] This problem wasn't introduced by this patch, but the netlink
  rollback in vxlan_fdb_update_existing()…
- [Medium] This problem wasn't introduced by this patch, but
  vxlan_cleanup() (drivers/net/vxlan/vxlan_core.c) checks expiry and…

--

vxlan: reset the remote's dst cache when snooping moves a MAC

This commit makes vxlan_snoop() reset the remote's dst_cache, update
remote_ifindex and clear offloaded when a known MAC moves to another remote.
The update now runs under vxlan->hash_lock and is rolled back if a switchdev
driver rejects the new remote. It also limits the remote_ifindex comparison
to IPv6 link-local sources.

> diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
> index 33a5fabfe7bfb..80472fd500b3c 100644
> --- a/drivers/net/vxlan/vxlan_core.c
> +++ b/drivers/net/vxlan/vxlan_core.c
> @@ -1434,6 +1434,72 @@ static int vxlan_fdb_get(struct sk_buff *skb,
>  	return err;
>  }
>  
> +static bool vxlan_snoop_should_move(struct vxlan_fdb *f,
> +				    const union vxlan_addr *src_ip,
> +				    u32 ifindex,
> +				    enum skb_drop_reason *reason)
> +{

[ ... ]

> +	rdst = first_remote_rcu(f);
> +	if (likely(vxlan_addr_equal(&rdst->remote_ip, src_ip) &&
> +		   (!ifindex || rdst->remote_ifindex == ifindex)))
> +		return false;
> +
> +	/* Don't migrate static entries, drop packets */
> +	if (f->state & (NUD_PERMANENT | NUD_NOARP)) {
> +		*reason = SKB_DROP_REASON_VXLAN_ENTRY_EXISTS;
> +		return false;
> +	}

[Severity: Medium]
This is a pre-existing issue, but should a stored remote_ifindex of 0 also be
treated as unspecified in vxlan_snoop_should_move()?

vxlan_fdb_parse() accepts an IPv6 link-local destination without a "via"
device and stores 0:

	} else {
		*ifindex = 0;
	}

vxlan_xmit_one() also treats 0 as unspecified:

		if (!ifindex)
			ifindex = sock6->sk->sk_bound_dev_if;

A packet from that link-local remote reaches vxlan_snoop() with a non-zero
ifindex, so the comparison above fails even though the addresses match.

If the entry is static, is every packet from its own remote then dropped with
SKB_DROP_REASON_VXLAN_ENTRY_EXISTS?

> +
> +	return true;
> +}
> +
> +static enum skb_drop_reason vxlan_snoop_move(struct vxlan_dev *vxlan,
> +					     struct vxlan_fdb *f,
> +					     union vxlan_addr *src_ip,
> +					     u32 ifindex,
> +					     union vxlan_addr *old_ip)
> +{

[ ... ]

> +	rdst = first_remote_rcu(f);
> +	oldrd = *rdst;
> +	dst_cache_reset(&rdst->dst_cache);
> +	rdst->remote_ip = *src_ip;

[Severity: High]
Can a concurrent transmit refill this cache with a route to the old remote
after vxlan_snoop_move() has reset it?

vxlan_xmit_one() copies the address without hash_lock and does the cache
lookup later. If a jiffy boundary falls in between:

CPU0                                  CPU1
vxlan_xmit_one()
  key.u.ipv4.dst = old remote
                                      vxlan_snoop_move()
                                        dst_cache_reset()
                                          reset_ts = J
                                        remote_ip = new remote
  (jiffies is now J+1)
  udp_tunnel_dst_lookup()
    dst_cache_get_ip4() misses
      refresh_ts = J+1
    route lookup for old remote
    dst_cache_set_ip4()

dst_cache_per_cpu_get() only checks that refresh_ts is later than reset_ts, so
later transmits on CPU0 would use the old remote's route for the new remote.

At that point remote_ip matches the packet source, so vxlan_snoop() returns
early and does not reset the cache again. Isn't this the same stale route
problem that the changelog describes?

The rollback path uses the same reset-then-store order, so could a route to
the rejected remote be cached for the restored one?

Moving the reset after the stores would only narrow the window. Would it work
to publish a new vxlan_rdst with its own dst_cache through list_replace_rcu(),
and free the old one after a grace period?

[Severity: High]
This isn't a bug introduced by this patch, but can this whole-union copy store
uninitialized stack bytes that are later used as the outer destination?

vxlan_set_mac() only fills the address and the family of an on-stack union:

	union vxlan_addr saddr;
	...
		saddr.sin6.sin6_addr = ipv6_hdr(skb)->saddr;
		saddr.sa.sa_family = AF_INET6;

vxlan_xmit_one() then picks the union member from cfg->saddr, not from the
family of remote_ip:

		addr_family = cfg->saddr.sa.sa_family;
		...
		if (addr_family == AF_INET) {
			...
			key.u.ipv4.dst = rdst->remote_ip.sin.sin_addr.s_addr;

A collect-metadata device opens both IPv4 and IPv6 sockets. With learning
enabled, a peer can send over IPv6 to a device whose saddr is AF_INET, and the
MAC is learned or moved to an AF_INET6 remote.

When a bridge using VLAN tunnel mapping sends through that FDB entry,
sin.sin_addr overlaps sin6_flowinfo, which was never written. In the reverse
case, 16 bytes of sin6_addr are read that the IPv4 path never wrote.

Does this put stack contents on the underlay and send tenant frames to an
unintended address? With CONFIG_INIT_STACK_ALL_ZERO there would be no leak,
but the destination would still be wrong.

Could vxlan_set_mac() initialize saddr, and could snooping refuse a remote
whose family differs from cfg->saddr?

> +	rdst->remote_ifindex = ifindex;

[Severity: Medium]
Does this lose the "via" device of a dynamic entry when its MAC moves between
two IPv4 or global IPv6 remotes?

For sources that are not link-local, vxlan_snoop() passes ifindex 0, meaning
the interface is unknown. vxlan_snoop_should_move() treats that 0 as "do not
compare", but vxlan_snoop_move() stores it as a real value.

For example:

	bridge fdb add MAC dev vx0 dst A via eth1 dynamic

When a packet with that source MAC arrives from remote B, remote_ifindex
changes from eth1 to 0. vxlan_xmit_one() then falls back to sk_bound_dev_if,
so the route lookup is no longer tied to eth1. Moving back to A does not
restore the device.

Before this patch the same move only rewrote remote_ip. Clearing the field
makes sense when the old remote was link-local, but should other moves keep
the configured device?

[Severity: Medium]
Can a lockless reader see a mix of the old and new remote here?

hash_lock serializes the writers, but vxlan_xmit_one() reads both fields
without it:

		ifindex = rdst->remote_ifindex;
		...
			key.u.ipv6.dst = rdst->remote_ip.sin6.sin6_addr;

During a move from a global to a link-local remote, the transmitter could read
ifindex 0 and then the link-local address. In the other direction, it could
look up a global address with the old link-local interface. The in6_addr copy
can also be torn.

The snoop path did not write remote_ifindex before this patch, so the mixed
pair is new for transmitters on this path.

The unlocked vxlan_snoop_should_move() call in vxlan_snoop() reads the same
fields. If netlink is replacing a static entry at that moment, could a torn
read return a drop reason for a valid packet?

READ_ONCE() and WRITE_ONCE() would not make the pair consistent. Replacing the
vxlan_rdst under RCU would.

> +	rdst->offloaded = false;

[Severity: Medium]
Can clearing offloaded here leave a stale unicast tunnel record in the
Spectrum FDB?

mlxsw programs the device later from a work item, and
mlxsw_sp_switchdev_vxlan_fdb_del() skips the hardware removal when the
notifier snapshot has offloaded == 0:

	if (!vxlan_fdb_info->offloaded)
		return;

If the entry is deleted before the deferred add is acknowledged:

  vxlan_snoop_move()       offloaded = 0, add work queued
  FDB entry deleted        del work queued with offloaded == 0
  add work runs            new remote programmed, the acknowledgement
                           finds no FDB entry
  del work runs            returns early

The same can happen if mlxsw_sp_port_fdb_tunnel_uc_op() fails in the add work.
The function returns silently, the device keeps the previous record, and a
later delete is skipped.

These records use a policy with aging disabled, so would the ASIC keep
forwarding the MAC to a VTEP that the kernel no longer tracks?

Before this patch a snooped move left offloaded set, so a later delete still
removed the record. vxlan_fdb_replace() already has this weakness, but here
received packets can trigger it.

> +
> +	/* Keep the old remote if a switchdev driver rejects the new one */
> +	if (vxlan_fdb_notify(vxlan, f, rdst, RTM_NEWNEIGH, 0, true, NULL)) {

[Severity: Medium]
Could the driver be asked about the new remote before it is written to the
live vxlan_rdst?

vxlan_snoop_move() has already changed the live remote when it calls
vxlan_fdb_notify(), so lockless transmitters can use a remote that the driver
is about to reject.

Some rejections are also persistent. For example,
mlxsw_sp_switchdev_vxlan_work_prepare() rejects any non-zero remote_ifindex:

	if (vxlan_fdb_info->remote_ifindex) {
		...
		return -EOPNOTSUPP;
	}

After the rollback, the entry still differs from the packet source. Each later
packet from that source then takes the device-wide hash_lock in the receive
path, calls the notifier and rolls back again.

Each attempt also resets the dst_cache of the remote that is still in use. As
a cached route is valid only if refresh_ts is later than reset_ts, can a
steady packet stream keep that cache invalid?

The changelog describes the retry as intended, but there is no backoff.
Preparing a separate vxlan_rdst and publishing it only after the driver
accepts it would avoid exposing the rejected remote and resetting the active
cache.

> +		dst_cache_reset(&rdst->dst_cache);

[Severity: Medium]
This is a pre-existing issue, but does the netlink rollback need the same
second reset?

vxlan_fdb_update_existing() restores the whole structure:

	if ((flags & NLM_F_REPLACE) && rc)
		*rd = oldrd;

That also restores the old dst_cache.reset_ts and undoes the reset done by
vxlan_fdb_replace().

If another CPU transmits while the notifier runs, it can cache a route for the
new remote. Once the driver rejects the entry, refresh_ts is later than the
restored reset_ts, so dst_cache_per_cpu_get() would accept the rejected
remote's route for the old address.

> +		rdst->remote_ip = oldrd.remote_ip;
> +		rdst->remote_ifindex = oldrd.remote_ifindex;
> +		rdst->offloaded = oldrd.offloaded;
> +		return SKB_NOT_DROPPED_YET;
> +	}

[Severity: Medium]
Can this rollback keep an entry for the old remote alive indefinitely?

vxlan_snoop() refreshes f->updated before it knows whether the move will
succeed, and the rollback does not undo that. vxlan_cleanup() ages entries
only on that timestamp:

		timeout = READ_ONCE(f->updated) + cfg->age_interval * HZ;

If the driver keeps rejecting the move, packets from the new remote keep
refreshing the entry that points to the old one, and traffic to the MAC keeps
going to the old remote.

mlxsw rejects a non-zero remote_ifindex, which this patch now sets for
link-local sources. It refuses to offload an IPv6 VXLAN device with learning,
but two setups appear to get past that check:

  - a VLAN-aware bridge where the VXLAN port has no PVID/untagged VLAN
  - learning enabled by changelink after the device was offloaded

The old code ignored the notifier result, so the entry followed the MAC. For
newly learned entries, vxlan_fdb_update_create() destroys the entry on
rejection. Would something similar be better here than keeping a remote that
is known to be stale?

> +
> +	*old_ip = oldrd.remote_ip;
> +
> +	return SKB_NOT_DROPPED_YET;
> +}

[ ... ]

> @@ -1459,31 +1525,27 @@ static enum skb_drop_reason vxlan_snoop(struct net_device *dev,
>  
>  	f = vxlan_find_mac_rcu(vxlan, cfg, src_mac, vni);
>  	if (likely(f)) {
> -		struct vxlan_rdst *rdst = first_remote_rcu(f);
> +		enum skb_drop_reason reason;
>  		unsigned long now = jiffies;
> +		union vxlan_addr old_ip;
>  
>  		if (READ_ONCE(f->updated) != now)
>  			WRITE_ONCE(f->updated, now);

[Severity: Medium]
This isn't a bug introduced by this patch, but can vxlan_cleanup() still
destroy an entry that was just refreshed here?

vxlan_cleanup() decides that the entry has expired before it takes hash_lock,
and then only rechecks that the entry is still hashed:

		if (time_before_eq(timeout, jiffies)) {
			spin_lock(&vxlan->hash_lock);
			if (!hlist_unhashed(&f->fdb_node)) {
				...
				f->state = NUD_STALE;
				vxlan_fdb_destroy(vxlan, f, true, 0, true);

If vxlan_snoop() refreshes or moves the entry between the expiry check and the
lock, the entry is still removed. The same applies if netlink makes it
permanent in that window.

Should the timeout, f->state and f->flags be rechecked under hash_lock?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223040634.68930-1-ilskdw%40gmail.com
