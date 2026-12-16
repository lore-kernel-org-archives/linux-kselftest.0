Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431297;
	b=Fsx0oIdc4EPemWWYKWTyBPyVxJJVv/qLbLR078D1WYDY5QoUiLNq2SC8hCG1CFKtXGU6
	 y7sPOaO0GeY38Ib2LZIsFsNLwNeR/Pbbj2ZNjegdFEb9qR7Ltc470wtjip2IJtmbuudvy
	 xAbnD/95a0/qM3q+FEclRKEOtgw5TKWGbfANV8TopSRvO+kS2uaVhIuLOqo38vdrahTsJ
	 uxnQkazRVIqNQ4JMIHFWyXv0iqe+YIIQxvPi41JiEhDJuTKZxjDnJWdLAEgkkJjBTJMbv
	 kFrjWLhT7fN2jyCxl0rbSuNHvEkigksIvRsDoeQ5dfP/TdJngXllbfnfJA56b0GCTVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431297;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TVyXjcj5pndnDaT1Ewij1QwictlnawIoJYBVOSRqWQw=;
	b=X3cqBRcmmFNMfe3cI3DFpp+gUOaqoHjeg+S5tpzOxBlBvqvI3416qpHcTMvR0ZKAd+do
	 mOIMdZhbwXfM8hn7AX0/v0laA2qBC1hTiTWLOmEkLvPXzIRJ3cg/b4CSW7Vy5ZIivErPn
	 C3daM8N7YN+9PLaGSNHHbOwby708Xwd4m9X92F5rfbUwvXWNHzYR3I2NJ9WieoYpFnkB0
	 Q7nlyEMiLiX069ohlNcTxJvjrJp9M4VG5SdzcDsQvUCmALOoG7WfkJSMDY22TuuSIuxHf
	 YwxoNdBvk5zQKq0BAdm+PDABNCVVMhCzNQaP/5HWRT2xQqMNmphjqd+V1SxH9/UVjFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ysl2Aoxp;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ea0KGst8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA58A606A324
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 14:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA58A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ysl2Aoxp;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ea0KGst8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797431295;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TVyXjcj5pndnDaT1Ewij1QwictlnawIoJYBVOSRqWQw=;
	b=Ysl2AoxpN/OiFyAs2e8KUMEokxjTZVmMuuE96DdKoCbXcVYHlKyqnI6uISHyfQk9/61V/3
	lH8v8dE5gnMJyKcxPFem5TzyuV6Qm+KBxywwFY+CNiUs/EDFc6sqp4nrp81duFdDDn4jwE
	lhPd78Tn/sWKI0zo998fDz5dC7vXWo4=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-621-MTNLJ0ELPWKnYrkRkjxR5A-1; Wed, 16 Dec 2026 14:28:14 +0000
X-MC-Unique: MTNLJ0ELPWKnYrkRkjxR5A-1
X-Mimecast-MFC-AGG-ID: MTNLJ0ELPWKnYrkRkjxR5A_1797431293
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so16744445e9.0
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 06:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797431293; x=1798036093; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TVyXjcj5pndnDaT1Ewij1QwictlnawIoJYBVOSRqWQw=;
        b=ea0KGst8MabY3+GZ8vA1SHdaAFQDewKQgYBs1AeUB74tkeszRn+WNZg5QN6XPDncqE
         peo2VRpFviLWXQTt9FQ0jLZ9IsPSVaLdUeMkCe7t6Q4TLB7pafIe80ZHFILcNzehR5m0
         J4J5duai1cSzZxV9kWLoa7/05r0fMbVRvChdHK8mE7OT26XBk+sg7dAcmcmq4E35cJGX
         Kr8NXg+5kRbpGEb9LtsqLn/jxRNJlQ4T+sIRI2E2YFKOqwHlZN0H4d0n1zVGR8SSK7cv
         RChJJadNSmkpZbIbN1dV0L1TkPGKqrFVUAp08RfMhJ4tFVJbTszTXYapwDMx1Aqx6Pt3
         gX1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431293; x=1798036093;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TVyXjcj5pndnDaT1Ewij1QwictlnawIoJYBVOSRqWQw=;
        b=2efG6fmTT8kzU7k0npKIn47z0tHT1yfTzCQQ55BXxZo46uEXUnYc3C8TZMd3/EgIcC
         Kdiyevt/eg9ipeQe/8QKJryH1ssKKiEmhoOtrl8PJfjtoJg5wwyO2KC2Apl0arUaGD9B
         TI32wUQUopc9ebYQ91lL89ysXX70g6m45TozOCnUzrXPXo8gTID+aprpIDvZq0wQx/RZ
         2WkuEcyxIsdJeKVSjKXVC4sn60nc8ow1iFed6jERJhMzZ3RQLU/yLPZhRoGa7sxiPJWy
         /LdA90QjWqQHTbHWU/fRAWjm4cHSi2YOjWMW/bZCu+yDojoFT7Y5wM2s+LpDVCeGlsoi
         DngA==
X-Forwarded-Encrypted: i=1; AL+hErFBWCljSbeeI9V6d6cMxQlxyRfkm/PeOPiB2JTmWoUV4sBSPaqDzYaexydv4f8lgkGxFgWtDZPB94b+KIDVT1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEe1fnLWj8lYjahYmhIHcCRMMkxlFRn3evuJKO9uH32mMKAKiND
	Bdo7kjolkFZlEWllmPQMgQ5TgAehWFkdU5/YYuwhNKc3wMuYhlYCJryDZiryCOBlnHRPwrLR3df
	5AcoZUmhy+scneUh/L1gEGp/PytXZzu/SZI5lQp/gEc27KqovLQKbPmvHrHzaXfouXDI1ag==
X-Gm-Gg: AZFdTZfz5QRg4yLw4Dr9hLzgKDe98Pd3HI94JhtxP5RzAt3khL7+WLSQ2kqERqqqKIh
	gLn56lPHnQER50QdNX9MmP+Wf3eJ/OfaJ6GB3zKXTckoRvTLgCwYP3/ulCXSqUb4lUNJeNfhWns
	ffHHYAV1ATJNLZJy80FXtn6yJuU0hEr0l3qE4k3kgSqD91Jty776pXS9fZxAYTujyXWYshgfsqb
	w0GlEem0cGGimvgBhlc9bIy55s7NoYsREgNdEBc89aIMmHMssnFOkm/BAArTQt4hg8MUlINVigV
	mb86PsgzVF+flTG0J/VyPpZBqBFWPhcIr7TMnNblgOgl5Q9+0flGCszX527Hi7XQ8C4nrAiIPBJ
	KE6OOZghKJyKkPQkozEYrV32aCm0sLLBM8pgzFvwVw2qUmq67k/HJ5uUxLTGPNZXCtjQBNfSMzg
	D2AtCZghNWQG5B7w==
X-Received: by 2002:a05:600c:4e54:b0:4bb:e25c:e9f6 with SMTP id 5b1f17b1804b1-4bd936c1cc2mr50733725e9.30.1797431293084;
        Wed, 16 Dec 2026 06:28:13 -0800 (PST)
X-Received: by 2002:a05:600c:4e54:b0:4bb:e25c:e9f6 with SMTP id 5b1f17b1804b1-4bd936c1cc2mr50732805e9.30.1797431292549;
        Wed, 16 Dec 2026 06:28:12 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327ac1sm6396795f8f.36.2026.12.16.06.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:28:12 -0800 (PST)
Date: Wed, 16 Dec 2026 15:28:09 +0100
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
Subject: Re: [PATCH v16 09/58] sched/deadline: Keep the deadline of a
 departed constrained task
Message-ID: <ayKf-d1IUUd_-VR_@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <9bc3e33d5f205d12642c5f5ee30e646e8a80ef6b.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayKXK7pWudfW_tlR@jlelli-thinkpadt14gen4.remote.csb>
 <075ed31b-9b33-4f15-9bdc-5eace91034c8@efficios.com>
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
In-Reply-To: <075ed31b-9b33-4f15-9bdc-5eace91034c8@efficios.com>

On 16/12/26 09:10, Mathieu Desnoyers wrote:
> Hi Juri,
> 
> > On your cover letter question (a boost that starts while the departed
> > task sleeps): yes, I think its wakeup should start a new period from
> > the donor's parameters.
> [...]
> > So I'd drop the kept deadline when a boost starts on a task with no
> > parameters of its own, sleeping or runnable. Then both cases behave
> > the same, as for a task that never had a deadline. Fine as a
> > follow-up, I don't think it needs to hold this patch.
> 
> Thanks for the answer. The next version keeps the boost behaviour as
> is. The comment above dl_release_params() lists the sleeping case.
> 
> > Nit: I got a bit lost in the list of limits in the changelog.
> [...]
> > Maybe keep one line in the changelog, and put
> > the ones about the kept deadline in the comment above
> > dl_release_params(), where whoever touches this next will look?
> 
> Done in the next version, with your comment as you wrote it. The
> changelog keeps one line that points to it. It also lists two limits.
> One is new: a task that leaves asleep, comes back and leaves again
> before it runs holds its bandwidth until its kept next period. The
> other is the stalled inactive timer handler, which you asked to
> list.
> 
> > Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
> 
> Thanks! The code of this patch changed since v16. A task with an
> implicit deadline now keeps its deadline too. Otherwise a constrained
> task could come back as an implicit task while asleep, then leave
> again. That second release would clear the deadline, and a return as a
> constrained task would start a new period at once. The Sashiko AI review
> of v16 found this. The title drops "constrained", and
> dl_release_params() now keeps the deadline in every case:
> 
>     __dl_clear_params(dl_se);
>     dl_se->deadline = deadline;
> 
> Could you tell me if your tag still holds?

Since the code changed, I'd rather look at it again in v17 than answer
now :).

Thanks,
Juri
