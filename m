Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796723446;
	b=CuMpK7aoaTu0AV9F5NYrxH/+km5c+wZZkAq4UmLNu9bkjBh4d9YuGqSp0Sqi9piKUdiQ
	 qjVk03k67Yl1QkZ8TOqjkBSAk1WqyCBlmi99IzgyPOqyKWCdTDKaPFmjqRVjLelQiemHR
	 hoVrJ5rV7TaOMi053zel2hv0SV10fWh15xFVC+LkEPlWkQUIcJRYYWnlwTZuuuhGbc8G0
	 TQAz8lu1BfvL4b1GKOwMobD31xSEJgTIpfRb9/EVh1eHL7Uc9D/VGD/7uhxd+VejOAsKz
	 gREGP1+47X82PBlwFhYEH2AUrWXY1Ctb3wclSH5+dEdOGxqUvKHp2c0/qPimGeJFoog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nve3YyKX4k+6YN2+xPcGXjlzuBrhV68pcO6HPVDE6uA=;
	b=pDVT1n1ca0w06Axn5iGRpDqKY//QGkaz/hBVCnSHf8VC0hTjUEWHgbN5s6oUfjNPzOHp
	 zj3UpVr4gzRSwS1mmiRBfrooloKJ/9uWvDlibHBImZTosnIt6FpztEwNOZ3dRWJKkUd6v
	 0t+0wgr2M+91mcxbZXi9h5Cvtl9g4FgsirrCSnqfRizLVCARyhZQUA5Q8xeKp1q++mIUi
	 STLpLh4+bghA+QhXbIDa00cSYkBD5KpNAblqLZLh7zBn/cBXDg13Pd/7neinnMVtimGm0
	 8lqV7wOy4S3NdT0ZW93akZ+7Y0CpwWVar2nVb308E0fIRxl+0lUJlJSuel2r+w6cLjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykk6sC8Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B5E606A330
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 09:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B5E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykk6sC8Q
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso38673395e9.1
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 01:50:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796723443; cv=none;
        d=google.com; s=arc-20260327;
        b=QL26g0odNn0QMJBLaOc/LuRXS0KOzwOs3Vcwc49qgrN4gxaR1joMdwCEgCW8OvVRVX
         WRvYQSncjO2D+4Ou5my9RPYq4mKnccCkva+zoXPvaTHPFez8RFBA74ZCUwEop2zZVeaL
         5+0IDv3a1z1kfvqQO30f98pw4RM3MccKNTEprE058NvtGk89k7629/kN37VYvnm70sKb
         bzJhpmALeeXgmLD1qw2RkooAGaA17fZ1kvAfHkx/6ybn52bzf3x6kSeMIHSGDD5DMCvk
         vnqVI7MGnOd0BwAS+r5kk9d87tO1W/Otq6aMB/kTdCaGJvaPO9tTdq9fByZSyFLUFr6R
         VOZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nve3YyKX4k+6YN2+xPcGXjlzuBrhV68pcO6HPVDE6uA=;
        fh=kqX3e+M9nROUYiJq2Ov59GNyu+Y0SyIAxaD/XFRnqsE=;
        b=Tk2zUutCjJetGdtYluMajAq9xFnlk+wKI0Aqx66/j3804mM1niCFvZ5ApSI5HnfZW6
         up0QE4fERFqhUqrEx34frJ3d/YvLUpOLKgGOvp2CAY3ekbm3GDwtb413ncBR2C8toN3i
         ronx/+eaMxOPyxnKvHw9ZeGEOKiVrMS0Uqsjk8LTwrHdWINrmIuELeomKFKjyeKzuiv5
         Tf7uhZhmh8ahOmXKFHv7gnFLVNZPUJLAvChfResJ50d7CmgFHmO0wtXkhvagmBgQzgzA
         PBcQg1wGIPiSo0n0i5NvPZtt8e2Iu1LwGw9ptTSduqQQdF6ZLnX4OImxUKBN9yCgAqjA
         93Zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723443; x=1797328243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nve3YyKX4k+6YN2+xPcGXjlzuBrhV68pcO6HPVDE6uA=;
        b=ykk6sC8Qj8bc+F4kx8T0GJ+fDF7CZpgo0F7z1frNJAzTe06lZDENafYwfy5Odq/sd8
         PYL8+Etqv/9lBeHyNVrutfm1UYB7AeWHwhP7FAO9wunbJxfOPKNo/cz/N5ogo8jyZIZj
         mPnVl1uV1dNSauRu5VqKLZCIhiHtV1xKLv4CYlhJ/wW3ssV4q1G6KAkAbSfAi+0a7mdO
         A9MQjyNxyGCA8vuS1uIQXBrvqpzgPFB3hLNSDynp2leuteDPWWJThuF8TVgwrw7y2rA0
         4jTu3Og6wtZOFBpPU0vBAFX1cE/T95IlZES5l93cuNOW2KtvvQmI3b0HL2CDokpVTMaQ
         00Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723443; x=1797328243;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nve3YyKX4k+6YN2+xPcGXjlzuBrhV68pcO6HPVDE6uA=;
        b=KrLk2NEuUf9UGfczbUNf0yvrjrgF/tA5os5x8Ve5wlR0Rmg7+RI5qUorwt1io932CF
         MbRLouKaEwwouMGCgk1e3Fkig5kog9i4ctwPxO5qdDLZ8Azr4DGv83Dzrn8XXG3jYfr5
         hVzLwLR6Qbrt3YVLbMdwcp/VJafEODIeVJHg+kDS41F5BcC5kNGfBFz4cIrph+DeOeRo
         nEX18EYjImcR+39+AytIgiHTJ5K7KZPb5vZgAOnK8nDS09Zb+2Vm2XrJuyQWG4tc2dJc
         /LQSM8yyPYNTEQOWzDEqxkzk1bG9AWH3s7sk1YdDnFwYT1gQKot84H+JklXBsCcqfFZ3
         qkxg==
X-Forwarded-Encrypted: i=1; AL+hErEmJtz1x2JAVC3d+xtrpjqQ3i/O49m3V6QgTosgjp5YnfuSuqRRxzP8goQxU9/j+nnV5KgvVY5iDhOmx1LvfcY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5gkLrFnECZWgUgcLl6eXaPZjQ1/Q2eL5caX4E7N2/k7z/HAgI
	zL52ahLMy8x+O8Rn0rR62gy70VqkcVB4avk2vhvY0i/Shc1SX6JWtwH9MWzmleXCdtI1/IJU0gC
	fKRdz40TU5N8ITTfO1R2/yBIcUnTX/gY=
X-Gm-Gg: AZFdTZf73KcroTiPmYpvBNDzyORLONgIjNGQYI3nsmWqHd3Wcow1lHA6tI74YQxI57s
	jonlvDI4f80FWi3nB4q6nJazPue1wcjxqMzFlnpGgzlDOejX+nQBNSHlsHDgPwwPGvvNZWiUHD7
	T5PKyTdMGJAleORJGTPO9Ja1dDqny+dcTVfFons/H7TAo1+brRhsnNM84aivgb2lHF+ZTMqoAx7
	8wgDSPYNekGCoop7oqYf6xBBTVr76XiUXijf5jHJjm8tu6aMp/df7TgUyKAoqhhR8zWMzVi6TdV
	NYfrtkPtJtI0pvaKzLZ5003w80Ci6wPNdk19u2fj8NPWG+gyWq8ZuKx2aC4ws2KvKZXyWk16SZQ
	bL9J7cyXzXwSthpz1cfzXopDgXdSD+FqyzERfLRKKPZQjY46CGgda67cXHvgR8webyEde+rk/Op
	4zehnKjppSNngzNzXaqQ==
X-Received: by 2002:a05:600c:45c3:b0:4a1:813f:2a60 with SMTP id
 5b1f17b1804b1-4bbeb8512b3mr247947095e9.11.1796723442549; Tue, 08 Dec 2026
 01:50:42 -0800 (PST)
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
 <d672ccf1b72ce44a74cf689fc2db9f08166b55f8@linux.dev>
In-Reply-To: <d672ccf1b72ce44a74cf689fc2db9f08166b55f8@linux.dev>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Tue, 8 Dec 2026 17:50:31 +0800
X-Gm-Features: Aa3M54ruuOOWqy3sogUANcr8p_1oDGpzP3-iq8iefozW6wHbxhGmyza_Ny4wLtI
Message-ID: <CAN_Opa-bg3qot4VjnxQ4uEO2qrUx7hYM+ABjZpyzCcZQ6k70MQ@mail.gmail.com>
Subject: Re: [PATCH 03/17] srcu: Try idle expedited GPs in the caller
To: Zqiang <qiang.zhang@linux.dev>, paulmck@kernel.org
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com, 
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org, 
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org, 
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org, 
	urezki@gmail.com, puranjay@kernel.org, shuah@kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 9:27=E2=80=AFAM Zqiang <qiang.zhang@linux.dev> wrote=
:
>
> >
> > On Wed, Dec 02, 2026 at 12:18:01AM +0800, Kunwu Chan wrote:
> >
> > >
> > > Avoid the completion callback round trip for expedited GPs that can
> > >  finish in the caller. If the cookie is already complete after taking
> > >  the locks, return. When starting a GP, scan each retired rank once
> > >  and use normal GP completion. The fastpath preserves the guarantee
> > >  that a cookie obtained before synchronize_srcu_expedited() polls
> > >  complete after it returns.
> > >
> > >  Disable preemption before taking either mutex. On a scan miss, queue
> > >  irq_work before unlocking because the fallback callback may need a
> > >  later GP.
> > >
> > >  Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > >
> > This generally looks good, but could you please take a look at Sashiko'=
s
> > feedback for this patch?
> >
> > https://sashiko.dev/#/patchset/20261201161815.1637481-1-kunwu.chan%40gm=
ail.com
> >

Hi Paul.

Sashiko asked:
> Does calling __srcu_gp_end() here still wake a kworker on the boot CPU on
> every fastpath grace period when ss_state is SRCU_SIZE_SMALL?

When the caller starts and completes a SMALL GP, __srcu_gp_end() tries
to queue callback work on the boot CPU even if the list is empty.
With 16 spaced calls from a non-boot CPU, I observed 16 worker wakeups
and 16 IPIs. In a separate case, I kept the boot worker busy so the
work stayed pending after the first enqueue. Only one of 32 attempts
queued the work, with no associated wakeups or IPIs.

For v2, I plan to trylock the boot CPU's sdp->lock after publishing
GP completion and skip queueing only if the callback count is zero
under that lock. The prototype made no queueing attempts in three
runs of 64 GPs each with no callbacks. In separate tests, callbacks
submitted on either side of the check targeted a later GP and ran
after it completed.

> >  Thanx, Paul
> >
> > >
> > > ---
> > >  kernel/rcu/srcutree.c | 113 ++++++++++++++++++++++++++++++++++++++++=
+-
> > >  1 file changed, 112 insertions(+), 1 deletion(-)
> > >
> > >  diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
> > >  index 16b1a6b677e1..d7773825e814 100644
> > >  --- a/kernel/rcu/srcutree.c
> > >  +++ b/kernel/rcu/srcutree.c
> > >  @@ -588,6 +588,25 @@ static unsigned long srcu_readers_unlock_idx(st=
ruct srcu_struct *ssp, int idx, u
> > >  return sum;
> > >  }
> > >
> > >  +/*
> > >  + * Check the inactive rank once under srcu_gp_mutex. Retirement lim=
its
> > >  + * late increments for the wrap bound in srcu_readers_active_idx_ch=
eck().
> > >  + * Reject SLOWGP even without PROVE_RCU.
> > >  + */
> > >  +static bool srcu_readers_inactive_check(struct srcu_struct *ssp)
> > >  +{
> > >  + int idx =3D !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
> > >  + unsigned long rdm;
> > >  + unsigned long unlocks;
> > >  +
> > >  + lockdep_assert_held(&ssp->srcu_sup->srcu_gp_mutex);
> > >  + unlocks =3D srcu_readers_unlock_idx(ssp, idx, &rdm);
> > >  + if (rdm & SRCU_READ_FLAVOR_SLOWGP)
> > >  + return false;
> > >  + smp_mb(); /* A, pairs with the readers' B and C. */
> > >  + return srcu_readers_lock_idx(ssp, idx, false, unlocks);
> > >  +}
> > >  +
> > >  /*
> > >  * Return true if the number of pre-existing readers is determined to
> > >  * be zero.
> > >  @@ -1693,8 +1712,96 @@ void call_srcu(struct srcu_struct *ssp, struc=
t rcu_head *rhp,
> > >  EXPORT_SYMBOL_GPL(call_srcu);
> > >
> > >  /*
> > >  - * Helper function for synchronize_srcu() and synchronize_srcu_expe=
dited().
> > >  + * Try one reader-free GP without waiting for mutexes or readers.
> > >  + * Take both mutexes before GP start to exclude an older callback t=
ail.
> > >  + * Disable preemption across both mutexes to keep the GP moving.
> > >  */
> > >  +static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
> > >  +{
> > >  + unsigned long cookie, flags;
> > >  + int cpu;
> > >  + int ss_state;
> > >  + struct srcu_usage *sup =3D ssp->srcu_sup;
> > >  +
> > >  + if (!srcu_init_done || rcu_scheduler_active !=3D RCU_SCHEDULER_RUN=
NING ||
> > >  + (READ_ONCE(ssp->srcu_reader_flavor) & SRCU_READ_FLAVOR_SLOWGP))
> > >  + return false;
> > >  +
> > >  + /* Pending callbacks are a hint to use the worker. */
> > >  + for_each_possible_cpu(cpu)
> > >  + if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
> > >  + return false;
> > >  +
> > >  + /* Reader hint. Ordered scans follow GP start. */
> > >  + if (srcu_readers_active(ssp))
> > >  + return false;
> > >  + cookie =3D get_state_synchronize_srcu(ssp);
> > >  +
> > >  + preempt_disable();
> > >  + if (!mutex_trylock(&sup->srcu_gp_mutex))
> > >  + goto out_preempt;
> > >  + if (!mutex_trylock(&sup->srcu_cb_mutex))
> > >  + goto out_gp;
> > >  + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > >  + if (poll_state_synchronize_srcu(ssp, cookie)) {
> > >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > >  + mutex_unlock(&sup->srcu_cb_mutex);
> > >  + mutex_unlock(&sup->srcu_gp_mutex);
> > >  + preempt_enable();
> > >  + return true;
> > >  + }
> > >  +
> > >  + ss_state =3D smp_load_acquire(&sup->srcu_size_state); /* See init_=
srcu_struct_nodes(). */
> > >  + /* Keep per-CPU sequence maintenance in the normal driver. */
> > >  + if (rcu_seq_state(READ_ONCE(sup->srcu_gp_seq)) !=3D SRCU_STATE_IDL=
E ||
> > >  + ULONG_CMP_LT(sup->srcu_gp_seq, sup->srcu_gp_seq_needed) ||
> > >  + !((sup->srcu_gp_seq + RCU_SEQ_GP) & counter_wrap_check) ||
> > >  + (ss_state !=3D SRCU_SIZE_SMALL && ss_state !=3D SRCU_SIZE_BIG)) {
> > >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > >  + goto out_cb;
> > >  + }
> > >  +
> > >  + smp_store_release(&sup->srcu_gp_seq_needed, cookie); /* See srcu_f=
unnel_gp_start(). */
> > >  + WRITE_ONCE(sup->srcu_gp_seq_needed_exp, cookie);
> > >  + srcu_gp_start(ssp);
> > >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > >  +
> > >  + /* Match the scan and flip order in srcu_advance_state(). */
> > >  + if (!srcu_readers_inactive_check(ssp))
> > >  + goto out_reschedule;
> > >  +
> > >  + srcu_flip(ssp);
> > >  + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > >  + rcu_seq_set_state(&sup->srcu_gp_seq, SRCU_STATE_SCAN2);
> > >  + sup->srcu_n_exp_nodelay =3D 0;
> > >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > >  +
> > >  + if (!srcu_readers_inactive_check(ssp))
> > >  + goto out_reschedule;
> > >  +
> > >  + /*
> > >  + * Contention can set ALLOC during a SMALL GP. Both states queue
> > >  + * callbacks on the boot CPU. Leave allocation to the worker.
> > >  + */
> > >  + __srcu_gp_end(ssp, false, ss_state);
> > >  + preempt_enable();
> > >  + return poll_state_synchronize_srcu(ssp, cookie);
> > >  +
> > >  +out_reschedule:
> > >  + /*
> > >  + * Hand off this GP before unlocking. The caller's callback
> > >  + * may need another GP.
> > >  + */
> > >  + irq_work_queue(&sup->irq_work);
> > >  +out_cb:
> > >  + mutex_unlock(&sup->srcu_cb_mutex);
> > >  +out_gp:
> > >  + mutex_unlock(&sup->srcu_gp_mutex);
> > >  +out_preempt:
> > >  + preempt_enable();
> > >  + return false;
> > >  +}
>
> If srcu_expedited_fastpath return false due to srcu_readers_inactive_chec=
k()
> return false, the synchronize_srcu() need wait for at least two SRCU GP.

Yes. By the time either scan fails, the caller has already started a
GP. The worker takes over that GP, and the fallback queues
wakeme_after_rcu and takes a fresh snapshot for it. The callback needs
at least the next GP, so the call spans at least two GP completions.

I plan to keep the fallback in v2 and document that cost. I tried
polling the original cookie once after dropping the locks and
re-enabling preemption. In both SCAN1 and SCAN2, this avoided the
fallback callback if the worker had already completed the original
GP. If it was still in progress, the fallback waited for the next GP.

Zqiang, do you see a simple way for the caller to wait for the
original cookie while that GP is still in progress?

Thanks,
Kunwu

>
> Thanks
> Zqiang
>
> > >  +
> > >  static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm=
)
> > >  {
> > >  struct rcu_synchronize rcu;
> > >  @@ -1716,6 +1823,10 @@ static void __synchronize_srcu(struct srcu_st=
ruct *ssp, bool do_norm)
> > >  }
> > >  might_sleep();
> > >  check_init_srcu_struct(ssp, false);
> > >  +
> > >  + if (!do_norm && srcu_expedited_fastpath(ssp))
> > >  + return;
> > >  +
> > >  init_completion(&rcu.completion);
> > >  init_rcu_head_on_stack(&rcu.head);
> > >  __call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
> > >  --
> > >  2.43.0
> > >
> >
