Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425833;
	b=iGSTfoRiYwlmmDDSdss3ScaonRQyy7WK6F+d322pp3DzcUF20/8xMqKET7iZbUqOJkgD
	 QrfCgzrzN70SsGMgJn6eJZeBt/6hGrfR/DiSxkHoB7USZPYnxlMWLt37gjtxHaIwoZ5Eu
	 m2prVFxEiWExQ92GuheEe4go1/o4KwAKh0BlHMPQtU2ChJxCmsxX0Fp8Syu5WLpMZjdqN
	 FWDIsxRmQ4s6wamS2kVa1vZGpgQAgUOskeWsTQZ0TUZsR3G24XkJJilVwc9r0wEFHXpmu
	 YPvAXjXIijKlCI4AQkmtKB5Uy+i4wQjx5Tn85/ozt2TIwX1EiZEQo7Hc4KIbcWpXy3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RzmZPPyu4z3dsCWdUOO45/WFPtIqiUIzd5Ng0IyoQPc=;
	b=eouxMGQknpt2ICF3U4irEB9dPlDnsypmKY/Ot0Bp7Bm5fuTMe+WmBDaTkJ0PZgkdaK/E
	 zqRkx/MLJS87nGX1dtlRV1KB4AwydqQbIxpA72xTuXYCD+9D7JqufbUhE079CeBbntAqo
	 ulbPDKh2rtTJtzkFWz8SZ0HRDDEyPzg+a+GrMwFp75gO8xXmiGOOKmZubYdQHUWi4yTn7
	 QzmfjkPGByvvdwaRhuQvhr8kdzzzsdEloNjejiGc8+4w1ZCmDp6rkW4sAWUB73vyvLZUr
	 4XPsli6D87ZAO/KldhDsNa9mTCzjLnOP4l1rYtfMq3joUcQVuuF7NohsnSqm2wNKyZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LZPnjWOj;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19B5606A333
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 23:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F19B5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LZPnjWOj
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso2046947eec.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 15:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796425832; x=1797030632; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RzmZPPyu4z3dsCWdUOO45/WFPtIqiUIzd5Ng0IyoQPc=;
        b=LZPnjWOjT5DjGr2GgvFPa7Ul/MLT2VZ8IQFuTN1b5WD2oF0+SsWN42WoCCuYHhlN9b
         vy++Xnfanejvrj9Ip5qAt9VEY+Nb3jogQBfTbP5aJhEvCYB1Ug5n9Tqp+811K4gowVuU
         quVItUvs6l6R6KgilJDQ/RCjx+oECVyQpLFV+pUqP4J5NoBYGk8bi+f4RNjvyAvQTMc1
         EJ87tTxOo6LSdMSzhCFviR5v3+34+Cg7IkWa4D9WtWVNkM6cUmg6pYAKCvpr9YXVA5lR
         ImZDp+evt0+nzNsSfnhBO2hijjD5yU1kY379wtCnRwFeOjxo4Rn3aFm5RW1ryF0y9ofN
         ulbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425832; x=1797030632;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RzmZPPyu4z3dsCWdUOO45/WFPtIqiUIzd5Ng0IyoQPc=;
        b=o7zTcuL2lcJCmt4oMytjG7XXVYBLdvghDTPsyrQDnbnYcqyQjGoeoKD3DMuYOwGsmn
         WLiH5U1IxOSgfP5JMhLTF+ekqabvSuzPDkTWH3NM4vb6wgmymSTQIeGAtl9zmQi7t/nn
         kpsYfk52pTc2vn3jbhQpK8ezWzgirjC2KQVzczlnwQzeOVjR2FLZkZx+1jd7UFe7uzNZ
         uUeOMbOaOvAp8goiaf7p2duGFHTfozSZwoBlNN/e65wA4euKUEMkI+OE1scIU2FG0mnH
         pix5WCBAu171X1Z4TBxJkpWcvSQFzX1bdwFRcwC6FYj9i3RqFGOAPWUhOVv0/GU3wIAc
         n2yA==
X-Forwarded-Encrypted: i=1; AL+hErHS78CYjdTLv7vBBroQ9jqqAX03/cPSlyJ8x/KWlUROnZvBQpJbiz8dYuTcmhG0yyT5ucIjRa9e1Uwmtxtp1nw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj8CUTAnBJfJUFdhknmGb7n0XOqiM/E5Tq/vnbekgscL1tl45T
	J0gUjKgmOzddLDRn0E5cBbsop1kOa4YpzPuvO9IvsLV5xZKPBGOW6MYR46XAwGRWkckn/6QbFhO
	mUGQiFtHgjAd0ybE9qLPr34Ryrw==
X-Received: from dybnj9.prod.google.com ([2002:a05:7300:d089:b0:386:33c7:a7de])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:1402:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-387521c9ec2mr3336975eec.26.1796425831904;
 Fri, 04 Dec 2026 15:10:31 -0800 (PST)
Date: Fri,  4 Dec 2026 23:10:25 +0000
In-Reply-To: <20261204231030.3815575-1-almasrymina@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204231030.3815575-1-almasrymina@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204231030.3815575-2-almasrymina@google.com>
Subject: [PATCH net-next v5 1/6] net: guard leased queue ops against physical
 netdev unregister
From: Mina Almasry <almasrymina@google.com>
To: netdev@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, David Wei <dw@davidwei.uk>, 
	Pavel Begunkov <asml.silence@gmail.com>, Jens Axboe <axboe@kernel.dk>, 
	Weiming Shi <bestswngs@gmail.com>, io-uring@vger.kernel.org, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"

When a virtual device (e.g. netkit) leases an RX queue from a physical
device, netdev_rx_queue_lease() holds a reference on the physical device
until netkit's ndo_uninit() runs. During unregister_netdevice_many_notify()
on the physical device, operations traversing the lease from the virtual
device can race with teardown after Loop 1 marks the physical device
NETREG_UNREGISTERING:

  CPU0 (unregister phys_dev)          CPU1 (leasee path)
  --------------------------          ------------------
  dev_close(phys_dev)
  reg_state = NETREG_UNREGISTERING
                                      netdev_lock(virt_dev)
                                      netdev_lock(phys_dev)
                                        -> binds/opens/queries dying dev
                                        -> or reconfigs closed phys_dev
  dev_memory_provider_uninstall(phys)
  NETDEV_UNREGISTER(phys)
  cascaded netkit_uninit() -> unlease

In addition, in a same-batch unregister_netdevice_many([netkit, phys_dev]),
Loop 1 sets NETREG_UNREGISTERING on both devices and netkit's ndo_uninit()
-> netif_rxq_cleanup_unlease() can call __netif_mp_close_rxq(phys_dev)
before phys_dev's dev_memory_provider_uninstall() runs, attempting queue
reconfiguration on an unregistering device.

Add netdev_lock_if_alive() to atomically lock a net_device only if it has
not entered unregistration, and use it in netif_mp_open_rxq(),
netdev_queue_get_dma_dev(), and netdev_nl_bind_tx_doit() (also re-checking
netif_device_present() under the physical device's lock).

In __netif_mp_close_rxq(), when !netif_is_alive(dev) and mp_params is
still installed, validate and clear rxq->mp_params directly without
invoking netdev_rx_queue_reconfig(), since the device has already been
closed.

These races were identified by code inspection while adding leased-queue
unregister support for devmem; they have not been observed in production
or tested on real hardware. Verified with netdevsim and netkit selftests
in nl_netdev.py and nk_qlease.py.

Signed-off-by: Mina Almasry <almasrymina@google.com>
---
v4 -> v5:
- Replace netif_lease_valid() with netdev_lock_if_alive() and guard
  netdev_queue_get_dma_dev(), netif_mp_open_rxq(), and
  netdev_nl_bind_tx_doit() (Paolo).

---
 include/net/netdev_lock.h  |  9 +++++++++
 net/core/netdev-genl.c     | 14 ++++++++++++--
 net/core/netdev_queues.c   |  3 ++-
 net/core/netdev_rx_queue.c | 19 ++++++++++++++-----
 4 files changed, 37 insertions(+), 8 deletions(-)

diff --git a/include/net/netdev_lock.h b/include/net/netdev_lock.h
index edd8cc2e2b36e..71e6f26b0d971 100644
--- a/include/net/netdev_lock.h
+++ b/include/net/netdev_lock.h
@@ -12,6 +12,15 @@ static inline bool netdev_trylock(struct net_device *dev)
 	return mutex_trylock(&dev->lock);
 }
 
+static inline bool __must_check netdev_lock_if_alive(struct net_device *dev)
+{
+	netdev_lock(dev);
+	if (netif_is_alive(dev))
+		return true;
+	netdev_unlock(dev);
+	return false;
+}
+
 static inline void netdev_assert_locked(const struct net_device *dev)
 {
 	lockdep_assert_held(&dev->lock);
diff --git a/net/core/netdev-genl.c b/net/core/netdev-genl.c
index d2ccb1090496d..87dac9c5e84c3 100644
--- a/net/core/netdev-genl.c
+++ b/net/core/netdev-genl.c
@@ -1253,8 +1253,18 @@ int netdev_nl_bind_tx_doit(struct sk_buff *skb, struct genl_info *info)
 		goto err_unlock_netdev;
 	}
 
-	if (bind_dev != netdev)
-		netdev_lock(bind_dev);
+	if (bind_dev != netdev) {
+		if (!netdev_lock_if_alive(bind_dev)) {
+			err = -ENODEV;
+			NL_SET_ERR_MSG(info->extack,
+				       "Device is being unregistered");
+			goto err_unlock_netdev;
+		}
+		if (!netif_device_present(bind_dev)) {
+			err = -ENODEV;
+			goto err_unlock_bind_dev;
+		}
+	}
 
 	dma_dev = netdev_queue_get_dma_dev(bind_dev, 0, NETDEV_QUEUE_TYPE_TX);
 
diff --git a/net/core/netdev_queues.c b/net/core/netdev_queues.c
index 27cb6397bdd4e..c796957c07f4b 100644
--- a/net/core/netdev_queues.c
+++ b/net/core/netdev_queues.c
@@ -50,7 +50,8 @@ struct device *netdev_queue_get_dma_dev(struct net_device *dev,
 
 	hw_rxq = __netif_get_rx_queue(dev, idx)->lease;
 
-	netdev_lock(hw_rxq->dev);
+	if (!netdev_lock_if_alive(hw_rxq->dev))
+		return NULL;
 	idx = get_netdev_rx_queue_index(hw_rxq);
 	dma_dev = __netdev_queue_get_dma_dev(hw_rxq->dev, idx);
 	netdev_unlock(hw_rxq->dev);
diff --git a/net/core/netdev_rx_queue.c b/net/core/netdev_rx_queue.c
index a7261fedd5e76..e3ae99210caeb 100644
--- a/net/core/netdev_rx_queue.c
+++ b/net/core/netdev_rx_queue.c
@@ -269,7 +269,10 @@ int netif_mp_open_rxq(struct net_device *dev, unsigned int rxq_idx,
 		return -EOPNOTSUPP;
 	}
 
-	netdev_lock(dev);
+	if (!netdev_lock_if_alive(dev)) {
+		NL_SET_ERR_MSG(extack, "Device is being unregistered");
+		return -ENODEV;
+	}
 	ret = __netif_mp_open_rxq(dev, rxq_idx, p, extack);
 	netdev_unlock(dev);
 	return ret;
@@ -284,17 +287,23 @@ static int __netif_mp_close_rxq(struct net_device *dev, unsigned int rxq_idx,
 
 	rxq = __netif_get_rx_queue(dev, rxq_idx);
 
-	/* Callers holding a netdev ref may get here after we already
-	 * went thru shutdown via dev_memory_provider_uninstall().
+	/* Callers holding a netdev ref may get here after the device entered
+	 * unregistration, either before or after
+	 * dev_memory_provider_uninstall() ran. The device is already closed,
+	 * so clear mp_params without reconfiguring the queue.
 	 */
-	if (dev->reg_state > NETREG_REGISTERED &&
-	    !rxq->mp_params.mp_ops)
+	if (!netif_is_alive(dev) && !rxq->mp_params.mp_ops)
 		return 0;
 
 	if (WARN_ON_ONCE(rxq->mp_params.mp_ops != old_p->mp_ops ||
 			 rxq->mp_params.mp_priv != old_p->mp_priv))
 		return -EINVAL;
 
+	if (!netif_is_alive(dev)) {
+		memset(&rxq->mp_params, 0, sizeof(rxq->mp_params));
+		return 0;
+	}
+
 	netdev_queue_config(dev, rxq_idx, &qcfg[0]);
 	memset(&rxq->mp_params, 0, sizeof(rxq->mp_params));
 	netdev_queue_config(dev, rxq_idx, &qcfg[1]);
-- 
2.56.1.915.g69d5ec7298-goog

