Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053799;
	b=T6gRZ+SgWhN3ubvOkehvhC6cPfxzJSgntunf2FE7nzF8nJvvUZbZYEljLjiTZavG+MsZ
	 3My3IEP1nvMK4nGWg9i7MKPYx7s2VcyRkfV0eZe05EC7ZSN0dwgoXNU4gYOmU3PCLXjNA
	 GLHYjI63GI7RYtsoiw9XPYdYkmJjtCuYsnq7+wuVe9pqUnrQA41w9YUy4Zw/oeFxU6dfs
	 +WwL8HyQcyxIi+MSJMuR1QjcSqQnfYilQKDf5S9jztGrQEBJ8w6K4MZtC9KnTYBEPZcQL
	 /XvCNY4mUIv7OkHeQY6wJaGiVbqlD/fg5TjqAMd7KfqmtDUTLhnu7mLVjuKiYOxQe/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053799;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3P05T7hAHFNHmSf6Zjy67ZYsZNngjuS7kIb7wWBGkbI=;
	b=yLAxbZ0Gb13nt1iQLIVxWhlPJEyGHg70EkDXP4S2AEV/J0yirZIw3o88G4EwVlQy/96Q
	 H5UtmsYrb7ck2m0Ptadx+AX2yTPw4+xG403bbrtMMgcqfjze2Cg3Qp+hSijQaV5PJ74P8
	 TwMMXGjJzM0m1QzJJouDLGQ5g7a8pnzzinxRKqkcqIy07dUmqGa7w3x0oibisbq9CRtmQ
	 XwMtU/H7zeLpgZgARbGhYlYPRnkHtiz9U5AQm0NZDkeiMfhinnjmcAovb1vGOMLQHrac0
	 Y4kieq1aeNP+g+qnMtIraSDpAm5g+/MIfafWwF6OTiWnjvQ2RhL4qIoDSgB0HMETVjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXtYKEVx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2D1606A31A;
	Sat, 12 Dec 2026 05:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXtYKEVx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF9201F00936;
	Sat, 12 Dec 2026 05:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797053798;
	bh=3P05T7hAHFNHmSf6Zjy67ZYsZNngjuS7kIb7wWBGkbI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fXtYKEVxghao2WcyEgq/TkjZwLYHeMT340NrVVrs+3iiOxH4xJT3822NtMGUxJnQf
	 ZOKGDPvUt/pKu+MnHhalRa6BHcfdA0cFUi8qluI/OjHrMzH1JY7pvI7ONq9fdhpzNf
	 uHhod6yRLK9KkKz2HuUV8KUxHTtg6xOyC2LO0FKg0t0tCvH1tPgDeiPe7vCZ6S8+hj
	 kSVvsG5CNhSLT7CIVh11qi8GneEmPOwQYEJFhoUI9x6DOTcyLj2aPpkfMLBag+TYHx
	 FczQFvtdImWD0l4wwP5RIKDQzJyLk6Cw2ss3GcT0A0X68TMu+6SSeERJ24FS7voCbp
	 NbD5qY2d9Tpzg==
Subject: Re: [PATCH net 1/2] vxlan: reset destination cache on MAC migration
From: netdev-bot+sashiko@kernel.org
To: wangliang.w@bytedance.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Sat, 12 Dec 2026 05:36:37 +0000
Message-ID: <179705379746.3148.13215589111930898856@kernel.org>
In-Reply-To: <20261208051402.62287-5-wangliang.w@bytedance.com>
References: <20261208051402.62287-5-wangliang.w@bytedance.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new invalidation in vxlan_snoop()
  (drivers/net/vxlan/vxlan_core.c:1485-1486) can be raced, so the stale-…

--

vxlan: reset destination cache on MAC migration

This commit adds a dst_cache_reset() call in vxlan_snoop() just before
rdst->remote_ip is updated on learned-MAC migration. It does this so that
unicast traffic stops using the cached underlay route of the previous VTEP.
The ordering follows what vxlan_fdb_replace() already does.

> diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
> index d11028b374721..6ee071cd2d280 100644
> --- a/drivers/net/vxlan/vxlan_core.c
> +++ b/drivers/net/vxlan/vxlan_core.c
> @@ -1482,6 +1482,7 @@ static enum skb_drop_reason vxlan_snoop(struct net_device *dev,
>  				    "%pM migrated from %pIS to %pIS\n",
>  				    src_mac, &rdst->remote_ip.sa, &src_ip->sa);
>
> +		dst_cache_reset(&rdst->dst_cache);
>  		rdst->remote_ip = *src_ip;

[Severity: Medium]
Can a concurrent transmit on another CPU still put the old VTEP's route
back into the cache after this reset?

vxlan_snoop() runs in the RX softirq under RCU only, without hash_lock.
dst_cache_reset() only does WRITE_ONCE(reset_ts, jiffies), and the
remote_ip store after it is a plain store.

On the TX side, vxlan_xmit_one() copies the address into the flow key
without a lock, before it touches the cache:

drivers/net/vxlan/vxlan_core.c:vxlan_xmit_one() {
    ...
			key.u.ipv4.dst = rdst->remote_ip.sin.sin_addr.s_addr;
		} else {
			key.u.ipv6.src = cfg->saddr.sin6.sin6_addr;
			key.u.ipv6.dst = rdst->remote_ip.sin6.sin6_addr;
		}

		dst_cache = &rdst->dst_cache;
    ...
}

Then udp_tunnel_dst_lookup() (or udp_tunnel6_dst_lookup()) calls
dst_cache_get_ip4/ip6(). On a miss it routes to key->u.ipv4.dst and stores
the result with dst_cache_set_ip4/ip6(). The miss path stamps refresh_ts,
and validity is a plain jiffies comparison:

net/core/dst_cache.c:dst_cache_per_cpu_get() {
    ...
	if (unlikely(!time_after(idst->refresh_ts,
				 READ_ONCE(dst_cache->reset_ts)) ||
    ...
fail:
	idst->refresh_ts = jiffies;
	return NULL;
}

The cache entry does not record which daddr the route was looked up for.
This sequence seems possible:

CPU1 (TX)                          CPU0 (RX, vxlan_snoop)
reads old rdst->remote_ip
                                   dst_cache_reset()  /* reset_ts = J */
                                   rdst->remote_ip = *src_ip;
<jiffy tick>
dst_cache_get_ip4() misses
  refresh_ts = J + 1
routes to old VTEP, dst_cache_set_ip4()

After that, packets on CPU1 build the outer header with the new remote_ip
but get a valid cached dst for the old VTEP's underlay route. That is the
symptom described in the changelog.

The stale entry stays until the route goes obsolete (IPv4 genid or IPv6
fib6 sernum change) or the rdst is reset again.

The window is small on non-RT kernels. Hardirqs, or preemption on
PREEMPT_RT, can widen it.

Moving the reset after the store with smp_wmb() would only narrow the
window. Because invalidation is jiffy-granular and TX is lockless, a
transmit that already copied the old address can still cache it.

vxlan_fdb_replace() uses the same reset-then-store pattern, so it seems to
have the same window:

	dst_cache_reset(&rd->dst_cache);
	rd->remote_ip = *ip;

Would serializing the address change against cache use be needed to fully
close this? wireguard does that by holding peer->endpoint_lock around its
dst_cache use. Another option is a cache entry tied to the destination
address.

>  		vxlan_fdb_notify(vxlan, f, rdst, RTM_NEWNEIGH, true, NULL);
>  	} else {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208051402.62287-4-wangliang.w%40bytedance.com
