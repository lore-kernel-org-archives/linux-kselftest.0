Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504679;
	b=HchMkMNdB5R6dN43aZdncM7d0PAInMoMXCBdb31s/x/VKgUkD9tJPb7UL6mILuprtaDA
	 LOUxXfK9yoe53j+Nzslktjyww+Mx9SaOEzDxUGLMUs6+ZFVc6WmBZb5RpjDd21hBTmHN8
	 4KPDUlhv9WqMJAgkzDmbSV64xff2QgAgUf0ftfY8Wae2p1aCVIUT1lERbL/NSBu/JhtF2
	 K3BvLxgc7YPxc2wW0KrGZiBTlAEqJ70m7m8sVhRI4oA6P6t9EEqubg1G1xXkjCgayVuEP
	 HlgqimxOlIKADD+2SBqCtwJ1Kox+FmTQFyPZvNX0hzbbY0zIjqEK02ypL5Z/M1havWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504679;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=btbojqlDamWwI5FLzM7YQsYJ5c1WNlbtEO14Mn4nocQ=;
	b=FeiOFxEa2ze/tVqn/dCTpsHINYCqG78iYJt8vGxHEOL8f5xI/GVcTGL1scNo3Y0nN6dN
	 WxzOijMjV8q7XebbXDn8eqey1JYPzDGsWaa7wpHgNWh1jOpDkPIT1Z/vW7DlJ59LvjNHz
	 NzhQrnOHuMQOzNSE0wDD0W15LdFm/8sNfoBz6hC/0blKCluNbuNFUXCgHU55rJfzTwwL/
	 a3enybi800dEgVFs708BXH2e1qO5LWNVE3uS2+2k0fpyu6qSMUEJn5nJ5KJVDhXQXMIls
	 IYfdWRvLOEXjKYsRFa5w8st50mNd72rWIh0tGrTGE56TGu8hDlPsC++oc54pMeOyFag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ciQlxpuu;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F6mfAJ7E;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD851606A681
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 10:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD851606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ciQlxpuu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F6mfAJ7E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797504677;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=btbojqlDamWwI5FLzM7YQsYJ5c1WNlbtEO14Mn4nocQ=;
	b=ciQlxpuuMNelVrdCpUi9ZwGaZz9H0Tg2zJcbuabari7Z5Uz7zQFBES/19zn0l4REUaIV6e
	XLGOWbIxkqFfsICo7I1KZ7Mu+0QJi+gitX3PU8ZBZCr6GpVgDihTaZePvfKl3iUX2CnOrJ
	X7ltHEQDuiDyvARAwChIqnMunfDpHII=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-207-0iRjvaM5NH-mKLkWnzYkGQ-1; Thu, 17 Dec 2026 10:51:16 +0000
X-MC-Unique: 0iRjvaM5NH-mKLkWnzYkGQ-1
X-Mimecast-MFC-AGG-ID: 0iRjvaM5NH-mKLkWnzYkGQ_1797504675
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc0743d26bso5453295e9.3
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 02:51:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797504675; x=1798109475; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=btbojqlDamWwI5FLzM7YQsYJ5c1WNlbtEO14Mn4nocQ=;
        b=F6mfAJ7EzhX84Db9hfVcMlzs8bKyExRyaNlVINieK7+KF4ENfqdor9WgquIWtmHl5x
         n2Fww5U6hEFOZmwvDadWwn7IajKXNB47XoiHdtY8J67rcMEP8m97TrrwVV1waW2HUeuA
         L2aDJ488uY7/LJeI9Ow+zfSY1N8HZaxLDVE3tK2U8tEcoe6MxNyY1coo6Dx1s5zuIQdN
         Ur8dOdcACK7cUtmSPoPOMDXhbrrIepWoZ8w5PbPc0iYQYY35LBtFhX/dEPMZcSTNk3wu
         F2hwyW+7YF1JEn8Xzrv7lOLhEMiADzRBrp7Jv34+EZIcnM6D2fKh9wTRlROGGQkYpYtd
         y8sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504675; x=1798109475;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btbojqlDamWwI5FLzM7YQsYJ5c1WNlbtEO14Mn4nocQ=;
        b=tKhfAWGNmB4iXbOR5pSckF9ie9CtNYOfdYRjfvfUeF4CZ0dG5Q3R2B+1TTHeKnOabi
         zdE9Ofb7b4o9cEs2C8cGjosxIMJMvWwaoi9/UfolgkyStgKX7pDNYv+58X3cmAVnWWBE
         rjoIMe63f1yBpfetNQJzpAA0RvvpbZdfwHsJdE7TiQEwqeKfk0xbnj1Pq5i2R2pWpTXM
         9zlayIvzxRj31yCna7n5Rl7Cjya8J7Vj9wrAUKO5NCEQgHYBqkb05dDHZtRD0oT8X6tX
         3uO2q+hG7aNfuD8/Z8tlvxzPdTTQgPFyCQ7yxnRHiQaGEn3KplM/kvBfIByUCEQA7NLk
         6Zhg==
X-Forwarded-Encrypted: i=1; AL+hErGPwlYLhzYCAxiNOsuY/xgejF9P7o+D1T1XhHc+/Rg7fb8j2CBFgLO3q2rnadHXNMMaCsBQQu4sAYrWo7exms8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6fOuQ2VRRWXB7UAdMOkqUPTgLTINpWRFEuLM8uREa2MSoVTt9
	kHBII87qqP+IkhXQnblvPVkSkgZwCose20cfrVp83vGyA9MUves78uuBof5t7uLTRszbX6m69NU
	WwcY0E8FeBrWHqtRIcBmWWEyGUZxvsFYtYgC6iYQgicKM59+wSuc5BmmrF2zBqXPqha32TA==
X-Gm-Gg: AZFdTZfrDCJjBoOBkA9c3vQgOKmjW7XIJvmMqvOGtxTMG6ai0uS5WXqmuYiGeTwHC+J
	bEabcBn07qN9u+3mAq3dCo5xvL+wjZP6/7T6CIjpq1y947Jb2ME3THnROVHmfMqVbcphYxG7TlM
	Dp9DC6Swt41clZRx1EdegromE94XBdxwvLdlX1CVSUS9caH0FXNqHDJubl00k+s8VX27UhKezH7
	7fV85qL3KlTgShlJGvI7dq6yDK7y8wdLVaL2DO6fM0gplik3lof3fxszEvocdLml17EZKaeKXQf
	fNLo/wl5G6zl06DxENCgiUCW3jkg2WPuEDPr9F1rOw+vytwWS0GxHu7X5OZKpNOsmKoAZkvqoLC
	tXL+xYewE1ry26oc7zaNKKYp3/FOc/jPwldn56CZLVxyyQj6U/l4Tws+XIxsq55/Qox55txEfvZ
	ZmmiEJpX76bDiCig==
X-Received: by 2002:a05:600c:8b6d:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bd9e0eaa05mr21730005e9.35.1797504672434;
        Thu, 17 Dec 2026 02:51:12 -0800 (PST)
X-Received: by 2002:a05:600c:8b6d:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bd9e0eaa05mr21729505e9.35.1797504671937;
        Thu, 17 Dec 2026 02:51:11 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm295599385e9.15.2026.12.17.02.51.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:51:10 -0800 (PST)
Date: Thu, 17 Dec 2026 11:51:07 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
	will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 01/58] rtmutex: Pass a deadline donor change down the
 chain
Message-ID: <ayO-mwcdEeex7ks0@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <fa8684fcfdd77cf35bdf3feb86ac5687a76535e3.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayFAVM6krV5w6oDw@jlelli-thinkpadt14gen4.remote.csb>
 <fd14cc3f-67ec-4714-a9b1-034b28a6daf9@efficios.com>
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
Content-Disposition: inline
In-Reply-To: <fd14cc3f-67ec-4714-a9b1-034b28a6daf9@efficios.com>

Hello,

On 16/12/26 17:20, Mathieu Desnoyers wrote:

...

> The next version carries your patch as 01, in place of mine, with you
> as its author. Can I add your Signed-off-by? Here is the changelog I
> wrote for it. Please correct anything you see wrong.

Sure, thanks for writing it up.

I found the changelog a bit hard to follow, mostly because the checks
come before the chain they apply to. Below is a reworked version: the
example moves right after the first paragraph, and the rest is a
little shorter. The content is the same, except for the cost paragraph
(see after it). It carries my Signed-off-by. I left yours out, since I
changed your text: please add it back if you're fine with the result.

  rtmutex: Do not stop the chain walk early at a deadline task

  A task boosted by a SCHED_DEADLINE task runs on the parameters of its
  donor, dl.pi_se. Since commit 2279f540ea7d ("sched/deadline: Fix
  priority inheritance with multiple scheduling classes"),
  rt_mutex_setprio() copies the donor of the top waiter to the owner,
  not the waiter itself: a waiter in the middle of a chain can be a
  SCHED_OTHER task, with no deadline parameters of its own. So the
  owners along a deadline-boosted chain all point at the deadline task
  at the head of the chain, unless they have an earlier deadline of
  their own.

  For example, O and M are SCHED_OTHER tasks, and A and B are
  SCHED_DEADLINE tasks. A task points to the lock it waits on, and a
  lock points to its owner:

      A --> L1 --> M --> L2 --> O
                   ^
                   |
      B --> L1b ---+

  A has the earlier deadline, so M and O run on the parameters of A.

  When a waiter changes, the chain walk passes the change down the
  chain, one owner at a time. At an owner in the middle of the chain,
  the walk stops early in two cases, because nothing below can change
  then:
  - the owner already waits on its lock with its current priority and
    absolute deadline;
  - the waiter which the walk followed to the owner is not its top
    waiter.

  These checks compare only priorities and absolute deadlines. Since
  that commit, the walk also passes down the donor, and the checks
  don't look at it. In the example, the donor of M can change while M
  keeps its priority and its absolute deadline: M sleeps on L2, so it
  is not replenished meanwhile. The walk then stops at M, and O keeps
  the old donor. Each of two events gives M the donor B, and leaves O
  with the donor A:
  - The wait of A on L1 times out. The walk from M stops at the first
    check.
  - Another task switches A to SCHED_OTHER. The walk from A stops at M
    at the second check: A is no longer the top waiter of M.

  O keeps the donor A until it releases L2. This goes wrong when A
  leaves the class or exits:
  - If A switches to SCHED_OTHER, its parameters are cleared at its
    0-lag time. replenish_dl_entity() then gives O a deadline of now,
    and the deadline tasks on its CPU miss their deadlines.
  - If A exits, O reads its parameters from freed memory.
    "sched/deadline: Hold a reference on the deadline donor of a
    boosted task" keeps them readable, and the first case applies.

  The locks can be PI futexes. Only setting up the deadline tasks
  needs CAP_SYS_NICE: timed FUTEX_LOCK_PI calls and a switch of one's
  own task to SCHED_OTHER need no privilege.

  Fix this by not stopping the walk early at an owner with a deadline
  priority.

  sched_setscheduler() can also change the donor of a blocked task, and
  then calls rt_mutex_adjust_pi(). That function makes the first check
  before it starts a walk, so skip the check there as well.

  The cost: a walk through a deadline-boosted chain always goes to its
  end, and calls rt_mutex_setprio() at every owner. Such chains should
  be rare and short, and max_lock_depth still bounds the walk. A
  following patch keeps those calls from replenishing an owner whose
  donor did not change.

  Both outcomes were reproduced in a VM with one CPU, with a third
  deadline task running 3ms jobs every 50ms while O held L2. Without
  this patch, it missed 1 or 2 of every 3 deadlines. Without the
  reference patch too, KASAN reported a use after free in
  replenish_dl_entity(). With this patch, the third task met its
  deadlines and KASAN reported nothing, with and without the reference
  patch.

  Fixes: 2279f540ea7d ("sched/deadline: Fix priority inheritance with multiple scheduling classes")
  Cc: stable@vger.kernel.org
  Signed-off-by: Juri Lelli <juri.lelli@redhat.com>

About the cost paragraph: the walk also calls rt_mutex_setprio() at
every owner, and for a deadline priority that re-enqueues the owner with
ENQUEUE_REPLENISH, also when nothing changed for it. That is the refill
Sashiko asked about [1]. You answered there that tip already does this
to M on a no-op sched_setscheduler(). That's true, but only for M, and
the caller needs the right to change the scheduling of M. With this
patch, any FUTEX_LOCK_PI on a lock of the chain does it to every owner
below, and futex PI waits always walk the full chain. A SCHED_OTHER task
looping timed locks on L1 is enough to keep refilling O.

That's why I'd add a small patch on top, which only replenishes an
owner when its donor changes:

---8<---
+/*
+ * Would rt_mutex_setprio() leave the donor of the deadline task @p as it
+ * is? It picks the donor of @pi_task when @p has no deadline parameters
+ * of its own, or when @pi_task has the earlier deadline, and @p itself
+ * otherwise.
+ */
+static bool dl_donor_unchanged(struct task_struct *p, struct task_struct *pi_task)
+{
+	if (!dl_prio(p->normal_prio) ||
+	    (pi_task && dl_prio(pi_task->prio) &&
+	     dl_entity_preempt(&pi_task->dl, &p->dl)))
+		return p->dl.pi_se == READ_ONCE(pi_task->dl.pi_se);
+
+	return p->dl.pi_se == &p->dl;
+}
+
@@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 	/*
 	 * For FIFO/RR we only need to set prio, if that matches we're done.
+	 * For DEADLINE the donor must match too. A chain walk calls in here
+	 * at every owner of a deadline-boosted chain, and the re-enqueue
+	 * below would replenish the owner for nothing.
 	 */
-	if (prio == p->prio && !dl_prio(prio))
+	if (prio == p->prio && (!dl_prio(prio) || dl_donor_unchanged(p, pi_task)))
 		goto out_unlock;
---8<---

It makes the same choice of donor as the boost branch below it, so a
change of donor still goes through. I tested it on top of 01, with and
without 02, under KASAN, with the reproducer on one CPU. I added an
external SCHED_OTHER process looping 50us timed locks on L1. Without
the guard, O was re-enqueued once per lock attempt (about 45k times in
2.5s). With it, O was re-enqueued twice, at boost and at release, as
on tip. The switch and exit cases still pass, and so do the deadline
selftests. I couldn't turn the refill into a missed deadline for C,
though, so this is about closing the path more than about a failure
I've seen.

If it makes sense to you, feel free to carry it as a separate patch
after 01, or to fold it into 01, whichever you prefer. If you fold it,
the last sentence of the cost paragraph needs adjusting.

Thanks,
Juri

1 - https://lore.kernel.org/all/20261216222630.904622-1-mathieu.desnoyers@efficios.com/
