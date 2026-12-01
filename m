Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145626;
	b=sRt3qytAYcPJZcHK2qS4BuFMPQBf7hUHQfphltTO/aKhsstkQ/JsMyqnWOVj2m4ZMay6
	 NttEGOiFUz/Rqzcz5IAzW2iXzfWpV0jAu12/QsWGYRTgzdrDwfCAMGpnDpyyyjTucvuOE
	 x98FFz/S6enEFDQYyGzKA1xF9MSrrloJtONDJTJnxXmgG1n2RWZf0MpJzxM/MBhlRgFyf
	 1zkbiV5D2YussupJXrspVcR3HCCWzbi+DdxT+MUhvMe12cqJwzmXKHDWyq1wefw8+fGA2
	 j4pgAEbED9fSi+1cLS9zP39sPwCPpo1zBF/Sw2XNPa1vSQ1y/qcu14W3Es9EhFxq0OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5ztmzmNWSCTK98dcm1KTJ1ymZPtG40h+U8rv+VbsbiQ=;
	b=JsKQ+eQaxAOFPH0O5Uxq9Fb/CX6JDG/mS4SB4IxoyrWzBdJnHQSU7MuLxiVnWJp14GMN
	 Ntw5CMopRjkF2jCFVqO1wkH235Yqd+biWkH+jfqIJsAJH+j4CFqDVk7jBN4lxywBIFxHo
	 q79j4RklGkQQZAxkwRod4wU6kLP0eN99d9OIg8bJjDuiMkojjRtDWvNxHcSx+9Zq1hbF/
	 Ea4XoHWAJ3ixsiQMmxPG4dmfmSXIuP799jJLd09JaQ+IqlZiXx1Jx9Gc3QAWOjoyk6ppJ
	 99p1Hk/iKYN9XgusuTF++NUqsUNh2kMsHacgCS069UUNJxqL7tDUSn92OcZLWf+6P4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sOp/4dmq";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9194606A330
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 17:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9194606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOp/4dmq
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492690dd5daso9352847f8f.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 09:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796145624; x=1796750424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ztmzmNWSCTK98dcm1KTJ1ymZPtG40h+U8rv+VbsbiQ=;
        b=sOp/4dmq1H4YndczQI0VU4c+vB5Enq2t/BSfxbLHTWpGjCePquF5cUNiGOQxbJikIT
         xyX7HmhFimys6pLkM4BA+ezTmBeiIhzO/7REBPOdu/XIE7ugURVvcp1A1nSpyhQDHYcU
         PMsFf564nFpMUNkr+Sra6roxrkfF48ypDFvbLVuCFACEkjl8UsjsEq2E9Vk9awtKBsHs
         i2bXlUC3MTbBpPC8xmlzhnPabs8ALWz6xRt6wo1CHEK2eUGov/BXpPUsTzoUvsYtfOdq
         zxwHVrZS3Y76GRtRazW9Qeb1ALw8nF2A3upBEThZpPB0dEtryOvXkQABHcoxqrV8Alqp
         O4sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145624; x=1796750424;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ztmzmNWSCTK98dcm1KTJ1ymZPtG40h+U8rv+VbsbiQ=;
        b=Sf/99xqWog1K3dJ2X+xWtrJ4f8nsPW1s81PiXmWdD7zMBpI0Ef+BiqrhOt6xp0KO+m
         1Sxc0YYqTEy0EyhbGKJ0M8H3Xcu3fU82ddhri6/2k0CbMXMuzGnGZjXq5xyE0avlHGyD
         D3hRDbW5g3em+HaOH7gBqWgAL7wQdU3bpTjJFmydEMN8rsxz6tpE3oQq17e2PDsfzuRE
         QMUWfn4nBKbzTqhOUmBcGeJOouWIBzxr/XnZJW3JoUkeMRaRn4BYiDFkAZAvSeXmlSbc
         rKwzsw3kIxRxQ7NaHbgSWxuqSILe5o//nPoUervYsnaAEEi6Ljkr7+f6kO0RhqbnhtzI
         r/rg==
X-Forwarded-Encrypted: i=1; AL+hErHbOZzhqxdeDnZsme4Vzimoz5IT0qqB8zrV7t5QD9bwFeTv90SrxIxs7QLKTLxBIqgiL/S4MGmzlVPJqkMFD8w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CcYOr/WhB7uH9BI04RCDoBvexgbkLy5D0CPMmOQz4b+6EsunX
	easnTAsptIlQWwwZ3xiy1lMF3RL9SJ8HgtpU7svQJhpPcjfCyiaKFw52
X-Gm-Gg: AZFdTZeS9c7KWdg9WZrXXS6iREN0gala8b991bIwCIESXQbm4Y5jUuZqSlOsQZ8VQvt
	u1rWajrzsqybysdN8wTiZhlf3nEMKiwkfbwDr+FcEzy/u9fW8piNwis+BDYytYWj0d8F5kp/EeW
	pgwai+/QlFZhxaghTfRl3QfAhzIGIRPxbjdN1Gj16qozvQPnzExRjxV7IO1ceFRbbPwRZxltS7u
	B34MsJnA2muqJSF7LRxEuPdVkL3Aus/DfY1yqi+gdrP6zbqc+7N3sp/euqO4alJgsiJYFGe61Qn
	XPcw+SJILvtaJGGPhDUank3ixlf4eYubD6BaYlN8uNgbMoOviB9cLDtZ8hIc+t788ppJq3Aqzk8
	nPN2myDANp0G69HmmDYs3TQTH6iOcQjQkkxRWI043IhsVbM5WYT349j/IOgdzf7931LLxRmnhnE
	Xrq1a61f2wIk5114WvAnpoGCC1mnTrC79xO3qeL8Jyz0cI8iTXc2/lq0nwH2oNyVXRxhirAmEIP
	CbvUkAxMgL0zVq2w3jBheHSknjFHW84u01fDjbqzyFia90z64HKIJm4lyk0DPkt63sxthT9II60
	VgB7eaBLxz1/UkViVDa/nOE7cUzfuCpmww8SW9FCRZSkxWPj2OXAdTCI27xN0r//
X-Received: by 2002:a05:600c:3103:b0:4bb:69d8:3e92 with SMTP id 5b1f17b1804b1-4bb8881f095mr784553825e9.29.1796145624154;
        Tue, 01 Dec 2026 09:20:24 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b2c9sm74503265f8f.31.2026.12.01.09.20.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:20:22 -0800 (PST)
Date: Tue, 1 Dec 2026 17:20:20 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: juri.lelli@redhat.com, peterz@infradead.org, mingo@redhat.com,
 vincent.guittot@linaro.org, tglx@kernel.org, will@kernel.org,
 boqun@kernel.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, luca.abeni@santannapisa.it,
 tommaso.cucinotta@gmail.com, mathieu.poirier@linaro.org,
 longman@redhat.com, ridong.chen@linux.dev, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, shuah@kernel.org,
 bigeasy@linutronix.de, clrkwllms@kernel.org, parri.andrea@gmail.com,
 m.szyprowski@samsung.com, kayracizmeci@gmail.com, weihengqiuu@gmail.com,
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [PATCH v12 20/43] sched/deadline: Do not truncate a bandwidth
 to 32 bits in __dl_add/sub()
Message-ID: <20261201172020.6e28cf8c@pumpkin>
In-Reply-To: <3afce978-6ba3-4583-8a6c-181c0a8edf70@efficios.com>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
	<3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>
	<20261130141225.1e78e5f2@pumpkin>
	<777f6ac1-d7e2-43cf-b9c0-19cd5bebf8a6@efficios.com>
	<20261130181642.23d46e0a@pumpkin>
	<f05cca75-04e1-4b54-973d-fa4eb5e9dbaa@efficios.com>
	<20261201161454.61083505@pumpkin>
	<3afce978-6ba3-4583-8a6c-181c0a8edf70@efficios.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 1 Dec 2026 11:27:55 -0500
Mathieu Desnoyers <mathieu.desnoyers@efficios.com> wrote:

> On 2026-12-01 11:14, David Laight wrote:
> > You need to get the casts in the right order.
> > The quotient needs zero extending to 64bits before being negated.
> > eg -(s64)((u32)task_by / cpus)
> > or 0LL - (u32)task_bw / cpus.
> >
> > Although that is still only right for 4096 cpu.  
> 
> Right, with that order the negation is correct. The patch already
> negates in that order, after a 64-bit divide:
> 
>         -(s64)div_u64(tsk_bw, cpus)
> 
> It divides on 64 bits because of the limit of 4096 CPUs. A cpuset
> attach reserves the sum of the bandwidths of the tasks it moves. That
> sum can pass U32_MAX on a machine with more than 4096 CPUs. v13 will
> keep this code as it is.

I should stop arguing :-)
That is only a 64 by 32 divide.
My brain flags up people adding 64 by 64 divides because one of the
build bots doesn't like a type and they haven't even considered the
domain of the value.

David

> 
> > There is also the RCU_LOCKDEP check.
> > rcu is usually used lists (or similar) that are followed often but
> > relatively rarely modified.
> > I've not even tried to see what that is about.  
> 
> The check asserts that the caller is in an RCU-sched read section. That
> keeps the root domain alive while __dl_update() walks its span. It does
> not stop two CPUs from writing the same extra_bw at once.
> 
> > If this code is only executed when cpu 'move' then I'd have thought
> > there would be minimal contention from a single global lock.
> > This code would then hold the lock.  
> 
> __dl_update() runs at each change of total_bw, not only at a CPU move.
> It runs from __dl_add() and __dl_sub(), on the paths listed in my
> first reply. Two calls of __dl_update() can only meet on a CPU that
> moves to another root domain. v13 will not fix this race.
> 
> Thanks,
> 
> Mathieu
> 
> 

