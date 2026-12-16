Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447661;
	b=MgIBt6jcPabTvsBdZiNghD/hdvETRWYLDSBXP8ANv+eU0G/ksLrEGEfRiCmPuqxizhQ3
	 Dyihb9g6gmvYXjRJn/TIB8FZJL9uUYpuhXVdB9pyoe4x3sCq5FZPsEX3sLaVdaqsTqaEk
	 5DGpuWASTAz+apiOxXXEq7oWM7BUm6F/f7DYoKB+Z+Dxr28WAXlB8UN8YORz+MhLaVHSo
	 VmwpD9dBkKuONUgzzMRfutTt3JpXxCtVUKcdZ/6mTtK+3V39CE1EIqrF/3HZBnxpcFAjV
	 TJT7gC6beO+eu5hLmYFOHITTGvk6y6mFFNcddk2Qo11FQWpcemxexka3kjcujQPKoMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447661;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4l1JyOuLuS4qIVt8P68ypSUAYAX0IcnAZImPZnskn6M=;
	b=NFbr7eUSvLH85uRttgcXAqSqIc9EdSXZFqhsoAbeu4T/VJrklDwFOGBDZSjzmgHqltES
	 l24ebEaAZFrKhKgr1qFU5prx1NPy+clbliZdzpcrmaiPS+36JuIbrXrC/7uZ3XW0spWCG
	 OzD8Beq2nRUQQkN580Vagr5Hm0apy21H2alNWbzk5efwgZ6fHo2aTbK60HUEA9d5GcfdD
	 Q/Qo4x5qA+cIHMjPHo7rQ7nRhW9qwfbYxlbA2T0V+YrA92CdeBNIvri7AfutySjBZYFog
	 iZasZmRTVBlnR0gZccP4jGY16y92qA8xSvyNJZ99CLIoaHDfW+BwwpvntCxG6Uf4mDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfWnK6Fr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CB6606A31D;
	Wed, 16 Dec 2026 19:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfWnK6Fr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30F451F00936;
	Wed, 16 Dec 2026 19:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447660;
	bh=4l1JyOuLuS4qIVt8P68ypSUAYAX0IcnAZImPZnskn6M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FfWnK6FrNEBit7lW74sj8S+x+ZxhnghbdZ1ogX4un1YEuzWN3JLohA+ilGYsurd4F
	 sFfaPXIFzryYvBrcmeM6C3N3kmkbmP0nTInKJSLatWM4/VFb3/xyO2Fw0Uc1eXDwzP
	 KKKQGjGnDRDmtFbtw7bEXohDbcRKH5mlV0XQRzHRU/3YFfgImEmJ1nuAuJVouuMgF6
	 0zFibXNTliH/l0XFtvKKciEBaGH6ZymaBzrjQqdMTCHT2JWvudCLdegG+mgcXLRRSx
	 kRLUJ6JSimuwhHExCuf7SwuI/tog9LBXRh04bIlWdWXWEQkRcHK4loK6WIOhOxurrf
	 zAlTK4/6ZngdA==
Subject: Re: [PATCH net-next v12 1/4] net/sched: sch_fq_pie: add per-flow
 statistics via class ops
From: netdev-bot+sashiko@kernel.org
To: hemendranaik@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, jiri@resnulli.us,
 jhs@mojatatu.com, shuah@kernel.org, donald.hunter@gmail.com, ast@fiberby.net,
 toke@redhat.com, liuhangbin@kylinos.cn, j.koeppeler@tu-berlin.de,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 vishy0777@gmail.com, tahiliani@nitk.edu.in
Date: Wed, 16 Dec 2026 19:00:58 +0000
Message-ID: <179744765875.3136.2720609977445948757@kernel.org>
In-Reply-To: <20261215185434.389210-2-hemendranaik@gmail.com>
References: <20261215185434.389210-2-hemendranaik@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net/sched: sch_fq_pie: unclamped prob shift wraps in class
  stats
- [Medium] net/sched: sch_fq_pie: non-extensible inline tc_fq_pie_xstats
  UAPI layout
- [Low] fq_pie now has a non-NULL cl_ops.
- [Low] The uAPI header comments for struct tc_fq_pie_xstats
  (include/uapi/linux/pkt_sched.h) describe all nine qdisc counters and…
- [Low] With the maximum flow count, the last flow is dumped under the
  qdisc's own handle instead of a class handle.
- [Low] fq_pie_dump_class_stats() reads related per-flow state one field
  at a time with READ_ONCE() and without the qdisc tree lock: qlen,…
- [Low] net/sched: sch_fq_pie: unmarked data race on flowchain.next in
  fq_pie_walk()

--

net/sched: sch_fq_pie: add per-flow statistics via class ops

This commit adds class ops to fq_pie so that 'tc -s class show' reports
per-flow PIE state (prob, delay, deficit, avg_dq_rate). It extends struct
tc_fq_pie_xstats with a type discriminator and a tc_fq_pie_cl_stats member.
It also converts the per-flow deficit, qlen and backlog updates to
WRITE_ONCE().

> diff --git a/include/uapi/linux/pkt_sched.h b/include/uapi/linux/pkt_sched.h
> index 490efd2885267..257c78013e124 100644
> --- a/include/uapi/linux/pkt_sched.h
> +++ b/include/uapi/linux/pkt_sched.h

[ ... ]

> @@ -963,6 +978,10 @@ struct tc_fq_pie_xstats {
>  	__u32 new_flows_len;	/* count of flows in new list */
>  	__u32 old_flows_len;	/* count of flows in old list */
>  	__u32 memory_usage;	/* total memory across all queues */
> +	__u32 type;		/* TCA_FQ_PIE_XSTATS_QDISC (0)
> +				 * or TCA_FQ_PIE_XSTATS_CLASS (1)
> +				 */
> +	struct tc_fq_pie_cl_stats class_stats;
>  };

[Severity: Medium]
Is appending type and class_stats after the existing counters the
layout we want to freeze in uAPI?

Before this patch tc_fq_pie_xstats was nine __u32 qdisc counters, 36
bytes. fq_pie_dump_stats() and fq_pie_dump_class_stats() now both send
sizeof(struct tc_fq_pie_xstats), which is 64 bytes.

A qdisc dump carries 28 trailing bytes that are always zero. Each class
dump carries 36 leading bytes that are always zero, plus the
discriminator, in front of 24 bytes of real per-flow data. That is
repeated for every active flow, and there can be up to 65536 of them.

The two halves also cannot grow independently. A new qdisc counter
cannot go next to the existing ones without moving type and
class_stats. If it is appended after class_stats instead, the qdisc
counters end up split across the struct, and tc_fq_pie_cl_stats can
then never gain a field without shifting it.

Any consumer other than iproute2 that expects the qdisc payload to be
exactly the old 36 bytes will now see a different size. The commit
message only discusses iproute2.

tc_fq_codel_xstats put type at offset 0 with a union of qdisc and
class stats behind it from the start, which fq_pie can no longer do.
The netlink guidelines also discourage new binary structs in
attributes. sch_cake reports its qdisc and class stats as nested
attributes inside TCA_STATS_APP, which lets either side grow without
breaking the other.

Could the per-flow stats be emitted that way, or at least as a payload
that does not carry the zeroed qdisc counters? The later tc.yaml patch
describes the same flat layout, and once this is released it cannot
be changed.

[Severity: Low]
The comments in struct tc_fq_pie_xstats still describe packets_in,
memory_usage and the other qdisc counters as if every message carries
them. Is that still accurate now that each dump path zero-fills half of
the struct?

fq_pie_dump_class_stats() memsets xstats and fills in only type and
class_stats. A class message therefore reports packets_in ("total number
of packets enqueued") and memory_usage ("total memory across all queues")
as 0.

fq_pie_dump_stats() leaves class_stats zeroed, so in a qdisc message
prob, delay and deficit read as 0. Those zeros look like real readings.

Could the header comments say which fields are valid for which type?

The later patch "Documentation/netlink/specs: tc: describe fq_pie per-flow
class stats" adds "(qdisc dumps only)" and "(class dumps only)" to the
YAML spec. At the end of the series the C uAPI header still has the old
comments, and this layout becomes permanent uAPI once it is released.

>  
>  /* CBS */
> diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
> index a5e2a83efb679..15605155207cd 100644
> --- a/net/sched/sch_fq_pie.c
> +++ b/net/sched/sch_fq_pie.c

[ ... ]

> @@ -565,7 +569,91 @@ static void fq_pie_destroy(struct Qdisc *sch)
>  	kvfree(q->flows);
>  }
>  

[ ... ]

> +static int fq_pie_dump_class(struct Qdisc *sch, unsigned long cl,
> +			     struct sk_buff *skb, struct tcmsg *tcm)
> +{
> +	tcm->tcm_handle |= TC_H_MIN(cl);

[Severity: Low]
What happens to the last flow when flows_cnt is at its maximum?

fq_pie_change() accepts flows_cnt up to 65536:

    if (!q->flows_cnt || q->flows_cnt > 65536) {

fq_pie_walk() passes i + 1 as the class, so flow index 65535 gets
cl = 0x10000. fq_pie_dump_class_stats() accepts it (idx = 65535 is less
than flows_cnt) and emits valid per-flow xstats. TC_H_MIN(0x10000) is 0,
though.

tc_fill_tclass() has already set tcm->tcm_handle = q->handle. Doesn't
that mean this flow is dumped as <major>:0, the same handle as the parent
qdisc, so userspace can't tell the two apart?

fq_codel has the same pattern, but for fq_pie this is new with this
patch.

> +	return 0;
> +}
> +
> +static int fq_pie_dump_class_stats(struct Qdisc *sch, unsigned long cl,
> +				   struct gnet_dump *d)
> +{
> +	struct fq_pie_sched_data *q = qdisc_priv(sch);
> +	struct gnet_stats_queue qs = { 0 };
> +	struct tc_fq_pie_xstats xstats;
> +	u32 idx = cl - 1;
> +
> +	if (idx < q->flows_cnt) {
> +		const struct fq_pie_flow *flow = &q->flows[idx];
> +
> +		memset(&xstats, 0, sizeof(xstats));
> +		xstats.type = TCA_FQ_PIE_XSTATS_CLASS;
> +		xstats.class_stats.prob =
> +			READ_ONCE(flow->vars.prob) << BITS_PER_BYTE;
> +		xstats.class_stats.delay =
> +			div_u64(PSCHED_TICKS2NS(READ_ONCE(flow->vars.qdelay)),
> +				NSEC_PER_USEC);
> +		xstats.class_stats.deficit = READ_ONCE(flow->deficit);

[Severity: Medium]
Can the exported prob wrap for a heavily congested flow?

MAX_PROB is U64_MAX >> BITS_PER_BYTE, so 100% drop probability uses
only the low 56 bits of vars.prob. pie_calculate_probability() does
not keep vars->prob at or below MAX_PROB. Its overflow guard only
catches a full 64-bit wraparound:

    if (delta > 0) {
        /* prevent overflow */
        if (vars->prob < oldprob) {
            WRITE_ONCE(vars->prob, MAX_PROB);

Under sustained congestion, positive delta steps can push
flow->vars.prob past MAX_PROB, anywhere up to U64_MAX. pie_drop_early()
compares against a 56-bit random value, so such a flow is dropped
with certainty.

fq_pie_dump_class_stats() shifts the raw value left by BITS_PER_BYTE
without clamping, so everything above bit 55 is lost. For example,
MAX_PROB + 1 becomes 0 after the shift. A flow that is dropping every
packet can then be reported with a probability near zero. That is
exactly the situation the new per-flow stats are meant to diagnose.

The avg_dq_rate export a few lines below already saturates with
min_t(). Would clamping prob the same way be appropriate, for example:

    min_t(u64, READ_ONCE(flow->vars.prob), MAX_PROB) << BITS_PER_BYTE

Or would you rather make pie_calculate_probability() keep the stored
value at or below MAX_PROB, which would also cover sch_pie?

sch_pie's pie_dump_stats() does the same unclamped shift, so this is
inherited. fq_pie is where the per-flow value becomes visible.

[ ... ]

> +		qs.qlen    = READ_ONCE(flow->qlen);
> +		qs.backlog = READ_ONCE(flow->backlog);
> +	}

[Severity: Low]
Can this return an inconsistent snapshot of the flow?

tc_fill_tclass() calls cl_ops->dump_stats with only RTNL held. It passes
NULL as the lock to gnet_stats_start_copy_compat(). The writers run under
the qdisc root lock:

fq_pie_qdisc_dequeue()
    WRITE_ONCE(flow->qlen, flow->qlen - 1);
    WRITE_ONCE(flow->deficit, flow->deficit - pkt_len);
    WRITE_ONCE(flow->backlog, flow->backlog - pkt_len);

fq_pie_timer()->pie_calculate_probability() updates prob and qdelay.
fq_pie_qdisc_enqueue() re-initialises qlen and backlog with several
separate stores.

A class dump that races with traffic could see qlen decremented but
backlog not yet updated. It could also see prob and delay from different
timer rounds.

On 32-bit, READ_ONCE() of the u64 flow->vars.prob is two 32-bit loads,
so it can tear against the timer's update.

fq_pie_dump_stats() in the same file takes sch_tree_lock(), and
fq_codel_dump_class_stats() takes it around its per-flow walk. Would
taking sch_tree_lock() only while copying this one flow give a coherent
snapshot?

The lockless READ_ONCE() of the u64 prob also appears in sch_pie's
pie_dump_stats(), so the tearing pattern itself is not unique to this
patch.

[ ... ]

> +static const struct Qdisc_class_ops fq_pie_class_ops = {
> +	.leaf		=	fq_pie_leaf,
> +	.find		=	fq_pie_find,
> +	.dump		=	fq_pie_dump_class,
> +	.dump_stats	=	fq_pie_dump_class_stats,
> +	.walk		=	fq_pie_walk,
> +};

[Severity: Low]
With a non-NULL cl_ops, operations that already failed now return a
different errno and extack, and the commit message doesn't mention this.
Is that intended?

Attaching a child qdisc under an fq_pie class goes through qdisc_leaf().
An example is "tc qdisc add dev X parent 2:1 ..." where 2: is fq_pie.

This used to fail with -EOPNOTSUPP "Parent qdisc is not classful".
Because fq_pie_find() always returns 0, it now fails here instead:

net/sched/sch_api.c:qdisc_leaf() {
    ...
	cl = cops->find(p, classid);

	if (cl == 0) {
		NL_SET_ERR_MSG(extack, "Specified class not found");
		return ERR_PTR(-ENOENT);
	}
    ...
}

Adding a filter with parent 2: goes through __tcf_qdisc_find(). This
used to fail with -EINVAL "Qdisc not classful". It now gets past the
!cops check and fails with -EOPNOTSUPP "Class doesn't support blocks",
because .tcf_block is NULL.

There is also the existing external classifier code:

- fq_pie_init() still calls tcf_block_get(&q->block, &q->filter_list,
  ...).
- fq_pie_classify() checks q->filter_list and maps TC_H_MIN(res.classid)
  onto flows 1..flows_cnt.

Without .tcf_block, .bind_tcf and .unbind_tcf, no filter can ever attach,
so that branch stays unreachable. That is the case even though
fq_pie_walk() now emits exactly the class ids a filter would return.

fq_codel uses the same find and leaf stubs, but it also implements
tcf_block, bind_tcf and unbind_tcf. Could those callbacks be added here?
Note that register_qdisc() requires bind_tcf and unbind_tcf whenever
tcf_block is set.

Alternatively, could the dead filter plumbing be removed and the errno
change documented in the commit message?

>  static struct Qdisc_ops fq_pie_qdisc_ops __read_mostly = {
> +	.cl_ops		= &fq_pie_class_ops,
>  	.id		= "fq_pie",

[ ... ]

> @@ -565,7 +569,91 @@ static void fq_pie_destroy(struct Qdisc *sch)
>  	kvfree(q->flows);
>  }
>  
> +static struct Qdisc *fq_pie_leaf(struct Qdisc *sch, unsigned long arg)
> +{
> +	return NULL;
> +}
> +
> +static unsigned long fq_pie_find(struct Qdisc *sch, u32 classid)
> +{
> +	return 0;
> +}
> +
> +static int fq_pie_dump_class(struct Qdisc *sch, unsigned long cl,
> +			     struct sk_buff *skb, struct tcmsg *tcm)
> +{
> +	tcm->tcm_handle |= TC_H_MIN(cl);
> +	return 0;
> +}
> +
> +static int fq_pie_dump_class_stats(struct Qdisc *sch, unsigned long cl,
> +				   struct gnet_dump *d)
> +{
> +	struct fq_pie_sched_data *q = qdisc_priv(sch);
> +	struct gnet_stats_queue qs = { 0 };
> +	struct tc_fq_pie_xstats xstats;
> +	u32 idx = cl - 1;
> +
> +	if (idx < q->flows_cnt) {
> +		const struct fq_pie_flow *flow = &q->flows[idx];
> +
> +		memset(&xstats, 0, sizeof(xstats));
> +		xstats.type = TCA_FQ_PIE_XSTATS_CLASS;
> +		xstats.class_stats.prob =
> +			READ_ONCE(flow->vars.prob) << BITS_PER_BYTE;
> +		xstats.class_stats.delay =
> +			div_u64(PSCHED_TICKS2NS(READ_ONCE(flow->vars.qdelay)),
> +				NSEC_PER_USEC);
> +		xstats.class_stats.deficit = READ_ONCE(flow->deficit);
> +		xstats.class_stats.dq_rate_estimating =
> +			READ_ONCE(q->p_params.dq_rate_estimator);
> +
> +		if (xstats.class_stats.dq_rate_estimating) {
> +			xstats.class_stats.avg_dq_rate =
> +				min_t(u64,
> +				      ((u64)READ_ONCE(flow->vars.avg_dq_rate) *
> +				       PSCHED_TICKS_PER_SEC) >> PIE_SCALE,
> +				      U32_MAX);
> +		}
> +
> +		qs.qlen    = READ_ONCE(flow->qlen);
> +		qs.backlog = READ_ONCE(flow->backlog);
> +	}
> +	if (gnet_stats_copy_queue(d, NULL, &qs, qs.qlen) < 0)
> +		return -1;
> +	if (idx < q->flows_cnt)
> +		return gnet_stats_copy_app(d, &xstats, sizeof(xstats));
> +	return 0;
> +}
> +
> +static void fq_pie_walk(struct Qdisc *sch, struct qdisc_walker *arg)
> +{
> +	struct fq_pie_sched_data *q = qdisc_priv(sch);
> +	unsigned int i;
> +
> +	if (arg->stop)
> +		return;
> +
> +	for (i = 0; i < q->flows_cnt; i++) {
> +		if (list_empty(&q->flows[i].flowchain)) {
> +			arg->count++;
> +			continue;
> +		}
> +		if (!tc_qdisc_stats_dump(sch, i + 1, arg))
> +			break;
> +	}
> +}
> +
> +static const struct Qdisc_class_ops fq_pie_class_ops = {
> +	.leaf		=	fq_pie_leaf,
> +	.find		=	fq_pie_find,
> +	.dump		=	fq_pie_dump_class,
> +	.dump_stats	=	fq_pie_dump_class_stats,
> +	.walk		=	fq_pie_walk,
> +};
> +
>  static struct Qdisc_ops fq_pie_qdisc_ops __read_mostly = {
> +	.cl_ops		= &fq_pie_class_ops,
>  	.id		= "fq_pie",
>  	.priv_size	= sizeof(struct fq_pie_sched_data),
>  	.enqueue	= fq_pie_qdisc_enqueue,

[Severity: Low]
Is the list_empty() check here safe against the datapath?

fq_pie_walk() is called from tc_dump_tclass() with only RTNL held, and
it never takes sch_tree_lock() before testing q->flows[i].flowchain.
list_empty() reads head->next with READ_ONCE(), but the writers are
not marked.

fq_pie_qdisc_enqueue() calls list_add_tail() on sel_flow->flowchain.
fq_pie_qdisc_dequeue() calls list_move_tail() on flow->flowchain. Both
run under the qdisc root lock and both end up in __list_add(), which
stores the new entry's next pointer with a plain assignment:

    next->prev = new;
    new->next = next;
    new->prev = prev;
    WRITE_ONCE(prev->next, new);

Only prev->next is annotated. The store to the flow's own
flowchain.next therefore races with the lockless READ_ONCE() in the
walk. KCSAN will flag this when CONFIG_KCSAN_ASSUME_PLAIN_WRITES_ATOMIC
is disabled, and the compiler is in principle free to tear the store.

The functional effect is small. A dump that races with traffic can
skip a flow that just became active, or list one that just went idle.
But this patch already converts deficit, qlen and backlog to
WRITE_ONCE() so that the lockless class dump is race-annotated, and
this access is left out.

Would it be acceptable to take sch_tree_lock() just around the
list_empty() test? Or to annotate it with data_race() plus a comment
saying a stale answer is fine? Holding the lock across the whole walk
would not work if dump_stats is changed to take it too.

fq_codel_walk() has the same lockless check, so the pattern is not new
to the tree, but it is new for fq_pie.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215185434.389210-1-hemendranaik%40gmail.com
