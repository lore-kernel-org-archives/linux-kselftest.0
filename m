Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.220.120.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859238;
	b=FXsJXsC4hXaCClJwrPRLAIxIzCCx9I1fhUqf2irUv5TgOKzMTbqba1+hWThpb1cp2aRI
	 fMnQggGg6i0sM7vQs1FCmHxK4165dY7xfuoQ0V6jZN1Ggcn5YFWHHDIc823AAFlWzJuvG
	 wwBD52cA88EvszWxhOeq19A01Ga4XmxjKAha0asLzS3WS/zdR2ZKrJVcD/DwyY47n3y3z
	 DUrpF7DZLWJJRHgc9+u809a+ERbwwzOZWQfy/HoS5kF/7Q7GqKv712PFwvYITCFB2mm9g
	 S4uKQORvxxc1nhYVfngrq8QimAMIppgIgWsEuV5N5eBdcJGXnMsL21NaE+HUFJZCPpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859238;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=az4DY6ozO2HLahL37IobW4a3qNs+Hfux1n2b5TZslFU=;
	b=TJjUjcPM1rgSRZA+WJNjpLKFE85hxt9vkdGWkhJwjik+wEhXBdcKM8w6q94fq5aGwbTb
	 pYCRy07ZlQ8LSt4MmuBT1/rr8eIH4q2jt6JYruUGgBng79dhJb+moTdGSFTEBd5ldL4mY
	 ej/4xb4PQ+FEgBTt4FYSAej1rks3KSkVE+Kbws6+7sVkSRFYjkvk2ntIEqyGFxeUN2ncx
	 R2zyho/tQAt/3vhOzOVPgcFu/TxcHyRfaZPqGzkE5lsUqbrEObyZRt/WhuwAlKTtg1x0d
	 dYG5RB87XQjRFZou9w4TfZjI13QABniJZNNubH2UDesJ6fQqwBu/e09fuxgPG/HE9EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=grapheneos.org;
	spf=pass smtp.mailfrom=grapheneos.org;
	dkim=pass header.d=grapheneos.org header.i=@grapheneos.org header.a=rsa-sha256 header.s=default header.b=TFCtsTeb;
	arc=none smtp.remote-ip=206.220.120.4
Received: from mail.grapheneos.org (mail.grapheneos.org [206.220.120.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40564606A31D;
	Wed,  9 Dec 2026 23:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40564606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=grapheneos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=grapheneos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=grapheneos.org header.i=@grapheneos.org header.a=rsa-sha256 header.s=default header.b=TFCtsTeb
Received: by mail.grapheneos.org (Postfix) id 44D343C08EEA0;
	Wed, 09 Dec 2026 23:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=grapheneos.org;
	s=default; t=1796859237;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=az4DY6ozO2HLahL37IobW4a3qNs+Hfux1n2b5TZslFU=;
	b=TFCtsTebeGJl/XAkc8wph4L9T2BASgOrTa4DJowWC8ni9oLqVJAI3b57mFN3uXhgSFQ3C/
	nbO2cJ9MhbeIsBy/U2ivTRhE8rp2A56O+4Bs/eAU1XK+8X0Z4md5HEZHPINh7hLlDB3jF6
	SYSlY+ej7ewoEDBYV3/71gUmrkVa3pGGDYOcOIwtno+faFxDAq5p0AqeoxSKZ9576bPnbU
	PXqeVFJ3lh9vNIEg2K66rvNZreuWSpYos+XiM2BzTiz/9zVU71Nq3ww0S4mBDSu30sUbS8
	1Yoee9xk5fK0y1UzegZfbrBt0/3al+DgtlV0sl5NCIsyWTwYw6kpZtZ4Ri4J3g==
From: liamsmith827 <liamsmith827@grapheneos.org>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	liamsmith827@grapheneos.org,
	Liam Smith <liamsmith827@proton.me>
Subject: [PATCH net-next 1/2] ipv4: add net.ipv4.fib_output_require_lookup
Date: Wed,  9 Dec 2026 23:33:30 +0000
Message-ID: <20261209233331.76979-2-liamsmith827@grapheneos.org>
In-Reply-To: <20261209233331.76979-1-liamsmith827@grapheneos.org>
References: <20261209233331.76979-1-liamsmith827@grapheneos.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Liam Smith <liamsmith827@proton.me>

ip_route_output_key_hash_rcu() builds some output routes without
consulting the FIB, or ignores lookup errors:

1. With an oif, traffic to 224.0.0.0/24 or 255.255.255.255, and all
   IGMP, is sent straight through the oif without a lookup.
2. Without an oif, multicast and limited broadcast with a local
   source address are sent through the device that owns the address,
   without a lookup.
3. With an oif, multicast outside 224.0.0.0/24 is looked up, but any
   lookup error (prohibit, unreachable, blackhole or miss) is ignored
   and the packet is sent on-link through the oif.

This is a problem for Android, which implements its VPN "kill switch"
using prohibit rules, with the expectation that all outgoing packets
traverse the rules, and that prohibit is enforced when it is
encountered. Unprivileged applications can choose the oif
(IP_MULTICAST_IF, IP_UNICAST_IF, IP_PKTINFO, etc.) or bind() to an
interface's address and trivially bypass the VPN.

For non-VRF IPv6 aside from MLD and NDP, there are no such shortcuts.
Output routes come from fib6_rule_lookup(), and per-device ff00::/8
routes in the local table keep multicast reachable.

Solve this by adding the per-netns fib_output_require_lookup sysctl
which mandates that IPv4 output routing consults the rules and routes
for these destinations, and that restrictions (prohibit, unreachable,
blackhole) are honored [1]. The sysctl limits the on-link fallback to
lookup misses for interface-bound sends outside a VRF.

For consistency with kernel-generated IPv6 MLD, interface-bound IGMP can
still use the selected output interface directly. This applies to both
kernel-generated IGMP and userspace raw IGMP sockets.

This was originally observed on an Android device, by way of packet
capture.

Tested fib_tests.sh in UML.

Signed-off-by: Liam Smith <liamsmith827@proton.me>
---
 Documentation/networking/ip-sysctl.rst        | 23 +++++++++++++++++++
 .../net_cachelines/netns_ipv4_sysctl.rst      |  1 +
 include/net/netns/ipv4.h                      |  2 ++
 net/ipv4/route.c                              | 20 ++++++++++++----
 net/ipv4/sysctl_net_ipv4.c                    |  9 ++++++++
 5 files changed, 50 insertions(+), 5 deletions(-)

diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
index 671011c74e14..5358e1c2afdc 100644
--- a/Documentation/networking/ip-sysctl.rst
+++ b/Documentation/networking/ip-sysctl.rst
@@ -280,6 +280,29 @@ fib_notify_on_flag_change - INTEGER
         - 1 - Emit notifications.
         - 2 - Emit notifications only for RTM_F_OFFLOAD_FAILED flag change.
 
+fib_output_require_lookup - BOOLEAN
+	Controls whether IPv4 output routing requires a FIB lookup for all
+	multicast and limited broadcast (255.255.255.255) in this network
+	namespace.
+
+	When disabled, multicast and limited broadcast can sometimes be sent
+	directly on an interface without consulting the FIB. In cases where a
+	lookup is performed, bound multicast falls back to on-link delivery
+	after any error, including rejection by a rule or route. The
+	combination of these prevents the FIB from being able to reliably
+	restrict traffic.
+
+	When enabled, output routing consults the rules and routes for these
+	destinations, and restrictions (prohibit, unreachable, blackhole)
+	are honored. The on-link fallback is limited to lookup misses for
+	interface-bound sends outside a VRF.
+
+	Interface-bound IGMP can still use the selected output interface
+	directly. This applies to both kernel-generated IGMP and userspace
+	raw IGMP sockets.
+
+	Default: 0 (disabled)
+
 IP Fragmentation:
 
 ipfrag_high_thresh - LONG INTEGER
diff --git a/Documentation/networking/net_cachelines/netns_ipv4_sysctl.rst b/Documentation/networking/net_cachelines/netns_ipv4_sysctl.rst
index 2833ce6cba1d..56c11b52c037 100644
--- a/Documentation/networking/net_cachelines/netns_ipv4_sysctl.rst
+++ b/Documentation/networking/net_cachelines/netns_ipv4_sysctl.rst
@@ -59,6 +59,7 @@ u8                              sysctl_raw_l3mdev_accept
 u8                              sysctl_tcp_early_demux                                           read_mostly         ip(6)_rcv_finish_core
 u8                              sysctl_udp_early_demux
 u8                              sysctl_nexthop_compat_mode
+u8                              sysctl_fib_output_require_lookup                                                     ip_route_output_key_hash_rcu
 u8                              sysctl_fwmark_reflect
 u8                              sysctl_tcp_fwmark_accept
 u8                              sysctl_tcp_l3mdev_accept                                         read_mostly         __inet6_lookup_established/inet_request_bound_dev_if
diff --git a/include/net/netns/ipv4.h b/include/net/netns/ipv4.h
index 3efbc7f4b4f7..84937ed066d4 100644
--- a/include/net/netns/ipv4.h
+++ b/include/net/netns/ipv4.h
@@ -175,6 +175,8 @@ struct netns_ipv4 {
 
 	u8 sysctl_nexthop_compat_mode;
 
+	u8 sysctl_fib_output_require_lookup;
+
 	u8 sysctl_fwmark_reflect;
 	u8 sysctl_tcp_fwmark_accept;
 	u8 sysctl_tcp_mtu_probing;
diff --git a/net/ipv4/route.c b/net/ipv4/route.c
index 02f043e67b71..fcea627000c0 100644
--- a/net/ipv4/route.c
+++ b/net/ipv4/route.c
@@ -2772,6 +2772,10 @@ struct rtable *ip_route_output_key_hash_rcu(struct net *net, struct flowi4 *fl4,
 	unsigned int flags = 0;
 	struct rtable *rth;
 	int err;
+	bool require_lookup = false;
+
+	if (ipv4_is_multicast(fl4->daddr) || ipv4_is_lbcast(fl4->daddr))
+		require_lookup = READ_ONCE(net->ipv4.sysctl_fib_output_require_lookup);
 
 	if (fl4->saddr) {
 		if (ipv4_is_multicast(fl4->saddr) ||
@@ -2814,6 +2818,8 @@ struct rtable *ip_route_output_key_hash_rcu(struct net *net, struct flowi4 *fl4,
 			 */
 
 			fl4->flowi4_oif = dev_out->ifindex;
+			if (require_lookup)
+				goto lookup;
 			goto make_route;
 		}
 
@@ -2842,6 +2848,8 @@ struct rtable *ip_route_output_key_hash_rcu(struct net *net, struct flowi4 *fl4,
 			if (!fl4->saddr)
 				fl4->saddr = inet_select_addr(dev_out, 0,
 							      RT_SCOPE_LINK);
+			if (require_lookup && fl4->flowi4_proto != IPPROTO_IGMP)
+				goto lookup;
 			goto make_route;
 		}
 		if (!fl4->saddr) {
@@ -2865,12 +2873,13 @@ struct rtable *ip_route_output_key_hash_rcu(struct net *net, struct flowi4 *fl4,
 		goto make_route;
 	}
 
+lookup:
 	err = fib_lookup(net, fl4, res, FIB_LOOKUP_REPORT_MISS);
 	if (err) {
 		res->fi = NULL;
 		res->table = NULL;
 		if (fl4->flowi4_oif &&
-		    (ipv4_is_multicast(fl4->daddr) ||
+		    ((!require_lookup && ipv4_is_multicast(fl4->daddr)) ||
 		     (!fl4->flowi4_l3mdev && err == -ESRCH))) {
 			/* When oif is specified, fib_lookup() is called
 			 * primarily to determine if the destination is
@@ -2879,10 +2888,11 @@ struct rtable *ip_route_output_key_hash_rcu(struct net *net, struct flowi4 *fl4,
 			 * (blackhole, prohibit, unreachable), or if there's a
 			 * routing lookup miss.
 			 *
-			 * Multicast is sent regardless of restriction or miss.
-			 * Non-vrf unicast honors restrictions but allows
-			 * oif-bound sends even when oif has no routes. In both
-			 * cases the destination is assumed on-link.
+			 * With require_lookup false, bound multicast bypasses
+			 * FIB in multiple cases already, so send it here for
+			 * consistency. Non-vrf traffic honors restrictions but
+			 * allows oif-bound sends even when oif has no routes.
+			 * In both cases the destination is assumed on-link.
 			 */
 			if (fl4->saddr == 0)
 				fl4->saddr = inet_select_addr(dev_out, 0,
diff --git a/net/ipv4/sysctl_net_ipv4.c b/net/ipv4/sysctl_net_ipv4.c
index fb0f3124836d..9963ca748fab 100644
--- a/net/ipv4/sysctl_net_ipv4.c
+++ b/net/ipv4/sysctl_net_ipv4.c
@@ -1657,6 +1657,15 @@ static const struct ctl_table ipv4_net_table[] = {
 		.extra1		= SYSCTL_ONE_THOUSAND,
 		.extra2		= &tcp_rto_max_max,
 	},
+	{
+		.procname	= "fib_output_require_lookup",
+		.data		= &init_net.ipv4.sysctl_fib_output_require_lookup,
+		.maxlen		= sizeof(u8),
+		.mode		= 0644,
+		.proc_handler	= proc_dou8vec_minmax,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= SYSCTL_ONE,
+	},
 };
 
 static const struct ctl_table *ipv4_net_table_dup(struct net *net)
-- 
2.47.3

