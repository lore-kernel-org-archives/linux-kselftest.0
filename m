Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489074;
	b=Vy2K7ObXsgNBBJ9Nkis9dlgMccPsB3dgPG2hLVZzwN1E8MDFYS3DNMD2m6VmF9AWgg0M
	 B8tO8dY7PDghFaRwfrnIYYvWX4Td7DxCIUDyUZ/FO8GUzCdQJ+ZjSCSN4MbgQRKexBh28
	 SKWdXyyU9NtoYLe9mXuvJVottJXMQogJV+WQhqaZfqCEyxH2/zWNzNP6Mo5lCkXG6fjt5
	 0Fnk7M2pYQa1tFyAlq71+uvw3ROzOrN7R371D7xKXkT36rynQl3YUE5VOi7d1MYyx8SDg
	 sfs2fMdds6e2hBwnj0wSjIQo/NAMfN9ZZwZz+lmb5s/EOjNdmH0C5a+87ykOtPt/sgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fg3e4kXjt4zBcfN+edQkjtZw4ONomqwNMi4eh2USFyU=;
	b=Op6zEkCNfiacl9joNQafmUElf3aIcomTXihNBw/6Pv1Z6M/KiKLpxYkTHZE7Rtc26HN4
	 iZ2+onKUfeoR7UrYbajnBEs6rzlh0QGZCtgCQmfgEtUHXoUJp4+b5SaKAdl5nl8naNnie
	 rUP2h4dGov6O7KY5HZz6dwwIf6Bqo9MVSxho1n0wH+rRM1QsKJcrM1TUlGZ14/NsSrHtS
	 GrLZuCvXA/At4bBV2/UVGy0waFmMHcRWiJGIw81nOkkokGf8IkDMYiLOYT0Jf/cGBmOlK
	 gIV8iTfMwMmiEJhROqpq6BfWkpwdvKjI9A/5fZ17yVevcYOYqvReX9cK1Xe9FYsc9Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--starchang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p49yu+N4;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE202606A331
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 06:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE202606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--starchang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p49yu+N4
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4cbf700ddccso349706b6e.0
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 22:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797489073; x=1798093873; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fg3e4kXjt4zBcfN+edQkjtZw4ONomqwNMi4eh2USFyU=;
        b=p49yu+N4P81qSnNdTjVdgd+2X1NYOeR0lsty0LnSE/yg5NQWMkrHD2kRMKSIVUxw7S
         EwdmZiNrX4F1z3Qn2UBP30tGpQoAQzR6QoeJFI9AXyYlDup1nSkyH0KxW14X0zDAkwFI
         NQ1ErVxxIV/3P+cqhxH+kEWLdoNRA5IBkf+CoIACfuBc05iEIGEGo2ZWkbgN9nBhI7eA
         P3BBSi6Zx6mZcdLsdCFMADjyelE2uu6TeDvO6lp8WLo3ZctsMxNnAgbErE3SSqIi6np7
         u4eicrq4XATHMtBVKTRWIqJC4yOTuAM0aIREy050RvYV2utm68W6pfkLscJuh3fTP5Uj
         O8CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489073; x=1798093873;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fg3e4kXjt4zBcfN+edQkjtZw4ONomqwNMi4eh2USFyU=;
        b=OMORPYLcxp86ktAAisDJ9Z3L+ea21Pmd089m3/q5qVoN0TqMhc/Qez8rUVv7ksuzWt
         Uh1vxgRpac51/DNAH0Fjn6U+3OYDS5i5LIGhYsMZoLHIOveCvmcx+bJbp/J8ZX3T4sPs
         kaezlzzWVzb6MXMw8yW7BaAvcrt0kKiBum/fHQrUNZohLklUEwbi8kk8eDIJcjZGM/Jd
         vMyob4KjkyVbBe659bNbxjoDP/yHGETDe3Nl7z95fCTN7ulpODQwCg6AaVnv1REf3gB3
         dio4rnk5DGTXUhwwdBXmcngE+w0sJLW8l44bBRQM8+r1WRjfleNVHFJUE0D04dfRHJQt
         6oqw==
X-Forwarded-Encrypted: i=1; AL+hErFTYwXSgb8/SEwKCMu0rpU7BhQ02jOwCB2pXvwIfligZSVmjQtwcm20Bhqm27fJif2+L6coiu+OO+mEAz4FVZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFX12KAoyg/D59gXRd0wyagNJJCG8YBcEZwwJR3Gt8V1NpD+xCt
	8v5RKGSRgYnyAkLvP8eAZxJOiBZR8fwfVZ4ULn1nxRQWY4fJ2JzbGSMq+klupiWvEK6sPgaTiV/
	89zEVe7t80QwxYlavyQ==
X-Received: from oiaj5-n1.prod.google.com ([2002:a05:6808:8185:10b0:580:3e20:6f0e])
 (user=starchang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4f07:b0:4f5:7723:4c9c with SMTP id 5614622812f47-58271b1b4e9mr436378b6e.30.1797489072418;
 Wed, 16 Dec 2026 22:31:12 -0800 (PST)
Date: Thu, 17 Dec 2026 06:31:04 +0000
In-Reply-To: <20261217063105.1117356-1-starchang@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217063105.1117356-1-starchang@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217063105.1117356-2-starchang@google.com>
Subject: [PATCH net-next v9 1/2] arp: Add arp_no_learn_l2_multicast sysctl
From: Star Chang <starchang@google.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>, Julian Anastasov <ja@ssi.bg>, 
	Donald Hunter <donald.hunter@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wi-Fi, any station that knows the group key can inject frames as
group-addressed traffic ("Hole-196"). drop_unicast_in_l2_multicast
already drops unicast IP packets received in link-layer multicast or
broadcast frames, but ARP is not covered: a broadcast ARP request or
reply with sip set to the gateway address and sha set to the attacker
MAC still creates or updates the gateway neighbour entry, so the
attacker can poison the ARP cache of other stations. ARP requests are
legitimately broadcast and cannot simply be dropped, and
drop_gratuitous_arp only catches sip == tip.

This was found in an internal security review and reproduced in a lab
on a WPA2-PSK network: a group-addressed ARP reply injected by another
station changed the victim's gateway neighbour entry to the attacker
MAC, with no kernel messages.

Extending drop_unicast_in_l2_multicast to ARP would change the
behaviour of an existing knob, so add a separate per-device sysctl,
arp_no_learn_l2_multicast, disabled by default. When it is set, ARP
packets received in L2 multicast/broadcast frames are not passed to
neigh_event_ns() or neigh_update(), so they can neither create nor
change neighbour entries. Requests for local and proxied addresses are
still answered, even if no neighbour entry could have been created for
the sender, and neighbours are still learned from ARP packets received
in unicast frames, such as replies to our own requests.

This is meant for stations that can send group-addressed frames but not
unicast frames to us, e.g. Wi-Fi with client isolation; it does not
protect against ARP sent in unicast frames. Gratuitous ARP and other
broadcast replies are no longer learned with the knob set, and
broadcast requests neither add nor update an entry for their sender;
this is documented.

These packets are consumed, not dropped: whether a packet would have
changed an entry depends on the path it takes in arp_process() and on
the state of the entry (locktime, NUD_PERMANENT, NUD_NOARP), so no drop
reason is reported for them.

Also add the new entry to the ipv4-devconf enum of the rt-link netlink
spec.

Suggested-by: Julian Anastasov <ja@ssi.bg>
Signed-off-by: Star Chang <starchang@google.com>
---
 Documentation/netlink/specs/rt-link.yaml |  2 ++
 Documentation/networking/ip-sysctl.rst   | 28 +++++++++++++++++
 include/linux/inetdevice.h               |  2 ++
 include/uapi/linux/ip.h                  |  1 +
 net/ipv4/arp.c                           | 40 ++++++++++++++++++------
 net/ipv4/devinet.c                       |  4 +++
 6 files changed, 67 insertions(+), 10 deletions(-)

diff --git a/Documentation/netlink/specs/rt-link.yaml b/Documentation/netlink/specs/rt-link.yaml
index 81b58633911..c633f184f4d 100644
--- a/Documentation/netlink/specs/rt-link.yaml
+++ b/Documentation/netlink/specs/rt-link.yaml
@@ -374,6 +374,8 @@ definitions:
         name: bc-forwarding
       -
         name: arp-evict-nocarrier
+      -
+        name: arp-no-learn-l2-multicast
   -
     name: ipv6-devconf
     enum-name:
diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
index 671011c74e1..9116f8d89d0 100644
--- a/Documentation/networking/ip-sysctl.rst
+++ b/Documentation/networking/ip-sysctl.rst
@@ -2253,6 +2253,34 @@ arp_evict_nocarrier - BOOLEAN
 
 	Default: 1 (enabled)
 
+arp_no_learn_l2_multicast - BOOLEAN
+	Do not create or update neighbour entries from ARP packets that
+	are received in link-layer multicast or broadcast frames.
+	ARP requests for local and proxied addresses are still answered,
+	and neighbours are still learned from ARP packets received in
+	unicast frames, such as replies to our own requests.
+
+	This prevents stations that can send group-addressed frames but
+	not unicast frames to this host from changing its neighbour
+	entries, e.g. on Wi-Fi networks with client isolation, where all
+	stations share the group key. It does not protect against ARP
+	sent in unicast frames.
+
+	Note that with this set, gratuitous ARP and other broadcast ARP
+	replies no longer update existing entries or resolve pending
+	ones, and broadcast requests neither add nor update an entry for
+	their sender, so traffic to it may need its own ARP resolution.
+
+	The interface is considered enabled if either
+	conf/{all,interface}/arp_no_learn_l2_multicast is set.
+
+	Possible values:
+
+	- 0 (disabled) - Learn from ARP in multicast/broadcast frames
+	- 1 (enabled)  - Do not learn from ARP in multicast/broadcast frames
+
+	Default: 0 (disabled)
+
 mcast_solicit - INTEGER
 	The maximum number of multicast probes in INCOMPLETE state,
 	when the associated hardware address is unknown.  Defaults
diff --git a/include/linux/inetdevice.h b/include/linux/inetdevice.h
index 6032eea2539..4d933e05b6f 100644
--- a/include/linux/inetdevice.h
+++ b/include/linux/inetdevice.h
@@ -139,6 +139,8 @@ static inline void ipv4_devconf_setall(struct in_device *in_dev)
 #define IN_DEV_ARP_NOTIFY(in_dev)	IN_DEV_MAXCONF((in_dev), ARP_NOTIFY)
 #define IN_DEV_ARP_EVICT_NOCARRIER(in_dev) IN_DEV_ANDCONF((in_dev), \
 							  ARP_EVICT_NOCARRIER)
+#define IN_DEV_ARP_NO_LEARN_L2_MULTICAST(in_dev) \
+	IN_DEV_ORCONF((in_dev), ARP_NO_LEARN_L2_MULTICAST)
 
 struct in_ifaddr {
 	struct hlist_node	addr_lst;
diff --git a/include/uapi/linux/ip.h b/include/uapi/linux/ip.h
index 5bd7ce934d7..52a44d7aae6 100644
--- a/include/uapi/linux/ip.h
+++ b/include/uapi/linux/ip.h
@@ -189,6 +189,7 @@ enum
 	IPV4_DEVCONF_DROP_GRATUITOUS_ARP,
 	IPV4_DEVCONF_BC_FORWARDING,
 	IPV4_DEVCONF_ARP_EVICT_NOCARRIER,
+	IPV4_DEVCONF_ARP_NO_LEARN_L2_MULTICAST,
 	__IPV4_DEVCONF_MAX
 };
 
diff --git a/net/ipv4/arp.c b/net/ipv4/arp.c
index 3bc8db6ccd6..57fe1d16f0b 100644
--- a/net/ipv4/arp.c
+++ b/net/ipv4/arp.c
@@ -711,6 +711,7 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
 	struct in_device *in_dev;
 	u16 dev_type = dev->type;
 	unsigned char *arp_ptr;
+	bool l2_bmc_no_learn;
 	bool is_garp = false;
 	struct neighbour *n;
 	struct arphdr *arp;
@@ -802,6 +803,14 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
 	if (sip == tip && IN_DEV_ORCONF(in_dev, DROP_GRATUITOUS_ARP))
 		goto out_free_skb;
 
+	/* Any station that can send group-addressed frames (e.g. any
+	 * station that knows the Wi-Fi group key) can forge the sender
+	 * of such ARP packets, so optionally do not learn from them.
+	 */
+	l2_bmc_no_learn = (skb->pkt_type == PACKET_BROADCAST ||
+			   skb->pkt_type == PACKET_MULTICAST) &&
+			  IN_DEV_ARP_NO_LEARN_L2_MULTICAST(in_dev);
+
 /*
  *     Special case: We must set Frame Relay source Q.922 address
  */
@@ -853,14 +862,19 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
 			if (!dont_send && IN_DEV_ARPFILTER(in_dev))
 				dont_send = arp_filter(sip, tip, dev);
 			if (!dont_send) {
-				n = neigh_event_ns(tbl, sha, &sip, dev);
-				if (n) {
-					arp_send_dst(ARPOP_REPLY, ETH_P_ARP,
-						     sip, dev, tip, sha,
-						     dev->dev_addr, sha,
-						     reply_dst);
-					neigh_release(n);
+				n = NULL;
+				/* Still answer, but do not learn the sender */
+				if (!l2_bmc_no_learn) {
+					n = neigh_event_ns(tbl, sha, &sip, dev);
+					if (!n)
+						goto out_consume_skb;
 				}
+				arp_send_dst(ARPOP_REPLY, ETH_P_ARP,
+					     sip, dev, tip, sha,
+					     dev->dev_addr, sha,
+					     reply_dst);
+				if (n)
+					neigh_release(n);
 			}
 			goto out_consume_skb;
 		} else if (IN_DEV_FORWARD(in_dev)) {
@@ -869,9 +883,11 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
 			     arp_fwd_pvlan(in_dev, dev, rt, sip, tip) ||
 			     (rt->dst.dev != dev &&
 			      pneigh_lookup(tbl, &tip, dev)))) {
-				n = neigh_event_ns(tbl, sha, &sip, dev);
-				if (n)
-					neigh_release(n);
+				if (!l2_bmc_no_learn) {
+					n = neigh_event_ns(tbl, sha, &sip, dev);
+					if (n)
+						neigh_release(n);
+				}
 
 				if (NEIGH_CB(skb)->flags & LOCALLY_ENQUEUED ||
 				    skb->pkt_type == PACKET_HOST ||
@@ -890,6 +906,10 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
 		}
 	}
 
+	/* Do not learn from L2 multicast/broadcast ARP either */
+	if (l2_bmc_no_learn)
+		goto out_consume_skb;
+
 	/* Update our ARP tables */
 
 	n = ipv4_neigh_lookup(dev, &sip);
diff --git a/net/ipv4/devinet.c b/net/ipv4/devinet.c
index ab56ef5ee56..56a398521a2 100644
--- a/net/ipv4/devinet.c
+++ b/net/ipv4/devinet.c
@@ -2096,6 +2096,8 @@ static const struct nla_policy inet_devconf_policy[IPV4_DEVCONF_MAX + 1] = {
 		NLA_POLICY_RANGE(NLA_U32, 0, 1),
 	[IPV4_DEVCONF_DROP_GRATUITOUS_ARP] = NLA_POLICY_RANGE(NLA_U32, 0, 1),
 	[IPV4_DEVCONF_ARP_EVICT_NOCARRIER] = NLA_POLICY_RANGE(NLA_U32, 0, 1),
+	[IPV4_DEVCONF_ARP_NO_LEARN_L2_MULTICAST] =
+		NLA_POLICY_RANGE(NLA_U32, 0, 1),
 };
 
 static int inet_validate_link_af(const struct net_device *dev,
@@ -2697,6 +2699,8 @@ static struct devinet_sysctl_table {
 		DEVINET_SYSCTL_RW_ENTRY(ARP_NOTIFY, "arp_notify"),
 		DEVINET_SYSCTL_RW_ENTRY(ARP_EVICT_NOCARRIER,
 					"arp_evict_nocarrier"),
+		DEVINET_SYSCTL_RW_ENTRY(ARP_NO_LEARN_L2_MULTICAST,
+					"arp_no_learn_l2_multicast"),
 		DEVINET_SYSCTL_RW_ENTRY(PROXY_ARP_PVLAN, "proxy_arp_pvlan"),
 		DEVINET_SYSCTL_RW_ENTRY(FORCE_IGMP_VERSION,
 					"force_igmp_version"),
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

