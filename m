Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627333;
	b=gBG140DLf1FbJ42Vx53l8hToYWiv2h367YLVCe7st1MUhm5gF7tfvHjxk+I90jSNVAqs
	 zonEj01qlhLKmFPSkuzXTpQAiDIF42+Qkz/6LPMUqk9Gbl8CtB/IZ65/BzlhOCNjCfctL
	 m71bIM2ZGqLgLUFJhqqeyrc73AXnXXL7y9EW0SBu52IjiBcjfP+oPZFJL5s8aO7dYig4o
	 i5ufYqbZZ8gTybLY6lLVP8ZzZ6D8fElfGZRZ3YgOGUMJWRuBgHAwd0MuIWgLPwzsNiTU6
	 /irvoPfMtovBsQj27qq2AoeHJCkCiKCeCSJFtTGifU4G+wqzX0ADK053fQygUBpzmHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627333;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IQpOu9Ze21EFVBwAIa4MfKzpg8XW8ZLpMo/ESbHghDo=;
	b=5n27sS1Wc7/ttnYEiKanlsT6WvySl5x0Ub+VjwzoHVx/ktBh8LKRPGUw7qMkISdD5Wdh
	 zdB5v3BUrKu5Eq7iaq/pxb6wvaJjE07Z6Ss9s3YzE5/UYI+BhKGv3x3/aMcL7ZFsJ92Vg
	 gRh3CSBlJcF2WQ0Y97M/tIcJf1qjEmOizWx13tKHFviJ4ANBn5EpuJPGqeIqA6+dfUHYH
	 2GmJ8W1LMcqqisq/gbvTMhI/TQlj1UhxO8mu2S00ioQt4OZoN7TFIWYjYmp/eO3BY11EU
	 YICy3+VRR45vwBqhQl8NjE7KUw7sxGiSDh8xO36kkN6Z3tpYRCiDDafak510Rf55bSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CckUeAS8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A4E606A32D;
	Fri, 18 Dec 2026 20:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CckUeAS8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9EC21F000DA;
	Fri, 18 Dec 2026 20:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797627333;
	bh=IQpOu9Ze21EFVBwAIa4MfKzpg8XW8ZLpMo/ESbHghDo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CckUeAS8l37H7CtmHztQQrk4vgcQtOnjrocGnQD2yKow6+rWvpkpDKtS/+6jRo1P+
	 GSz9CHCYkLvxJgjZz2ir0BKFtbd5sVdPOO41DW8GfwEMgv5hhzT1YztmSfbEplYdVB
	 zUuI7/XHjv921jaVSkvVMQtly6FoNi9veWT1hOd4=
Date: Fri, 18 Dec 2026 12:55:32 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Kurt Lin <lylin1023@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Shuah Khan
 <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, Sayali Patil
 <sayalip@linux.ibm.com>, Zi Yan <ziy@nvidia.com>, Song Hu
 <husong@kylinos.cn>, Li Wang <li.wang@linux.dev>, Guilherme Pinto Barros
 <bxrrosbusiness@gmail.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] selftests/mm: run all hugetlb cgroup reservation
 tests
Message-Id: <20261218125532.d90b9d06120efbfc33937988@linux-foundation.org>
In-Reply-To: <20261218193010.1244446-1-lylin1023@gmail.com>
References: <20261205003359.261a676af447f5e8d90ef790@linux-foundation.org>
	<20261218193010.1244446-1-lylin1023@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 19 Dec 2026 03:30:10 +0800 Kurt Lin <lylin1023@gmail.com> wrote:

> Hi Andrew,
> 
> On Sat, Dec 05, 2026 at 12:33:59AM -0800, Andrew Morton wrote:
> > I'll grab these 4 on the grounds that they take the situation from
> > "utterly awful" to merely "really bad", but tokenbot tells me that all
> > this functionality (plus the functionality which the script fails to
> > check) can be tested in about 1 second.
> 
> I'd like to take on rewriting charge_reserved_hugetlb.sh in C.

Cool.

> To keep review small and avoid mixing a rewrite with new assertions, I'm
> planning to split the work into two parts:
> 
> 1. A C replacement for the existing scenarios, removing
>    charge_reserved_hugetlb.sh and write_hugetlb_memory.sh. No sleeps or
>    polling: counters are checked right after each syscall, and SIGBUS is
>    observed via waitpid(). It covers cgroup v1 and v2 and each huge page
>    size with enough pages (growing the pool when needed, via
>    tools/lib/mm/hugepage_settings.h). v1 is skipped when the hugetlb
>    controller is in use on v2 and cannot be mounted.
>    write_to_hugetlbfs.c stays, as hugetlb_reparenting_test.sh still uses
>    it.

Sounds good.

> 2. Follow-up patches for documented behaviour the script doesn't check
>    (e.g. MAP_HUGETLB|MAP_SHARED|MAP_ANONYMOUS, SHM fault-limit SIGBUS,
>    shared memory staying charged to its first user after that task
>    exits, hierarchical limits, and the failcnt/events counters).

Ditto

> Two questions first:
> 
> - Keep it in tools/testing/selftests/mm/ with a small self-contained
>   v1/v2 cgroup helper, or reuse tools/testing/selftests/cgroup/lib/?

Let's keep it in selftests/mm - it's an mm selftest.

Can we use things tools/testing/selftests/cgroup/lib/ anyway?  Some
preparatory refactoring/moving might help in this.  If that doesn't
make sense then I'd say just duplicate some functionality - selftests
already does a lot of that :(

> - Is it okay to leave hugetlb_reparenting_test.sh alone for now and
>   handle it separately later?

Yup.

> Until this lands, the pgrep fixup [1] and Guilherme's /mnt/huge
> patch [2] still fix the script as it is.

I grabbed [2].

I have the [1] series parked while I scratch my head over all the
Sashiko things.

> If there are no objections, I'll go ahead with part 1 and post it once
> tested on cgroup v1 and v2 and multiple huge page sizes where
> available.

Cool.  I wonder it it makes sense to leave the existing test unaltered
while the new test is under development - that's harmless as long as
the new test isn't also horridly slow!  Then when everything's settled
we can zap the old test.


> [1] https://lore.kernel.org/all/20261213105029.4146866-1-lylin1023@gmail.com/
> [2] https://lore.kernel.org/all/20261208173952.565813-1-bxrrosbusiness@gmail.com/
> 
> Thanks,
> Kurt
