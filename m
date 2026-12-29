Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567741;
	b=DNi0DonbYTHqbmtqowVOv8OPtAABwMuR6+4zFMaIz1pfQ2RxH2xxNAu0HjBK7TfHsAcs
	 G53A1RmCVwet/oUWny0v+s2Xo5FChAvopOcDNp1P/61PqBkgNGQxKmGK0aKCHrbkVab4b
	 kK1fPMmeLqqOgxXhDx0uQCXTi7gfZEKjdtYWj4Y+qyJD6LL5Accm0Rw0Z6/57+4o92+8h
	 GH1CMm8UO2NukCKjxviJzET1zIdeIESS8i2wXwwYsYFxdbN0iE46iGSIfS3K/zrojB9zR
	 us6SE5uo8rG7i963ps2MxcO8oF39hqTPqKjdojJ1OaMyZUIv5T96i6LWtONvdBXJTOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567741;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1jeqYOYys2HbScvlIxcBF4k5+MkMLde0tNZ9GH4wtEo=;
	b=Rxc2sF+pFNWj3zdM3DRysRgNapvyUgjEg40ajC9lDSUowo4wAUFn7Ayc+huONuGY9B2W
	 OLaANfxP1F8sOPXPrbsIHeXIJ+iG+XC4LcXGBuDO80R2kQszHpG0UrknWkdgTZ8pF/bew
	 AQ5/yl26wz5d4KSCAEWQzd6M60xPjHGHgrTNIikeBuTxrXXentv8vBNkwIHRIYD1kDRTs
	 Vik3DrylhKFutCME+95cgEW6nDYVXzgVMyCPGHn3Vz2T8HtHfgqhqEyuJCcYM6x3ap0JT
	 EJ+ezNmTLal+VZJV9UqDd/8EAKDnsnrVZJ8vhgkxny6IlvBPS9UBn141Rlqh9Ov1h2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aU0+OErg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0B8606A682;
	Tue, 29 Dec 2026 18:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aU0+OErg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55801F008B0;
	Tue, 29 Dec 2026 18:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567741;
	bh=1jeqYOYys2HbScvlIxcBF4k5+MkMLde0tNZ9GH4wtEo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=aU0+OErg+KQpVVUe7v9bEPQmmhgbwLg0eNJi3HZxmrWDoMgH1QfWYuKWonir1XLMc
	 lY70y1sWMquO/JCoNEORpgfx0F5KDGblMQlfCFhXqAjQCoWUAO/vvgYSDSZZ8ffZr8
	 h+MZ1fFq7ofKQznW+3Hq5DH15XWN0S3Xsht0UKRbUdYw1l+QPzp5VlpZzt0Hw4145T
	 CwP+fuUjIN6wEH8ZzQvUstCuworm3S771eGmA1NCq+IXlLIQgwm/gHHrWzptt52OKS
	 tB1RgbMx3NGokZdMtuKs5F8m85zsr1iLCYsDG1LkZhxUiGLkrhGxow9LYA5fsPDEav
	 psNVmWYophMpw==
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
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Rob Herring <robh@kernel.org>, 
 Saravana Kannan <saravanak@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 x86@kernel.org, liveupdate@lists.linux.dev, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>, 
 sashiko-bot@kernel.org
In-Reply-To: <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
Date: Tue, 29 Dec 2026 13:08:49 -0500
Message-Id: <179856772924.942462.14275840306563670068.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6480; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=Cyh1puzfzAfU8d9FXaSeZMjIJLG/5ioCLERADgj3rCM=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrM/czvH4ZdqDSnn6Ap0Lt1U4UFVgccTaPvfyEU
 uedKJpevYaJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazP3MwAKCRC7dyhM23N6
 3vNTD/4jJZddP1KGk7GaGRbGdTdyLezTQI5KPQ2pZ89YqvxO3Tv/DwOUTWJAIa6TileY243pFgO
 B+OChLbWTnTR2/wxMmX8KGp5OqfSImX91xlB7hDvF25qes/fbBNlHHojfyW9S3Zshh4QU1qbIbq
 jRGfnVWWr9zqrDkGIjSFnajeyc+lcsF+UNxfxlllBCNV69TFzHjub6ygeB5p807ef07MTgv01j/
 otB7rpql6rBSvJbJmfb+S6ShEmxV4CUSF9UWK4zNwmuPk8zJZBiTLTxVrgcvOa6UzyBI0HKMhRQ
 jH1jGUhCilHD5deCAflUfwmc9w5PNiLbbsYrAVhiL4PZ1/MxlHJFb/k2ozpd4kSlcg4BwKUEgH4
 xGLhcWIdKXzE9ohPPWix1pWc8NJn7O0WYHztSI/AUyhPyJE5gRQE5M/faunAPmFdARykRdRNzkA
 cfomUwkZB6acpW9LW5Tk7NmP0VainC3KMF1IVpOoV6I7skNf1ahH7koHRK7S5oM2mIbtLCgrmJ4
 gS6uxM4W0mk6DX92C8+yEy5xJGbiglcrrVr1/szsbIGRAHeDFDy8wxJaEL6pz2L8TOoGl4lfvq1
 5VC89kanT0A1FwgDiW+oS5DoiXlomGMg4Nl1Nix+LQiTcupRmAqb8PR5AdSUE3Rn06DkWNICDK8
 ifHCJW9KWnR6STA==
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
> handover and reserved the preserved memory. LUO reports the outcome of
> restoring sessions separately.
> 
> The state starts as "none". kho_populate() sets it to "failed" as soon
> as it is called, and kho_memory_init() only sets it to "revived" once
> the preserved memory has been reserved, so the error paths in between
> don't need to touch it.
> 
> early_init_dt_check_kho() and add_kho() can also give up on a handover
> before they call kho_populate(), so they set it to "failed" themselves.
> For example, after a kexec from v7.3 an arm64 kernel finds
> linux,kho-scratch in the device tree instead of linux,kho-bootmem.
> 
> KHO has no sysfs directory yet, so this adds /sys/kernel/kho in its own
> file, kho_sysfs.c. kho_init() sets it up before checking whether KHO is
> enabled, because a rejected handover still needs to be reported even if
> it is disabled.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/ABI/testing/sysfs-kernel-kho    | 11 +++++
>  .../ABI/testing/sysfs-kernel-liveupdate       |  3 ++
>  Documentation/admin-guide/mm/kho.rst          |  8 +++
>  MAINTAINERS                                   |  1 +
>  arch/x86/kernel/setup.c                       |  1 +
>  drivers/of/fdt.c                              |  4 +-
>  include/linux/kexec_handover.h                |  3 ++
>  kernel/liveupdate/Makefile                    |  1 +
>  kernel/liveupdate/kho_core.c                  | 25 ++++++++++
>  kernel/liveupdate/kho_internal.h              | 14 ++++++
>  kernel/liveupdate/kho_sysfs.c                 | 49 +++++++++++++++++++
>  11 files changed, 119 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
>  create mode 100644 kernel/liveupdate/kho_sysfs.c
>
> diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
> new file mode 100644
> index 000000000000..a535a394ef44
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-kernel-kho
> @@ -0,0 +1,11 @@
> +What:		/sys/kernel/kho/incoming/state
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Status of the incoming KHO handover:
> +
> +		- "none": No handover was passed to this kernel.
> +		- "revived": The kernel accepted the handover and reserved
> +		  the preserved memory.
> +		- "failed": The kernel rejected the handover.
> +Users:		system monitoring
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> index 63ad884ab34f..26f27c94990b 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -19,6 +19,9 @@ Description:	read only
>  		- "deserialized": The sessions can be retrieved.
>  		- "failed": Deserialization failed. Opening /dev/liveupdate
>  		  returns -EIO.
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
> diff --git a/arch/x86/kernel/setup.c b/arch/x86/kernel/setup.c
> index 19fc8e1714e6..248f8f616954 100644
> --- a/arch/x86/kernel/setup.c
> +++ b/arch/x86/kernel/setup.c
> @@ -469,6 +469,7 @@ static void __init add_kho(u64 phys_addr, u32 data_len)
>  	if (!kho) {
>  		pr_warn("setup: failed to memremap kho data (0x%llx, 0x%llx)\n",
>  			addr, size);
> +		kho_set_incoming_failed();
>  		return;
>  	}
>  
> diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
> index ecc923102622..7dadaf44833f 100644
> --- a/drivers/of/fdt.c
> +++ b/drivers/of/fdt.c
> @@ -939,8 +939,10 @@ static void __init early_init_dt_check_kho(void)
>  		return;
>  
>  	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
> -				      &bootmem_start, &bootmem_size))
> +				      &bootmem_start, &bootmem_size)) {
> +		kho_set_incoming_failed();
>  		return;
> +	}
>  
>  	kho_populate(fdt_start, fdt_size, bootmem_start, bootmem_size);
>  }

Let's make this a bit more defensive. Only skip setting "failed" when
both "linux,kho-fdt" and "linux,kho-bootmem" are absent:

    if (!of_get_flat_dt_prop(node, "linux,kho-fdt", NULL) &&
        !of_get_flat_dt_prop(node, "linux,kho-bootmem", NULL))
        return;

    if (!of_flat_dt_get_addr_size(node, "linux,kho-fdt",
                      &fdt_start, &fdt_size))
        goto set_failed;

    if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
                      &bootmem_start, &bootmem_size))
        goto set_failed;

    kho_populate(fdt_start, fdt_size, bootmem_start, bootmem_size);
    return;

set_failed:
    kho_set_incoming_failed();

-- 
Pasha

