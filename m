Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419009;
	b=y8EdV5ZtRgIqxcDJ178+BwoVZ1dhlKnaFP9+MtsTfOI3FycE2En1ltzHGg04I0OMQPe5
	 89FpErEuFCc+XwkaTKuEqYIqIWB7FO6VUbur+ilZfImI2Wa0zhTtXSfocXgpjMkza3COe
	 Fqh6gVUj4Rl1hBbUe+8Njh4CYj6lD5lWJ8xtqCkEUEl9TnyqZJcNXOQDXtGMQrnmKzgzU
	 /ezII0jFLfDU60S3k09F+N0/CBuV/JQ0VIz9RrkPR4CeN9bmLhDsWwpbwGzbIw5ACNjAk
	 FdALjir6/gRtG0kg2avt0G0v+GTYIVlFoLdQlI1rGC1xUO4+JX9YmUKB1pjJ4fgZzsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419009;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=i4Zg8WvOwTFh3Wvn26JIAob08J7FYhIyjE6UKCYRP1o=;
	b=pO1dYisiY6COS62gG2DhT7zqxunUgsrnB2wEuDeTUkcV6wtnjbi2PqZH9YEfNIy1ZOU0
	 bIm0Ybatf4j+SCXJdb8OPNnfqK11xv8WdZ3ADuYOreBsqJFdJ3qrDNi+trNXndgNbJh/V
	 PBXJl7VKaljoYYOi7m6YuWSy+uxEmmEm5xi69dyw1Gvek6ZaOxF38muwvT7UMrXQ6HuHg
	 XnhYsAf4UiwgVDJgB1/8nJ2Ov7IJS8UalaQhzSNGpiHxzvodUzvVNC5rUp/VuVsZOcxjw
	 S54oCfEKgkVT3hMznTDeZnA6YPeG+RLllQuboJIBVkAIneQzwlH6S4c5TVc4ahI/g5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T7yD3bSz;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MbUYWl5x;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B0E606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 11:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T7yD3bSz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MbUYWl5x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797419007;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=i4Zg8WvOwTFh3Wvn26JIAob08J7FYhIyjE6UKCYRP1o=;
	b=T7yD3bSzAYDrX5pPSUtTrLlqDkohdSakaWPUsQmo1/5cE+hQA9JpCaG4q4YgrQuxPI++x2
	BaA4A3iy/LYEiq6KTpgUZBdxSCQCnsgd53vxsKFKxlcmrBS7l5h/uM+bdPWeI40dDBjumK
	iE6xjEXGT9UHKnSsOwFWBiTec8uhBOk=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-486-hDPwU1rNMD2XKaiN95s-4g-1; Wed, 16 Dec 2026 11:03:26 +0000
X-MC-Unique: hDPwU1rNMD2XKaiN95s-4g-1
X-Mimecast-MFC-AGG-ID: hDPwU1rNMD2XKaiN95s-4g_1797419005
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc0743d26bso15760795e9.3
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 03:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797419005; x=1798023805; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i4Zg8WvOwTFh3Wvn26JIAob08J7FYhIyjE6UKCYRP1o=;
        b=MbUYWl5xYIF90jroJxdwY9ywFkiEY3SdLCmFZFeBF1ISCfg/A2VH3u1h3rANGhGyjA
         0cXJJ//GnT5+JNB6fFFkhhA6if9NROpo4guAgz96lIYXe9EDZmADGJOh5QKYGvFJoikN
         dco0ZKc/7ojar949IaCj8FEwqXXcqJRDYkH8uN55CfsYCarJyIW+8B2efB8Ky6uCfANS
         YBnuB6TOAoT/YgvESmTw7QjwSKaBbxhwz0SERX5KMDwEOtYugXfYo/zhoiUAap8bi2Go
         7GhcDItqMsL5UPX9IVRqbIqlbgmQrmU8OTrn/wQv5mwhWN7n+GHiMLpUuqs9o+2qyWVU
         qmYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419005; x=1798023805;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4Zg8WvOwTFh3Wvn26JIAob08J7FYhIyjE6UKCYRP1o=;
        b=19+GUyRBrVL9pyKvBTgtLQm/2e3CSgKVlxMhAldWVJAYfK5eGaWz6YN978IeK+a+nQ
         pE0UBdJSi94BP92viJDkya0QjlsZJ+CDWI/uzLV2GX+JmQG5N4qC/lLN4DKtO5S+TKY1
         0Em0s+ji6EpjyyULsWp78/h4o2Yssp38feVcLWU+7ZTUlRN55nNwJWWNuFOqeZWh3SFV
         o+2i+DWPee0zchorDAPv5R4Oo1CSFsDB70WYJgJfANTFslIpCNxiG2R3mweOmRF8lc8z
         BSR38tJhtDXa2bvr79HKI6c3i56TB79gs0WpkYSsKZA/GyDsAk5JOAB1Z+ASX8Xqb/u6
         +aJg==
X-Forwarded-Encrypted: i=1; AL+hErHQErh1YZ+PWBy3YIvoqagf4cQmb6MotgEI3y6JAGMeqZkVytTGZe9LwYnVSMhEMiEhJXYM8EkRzUhBCza7DPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG6u2D0bRYJ8fO+h3lp5wGo9q6X5th26g1jo8I0iW8GV9XfovP
	kyQbOVlrBk48HW679oI3nFG5Sba2YtZuirJ+mtxspgOUbPGuDPli+t+WTOgdsLjuDCOoT86TZDS
	FJOc12s79cUguO5Puu8FEJUAiIf2rJdCPCEiee6fBcMon2D+JZlIB2jAf/rzuvNwFQUl4Yg==
X-Gm-Gg: AZFdTZdAHEGyCzN1/g+KzZX3DEgSmQ/oNCBkx2pVSHrwCxQTtn4OYgRWV7WnZf38E5v
	Oyb92YFimw4YH6/AvRJVNjSi6Hl6LqBKF7Uw0Fedb+XqIDsm378DcQ+Q5RyI+Qyse52wZbacxpg
	ztqTNSJxHIPSCMaetqmJs+rK0DWH7wrDtIbzcPPZENl/Sg28lodjBgDJCyxbJsmR7JX8DGFJiU9
	sQDmA3rfRt4g7S92VAvME1LoOa8dculqFnbj8vXhgFWZrWeXSV/LzCwQLcvtLnZyHFG7vBujQsl
	QvBYjtLTu4R5TDxgI5vJIC0HtHd1l+dPXMheb8VzftDgITdA2VzgrYUfQUVIZolLEJLEShLzVCD
	apD0x4Sv0LovitjWwAOJ9CtJQ0ekZAI4xVQHxBiWNUf0ysNgZqqaQVcDI/hrSvDRm4FlQAUdriy
	O3pVjmKrAfGAgHgA==
X-Received: by 2002:a05:600c:1d07:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bd936bdbeamr36509745e9.19.1797419004852;
        Wed, 16 Dec 2026 03:03:24 -0800 (PST)
X-Received: by 2002:a05:600c:1d07:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bd936bdbeamr36509185e9.19.1797419004455;
        Wed, 16 Dec 2026 03:03:24 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm151969655e9.7.2026.12.16.03.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:03:23 -0800 (PST)
Date: Wed, 16 Dec 2026 12:03:20 +0100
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
Subject: Re: [PATCH v16 07/58] sched/deadline: Admit a returning task without
 the bandwidth it holds
Message-ID: <ayJv-DH807B4uIqU@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <3cb41dd95aaf0ff738c39689e3182dd94132c400.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <3cb41dd95aaf0ff738c39689e3182dd94132c400.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +	/*
> +	 * A task that comes back before its 0-lag time still holds the
> +	 * bandwidth it left with. The new bandwidth replaces it, so leave
> +	 * the old one out of the check, as for a task that stays in the
> +	 * class.
> +	 */
> +	old_bw = hrtimer_active(&p->dl.inactive_timer) ? p->dl.dl_bw : 0;
> +
>  	if (dl_policy(policy) && !task_has_dl_policy(p) &&
> -	    !__dl_overflow(dl_b, cap, 0, new_bw)) {
> -		if (hrtimer_active(&p->dl.inactive_timer))
> -			__dl_sub(dl_b, p->dl.dl_bw, cpus);
> +	    !__dl_overflow(dl_b, cap, old_bw, new_bw)) {
> +		if (old_bw)
> +			__dl_sub(dl_b, old_bw, cpus);

Thanks, this is what I had in mind. The check and the removal now use
the same condition, so they can't disagree.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
