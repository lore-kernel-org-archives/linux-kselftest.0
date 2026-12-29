Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555471;
	b=GivZY26s2Lbysv8N9Dvkg7V+jhOl9WE2tJe9SFPoi8DUrfTZ1NUNI91qsOLJmxnxvFBN
	 MNQbx4Jxzr/CkMDSnasAD7wdfLIHqlJSO+1GINgAL6K4hbCoF2kXViJFdp648WwdYu/Z2
	 HO5HJOdjCCMFWzVUrj8+gtxYPfCmMMe9B1CXugRmPYxgyNNCV86MgKuQZOjyAUeM3FcCS
	 A0UJvYuIy1UJJA1Ixi4qRTQvKazb7QjKRPztPnZGvdwT+q8VOc7wE1sVwhAF1nKSbXfAn
	 K8rxGAP5WO5UpvHOzCVy6nxGZdhRZYAZ3kWMfGMs8UAEP0Dno1wzMDfnv66NtZujvIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555471;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c1WqHah67xFhi6ujutmc7er4p7G44HYDwXDiPx/ToEM=;
	b=xtHdknulwQIESVUjpDmpgMb3AD6LqwhGcMr+B5AgxGeB7QSrMfOfF0KmWSLFQO582Fw1
	 6GTOUadQcOA7wCZsZKd1WVG+UYaSAtizbXsEdxQFILuTUoBMe7itgW4PoX1Vs4Ql8xP80
	 O7W5jK/X3sF9RZLNfUzJkLcZ4qOJo4qh1jcRG5c27Wo9GXKS9JdwF6N9/bVpbTijPi6/o
	 Y1EHh+K19EspbSH6PQYZZrJG4HJ9xu+ZG50NLf4bUnJgseUoXjCYGxHBEpY6pHCjtdUQW
	 dtoFMPJb2nskbJHZ0IqRM4dGXSeObCedEry5HWLUfdwT4LMzuJu5KfwsJ9nMtUp5pJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=A6MmbiTf;
	arc=none smtp.remote-ip=162.62.58.69
Received: from out162-62-58-69.mail.qq.com (out162-62-58-69.mail.qq.com [162.62.58.69])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB4B606A335;
	Tue, 29 Dec 2026 14:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB4B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=A6MmbiTf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798555466;
	bh=c1WqHah67xFhi6ujutmc7er4p7G44HYDwXDiPx/ToEM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A6MmbiTf++oSWJ8sV1DO0eCHhfwS4Ymzt4uLb1aOuCWNZDhU+AdadQxQNHD/cb4po
	 FFmz4gUIAcX6DNLd7gvOdJByEnC1AdfoySHyg8EoYMG7RCRWsbH0QtptLAQ19KloNH
	 dcqCC+nO3dWO2s959Y5K56LuLKbCQdDIcRjp9afA=
Received: from [192.168.3.119] ([2406:280:1003:cdea::a7f])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id B13918C2; Tue, 29 Dec 2026 22:44:19 +0800
X-QQ-mid: xmsmtpt1798555459tv30llszr
Message-ID: <tencent_E25F16C4E231B7D2FBB7AAC6AB3B5A0ED308@qq.com>
X-QQ-XMAILINFO: M6MOvlMxPlGaasaiQZYBToT8GSK0SGZRoLJ0Pn9XF0A0z2l3dd+yEaFOtU2bdn
	 nJ0K4nClD+q4LFDXvLXNH4Ns3bAe/hdcLZvhNBEffhVEPTelEbe/KhJ1ikJjDki2nu3wk0u5NuQE
	 HT5k/hO7kEpMe7x9DNjc6iMziHkSIpNLwgFhAmwvblQYUlPYnQH8UKofGcSyH8FzGV5xK7wzxv2q
	 k+0aAn4BbcYkjpVS3Otpbb+IuUyD2DVHIuywRLKpma6vxBnVCJQ7Hj+kJrcv5dN0/7Hg9KIJnl4Z
	 TFTG0zMjkCT1XkJQPQbkSed+zibQJpR/yzQNwuUiQVaY0GxzDFkU3OJlZn45eYdAq7yAuVOiBtso
	 mgN0Zf3R3mXYSX0oIUysGYId91Mx3DPtMcbGb3wkvkuN6leXkKj+a/DmT6FNgRiS6HQ5eiqA1BAB
	 SBhdYzpNfzrSe20QggXUe2y8dQarpcp97as8lOCsSUt2jSxyE1sKEUQibQ4DnQ/o9+TsJs9qN7+k
	 0Cp799A43UeK11mtSzf68PQDmOC1wweNUgnbdEuMIkmxvoAf3/g10ayxwvdPGXW2cwrFJOvBB6jP
	 uPfT7tvcalluLB4HZwHPjBeWJ+ppdGDJtzK+fdV58tadDqi736S+NDlvzYrHVPpeowfGDYEuloQ2
	 wfkmoUXfZOy4OJ6+NiI78acObCwrtqpq1DjQxFUzvqTiZH0bD2ZNpOJJVlFekIUQH2USTFpTztMz
	 FAw/g3JHD6YBBCb2QwPVPwgFK180u9uLMQ4aWRA+OPk8EsRlNJjtpHYdYJ2JABn64RdiuELPCkTD
	 EpbilAZuV2JrS2MHfA59xLPIVCdPqUbHrZUQ+Z33pJKPiEQsyOtJyyEynUIyAizHyddlRTTfEFtG
	 Wd8uRjXxVv9NixTwmtBetfzagJo6/KzIRSCDV4MIVWaa+EeCnDXhNAskVVVjDIHAByaXyOqzjUH0
	 yjRSiM0WHaZm3jD2E2/cAtnvLfnoPnsojtblvnvQsbyCGg3YNJD3ywDHR958U9VAjsdmWPLPZH1P
	 yUsXssP/2L/KZhn7MDV0XSQdL4kznZz7wmVz+jzgKgF++mG6401FvTakmCWbH7NRyJY5HICzNxCm
	 WT1WzbpAt7F+9eOqdAqn3RFyQyPt4i323Uk8o/MKF4A3Uwef0MyrOHAq9dt+x+0wXHJhqCaG+peU
	 Be2zzg93yUXHLGa6c2WOj81I4XSuvwOkTpjYCICY+eKZUCtKWvWWZePApUtmv6uAes/V/bbSlCKI
	 I1tA==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-USESPAMBG: true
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
Subject: [PATCH net v4 1/2] net/sched: sch_qfq: handle reentrant qlen_notify in qfq_dequeue()
Date: Tue, 29 Dec 2026 22:44:21 +0800
X-OQ-MSGID: <20261229144421.87dd0ad6-1-pikaball@foxmail.com>
In-Reply-To: <tencent_C04E4758648883DD6AED07A946AC726B350A@qq.com>
References: <tencent_C04E4758648883DD6AED07A946AC726B350A@qq.com>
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
NULL, and defer qdisc_qlen_dec() until after agg_dequeue() succeeds.

Discovered by an AI code review agent. Reproduced and tested in QEMU
(KASAN, CONFIG_DEBUG_NET) on an unmodified kernel without error
injection using the tdc tests in the next patch (all qfq.json non-scapy
cases pass).

Fixes: 462dbc9101ac ("pkt_sched: QFQ Plus: fair-queueing service at DRR cost")
Cc: stable@vger.kernel.org
Signed-off-by: Hao Chen <pikaball@foxmail.com>
---
Changes in v4:
- Drop the non-crash agg->budget and q->V accounting reorder from
  agg_dequeue() so it can be handled separately after merge, and remove
  the redundant cl_is_active() check in agg_dequeue() (Victor Nogueira).
- Carry Victor Nogueira's Reviewed-by tag on patch 2/2.

Link: https://lore.kernel.org/r/tencent_6C12AC5A69314DAF5A28897FDC1AEEC3AA0A@qq.com [v3]

Changes in v3:
- Move qdisc_qlen_dec(sch) after agg_dequeue() so a nested qfq does not
  transiently reach q.qlen == 0 during agg_dequeue()'s qdisc_peek_len()
  while still holding a dequeued packet (Victor Nogueira).
- Add tdc case 7e33 in patch 2/2 covering the nested-qfq agg_dequeue()
  scenario and assert setup preconditions across 7e31-7e33.
- Use real name for Author and Signed-off-by (Jakub Kicinski).

Link: https://lore.kernel.org/r/tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A@qq.com [v2]

Changes in v2:
- Add DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) before returning NULL when
  qfq_choose_next_agg() returns NULL (Victor Nogueira).
- Add tdc regression tests (7e31, 7e32) in patch 2/2 (Victor Nogueira).

Link: https://lore.kernel.org/r/tencent_2E5E2B621ACC42565CE3B660BF47D5777505@qq.com [v1]

 net/sched/sch_qfq.c | 29 +++++++++++++++++++----------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/net/sched/sch_qfq.c b/net/sched/sch_qfq.c
index 3e2b40b..7f6805e 100644
--- a/net/sched/sch_qfq.c
+++ b/net/sched/sch_qfq.c
@@ -1104,17 +1104,24 @@ static void qfq_schedule_agg(struct qfq_sched *q, struct qfq_aggregate *agg);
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
@@ -1151,20 +1158,22 @@ static struct sk_buff *qfq_dequeue(struct Qdisc *sch)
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
 	skb = agg_dequeue(in_serv_agg, cl, len);
-
-	if (!skb) {
-		qdisc_qlen_inc(sch);
+	if (!skb)
 		return NULL;
-	}
 
+	qdisc_qlen_dec(sch);
 	qdisc_qstats_backlog_dec(sch, skb);
 	qdisc_bstats_update(sch, skb);
 
-- 
2.98.0

