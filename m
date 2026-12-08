Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751981;
	b=omKBt6ZlGz/mImGoekvp2FGoHY6tzyHFJSzkQumOKkBui3ECFALD4Iz0W8Tz9qlUDDzP
	 FfkajROuSqUEfpCBIXW+ORzG6Vg6AXIduQ2WHtJwOFkugczNE8dS+ghG13BJqZklT5pQM
	 lb+70alfFe72FFUcYhqeuHevv1GVP87OPeqe3xCmyVy+59uj3prJtAxyKLn/hRIxdyvmB
	 +T12sJV17D1Xqqhrn7avuG1BMiBXXWndGJTn8TYVmAqa/EJRCR34dFfzHaNhfAeHJRsTJ
	 QCoKsViJCmnijdkYZe+CHT4WWRX1PhXiPaZGlNv/iCJLHfquLShIu8Ze1p3Q2j380eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751981;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-TUID;
	bh=xOVh8BebMV8aaIKYluSONLW8wyZix34KoSycGDqisAo=;
	b=pOy1/TGm6DjKXSSAFQQe6+opFPUs07yKd6Vgo8xB3sMercVgQroVg66cz5hEBGO8k2fG
	 fSL3G2e9f2MX4HJl+qSQVFBACDlse/R1+P/3yim1/S9BQBCAOi9zy2hnEXcDfvZASVqa4
	 e2MNc9dzGSa7/69Efeh1EIr8weh9RHbaUGK5VFRWswd84xKTeZ3MOhqD4hYudTt+lGaWV
	 E7WSGkUWdl2+9zG+iVF2gAPR/9qwwvUq4JLbBPohiCykPLcFJLqAsRoSLmeYBCjA6Z3aa
	 vGsV89W7MFfv5/fKXjjJgwlL2Sf2nvxXvpf00auWrNeAdVCILOoh6kqHcMkePBLcL1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APtUFop2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F6560A5BD0;
	Tue,  8 Dec 2026 17:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APtUFop2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A8F81F00A06;
	Tue,  8 Dec 2026 17:46:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751981;
	bh=xOVh8BebMV8aaIKYluSONLW8wyZix34KoSycGDqisAo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=APtUFop2QBZBiuURYnYGwS5WU9Kzlm3fiR/AePRUNfrSMTHF5DXR1+9UJiJ9235V5
	 ShjoUOVmmW/8T4ZWEVUB0UdRRhCo2eexed7TyY8jtCferGW7Nej/Rvw8Q8NAxye/g5
	 Fi1rAzQo3qaT2C3ppvRGXxyzJgfkEOvjlQFizQURJaYov9pFZVj7RlWx6M0C7SdKRg
	 K900B3Z+rnqX0Fxsn5L/3EN51yrQozBkKvyic0XYnwXiBNBKb4jcuVALSP+/lX3nPw
	 rZd1eX22uvcSPMWhqaepmkHMO5KZT8786XnxriSpPJ4K5ck4PGDOyohptzOfuXgpNX
	 RFUWr/E9aaByQ==
Date: Tue, 8 Dec 2026 19:46:14 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Peter Xu <peterx@redhat.com>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 4/4] selftests/mm: free the test context when
 uffd_test_ctx_init() fails
Message-ID: <w70kCZ1GO7HQGFn@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
 <20261203-fixes-uffd-sashiko-v2-4-308ce557a7b6@kernel.org>
 <20261205090949.5bae6070d8a30e7da4617535@linux-foundation.org>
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
In-Reply-To: <20261205090949.5bae6070d8a30e7da4617535@linux-foundation.org>
X-TUID: e1YFVg2xW1OM

On Sat, Dec 05, 2026 at 09:09:49AM -0800, Andrew Morton wrote:
> On Thu, 03 Dec 2026 19:15:24 +0200 "Mike Rapoport (Microsoft)" <rppt@kernel.org> wrote:
> 
> > uffd_test_ctx_init() returns on errors without unmapping the test areas
> > it has already allocated, and userfaultfd_open() leaves the userfaultfd
> > open when UFFDIO_API fails.
> 
> testbot hit a leak after fault-injecting an mmap failure.  How does
> this -fix look?

> --- a/tools/testing/selftests/mm/uffd-common.c~selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix
> +++ a/tools/testing/selftests/mm/uffd-common.c
> @@ -90,21 +90,29 @@ static int hugetlb_allocate_area(uffd_gl
>         void *area_alias = NULL;
>         char **alloc_area_alias;
>         int mem_fd = uffd_mem_fd_create(size * 2, true);
> +       int ret;
> 
>         *alloc_area = mmap(NULL, size, PROT_READ | PROT_WRITE,
>                            (gopts->map_shared ? MAP_SHARED : MAP_PRIVATE) |
>                            (is_src ? 0 : MAP_NORESERVE),
>                            mem_fd, offset);
>         if (*alloc_area == MAP_FAILED) {
> +               ret = -errno;
>                 *alloc_area = NULL;
> -               return -errno;
> +               close(mem_fd);
> +               return ret;
>         }
> 
>         if (gopts->map_shared) {
>                 area_alias = mmap(NULL, size, PROT_READ | PROT_WRITE,
>                                   MAP_SHARED, mem_fd, offset);
> -               if (area_alias == MAP_FAILED)
> -                       return -errno;
> +               if (area_alias == MAP_FAILED) {
> +                       ret = -errno;
> +                       munmap(*alloc_area, size);
> +                       *alloc_area = NULL;
> +                       close(mem_fd);
> +                       return ret;
> +               }
>         }

I'd prefer goto err_<cleanup> rather than cleaning up inside if (err):

diff --git a/tools/testing/selftests/mm/uffd-common.c b/tools/testing/selftests/mm/uffd-common.c
index 82af2b2964b23..6b4db5a1c588e 100644
--- a/tools/testing/selftests/mm/uffd-common.c
+++ b/tools/testing/selftests/mm/uffd-common.c
@@ -90,21 +90,24 @@ static int hugetlb_allocate_area(uffd_global_test_opts_t *gopts, void **alloc_ar
 	void *area_alias = NULL;
 	char **alloc_area_alias;
 	int mem_fd = uffd_mem_fd_create(size * 2, true);
+	int ret;
 
 	*alloc_area = mmap(NULL, size, PROT_READ | PROT_WRITE,
 			   (gopts->map_shared ? MAP_SHARED : MAP_PRIVATE) |
 			   (is_src ? 0 : MAP_NORESERVE),
 			   mem_fd, offset);
 	if (*alloc_area == MAP_FAILED) {
-		*alloc_area = NULL;
-		return -errno;
+		ret = -errno;
+		goto err_close;
 	}
 
 	if (gopts->map_shared) {
 		area_alias = mmap(NULL, size, PROT_READ | PROT_WRITE,
 				  MAP_SHARED, mem_fd, offset);
-		if (area_alias == MAP_FAILED)
-			return -errno;
+		if (area_alias == MAP_FAILED) {
+			ret = -errno;
+			goto err_unmap;
+		}
 	}
 
 	if (is_src) {
@@ -117,6 +120,13 @@ static int hugetlb_allocate_area(uffd_global_test_opts_t *gopts, void **alloc_ar
 
 	close(mem_fd);
 	return 0;
+
+err_unmap:
+	munmap(*alloc_area, size);
+err_close:
+	*alloc_area = NULL;
+	close(mem_fd);
+	return ret;
 }
 
 static void hugetlb_alias_mapping(uffd_global_test_opts_t *gopts, __u64 *start,
@@ -341,7 +351,7 @@ int uffd_test_ctx_init(uffd_global_test_opts_t *gopts, uint64_t features, const
 	if (ret) {
 		if (errmsg)
 			*errmsg = "memory allocation failed";
-		return ret;
+		goto err_unmap_src;
 	}
 
 	ret = uffd_test_ops->allocate_area(gopts, (void **) &gopts->area_dst, false);

-- 
Sincerely yours,
Mike.
