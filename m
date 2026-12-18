Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564527;
	b=VH0kVBOplsOyxdJBZhABfdbKOrEmJazqHU+ulpxhPgcyUE+KlZ5HScrIHnXu9qqNXko/
	 kCdqVjCWIDNo2zAIX6IJxR9mIgIrTizTUYrqqd4LMPWCvXzjd0v9hxIUVF7vlewf6AkqD
	 e2/a1+94a+ldv/XQKME1akLvp984EG3obLTB0xHydvoVjNVT5oHsznVuW7KagsetfGppj
	 uUzxZET0SPlh+cfZqxIigKBIW5VH4ljvroOAzdYvrQOlNscD2dip6DzG2ZD5zCHmbnp05
	 cEPxDiwOB5EtXBIwVRAYH600QSiUgTs8gIwSN7WlL+Yr77Opt+FQcCLRB5Ido1sMWDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HsdfN7h0fl5QQFskh7BitoX2mAyDUERWWkq7JY9yhWI=;
	b=jwejd15jexYCCf3ERM7dNITkN0tteHcRGBy++Z1sw5thp6Zm4TLrsJpxBSUfMoMxz7Ye
	 Sg4Z4TZAvHznrQrLn2wR+Tr8bNkTG2gHB7IfFwn57b7Sd2y5vcMJTgRVrNeFkk9gqH2W+
	 SwkZVG5lk/W9AZgMX/7Yx3WJLzPuZaVzZMB8FAOnZ4S7wr8ISh1wYq5PAR33CcCd+3lLW
	 okC1ZaryUIIscfgvdy6DQG9oV8H/iBi324WLwz2GOlActxhhsn7WhDKfAjNb6uBv5/1Kp
	 VGsaAhCrbLTKF4na86rDrjI5RoACtw34fo7yOlPedSOiL5oyFLZp6jncfsGvOw0znwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kHQbG52i;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27108606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 03:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27108606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kHQbG52i
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1682484c88.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 19:28:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564526; x=1798169326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HsdfN7h0fl5QQFskh7BitoX2mAyDUERWWkq7JY9yhWI=;
        b=kHQbG52iZ+9d7tnMnlYuSfDpZlI2LKd86RkIuE9hSY6glWpq26YGo3g5yUkYQ/6xJo
         2RiUuSslh+fMuMAtQMJS2esToKIHtFiiEFLDd98eOlbczftqdu+zSuOW8HtS5qtQ6bR+
         6H4jUWFGGR9I7hXZyf5UJI2BDKSnwEWuhukZhDrWseM5kMTySMwetrvuTqgmUdx3+Q/y
         uy5lU7aF2T9dllvA9K92fGAIxNvAJoeUuGvUTstBqp5iulXN79It1tJ8i7RjcFI6ZjY6
         6A6SFZ+JNhPF+sbZH7QiAsOYWID7qR88yONl26GMdIOQ3XSTk1eBoLDso6yu6rOZJEX1
         i65g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564526; x=1798169326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HsdfN7h0fl5QQFskh7BitoX2mAyDUERWWkq7JY9yhWI=;
        b=bSg3fWjQYroUcYmbsZWgl53Yv+vK1sl0wSsd7dJPkGjpZIcgaLM7G2VLjmrFK0cPRr
         QzIUwcH8Eonioq51A37OFgSqTEjjAwectbY/E9k8HAoqD+Rw383CMnBm85GEp+QAuTZk
         bD+desmY2Sv12STfHJZEhZp9pPxhTiV94gMheGhFyggCMTh6VwKZLivbIAL+PRlmjIo6
         5aWxoJR9L53B4xruM3wtVDe47cRJExX+U99LuK18FBdgsqTwNsr8P5d9OO2KULn30ln7
         tfd7Aadg2zkQe/RSmMlFi1QbtSvcwwgIAKgN3n2Do2cvp8Fwdz1Guf3MU0dUkMbfkFw+
         5NUQ==
X-Forwarded-Encrypted: i=1; AL+hErHYPgV80zYZ7aqDqgS7yP2KyLQcTEca/g3Mwri/RBMWUgxEMco9gmro6jW7CCducWpqHnwERAn3myF6S8Be1Z4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDjwIm8vpqmCwzV+MWH4DwnYF+3iyw8mfHXTq4Otn5WA/tWd+I
	gmSzJNPFPwSU6Lt6vCuoExMOAll7dW7XciO8JRm6n/kIedm/pAgwkI4Z
X-Gm-Gg: AZFdTZdtM1hLZsmNf4iomNb292qdE0+8ujF0+GraGYFEn99Vn/eFk4s+XcVbM+YtE00
	TuH/WD/rsrghfpPJcPdGw/Th/BgZq7CkxURibzsmefFJ3n41sTk9+2xnolvB9wZ8KT69ZgKPFea
	jBZN24hKn9/LIYynqnBEi1EQhbpK4XpbhA0ag+lhWqrx2OJPC2O3/JDKNrPbedXm7BOolgXYYih
	pbR814VsQQKZeQ2ulH9yPfCqK2CdQjO2ZARatFXji6ffPfHDhuFZgWH4iQ4Wn06kTjmJNIBiWbV
	vmyUcFScOGyy+bP3suQn+/cgjPDeL4p41hnbw3kmUnt7nhL3b+JFyMeSbRqrnLsvF00iJy/PZSq
	endqwqCMLp5hglE7VYiIDI0eE4BX1xIEVcZN+yV38LdSvOxHqVhBr5nS965l8CAmpxDLU9ZPUuS
	zrxjS1PnXy2wwNp/ZpRROYGIxLJBHzdaQauh4zMZgk3HzLt5+qt5Ih7D+gy5O5Kvlb8Dpmf8HuC
	TG2LLBwld5iqnCeecQ8SvY5x4t289GRyi9YMnf01lbq0d5XIDna95bmhECEkC0J4jUJcOVLywen
	wCaSW/i6r0n+XszW3CWyntgAtB1ZxziYuh+9AK8IISi2A1lzFV/h72gHj9VW/sNNwn3utNRpIJm
	uLPbyCPyocql1AWuM2WlQ+CvTLg9oQ5W22HVeHedl9xPGzT0mlMgqsgtEg9fYlAo=
X-Received: by 2002:a05:7023:e50:20b0:1af:16c4:d06b with SMTP id a92af1059eb24-1be986b0bc5mr676616c88.10.1797564526073;
        Thu, 17 Dec 2026 19:28:46 -0800 (PST)
Received: from cmgs-mbp14.turtle-clownfish.ts.net ([116.88.205.165])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1be1836f8a2sm3321203c88.2.2026.12.17.19.28.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 19:28:45 -0800 (PST)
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
Subject: [PATCH net v8 1/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Fri, 18 Dec 2026 11:28:31 +0800
Message-ID: <20261218032832.26394-2-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218032832.26394-1-ilskdw@gmail.com>
References: <20261218032832.26394-1-ilskdw@gmail.com>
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
 drivers/net/vxlan/vxlan_core.c | 86 +++++++++++++++++++++++++++-------
 1 file changed, 69 insertions(+), 17 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index d11028b37..3907e91ed 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -1434,6 +1434,62 @@ static int vxlan_fdb_get(struct sk_buff *skb,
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
+static enum skb_drop_reason vxlan_snoop_move(struct vxlan_dev *vxlan,
+					     struct vxlan_fdb *f,
+					     union vxlan_addr *src_ip,
+					     u32 ifindex,
+					     union vxlan_addr *old_ip)
+{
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
+	*old_ip = rdst->remote_ip;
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
@@ -1459,31 +1515,27 @@ static enum skb_drop_reason vxlan_snoop(struct net_device *dev,
 
 	f = vxlan_find_mac_rcu(vxlan, cfg, src_mac, vni);
 	if (likely(f)) {
-		struct vxlan_rdst *rdst = first_remote_rcu(f);
+		enum skb_drop_reason reason;
 		unsigned long now = jiffies;
+		union vxlan_addr old_ip;
 
 		if (READ_ONCE(f->updated) != now)
 			WRITE_ONCE(f->updated, now);
 
-		/* Don't override an fdb with nexthop with a learnt entry */
-		if (rcu_access_pointer(f->nh))
-			return SKB_DROP_REASON_VXLAN_ENTRY_EXISTS;
-
-		if (likely(vxlan_addr_equal(&rdst->remote_ip, src_ip) &&
-			   rdst->remote_ifindex == ifindex))
-			return SKB_NOT_DROPPED_YET;
+		if (likely(!vxlan_snoop_should_move(f, src_ip, ifindex,
+						    &reason)))
+			return reason;
 
-		/* Don't migrate static entries, drop packets */
-		if (f->state & (NUD_PERMANENT | NUD_NOARP))
-			return SKB_DROP_REASON_VXLAN_ENTRY_EXISTS;
+		old_ip.sa.sa_family = AF_UNSPEC;
+		spin_lock(&vxlan->hash_lock);
+		reason = vxlan_snoop_move(vxlan, f, src_ip, ifindex, &old_ip);
+		spin_unlock(&vxlan->hash_lock);
 
-		if (net_ratelimit())
-			netdev_info(dev,
-				    "%pM migrated from %pIS to %pIS\n",
-				    src_mac, &rdst->remote_ip.sa, &src_ip->sa);
+		if (old_ip.sa.sa_family != AF_UNSPEC && net_ratelimit())
+			netdev_info(dev, "%pM migrated from %pIS to %pIS\n",
+				    src_mac, &old_ip.sa, &src_ip->sa);
 
-		rdst->remote_ip = *src_ip;
-		vxlan_fdb_notify(vxlan, f, rdst, RTM_NEWNEIGH, true, NULL);
+		return reason;
 	} else {
 		/* learned new entry */
 		spin_lock(&vxlan->hash_lock);
-- 
2.54.0

