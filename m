Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516992;
	b=iX1iD0TiV6Mi0FUBuoIkGBsM84Qwm0FtnTHkMbl8SWFx0iJkHipjZ0SjcWELEjdyZXXz
	 pzF01sgieYzkA6CP12eRyeErgQ8AwQDl7PRdaza5K6ScsEvdpSlVGf3DKtG1CanwI+QiG
	 McnCPDqQtu4PUDnd30s4VEwFta9Bjg/pCbBb/qznX64U4O0KuSvupOo1Q9cHJF+X4iqQ6
	 xyFhr/5fk6n1HhiFewloYATPVC23TNO/XA+duaPvHtt5BgJsIv75ZBAlDc1RZ+mqcnraV
	 HjmJWoWh/1VMJEVc2LzECjCSttPcXLdZQxy81E76ItbeKUP0QU57g6d91qE8nYasn9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516992;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oAeuv8FLQRQc9oOmcQmsO6nXTH7xPLVZGkBRoJDsyZ8=;
	b=VTfaDUlz1HQgLjxuObYqbV32zeAKQZs8vCbukDNOIvqqVxtrfuMwIAZKy/4eNMKYbRwP
	 hxkSjtNoundAYUNaCGB85HKd/tcUVYACy7AdCiQAi1qrpVk+K2nJES8xh5K62OiVdK0rO
	 j0lEzBU6t58UKN6WOFoTBgo6gSzZYxpCOGeu86aFmY6sAzWY/v5BD/cWJ4iQrwy8ml46a
	 wv1E272LVDtVGR0LU3i38VuB87LwxThmaX/QiQEppu2vTbNVqG9ZaV+Crly6OjAxcYriI
	 /q/lAC3t1dMq7RreGqQ0GZttTiZg+LFJ5uq6MZC5eIy7bEmaIxtBL9dNEb+fGH4Nj3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ACjQuQai;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JvAJTY9A;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE952606A323
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 14:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE952606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ACjQuQai;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JvAJTY9A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797516990;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oAeuv8FLQRQc9oOmcQmsO6nXTH7xPLVZGkBRoJDsyZ8=;
	b=ACjQuQaiKyjh5Lc3eVsbgYTfcq2V6pYtUsBo4xiHEmccapbsI7te2N/iz/Lj4oGwJ45ii7
	W/Q/YYA0NcW1ZT1IIGdJakE50Qs0Y0+HPcNPdY8einkiupOQ4/2B0/msIlP2iLpUoISZ62
	ZQR6AmJrLfQi2uq8devABCi7eVK3jaM=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-130-H4cYIoyxN2qgGCs9p_ZjcA-1; Thu, 17 Dec 2026 14:16:29 +0000
X-MC-Unique: H4cYIoyxN2qgGCs9p_ZjcA-1
X-Mimecast-MFC-AGG-ID: H4cYIoyxN2qgGCs9p_ZjcA_1797516988
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4e4c519bb9cso655160f8f.3
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 06:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797516988; x=1798121788; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAeuv8FLQRQc9oOmcQmsO6nXTH7xPLVZGkBRoJDsyZ8=;
        b=JvAJTY9AnKRUkuXmLEDVryE1C31NogRIx3jNVq+PSwZrbLjqxpJylbBl98k/SXPjUb
         JnhFueyljxRHlzGdegudwG2rxSy5M4u5abqZN5m+RLQXoZHpvCUEAQJxogCIbPMRIAv5
         CH9bO6whs62TsBvLCBJTF9HfmzWES+FrGDMmSSw0IggBlFU784hc7IDVvnWdTLMz6iVr
         oVAZsx7mlkHjJBsyAPVSOAtvFZUI3xytMTjVmcqPTVJ8ci0K3E80Wr3znFlTgZxPkPAQ
         C89QTZreyeviKpfpsS+8+Cn+ZRnQx3YiQeM3PfxIjEFTxO9ewVAIRMPXFTTbaDd2GE2u
         HGOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516988; x=1798121788;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAeuv8FLQRQc9oOmcQmsO6nXTH7xPLVZGkBRoJDsyZ8=;
        b=YkQ6N18S6f+qaN4uNKjK9H+wQ24wr+MfAieFhZeapg1aux07XhlMk81sNLr4Kz+ZEJ
         ISDliJ/TIYJKSj7FgJdPTTwtgjfroolO4iDsS0m1t2OUfmLkAdJZM26bhoxYsdsuf5it
         ITmJ+OTFyjtSpWB3qJd0Braov/wiKbQ9tQBUk5A/Vm6L2YJNfjnKWmjyllSX83EpRD1T
         xuZnbUjMx2POWMCOLjfpW+dSa/yU1I9bhWxbZ990PLm0bLEex0iyS4EqM+d7L1hNHsGN
         63WeHLR5s/rOUQGgPJ4Hvi7cQMBqeeK3TnITs1nNj6O6G5urB35+969d4BUasHZ3/sxj
         m29w==
X-Forwarded-Encrypted: i=1; AL+hErG3tvvarDPDhiB86rJh/lACovXaq7MuN5tl8ae493c9mRiubxNaRfJS83N3OfPYT4kWg6/GDVPoCSmp8pam9Q4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTJbHrB4xnnKZrqj9ZEb7W97t2KYy8PGPVEhKjzwuQohhczGfg
	YJ449yHJPpGPulO++XSS8jsYu5MCYCpdywAdkMRY6/WAO5RmIcg/jXda/OO0dtN8N2ch0BzFU0c
	5M4Q6yAyFPLsDgxZsOPH/RWA9L5E2vW/yrw4Qrf94JeQZFz2CVhnB+i6z9UWj/5g/QgHKzw==
X-Gm-Gg: AZFdTZdZuU7WnNIinKOgmGQBjugrl7sIiX0GwWd2/gwlQtaSu2w8wdKLEJf3UUr7TL3
	LYs3RQHumycpPM4xVAxzykXhQJDFApKt3mMhWiuX1f4rI1LPCjbWwBDTz8EB4/b/ULJZQRLMVGU
	RQN3vFTI41Co7giUxS/g1k043EseMg57XoaM62HG8uieBrP9uBn+frfi2QOwkxSlOZi9LQuxLgR
	DHsDGS9iL3ZvincqXkPDn6DAcaWNxKONECP2NACwP1/D6NicKUHUK9AYMzH2lXjV7CwGFisrmW9
	S0fW4a1rxK/JZYCAgJEfKkpgYVNwFQ+QTGPgiWTeMtCJt+x8EmOuqScpUagtMhob2nt5dQOwb0T
	9qW8UjDvcfvSzpugHiMFAdjW6wKQHjko7fvwKX6SbAeKg/PDLTS2exYDH2eXvlLKeBcdP270lp7
	sEIjPii0fJaqV+ng==
X-Received: by 2002:a5d:5f49:0:b0:4eb:3754:5c74 with SMTP id ffacd0b85a97d-4ec1b30f146mr4289720f8f.5.1797516988158;
        Thu, 17 Dec 2026 06:16:28 -0800 (PST)
X-Received: by 2002:a5d:5f49:0:b0:4eb:3754:5c74 with SMTP id ffacd0b85a97d-4ec1b30f146mr4289666f8f.5.1797516987749;
        Thu, 17 Dec 2026 06:16:27 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e600sm12383529f8f.13.2026.12.17.06.16.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:16:27 -0800 (PST)
Date: Thu, 17 Dec 2026 15:16:24 +0100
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
Subject: Re: [PATCH v16 01/58] rtmutex: Pass a deadline donor change down the
 chain
Message-ID: <ayPuuC0FPD3LVMMV@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <fa8684fcfdd77cf35bdf3feb86ac5687a76535e3.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayFAVM6krV5w6oDw@jlelli-thinkpadt14gen4.remote.csb>
 <fd14cc3f-67ec-4714-a9b1-034b28a6daf9@efficios.com>
 <ayO-mwcdEeex7ks0@jlelli-thinkpadt14gen4.remote.csb>
 <3017d71d-c317-45e7-b9d0-839a7f56aeb4@efficios.com>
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
In-Reply-To: <3017d71d-c317-45e7-b9d0-839a7f56aeb4@efficios.com>

On 17/12/26 08:44, Mathieu Desnoyers wrote:

...

> Can I add your Signed-off-by to it? Here is the changelog I wrote for
> it:

Sure, thanks for testing it.

> sched/deadline: Do not refill a boosted owner whose donor did not change
> 
> One priority value covers all deadline tasks. So rt_mutex_setprio()
> never returns early for a deadline task.

Maybe "All deadline tasks share one priority value." reads a bit
easier.

...

> Fix this by returning early when the priority and the donor are both
> unchanged. dl_donor_unchanged() makes the same choice of donor as the

I don't think it returns early? It takes the rq lock first and only
skips the re-enqueue. So maybe "Fix this by skipping the re-enqueue when
the priority and the donor are both unchanged."

The rest looks good to me.

...

> One more thing: after 01, the kerneldoc of rt_mutex_setprio() is no
> longer true. It says "Call site only calls if the priority of the task
> changed.", but the chain walk now calls it at every owner of a
> deadline-boosted chain. The comment added by the patch above says so
> too. Do you want to update the kerneldoc, in 01 or in this patch?

Good catch. I'd say in this patch. The sentence wasn't quite true for
deadline tasks even before 01: they all share one priority, so a walk
already calls rt_mutex_setprio() when only the deadline of the top
waiter changes. With this patch, rt_mutex_setprio() handles a call
where nothing changed by itself, so something like:

 * Used by the rt_mutex code to implement priority inheritance
 * logic. When the priority of the task, and for a deadline task its
 * donor, stay the same, it only records @pi_task as the top waiter.

Thanks,
Juri
