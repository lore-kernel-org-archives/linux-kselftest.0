Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888957;
	b=BGaplM+i9HmM+WKtR4mT+cHdzrxArFZdQciza6DofCG0XPTJQmAduGNhRd8Na8VFUvC7
	 54NpkI4VgteTgUig2xfzxX2mmMNCR4qt1/RucpVHnzYwU1L6aBTSWxjycMS9H73jT5gVT
	 0Lr3sELwgLBh8Vc0TADZ5U7dyGIsS1b9ZPps4fd7g0/AlwJywB+uSCH+yrlYHrwrXNYbF
	 S4WIeNkRqEgYhIzz6CYzacXPpgI+Nrqy+vefm5LsIE4vuuOML+smNfWQbuZ2MgEppvMIO
	 EGh+WJU5gQu1fsunFw7ZIiPQ449SgsxP/aU+h8/e2pNCVh8B+eDpe6j5AOLLWgit3HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888957;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1so4Ytan77JbmOuoV4iMzPHoQld1I95dECtzbrGnq5I=;
	b=oPAYVBoYr7GEP5j0ZeCKWAlWhNRr7/OMDUNdaRzq1EB4cf6HVvt2nKs4yL/jXYDt5mlD
	 4uWE+fTtCl3OzahSWvTNWwJG3AA+ODWENxD3GFO6plrK0uhw8TcbfPCeXlXLPYVwPD62n
	 ehB9BK68NvS9KONfnAFilZUM9M5WMS2L/Rd61YqHQC+Ub847D9ZZv+Sb5YvAoCXADwzI4
	 xFzd6JfYcdsba8ZBi2OpLSReI39gEZYAdKOB/1cvL9TE1Yas1BfrfQVbmuRZ/J0ITMAjC
	 x20ltZZc+n1zz9khBVgDIWin/IrMO8/YzKBV4kftXT3Jqu7tr9j+N6OKTyniFR9a2XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9QLWWKc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED875606A6A4;
	Mon, 21 Dec 2026 21:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9QLWWKc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91BD81F008B4;
	Mon, 21 Dec 2026 21:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888956;
	bh=1so4Ytan77JbmOuoV4iMzPHoQld1I95dECtzbrGnq5I=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=M9QLWWKcTILD5emq5Auoo3fy6m22zTQah0xg6o28sjASEluth11T55tm8Jq6v9F8z
	 Lgaz6Lxq4HP7A4PXMhwv6GU2gpzM7Vztb1WmakdBieeJgCYf2IUBjFufsVfsoPoycF
	 WXUipI4+TeZWzGLaY0zss9pDhiM095KLFHDG363nASpT2yVvb/weJmZ/PtUv5qOenA
	 445hA0ZZMEi7mxO625YSeSepUOJgLtLespq2GTcPaI/mPNnedIvFVCFbIb2eHHL3Nt
	 Oq00T54B7L3nlF65pgpS+1eBwdvSaKXgz0ksRjl6E2BoiOyLVg0vrI/JvJfDfejMEa
	 sxttLgbwJxUCg==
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
Subject: Re: [PATCH v3 5/8] kho: expose handover status in sysfs
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, kernel-team@meta.com, 
 Breno Leitao <leitao@debian.org>, sashiko-bot@kernel.org
In-Reply-To: <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 16:35:44 -0500
Message-Id: <179788894484.2551658.13591868302091065676.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=9233; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=YG1OfPkrHOaSBQg9wzIkPuJTDQbYQPmDjWoKlA72kZ4=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZu0wElbMmxab+hlB9mj+12GkAVTOWNieiUPJ
 xww24ebNrKJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymbtAAKCRC7dyhM23N6
 3rR4EACuVYRUnOdtpIIVDs0AVddWy+aSW1pwjZ0U8IMTNy3RUP0YkgAevm+MXCqXOx9apm7Gl6B
 NoWE4cYA29tyMBnlh3G+zy+3XgjKPa4ar4+U5Cb++0U/VaBMNCdBklvNRr9fhY5vT1eCxmVL0Ov
 wh4AbbBCERK8P1XJMdvWKco5/pGyC09BO3+uXyZ1Y6vyNzx/47iOO7yQJkodND7Ct2bYzpIUdVg
 ShUktSt5ikPsLr4Xx+RrkjPAHbPip+UNW5xwWSTgbur3/6uzXPjyv3y4Dp0R+DUszoG34aifqwv
 njFIDbfJPl0dGczTiy4EJf446XStFlgX4WL60iVSVnSkyc/dlkxEimlu51mQCncpob9EmIQVHUr
 iUtiMur/VEeo/osVRFjk8YSsrfKQCqxmiE+QHH1VWPJ1sQaC9SCejIJBifiaRW2Hn4bFT1hczmm
 yoXND+y5qwwwcYLaTIzDxYn1MOMego6NG7Gc2HJkbHqHhrOKS1efZ7EL/G7bQ3S8xNAVEqmo3ZF
 r55iPE+h3Vh2jFmMBF9J0MZu0a1bmciR2gDUU9k74auUTYRtES6YP6uM5TxpNGLIqALAS1cuUem
 EsNm32gE/cTD/5uwwsmmPDjO57aGRhXVCkJGl4gP4b0ngx9uzcUmy3ezm+csYSmrAYU41/lboVG
 stRWIai+r/wpt+w==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> At Meta, our rollout needs to stop if the new kernel rejects the KHO
> handover. For example, if it doesn't recognise the handover FDT's
> compatible string, it can boot normally with all the preserved state
> lost. LUO's incoming/state reads "none", as on a cold boot. We log
> "disabling KHO revival", but our fleet collector reads procfs and sysfs
> and can't rely on kernel logs from every host.
> 
> Add /sys/kernel/kho/incoming/state so the collector can tell a rejected
> handover from an ordinary boot. "revived" means the kernel accepted the
> handover and completed the preserved memory map walk. LUO reports the
> outcome of restoring sessions separately.
> 
> The state starts as "none". kho_populate() sets it to "failed" as soon
> as it is called, and kho_memory_init() only sets it to "revived" once
> the preserved memory has been reserved, so the error paths in between
> don't need to touch it.
> 
> KHO has no sysfs directory yet, so this adds /sys/kernel/kho in its own
> file, kho_sysfs.c. It is set up separately from kho_init(), because
> kho_init() returns early when KHO is disabled, and a rejected handover
> still needs to be reported then.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/ABI/testing/sysfs-kernel-kho    | 11 ++++
>  .../ABI/testing/sysfs-kernel-liveupdate       |  3 ++
>  Documentation/admin-guide/mm/kho.rst          |  8 +++
>  MAINTAINERS                                   |  1 +
>  kernel/liveupdate/Makefile                    |  3 +-
>  kernel/liveupdate/kho_core.c                  | 16 ++++++
>  kernel/liveupdate/kho_internal.h              |  8 +++
>  kernel/liveupdate/kho_sysfs.c                 | 54 +++++++++++++++++++
>  8 files changed, 103 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
>  create mode 100644 kernel/liveupdate/kho_sysfs.c
>
> diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
> new file mode 100644
> index 000000000000..f485c8fd994a
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-kernel-kho
> @@ -0,0 +1,11 @@
> +What:		/sys/kernel/kho/incoming/state
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Status of the incoming KHO handover:
> +
> +		"none"     No handover was passed to this kernel.
> +		"revived"  The kernel accepted the handover and completed
> +		           the walk of its preserved memory map.

Sounds like we are spilling some implementation details, perhaps:

        - "revived": The kernel accepted the handover and reserved
          the preserved memory


> +		"failed"   The kernel rejected the handover.

Same htmldocs indentation issue as patch 2

> +Users:		system monitoring
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> index 1f9facc38bd8..886e8a8e155c 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -19,6 +19,9 @@ Description:	read only
>  		"deserialized"  The sessions can be retrieved.
>  		"failed"        Deserialization failed. Opening
>  		                /dev/liveupdate returns -EIO.
> +
> +		See /sys/kernel/kho/incoming/state for the status of
> +		the underlying KHO handover.
>  Users:		system monitoring
>  
>  What:		/sys/kernel/liveupdate/incoming/sessions/count
> diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
> index 2535606a0d27..51ecf29599b8 100644
> --- a/Documentation/admin-guide/mm/kho.rst
> +++ b/Documentation/admin-guide/mm/kho.rst
> @@ -94,6 +94,14 @@ At scale, correlating crashes to the previous kernel version enables
>  faster root cause analysis when issues only occur in specific kernel
>  transition scenarios.
>  
> +sysfs Interfaces
> +================
> +
> +``/sys/kernel/kho/incoming/state``
> +    Status of the incoming KHO handover.
> +
> +See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
> +
>  debugfs Interfaces
>  ==================
>  
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 875e1f32d5e7..7219e457b330 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14800,6 +14800,7 @@ L:	linux-mm@kvack.org
>  S:	Maintained
>  C:	irc://irc.oftc.net/liveupdate
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
> +F:	Documentation/ABI/testing/sysfs-kernel-kho
>  F:	Documentation/admin-guide/mm/kho.rst
>  F:	Documentation/core-api/kho/*
>  F:	drivers/of/kexec.c
> diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
> index 1db58ff72bfb..39e51344a373 100644
> --- a/kernel/liveupdate/Makefile
> +++ b/kernel/liveupdate/Makefile
> @@ -2,7 +2,8 @@
>  
>  kho-y :=								\
>  		kho_core.o					\
> -		kho_block.o
> +		kho_block.o					\
> +		kho_sysfs.o

kho-$(CONFIG_SYSFS) += kho_sysfs.o

>  
>  kho-$(CONFIG_KEXEC_HANDOVER_DEBUGFS) += kho_debugfs.o
>  
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 22e4d11052cc..064ad54c8e91 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -102,11 +102,13 @@ struct kho_in {
>  	phys_addr_t bootmem_phys;
>  	char previous_release[__NEW_UTS_LEN + 1];
>  	u32 kexec_count;
> +	enum kho_incoming_state state;
>  	struct kho_debugfs dbg;
>  	struct kho_radix_tree radix_tree;
>  };
>  
>  static struct kho_in kho_in = {
> +	.state = KHO_INCOMING_NONE,
>  };
>  
>  static const void *kho_get_fdt(void)
> @@ -1782,6 +1784,11 @@ static __init int kho_out_fdt_setup(void)
>  	return err;
>  }
>  
> +enum kho_incoming_state kho_in_state(void)
> +{
> +	return kho_in.state;
> +}
> +
>  static void __init kho_in_kexec_metadata(void)
>  {
>  	struct kho_kexec_metadata *metadata;
> @@ -2037,6 +2044,9 @@ void __init kho_memory_init(void)
>  
>  	if (is_kho_boot()) {
>  		kho_mem_retrieve();
> +		/* kho_mem_retrieve() drops the handover if it fails */
> +		if (is_kho_boot())
> +			kho_in.state = KHO_INCOMING_REVIVED;
>  		return;
>  	}
>  
> @@ -2058,6 +2068,12 @@ void __init kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
>  	bool populated = false;
>  	int err;
>  
> +	/*
> +	 * A handover was passed, so report it as failed until
> +	 * kho_memory_init() has reserved the preserved memory.
> +	 */
> +	kho_in.state = KHO_INCOMING_FAILED;

We also have: early_init_dt_check_kho() and add_kho() that can fail and 
leave state as "none", we should add a helper to set failed states there 
as well.

> +
>  	/* Validate the input FDT */
>  	fdt = early_memremap(fdt_phys, fdt_len);
>  	if (!fdt) {
> diff --git a/kernel/liveupdate/kho_internal.h b/kernel/liveupdate/kho_internal.h
> index 5c3cc7ad784b..e0eec4260d4d 100644
> --- a/kernel/liveupdate/kho_internal.h
> +++ b/kernel/liveupdate/kho_internal.h
> @@ -22,6 +22,14 @@ struct kho_debugfs {};
>  extern struct kho_bootmem *kho_bootmem;
>  extern unsigned int kho_bootmem_cnt;
>  
> +enum kho_incoming_state {
> +	KHO_INCOMING_NONE,
> +	KHO_INCOMING_REVIVED,
> +	KHO_INCOMING_FAILED,
> +};
> +
> +enum kho_incoming_state kho_in_state(void);
> +
>  #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
>  void kho_debugfs_init(void);
>  void kho_in_debugfs_init(struct kho_debugfs *dbg, const void *fdt);
> diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
> new file mode 100644
> index 000000000000..8b9a70f171af
> --- /dev/null
> +++ b/kernel/liveupdate/kho_sysfs.c
> @@ -0,0 +1,54 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * kho_sysfs.c - kexec handover sysfs interfaces
> + */
> +
> +#include <linux/init.h>
> +#include <linux/kobject.h>
> +#include <linux/sysfs.h>
> +#include "kho_internal.h"

Nit: IWYU, please include <linux/errno.h> for -ENOMEM.

> +
> +static const char * const kho_incoming_state_names[] = {
> +	[KHO_INCOMING_NONE]	= "none",
> +	[KHO_INCOMING_REVIVED]	= "revived",
> +	[KHO_INCOMING_FAILED]	= "failed",
> +};
> +
> +static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
> +			  char *buf)
> +{
> +	return sysfs_emit(buf, "%s\n", kho_incoming_state_names[kho_in_state()]);
> +}
> +static struct kobj_attribute state_attr = __ATTR_RO(state);
> +
> +static struct attribute *incoming_attrs[] = {
> +	&state_attr.attr,
> +	NULL
> +};
> +
> +static const struct attribute_group incoming_group = {
> +	.name	= "incoming",
> +	.attrs	= incoming_attrs,
> +};
> +
> +/*
> + * Set up separately from kho_init(), because kho_init() returns early
> + * when KHO is disabled, and a rejected handover still needs to be
> + * reported then.
> + */
> +static int __init kho_sysfs_init(void)
> +{
> +	struct kobject *kho_kobj;
> +	int err;
> +
> +	kho_kobj = kobject_create_and_add("kho", kernel_kobj);
> +	if (!kho_kobj)
> +		return -ENOMEM;
> +
> +	err = sysfs_create_group(kho_kobj, &incoming_group);
> +	if (err)
> +		kobject_put(kho_kobj);
> +
> +	return err;
> +}
> +late_initcall(kho_sysfs_init);

I would call from kho_init().

-- 
Pasha

