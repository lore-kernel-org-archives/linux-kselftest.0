Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163628;
	b=Azy+FmlBpyxZC7tIKLNTbwhf3caOPfq1um248YSADOlFCKOXUVc8uPzmZHT5Si2DLpov
	 mfDXu9HpzrDTP2j0An7dShe5nMrBof3W1m+fUksO8elDw+z6W84T9NPlLdpkkqAB5cMYC
	 xW8SOBrkqj934EPTrldEAR+n1kkNqBhQAXfmS/71628kspJK+xKv/7WznjB1tHjEsoWob
	 UJ9a9PYBUxzV4zQKlImTrCzd6cvkpgTQ6+d5strW6hA9Z7L32NnAT0RoZL1OO44jeN2lB
	 rHPB4nFGwDqxrpRi1Cqiw3CmLTKWehCVvEo+79Vd4O3e+6oCac2gpiI16x3+JiXEcDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MnACDIqD23qmSL4jkJ+F8eah1AoD1yN0UnmXjGUl7Bs=;
	b=JYEtt2u3+fzDiz1Vmj4n8ls8ViT2bVw/52j4Oj8tB71AmHKEO/iK5WSgoam8ai14c4+D
	 8o4uVzwkG4wHS6FnB4BE1dyXT4jr47tvWWdoXECxgZD43hZMPJGY8da1oy/3spQf8IsOA
	 BtWLgKbAzrQ25MkuZVfiNLubsk48hfnfK/9LY/JagW4hONUJDfY3b/b4fRRqmzmnhPu9E
	 vpqHgRdFaC5HkY9HTCjLu2aP1YsOJNNQp+IaUuQRq8dCJzfdez5CdWxVRtgBnLUksEkEt
	 JLdW8w/Qh0YpzD+9ZPP5OR+Q8fSGaH0EzB7eBuwFI0Yco/RO1aW5WbJ/tmprccCYdcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=EI3yvRh3;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8880D606A338
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 12:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8880D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=EI3yvRh3
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c8d481750so24212785a.0
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 04:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797163626; x=1797768426; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MnACDIqD23qmSL4jkJ+F8eah1AoD1yN0UnmXjGUl7Bs=;
        b=EI3yvRh358QJXVWWqoUal2OkJVL09tfEoJnqOLr5rnuvIwsx2kLBeePZthJDiVxq5K
         UHhmPdOxkv+YToKcP4S9cXJaqTSpHZE6s4oR3KnLXgziauvbgPCvx+lTugDztc/wwf+o
         37veYR0bITEibMxqSBPGco6uWugVsoYFNnAh0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797163626; x=1797768426;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MnACDIqD23qmSL4jkJ+F8eah1AoD1yN0UnmXjGUl7Bs=;
        b=GD7V5g+w3PKesJya6D90yxAtgq68bT67YKOS0R4BX3T6fkRN1MteYApDiPiVq08U+7
         dGT+fGXglpS3itwKldx+tiAtIi/4AVwdzvpaqxHlNBPnBqJU/pnTbjzRCqARfPmYx0lB
         LJhLFqRL5AX6u9EGPNx9odlmBuXjdCf0IsjNLPD+Rt5ngibATHoe3TEvzhb7kVThqAvz
         eX5CHg15gtw/zhEdwvg0tgj/gj2uayNFxwHHNR6nsjlyhHuIuOtXqw8VBMsD8/Ech0aO
         cMRvn9FyM4ANAamaG1dlZgu8pdTupGj0XobjVNVK9UyolgX9zSMyDUZswl7V8Mgz8D1s
         iUvQ==
X-Forwarded-Encrypted: i=1; AL+hErFDylo9Rdm+gWLItP4ABXl/6sphybUJOd9gMuPWSnq9cs7W2brWjcS5OIieBPup1eEx1yUDp2ETLuY7tIG7w8Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3VPG+Lem6Y/enp+uFUDH9g5p5tB3V2ZIPVrdMX1dpb9EgQD2b
	OTNrIgpqwnDEiKLhGrJ1MQSZ1JBu83wbJQtgBRRnSUQsYdcHEyKygYl4PV/U3DmZ0A==
X-Gm-Gg: AZFdTZdOyQBOskfT3S1QZ58GP704EsQIU7Uo2o/4EKG0PmBq1j3RopZhPJxQdvn532K
	+KCU3HN2T8QR8RFqLMMEPKwg5auBsDVWtdp4WRSZH0cKLJcPdJOoHvaNDJeUrH8aOnCL6ke/VzY
	FEFgulxdOTyJIzGu6C/oaId/Z8nOoYT5S2t84bDgCYPvot6oaBkXGA1Diti+vnTzCp6cAps5ZtD
	guDesaDVac/u/pZYJcQiCEg+ry44BP357h5Pzbe1R0aD1Rn0SPOS9oBwBSINUU+HnJvw+t9HuMo
	Ls8ClUnZpCV99FWDpYaUmrbWijNiLiVhokZcE3iTQ6n3MveG9PB0MIvi6d8wGQf/1zp4sXiYxec
	f181/0x23MfbiKeu1fmBmY1zHovPYonvETtugl6RaVxz2WCzXGvjq6p67d7wWD15s4m/ka0n2Px
	WuTjfCFawXRKGAfX64v3BnKZlmgYu5l3Opoh5Hq15IyFmYXDHZp2EJ2uVTHdVoOWGhIkcGPPMHz
	Kl1qtYv4c8Nr4liL+p371m0BuFRKvTerDvnfaLZ85S5vNLvJQIPEkNNKdN+Ic3w5bA8Gs5KQntO
	drtSqp+I0WqVevY3buSwmUzrwOtQ7nQCKw8z9XGqg7I05utklWkxGMmv6cY4/QILxJpkBUYdRx5
	nXyZOf/4Gv/eNjEx/bwWOtcea66SbSSCj1cnF/Y8RuhT70mT2dXbsrZ+I60KjXtu8zfOgecO4CC
	/8R3dAYKHomEM2ev8oQp3Aga/QsdEOSW8KHjdl2/8spw37jPc7z8s1TCDLEjJ0a56mfcgBjCzRG
	B8uHbnh4hmF
X-Received: by 2002:a05:620a:4726:b0:94c:8faf:fe1 with SMTP id af79cd13be357-94c8faf12dfmr128059385a.63.1797163626434;
        Sun, 13 Dec 2026 04:07:06 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm139727685a.23.2026.12.13.04.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:07:05 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kselftest@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Victor Nogueira <victor@mojatatu.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [RFC PATCH net-next 1/2] netdevsim: model a transmit ring and its completions
Date: Sun, 13 Dec 2026 07:06:43 -0500
Message-ID: <netdevsim_tx_ring_model.v1.r0.20261213064947-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <netdevsim_tx_ring_model.v1.r0.20261213064947@mojatatu.com>
References: <netdevsim_tx_ring_model.v1.r0.20261213064947@mojatatu.com>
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

netdevsim accepts a transmit ring size through ethtool -G and stores it,
but the value has no effect: the transmit path has no ring, so the
stop/wake and NETDEV_TX_BUSY paths cannot be exercised by a test.  The
only backpressure today is the peer's RX ring, which stops this device's
TX queue and is drained by an internal timer, so a test can neither hold a
stop, choose where it lands, nor drive a completion.

Model the ring from the size ethtool already accepts.  A frame handed to
ndo_start_xmit consumes a slot and the queue stops when the slots run out;
the rare case where the ring filled between the queue check and the call
returns NETDEV_TX_BUSY with the skb untouched.  A completion frees slots
and wakes the queue, and a resize quiesces the queues before it
reallocates.

Two per-port debugfs files sit beside the existing fault knobs: tx_complete
writes a completion, and tx_busy forces the busy return so the requeue path
can be driven on its own.

The ring is disabled unless a size is set, so the default behaviour is
unchanged.  With it, a test can hold a transmit queue stopped, land the
stop mid-list under a GSO segmentation, and complete exactly as many slots
as it chooses, which is also what the existing taprio and ETS offload
emulation needs to put a data path under its control plane.

Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 drivers/net/netdevsim/ethtool.c   |  41 +++++++++-
 drivers/net/netdevsim/netdev.c    | 126 +++++++++++++++++++++++++++++-
 drivers/net/netdevsim/netdevsim.h |  21 ++++-
 3 files changed, 181 insertions(+), 7 deletions(-)

diff --git a/drivers/net/netdevsim/ethtool.c b/drivers/net/netdevsim/ethtool.c
index e0c4c96209c4..30fc0f9d9a3a 100644
--- a/drivers/net/netdevsim/ethtool.c
+++ b/drivers/net/netdevsim/ethtool.c
@@ -84,11 +84,45 @@ static int nsim_set_ringparam(struct net_device *dev,
 			      struct netlink_ext_ack *extack)
 {
 	struct netdevsim *ns = netdev_priv(dev);
+	struct nsim_tx_ring *tx_ring = NULL;
+	u32 tx_pending = ring->tx_pending;
+	struct nsim_tx_ring *old;
+	unsigned int i;
+
+	/* tx_pending sizes a modelled ring.  A resize only discards the
+	 * outstanding slot count: the frames themselves were forwarded or
+	 * freed in nsim_start_xmit(), and the wake lets the qdisc dequeue
+	 * what it still holds.
+	 */
+	if (tx_pending) {
+		tx_ring = kvcalloc(dev->num_tx_queues, sizeof(*tx_ring),
+				   GFP_KERNEL);
+		if (!tx_ring)
+			return -ENOMEM;
+		for (i = 0; i < dev->num_tx_queues; i++)
+			tx_ring[i].size = tx_pending;
+	}
+
+	if (netif_running(dev))
+		netif_tx_disable(dev);
+
+	/* Publish the new ring under the lock the transmit and completion
+	 * paths read it under, and free the old one only after no path can
+	 * still hold it.
+	 */
+	old = ns->tx_ring;
+	netif_tx_lock_bh(dev);
+	ns->tx_ring = tx_ring;
+	netif_tx_unlock_bh(dev);
+	kvfree(old);
+
+	if (netif_running(dev))
+		netif_tx_wake_all_queues(dev);
 
 	ns->ethtool.ring.rx_pending = ring->rx_pending;
 	ns->ethtool.ring.rx_jumbo_pending = ring->rx_jumbo_pending;
 	ns->ethtool.ring.rx_mini_pending = ring->rx_mini_pending;
-	ns->ethtool.ring.tx_pending = ring->tx_pending;
+	ns->ethtool.ring.tx_pending = tx_pending;
 	return 0;
 }
 
@@ -292,7 +326,10 @@ static void nsim_ethtool_ring_init(struct netdevsim *ns)
 	ns->ethtool.ring.rx_max_pending = 4096;
 	ns->ethtool.ring.rx_jumbo_max_pending = 4096;
 	ns->ethtool.ring.rx_mini_max_pending = 4096;
-	ns->ethtool.ring.tx_pending = 512;
+	/* tx_pending sizes the modelled ring and reports it, so it starts
+	 * at 0: no ring is armed until -G sets a size.
+	 */
+	ns->ethtool.ring.tx_pending = 0;
 	ns->ethtool.ring.tx_max_pending = 4096;
 }
 
diff --git a/drivers/net/netdevsim/netdev.c b/drivers/net/netdevsim/netdev.c
index 9fe3d58030af..0ffa8d1c6995 100644
--- a/drivers/net/netdevsim/netdev.c
+++ b/drivers/net/netdevsim/netdev.c
@@ -121,18 +121,57 @@ static int nsim_forward_skb(struct net_device *tx_dev,
 	return nsim_napi_rx(tx_dev, rx_dev, rq, skb);
 }
 
+static u32 nsim_tx_avail(const struct nsim_tx_ring *ring)
+{
+	return ring->size - (ring->prod - ring->cons);
+}
+
+static void nsim_tx_ring_put(struct netdevsim *ns, unsigned int qid)
+{
+	struct nsim_tx_ring *ring = &ns->tx_ring[qid];
+
+	ring->prod++;
+	netif_txq_maybe_stop(netdev_get_tx_queue(ns->netdev, qid),
+			     nsim_tx_avail(ring), 1, 1);
+}
+
 static netdev_tx_t nsim_start_xmit(struct sk_buff *skb, struct net_device *dev)
 {
 	struct netdevsim *ns = netdev_priv(dev);
+	struct nsim_tx_ring *ring = NULL;
 	struct skb_ext *psp_ext = NULL;
 	struct net_device *peer_dev;
 	unsigned int len = skb->len;
 	struct netdevsim *peer_ns;
 	struct netdev_config *cfg;
+	struct netdev_queue *txq;
 	struct nsim_rq *rq;
+	unsigned int qid;
 	int rxq;
 	int dr;
 
+	qid = skb_get_queue_mapping(skb);
+	if (unlikely(qid >= dev->real_num_tx_queues))
+		qid = 0;
+	txq = netdev_get_tx_queue(dev, qid);
+
+	/* Fault injection: emulate a driver that discovers its ring is full
+	 * only after it was handed the skb.
+	 */
+	if (unlikely(READ_ONCE(ns->tx_busy))) {
+		netif_tx_stop_queue(txq);
+		return NETDEV_TX_BUSY;
+	}
+
+	if (unlikely(ns->tx_ring)) {
+		ring = &ns->tx_ring[qid];
+		if (unlikely(!nsim_tx_avail(ring))) {
+			/* Filled between the queue check and this call. */
+			netif_tx_stop_queue(txq);
+			return NETDEV_TX_BUSY;
+		}
+	}
+
 	rcu_read_lock();
 	if (!skb_frags_readable(skb) ||
 	    (skb_shinfo(skb)->nr_frags &&
@@ -180,7 +219,7 @@ static netdev_tx_t nsim_start_xmit(struct sk_buff *skb, struct net_device *dev)
 
 	rcu_read_unlock();
 	dev_dstats_tx_add(dev, len);
-	return NETDEV_TX_OK;
+	goto out;
 
 out_drop_any:
 	dr = SKB_DROP_REASON_NOT_SPECIFIED;
@@ -189,6 +228,10 @@ static netdev_tx_t nsim_start_xmit(struct sk_buff *skb, struct net_device *dev)
 out_drop_cnt:
 	rcu_read_unlock();
 	dev_dstats_tx_dropped(dev);
+out:
+	/* The slot is consumed either way: the skb left the qdisc. */
+	if (ring)
+		nsim_tx_ring_put(ns, qid);
 	return NETDEV_TX_OK;
 }
 
@@ -525,6 +568,7 @@ static int nsim_open(struct net_device *dev)
 {
 	struct netdevsim *ns = netdev_priv(dev);
 	struct netdevsim *peer;
+	unsigned int i;
 	int err;
 
 	netdev_assert_locked(dev);
@@ -535,6 +579,11 @@ static int nsim_open(struct net_device *dev)
 
 	nsim_enable_napi(ns);
 
+	for (i = 0; ns->tx_ring && i < dev->num_tx_queues; i++) {
+		ns->tx_ring[i].prod = 0;
+		ns->tx_ring[i].cons = 0;
+	}
+
 	peer = rtnl_dereference(ns->peer);
 	if (peer && netif_running(peer->netdev)) {
 		netif_carrier_on(dev);
@@ -885,6 +934,71 @@ static const struct netdev_queue_mgmt_ops nsim_queue_mgmt_ops = {
 	.ndo_queue_stop		= nsim_queue_stop,
 };
 
+/* A write completes up to that many slots on every queue, not that many
+ * slots in total.
+ */
+static ssize_t
+nsim_tx_complete_write(struct file *file, const char __user *data,
+		       size_t count, loff_t *ppos)
+{
+	struct netdevsim *ns = file->private_data;
+	struct net_device *dev = ns->netdev;
+	unsigned int pkts, i;
+	char buf[32];
+
+	if (count >= sizeof(buf))
+		return -EINVAL;
+	if (copy_from_user(buf, data, count))
+		return -EFAULT;
+	buf[count] = '\0';
+
+	if (kstrtouint(buf, 0, &pkts))
+		return -EINVAL;
+
+	/* Update and wake under the same lock the transmit path holds, so a
+	 * stop cannot land between the freed slot and the wake, and a resize
+	 * cannot free the ring under the walk.
+	 */
+	netif_tx_lock_bh(dev);
+	if (!ns->tx_ring) {
+		netif_tx_unlock_bh(dev);
+		return -EINVAL;
+	}
+	for (i = 0; i < dev->num_tx_queues; i++) {
+		struct netdev_queue *txq = netdev_get_tx_queue(dev, i);
+		struct nsim_tx_ring *ring = &ns->tx_ring[i];
+		u32 done = min_t(u32, pkts, ring->prod - ring->cons);
+
+		ring->cons += done;
+		if (nsim_tx_avail(ring) && netif_tx_queue_stopped(txq))
+			netif_tx_wake_queue(txq);
+	}
+	netif_tx_unlock_bh(dev);
+
+	return count;
+}
+
+static const struct file_operations nsim_tx_complete_fops = {
+	.open = simple_open,
+	.write = nsim_tx_complete_write,
+	.owner = THIS_MODULE,
+};
+
+static int nsim_tx_busy_get(void *data, u64 *val)
+{
+	*val = READ_ONCE(*(u32 *)data);
+	return 0;
+}
+
+static int nsim_tx_busy_set(void *data, u64 val)
+{
+	WRITE_ONCE(*(u32 *)data, (u32)val);
+	return 0;
+}
+
+DEFINE_DEBUGFS_ATTRIBUTE(nsim_tx_busy_fops, nsim_tx_busy_get,
+			 nsim_tx_busy_set, "%llu\n");
+
 static ssize_t
 nsim_qreset_write(struct file *file, const char __user *data,
 		  size_t count, loff_t *ppos)
@@ -1196,6 +1310,12 @@ struct netdevsim *nsim_create(struct nsim_dev *nsim_dev,
 	ns->qr_dfs = debugfs_create_file("queue_reset", 0200,
 					 nsim_dev_port->ddir, ns,
 					 &nsim_qreset_fops);
+	ns->tx_busy_dfs = debugfs_create_file("tx_busy", 0600,
+					      nsim_dev_port->ddir, &ns->tx_busy,
+					      &nsim_tx_busy_fops);
+	ns->tx_complete_dfs = debugfs_create_file("tx_complete", 0200,
+						  nsim_dev_port->ddir, ns,
+						  &nsim_tx_complete_fops);
 	ns->vlan_dfs = debugfs_create_file("vlan", 0400, nsim_dev_port->ddir,
 					   ns, &nsim_vlan_fops);
 	return ns;
@@ -1215,6 +1335,10 @@ void nsim_destroy(struct netdevsim *ns)
 	debugfs_remove(ns->vlan_dfs);
 	debugfs_remove(ns->qr_dfs);
 	debugfs_remove(ns->pp_dfs);
+	debugfs_remove(ns->tx_complete_dfs);
+	debugfs_remove(ns->tx_busy_dfs);
+	kvfree(ns->tx_ring);
+	ns->tx_ring = NULL;
 	nsim_ethtool_fini(ns);
 
 	if (ns->nb.notifier_call)
diff --git a/drivers/net/netdevsim/netdevsim.h b/drivers/net/netdevsim/netdevsim.h
index e53da201eb30..147f538f5012 100644
--- a/drivers/net/netdevsim/netdevsim.h
+++ b/drivers/net/netdevsim/netdevsim.h
@@ -113,6 +113,15 @@ struct nsim_ethtool {
 	struct ethtool_fecparam fec;
 };
 
+/* A modelled transmit ring: one producer and one consumer index per queue,
+ * sized from the tx_pending value ethtool already stores.
+ */
+struct nsim_tx_ring {
+	u32 size;
+	u32 prod;
+	u32 cons;
+};
+
 struct nsim_rq {
 	struct napi_struct napi;
 	struct sk_buff_head skb_queue;
@@ -166,11 +175,15 @@ struct netdevsim {
 		struct debugfs_u32_array dfs_ports[2];
 	} udp_ports;
 
-	struct page *page;
-	struct dentry *pp_dfs;
-	struct dentry *qr_dfs;
-	struct dentry *vlan_dfs;
+	struct dentry *tx_complete_dfs;
+	struct nsim_tx_ring *tx_ring;
 	struct dentry *ethtool_ddir;
+	struct dentry *tx_busy_dfs;
+	struct dentry *vlan_dfs;
+	struct dentry *qr_dfs;
+	struct dentry *pp_dfs;
+	struct page *page;
+	u32 tx_busy;
 
 	struct nsim_ethtool ethtool;
 	struct netdevsim __rcu *peer;
-- 
2.43.0

