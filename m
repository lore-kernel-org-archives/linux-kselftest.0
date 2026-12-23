Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047412;
	b=ibbXa9fyhW0334fha6gprfZ2zUIMAMcJIbtBwuBxNiExjx161so9wgx/MLeyzfF4nljX
	 4tOcBz9jAkzQyas00yyyYvhXGndnrep5+aXaJL/UGi/+dtdAA8nIquMUcazJApr3+W+0G
	 3cHKybiy40DElNxwBTv+No9ZSvbnj1UJSEv693EQ/3yfbasn4DhuDBtt8w6OBFy/9wbqv
	 Svddd8SMby0CZvc+lfN45H/EPKIoodqfz3mapd0y1iHEA9mRyq2zirWAiE2lkBlUlo0hP
	 BLgZCSOZkuuRyxKq/GDJPlOiFTb3Nko1F/s3eIU1VFo4KEFUkUR+8zSZZVoTdr+vPIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047412;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IphrknYYIvyqXv90Ue15k4Jk3zDS6/VfCb8GW93DS1s=;
	b=rEB4xDEyfP6C+RqAEBkA3vk//MHfWcEyJQ962bjkSPtxEYQEJ7wkYJm+YhECaBlmA6VM
	 z7pU4BiJuOxXEi7tFGyNsu2Zi+PVFqexkre3bP8UBGqPVNbbAPnbfY3t0/iD3daUm8ark
	 znU/ASVHfFs08mwsP/t0l4++GHP21IRkN/07UhKX9UWzWl4zoPSpAQcR7IsInutyfTmnO
	 FPy0tINSfVJcQDYcuIp/dwS0sNLAssv+GcCTE0/Abjye6/zcHYerf/fG0pz9IPHNnIA7W
	 vB+lJFQtrDjMKvUcpbAaU1H17a7C3H/69tLSHvHcIb/bW4GOry1lm466nJjh5KTcaew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJEIviKU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3158606A31A
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 17:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJEIviKU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74F881F008B5
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 17:36:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798047412;
	bh=IphrknYYIvyqXv90Ue15k4Jk3zDS6/VfCb8GW93DS1s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CJEIviKUZuYMp0Da99R5apEaAqRqqRDkUoij766ga2QHmzNUBl1SFFofJlhOEeSOF
	 WO5cZXyKjav/jvSP3+gCq6BFz+QfFqOxDNFQe9KSz6N+9xkK90PNx8t9GXdfg4MwA2
	 aCOdfALs0jyPyU3aGUfOzLiSFbBKDMqW1KX7HT7ykk70CJMtmO/qW1cAP2anyvmWrC
	 Gcrxe4wj8iTGaM7UBzB5pO0wywZJL/LNqfh4W0Y+cOgGHtuvn6GSd4dFTOjfPOktM1
	 46+lVMAXKaruPzmwNcnIIVSl7S8bFsEoHTt+h3oNzT7PSmldeJrMo3fZEm5zve2rM5
	 lBJlsjez51/Kw==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5235be7be9so265533366b.2
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 09:36:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEgB7d1jD+zZTsNUI9bIHa3I1OrckDWQnxZtYPQrjuV1XfsdWYVFJ6QMKMXCuX32R7aNbv/xjNJPFGQXutH+Cg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcVX5k6HqBMcTOc8x96a30FMK7vDiTDJ9UsMDZdrDFqyrSWJOy
	b7/qPcN9/BwYX5+pA2Mk91Ojaqm3N1rNTYy4EGC2d/jGSjeOsGUQOpfplhnBZ0p2nZPr5wjKtSu
	2Pgs+FmG9II0VJ7lsHEmWuYeghWWUlEM=
X-Received: by 2002:a17:907:d312:b0:c51:8c15:7eba with SMTP id
 a640c23a62f3a-c59ea801d97mr431211666b.16.1798047411328; Wed, 23 Dec 2026
 09:36:51 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com> <20261223-zswap-max-recheck-v1-2-4303ee403756@samsung.com>
In-Reply-To: <20261223-zswap-max-recheck-v1-2-4303ee403756@samsung.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 23 Dec 2026 09:36:38 -0800
X-Gmail-Original-Message-ID: <CAO9r8zO1yE_P8qTEngHMz4TnJm_sqyYhxFGsKG7xR0tmcMWK_g@mail.gmail.com>
X-Gm-Features: Aa3M54qQKBUcvjZ8a2zDLgqYVBRMOcD8IhKuyWIYJg3TAJ4xy01vg91H3T4DW24
Message-ID: <CAO9r8zO1yE_P8qTEngHMz4TnJm_sqyYhxFGsKG7xR0tmcMWK_g@mail.gmail.com>
Subject: Re: [PATCH 2/2] selftests/cgroup: test memory.zswap.max with THP swapout
To: daejun7.park@samsung.com, Nhat Pham <nphamcs@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Tejun Heo <tj@kernel.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <shuah@kernel.org>, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, Joanne Koong <joannelkoong@gmail.com>, 
	=?UTF-8?Q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>, 
	Hao Jia <jiahao.kernel@gmail.com>, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, pdaejun@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 6:36=E2=80=AFAM Daejun Park via B4 Relay
<devnull+daejun7.park.samsung.com@kernel.org> wrote:
>
> From: Daejun Park <daejun7.park@samsung.com>
>
> Swap out 64 THPs from a cgroup with memory.zswap.max set to 1M. Fail if
> memory.zswap.current ends more than four THPs above the limit. One is
> for a store that starts below the limit, the others are for concurrent
> reclaimers such as kswapd.

I love more tests but I am not sure if this is a good one to have, it
seems a bit arbitrary. Zswap limit enforcing has never been super
strict, and it seems like we are setting an arbitrary acceptable range
here (four THPs). There might be a better way to do it, I didn't look
too closely.

That being said, I haven't been keeping up with zswap selftests, I
will happily leave that to Nhat :P

>
> Without "mm: zswap: check memory.zswap.max again after writeback", usage
> reaches 17.3M with 2M THPs.
>
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>
> ---
>  tools/testing/selftests/cgroup/test_zswap.c | 134 ++++++++++++++++++++++=
++++++
>  1 file changed, 134 insertions(+)
>
> diff --git a/tools/testing/selftests/cgroup/test_zswap.c b/tools/testing/=
selftests/cgroup/test_zswap.c
> index 751cb2286610..b123928ae0a7 100644
> --- a/tools/testing/selftests/cgroup/test_zswap.c
> +++ b/tools/testing/selftests/cgroup/test_zswap.c
> @@ -22,6 +22,7 @@ static int page_size;
>  #define PATH_ZSWAP_ENABLED "/sys/module/zswap/parameters/enabled"
>  #define PATH_ZSWAP_SHRINKER_ENABLED "/sys/module/zswap/parameters/shrink=
er_enabled"
>  #define PATH_ZSWAP_STORED_PAGES "/sys/kernel/debug/zswap/stored_pages"
> +#define PATH_THP_PMD_SIZE "/sys/kernel/mm/transparent_hugepage/hpage_pmd=
_size"
>
>  static int read_int(const char *path, size_t *value)
>  {
> @@ -559,6 +560,138 @@ static int test_no_invasive_cgroup_shrink(const cha=
r *root)
>         return ret;
>  }
>
> +#define ZSWAP_MAX_NR_THPS 64
> +#define ZSWAP_MAX_LIMIT MB(1)
> +
> +static int zswap_max_thp_child(const char *cgroup, void *arg)
> +{
> +       size_t pmd_size =3D *(size_t *)arg;
> +       size_t size =3D pmd_size * ZSWAP_MAX_NR_THPS;
> +       s64 usage, zswpout, swapped, split, limit =3D ZSWAP_MAX_LIMIT;
> +       char buf[BUF_SIZE], *map, *mem, *p;
> +       size_t thp =3D 0;
> +
> +       map =3D mmap(NULL, size + pmd_size, PROT_READ | PROT_WRITE,
> +                  MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> +       if (map =3D=3D MAP_FAILED)
> +               return KSFT_FAIL;
> +       mem =3D (char *)(((uintptr_t)map + pmd_size - 1) & ~(pmd_size - 1=
));
> +       if (madvise(mem, size, MADV_HUGEPAGE)) {
> +               ksft_print_msg("MADV_HUGEPAGE failed\n");
> +               return KSFT_SKIP;
> +       }
> +
> +       /* Half of each page is random, so that it takes space in zswap *=
/
> +       for (size_t off =3D 0; off < size; off +=3D page_size)
> +               for (int i =3D 0; i < page_size / 2; i +=3D 256)
> +                       if (getrandom(&mem[off + i], 256, 0) !=3D 256)
> +                               return KSFT_FAIL;
> +
> +       /*
> +        * Small pages can write back the whole excess, so all of the mem=
ory has
> +        * to be THPs. Read smaps_rollup, because memory.stat can lag beh=
ind.
> +        */
> +       if (proc_read_text(0, false, "smaps_rollup", buf, sizeof(buf)) < =
0) {
> +               ksft_print_msg("cannot read smaps_rollup\n");
> +               return KSFT_SKIP;
> +       }
> +       p =3D strstr(buf, "AnonHugePages:");
> +       if (p)
> +               thp =3D strtoul(p + strlen("AnonHugePages:"), NULL, 10) *=
 1024;
> +       if (thp < size) {
> +               ksft_print_msg("not all of the memory is in THPs\n");
> +               return KSFT_SKIP;
> +       }
> +
> +       /* Reclaim may stop early while writeback is in flight, so try ag=
ain */
> +       for (int i =3D 0; i < 10; i++)
> +               if (cg_write_numeric(cgroup, "memory.reclaim", size) !=3D=
 -EAGAIN)
> +                       break;
> +
> +       zswpout =3D get_zswpout(cgroup);
> +       if (zswpout < 0)
> +               return KSFT_FAIL;
> +       if (!zswpout) {
> +               ksft_print_msg("nothing was stored in zswap, is there fre=
e swap?\n");
> +               return KSFT_SKIP;
> +       }
> +
> +       /*
> +        * A store that starts below the limit can exceed it by one THP. =
Allow
> +        * three more for concurrent reclaimers such as kswapd.
> +        */
> +       usage =3D cg_read_s64(cgroup, "memory.zswap.current");
> +       if (usage < 0 || usage > limit + 4 * (s64)pmd_size) {
> +               ksft_print_msg("zswap usage is %" PRId64 " with a limit o=
f %" PRId64 "\n",
> +                              usage, limit);
> +               return KSFT_FAIL;
> +       }
> +
> +       /* The excess adds up over many THPs, so a few of them prove noth=
ing */
> +       swapped =3D cg_read_s64(cgroup, "memory.swap.current");
> +       if (swapped < 0)
> +               return KSFT_FAIL;
> +       if (swapped < (s64)size / 2) {
> +               ksft_print_msg("not enough memory was swapped out\n");
> +               return KSFT_SKIP;
> +       }
> +
> +       /*
> +        * The pages of even one split THP can write back the whole exces=
s,
> +        * so a pass proves nothing.
> +        */
> +       split =3D cg_read_key_s64(cgroup, "memory.stat", "thp_swpout_fall=
back");
> +       if (split < 0)
> +               return KSFT_FAIL;
> +       if (split) {
> +               ksft_print_msg("THPs were split on swapout\n");
> +               return KSFT_SKIP;
> +       }
> +       if (zswap_shrinker_enabled()) {
> +               ksft_print_msg("the zswap shrinker can hide a limit overr=
un\n");
> +               return KSFT_SKIP;
> +       }
> +       return KSFT_PASS;
> +}
> +
> +/*
> + * Check that zswap usage stays near memory.zswap.max when THPs are swap=
ped out.
> + * Each THP adds more entries than one round of writeback can remove, wh=
ich is
> + * SWAP_CLUSTER_MAX (32) per node.
> + */
> +static int test_zswap_max_thp(const char *root)
> +{
> +       int ret =3D KSFT_FAIL;
> +       char *test_group;
> +       size_t pmd_size;
> +
> +       /* Larger THPs would need gigabytes of memory and swap */
> +       if (read_int(PATH_THP_PMD_SIZE, &pmd_size) || pmd_size > MB(2) ||
> +           pmd_size / page_size <=3D 32) {
> +               ksft_print_msg("no THPs of a suitable size\n");
> +               return KSFT_SKIP;
> +       }
> +       if (cg_read_strcmp(root, "memory.zswap.writeback", "1")) {
> +               ksft_print_msg("zswap writeback is disabled\n");
> +               return KSFT_SKIP;
> +       }
> +
> +       test_group =3D cg_name(root, "zswap_max_thp_test");
> +       if (!test_group)
> +               return KSFT_FAIL;
> +       if (cg_create(test_group))
> +               goto out;
> +       /* Reclaim can start while the child fills its memory */
> +       if (cg_write_numeric(test_group, "memory.zswap.max", ZSWAP_MAX_LI=
MIT))
> +               goto out;
> +
> +       ret =3D cg_run(test_group, zswap_max_thp_child, &pmd_size);
> +out:
> +       cg_destroy(test_group);
> +       free(test_group);
> +       return ret;
> +}
> +
>  struct no_kmem_bypass_child_args {
>         size_t target_alloc_bytes;
>         size_t child_allocated;
> @@ -837,6 +970,7 @@ struct zswap_test {
>         T(test_no_kmem_bypass),
>         T(test_no_invasive_cgroup_shrink),
>         T(test_zswap_incompressible),
> +       T(test_zswap_max_thp),
>  };
>  #undef T
>
>
> --
> 2.43.0
>
>
