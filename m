Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526281;
	b=xJhAfItM4C5QoUKd4qqe+u7LRwkdOAPhURRjXuefKlh0/HT2VpqcGppMat6hDrsB94nf
	 HxEfjgN9slmEjcLeF/4L0xvpS86MMCc0O8cOkrVCCFvp1xq+QPhsnJskC22MzoLaZXAuJ
	 f+RR/W2aUsFnEj44aiz1RtuRHiGBvVfipm/I1MqYR4ONZMVFk67nqrTJb5qL+4byUvatj
	 SDqgNaVNV8E27ucn0KFfNGwcJmpDreOUCGLd/iWi0MB3iVSGvi3Z7ycWdXzgQxTSVfV9A
	 8uP3aRdYwPqzySeqqKz4rzXQSiIpcJ/viBs9bccq7fYS17RSLlDKczBANwKW8FSCaTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=kfOA2J6Wl2YwstlLisDnkPBcuA9FKL+c8LZOOMArUdk=;
	b=NrsLyJ7dh53IpWuxglU4annvL1anzHB+W+OE7Jy0cObULrj6h0iLy4/FslC0cw3mDiXh
	 E8S6e3O044gh4Yrs/wu8xjkbt8zpjCVVVwcct9Vq7jr8tXxUfBGubQHIpDXxU/ZzH/bKf
	 C/pEkmR8WDODzkJzY2qiqlsWARonTjfSACBwv6nIXZ2NKqlS6jD+H9nmWm4SazQrFaYw0
	 leeXtjmBsKJZ3WJ1VcGdZg4GitFujO0Zy2Ms7tfBJTd5lcVeNKktBDo1Jyh/NEM+BT6cR
	 ttJldk1cu9BJ9GjuFAj4DGgIiPsNhqmaYvtU2+WY6709wvUXFBXtfC2IBkH2g8C8j9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=GoXww1zB;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A248E606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 16:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A248E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=GoXww1zB
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-93f22a8515eso79066485a.2
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 08:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797526279; x=1798131079; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kfOA2J6Wl2YwstlLisDnkPBcuA9FKL+c8LZOOMArUdk=;
        b=GoXww1zB2wv3z1nY8uzkneS66ZfGF5Bh6awyl320U1RnFuDlpYtL0UgtjQdexd/NSc
         bMD7HLkS7wZ/D3AZPd9MLSZ7rE3NQW7dxlgH97mFacKAuWCNBOwT67iidCBHYUs+Dq7Y
         9OrcSGJD7MraJon4101Eb9Lji8mhFe0vgvcPP45dilzDF0buhm5CuakimvPgZObelKW3
         tmabeCp6JSX6kf9BGBPlcQFEdNLir0f+qgWZ4O/uP9qw2SpK9szKGgx9Xz9uBLCcVPHW
         Z9jAdkwIkyZPj5mcRmFq9xfBmTSs8DPE2F1QAxEIykQgLt4TaOf1H4Gfl4HHR9vjJjXD
         t52w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526279; x=1798131079;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kfOA2J6Wl2YwstlLisDnkPBcuA9FKL+c8LZOOMArUdk=;
        b=DoMtTAS5DE/HHpBp90iTM2DccGdxEykwotiX3x7kFa+nb7+pAQsqEH8nOmD5RotBBW
         jpqPhCd/RQfMkBwvV+9kM/adsLR+QIHU0/R2lifd1fV0axsa0bj4DK5xrA8t/PiMWTiu
         7KDeFzsQd1xyHTNm1y4P7WGI1ExhXIuYjDZxf6vHVkazYsIRB9ZomFc6vwq0YsbEWcWp
         8pw9zBXqlqmJltFHQ41xbn4Y62C6htiUQlSimhbdiHAyb5SVYAlGCgisU2yIWjuye9t3
         gQxUaulv8wW9vEKjwxwE0TPuJniZLJ0pzGh0zUI6CKbpmFrhNlZ7C1SzZKq++CbJ7Otu
         ebyg==
X-Forwarded-Encrypted: i=1; AL+hErGrMZNSawQMGlY/z9hgOVvcYPR99e/VkaBCPz8f5tep+o7yaL7ajdoVRajzFINAoPllqXqGnNVjYpuqnovr4+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx84lgrjVwte9UXyJZQMPx5nKC2CSTVqP752s2GBYnpB09EjlO
	KQN0+WltJgIeI8r+a1smIO72Cp+2e+LP7uSQ4ieOMemDxaq7L/dlVxypQ+3b2AcRToM=
X-Gm-Gg: AZFdTZeAZgIeT+bKb0ABFpl2omdX1UqBJiv87uIr0tuJoi3R6TyNBmUSma7M2jqhHgv
	WmyPMlP0QYV1U5uDBXhKVcLIDEut1i1GqW77GbIEHxLQBUdUd6w4cn4+OjzsE5/XG0DG8KrhhPH
	Lv9UMs1Z3nps1145DtQzmim8sTzW2QGE8FTjM4P2yfzdWFnI8ln5MyRSUb7i+5kMlo5xeHuIooU
	fh2KVWwcQzFDe1ctUoXAlwPcLuZEQkDLW+9Dh2G3LAUooBksfB1se9YLTji2C8Dq26QZD+4CgWB
	0f6VMpROd7G4L73A+stn7RUv9WJgdtZ3RnH73wr9ZpKeV6CN15vk3ZnF/0zTQB5ayX6XF32nwI4
	dLjUKk5EukUwIh7F/BvNp0FmyShFqq78rH58lepyqSfn7JgbcId5g/a3ONSYwaOWx4HlkCYpboC
	H+rlank1rG621hAbjAGdSZCpRFpSMz5P+5yxTgInlKVg2rUTIT5bC7rm0jFIDcZ/O+AHKV4N8O6
	cpr3y5kOLPb8nluUsRd29V0JhzgAYguyyAygpcV3EmfJfoPrGfPRKgr3gXi9YeZCKfiQCxhrF9o
	47K/YLoNIUtqIBPr/Kh15JxFzmoyxO1Dho4YohenJuvyk9L8dQswAnNH4BrbnJxPOWRQMbnqY4/
	pwBx+gScidXP7E5RyN8qw+zdrp8EK
X-Received: by 2002:a05:620a:5408:20b0:949:a71b:ec68 with SMTP id af79cd13be357-94f0f41e562mr327448285a.3.1797526279442;
        Thu, 17 Dec 2026 08:51:19 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb7718fsm454219985a.29.2026.12.17.08.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:51:19 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 5/6] mm/memory-tiers: mark the access-time mode read
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261217124932.500509-14-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-5-25d5529aa0d6@gourry.net>
 <20261217124932.500509-14-joshua.hahnjy@gmail.com>
Date: Thu, 17 Dec 2026 11:51:18 -0500
Message-Id: <179752627825.2329398.1424373411132672183.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-17 05:25 -0800, Joshua Hahn wrote:
> > Use READ_ONCE() for the mode test and WRITE_ONCE() for the sysctl store.
> > The test needs a single mode value, not ordering against another field.
> > 
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/bug/linux-1857714f-15f3-4df1-94d1-d4bc147052ca
> > Fixes: 33024536bafd ("memory tiering: hot page selection with hint page fault latency")
> > Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> 
> Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> Not to be all "this isn't caused by your patch but I found
> another bug"... but  I did run into the same data race in
> folio_can_map_prot_numa() with the same value changed: 0x3 -> 0x1
> warning as well. Maybe we can fold that into here as well?
> 

I'll see about adding another patch if i can reproduce, unless you
already have one?

Thanks!

-- 
Gregory Price (Meta) <gourry@gourry.net>
