Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622684;
	b=aSrDorCxV9JzCdIdcwhtAEvg71GoYrwccU1jcXd+N4+N9Kr/ZWeyazbPT6aUsYC518SU
	 h3qUqFKBAuqJ+hPdpLnde8nZ1BmRlhdSf6vY372tTT9DT3yCtttZfJULXfCkMRyWD6G9f
	 zsH4RqEkZnxTeIvvhgaoVIX9RwfBGyGWzfJaoMDEXHyEuSJ00yW9rzIOTS6sHyxqn4tGG
	 vuWFVPwF4AMPVy6Z/Hg3couVE/dZwvnZXnAJAhNmwreBnVRjX6EnJ2SI7ZuwKTkWnrYms
	 ibK7CVPrVshWynWc6JpI55UUhDWmsj3VuduX5jHH9vgZBKldcJhZ0eG6yUKSMZmzfDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622684;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=N8SIpegJ5+Hr73cIxXYG2dqAkBBe+ffcIRxweAc9BIY=;
	b=PSc/Ic/SraucKBIkGuj82xCEXsjOR1u/rcHr/MK5kMJej/Q4zfmoLIdk9LVsOAu5zubm
	 E7vaqJh8ZENgjY6lZdBAHbHnZCtHGIsecqIVe+7PuwJFEqStiw9LWlHdi+MrM3oROkXzC
	 KCgb2Tk9pz0HP6p0myDlEbzgVQWHSbIkhf0IZ2jaeDbpKFhkxMU6aQEjn2gYY5nUrN2Uu
	 4+zNt9f5/bghvIQvqpcbbQF2NZYR5vedwHzJ1Lq+cT5iequTm9kmQnlltVs2tGVfyQRGb
	 b9gew48ij7uhXAGWiPc/Y+nsf5cvJ54A7YEaTtl1ryORX3dYge7lzIc412K3AP9RmQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SdiQJcSO;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="fKAzd/k7";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423DE606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 09:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 423DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SdiQJcSO;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fKAzd/k7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622682;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=N8SIpegJ5+Hr73cIxXYG2dqAkBBe+ffcIRxweAc9BIY=;
	b=SdiQJcSObSWrsptZMthVF/+5bu+Rc1gDDEtxHVFQ7JvqUgS4fQw6O59HoLXf4AewJRxw4Q
	vG8EYGHALGOSCbLjqQbRQlgtoP6rRhYgHVHjb12pM7SPeb0Oou3jI1Q5oY32REq5NE7Hev
	CUsjjRKOiHNbkkH0ESX5NjD+D1PiSnk=
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-626-tevvtWHwMdqdiaT2mroM0Q-1; Wed, 30 Dec 2026 09:24:40 +0000
X-MC-Unique: tevvtWHwMdqdiaT2mroM0Q-1
X-Mimecast-MFC-AGG-ID: tevvtWHwMdqdiaT2mroM0Q_1798622679
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so5290179a12.1
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 01:24:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798622679; x=1799227479; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N8SIpegJ5+Hr73cIxXYG2dqAkBBe+ffcIRxweAc9BIY=;
        b=fKAzd/k7mjqV8FRanL9WlSFe8bZhtb5gWmDum5DpGy49bl13PTFXd7B2tN0LjlY1vZ
         iX9PohIFeOvcL8ORZUWcWDixBS9zO27xWFMTPJxVQe5p39uuy5CppGE92JkT5z4UWFFr
         DXFbwEFDBEc+w+eU0zWr+WzdGTfUTgfRAmmfTcQAkH8RxsuKG4cl5YEvDmURt02eFVXX
         6gtKXQPvnWHsJihwBvKqmCVSXCykouKxEgiPKjaVmYxl3mCN2cpozIels93agao+qVB+
         de5zoy9xmNdMOStw/bBSjS0zcOBTm4Et1PmcZJBHBtMUDlDSSeT+PX/NuTwadarG8GL5
         NDlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622679; x=1799227479;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N8SIpegJ5+Hr73cIxXYG2dqAkBBe+ffcIRxweAc9BIY=;
        b=LvasSZTnOUCWiU4l4yQ1rN1vY9U0DvQeAWi6Ahsd7yDUl/G4T1wBWZpOLIHG0gdCrt
         oumdEvdWDbW4WMjFaD4BlctD6ijDiSh7F7NOebEuVUGhLewMviMzfyh58oOl0zDSV9TV
         p4TNBNnkijF+vdugMD4eDXa8KtUxApvOoGx27jstjNf5CSrtJx7edFxnSAkH/dnmyAe2
         G6zijkU0AGhLFxTIEWEE+23LlYo9ih7fcpVa2i61OotifbM4+DY9gXgAVFSYCLxlqko0
         akl9wt7MUsF7cQCoA+ZAPUQjkiZ5hV2+pdx13g9dIOJfP9+t3fp0cGltGJSONKKksXeC
         +i2Q==
X-Forwarded-Encrypted: i=1; AL+hErFKTUZH96KtxcIP6uyckYsmzCsX+dF50310TSaNgaqGY1QYNDEno5aMF/H3VHEFigyFPw8EuNXIiIi8jWtbkEk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC7Poge7gjSydHfVxUFfZrgKcLYVmDDHVXTBYYpFRayaWOPZAR
	17FRAnYiQWEm9Dxn/aKjt/dDOKwTsDxi4HV5O64k7EyTFgZQaMfihQm5ZofGXKUXacAklipH5wC
	MohC16HeCm1tC4ZvED630SOwxRhy9qGVuKR814sQD6Gi1ZSBzcfgSxE1tf0X/mWuwp/fXJQ==
X-Gm-Gg: AZFdTZeNUEk339RSUB0jk6FGZcM49LnsT1CogNjXIpU3+y+ubUwE2ttsFx9kX5xalDh
	zRJEvRus9QKE7KoASL11fFKJeUh1ScLSpfxlOpb82x/f2FmFqDFIvsiFb4YAB2LSpNYz7OKNxyP
	gme8/xIUXK8Ri77CkUKc0iDrQ4hXXPtBWLEXHZro/t1XUMhgiZxDcqeSwdlkdShmI6u7Xn+0vWg
	P3ygKpDNx5KqZuegOSiuIa3ijFQCE6eaQRUDvlbMz6m9u0CaCYEXjwVaiD+j3b23xKa2gsrSucT
	W59sHDnK+bBXYtZgEuxkiT+XoQOj/PaXgFkUCxwzYSyefKYvGvyko+2wJokRaBN3dvukQtDY19s
	O7nTOzkg4r8204s8uYEdyP53olSj0jYJxwBr6+e3+f+QQtUTivknVduXrKXa25z8Oclv/busc7f
	zOnF3HP6z13D/jNr82s9jf42owcovW+3NyDBiltaV9tic84qLUDaTVdYc=
X-Received: by 2002:a05:6a00:4145:b0:8f2:37fa:dfa8 with SMTP id d2e1a72fcca58-8f274d70fd8mr20304939b3a.28.1798622679057;
        Wed, 30 Dec 2026 01:24:39 -0800 (PST)
X-Received: by 2002:a05:6a00:4145:b0:8f2:37fa:dfa8 with SMTP id d2e1a72fcca58-8f274d70fd8mr20304923b3a.28.1798622678574;
        Wed, 30 Dec 2026 01:24:38 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm24420348b3a.9.2026.12.30.01.24.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:24:37 -0800 (PST)
Message-ID: <93342f1f-40df-4753-9142-1a7cec41f52a@redhat.com>
Date: Wed, 30 Dec 2026 14:54:28 +0530
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/8] kho: report how much handover memory is preserved
 and restored
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <b13d64e9d2c55417555c52a0a08a6ff9c390b785.1798561164.git.chris@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <b13d64e9d2c55417555c52a0a08a6ff9c390b785.1798561164.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 29/12/26 9:50 pm, Chris Down wrote:
> Most memory the previous kernel preserved stays reserved until its user
> restores it through KHO, either to use it again or to free it. If
> nothing does, it stays reserved for as long as the kernel runs. On a
> hypervisor host that can be gigabytes, but amusingly nothing really
> shows it reliably. The host simply has less memory than it should, which
> is not exactly obvious.
> 
> All preserved memory is reserved in kho_preserved_memory_reserve(), and
> everything restored through KHO goes through kho_restore_page(), so KHO
> can count both easily. Add preserved_size and restored_size, in bytes,
> to /sys/kernel/kho/incoming/.
> 
> For example, after a live update preserving a 64 MiB memfd:
> 
>                      preserved_size  restored_size
>     before retrieval       67403776           8192
>     after finish           67403776       67395584
> 
> The 8 KiB left are the incoming KHO FDT and LUO's FLB header.
> reserve_mem regions are also used in place, so only count them in
> preserved_size.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  Documentation/ABI/testing/sysfs-kernel-kho | 20 ++++++++++++++++++++
>  Documentation/admin-guide/mm/kho.rst       |  3 +++
>  kernel/liveupdate/kho_core.c               | 17 +++++++++++++++++
>  kernel/liveupdate/kho_internal.h           |  2 ++
>  kernel/liveupdate/kho_sysfs.c              | 16 ++++++++++++++++
>  5 files changed, 58 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
> index a535a394ef44..c2123859d3f8 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-kho
> +++ b/Documentation/ABI/testing/sysfs-kernel-kho
> @@ -9,3 +9,23 @@ Description:	read only
>  		  the preserved memory.
>  		- "failed": The kernel rejected the handover.
>  Users:		system monitoring
> +
> +What:		/sys/kernel/kho/incoming/preserved_size
> +What:		/sys/kernel/kho/incoming/restored_size
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Bytes preserved by the previous kernel and bytes restored
> +		through KHO, respectively. restored_size includes memory
> +		that was freed after it was restored.
> +
> +		Both are 0 if no handover was passed or it failed before
> +		any memory was reserved. If the handover failed while the
> +		preserved memory map was being walked, preserved_size
> +		counts the memory reserved before the failure, which stays
> +		reserved.
> +
> +		Memory that is used in place rather than restored, such
> +		as a reserve_mem region, is counted in preserved_size but
> +		never in restored_size.
> +Users:		system monitoring
> diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
> index 51ecf29599b8..d278d1372ed4 100644
> --- a/Documentation/admin-guide/mm/kho.rst
> +++ b/Documentation/admin-guide/mm/kho.rst
> @@ -100,6 +100,9 @@ sysfs Interfaces
>  ``/sys/kernel/kho/incoming/state``
>      Status of the incoming KHO handover.
>  
> +``/sys/kernel/kho/incoming/preserved_size`` and ``restored_size``
> +    Bytes preserved by the previous kernel and bytes restored through KHO.
> +
>  See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
>  
>  debugfs Interfaces
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 4031d6fd523a..75d03302908c 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -10,6 +10,7 @@
>  
>  #define pr_fmt(fmt) "KHO: " fmt
>  
> +#include <linux/atomic.h>
>  #include <linux/cleanup.h>
>  #include <linux/cma.h>
>  #include <linux/crash_dump.h>
> @@ -103,6 +104,8 @@ struct kho_in {
>  	char previous_release[__NEW_UTS_LEN + 1];
>  	u32 kexec_count;
>  	enum kho_incoming_state state;
> +	unsigned long preserved_pages;
> +	atomic_long_t restored_pages;
>  	struct kho_debugfs dbg;
>  	struct kho_radix_tree radix_tree;
>  };
> @@ -546,6 +549,7 @@ static struct page *kho_restore_page(phys_addr_t phys, bool is_folio,
>  		kho_init_pages(page, nr_pages);
>  
>  	adjust_managed_page_count(page, nr_pages);
> +	atomic_long_add(nr_pages, &kho_in.restored_pages);
>  	return page;
>  }
>  
> @@ -636,6 +640,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
>  	err = memblock_reserve(phys, sz);
>  	if (err)
>  		return err;
> +	kho_in.preserved_pages += 1UL << order;
>  
>  	err = memblock_reserved_mark_noinit(phys, sz);
>  	if (err)
> @@ -1789,6 +1794,18 @@ enum kho_incoming_state kho_in_state(void)
>  	return kho_in.state;
>  }
>  
> +unsigned long kho_in_preserved_size(void)
> +{
> +	return kho_in.preserved_pages << PAGE_SHIFT;
> +}
> +
> +unsigned long kho_in_restored_size(void)
> +{
> +	unsigned long pages = atomic_long_read(&kho_in.restored_pages);
> +
> +	return pages << PAGE_SHIFT;
> +}
> +
>  static void __init kho_in_kexec_metadata(void)
>  {
>  	struct kho_kexec_metadata *metadata;
> diff --git a/kernel/liveupdate/kho_internal.h b/kernel/liveupdate/kho_internal.h
> index 7ca0338cce4a..3502b76ff8ff 100644
> --- a/kernel/liveupdate/kho_internal.h
> +++ b/kernel/liveupdate/kho_internal.h
> @@ -29,6 +29,8 @@ enum kho_incoming_state {
>  };
>  
>  enum kho_incoming_state kho_in_state(void);
> +unsigned long kho_in_preserved_size(void);
> +unsigned long kho_in_restored_size(void);
>  
>  #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
>  void kho_debugfs_init(void);
> diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
> index ca6d17233117..3d41f87e9ff4 100644
> --- a/kernel/liveupdate/kho_sysfs.c
> +++ b/kernel/liveupdate/kho_sysfs.c
> @@ -22,8 +22,24 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
>  }
>  static struct kobj_attribute state_attr = __ATTR_RO(state);
>  
> +static ssize_t preserved_size_show(struct kobject *kobj,
> +				   struct kobj_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%lu\n", kho_in_preserved_size());
> +}
> +static struct kobj_attribute preserved_size_attr = __ATTR_RO(preserved_size);
> +
> +static ssize_t restored_size_show(struct kobject *kobj,
> +				  struct kobj_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%lu\n", kho_in_restored_size());
> +}
> +static struct kobj_attribute restored_size_attr = __ATTR_RO(restored_size);
> +
>  static struct attribute *incoming_attrs[] = {
>  	&state_attr.attr,
> +	&preserved_size_attr.attr,
> +	&restored_size_attr.attr,
>  	NULL
>  };
>  

-- 
Regards,
Mukesh Pilaniya

