Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998846;
	b=Su9gCVIm5TwWF6UQtWtR9BMFfZsmrFIW6fraIpxNaGcYIMsm4c9/+Us2bxkMO+H2HOzI
	 OcJk2RvJaGEDXQYemuLs9s5wl4Z7Zr778gU4MUhnbkOWfVTxZth9xpmEOlnCb6g5ynAnR
	 0r6LJHiIbSkmxNE/cOP1A4GpgptPZl+5Bgrnyt23HVHmh8btub44e9n0xlQ4adClE+4rN
	 tJCugxwaWwD3GMySlCnKb1yCMd0XzLZ0013v5NyC3Cm/o7fc0m1Az5BwaFUARZKXUNUub
	 4dNLeOU1c7asnpzxFLbOvT2j5URUwghUFD9+VEDfbKcOB3rD53NTXyPWjmZfGiWwPzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ljm2uOSGjONfA8RRZd8kA7CJIE3MIVmFWRTXlC2XOoE=;
	b=ZHqZXxrBWjz4CQc1SzgNGjh84Kdnz0mtdrPvtzWLuchgaPw6gTpQiYAFMdZHEplgaINw
	 oxgVc6W1zIO/Y9EC134k8K/uUbTb1Avw1dXsyL7N/zoA3QI4T8jNBUO/GjSKZVXIaWHT3
	 WO8ceWe1FdxLuwS1E6x+AEeEbuaVCxhLH5wDw0GraBZuFgi7ltvpbD9934DaFIj6+2M40
	 evKXRQ6ikpDtGlxVz6kjLITroEMHOqukPt3Q/twqrOtX0y0wxz0vnxtIR6ZwPmMGu2t0T
	 DpLvpVsmEB9hPBtklhHQFjXpuvRuhksxI/9B7HeGl4WBJckr0WEAUareLr3IgHtIdrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nO2A1agC;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9528B606A680
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 04:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9528B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nO2A1agC
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa42d64daso2458982eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 20:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998845; x=1798603645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ljm2uOSGjONfA8RRZd8kA7CJIE3MIVmFWRTXlC2XOoE=;
        b=nO2A1agCxHD8qgOg0iWBjcQXbjdV5KBHdHRtt939otEBZLzjS6ibH6YhYNhO/PPvE3
         SjzVBTFB/UMMWxj337YJw+4sc9xasnxBcedV8qe8fuM817cg2D1ksmpALOZsx48j6q9e
         DkNOsZxLIAUtYT6d0ysTdb2aJ4+sm6lwPSADB18WidBcCItGKEUjGVqVmhw3xc4oQ4xN
         M3t5fJsmTFcYrku1+L+0blhbk+ooXHnHXkNhsQAvsLf0FzyAwPg5Y+M7Lpnd/I3Zi1nG
         BLqU3gz9lWCJYvqpIbDAHVgEvdeYZQXaEXOedJDN50LjhA7yytrYReZQv4aUIANiziPp
         IS7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998845; x=1798603645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ljm2uOSGjONfA8RRZd8kA7CJIE3MIVmFWRTXlC2XOoE=;
        b=ZOSByDiCNLlcXHbDC0dZSrWS6lbucXuWjKbwrr5K1K6n+cW5t2paDux5jK9+eN4Iyu
         UlrBYYRSfBFbUJJFcM4uV7cekxRhRdm0bvLO1Dzc4QdlZLdwuIXRuTzJmd9PGT+ziRui
         daTUHCRsQfIRGzuEyRwuWOYivGD4W+jfO2DXX1cQtxlBuNcoPraoFQwURKWo745PyPHd
         rGmd3ebCVRyfUZb5qRnQRdY6vIooNk6gjd3WZfRMMhVue1RCJQ62S84xqqw/ZM90xo/3
         7O3lOdJsMUyYcjsLB6Q7vR5/e8DbHTzJjw7+Yb1MbmcyRha/X0iGuwUW3QmmkT3tPz1w
         aVbg==
X-Forwarded-Encrypted: i=1; AL+hErHUIGFKWJwFTRfUo/nb0Yaf1JowjD7fpB1J5DFlWSj7swW2sbhkFL/aU5/64KCJitDnH7B6O4YGD3ghDr83DBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzWz54twPmy3PnqdWIsRzkvc6GMKdT2DTvfNADKH2dlz9yzHDA
	WEzHm6FKV7EoCtNV1KUIGEjbyv8D3TBGhbn364pO5LlpzGAQVs0vEORX
X-Gm-Gg: AZFdTZdWHkgPo6xMkbRIKk1aKQO5KQFfoOUM8uBnsQFFPC9/0hJ3ngE1gN9qLMmiQcq
	QR8MX91631McbZut45QwELISVg5IpTcPR9DZyeBMjJy6AAxH6J5pyu1JEXhJhge8CDTXkeFwoOc
	CzQqSTC1qCjvRRQsbjohOQuVn3/sCe3DqPlYwYtLRh+xga0CwEee6fBfbG6UWm7arAn7P34NSkx
	PX4nHlycQMIhDrEI3f8KAc5CYvMcbNNqNHSiexwnE4oA+QUxeJTZtNWNzLNaueTWh6KDzA2yEDB
	Oz0rFqap51Ty+nO0bHQPv3Kj720VGncvwx/m+F00euD/uPFtP6p6e41nKHQA7lHX2Juw7hZ8cJF
	rYl6hGCFZCvNUDXuLy4VUoC/0r5l+UebnAujnpr5ktL/ldjj1qPyrxMMu2FJC6p/XOViozLm4vX
	vJEDZb5gfqDSdJABbyrAXes8OG/5utnZUbdwoNdmOKgO+TW/kxro6tc8K9NUx4YBcWU3zUcNdsB
	WAx0zlUpLLh37rM6qHU/gjURucoEUDtVHIrgLrVUDqJL10B0AigLsommJlg3ecF48BvzYLb85al
	2aAl50OKRFwDrFn0RUZIRuw47zSziZr4qyHXybWdnvjpQisiAacoaYSduRgEEXdsobqXuEzGif5
	CrQvYJpCP/L56Nc5nnJmu7yL77oQlKfyU
X-Received: by 2002:a05:7300:80d6:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-38b183470famr6120667eec.13.1797998844414;
        Tue, 22 Dec 2026 20:07:24 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([117.20.155.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm32661911eec.4.2026.12.22.20.07.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 20:07:23 -0800 (PST)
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
	linux-kselftest@vger.kernel.org,
	wangliang.w@bytedance.com
Subject: [PATCH net v9 1/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Wed, 23 Dec 2026 12:06:33 +0800
Message-ID: <20261223040634.68930-2-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223040634.68930-1-ilskdw@gmail.com>
References: <20261223040634.68930-1-ilskdw@gmail.com>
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
Do the same when snooping. If a switchdev driver rejects the new
remote, put the previous one back, as the netlink path does. The driver
then still holds the entry it offloaded, and the next packet from the
new remote tries the move again.

vxlan_snoop() knows the interface only for IPv6 link-local sources and
uses 0 for all others, but the early return compares remote_ifindex for
every source. A packet from the remote of a dynamic entry that was
added with a "via" device therefore enters the migration branch as
well, which would now reset the device to 0. For a static entry with a
"via" device, the same mismatch drops every packet from the entry's own
remote. Compare remote_ifindex only for link-local sources, which fixes
both.

Two CPUs can snoop the same MAC from different remotes at the same time,
and the plain stores to remote_ip and remote_ifindex can then mix, for
example a global address with the interface of a link-local one. With
the early return above, such an entry is never repaired. Update the
remote under vxlan->hash_lock, which vxlan_fdb_replace() and the other
writers of these fields hold, and check the entry again once the lock
is held.

The selftest added in the next patch moves a MAC from an on-link IPv4
remote to one behind a router, and from a global IPv6 remote to a
link-local one, and sends traffic from the remote of a static entry
with a "via" device. These cases fail without this patch and pass with
it. Another case checks that the "via" device of a dynamic entry stays
set when its remote sends traffic.

This was found by our AI-driven automated live migration tests. The fix
and this changelog were written with the help of an AI coding assistant.

Fixes: 0c1d70af924b ("net: use dst_cache for vxlan device")
Fixes: 87613de95041 ("vxlan: fix snooping for link-local IPv6 addresses")
Signed-off-by: Zhefu Peng <ilskdw@gmail.com>
---
 drivers/net/vxlan/vxlan_core.c | 96 ++++++++++++++++++++++++++++------
 1 file changed, 79 insertions(+), 17 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index 33a5fab..80472fd 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -1434,6 +1434,72 @@ errout:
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
+	struct vxlan_rdst *rdst, oldrd;
+
+	/* The entry may have changed before the lock was taken */
+	if (hlist_unhashed(&f->fdb_node))
+		return SKB_NOT_DROPPED_YET;
+
+	if (!vxlan_snoop_should_move(f, src_ip, ifindex, &reason))
+		return reason;
+
+	rdst = first_remote_rcu(f);
+	oldrd = *rdst;
+	dst_cache_reset(&rdst->dst_cache);
+	rdst->remote_ip = *src_ip;
+	rdst->remote_ifindex = ifindex;
+	rdst->offloaded = false;
+
+	/* Keep the old remote if a switchdev driver rejects the new one */
+	if (vxlan_fdb_notify(vxlan, f, rdst, RTM_NEWNEIGH, 0, true, NULL)) {
+		dst_cache_reset(&rdst->dst_cache);
+		rdst->remote_ip = oldrd.remote_ip;
+		rdst->remote_ifindex = oldrd.remote_ifindex;
+		rdst->offloaded = oldrd.offloaded;
+		return SKB_NOT_DROPPED_YET;
+	}
+
+	*old_ip = oldrd.remote_ip;
+
+	return SKB_NOT_DROPPED_YET;
+}
+
 /* Watch incoming packets to learn mapping between Ethernet address
  * and Tunnel endpoint.
  */
@@ -1459,31 +1525,27 @@ static enum skb_drop_reason vxlan_snoop(struct net_device *dev,
 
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
-		vxlan_fdb_notify(vxlan, f, rdst, RTM_NEWNEIGH, 0, true, NULL);
+		return reason;
 	} else {
 		/* learned new entry */
 		spin_lock(&vxlan->hash_lock);
-- 
2.54.0

