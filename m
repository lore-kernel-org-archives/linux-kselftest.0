Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420143;
	b=woEqEhbrirZGcPdgmmiYZ6f+Bn1KC8pN1zoJQkbvqJT2D1uRIapJnxL8QjVzwUZ1hrsk
	 8R7RvcLCknSDD30bU8aozeikbNel5sxgWGFY0JvJcdNSHbFY/DhdQL7SacYsndUAr4s4y
	 4GMvPfdbTmU9A8JaLtSuABVOal7ZdQMDORmoOORz4YgCe+dqdtYLvL4HcJHtVkK18wbyJ
	 hJzfVKkjOFqkDv35mPcjlNcK21DsXa8ylV75Wqc84JgKu/2wONh3joGI8d2ldL17lKC5L
	 aj8mQu7wpOkXpuTIdRWAMlF9imWSEcF0BfVF5hX/HiGY8tCDyim6WqQdbDaZD3u8/dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420143;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mFfqPv2RWqRw/e2lwkL+Q+lwcELYeJ74EXUERQhersc=;
	b=oSVuvLpICP0kWx8KTsIqb52q1qTF+8htuHXCGWRDulvkzYe6/UiTLCIIfMbmLIn7ZXRK
	 uIZbR05ObHkzbnYvkM3Wn/9JtpMStQ8oVlUPI2piJf+LcWiW7VrXFOutt8hWNkDY8xn77
	 1bJDVr64yyVJtEDsh1gP+eK65p0wOroofTZ6yfueIdeerC06RS239H0uLC/QTABGtB0rj
	 xkFHhQZ+Zd/IjswjWrMdkYRf1Yx+GOHHxxWTcDKW3ej/yDNPNEQwJqDdhob4y1N4PVOkZ
	 4pVlODd764Z2IiDxbxTa1mtV70odAOZBxjiZCLv0SEZmI0HM6YGGy/M+3b2UTaQUeQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z03XrjwO;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="PRY/BI+C";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978FC606A321
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 11:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978FC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z03XrjwO;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PRY/BI+C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797420141;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mFfqPv2RWqRw/e2lwkL+Q+lwcELYeJ74EXUERQhersc=;
	b=Z03XrjwOiualaj0v9Vm+JiWnu9E5/MNhhJ/H9m3XmOFE+ceHNPUB6Ol/Ym67w7c9cFLRg/
	m+h+bG5cWIzHAqVxneWaxGdjygGSJEyfRxPiA8z103vCHM873liq+VusVc85pN1kHPRVQe
	wrIpwZfyDQjAm/hEW7zrEqcJvcWswWA=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-693-H4QrjyEeOvCrmqqIcbawGQ-1; Wed, 16 Dec 2026 11:22:19 +0000
X-MC-Unique: H4QrjyEeOvCrmqqIcbawGQ-1
X-Mimecast-MFC-AGG-ID: H4QrjyEeOvCrmqqIcbawGQ_1797420139
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4a68703d177so1130905f8f.2
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 03:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797420139; x=1798024939; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mFfqPv2RWqRw/e2lwkL+Q+lwcELYeJ74EXUERQhersc=;
        b=PRY/BI+CY5bkV9Ht4eZ12jSliIuDq8vT4WLm7BWh91yoMMRfz0qQd7Hj04yBpQVpJD
         w/taK60BK+V0hGrWICxuEqbsNBlVUTzCJlkoeEDxYO9qAWlyJP4XNQl/Dyg7xdADkpTI
         XlUqqJmVNlj/Lk9Ve6K5Q6e682aVcLBCKNmub+XQZhgaiOSp6JTgxhqnhP6r4App6tuT
         AlBI1SKfiSxd5caELrZWr6Z4Uf2Kjqx0uPLbU4VreKA15Q+kSeoXI3HmTS/dGNbuByBv
         ZNYUSLT+tnWZjmamLbOmQA8RMur19KqEHeFwEB3tEi3Gq8IY7WXYCndy/VfmtA94YIea
         HczA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420139; x=1798024939;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFfqPv2RWqRw/e2lwkL+Q+lwcELYeJ74EXUERQhersc=;
        b=BgKal/f77qGf90EBnylPkE/E/Tm5FBuwZDWsraEZ6PTGiNh4zrJWDB7hBpjXRP0L5C
         IilrsFXCSlUw6Wu1wTmr+LALt/+yOZQAYo/98InxlrDo3cQZ/3At3tHh7c67uo/ZYo7g
         zuPQYpLChCEV9OniTug9qQ42JaI1+m2sNtAsOaBF88eSjn9v6/zBAM4av2ZncssiV8gg
         XfCTn+xKo+os2MdjhtDbm3ulQsb5As4tuFrrN7PdbrUCudyqxHb6eZvus/q+V6CotkT3
         OinlyhyCAFH2aJ+5Ykiw3M9P9+rvszdHFEyKx7ti7FGKDLFZ6DEDS2DEtLJTYBKYqbDm
         Je8w==
X-Forwarded-Encrypted: i=1; AL+hErHqfGpKlpli8CE3ezmrV3UWYDT3zikddXMfnCWrD9bKF7K/mamD1l6VqWH/LCN1M9RV9es7vQK/DRYOvsC97oo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJOId6jcg8Ntk9pPScA//R/tJlGmxsI7aeoQv/fccN7ubZeAa+
	+em7Cff++ZAyzOaEiQvaCngQ7/MPqsek5OcO82VhK0PC0Mkfi7lQ1pQjQ8vZ8oU+EzvnT/gtBxP
	JDH75N9R32hYEXhQD7rh0l7E7RqP+cb7lPtTm+7vlNkv0phQVQG/1kgoSzTM1uTNGQGIVKQ==
X-Gm-Gg: AZFdTZct38Hfgyfwkz5r/4HN1AdcWeepEOPoLhVnZubeNqpfdrbNhmYwR9SfVoSb0Sz
	0jznqGgnLTqe1H9u0lT3V+QVe6ZLgw0+SkaYxITvQQSrZeIl4B4HmGhoqHunvdHUGh6Hklr/hA4
	9SOMUWExNWjhsI7S2Khc9ENncJJUJs60kJsSPCl4gv3j0m0dL1gGUciLgXf9Edly4jZEemT3vr8
	LfUwAkT5fN4+7IvQxsVc4DzicnI4Vd1hI7Ccq6tY65atqG+xthHxHospIlOIAg9i3D+WVJaJOS3
	o7yCXsY6eWi5GjkKj4vgAl0RTCq5LS3iOs/CkAdd/zUQ7153ANTo4PksW6EAT898jEkOpP0/V8p
	zumVkDSy/HPZr5jYvlu+bxfiPbF19vNo9xTj+RqRrZwFRvK7rGlKgW8/2E3cZWbMlzgfXvTpVR4
	a41yiML2A1F9FYVQ==
X-Received: by 2002:a05:6000:45c1:b0:4e9:c152:4234 with SMTP id ffacd0b85a97d-4ea5cad33d0mr3332523f8f.50.1797420138570;
        Wed, 16 Dec 2026 03:22:18 -0800 (PST)
X-Received: by 2002:a05:6000:45c1:b0:4e9:c152:4234 with SMTP id ffacd0b85a97d-4ea5cad33d0mr3332465f8f.50.1797420138232;
        Wed, 16 Dec 2026 03:22:18 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm4932364f8f.58.2026.12.16.03.22.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:22:17 -0800 (PST)
Date: Wed, 16 Dec 2026 12:22:14 +0100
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
Subject: Re: [PATCH v16 08/58] sched/deadline: Leave an active task alone in
 the inactive timer
Message-ID: <ayJ0Zr04tSOTpa4J@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <bd04d1f3cd84ae3cf40d49944e1edfbdeac1eb87.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <bd04d1f3cd84ae3cf40d49944e1edfbdeac1eb87.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +	/*
> +	 * The task woke up, or came back into the class, while this handler
> +	 * waited for the rq lock. Leave it alone, even if it is dying: its
> +	 * last dequeue needs its parameters to remove its bandwidth.
> +	 */
> +	if (dl_task(p) && !dl_se->dl_non_contending)
> +		goto unlock;
> +

Thanks for splitting this out.

Minor nit, probably not worth acting on: after this, a task only gets
to no_task with dl_non_contending set, so the check there is only
needed for the server. Fine to leave it as is.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
