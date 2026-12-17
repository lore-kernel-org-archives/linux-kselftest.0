Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.238.174.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508964;
	b=OGwZc7aNN+NUe98D6fmV3fHDhWEiuBRNEClFQQ2kDT1vZSOVPex6Ay7yY2NcBz3LO4tO
	 jUonQo2MCpQvaCMVYhhqMbMuuNHgGLXSi3N+E8feydAc/Or7FMuwjvrEjTsEfQXeh1rLq
	 tYjK22AlDZvxDfY4pQ9LCirVLMpNaSvPtTCkJLpjvheOBvt+CX0ThOdWiovXhqeZbSAqD
	 NnBQSjEZ2Zcm96nAtWrYun/tYQnzPdqgcVwMTJ9ASRjdOYxQwdBHxwHfDjhrMNAOyqbyf
	 44k2FJM8U+Eqd7eqhYgAcBsLvIr9MwGCcuzuFUhjCgJ5qh8SC7UPY5Q2mWE/HF4Hi1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508964;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=Px+HWvmqSd7KqCfe3ECu8G6jtVRGT8meyLLMebgekG8=;
	b=isx8/e8QCB2ngVMIkdN2rrFj7qaSxFKpctwzl63+uI3dmPFM1qqljynLKHSazn2KE2CW
	 1CUnoh7vLgvih92y8K4dCXcERUxouAOkiULIykPOK+kazYhrrurPPy/mqCl0mlom+fMMZ
	 iRMPetDq93O1ke749Z5X33mH+mPhlmrvhixXD+kZ4keQILAKNGJVtR38rr0rp3R1R+gve
	 wpESGVmZlU4n89BQeOia8kz+tKIrdDy/dqSAfLN0o/QY/HBKckL36qbzK8ujZKbWT/5ds
	 RyBckj/+5cU0kCiON8EXszGWMm9K6BH+ax4z21qOnl4aa+DxoM9bI3PxQCZkXOxVVhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ssi.bg;
	spf=pass smtp.mailfrom=ssi.bg;
	dkim=pass header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=purgvft5;
	arc=none smtp.remote-ip=193.238.174.39
Received: from mx.ssi.bg (mx.ssi.bg [193.238.174.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8B1606A31D;
	Thu, 17 Dec 2026 12:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA8B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ssi.bg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ssi.bg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=purgvft5
Received: from mx.ssi.bg (localhost [127.0.0.1])
	by mx.ssi.bg (Potsfix) with ESMTP id 81EA8217B5;
	Thu, 17 Dec 2026 14:02:33 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ssi.bg; h=cc:cc
	:content-type:content-type:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=ssi;
	 bh=Px+HWvmqSd7KqCfe3ECu8G6jtVRGT8meyLLMebgekG8=; b=purgvft5HStd
	hUq/FZw3Hu0RaiI/xffMhomGr21Ghe1xNMuq1KNM+MjbKaIHc6xuyULLuLmAZOJd
	xlJOPrIaxRQEWg8+Z8x8m+rsuCyolXu3gU2P+9En3BTg/pI9kazkoi+kWb5suGN9
	8pdx8tGP/Dy8I1O/da5RFtWAohX8MbPHGmjktCV2oVazyHgECsjtgdD4mEf8gRKV
	NOddbkSFh552Lna6fjufVlqRcg9Js/g7UXmP6aOw1VKpSF4Ft1AiFoTLGZjzcVZ3
	y70mycCJ3zohDvB/yKXIUzU/Nw6G0Lc9wcQxRwd/ei/XnvvZMf74YE7AtLRgiW3J
	sbm2TUhQk6/clVOjE+AZrHhBhayl6FFMz5NL7h8EfiQ2p5ZLE1FpGLI0fKVqEtZa
	yb/RBTjUYs6FCwufVD2DRfrSTKmAlWs2Ace/BuBgPQFhl8SMHGpPORYxVMPQCUhg
	OJX+/nPdYwjnrVRSXs3uHIfMG/NLoHVfGjIzIn4OriBADTcUfxeCkfceUhwinJSq
	54EMYwjJeGrvAqap+9ozB9TmNSykIhngPnfiqiWrlJZKbmeKWD/rjcGPoh+9OP25
	cY6dBXmzQZUuOfTKY2Fk9kh+YnHwYWzmHuraLNLZjUsqDk8mOsGE+sxgv2RrAft3
	IRNVl7CgTy+3mBEwVTp1Bdvhp754/Yo=
Received: from box.ssi.bg (box.ssi.bg [193.238.174.46])
	by mx.ssi.bg (Potsfix) with ESMTPS;
	Thu, 17 Dec 2026 14:02:33 +0200 (EET)
Received: from ja.ssi.bg (unknown [213.16.62.126])
	by box.ssi.bg (Potsfix) with ESMTPSA id B669A60708;
	Thu, 17 Dec 2026 14:02:32 +0200 (EET)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by ja.ssi.bg (8.18.2/8.18.2) with ESMTP id 6BHC2QoA024807;
	Thu, 17 Dec 2026 14:02:26 +0200
Date: Thu, 17 Dec 2026 14:02:26 +0200 (EET)
From: Julian Anastasov <ja@ssi.bg>
To: Star Chang <starchang@google.com>
cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>,
        Ido Schimmel <idosch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
        Donald Hunter <donald.hunter@gmail.com>,
        Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v9 1/2] arp: Add arp_no_learn_l2_multicast
 sysctl
In-Reply-To: <20261217063105.1117356-2-starchang@google.com>
Message-ID: <4dae0ad5-c0fb-916e-0163-66c8c50520a2@ssi.bg>
References: <20261217063105.1117356-1-starchang@google.com> <20261217063105.1117356-2-starchang@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII


	Hello,

On Thu, 17 Dec 2026, Star Chang wrote:

> On Wi-Fi, any station that knows the group key can inject frames as
> group-addressed traffic ("Hole-196"). drop_unicast_in_l2_multicast
> already drops unicast IP packets received in link-layer multicast or
> broadcast frames, but ARP is not covered: a broadcast ARP request or
> reply with sip set to the gateway address and sha set to the attacker
> MAC still creates or updates the gateway neighbour entry, so the
> attacker can poison the ARP cache of other stations. ARP requests are
> legitimately broadcast and cannot simply be dropped, and
> drop_gratuitous_arp only catches sip == tip.
> 
> This was found in an internal security review and reproduced in a lab
> on a WPA2-PSK network: a group-addressed ARP reply injected by another
> station changed the victim's gateway neighbour entry to the attacker
> MAC, with no kernel messages.
> 
> Extending drop_unicast_in_l2_multicast to ARP would change the
> behaviour of an existing knob, so add a separate per-device sysctl,
> arp_no_learn_l2_multicast, disabled by default. When it is set, ARP
> packets received in L2 multicast/broadcast frames are not passed to
> neigh_event_ns() or neigh_update(), so they can neither create nor
> change neighbour entries. Requests for local and proxied addresses are
> still answered, even if no neighbour entry could have been created for
> the sender, and neighbours are still learned from ARP packets received
> in unicast frames, such as replies to our own requests.
> 
> This is meant for stations that can send group-addressed frames but not
> unicast frames to us, e.g. Wi-Fi with client isolation; it does not
> protect against ARP sent in unicast frames. Gratuitous ARP and other
> broadcast replies are no longer learned with the knob set, and
> broadcast requests neither add nor update an entry for their sender;
> this is documented.
> 
> These packets are consumed, not dropped: whether a packet would have
> changed an entry depends on the path it takes in arp_process() and on
> the state of the entry (locktime, NUD_PERMANENT, NUD_NOARP), so no drop
> reason is reported for them.
> 
> Also add the new entry to the ipv4-devconf enum of the rt-link netlink
> spec.
> 
> Suggested-by: Julian Anastasov <ja@ssi.bg>
> Signed-off-by: Star Chang <starchang@google.com>

	The patch looks good to me, thanks!

Reviewed-by: Julian Anastasov <ja@ssi.bg>

> ---
>  Documentation/netlink/specs/rt-link.yaml |  2 ++
>  Documentation/networking/ip-sysctl.rst   | 28 +++++++++++++++++
>  include/linux/inetdevice.h               |  2 ++
>  include/uapi/linux/ip.h                  |  1 +
>  net/ipv4/arp.c                           | 40 ++++++++++++++++++------
>  net/ipv4/devinet.c                       |  4 +++
>  6 files changed, 67 insertions(+), 10 deletions(-)
> 
> diff --git a/Documentation/netlink/specs/rt-link.yaml b/Documentation/netlink/specs/rt-link.yaml
> index 81b58633911..c633f184f4d 100644
> --- a/Documentation/netlink/specs/rt-link.yaml
> +++ b/Documentation/netlink/specs/rt-link.yaml
> @@ -374,6 +374,8 @@ definitions:
>          name: bc-forwarding
>        -
>          name: arp-evict-nocarrier
> +      -
> +        name: arp-no-learn-l2-multicast
>    -
>      name: ipv6-devconf
>      enum-name:
> diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
> index 671011c74e1..9116f8d89d0 100644
> --- a/Documentation/networking/ip-sysctl.rst
> +++ b/Documentation/networking/ip-sysctl.rst
> @@ -2253,6 +2253,34 @@ arp_evict_nocarrier - BOOLEAN
>  
>  	Default: 1 (enabled)
>  
> +arp_no_learn_l2_multicast - BOOLEAN
> +	Do not create or update neighbour entries from ARP packets that
> +	are received in link-layer multicast or broadcast frames.
> +	ARP requests for local and proxied addresses are still answered,
> +	and neighbours are still learned from ARP packets received in
> +	unicast frames, such as replies to our own requests.
> +
> +	This prevents stations that can send group-addressed frames but
> +	not unicast frames to this host from changing its neighbour
> +	entries, e.g. on Wi-Fi networks with client isolation, where all
> +	stations share the group key. It does not protect against ARP
> +	sent in unicast frames.
> +
> +	Note that with this set, gratuitous ARP and other broadcast ARP
> +	replies no longer update existing entries or resolve pending
> +	ones, and broadcast requests neither add nor update an entry for
> +	their sender, so traffic to it may need its own ARP resolution.
> +
> +	The interface is considered enabled if either
> +	conf/{all,interface}/arp_no_learn_l2_multicast is set.
> +
> +	Possible values:
> +
> +	- 0 (disabled) - Learn from ARP in multicast/broadcast frames
> +	- 1 (enabled)  - Do not learn from ARP in multicast/broadcast frames
> +
> +	Default: 0 (disabled)
> +
>  mcast_solicit - INTEGER
>  	The maximum number of multicast probes in INCOMPLETE state,
>  	when the associated hardware address is unknown.  Defaults
> diff --git a/include/linux/inetdevice.h b/include/linux/inetdevice.h
> index 6032eea2539..4d933e05b6f 100644
> --- a/include/linux/inetdevice.h
> +++ b/include/linux/inetdevice.h
> @@ -139,6 +139,8 @@ static inline void ipv4_devconf_setall(struct in_device *in_dev)
>  #define IN_DEV_ARP_NOTIFY(in_dev)	IN_DEV_MAXCONF((in_dev), ARP_NOTIFY)
>  #define IN_DEV_ARP_EVICT_NOCARRIER(in_dev) IN_DEV_ANDCONF((in_dev), \
>  							  ARP_EVICT_NOCARRIER)
> +#define IN_DEV_ARP_NO_LEARN_L2_MULTICAST(in_dev) \
> +	IN_DEV_ORCONF((in_dev), ARP_NO_LEARN_L2_MULTICAST)
>  
>  struct in_ifaddr {
>  	struct hlist_node	addr_lst;
> diff --git a/include/uapi/linux/ip.h b/include/uapi/linux/ip.h
> index 5bd7ce934d7..52a44d7aae6 100644
> --- a/include/uapi/linux/ip.h
> +++ b/include/uapi/linux/ip.h
> @@ -189,6 +189,7 @@ enum
>  	IPV4_DEVCONF_DROP_GRATUITOUS_ARP,
>  	IPV4_DEVCONF_BC_FORWARDING,
>  	IPV4_DEVCONF_ARP_EVICT_NOCARRIER,
> +	IPV4_DEVCONF_ARP_NO_LEARN_L2_MULTICAST,
>  	__IPV4_DEVCONF_MAX
>  };
>  
> diff --git a/net/ipv4/arp.c b/net/ipv4/arp.c
> index 3bc8db6ccd6..57fe1d16f0b 100644
> --- a/net/ipv4/arp.c
> +++ b/net/ipv4/arp.c
> @@ -711,6 +711,7 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
>  	struct in_device *in_dev;
>  	u16 dev_type = dev->type;
>  	unsigned char *arp_ptr;
> +	bool l2_bmc_no_learn;
>  	bool is_garp = false;
>  	struct neighbour *n;
>  	struct arphdr *arp;
> @@ -802,6 +803,14 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
>  	if (sip == tip && IN_DEV_ORCONF(in_dev, DROP_GRATUITOUS_ARP))
>  		goto out_free_skb;
>  
> +	/* Any station that can send group-addressed frames (e.g. any
> +	 * station that knows the Wi-Fi group key) can forge the sender
> +	 * of such ARP packets, so optionally do not learn from them.
> +	 */
> +	l2_bmc_no_learn = (skb->pkt_type == PACKET_BROADCAST ||
> +			   skb->pkt_type == PACKET_MULTICAST) &&
> +			  IN_DEV_ARP_NO_LEARN_L2_MULTICAST(in_dev);
> +
>  /*
>   *     Special case: We must set Frame Relay source Q.922 address
>   */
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
> @@ -890,6 +906,10 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
>  		}
>  	}
>  
> +	/* Do not learn from L2 multicast/broadcast ARP either */
> +	if (l2_bmc_no_learn)
> +		goto out_consume_skb;
> +
>  	/* Update our ARP tables */
>  
>  	n = ipv4_neigh_lookup(dev, &sip);
> diff --git a/net/ipv4/devinet.c b/net/ipv4/devinet.c
> index ab56ef5ee56..56a398521a2 100644
> --- a/net/ipv4/devinet.c
> +++ b/net/ipv4/devinet.c
> @@ -2096,6 +2096,8 @@ static const struct nla_policy inet_devconf_policy[IPV4_DEVCONF_MAX + 1] = {
>  		NLA_POLICY_RANGE(NLA_U32, 0, 1),
>  	[IPV4_DEVCONF_DROP_GRATUITOUS_ARP] = NLA_POLICY_RANGE(NLA_U32, 0, 1),
>  	[IPV4_DEVCONF_ARP_EVICT_NOCARRIER] = NLA_POLICY_RANGE(NLA_U32, 0, 1),
> +	[IPV4_DEVCONF_ARP_NO_LEARN_L2_MULTICAST] =
> +		NLA_POLICY_RANGE(NLA_U32, 0, 1),
>  };
>  
>  static int inet_validate_link_af(const struct net_device *dev,
> @@ -2697,6 +2699,8 @@ static struct devinet_sysctl_table {
>  		DEVINET_SYSCTL_RW_ENTRY(ARP_NOTIFY, "arp_notify"),
>  		DEVINET_SYSCTL_RW_ENTRY(ARP_EVICT_NOCARRIER,
>  					"arp_evict_nocarrier"),
> +		DEVINET_SYSCTL_RW_ENTRY(ARP_NO_LEARN_L2_MULTICAST,
> +					"arp_no_learn_l2_multicast"),
>  		DEVINET_SYSCTL_RW_ENTRY(PROXY_ARP_PVLAN, "proxy_arp_pvlan"),
>  		DEVINET_SYSCTL_RW_ENTRY(FORCE_IGMP_VERSION,
>  					"force_igmp_version"),
> -- 
> 2.98.0.rc1.278.g4ba0cf19fe-goog

Regards

--
Julian Anastasov <ja@ssi.bg>

