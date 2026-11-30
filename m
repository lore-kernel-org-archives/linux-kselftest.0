Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020979;
	b=Mmt6dcgDGXvZwcaPheN6eNZEkvngsWBtgR2XKRxgRgYbb1Q++1zwVWtx5oUglACptL3U
	 R9jzjjAPTHeOBOX2Nzs97UGxb8WA9jFojyd0BPzOqnD5n9PqdonjJL8Do4U4a51AWwOQn
	 9GEOvAoG9FINZHLiwQjyVGGeJ/lF/gOP0sqkhuhmTPmcIcZ+FJ/UKSKlOhkrZZYBrCZOx
	 RXlpE2ayADhMJAbsi1s03tN8Ym6kSHXf50c7PqpBfla7uU1UO2Q1eN/7FICAhi8Bkvh0x
	 UI4SlfeTFhXS72h2ol1o5tKKWuy+k7wNxtV4DJVoENrlFqlpdf1c0ttyNEU1gieUXQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=URNM4n/71s1I+zQ2p6InL5al8Zx1n5HhfOkD3TBBj5o=;
	b=0Ti4K21dAuXllRAAdb+e+bjvPBm+SFwFc0Dsh6uvFPDn+b17DHsS13Ys6KLaUIt7KJta
	 sDEkXmpWZv7wdD8gYpD7qdTL4i+i+N87Qj3RikhovhO1INKjDfmic+HOgnNlRIn89OBx7
	 ugWaknJOTIo/nKxvlw3H/idb/rHYEpUapM7Fyq4EdKg7RMCjh8c6VEFxa/gBo1tjYAYAT
	 Lyn4rt3VEy4LGCJu1UNhnwvkxFjD0KsEw075H8nyZVclx1bhaKFgEENMyMAoIkvynCuhh
	 kGs0TOQ0Bpcigi+Gstm3a7C8rcOxCmd5xcbVwDKmCR8V/AVglgoWZAx7Spsc2JRg2sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=XN3nTObj;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613FC606A338
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 06:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 613FC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=XN3nTObj
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b546061d58so3226177c88.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 22:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796020978; x=1796625778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=URNM4n/71s1I+zQ2p6InL5al8Zx1n5HhfOkD3TBBj5o=;
        b=XN3nTObj1b55DxKw1D9HJ7EfnE6Ch8o4/sZoR8RYa/Wr7R3lxiejzV125FzN2QPk+c
         KXEx2ec2//k83Mwsh683v+swF35z7AxwafL4TrdqpX67bReFoox4SISRf4OMcAD+2T6M
         OPEC3YwRrJGI2dF0BSA/sb9zLFAEU0dj9dUZ3dKNk4p6UgkzTfXGq/zcH+2rpsYhFjEZ
         +dWH+aRwb3uteo3DshUNhoaC7dGXyJFyTwkCO9BWNVy6N8ibJyOsk6L7h+zlWnHRxvVp
         JJ4HLs3ViYZgE5vHc/A0oFaQYl2yW2WdmDP/an9o/xQUBaZ0zAiBCdwIGP8hZu5d4mp3
         stqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020978; x=1796625778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=URNM4n/71s1I+zQ2p6InL5al8Zx1n5HhfOkD3TBBj5o=;
        b=F3lgbleoM8r16+t8YYC4DRacc3caFTUTltpRxXLs9Pvwvb7fUlWKEDekvUqGVTvKEZ
         4mUEpHb2Nt1CkbOR5y6JyvZM5paoyeWaYf8ybNspX7ta6quxZzCB1Lj44sHPNHfnRRVE
         o0ccEx5cmhcbU4FLd9hORG3JGQUcu5znpOJCq98/S4rwPcTGYmzlkgxkefO2uYjThq05
         KtmmotNQSl7YaFvDc4kDIgDJvesP9R0A9Cn1LKECRDHQJ9NuhelTkYm89FtkDsu8/3s5
         mZutFuBAYyg1+wsjN2JH57HmGNnSj6X5/ULxjkPHzrbBXASfNfcEokYfXQe/dcX+dX2P
         Nevg==
X-Forwarded-Encrypted: i=1; AL+hErH0Wj5ZqzmIO88rE+IYpT778sP1wjHR/i4fBEZ0FqUZTOmpRbT+2yPrOokW0tlEMmkHz7I0uHPiIrxorTTji4M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Pq46xzpAcyNs02yWW5Bd7ZuwiFNy6fnqSW7VKcNr73xSmDs2h
	DTybA5YhgyeNIWfE1GY5GSAakLrHDO3W61XMuv1GTB+Um2xo8cr1pj2O6sXV7tGRaQM=
X-Gm-Gg: AZFdTZd4wnzLYW5Bq1YjGpwpwHe024zNkgqFy05biDLOnYxMTbuPMJ6wHgGaprgrog6
	szuqdh/fNKQrlrtmtpVirZD6+hzjmaM+CfQGHzmlFOOdPBrHNouRso+U3mw8bHBZ21gqYcM9hMY
	LgLRPqyKm/RzljN3h6t3XnokpbiMJiah9dsSYrh/DqamMC4oKXZ/LpfjlmsHPD1ml8uaUVB0lA9
	YkgN83VmMrht2dNab7OQ7YS4im80vIKro5OlI6H8rGzJJ1QcfrOrGllbbSt2f8VxE3BrHquP7j8
	oPzb0K0bpRZy3EgUjCSmxKnYEfcfS6PTBBGkZs8Z2z1XHR4ebaQc28wxzgaPWAwTOFBM935qclB
	mx7y13pWCILNd+cGEgyoJBTGL284swdXAQQ2iCrGEr9olzsWRP+zE/c4gvz+yF8e7lNRNyuMB9v
	aUtjuBIAWmb7x1ZllNGt+OU34uXRMVHsL+I5QgjZccbdDWi+9d/+wUPC7cdEtfSq33GwBikX9v0
	1aGv4n7902G69KHCHFAvvI+KQNOPmIW3mkqPEDOf8O5zcl477XE2l94/mlXgJIgqs78R8VMgQvs
	htnAe1kb8m15UN655BEDW1Ns8nZKfueaxHbYAgn908glUTZq39kg49oJz38weDggp0Xn6U8rN6r
	sdmeR08jrLskpFKz5kgU/JBd9p4uI8mJUdxa4WSUEK5VJHZIz
X-Received: by 2002:a05:701b:2918:b0:192:e5a8:6bae with SMTP id a92af1059eb24-1b570d52afcmr22063683c88.40.1796020978419;
        Sun, 29 Nov 2026 22:42:58 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm94744995eec.15.2026.11.29.22.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:42:57 -0800 (PST)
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
Subject: [PATCH net-next v5 04/12] amt: send the Membership Query over IPv6
Date: Mon, 30 Nov 2026 06:42:41 +0000
Message-ID: <20261130064249.1874523-5-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130064249.1874523-1-omar@blockcast.net>
References: <20261130064249.1874523-1-omar@blockcast.net>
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
