Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924027;
	b=HTM2sQgH1O5i/n+osMuSuXo0DVevQLWuq0QH5i0zB0AnLt6X9jXBPZ31G1VbMZ5uVXS5
	 Vo6k62CnRqgNfYq5jlbhzoq3hz6nIDqS0kcIw/Nv/QB8ToRbVzLvi3vGd4sFaiPED8b1W
	 OsqcFHNtxeLawKi1djoY1wgRdG1TcyEGWr22L3tuRr4agwpj6/ZM7JPeevVY53xcPiKrW
	 WYC1C1Ucn7sYQW787ihtYefi5OZGoEkDYZSqDJF8roglMNfxI0juhfRWvkFXK3i2W2PmM
	 ArkSVL3eX9NvWNleThNgVQD7w4aeCpbk7rPdswts7vhp3BoooCyXCrwR/h1HmPk7HDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tjDmnpp2MkQfmVhz1dg+dYyr/55KD/PoD7Ov3i7mYcQ=;
	b=NkkHs91wzKcFA3eB0NQgDh43vrft0h/3/bPv1BhcSIKHxMOzvB5xwB201cWXJLTyqvg8
	 6d3eRL0AKfcDWjlr8TZQKB3miuY/PvgmCfNRVfeOmgnN5M24AVXpPwcglSvTI5jlc4Vgp
	 GASxx1Ezq6Bcs9/PA+lm+B1h68e/U3X7cB4RB5LbyfL26V6HQmIWlQBV/zV7ug+X7ifTS
	 oyNsYxnoW2ZiH4jE+EID5rJlrRC4mLcbVFhKPUD9E1NAn3Fh4Cqbm3zNTFBjgdwDgZpwO
	 5QCNbJ/XKKt+Pov5Tzkn5KgN+3Wig03Hn/Sn3bW+J9E8Hm+lJzseD+c4kL/YwyWTsjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=CgARoCVX;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1CF606A695
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 03:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E1CF606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=CgARoCVX
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-380c28f9e35so10233826eec.1
        for <linux-kselftest@vger.kernel.org>; Sat, 28 Nov 2026 19:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1795924027; x=1796528827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjDmnpp2MkQfmVhz1dg+dYyr/55KD/PoD7Ov3i7mYcQ=;
        b=CgARoCVXvHMR8swKjERoq2r7ZjkYNHUsPca05lAgdXTuhZR5NOlO2xohI3nH4bDYI/
         pNvbcwJnbdv73vc5ZJmcpdNm79tvT+usQ2meiwDYeAKvr4m4dlO6cLT2fAoLlFrdnI1y
         gjFqQf4/GosXnIWxozao0/kYaabHjkpcozn3ybOSV04eqaYyROkWOqiQZV2GZXTkYeqd
         gek7/Wykm8/VE/i6CWfOy905Qm/niU0rzG9Gh02A1XW1qklD03HmEUgdbaiYLmmF9H4M
         nv1jwIdDy//mI6Gc/0aupde13W1UOEQOowvpvKMSvJmOgsP0HoZJO5Z5iMpXHYIosfe5
         cK+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924027; x=1796528827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tjDmnpp2MkQfmVhz1dg+dYyr/55KD/PoD7Ov3i7mYcQ=;
        b=YpbdvSw5fEKvnRKQFdWbSPxBEI2t+Mn9eBbBI/PP2akgIHEfEw0Z4NUnvfuIgDXF+I
         9G0euSX792Q9Lcryi6blRV3teyneYLmcqxv/XTR/mbCZIRa04rkF73DnZXsZU1s5msQH
         BlXgdNIQ/QhE0FGVOXDdBX9L55LFBibaXbkTqRcxVrE3LiltzNASKCOnuN3M3aZGiVEa
         djuhPNiDnO9eaQCuydJjfZaXSFtYVHt90oUPhWtBQZqSga+eEPGmBStilZXN9936+afc
         Bw60+D/K2L67Y/6nG6HPNskhzmgEePgC19vxwp18Dn1geDg8gI3GS4p7szaXvj7ysIan
         NciA==
X-Forwarded-Encrypted: i=1; AL+hErHrKHTCGUrIQa3yhQ5x0CSdgjoS0L43Zd8mwizsf7spjZ2wwxZPLISWsoRLFhstR6khE9MxPmFaBFoxY3FdKg8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UDbfNHspLMEM0uXNZUEgNDF1sbmkh6Sx2n748vpM3DsLzUAvI
	GzMmn0Q1Vltb/fmvoKENc4U3XSsKska3bg4E3Hn2153NMgF5VczN3ahpZbgxeFDVNB0=
X-Gm-Gg: AZFdTZfiGKjgd6YPsNQLziVPVPwtJYCq1+j4yYiuQ2hX7JAmlyKfePRwHwWQzbcASvV
	HoSR69pNQsvPhKKnh5BNTCz9qVW3O2ujkmbjZKEjU0XEFEb9L4vcKmtoiha9utdhwXzKEGLaUMd
	7Jd8FomG0bFFtonGZlLm4ufXIanw6etM67h1LBGolaznbSmN0Vu2bvrwTyMpm2NUvcdHeoHumuf
	niXlLVtste5MtZ+vfn34JVDtwN3fnrF5FNsuyByYTgrpoUD9kT7gxLqXkZ0HvZL5/M8vBYvH1lg
	T2luVVNm+cIgnPIKkvzWXMlXWIR6uVrrMW6SWXK+6P6TA5Zab8N3p7yvz2cc+Yc7rQIGBu6x6Jz
	yFrgptxyqOPgDWIDztFKcMeybyJGbkNuk9T8GRfy6r0IYLCDDXhfjdXnoV+RMKfvWCA2qXWp6GM
	SN/gf3+pubOE/wzIMhr35GsRoIa8AlqHoNIh2zuFpT9xryz13zp8IyCPYaM7xoOzNVOdtbJjpnR
	3A0xJkpcgGF1xLvKAjyeFxRYUgHZ4VznpLO/XJtxWhFGmY6tO+o2YzsjyBpipJxl6O9qoyY4+nt
	ulFWXXT+scmkrm0zGV2PfREknzwwHT2mDc9XclsST84rLAtHL8yrZCnZ3moM02AUosyOY0z66ja
	0gGiRSMEUA/uONYy3WB3islPBWY0=
X-Received: by 2002:a05:7022:1187:b0:1b4:4284:8258 with SMTP id a92af1059eb24-1b5525cd0f9mr28164642c88.15.1795924026587;
        Sat, 28 Nov 2026 19:47:06 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm61119077c88.4.2026.11.28.19.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:47:05 -0800 (PST)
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
Subject: [PATCH net-next v4 07/12] amt: send the AMT gateway control plane over IPv6
Date: Sun, 29 Nov 2026 03:46:47 +0000
Message-ID: <20261129034652.1853485-8-omar@blockcast.net>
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
index a74036d33..78d1e00e3 100644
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
