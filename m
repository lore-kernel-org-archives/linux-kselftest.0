Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579213;
	b=dEV0nvymm28E42I/8jSJKuJS6hLaZMyINEi2+4RaI/CD2UuYoDNvV6/vqrDO9rCwVi6o
	 wt0zagpeEKLHnLoWMfXk353W/2M2J1VZNttXeUdzMVBp1T8U+XbQks7zD9UFWTGu9DisS
	 pStC9eIUKT8qeN1HkAv8FQbjjFqcR5fM9mgljcLzec0tnSAIF0EoI9h/ndQwZ33cziLy3
	 X/sRXeheVNzEp+6xrSJzPPv+Dp8Uze+14CfUg2z2hgOuAqcP2YNAj9K2L8sCCoYjGTRM+
	 mJqLjBW//ZmUppHTrJGK3Ct+latL54r1xQVMLKhtpqk9XofNhkwf4BY2RLm5cCwjqww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579213;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YH0rQL+tXBCCMxBkh4Hv0vUT7TOeAx3W7Gj7pPwQbG0=;
	b=5o2OlzbvmFMXZce7M9sVOGHt6Bp6jyn9f0md1HqZOcTlDaTJ9C04Pu8igf9BgZ3khMoJ
	 HLWBSQ5SV7+C3zuHpZjdmIMDf3Kwvrp6IU+QOp0a9vEtSRBfPYPujRUdWPEvT1sF6BVEJ
	 LGqV9kQyPP5mf8/rBtQthi7OUJcTtZGEtJ78yfKJTGxvp5RNxHaHNDx/MpxHv0C2YnSsT
	 sJTFnf9CGPzIIO4IwHxIrOxNU9IR6N6hu/R6lKYVukd/twFs2AN7I3UNwqxaRUU6JrddV
	 KnBbELCVJrtsXXy6eUjrfaHjWKJjgtYr10SOtacak63k0GvNKggtLpkQbusyw0CxfZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lshv8hV8;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tDPQXpjY;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFF5606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 07:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFF5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lshv8hV8;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tDPQXpjY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797579211;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YH0rQL+tXBCCMxBkh4Hv0vUT7TOeAx3W7Gj7pPwQbG0=;
	b=Lshv8hV8I36QcYJp+KFL22t11T+nqcMPV1RtZBTBpSXga17uhnxSjFc1zLmdXseahXC+lE
	OM6XIIcfTaYP3iy1HABGE/YcA42T0xCognWqJs9eux65UGOVjW0Nt6RX6P8nBTlOgpkxgq
	ZGozuZfr6+AakvEAYxPqvlm6nkJo8Zk=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-43-02ZUfeMjPnmWu_x4tS5eYw-1; Fri, 18 Dec 2026 07:33:29 +0000
X-MC-Unique: 02ZUfeMjPnmWu_x4tS5eYw-1
X-Mimecast-MFC-AGG-ID: 02ZUfeMjPnmWu_x4tS5eYw_1797579208
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bd8f9a9742so10129375e9.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 23:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797579208; x=1798184008; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YH0rQL+tXBCCMxBkh4Hv0vUT7TOeAx3W7Gj7pPwQbG0=;
        b=tDPQXpjYYepJ/RWP8tC+2nmcLmBxWRgdiR+nyIf3IDLd71q73uXs+hfxYDkz/ZbFRs
         FhCQgOkk1vAeoyZt9ukB/dW8K6er+/A7cj6Wm+xhm5qS2OSlMGDzdFI35/HtUamMKZT4
         VWv+dlimKF6vSr4WTLE4FFgQtXM49SAvNjTo85NP51DGbKBfl/+OfxmD7c2T4QGEqf99
         aQa87lP21WDGvKoS6qXibZL0r1492I+LtDRqCMyGui4MFESY/sDSPuXTvnEKVBKlle94
         f/e8U9cR9YIRleQ5SAAvZ6DcZfCtnA3kECrl9IGm4/6ZNNPjNZzLIbvorIp2IgXhshE8
         Z/AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579208; x=1798184008;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YH0rQL+tXBCCMxBkh4Hv0vUT7TOeAx3W7Gj7pPwQbG0=;
        b=kxWTc1t54ZE3gxXsBpCf1vmMMPbu1GAOwCmpy1095o1mfYHUOQrNjPK5nuMxyYX5Ze
         qcCutMKtzz8PVE0SyzusJMSDe0x5O/fBYSrk0lsCa1Ob2I5wTTPXzUVCyMJbTCRGyfq1
         5RYMI/w9kFXrVppAd3H4kmV3D58OLMsZAkEk+uR9UjnV6E0Et2QBssAMOCrtGokfymec
         25mq4nwRQy+sxkBM8UueKYpfa0ojAZMB++7DI3S2fmTpOnY4xpBH4MI+aneJkWT11noV
         ZLKRJAKphMJJGBMx5hbisfqt01oEQVIb4h5W1mVSOan2ZjUFFDnxvuYLpieQjnE2qICU
         n9Xw==
X-Forwarded-Encrypted: i=1; AL+hErEEpjSl9ifygBaBHj1lzzB3QYm4wshZ9cp5EE595XLTma9LSvxbNSEGkS9+sPyekZ5pmRtDRz/wfBikiFjuJqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzkFXZyIp4xB8mmpQLYb1Y9AviMGusfUPXjBrsDW96GKVFIs1p
	/1Gp64UsHk8vZNJCOCzzMyH1czrsBODKS0ucw8IP38JrgevTPkhoKKFBdY1zQj01IPUsdvOy8sB
	WB6AQqN4t1OYKKF7jj64qzBVKo95Ui7evbA7fybr+4K8mbnlQrrFTjYFvSJ+vnJXA+sOw9Q==
X-Gm-Gg: AZFdTZfoa4E62h8evYOGUOLUH8BO3aIEasdAIVLbAK0UWpz2517bmpjUleTp7IoZct6
	BQnO2jeAHiyo3HHA+9oPpFSIcb3WGz9sSOAKK6Pac7Icjq6403fFnbSCHGIcKEsksbgkcT96lSE
	LPcOyoLi0gC1r4y/cqy5WvKFbJIJ9T2v59E7sQ2eO+P0MEUczT6MtZj7dkgbZQt3E6HjMdH3cXq
	+URhAJgpT0Fp/Xb0pEgjerCmZun+n48WUeK6nujBqprcowOZ7aHZ+jIoQeFSHHQYyC3AVqiiTsd
	tPojYIDCK9JZt3Qyep6zCA1SngG5LLXze4OVxE5qc84w7uNEStD+DpqVcZBriKH+Pd0x3cltkaK
	crO2OYpD0g2Uvhu3NzeiqKqr0MMkXp14+DlgvRPlhs/VTRjjmpb9SniDgAnwHiSZm6sXuhomfOy
	gw6YsqVsu5QFwxDA==
X-Received: by 2002:a05:600c:474a:b0:4bd:8c55:bca6 with SMTP id 5b1f17b1804b1-4bd9df4b05fmr73424695e9.3.1797579207959;
        Thu, 17 Dec 2026 23:33:27 -0800 (PST)
X-Received: by 2002:a05:600c:474a:b0:4bd:8c55:bca6 with SMTP id 5b1f17b1804b1-4bd9df4b05fmr73424335e9.3.1797579207640;
        Thu, 17 Dec 2026 23:33:27 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm17839929f8f.24.2026.12.17.23.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:33:27 -0800 (PST)
Date: Fri, 18 Dec 2026 08:33:25 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Yafang Shao <laoar.shao@gmail.com>,
	Dengjun Su <dengjun.su@mediatek.com>, Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/7] sched/deadline: Start a schedstats wait only for a
 waiting task
Message-ID: <ayThxQJf5r_Hiu3B@jlelli-thinkpadt14gen4.remote.csb>
References: <20261210144311.615876-1-mathieu.desnoyers@efficios.com>
 <20261210144311.615876-5-mathieu.desnoyers@efficios.com>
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
In-Reply-To: <20261210144311.615876-5-mathieu.desnoyers@efficios.com>

Hello,

On 10/12/26 09:43, Mathieu Desnoyers wrote:

...

> +	/*
> +	 * The task picked to run (rq->donor) does not wait. A throttled task
> +	 * does not wait either: enqueue_dl_entity() leaves it off the dl_rq.
> +	 */
> +	if (on_dl_rq(dl_se) && !task_current_donor(rq, p))
> +		update_stats_wait_start_dl(dl_rq, dl_se);

On the case Sashiko reports here [1] (a migrating waiting task that
dl_check_constrained_dl() throttles on the new rq keeps its
pre-migration wait in wait_start): I'd fix it by closing the wait at
that point, rather than just clearing wait_start. When a migrating task
ends up off the dl_rq, account the time already waited as a finished
wait and set wait_start to 0. That is the wait that made the task miss
its deadline, so it is worth keeping.

Thanks,
Juri

1 - https://sashiko.dev/#/patchset/20261210144311.615876-1-mathieu.desnoyers@efficios.com
