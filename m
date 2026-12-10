Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925880;
	b=Wwp43Ebx6CGgQ7mWSQQkdqRKd+H/FK6aotzxdOyeu3IDDh4bVeFJ1mhA5iZc737A/3dc
	 Q/94gtwwNHQDk3ouYfLnntF/bf2FVcEkTdEMlq6E/Otcyz7JtzbuHRTwO7VezCCDFTkzv
	 8L2jgTVsBLk2+pWQGPu5hnSDqrktvlSMH9UGzdfhhaTrPc9NatVsSEmle5CPUfI4T9SzM
	 6ZTu3ZaukPUwQ6ZtP22s5BR4ZTY2ClTyvDEmlbD4xF9dMx2AvHPdRFAqe0MtWgP7BsAog
	 nOsjsqA0Y9cLb3rvEG53zG1n03T5DAOgIufyIIhV3xj945YDXo9uOp4ZgkPK+heJNqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9+ajya9b4qIrJ5lkaqLFUZCxgvgZezzozubEFWUwaVI=;
	b=ENB0Xg7/6ualu0e2aYU2gFneW6blfe2y+xFomu75HabwZOX5o1ppUVm81FXGflxEfARd
	 XOsd7CifBRuwQ97bT0K4WsoUdAVS2DDUT8468Kz2y5PGaL8PhZP0Fqoef8f8+RNu8kyCG
	 7rPi5YHSH/YQBHlxlqdbQxhlkRVGd75c4LqP40jPnhaiuocMteFiPNQcl8FARTGkwZwt+
	 fmyrWKbgMuwz+QKpC3enc1CbNeNbk1hiPhMSzf0NXVfChkdeBQO5+/5149NC7HCOAU3yn
	 HRRDxO7fLeoi2K2Wb8p9fAmwd7LTD5zN8EIZTcjW066rHoQSVz4BigulDLleZEQdejQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEYi6bpL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583A9606A32F
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 18:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 583A9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEYi6bpL
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso1255428a12.3
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 10:04:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925878; cv=none;
        d=google.com; s=arc-20260327;
        b=Q8SdCCgMp/hsV2GxPzwbPmAjSASnivqxYbYiV4i20RxLTiQfPh1w6SQyAiRqomgvoK
         DMHDn7pWuNNzDUfxmIzg7vqIkTrOWgaQhyUro6gn6Io2/RR2XVsrnhWCxxB4nL0s7PPH
         VAWqtrnmaKe9phk8jEcctrpFXkMQ8N0ZJSvD4yMs1FeBhkerqe89gN9/pYZf1jHgxGR+
         atqsuqFTzO/fBK/5UGeD1pnmaZcVJMJDkAtSYCS/otLrQPwikDouW8mzZJ2z6LG/cb1Q
         Z/us7+laRyBIpr7gJwRM9b8SakrqlQA2AjF38f3r/Blyrwhwg5ViAZjMkki1/xXy95CY
         xO8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9+ajya9b4qIrJ5lkaqLFUZCxgvgZezzozubEFWUwaVI=;
        fh=1y4Hl6WlZw1igIFukjGkYi9U6lmo4B/WmW9sEVe6ui4=;
        b=BuoTfN+sYtVaMSoFK2CbRn0RB0tpfpn/720+Ayz2UVDg/psdINHOorMSolYQ3FPJup
         kObMCF/vizXhpD8WQXQyxSFW+RDJe2HHs0fbqmN6k5J9D1gdo31tDDOerF2NoSEcoUH/
         HWyg987NqcWyxJeoeMc6SoVjdT6JikTeb4DfSQKdTTD31oID8HkN5m+QZKVOUK0jgwra
         cmHnY7d6WRDqO+eafGi/Pvv8UAb7p9nEQYY7SjXU9jDbBCyWW2hp94sQYm4lNi/YUYWJ
         9qfUFHNwwdkDlH525v6XV3VlBUIEYKJuSsj1kSxcCz2GixfUQok27wMuaaV7iXwIiiYu
         8Zwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796925878; x=1797530678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9+ajya9b4qIrJ5lkaqLFUZCxgvgZezzozubEFWUwaVI=;
        b=nEYi6bpLD/Y/Nnur2ATuseP1uHyIl7Sd4Qi4xQXq0hq5UculyGf85yTBAoa2xinfoB
         6sjCw248WQS+8EdYUdBcURbKSCzoE1Ch/wwugjBkurDt6o+wKYTDJXGqRLHWIXw91/bV
         Lq2sU2fgJ5i1oNEtBOcPumedQ3zHOQ1bTBMpZ8Hir7+jOsFvlu5EDn6b4J3E6vDBGsvP
         YFGealuyLLmoSd1G1f2HqkaHlkePInlcAKXTKspJUdD3z7HYI8xYl3Cr+xdULb2hxs2D
         qd2tNP/1Y8CHXoY0T1uWcQLdNY/YpLpsUCN3ztXoP+hoCEsj/SjEclnywkZ3O3SJaZMK
         acFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925878; x=1797530678;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9+ajya9b4qIrJ5lkaqLFUZCxgvgZezzozubEFWUwaVI=;
        b=VjPBZh9I7R6cwxq5XhXCyMkxOjAmilf4TszxWp8n2L1ep+tekYTUimMLvXOjnLM9xv
         PXz/b5ow061/x//xzcdbA2tSnJs0mayHYN7ytPX1pnTLN4a5aP6BY6vO9U1/wS6p969t
         nwUX2psisMWTKTd04kAZ6jN27BapYg7k3yjssw6hmIZKDtKI6tIyBWyelDjP7P+onhIN
         zU4Ewlh3p0oEQo3OlP6ICAVEz+hPpMB6jyUrmVV+4SZgXWHQBb3Sc3loiKIzGBFRH3nr
         yl1yNw6/sRZeQJXxkr/BDEwCMGVHAjY95itxl/7Yulo9zf1mhSad4joEWcMtQTqaHTRH
         r34g==
X-Forwarded-Encrypted: i=1; AL+hErFWluxY/5cuGBHO5ZBQkaMOm5F+32kuW1u9+6TxXto8tTFcqvq4D8pIpJoMCvnPKvIEUPHWTQUAI/rCZiz5u7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2JzRNc5saqi5ZSWrKhRfm57cufYWaMvEvqe0X8uGOU+EZx65z
	0El3FNkUZNux5IXLiM7bkgdHZ+8hhkTCfxmwuanB5JlZKuHRjQ9fDB8AxE3eeY0MoApBdLqk37a
	k7Psb6B2FjcpmudQqQWzNsQP741TFtrs=
X-Gm-Gg: AZFdTZcVuBeO8MSLucOmJGTVoz/aD9atzWA/mWwsmBGEfuUC0EGW+rq6x96reIF16al
	c2Iq6Q7ZUxxwF8bmjdfZJd1+c+YYoII8zFubMJj1xTn5DJrxYxJ075Mp7tWFcNifglp8WssUkXj
	hOgNQOefGSoQtI6Q1Opj/BlpPQlOJOmXLRmV62EAxSWwyGZuUcqm15CIYLrn7lt8wYEz3ceKQyc
	fEg64uHN9C64Ho5B2Co5aUXyHksiZa3x7QLUWv1uWwlGFrQlQqkiVmDuHd5+LTMaWMPvwnQStyc
	Mu8VckrozdJ42hh+714QUKRqsWqmJ4G/2QYtJ8PBnc+1UH10lPfbh79UloZ5j56FIzX9n4Cz4Lj
	KBd1wU3N5hSvzIVpDYGURlJFtzMVloUwtWIYSTYZPgrwdSy560KO+yLV3WgmNLDNowtOL
X-Received: by 2002:a05:6402:2807:b0:6ba:d1e3:17a9 with SMTP id
 4fb4d7f45d1cf-6c16be0c614mr103430a12.22.1796925877234; Thu, 10 Dec 2026
 10:04:37 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209162423.843454-1-bradley.morgan@linux.dev> <20261209162423.843454-3-bradley.morgan@linux.dev>
In-Reply-To: <20261209162423.843454-3-bradley.morgan@linux.dev>
From: Yiyang Chen <cyyzero16@gmail.com>
Date: Fri, 11 Dec 2026 02:04:24 +0800
X-Gm-Features: Aa3M54pCNHlbljC3uwqj5PG_thEG_bBuQZuWG2c9z13gJ62Yb3JX32Ncqjf2s-s
Message-ID: <CAD_b0521Dp_xP1rPrFU0TixGWf2qzOOdtLa=Vi-jM+HdkHKbng@mail.gmail.com>
Subject: Re: [RFC PATCH 2/3] taskstats: fill missing fields in TGID accounting
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: akpm@linux-foundation.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org, balbirs@nvidia.com, 
	bsingharora@gmail.com, oleg@redhat.com, thomas.orgis@uni-hamburg.de, 
	shuah@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Bradley,

Thanks for picking this up! I've also been wanting to unify the
accounting fields between the PID and TGID paths, just haven't found
the time to work on it.

On Thu, Dec 10, 2026 at 12:24=E2=80=AFAM Bradley Morgan
<bradley.morgan@linux.dev> wrote:
>
> The TGID record is still thin. tgid_stats_add_task() only
> accumulates delay accounting plus ac_etime, ac_utime, ac_stime,
> nvcsw and nivcsw, and everything else in the record stays zero.
> Thomas has to count every thread himself to get the rest, which
> is the exact overhead he wanted rid of.
>
> You cant just call bacct_add_tsk() and xacct_add_tsk() here, they
> assign instead of adding, and bacct sets per task identity fields
> that make no sense summed across a group. So this adds an accumulate
> version of the extended accounting in tsacct.c, xacct_add_tgid_tsk(),
> and does the rest in tgid_stats_add_task() itself.
>
> Sums across the group, ac_minflt, ac_majflt, the scaled times,
> coremem, virtmem and the read and write stats. Max, not sum, for
> hiwater_rss and hiwater_vm, a sum would be nonsense. Group walltime
> in ac_tgetime, set from the group leader, not summed. Exe dev and
> inode from the group leader only, every thread in the group shares
> the same exe. Well, the counter bit is a edge case within itself,
> dead threads counted once at exit, live threads counted on each
> query, the live scan is never written back so a thread is never
> counted twice..
>
> The highwater and exe reads happen at exit time too, before
> exit_mm() runs in do_exit(), so the mm is still there to read.
> Whether get_task_mm() and get_task_exe_file() are safe under the
> siglock there and under the sighand lock on the query path is an
> open question, see the cover letter.
>
> Link: https://lkml.indiana.edu/2603.3/10973.html
> Link: https://lkml.indiana.edu/2603.3/13249.html
> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> ---
>  include/linux/tsacct_kern.h |  3 +++
>  kernel/taskstats.c          | 24 +++++++++++++++++++++++-
>  kernel/tsacct.c             | 35 +++++++++++++++++++++++++++++++++++
>  3 files changed, 61 insertions(+), 1 deletion(-)
>
> diff --git a/include/linux/tsacct_kern.h b/include/linux/tsacct_kern.h
> index 000000000000..000000000000 100644
> --- a/include/linux/tsacct_kern.h
> +++ b/include/linux/tsacct_kern.h
> @@ -21,6 +21,7 @@ extern void bacct_add_tsk(struct user_namespace *user_n=
s,
>
>  #ifdef CONFIG_TASK_XACCT
>  extern void xacct_add_tsk(struct taskstats *stats, struct task_struct *p=
);
> +extern void xacct_add_tgid_tsk(struct taskstats *stats, struct task_stru=
ct *p);
>  extern void acct_update_integrals(struct task_struct *tsk);
>  extern void acct_account_cputime(struct task_struct *tsk);
>  extern void acct_clear_integrals(struct task_struct *tsk);
> @@ -28,5 +29,7 @@ extern void acct_clear_integrals(struct task_struct *ts=
k);
>  static inline void xacct_add_tsk(struct taskstats *stats, struct task_st=
ruct *p)
>  {}
> +static inline void xacct_add_tgid_tsk(struct taskstats *stats, struct ta=
sk_struct *p)
> +{}
>  static inline void acct_update_integrals(struct task_struct *tsk)
>  {}
>  static inline void acct_account_cputime(struct task_struct *tsk)
> diff --git a/kernel/taskstats.c b/kernel/taskstats.c
> index 000000000000..000000000000 100644
> --- a/kernel/taskstats.c
> +++ b/kernel/taskstats.c
> @@ -209,10 +209,10 @@ static int fill_stats_for_pid(pid_t pid, struct tas=
kstats *stats)
>         return 0;
>  }
>
>  static void tgid_stats_add_task(struct taskstats *stats,
>                                 struct task_struct *tsk, u64 now_ns)
>  {
> -       u64 delta, utime, stime;
> +       u64 delta, utime, stime, utimescaled, stimescaled;
>
>         /*
>          * Each accounting subsystem calls its functions here to
> @@ -226,15 +226,37 @@ static void tgid_stats_add_task(struct taskstats *s=
tats,
>         /* calculate task elapsed time in nsec */
>         delta =3D now_ns - tsk->start_time;
>         /* Convert to micro seconds */
>         do_div(delta, NSEC_PER_USEC);
>         stats->ac_etime +=3D delta;
>
> +       /* group walltime, same for every thread, set not summed */
> +       delta =3D now_ns - tsk->group_leader->start_time;
> +       do_div(delta, NSEC_PER_USEC);
> +       stats->ac_tgetime =3D delta;
> +
>         task_cputime(tsk, &utime, &stime);
>         stats->ac_utime +=3D div_u64(utime, NSEC_PER_USEC);
>         stats->ac_stime +=3D div_u64(stime, NSEC_PER_USEC);
>
> +       task_cputime_scaled(tsk, &utimescaled, &stimescaled);
> +       stats->ac_utimescaled +=3D div_u64(utimescaled, NSEC_PER_USEC);
> +       stats->ac_stimescaled +=3D div_u64(stimescaled, NSEC_PER_USEC);
> +
>         stats->nvcsw +=3D tsk->nvcsw;
>         stats->nivcsw +=3D tsk->nivcsw;
> +
> +       stats->ac_minflt +=3D tsk->min_flt;
> +       stats->ac_majflt +=3D tsk->maj_flt;
> +
> +       /* total tasks over the group lifetime, one per thread */
> +       stats->ac_tgid_tasks++;
> +
> +       /* extended accounting, summed except highwater which is a max */
> +       xacct_add_tgid_tsk(stats, tsk);
> +
> +       /* exe info comes from the leader only, every thread shares it */
> +       if (tsk =3D=3D tsk->group_leader)
> +               exe_add_tsk(stats, tsk);
>  }
>
>  static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
> diff --git a/kernel/tsacct.c b/kernel/tsacct.c
> index 000000000000..000000000000 100644
> --- a/kernel/tsacct.c
> +++ b/kernel/tsacct.c
> @@ -113,6 +113,41 @@ void xacct_add_tsk(struct taskstats *stats, struct t=
ask_struct *p)
>         stats->cancelled_write_bytes =3D 0;
>  #endif
>  }
> +
> +/* Same math as xacct_add_tsk(), summed, highwater is a max. */
> +void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
> +{
> +       struct mm_struct *mm;
> +       u64 coremem, virtmem, hiwater_rss, hiwater_vm;
> +
> +       /* convert pages-nsec/1024 to Mbyte-usec, see __acct_update_integ=
rals */
> +       coremem =3D p->acct_rss_mem1 * PAGE_SIZE;
> +       do_div(coremem, 1000 * KB);
> +       stats->coremem +=3D coremem;
> +       virtmem =3D p->acct_vm_mem1 * PAGE_SIZE;
> +       do_div(virtmem, 1000 * KB);
> +       stats->virtmem +=3D virtmem;
> +       mm =3D get_task_mm(p);
> +       if (mm) {
> +               /* adjust to KB unit */
> +               hiwater_rss =3D get_mm_hiwater_rss(mm) * PAGE_SIZE / KB;
> +               hiwater_vm =3D get_mm_hiwater_vm(mm) * PAGE_SIZE / KB;
> +               if (hiwater_rss > stats->hiwater_rss)
> +                       stats->hiwater_rss =3D hiwater_rss;
> +               if (hiwater_vm > stats->hiwater_vm)
> +                       stats->hiwater_vm =3D hiwater_vm;
> +               mmput(mm);
> +       }

All threads in a thread group share the same mm_struct, so
hiwater_rss and hiwater_vm are process-wide rather than per-thread
stats. Reading mm inside xacct_add_tgid_tsk() means
fill_stats_for_tgid() repeatedly acquires/releases alloc_lock and
mm_users on the exact same mm for every live thread in the
for_each_thread() loop.

Since mm is shared across the group, sampling hiwater_rss, hiwater_vm,
and exe_file once outside sighand->siglock avoids both the redundant per-ta=
sk
reads and the locking issues.

> +       stats->read_char +=3D p->ioac.rchar & KB_MASK;
> +       stats->write_char +=3D p->ioac.wchar & KB_MASK;
> +       stats->read_syscalls +=3D p->ioac.syscr & KB_MASK;
> +       stats->write_syscalls +=3D p->ioac.syscw & KB_MASK;
> +#ifdef CONFIG_TASK_IO_ACCOUNTING
> +       stats->read_bytes +=3D p->ioac.read_bytes & KB_MASK;
> +       stats->write_bytes +=3D p->ioac.write_bytes & KB_MASK;
> +       stats->cancelled_write_bytes +=3D p->ioac.cancelled_write_bytes &=
 KB_MASK;
> +#endif
> +}
>  #undef KB
>  #undef MB
>
> --
> 2.43.0

Thanks,
Yiyang Chen
