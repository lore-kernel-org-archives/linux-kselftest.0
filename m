Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858439;
	b=UCYLQEYH0PSy/IseYLu3MYLdZ8WMGEUqSgrwLj8kZe0iCEllSk29sq3wrVZyc6Oe9uYl
	 2qZWA1/YWr8CZ7hTwfng+FGWb9T5v2S/4N6rVztdqUFAFn2zUxQ92RugisTuXz9SbVw8B
	 r6eECh+m8dGXYq6KB7wqImDM8wW2I/uw3ERx7T8r9ltzTydGtE8ICx5CUYG5ugCveK1h0
	 j6czfENNDnKSlodupsr8QOCbXdq6O861TDF+W16nfblORQgZCNr6Sgo36FoIdcAe4/fJG
	 atfSSZOAqshQ+moJpt0G9INJQO1SNo0QyXh3ZIU3MaMs5G8soK9EhnXpeRrnd3Ck18A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858439;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3/wKFa/10+JfvGhgQB/eMSk6iOpi76QMNJX1j5X+gio=;
	b=F6sTHEQ79PLjxYajWWJcOB/miytXDjmXIxhyR0atx8Wvy7hPu0B+W09JcTqX+gzvmO5Y
	 IaIC28rVzA0FcbPGoeIKxEMnxJ5t8audTinMcsgdaoavrkf6N/sY4gZTPp2u408LS2lll
	 DaaXiPKXE8FN7FodnV0yvKhupU1W+mHJzH1q+5b3SNP3+NFZE38tj7xsQ7IJSRTMUYwIp
	 yMsOG0G8hG/nNsZt0jCijtKOuzuRyfLz3G2Z9Hbf5dUCNMcB1W5z0qAhaElT69+LVWzFZ
	 LGs3xkAjm/zQkV8kKNAvMN9jCPk1ylXLab+9wnlxgK0XZgoz9SfA+DLQxKX1AcTgKvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXdOal5F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FAF9606A31A;
	Mon, 21 Dec 2026 13:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXdOal5F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EB001F000D9;
	Mon, 21 Dec 2026 13:07:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858438;
	bh=3/wKFa/10+JfvGhgQB/eMSk6iOpi76QMNJX1j5X+gio=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iXdOal5FAKQLyqOgndhm86H6DH220XbMakVbGdR32kWQkgjf5K+DspLDQVuPFNHjo
	 Ptw+CltSJR5IzOKlp8jLT77KUlFiPo2bxLe6D8wUzHhr5oyPbjpaCOEQ0yJUHklSqf
	 SphC0bKk+3oGh2oLTwjDkpbHmMdEczn/y5yCii8OCpmz2aPAzwbkDidzPrMVl9bS+s
	 9Y+0H2FjQUkfHmLKlFgWEfacvY/R3oF1D2XSfk0dVZkUT7HYmjNBMnR2ll/+AhnV0I
	 cfoG5ql/WYe9fyWYWEQcGacjYsYbxwoLcmxDkB4ERlULXxl6RfbC5WPqPbAB+H3kfh
	 h3R4v/zT/V52A==
Subject:
 Re: [PATCH net v2 1/2] vxlan: reset destination cache on MAC migration
From: netdev-bot+sashiko@kernel.org
To: wangliang.w@bytedance.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Mon, 21 Dec 2026 13:07:17 +0000
Message-ID: <179785843764.3147.8765791613021733692@kernel.org>
In-Reply-To: <20261217122929.38361-2-wangliang.w@bytedance.com>
References: <20261217122929.38361-2-wangliang.w@bytedance.com>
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

- [Medium] In vxlan_snoop() (drivers/net/vxlan/vxlan_core.c), the
  migration branch runs when the remote IP differs OR the remote ifindex…
- [Medium] The invalidation in vxlan_snoop() is not synchronized with a
  concurrent vxlan_xmit_one(), so a route for the old VTEP can still be…

--

vxlan: reset destination cache on MAC migration

This patch adds a dst_cache_reset() call to the learned-MAC migration
branch of vxlan_snoop(). The per-CPU route cache of the remote destination
is now invalidated before rdst->remote_ip is updated, which matches what
vxlan_fdb_replace() already does.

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
>  		vxlan_fdb_notify(vxlan, f, rdst, RTM_NEWNEIGH, true, NULL);
>  	} else {

[Severity: Medium]
Can this reset end up running on every received packet for some entries?

The migration branch in vxlan_snoop() runs when either the IP or the
ifindex differs:

    if (likely(vxlan_addr_equal(&rdst->remote_ip, src_ip) &&
               rdst->remote_ifindex == ifindex))
            return SKB_NOT_DROPPED_YET;

But only remote_ip is updated here. vxlan_fdb_replace(), which the commit
message names as the model, also updates the ifindex:

    dst_cache_reset(&rd->dst_cache);
    rd->remote_ip = *ip;
    rd->remote_port = port;
    rd->remote_vni = vni;
    rd->remote_ifindex = ifindex;

vxlan_snoop() never writes rdst->remote_ifindex, so an ifindex mismatch is
never cleared. Every later packet from that source MAC goes back into this
branch, and with this patch each one also calls dst_cache_reset().

Some ways to reach this:

  - a learned IPv6 link-local entry (remote_ifindex comes from
    skb->dev->ifindex in vxlan_set_mac()) whose MAC now arrives on a
    different lower device, or from another link-local address on a
    different interface
  - a migration from a link-local address to a global one, or back
  - a dynamic (NUD_REACHABLE) entry added with NDA_IFINDEX ("via <dev>").
    Here snoop computes ifindex = 0 for IPv4 or global IPv6, so the
    branch runs even though the IP has not changed

With a steady RX stream, reset_ts moves forward every jiffy. The
time_after(idst->refresh_ts, reset_ts) check in dst_cache_per_cpu_get()
then keeps failing, and TX for that rdst does a full route lookup on every
packet.

In the link-local case, vxlan_xmit_one() also keeps passing the stale
interface as the oif to udp_tunnel6_dst_lookup():

    ifindex = rdst->remote_ifindex;

Does the claim that "delivery succeeds for IPv4 and IPv6 in both
migration directions" hold in that case? The selftest added in
"selftests: net: cover learned VXLAN FDB migration" only uses global
2001:db8:: and IPv4 underlay addresses, so it does not cover this.

The missing remote_ifindex update goes back to 87613de95041. The
per-packet RTM_NEWNEIGH and switchdev notifications also happened before
this patch. The per-packet cache invalidation is new with this change.

Should rdst->remote_ifindex be updated together with remote_ip here?

[Severity: Medium]
Is this reset ordered against a vxlan_xmit_one() running at the same time
on another CPU?

vxlan_snoop() runs in RX softirq with only RCU held. Nothing in the TX
path pairs with the reset and the plain store to rdst->remote_ip: no
lock, seqcount or barrier. vxlan_xmit_one() copies the address into the
flow key well before the cache lookup:

    key.u.ipv4.dst = rdst->remote_ip.sin.sin_addr.s_addr;
    ...
    key.u.ipv6.dst = rdst->remote_ip.sin6.sin6_addr;

The validity check in dst_cache_per_cpu_get() looks only at timestamps:

    if (unlikely(!time_after(idst->refresh_ts,
                             READ_ONCE(dst_cache->reset_ts)) || ...
    ...
    fail:
        idst->refresh_ts = jiffies;
        return NULL;

Consider this interleaving:

CPU1 (TX)                             CPU0 (RX)
vxlan_xmit_one()
  key.u.ipv4.dst = old remote_ip
                                      vxlan_snoop()
                                        dst_cache_reset()  /* T */
                                        rdst->remote_ip = new IP
  <jiffy tick>
  udp_tunnel_dst_lookup()
    dst_cache_get_ip4() misses,
      refresh_ts = T + 1
    ip_route_output_key() on old daddr
    dst_cache_set_ip4()

The TX load of the old address can also land between the reset and the
store, because the reset comes first.

After this, later transmits on CPU1 to the new VTEP pass
time_after(T + 1, T). They reuse the old VTEP's route until the next
reset or until the dst becomes obsolete.

Could unicast traffic from that CPU still be black-holed this way? That is
the problem this patch is meant to fix.

vxlan_fdb_replace() resets and then writes in the same order, so it has
the same window. Writing the address first and resetting afterwards, as
ip_tunnel_update() does, makes the window smaller but does not close it.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217122929.38361-1-wangliang.w%40bytedance.com
