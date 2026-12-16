Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433078;
	b=T/Vv6EGitBmeSgtdeBv5mD308GN67kmFwxiLvPrMwTtgerbzoxtdU/L8i54QrPzrXUkB
	 +P3ZMdD8WEhWYeDGH3nLUlqkIXcbG/1IKc8U1PV829btfon1gB93FKcFBBhG1yfQdW3Z0
	 brhTnwWCErdjnGE22rUoTWoy4KitJ4JMBOYL3w2b+AtV8LV3vzn5pdV5J1esj9GmSJho+
	 J7TvRYWOvlEivWC9tv/bGp9a/p/L2Wad4WPajTi0A4yepPvJV8gCSKbWDbp9mZQBJYa/L
	 +uYdyIQ32tJzSKMENuDkRifQmC039RwzW/tzsK+yqsYcAH1iCvj7iNmeqJ7Q+snbDfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433078;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=N0JyH7ujFfzX1fbSb7NPaNEg0cs8YyvWme3OtPxv33w=;
	b=Lhk6Q2uiFaWpvPxfSwdMWxqGw7XJuNpVvOLL8B/jZdYrDKP+a7DKw920YZ0wP1XIem7K
	 5eJYauV/iPqpt2/qUqd0qWaUixTai80NC7d41v6TPtsmB0tJlI4ZIkkuPGSe34SyAu+Yi
	 G2ZGY0prQ8VKRTYarCPvAWJ1cdRbHThvAPFESjip1t/5N9iJTTL4MT9NO8rJlKSwJtjrT
	 9+Ndt7AQMTMLaSM0PiwkS91jSrkogJ7pdFRXwD/QCCXf7E14wm2DFODAQcM7KOKqUyBRa
	 MUNYfr4Edkng/dctUCR+J2YcNBTJmcPMB7Nwl5j/pV1Hs5deJd6JIdaHtyzDKO1y2Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SD7Ge6BN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BnsnATRy;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A0D606A326
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 14:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A0D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SD7Ge6BN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BnsnATRy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797433076;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=N0JyH7ujFfzX1fbSb7NPaNEg0cs8YyvWme3OtPxv33w=;
	b=SD7Ge6BNYAb+Idwnj0duoCZdvmXsgPEcz3Y3r92LpAmBImLZiQS9h9bB6tm35KOC6JmF+F
	ROi5c6HH78k2VTyZ3uAJbtVC9RE63nlDFJ0qEHbesNy2RozrmLBTlJeGIjJprpg0ls4FVO
	C6hIi9iJD/GSfcEnF9e7LRJ/zNgGffY=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-531-Jh_gXhiENGijyg4mj_BiaQ-1; Wed, 16 Dec 2026 14:57:54 +0000
X-MC-Unique: Jh_gXhiENGijyg4mj_BiaQ-1
X-Mimecast-MFC-AGG-ID: Jh_gXhiENGijyg4mj_BiaQ_1797433074
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c55f02be983so219748266b.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 06:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797433073; x=1798037873; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N0JyH7ujFfzX1fbSb7NPaNEg0cs8YyvWme3OtPxv33w=;
        b=BnsnATRyNjuRgZufeLMcCqK9+2bYDFviNmka/9ordPvEaBzk2VA4keAJif7eSEGtUb
         vkCoZMRmGtrsk6C5u3yogQBzlk2sHAaH2XowBGVGQdyLJFWAwRBrsnhSFFO23hDaXxw/
         ONkS9GipWju9/B/1Vn4eA98eFqqajQSmLULkuopyBpmrBbzNx7kb70VQ1KH1/4Ad5mVE
         VJwYkQ0EFbEu9F+GOdoe6oe54rtEtUIfNEpA5CHXMSeGLkILGjcWKNBbcd63CqhtIquR
         qqDmrIUYc/X/FMeFIWanPRy5R3RWtfeFnRKoeTbB6LTjyhUfHwSazKiwTFmD6wi4arcr
         zP9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433073; x=1798037873;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N0JyH7ujFfzX1fbSb7NPaNEg0cs8YyvWme3OtPxv33w=;
        b=k2yZLLlMPIRCSTbbu73WY85tzFy5KUU7nj5deQ0QFQ4pZDfjKEG3ITQkFcAisrrUOH
         J34DTSXujrSuO8pxrhOE0Oa3r9PYIu1ktWswUYi9Cc9XKZHurfYsgVyWYaxiBSGhxIIy
         gBzfV5CY/Gua94E6S0CIv2R51GxrENqIoN1rlKp+QjEJ4aYH5GnCwaYTCYClO5yJl9sG
         2d7J3S56KUVKxQdudCzgtoFA9Pm+mAtILb92YvbelBozcDSsDdyStNa5M6Ry/7G9kwHi
         lQw2xpTlvg1WDoWLzre+Zx2WAu24RdCTbn05cxe8Xgx4bW2OQHN6DftI0B/KZdyBmUps
         GZpQ==
X-Forwarded-Encrypted: i=1; AL+hErFqazvYzG2Lf5QJ5mx0LJUCEj/UknLciA9cVNoCzKwevfCp3ZahKKUp/EWmQFo7r29R8Vp1OiedkbkIvgX5g6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEc2PSUV50ngCQZuUaRty4Q2zz1x+BY7UCgen3iPG9tlygBtKiz
	SmdcTRa29Kvr5qIVlJU4A43zMmBD9H/81HTAFFLTudpC6ZO2Kecnlx3XWmC8ZAuA3ou0RzJkCxi
	NWbKWtJ5LuEknCwbs2h4YssQC4xRXGt1bjCxsJrSLfhq1S5hgbbppw/frlSgbe6ENVDdMcg==
X-Gm-Gg: AZFdTZcWzeTlVBw7QnDM7FyyHfhIZPwg+PymFReDbKkQHJ1oZMTEVd6KxWKIz6C3CC1
	Lud/G542ZR3QFD0iI2LsDENdZHqxZnmM0/3b+xatF7hHHJwhoiVlY1S2uQGxPdH/yFXtaxKZ7Da
	21SKrsJA7UP0zWfWnmeXiyjKWikQjIsggt7I27n8BJPTSagQsY2ntKvb3BjDAomw6gfvZWZB5KW
	J4Qo6zvOV891jETns5nN0ftRXCoPRiZlyWm3UIp40z6lIRAlpvDmshTIwiDebvGTjRPPCwu78d8
	LkPPrZiYVznCNfjx9kPNdR3hRiwirRhR7RKlM/WSPUdwiD0cCkm7j2okh5mJc8+K2547tsycTso
	MKyJUQ5C4jb8ZQTVw16e0REJ97zDaXpEEDI8f2K75dvrvYnwPBcPVhtQz8Wgv2e/vGs9Imos8wZ
	K8/uaGDb8GMSEIpw==
X-Received: by 2002:a17:907:cf88:b0:c52:7560:ba91 with SMTP id a640c23a62f3a-c567520547bmr192262166b.44.1797433073563;
        Wed, 16 Dec 2026 06:57:53 -0800 (PST)
X-Received: by 2002:a17:907:cf88:b0:c52:7560:ba91 with SMTP id a640c23a62f3a-c567520547bmr192259666b.44.1797433073127;
        Wed, 16 Dec 2026 06:57:53 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm86529766b.57.2026.12.16.06.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:57:52 -0800 (PST)
Date: Wed, 16 Dec 2026 15:57:49 +0100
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
Subject: Re: [PATCH v16 43/58] sched/deadline: Check the runtime of a task
 that comes back runnable
Message-ID: <ayKm7QFJvKbvULDz@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <1d8949e5d063ea594c3826440b222ea73fe1ceff.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <1d8949e5d063ea594c3826440b222ea73fe1ceff.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +	} else if ((flags & ENQUEUE_CLASS) && !is_dl_boosted(dl_se)) {
> +		/*
> +		 * The task enters the class runnable. It may come back before
> +		 * its deadline, with the runtime left from older parameters.
> +		 * Check that runtime against the new parameters, as a wakeup
> +		 * does.
> +		 */
> +		update_dl_entity(dl_se);

Thanks for fixing this one. Treating the return like a wakeup makes
sense to me.

ENQUEUE_CLASS only exists since v6.19 (commit 637b0682821b ("sched:
Fold sched_class::switch{ing,ed}_{to,from}() into the change
pattern")), while the Fixes: tag goes back much further. Could you
add a note for older stable trees, as you did in other patches? They
would need the check elsewhere, e.g. in switched_to_dl().

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
