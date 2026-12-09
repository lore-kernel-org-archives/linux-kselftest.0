Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852721;
	b=0TIiNnw9N6lO4ZGPkRhAfaV9DPa4E2fEh/RhO+RVa5UTlAnwWGKhZ/xcen2iEx3u6LMM
	 IULj7oj62qgqKc82hvipCs7yhHGpVRaa+isMoAHSNWUXsrzMFyXRthseO0eMlULyrgSwR
	 4dISlpuOCjzPuS8AG0w5extUGJQJaaccZ9RCReGkRx205pGvxVnA32vInQ/9xB41622TH
	 0hnHjaf228PuP5OEuwohZlcLEnLUJYFeyEkU4RYzl9GYDn7VpD7bvj+F2LIFrXOks0bSf
	 FpZwLkgdSku7J3unGUyDCPEFjSMgoMjNm3EkIwZI0YJgAFdcHOSl8rMoX3aBkDLtZow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=2spvMWuUKu2hQlOs8cP/95NdOuEvMB4H3QygIr8bXko=;
	b=0S9GTwidjgwtvSSK+zhK14sv5gNlhzuF0hktp0e0KMYgag+ZQxqowsaBjPa8Z4QxyG63
	 zCCvov+fK7qU6dZakem1D4ZqEaCT2YLWfs3GF/0gxE13roSsR0+C/Oi0ltZJ/XvU1vYeN
	 TLTyDT0rwTNlD1S5s/Zb+XoLAMp77FDVnYIGdM7t9C7/taVP038d0j4mJoozwN1U63/wl
	 QzpGlxrnClsW26h2w86bIdgJD83iY4QGY0QTcfROnzxqLPRRXhfI/WlgJ5Z2PB2lQsvbU
	 aLvL+aUVfqUnsYRR/x3DV5XjrdhGAs5fPIHASyZCBb2OJP7D+IijH2nSfQEfwg/Qu3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EPS7ZoFW;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074C0606A323
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 21:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 074C0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EPS7ZoFW
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b5981c4834so12748877b3.2
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 13:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796852715; x=1797457515; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2spvMWuUKu2hQlOs8cP/95NdOuEvMB4H3QygIr8bXko=;
        b=EPS7ZoFWVx/Sk2pstERjTQRfxDfby45TwoQN+c7QyHo7WZtquQE0QLhCganGeSxqE4
         T6/4jJbZOGFxLRKx4BfWdpIqMoQoqFDBqurjZxi4xhiCUPCiIyFPgjLxAxqtrVsUJbr4
         7DrBmPwU131ixi9fQLXVVDsiMqXas+FXZR3pc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852715; x=1797457515;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2spvMWuUKu2hQlOs8cP/95NdOuEvMB4H3QygIr8bXko=;
        b=L2KFRYg78BSSRQzrt49DugQNKzt8cUrVK3cvIEpTxZnHjkdXME8/QZPmtEDPDKV9Mq
         LrGAt1z+plxs20O6GPGZpgMmDpfpI1mNo7hHmgxm2cIlqcF8znl807uRnlvQtKGGHgBB
         xYaqNbgFvAWbvPbUKWaWueXxyz+FnWXo3AwkEPYfBaq+9rb25ot5VsH2XwexswBnN0ag
         1rfX9zP+4KrpU/euIlwLnRjhAKzKegbS7S37y5kRePDEu2qXhTt4t+v6ufTUpQ1DV8pD
         1vM4I2porNTLgVnbX5wfCnptzI18quLF/7JKc9VcIsTetmdhtym8HRv2kg8nGe38ACiw
         M3ag==
X-Forwarded-Encrypted: i=1; AL+hErEcjDY9sbShYn3kFMtcVfIAacmfdy8vcGgHJ2QsaOaPNJsWrXRkGAZ2r0PYMYKl6TxwhclIYI8JV+LJRyQvgOM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DEXdsB+lmcImXlQpSb9FBdaQvuBAxs+Sg4r1JoBEb+z9i8V4o
	pGIdOTb3inP8H08HYSkSCT4XMCBRjTUnxKvKJzaSt+vzYJ22PgHzFNTCYKy9olOjIho=
X-Gm-Gg: AZFdTZcRohucjoPld9uj9pZd+7n6MQPI8hwJlGK2AJATV2PHUzybXyQVbxYaZxunnF8
	UEWXTiSNZUJvE9aYCp8VMhHaxCdBWVIBEPtJXTCglr3o9lCRxKPWB+Sh/7cRYZCZlqN3mLWQ1y+
	rD1J656TEBE4jyRLaxJvMCeiVaMWpTJVJ7MO7SAcaD2N1WjghIuIp5cOwFIo7P6xtOUJSww9GUg
	OArc9kFkPq9pw6wG4+6zE7Cp89A+FsrBG2YnCcDYUAmycYcSL4WZhwDtmCNkPKQ+kg3C32cMXe/
	mxoMix7GLzM3ehsIBeqwlHnmSBLp/OBdaj1VvnlWJs99D71UGUeCPRksPqzYKn3ZaKTF0DZCasQ
	RogG2q2Cr5+cE+j7j20cuCN5KNrk5ZqQoQI0z5HzrBmZc0erfXi1o8DiwZnlj8FWHqE7cRDVFxB
	XuVK9SOVgTdPlyB5LN+8lFu6/+2JapoYcNR5Dt1m+7Rm8s3E7RojcHok2QDPONk15tk4wb0gbsX
	ErSKRFbXyXuRreGlACoJzI5FOrNH+XJZ2XT1IJaRlsO7s+dTN2kGUB9nWw8IL+BDqTWqed1yxE0
	m3V23WpwBpM60n0eM9Hkigte7SeaxfMozfI/QW2BcIMQ5ppiw520/iDQHJLlBlAqk8UvQYQfb+q
	ts1dr5xU7Ak8wt3/jdHLCifjvRvXGaHIYrl2ehPjrUur+mXMetof6/xxB5EjyKFdVZ5zEhrqynr
	KB5Uh4nDngi2HFSvZqoEA3NSkP8yuz1VhvZmyKlQW+ONVlIT64p2I0qcQJzSs3Nf97QjivvHns7
	GV5uF0xNGB0gJYr7E8=
X-Received: by 2002:a05:690c:e3e7:b0:8b4:fa71:acaa with SMTP id 00721157ae682-8b735a461e9mr22545727b3.17.1796852714795;
        Wed, 09 Dec 2026 13:45:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364eb5fbsm15674747b3.6.2026.12.09.13.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:45:14 -0800 (PST)
Date: Wed, 09 Dec 2026 16:45:12 -0500
From: Chris Down <chris@chrisdown.name>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>,
 kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] selftests/cgroup: wait for removed cgroups in
 test_kmem_memcg_deletion
In-Reply-To: <20261209105519.3155944-6-joshua.hahnjy@gmail.com>
References: <cover.1796765403.git.chris@chrisdown.name>
 <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>
 <20261209105519.3155944-6-joshua.hahnjy@gmail.com>
Message-ID: <axnL6JvXz9-1dVEX@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Joshua Hahn writes:
>You probably already did test for this, but I was wondering if you still
>saw any failures at all with this fix, but also with the remainder of
>the series (I guess they are kind of competing forces?)

I did indeed, and it doesn't fail at all with this fix. From another quick
run in a 2 CPU guest since I seem to have misplaced my old results:

                                         mm-new  with the series
    old test failed                        5/32             2/40
    new test failed                        0/32             0/40
    new test passed on its second look     5/32             2/40
    pages over at first look, median        104               90

Thanks again for the review!

Chris
