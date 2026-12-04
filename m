Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410934;
	b=GAzWJno9tDvbsT3C2TY8JpMZfs9ZjqCIv2KQmnVfVCutiF5XxFegm33RtIVaPBoXFofM
	 DZOb/2+KssLohmIQKbg8MImVsdvQ80sFZ2yXav7HQMBMLwPoTk5UeM785v/p05zuj6P2V
	 p+d4CVkK69mDXdG38AJ8eqwSEwYvA21dIg0glmni7g3Ry5zSpXtobhUwv4AaV3caUtqOe
	 a5O/b7ilqBfTnPo9od4D2Jv0Ne9RN8PqKUkeGSOoX9N2+9Q5sSM7i8UaPDjIr4iybdqlG
	 V96sLhLm0lmPQvJXKau3rsUPh7BWenQuTM4f1BHpLZl5cLlXCq5hIwjskYoT13xHvfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aT2O66sAfgUuYlAczCe76Pv4NlZbWz0rzCEWt/DtTfk=;
	b=uWJoK5YakIP1NbFvRb7sHVJhiv7RGP9gok5NIU8sju62LMFGMk+qCKZQbRNrnKsUzHJP
	 lzkfxR7HemT5JM9EAKpdm1i4/ceBamCPHj60nFTSZ0VGo29yhBLKP6ZLIq776Vyt5y6Re
	 iFeHOylwTqmK3uyZkguk2XY7RFfManV1aqtFuUiooKwEfp592ZfrtV42jhN1KAPI6y8Ys
	 pQx77Z/4MCk8BCmBzu1FMHk3HfuUhZGSG69T6Pjj6jVIdxEfzetdzO2BKNrV2LXi0bdej
	 skcnwKI+oYoRHH6nL1cFFSHEUXnZ2JcxlB6h2fOHWK/v7Qh5W7KNsa7/Vnvm/tlQ8BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBPToGf2;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653E6606A32C
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 19:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 653E6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBPToGf2
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38692f62b22so2560740eec.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 11:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410932; x=1797015732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aT2O66sAfgUuYlAczCe76Pv4NlZbWz0rzCEWt/DtTfk=;
        b=hBPToGf2kbVBjdR5wKyQx2wadcsFdz0LhhXCUyGAo5PG0axDF8/gC79eJWwoS19YtK
         JCaN5YXCFhhO3H7H7ySBTatWkpEznSnr35pYsi+NU3v7vLkkJ27t4peJWSaMrO8R3qPW
         gFHN2jSdD6IMYxXN+JihKW/D1Yv6mX4PPguAjfNWpjFXmQhEWB5jXFIrP6558YJklqIg
         MpVWOdpbhbMzIrlkqE0ek7n5F8Y9TBYCvHirj3XGPJSTptwIoXUCGn1/uJp1c5ONrEAF
         JwoiW7+XFhfNxZWE+Q8O1AschuzpCZCIcM3XersgzGEQMV5ET4TNYPK0E6enm9G6wbA9
         3q7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410932; x=1797015732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aT2O66sAfgUuYlAczCe76Pv4NlZbWz0rzCEWt/DtTfk=;
        b=cFpMuIlG2Bm1twyc0h6yF6jdswHmDXQM7bksYYkY95+98lNERmafBhBnelBr6BCLnX
         B70cN7ICpIaowBw3KM63VP9oy/fhg21D6ar8Zfgg3KGTL9Mv0KMWRZg066qhH9te/ScU
         a2d8WOrEhsyF8k+0XOdrmawZI/b6Q3A9AO0YgmhFQXnOjxgp/NYLvYE2XhhruvLRrtDa
         ghYtBsJgULT11pbNSpmeoWSrWFYyHpfnj08tnYEirUUssZPeoC3SZL0iJllg+neN0G/Z
         3Q4X4EcFV13nJPjI/pBG3/KLDZuh0Om+OfXfPpSBlcFPfOrmP3t277I+n/A1zFwlP8iy
         atXQ==
X-Forwarded-Encrypted: i=1; AL+hErHRNczhHTmZzs6AuTla3rDwD7TGkBmXsSZlbeinGT7eipWQYxBx8B+VUfNsHHkePMYkjz0fDjsHUCGKait+JUA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX1LlROP7TIbXzrV/e5ZzPVDJwkc1jJd9n1vxT9oJWkBHfD9F0
	/2cvGVfgIzcqPDgdItuEhKM+vslQgLVloPw3GbzfNsEdn31QXYfqHn2n
X-Gm-Gg: AZFdTZchLXkxSBQa1V64+xS/n7Jh2dCQGHJmbpt4Cyqg4KI3qQUtDs0w8wq4LEU5Lb0
	WwUJFOqjRHts2nqOts4JscEzuTVkdE941gTAatJ0TDOWRnSUIsGfkDd95StLZCzMjNFfPpdM9wZ
	xT0Oh0N8LXVEt8GG8WoppVKyUth0TyzLOPpHM6neQw+BF8/hsBdEc1I3v1jm6klWzI8EjiwyDvo
	MNFDNQhHSB6yb+sBRDTqTxDewC9P7pYXftzHaI2zyBz5/S4TnpcEYrUn5tNp8iwBpY2ExCDHYPU
	oGm6+XgmK3wXPyr/DVVBY1bwfNzrm8RA+0ApbCnyftUh0BoZjV+3r3vDZjbknf9J+YANHRGlfg8
	lzSHDBzvrJtey3VsaVl5roZri3ICfqHz3ttfTw1VGKv4d0HpaLyW48mrQwjFsUH3HX4q6TKuE0C
	t8vWJkVReM5SpHi+bVcCzji+r1FnsrC9KVMNRwq/zUfZj/Uf8HmSz0aWJL6UtO3u0NEgP+RD5d3
	HCS/FjAfAgIvmwCYlGF+CCETf0VPsFCMqkGXJzR6MK8Tbe11afOjnyXTmcRLtJXXeMNVtT6Ccdu
	dZWXSzO8DDoOM54z7a2b0uZW9zoZ8uXaGZ7qdIt7NFcoxoLSIbI556QepOhp3VKaM9iBYsMwoWs
	nuABk/MxCr+pCwf5Yv8eH5vM3txAsapti02zr
X-Received: by 2002:a05:7301:1:b0:386:a554:1074 with SMTP id 5a478bee46e88-387521cecc3mr2482133eec.25.1796410932433;
        Fri, 04 Dec 2026 11:02:12 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:ac2:3b38:fcf4:51a7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm10616966eec.25.2026.12.04.11.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:02:12 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	jiri@resnulli.us,
	jhs@mojatatu.com,
	shuah@kernel.org,
	donald.hunter@gmail.com,
	ast@fiberby.net,
	toke@redhat.com,
	liuhangbin@kylinos.cn,
	j.koeppeler@tu-berlin.de,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH net-next v11 1/4] net/sched: sch_fq_pie: add per-flow statistics via class ops
Date: Sat,  5 Dec 2026 00:31:40 +0530
Message-Id: <20261204190143.633361-2-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204190143.633361-1-hemendranaik@gmail.com>
References: <20261204190143.633361-1-hemendranaik@gmail.com>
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

FQ-PIE schedules independent PIE controllers per flow but exposes no
per-flow AQM state. Without class-level statistics there is no way to
observe the per-flow drop probability, queue delay, deficit or dequeue
rate from userspace.

Extend tc_fq_pie_xstats with a type discriminator and tc_fq_pie_cl_stats
for per-flow metrics. The nine existing __u32 counters keep their
offsets, type is appended at offset 36 and class_stats follows it,
growing the structure from 36 to 64 bytes.

Wire up fq_pie_class_ops with walk, dump, and dump_stats only so that
'tc -s class show' reports per-flow state (prob, delay, deficit,
avg_dq_rate - the last if dq_rate_estimating is enabled). leaf and find
are also added, but as required stubs. Filter attachment callbacks
(.tcf_block, .bind_tcf, .unbind_tcf) are omitted.

Used WRITE_ONCE() macro to guard following variables:
- deficit
- qlen
- backlog
- vars.accu_prob

The changes here have a companion iproute2 change,
"tc: fq_pie: add support for printing per-flow PIE statistics".

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 include/uapi/linux/pkt_sched.h |  17 ++++++
 net/sched/sch_fq_pie.c         | 108 +++++++++++++++++++++++++++++----
 2 files changed, 114 insertions(+), 11 deletions(-)

diff --git a/include/uapi/linux/pkt_sched.h b/include/uapi/linux/pkt_sched.h
index 490efd288526..fef848eaaab2 100644
--- a/include/uapi/linux/pkt_sched.h
+++ b/include/uapi/linux/pkt_sched.h
@@ -953,6 +953,21 @@ enum {
 };
 #define TCA_FQ_PIE_MAX   (__TCA_FQ_PIE_MAX - 1)
 
+enum {
+	TCA_FQ_PIE_XSTATS_QDISC,
+	TCA_FQ_PIE_XSTATS_CLASS,
+};
+
+struct tc_fq_pie_cl_stats {
+	__u64 prob;			/* current probability */
+	__u32 delay;			/* current delay in microseconds */
+	__s32 deficit;			/* number of remaining byte credits */
+	__u32 avg_dq_rate;		/* current average dq_rate in
+					 * bytes/second
+					 */
+	__u32 dq_rate_estimating;	/* is avg_dq_rate being calculated? */
+};
+
 struct tc_fq_pie_xstats {
 	__u32 packets_in;	/* total number of packets enqueued */
 	__u32 dropped;		/* packets dropped due to fq_pie_action */
@@ -963,6 +978,8 @@ struct tc_fq_pie_xstats {
 	__u32 new_flows_len;	/* count of flows in new list */
 	__u32 old_flows_len;	/* count of flows in old list */
 	__u32 memory_usage;	/* total memory across all queues */
+	__u32 type;
+	struct tc_fq_pie_cl_stats class_stats;
 };
 
 /* CBS */
diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
index 5982847df8f8..d66fd56bfaed 100644
--- a/net/sched/sch_fq_pie.c
+++ b/net/sched/sch_fq_pie.c
@@ -190,17 +190,17 @@ static int fq_pie_qdisc_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		if (list_empty(&sel_flow->flowchain)) {
 			list_add_tail(&sel_flow->flowchain, &q->new_flows);
 			q->new_flow_count++;
-			sel_flow->deficit = q->quantum;
-			sel_flow->qlen = 0;
-			sel_flow->backlog = 0;
+			WRITE_ONCE(sel_flow->deficit, q->quantum);
+			WRITE_ONCE(sel_flow->qlen, 0);
+			WRITE_ONCE(sel_flow->backlog, 0);
 		}
-		sel_flow->qlen++;
-		sel_flow->backlog += pkt_len;
+		WRITE_ONCE(sel_flow->qlen, sel_flow->qlen + 1);
+		WRITE_ONCE(sel_flow->backlog, sel_flow->backlog + pkt_len);
 		return NET_XMIT_SUCCESS;
 	}
 out:
 	q->stats.dropped++;
-	sel_flow->vars.accu_prob = 0;
+	WRITE_ONCE(sel_flow->vars.accu_prob, 0);
 	qdisc_drop_reason(skb, sch, to_free, reason);
 	return NET_XMIT_CN;
 }
@@ -254,7 +254,7 @@ static struct sk_buff *fq_pie_qdisc_dequeue(struct Qdisc *sch)
 	flow = list_first_entry(head, struct fq_pie_flow, flowchain);
 	/* Flow has exhausted all its credits */
 	if (flow->deficit <= 0) {
-		flow->deficit += q->quantum;
+		WRITE_ONCE(flow->deficit, flow->deficit + q->quantum);
 		list_move_tail(&flow->flowchain, &q->old_flows);
 		goto begin;
 	}
@@ -276,9 +276,9 @@ static struct sk_buff *fq_pie_qdisc_dequeue(struct Qdisc *sch)
 		goto begin;
 	}
 
-	flow->qlen--;
-	flow->deficit -= pkt_len;
-	flow->backlog -= pkt_len;
+	WRITE_ONCE(flow->qlen, flow->qlen - 1);
+	WRITE_ONCE(flow->deficit, flow->deficit - pkt_len);
+	WRITE_ONCE(flow->backlog, flow->backlog - pkt_len);
 	q->memory_usage -= get_pie_cb(skb)->mem_usage;
 	pie_process_dequeue(skb, &q->p_params, &flow->vars, flow->backlog);
 	return skb;
@@ -511,7 +511,11 @@ static int fq_pie_dump(struct Qdisc *sch, struct sk_buff *skb)
 static int fq_pie_dump_stats(struct Qdisc *sch, struct gnet_dump *d)
 {
 	struct fq_pie_sched_data *q = qdisc_priv(sch);
-	struct tc_fq_pie_xstats st = { 0 };
+
+	struct tc_fq_pie_xstats st = {
+		.type	= TCA_FQ_PIE_XSTATS_QDISC,
+	};
+
 	struct list_head *pos;
 
 	sch_tree_lock(sch);
@@ -563,7 +567,89 @@ static void fq_pie_destroy(struct Qdisc *sch)
 	kvfree(q->flows);
 }
 
+static struct Qdisc *fq_pie_leaf(struct Qdisc *sch, unsigned long arg)
+{
+	return NULL;
+}
+
+static unsigned long fq_pie_find(struct Qdisc *sch, u32 classid)
+{
+	return 0;
+}
+
+static int fq_pie_dump_class(struct Qdisc *sch, unsigned long cl,
+			     struct sk_buff *skb, struct tcmsg *tcm)
+{
+	tcm->tcm_handle |= TC_H_MIN(cl);
+	return 0;
+}
+
+static int fq_pie_dump_class_stats(struct Qdisc *sch, unsigned long cl,
+				   struct gnet_dump *d)
+{
+	struct fq_pie_sched_data *q = qdisc_priv(sch);
+	struct gnet_stats_queue qs = { 0 };
+	struct tc_fq_pie_xstats xstats;
+	u32 idx = cl - 1;
+
+	if (idx < q->flows_cnt) {
+		const struct fq_pie_flow *flow = &q->flows[idx];
+
+		memset(&xstats, 0, sizeof(xstats));
+		xstats.type = TCA_FQ_PIE_XSTATS_CLASS;
+		xstats.class_stats.prob =
+			READ_ONCE(flow->vars.prob) << BITS_PER_BYTE;
+		xstats.class_stats.delay =
+			div_u64(PSCHED_TICKS2NS(READ_ONCE(flow->vars.qdelay)),
+				NSEC_PER_USEC);
+		xstats.class_stats.deficit = READ_ONCE(flow->deficit);
+		xstats.class_stats.dq_rate_estimating =
+			READ_ONCE(q->p_params.dq_rate_estimator);
+
+		if (xstats.class_stats.dq_rate_estimating) {
+			xstats.class_stats.avg_dq_rate =
+				((u64)READ_ONCE(flow->vars.avg_dq_rate)
+				* PSCHED_TICKS_PER_SEC) >> PIE_SCALE;
+		}
+
+		qs.qlen    = READ_ONCE(flow->qlen);
+		qs.backlog = READ_ONCE(flow->backlog);
+	}
+	if (gnet_stats_copy_queue(d, NULL, &qs, qs.qlen) < 0)
+		return -1;
+	if (idx < q->flows_cnt)
+		return gnet_stats_copy_app(d, &xstats, sizeof(xstats));
+	return 0;
+}
+
+static void fq_pie_walk(struct Qdisc *sch, struct qdisc_walker *arg)
+{
+	struct fq_pie_sched_data *q = qdisc_priv(sch);
+	unsigned int i;
+
+	if (arg->stop)
+		return;
+
+	for (i = 0; i < q->flows_cnt; i++) {
+		if (list_empty(&q->flows[i].flowchain)) {
+			arg->count++;
+			continue;
+		}
+		if (!tc_qdisc_stats_dump(sch, i + 1, arg))
+			break;
+	}
+}
+
+static const struct Qdisc_class_ops fq_pie_class_ops = {
+	.leaf		=	fq_pie_leaf,
+	.find		=	fq_pie_find,
+	.dump		=	fq_pie_dump_class,
+	.dump_stats	=	fq_pie_dump_class_stats,
+	.walk		=	fq_pie_walk,
+};
+
 static struct Qdisc_ops fq_pie_qdisc_ops __read_mostly = {
+	.cl_ops		= &fq_pie_class_ops,
 	.id		= "fq_pie",
 	.priv_size	= sizeof(struct fq_pie_sched_data),
 	.enqueue	= fq_pie_qdisc_enqueue,
-- 
2.43.0

