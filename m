Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291313;
	b=Sa3SIRhtRsStDAOYVlCzRJNb2UdMYbGKqr81zEbA+C3Tv+l6eoV/bdN4Zbga1AUSi/LF
	 piL2H29/qXdUQZFi/FL2ZdbS/hc3CDxQx9vCPgmRGQx7OaSkNyTPMnL4euOSwfrzsU8E+
	 obaXTWm64dQeZ46KuPRdgerK4U2SY+rGMvdwh6y376ZhW2SGn3Gur5TUVH4EcjxEKyuTI
	 JAxyL0ORVJ2xqrsjYEUJzNmdY00R6BfxkEZBXFRs9//IKZdlPnfOnViwoDYqJpRDXL+c9
	 YS1J3/ZKrTPlgutmbbfjoTjtIHQtd8YPaE71XPaggstwcFvOxUt/vSFXFRjc5WiOanw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DRsSzrWQYqogiKeTpwnzIEBHpF6EFgr+gxS/cxnPzks=;
	b=gY41ujQszs++nSGBb7THi83h37vO8wSN233rwEbh2z3IZ428/ntz1mkQTerEFVCAfVkF
	 TMVZi6w8pB100VB4w2H6bJZ7VR4ubwm0QpoFrAkowldTTmdXdJz9EYcdoMBuwHytjAyrv
	 lyv8q52HuXEILOaI+vpR78CqNKsAXa8umHuOPPBAEhvz5HLqfzmhF+pfJ01pqzR2m2vMe
	 15INxdwloNrONwVi6u5Wlku7oKCF21GL5zOaUg8pbI2yD3jvrnr8RF8tLbOhjKNkj9H6P
	 LcTUoFH3ygiwlMeLOwNY8BLebiXRdI/Zcm3p4qf8i96rvmNmB71b1E1+thyrxv/EQUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Slace0sq;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3DDF60A2601
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3DDF60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Slace0sq
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-385c497bf94so258800eec.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291312; x=1797896112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DRsSzrWQYqogiKeTpwnzIEBHpF6EFgr+gxS/cxnPzks=;
        b=Slace0sqN16DuqT3wlnkA9JfFsprfa5fu1KXCVtKcifXcwzLRVXae5/pMIGGvDNuTD
         pD+FIyK93OOq/FHETv/X5LyUtEIFuDwxtjt/Z5UQ8ecnlWDaRO4nxXGBgqp00hHNJsGn
         VKG0U9cGWvp2IRDyl3SDsOArQFfwRAnfORzSqFOk/LTKU73pUYn/cQ4LmGZTlOdeF5sq
         CjyxthWPFxRhNuOfoRPyPSsR+sIpAjH1cI+LQCR/exWr7Lheo9OpZh5hxBhiM5W5ZFcw
         6T6nd33Epqp3EBGJ5m4vKhQN681YMXJvbNZHnxNNqNn7n8yX6m1jjiXkMPYAnHv2jYGL
         0bNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291312; x=1797896112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DRsSzrWQYqogiKeTpwnzIEBHpF6EFgr+gxS/cxnPzks=;
        b=ULpHt1TsSIlgZP1me/rIZmd0L+1u5SSsnfHilIHfB3+9wG/ZJmIrhWn0GD0bzCNKmw
         mBxIDvGOqWcza2+dJsMxuhpYHsMQ0fbVjc8CMlU38q/2lqXG6mvcXt+xjIvyOKerya1Z
         Tuq9WIj8dWeA0IWlmWMewe5Mcv2oWJkdQcoACXhuhnUFUgUgiJYH8zcppKby1m5ADzOf
         URpYNfdmNFtLTUueAZDDa6PA7kwWJuZZUgiQxCwHAiA8FQTNAYTAdbUxKolGYpHpvrGj
         eE+hKK+8fH6JgKvxdw7ao7/yDpkyZPiTN6l+tqGMUFJWHmQZOEIkq6K1M6UrDzRtrpcu
         mnHw==
X-Forwarded-Encrypted: i=1; AL+hErGkN9yN9/XcVFSyWC1hWEgiSY5VAAPkDxnMSaA83fmC5qt+vdM/1Y7m33mjBE1GIZGd4o4S36bTVIjE8oNJ/SY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGejug91oa0Qz2v1lAJaq8SoVd2YKiD45B24BqmQaFpBW7gFobq
	XVoaFMrwke/SpP5IqWo+aGSKLEcTWG/aHHhHBM44zz67P/PFzAM/hVdQSimTCktCL+I=
X-Gm-Gg: AZFdTZfLq53n4aDPaStUIWyks8CcvZQ+cSwGp+RRSUvg04z+tJCgVKy5IK34lCRUNLL
	tizUf9XGN93sHjLfgIV7vHZH8zOUUmLyD2uOACoTY7L4b1m6pzKxMuXFYFwaPwUGRE2BK+YpAHB
	3htYRxFPC3mVcWxi7rKggm8mDayZdhl4BgBuPwpQkGrTnt1oUs7c7AuF3p6KhaA/+VKas4jDVgP
	h1UxSdBmxSGIYh3b3ntvSFQswSodw2GNU2FiAlS0Gtsw+3hB6qfeVa3hCVngbpNarwhAb2441ja
	wc/BVeDNVoPFz3UyMcZcUB0rIf7lTgWj0Wdv8jyx/x29n/cDxTg671YeWXbO6zCQo8W8llZPqOQ
	6nejh+OBC0HEwMg88WrCObtkkX3AJj1EP3jUQ25EpX/apXgJtbzmTigczkCFi40ZrzueJcP0hqZ
	9SNQ0wLRroOsccjeT+MkkBj7ZchIal8donTjtMcnXHb2ES2mQdIxdv0gHYWGG39D8qq850ohHxq
	r84i3Xcb1h28Q/9fq4+fZz/nkZIfSaCjvlqxWioSozTDrwMJLKC+GECMoHkfdae6U6kaOrylRQm
	VZUCBX3C+4hBCtsZeMRw6fOkv2Qg1a4Zjfqj196IY/6+LN2BqXo5JHpvwGuCT4kzgHjLMXrOxJw
	rV0+Cb4ZuFX3GADD5m0CebuosfwHNN++HIrQDglSRcqdeVVDC
X-Received: by 2002:a05:7300:1909:b0:386:119b:731c with SMTP id 5a478bee46e88-38a40b6b8afmr307422eec.35.1797291311847;
        Mon, 14 Dec 2026 15:35:11 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:11 -0800 (PST)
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
Subject: [PATCH net-next v7 07/12] amt: send the AMT gateway control plane over IPv6
Date: Mon, 14 Dec 2026 23:34:49 +0000
Message-ID: <20261214233455.666983-8-omar@blockcast.net>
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

A gateway builds its Discovery, Request and Membership Updates for an
IPv4 outer header only, so on an IPv6-only access network it cannot
reach a relay.

Send the Discovery and the Request from amt_send_discovery_v6() and
amt_send_request_v6(). They are a few bytes, so they are built on the
stack and sent with amt_send_ctrl_v6(). The Membership Update carries
the IGMP or MLD report, so amt_send_membership_update() keeps its skb,
sizes the headroom with amt_ip_hlen() and sends through amt_udp_xmit().
struct amt_dev gains the IPv6 discovery address and the IPv6 relay
address a gateway learns; nothing writes the latter until the next
patch.

amt_send_ctrl_v6() holds rcu_read_lock_bh(): a gateway sends from its
event worker, and udp_tunnel6_xmit_skb() reaches ip6tunnel_xmit(), which
increments and decrements a per-CPU xmit recursion counter that a
migration in between would unbalance. IPv4 never touches it, and the
relay sends from softirq.

The P bit of the Request and the inner protocol of the Update follow the
inner family, as for IPv4. amt_v6() is still false for every device, so
none of the IPv6 code runs yet and IPv4 behaviour is unchanged.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 79 +++++++++++++++++++++++++++++------------------
 include/net/amt.h |  4 +++
 2 files changed, 53 insertions(+), 30 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index aeb768ce0..40c58ed0c 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -791,8 +791,9 @@ static int amt_send_ctrl_v6(struct amt_dev *amt, const struct in6_addr *saddr,
 	struct sock *sk;
 	int hlen, err;
 
-	rcu_read_lock();
-	sk = rcu_dereference(amt->sk);
+	/* ip6tunnel_xmit() counts xmit recursion per CPU: BH must be off. */
+	rcu_read_lock_bh();
+	sk = rcu_dereference_bh(amt->sk);
 	if (!sk || !netif_running(amt->stream_dev) ||
 	    !netif_running(amt->dev)) {
 		err = -ENETDOWN;
@@ -827,10 +828,36 @@ static int amt_send_ctrl_v6(struct amt_dev *amt, const struct in6_addr *saddr,
 			     ip6_dst_hoplimit(dst), 0, sport, dport, false, 0);
 	err = 0;
 out:
-	rcu_read_unlock();
+	rcu_read_unlock_bh();
 	return err;
 }
 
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
+/* The inner family @v6 sets the P bit, independent of the outer one. */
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
@@ -844,6 +871,11 @@ static void amt_send_discovery(struct amt_dev *amt)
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
@@ -934,6 +966,11 @@ static void amt_send_request(struct amt_dev *amt, bool v6)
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
@@ -1342,9 +1379,7 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 {
 	__be32 remote_ip = READ_ONCE(amt->remote_ip);
 	struct amt_header_membership_update *amtmu;
-	struct iphdr *iph;
-	struct flowi4 fl4;
-	struct rtable *rt;
+	union amt_addr remote = {};
 	struct sock *sk;
 	int err;
 
@@ -1353,23 +1388,11 @@ static bool amt_send_membership_update(struct amt_dev *amt,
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
@@ -1381,17 +1404,13 @@ static bool amt_send_membership_update(struct amt_dev *amt,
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
index 726026259..967acaf38 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -385,8 +385,12 @@ struct amt_dev {
 	struct in6_addr		local_ipv6;
 	/* Outer remote ip */
 	__be32			remote_ip;
+	/* Outer remote ipv6 (learned from the Advertisement; :: in v4 mode) */
+	struct in6_addr		remote_ipv6;
 	/* Outer discovery ip */
 	__be32			discovery_ip;
+	/* Outer discovery ipv6 (v6 gateway only; :: in v4 mode) */
+	struct in6_addr		discovery_ipv6;
 	/* Only used in gateway mode */
 	__be32			nonce;
 	/* Gateway sent request and received query */
