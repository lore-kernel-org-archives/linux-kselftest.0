Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043416;
	b=EynqaPKZ5VahzAY8Ok99D5aLgKeTXMnLQ8a1Hcis515JzdIeMe2V/DpG6dRUfJrvOBtG
	 EBBSO4dtAAcdNB8Sl4JvTngg30QC3AjG9lvr0tnSD0LLlXzxWzVQFmZEKsoIXEOqJRVHx
	 AQrQxSVD7V+YrGIcU8MdygLMK3qiTEue0cd7eqWmbyNTZVN11peCI5q9VKZcSb2uilOdQ
	 dk+NcYA9X95ra2yJiWH0+jiL4E+xNC354XWceTSMeULuAMFAHxDcBk6bG/KywMGAqQ22h
	 4muanMEaJn130iba0NfyMJO2CBwEZ+wZxultm6MQrsn8K4h/cs0qeMVGmtzXWG/3Ufw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043416;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P3syI39eRSDc9Phd8X9UkUq6xsabyrWAg1aO7wN6oP4=;
	b=QPtzqGXYRVvsA3d2qAmGJnOUp09ieuWkHXm5bXKvY8pcX1Od2l0/GH1wNWYIjXagGJeq
	 76Wnd7Tvbey0WGiIanydoM9D/SrRmM+Oyz4W2o9NKD/EbllbkApsjzN+fXpWJvLIO5Kru
	 cj+lxeSANQVf5M/jCbdr8VT77Rw4Fn4gmg8Bo+cF54PcyU0B4DqpBR8fG/1emln613SGW
	 AJiVwtfGLFQGchVIuQx/yrl2cu9UC7uoUHYx8DKNlvcz1BT+WevdXAtRRabInriDxRFSY
	 JFB7zgLMerxywUo13Q8mbXTTyfp6AOfMMGp0K/XGjkSQ0KaTGYNQrk5FiNzuy1NRAlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WNq6liB0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="cnrRS/SN";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4152606A329
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 12:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4152606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WNq6liB0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cnrRS/SN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796043414;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=P3syI39eRSDc9Phd8X9UkUq6xsabyrWAg1aO7wN6oP4=;
	b=WNq6liB06A24Z8vlYrKBXqx9dBclAjJ8q+g8vQ9YE1EH4eI6HeGowOqcXSjJmvgewou632
	L+w7jG/027vYi00wY3e2aLIytO6KyugQySIZABGin8kfA223GB83vXDr54+SCnDNE9pbMF
	8i/2SiHeawTfz6u1liwaeoVZocJ8cuk=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-473-l58N3HrkOrSoXM_emSq83g-1; Mon, 30 Nov 2026 12:56:53 +0000
X-MC-Unique: l58N3HrkOrSoXM_emSq83g-1
X-Mimecast-MFC-AGG-ID: l58N3HrkOrSoXM_emSq83g_1796043412
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-49febef74e3so75187815e9.0
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 04:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796043412; x=1796648212; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P3syI39eRSDc9Phd8X9UkUq6xsabyrWAg1aO7wN6oP4=;
        b=cnrRS/SNuIbh7y+dBB96T+tPu9nOb5YUkc++JHbSMcj96XTxX9CgFsGZZLluNLzM2B
         6cCeltqVPyKMCuPfMQh1MAHNHvRkPa6RBxhgOfQhcBPo6pouM0TezSDgqNAgAj66qAUP
         bTyXvzkesPyPeGNe0pqrwYL7jd0RNjZkIkH+RH9L/sgfLvQGbcCFcmSYygw9admaTB3K
         P3Ssymvvn+W6siRQsRntxp21bZ/mv5H0wfAWPd+f8IHegiQt6TvISYZkBtKatrONvw6X
         axSSVyQoJVvxXabbRqwt4VYCeBnCv1+i3JpXQGFiuyeJG3ck+Pb7F/stp2V865BgWsgJ
         XZWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043412; x=1796648212;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P3syI39eRSDc9Phd8X9UkUq6xsabyrWAg1aO7wN6oP4=;
        b=dpTds4wPVLXISJOKsPFnMdTHWRuBB2NjcEGIqbAQ6MTaKcelfOV+Y1r6yS3q6BB2RB
         0o/ynaAxrEHLtEyVLpx9rkFo9tdjiTq7uBGUydYx66x798H72d8t/NhMEhGxKLeNwoVK
         VgSFoy32YTFqHAnUbCc/vRgqLwQW6L/0GwuT/+bOFnWOgxBOv4TuJ61FPsZOE3eg+703
         l8mq07yWGpRVhucdcatd4O/821JyHvc4HHgRx1DXSCU9qvX4zlnbHdjhYuhq8+y73j0F
         vZubKrBoPN4JSxNMGtgahgyufrAFMELwc0J2pc4hnLgj3EMJCD03XJjJa+EK2govyZD0
         mKKw==
X-Forwarded-Encrypted: i=1; AL+hErFv+uF3r+P5RU5cG0pbwP2FVQSB6ATBcuu8Bwa5AqSxqumD+Disdvilo46eulTeZ9KMdeW+ZaD/b4jkZxF4ngI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wK+5Tb0y4dkeO9Lhq6xRk3eX0ndNOooNs5zHZAy+ohGzkodky
	JPozSP73ZU/WmUmsNlPKOKl4UAipcVp6t7t75AsqT89EiM9DsScua+yi2U1obAyfwaMfvPu1hQJ
	YcWhPvg37dvFYgTRX/IpqWyHwD1AYIwecpBEHv6ZcJq8PO1yousufWdJXKVyhkWSDp+IJBg==
X-Gm-Gg: AZFdTZfiC6kQ3qqF3YpjCTSnI/ziQw9PZ6l84mRYjez4ShTzgmokeunhgtjJUWUKjF3
	TfM/RXUGzQRy+PkcxwJu+F4+Vh42LhbH2We5C7+jbSDLqgfMfiF0Rk5NaNLKbNROellaxdOfhaF
	40MiJNw9oLdHRNkLUyUsA4MJt9hGLqe8Rvgqojcz5Z/506IoNalHR3U+kBCTlnYVuWm86B7gWvN
	8prU/sb/pwnZ1XN1L2pF8TeRmHdniQ16MTqPSP3spwva5FIf77K8A7dVqy8BpQu6409AIZ6i+RH
	C7dLRd9kjxZRA9/XNfzRhcLeVkBUiugo7NBRXJwFoBdqElc+0jtBh/RED6/2o6Vglt1gA9WvgFj
	9gRHfh1T9OKhLrKiUBaW9kg7IfEEtA+xAstFIq7hThMrV4t/GSnAzxnNumOymKLa17Zr1R28L5E
	hLYGnv
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr670972725e9.11.1796043411856;
        Mon, 30 Nov 2026 04:56:51 -0800 (PST)
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr670972425e9.11.1796043411522;
        Mon, 30 Nov 2026 04:56:51 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1144497855e9.6.2026.11.30.04.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:50 -0800 (PST)
Date: Mon, 30 Nov 2026 13:56:48 +0100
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
	linux-rt-devel@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v12 20/43] sched/deadline: Do not truncate a bandwidth to
 32 bits in __dl_add/sub()
Message-ID: <aw1ykItMlv6n3cmV@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>

Hello,

On 27/11/26 09:35, Mathieu Desnoyers wrote:
> __dl_add() and __dl_sub() spread a change of total_bw over the extra_bw
> of the active CPUs of the root domain. Commit daec57983670
> ("sched/deadline: Reclaim bandwidth not used by dl tasks") added this,
> for the bandwidth of one task. That is at most 1 << 20, the bandwidth
> of one CPU.
> 
> But cpuset_can_attach() reserves the sum of the bandwidths of all the
> deadline tasks it moves, with dl_bw_alloc(). __dl_add() and __dl_sub()
> cast the bandwidth to s32 before the division. Past S32_MAX, more than
> 2048 CPUs of deadline bandwidth, the cast flips its sign. The extra_bw
> of each CPU then moves the wrong way. GRUB lets reclaiming tasks run
> more than the free bandwidth, or less. This was found by reading. It
> needs a machine with more than 2048 CPUs, so no case tests it.
> 
> Fix this by dividing on 64 bits, with div_u64().
> 
> The Sashiko AI review of the first series found this.
> 
> Fixes: daec57983670 ("sched/deadline: Reclaim bandwidth not used by dl tasks")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org
> ---

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
