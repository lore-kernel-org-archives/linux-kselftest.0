Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801286;
	b=5RBrP46pvWqRq6JUV/H7RzoOZPoOxPk+fQGT4DNuKFFuAvQKPNVScTWbqAgjPIHSdr1O
	 Fmp1pTxSR4t2w+YbeBWl+quBsDt/WwlIo+09LqH8fKkB9q5BIw+f8I+jmkLZKDm2yoJgo
	 SZGDx92sj0zaDKBl2oSSnOiTWjrHORDnviZFLF66CUH0BPyLSe8i/NnW70NTNZQeIaBcr
	 vdqpQLmDMvXV88RB2hA8ixGBz/aaZ+RBKmwYRVM0ln6SBCPoqnyuD9GKfLPam4anNrkII
	 l1gG2TFETzA/fHiZakWTJR819kxj2Y93Ef6h6U7cDOTB6G5sLPbM2C8C20Xg2nbWG+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=udNJ1rdhPTIXFYIOax5X34lmYHsfqu0OHBtRdxOLK2A=;
	b=KefXM8d5+0vz0AjWzz/M3avLhpVHl19BwnogVUKc3wV8IrrxNHgnZm4VhBU7ylfCjJz9
	 FyOf9x9kkNcE0WF9NwCiGcLHJCIHtHUIRgLnwhhufiRWsDsXxrfBUhpM3HCpRmNDj/Z4P
	 LuZT05U66pgjUBEYk0lVYkinrS7mRzAJLF/zmdQhRsn0CBcI32S+t1bvUXni1YCR79a81
	 ZbfnFZWkSboSCWOfZgok7/AlSgILtiaxJMh+bsLLbDNT5Uujvmko2zeFxomqqrBU5dvRV
	 sOrMOFrfD2nl22+sQV+LcUnMyxCjfkOfsocXmy2hsDS5u0n/cG0zpPIwjnoYU/eb1Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Xi/EfBB0";
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984FB606A682
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 07:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 984FB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xi/EfBB0
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0bd3dbdd1so466716b3a.3
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 23:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796801286; x=1797406086; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udNJ1rdhPTIXFYIOax5X34lmYHsfqu0OHBtRdxOLK2A=;
        b=Xi/EfBB0Yjm++p2iVmyLT3cKYaRClmqh77o8+Jnk/RsJL/o1gEXUI3kKLT1uFj5Zy8
         eGLxW1/9IDH+oXytMAb9sP6UI9c+JoFuRptwiensdSF68lBSmOV93kyWOxWK71znMe70
         1CIO7pcC7+EGHDOeyZhlVPz1Pr3fdrfEEpI9iRV69azjC0z15Nxv1TcAfyxGpp1OSmtx
         Dh8kmeVlo5Dzl04CehXZp5fk3O/3LZ2NrezLAHS1F6ruaDSFAKhcwhbA9zZ544VaAsvS
         DiuZZQqfJwjL9LfaAoPZ0R1ekxLHHVYRhazaqP5H8A6z4Tj41QAMWpZ6vhhJ6vycD7+X
         s1aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801286; x=1797406086;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udNJ1rdhPTIXFYIOax5X34lmYHsfqu0OHBtRdxOLK2A=;
        b=b08Xh0U+GOZVWpGXXGL9hhDMO6GtMrKLo+4oY3Z0fg4HqOrOdpng2UwQk8jK2auEeC
         Ol9Ylldje7Ej0QvP9zfJofZDrqGA6Rz+NXKzPLEvd8LsmhrF0iYUZVv4Ss2vdr6eViMz
         SLUziYv7IEcIkhoEux+oVAo2fSLOza6HgRYIK4prGVZNPP7ccKyRpwTdKrCKipHdx+e2
         5K+DYdM9lJzjoD5sdA1UPjTrET0lIyHbPhAhyO6pGP9F0vEabMIKg2utNABtOvDUDdmI
         xGJAcN6iZJ27pCKjyLFsFx2W/pYL5s74mKMgKtwtetPMENtrWHYNDQE/VOZEfGmRgYcl
         rRew==
X-Forwarded-Encrypted: i=1; AL+hErH/7KVVxj7thim3ZbWT8niUjWYAMPSqBVPrAzT/gebHpFw7+0heWyDPrrp4xabYhfmhqHI3sHN8QhyYrxVZtSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbMl9ZvTpdSaJ1N/rHbkrz0ZonkCIUawUr4m4v1NPApNIiwz9W
	9uOgoZgvNsKHusJEc5brsejCNHGLPQ+9PKJ6p5062AqLuAFDdmzRqMSZVS5JeYYE/Ni7tW1Glzq
	6IJV1oq0nUq17AEDcHq2k2C7J8g==
X-Received: from pfij24.prod.google.com ([2002:aa7:8018:0:b0:8a0:4085:d831])
 (user=yuyanghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:aa7:9063:0:b0:8dc:8857:49d5 with SMTP id d2e1a72fcca58-8e4fe91dc9bmr2304838b3a.14.1796801285718;
 Tue, 08 Dec 2026 23:28:05 -0800 (PST)
Date: Wed,  9 Dec 2026 16:27:56 +0900
In-Reply-To: <20261209072757.564319-1-yuyanghuang@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209072757.564319-1-yuyanghuang@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209072757.564319-2-yuyanghuang@google.com>
Subject: [PATCH net-next 1/2] net: do not skip addresses when the dumped
 device is gone
From: Yuyang Huang <yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, David Ahern <dsahern@kernel.org>, 
	Eric Dumazet <edumazet@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

inet_dump_addr() and inet6_dump_addr() resume multi-part dumps from
ctx->ifindex and ctx->ip_idx, the entry index on that device. If a
round ends mid-device and that device is unregistered before the next
recvmsg(), for_each_netdev_dump() moves to the next device. Because
ctx->ip_idx is kept, the dump skips the first ip_idx entries of that
unrelated device. If that device has ip_idx entries or fewer, the dump
skips all of them.

This affects RTM_GETADDR and RTM_GETMULTICAST for IPv4 and IPv6, and
IPv6 RTM_GETANYCAST. The dump is flagged with NLM_F_DUMP_INTR except
for IPv6 RTM_GETMULTICAST and RTM_GETANYCAST, where the loss is silent.

When the loop reaches a device other than the one the dump stopped at,
reset ctx->ip_idx. This mirrors dev_mc_dump() in commit ebff14be20c3
("net: add AF_PACKET multicast dumps").

Sashiko AI review found this pattern in the AF_PACKET multicast dump.
Code inspection then found it here. Reproduced in virtme-ng: device A
had 2000 IPv4 addresses. Deleting A after the first round of an
RTM_GETADDR dump made the next device return 0 of 3 addresses. With
IPv6 RTM_GETMULTICAST, it returned 0 of 2 groups without
NLM_F_DUMP_INTR. With this patch, all entries are returned.

Link: https://lore.kernel.org/netdev/178901169340.219967.5720246601361596190@kernel.org/
Signed-off-by: Yuyang Huang <yuyanghuang@google.com>
---
 net/ipv4/devinet.c  | 7 +++++++
 net/ipv6/addrconf.c | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/net/ipv4/devinet.c b/net/ipv4/devinet.c
index 1e9d988849c9..ab56ef5ee569 100644
--- a/net/ipv4/devinet.c
+++ b/net/ipv4/devinet.c
@@ -1933,6 +1933,7 @@ static int inet_dump_addr(struct sk_buff *skb, struct netlink_callback *cb,
 		int ip_idx;
 	} *ctx = (void *)cb->ctx;
 	struct in_device *in_dev;
+	unsigned long s_ifindex;
 	struct net_device *dev;
 	int err = 0;
 
@@ -1960,7 +1961,13 @@ static int inet_dump_addr(struct sk_buff *skb, struct netlink_callback *cb,
 
 	cb->seq = inet_base_seq(tgt_net);
 
+	s_ifindex = ctx->ifindex;
 	for_each_netdev_dump(tgt_net, dev, ctx->ifindex) {
+		/* The device the dump stopped at is gone, do not
+		 * skip entries of the next one.
+		 */
+		if (dev->ifindex != s_ifindex)
+			ctx->ip_idx = 0;
 		in_dev = __in_dev_get_rcu(dev);
 		if (!in_dev)
 			continue;
diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
index 0c4f0a0ad451..28870650f928 100644
--- a/net/ipv6/addrconf.c
+++ b/net/ipv6/addrconf.c
@@ -5500,6 +5500,7 @@ static int inet6_dump_addr(struct sk_buff *skb, struct netlink_callback *cb,
 		unsigned long ifindex;
 		int ip_idx;
 	} *ctx = (void *)cb->ctx;
+	unsigned long s_ifindex;
 	struct net_device *dev;
 	struct inet6_dev *idev;
 	int err = 0;
@@ -5528,7 +5529,13 @@ static int inet6_dump_addr(struct sk_buff *skb, struct netlink_callback *cb,
 	}
 
 	cb->seq = inet6_base_seq(tgt_net);
+	s_ifindex = ctx->ifindex;
 	for_each_netdev_dump(tgt_net, dev, ctx->ifindex) {
+		/* The device the dump stopped at is gone, do not
+		 * skip entries of the next one.
+		 */
+		if (dev->ifindex != s_ifindex)
+			ctx->ip_idx = 0;
 		idev = __in6_dev_get(dev);
 		if (!idev)
 			continue;
-- 
2.56.1.987.g2ec0ab4260-goog

