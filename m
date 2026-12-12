Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036979;
	b=WlUhexsPBo2fwZ7xzhSiaFW6eXRcde1nldZByUkivvwMEzQGVMkXQyPTKTGzSh8/1fAn
	 ckHNWotpvsYKJLlYzNzORmXFC9jnb9UnT40EYTRVfGuBEyxKIl8QK8xZW7Y+6kPCsn0mA
	 bdMX2enkHsVlmstlJiT09A+7M6ho55lkS9DPdREVuMHiWD1i40xmB+5s5Umre9Fn83/Wi
	 4v0RVS3svyRMHAcKfosxqdSfODv6kuBHbvX5PlsOer2kHID7i2HhG8GYpCtiUjmiKMwh1
	 VWAZE3IAVUmK4Mlv0RmKBLA3zbplPaWRptWKMBPg0vtzYbcGqFXHWpdV9pdCDr3IS6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CcavFM3FjX/6TIEJe/6s3wPoRP38gbF7T4C4wTvFMdo=;
	b=0E4p5OEuvp49r09OwojgWOa05RodEiEgRPLxsmEbcgzZp82hpTVQouRUW6Nk+7ZEJ/AI
	 Z4pT7OgBMxW1CLejXM7k0MOjSd7GXkmjUQc57/x+6rqrjb94EyecUyXM7HiTuU6E8G8nQ
	 FXA8qQt6eWZpJD8Ard70sSAWP+98+Jf0C897Ahh+/+ESd33CAG3W8O2lMWQokFLopryh6
	 BKjSgnBSzdVPEkVowE84lrM/4aydE3qWQHVfZU3UBIVPnTtHdZ2+QLQi6oxyWtysSEmP3
	 i+xueTmrfGWqb5ENG2yyHK0AGg8q/CljclfZ8Eycbal8o8Bq7oQ4vIZv3OEv40c6veA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mtCiALXB;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F377606A325
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 00:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F377606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mtCiALXB
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f048bc09d7so33615ad.0
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 16:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797036978; x=1797641778; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CcavFM3FjX/6TIEJe/6s3wPoRP38gbF7T4C4wTvFMdo=;
        b=mtCiALXBlZcCpKpG4oAUaRREY8ytdt/A7mNTK76Jx/cDRS9O3PEQqSZNRbGdC0x2h8
         7ciVUT7sqDSRY0XzhHViTCagxCRSuMcQt2NsGFNPmQdziCoM8cA7L9858AK9brQtNI5e
         6aAuqV1s05lhWjLbg9U5mQZVS7zjK+68RrEe7Qd7UF8aetc+YYYO6d6eU75kJtOhCbj6
         zi+BRjjHdBS3ASAbRapmLIq8Y/wkREwV9JKwh9F3KOaCLqt7ldswOsuQ+CzoYYuPCL+x
         0m8fWwGvDLsk2rtVq3e//jTOB4bdQHJf7avb0DlPy7Yf0Ff5UulBGoJmnPMd7LpRwrLe
         3pTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036978; x=1797641778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CcavFM3FjX/6TIEJe/6s3wPoRP38gbF7T4C4wTvFMdo=;
        b=irAfwJGgGRK58d2a2CjH2DY0HrzO51AXaCpNaNXcDywT65iMIIEQyIiHIgch05KX94
         we6EhBPUpDzlqISbpCoLfJBOPVfs32Wfm9y6Z97sJXilcqML/GrAVxDRKZf7k680yYW4
         IganV8ZAoYQnOaN2nM2cyZ8b/aIxVLyXc1I8dxAVtGThSoWfjoAnUeEC8+GgwLcXyUNT
         CIywzppoAQGmySaKisaG5axXZ8VDsfIx1PftvsX4mWm4FZiVVN94VoNdTjmZ/JgiMNW/
         q4hjYWoHKu4XHXLtOJRUyWkttuJ+VVuUjsBEnzpUq0wDpgvvcCcR5YMh9bTTpJMBf1in
         tslA==
X-Forwarded-Encrypted: i=1; AL+hErE5sWpPL+yteWOI76kDbUMhxEk7QFnAhmkOLmgsiDel/JuICCF2G3w2w7hAUOYqkHyBS3u6sJg6HVjHHzUlRoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5dvxcmwGQgVOLFj34/EaaBHQ+SrZ8hGBPg/86ZnjKaKdLMhqq
	288+vJiMhgPC6gZGRlkbFw95rfqrijkZ6mSK3Iq7jxlSQnevdduXze8XGpc8W2pYQA==
X-Gm-Gg: AZFdTZcA8drOYau4loQ/Yv77vB9iawPe5OOHmPSeAXPmQWvNS6Vdevu4EwWiA8hYLLA
	kUW1Mkuh0ghGTSYmroj+VdkmAjLkN5R1N7LSPv/cGZIlfR6LcoW8N7OA2Os97W9sc3/XcB/vnTL
	fBvkNoC6/GWLF4fgNcVu1iTAxHkLRnHQp/XY4tv5iwXKkVMCunA6hcUnjt0bU9kGI5CFupaM3F6
	8v9HWhfjvRkLhsukSkYyQa3czX9z73rqwpWklHLMXHhjSQd0+uUhbVnr/4+RydwhTtuUgG29REu
	eOlZ7e8KKQ6NTY8EJGrTxs0CIsQ0ucPrWHysPGJq3EuiwdgtENCpoJOvEZcafoAzNm5i0c1qdlX
	zWsKfgRNI3/tCgUi1xFtDVwXs7FPiiHi0j2HuaoV/EDSUmOpXXZIL2wbSfzMTTVEW09XHw6PpkS
	YdBjwQ0yW1FAbGJNIv4Vl5Vcw0RLhuuAeXv4T44C1gOBaSKzdo2OU6mkCm5aw6ADdZAoy8+W+JM
	p8NDvYrtX2BNM6SYZSBa+8OPkRuhr9MLLeVIidYogokdRq9RPelYu6SZsQwB7TtEBT9eYtnU1Dv
	1i6uNKxtQe4DhIgt+id65GPU2lceyzEF+DLlRKcIi1D80jRDPXMWB8Y1u8F717qzH4IBlRnNsUA
	UgmfPnS5KrBNf
X-Received: by 2002:a17:902:dad2:b0:2ea:1fa0:8068 with SMTP id d9443c01a7336-2f49b356a2bmr1303065ad.16.1797036977177;
        Fri, 11 Dec 2026 16:56:17 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c8b55esm2437138a12.22.2026.12.11.16.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:56:16 -0800 (PST)
Date: Fri, 11 Dec 2026 16:56:12 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, David Matlack <dmatlack@google.com>, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Raghavendra Rao Ananta <rananta@google.com>, 
	Simon Song <xinmengs@nvidia.com>, Matt Evans <matt@ozlabs.org>
Subject: Re: [PATCH v4 2/3] vfio: selftests: Add vfio_pci_find_mem_bar()
 helper
Message-ID: <20261212004547.GA1084876.vipinsh@google.com>
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-3-almasrymina@google.com>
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
In-Reply-To: <20261211190049.1029532-3-almasrymina@google.com>

On Fri, Dec 11, 2026 at 07:00:48PM +0000, Mina Almasry wrote:
> Add vfio_pci_find_mem_bar() to libvfio to locate a BAR (or range within
> a BAR) of at least min_size bytes that behaves like ordinary memory and
> can be safely read and written without device-specific side effects.
> 
> Detection is backed by a table of known devices, starting with QEMU's
> pci-testdev (1b36:0005) BAR 2 when configured with membar=<size> and
> membar-backed=on. To ensure a matched BAR is actually backed by real
> memory (e.g., catching pci-testdev configured without membar-backed=on
> instead of failing later in consumers), temporarily enable memory decode
> if needed, verify complementary pattern write/read-back while restoring
> the original value, and restore PCI_COMMAND afterward.
> 
> Suggested-by: David Matlack <dmatlack@google.com>
> Cc: David Matlack <dmatlack@google.com>
> Cc: Matt Evans <matt@ozlabs.org>
> Signed-off-by: Mina Almasry <almasrymina@google.com>
> ---
> v3 -> v4:
> - Validate that the matched BAR is actually backed by memory via
>   write/read-back of complementary patterns (0x5a5a5a5a / 0xa5a5a5a5)
>   with PCI_COMMAND_MEMORY temporarily enabled and restored, per Alex
>   Williamson and David Matlack.
> - Drop David Matlack's Reviewed-by tag given the new verification logic.
> 
> ---
>  .../lib/include/libvfio/vfio_pci_device.h     |  10 ++
>  .../selftests/vfio/lib/vfio_pci_device.c      | 129 ++++++++++++++++++
>  2 files changed, 139 insertions(+)
> 
> diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h b/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h
> index 0fc03bb79448..d3c712f49e1b 100644
> --- a/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h
> +++ b/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h
> @@ -15,6 +15,13 @@ struct vfio_pci_bar {
>  	void *vaddr;
>  };
>  
> +struct vfio_pci_mem_bar {
> +	struct vfio_pci_bar *bar;
> +	void *vaddr;
> +	u64 offset;
> +	u64 size;
> +};
> +
>  struct vfio_pci_device {
>  	const char *bdf;
>  	int fd;
> @@ -164,6 +171,9 @@ static inline bool vfio_pci_device_match(struct vfio_pci_device *device,
>  		(device_id == vfio_pci_config_readw(device, PCI_DEVICE_ID));
>  }
>  
> +bool vfio_pci_find_mem_bar(struct vfio_pci_device *device, u64 min_size,
> +			   struct vfio_pci_mem_bar *mem_bar);
> +
>  const char *vfio_pci_get_cdev_path(const char *bdf);
>  
>  void vfio_pci_group_setup(struct vfio_pci_device *device, const char *bdf);
> diff --git a/tools/testing/selftests/vfio/lib/vfio_pci_device.c b/tools/testing/selftests/vfio/lib/vfio_pci_device.c
> index 4165abc1a128..d6247ac8a926 100644
> --- a/tools/testing/selftests/vfio/lib/vfio_pci_device.c
> +++ b/tools/testing/selftests/vfio/lib/vfio_pci_device.c
> @@ -13,12 +13,14 @@
>  #include <sys/mman.h>
>  
>  #include <linux/align.h>
> +#include <linux/compiler.h>
>  #include <linux/iommufd.h>
>  #include <linux/kernel.h>
>  #include <linux/limits.h>
>  #include <linux/log2.h>
>  #include <linux/mman.h>
>  #include <linux/overflow.h>
> +#include <linux/pci_ids.h>
>  #include <linux/sizes.h>
>  #include <linux/types.h>
>  #include <linux/vfio.h>
> @@ -243,6 +245,133 @@ static void vfio_pci_bar_unmap_all(struct vfio_pci_device *device)
>  	}
>  }
>  
> +#define PCI_DEVICE_ID_REDHAT_TEST	0x0005
> +
> +struct vfio_pci_mem_bar_desc {
> +	u16 vendor_id;
> +	u16 device_id;
> +	u8 bar_index;
> +	u64 offset;
> +	u64 size;
> +};
> +
> +static const struct vfio_pci_mem_bar_desc mem_bar_descs[] = {
> +	/* QEMU pci-testdev with membar=<size>,membar-backed=on */
> +	{
> +		.vendor_id = PCI_VENDOR_ID_REDHAT,
> +		.device_id = PCI_DEVICE_ID_REDHAT_TEST,
> +		.bar_index = 2,
> +	},
> +};
> +
> +static bool vfio_pci_mem_bar_verify(struct vfio_pci_device *device,
> +				    void *vaddr, u64 size)
> +{
> +	static const u32 patterns[] = { 0x5a5a5a5a, 0xa5a5a5a5 };
> +	u32 *ptr = vaddr;
> +	bool ok = true;
> +	u32 orig;
> +	u16 cmd;
> +	size_t i;
> +
> +	if (size < sizeof(*ptr))
> +		return false;
> +
> +	VFIO_ASSERT_TRUE(IS_ALIGNED((uintptr_t)vaddr, sizeof(*ptr)));
> +
> +	cmd = vfio_pci_config_readw(device, PCI_COMMAND);
> +	if (!(cmd & PCI_COMMAND_MEMORY))
> +		vfio_pci_config_writew(device, PCI_COMMAND,
> +				       cmd | PCI_COMMAND_MEMORY);

For style consistency we should use vfio_pci_cmd_set()/clear() helpers
provided by vfio_pci_device.h. In this case it adds extra config read
but I think it will have negligible impact.

You will still need to read config first, and guard set/clear similarly. 

> +
> +	orig = READ_ONCE(*ptr);
> +	for (i = 0; i < ARRAY_SIZE(patterns); i++) {
> +		WRITE_ONCE(*ptr, patterns[i]);
> +		if (READ_ONCE(*ptr) != patterns[i]) {
> +			ok = false;
> +			break;
> +		}
> +	}
> +	WRITE_ONCE(*ptr, orig);
> +
> +	if (!(cmd & PCI_COMMAND_MEMORY))
> +		vfio_pci_config_writew(device, PCI_COMMAND, cmd);
> +
> +	return ok;
> +}
> +
> +/**
> + * vfio_pci_find_mem_bar() - Find a memory-backed BAR range on a device
> + * @device: Device to search.
> + * @min_size: Minimum usable range size in bytes.
> + * @mem_bar: Output descriptor populated when a matching BAR range is found.
> + *
> + * Locate a BAR (or range within a BAR) of at least @min_size bytes from the
> + * table of known devices whose BAR behaves like ordinary memory and can be
> + * read and written without side effects. Validate that the BAR is backed by
> + * real memory via a write/read-back check while temporarily enabling memory
> + * decode if needed.
> + *
> + * Return: true if a verified memory-backed BAR range was found, false
> + * otherwise.
> + */
> +bool vfio_pci_find_mem_bar(struct vfio_pci_device *device, u64 min_size,
> +			   struct vfio_pci_mem_bar *mem_bar)
> +{
> +	const u32 rw_mmap_flags = VFIO_REGION_INFO_FLAG_MMAP |
> +				  VFIO_REGION_INFO_FLAG_READ |
> +				  VFIO_REGION_INFO_FLAG_WRITE;
> +	size_t i;
> +
> +	for (i = 0; i < ARRAY_SIZE(mem_bar_descs); i++) {
> +		const struct vfio_pci_mem_bar_desc *desc = &mem_bar_descs[i];
> +		struct vfio_pci_bar *bar;
> +		void *vaddr;
> +		u64 size;
> +
> +		if (!vfio_pci_device_match(device, desc->vendor_id,
> +					   desc->device_id))
> +			continue;
> +
> +		VFIO_ASSERT_LT(desc->bar_index, PCI_STD_NUM_BARS);
> +		bar = &device->bars[desc->bar_index];
> +
> +		if ((bar->info.flags & rw_mmap_flags) != rw_mmap_flags)
> +			continue;
> +
> +		VFIO_ASSERT_NOT_NULL(bar->vaddr);
> +
> +		if (bar->info.size <= desc->offset)
> +			continue;
> +
> +		size = bar->info.size - desc->offset;
> +		if (desc->size)
> +			size = min(size, desc->size);
> +
> +		if (size < min_size)
> +			continue;
> +
> +		vaddr = bar->vaddr + desc->offset;
> +		if (!vfio_pci_mem_bar_verify(device, vaddr, size)) {
> +			dev_info(device,
> +				 "BAR %u offset 0x%llx failed memory check\n",
> +				 desc->bar_index,
> +				 (unsigned long long)desc->offset);
> +			continue;
> +		}
> +
> +		*mem_bar = (struct vfio_pci_mem_bar){
> +			.bar = bar,
> +			.vaddr = vaddr,
> +			.offset = desc->offset,
> +			.size = size,
> +		};
> +		return true;
> +	}
> +
> +	return false;
> +}
> +
>  void vfio_pci_config_access(struct vfio_pci_device *device, bool write,
>  			    size_t config, size_t size, void *data)
>  {
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
