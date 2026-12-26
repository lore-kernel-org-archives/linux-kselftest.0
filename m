Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798312365;
	b=aHwZ7jKUkRJe/URh1+zxkyAfoGIS7PVTTI4S3uSe3OQxQx6MJQs1Z1ncdpyYlybXdq86
	 QvZMu4VmmNM63oEvYidvy68uDj0M5ON37QCOu+xsRWSFz9Cxm51f5yfT/VJK++bd4OJkb
	 4AEOoifsoH8gDtr286t6pV/7WGoqW+5zGDkBoGzoNqIc5nTjAIL4nFgHsOxB7XEat/OMJ
	 yxvhViEYVloiNTbqPx3Gwj2aG42wWoY3pTRrdhISvpu30XKRfwmwirx2Dz3m+HM1aYC8f
	 XwDqI/huwL4kOruRPc4l9VeJChNrN2ZsiWfVfx4IHc2nsYc/brjyhyudoF4hqw0lZew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=il8BewDbPGr6mpB2RG04iwW++4N4L691Anh+hLgWVzY=;
	b=1dOH4vXN3NpZ16HxOsqVCMa3TlCgSmHYDrqng5l7myhBNhBNDbTaBxA2on8tDQldhms1
	 Naprap9ZY4s0uvWiJGC0Pf8BXIHbxPXlcUE+b+IEO8RkQst0oVF7rP2jtJaa4jaVP02Z/
	 Hel7/hvpKL/qaju19eYEqRy4YT34o2Mw84cwJxZdm0YDrQpK1J/zgb+qRXHsP/4+EusUG
	 F1dGGx9Yo4riKMCw5PltRnUJfPn61+w8bZ/kLVDSpqsS5RTNyvXm7kp3m4okgwFjw5Jwq
	 Z3P+Ns040hrhm7HK/tUKYBdRKNJVWfcAjkwIphvBNOjZ+k+IXJaYjwd7glp1JPF++oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=w3DFj6bR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31285606A320
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 19:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31285606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=w3DFj6bR
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-682570df1feso135069d50.1
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 11:12:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798312364; cv=none;
        d=google.com; s=arc-20260327;
        b=rkVTEcKTJLiwlDxXtiPUdtmpUGaESkjyXPz6XMZXlOKd2VKTuEL0qIx2Qg5PN92wsL
         rAO6ZNUdb7fzndZUyIoFv7QWItHHJgJ8YwZL/HCyvTQRroLMiaOtwUf36Dl4v/LEo9u6
         ImTYL1ky8IfneeqlkqZmDtKKjeCLuusItSIg4m+EcYt+fr9sXivM9o6/CZ6FOj4VnPTy
         //7uMTkg09+7WzrVidpGm2lOZMfWdPljWrOE5s6Vzt18gV+Q9vo3bmqW3x832n+ifFdn
         IQlXwVSJ5HBTwNa0ymC624QRBEVnL3y+xIm9+xRfmu4HWJfhHIbeyTtxUWiMan7n3nij
         /GYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=il8BewDbPGr6mpB2RG04iwW++4N4L691Anh+hLgWVzY=;
        fh=QIls8vTGQ0bMFKDGvEU3x0EmeeIJEjlcY0GW3vVQATw=;
        b=TgN2T7OLQUTQbGszdAWHOlDsSELNQpw3FlS8ybo4CZS3gxbhiQsjpv+ntJ3njU+9gr
         e6N5ZjF13rOEu2mbnL/5BgWqeKd6Ozjteccx9ssAM1kkSxSkBP3yz1rdMZzMxkvNWkXM
         8BloBE11BGYRsT67LgqpSMj5g/yKGf4C12iutH/7dMZ5nMKySxEjMk7yoUYO22Y8YL7u
         5YOYUE2q8gEaMazM71G64vp6h1fc8SNIUSMALtsmYSkXu2eXLDTS888c8xg1JyNWUnNh
         MlLhda6nZEUfRiKWyBuApm6OY9zpe+zq2bnFhWURf4ho5xbISQbjN/tKXJgNA71E01oG
         28NQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798312364; x=1798917164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=il8BewDbPGr6mpB2RG04iwW++4N4L691Anh+hLgWVzY=;
        b=w3DFj6bRGnfqympoJRMyxS93XuGAU/S2XA17tZlPaIfpdIj+uHvfMgi7JXVDc+EuIR
         8t69q+8CKthcsHL8BpbQdL1sP4twDvzDuCbV6uOcfqMZ/yjdzOHy/Dto1AIuO0IBpt54
         pHgYpgu9aM0HRtaGPLrmhTjB3WTM85psR9UL8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312364; x=1798917164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=il8BewDbPGr6mpB2RG04iwW++4N4L691Anh+hLgWVzY=;
        b=qoMhfbS1wHQyKnavqf/Imu2o+mXXgIdVseDpqM7aS+D84RHl+T3J5AFzgZWZ4pNXNz
         fpZw1bB0D8Ux6axZfot+OjlSee/7TlmrHFxc7KWPPPZ02HUPL7ZYs1oAoyt8ACsOszQT
         a0lleHMTTHmM7UgPRq0hbd5rwPGzC5rKEVtl8e9lPwLzO/jD7L4n8zQMCix7gEHebHoI
         IdHmg2fVflxDXRD2ZiKPzhpiMRNrxgsVQtVFj9mrxWT/fxLzgvkoLjfcmll+XnB4ExjV
         9+eOere4+2ZZTFLRQ4Syv3sfGK9JufTjcu84Y2veQKxywTiUVac8su8Bkv673mnvyd4Z
         EfXA==
X-Forwarded-Encrypted: i=1; AL+hErGLTtmreDw1bXC5BsZz7REcmZsZoIxiwv0X+Iqg8Vh6DMl62DhP+PrR9dV24E5g3Fo0aOdy1xyC+sXuRzNcXFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH66v3NDl+MjGdyXWI58ACyRFyUUwlXO2rIDAAOZARo9XArcYxh
	h2gjTq51pQMFd7r4WvU7KK9pjDfJqUBMrUey0PmwHZlEP6VK+XNZLA1D3MehmFnBrJsIJXvTQHv
	c56tSOdklmpuPjg/AKWTkWaUYQvN6Ch+uCm1jJLh0
X-Gm-Gg: AZFdTZfpNdkx1IL2ZXVD7kv93dA8GVdJvph0HwEQGMkm+9n/qs/ZnyLjskUkOocX4WQ
	Xy+eeL6WFV6YVJou1kjQj9UsCilWvzz5LvhQ4wcW0QTOBp0sN7G9BHDQUW2a2M8JJLu2O7mowH3
	qEkbfuEB/LeHDjB9s3TFvpbhq63SHSAUv64KjshGBk6qy8kzHn+bAqxs1iwsEuIvVyW8zmddHl1
	dIx9iN0Ve85DvDO0eDSE9WU8K2g/omuO8j7J+HG/TlfSs/5+7SERiFeQfJgWybT8PWn46S2wsmc
	DUHfkrInWf4LSkR1HeqTLmBDJAg42ZgFz80LOSDmW/UbZCqjy8Fed0pfU2wxPNAAzJVZf/ATNOb
	JxhhJ43MahHzqCDTtqnPpcgenFlke5E9fO1fz5/8I6czGw3zlSiZtrrmDJp/E2Yyfxw858oNBYI
	GB3/DgMzT7c7dteRNwbQ==
X-Received: by 2002:a05:690e:4009:b0:682:bf1:d303 with SMTP id
 956f58d0204a3-6820ebc1c50mr5808525d50.103.1798312363998; Sat, 26 Dec 2026
 11:12:43 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A@qq.com> <tencent_C7DE5AEC3BAA62AC7268FD4E1B5854891F0A@qq.com>
In-Reply-To: <tencent_C7DE5AEC3BAA62AC7268FD4E1B5854891F0A@qq.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Sat, 26 Dec 2026 16:12:33 -0300
X-Gm-Features: Aa3M54raVA70vqZb114BJtfCk7k4udv_k13ImA9US6vXMk_YDEbgGcX4fY3Jyc8
Message-ID: <CA+NMeC9W9nxJUbPS0m3VfZb_jGiKjvmOEETX8n11PM_EhYRY=w@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] net/sched: sch_qfq: handle reentrant
 qlen_notify in qfq_dequeue()
To: pikaball <pikaball@foxmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 10:33=E2=80=AFAM pikaball <pikaball@foxmail.com> wr=
ote:
>
> qfq_dequeue() caches q->in_serv_agg in a local pointer before calling
> qfq_peek_skb(), which invokes the active child qdisc's ->peek()
> callback. A child qdisc may drop its last queued packet during ->peek()
> (for instance sch_netem feeding a zero-limit child qdisc) and call
> qdisc_tree_reduce_backlog(), synchronously re-entering
> qfq_qlen_notify() -> qfq_deactivate_class() -> qfq_deactivate_agg().
>
> When that occurs for the last active class of the current in-service
> aggregate, qfq_deactivate_agg() already charges it and selects a new
> q->in_serv_agg via qfq_choose_next_agg(), unlinking that newly chosen
> aggregate from its group slot with hlist_del() (setting pprev to
> LIST_POISON2) and advancing grp->S.
>
> Once qfq_peek_skb() returns NULL (len =3D=3D 0), qfq_dequeue() continues
> with its stale local in_serv_agg pointer and invokes
> qfq_choose_next_agg() a second time:
>
> 1. If another aggregate is eligible, the second qfq_choose_next_agg()
>    overwrites q->in_serv_agg and strands the previously chosen
>    aggregate: it still holds active queued packets, is no longer
>    q->in_serv_agg, and has already been unlinked with LIST_POISON1/2.
>    Subsequent class deletion, qdisc replacement/deletion, qdisc reset,
>    or netns teardown enters qfq_slot_remove() and faults in hlist_del()
>    on LIST_POISON2:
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
> 2. If no further aggregate is eligible on the second call,
>    qfq_choose_next_agg() returns NULL and qfq_peek_skb(NULL, ...)
>    dereferences a NULL pointer.
>
> Reload q->in_serv_agg and retry whenever q->in_serv_agg changes or the
> peeked class becomes inactive across qfq_peek_skb() (bounded because
> each deactivation removes an active class and reduces sch->q.qlen).
> If qfq_choose_next_agg() still returns NULL, warn with
> DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) and return NULL.
>
> Discovered by an AI code review agent and reproduced in QEMU (KASAN) on
> an unmodified kernel without error injection using the two tdc cases
> added in the follow-up patch (a root qfq qdisc on dummy with class 1:1
> hosting netem delay -> pfifo limit 0 and one or two delayed peer
> classes).
>
> Before this patch, tdc case 7e31 triggers a NULL pointer dereference in
> qfq_dequeue() and tdc case 7e32 triggers a LIST_POISON2 GPF in
> qfq_deactivate_agg(). After this patch (built with W=3D1, KASAN, and
> CONFIG_DEBUG_NET), all 13 non-scapy qfq.json tdc tests including 7e31
> and 7e32 pass cleanly without warnings.
>
> Fixes: 462dbc9101ac ("pkt_sched: QFQ Plus: fair-queueing service at DRR c=
ost")
> Cc: stable@vger.kernel.org
> Signed-off-by: pikaball <pikaball@foxmail.com>
> [...]

Looking at this again, I see a case that still causes an oops...

It's essentially the same idea behind your reproducer, but on
agg_dequeue's peek instead.
It needs a qfq as the child. Something like the setup below:

tbf 1: (root, rate 8kbit)
 |
qfq 2:
 |
 +-- class 2:1 (weight 1)
 |    |
 |   qfq 3:
 |    |
 |    +-- class 3:1 (weight 1)
 |    |    |
 |    |   netem 4: (delay 100ms)
 |    |    |
 |    |   bfifo 5: (limit 500)
 |    |
 |    +-- class 3:2 (weight 10)
 |         |
 |        pfifo (default)
 |
 +-- class 2:2 (weight 10)
      |
     pfifo (default)

Now say the inner qfq has two packets left, A and B, both in the netem
class, and B is larger than the bfifo limit, so it gets rejected:

outer qfq_dequeue()
  agg_dequeue()
    qdisc_peek_len()
      inner qfq_dequeue()
        qdisc_qlen_dec()                qlen 2 -> 1
        agg_dequeue()                   takes A
          qdisc_peek_len()
            netem drops B               qlen 1 -> 0
              outer qfq_qlen_notify()   class and agg deactivated
      A is requeued in gso_skb          qlen 0 -> 1
      returns the length of A
    list_move_tail()

If the deficit is smaller than the length of A, list_move_tail() puts
the class back on agg->active, but agg is no longer in service or in a
group slot.
After that cl_is_active() is true, so new packets don't schedule the
class and it stalls. Deleting its child qdisc then calls hlist_del()
on agg a second time and causes the same oops you reported.

To be clear, the idea behind your patch looks fine and is not the one
introducing this issue, but since you are already touching this area
you could fix this one as well.
What fixes it, on top of your patch, is decrementing the qlen after
agg_dequeue returns a packet:

skb =3D agg_dequeue(in_serv_agg, cl, len);
if (!skb)
        return NULL;

qdisc_qlen_dec(sch);

That way, the inner qlen doesn't reach 0 while it still holds A, so
the outer class isn't deactivated by mistake. hfsc_dequeue() already
does it in this order. WDYT?

cheers,
Victor
