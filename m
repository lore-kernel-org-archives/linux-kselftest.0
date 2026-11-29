Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924023;
	b=lZz+WzYPzJ+VvRUFqDLB2ZFRHmFoi/CnCKeKubhe7xJjWF0vWqHMZFm2HeW2VZN6PDOV
	 DSnKLhi20U9nUzJAVDXMhLl5RkFog96ux6WMmfiYd3u6M1c3/MUimcP5V4yFUS7iDAyGJ
	 AwEgEQF338dKOPA90Jlpl8xQt+6UOaAYCrzRnxKVDfLDm61zw8HELtSsbJYo7uARcskSr
	 iWyCCVFqZLVdODN+2zzni1EvcxysHe7cOdXg9dx9d+1QWGHuhNsBMZmfYjrXy/XaA9S/L
	 CMgTADyuUwWyR9IlXg+tSjlAK0UtdXXHBm/TD0J3BaxZofRl92euxRdmtM21VNYoQlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=URNM4n/71s1I+zQ2p6InL5al8Zx1n5HhfOkD3TBBj5o=;
	b=NOwFJMG5cqT2lsJ2zB3f4N4WpUThABV/JNj9WOAao8EEF2SSK8dNG+YuvJVuxcVxj1gM
	 4e2yfBegzHINAOzqweiBUuw6ERRjlZjh1UELxUa6oA6MdpluSgHjImfFFy2p+rxkut4mU
	 vtnlcKQ3m0EXLf7VSQKvg3KwJ3PLld6kDzVYbBawqVDhJFb1LuquZhokeefY5Kym1znJK
	 UfRV3oVggotc8qdzKJJKxTfHsXSHPhfn34ezpoE1zhFFNOE/u+RRSW57yzEsNonEVieLY
	 UmysnK3KON3X5ygbo9rzKfOHQbEiN6s7SScOrXz/OJHM3VFp7HGk3Zp9kiBBXhNbnIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=HDCqKqmE;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F0E606A6AE
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 03:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F0E606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=HDCqKqmE
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b59dfe466bso1804738c88.1
        for <linux-kselftest@vger.kernel.org>; Sat, 28 Nov 2026 19:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1795924022; x=1796528822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=URNM4n/71s1I+zQ2p6InL5al8Zx1n5HhfOkD3TBBj5o=;
        b=HDCqKqmE7HsFXnLiLkBiOeLm4MJ2RW2HMc2aGivC6rbpaxaCQQoy/Wb2XsrUIdKBxf
         9C0bJLGih71VXJNEItF6wuRlTFW6JhiaPJljMGgKfe3v3g4WgOeiy2Rf1oIPJoSoWKsY
         qloI8niBDZd2+cdqQ5gCWC5X5RQ0KH1Tp4uyNTKdZ+qfu1w/nVhgtNRC+Lu5SC94fool
         DcS9/YU/xTCHnL96G2bJyQ6LDPhJTVf6Myd5sCJJMAJzxhIhd5DqHE/DW7hqDneObVCn
         /tMCvPvtQnobsNyzBJGvmujraF+W4J9dEb90XSRvmUCbhobPrGxq0RexwPPSzLuNu6iA
         W2Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924022; x=1796528822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=URNM4n/71s1I+zQ2p6InL5al8Zx1n5HhfOkD3TBBj5o=;
        b=g1gjMiH2TU9+kH9BoUqWnPYTKybT1JGkGyccz39tax7kiIZbJ3KimAdlFYShiUYKXA
         2HxelO3rCoXWSqUtZQqVkQn+mmL5Lbs1D8O0fkX4UOe0tgueULx+PTx3iO2isCp7/bka
         sZLQa0hL+5Ny4glq2seca59GT7CdFdXdranEKvCqa/NRyzzBSIz4ULxMOGaetrkCIDik
         WEjm2nsQ8x97Kw35e87YC7IU4t3qxOZ5mrNiFwg03TTltR8n5LYOv/PWRs22RzfGZWI9
         w1T7G44iwkQNfNiWiPUaiNdiy69cjxDFgd8mlWqYVkhjWNnIQeYN7o+8GsEko1PkQzV7
         lrrQ==
X-Forwarded-Encrypted: i=1; AL+hErEGlY2WAKcfPNocp51TmeWu5MuWqzF/lOOEnJKbaknOdtwy0MB22LZZi3meXMq/J3rlmn4Sd9oSujTRw5camzo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZLmPCe/rKM345bjeOgERmZ5YOF1PoiFQhavBid3R874GwxPPa
	wm76Kj+mbdcyDrCc557Wb8wv3/6kM4MnTZ0RUi4yCOqxC2IlJxoEr+b6wUYw7g9XtcM=
X-Gm-Gg: AZFdTZeGLFlZw/T3Qu2E4IaWxLRn2egkueYtEXlwpBLRq6h62LJzuVDO4J8taWJlzPF
	nNAE3y9+1U66KT6E1RL32rlkG8slPc8gMitYxZzr8ScoNn7ayatSOMIV91+XvqCvNCUPSCHo1+j
	IcOOYXCnB7K4l+tKrbyULxd5xvY1s39HPq5agrfZcFHW5wurAfqQxdtXGhq+CzoSDao8AslZkRO
	y5y3znW8WD0QeF8L8bZr6B3ntWyUNvCVN1yb1R1ubNM6PUNbhBxpCwYdASNszBHSRiRk+OR90fN
	Z+Exlk0xRyZ1XPN56QdfYdwYyoXPB96w8eS0Rp3oOJmzydFtXNzQDYTCU8lqLk6utxlCJF66cOU
	F0lqAdCKlExxR4WTZoVlnfwMnXpR1RAQTS2sfid5zZdhaLhOGFxZtUESrHLQaWWdJiwwBnJOmgt
	BUWZoxnt9UXcg9fx4Tm0sAIeTW1h7UWHMqTBFQjT6Mlpx3rUUnu5xtTRK82WG7qvW3o/wem54Aq
	NJTToDATTXM8WLS9lJFuQgqEjUTCpYkY3lWMd8LxS+ge/kchNvpZGIcCevZueRTMo0ddRakrIrw
	1hYo2S0m6mmHN0FkaYoTHM6HhjxDuA9IM42rOCjspcScnEGFNMHLpR7Hx5VIfrIgSqCVmtB3v3p
	CjFKfr3YXj1knckFzviLcER2v3y5Z
X-Received: by 2002:a05:701b:4502:10b0:1b5:747f:95e5 with SMTP id a92af1059eb24-1b5747f9673mr18572268c88.7.1795924021824;
        Sat, 28 Nov 2026 19:47:01 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm61119077c88.4.2026.11.28.19.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:47:00 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v4 04/12] amt: send the Membership Query over IPv6
Date: Sun, 29 Nov 2026 03:46:44 +0000
Message-ID: <20261129034652.1853485-5-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129034652.1853485-1-omar@blockcast.net>
References: <20261129034652.1853485-1-omar@blockcast.net>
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

After the Request, a relay answers each gateway with a Membership Query
through amt_send_membership_query(), which routes and transmits only
over IPv4.

Rather than adding an IPv6 twin of the function, move its routing and
transmit step into amt_udp_xmit(). Given an skb that already carries
the AMT message, a union amt_addr destination and the port pair, it
sends over the device's family: ip_route_output_key() and
udp_tunnel_xmit_skb() for IPv4, as before, and amt_route6() and
udp_tunnel6_xmit_skb(), which fills in the mandatory IPv6 UDP checksum,
for IPv6. Both use AMT_TOS, as the IPv4 path and the IPv6 control
messages do. udp_tunnel_xmit_skb() scrubs the skb in iptunnel_xmit(),
but udp_tunnel6_xmit_skb() does not, so the IPv6 path calls
skb_scrub_packet() itself. Otherwise the conntrack entry and extensions
of the inner packet would stay on the outer one, which conntrack would
then pass as an already tracked flow. The Query is built here and has
none; the Multicast Data and Membership Update sent through this helper
later do.

amt_send_membership_query() sizes its headroom for the outer family
with amt_ip_hlen(), builds the AMT header and hands the skb to
amt_udp_xmit(). The route lookup now runs after the header push; on a
route failure the caller still frees the skb. Nothing sets
amt->local_ipv6 yet, so amt_v6() is false for every device and the IPv6
branch of amt_udp_xmit() cannot run; the only change that takes effect
is that the IPv4 route lookup now runs after the header push.

The v6 argument keeps its meaning: it selects the inner protocol, IGMP
or MLD, which is independent of the outer family, so an IPv6 relay
queries for both. The relay's General Query, which amt_send_igmp_gq()
and amt_send_mld_gq() send through amt_send_membership_query(), takes
the IPv6 path once a device can have one. Both now take the gateway's
endpoint as a union amt_addr, as amt_send_membership_query() does.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 127 +++++++++++++++++++++++++++++++---------------
 1 file changed, 86 insertions(+), 41 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 386dec11a..8da1e73b1 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -98,6 +98,12 @@ static bool amt_v6(const struct amt_dev *amt)
 	return IS_ENABLED(CONFIG_IPV6) && !ipv6_addr_any(&amt->local_ipv6);
 }
 
+/* Length of the outer IP header for the device's family. */
+static unsigned int amt_ip_hlen(const struct amt_dev *amt)
+{
+	return amt_v6(amt) ? sizeof(struct ipv6hdr) : sizeof(struct iphdr);
+}
+
 /* Snapshot the outer source address of a received AMT message. */
 static void amt_outer_saddr(const struct amt_dev *amt,
 			    const struct sk_buff *skb, union amt_addr *addr)
@@ -1014,16 +1020,17 @@ out:
 
 static bool amt_send_membership_query(struct amt_dev *amt,
 				      struct sk_buff *skb,
-				      __be32 daddr, __be16 dport,
+				      const union amt_addr *daddr,
+				      __be16 dport,
 				      __be32 nonce, u64 mac,
 				      bool v6);
 
-/* The destination is passed by value rather than as a tunnel: a Request is
- * unauthenticated, so no tunnel state is created or changed for it - see
- * amt_request_handler().
+/* The destination is a pointer to the caller's copy of the endpoint, not a
+ * tunnel: a Request is unauthenticated, so no tunnel state is created or
+ * changed for it - see amt_request_handler().
  */
-static void amt_send_igmp_gq(struct amt_dev *amt, __be32 daddr, __be16 dport,
-			     __be32 nonce, u64 mac)
+static void amt_send_igmp_gq(struct amt_dev *amt, const union amt_addr *daddr,
+			     __be16 dport, __be32 nonce, u64 mac)
 {
 	struct sk_buff *skb;
 
@@ -1112,8 +1119,8 @@ static struct sk_buff *amt_build_mld_gq(struct amt_dev *amt)
 	return skb;
 }
 
-static void amt_send_mld_gq(struct amt_dev *amt, __be32 daddr, __be16 dport,
-			    __be32 nonce, u64 mac)
+static void amt_send_mld_gq(struct amt_dev *amt, const union amt_addr *daddr,
+			    __be16 dport, __be32 nonce, u64 mac)
 {
 	struct sk_buff *skb;
 
@@ -1129,8 +1136,8 @@ static void amt_send_mld_gq(struct amt_dev *amt, __be32 daddr, __be16 dport,
 	}
 }
 #else
-static void amt_send_mld_gq(struct amt_dev *amt, __be32 daddr, __be16 dport,
-			    __be32 nonce, u64 mac)
+static void amt_send_mld_gq(struct amt_dev *amt, const union amt_addr *daddr,
+			    __be16 dport, __be32 nonce, u64 mac)
 {
 }
 #endif
@@ -1247,6 +1254,66 @@ static void amt_req_work(struct work_struct *work)
 				 msecs_to_jiffies(100));
 }
 
+/* Route an AMT-encapsulated skb to @daddr and send it over the device's
+ * outer family. The caller has already pushed the AMT header; @dscp only
+ * steers the IPv4 route lookup.
+ */
+static int amt_udp_xmit(struct amt_dev *amt, struct sock *sk,
+			struct sk_buff *skb, const union amt_addr *daddr,
+			__be16 sport, __be16 dport, dscp_t dscp)
+{
+	struct rtable *rt;
+	struct flowi4 fl4;
+
+	if (amt_v6(amt)) {
+		struct dst_entry *dst;
+
+		dst = amt_route6(amt, sk, &amt->local_ipv6, &daddr->ip6,
+				 sport, dport);
+		if (IS_ERR(dst)) {
+			netdev_dbg(amt->dev, "no route to %pI6c\n",
+				   &daddr->ip6);
+			return PTR_ERR(dst);
+		}
+		/* iptunnel_xmit() scrubs the IPv4 tunnel skb, but
+		 * udp_tunnel6_xmit_skb() does not, so drop the inner
+		 * packet's conntrack and extensions here. Links cannot
+		 * cross netns, so this is never xnet.
+		 */
+		skb_scrub_packet(skb, false);
+		udp_tunnel6_xmit_skb(dst, sk, skb, amt->dev, &amt->local_ipv6,
+				     &daddr->ip6, AMT_TOS,
+				     ip6_dst_hoplimit(dst), 0, sport, dport,
+				     false, 0);
+		return 0;
+	}
+
+	memset(&fl4, 0, sizeof(struct flowi4));
+	fl4.flowi4_oif         = amt->stream_dev->ifindex;
+	fl4.daddr              = daddr->ip4;
+	fl4.saddr              = amt->local_ip;
+	fl4.flowi4_dscp        = dscp;
+	fl4.flowi4_proto       = IPPROTO_UDP;
+	rt = ip_route_output_key(amt->net, &fl4);
+	if (IS_ERR(rt)) {
+		netdev_dbg(amt->dev, "no route to %pI4\n", &daddr->ip4);
+		return PTR_ERR(rt);
+	}
+
+	udp_tunnel_xmit_skb(rt, sk, skb,
+			    fl4.saddr,
+			    fl4.daddr,
+			    AMT_TOS,
+			    ip4_dst_hoplimit(&rt->dst),
+			    0,
+			    sport,
+			    dport,
+			    false,
+			    false,
+			    0);
+	return 0;
+}
+
 static bool amt_send_membership_update(struct amt_dev *amt,
 				       struct sk_buff *skb,
 				       bool v6)
@@ -1377,17 +1444,17 @@ static void amt_send_multicast_data(struct amt_dev *amt,
  *
  * No per-source state is read or created: the gateway echoes the nonce and
  * the keyed MAC in its Membership Update, where the MAC is recomputed, so
- * everything this needs is passed by value.
+ * everything this needs is passed in: the nonce and the MAC by value, the
+ * endpoint as a pointer to the caller's copy.
  */
 static bool amt_send_membership_query(struct amt_dev *amt,
 				      struct sk_buff *skb,
-				      __be32 daddr, __be16 dport,
+				      const union amt_addr *daddr,
+				      __be16 dport,
 				      __be32 nonce, u64 mac,
 				      bool v6)
 {
 	struct amt_header_membership_query *amtmq;
-	struct rtable *rt;
-	struct flowi4 fl4;
 	struct sock *sk;
 	int err;
 
@@ -1396,23 +1463,11 @@ static bool amt_send_membership_query(struct amt_dev *amt,
 		return true;
 
 	err = skb_cow_head(skb, LL_RESERVED_SPACE(amt->dev) + sizeof(*amtmq) +
-			   sizeof(struct iphdr) + sizeof(struct udphdr));
+			   amt_ip_hlen(amt) + sizeof(struct udphdr));
 	if (err)
 		return true;
 
 	skb_reset_inner_headers(skb);
-	memset(&fl4, 0, sizeof(struct flowi4));
-	fl4.flowi4_oif         = amt->stream_dev->ifindex;
-	fl4.daddr              = daddr;
-	fl4.saddr              = amt->local_ip;
-	fl4.flowi4_dscp        = inet_dsfield_to_dscp(AMT_TOS);
-	fl4.flowi4_proto       = IPPROTO_UDP;
-	rt = ip_route_output_key(amt->net, &fl4);
-	if (IS_ERR(rt)) {
-		netdev_dbg(amt->dev, "no route to %pI4\n", &daddr);
-		return true;
-	}
-
 	amtmq		= skb_push(skb, sizeof(*amtmq));
 	amtmq->version	= 0;
 	amtmq->type	= AMT_MSG_MEMBERSHIP_QUERY;
@@ -1426,18 +1481,8 @@ static bool amt_send_membership_query(struct amt_dev *amt,
 		skb_set_inner_protocol(skb, htons(ETH_P_IP));
 	else
 		skb_set_inner_protocol(skb, htons(ETH_P_IPV6));
-	udp_tunnel_xmit_skb(rt, sk, skb,
-			    fl4.saddr,
-			    fl4.daddr,
-			    AMT_TOS,
-			    ip4_dst_hoplimit(&rt->dst),
-			    0,
-			    amt->relay_port,
-			    dport,
-			    false,
-			    false,
-			    0);
-	return false;
+	return amt_udp_xmit(amt, sk, skb, daddr, amt->relay_port, dport,
+			    inet_dsfield_to_dscp(AMT_TOS));
 }
 
 static netdev_tx_t amt_dev_xmit(struct sk_buff *skb, struct net_device *dev)
@@ -3265,10 +3310,10 @@ static bool amt_request_handler(struct amt_dev *amt, struct sk_buff *skb)
 
 	mac = amt_relay_mac(&saddr, udph->source, amtrh->nonce, &key);
 	if (!amtrh->p)
-		amt_send_igmp_gq(amt, saddr.ip4, udph->source, amtrh->nonce,
+		amt_send_igmp_gq(amt, &saddr, udph->source, amtrh->nonce,
 				 mac);
 	else
-		amt_send_mld_gq(amt, saddr.ip4, udph->source, amtrh->nonce,
+		amt_send_mld_gq(amt, &saddr, udph->source, amtrh->nonce,
 				mac);
 
 	return false;
