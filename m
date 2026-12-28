Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468099;
	b=YhXsa1LgyWmQAkuE5YVmSacbegqbf4IcPx7MrJHdyZjd7Em93B4zk6UL155KBMX1W904
	 4Fmwr4d0CElP5mKzExN6vbPDS88cdYH6JsH1460Dtrl87bGhW8CaCQt6pjDv1A/7MgJFx
	 wWdUw3FD0idaD3OhRxnZDVeo1bMYQfg0qvf1EPAC/AAgx1TNOvq+53RbhL0oLyWO2ZAOe
	 VFb/rm662sRwSQPewHjMPodIoYFX4uMsXDysAX02Cfr7DffgmzsAHPT1nWgJCsLvp0pUB
	 zhCAqu9RphJQknPU81aOhDMoGztmcHmNBJh82dPpKgf39rnQDsVAs8tPbGIlKFWn1hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468099;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y10YOps84TTBHrbU1LVUBjz1J/5igCv3CIZ/bBsF/SY=;
	b=okWQRG/d5csUHuyzdySIu7AwPvWgQtTd57ZnJFNDKzF0mVEWX07bHkZ/XuOku1kQmSBQ
	 gisRv5nR+0C8vr/jhVEXGt+7J8HH3HCp4A6lINxVY7ooSEGSk+NfbD6gWw0X/krf2B9eu
	 Z6mPG6eWSOngnZlt58NWHjRuS5gOCokhrmv/R1/KxWhy0B5iRARWSfcqvipCdwem5+0Ne
	 Z4zeMYKyvvHN7q04KwWvitgNVFp6u1MT4ZZP4X1DSrutQITreIi089cqyq3bk1pFLZ1bc
	 qTupe5SlVn45dKJFNEoTeZNmPeUf+J5L+VrokP06FeAN/bl8XpOaiU237l2KMyjFwoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=z5hRF1Mo;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DDA1606A697;
	Mon, 28 Dec 2026 14:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DDA1606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=z5hRF1Mo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798468087;
	bh=Y10YOps84TTBHrbU1LVUBjz1J/5igCv3CIZ/bBsF/SY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z5hRF1Moej2aGkIFIccEaYE+xNHAoN7Rzsdc6GahwwGIiNdkysFK67sfLvrIbIYvl
	 fwcuR1I1dEFJcwKY3u2SWvmPhl2PNkU6hAtDNf8fxW33tOlv6yat/AKH/hjwR4up7l
	 uTBLDVF56IWeNRnePlM9ADnjJE3tEeH05GOK28SA=
Received: from [192.168.3.119] ([2406:280:1003:cdea::a7f])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 70098CB8; Mon, 28 Dec 2026 22:28:00 +0800
X-QQ-mid: xmsmtpt1798468080txmu81ew7
Message-ID: <tencent_78FF54D56AB548AB681ACDC25C1CECD66405@qq.com>
X-QQ-XMAILINFO: M8m1yjJU5qFfNMNg/O6cBUDLXwfP84xXBmPrjaYMYvywgSUmGQDnISSosKPC0t
	 5PpUCJQvV13cuAYgJJ8Kv6miHQ+rJEXQHv1rwitarDFNVxiyo9AowTldr9QxeFDsXQDOYE/fvYsh
	 1ppCh5uA7xWawyX//H6zHhfS8a/rlZ1272e/J+9EKw+RbKnGQs59xyzcgorzCmTyHzq2WvzL/SlZ
	 tRbBlxMGW6Hg6+O4jO9d+n+FrVSo18bdu8m65GDA3/QYYDldNXZY71Sdew4rMqO08cDyd8WiZlne
	 UtV8OWxlxzibO0kVInawEr69zbZ3Wiec29EyoazNnj2alVZ89PcIcJCNFB/yMd8RYVbOjv9IG+hY
	 EfndQAJcGg1doQazQbZqzOJ7D9JseqtYztAKFYYw3XH0EI7HkR6nxl1rdc/ywVg95zch+03CKnU+
	 xwqDZwGDkh6YpV1wQ5ZeY/fTUWQusJcmBPzdCTJe93YN9GX4rH0d+f6I+t8w3SLRpauHVtBSm01J
	 hGQfJ6Q/K6oWb7xdhkALKWU//0b6kQRIVvmyzhz+EvHghAUU2qqOlulNohWzN6mdLdgioyc9VN/5
	 efnDbavQO5HUAH89z2wX87YQQoR74AeUeY4UnsSOz1NnnfiDP4RX2LBRR43a1sQTjXgNM77Kxj+y
	 LNtIQsaXpx3HYDCr6KI3PLdcaSoi/gQ+3qUzuOvKocWCH+FfBowH0mLlRTMwUmkoeBMFIt8FUakM
	 iW0bulUpchBagaNvkWRUbUKcsPYtjfa0ErXPajZj3V4e4g/fL2aphLGqK3I1fD0JZUmnupwL5cTA
	 cA+WNQjwHd+PIJHMa4PXgdBqbt1Bou/cAmqJqYXSp6z8QqHMVD4yo3R0gWgMUKTAH01J2DH477ym
	 /M05Ethno0UJ9K8616lAn5hNBIHflQhnJNh8By3DRvvKDnbHI2dN1n4HMLKG5UVcUh0ZTGzZDkGI
	 S7IaBOIE8ilE49NZgrG+ZrrZysVJzhce4uh6OoS8Is8/iR4CheDDPtl/NRWtWxHuOw6Yg0ETb558
	 wBo4QguCsXLC27tCctEBgUlkyN81Fbuh0W3hzgFF4G7x3ATCu3ZSV7PX9Ug7XG4KIVZYbUysACt8
	 8KrJvm6EZBRlw9D6ohJ0XVAyRHaf/QgOTfC9CZvTNYrArgAMfBQk/ZhQ93wWorEl5YQF8+wwkeBH
	 aemYDxAtlfdLdyQMGNXVx3bsXGx6jFw/sLsN8V8HiTOMPMSMMb5Bb0P6bZ
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Hao Chen <pikaball@foxmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Victor Nogueira <victor@mojatatu.com>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>,
	Hao Chen <pikaball@foxmail.com>
Subject: [PATCH net v3 1/2] net/sched: sch_qfq: handle reentrant qlen_notify in qfq_dequeue()
Date: Mon, 28 Dec 2026 22:28:03 +0800
X-OQ-MSGID: <20261228142803.64776976-1-pikaball@foxmail.com>
In-Reply-To: <tencent_6C12AC5A69314DAF5A28897FDC1AEEC3AA0A@qq.com>
References: <tencent_6C12AC5A69314DAF5A28897FDC1AEEC3AA0A@qq.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

qfq_dequeue() caches q->in_serv_agg before calling qfq_peek_skb(). If
the active child qdisc drops its last packet during ->peek() (e.g.
sch_netem feeding a zero-limit child) and calls
qdisc_tree_reduce_backlog(), qfq_qlen_notify() synchronously deactivates
the class and aggregate and already selects a new q->in_serv_agg via
qfq_choose_next_agg().

When qfq_peek_skb() returns NULL, qfq_dequeue() continues with its stale
in_serv_agg pointer and calls qfq_choose_next_agg() a second time:

1. If another aggregate is eligible, it overwrites q->in_serv_agg and
   strands the previously chosen aggregate (already unlinked with
   LIST_POISON2). Later class or qdisc deletion enters qfq_slot_remove()
   and faults in hlist_del():

  [    5.827915] Oops: general protection fault, probably for non-canonical address 0xfbd59c0000000024: 0000 [#1] PREEMPT SMP KASAN NOPTI
  [    5.830230] KASAN: maybe wild-memory-access in range [0xdead000000000120-0xdead000000000127]
  [    5.832782] RIP: 0010:qfq_deactivate_agg+0x1a3/0xc40
  [    5.842289]  <TASK>
  [    5.842538]  qfq_qlen_notify+0x1b8/0x260
  [    5.843489]  qdisc_tree_reduce_backlog+0x13f/0x440
  [    5.844013]  qfq_delete_class+0x24a/0x530
  [    5.845912]  tc_ctl_tclass+0xf5e/0x1230
  [    5.851647]  rtnetlink_rcv_msg+0x37a/0xab0

2. If no aggregate is left, qfq_choose_next_agg() returns NULL and
   qfq_peek_skb(NULL, ...) dereferences NULL.

A similar issue exists for nested qfq because qdisc_qlen_dec() runs
before agg_dequeue(): if inner agg_dequeue()'s qdisc_peek_len() drops
the last remaining packet, inner q.qlen transiently hits 0 before the
dequeued packet is placed in gso_skb. That prematurely deactivates the
outer class and aggregate before outer agg_dequeue() moves the class
back onto agg->active, causing the same LIST_POISON2 fault on teardown.

Retry from the top of qfq_dequeue() if q->in_serv_agg changes or the
peeked class becomes inactive across qfq_peek_skb(), warn with
DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) if qfq_choose_next_agg() returns
NULL, defer qdisc_qlen_dec() until after agg_dequeue() succeeds, and
update agg->budget and q->V before agg_dequeue()'s qdisc_peek_len()
(rechecking cl_is_active() before list_move_tail()) so any reentrant
deactivation sees up-to-date service accounting.

Discovered by an AI code review agent. Reproduced and tested in QEMU
(KASAN, CONFIG_DEBUG_NET) on an unmodified kernel without error
injection using the tdc tests in the next patch (all qfq.json non-scapy
cases pass).

Fixes: 462dbc9101ac ("pkt_sched: QFQ Plus: fair-queueing service at DRR cost")
Cc: stable@vger.kernel.org
Signed-off-by: Hao Chen <pikaball@foxmail.com>
---
Changes in v3:
- Move qdisc_qlen_dec(sch) after agg_dequeue() so a nested qfq does not
  transiently reach q.qlen == 0 during agg_dequeue()'s qdisc_peek_len()
  while still holding a dequeued packet (Victor Nogueira).
- Update agg->budget and q->V before qdisc_peek_len() in agg_dequeue()
  and guard list_move_tail() with cl_is_active() (Sashiko review on
  v1/v2).
- Add tdc case 7e33 in patch 2/2 covering the nested-qfq agg_dequeue()
  scenario.
- Use real name for Author and Signed-off-by (Jakub Kicinski).

Link: https://lore.kernel.org/r/tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A@qq.com [v2]

Changes in v2:
- Add DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) before returning NULL when
  qfq_choose_next_agg() returns NULL (Victor Nogueira).
- Add tdc regression tests (7e31, 7e32) in patch 2/2 and update the
  testing statement with tdc.py results (Victor Nogueira).

Link: https://lore.kernel.org/r/tencent_2E5E2B621ACC42565CE3B660BF47D5777505@qq.com [v1]

 net/sched/sch_qfq.c | 57 ++++++++++++++++++++++++++-------------------
 1 file changed, 33 insertions(+), 24 deletions(-)

diff --git a/net/sched/sch_qfq.c b/net/sched/sch_qfq.c
index 3e2b40b..fe2b71a 100644
--- a/net/sched/sch_qfq.c
+++ b/net/sched/sch_qfq.c
@@ -993,7 +993,8 @@ static void qfq_update_eligible(struct qfq_sched *q)
 }
 
 /* Dequeue head packet of the head class in the DRR queue of the aggregate. */
-static struct sk_buff *agg_dequeue(struct qfq_aggregate *agg,
+static struct sk_buff *agg_dequeue(struct qfq_sched *q,
+				   struct qfq_aggregate *agg,
 				   struct qfq_class *cl, unsigned int len)
 {
 	struct sk_buff *skb = qdisc_dequeue_peeked(cl->qdisc);
@@ -1002,10 +1003,20 @@ static struct sk_buff *agg_dequeue(struct qfq_aggregate *agg,
 		return NULL;
 
 	cl->deficit -= (int) len;
+	/* If lmax is lowered, through qfq_change_class, for a class
+	 * owning pending packets with larger size than the new value
+	 * of lmax, then the following condition may hold.
+	 */
+	if (unlikely(agg->budget < len))
+		agg->budget = 0;
+	else
+		agg->budget -= len;
+	q->V += (u64)len * q->iwsum;
 
 	if (cl->qdisc->q.qlen == 0) /* no more packets, remove from list */
 		list_del_init(&cl->alist);
-	else if (cl->deficit < qdisc_peek_len(cl->qdisc)) {
+	else if (cl->deficit < qdisc_peek_len(cl->qdisc) &&
+		 cl_is_active(cl)) {
 		cl->deficit += agg->lmax;
 		list_move_tail(&cl->alist, &agg->active);
 	}
@@ -1104,17 +1115,24 @@ static void qfq_schedule_agg(struct qfq_sched *q, struct qfq_aggregate *agg);
 static struct sk_buff *qfq_dequeue(struct Qdisc *sch)
 {
 	struct qfq_sched *q = qdisc_priv(sch);
-	struct qfq_aggregate *in_serv_agg = q->in_serv_agg;
+	struct qfq_aggregate *in_serv_agg;
 	struct qfq_class *cl;
-	struct sk_buff *skb = NULL;
+	struct sk_buff *skb;
 	/* next-packet len, 0 means no more active classes in in-service agg */
-	unsigned int len = 0;
+	unsigned int len;
 
+retry:
+	in_serv_agg = q->in_serv_agg;
 	if (in_serv_agg == NULL)
 		return NULL;
 
-	if (!list_empty(&in_serv_agg->active))
+	len = 0;
+	skb = NULL;
+	if (!list_empty(&in_serv_agg->active)) {
 		skb = qfq_peek_skb(in_serv_agg, &cl, &len);
+		if (q->in_serv_agg != in_serv_agg || !cl_is_active(cl))
+			goto retry;
+	}
 
 	/*
 	 * If there are no active classes in the in-service aggregate,
@@ -1151,33 +1169,24 @@ static struct sk_buff *qfq_dequeue(struct Qdisc *sch)
 		 * choose the new aggregate to serve.
 		 */
 		in_serv_agg = q->in_serv_agg = qfq_choose_next_agg(q);
+		if (!in_serv_agg) {
+			DEBUG_NET_WARN_ON_ONCE(sch->q.qlen);
+			return NULL;
+		}
 		skb = qfq_peek_skb(in_serv_agg, &cl, &len);
+		if (q->in_serv_agg != in_serv_agg || !cl_is_active(cl))
+			goto retry;
 	}
 	if (!skb)
 		return NULL;
 
-	qdisc_qlen_dec(sch);
-
-	skb = agg_dequeue(in_serv_agg, cl, len);
-
-	if (!skb) {
-		qdisc_qlen_inc(sch);
+	skb = agg_dequeue(q, in_serv_agg, cl, len);
+	if (!skb)
 		return NULL;
-	}
 
+	qdisc_qlen_dec(sch);
 	qdisc_qstats_backlog_dec(sch, skb);
 	qdisc_bstats_update(sch, skb);
-
-	/* If lmax is lowered, through qfq_change_class, for a class
-	 * owning pending packets with larger size than the new value
-	 * of lmax, then the following condition may hold.
-	 */
-	if (unlikely(in_serv_agg->budget < len))
-		in_serv_agg->budget = 0;
-	else
-		in_serv_agg->budget -= len;
-
-	q->V += (u64)len * q->iwsum;
 	pr_debug("qfq dequeue: len %u F %lld now %lld\n",
 		 len, (unsigned long long) in_serv_agg->F,
 		 (unsigned long long) q->V);
-- 
2.98.0

