Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693073;
	b=xUGlJaam7e6ztedBC6JinATw+VM3R9F0/Ns3qO2aEKGop4UirK4qyDjaMEtWe8//ss25
	 pxWRipJnlaC7UZT3DW6BVCOvwYbmtw2P4TNJVdKlIGfqxyY2bY/xbOfUx9pYEiPYK7F9w
	 WGmOwz8V7aWm8aJ3tm83QzsAUI1JIdET7VpzWJAJbNSeb0OMnRC2MQVLD76QiITPB/v72
	 ccsimQmCq0yNzJw+Gqwihtn/RU68uqnAT/YglY4NA6xJNCfyEDyoriYMPVSXFagQHQsKI
	 Uv4/yy6HV9mSOHF61N9mVq34HKvp2bwF2DZnecTByrRmTlxqNGKMqLLrAgAzXRAaHqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Izt461sluhB1yz6Tww9KagXFr3a/YYW9/gbyfM0Hq3M=;
	b=tjFjPi7S3tLnM0bJ+MoQUGyXEBX6er2AFEDYNxCeQXrwzskOCWU1TXZGXgdbkkVmUdf1
	 ZQYwbVOSjbaZNSyG6KuOO5UUGSUvPxl9R63R57+egHBzCZuPmwWW6P000slE7zFiWy/bZ
	 syIa/xhKUApVjcs2nw4HWGfn9kJHEL272KrJY/tI7nWAwgHopTkrPrSgEhzBn1Dx58d3H
	 wvor/l8yVSk29QhzUlKgEkLT9tT2e/yYXulJp7xuJbU2vcG+e0tSBrxosRm7PCOHaGtxa
	 nOruaClCb/9nVvFoO0L29808EHKhDLzgzaHgzhIUuuNsd84yXlVcbnV241wVb/+CMqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnFIGgAn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40AF4606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 01:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40AF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnFIGgAn
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso35666995e9.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 17:24:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796693071; cv=none;
        d=google.com; s=arc-20260327;
        b=Hv4s2iBy7Ta50/UWrZT7dna4qdzmyeT6VOMy6DyzMHKsotGnSXJThD3psj8Ca1ixPt
         0UcyYI4In/p3JeBfchk9FQtqEmBYrEiRLgNMd0Bm6g3E1bQjXPXI7CtcHnnGXOzroLPW
         05RmhobezNCoMaMRwwfM71tCBFrnFEoT5p2KCzhg4wAPeJ/rBJapuxFo442vH99C4Eis
         ffPgoRqyG4o6xJ3bzHyawXXYtfB1PcQP067ivLXcBW8VaZ6MaVWpTmJUmyWxvu9ZUP5m
         EsIE7/F06j47POIiigk+MvxswjkOtgCUjKpey85N/KlN7X9/AS12zWR253ugIzQS0Kij
         aWCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Izt461sluhB1yz6Tww9KagXFr3a/YYW9/gbyfM0Hq3M=;
        fh=4OD0j8gNYRRh3U+4tZmUyEesvk3MMTfd9Ar68Hspew4=;
        b=F2v7u614XR+W6GemLFnUReWNLFDA0W0sv8sVAXfIEK2p4hsnGBh/jX4UXWBaRgHEQo
         xTEWBvi7EcPH5F3ZoxRQ2QOvOyTBNAMjb8uPyE3fwhdJzYFEVBG5pLBlHPoPLVZ8wDOt
         lBGfKndYCylN8Z4oEKOaiwdDbHAmX3f/2l8A9arI+N68EvbWtThnr7t+s5pkLSpWy57z
         qYT4sADTupP7g4TVtAGlk9ZylTq0mZzTJvy9EeWguVnHFPiBQKJqwFuVFVBTWw1ngKwf
         nuWDLB72KDiHHUQdD9taodTrrOzcr1FdYk5AotQm3E9R5gw/bGzVypnJkqJgXTVoEDwO
         5TGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796693071; x=1797297871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Izt461sluhB1yz6Tww9KagXFr3a/YYW9/gbyfM0Hq3M=;
        b=ZnFIGgAni+5oli9ZKzSphC81JtEpwVa4e5bRO7FwG+rVzp3LpL3uamJqc+lMaHejTr
         W3OQEEJiq77M5vJ3G2iXV9/XM7aiCGPX+CEeTDODjWHmIGmG2fgj0k2XWqjkKwTds4Jv
         zySvRCAgCK4CqK+jJofzRlBnBxtU60yDDV7ObRQ+Gto68UXUmey7QM+COTqAROI/wo0R
         /POdYkysTh+PdE8DXkaGtshnjn6mFe5wheI3ZaKiqmsD8BGh2ewOd1REpDIXGKmPJoXC
         EkT1yfAtNuViFO1hK2Xj/Zk3wHbrbgoKM3/7yqQtAj2avweyrvNbiD4f9HQBH8StEmDh
         6pwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796693071; x=1797297871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Izt461sluhB1yz6Tww9KagXFr3a/YYW9/gbyfM0Hq3M=;
        b=lyOsUplv+i/r9z6XNz7S+gXAhQt8ApQvDOtceFyPwsNi68zNpPJsegiCuk3PTYcxrC
         mv3z7Y/+GMveGx2OwK194oCRQYAIBqaPg0JoJJ0I5X/x5cTn9LYHI3NmNl33QltTC3P2
         pTDwQAp0DG4XsAtJTdCnmWuJup7K6C5fKOQS0P4U+5lOq11u/7mBxYBlg8qopHONLEl5
         GXUgvlxLxMT3MCf6Vi6rf225RuVn9d6xROLQKL+VO9ipvCuRzbudPV6G/8Aua6RtCBIv
         Twq0p6bTQXMD390/OhLrnJU8MR7VCAgPGy2M6qV18IV0MTVW/SxJr5qQutr6k2/NWi7k
         luqw==
X-Forwarded-Encrypted: i=1; AL+hErE5apH96AsHhEg7ePm3qKSnt5hq+Dek1XyJuhBvDgK+JqkDVpPF1AuN7GJrNBSMhj8jk0+np23jBhrL0HDL0AM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9886D9Wa2aQrB1T6sD/x5JcWkTOsWcoXt0P7q45xlKYN6iVDn5
	pFZ5DOHvIUm+RXz7O6qq1S6ahmZa2L14e0SIlQQrBTn2XolzPQKi6O+agEt2nfiKlPl4Tf1FzC6
	rIsCbqfQZcUmJKrUZBmnZ4ZYrGjxp9bY=
X-Gm-Gg: AZFdTZeg3I5fTLhOGXXFzehwd33lf0Oto6uICyZRr9jWZs6gHa3008EIniF3aDoas0t
	VEJcPPneD6ctMCuYDc2j+w5woX6LqaVIufMFHpiuxh3/W6GO8I8T6tcNgoqywb1MtucShkC94WM
	ySd2LKeiYUWfSoyixdbUTx7HGor77ixArowO8e/1ub136hzxI3YigizzCLQUP1F/R1K1eNKV8uV
	eKHIjC670tDkp7zwNB+ki/jemeAA5thvePJvmLTrhi1Fk2wLBEft/3xLBJpuFEzEMGptzXQZgcJ
	sAFO3sdW8cwDAq/QNgoC5nYW8dX17qN/CTkU8fr33AfvtxUtCU83q8z831WPQVbPUF3Beq+HQL+
	lR3pGyFUh1FaW5D5QdfhhBWM3bI7ExrRtOeoqcKx+lP3fqJzxdFZ7+4DA8vpxB0NiXEYgNiHREq
	9qDC3J+4m2nPkIvz60XA==
X-Received: by 2002:a05:600c:4595:b0:4a1:e00b:a10b with SMTP id
 5b1f17b1804b1-4bbeb851335mr228819865e9.7.1796693070639; Mon, 07 Dec 2026
 17:24:30 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-4-kunwu.chan@gmail.com> <3586a02b-90b6-4327-a7a1-b570e4b9bf99@paulmck-laptop>
In-Reply-To: <3586a02b-90b6-4327-a7a1-b570e4b9bf99@paulmck-laptop>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Tue, 8 Dec 2026 09:24:19 +0800
X-Gm-Features: Aa3M54rJ4dHUSdOPvFA2DL6X3cs1o_r5sLTzBqY9FN4gp_P2GNjYyczmAZg2yaI
Message-ID: <CAN_Opa9vK8V2CeVLK7L7RDcoFKsrgqgV3biv9OT7KA-8tDrn7Q@mail.gmail.com>
Subject: Re: [PATCH 03/17] srcu: Try idle expedited GPs in the caller
To: paulmck@kernel.org
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com, 
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org, 
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org, 
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org, 
	urezki@gmail.com, qiang.zhang@linux.dev, puranjay@kernel.org, 
	shuah@kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:45=E2=80=AFAM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Wed, Dec 02, 2026 at 12:18:01AM +0800, Kunwu Chan wrote:
> > Avoid the completion callback round trip for expedited GPs that can
> > finish in the caller. If the cookie is already complete after taking
> > the locks, return. When starting a GP, scan each retired rank once
> > and use normal GP completion. The fastpath preserves the guarantee
> > that a cookie obtained before synchronize_srcu_expedited() polls
> > complete after it returns.
> >
> > Disable preemption before taking either mutex. On a scan miss, queue
> > irq_work before unlocking because the fallback callback may need a
> > later GP.
> >
> > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
>
> This generally looks good, but could you please take a look at Sashiko's
> feedback for this patch?
>

Thanks Paul, I'll take a look.

> https://sashiko.dev/#/patchset/20261201161815.1637481-1-kunwu.chan%40gmai=
l.com
>
>                                                         Thanx, Paul
>
> > ---
> >  kernel/rcu/srcutree.c | 113 +++++++++++++++++++++++++++++++++++++++++-
> >  1 file changed, 112 insertions(+), 1 deletion(-)
> >
> > diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
> > index 16b1a6b677e1..d7773825e814 100644
> > --- a/kernel/rcu/srcutree.c
> > +++ b/kernel/rcu/srcutree.c
> > @@ -588,6 +588,25 @@ static unsigned long srcu_readers_unlock_idx(struc=
t srcu_struct *ssp, int idx, u
> >       return sum;
> >  }
> >
> > +/*
> > + * Check the inactive rank once under srcu_gp_mutex. Retirement limits
> > + * late increments for the wrap bound in srcu_readers_active_idx_check=
().
> > + * Reject SLOWGP even without PROVE_RCU.
> > + */
> > +static bool srcu_readers_inactive_check(struct srcu_struct *ssp)
> > +{
> > +     int idx =3D !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
> > +     unsigned long rdm;
> > +     unsigned long unlocks;
> > +
> > +     lockdep_assert_held(&ssp->srcu_sup->srcu_gp_mutex);
> > +     unlocks =3D srcu_readers_unlock_idx(ssp, idx, &rdm);
> > +     if (rdm & SRCU_READ_FLAVOR_SLOWGP)
> > +             return false;
> > +     smp_mb(); /* A, pairs with the readers' B and C. */
> > +     return srcu_readers_lock_idx(ssp, idx, false, unlocks);
> > +}
> > +
> >  /*
> >   * Return true if the number of pre-existing readers is determined to
> >   * be zero.
> > @@ -1693,8 +1712,96 @@ void call_srcu(struct srcu_struct *ssp, struct r=
cu_head *rhp,
> >  EXPORT_SYMBOL_GPL(call_srcu);
> >
> >  /*
> > - * Helper function for synchronize_srcu() and synchronize_srcu_expedit=
ed().
> > + * Try one reader-free GP without waiting for mutexes or readers.
> > + * Take both mutexes before GP start to exclude an older callback tail=
.
> > + * Disable preemption across both mutexes to keep the GP moving.
> >   */
> > +static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
> > +{
> > +     unsigned long cookie, flags;
> > +     int cpu;
> > +     int ss_state;
> > +     struct srcu_usage *sup =3D ssp->srcu_sup;
> > +
> > +     if (!srcu_init_done || rcu_scheduler_active !=3D RCU_SCHEDULER_RU=
NNING ||
> > +         (READ_ONCE(ssp->srcu_reader_flavor) & SRCU_READ_FLAVOR_SLOWGP=
))
> > +             return false;
> > +
> > +     /* Pending callbacks are a hint to use the worker. */
> > +     for_each_possible_cpu(cpu)
> > +             if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu=
_cblist))
> > +                     return false;
> > +
> > +     /* Reader hint. Ordered scans follow GP start. */
> > +     if (srcu_readers_active(ssp))
> > +             return false;
> > +     cookie =3D get_state_synchronize_srcu(ssp);
> > +
> > +     preempt_disable();
> > +     if (!mutex_trylock(&sup->srcu_gp_mutex))
> > +             goto out_preempt;
> > +     if (!mutex_trylock(&sup->srcu_cb_mutex))
> > +             goto out_gp;
> > +     raw_spin_lock_irqsave_rcu_node(sup, flags);
> > +     if (poll_state_synchronize_srcu(ssp, cookie)) {
> > +             raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > +             mutex_unlock(&sup->srcu_cb_mutex);
> > +             mutex_unlock(&sup->srcu_gp_mutex);
> > +             preempt_enable();
> > +             return true;
> > +     }
> > +
> > +     ss_state =3D smp_load_acquire(&sup->srcu_size_state); /* See init=
_srcu_struct_nodes(). */
> > +     /* Keep per-CPU sequence maintenance in the normal driver. */
> > +     if (rcu_seq_state(READ_ONCE(sup->srcu_gp_seq)) !=3D SRCU_STATE_ID=
LE ||
> > +         ULONG_CMP_LT(sup->srcu_gp_seq, sup->srcu_gp_seq_needed) ||
> > +         !((sup->srcu_gp_seq + RCU_SEQ_GP) & counter_wrap_check) ||
> > +         (ss_state !=3D SRCU_SIZE_SMALL && ss_state !=3D SRCU_SIZE_BIG=
)) {
> > +             raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > +             goto out_cb;
> > +     }
> > +
> > +     smp_store_release(&sup->srcu_gp_seq_needed, cookie); /* See srcu_=
funnel_gp_start(). */
> > +     WRITE_ONCE(sup->srcu_gp_seq_needed_exp, cookie);
> > +     srcu_gp_start(ssp);
> > +     raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > +
> > +     /* Match the scan and flip order in srcu_advance_state(). */
> > +     if (!srcu_readers_inactive_check(ssp))
> > +             goto out_reschedule;
> > +
> > +     srcu_flip(ssp);
> > +     raw_spin_lock_irqsave_rcu_node(sup, flags);
> > +     rcu_seq_set_state(&sup->srcu_gp_seq, SRCU_STATE_SCAN2);
> > +     sup->srcu_n_exp_nodelay =3D 0;
> > +     raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > +
> > +     if (!srcu_readers_inactive_check(ssp))
> > +             goto out_reschedule;
> > +
> > +     /*
> > +      * Contention can set ALLOC during a SMALL GP. Both states queue
> > +      * callbacks on the boot CPU. Leave allocation to the worker.
> > +      */
> > +     __srcu_gp_end(ssp, false, ss_state);
> > +     preempt_enable();
> > +     return poll_state_synchronize_srcu(ssp, cookie);
> > +
> > +out_reschedule:
> > +     /*
> > +      * Hand off this GP before unlocking. The caller's callback
> > +      * may need another GP.
> > +      */
> > +     irq_work_queue(&sup->irq_work);
> > +out_cb:
> > +     mutex_unlock(&sup->srcu_cb_mutex);
> > +out_gp:
> > +     mutex_unlock(&sup->srcu_gp_mutex);
> > +out_preempt:
> > +     preempt_enable();
> > +     return false;
> > +}
> > +
> >  static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
> >  {
> >       struct rcu_synchronize rcu;
> > @@ -1716,6 +1823,10 @@ static void __synchronize_srcu(struct srcu_struc=
t *ssp, bool do_norm)
> >       }
> >       might_sleep();
> >       check_init_srcu_struct(ssp, false);
> > +
> > +     if (!do_norm && srcu_expedited_fastpath(ssp))
> > +             return;
> > +
> >       init_completion(&rcu.completion);
> >       init_rcu_head_on_stack(&rcu.head);
> >       __call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
> > --
> > 2.43.0
> >
