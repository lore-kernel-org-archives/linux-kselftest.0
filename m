Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020984;
	b=WecmZT+SoLrgjAR94y9d+GT0KY0P2Xhau2Dy65JRmEtaz3K68Su8a1va+iU3hPmFjYIJ
	 Kf7hR33+H9NIieKPXAN/lLHfj1MZmdvWkocs8B2Oj9Aeq9jWzuA1E1Lr4srdvU768FMpF
	 DOSdBomYpaIVb9gRjYFWLRjzL5XETDYxUch4OsoauQLndKpKt02fb08AaLtOL2+h8uZaR
	 0MSP9y2nj3QMktECFa/uPpmpo6g7zMao7FKeoUVsSJnhRpqWAv6o9gDOTKFWCpBG7kPv6
	 eXd3n/z78xvhzd8Y0G0d2gFKaCCF1XaRWDD0a7zRQHQkG18m6HGvwum7VN7I+QcfRhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FKby9eLum13ri3QaIII7bSiywk9IRMF7xknZeL9AiDc=;
	b=Vlec7msExvocKaWuQsyv0wSUL2l1dpu1ktW/R8Bo8uGXfV62GA+4Z6wHWj54nC9KuccS
	 vFgn9EhlBicPiuCZ3I6afFEXgHbc7jE4D4Vl/L5O068aWgXj+dpVYf6DQeIr9c65CJIvM
	 4n9n6+2NJIrHX5q7NS1vAaqrcU3ZnqetYIAxG6G4rIgEdCCILoHrECTq+yoTzS6jv6HvV
	 MCCOP80ywbs4172mcXFKchViH/D8yxeWlTgooLZqt1ATOJk8ZAwiuE4odjOxo5HoG1+p+
	 O9CcGW289VPJJcEMGbkAvb1FdE3o6NMzpXJvM+u9Qf+KgxiHQKZQ5sKePUj0/1wTZSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=ZYySnCWZ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C8E60A2628
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 06:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41C8E60A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=ZYySnCWZ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3869f03af6aso9470803eec.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 22:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796020983; x=1796625783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKby9eLum13ri3QaIII7bSiywk9IRMF7xknZeL9AiDc=;
        b=ZYySnCWZjtqSKHoOD8msS47XYxFlhxW0IVoWY/blJ2sRg68MwDTOVziYNKpQ8NirPl
         LC7Rmlz3vnYynkgwFMOJmPbGL/vAfa1GeB8BoqYpv9l0vlKMHciD7FU+TLltIB75efGp
         u3IUb3ajjS5IhLdpVpJ2lfkmHYBLFIZjbCKS9/+S6060jWHQnirSe7rhVXYlbamk4HN9
         dkAVXG6rggoqt5mBs+YKJyd0ejp4Jf9v0pZzoryJpHS2A87zm70JKT107PkcavDaueeg
         ONA9PncUmta5BILrn1CzEY50GVKA2K5ewVGCLwOlE5TKoqAS2bs1gKF5yfpZ5RVTiZ4I
         fKmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020983; x=1796625783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FKby9eLum13ri3QaIII7bSiywk9IRMF7xknZeL9AiDc=;
        b=1XeEqLwP5QFT+bATf+r+ugFDCHC/nH198Tan95mxdW2yxhSkE2kJKUst7EDW1sYp7s
         Bv1XGVge390dMEXdyIo15cymsRnAOlYF8Cuum4X6Sjw8tbqEHCN0BPtxJn92kyCDn2hI
         0/q4K7OihUmXRHn7+BdMO3dEEagCYvQvqdFC6TLJLSAI1EmNStlOzyxa+joK/b04q8Cy
         7pJ6/sMouxiGc5Xa3yDgHF3YcA1JTQUxc5W2EAzsqEH9BSAbq4r+S96ID4zxEtOY7WPz
         bW/fzVPx4XW40xRzZYKNML6wI1mp1RyOMdDZgb72HB1P7kw2w3ZuWubYnqJ5iuRM/t0O
         OFZg==
X-Forwarded-Encrypted: i=1; AL+hErEsuyiv/T6I8dkNmd2aTZPECuP59XFoG7bVVxLiwjTRKyf/czoOUwvN/qLbRKtYdbDtehOk3vOl8SFJYVWyEUQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+x71+Gve2TbTDT0j77trWXPdbO2n5BVtmFewCpeRpJBTmkvJ0H
	bGA2l6gKEkOthq0U+Yfa9ZG1KnzUIXra19AUycXCH6x6+R0Hu/eT0ymeqxvLxNVTl4s=
X-Gm-Gg: AZFdTZeQb/9zVF5VXKI6hPWwsYWZ6jXykKPv4815kPz5FX25N7AIf5z2pYz5aSPLeDk
	255tHWK0ckyneBBrHoIZAGvz8wmbFDgRAD8ESq1NMrvwPQ7Uex0zApTSJ5PxQf00O8CCQkyb7Ij
	8OL3lQ95TxHMLkQuIDeH6pzSNtmikrCA2R6U9J1ZAy6CdW8Qc36UegL9NdES9xl+AEdiAacg+ds
	VpuHjZsTnkluofEmQqrU3pxpgLfXjYn1FZboeo59UUqH4vD2rkYJi28Qx2iSsxQb96JqL9UExNm
	3TS5lLcIDvWZ7SLuTTwu2RIiE3UKDpAHPIKnD74kbX88VDySrwfdo9eUxawH7p4i5p4FDDRZwgV
	5dtLYhPgyshZAwJMG7UDtwzEeZ6s0S0sW+vfBirdvA6Pn5DmLz1uWyQlgFQdtgm9EhpbuBgA0wk
	c6V5hyFdXbh8tihcpbAhm/xk1FjowS6gdKadQzanmsa+sa1DpLOZIzk0EPbyppZcemoApJIOc2j
	U8gcxnl/aQuZb2tMr3kiGT+cXRJdApMNUnkKanoTiTcfwPN8kudcAS5rNKyag7EQauOGTPRzQiD
	A/N6ne9rAuwlOwu7Mbw8bQt4v798p4TErwjEO3ENfH07H1SXkpuVTXEKagr7E8v85ISKutfP80Q
	F1cDBX3mAS+UzfAGnYyhqYoIq3dI=
X-Received: by 2002:a05:7300:50fa:b0:383:9f52:e54d with SMTP id 5a478bee46e88-3856ff52e83mr34215938eec.8.1796020983343;
        Sun, 29 Nov 2026 22:43:03 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm94744995eec.15.2026.11.29.22.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:02 -0800 (PST)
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
Subject: [PATCH net-next v5 07/12] amt: send the AMT gateway control plane over IPv6
Date: Mon, 30 Nov 2026 06:42:44 +0000
Message-ID: <20261130064249.1874523-8-omar@blockcast.net>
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

A gateway sends three control messages: the Relay Discovery to its
discovery address, then the Request and the Membership Updates to the
relay it learned. All three are built for an IPv4 outer header only, so
a gateway on an IPv6-only access network cannot reach any relay.

Send the Discovery and the Request of a gateway with an IPv6 local
address from amt_send_discovery_v6() and amt_send_request_v6(). Both
messages are a few bytes with no payload, so they are built on the stack
and sent with amt_send_ctrl_v6(), the helper that already sends the
relay's IPv6 Advertisement, rather than with a copy of the IPv4 skb
construction. The Membership Update carries the gateway's IGMP or MLD
report, so amt_send_membership_update() keeps building on that skb: it
sizes the headroom for the outer family and sends through
amt_udp_xmit(), like the relay's Membership Query and Multicast Data,
which avoids an IPv6 copy of the function.

struct amt_dev gains the gateway's IPv6 discovery address and the IPv6
relay address it learns and sends to. Nothing writes the latter until
the next patch, which also adds its synchronisation.

amt_send_ctrl_v6() now holds rcu_read_lock_bh() instead of
rcu_read_lock(). The gateway sends the Discovery and the Request from
its event worker in process context, and udp_tunnel6_xmit_skb() reaches
ip6tunnel_xmit(), which increments and later decrements the per-CPU xmit
recursion counter with __this_cpu_inc() and __this_cpu_dec(). With
preemption enabled the task could migrate in between and leave both
counters wrong. The IPv4 Discovery and Request go through ip_local_out()
and never touch the counter, and the relay's Advertisement is sent from
softirq, so neither is affected.

Nothing can set a local IPv6 address until the netlink attributes
arrive, so none of the IPv6 sender code added here runs yet, and the
conversion of amt_send_membership_update() to amt_ip_hlen() and
amt_udp_xmit() changes no IPv4 behaviour.

The P bit of the Request and the inner protocol of the Update still
follow the inner family, so an IPv6 gateway requests and reports both
IGMP and MLD, as an IPv4 one does.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 84 ++++++++++++++++++++++++++++++-----------------
 include/net/amt.h |  8 +++++
 2 files changed, 62 insertions(+), 30 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index c46d73464..13cf36332 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -808,8 +808,11 @@ static int amt_send_ctrl_v6(struct amt_dev *amt, const struct in6_addr *saddr,
 	struct sock *sk;
 	int hlen, err;
 
-	rcu_read_lock();
-	sk = rcu_dereference(amt->sk);
+	/* The gateway sends from its event worker, but ip6tunnel_xmit()
+	 * counts xmit recursion per CPU, which needs BH disabled.
+	 */
+	rcu_read_lock_bh();
+	sk = rcu_dereference_bh(amt->sk);
 	if (!sk || !netif_running(amt->stream_dev) ||
 	    !netif_running(amt->dev)) {
 		err = -ENETDOWN;
@@ -841,10 +844,39 @@ static int amt_send_ctrl_v6(struct amt_dev *amt, const struct in6_addr *saddr,
 			     ip6_dst_hoplimit(dst), 0, sport, dport, false, 0);
 	err = 0;
 out:
-	rcu_read_unlock();
+	rcu_read_unlock_bh();
 	return err;
 }
 
+/* IPv6-outer variant of amt_send_discovery(). */
+static void amt_send_discovery_v6(struct amt_dev *amt)
+{
+	struct amt_header_discovery amtd = {
+		.type	= AMT_MSG_DISCOVERY,
+		.nonce	= amt->nonce,
+	};
+
+	if (!amt_send_ctrl_v6(amt, &amt->local_ipv6, &amt->discovery_ipv6,
+			      amt->gw_port, amt->relay_port,
+			      &amtd, sizeof(amtd)))
+		amt_update_gw_status(amt, AMT_STATUS_SENT_DISCOVERY, true);
+}
+
+/* IPv6-outer variant of amt_send_request(). The inner-family @v6 sets the
+ * P bit (IGMP vs MLD) independently of the outer transport.
+ */
+static void amt_send_request_v6(struct amt_dev *amt, bool v6)
+{
+	struct amt_header_request amtrh = {
+		.type	= AMT_MSG_REQUEST,
+		.p	= v6,
+		.nonce	= amt->nonce,
+	};
+
+	amt_send_ctrl_v6(amt, &amt->local_ipv6, &amt->remote_ipv6,
+			 amt->gw_port, amt->relay_port, &amtrh, sizeof(amtrh));
+}
+
 static void amt_send_discovery(struct amt_dev *amt)
 {
 	struct amt_header_discovery *amtd;
@@ -858,6 +890,11 @@ static void amt_send_discovery(struct amt_dev *amt)
 	u32 len;
 	int err;
 
+	if (amt_v6(amt)) {
+		amt_send_discovery_v6(amt);
+		return;
+	}
+
 	rcu_read_lock();
 	sk = rcu_dereference(amt->sk);
 	if (!sk)
@@ -948,6 +985,11 @@ static void amt_send_request(struct amt_dev *amt, bool v6)
 	u32 len;
 	int err;
 
+	if (amt_v6(amt)) {
+		amt_send_request_v6(amt, v6);
+		return;
+	}
+
 	rcu_read_lock();
 	remote_ip = READ_ONCE(amt->remote_ip);
 	sk = rcu_dereference(amt->sk);
@@ -1357,9 +1399,7 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 {
 	__be32 remote_ip = READ_ONCE(amt->remote_ip);
 	struct amt_header_membership_update *amtmu;
-	struct iphdr *iph;
-	struct flowi4 fl4;
-	struct rtable *rt;
+	union amt_addr remote = {};
 	struct sock *sk;
 	int err;
 
@@ -1368,23 +1408,11 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 		return true;
 
 	err = skb_cow_head(skb, LL_RESERVED_SPACE(amt->dev) + sizeof(*amtmu) +
-			   sizeof(*iph) + sizeof(struct udphdr));
+			   amt_ip_hlen(amt) + sizeof(struct udphdr));
 	if (err)
 		return true;
 
 	skb_reset_inner_headers(skb);
-	memset(&fl4, 0, sizeof(struct flowi4));
-	fl4.flowi4_oif         = amt->stream_dev->ifindex;
-	fl4.daddr              = remote_ip;
-	fl4.saddr              = amt->local_ip;
-	fl4.flowi4_dscp        = inet_dsfield_to_dscp(AMT_TOS);
-	fl4.flowi4_proto       = IPPROTO_UDP;
-	rt = ip_route_output_key(amt->net, &fl4);
-	if (IS_ERR(rt)) {
-		netdev_dbg(amt->dev, "no route to %pI4\n", &remote_ip);
-		return true;
-	}
-
 	amtmu			= skb_push(skb, sizeof(*amtmu));
 	amtmu->version		= 0;
 	amtmu->type		= AMT_MSG_MEMBERSHIP_UPDATE;
@@ -1396,17 +1424,13 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 		skb_set_inner_protocol(skb, htons(ETH_P_IP));
 	else
 		skb_set_inner_protocol(skb, htons(ETH_P_IPV6));
-	udp_tunnel_xmit_skb(rt, sk, skb,
-			    fl4.saddr,
-			    fl4.daddr,
-			    AMT_TOS,
-			    ip4_dst_hoplimit(&rt->dst),
-			    0,
-			    amt->gw_port,
-			    amt->relay_port,
-			    false,
-			    false,
-			    0);
+	if (amt_v6(amt))
+		remote.ip6 = amt->remote_ipv6;
+	else
+		remote.ip4 = remote_ip;
+	if (amt_udp_xmit(amt, sk, skb, &remote, amt->gw_port,
+			 amt->relay_port, inet_dsfield_to_dscp(AMT_TOS), NULL))
+		return true;
 	amt_update_gw_status(amt, AMT_STATUS_SENT_UPDATE, true);
 	return false;
 }
diff --git a/include/net/amt.h b/include/net/amt.h
index 1a8f0dbb4..9d27bc6a3 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -390,8 +390,16 @@ struct amt_dev {
 	struct in6_addr		local_ipv6;
 	/* Outer remote ip */
 	__be32			remote_ip;
+	/* Outer remote ipv6 (learned from the v6 Relay Advertisement;
+	 * in6addr_any in v4 mode, mutually exclusive with remote_ip)
+	 */
+	struct in6_addr		remote_ipv6;
 	/* Outer discovery ip */
 	__be32			discovery_ip;
+	/* Outer discovery ipv6 (v6 gateway only; in6addr_any in v4 mode,
+	 * mutually exclusive with discovery_ip)
+	 */
+	struct in6_addr		discovery_ipv6;
 	/* Only used in gateway mode */
 	__be32			nonce;
 	/* Gateway sent request and received query */
