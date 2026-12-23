Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798063557;
	b=0IA1gZPRxRGqPcEGWuy5uAnOgN5in7wEOBrDn63s0GtILXA7AD2Ahcy9zcVMKdzHysRu
	 ZUewygRCiD4G9+AH8vC1aBWxXvnYRFhFm5qIPgZu33YRChcPZP/GUEM9d+GAv+t3zkx/Z
	 S+KcPmwbApdSg1V60KdM4uJU8p7XhJiH4kc2+jJDCUxwr5m6z16k4yGpVvxj+Wk1wjbOu
	 3qE5uL+tg4KhKfbMucxF8Ur4sEaJRaNaWMCkpXlDuraBestcqxi0T5WAu4PXM93xNQlRs
	 8d7WdOzcmNYB5ZzpxbPueStukPV11xqhzhQKJvPdvxqXckKveemRISi9VLwj/jwMOlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=z3QxHThYYokwExog54Uf/+BIsTrJbnI9E5sHvbYzS28=;
	b=pU6Rs1a+PjXBFClm7J4jjl3Dx6p5QJIvTI1Bxogw2PpvroVq9oSloT0JVCckQ5IotKPS
	 Vrw4stmny5vs2q1noQWlbrPZElygDQFNz2d7KBRR6E4hbenThlu9/e3Qphk8KBndyfa7J
	 1ZME5/X14RV5eJNO3bWaXOGQ8Z89oRwIgtIidi42/Lbo29o2ctSGZkhHGhCLuHwrMPtCD
	 6s9nCJBeFjCZMqjq2TxeaVg2tFcq678/KfGDoGJt/K2FEvUiowV0Kwd1yoI2vTHt2dpge
	 Hx2rmHH+mYTOj0tK6YVv33W6CmmuSBMgFOWRGLRTu4Q5YEto1NyHZnBROJp9zyaFGTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=saZ4r9WJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26357606A334
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 22:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26357606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=saZ4r9WJ
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-95275a6db79so227391585a.0
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 14:05:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798063556; cv=none;
        d=google.com; s=arc-20260327;
        b=TCYvL8AmEqwwBIP2BSvKqTnQhFxPHAwrj9i1OeS+4y0Uw0OS+RQt8aDLEXNGChNJB8
         Zifddf8Cv/FoKIyJ8/JoJ1mwHscNmMm3sEmKytFbXlY+60VgkxzJjafqNMHxUGbleuep
         u9+j5dSmnYTnv+qLKUauvdugadWDNU6Ow9Hh8ptcVvE5k2Zea1YKP1Aq52x9TTe1L7FZ
         T8TItNTAsX9RWom61dGzUH45Dg+dS/9geQYIP1GmUPsqv7jsjoFJa+mjPo1d9sjv9/E8
         4RnZaekJYdfWYfvnZJKq5YvaU2DG3BW2gSBGJzcOMx+cz3HghsqWU/BWSh5YCmzo7qUi
         YO5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=z3QxHThYYokwExog54Uf/+BIsTrJbnI9E5sHvbYzS28=;
        fh=fiKaeQoWE+PfXsNsWzcY7G77NZMSbQbdS8+tH0LV3hk=;
        b=pG44BV8eObjQGOnzeNRGAyRhEfzv8f5PEAO2YSnrh7YWiskK6y2UPUV9hNzbW97V8z
         Fjs9LJHp0KWHzanylT97TxpZ1U7p7PLunvDqTyROYoCi7pZlG7gcsM2tlyzCvOrKih1C
         pzhnTx1GiEaSZuiBOBLcpVMmU+/PtHoOpyfzeTT5KKZCDunJHpiFGUs4NFJ7/koQPs/y
         zFNr5MGDkaC8F9jKmd9bVqr1SUHdobUsp0YsDFPllWCbwXiJ4Im67n8EKdWaXR/hQEYu
         pK1aitBI2OxR9t9MPcle6gspky0iPFHfxWtk8YhNndYFraf2jr2BJLXgejPmYKbJmBjs
         cOug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1798063556; x=1798668356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z3QxHThYYokwExog54Uf/+BIsTrJbnI9E5sHvbYzS28=;
        b=saZ4r9WJeO5tQAkQmUNbGn7UTt9xe1hQ+c5UeQ5R+1SFkSxO+DPcbiO1pJvV/a1tBd
         TQ/3UC7/AIYeTnp9Nk+ZGlXsCWcw+BFtmFhFPfRTUXwMUNXeifPc8yx6oA60xumnaSlh
         FQnhYdNr8vaDvC/Bs1Nu6I3757MrJg5cMxDIVE0/CNY+7x6JTfUOxAel3IO+0RfXYY46
         +HLs64sfVUUGzC1x2MUk47hDO0lc3R9ycSl2Q7D6pzqUdlzyBgb0Oz2xzQ0L5yLRiucP
         ryg67t8dkE/9vLIkd6CU8sNmLfTEKpFMyRGovE9ZnfY6ZO0s0sxokldlAyu7E9cwu0cv
         ekHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063556; x=1798668356;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3QxHThYYokwExog54Uf/+BIsTrJbnI9E5sHvbYzS28=;
        b=2z2sR8qF9MryJcKjA9cLPU9IFO+d1fzKv4sCyvpdiMBgcOZ4wctlcZ3oxpw+IpUu6Z
         3BfICjlB0ts5RelXvl4pu1RVL7qkJRNBjxLZt+1Psr5LlcUC1BWjCBgkarwMH8EwPL0J
         668Wi5C7yIdUgzGXDoOzY9cbY0qZUbSq870kUgseC9AqPdWXkdWMJjmTDTWdYRgvrlPP
         CWQM27uzgb5uOjTWt+Q8eiRXf64OwDe2Umw8t+HZ606neF3qnKXwk/E0xJraY4A2WHcz
         MJVyxwEK+HEyl3W+qcpmdbP/uYpcMfGV4mIJjchhHvfWgKJ0KMd0350GI9YVSEZVKcqT
         8STw==
X-Forwarded-Encrypted: i=1; AL+hErGOyv4/gLV8tDHOXxJFQ8fedjEMI+pegbEs5W6uT5AyRv3v9/yLKEqulbTFRcOgZdfCQwfq2DYVXH5ccH07iEE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN7Rq46/6pXyvuSWvRd226MHPxVX0vCsahny+/FWPjIPYkwEYD
	uiTattG+B3dT+MSuoMW3ZQ8dVJu6ouF8wgxdwSmQo7p5BrisDv7Pq0NqrDhWE5hlhC1KB+nnnZO
	ucp3WuJ1plLRY0J/TbFFB9/6MkzAa7QJVJVZRpB24vQ==
X-Gm-Gg: AZFdTZebAmalE/4+yHNdUK6abaGIccoCiJfRpeYQr+tECp7H/IvIyNielEkihSEXBy8
	/bf5Yv/PmT72H1fHYpGmhvf3GUYLzm4wOyYRv5YWnYPJjjCyQ/ThfFhzLnS4N5IuIktPCbS/Hjs
	AgetI8UexWTOlwYZCqUHvK7cshAjJWU0cH/aulzVP7sVzRS7YVdvzbaHR9KM1a/k6SkmkC/X/0O
	k5RnDjczuJ3WJA79IEpmm9Ra2Pdck9/EbDD7pcVKmlxmICP9aLMHPHEo9i8xJNzKIjdhl269U3K
	tMIxWDjSbAEA5Bfpk5XGOy1WbVqv0mbS8qhefeGK/E5nK1TvygdzZoxLJyK4YF7pJMjmIWb0rY+
	WQHFQ/pzIp83bqy/7DDecetI45uUGw24HB/jNQT0+vU7gXFs3oxBbQz7nex2Itemd68SNRaEd6p
	frlB+uuOBUNS1fkFMsCA==
X-Received: by 2002:a05:620a:c44:b0:954:6518:8b9e with SMTP id
 af79cd13be357-9562d183e82mr1238187485a.74.1798063555976; Wed, 23 Dec 2026
 14:05:55 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223150506.447388-1-changwoo@igalia.com>
In-Reply-To: <20261223150506.447388-1-changwoo@igalia.com>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Wed, 23 Dec 2026 22:05:43 +0000
X-Gm-Features: Aa3M54p1UNg4CEzkVOAeYoXybwP-r_6RWw8Uhs2Fuo3d_3JPIhGrIyE5Tk_iKNM
Message-ID: <CABFh=a54WovW-EQ6k3j1dRrDqPf299bnVT7GV=xpEWGsj8ueZQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 0/3] selftests/bpf: libarena: Add ordered-walk
 and lockless-peek support to the rbtree
To: Changwoo Min <changwoo@igalia.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, david.dai@linux.dev, 
	Gavin Guo <gavinguo@igalia.com>, bpf@vger.kernel.org, sched-ext@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-dev@igalia.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 3:05=E2=80=AFPM Changwoo Min <changwoo@igalia.com> =
wrote:
>
> A sched_ext scheduler can build a task queue on libarena's rbtree, keyed
> by vtime, in place of a vtime-ordered DSQ. Such a queue needs three thing=
s
> the tree lacks. This series adds them:
>
> - Serve equal keys in insertion order, as vtime-ordered DSQs do (1/3).
> - Add rb_next(), so that a consumer can walk past tasks it cannot run
>   in key order (2/3).
> - Cache the leftmost node and the node count, so that other CPUs can
>   peek at the head and the length without the writer's lock, like
>   scx_bpf_dsq_peek() and scx_bpf_dsq_nr_queued(). Add rb_init() and
>   rb_fini() for a tree embedded in another object (3/3).
>
> Each patch adds selftests, which run with:
>
>   $> ./test_progs -t 'libarena/test_rbtree*'
>
> Changes in v4:
> - Rebase on bpf-next. No code changes.
>
> Changes in v3:
> - Make the lockless readers static inline. A plain static function in
>   a header fails -Wunused-function under -Werror in a file that does
>   not call it (bot+bpf-ci, 3/3).
>
> Changes in v2:
> - Drop the comment on the insert helper and keep the name
>   rbnode_least_upper_bound() (Emil, 1/3).
> - Move rb_next() before the caching patch and into rbtree.bpf.c with the
>   other traversal functions (Alexei, Emil, 2/3).
> - Hand the head to its successor at the top of rb_node_remove(), before
>   an RB_ALLOC tree frees the node, so that a lockless reader never sees a
>   freed head. This drops the wrapper, was_first and the rename to
>   rbnode_remove() (Alexei, 3/3).
> - Drop the cache line alignment of the lockless fields, which showed no
>   measurable benefit (Alexei, 3/3).
> - Rename the lockless readers to rb_first_lockless(),
>   rb_first_key_lockless() and rb_nr_nodes_lockless(), and document that
>   a caller that dereferences the head must keep the node valid itself
>   (Emil, 3/3).
> - Drop __always_inline from static functions (Emil, 3/3).
> - Add Reviewed-by tags from Alexei and Emil.
> - Rebase on bpf-next.
>
> v3: https://lore.kernel.org/bpf/20261111100951.230730-1-changwoo@igalia.c=
om/
> v2: https://lore.kernel.org/bpf/20261111073416.203153-1-changwoo@igalia.c=
om/
> v1: https://lore.kernel.org/bpf/20261028060046.549097-1-changwoo@igalia.c=
om/
>
> Changwoo Min (3):
>   selftests/bpf: libarena: Order equal rbtree keys FIFO
>   selftests/bpf: libarena: Add rb_next()
>   selftests/bpf: libarena: Cache the rbtree's leftmost node and count
>
>  .../bpf/libarena/include/libarena/rbtree.h    |  57 +++-
>  .../bpf/libarena/selftests/test_rbtree.bpf.c  | 303 ++++++++++++++++++
>  .../selftests/bpf/libarena/src/rbtree.bpf.c   | 120 +++++--
>  3 files changed, 457 insertions(+), 23 deletions(-)
>

Hi Changwoo, we already merged this in the userspace version of
libarena. Do you need it
in the kernel tree? If so I can import it, the plan is to keep the two
versions in sync with the
kernel version stripped of backwards-compatibility-related baggage
(meaning it will only
guarantee bpf-next compatibility). I was waiting till I finish an
allocator overhaul before
sync'ing, but can do it now if it's useful.

>
> base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
> --
> 2.56.1
>
