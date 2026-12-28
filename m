Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465506;
	b=3EXzpzzuPpNvoPTfAGx7AIPlhmn3RRHJgIUzpWv9ezaTeOjv5HrTeRcGduPtO6seBYO+
	 TBnxJYJUvH9up2pDj3H+1JD7DpJdu4CvhZIiayZKAqOuAk8FsOW8NRHl/WpkO8S7G4kZo
	 06XpXp5MD/m9D7xxxyw1PSqPQANXPbRJp5yq/b8FB+7w2eEP8dvPZBVatDB+WSleK/jkW
	 RAKgkpvFKtJCezTSVKnOXwIs4lYPdoKq8ohD14rP/4hGowcTxGn+HV2rjXe/asFIQH+IT
	 /fvY0C95LN1IbAQ5hJZRz7e5io6dA51Lag7P9wrYxQTNu9lv6aThZ1E2AnK0W6jq+Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465506;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cXYo+GSayWiiM6x6CSMt0FMbeeWOk7lYSf5IJDW8mCo=;
	b=eRa3DweSLsBxAOUhLUK/RjQBVbmrYsxBwzavRn+2zzJ1mGl4oBN9rkCn84sTTfZET4+0
	 utq5p/UzkjyaSPzlHeCt7uuStVtHNbXXKEdnYGf46ufubat06C2URlOFpjEyBQP5rg7wO
	 QOBc7Xzz+50O1m8rdWDQIUyvL65S4IWLkmMKvw9jWP0Lcaa4LKz6akgSMBg0Vy0YoIXf2
	 JJjP5Hvp9Avd6em212rcqwDw8j94f9oyjuS0cwWUnbCtI9/jN12Hlnvh8Lh7NKCUu5XPk
	 wMp8liW4zQl0IGOcZgeuVkKY3J1flkq859veyHL6BYzEtB4HXUVTf7MqgpyusspsICg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNRYr4xU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C3A606A31F;
	Mon, 28 Dec 2026 13:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNRYr4xU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B84641F000D9;
	Mon, 28 Dec 2026 13:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798465505;
	bh=cXYo+GSayWiiM6x6CSMt0FMbeeWOk7lYSf5IJDW8mCo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KNRYr4xUW03w3Md0qlnAKCj62nzRNgWZRN80qEjLreFuDJBU4sJQpmIBYCnc/pz1R
	 YFLCnUKOFSzRy1PWn4hJvkA9Gy3kL303jZHTpoxWJPeRJRSePa1Ijr2Nvr8EhfuEhY
	 z8p6RdXgFLj9u7L2pz8EXcj5S2tDJxK/KXysUSmT9Zk9iHFpKpjG1OsxAgkmu/xBMN
	 6y/VbCrmlfbc1PCBqGm3kpdcrmD/YFCrx7ata/WPqIO4Cgz2ecBE17v+Ftr21I6JWv
	 HCGuxgHdI/CsOyN8ABSFhFez8AHu972KYwD3K5j3FSnBVKPli4pnHsOcilfVp1JZ88
	 3RgQ49ro7RreQ==
Subject: Re: [PATCH net v2 1/2] net/sched: sch_qfq: handle reentrant
 qlen_notify in qfq_dequeue()
From: netdev-bot+sashiko@kernel.org
To: pikaball@foxmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, victor@mojatatu.com, shuah@kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Jeremy.Jean@oss.cyber.gouv.fr
Date: Mon, 28 Dec 2026 13:45:04 +0000
Message-ID: <179846550423.179043.13702287091652821855@kernel.org>
In-Reply-To: <tencent_C7DE5AEC3BAA62AC7268FD4E1B5854891F0A@qq.com>
References: <tencent_C7DE5AEC3BAA62AC7268FD4E1B5854891F0A@qq.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: qfq_dequeue() reaches the child's
  ->peek() a third time, and that call is not revalidated.
- [Medium] The new retry checks in qfq_dequeue()
  (net/sched/sch_qfq.c:1122 and 1166) ignore the skb returned by…

Pre-existing issues:
- [Low] Retained only because requires_validation is set; the baseline
  decision is false because this is a low-severity pre-existing comment…

--

net/sched: sch_qfq: handle reentrant qlen_notify in qfq_dequeue()

A child qdisc can drop its last packet during ->peek() and synchronously
re-enter qfq_qlen_notify(), which leaves qfq_dequeue() with a stale
in_serv_agg pointer. This patch reloads q->in_serv_agg and retries when the
in-service aggregate changes or the peeked class becomes inactive across
qfq_peek_skb(). It also returns NULL when qfq_choose_next_agg() finds no
aggregate to serve.

Link: https://lore.kernel.org/r/tencent_2E5E2B621ACC42565CE3B660BF47D5777505@qq.com

> diff --git a/net/sched/sch_qfq.c b/net/sched/sch_qfq.c
> index 3e2b40bea6686..ae784e2d28feb 100644
> --- a/net/sched/sch_qfq.c
> +++ b/net/sched/sch_qfq.c
> @@ -1104,17 +1104,24 @@ static void qfq_schedule_agg(struct qfq_sched *q, struct qfq_aggregate *agg);
>  static struct sk_buff *qfq_dequeue(struct Qdisc *sch)
>  {
>  	struct qfq_sched *q = qdisc_priv(sch);
> -	struct qfq_aggregate *in_serv_agg = q->in_serv_agg;
> +	struct qfq_aggregate *in_serv_agg;
>  	struct qfq_class *cl;
> -	struct sk_buff *skb = NULL;
> +	struct sk_buff *skb;
>  	/* next-packet len, 0 means no more active classes in in-service agg */
> -	unsigned int len = 0;
> +	unsigned int len;

[Severity: Low]
This isn't a bug introduced by this patch, but is the comment on len in
qfq_dequeue() (net/sched/sch_qfq.c) accurate?

qfq_peek_skb() only writes *len when the child returns an skb:

	if (skb == NULL)
		qdisc_warn_nonwc("qfq_dequeue", (*cl)->qdisc);
	else
		*len = qdisc_pkt_len(skb);

If the head class has a netem child with a pending delay, ->peek() returns
NULL while packets are still queued. len then stays 0 with the class still
active.

Could the comment say that 0 means either no active class, or no packet
currently available from the head class?

>  
> +retry:
> +	in_serv_agg = q->in_serv_agg;
>  	if (in_serv_agg == NULL)
>  		return NULL;
>  
> -	if (!list_empty(&in_serv_agg->active))
> +	len = 0;
> +	skb = NULL;
> +	if (!list_empty(&in_serv_agg->active)) {
>  		skb = qfq_peek_skb(in_serv_agg, &cl, &len);
> +		if (q->in_serv_agg != in_serv_agg || !cl_is_active(cl))
> +			goto retry;

[Severity: Medium]
Can this retry in qfq_dequeue() (net/sched/sch_qfq.c) strand a packet when
qfq_peek_skb() returned a valid skb but the class was deactivated during that
same peek? The second retry check, after qfq_choose_next_agg(), has the same
pattern.

This looks possible when a qfq qdisc is the child of another qfq class, for
example:

  outer qfq class 1:1 -> inner qfq class 2:1 -> netem -> a child qdisc that
  rejects some packets

With skb1 and skb2 queued, and skb2 becoming due between two netem peeks:

outer qfq_dequeue()
  qfq_peek_skb()
    qdisc_peek_dequeued(inner)
      inner qfq_dequeue()
        qdisc_qlen_dec(sch)               inner qlen 2 -> 1
        agg_dequeue()                     takes skb1
          qdisc_peek_len(netem)           skb2 is due and is rejected
            qdisc_tree_reduce_backlog()   inner qlen 1 -> 0
              outer qfq_qlen_notify()     class 1:1 is deactivated
      skb1 is stored in gso_skb, inner qlen goes back to 1

The outer qfq_dequeue() now has a non-NULL skb and an inactive class, so it
jumps to retry. skb1 stays in the inner qdisc's gso_skb and is still counted
in sch->q.qlen, but class 1:1 is on no active list.

Would skb1 then be stuck until another packet arrives for that class, or the
qdisc is reset or destroyed? Before this patch it was delivered whenever the
aggregate had enough budget.

If other aggregates drain first, can this also trigger the new
DEBUG_NET_WARN_ON_ONCE(sch->q.qlen), since qlen is still non-zero with no
aggregate to choose?

This was traced from the code and not reproduced.

Could the non-NULL skb be delivered, or the class re-activated, instead of
retrying unconditionally? Another option might be for qfq to avoid reporting
an empty queue to its parent while it is still returning a packet.

> +	}
>  
>  	/*
>  	 * If there are no active classes in the in-service aggregate,
> @@ -1151,7 +1158,13 @@ static struct sk_buff *qfq_dequeue(struct Qdisc *sch)
>  		 * choose the new aggregate to serve.
>  		 */
>  		in_serv_agg = q->in_serv_agg = qfq_choose_next_agg(q);
> +		if (!in_serv_agg) {
> +			DEBUG_NET_WARN_ON_ONCE(sch->q.qlen);
> +			return NULL;
> +		}
>  		skb = qfq_peek_skb(in_serv_agg, &cl, &len);
> +		if (q->in_serv_agg != in_serv_agg || !cl_is_active(cl))
> +			goto retry;
>  	}
>  	if (!skb)
>  		return NULL;

[Severity: High]
Is there a third child ->peek() on this path that still needs the same
re-check? Just below this hunk, qfq_dequeue() calls agg_dequeue()
(net/sched/sch_qfq.c), which does:

	if (cl->qdisc->q.qlen == 0) /* no more packets, remove from list */
		list_del_init(&cl->alist);
	else if (cl->deficit < qdisc_peek_len(cl->qdisc)) {
		cl->deficit += agg->lmax;
		list_move_tail(&cl->alist, &agg->active);
	}

qdisc_peek_len() calls sch->ops->peek(sch), so it can re-enter the same way:

qdisc_peek_len()
  child ->peek()
    qdisc_tree_reduce_backlog()
      qfq_qlen_notify()
        qfq_deactivate_class()
          qfq_deactivate_agg()

If that peek deactivates the class and its aggregate but still returns a
packet, can list_move_tail() put the class back on an aggregate that is
neither in service nor in any group slot?

A nested qfq child looks able to do this, for example:

  outer qfq class 1:1 -> inner qfq class 2:1 -> netem delay -> bfifo with a
  small limit

where P1 and P2 fit the bfifo limit and P3 does not:

  - P1 is already in the inner qfq's gso_skb and P2 is in netem's gso_skb, so
    the guarded qfq_peek_skb() returns P1 and both new checks pass

  - the outer agg_dequeue() takes P1 and peeks the inner qfq

  - the inner qfq_dequeue() runs qdisc_qlen_dec(), taking its qlen from 2 to
    1, and its own agg_dequeue() takes P2 and peeks netem

  - P3 is now due and bfifo rejects it, so netem calls
    qdisc_tree_reduce_backlog(), the inner qlen goes from 1 to 0, and outer
    class 1:1 is deactivated

  - the inner qfq still returns P2, so qdisc_peek_len() is non-zero, and if
    the deficit is smaller, class 1:1 is re-linked

After that, qfq_enqueue() sees cl_is_active(cl) and returns early, so the
aggregate is never rescheduled and the class stalls.

A later class deletion or qdisc reset would then reach:

qfq_deactivate_agg()
  qfq_slot_remove()
    hlist_del(&agg->next)

with LIST_POISON2 or a NULL pprev. Isn't that the same kind of fault the
commit message describes?

With a single-level netem child, qdisc_peek_len() returns 0 and the class is
not re-linked. However, qfq_deactivate_agg() has already run
charge_actual_service() by then, and qfq_dequeue() afterwards does this on
the stale pointer:

		in_serv_agg->budget -= len;

Does the delivered packet's service go unaccounted in that case?

The peek in agg_dequeue() predates this patch, but it is on the
qfq_dequeue() path this patch sets out to fix. This was traced from the code
and not reproduced.

Could agg_dequeue() do the peek first, then re-check cl_is_active(cl) and
that the aggregate is still in service before re-linking? If the child still
holds a peeked packet, the class would need to be properly re-activated, and
the delivered packet would need to be charged before the aggregate can be
deactivated.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A%40qq.com
