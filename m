Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282875;
	b=d0sOVz49m6e0vfs4i5JDeDm/xjGBbZcggL1WT3N1Uxw9z2HIbk/T0NGYiY17lwcs88fP
	 bJDY5ilFO6tuHgM0Z4/xZwXc+R6OS0KJtw9r5RgKGQQpqzuj15St9jHww4ZL7gNhRBNPO
	 QquTp7jOl+nU8bDyyg79s8Kv4kgKRSwjKMQv8DYh6InpS9OJFD7LBeobgZc4RE9nGeOdu
	 JnsG3PBCTOUtTPBgpOyr7wGLjHu3MJKeOFehbrs6WpTjwUkFnjWUVg3GbAKipqp26Ep/v
	 vzQYuC9eOJjFLgWCfN389X3TnVicEaS2wLf2GjWvROjfMI+0piqaUxvEVtPWpIg0t9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282875;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mcWdaXfVk/T54NwwQcOCsYFsmbjndwA+gLReKFBYpIA=;
	b=hf5zhxFyeRWFtpX4Y3pPkEVQLpIfXDIlPso8sqTvfyWY3H728e8eI2jA4ZXIpKt0Koqq
	 4TIJvveugCHREgjQYewLmqtKTRU2FVg8G4Iyrjbe/semB0PP26vPqxAUNice9am5UCdf6
	 brX71XlI5bFIWeSr5fViKGszuE/d/WbRUcLF+GYCgKAW9gpWNpzngHEDTcV/zRoWALrMu
	 8DEUYhwmaDDw8+lbthKKrg+TEWwUe46+unwlRwiQWxnykAL0DA/EfuDWtjW8sdAVK9qpy
	 aYuFFXTaRcYtiG2sknw+Kkr/bYA1U3opmNdhBt9luwaOWWc2X07WA9YxqrqkFOwLgEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WeHaRnpm;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JVkjQNmz;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C54606A32C
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 07:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C54606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WeHaRnpm;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JVkjQNmz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796282874;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mcWdaXfVk/T54NwwQcOCsYFsmbjndwA+gLReKFBYpIA=;
	b=WeHaRnpmmEToS+UpJZHriHBFEtfNrm22crUN+Oq/MCWgC+nLDy2/dr7Iazxj03+fYRYS9p
	YUiBqk7eo9acSUgJlZMFpBi9H0qJ2UPkyqlb/qrS432p59BDCinefHPKYefF+8hDcXUGje
	znHM1aRB85xrSj1vpCm2qgnF9/sgBoM=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-502-Gm-OQcwVOLaOatT6pHFv4A-1; Thu, 3 Dec 2026 07:27:52 +0000
X-MC-Unique: Gm-OQcwVOLaOatT6pHFv4A-1
X-Mimecast-MFC-AGG-ID: Gm-OQcwVOLaOatT6pHFv4A_1796282871
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so97452315e9.1
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 23:27:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796282871; x=1796887671; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mcWdaXfVk/T54NwwQcOCsYFsmbjndwA+gLReKFBYpIA=;
        b=JVkjQNmznjTojIcqx/igGlc0WynZ417cEgF5S6OYqh8V1H/Ey1ha8wurvAZ/kElNG3
         sS3mnsRs0Yqy9HFS8YpidvIc4ccin+BAl05DUiLXwQtdHz19G97ybP/iV4Wvz93TsJ4t
         oEsn9h6SyIy4CaWxeOD7m4SpbMhW814aOMkZ8OySuc+e7R2zvNHz5mgiob3hbVTyu3U1
         EiCfKQjY2LCqVBpT3imV0enBgW6NGx37D9+rZRyf6/E8GU5+++4V647IutVbGJ5FEbhv
         WwUkKgctTsU7v/2Wm/0zpWdWWgB+7lJirngFuBtXC0FCRDQg2BdGQje+jwhjjcpx6QMd
         UNJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282871; x=1796887671;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mcWdaXfVk/T54NwwQcOCsYFsmbjndwA+gLReKFBYpIA=;
        b=QOm5q5cho2naKVaIiPm0+Xs0jBQYff+Zsn51fQvxkwNBGy9Ojw6mSKWqX3t+rSg70i
         vMwXzMHflB6ukl3xR0Txs+VOiJN22Yyb87RVGI/nTtsfVuDDQZyQ9trQTAl8FBaDpr5Z
         DfBM5BCUFAJ8W0J2+zvcBKyN9rXeYSLhPx+/ql1DwYluStmu1xtzsyfNmwgLs+UoS/qg
         oSO/zJds1Wfm4hecF+3uOI9i+8brfRnSBNdaeBelwXDvWS9lTu6509SfoUPpC3ASf2HX
         FYNoy6lRzAt1G63Kh1q3BB3vsea0cQgR7bJ8K8I2+gnw3M203fYQOZQ19/UNWuSbO+LO
         VzkA==
X-Forwarded-Encrypted: i=1; AL+hErF3a/14brydumLxAwA63NLmZ/Aw9oNZyx5NXSpYWEFAof7g6o0xiGfmo2JG5mDwflG2Mfl+HHs2gbaiPh2RQaw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+NndUwj6Ab08JTDGnvLKmhpFe58v7lcR1Z62BJP2eE90Xw2Mn
	Bp7NRGZ418MJI2nXGqFRbRDvYkwVbWpFxprlT7m+4ISRAKPS/I1+hucSAtThd3T/+Y58uwdQlQd
	Zu9lIJTufuaBcA4wIA61PzugZZW0C5BCJKx6rWlltSv1xau0FURFtKoCoS8sa/wPWAdAx1A==
X-Gm-Gg: AZFdTZfEuNkhGtBKNfHzp2w8TgegOyUZtdp9OXKNMW5hibRef4+tECNFiNIhowXXACG
	tTjCEJFQtxA89FYgMi6XgG1pc8vvg0gJrSMFWx/Btkx5UpY0QDQLWtIUab9GK7P/L276DwlmT9z
	qchkF4YUX5qPlfaDB2OmYnzfGZOM+V2jtw+9kgKyk9wJpQFdimeBB1ZA9r0e/hTq7/KNGYmqW8f
	BAARUyIZUsIFcbTNPJoWbmrxm295uDli57qKIOuzTgLw8CHSG5Hs2gd9C3Xwt+xILbGrnYYzLip
	3SsSbSbGuxeqI3YDwhra8SGsu4i7Y6Ibo57AhD0PI6zlqtHkB32fj/WxF8aD4XvFsWPZZMNhAtX
	nYfnxKmeM/kfXB68vjdb4sW/UKTeVQxEWuv0dhvMDKs6NBXy/czHiGWznMujse8PiUHZRZS5yAb
	LUIt8=
X-Received: by 2002:a05:600c:8906:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bba60ea355mr428688395e9.12.1796282871127;
        Wed, 02 Dec 2026 23:27:51 -0800 (PST)
X-Received: by 2002:a05:600c:8906:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bba60ea355mr428688025e9.12.1796282870739;
        Wed, 02 Dec 2026 23:27:50 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm679589125e9.3.2026.12.02.23.27.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:27:50 -0800 (PST)
Date: Thu, 3 Dec 2026 08:27:47 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, will@kernel.org, boqun@kernel.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v13 05/36] sched/deadline: Keep a departing constrained
 task until its next period
Message-ID: <axEZ88Ol8IJdCGBv@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com>
 <835511935d961be832cbaf24e902762d1926e611.1796146461.git.mathieu.desnoyers@efficios.com>
 <axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.remote.csb>
 <9430f4cd-bdb6-4003-98a2-740296aed499@efficios.com>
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
In-Reply-To: <9430f4cd-bdb6-4003-98a2-740296aed499@efficios.com>

On 02/12/26 13:02, Mathieu Desnoyers wrote:

...

> One question. The inactive timer can be armed in one period. Its
> handler can then wait for the rq lock while the task runs a new period.
> If the task leaves the class then, task_non_contending() releases the
> bandwidth at once, as on v7.4-rc2. This is before the 0-lag time of the
> new period. The root domain can then admit another task into that
> bandwidth too early. The task itself keeps its deadline, so it gains no
> runtime. v13 closed this window with the timer restart. Is this window
> fine with you, or should the planned next version close it?

I'd leave it open. It is on v7.4-rc2 already, the rework doesn't make it
wider, and it is hard to hit: nothing holds the rq lock across the
wakeup, the run and the class change, and once the handler spins on
pi_lock/rq lock the queued spinlock lets it in after a few short
sections. The handler's CPU has to stall between __run_hrtimer() marking
the timer running and task_rq_lock(), for about a period of the task (a
preempted vCPU?).

Maybe we can list it as a known limit or corner case.

Thanks for picking up the two fixes and the bail as separate patches,
and for the new test case. I'll look at the reworked version when it's
out (but, again, it might take a while as, after today, I will only be
back for a week on the 14th before disappearing again until new year :).

Thanks,
Juri
