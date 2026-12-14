Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291307;
	b=kqOhI3rXFu9J/Znc8QV1n0+Jy4U1wSPm+u7DqgJRQXE4GrysTKvU+XRupiUeWvQupHAD
	 VCjNUDk48xAaG48Lstfr9jq4MaEzPMeOqvcc4d/wHp0sLrkHpD2lxilQSbZ9s/XBmizuS
	 axAOFr1qBYOSdD83r9ZW0FipzvsxHBrz1zBxT2SI+UgjzR5bmv62MKtl1oQc5H+8q8Tcs
	 IQIL3UuAWaKox7KAbq3Zjfa9dm1Dfhh5n5isTsBbuoV0UbnmO2UplVCJuJukGCmbc7Ofq
	 J0OgkuWuoYWoI9rcTjljRzzYoLhImzeIlbglKD3cdoPJPG6bopIgwKgNNFtLNCeMoqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2nASrU/otpsFVgGQRLB9ksTUsTX7iit8617tmpipdOg=;
	b=ktdzNQ7am7iBzC6i61f/ttz/k179IOuChKVupa343ra92Y7/RzRmnA0DKbCiiLykFjeF
	 wwSloFqnvTqu07v/xpmprfKMGd4sSI5s+TSCEst649P4LmN0HFNVCLFrZLwkPOnRZA+ES
	 DVONbof3kIqJwr9ne0OzIz11brwGq38TaETAfxY33LfMwRqv/d2Qp5uZF3zMnvZ9fs6DF
	 7KtMZ8VhfmzzXbAT3efxz51wtP4nVDLDEmmi2whlvi5Rv+o5B1/pUvTp74prwyi0jlFBa
	 Hj0nCioXiXZErgC7JqnH3CHc7GYT0jMIWX/ErRpQZQNJ8k5KQHTipvZlpkG4xgjUBMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=earlPVLC;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F120D606A693
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F120D606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=earlPVLC
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so238481eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291306; x=1797896106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2nASrU/otpsFVgGQRLB9ksTUsTX7iit8617tmpipdOg=;
        b=earlPVLC0QMenjaWr4lM0qw5qs6r+94b3P2En1cSriccYek7exNolgmLdokllqalBN
         lT9hehIAvoB5jHSuoM7C9ZSDNPS5HOq7dpBFVdpwPzL379OVNxQm0WRjKMTbZ7WJM2X/
         l3qaWr2gf3NH5QBF8vKS+vAceLheGugBjTZQdX5ew9/g+bfjnwMZ23EyruGKj4g6bLn4
         ZYm+piYQJXcQZ60CQ9690amp5LpZg3e1ieDJ3iVGPmFm5rqp3u8VhOOJQaf7hSceMUF7
         nBFr7sOYZLNURHB9FPtjW+YbhVRbXOHSc/vo9Qs7uIi9QhA3121Q20JdFJ6WhL6P1MW4
         WxHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291306; x=1797896106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2nASrU/otpsFVgGQRLB9ksTUsTX7iit8617tmpipdOg=;
        b=dK0uxTDJeiNMENP+yb4Tn1OlvGeSr9q8B1uZhYgqMzqFct112Twjp9bOuziMtGB11B
         lvUNJPtOiX3KCjQta5q45a4C5H6/YzEU2ObMRQZh0nHxbN0pwcQpi4w/kHm9P39cxQks
         YyzTDHo2xA+yPSiVSCXvfShiyMIHhnUeJKFjQ/TnUF5qoYSz5zYEnG6w2plzVKzMKfTZ
         O1uMWJj9glkyWBzMfOowj6WQqe7XIvCPQN9MXQvuF+pZXE7K3M0oeIXOVwoT/ZM63qFt
         LmqPLzd/MVj+2w/UaSIREnDzQfYgH2xEDRe8EaH8PeC9j9mx6lG1Jtf6nS+g5Amgo17D
         wjbg==
X-Forwarded-Encrypted: i=1; AL+hErG1IaS+cY2EHVHFF962f/zl7yaCWNMJvkgWkcc+JLp4QqTx+Xdlz3EX3dRU7mUmo2yw07gQYON/iNjwQ2lOFOQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8khlksK58pM6hw/WlmdoujDvuPopxkmy9de0G3iWKQBrmr0Sk/
	iBRONIdoukdUkpRvzjY9+WchE0kUp1vepckamRiwEuw69CAYoXbdJeArkiUUHerPINn02MiY3sk
	DlfHZWP3wag==
X-Gm-Gg: AZFdTZeDQzdOTFG4T5dGOy84JM4kpwhNtl+XYUGT95KdnrEHGSYF4IWbO86fmAeMs4V
	HrTL89CcJu5FNQWAzSJGzxyKKDUMdjwB6KNvKLxyKqh+lrRN/9UjErE/6W9HQPrUzVUEurieCu5
	8q/pQqosoaQ4pA5Mbltj0ak0glasZzDiVK1ktx4k1dYsjy1CdiZ5A7Cm8LG5emZp9daHQ6njSlO
	nmm8IgKjBeUVGtoHqDWFBfM6eqnduSK2A5G+diM6AESftpY75u2sTr0FWsYMr+xxjX/ahvrqm9q
	4vsJDCvtbBS/Kg/1hp4ODEOjXl5SeREIEY1ZFikw1CdFmY0/E54QkL2mTx8IfnTqJIk8lbuRqQ+
	xLnm5ybWoVQQek4wHy2D5d6w90n4R0dFoPvdoZA99w5dncILnV+U/cN1m7jw+YQFNkyMuZ+0lEh
	sjSTScOjxF9Lx/yqM/8kuZddu5SaKO8ugu52O9C3hoVMBj80Pqf4hIDwcwlEKY/kzO60mGNo4lE
	n6fXUUyUTSjHs5+9npoD6YQpBLsqsPLbTfdt55MFHNTXiHJDioJLPWFe1X4g5C41m2pPWpKo9Fk
	RfLrwFI55ub5n9BlYKjdtqsRMOtm46qCKiaa4PyptHXWNGwDbcylQ7WKREAu90tADVkL155WPEp
	llz3JVFFfjoKBKr84adovyo8KG9o=
X-Received: by 2002:a05:7300:114f:10b0:38a:3963:e636 with SMTP id 5a478bee46e88-38a3963e6e0mr1127245eec.9.1797291305949;
        Mon, 14 Dec 2026 15:35:05 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:05 -0800 (PST)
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
Subject: [PATCH net-next v7 04/12] amt: send the Membership Query over IPv6
Date: Mon, 14 Dec 2026 23:34:46 +0000
Message-ID: <20261214233455.666983-5-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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
index 29e518687..537557c66 100644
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
@@ -1002,16 +1007,16 @@ out:
 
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
 
@@ -1100,8 +1105,8 @@ static struct sk_buff *amt_build_mld_gq(struct amt_dev *amt)
 	return skb;
 }
 
-static void amt_send_mld_gq(struct amt_dev *amt, __be32 daddr, __be16 dport,
-			    __be32 nonce, u64 mac)
+static void amt_send_mld_gq(struct amt_dev *amt, const union amt_addr *daddr,
+			    __be16 dport, __be32 nonce, u64 mac)
 {
 	struct sk_buff *skb;
 
@@ -1117,8 +1122,8 @@ static void amt_send_mld_gq(struct amt_dev *amt, __be32 daddr, __be16 dport,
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
@@ -1235,6 +1240,63 @@ static void amt_req_work(struct work_struct *work)
 				 msecs_to_jiffies(100));
 }
 
+/* Route and send an AMT message to @daddr over the device's family. @dscp is
+ * for the IPv4 lookup only: IPv6 always routes on AMT_TOS.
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
@@ -1365,17 +1427,17 @@ static void amt_send_multicast_data(struct amt_dev *amt,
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
 
@@ -1384,23 +1446,11 @@ static bool amt_send_membership_query(struct amt_dev *amt,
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
@@ -1414,18 +1464,8 @@ static bool amt_send_membership_query(struct amt_dev *amt,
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
@@ -3244,10 +3284,10 @@ static bool amt_request_handler(struct amt_dev *amt, struct sk_buff *skb)
 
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
