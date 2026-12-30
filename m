Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798630059;
	b=UviPs19NVHCgJo2GXP7rvGyMMvnn4OtaJ4eFdr19zneBgkBWm+lZJuIUBSPb0gLodFRz
	 YUII9k30tkjnau85+0mvTnOBD89BE2WrlT5OKySn1WzgDklmbnyhfr869yipSFsosxPSh
	 dzANSYK7bhNVDqUNvlYVUyzbNcoLS1cZyY/vlj68UA5c1fsEFGZV2OENJCHldsP2E0viV
	 cJFpoYtRZOzQS+hCZ4yDrKWr9wz8lU1DF0MavNOu+NwEMLfTJWWhDWv7eUPoTQgN184fC
	 devL4+WC0icKm3zp0KnuFS1YJ7wBh3gsw0u08bt/+BvV0hiWJq9DJgW5UaRed6AmoOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rJFFlj43g+xMnVmL5huZshj7s+nSoIZYYFEgd5Zt+Xw=;
	b=kQTlQODNOJ+n7htb3Wqa2iMgZo/qbfbOlA1QbYHNGy0qMTu3iHihN/2G3keyjDjgV+c4
	 DazmjG7O05t6LLK70kf5yVWvj1yIRxLH+kZHqYpBbRNrHDfb+rEeTKOsRMCtJeXlVOua4
	 bUP0ljzZDx0lHfntc5mkpczzxaCylvj+eu0dAsOHZUmS6y3h2mlqXdMU0cYWU8LJujYHL
	 yaNX38dwLuB4NjTyffN6x0dU/FtK9ExXzSMsBwLnECNThZVPdjZDl3Rb3QzRiXRG1dsAa
	 epQFXWf2P9rQLhSTIxKCNWJZx5jhhX8/ttN4/gemXHlj4nmDRQRv866bvs8LhNYNoOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=jppnbZX3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B7D606A682
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 11:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B7D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=jppnbZX3
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-6820c83584cso5998457d50.1
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 03:27:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798630058; cv=none;
        d=google.com; s=arc-20260327;
        b=FVFj1LYVOAbkfVyEqWrK/Ecl8rSQFrP/pmjyXZuoXgTwOqpsAjdILA/ECgDvXZb1eJ
         WMWl8QnrlFLxRK7XOP7FgT77wEUCBkcdWpaggip0YnumchWNkCQ849PnatnZznwjxSnR
         8wLoImqzMowdVjfgpDGDT4hRXD8WFq+v7PJlz03Eih6Ow6P7Pj97bql1qjlFQ2A8Txe1
         BbE4/E8l0eIfBzZOTpjsQB8uOCS0e0hNBVB1ksInuR8ej1K9PIhfFvmId+1U6DZiVDrD
         WqRy9FXgm9ML9nAWoPOAERsw04I2OTg1BEoaXNvYULtoZ+x5mN1rQvx4/jfStg8faBKl
         fDKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rJFFlj43g+xMnVmL5huZshj7s+nSoIZYYFEgd5Zt+Xw=;
        fh=5aeZ7ciBVFV/FmAvP6OImZ53QUE+d9hqfWkEQvor7dY=;
        b=cexEJl9+sVvzjGaRYofPTed3FQJ7TY+jgO+8pdk3uxbbIhwKBhHqCs/AHLhFdrzkwZ
         p3SIpmBv9RrODk4o1K4k8oI+E2rK6EjLQyJsYRyHNmnju6xr/xgCwqTZyCEaZaNFGaPe
         uRe7DGHJF7EROn2Y+lq6hSC33bPDcPGwA5ztwYBvhllL5zBiUSUHNCFLtamLM2a9fTyb
         5zubeVVpeo8/6nmdIXI2zlFgKfKkGnRqwyXw1wimovcvg0Rhhx+5d0x3IPzGvgdaDA+E
         PnxK0o+C64bACfUghFYpVtAHWIDn1SJczrw4y0I+zXxPN999WtsUN5yD5rpTuXoN9lCP
         lg6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798630058; x=1799234858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rJFFlj43g+xMnVmL5huZshj7s+nSoIZYYFEgd5Zt+Xw=;
        b=jppnbZX3uCXzgJ/ujHErCEHnl70jr9IptpxL4heoY/ae9P3Hx+6OmT+S1QOrlgU2h0
         Pnsjs3ROl+47uvBlAIXyu7fsLzRFHJSTx0UxEqpnEixLzmh0AcBQIJP9JFMiYuqbKWtw
         qAk4me7s3o1gK6EMNGJOQLquEs/9PdyzoWkV8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630058; x=1799234858;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJFFlj43g+xMnVmL5huZshj7s+nSoIZYYFEgd5Zt+Xw=;
        b=tdUVuIDnGif8f+Jkk2VkZtASR2/81gpYLI3tWXD0L6Bp+CGR1uMHA2hbCNOD2RZn6g
         /kXGyN1PbaPaoMuLhp9hURZ+d4WCkW5B2pzjbgOGFS+fffZo9s79VY012Z8a5+oB6OLd
         4joZio/+qLv65QvdZI9auPmT7Vy1fza77WVANcZwzEA6OtA2wD7C/8zO7muHSCRuADZ8
         AVQ00J+H7wZQax2wQ4Qcd7ZwY6bUZjcBoH3g1yZIfCiSXLm4sTXxabiz6u+eH83LmIXN
         BFCWPmr6aCYHJmOVfkpWzAr87ejToYjVJsLP+5T6LvE02GhnAV+mJyJ9N/eF146TW1Qm
         /QXg==
X-Forwarded-Encrypted: i=1; AL+hErFRnnfwfvqocZM2b9ZKmNr3oyWtSyL4Wc+dDsKoEJ1Q27rlX0mjd8VRcNIs1SBjV9rtnymqgell96YFQLVnyVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWnrQ2wnafzA1/LTSWzc8r6t7gSyVTRhNX21jg26ids+AKPWvp
	AcdY3QTGivWbW59IdElG0tFr0KVu/kh4twa3j/J24BLFhFBX6AsGIcibdgOfcKGIqhqTAp3Skjs
	rO1LXqniHrN0Sdt2gqrtfoe5J2dWON9yfpSb2jK8I
X-Gm-Gg: AZFdTZdKrifzmrgoFQOMgi9TaFZsGJhw8Pka3gh2iJKULg92yDi6VCmQQxl7H90eQtR
	YystgOj4NSjXfKQNIx2+3aNZ/Ly8dJ89JP+uojhHR/YZ1B4xVFpeLKqBRnzprylCzmc08V1tevA
	t5lyyRmBqPwypfAKG9Ci2BZ81FoUfUXDYvMuH66UswHC6AkgsesIRpZUKpQrT4OfgImHhYnbjKP
	i+yGzhZphwoMyqmL+wueK83C+Iwbk1UEy2OhogEmzmMZpd9piS3yd4Pjbbtg06plbE/A89TwrUM
	h6YB+4ZITgfz8vdtclOq4uL1px1YbgfDnFeKNNrmuqMc9k3Dn4WkuzuKDZODrcPLfd/tqU+MbMQ
	4Nlw+O4lnBNomxfrW6qF4SM/EHRNSJ/UFYZlR5KGxDvo+ilUfIQ43vAsydf/Ck/gpPMgWyW1GUy
	U5SAVtlQvaxDVpxPg=
X-Received: by 2002:a05:690e:169b:b0:67b:f57b:e85e with SMTP id
 956f58d0204a3-6820eba402dmr5905672d50.144.1798630058003; Wed, 30 Dec 2026
 03:27:38 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_C04E4758648883DD6AED07A946AC726B350A@qq.com> <tencent_E25F16C4E231B7D2FBB7AAC6AB3B5A0ED308@qq.com>
In-Reply-To: <tencent_E25F16C4E231B7D2FBB7AAC6AB3B5A0ED308@qq.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Wed, 30 Dec 2026 08:27:27 -0300
X-Gm-Features: Aa3M54qJxCzJ9fyBOdanseoG6tc7KbU9pKlw-PVR9TY2465Yx_iLW77KKC4LyJM
Message-ID: <CA+NMeC_19jtfTfnFfQus-yjcxj8wFAqx=NV1VHrMcLyT520rCA@mail.gmail.com>
Subject: Re: [PATCH net v4 1/2] net/sched: sch_qfq: handle reentrant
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

On Tue, Dec 29, 2026 at 11:45=E2=80=AFAM Hao Chen <pikaball@foxmail.com> wr=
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
> NULL, and defer qdisc_qlen_dec() until after agg_dequeue() succeeds.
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

 Reviewed-by: Victor Nogueira <victor@mojatatu.com>
