Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798484590;
	b=aRRf7do5EcEcCjxCUII+KxLMo6EPhSVvptiQReAlfYm/NimRBdHZvSTe2R7+s4WFmIFy
	 +uucSJrf3AnwyM5fCscxR0Sio7Nu7hP7etsVUnCpyFAoSrXX0ZeHO0EuBvS5KktmWwfg8
	 8vXSpu6d4AeO8wZiBEPVTIttdXr2NZxQbuf8ZFC9kIPLahn0sRE3a6XLMveUE/+qI3uqc
	 g2s4tk5vNuDSGJy69ZzPxAEhcs1cs8p1DETe7rG3zd58Xe1pxKl/pFLyYUhW8qdluxp47
	 vkjWeDf+E2MPb8P6Co+GeAntbAZu8/UYa1yXN9pEVWHFszcpf1wjiJ+MuIPz1nUuEUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MwjSkASXvQgqQ/5isQir3b4L+7QotFbawVtUbf4pvX0=;
	b=29wGLfoxkG+YAxH7fiKdJxc6YV3gYpI1XeYZgJEQCuj+JU8QYwxPCpZjOJ3esdxak1kb
	 +ljuzshEwPCX2g+MGvshQTpoh7515J9jUZ1OmhQGI5BvAEywzeGrR1/vcMQ6fRCToyAzG
	 MkxSKZEL+vyymuXLkyzcCWm9T1cvxBnE5Cm1SgRMab+5udiuZNOUX22HjAT5tIR/fQgZ8
	 pq3wNDViBFvO0OB9BnBaLL+o4R5L0qHPBZAnkwpK/KyuYTTq9tza5JpfmD82u+sWJWY4y
	 p0Tma6xLNqTTbBbKJHEhAbDl5zM3pKgZVgxK8Q7TKvmHKPCeMB5hRB52XSgEdEOPisw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=FiB1OWnn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C477606A31F
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 19:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C477606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=FiB1OWnn
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so7792439a12.2
        for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 11:03:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798484588; cv=none;
        d=google.com; s=arc-20260327;
        b=JvjJYLRvyRR3SNf4chq7z/NeYCZKn7mrOW/MF9eyd0flYxlT8UVZlPoYtkzn7XyySi
         MzO+ioEwxLKDWZBYrlmbFBTx1mV9BcsTzM7UOV80pAwDl/iEuYWg57Z8+BRHyw8PJbAL
         1rH3tjoyUsWJPyBXMBs7B3n9h/AxBe2Uy8/7VlMwwSSeXwoLlrk7io60e8KiUVRLmag8
         GwhlViTVw5r1tAL2b+XQ3nWEPydfSlK3nZNmNsuoE8QU9V4q3Z7Qlq7dbV7U9oknExO3
         M9nrWfWfMuvOmSXn9UoxzjwuNEsH+jNyir7Je4NNNe7toxmUAn61PIwsjYsIWWHuRMKh
         ZhxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MwjSkASXvQgqQ/5isQir3b4L+7QotFbawVtUbf4pvX0=;
        fh=zEq2pnwVU4k6dn+VIIljbP7j4RKJYbE/GaTAfvFQ8yQ=;
        b=MnlfcHwzofjiL/1OI4hTReT8GbP1uNMYe0LbWaw6rVJcnPOhmrDb1ms0qCA9gNrRgQ
         GKDUwf3CV8R5m6p7SwKpD7bWTCphWX7TwwvD/UQRq2CmtsdEswBrYCHxEdzzgzCriyAT
         yJhab/oKHPQqTvkb8HrlM6ngjWdThzxgFp9HTul1RWNkYjSWHLJka9raWhwQFrp4Lb1Y
         H/K+LUtHlnU3YfFXFUNvBAIToTIMhUw+H/YJb0OVyMgIaZvvCk5UQ7XIQVyE6iT6Ymuu
         fKktFDYPNPbg+Qdl+V+VfVD1J2Y8udZQ7sm417gTOVYSe3aXULETXRPl537p2d6YmlLm
         vyAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798484588; x=1799089388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MwjSkASXvQgqQ/5isQir3b4L+7QotFbawVtUbf4pvX0=;
        b=FiB1OWnnVZzE0u4FHe2R/QHXach8C5nZpMV0qRhpibKYsvxbDlZjpgK63ZeVz5y3yR
         XKQghK5YnokVUGSDfV9y1Gt72lu6tIf6/UbWJFBm2r3I2QQtAbKbh0lmqu0Lv6k19UiK
         7vwqM6qDjQYeW2/dKH86ku7H9BzoFzKBVsdDA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484588; x=1799089388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MwjSkASXvQgqQ/5isQir3b4L+7QotFbawVtUbf4pvX0=;
        b=1dAihcsZSLBbEE+j1WjuJ00pedkgvbzk1HdQpvdR7zGTAvSyaTyH9Mqlob6RVLLnUq
         UzNbBAfk9mS6aX8PmsunfUhwEkwelPimyjBKz0F1PKpIJfkSULQ2R65Sa7GtJPdXC7WU
         0U/nCr7NTj4Udj6LBtehK9zpbuinCp9RDyCBo51vPNn9O03ieh0K27J1NIaVrQIM4sl/
         rRqeSFBjCKc/Ldrmuppb+gKLRf11idKphJ2KVN28tizWm+s/hnVu6GzdD6VSIKFF0bpf
         pVkDwO2MuGBqc+PYMCH6nKALuxUwYs9sz7KR0YGup58Uz1cq6rjunOfu2gDkTmqDFsKI
         FlSw==
X-Forwarded-Encrypted: i=1; AL+hErGN7FL8e0LQnxObC47RZO3Juinf1OxO51h6Hw9AoRIKMfCfA69Qqmb5JTZ4JQFaTAJ+d3a34qbuGl1ZYzyTeWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwm1AMIuz1xisHW/4i64Ck79hzYfLYJFXDTU6+bBkStBunpm7C
	PSo8ssJHYuR+iN4JY1lZYgilpjeiIDTPBzNvVZFwHmGz2xxbEx7R/9nN+YYJHCz3kP+vII9drDF
	EgOyMh2yer1tT2ArRX+55iUd3by/mnnuo2BKPDHK/
X-Gm-Gg: AZFdTZf3ULZGyxo4lvvt+9TovjQGz9aFQw99Fj45KhBgjTbwLvgADRJtWZLGyCeeddP
	F38rX+uHn/tHUxPgRVbA34k3+Wl1ruBmt9qOg9qfN3j3DKTL4SsxBrRMkuquE9rRNLDaDHQdXIO
	cUnpGTjmkH80N8/0aOoJtdf6T60II5MND1ZOCWqJ00bUgX3jgT75WbAVlOTuma00YIG2zzJXH1W
	BSJF1qVsYQzMwUcD2wwvUEaOwZPyIti7kPayriU02lkbVgKwwU7CiOz3Ro0DlDP7XfRVyLK2AaV
	2ltO8QCH4ZhYcvQw/mgEcQv/ya/nzlRKHkI9BHJT4CT6RAy9iHaCCD3h8Bb64RRmnOoNRppHzEB
	LptEhRbZMX7MuU7qjEvFMf6X3TydqRG5acNALDKTxWF8i6+Lo3z7E0lWPgRKxq5QJ9hobQQeO
X-Received: by 2002:a05:6402:42c2:b0:6d4:6572:508 with SMTP id
 4fb4d7f45d1cf-6d999d37dd2mr4882738a12.20.1798484587835; Mon, 28 Dec 2026
 11:03:07 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_6C12AC5A69314DAF5A28897FDC1AEEC3AA0A@qq.com> <tencent_78FF54D56AB548AB681ACDC25C1CECD66405@qq.com>
In-Reply-To: <tencent_78FF54D56AB548AB681ACDC25C1CECD66405@qq.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Mon, 28 Dec 2026 16:02:54 -0300
X-Gm-Features: Aa3M54qeOBCVafiW0X_X53iWpEYEWQd9Zbq8L_CHc-SI4-1Cd0FUyOQkDspHFCo
Message-ID: <CA+NMeC99z7po46a=Rhw6uA8S684NEKTQKxTd-iv5VXHeNW9tMg@mail.gmail.com>
Subject: Re: [PATCH net v3 1/2] net/sched: sch_qfq: handle reentrant
 qlen_notify in qfq_dequeue()
To: Hao Chen <pikaball@foxmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 11:28=E2=80=AFAM Hao Chen <pikaball@foxmail.com> wr=
ote:
>
> qfq_dequeue() caches q->in_serv_agg before calling qfq_peek_skb(). If
> the active child qdisc drops its last packet during ->peek() (e.g.
> sch_netem feeding a zero-limit child) and calls
> qdisc_tree_reduce_backlog(), qfq_qlen_notify() synchronously deactivates
> the class and aggregate and already selects a new q->in_serv_agg via
> qfq_choose_next_agg().
>
> When qfq_peek_skb() returns NULL, qfq_dequeue() continues with its stale
> in_serv_agg pointer and calls qfq_choose_next_agg() a second time:
>
> 1. If another aggregate is eligible, it overwrites q->in_serv_agg and
>    strands the previously chosen aggregate (already unlinked with
>    LIST_POISON2). Later class or qdisc deletion enters qfq_slot_remove()
>    and faults in hlist_del():
>
>   [    5.827915] Oops: general protection fault, probably for non-canonic=
al address 0xfbd59c0000000024: 0000 [#1] PREEMPT SMP KASAN NOPTI
>   [    5.830230] KASAN: maybe wild-memory-access in range [0xdead00000000=
0120-0xdead000000000127]
>   [    5.832782] RIP: 0010:qfq_deactivate_agg+0x1a3/0xc40
>   [    5.842289]  <TASK>
>   [    5.842538]  qfq_qlen_notify+0x1b8/0x260
>   [    5.843489]  qdisc_tree_reduce_backlog+0x13f/0x440
>   [    5.844013]  qfq_delete_class+0x24a/0x530
>   [    5.845912]  tc_ctl_tclass+0xf5e/0x1230
>   [    5.851647]  rtnetlink_rcv_msg+0x37a/0xab0
>
> 2. If no aggregate is left, qfq_choose_next_agg() returns NULL and
>    qfq_peek_skb(NULL, ...) dereferences NULL.
>
> A similar issue exists for nested qfq because qdisc_qlen_dec() runs
> before agg_dequeue(): if inner agg_dequeue()'s qdisc_peek_len() drops
> the last remaining packet, inner q.qlen transiently hits 0 before the
> dequeued packet is placed in gso_skb. That prematurely deactivates the
> outer class and aggregate before outer agg_dequeue() moves the class
> back onto agg->active, causing the same LIST_POISON2 fault on teardown.
>
> Retry from the top of qfq_dequeue() if q->in_serv_agg changes or the
> peeked class becomes inactive across qfq_peek_skb(), warn with
> DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) if qfq_choose_next_agg() returns
> NULL, defer qdisc_qlen_dec() until after agg_dequeue() succeeds, and
> update agg->budget and q->V before agg_dequeue()'s qdisc_peek_len()
> (rechecking cl_is_active() before list_move_tail()) so any reentrant
> deactivation sees up-to-date service accounting.
>
> Discovered by an AI code review agent. Reproduced and tested in QEMU
> (KASAN, CONFIG_DEBUG_NET) on an unmodified kernel without error
> injection using the tdc tests in the next patch (all qfq.json non-scapy
> cases pass).
>
> Fixes: 462dbc9101ac ("pkt_sched: QFQ Plus: fair-queueing service at DRR c=
ost")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hao Chen <pikaball@foxmail.com>
> [...]
> diff --git a/net/sched/sch_qfq.c b/net/sched/sch_qfq.c
> index 3e2b40b..fe2b71a 100644
> --- a/net/sched/sch_qfq.c
> +++ b/net/sched/sch_qfq.c

Aside from the 2 issues below, the patch looks good to me.

> [...]
> @@ -1002,10 +1003,20 @@ static struct sk_buff *agg_dequeue(struct qfq_agg=
regate *agg,
>                 return NULL;
>
>         cl->deficit -=3D (int) len;
> +       /* If lmax is lowered, through qfq_change_class, for a class
> +        * owning pending packets with larger size than the new value
> +        * of lmax, then the following condition may hold.
> +        */
> +       if (unlikely(agg->budget < len))
> +               agg->budget =3D 0;
> +       else
> +               agg->budget -=3D len;
> +       q->V +=3D (u64)len * q->iwsum;

Moving the budget and V updates here fixes the accounting in the case
reported by Sashiko. However I think it belongs in a separate patch.
It's still an issue, but it's not a regression from your patch, it
only hits an arcane corner case and causes no crash. I recommend that
you drop this part from the patch and send it after this one is
merged.

>         if (cl->qdisc->q.qlen =3D=3D 0) /* no more packets, remove from l=
ist */
>                 list_del_init(&cl->alist);
> -       else if (cl->deficit < qdisc_peek_len(cl->qdisc)) {
> +       else if (cl->deficit < qdisc_peek_len(cl->qdisc) &&
> +                cl_is_active(cl)) {

I believe that the cl_is_active check is dead code since you are
decrementing the qlen only after agg_dequeue returns: if the peek
deactivates the class, the child is empty, so qdisc_peek_len() returns
0 and we never get to list_move_tail().

cheers,
Victor
