Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431733;
	b=ciHAa/YWRtchaTUHkGIksQRE55w/nSZmgLCk+fEG55EHTX8wYMUbPvF6Qmeigpk0Vhau
	 mUxWip05OeUR6Gdt47nWrKpx3eeFasW6yGTa0noTn+3NLtQ1nnsffdOaKP1ROc6jGLi+S
	 dx/ht2ywUHK1ZKqNWPjks5/8kzpKH/LkdLxokqR0uHsXG7F5ktBbDqkMr8s28uNPdrJ3P
	 kjmRkLyu7mYYKY2Ylsrpb7vrE3mQh0jH+8fUbWaSZ8wDNGIw9yl2dVioBsJDLcWGpJaR/
	 wcLNjyOepHzfbyf9B2j1FVR6dXp6Glp7mEsE4QtdSHR7FrT0Ly6f6pQLsRUyVBJLDyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431733;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=C/L2eoKpXMF4/HpsrsSpPl6Fvla4IpV9pUEb30Meo9w=;
	b=tIRFv7FDTWwLr4HIEOu5ClUEjNktJh58T0Dv4MugJRBWfhmCUuvUDXAviv4QCVvNXrMr
	 6jt2q+qcY/Pv4N/HswbLK/sBzTtCXwHNYgvWCRZazK3MFYrX7DtLvEbEnYsZAeclx4lJ5
	 vu+yIxw9LN0jvcuGPKi62LqHOoMboqDTaB/JOEUoHD4IYnNuTTBCEfjdnTMYHdZeWmE8Q
	 F8S5ikku3eLZO+XqAZfE3f3MLjAf+0tloJ7blpVfRHGYoG8hX9zzFlQ6Bb+nHGra4Gaz7
	 dcusWvkI0moHpQnuTLTH0V/e3l1eplHcVg1ZRQLtN0MxXL+XRIi7rCCjU8A8WUIEA1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SLpN9eFf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AIQr6Cbu;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B57606A32D
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 14:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B57606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SLpN9eFf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AIQr6Cbu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797431731;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C/L2eoKpXMF4/HpsrsSpPl6Fvla4IpV9pUEb30Meo9w=;
	b=SLpN9eFfB3ViiSE0LFigH/BvA3CtNXps5PZka1NgCdVSeflKYpNBSY4g9IGkqD6RCqqQnj
	KQ725sV1jLE5S2dpf6qkOgVfYIu44UTg2RmlZjMWRpQX8fjgOHqJo9ssd4tFPaoU9P6rpO
	LrGvLmJCXCOjZOiWG5y3kKzQvmfQzH0=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-5-BvHGAQrFPK6D9Th7hu_MSQ-1; Wed, 16 Dec 2026 14:35:29 +0000
X-MC-Unique: BvHGAQrFPK6D9Th7hu_MSQ-1
X-Mimecast-MFC-AGG-ID: BvHGAQrFPK6D9Th7hu_MSQ_1797431728
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc2ca01c9dso15191765e9.2
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 06:35:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797431728; x=1798036528; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C/L2eoKpXMF4/HpsrsSpPl6Fvla4IpV9pUEb30Meo9w=;
        b=AIQr6Cbuc0vIw10m3shaVHa/2A/wk3Nv0sDIgVAKC9nyMuKmSywMfDQ1gLM5cO716N
         DYIOD2nRQbuJEcWytb3k5u0uOxIW0vbV1MHzPSAnvRGLlk5TK1isMl8wu7FOzlQjJoUv
         jGBctikQNFeZ78DZdEee1xJr/YL3r96W4QYToww86Dh5Z2WYUvM2oun3PaLzcd9TnCBN
         vZPxMcbR6BtbP3PQnhBOW3Sw/gdkjXsZwUM2IK0/QLmt6b0wwbVsT/D8uflI+XzcN9F3
         BWkzt0ruYNQlu0OjfEzcyoUoMpFW+MpuzTFdXwT1iKJRLTpHpq70K0F5T2Jcmo4GP0W/
         grUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431728; x=1798036528;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C/L2eoKpXMF4/HpsrsSpPl6Fvla4IpV9pUEb30Meo9w=;
        b=xTSpXS3TqQjQz0OZo2rJllPuG7UWsJmOIHaVk6P/jvrKkhKLK6mDgmcqTbaPD4AZxb
         HRJbmuMUgOBIfEpz3B+KAd4i/Ph5PpwE50wiJ2h/qc4x18Ky7pVOWqX3B8AuoUC6rfzY
         Tp/OPaUd3J7BRTNroO7mfFb7sOrwZRA5fM88fK4uO7ujWDyslQSCh6iPLEh/Xqdn5fZO
         mQdS0wawGEJ05v1PbvN/bqO3Mc1OhUWWCxhsgvQklWIHFhXOElHhHdNZxt4K9cSGWQaC
         1maJ3SfVaXpzljH2Lq2DkN+LFRWTaPQtLAJWuEE2cfuKotIQuR2EEJQwVd6ZiVyKPs0j
         U2Xg==
X-Forwarded-Encrypted: i=1; AL+hErFzZOs6XvMSFuPHzphxCYzi5obgEg5N8+c1C/XXAfjRuSJ5bByjEZJ9peXtqhAWqor4nzEG6tmPekd84uOlDsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFinvs8YZtGg/dMclAz1/KwgNX+BuGgVHqUVpsFf+A2KVCi1wlF
	XKsvFjq+zoJR+QZwupg1k512rNSIGjAMoegGxtDxZlSoC2PJOObWH9aGWg1A5LPOIY2+JV1DKRs
	GZY4UAFydnVSXPIER8yjFOwMCGFZAD3MoN2KKPXRIJfKPnA0glYEz/UnzsHSBMtW27YlgVQ==
X-Gm-Gg: AZFdTZfvyDGCIf1dll7M6IhQkGJNj/Uit3dvD0aTEO3CwgK0eDZFIp/Qt497wfjqrnA
	A3dkb4Sy+7yRbo7Po5TJ6H1DG1+MbdhSWRkhIHK5PZbgSZL4GPtgGIFhmVt7xnV8dy1IbQlQran
	8knHR2s7pT8mvMZkcianFUiFICH6BQEF04507GkwVx3sVrARk9E8MH4FsEa0I9SooZuC174dgmV
	V6DO8QGuHJS/Zxdd8iuvvTj6hTwOzaNPMqyTfbaFKAhBm+WlVVKRRv/agUZpLCBEYS+WftvBAKp
	Vr+KkxY2QlkVK6BGQkNxQSeMSrr/XyNPbpRjp3TuqNQgEDWWwZAD5gnNVovvVA1GTAIVGGFFGSY
	WkCd0IGvPdJIXByN6GqxJIA2Y5+85irMoNWzOV6tpmJpIu/5jn2SgagC0S+UMfAKXLCKh9aoMas
	wackAs+gK008bDQQ==
X-Received: by 2002:a05:600d:8402:b0:4bd:93ee:fd9e with SMTP id 5b1f17b1804b1-4bd93ef2745mr34986975e9.21.1797431728312;
        Wed, 16 Dec 2026 06:35:28 -0800 (PST)
X-Received: by 2002:a05:600d:8402:b0:4bd:93ee:fd9e with SMTP id 5b1f17b1804b1-4bd93ef2745mr34986185e9.21.1797431727889;
        Wed, 16 Dec 2026 06:35:27 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f261fsm5916370f8f.46.2026.12.16.06.35.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:35:27 -0800 (PST)
Date: Wed, 16 Dec 2026 15:35:24 +0100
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
Subject: Re: [PATCH v16 11/58] sched: Keep the exec_start of a running task
 in normalize_rt_tasks()
Message-ID: <ayKhrLn03NahRkNu@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <227e733773bb23bf782cd692cd79eebb1c47b4c3.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <227e733773bb23bf782cd692cd79eebb1c47b4c3.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

..

> @@ -9381,7 +9381,6 @@ void normalize_rt_tasks(void)
>  		if (p->flags & PF_KTHREAD)
>  			continue;
>  
> -		p->se.exec_start = 0;
>  		schedstat_set(p->stats.wait_start,  0);
>  		schedstat_set(p->stats.sleep_start, 0);
>  		schedstat_set(p->stats.block_start, 0);

Makes sense. A task that isn't running gets exec_start set when it is
next picked, so the reset only ever hit the running ones. It was also
written without the rq lock, so dropping it removes a racy write too.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

That said, it feels a bit out of place in this series: it fixes sysrq-n
for every running task, and the deadline effect is one of several. It is
already 1/7 of your sysrq-n series, where it fits better. Could you drop
it from v17? Feel free to carry my tag over there.

Thanks,
Juri
