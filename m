Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405324;
	b=4onY9d6QL4KIsYjZtRvYkZGGo69V8zK8TEcGrHvo5OjNexFpgnBnMJvVMp0mNP03jPX+
	 57TbJMl8NJN9Mg7NDxbigJ8Cwf8ym5Gbs+A7kBprriBWviTYXR0mjnRLrcueRqlhO1/y1
	 bSSTKdmpNHz+j2kxmDRsKBA59Fmv6LjAEZPZ/zea4Z6Y8SKnXU+5D1iYRwzhdkw9XKrGM
	 /QTPlkR2+1VDP84tpD30pPpg/610VNZJmzei/AGk+5DNN0iS/vNFmDkyRUXo6zW2x0qc5
	 2Isan+Pd7VOaVKXk/B9L7egUKNtmC8JzMCwhaT7zBAdkDjrp4oSefxj/4+FTQnIu9YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405324;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zvQV9vfPeucX1cMYqq6mBewDmClYAkXYIHeeDoyQiWc=;
	b=2Vlbs/0r1EhlLgvaPaVirUG3u4KpXj1uVajDiDg89Jach3VYOyrpn+9D9Ftq0cKCWCXA
	 5roDYK0FVZ3GFNKZ/Yb3ZLP7fUt3vSxgH9tm7dbGlrMwneGFUB2fcwuvMfrr/1o0NOppB
	 8RYWTILHHy0xTozdXYUsYhjzpcvDYeUZEgeRb7Sko7nTfalAah7lt05MdeXRWz3sKi4jL
	 w/Q5jY1RYcEsNrWcZVohw/ZQCtv6CfGu1FBE5SeS4G0cGYmEc+l893jHnNKpW7CR17HOK
	 TCQoq142SoT4riyxPXvNJxSLI0Qp+Huh828IfrZi9VX4Si+wSvx6E+UgLGKijStPB6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WyOEms8M;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=su0Ur9R2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8375606A322
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 07:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8375606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WyOEms8M;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=su0Ur9R2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797405322;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zvQV9vfPeucX1cMYqq6mBewDmClYAkXYIHeeDoyQiWc=;
	b=WyOEms8MnTxwDJRwSGBoxIOdrYoKczKqZSSjfKxmSNgyEyNftJHQeztSErzESjpXg1N7QM
	IOX8AwK9kAtkLJczgmSZ/8p7SwngbQYUlS9eNL7v3RNE4hXdH4AnXRCRUuw3A+LOu1pXDH
	ZeRKUd2xPq3W3ScAcHodKiHslhglgoY=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-480-Kg_pR8A6OIGxaBacgfcTTg-1; Wed, 16 Dec 2026 07:15:20 +0000
X-MC-Unique: Kg_pR8A6OIGxaBacgfcTTg-1
X-Mimecast-MFC-AGG-ID: Kg_pR8A6OIGxaBacgfcTTg_1797405319
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso1321476f8f.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 23:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797405319; x=1798010119; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zvQV9vfPeucX1cMYqq6mBewDmClYAkXYIHeeDoyQiWc=;
        b=su0Ur9R2s33kltIq6WUuSUwtn1ZlCSEBZQrddltHTNlQQyEfTr/vt/aSuZJ1gS2sJI
         dLz2Bep22O8kshAY1ZrDC/BR+yh87qOSbN07ZRP7xejHr6wrQWRojOlRl0N4Ku+qInyh
         oEF9tMLkoif1cQvzmqQe9T8Z6cwz5h4ZMybvedGBKisDB2QLyTq4G55rvnISA021AnS+
         39Ff6+HMwu6toUKyrFStE3F7HF41onPk4G2AHKo469D3hvXBVzgBZbr2DbgQJFsK6bFP
         QBiNvJZagUUZ3pSh22OMf4WvxsCgS55HA4ccdTHCXOddHlBH670Xc9qHbKqo7yMb5Q34
         9Tug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405319; x=1798010119;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zvQV9vfPeucX1cMYqq6mBewDmClYAkXYIHeeDoyQiWc=;
        b=FVtSGwVh9RGc+DaM61rNg2xVcr+CQTR21snVnZAwxppS2+YJ9g1K6z5tMA9dkmoCa5
         c3J/Ol9VCfMrzTFL2NWCwRMrptYOAEuQjLD8JzuS34KcRqTJM+xOkAfqN4iEX1OkDzIS
         jxd9k1+Wbb8hsG81MLSRtp+iTUqkxDeqSDTX/3qkBKyC2mXGEjeA8TNZYSuOHTKAXtUV
         lBAwifvmCb1rh7lkadvv9TZJMko07I/B2tHPInpf92uhr2ri0z88V7WsgRe5Buw31uux
         RXPso4yMd9KxTP6ogVZQRZlJ5v2x2TCclhWrnJPN8elI/AldL5WPRyoYzA5DL2H8srPc
         C7yQ==
X-Forwarded-Encrypted: i=1; AL+hErHV6ZKAyL9sk8tYK1bf4U8jdkhEsZtUNMxDz6mEq7jJCf58/WXDjy3+ZZ7PevOImA1906idZ+Y7oEu209dXmE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrPrECOKb56QfbZXFXgShcFfrOV1yNIzmC0IbyTYADZeQDD7yF
	6CblBbRqfpn1JN8EkkpUYYryzxI3PXJ2wQScFDP1YDpfDpErUYzTvttNasbkW40iEvQGLnquO+N
	afZelke5zfzHijX67k6LlmMUPPw2zt+r7jCtBm8uxBCLW86Pr3Re5t3Edi8gu72SGxA7F+w==
X-Gm-Gg: AZFdTZcWAKo5f8VIAKKbfLKyd7N6xECHlsDEL1QKNO1kPQZ2trMFt+zlXAkWj43npBp
	vqFUWzv0Z3Z/I+bUkziB0C64UxPvKdQOjM0/h8SVxSXgwiVFqClg/TcUOQSRMjatauM0ShOlD8q
	NU54qbGDeld5rSYMpNY2n6j4vqcNtfAbW7x+yOMMgReB3rFG97xh6Noq2qH115j6K3yhd6n6pS8
	6whska5Dhe1jnPuLtk1AZdiJfjFT9+6K4GrQNtQNSFfApkWavaWZAGCTW801VswNysujgD/ke2Z
	Y0LhLpseVSBMCM9KSqGNbTJGPnt/hxYEEmxfD8gQpMZBF+KFiWgx1XW4XaHEGsSrq+G1on8/OyC
	O2e5OR4o1OTqpNybxsUK8/JaFFRq+U/e27eqTrrtFh2cJ4ePqLTITuuVOP89bcJM/o6Y5s3dG2F
	SiRIVKZqLAve9hsA==
X-Received: by 2002:a05:600c:468d:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bd936afb35mr24918365e9.10.1797405318368;
        Tue, 15 Dec 2026 23:15:18 -0800 (PST)
X-Received: by 2002:a05:600c:468d:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bd936afb35mr24916835e9.10.1797405316769;
        Tue, 15 Dec 2026 23:15:16 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm37489105e9.2.2026.12.15.23.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:15:15 -0800 (PST)
Date: Wed, 16 Dec 2026 08:15:13 +0100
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
Subject: Re: [PATCH v16 06/58] sched/deadline: Clear dl_overrun under the rq
 lock
Message-ID: <ayI6gVnrEgIsrdxP@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <5524d68937b5f9c27e71d1e7b3079e1c2d43d178.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <5524d68937b5f9c27e71d1e7b3079e1c2d43d178.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:
> check_dl_overrun() clears dl_overrun without the rq lock. dl_overrun is
> a bit field. It shares a word with other flags of the deadline entity,
> such as dl_throttled, dl_non_contending and dl_bw_oncpu. These change
> under the rq lock. The clear loads the whole word and stores it back.
> If another CPU changes one of these flags in between, the store undoes
> that change, and leaves the state of the task wrong.
> 
> check_dl_overrun() runs under the siglock. Without PREEMPT_RT, the
> siglock disables interrupts, so the window is a few instructions. With
> PREEMPT_RT, the siglock is a sleeping lock and interrupts stay on. The
> task can be preempted between the load and the store, so the window
> can be long. This was found by reading.
> 
> Fix this by clearing dl_overrun under task_rq_lock(), in a new helper,
> dl_task_clear_overrun(). The caller holds the siglock.
> signal_wake_up_state() takes the same lock order: the siglock, then
> pi_lock and the rq lock.
> 
> Fixes: 34be39305a77 ("sched/deadline: Implement "runtime overrun signal" support")
> Reported-by: Juri Lelli <juri.lelli@redhat.com>
> Closes: https://lore.kernel.org/all/axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.remote.csb/
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org
> ---

Looks good to me.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
