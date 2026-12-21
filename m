Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867175;
	b=RPWsBzwRbZAm43TR8rlMAn25FoktjI61DE5tQHfA53ySYuhW3Gxq+0tbWCkyIkj6V1IB
	 /1lt5TLgiYscgWOxcUFVdtzX2ylKQS9wNaaAIeMzpuoStE5WtnKixEqcdRoalIoFNEUP3
	 /H4DLllXDyhqkjEPCVP0HKj2lAUQlDeJ81rHa+dhPqcss08OPZQswQcomzlZu7N9Xs6pO
	 iCWCdhZaYYurN363AGItZ+IoVpCPhZFbYLqtUk2+xDeVl9fftOfr9v7LKMKqn+fowML97
	 23L7CxNFHLQ0KjQzEJFV6I16A8bKDpUbDu31sMJuUH//AHpHQYoxq/X1fOw9IzBMW7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867175;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=H1OWpCqYajrJ9NMsefk66EyT1VmiO25pOjhEyE+kei8=;
	b=z6XqbcTBVgmPzpZR9aZXXNkbPNYA7Ua//zOry0dZ7UDfDto2xFB1nzxGhMxVs1JWDBTg
	 QQRO8moWGBCdvmgyydV+cK8/VW1Ld02YVx0Cy3DSdym25ZAUWYREC/q2j57UG9Dlf50UV
	 QGPhVVqePmtdFoP8PgbHTWwDW1t4sr4E4uOhd63XmiVO+Fdhnu4X9V/6jrdhFDnaejW1y
	 N2l6vGCGl4N6xOPIEF0jLe1JzgzHl/2YhU1pMRl7gGfZAz7Ng1RTdW3BMCjTTLErm7G+R
	 DlTydgzYxjsHQiqZsqueMYlSSiNgFPO+vk2ZaJQeyABQdO1fTxUh8EtZ1yKKi+T8nLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7sH3GYY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3373F606A687;
	Mon, 21 Dec 2026 15:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7sH3GYY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED91A1F000D9;
	Mon, 21 Dec 2026 15:32:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867174;
	bh=H1OWpCqYajrJ9NMsefk66EyT1VmiO25pOjhEyE+kei8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R7sH3GYYYr5BH40ujECc4evy0Xpv+9xNNU5bbYKKa7GFFw3bHnaycr4juaWghCzlp
	 +FIYja3/8nwBZIDyTqxk+ICra9xrRQ1llCsBgKO11yvZyakYQYUXBQ6KJjaDrO4K0h
	 w0RMMFWJ65ux9P6sWAnDSMEgvV3yv+IdMy0j/gqzAEmY0X+4zXLF9ag8H/F1Iv2omp
	 DG96TiN6tGcrsS+vIK8WCjWqlFwKTgRr3FmZsvfxFrYAoCUlGYaFSVKa4932XFR4ps
	 qDkinx6ViCTdP1hXCo8dAUyYe0VPEoifWgMW8Y6RokuKetVz8+Y2N1KBToVFNUYS6u
	 CBgeh6NkpDXIA==
Date: Mon, 21 Dec 2026 17:32:49 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Kurt Lin <lylin1023@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Mina Almasry <almasrymina@google.com>, linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/mm: add a C version of
 charge_reserved_hugetlb.sh
Message-ID: <aylGobRm00YAyHTP@kernel.org>
References: <20261219172300.1922581-1-lylin1023@gmail.com>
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
In-Reply-To: <20261219172300.1922581-1-lylin1023@gmail.com>

On Sun, Dec 20, 2026 at 01:22:59AM +0800, Kurt Lin wrote:
> charge_reserved_hugetlb.sh takes about a minute to run, which is too
> slow for a selftest [1].  In the same virtme-ng guest,
> "charge_reserved_hugetlb.sh -cgroup-v2" takes 62 s, while
> "hugetlb_cgroup -cgroup-v2" takes about 0.6 s.
> 
> Add hugetlb_cgroup.c as a fast C version of charge_reserved_hugetlb.sh
> under tools/testing/selftests/mm/, wired into Makefile (reusing
> tools/testing/selftests/cgroup/lib/ via libcgroup.mk and
> tools/lib/mm/hugepage_settings.h) and run_vmtests.sh.

I like the idea of rewriting the test in C.
I still didn't review the tests itself, just one comment how about it's
addition to run_vmtests.sh:

> diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
> index 973cb715b326..bbe7094b9b0a 100755
> --- a/tools/testing/selftests/mm/run_vmtests.sh
> +++ b/tools/testing/selftests/mm/run_vmtests.sh
> @@ -318,6 +318,7 @@ CATEGORY="mremap" run_test ./mremap_test
>  
>  CATEGORY="hugetlb" run_test ./thuge-gen
>  CATEGORY="hugetlb" run_test ./charge_reserved_hugetlb.sh -cgroup-v2
> +CATEGORY="hugetlb" run_test ./hugetlb_cgroup -cgroup-v2

Do we need still need to run both versions here?

>  CATEGORY="hugetlb" run_test ./hugetlb_reparenting_test.sh -cgroup-v2
>  
>  if $RUN_DESTRUCTIVE; then
> 
> base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
> -- 
> 2.56.1
> 

-- 
Sincerely yours,
Mike.
