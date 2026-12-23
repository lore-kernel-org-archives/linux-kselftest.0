Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996755;
	b=fH46fn15FMZRskbEyaSSWr1o9s5SBAbor06R+Gf9438qAADCSDXXgaLl0x+5LVcQeApv
	 LqZXNZofPiii5nqQsrZZi7OCZLfgkO99kR0WF04PUNnR6Jc+Cx6KJ82D+cnBjLWtSm+ji
	 LSt/pl9OOsqsspMeYP75VBT0O6duUvj5PMgvz/xJ0hrDJXz4h/FL/f1hthJ5HqWrLEZIH
	 2G0+UZv9wZKDh45jiOiHv8edxwnpUbNrpQaZg3RADbnCpHOLxKR+juBe1BZXYkj2Ozvh8
	 e+FrkSR/9pJcptkzI4lFLEnMeRSYvqzkbRzz/usG2LUjYkO89uEjD4+s+KkEIRG0ppw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996755;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1UA79+bRBwUptfxrotElboVswQXZYnDfqE06OtoRawA=;
	b=p0PIRvWLE5fA5ser/6HoCRXCKLvctvw7qonNbwSJ5NwGd3rST/FtonD5bniLUBxORY7T
	 iPokXgnuUgT29eIjXroA9fqhz5qjiQJwGTeq3M/6aCgTkd4rQ57nzwYDykyhb/C7oz+5P
	 Eru85/j8njXBCdg0EPyLKgo2+B43F3dCKBt2aU2WIyzn2z4G3AzBsWoPqToHU8ggxL2yP
	 0K9CnnrQE9q32J3wP/5mUUlq5RkCL1pQeDcSdpdXJTm+kitwNMZN1mC5M5D+A+Vl6js0p
	 HLESQmwKROMgaQ0s9g31OuJW8v2egkcwA53wiM6VPyYJuDlg/xpXr98r2Jvwjo/J7KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRHTaK+N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A407C606F282;
	Wed, 23 Dec 2026 03:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRHTaK+N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F52B1F008B0;
	Wed, 23 Dec 2026 03:32:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996755;
	bh=1UA79+bRBwUptfxrotElboVswQXZYnDfqE06OtoRawA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HRHTaK+NmSr0jlGtlzeW3CH49IRuCQ+FywkLX+1HK60g6dmjMGzjS6v4ZrJ7isbFt
	 UrVGcCLhPRZE1Wqr/Dka4F7LaZgFk4WkwPoKeYf45cYVES7iYX4rpQn+FVfue3D9O0
	 pjuc5Gv9KrrShlgbai+JQJjo7Cjmry/MJaVOoVlg9NFdXNX5r3oQhyqUqrp+1EP6ae
	 40LMY6aBmUH4kpPYOfz9JMqCD0Q+/dOyjwyplXNjPy9QlgJS6UHrOblnek2aU5int2
	 VpfjG2teOtujxQFvpODPRRbxrySI/gDmvE1Z+m1jbN8fiaOd6ZugTnp/YzYloVsHyI
	 8s1RMu/3pz/Aw==
Subject: Re: [PATCH net v8 1/2] vxlan: reset the remote's dst cache when
 snooping moves a MAC
From: netdev-bot+sashiko@kernel.org
To: ilskdw@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kuniyu@google.com, mschiffer@universe-factory.net, nicolas.dichtel@6wind.com,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Wed, 23 Dec 2026 03:32:33 +0000
Message-ID: <179799675387.179043.13856401828662504212@kernel.org>
In-Reply-To: <20261218032832.26394-2-ilskdw@gmail.com>
References: <20261218032832.26394-2-ilskdw@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] vxlan_snoop_move() invalidates the dst_cache and then rewrites
  rdst->remote_ip and rdst->remote_ifindex under vxlan->hash_lock.
- [Medium] vxlan: missing vxlan_fdb_notify() rollback leaks offloaded FDB
  entry
- [Low] The patch makes a user-visible fix that the commit message does
  not mention.

--

vxlan: reset the remote's dst cache when snooping moves a MAC

When vxlan_snoop() moves a known MAC to a new remote, it now resets the
remote's dst_cache, updates remote_ifindex and clears offloaded, the
same way vxlan_fdb_replace() does. The update is done under
vxlan->hash_lock, and the entry is checked again once the lock is held.
remote_ifindex is now compared only for IPv6 link-local sources.

> diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
> index d11028b374721..3907e91ed2a29 100644
> --- a/drivers/net/vxlan/vxlan_core.c
> +++ b/drivers/net/vxlan/vxlan_core.c
> @@ -1434,6 +1434,62 @@ static int vxlan_fdb_get(struct sk_buff *skb,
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

[Severity: Low]
This isn't a bug, but this comparison change also has a user-visible
effect on static entries, and the changelog doesn't mention it.

The commit message says:

  "A packet from the remote of a dynamic entry that was added with a
  "via" device therefore enters the migration branch as well"

Consider a static entry (NUD_PERMANENT or NUD_NOARP) with a non
link-local remote that was added with a via device, on a device with
learning enabled. An example is:

  bridge fdb add MAC dev vx0 dst 10.0.1.2 via e0

Before this patch, vxlan_snoop() used ifindex 0 for that source. So this
check failed even when the IP matched:

    rdst->remote_ifindex == ifindex

Execution then reached the static check, which returned
SKB_DROP_REASON_VXLAN_ENTRY_EXISTS. vxlan_rcv() then dropped the packet:

    reason = vxlan_set_mac(vxlan, cfg, vs, skb, vni);
    if (reason)
        goto drop;

The result was that every packet from the configured remote was dropped.
With the new (!ifindex || ...) check, these packets are now accepted.

Could the changelog mention that static via entries were dropping all RX
traffic from their remote, and that this patch fixes it? The selftest
described in the changelog also doesn't seem to cover this case.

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
> +	*old_ip = rdst->remote_ip;
> +	dst_cache_reset(&rdst->dst_cache);
> +	rdst->remote_ip = *src_ip;
> +	rdst->remote_ifindex = ifindex;

[Severity: Medium]
Can a TX path running at the same time still cache a route for the old
remote after this reset?

vxlan_xmit_one() doesn't take hash_lock. It copies the remote into
locals before it does the dst_cache lookup:

drivers/net/vxlan/vxlan_core.c:vxlan_xmit_one() {
    ...
		ifindex = rdst->remote_ifindex;

		if (addr_family == AF_INET) {
			key.u.ipv4.src = cfg->saddr.sin.sin_addr.s_addr;
			key.u.ipv4.dst = rdst->remote_ip.sin.sin_addr.s_addr;
    ...
		dst_cache = &rdst->dst_cache;
    ...
}

On a miss, dst_cache_per_cpu_get() records the time of the miss:

net/core/dst_cache.c:dst_cache_per_cpu_get() {
    ...
	if (unlikely(!time_after(idst->refresh_ts,
				 READ_ONCE(dst_cache->reset_ts)) ||
    ...
fail:
	idst->refresh_ts = jiffies;
	return NULL;
}

Consider this sequence:

CPU1 (TX)
vxlan_xmit_one()
    reads old remote_ifindex / remote_ip

CPU2 (RX)
vxlan_snoop_move()
    dst_cache_reset()            /* reset_ts = T0 */
    rdst->remote_ip = *src_ip;
    rdst->remote_ifindex = ifindex;

CPU1 (TX), after jiffies has advanced to T1
    udp_tunnel_dst_lookup()
        dst_cache_per_cpu_get()  /* miss, refresh_ts = T1 */
        routes to the old remote
        dst_cache_set_ip4()

jiffies can advance in that window through a timer tick on the TX CPU,
or through softirq preemption on PREEMPT_RT.

Since T1 is after T0, the cached entry stays valid. Later packets to the
MAC carry the new daddr but reuse the route for the old remote. That is
the blackhole this patch is meant to fix.

Packets from the new remote now take the early return in
vxlan_snoop_should_move(), so nothing resets the cache again. The stale
route stays until it becomes obsolete some other way, for example after
a route flush.

The TX side also reads remote_ifindex before remote_ip, while the writer
stores remote_ip before remote_ifindex. Can TX then pair the old
remote_ifindex with the new remote_ip, and cache that route the same
way?

vxlan_fdb_replace() seems to follow the same pattern, but this patch
specifically claims to stop stale dst_cache blackholes on snoop
migration.

> +	rdst->offloaded = false;
> +	vxlan_fdb_notify(vxlan, f, rdst, RTM_NEWNEIGH, true, NULL);
> +
> +	return SKB_NOT_DROPPED_YET;
> +}

[Severity: Medium]
Can a switchdev veto here leave the hardware entry stranded?

vxlan_snoop_move() now clears rdst->offloaded before it calls
vxlan_fdb_notify(), but it ignores the return value. For RTM_NEWNEIGH
with swdev_notify set, vxlan_fdb_notify() returns early when the
switchdev notifier fails:

    case RTM_NEWNEIGH:
        err = vxlan_fdb_switchdev_call_notifiers(vxlan, fdb, rd,
                                                 true, extack);
        if (err)
            return err;

In that case neither the hardware update nor the netlink notification
from __vxlan_fdb_notify() happens.

mlxsw supports VXLAN_F_LEARN on IPv4 VXLAN. Its
mlxsw_sp_switchdev_event() returns NOTIFY_BAD in two cases: when the
GFP_ATOMIC allocation of the switchdev work fails, and when
mlxsw_sp_switchdev_vxlan_work_prepare() fails. After such a veto,
software has the new remote with offloaded cleared, but the device
still holds the offloaded entry for the old remote.

When the entry later ages out or is deleted,
mlxsw_sp_switchdev_vxlan_fdb_del() returns early:

    if (!vxlan_fdb_info->offloaded)
        return;

The stale hardware entry is then never removed. Before this patch,
offloaded stayed set on this path, so the delete was at least
attempted.

User space also misses the RTM_NEWNEIGH for the move. vxlan_snoop()
still prints the "migrated from" message, though, because old_ip was
already filled in.

vxlan_fdb_update_existing() handles the same failure by saving the
old rdst and restoring it with *rd = oldrd. Should vxlan_snoop_move()
do the same when vxlan_fdb_notify() fails? That would mean restoring
remote_ip, remote_ifindex and offloaded, and leaving old_ip as
AF_UNSPEC so that no migration is logged. Or is there a reason the
snoop path can ignore the veto?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218032832.26394-1-ilskdw%40gmail.com
