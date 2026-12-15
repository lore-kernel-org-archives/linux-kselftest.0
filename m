Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353249;
	b=o3JMTDgD9lN3RDnptiqGQvfbSdyXV68WjMruNs7MZsNUy5wNpBSdapqRraSW6lQSfVCQ
	 BbuKXLA9CC3+CAHRaSvgJHAvJpQ5qN0euST4u8hGsxpKdzqYNeGGoCzjazQNPoMF06UiM
	 7xzE9Vucbz/R7TQMAe7HLxtlqL8AOEYJyHSXMeKPOwm6OaHS9TtOVC+4ouih36D5bY7sZ
	 uVkQVX1Beh+PimeBVr1X94FRM2MxJTuMym+ykkp63FbFfY/jZqIHHV4Juwjf1A7LxUdIX
	 qVMovnPf61YOaaROPHjzSPHG6qMVQcShOxudE8VvAL2XZEg1FvhJgMY0dttEkp5aZQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353249;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+YfzhdD8jOxr5VZAc4joV4hPz18KTvEK5qTZocMxNvA=;
	b=EDh8HlT1AvZ3UuGD7r6mPCDLaBpC36hqcY1yK0s3xjyA1RKbqTr6Krdy9Cpe0GjQ4npb
	 gccJMlgImTbv28Jii06yQ6CAjwp9ep6zBgJrubks1dZGRvN315uqHOlJ5fURiGviLs9BR
	 fODU2Wsx24rtew96LXH7uUjKSFyqSxuZz3BzQC3NjpLSqRdtySQi9FSo8Vxl+nq3rM7qg
	 oilU1Jr7T7+jW9W+2YnHK4VHi3ohDHgaatdKB7pif/RjtUqvdIOvVte4FwZP4T/gCxfnF
	 +od1y7AG02/H0Si0X7vdZhUymZbrHGc1gngMh/7aEL/UBMLnt0XXejY6M3YxaF832DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X84WRtvL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pGVoEFV1;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99887606A321
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 16:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99887606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X84WRtvL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pGVoEFV1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797353247;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+YfzhdD8jOxr5VZAc4joV4hPz18KTvEK5qTZocMxNvA=;
	b=X84WRtvLljXVH6VZIBZoV0ckmKsIkPRw/K47X+3sJyI0Vmbfh6X17e0kB+R5zq01w+kBvD
	EwRiJbEgGdWXwhk/eiVkjfI3k8d9H0sFV7miFueMVpx9y2g4BQJu8uQKAegglHw8Dgwvuo
	ivCZ38YONo7gwEQDwJnJuqU5kMjc8FI=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-607-ewioP0JbOy2af85sKu85Qw-1; Tue, 15 Dec 2026 16:47:25 +0000
X-MC-Unique: ewioP0JbOy2af85sKu85Qw-1
X-Mimecast-MFC-AGG-ID: ewioP0JbOy2af85sKu85Qw_1797353244
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso562852f8f.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 08:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797353244; x=1797958044; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+YfzhdD8jOxr5VZAc4joV4hPz18KTvEK5qTZocMxNvA=;
        b=pGVoEFV1YZZ2PlJ++4GKYZ9h5CEDMvkBmvf8EtxnvsC49UREHeFx2WDGwT7/FI2uxT
         n5k7B/PHBDZ2pKYJQnAZXfRtkeoJO12OTREH0XXAPsMZxoz3iWbgdZhanxd1FJG66CQL
         7C0XYemr5CrPPgN01uLa3owFo0UNha8hstJ7AJz1nNQgE02L+WjRep0C+rIP/fE9f0YM
         5nfrRodtH/ELsDCX3nJd0nbzNbmc7NsrscrWTnTaTRoigGKWhbMXxfi1Ti4JctUlAHPA
         Fhs9KM/r7YqQ91pXl23q0qm85+RtKUaxP0AWAsceB6ZOCX+N2tb7OHBjigvxvXM6279x
         C9Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353244; x=1797958044;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YfzhdD8jOxr5VZAc4joV4hPz18KTvEK5qTZocMxNvA=;
        b=2gUcNorl+oB4TDkjwq3+rqRAgawXVVv4Zjtw+qpbKQ/EVoB+0zqbO9yIKQ3CuU9Ol2
         ZTTPMMwZAffcoBTtaGkfSHpgZ4YpIbb5Z71gJTdySBSgB6e/ACHwGDPOhYWHQneR3F/P
         /xFzuxp0XIicp1luxnhaeI3X+lUH6/6QM8B/5HoFjVvy/X1ZXAc4/V9M2U0tOI1Z0vcB
         HQi6ll+NESzhs6peZoOjmuXrmY08Lzkdjkn2WFThdWGYsDyDwtiUTTVyCbU+0eHsBpmm
         pHDNJ0I3ZowuP0Uy1Tyzre+AA7iLSdcyZhFZEcLB4yehDS2JC306oWg+tst+t/IQcBXI
         4U/g==
X-Forwarded-Encrypted: i=1; AL+hErGZptJs3IPJNGsdNja8Ne4OWbz0reCTtyFG4qHi48a9/aWUlR/I82Zsv9KOx8I4Nll2/KvXGY02X7lo1tXTbSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1hdcJOEtEcp5CkUueg3lRVKSNmmlWbbJelEXBsC92iaFp8lz4
	DmjP65/cXDJe5x4ZeIJjoBQaAiz0tQxXp0Ou0W8mC6Ueqzb9VNUJ9aNhplmYSEcGq+h4f/5qQsd
	tQpLwWdjscKZolXDi49lVCpiTTa20ono69gzTQAXM1kaiVeTYDzSNSgeitH7vDXd+y877Kg==
X-Gm-Gg: AZFdTZfkwowOcV+Nspj2QqmL2AvUnGQxCCrrrQPhv7U+IvOjaPHHtFO+wGMVyE5bPH4
	vlO2LfsOcgIJo5BGseP4+cPvBdW795pZ5Q/hE7zklbO6ZiUhTQHNVfe8yPD/toe3qlYjFt0tj6c
	bgAiiy18akz8eCzyY17hOvEMj6M59Oz6icFsqHEsctZ9QwV0a4bHuM6ULpbpf24AfyrM1qN6Jc9
	WKfWC6naDfNDVpLzSNcSWo8YH8GQE/aDaTf90Xmtd3FTGQkXvw/ldJkjRl1YwCdG/WJ1jp0jl6E
	H7bgCg6AiMaTupkwD/X4EX/+8yuJBjMbCIua21IBPA6javarI4dkeypiB0XsEV2DehWoIodaHvb
	SiEVp7wsaZV3MzM/IF8ZOlhqaSTVFfP5PkWGjP+zqQCr4ZTTNPNofrz2FyGxGjP1oCWMXn8zFNx
	hqlF5X+Bbd5QruxA==
X-Received: by 2002:a05:6000:22c1:b0:4d1:6718:fe0 with SMTP id ffacd0b85a97d-4e5594a510bmr17186540f8f.12.1797353243851;
        Tue, 15 Dec 2026 08:47:23 -0800 (PST)
X-Received: by 2002:a05:6000:22c1:b0:4d1:6718:fe0 with SMTP id ffacd0b85a97d-4e5594a510bmr17186466f8f.12.1797353243409;
        Tue, 15 Dec 2026 08:47:23 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edca3b5sm4607706f8f.44.2026.12.15.08.47.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:47:22 -0800 (PST)
Date: Tue, 15 Dec 2026 17:47:19 +0100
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
Subject: Re: [PATCH v16 03/58] sched/deadline: Replenish a throttled task
 boosted while asleep
Message-ID: <ayFvF3WjBrPnx2mo@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <c6ffd05c6ca4b6bff30d147de25b0b923be7efa5.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <c6ffd05c6ca4b6bff30d147de25b0b923be7efa5.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> @@ -1346,6 +1346,14 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
>  	p = dl_task_of(dl_se);
>  	rq = task_rq_lock(p, &rf);
>  
> +	/*
> +	 * The timer was armed again while this handler waited for the rq
> +	 * lock: the task ran and was throttled again. A refill now would come
> +	 * before its next period. Leave the task to the new expiry.
> +	 */
> +	if (hrtimer_is_queued(timer))
> +		goto unlock;
> +

This looks right, but the race seems possible on tip already: a
boosted wakeup lifts the throttle while the handler waits for the rq
lock, then a deboost and a new throttle re-arm the timer, and the
handler refills the task early. Maybe a separate patch with its own
Fixes?

...

> @@ -1363,10 +1371,12 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
>  	}
>  
>  	/*
> -	 * The task might have been boosted by someone else and might be in the
> -	 * boosting/deboosting path, its not throttled.
> +	 * A boost overrides the throttle. enqueue_task_dl() lifts it when a
> +	 * boosted task is enqueued, so a queued task needs nothing here. A
> +	 * sleeping task can be boosted and deboosted before it wakes up.
> +	 * Nothing would lift its throttle then, so replenish it below.
>  	 */
> -	if (is_dl_boosted(dl_se))
> +	if (is_dl_boosted(dl_se) && task_on_rq_queued(p))
>  		goto unlock;

I wonder if we need a refill here. For a queued task, enqueue_task_dl()
handles the boost by lifting the throttle, nothing else. Could we do the
same for a sleeping one?

	if (is_dl_boosted(dl_se)) {
		if (!task_on_rq_queued(p))
			dl_se->dl_throttled = 0;
		goto unlock;
	}

The timer fires at the start of the next period, so the deadline has
passed by then. Whenever the task wakes up, boosted or not,
update_dl_entity() starts a new period with the right parameters, as
for any late wakeup. No refill from the donor's parameters while
asleep, so it would also take care of the overrun point already raised
on this patch?

Thanks,
Juri
