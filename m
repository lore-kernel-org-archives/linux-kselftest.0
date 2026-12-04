Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796405874;
	b=Nke2mZ6VzNyxN6BrMPPvEA3zNZMvTkJbfVPjMt+WcW8RzA7KFAHdsLDGXhShP8yQics1
	 laQHXU401PnzB5SAy1UIMGe5pHzznwiImTugwYmzsKXyrmNMwL3KQgfr2CzL4dOPeV0JO
	 JJOEzq5qN+eKr9E0XPYF/DAAyy4oRztbDBuWjyKCZ/bZoIQObJdoh+RdYswPzb+b/HoQo
	 GfALEbe2aLfUZqZyNy/VOzqUKf7TBU3IghOMCPQsZhebAlu27YGx4/WhqC/C355CYtN3q
	 MRTF00ePml2C4eLW1pPTs0nyF92hO9fBya9mytPVKurm3rXwHyFg0khgVlHCXk7cvPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3QXGc086xcmIWcd3tqFZv++RaGuJibjb1p/Zh6nCp6o=;
	b=jGNWqVcZ5wmgXMKZnn5cc/R9uYdXWCh+se477l1vaox74aStOYBTp7VsYYh84yR3wcoC
	 oht37hz6nwBqjeEj9J8X8vBW0oXxqCkhO4ePgsA4Jmth/kuN9Vpj6ZNn/1f//q8wEwaAc
	 Bo2uoQmmjeN/Qcxh55kSMw+68X2xOLBsoqlckPBgewlJ9c9vYSP//SJepH3FU+nRUP1C+
	 Xi+469Pn0CGE7RF6FTVlkGS53VS5SJjuH1PtPY6LV+QEjCTe/Dnpm1eZRYEpXTLzB/aiz
	 sh1mprOc60OhH/Z4K4J128p9ddIW0QIK8tHus5W5U06Q+fqebiD7jM3pZO8uKQMmzbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="KOBo/rz0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396FB606A32C
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 17:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 396FB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KOBo/rz0
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6860f867so65675e9.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 09:37:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796405872; cv=none;
        d=google.com; s=arc-20260327;
        b=WGlwfagy47LQ13Hv49f1k/4/77f/HE5Tt4qo5i22KWmYr/5IvPlIrNfctQnMuN3Q51
         ynVR/609VXAwmqjSZ/91MyQO1vCYSCycZx3t/BlXzyJ2J+TIQKApvNtVCgBQGrZhhxIx
         O51rjyb09IyOZXumnMSOqSqJYOVkBv8ir1McABsS9AvixM5ADr8Zig9EcFrT3SDJLRXd
         hPmn1wAz38Rxn9Bi5B+BqhLqipLlXbSXNUPW6XO1gqPQsCyKrZu+oY8DpjRxblD65f79
         FifwvGjSq/lTrVqhMgs+dn/CfHZtQhQlj6L2HRzSCq1S0Cag/PmLnh+dDm9xw/HnBXhA
         V0DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3QXGc086xcmIWcd3tqFZv++RaGuJibjb1p/Zh6nCp6o=;
        fh=bBM3cD3Y9j+bqyCSy9h9M0reX4Hx+c4q9UvMJhSQkds=;
        b=qmLvkpGtqx5IrsF8pRkxQpjjFloVLNKNcRxYoGcrWKK5kX+8ysgMN99DWer7tcOTOS
         JWLfH3ezZ9ZeOcHsHbn6mlraCzAMFtw0pkDmokzKWBqH5LXjdD3sIuqQre11PYhuk1sU
         xndaZbGBFlk54L5WC7bxN30sHAup2X6eE82muoMoS03B9NAciulurBUZM7K3Nsgi304r
         CV6Z2XjO4/ZihAGFC0epHOgYdZf67ycn+S0qaYmooxOzJSfTwDgSt67JcXF0MvPpPPFy
         qZslLCFG1SDb8XN+yxWMARIn336MrbB67DQflDb9VBopPHETSdfp4ObHe87zOS40WRRy
         gRVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796405872; x=1797010672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3QXGc086xcmIWcd3tqFZv++RaGuJibjb1p/Zh6nCp6o=;
        b=KOBo/rz025ybslZ6P2+L6xd9Qv1U2ba7Sqx2Il6v2fzEb5htz2mpdij8wV7qqXG0cn
         fzaLUYzEF71/CRoyQAqzmpVhLs/Gy73cg28mv/WV1kPu3VYdjN5BXrwluBBHhBtcsLax
         R9hA2HG7qNPBVx1npN3InhxnRMUihzNg3tso1NU5A+oMxmg2AQrPT06RG9evkWas0E6W
         1N5a4jQyc0YkA+h91a13GjD7MXnlQYqj3jdG4oU8MZYbdzUQiaeyN6wEMZQsFfZNAjtQ
         Uw8hQKFNTJE7HZVEJsemmpUnjbmztpbZT3YP7+vh9JvxY6YZrZzv/4OobvG2Tp/z/Nd0
         cvLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405872; x=1797010672;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3QXGc086xcmIWcd3tqFZv++RaGuJibjb1p/Zh6nCp6o=;
        b=JylOqudFVBNwtsX47YLXraU4iu6TsXdRmDtsDD4B3VQKhX3/VjpZGh3vVNcN0xQkyT
         tyuqcYdmDlQeqIq62w7gngycxbmyQMjdqNHxa4TD0zzsIM2pQUrQgjG7xxux3L7hUik6
         CeGPbKtv1R1SbMNkuza4L17n3jsTF72pl/HwiR67PdBwjveuYa/q1pa30tz7kbaRGAV3
         x9hPFfqTjDe71Pexz/dHTGs/FnJO3R+3Nm27qyiNRe+voPEBGMu0EOR7yjSFc7K2OPPl
         TO9s50ip6/5Gv7uKOorg8x6YNSd+4QsIaRZ3DwiHAgMlqkzibTdN/GB6pMGDYQeIURFw
         ojNQ==
X-Forwarded-Encrypted: i=1; AL+hErF/axRyjlw6i7GOvWSwo3xRyWDceDXd4y0dI3m6MYYyscCxV97m0iFbYoVEIYU5BPPiYOuoYpPDjTuM5eFMLVQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jOMnqNXwL0RWvQI7jevj8C8/KhhxMw9cDO2gQsFh99IYSiAVg
	RtAly7SWaX9o9vcSdKmOYGpPeH3/CC575D0z+15y2G182b8fPrNfafPOH0sZZ3Ak06kY48Iv5bk
	SslDU0deJ6pKI8wDY2ATVIPmT+G9BKrKxeNvGoQWa
X-Gm-Gg: AZFdTZe00yxWXcf3AJ3nzvuE5mJ1Pmf7qR4eD/Bb6gPDCV4u4ZV4L2h1pe3I5Ngpt5t
	MBxBgvuraGSTi/qodCq4SoatYRMSW7T8zdscetWMGvgo0gItEQNpfCotk8/lYi8QEYMq/gbQ/S1
	oKr0T1Ejsob/r9n3CzqAhLGAeO35VBaK1ItP9A09iyNhOiq1YjRXgkBApk5qusv6HS1TdBKUwf2
	jvOyzG6EHhyhfSgTP34ir+21pm+2yFSwBcYFfj1d9gRDnzGBDLlKiQBSc3yHPnhgpeAlrtdjCjI
	ipFfC5xhb6Pf0QDXi4EdFeBvg+rqbre3MMwVpLlS6rPsCTZY4i/U4vmEoWs+ksvxzDdoEZg758m
	2M6ei0wwzOzIw+w16PMS32O9BA2rJq5CWHfAsmA5EDguFk6pdRNXXLwlU6eEUaVhDMDcdNw==
X-Received: by 2002:a05:600c:214e:b0:4a1:eb02:37c with SMTP id
 5b1f17b1804b1-4bbf1093384mr36425e9.6.1796405871973; Fri, 04 Dec 2026 09:37:51
 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-feat-udmabuf-huge-pfnmap-v3-0-144cc7a48f09@linux.dev> <20261201-feat-udmabuf-huge-pfnmap-v3-2-144cc7a48f09@linux.dev>
In-Reply-To: <20261201-feat-udmabuf-huge-pfnmap-v3-2-144cc7a48f09@linux.dev>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Fri, 4 Dec 2026 09:37:40 -0800
X-Gm-Features: Aa3M54rW6Wkj9awabJLrJNoWuV0idq6c3P_N2gvv_WQk9gXGHdkFaQZotn0RGos
Message-ID: <CABdmKX1wU79BVY8+YUYY2rJMwitxUzqtnLLdGzT0MNWSk33_dw@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] udmabuf: map huge page backed ranges with PMDs
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Gerd Hoffmann <kraxel@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Shuah Khan <shuah@kernel.org>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Philip Yang <Philip.Yang@amd.com>, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Natalie Vock <nat@pixelcluster.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:16=E2=80=AFAM Qiliang Yuan <qiliang.yuan@linux.dev=
> wrote:
>
> QEMU and crosvm hand guest memory to the host renderer and display as
> udmabufs for virtio-gpu blob resources. The guest memory is a memfd that
> is often backed by 2 MiB huge pages, and the host process mmap()s the
> dma-buf to access it with the CPU.
>
> udmabuf maps every page with its own PTE: the first fault inserts a PFN
> for each 4 KiB page of the whole VMA. Mapping and touching 4 GiB this way
> takes over 200 ms and a million PTEs, although the memory behind it is
> 2048 huge pages.
>
> Add a ->huge_fault() handler that maps a PMD-sized range with one PMD whe=
n
> it is backed by an aligned run of contiguous PFNs, and falls back to PTEs
> otherwise. Limit the pre-mapping on a fault to the PMD-sized range of the
> fault, so that it stays within one page table and never covers a range th=
at
> is mapped with a PMD. Buffers backed by 4 KiB pages now take a fault for
> each PMD-sized range rather than one for the whole VMA, about 1.5 us each=
,
> or under 1 ms per GiB. The THP settings in sysfs don't apply to VM_PFNMAP
> mappings, so only MADV_NOHUGEPAGE and PR_SET_THP_DISABLE stop the PMD
> mappings.
>
> This depends on the series "mm: fix races between huge and non-huge
> faults in PFN mappings", which keeps a PTE fault that races with a PMD
> fault on the same range, after THP was disabled, from hitting a
> VM_BUG_ON or failing with VM_FAULT_OOM.
>
> Mapping a udmabuf over a memfd filled with data and reading a byte of
> each 4 KiB page through the mapping, base and patched kernels alternating
> over 6 rounds of 5 runs (7 runs for shmem 4K), median of the per-round
> medians and range in parentheses; nothp marks a task with
> PR_SET_THP_DISABLE set:
>
>   backing         size         before (ms)         after (ms)   change
>   hugetlb         256M    12.7 (12.6-13.9)      0.9 (0.9-0.9)     -93%
>   hugetlb           1G    50.5 (50.5-50.9)      3.7 (3.6-3.7)     -93%
>   hugetlb           4G       201 (201-202)   13.8 (13.5-13.9)     -93%
>   hugetlb           8G       402 (402-403)   26.8 (26.3-27.0)     -93%
>   shmem THP         1G    50.6 (50.6-50.8)      3.7 (3.6-3.7)     -93%
>   shmem THP         4G       201 (199-203)   13.7 (13.3-13.8)     -93%
>   shmem 4K          1G    50.5 (50.0-50.6)   51.4 (51.2-52.1)      +2%
>   shmem 4K nothp    1G    50.5 (50.2-50.7)   51.4 (51.1-51.5)      +2%
>   shmem 4K          4G       202 (201-202)      204 (204-205)      +1%
>
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>  drivers/dma-buf/udmabuf.c | 73 +++++++++++++++++++++++++++++++++++++++++=
++----
>  1 file changed, 68 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
> index 018937435356e..dd98d5a1b69fc 100644
> --- a/drivers/dma-buf/udmabuf.c
> +++ b/drivers/dma-buf/udmabuf.c
> @@ -44,12 +44,67 @@ struct udmabuf {
>         struct miscdevice *device;
>  };
>
> +#ifdef CONFIG_ARCH_SUPPORTS_HUGE_PFNMAP

I think you can switch both guards to CONFIG_ARCH_SUPPORTS_PMD_PFNMAP
and drop the if (!IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP)) below.
(That's also what the DRM helper does in drm_gem_shmem_helper.c.)

> +/*
> + * Return whether the PMD-sized range of @vma at @addr is backed by one =
aligned
> + * run of contiguous PFNs, which can then be mapped with a single PMD.
> + */
> +static bool udmabuf_pmd_mappable(struct vm_area_struct *vma, unsigned lo=
ng addr,
> +                                unsigned long *pfn)
> +{
> +       struct udmabuf *ubuf =3D vma->vm_private_data;
> +       const pgoff_t nr =3D PMD_SIZE >> PAGE_SHIFT;
> +       unsigned long first;
> +       pgoff_t pgoff, i;
> +
> +       if (!IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP))
> +               return false;
> +
> +       if (!IS_ALIGNED(addr, PMD_SIZE) || addr < vma->vm_start ||
> +           vma->vm_end - addr < PMD_SIZE)
> +               return false;
> +
> +       pgoff =3D vma->vm_pgoff + ((addr - vma->vm_start) >> PAGE_SHIFT);

You can use linear_page_index(vma, addr) here and below in udmabuf_vm_fault=
().

> +       if (pgoff >=3D ubuf->pagecount || ubuf->pagecount - pgoff < nr)
> +               return false;
> +
> +       first =3D page_to_pfn(ubuf->pages[pgoff]);
> +       if (!IS_ALIGNED(first, nr))
> +               return false;
> +
> +       for (i =3D 1; i < nr; i++) {
> +               if (page_to_pfn(ubuf->pages[pgoff + i]) !=3D first + i)
> +                       return false;
> +       }
> +
> +       *pfn =3D first;
> +       return true;
> +}
> +
> +/*
> + * The THP settings in /sys/kernel/mm/transparent_hugepage/ don't apply =
to
> + * VM_PFNMAP mappings, so this is called even when THP is set to "never"=
.
> + * Only MADV_NOHUGEPAGE or PR_SET_THP_DISABLE keep it from being called.
> + */
> +static vm_fault_t udmabuf_vm_huge_fault(struct vm_fault *vmf,
> +                                       unsigned int order)
> +{
> +       unsigned long pfn;
> +
> +       if (order !=3D PMD_ORDER ||
> +           !udmabuf_pmd_mappable(vmf->vma, vmf->address & PMD_MASK, &pfn=
))
> +               return VM_FAULT_FALLBACK;
> +
> +       return vmf_insert_pfn_pmd(vmf, pfn, vmf->flags & FAULT_FLAG_WRITE=
);
> +}
> +#endif
> +
>  static vm_fault_t udmabuf_vm_fault(struct vm_fault *vmf)
>  {
>         struct vm_area_struct *vma =3D vmf->vma;
>         struct udmabuf *ubuf =3D vma->vm_private_data;
>         pgoff_t pgoff =3D vmf->pgoff;
> -       unsigned long addr, pfn;
> +       unsigned long addr, end, pfn;
>         vm_fault_t ret;
>
>         if (pgoff >=3D ubuf->pagecount)
> @@ -61,11 +116,16 @@ static vm_fault_t udmabuf_vm_fault(struct vm_fault *=
vmf)
>         if (ret & VM_FAULT_ERROR)
>                 return ret;
>
> -       /* pre fault */
> -       pgoff =3D vma->vm_pgoff;
> -       addr =3D vma->vm_start;
> +       /*
> +        * Pre-fault the rest of the PMD-sized range of the fault. Stayin=
g
> +        * within its page table keeps the walk off the ranges that
> +        * udmabuf_vm_huge_fault() maps with a PMD.
> +        */
> +       addr =3D max(vma->vm_start, vmf->address & PMD_MASK);
> +       end =3D pmd_addr_end(vmf->address, vma->vm_end);
> +       pgoff =3D vma->vm_pgoff + ((addr - vma->vm_start) >> PAGE_SHIFT);

I saw your reply to sashiko. Kind of too bad we can't use
pte_table_clamped_end(vmf->address, vma->vm_end) (commit 169169e26ab4)
here yet since drm-misc-next is based on 7.4-rc2 and doesn't have it
yet. I guess we have to wait on Lorenzo's series anyway.

> -       for (; addr < vma->vm_end; pgoff++, addr +=3D PAGE_SIZE) {
> +       for (; addr < end; pgoff++, addr +=3D PAGE_SIZE) {
>                 if (addr =3D=3D vmf->address)
>                         continue;
>
> @@ -89,6 +149,9 @@ static vm_fault_t udmabuf_vm_fault(struct vm_fault *vm=
f)
>
>  static const struct vm_operations_struct udmabuf_vm_ops =3D {
>         .fault =3D udmabuf_vm_fault,
> +#ifdef CONFIG_ARCH_SUPPORTS_HUGE_PFNMAP
> +       .huge_fault =3D udmabuf_vm_huge_fault,
> +#endif
>  };
>
>  static int mmap_udmabuf(struct dma_buf *buf, struct vm_area_struct *vma)
>
> --
> 2.43.0
>
