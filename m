Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963403;
	b=OzYEX1ooygzm55BGVoSuXzZjR+BsWPDQQZcFZJtB/EJamUBLn7aXeU2etPd846SXUHzg
	 nzS3lL4aGyHk+yDix4+pAs/Wvr3Fd2wisDnMS663WEOvJYy66ucEOa0ThjAOBbovIA5uv
	 e1vty5Xr6nwQKH8VF35yJS97lY9dLGT0EPhFDk0dzcN4oGT2ApDopX6LKVxIaArDrokDn
	 /l7GJmuXDdMvnI94EmkF+GhoV2l/E0H2ASyAh3INN37oClCbvxY7eIFydK4i94NJcjJy2
	 km/l+mzCMyBILuHalS1dz8Xc1XQgTfq8mDj12sjIDCuJfr1ZJldRxHG9M/YOcQUWtUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hsAis5JhA/M07rzbmmlLycPRSpi99nLCcydGTKvZm3M=;
	b=a1i6+ScKKCBVvmCGO6vinOC/YYgjdJ0T+2scgR7w2wXf0zrxdPEevyIW5hmpfgq74Cn4
	 i+iLo8WUgpBXkRr2cctVRkhKjXUIzsk0Js14LPTXNmC4aHqoj7IfZeQhuIVA/TXL+M6QV
	 ec2hLAkBon3G5eeHHTk9RLNgjgEGau++2q5u2ux4qD/+F5dJG31O5+kh1agXATUlnI41q
	 sNC446D+4iwJdIi755la4jMSTkKP/xj/9wLNcWW1jRAqcPV7AoBaiP34vLYuv0PYE6/NR
	 flwI+yRFrj3ZuTVsaJKKKqe/XNurzAK55aXxwA3LK6V40TXZ3P+2RWlgPjE3woSDHPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=duQCDDK5;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EFA606A330
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 14:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53EFA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=duQCDDK5
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d21051042so594784766b.0
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 06:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963402; x=1796568202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsAis5JhA/M07rzbmmlLycPRSpi99nLCcydGTKvZm3M=;
        b=duQCDDK5mCGiQ10NdU+JNQLv4VYd2MhXQOppNkqLG5FRv44m47Ljf8IQ1UzZYLHg27
         HuoL/LMNsWByY70tPeUQtlp89N0DIg9JSRPz0IcQv6tTBj5Gs7BhToveUzVq5nBsMLo3
         gP4TOUN//6T06K4a8RaAqghEccEGNRMcd30A5V8DCUYGtlvcoxtkkAO9UUBOiAaerEgn
         08RrHGvrjPqRHuVL8ndxlbCKu+HGiekDmm5rK+G/tuF5bCR4XLqzebiK8y4N1oRztsJS
         6Vbexn/lySnGBBRIaXbHe8F2gwpVAybA2iIuQOp2GFBDc3SB9EkmYuOVoFT9xVIlLHAB
         11mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963402; x=1796568202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hsAis5JhA/M07rzbmmlLycPRSpi99nLCcydGTKvZm3M=;
        b=b3FzK11dPjL6J90PKFK0wvWCwkWATq4zqw/t4G5Min+CzcG/DR+zLsnI2CQIDRU8H/
         F6kJCv+3iTgshf9ooSpDIw6Z2uv6w1fKsqZv3GzZCZCtpYHPGAyn0XQ0pFzau49Poszg
         0LJKprKiT8MCs/PS0eBzUZYVzoADWN6yDzUhailyiuIPq+KXp8xGcwZT8NeWxEwDldlI
         24WNg/02bN1yDI6G1wbffS/36/TMWKiDZF4K1UukWfoRVGY6O1vUlnGq1xRyuHpxwuSs
         PWC+XGOZzcF7GcEWh09KSwogCHFuMXOh1+S/COkn83rPondMPOs+IBKtrd0mLXceY+vp
         fhTQ==
X-Forwarded-Encrypted: i=1; AL+hErFOlj4UEShAEcncf7N1K2djloC1IbVl4msc/PNPzf41g4DKk/XQuDkdUnGfBba8zJga9qhJqag3fk3TqOvtKLg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zn89tzVcrDEpJxEqg0riXvufRanAfYuz/Hv4GmzEKCaPHxbV9
	N6qSFmR7Pra9mHo/Lvh4oMJuQIVBFFY6IH1b8RwmlOMbVZBbNbLKSyBp1THfVEOGeg==
X-Gm-Gg: AZFdTZewylWoxn1g5boqpfdPkiw8IS6QiwqAI++oxp3CVmP+BgER3q+t6kvHyLmCPkO
	8dbhgiuzPmGCZ2wsk8G75mmrE0pitHBxvDT+t5tQWT8zq3Xo8Kjmay2q6CWnBV9u+EAXZihYiDd
	XcpbgTadNLWmEkxkNIGKr0jKmXuLRoOlHWPWe4iVog2ZwiT8Ey6FBcPYCdBl05pves2B2SAVXu6
	9Wt3wmnxqaq95V1jcfAcmE8jE+sXLL6K5cWkG+Lq2USrcegjrcLh/P7+HOp4zRIma9DdpTQCiVY
	tp/jj3vArULwHooowoEfieUEgXhqDddw3kxOlRLYtUKpUUqk8u+uEKW1N58UjHcmtGGlaE8q7Qv
	W8mnW6XlMKNSatAnzu6tlhbzEooSUvKK1A0HqVQ0cGh5qzleGgptL5MY1fHkdvMfDv17LWrYSEY
	WIqQDu/QmiVHu5vu5jiwUSDGoD8+8lwOYctQvipi7VNZcn/dktf2pLkArCQ4B/OY3kP0LXNw/OD
	UrNlV1HClGInsE2d7v8ZGapy0807JhkN7Dy35KLFbXKSmEPL4lXw6hbW3ah0Curv34bV10WJHoW
	KMMzjyYf7P6DdAF1iCGTw8L9n7+eGZ7NbUDqJfv1aHdtzGXriuEQ2kHEJtKAI5j9uOpZC9cPbaJ
	Zsz3ZzW0Ov6yHNkowqRB7qOGYAXNxvPGzrZdnPPVw7kZ8W3gGZfl6UVQaePNK4P/IhZHvWNAJBB
	s/q6kO38U/FeZWOC3kniNmcUusowt6eXoITJpb0h1ydtGJi2dClyXiYbxMI9W/x7oO9R1h86KoN
	o60yTAHnz7pdHYkFj4TM80YGMrgjZIz43xmCbyd1uXKhSRYc8poznuOgIMuISeAc+KVmn3d/QzV
	VUTz8F99dOq4
X-Received: by 2002:a17:907:2da6:b0:c51:3c8f:55e8 with SMTP id a640c23a62f3a-c5188abe2d8mr1663413066b.46.1795963401661;
        Sun, 29 Nov 2026 06:43:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1057883266b.35.2026.11.29.06.43.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:21 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	Guillaume Nault <gnault@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next 1/3] ppp: transmit data frames without the unit and channel locks
Date: Sun, 29 Nov 2026 15:43:17 +0100
Message-ID: <20261129144319.1489366-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129144319.1489366-1-julius@bairaktaris.de>
References: <20261129144319.1489366-1-julius@bairaktaris.de>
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

ppp_xmit_process() takes ppp->wlock and ppp_push() takes the channel's
downl for every frame, so CPUs that transmit on one PPP unit at the same
time run the channel's xmit and the lower device's transmit path one
frame at a time. The device is already LLTX and, on a direct_xmit
channel, IFF_NO_QUEUE, so these two locks are the only serialisation
left.

Send a data frame straight to the channel when none of the work done
under those locks applies: no multilink, no transmit compressor, no VJ
compression of the frame, no demand loopback, no filter and no backlog
on ppp->file.xq. A channel opts in with the new lockless_xmit flag,
which promises that its start_xmit can run concurrently and accepts
every frame. The channel is looked up under RCU, and
ppp_disconnect_channel() already waits for a grace period after it
removes the channel from ppp->channels. ppp_set_compress() now also
waits for one after it installs the first transmit compressor, so no
frame bypasses compression once CCP has started it. Control protocol
frames (protocol 0x8000 and above) keep the locked path, and last_xmit
is only written when jiffies has changed.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/ppp/ppp_generic.c | 85 ++++++++++++++++++++++++++++++++---
 include/linux/ppp_channel.h   |  1 +
 2 files changed, 79 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
index bd5a7630f297..89a756ae3f4a 100644
--- a/drivers/net/ppp/ppp_generic.c
+++ b/drivers/net/ppp/ppp_generic.c
@@ -823,7 +823,7 @@ static long ppp_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 		if (!(ppp->flags & SC_MULTILINK) && (val & SC_MULTILINK))
 			ppp->nextseq = 0;
 #endif
-		ppp->flags = val & SC_FLAG_BITS;
+		WRITE_ONCE(ppp->flags, val & SC_FLAG_BITS);
 		ppp_unlock(ppp);
 		if (cflags & SC_CCP_OPEN)
 			ppp_ccp_closed(ppp);
@@ -943,7 +943,7 @@ static long ppp_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 		ppp_lock(ppp);
 		if (*which)
 			bpf_prog_destroy(*which);
-		*which = filter;
+		WRITE_ONCE(*which, filter);
 		ppp_unlock(ppp);
 		err = 0;
 		break;
@@ -1009,7 +1009,7 @@ static long ppp_compat_ioctl(struct file *file, unsigned int cmd, unsigned long
 			ppp_lock(ppp);
 			if (*which)
 				bpf_prog_destroy(*which);
-			*which = filter;
+			WRITE_ONCE(*which, filter);
 			ppp_unlock(ppp);
 			err = 0;
 			break;
@@ -1564,7 +1564,7 @@ static void ppp_dev_uninit(struct net_device *dev)
 	struct ppp_net *pn = ppp_pernet(ppp->ppp_net);
 
 	ppp_lock(ppp);
-	ppp->closing = 1;
+	WRITE_ONCE(ppp->closing, 1);
 	ppp_unlock(ppp);
 
 	mutex_lock(&pn->all_ppp_mutex);
@@ -1660,8 +1660,73 @@ static void ppp_xmit_flush(struct ppp *ppp)
 	netif_wake_queue(netdev_from_priv(ppp));
 }
 
+/*
+ * Send a data frame straight to the channel, without ppp->wlock and
+ * pch->downl, when none of the work done under those locks applies:
+ * no multilink, transmit compressor, VJ compression of this frame,
+ * demand loopback, filters or transmit backlog, and a channel whose
+ * start_xmit may run concurrently.
+ *
+ * A frame that saw the old flags of a concurrent PPPIOCSFLAGS is sent
+ * as if it had been sent just before the update; none of these frames
+ * touches VJ or multilink state.  Compression cannot start before
+ * ppp_set_compress() has installed a compressor and waited for a grace
+ * period, so no frame bypasses a running compressor.  The
+ * channel stays registered until ppp_disconnect_channel() has removed
+ * it from ppp->channels and waited for a grace period.
+ *
+ * Returns true if the frame was consumed.
+ */
+static bool ppp_xmit_lockless(struct ppp *ppp, struct sk_buff *skb)
+{
+	struct net_device *dev = netdev_from_priv(ppp);
+	unsigned int flags = READ_ONCE(ppp->flags);
+	unsigned long now = jiffies;
+	int proto = PPP_PROTO(skb);
+	struct ppp_channel *chan;
+	struct channel *pch;
+	bool ret = false;
+
+	if (proto >= 0x8000 ||
+	    (flags & (SC_MULTILINK | SC_LOOP_TRAFFIC)) ||
+	    (proto == PPP_IP && (flags & SC_COMP_TCP)) ||
+	    READ_ONCE(ppp->xc_state) || READ_ONCE(ppp->closing) ||
+	    !skb_queue_empty_lockless(&ppp->file.xq))
+		return false;
+#ifdef CONFIG_PPP_FILTER
+	if (READ_ONCE(ppp->pass_filter) || READ_ONCE(ppp->active_filter))
+		return false;
+#endif /* CONFIG_PPP_FILTER */
+
+	rcu_read_lock();
+	pch = list_first_or_null_rcu(&ppp->channels, struct channel, clist);
+	if (!pch)
+		goto out;
+	chan = pch->chan;
+	if (!chan->lockless_xmit)
+		goto out;
+
+	skb->dev = dev;
+	/* Do not dirty a cache line shared by all CPUs for every frame. */
+	if (READ_ONCE(ppp->last_xmit) != now)
+		WRITE_ONCE(ppp->last_xmit, now);
+	dev_sw_netstats_tx_add(dev, 1, skb->len - PPP_PROTO_LEN);
+
+	if (unlikely(!chan->direct_xmit && skb_linearize(skb)))
+		kfree_skb(skb);
+	else if (WARN_ON_ONCE(!chan->ops->start_xmit(chan, skb)))
+		kfree_skb(skb);
+	ret = true;
+out:
+	rcu_read_unlock();
+	return ret;
+}
+
 static void __ppp_xmit_process(struct ppp *ppp, struct sk_buff *skb)
 {
+	if (ppp_xmit_lockless(ppp, skb))
+		return;
+
 	ppp_xmit_lock(ppp);
 	if (unlikely(ppp->closing)) {
 		kfree_skb(skb);
@@ -3153,11 +3218,17 @@ ppp_set_compress(struct ppp *ppp, struct ppp_option_data *data)
 			ocomp = ppp->xcomp;
 			ostate = ppp->xc_state;
 			ppp->xcomp = cp;
-			ppp->xc_state = state;
+			WRITE_ONCE(ppp->xc_state, state);
 			ppp_xmit_unlock(ppp);
 			if (ostate) {
 				ocomp->comp_free(ostate);
 				module_put(ocomp->owner);
+			} else {
+				/* Compression can start with the next CCP
+				 * frame from pppd; let lockless senders that
+				 * saw no compressor finish first.
+				 */
+				synchronize_net();
 			}
 			err = 0;
 		} else
@@ -3285,11 +3356,11 @@ ppp_ccp_closed(struct ppp *ppp)
 	struct compressor *xcomp, *rcomp;
 
 	ppp_lock(ppp);
-	ppp->flags &= ~(SC_CCP_OPEN | SC_CCP_UP);
+	WRITE_ONCE(ppp->flags, ppp->flags & ~(SC_CCP_OPEN | SC_CCP_UP));
 	ppp->xstate = 0;
 	xcomp = ppp->xcomp;
 	xstate = ppp->xc_state;
-	ppp->xc_state = NULL;
+	WRITE_ONCE(ppp->xc_state, NULL);
 	ppp->rstate = 0;
 	rcomp = ppp->rcomp;
 	rstate = ppp->rc_state;
diff --git a/include/linux/ppp_channel.h b/include/linux/ppp_channel.h
index 15bc3aa4f171..a0de060623a1 100644
--- a/include/linux/ppp_channel.h
+++ b/include/linux/ppp_channel.h
@@ -44,6 +44,7 @@ struct ppp_channel {
 	int		speed;		/* transfer rate (bytes/second) */
 	bool		direct_xmit;	/* no qdisc, xmit directly */
 	bool		xmit_offload;	/* accepts GSO and CHECKSUM_PARTIAL skbs */
+	bool		lockless_xmit;	/* concurrent start_xmit, never 0 */
 };
 
 #ifdef __KERNEL__
-- 
2.53.0

