Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176368;
	b=cyLVEGRR0zex+98Tt3/1RVHuk6aM1SiyA/NUBOE5eErBVLk4MK1p6E0TgBOzuKTJwVbi
	 BP9R03g7evJCVgOC4qmCozp3HKVqJ0OY5JFOwuTeLQMhVP8o+NTCJT2F+NMSheCCxrE0T
	 FQye/8phINiRy29CcwruGxuv0z5F+kRBrjlgE4Ru/HSVPUe5tWCsu5f+UAzccxHG8s7xP
	 geLQfhg+kK1toGXM+A/P23NfzoCWyTtC63yoEMkNO9CUI9DozrQePYLZ+1Mox3LQOA5u5
	 R1F35upiXr9MkkkguGJEDN+h4fKM3wuplmqoM2iETNjvDvX3rsZI2WtnvDWLGnFfPuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176368;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZM+Alzi23mjZuZqmEgVELhK8+ISddIqD5igqYz+w1tE=;
	b=IErRuOgl/tdgFGgCr0jpqh23RHQJJU5GE3sO8JWPIVmSURv+9QqC7hj5R9m0RP48G6jY
	 upcVEWFLiwON0RCeg8ydCfxpHJe3BsZS4RdE/2nd470fD91kqWVEWKFbWrQbliDy3BF81
	 ne0d1UMmOfB05gDlELpFkEK5gJLQ6P95ALw6oRXVzq/GAz6ul3mmcfH2Rl+eIZIFFZwVz
	 Ez96oD/S0J6VmPV2ZaU7Zbr0ThuZHMiDYFBFERrKbmp0VSUeDHu+38FhG7h7nSSdjqtEh
	 BXx/og4Zu8W85bA3S7fjC7q43IpHjwIyqHqX3UscHnsZ0bTwCpLU4DrRqQzrJbpYyIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K4miTa2c;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF333606A685;
	Fri, 25 Dec 2026 05:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF333606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K4miTa2c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798176368; x=1829712368;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=ZM+Alzi23mjZuZqmEgVELhK8+ISddIqD5igqYz+w1tE=;
  b=K4miTa2c2kvp/SPYy/WMGqFSePb2R5rVM6JCAjaTTDtCT4CszOmOfuhf
   rWA3rbeI9CUizEux0+4ISp0rWcvpFKM6lf9jQI8il/gbGVStkoXCQIrmA
   ks8/gUJFpmsp3VWBTJoGsKo2TjWDIetUNUBc54V6qzeblQNtmXpY7XhEw
   crBkbrZTLtoVtcnU7bUUvMZBkjH0PbE+ZI/QbP5bYRBg1umxUkF3n5get
   ZVMuvD3A3VWEQu8ZLYo9A94vwiqeQtNJrgbnYw7VQbh26dr5Y2yuGFion
   RZmyXnqrsViJ5JjhRD5vMgDherRKahrUfD9kLyo33EEZD1FpLvr2uITK0
   Q==;
X-CSE-ConnectionGUID: gdrq4RC6QNiGcwr7mISSsg==
X-CSE-MsgGUID: cpc2fdmDQAyx3woj6Yeing==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7133998"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7133998"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 21:26:08 -0800
X-CSE-ConnectionGUID: V9oyQ60fTW+3O4cpSlGQmw==
X-CSE-MsgGUID: exCTXy6JTdCBDHZnFx5nzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21324294"
Received: from timelab-spr11.jf.intel.com ([10.166.4.187])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 21:26:07 -0800
From: Christopher S M Hall <christopher.s.hall@intel.com>
Date: Fri, 25 Dec 2026 05:12:32 +0000
Subject: [PATCH RFC net-next 03/10] net: Capture system counter in sk_buff
 for software timestamps
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-auxclock_v3_netnext-v1-3-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
In-Reply-To: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
 John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Jason Xing <kerneljasonxing@gmail.com>, 
 Andrew Lunn <andrew@lunn.ch>, Matthieu Baerts <matttbe@kernel.org>, 
 Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>, 
 netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Christopher S M Hall <christopher.s.hall@intel.com>
X-Mailer: b4 0.15.2

Currently, software receive timestamps are currently taken early in
the ingress path using CLOCK_REALTIME before the destination socket is
known. To support binding clocks other than CLOCK_REALTIME, for
example, an auxiliary clock (CLOCK_AUX), capturing CLOCK_REALTIME is
useless; Auxiliary clocks use an independent time base that is not
related to CLOCK_REALTIME.

Add struct skb_swtstamp to struct sk_buff to record a 60-bit clocksource
cycle count and 4-bit clocksource ID (cs_id == CSID_GENERIC denotes an
uncaptured value) when the swtstamp_needed_key static branch is enabled.
Place swtstamp immediately after the headers group before alloc_cpu and
tail so skbuff_clear() zeroes it on allocation, and preserve or reset it
across __copy_skb_header(), skb_clear_tstamp(), napi_reuse_skb(), and
dev_queue_xmit_nit().

The 60/4 bit split accommodates future growth in clocksource ID values
defined include/linux/clocksource_ids.h and sufficient counter value
range to accommodate wrap around. A 60 bit clocksource counter value
wraps in years.

Hook swtstamp_set() in gro_receive_skb(), napi_gro_frags(), and the four
ingress paths alongside net_timestamp_check().

On x86_64, swtstamp packs into the end of cacheline 2 (offset 184) with
no new alignment holes; struct sk_buff grows from 232 to 240 bytes (4
cachelines), struct skb_shared_info remains 320 bytes, and struct
sk_buff_fclones grows from 472 to 488 bytes (remaining 8 cachelines).

Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
---
 include/linux/netdevice.h | 17 +++++++++++++++++
 include/linux/skbuff.h    | 14 ++++++++++++++
 net/core/dev.c            | 17 +++++++++++++++++
 net/core/gro.c            |  3 +++
 net/core/skbuff.c         |  1 +
 5 files changed, 52 insertions(+)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index e7a91d3febc0..336662922f65 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5471,6 +5471,23 @@ static inline ktime_t netdev_get_tstamp(struct net_device *dev,
 	return hwtstamps->hwtstamp;
 }
 
+DECLARE_STATIC_KEY_FALSE(swtstamp_needed_key);
+
+/* Capture the raw clocksource counter for later conversion by bound sockets. */
+static __always_inline void swtstamp_set(struct sk_buff *skb)
+{
+	static_assert(BIT(SWTSTAMP_CSID_BITS) >= CSID_MAX);
+
+	/* cs_id == CSID_GENERIC (0) denotes an uncaptured counter value. */
+	if (static_branch_unlikely(&swtstamp_needed_key) && !skb->swtstamp.cs_id) {
+		struct system_counterval_t counterval;
+
+		ktime_get_system_counterval(&counterval);
+		skb->swtstamp.cycles = counterval.cycles;
+		skb->swtstamp.cs_id = counterval.cs_id;
+	}
+}
+
 #ifndef CONFIG_PREEMPT_RT
 static inline void netdev_xmit_set_more(bool more)
 {
diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7a14..91d5918a67ab 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -601,6 +601,15 @@ struct xsk_tx_metadata_compl {
 	__u64 *tx_timestamp;
 };
 
+/* Added together must be <= 64 */
+#define SWTSTAMP_CYCLES_BITS 60
+#define SWTSTAMP_CSID_BITS 4
+
+struct skb_swtstamp {
+	u64 cycles	: SWTSTAMP_CYCLES_BITS;
+	u64 cs_id	: SWTSTAMP_CSID_BITS;
+};
+
 /* This data is invariant across clones and lives at
  * the end of the header data, ie. at skb->end.
  */
@@ -888,6 +897,7 @@ enum skb_tstamp_type {
  *	@network_header: Network layer header
  *	@mac_header: Link layer header
  *	@kcov_handle: KCOV remote handle for remote coverage collection
+ *	@swtstamp: clocksource counter and ID captured at RX, zero if not captured
  *	@tail: Tail pointer
  *	@end: End pointer
  *	@head: Head of buffer
@@ -1100,6 +1110,8 @@ struct sk_buff {
 
 	); /* end headers group */
 
+	/* Zeroed by skbuff_clear(), so it must stay before @tail. */
+	struct skb_swtstamp	swtstamp;
 	u16			alloc_cpu;
 
 	/* These elements must be at the end, see alloc_skb() for details.  */
@@ -4548,6 +4560,8 @@ static __always_inline void skb_clear_delivery_time(struct sk_buff *skb)
 
 static inline void skb_clear_tstamp(struct sk_buff *skb)
 {
+	skb->swtstamp = (struct skb_swtstamp){};
+
 	if (skb->tstamp_type)
 		return;
 
diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e415ed..696fbb8ee620 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -2495,6 +2495,16 @@ static inline void net_timestamp_set(struct sk_buff *skb)
 			(SKB)->tstamp = ktime_get_real();	\
 	}							\
 
+#define net_swtstamp_check(COND, SKB)					\
+	do {								\
+		if (static_branch_unlikely(&swtstamp_needed_key) &&	\
+		    (COND))						\
+			swtstamp_set(SKB);				\
+	} while (0)
+
+DEFINE_STATIC_KEY_FALSE(swtstamp_needed_key);
+EXPORT_SYMBOL(swtstamp_needed_key);
+
 bool is_skb_forwardable(const struct net_device *dev, const struct sk_buff *skb)
 {
 	return __is_skb_forwardable(dev, skb, true);
@@ -2651,6 +2661,8 @@ void dev_queue_xmit_nit(struct sk_buff *skb, struct net_device *dev)
 			goto out_unlock;
 
 		net_timestamp_set(skb2);
+		skb2->swtstamp = (struct skb_swtstamp){};
+		swtstamp_set(skb2);
 
 		/* skb->nh should be correctly
 		 * set by sender, so that the second statement is
@@ -5984,6 +5996,7 @@ static int netif_rx_internal(struct sk_buff *skb)
 	int ret;
 
 	net_timestamp_check(READ_ONCE(net_hotdata.tstamp_prequeue), skb);
+	net_swtstamp_check(READ_ONCE(net_hotdata.tstamp_prequeue), skb);
 
 	trace_netif_rx(skb);
 
@@ -6271,6 +6284,7 @@ static int __netif_receive_skb_core(struct sk_buff **pskb, bool pfmemalloc,
 	int ret = NET_RX_DROP;
 	__be16 type;
 
+	net_swtstamp_check(!READ_ONCE(net_hotdata.tstamp_prequeue), skb);
 	net_timestamp_check(!READ_ONCE(net_hotdata.tstamp_prequeue), skb);
 
 	trace_netif_receive_skb(skb);
@@ -6682,6 +6696,7 @@ static int netif_receive_skb_internal(struct sk_buff *skb)
 {
 	int ret;
 
+	net_swtstamp_check(READ_ONCE(net_hotdata.tstamp_prequeue), skb);
 	net_timestamp_check(READ_ONCE(net_hotdata.tstamp_prequeue), skb);
 
 	if (skb_defer_rx_timestamp(skb))
@@ -6711,6 +6726,8 @@ void netif_receive_skb_list_internal(struct list_head *head)
 	LIST_HEAD(sublist);
 
 	list_for_each_entry_safe(skb, next, head, list) {
+		net_swtstamp_check(READ_ONCE(net_hotdata.tstamp_prequeue),
+				   skb);
 		net_timestamp_check(READ_ONCE(net_hotdata.tstamp_prequeue),
 				    skb);
 		skb_list_del_init(skb);
diff --git a/net/core/gro.c b/net/core/gro.c
index c093fe388dfe..90653891f812 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -668,6 +668,7 @@ gro_result_t gro_receive_skb(struct gro_node *gro, struct sk_buff *skb)
 	__skb_mark_napi_id(skb, gro);
 	trace_napi_gro_receive_entry(skb);
 
+	swtstamp_set(skb);
 	skb_gro_reset_offset(skb, 0);
 
 	ret = gro_skb_finish(gro, skb, dev_gro_receive(gro, skb));
@@ -702,6 +703,7 @@ static void napi_reuse_skb(struct napi_struct *napi, struct sk_buff *skb)
 	shinfo->gso_type = 0;
 	shinfo->gso_size = 0;
 	shinfo->hwtstamps.hwtstamp = 0;
+	skb->swtstamp = (struct skb_swtstamp){};
 
 	if (unlikely(skb->slow_gro)) {
 		skb_orphan(skb);
@@ -807,6 +809,7 @@ gro_result_t napi_gro_frags(struct napi_struct *napi)
 
 	trace_napi_gro_frags_entry(skb);
 
+	swtstamp_set(skb);
 	ret = napi_frags_finish(napi, skb, dev_gro_receive(&napi->gro, skb));
 	trace_napi_gro_frags_exit(ret);
 
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index d1fb82f80bc1..5be0a1da78e7 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -1576,6 +1576,7 @@ EXPORT_SYMBOL(napi_consume_skb);
 static void __copy_skb_header(struct sk_buff *new, const struct sk_buff *old)
 {
 	new->tstamp		= old->tstamp;
+	new->swtstamp		= old->swtstamp;
 	/* We do not copy old->sk */
 	new->dev		= old->dev;
 	memcpy(new->cb, old->cb, sizeof(old->cb));

-- 
2.34.1

