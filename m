Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310753;
	b=JGERJGca6IF98/Bcs/TTPuWPa3ybzWGA9ABor6N44zFIKFQpDnFX945ZsYLyH3D7FLO3
	 DuqOWtgBAWRs2lX52IpFwf8hSwSrYBViYx8paJeFJ0geq9CVUh5kTUy7uXqJ+xC1+NoTJ
	 4C9ADw1X3++OqTJE/92vPNhNN8iXOePmGmT21XWilzDNF6Vf7Q6XWZe7Ev0gLy5P7OdgV
	 thnKlHPYOc6iMAfpHfSd1oVc4YYJTX683SV/gEZ41RWwfY18pA638h7+PnN+iCidqXGVE
	 eSOKxDkw5vxTTx7CUVxowNk9M7jUSKkUPdEUfnFtpWzXt5TQl5jOmSqWMJfTGifXcQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310753;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OoJaX+tTTFP5f3HKlauTUFK5la4OULBGRsqbvtHJuhw=;
	b=h6eid6hfLTtG93AgW8AS0AyZfd0PTOr6XDcPVmP8d1JTjhmCIJI5lXTQRv7Cw40vIRDT
	 rZveNR96x/MJVt30wFS9kqmkhsc/J4Bm13y9yUvYBvTMm36sQv22XGehvxIigvW5+Ijqf
	 gkaqWq7HkKzQjRicKIHIENEwJilnwCJPPsrtMgTw2gwWQU4Iur70NV7ynllFaySU8NGWX
	 0+vk0ZhvfqCX8aKt8DwuBoqo2r0FhVBML34XG/rexTsp1KVh8OJvOTcK4KhRR+dCeH6hO
	 FSR2dJbRof0SEf4DaAc3aiIgxHg5MMoBDhquVVs6l8e4MgkGid8OkMTyXsLRd6+Axhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IrFRR3yZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7FC606A31D;
	Tue, 15 Dec 2026 04:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IrFRR3yZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E94D11F00936;
	Tue, 15 Dec 2026 04:59:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310752;
	bh=OoJaX+tTTFP5f3HKlauTUFK5la4OULBGRsqbvtHJuhw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IrFRR3yZfd+TAO8zoeYFCQM/hq2LuwK43iuPxnEh1N60WMllK30Lz3I7bIEXm7tRQ
	 CZdrae8AYpItWd4V9yWF2a9QDZkwOJZec0D1ftMBf9FogVL5aQjlf1B7kpZmgTJCbk
	 EWG8Y21KLhkbo/8EFCKoifT+1RTnSoO3lM5GND3R+MGjNKT/MN/642Z7AdgNbDPH+l
	 MXz3t5pypsO8b32z3Rr8Ms8BpKr04Ab1xpjJCFTNgp2VABXNCnM6aqwyGwOPkem3o6
	 aTG7Fq4FbldjvkdbD+Ymwlx1vUCEm+pkg/WyehRomzeGSQU8b/8br4vtcgZQ40f6ZY
	 IU45iLtPgfSIw==
Subject: Re: [PATCH net-next v8 1/2] arp: Add arp_no_learn_l2_multicast sysctl
From: netdev-bot+sashiko@kernel.org
To: starchang@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 dsahern@kernel.org, idosch@nvidia.com, andrew+netdev@lunn.ch, ja@ssi.bg,
 corbet@lwn.net, rdunlap@infradead.org, skhan@linuxfoundation.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 04:59:11 +0000
Message-ID: <179731075149.3136.8756434883537302489@kernel.org>
In-Reply-To: <20261211021618.3608436-2-starchang@google.com>
References: <20261211021618.3608436-2-starchang@google.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says: 'Packets that would have changed the
  link-layer address of an existing entry are dropped with…
- [Low] The patch adds the uAPI enum value
  IPV4_DEVCONF_ARP_NO_LEARN_L2_MULTICAST in include/uapi/linux/ip.h.

--

arp: Add arp_no_learn_l2_multicast sysctl

This adds a per-device sysctl, arp_no_learn_l2_multicast. When it is set,
ARP packets received in link-layer multicast or broadcast frames can no
longer create or update neighbour entries. Requests for local and proxied
addresses are still answered, and packets that try to change an existing
entry are meant to be dropped with SKB_DROP_REASON_UNICAST_IN_L2_MULTICAST.

> diff --git a/include/uapi/linux/ip.h b/include/uapi/linux/ip.h
> index 5bd7ce934d746..52a44d7aae6f8 100644
> --- a/include/uapi/linux/ip.h
> +++ b/include/uapi/linux/ip.h
> @@ -189,6 +189,7 @@ enum
>  	IPV4_DEVCONF_DROP_GRATUITOUS_ARP,
>  	IPV4_DEVCONF_BC_FORWARDING,
>  	IPV4_DEVCONF_ARP_EVICT_NOCARRIER,
> +	IPV4_DEVCONF_ARP_NO_LEARN_L2_MULTICAST,
>  	__IPV4_DEVCONF_MAX
>  };

[Severity: Low]
Should Documentation/netlink/specs/rt-link.yaml be updated along with this
new enum value? The ipv4-devconf enum there still ends at
arp-evict-nocarrier:

      -
        name: bc-forwarding
      -
        name: arp-evict-nocarrier
  -
    name: ipv6-devconf

The conf attribute in ifla-attrs is documented as "u32 indexed by
ipv4-devconf - 1 on output, on input it's a nest". With this patch,
inet_devconf_policy in net/ipv4/devinet.c accepts the new index, and the
kernel emits it in IFLA_INET_CONF. YNL-generated code and the YNL CLI have
no name for the new slot, so they can't decode it or set it by name.

The ipv6-devconf enum in the same file is kept in sync with
include/uapi/linux/ipv6.h. The selftest patch that follows in the series
doesn't touch the spec either.

Would adding "name: arp-no-learn-l2-multicast" after arp-evict-nocarrier
cover it?

> diff --git a/net/ipv4/arp.c b/net/ipv4/arp.c
> index 3bc8db6ccd68e..e770564681f40 100644
> --- a/net/ipv4/arp.c
> +++ b/net/ipv4/arp.c

[ ... ]

> @@ -853,14 +862,19 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
>  			if (!dont_send && IN_DEV_ARPFILTER(in_dev))
>  				dont_send = arp_filter(sip, tip, dev);
>  			if (!dont_send) {
> -				n = neigh_event_ns(tbl, sha, &sip, dev);
> -				if (n) {
> -					arp_send_dst(ARPOP_REPLY, ETH_P_ARP,
> -						     sip, dev, tip, sha,
> -						     dev->dev_addr, sha,
> -						     reply_dst);
> -					neigh_release(n);
> +				n = NULL;
> +				/* Still answer, but do not learn the sender */
> +				if (!l2_bmc_no_learn) {
> +					n = neigh_event_ns(tbl, sha, &sip, dev);
> +					if (!n)
> +						goto out_consume_skb;
>  				}
> +				arp_send_dst(ARPOP_REPLY, ETH_P_ARP,
> +					     sip, dev, tip, sha,
> +					     dev->dev_addr, sha,
> +					     reply_dst);
> +				if (n)
> +					neigh_release(n);
>  			}
>  			goto out_consume_skb;
>  		} else if (IN_DEV_FORWARD(in_dev)) {
> @@ -869,9 +883,11 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
>  			     arp_fwd_pvlan(in_dev, dev, rt, sip, tip) ||
>  			     (rt->dst.dev != dev &&
>  			      pneigh_lookup(tbl, &tip, dev)))) {
> -				n = neigh_event_ns(tbl, sha, &sip, dev);
> -				if (n)
> -					neigh_release(n);
> +				if (!l2_bmc_no_learn) {
> +					n = neigh_event_ns(tbl, sha, &sip, dev);
> +					if (n)
> +						neigh_release(n);
> +				}
>  
>  				if (NEIGH_CB(skb)->flags & LOCALLY_ENQUEUED ||
>  				    skb->pkt_type == PACKET_HOST ||
> @@ -890,6 +906,24 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
>  		}
>  	}
>  
> +	if (l2_bmc_no_learn) {
> +		unsigned char ha[MAX_ADDR_LEN];
> +		bool changed;
> +
> +		/* Only an attempt to change an existing entry is a drop;
> +		 * broadcast requests from other hosts are not.
> +		 */
> +		n = ipv4_neigh_lookup(dev, &sip);
> +		if (!n)
> +			goto out_consume_skb;
> +		neigh_ha_snapshot(ha, n, dev);
> +		changed = memcmp(ha, sha, dev->addr_len) != 0;
> +		neigh_release(n);
> +		if (!changed)
> +			goto out_consume_skb;
> +		goto out_drop_l2_bmc;
> +	}

[Severity: Medium]
The commit message says:

  Packets that would have changed the link-layer address of an existing
  entry are dropped with SKB_DROP_REASON_UNICAST_IN_L2_MULTICAST.

Does arp_process() do that for request-based poisoning?

Take a broadcast ARP request where sip is the gateway, sha is the attacker
MAC and tip is one of the local addresses. It takes the RTN_LOCAL branch
above. neigh_event_ns() is skipped, a reply is sent, and the branch always
ends in:

			goto out_consume_skb;

So the packet goes through consume_skb() and returns NET_RX_SUCCESS. Before
this patch, the same packet went through neigh_event_ns() with
NEIGH_UPDATE_F_OVERRIDE and overrode the gateway entry.

The proxy/forward branch behaves the same way. It either replies and goes
to out_consume_skb, or calls pneigh_enqueue() and goes to out_free_dst.
Neither path reaches this check.

That makes this memcmp() block the only way to reach out_drop_l2_bmc. Drop
monitors would see reply-based attempts, but never the request-to-us form.

There is also a problem in the other direction. The memcmp() compares only
the hardware address and ignores nud_state. Would a broadcast ARP whose sha
differs from a NUD_PERMANENT or NUD_NOARP entry be counted as a change drop
here? Without the knob, __neigh_update() would not have changed that entry:

net/core/neighbour.c:__neigh_update() {
    ...
	if (!(flags & NEIGH_UPDATE_F_ADMIN) &&
	    (old & (NUD_NOARP | NUD_PERMANENT)))
		goto out;
    ...
}

Learning is suppressed on every path while the knob is set. The mismatch is
between the drop accounting, the return value and the commit message.

> +
>  	/* Update our ARP tables */
>  
>  	n = ipv4_neigh_lookup(dev, &sip);

[ ... ]

> @@ -953,6 +987,11 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
>  	dst_release(reply_dst);
>  	return NET_RX_SUCCESS;
>  
> +out_drop_l2_bmc:
> +	dst_release(reply_dst);
> +	kfree_skb_reason(skb, SKB_DROP_REASON_UNICAST_IN_L2_MULTICAST);
> +	return NET_RX_DROP;
> +

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211021618.3608436-1-starchang%40google.com
