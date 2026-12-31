Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754835;
	b=V/xE/IKPjetLi8l7KsxeTJClZOLoclz4O3D6BeR1L/a1Lo0EuSoCtZMgKJ9NbM7vR9FN
	 UFqA/Bl8C8/jI6u0+hY/ZhNUlFhZu+gS9ozb2B8LCRherdgI+j1jGmPn7bujiTH7LX/1S
	 +/jgUirP34JXlneysZ1V3IeAsmz6vaJjN4ZCSVPh3JU6qSfrqndnCulahZqwpB6xsTpJ+
	 UxIu1PgIdXsm5ZRC1gg8emaKnT+2wRP6qIdDhgOsOJFStoIYnh0FZQvZjbBtNCfcLbL7w
	 NbW30ePaOZUj9VLQwXMjhFFimrwfEOixDZSQROcTfQ1Gc73vuYsnwCpeYvWP7/teovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nTg+AnbkVP7KlZD7JJU09feHgBmaubPYWgtmoRuWBlU=;
	b=T3XN3Ymt+V8OgqhEiz2HdhnbtHRo/es43pOME2t4DOqIBReGZQuX80S04q+ly1+g+qZb
	 KPI5By8I77KNkwL6bGfsds7gtvtNobqaA0cv5zhAK0kLM+KzYxKnHn7ag5thW5bA0fGeC
	 a0oYgiHSK71HqWA1RZ8u7ATk2TdUio7c1r78kkybVdEmPkyB11NZAQibwuE8Az0zLv+mf
	 RUSH8awICu09lEZ8Mtuji30gPo5ppr2b9D5yDR2sr67ZOtlyVV6jN+NIhYKk2rap03LBr
	 1rsJSnmd3+Yxl8Xl1vOL0bGUP/Oa8GDgS2F4N1itSk5vxSOmxyMPbtulJSiRS1NhHKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b="OIv5y1/Y";
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13919606A686
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 22:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13919606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=OIv5y1/Y
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f79ad9e321so55256955ad.1
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 14:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798754834; x=1799359634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTg+AnbkVP7KlZD7JJU09feHgBmaubPYWgtmoRuWBlU=;
        b=OIv5y1/YefBiT8s0iBU9opIEF28uV0vfNSz6FuP9LnlDexXbH6JJcGZF7Zq6sRp4Kl
         kzP1qNqQhptFUZlA2XQRzNLtznaIUhzwhYfSduYRpuMhp/9vhzdlwObbJqSFX+i4/lmV
         QbyP/7Kdo8QALZbU5sGspVQ7tFd4p/6uiuA97l/UvAp249Lbbf/ZIzmKKqrKpQgJJkpZ
         ouVAVZWAV1yth1LD1XB6zUSB6Aigcwf4kKwbLzcfdl/ctWl7eLuB9IgA2UGKTursW3Gw
         KhSsjbvKeRAHhlHwFonnupkbUwnjV44DvkOADTHn0+75G49Ynt623npV8/32esg74GHd
         vfMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754834; x=1799359634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTg+AnbkVP7KlZD7JJU09feHgBmaubPYWgtmoRuWBlU=;
        b=0qoJE3l+MObg7i4gtIbk68VwQn6Mk+oD758Fu5IEenQY4ql58XVTRFQqVT3vMohaYK
         0nx7EpJPLZCmR9YGRm6Z9NIVsm6fW++tIgK2lQh8Y3rXKJry0Dc1pugNsc7mzr1zvYZK
         lHkKA5JmF39x1QELJtvKmdofKApDyPhoITPm8yK0RnSsvjHhJDrrnfua4XDKTU1si+YV
         i3r/qAwz54qOW2v8w/Fqx5PZgVNZyqGYL7aBq2nHAc3xmriPm/CEv16cLrcfZbiff7+a
         wX5/BrAN/bLiLW8XZj2nHh8oLLi197sYUd1Rmxs7h33vB5SY9/l5KWuQQk+U34na3wSO
         u4mw==
X-Forwarded-Encrypted: i=1; AL+hErFxOZfAMVw844jaLb7WbVGJKjqPfbC8R8EjH5Z3B1rq8RGnsKoG0p0V2zmNDgshOtrhtHOdIi9hmzb3RBk1UJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiXPgQkzWgvDoGSBp/g0sUIZOC86uR10rWl85dqh51VZQ0SGcN
	IsvUm89QM0GHrq9F7l99F3v9MFQcSzaZjvgBK4aiZP87KDL+Mf4rUS+gWXCemEKVXt5sv+HUoDC
	2thUQWrRSjkU2zZLM+R9MvzPfu+Usgj7Q23ls
X-Gm-Gg: AZFdTZdyWgvMWmpeNI7Ks/pmdW1dPUviuALv9PEEkSCFo4Onv74rfcg3heXdtHi9B6B
	tbYWbR/ItXOPo48CwDUvPwx+yTmy3Z4l1cjUUnZAhtlQFRGbU8JSo2bFMHEphy6FyQVqHMU1JqT
	aNvVrSpiSnFKX18HomCtSzpRqi0eNzQXkeKklupzcTMebn6IZFQWZ9sMWPFM7OnYFn3stCO+q2s
	upmr06HsLuqODjKUlSpGXtFthWPh0MULbkbSH5AuhJgBQ3l1MzjFyDwVACNFIJzUwHPfmC4POmi
	++GsrRUB0WUIrmsL2XURstenuohiNFI7flx8G67wYg2Pypf+Y+qKBY0ZD1y6oPaOkWm5GE/e/gI
	A4n2K3iDL4lQKwxZsPQQ7eBm29GR/U9g49jGiHBO9TwWhmw==
X-Received: by 2002:a17:90b:4f89:b0:3bd:1aa7:3122 with SMTP id 98e67ed59e1d1-3bd1aa7341cmr1873421a91.21.1798754834347;
        Thu, 31 Dec 2026 14:07:14 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc472005a8sm7079778a91.2.2026.12.31.14.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:07:14 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 9871140115;
	Thu, 31 Dec 2026 15:07:13 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 951C7DC08EA; Thu, 31 Dec 2026 15:07:13 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	stable@vger.kernel.org,
	Jay Vosburgh <jv@jvosburgh.net>,
	Potnuri Bharat Teja <bharat@chelsio.com>,
	Ilya Lesokhin <ilyal@mellanox.com>,
	Boris Pismenny <borisp@mellanox.com>,
	Aviad Yehezkel <aviadye@mellanox.com>
Subject: [PATCH net v6 03/10] tls: device: don't let the NIC encrypt fallback output again
Date: Thu, 31 Dec 2026 15:03:40 -0700
Message-ID: <20261231220634.2990932-4-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231220634.2990932-1-rjethwani@purestorage.com>
References: <20261231220634.2990932-1-rjethwani@purestorage.com>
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

Fallback ciphertext still belongs to the offloaded socket. Checking
the socket alone can make the NIC encrypt it again and expose plaintext.
Require skb_is_decrypted() in tls_is_skb_tx_device_offloaded().

Move the socket check into tls_skb_tx_device_bound() and use it for
bond member selection and cxgb4 TX queue selection. Checking the skb
mark there could steer pure ACKs and data from the same connection to
different bond members or TX queues.

Drivers no longer count pre-offload data in tx_tls_skip_no_sync_data.

Backport "tcp: stop plaintext writers once TLS device offload owns TX"
and "tls: device: keep tls_sw_fallback() from encrypting its own output"
first so only offload plaintext carries the mark.

Sashiko flagged the upper-device case during review. On mlx5 (TLS 1.2
AES-GCM-128), rerouting through an upper device corrupted the echo
before the fixes and passed with the series. Other drivers were checked
by inspection only.

Fixes: e8f69799810c ("net/tls: Add generic NIC offload infrastructure")
Cc: <stable@vger.kernel.org> # 6.1.x: 7a4b2f431908: net: don't fragment decrypted skbs
Cc: <stable@vger.kernel.org> # 6.1.x
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 Documentation/networking/tls-offload.rst      | 20 ++++++++++++++-----
 drivers/net/bonding/bond_main.c               |  4 ++--
 .../net/ethernet/chelsio/cxgb4/cxgb4_main.c   |  2 +-
 include/net/tls.h                             |  7 ++++++-
 net/tls/tls_device.c                          |  4 ++--
 5 files changed, 26 insertions(+), 11 deletions(-)

diff --git a/Documentation/networking/tls-offload.rst b/Documentation/networking/tls-offload.rst
index cf0e599c06a1..e35165874218 100644
--- a/Documentation/networking/tls-offload.rst
+++ b/Documentation/networking/tls-offload.rst
@@ -38,10 +38,10 @@ intercepts them, inserts record framing, performs encryption (in ``TLS_SW``
 mode) and then hands the modified scatter list to the TCP layer. From this
 point on the TCP stack proceeds as normal.
 
-In ``TLS_HW`` mode the encryption is not performed in the TLS ULP.
-Instead packets reach a device driver, the driver will mark the packets
-for crypto offload based on the socket the packet is attached to,
-and send them to the device for encryption and transmission.
+In ``TLS_HW`` mode, the TLS ULP leaves encryption to the NIC. The driver
+uses ``tls_is_skb_tx_device_offloaded()`` to check that the socket is
+bound for TLS TX offload and that ``skb->decrypted`` is set. On TX, this
+bit means the packet still needs encryption.
 
 RX
 --
@@ -138,6 +138,14 @@ through the driver and which belong to the offloaded socket will be after
 the expected sequence number and will have kernel record information.
 In particular, already encrypted data may have been queued to the socket
 before installing the connection state in the kernel.
+Such segments do not have ``skb->decrypted`` set, and
+``tls_is_skb_tx_device_offloaded()`` returns false for them, as it does for
+the output of the software fallback. Drivers must not apply TLS offload to
+them.
+
+Use ``tls_skb_tx_device_bound()`` for TX queue or bond member selection.
+It checks the socket's TX offload binding regardless of whether the skb
+needs encryption, so pure ACKs and data use the same selection policy.
 
 RX
 --
@@ -518,7 +526,9 @@ by the driver:
  * ``tx_tls_skip_no_sync_data`` - number of TX packets which were part of
    a TLS stream and arrived out-of-order, but skipped the HW offload routine
    and went to the regular transmit flow as they were retransmissions of the
-   connection handshake.
+   connection handshake. Such packets do not have ``skb->decrypted`` set, so
+   ``tls_is_skb_tx_device_offloaded()`` keeps them from the offload routine
+   and this counter no longer increments.
  * ``tx_tls_drop_no_sync_data`` - number of TX packets which were part of
    a TLS stream dropped, because they arrived out of order and associated
    record could not be found.
diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 6692583044c9..9aec35ef33b8 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -5632,7 +5632,7 @@ static netdev_tx_t bond_tls_device_xmit(struct bonding *bond, struct sk_buff *sk
 {
 	struct net_device *tls_netdev = rcu_dereference(tls_get_ctx(skb->sk)->netdev);
 
-	/* tls_netdev might become NULL, even if tls_is_skb_tx_device_offloaded
+	/* tls_netdev might become NULL, even if tls_skb_tx_device_bound()
 	 * was true, if tls_device_down is running in parallel, but it's OK,
 	 * because bond_get_slave_by_dev has a NULL check.
 	 */
@@ -5651,7 +5651,7 @@ static netdev_tx_t __bond_start_xmit(struct sk_buff *skb, struct net_device *dev
 		return NETDEV_TX_OK;
 
 #if IS_ENABLED(CONFIG_TLS_DEVICE)
-	if (tls_is_skb_tx_device_offloaded(skb))
+	if (tls_skb_tx_device_bound(skb))
 		return bond_tls_device_xmit(bond, skb, dev);
 #endif
 
diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
index e21162a86f38..e4c8985e8453 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
@@ -1175,7 +1175,7 @@ static u16 cxgb_select_queue(struct net_device *dev, struct sk_buff *skb,
 		txq = netdev_pick_tx(dev, skb, sb_dev);
 		if (xfrm_offload(skb) || is_ptp_enabled(skb, dev) ||
 		    skb->encapsulation ||
-		    tls_is_skb_tx_device_offloaded(skb) ||
+		    tls_skb_tx_device_bound(skb) ||
 		    (proto != IPPROTO_TCP && proto != IPPROTO_UDP))
 			txq = txq % pi->nqsets;
 
diff --git a/include/net/tls.h b/include/net/tls.h
index 1df534117b2d..4b4b8d10abe7 100644
--- a/include/net/tls.h
+++ b/include/net/tls.h
@@ -358,7 +358,7 @@ struct sk_buff *
 tls_validate_xmit_skb_sw(struct sock *sk, struct net_device *dev,
 			 struct sk_buff *skb);
 
-static inline bool tls_is_skb_tx_device_offloaded(const struct sk_buff *skb)
+static inline bool tls_skb_tx_device_bound(const struct sk_buff *skb)
 {
 #ifdef CONFIG_TLS_DEVICE
 	struct sock *sk = skb->sk;
@@ -371,6 +371,11 @@ static inline bool tls_is_skb_tx_device_offloaded(const struct sk_buff *skb)
 #endif
 }
 
+static inline bool tls_is_skb_tx_device_offloaded(const struct sk_buff *skb)
+{
+	return tls_skb_tx_device_bound(skb) && skb_is_decrypted(skb);
+}
+
 static inline struct tls_context *tls_get_ctx(const struct sock *sk)
 {
 	const struct inet_connection_sock *icsk = inet_csk(sk);
diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index 8f0287c591a7..7a5d9e7337b6 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1197,8 +1197,8 @@ int tls_set_device_offload(struct sock *sk)
 	WRITE_ONCE(ctx->tx_conf, TLS_HW);
 	tls_device_attach(ctx, sk, netdev);
 	/* following this assignment tls_is_skb_tx_device_offloaded
-	 * will return true and the context might be accessed
-	 * by the netdev's xmit function.
+	 * will return true for skbs marked decrypted, and the context
+	 * might be accessed by the netdev's xmit function.
 	 */
 	smp_store_release(&sk->sk_validate_xmit_skb, tls_validate_xmit_skb);
 	up_read(&device_offload_lock);
-- 
2.50.1

