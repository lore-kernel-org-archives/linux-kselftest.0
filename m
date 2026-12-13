Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175681;
	b=woiNlPmDMUCqGUISltZseQ/vEvzUU6I73ZSjWOM3l4ME2Ctwnhf5z6Yjdb99roMBhFA1
	 3V81KjBGn9pZRsfZF26G+Wqn3ZYSBbIezk2Pec73mwF2i4BIQ06dWOF6+zETMrR2tHwLB
	 Hf1oKdpnkcmsmegHYg2Hv9Qf7C+/jLOpELBmT3UQmfrtsQOxKpow718KHpZp28x2eeKPx
	 yhWLqL5Bax/GLZ0bIjzomXAk2wFnWP1EJPm4/qXmLyutmHbejd+u8Llj0rndHSchaTh4z
	 rourjwnkKU2gBdE7ZwZ4d5eNi/zmm0BnTx4ktVxbjMG20ap2I4DbsBnTu1uG3oEptLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lp8M8lYYzj4bAb9lBG0lPMLGWnNV20tyRcd9oS1HW70=;
	b=wqBCCQIaXq2IZLfjuAoWwyJ9r2pf6cGxTLJoBzz1iq87Tk318QteiRCi6szW9W0Kn6ek
	 3RuZooH1VhN0oYtWi4T74+mFIzRJc4BOgiqhNn7bqzFkKqvlEdAmYeJ3glWiYgTBc+GdK
	 pTZo5WwBja4XtVANYgqt0ekRL2ZMQpzWkUvPlGZ2YOVS7MoobjytnWJDpPJOeOBUsZNls
	 HdgwHGMNy05e7Of5aGsDSAuOEIk/cj2EyTPbZ5m2YJPYaabgR0lOLxGCKS/eQY2yLNAmW
	 2QkoqOXvVaY49cyFMFy0LO/ZdE4Okqns7kHo1LiB/sorp8VXy8hKHZN8694LCcfP+oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPkaof2w;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3E4606A32C
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 15:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C3E4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPkaof2w
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1160773a91.3
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 07:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175680; x=1797780480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lp8M8lYYzj4bAb9lBG0lPMLGWnNV20tyRcd9oS1HW70=;
        b=gPkaof2wIGqKbgNd1TtvOvrZZN+nRZx5Jl5aJylRaVsppox4k9xrxP91TUoWo+Sx7L
         Tr91wOUuBbtBmq9fU1g3wx+jZ9YJqnJhsHkn3PMAIiPuo7mdkzA8etIVzhpBnfGcW+XL
         cxKY0v61Kxvjhmh2iqbOyLqDV8/Vfv+G3yH90pNekkKnIKNutyMCCd3k0wmTyVV1cLCL
         vodd52v+pr/8dTH3SEUWcnAapiBJjo1aAJrEGiH+iKDU3uBIDh0EGoZJzXtxZiXOfaOZ
         pJilVVGJ2h6OGEZvgzNMWV/c5mSLsC5w4uPOwqSpGJXGEhbu9be8WYWHHLUhVe0+lxNa
         inNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175680; x=1797780480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lp8M8lYYzj4bAb9lBG0lPMLGWnNV20tyRcd9oS1HW70=;
        b=yPFg4OCauDWvdyovwsAyXH0RAN7iDNUf7ayzoAFTXobpmLKg6GJVqBSbUyJdeMDwZv
         6byPVod55vl/WE5hjU102OE5tR/FnmC9FCMP22XKyc3Eumt1Qh3v8gdp4vKz0DAl0Plr
         XXibnQG30BkWsfuA0SDBSsbr7v0B8PeDiPLrVh65jcXgR9rRq3uPKf/nbExNSqW6imiI
         H3aQ4mBXkILEM183tSeI+2rl3KOD/eltpquRMlT9+OoBvq0yOVGUkwhWmox0DLyzXXlb
         VjN9bx1AykTJ/vuBKStdKutxrnuWZd80FzZ7ZBG3caxrsWk81/y9byNFjSIa8jr0+oZo
         SLLQ==
X-Forwarded-Encrypted: i=1; AL+hErHwsc/YQXfNvZHq1QFr+kVkVgVinHDDZasiTNkxXEpygFUYYiVbkHP/KLPY8lXKBNygHoAyHFcthAjVHqG7vzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI8WgqNa0+vbOJfrbPtUIWb1HGMR2EgGTUJs3SnXQRJBCDBUAq
	Xy/SlxqrGjf3dJB5x7nM7hmDU3UtKLoAN2xiUaeDMXqt6kq+3wftlL5b
X-Gm-Gg: AZFdTZcbZrVr2mX8nWTZL0l1DcuA5nwetQKkx5DAztCfbsQHJGrBUGmtGbLvUz4LlT7
	g6RlJyjnJyA9E+eMqb2TU9Xc18Cja9MIt/v/UkMOQHuHB5yj268z57I3X7c/WRRfYmsNzCmnAx/
	Zmvn95pzZX8ajO2XgjZ20c+htvabZ90PmwSEtYSPdV4T8rSO+FRIJPq6CefuF3d2Xv3saa7c0h5
	16ZCG+C1079mf2ftO/qcGpdG/4OLk1zFOLXnstO+/ifJBRuE1hxijb3nfBoTvFqWsnNORUAB6MD
	zQlCeER51JSdVg6IkTKljiZQkc/YHgOZ7Kuxpln+HBoDlMQJbq4izjGhpEWsiozfyzw8DDDZA4U
	R1LE1vl593LmpK5gfEMAeeSItaA/ie6plLeyoeckEf1vMFXGq8p+gJgcQbI5cDTtrtJdLhwUrE5
	mFqlAzNSXGKoQk+XxIjCvEqzxbFWP1mS/QMACcQZm9wBThyEBvokXzUulJgxb30/oel1xjf6alk
	3WU4679LrN417fz5Yb9kaUghkXd6rtBwKt6IjsTNNf893+H/6Sy6Qf61agMNneyBrMkvmQo8m5N
	3o4UOKW5xxb9nHceh9tUDc0yP5FM48rME24ubGztPlI9DZltAh8iGtCOyk6ZvWETu5qJ5+Yn+JH
	8uL7le7vb61KTWA==
X-Received: by 2002:a17:90b:2f08:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b8ea0242femr2722832a91.29.1797175679980;
        Sun, 13 Dec 2026 07:27:59 -0800 (PST)
Received: from localhost.localdomain ([2402:9d80:24b:4aee:ec33:9507:378b:2303])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c8d99sm12383859a91.17.2026.12.13.07.27.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:27:59 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net v7 RESEND 1/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Sun, 13 Dec 2026 22:27:45 +0700
Message-ID: <20261213152746.1354-2-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213152746.1354-1-ilskdw@gmail.com>
References: <20261213152746.1354-1-ilskdw@gmail.com>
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

vxlan_snoop() handles a known MAC that now arrives from another remote
by rewriting the remote's IP address in place. It leaves the remote's
dst_cache alone, so the next packet to that MAC is routed with the dst
cached for the previous remote. When the two remotes have different
next hops, the packet leaves the wrong way. For example, if the
previous remote was on-link and the new one is behind a router, the
device resolves the new remote's address on the local link, the
neighbour stays incomplete, and traffic to the MAC is blackholed until
the cached route is invalidated, such as by "ip route flush cache".

The same branch also leaves remote_ifindex unchanged, although the
early return compares it and vxlan_xmit_one() uses it as the output
interface. When a MAC moves between an IPv6 link-local and another
address, the remote keeps the previous interface, and every later
packet from that remote enters the migration branch again.

vxlan_fdb_replace(), which makes the same change through netlink,
already resets the cache, updates remote_ifindex and clears offloaded.
Do the same when snooping.

vxlan_snoop() knows the interface only for IPv6 link-local sources and
uses 0 for all others, but the early return compares remote_ifindex for
every source. A packet from the remote of a dynamic entry that was
added with a "via" device therefore enters the migration branch as
well, which would now reset the device to 0. Compare remote_ifindex
only for link-local sources.

Two CPUs can snoop the same MAC from different remotes at the same time,
and the plain stores to remote_ip and remote_ifindex can then mix, for
example a global address with the interface of a link-local one. With
the early return above, such an entry is never repaired. Update the
remote under vxlan->hash_lock, which vxlan_fdb_replace() and the other
writers of these fields hold, and check the entry again once the lock
is held.

The selftest added in the next patch moves a MAC from an on-link IPv4
remote to one behind a router, and from a global IPv6 remote to a
link-local one. Both cases fail without this patch and pass with it.
A third case checks that the "via" device of a dynamic entry stays set
when its remote sends traffic.

This was found by our AI-driven automated live migration tests. The fix
and this changelog were written with the help of an AI coding assistant.

Fixes: 0c1d70af924b ("net: use dst_cache for vxlan device")
Fixes: 87613de95041 ("vxlan: fix snooping for link-local IPv6 addresses")
Signed-off-by: Zhefu Peng <ilskdw@gmail.com>
---
 drivers/net/vxlan/vxlan_core.c | 87 +++++++++++++++++++++++++++-------
 1 file changed, 69 insertions(+), 18 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index d11028b37..584d56d03 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -1434,6 +1434,67 @@ static int vxlan_fdb_get(struct sk_buff *skb,
 	return err;
 }
 
+static bool vxlan_snoop_should_move(struct vxlan_fdb *f,
+				    const union vxlan_addr *src_ip,
+				    u32 ifindex,
+				    enum skb_drop_reason *reason)
+{
+	struct vxlan_rdst *rdst;
+
+	*reason = SKB_NOT_DROPPED_YET;
+
+	/* Don't override an fdb with nexthop with a learnt entry */
+	if (rcu_access_pointer(f->nh)) {
+		*reason = SKB_DROP_REASON_VXLAN_ENTRY_EXISTS;
+		return false;
+	}
+
+	rdst = first_remote_rcu(f);
+	if (likely(vxlan_addr_equal(&rdst->remote_ip, src_ip) &&
+		   (!ifindex || rdst->remote_ifindex == ifindex)))
+		return false;
+
+	/* Don't migrate static entries, drop packets */
+	if (f->state & (NUD_PERMANENT | NUD_NOARP)) {
+		*reason = SKB_DROP_REASON_VXLAN_ENTRY_EXISTS;
+		return false;
+	}
+
+	return true;
+}
+
+static enum skb_drop_reason vxlan_snoop_move(struct net_device *dev,
+					     struct vxlan_fdb *f,
+					     const u8 *src_mac,
+					     union vxlan_addr *src_ip,
+					     u32 ifindex)
+{
+	struct vxlan_dev *vxlan = netdev_priv(dev);
+	enum skb_drop_reason reason;
+	struct vxlan_rdst *rdst;
+
+	/* The entry may have changed before the lock was taken */
+	if (hlist_unhashed(&f->fdb_node))
+		return SKB_NOT_DROPPED_YET;
+
+	if (!vxlan_snoop_should_move(f, src_ip, ifindex, &reason))
+		return reason;
+
+	rdst = first_remote_rcu(f);
+	if (net_ratelimit())
+		netdev_info(dev,
+			    "%pM migrated from %pIS to %pIS\n",
+			    src_mac, &rdst->remote_ip.sa, &src_ip->sa);
+
+	dst_cache_reset(&rdst->dst_cache);
+	rdst->remote_ip = *src_ip;
+	rdst->remote_ifindex = ifindex;
+	rdst->offloaded = false;
+	vxlan_fdb_notify(vxlan, f, rdst, RTM_NEWNEIGH, true, NULL);
+
+	return SKB_NOT_DROPPED_YET;
+}
+
 /* Watch incoming packets to learn mapping between Ethernet address
  * and Tunnel endpoint.
  */
@@ -1459,31 +1520,21 @@ static enum skb_drop_reason vxlan_snoop(struct net_device *dev,
 
 	f = vxlan_find_mac_rcu(vxlan, cfg, src_mac, vni);
 	if (likely(f)) {
-		struct vxlan_rdst *rdst = first_remote_rcu(f);
+		enum skb_drop_reason reason;
 		unsigned long now = jiffies;
 
 		if (READ_ONCE(f->updated) != now)
 			WRITE_ONCE(f->updated, now);
 
-		/* Don't override an fdb with nexthop with a learnt entry */
-		if (rcu_access_pointer(f->nh))
-			return SKB_DROP_REASON_VXLAN_ENTRY_EXISTS;
+		if (likely(!vxlan_snoop_should_move(f, src_ip, ifindex,
+						    &reason)))
+			return reason;
 
-		if (likely(vxlan_addr_equal(&rdst->remote_ip, src_ip) &&
-			   rdst->remote_ifindex == ifindex))
-			return SKB_NOT_DROPPED_YET;
-
-		/* Don't migrate static entries, drop packets */
-		if (f->state & (NUD_PERMANENT | NUD_NOARP))
-			return SKB_DROP_REASON_VXLAN_ENTRY_EXISTS;
-
-		if (net_ratelimit())
-			netdev_info(dev,
-				    "%pM migrated from %pIS to %pIS\n",
-				    src_mac, &rdst->remote_ip.sa, &src_ip->sa);
+		spin_lock(&vxlan->hash_lock);
+		reason = vxlan_snoop_move(dev, f, src_mac, src_ip, ifindex);
+		spin_unlock(&vxlan->hash_lock);
 
-		rdst->remote_ip = *src_ip;
-		vxlan_fdb_notify(vxlan, f, rdst, RTM_NEWNEIGH, true, NULL);
+		return reason;
 	} else {
 		/* learned new entry */
 		spin_lock(&vxlan->hash_lock);
-- 
2.54.0

