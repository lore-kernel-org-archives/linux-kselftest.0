Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467402;
	b=Hk5+xYcbxYWhADbQEmsv3gAkSzTfTRFQC5NSHmV2X7b4dKeTMBba8Eqt+QM7RovHbPWy
	 5y3cYO3q+Jy7iMU+7ITEoVGDOOYMrmgePH8Kr23kSFp+YpMaybUWioIXnYYdwoOmR0Fz7
	 ONcY0akv2mQ2UzkJmxyFKurJxCJlZQkzREogJ88w1aFYSZCH0NZzFD5kwgjEidbdnNYh3
	 DzEVuKWiSCeIIQInkwtl5D6gTfa5KN08mZ5VuVtU2OZCbSdCJA+Xx1A6+0K9GaKSzJfos
	 izpWkTAooOvQZNtOFaQONfiCHmOUyav3GyRDGibd8Rg3PXPDkdCaOIqRbq7w4neRb2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467402;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bhmTE2AnS2emXQoflNLYAKwC2fQZkjeigxlofuTs9pY=;
	b=yH/JgjaOUt64PUnm8vLOyoFIBzHgsRcm4i61eb/KAHNT6JvhodoL86nfYhbe3+K7Ky+K
	 Y57A11LBuyhhUS8eMZ5JI/Zd6gvYk0kMejjv5NaMrqeRb5Hlvrtf0wYJeadTZfwacXm7t
	 UMQwa4zwBwa2sMOs3sdfRe5OFCFJUFOkwcc7QywK1lsmdPaNbVSuh3c1eXFKhrSrAhmXk
	 IN9Dy2CnoPRipk5SvsWqz7T9mKZLKMklbTEXTpCxsknLaROVPHiAxMfutzUrhyl4S20nj
	 EGCsuvBAMG37Bo9XZOHVKwh2bws4CTlqwMm/jb7cg2mLNmKzZopeMfXLl0hvmCvJL7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPZLAHzm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D3B2606A31D;
	Thu, 17 Dec 2026 00:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPZLAHzm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A54D81F00936;
	Thu, 17 Dec 2026 00:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467402;
	bh=bhmTE2AnS2emXQoflNLYAKwC2fQZkjeigxlofuTs9pY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VPZLAHzmNpwi31llB0SJeakQgDfyg8HnH+eOlBLwLcnIrPpRi5oedzu34U15JAaIS
	 irEEdtoBZBXxbkAyNMQLrvcftCKH5c70+maClcw+u03oTk0B/JCv1/pqy2iKyUCgZi
	 iKaktiHn/mDgZzROYR7bKoRJYQTWiT3FA6KjEpYM77PEwqnSjm1VmtgX0RGvr6XHuz
	 vQR7Ko6ZcZ0JN2fbKxhf0sLHVleTeTSkcqilf2sEdvVVcj/ds/A6PBzODFllpVpZbn
	 OF3Fpbv7vALBGLwC+mi82Rl+CVGaXGshsz+LkFlGWDvk5rVcBMkj+Lac9aiHB8e2W3
	 dznQ6ShK2wBeQ==
Subject: Re: [PATCH net v7 RESEND 1/2] vxlan: reset the remote's dst cache
 when snooping moves a MAC
From: netdev-bot+sashiko@kernel.org
To: ilskdw@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kuniyu@google.com, mschiffer@universe-factory.net, nicolas.dichtel@6wind.com,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 00:30:01 +0000
Message-ID: <179746740112.3147.16220717317684077024@kernel.org>
In-Reply-To: <20261213152746.1354-2-ilskdw@gmail.com>
References: <20261213152746.1354-2-ilskdw@gmail.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In vxlan_snoop_move() (drivers/net/vxlan/vxlan_core.c), the
  snooped MAC move does dst_cache_reset(&rdst->dst_cache) and then…
- [Medium] vxlan: vxlan_snoop_move() holds hash_lock across netdev_info()
  printk

--

vxlan: reset the remote's dst cache when snooping moves a MAC

When snooping sees a known MAC arrive from a new remote, this patch
resets the remote's dst_cache and updates remote_ifindex and offloaded,
as vxlan_fdb_replace() already does. It compares remote_ifindex only for
IPv6 link-local sources. It also does the update under vxlan->hash_lock
and checks the entry again once the lock is held.

> diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
> index d11028b374721..584d56d03b1c7 100644
> --- a/drivers/net/vxlan/vxlan_core.c
> +++ b/drivers/net/vxlan/vxlan_core.c
> @@ -1434,6 +1434,67 @@ static int vxlan_fdb_get(struct sk_buff *skb,

[ ... ]

> +static enum skb_drop_reason vxlan_snoop_move(struct net_device *dev,
> +					     struct vxlan_fdb *f,
> +					     const u8 *src_mac,
> +					     union vxlan_addr *src_ip,
> +					     u32 ifindex)
> +{
> +	struct vxlan_dev *vxlan = netdev_priv(dev);
> +	enum skb_drop_reason reason;
> +	struct vxlan_rdst *rdst;
> +
> +	/* The entry may have changed before the lock was taken */
> +	if (hlist_unhashed(&f->fdb_node))
> +		return SKB_NOT_DROPPED_YET;
> +
> +	if (!vxlan_snoop_should_move(f, src_ip, ifindex, &reason))
> +		return reason;
> +
> +	rdst = first_remote_rcu(f);
> +	if (net_ratelimit())
> +		netdev_info(dev,
> +			    "%pM migrated from %pIS to %pIS\n",
> +			    src_mac, &rdst->remote_ip.sa, &src_ip->sa);
> +
> +	dst_cache_reset(&rdst->dst_cache);
> +	rdst->remote_ip = *src_ip;
> +	rdst->remote_ifindex = ifindex;
> +	rdst->offloaded = false;

[Severity: Medium]
This moves the netdev_info() call under vxlan->hash_lock. The old code
printed it without any lock held. vxlan_snoop() runs from the RX
softirq path, and the same per-device lock is taken by:

  - other snooping CPUs
  - vxlan_cleanup() from the ageing timer
  - the switchdev handlers
  - the RTNL fdb add/delete/flush paths

net_ratelimit() limits how often this fires. When it does fire, printk
can end up flushing a legacy console synchronously in this context.
With a slow serial console that can keep hash_lock held for
milliseconds. Meanwhile, every other CPU that receives a packet needing
to learn or move an entry spins on it in softirq. A burst of
migrations, or a MAC flapping between remotes and arriving on several
RX queues, is exactly when that would happen.

The vxlan_fdb_notify() call under the lock is in line with what
vxlan_fdb_update_existing() and vxlan_fdb_update_create() already do,
so that part seems fine. The message itself doesn't need the lock,
though.

Could vxlan_snoop_move() copy the old rdst->remote_ip into a local
union vxlan_addr while it holds hash_lock? It could then tell the
caller that the entry actually moved, and vxlan_snoop() could print
after spin_unlock(). The drop reason alone can't carry that, since
SKB_NOT_DROPPED_YET is also returned when the entry was unhashed or
already matched.

[Severity: Medium]
Can a transmit that races with this move still cache a route for the
previous remote?

hash_lock serialises the writers here. vxlan_xmit_one() takes no lock,
only RCU, and it reads the remote well before the dst_cache lookup:

drivers/net/vxlan/vxlan_core.c:vxlan_xmit_one() {
    ...
		ifindex = rdst->remote_ifindex;

		if (addr_family == AF_INET) {
			key.u.ipv4.src = cfg->saddr.sin.sin_addr.s_addr;
			key.u.ipv4.dst = rdst->remote_ip.sin.sin_addr.s_addr;
		} else {
    ...
		dst_cache = &rdst->dst_cache;
    ...
}

dst_cache_reset() only writes reset_ts. A miss in dst_cache_per_cpu_get()
sets refresh_ts to the current jiffies:

net/core/dst_cache.c:dst_cache_per_cpu_get() {
    ...
	if (unlikely(!time_after(idst->refresh_ts,
				 READ_ONCE(dst_cache->reset_ts)) ||
    ...
fail:
	idst->refresh_ts = jiffies;
	return NULL;
}

udp_tunnel_dst_lookup() then looks up the route for the key it was given
and calls dst_cache_set_ip4() without checking reset_ts again. So this
sequence looks possible:

CPU B (vxlan_xmit_one)
  reads the old rdst->remote_ip and rdst->remote_ifindex

CPU A (vxlan_snoop_move), at jiffy J
  dst_cache_reset(&rdst->dst_cache);
  rdst->remote_ip = *src_ip;
  rdst->remote_ifindex = ifindex;

CPU B, at jiffy J+1 or later
  udp_tunnel_dst_lookup()
    dst_cache_get_ip4() misses, refresh_ts = J+1
    ip_route_output_key() for the old remote
    dst_cache_set_ip4()

CPU B can also read the old remote_ifindex together with the new
remote_ip, which gives a mixed key.

After that, refresh_ts is later than reset_ts. Every later packet to the
moved MAC on CPU B would then reuse the old route with the new outer
destination. Wouldn't that be the same blackhole the commit message
describes, lasting until the dst goes obsolete, for example after
"ip route flush cache"?

A hardirq between the read and dst_cache_get_ip4() can stretch the
window across a jiffy boundary, including the tick that advances
jiffies. On PREEMPT_RT the BH section can be preempted, which makes the
window much longer.

Moving dst_cache_reset() after the stores doesn't seem to close this,
because CPU B can read the old values before the stores. Would this need
something like a fresh rdst/dst_cache swapped in via RCU, or a generation
check after the route lookup? vxlan_fdb_replace() seems to use the same
reset-then-store pattern.

The selftest patch that follows in the series doesn't modify
drivers/net/vxlan/, so the series doesn't change this.

> +	vxlan_fdb_notify(vxlan, f, rdst, RTM_NEWNEIGH, true, NULL);
> +
> +	return SKB_NOT_DROPPED_YET;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213152746.1354-1-ilskdw%40gmail.com
