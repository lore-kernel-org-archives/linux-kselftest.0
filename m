Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119231;
	b=AQzgh2kbX97+jMIssWYsyjJ0fypMT/J5vgzjKlDTwcnXFHLZzZl3rR6rAX7f69bVrzzH
	 S1v7HIiXqarqfWGmcCe0oqrEOlLnz/6sWGNSNI7bZ0uCj6i7YT2pkQ32Di+qG+0rWB3ls
	 AufiYq+03v+GtYGF3rRANV9jW1+oqfWfGOs8rqz1BkV0YGB7p4Mcc1DS/ZcF0U5mLQrpV
	 ePkk68F/UTL0P3tEerslA41YMu/XHyAZ4/FuTmGVq/Q/dR3jejwZ7fN/UkUShIBiQINzA
	 RSXq7DSaqlIcx0bBEUBCvzOEr3XwcUaHlWPmkrwgFfjH8VPlxW5xu/ELeyJmZsexe9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119231;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=N+deIcrHEAE+OVgmEhs/3hrTz68qdJ73FAwz4G+1KZk=;
	b=4YogiXqvWO/tSFdL9gvZsTl+7yhPgC8o5A2Cjjo5RwnpW3xKFmiuU7qek929EXPJ4puX
	 QRov0lZcpx5ZLjsDw6DwgDu6Qt2A8dF2L99qrzvi3ygKo5CQCeZmkLm5yR4MOxhQeGybK
	 QzbDjmP5+io5fTTnaSTK1bq2aWm7XMG0ct1V/emLczmTj8OOAkKLknEh4OveCiIU9VZqq
	 tnDv3FKa2f0qkD+6ReVIavIzONXZEkc0e0SGYXv+wtqpc2d01Aser+3oFqmHVaoVfhdWY
	 l6MmGQKa40aaWW9NVqyj/JYVQrB9ALhR9wth667x0EJg9ZAK2TIqnNdN1x8uddnms4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=pjbPPrSv;
	arc=none smtp.remote-ip=203.205.221.249
Received: from out203-205-221-249.mail.qq.com (out203-205-221-249.mail.qq.com [203.205.221.249])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E58B6606A31A;
	Thu, 24 Dec 2026 13:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E58B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=pjbPPrSv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798119228;
	bh=N+deIcrHEAE+OVgmEhs/3hrTz68qdJ73FAwz4G+1KZk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pjbPPrSvNE7t9Y43rLyl9agO43hmhGwEzSOCtA+xrai2DAnoT7QsHH1G7/XUa/Q/Z
	 oKm3kGQof3OHHrWtB5bykEP9Dyd9ieb8XvuIJSI/HJFMLKLcLBVvVxfscZbzqgxLut
	 QPepS7/lPoaMPJDZjVJtz3Y9sEfqj9IzKfjStimc=
Received: from [192.168.3.119] ([2406:280:1003:cdea::a7f])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 86A0DAA8; Thu, 24 Dec 2026 21:33:42 +0800
X-QQ-mid: xmsmtpt1798119222tr7eb6sx6
Message-ID: <tencent_C7DE5AEC3BAA62AC7268FD4E1B5854891F0A@qq.com>
X-QQ-XMAILINFO: NR0csW12KUsyFP3fI7lcI3APqT4tApUfYfS3jvRTYIFwWrwmjb4Rwx3Zgm+yBu
	 6yLUBWvPa23AwfKMg8awUDGHJ0/7tckA5LadtXXfEfoZIHB9VzWwolwL+PMZYEjC5UvbVLma003j
	 /VSRuYje4vrWZAmmmvt2y9AWGZMqkjJkwjbr8dz5VDDQldYLrWJq6vMu1hSJNF1UTacHnASh7EmE
	 bMiZNqjjSnUhT7Hgvd2Joagq91vxRYOIUkvTLl1zOpLhEw+eCQfainImh2knUpu1XvgaVlFPabbQ
	 ojvWaTDMijfErju8Z7GExTA+S6c7y+VyOyQidzhpQFUOy0qjeRXXkkONNBElOhPf3S2LpvPAk+ZF
	 hUXtxgeol62bYCXTa496gqOH/hF9vkdN3Ew+j5rADCKJV2J5wzhN5+2ub4zc27qkDcBoy7jA0MTa
	 MG3vaqUzDTL1L02nyAOcn8GaDqPgOjnNvTnGxAqavfBRVRWeOhYVmr+QqyhcjpFwn6gGr4k/JVB7
	 FOR2U/3GNkR8REl0EcwIxk0GgWOlRxo0XCU180hp1QIJnduZy81FJdVf+qWD4WNWymCtcttXQZps
	 4Qx3HgG/cgzKZ6BosHqSRfI306qP59ztcK7v0LjNF79322aPOzYkBrApBTyOq1+wD3a418YXyXoB
	 3ygAuZeJ4A5IMEsqo/ALe89ANhldL1mHybU1+b9TrTwD6vHDvSoDLZy9l3KI8R9quu+wK8BOWqHo
	 tiuM3q22MnxYDCjolmGaOZ19bKIGu2aqbTqVI62f10GVj7FCg2HUzOO2Kmx82mPe34hhIw6/gM17
	 vY6gQ1Ix2XdBaJViFChTM8HnkgxtGXFce9qACp1KvtX9roUXwfwD6JxoDBV9XxyGtfyg29znw9Ts
	 W8sDrCNiPGMIsJVHKeKcrRKjwzGE0xFqAVZkUnHH+fxW+87WWMcGFOkCyMKWy+UfS73vuFf37g7c
	 3cs6BqJdc6a3AyVDdzj0Ha0+radETP5V9mE+xoCMVxfuOak8Ub3PHmLv8qfKSgKEox5NjetRHeUN
	 UG6ersXu8HwLofDmokPC25qHG8zRkwRTv95B/OjOWvnrYY6nfwbpHtbzMyxdCwC+TKI0MAzl74HR
	 gmc9GF+qcWlLXlXSgToRpjJkOOYCK4qq8wVCxslfW86txsk1bg9+E52TgxGaYaX/Q+X7qBWsX/n7
	 D7cqoix+x29XVniguiacNaTvsF3WeAUR7RazFvBpQ3UyDg6dA+ybaqO0tKPg3p9A5jZIo=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-USESPAMBG: true
From: pikaball <pikaball@foxmail.com>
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
	pikaball <pikaball@foxmail.com>
Subject: [PATCH net v2 1/2] net/sched: sch_qfq: handle reentrant qlen_notify in qfq_dequeue()
Date: Thu, 24 Dec 2026 21:33:44 +0800
X-OQ-MSGID: <20261224133344.107e882e-1-pikaball@foxmail.com>
In-Reply-To: <tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A@qq.com>
References: <tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A@qq.com>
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

qfq_dequeue() caches q->in_serv_agg in a local pointer before calling
qfq_peek_skb(), which invokes the active child qdisc's ->peek()
callback. A child qdisc may drop its last queued packet during ->peek()
(for instance sch_netem feeding a zero-limit child qdisc) and call
qdisc_tree_reduce_backlog(), synchronously re-entering
qfq_qlen_notify() -> qfq_deactivate_class() -> qfq_deactivate_agg().

When that occurs for the last active class of the current in-service
aggregate, qfq_deactivate_agg() already charges it and selects a new
q->in_serv_agg via qfq_choose_next_agg(), unlinking that newly chosen
aggregate from its group slot with hlist_del() (setting pprev to
LIST_POISON2) and advancing grp->S.

Once qfq_peek_skb() returns NULL (len == 0), qfq_dequeue() continues
with its stale local in_serv_agg pointer and invokes
qfq_choose_next_agg() a second time:

1. If another aggregate is eligible, the second qfq_choose_next_agg()
   overwrites q->in_serv_agg and strands the previously chosen
   aggregate: it still holds active queued packets, is no longer
   q->in_serv_agg, and has already been unlinked with LIST_POISON1/2.
   Subsequent class deletion, qdisc replacement/deletion, qdisc reset,
   or netns teardown enters qfq_slot_remove() and faults in hlist_del()
   on LIST_POISON2:

  [    5.827915] Oops: general protection fault, probably for non-canonical address 0xfbd59c0000000024: 0000 [#1] PREEMPT SMP KASAN NOPTI
  [    5.830230] KASAN: maybe wild-memory-access in range [0xdead000000000120-0xdead000000000127]
  [    5.832782] RIP: 0010:qfq_deactivate_agg+0x1a3/0xc40
  [    5.842289]  <TASK>
  [    5.842538]  qfq_qlen_notify+0x1b8/0x260
  [    5.843489]  qdisc_tree_reduce_backlog+0x13f/0x440
  [    5.844013]  qfq_delete_class+0x24a/0x530
  [    5.845912]  tc_ctl_tclass+0xf5e/0x1230
  [    5.851647]  rtnetlink_rcv_msg+0x37a/0xab0

2. If no further aggregate is eligible on the second call,
   qfq_choose_next_agg() returns NULL and qfq_peek_skb(NULL, ...)
   dereferences a NULL pointer.

Reload q->in_serv_agg and retry whenever q->in_serv_agg changes or the
peeked class becomes inactive across qfq_peek_skb() (bounded because
each deactivation removes an active class and reduces sch->q.qlen).
If qfq_choose_next_agg() still returns NULL, warn with
DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) and return NULL.

Discovered by an AI code review agent and reproduced in QEMU (KASAN) on
an unmodified kernel without error injection using the two tdc cases
added in the follow-up patch (a root qfq qdisc on dummy with class 1:1
hosting netem delay -> pfifo limit 0 and one or two delayed peer
classes).

Before this patch, tdc case 7e31 triggers a NULL pointer dereference in
qfq_dequeue() and tdc case 7e32 triggers a LIST_POISON2 GPF in
qfq_deactivate_agg(). After this patch (built with W=1, KASAN, and
CONFIG_DEBUG_NET), all 13 non-scapy qfq.json tdc tests including 7e31
and 7e32 pass cleanly without warnings.

Fixes: 462dbc9101ac ("pkt_sched: QFQ Plus: fair-queueing service at DRR cost")
Cc: stable@vger.kernel.org
Signed-off-by: pikaball <pikaball@foxmail.com>
---
Changes in v2:
- Add DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) before returning NULL when
  qfq_choose_next_agg() returns NULL (Victor Nogueira).
- Add tdc regression tests (7e31, 7e32) in patch 2/2 and update the
  testing statement with tdc.py results (Victor Nogueira).

Link: https://lore.kernel.org/r/tencent_2E5E2B621ACC42565CE3B660BF47D5777505@qq.com [v1]

 net/sched/sch_qfq.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/net/sched/sch_qfq.c b/net/sched/sch_qfq.c
index 3e2b40b..ae784e2 100644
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
@@ -1151,7 +1158,13 @@ static struct sk_buff *qfq_dequeue(struct Qdisc *sch)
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
-- 
2.56.1

