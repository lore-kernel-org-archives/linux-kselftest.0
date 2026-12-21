Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873823;
	b=YS/HyrxCuFqfWvKLiGIVuOTpBVgJk8kiv5MnCXjabocsCk0++ODJrbk28iaUGKWlXJYg
	 /JdETdjhq4JWdL31dRvp4S05n3Vunf0nxEfZJBkirVZPqPgmy4XELi98bBHeC37iXjUfM
	 ft1iRt0zMNsA7uEWMubiklLVXZkvZ+KA+HdrTIPEhI3kMkHfiG6NwVIEnHiqWxgi4DdWc
	 OOk+shC0chrP/Ht7BQGzKLpXzBTWvQlm1PAOtbGt7u8nH7FzTyIzsIL5u57EvqJFvG+3D
	 o15ErAF6d3FJAYGHTTshIgeTrBVwKuWSLTxucsld9RCLUnxrCYJuL04FgijvUyQkFgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873823;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bwsbFPLRYQV5sTPpOc9IR/MvIN4xFcWRbn/wYWpT6jw=;
	b=g/IG8itZh81yerpS2bZ4wsH9eDqDVCfPlXB1chdRuq4JTu59OzYi1nAKo1AjRyikhTBR
	 cnhdq8CqB6S0s5Li0A8zv4Tlts0Bq4VcIA9QNLLVy83nlZBsZajaxsq1j7x1LHE4oFKS5
	 kCMJj93UJiugBGPr7+trVc6DZjojOxO5LfH8j+mDEBqz2Cdlr2yxbvKZ8IS7hIp1B55RZ
	 in5fxU46ZDw4P9kMTpVSnmzZEa6Lf443v8rL1BaMpGk6RKs+paK1zVwxTRwT4YXAewgMu
	 1nV+iATNdj2vxfIwAmSlaUmcjU7nWXJHFCMulY4LeR2go8GdF8j1Wu1ru4Mmi4olH8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=baOqtyWG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B6F6084264;
	Mon, 21 Dec 2026 17:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=baOqtyWG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FD471F000DC;
	Mon, 21 Dec 2026 17:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797873822;
	bh=bwsbFPLRYQV5sTPpOc9IR/MvIN4xFcWRbn/wYWpT6jw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=baOqtyWGwDqDdQkrYthW9VD8AXyMUZ1yjzPdPPjrb1dBQt/zqb8QNAF4zWVO0+MQo
	 qItyxP+HD+xrP2qXKVrfF2r2nqGPPL/A0K6jszvIUuocnaezLmrGjvvTNCJhLjbczg
	 cRhQAUwPSXZZhkV334sKNruf5F510AE59PylC0X4=
Date: Mon, 21 Dec 2026 09:23:42 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Kurt Lin <lylin1023@gmail.com>, David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Shuah Khan
 <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, Oscar Salvador
 <osalvador@suse.de>, Mina Almasry <almasrymina@google.com>,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/mm: add a C version of
 charge_reserved_hugetlb.sh
Message-Id: <20261221092342.2c50746d1784ce44c67979bd@linux-foundation.org>
In-Reply-To: <aylGobRm00YAyHTP@kernel.org>
References: <20261219172300.1922581-1-lylin1023@gmail.com>
	<aylGobRm00YAyHTP@kernel.org>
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

On Mon, 21 Dec 2026 17:32:49 +0200 Mike Rapoport <rppt@kernel.org> wrote:

> On Sun, Dec 20, 2026 at 01:22:59AM +0800, Kurt Lin wrote:
> > charge_reserved_hugetlb.sh takes about a minute to run, which is too
> > slow for a selftest [1].  In the same virtme-ng guest,
> > "charge_reserved_hugetlb.sh -cgroup-v2" takes 62 s, while
> > "hugetlb_cgroup -cgroup-v2" takes about 0.6 s.
> > 
> > Add hugetlb_cgroup.c as a fast C version of charge_reserved_hugetlb.sh
> > under tools/testing/selftests/mm/, wired into Makefile (reusing
> > tools/testing/selftests/cgroup/lib/ via libcgroup.mk and
> > tools/lib/mm/hugepage_settings.h) and run_vmtests.sh.
> 
> I like the idea of rewriting the test in C.
> I still didn't review the tests itself, just one comment how about it's
> addition to run_vmtests.sh:
> 
> > diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
> > index 973cb715b326..bbe7094b9b0a 100755
> > --- a/tools/testing/selftests/mm/run_vmtests.sh
> > +++ b/tools/testing/selftests/mm/run_vmtests.sh
> > @@ -318,6 +318,7 @@ CATEGORY="mremap" run_test ./mremap_test
> >  
> >  CATEGORY="hugetlb" run_test ./thuge-gen
> >  CATEGORY="hugetlb" run_test ./charge_reserved_hugetlb.sh -cgroup-v2
> > +CATEGORY="hugetlb" run_test ./hugetlb_cgroup -cgroup-v2
> 
> Do we need still need to run both versions here?

I suggested that.  Keep the old version in place until the new version
is up and running.  Then zap the old version.

I've having trouble parsing Kurt's timing data but it looks like the
new version only takes 1-3 seconds.


