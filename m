Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430857;
	b=iEtvHRViDiU6FwzClZ1p2qLDcgKiOqEctRE7nGyGwRDnknXWrPHaFulR5dQcE2D4Z5Aq
	 JAXwrf933l/XZ6pg+F68LNGfBpKp+8LKdd58rbVCA208jmGHbqLBi3rlM1RxLfJjPzYd/
	 GXuEF81qhWVQLt72t7e3WHnVl0N8QfaNZfjDc8T16VI9CY8bTn1TXUdSdmHfA6M7wLoN2
	 gQIqj7Pws+s8Tsn+gmD3zLU120g67wHN3zPnOEvYeJfOK8c8zEDmDNqax9zdVaDfXhKtQ
	 Zb9clvT5KIFcFwUP2EAmqKImOA5/owFlXBve9czin/ZSVM0/u6iNlHa5qQoFSsqwGyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430857;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LS1c25TaJr47jE7D2eYEWfT+lmznH2EicZ6gHnSuB8A=;
	b=JuTqFIvO+2tdhXlsXDW/tsq1PQa9Lc5gO8GEln4HkYsQo6ZgzDZeK9+3yxN1ON1wrIlv
	 uXN6gBgy9bm+rZE3FPaVu+EkXHH1b7KrzR9Tu580IeBwGcwIR0MVcugWl2raquDhsniJi
	 xkc7wCTq/xxySGCwKdXYKoi82u3kY8GZm4U/5q9iO4xWWu9qB2s0AndLUn6bYBpwKT8AP
	 as7CKkOuPTK66gr15SSXLjgroJLGcTIDHb8/Z4xUTpLFzctAbqJXBalmfjQv5vtHJSx4p
	 MG5sSGZDSWzQ20Cmj0TBrCq69rfHhgRnuzdAkGQYvJ326ISe/Ky2aEY3BgrCV7rblDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PXy5n93P;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NfY5jDoX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B522C606A321
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 14:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B522C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PXy5n93P;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NfY5jDoX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797430855;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LS1c25TaJr47jE7D2eYEWfT+lmznH2EicZ6gHnSuB8A=;
	b=PXy5n93PttgjK/J0yJmIUYLAZH72A4x53DLamC+5wbWZimSVK+IYSsz2iHNih9r7cENxeg
	efC8U4agWEqJ3ui+Ataa50imBgCCLnwTi06IFm7vUBDWvVrQJYTIhaPrEb4V86b2jZNw1I
	phO6CC0obd5km+mmGoNngAFVW103gDY=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-425-DfODm-JaP1Kyf0SlIri0YQ-1; Wed, 16 Dec 2026 14:20:54 +0000
X-MC-Unique: DfODm-JaP1Kyf0SlIri0YQ-1
X-Mimecast-MFC-AGG-ID: DfODm-JaP1Kyf0SlIri0YQ_1797430852
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4cb2e59c263so1438089f8f.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 06:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797430852; x=1798035652; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LS1c25TaJr47jE7D2eYEWfT+lmznH2EicZ6gHnSuB8A=;
        b=NfY5jDoXVuJ+DAFrg9DuyqmpeR4yrsOrjY6PXgbn7bw7+McUHXNZEVubUqdUSkLrg1
         WZcnDy9D5gfZeR1+2A+x3T505TDABwPPcd6EaQccGxxCMNv6SKQE0eZ8DLWyU7H98BoR
         0O7ro+Eg01Njg4cA9k5BzLpMrB5/S31EQN96FbAPgdfInJHqK4jMceF7zo3Cdba+C5++
         raUOKXdtyxaOy+Q0TsfNyVC+yr/YZ5R/3pB+slKGg2AzCBxoETe55BucHQGNz0RPviR5
         It5/7UaajTyvT15+n0PWmHQbooXGGbFrArPjnnjPpdaSp2/G6gIsQmnjQ5cWVnaKUFGI
         F4DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430852; x=1798035652;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LS1c25TaJr47jE7D2eYEWfT+lmznH2EicZ6gHnSuB8A=;
        b=Pi9meCrYK/e5bRqxX5LIA6mpjXWKjpMOGSohpAhcyHjl24bzx45XygHZD5GYESaqO+
         Gzi6K0SNR5PwcvOZB9N/4Blq4QaD8Q2eUeSe4s2/TOrY5mUyxFqsrdH4QOqIjSyCKLQw
         BpckkwqmYEWG6o1zu2EqC6o+81sOD/G2E5ne/lKg+qEDRGdPfYVeN2le3ajuF/QB+TPC
         jXrStwsJiKEBOwi9XIxjohuE9aIHBy38e9oT+dnioIgOZ7AcHsl3w2GTeK3LvA5tN5Ea
         B7olnW2SKSUM7d63nzjo8bUG2bMwDvKJ493PZN+9D+uiqcdst3zQ1SX1/Q50SmR2Trpo
         rGRw==
X-Forwarded-Encrypted: i=1; AL+hErFzS1Mzis/ntuqaZtQ5ryR9uUN8BrbSWoRtKyOTzfJ+yBD7uC3dS5juIdz4I+kjje3K87Zxm8fSBDXIrKL6YFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDhGHl4KCg3AToisIi0hKaOv6cXk49ghaRCEVsoaR83FFExCyo
	HhyLOlPfqnBGE7R+e1/HdOTHZHybP1wzRPymYpXTiijJBp7mmbCpmdfJD3dWICEY8syzWjWNa++
	HwFrfIQQymDB7q01fSXAUXvzVMhxHjqjMTx9zZRNfjaOs2iUbzsGzFnut2J522D8NSy3dzg==
X-Gm-Gg: AZFdTZemHNaz/qqCtmLOlpDfqfNvDcEmvttxUhGMYh8AMf34GSpPBZ1z2PcIuAr2LAV
	a57c8q//0blJsecACFk2repBZKqA1qpNoALMDU07pGgo7WyfJ4s/NdU29C6Y6HMFC/6xBG9RKDw
	XUxAI8db3N6wDRIuk31xN0+1tEiEfaLefO+oZaDkDKRPO/tAL7Rp4uOKLwNr6qs7F+IMvDIX8ER
	Gx4ZAdzWIdMBKa4+mLp+vQa86StJUlv42YCMyqrQ98yO0Tu/LrlXJBOB113NSiPwN/TBbpUP1IR
	wSorMWD4wugY2Cd3l3r/sfHTvsLDJYDIpoOwecuRV0QbhnRPqFW0YgmadbrRKOb55k6qm9BHhYC
	nB+0mjGZqibkutxi4R/saJfzVW3Ddrzarpt4JdamPh2D8qRYGmrvQnrlorH7Bx+rjRU6vjy0tJw
	B3RVG3tzPmvn/+1g==
X-Received: by 2002:a05:6000:420d:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4ea7f47fdb1mr5891892f8f.31.1797430851798;
        Wed, 16 Dec 2026 06:20:51 -0800 (PST)
X-Received: by 2002:a05:6000:420d:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4ea7f47fdb1mr5891808f8f.31.1797430851339;
        Wed, 16 Dec 2026 06:20:51 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm6061737f8f.51.2026.12.16.06.20.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:20:50 -0800 (PST)
Date: Wed, 16 Dec 2026 15:20:48 +0100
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
Subject: Re: [PATCH v16 10/58] sched/deadline: Clear the default root domain
 in a rebuild of the accounting
Message-ID: <ayKeQA_Bw9MrP41C@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <f3e7cbea0a2d3974cbe8b9c9c9809dd8d26348a0.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <f3e7cbea0a2d3974cbe8b9c9c9809dd8d26348a0.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:
> rq_attach_root() adds the bandwidth of the CPU's fair and ext servers to
> the root domain that the CPU joins. It does not take it out of the one
> it leaves. This works because each rebuild of the sched domains ends
> with a rebuild of the accounting. It clears and counts again every root
> domain which holds a CPU. The other old root domains are freed.
> 
> def_root_domain is never freed. A rebuild passes each CPU of a root
> domain it destroys through def_root_domain. Before
> commit 2ff899e35164 ("sched/deadline: Rebuild root domain accounting
> after every update"), the rebuild of the accounting always cleared
> def_root_domain. Now it is cleared only when an offline or isolated CPU
> stays in it. Otherwise its total_bw grows at each rebuild.
> 
> A server admission on a CPU in def_root_domain, during a later rebuild,
> can then fail. In testing on tip sched/core, a loop made and unmade a
> partition root. Meanwhile, about 46% of the writes to a fair server's
> runtime in debugfs failed with EBUSY. Loading scx_simple failed too.
> Unloading it warned "failed to re-attach fair_server on CPU N". The fair
> tasks of that CPU then have no server, so a busy real-time task would
> starve them.
> 
> Fix this by clearing def_root_domain in the rebuild when no CPU is left
> in it. With this patch, no admission failed in the same loops.
> 
> rq_attach_root() could instead take the bandwidth out of the old root
> domain. But whether that root domain counts the server depends on which
> CPUs were active at its last clear and at the attach. A wrong
> subtraction would wrap total_bw below 0. The root domain would then
> refuse small admissions and accept large ones.
> 
> Without CONFIG_CPUSETS, nothing clears def_root_domain, also before
> 2ff899e35164. This patch changes nothing there. "sched/deadline:
> Rebuild the root domains' accounting from the task list", later in this
> series, fixes that case.
> 
> Fixes: 2ff899e35164 ("sched/deadline: Rebuild root domain accounting after every update")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org
> ---

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
