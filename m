Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185932;
	b=i4YHMCStLCrWpTLeB36SBRVyvPnwyMjOXCOFIKBdL0sxhhJPqyVMWPMMiwM1U6arfKm2
	 k4dOa5Cli6Z0qAabQUZhX9/5llMBhzO2Sac5A+jLzB9Vfn6hMPLEdQcLOQz+saKixPz5p
	 xToL5Ku5lVNQEt/06LEFwiM2Lc720kkW8WT6LI9ogQE1cN/aVNVb01qSr5iBao/QIN/wB
	 RbfblaUlWeWc9Hk6qOO/lz/0gedplTeLHzWULi9xQCjQj3DzB+mabuGUVJ/3HHsmiQYx1
	 Q6l08IVz0lnfK+y37xLaKT1bCdWy6EZc2o8F/XkKLTPjj88a7YQGL2KMfD0SIW1AwhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/Crp93P1zBqQ92dAIDL8xrDda/o8z6zU/V9yszf/rq4=;
	b=1sXHL+nJVkGHAxb5g/uKqHFR17J5TFo59lHCYLicRJex3foYquJfUmaz81T6CCtNN/ga
	 bq+MRdfZmqUbNc0hJUe/jDtTOZbxKohI96GusgzLHdXc65EJRI3S0eJo8BLRnF04Y2pQA
	 kmsR4LeHSsDVbs0eaa1whFSCza2apxfsi8gUKz5vGJ4qmyEJDBBCJ6oLkEy45aVM2jOtw
	 IPWmrzRDTn/knkddZcIIPyWBugxCb8DF1bDkbEpRlm61i2JNES3gPKV9eaWbqvOxaU0i3
	 /BPZTyfMZEe4uW2O6V7Q0/G+NYD8Ea+fP21dam+meYTs+iiuP0zooAdRxSQNq/bP7eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=c+u0Pr84;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE35606A699
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 04:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE35606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=c+u0Pr84
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c336eab8so10133502eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 20:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796185930; x=1796790730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Crp93P1zBqQ92dAIDL8xrDda/o8z6zU/V9yszf/rq4=;
        b=c+u0Pr84GQeTUTBaT8ZKmWHQqo71k+9v04dFqUREHg0YQBheRbLRip9tYycbDUQJAy
         UlyGoV1DbpByjd+Xy2EBdFYCyLtg8DI0+c0F3Qz9F+CbJSPPqBbFD8ne6gQ9LfJg1cvX
         d8I2Tl7vqopjGzrZsC7A7/UI8Ed0E1MWtyRWqnb0GEQlwKDWHNlzUkjJ9i0M7c+1jSlH
         7a4xwXU/91yXS/VuCmmJvnq7xaKAvRWmHhzhkLdeMc/7l+RE6BuVKmFWNKjJYHUMSJb2
         DysB4reF4msSngAqPGHLvFtLdBi3WxEhXJAjdAwYjaMLfwEsfw778f+AC143rhsUzZN9
         VxsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185930; x=1796790730;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Crp93P1zBqQ92dAIDL8xrDda/o8z6zU/V9yszf/rq4=;
        b=dzS58jfTlcYtNR8514PaP5kSm5NAhaW9U9MMipL+K540Q8zROhkuR8mlAXPt7IRbwE
         9/sV5HEBAGecV0KShjlHKoq3c97VeA6h2FOfYx/QLfznleyRdp1r/bDYUucqIzxbG2ig
         C/dXCBZOB5L7xy5fPGdG113UmDyDznxetEo45JQXI9WrxFcW+5Kjz4Zjx2vDbFuOQ4Vd
         dMf/KWcZr6pc/j0qBxtoeeSZOTCjNoUH219F8hG4r1K8mxW959kjeu9eXSAPG5OiW9ML
         qb/jRRM7GHsELLojUsaybRIVuI1ymETycpUWFGSQg0gMWJQLkCex37Yfbv7kdI6SM+mS
         MRlQ==
X-Forwarded-Encrypted: i=1; AL+hErGMaGIKPjSawGVox6AsDaBlj6n5GMMM9XxXXTqKc3o8mkvBPgJhQYgTJnqRenNgfjUX9h97LRZXiQuO3jyw3hk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KgHp0zDKKOMS/Ki0l+nSk7/enBmE+xYMWA7dm5omyz+Bzqhp6
	HaX1uTEsRr7yz0wgFLTvqP/7dEc7Shv4PR/Q9pFmqEdKEjftmbYPcnZug4X1HsZnF/o=
X-Gm-Gg: AZFdTZfmDI9KMOfNcEras24B1oI/9zTMy9f+gBL+KutNSBRuzpNEINgMZX9PxBe7Er1
	CeUsKmDHqJiFKnQ6yg/QNV+1ZZE1SySWd6mobCkkc/9Ad7n/r69/xDcHNhYaIa8m9qUQIykiwb8
	Xc30TIHu+bVQ1VdZqpkUw+LL5x5dAVb3En1Yvj8GVG1+SdI4HZrv9Lfe+6xWmc7aS7hK4iMsSXi
	rKB/0Xi3RNLpnhCx/iUW2aD+lLE815soE/AtnKwOt7hxXMaNJHy4UnntTx65IppkAM1A1TZyNe1
	lNn4JIuu11STVC63MdWGfbz599zU5Au7NC7FrNIFOD1MVRGerDrXV8EMYmwTbMvHYUB8gNQe1aq
	68T0TNSrDNZBrbyuBdq8RoYtC+78vFM1U43piW1FutdhwO+2nZ3YTTHVBgQvAuaKTUhTT10p3fq
	jedGDyjV0yocvdwelkmeivw8e78c6FkewmmpwGIOsYv+zPNasoYZUsymdrsk7dnp4NfBlX/flxA
	ReVfc0u/wTIxPlzx/sGl21YKTbu0WfT9EE0/MFow2uhSA3mod8ucOkpisjO2UbH0lE8cawS7SNQ
	kGuPacntdxHnkc7YrptCrbZVyrin9s9C/ntPff57fRWmsAn1Zuws8VLlgS2Qr7cSnPoCde1uoGf
	Yvb2ySJEeyN2ysY30KH3x2+7TE/c=
X-Received: by 2002:a05:7300:1911:b0:386:ea18:7868 with SMTP id 5a478bee46e88-386ea187930mr24983896eec.2.1796185930067;
        Tue, 01 Dec 2026 20:32:10 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm54632028eec.2.2026.12.01.20.32.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:32:08 -0800 (PST)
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
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v6 04/12] amt: send the Membership Query over IPv6
Date: Wed,  2 Dec 2026 04:31:52 +0000
Message-ID: <20261202043200.286260-5-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202043200.286260-1-omar@blockcast.net>
References: <20261202043200.286260-1-omar@blockcast.net>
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

amt_send_membership_query() routes and sends only over IPv4. Move that
step into amt_udp_xmit(), which takes an skb that carries the AMT
message, a union amt_addr destination and the ports, and sends over the
device's family: ip_route_output_key() and udp_tunnel_xmit_skb() for
IPv4, amt_route6() and udp_tunnel6_xmit_skb() for IPv6, both with
AMT_TOS.

iptunnel_xmit() scrubs the skb but udp_tunnel6_xmit_skb() does not, so
the IPv6 path calls skb_scrub_packet(); otherwise the inner packet's
conntrack entry would stay on the outer one. The Query has none, the
Multicast Data and Membership Update sent through this helper later do.

amt_send_membership_query() sizes its headroom with amt_ip_hlen(), and
the IPv4 route lookup now runs after the header push; on a route failure
the caller still frees the skb. amt_send_igmp_gq() and amt_send_mld_gq()
take the gateway's endpoint as a union amt_addr. The v6 argument still
selects the inner protocol, independent of the outer family.

amt_v6() is still false for every device, so the only effect is the
order of the IPv4 route lookup.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 122 ++++++++++++++++++++++++++++++----------------
 1 file changed, 81 insertions(+), 41 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index bfdce6897..1f4914a63 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -96,6 +96,11 @@ static bool amt_v6(const struct amt_dev *amt)
 	return IS_ENABLED(CONFIG_IPV6) && !ipv6_addr_any(&amt->local_ipv6);
 }
 
+static unsigned int amt_ip_hlen(const struct amt_dev *amt)
+{
+	return amt_v6(amt) ? sizeof(struct ipv6hdr) : sizeof(struct iphdr);
+}
+
 static void amt_outer_saddr(const struct amt_dev *amt,
 			    const struct sk_buff *skb, union amt_addr *addr)
 {
@@ -999,16 +1004,16 @@ out:
 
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
+/* A Request is unauthenticated, so @daddr is the caller's copy of the
+ * endpoint and no tunnel state is touched; see amt_request_handler().
  */
-static void amt_send_igmp_gq(struct amt_dev *amt, __be32 daddr, __be16 dport,
-			     __be32 nonce, u64 mac)
+static void amt_send_igmp_gq(struct amt_dev *amt, const union amt_addr *daddr,
+			     __be16 dport, __be32 nonce, u64 mac)
 {
 	struct sk_buff *skb;
 
@@ -1097,8 +1102,8 @@ static struct sk_buff *amt_build_mld_gq(struct amt_dev *amt)
 	return skb;
 }
 
-static void amt_send_mld_gq(struct amt_dev *amt, __be32 daddr, __be16 dport,
-			    __be32 nonce, u64 mac)
+static void amt_send_mld_gq(struct amt_dev *amt, const union amt_addr *daddr,
+			    __be16 dport, __be32 nonce, u64 mac)
 {
 	struct sk_buff *skb;
 
@@ -1114,8 +1119,8 @@ static void amt_send_mld_gq(struct amt_dev *amt, __be32 daddr, __be16 dport,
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
@@ -1232,6 +1237,63 @@ static void amt_req_work(struct work_struct *work)
 				 msecs_to_jiffies(100));
 }
 
+/* Route and send an AMT message to @daddr over the device's family. Over
+ * IPv6 @dst may hold the route already looked up; it is consumed.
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
+		/* Unlike iptunnel_xmit(), udp_tunnel6_xmit_skb() does not scrub
+		 * the skb.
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
@@ -1362,17 +1424,17 @@ static void amt_send_multicast_data(struct amt_dev *amt,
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
 
@@ -1381,23 +1443,11 @@ static bool amt_send_membership_query(struct amt_dev *amt,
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
@@ -1411,18 +1461,8 @@ static bool amt_send_membership_query(struct amt_dev *amt,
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
@@ -3241,10 +3281,10 @@ static bool amt_request_handler(struct amt_dev *amt, struct sk_buff *skb)
 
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
