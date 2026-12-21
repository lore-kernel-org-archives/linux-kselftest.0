Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874412;
	b=hWua5tFf5VEz+OWVmYQWD7QHrZJyElQHVXGl02vfdKeijbjzahiMN6ck1fmW3GZm4HJJ
	 sEQhxSlIQpqOq6c4KGMtwHi5+PL06eJpJE8XK7hJDjMPfwOPO5Ev83VfnjfOH1tYllBrW
	 4AwdWTyXyz/1o7C3FPeaXCHM3A0Pqj6Xof9vZyIIV2xzysrXanDTEN13PD7A3Ojz6141T
	 1rl+9qrjnkWBdttIdYt5niSM6uaJG47alzTOXrhJK46aD52qrUYGtxifQAZ2swociqW5R
	 jqmfDfM+oFJrexfDokZQB+Q47ug82tWY2cDJth8xU352qBeT6sN3Jv0K9Ksji0WBqjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KnksGcePuc1Xjx0fvTqEoeuj8yPiRmDLV4f1LEZ/txY=;
	b=TOZvQ817wTWx7SExP80PgkXTTNSqjCPC71eFh0Ry04ZZVfCMzVXNgbfaVUYb4fiS6pbc
	 h+3yyjDMxRb3/kzlGwhcimxnYX+MwaRnlBANlZidLpWAeSC6Uy1ZJFH5Q5lwSUh6kjWT+
	 wbod3EW/+EThfiFaqtrK7InfHFhy6iQjSGGiL7+A5pDNsTvjAxyI/u5ECRoYWr3pZfSF+
	 kWkgzul6rNusP2e51eVgcdN78NpMyvloVtQZLRVDTo3wxtOQelRwoomBYNdeaZ8GhxAln
	 ZaU47vlrUZ56VFpFpdUg52DzEw8wfKefbOwMvNNv0rVY+jtQYIVI+oFpdffhA5uwJ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=lz4iyUoC;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D2C61142F0
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 17:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D2C61142F0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=lz4iyUoC
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55eba406428so46952621cf.0
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 09:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797874411; x=1798479211; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KnksGcePuc1Xjx0fvTqEoeuj8yPiRmDLV4f1LEZ/txY=;
        b=lz4iyUoCo1JHOxSwYkAITnTyAITh45fyOrA12/naJo0zLpl0LgixI53sMeYEBr240/
         hj3oqNxVuWKIKz6VwHPXs+OT1j6LlLv8p0+Re2kfDf0bOKgYWTRq5CXYtqYAsDN/3AJJ
         FhxmsQbVqXyd7M/TC9FMXK1xyQseRD6vM6XZzIu4D7Fmbrs64jN+1clfRcHU6J0Ys6k/
         VFRtrhZqxZxXLC/iavjERjmLJqCJKmf9jw0NGc9ZG5Rjr0vD3EBnNpBNi7kwI76sdVQT
         ZTkuLU21co5XWeRV4TIjqlkBEkd69Al1fIFpfGtOqG1o2ne39ajlaE1T9sdLh02a7Cee
         dmOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874411; x=1798479211;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KnksGcePuc1Xjx0fvTqEoeuj8yPiRmDLV4f1LEZ/txY=;
        b=f5dhy6QkxuV5NU0GCGb90uhzNAYXbLKKMHtM9BxoYpIAiMqrvm2KLiNJLwUZAPwtdp
         HIq6Qj19k/5D5AFYWCiLo84zL+i6uQKSjZrmWh3PiMUZe81PxAvS7bKxyYtw3cVa4KC0
         48gLT/F+YNeKd7+0z0QujknPZUG2KFjnDT1myVW6CzwzezQ+GrlnjpvkEbv/xIUzetae
         I+QEe+M88NpW4UpLE37L+ARuOAaNzBSLTYI5aU0mPmno6A38mZjfHj8DsAxd77FwgNTb
         gzIkwiMKaATWyScZpfGt6HBnMMfS10AugHlkc9kOgxEekDtSLYfSvGKvENQaS5WdELnq
         PoUg==
X-Forwarded-Encrypted: i=1; AL+hErEPA5gcjx5E9nSI+32lJGzsPIGwepagWVEJJeX2gpGAcLVGGzS4fwlrP6Z8SakR6K6lTwfL1VWMijGjuqbGCVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeVEgqlHrInDBIW2FU/tuspnqKLNvBtdeqcdTm6LMSMOpooK0O
	8p2g5YdKVt3uqZW1lv70XXucGl02OnUvsUXf2fL5Iq112K5wfPwqVUMdxSiBpEqfN+8=
X-Gm-Gg: AZFdTZed8Y6bfb4CWtpBp3Mhv2UYwVtCV7a2fzojbVlgkoeTNzyRjW70VgWG5kN6+pP
	hMCO9rOnOX7ciNg9lvZlg10RtOrnFLXSXn2589jZ4tvFM2WDUAEtym0ozM5XKlO/5sMopn8G60U
	KDYHOEyKItTuLeZzoW4BOCdzlUQ0XrKCR/i6X740nhQXf4zDoGmVhutq5e5P5Uw+LF718JXPzcX
	4+hkLq8EVttd2gvU5DCRuOzjHvyfrvmNue20YgdFjBVC4d/fQDj5wtXbsbvaKD9jSJuMMEn0y6D
	8cyfMZNIhn0ErYJXxkk5r7fY0IRJwa85lZ9S6faUb8tvmffEiG01uvpACftQ6Gk1lyI/SbZB/yz
	qnoh0EoJHmHHHS/IdqVaept4sdRQHnEefGE10n/1ooHoK2lPYvQCjnQsfzThzbQWjdjtaatXKnE
	8zJQljvFAkl4H+m19IrNuiZPCvdiB5/to1scPVJwhzpDjguxgZVg7cH+bMjcka+yu4BduXQvp5R
	LfT/FF8JMJeDTSTS/Zvr0ERZ7G2i2uDqvliAPSkZsCnQKg+Wv7oA+rkzn1OK/WQsVbD60+yam4n
	v+kznLdttMLg+paRkZFtVtaiOxTm3ASg3uy+PZParF9j0sItBMBDHMBHBzR1flpNt/H4N23UXIv
	SyJIQpGELqiaSKfTkHzDL2WfzbKvKxP8=
X-Received: by 2002:a05:622a:650:b0:533:8f29:e5fd with SMTP id d75a77b69052e-5606c45695amr125555671cf.18.1797874410576;
        Mon, 21 Dec 2026 09:33:30 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm69621551cf.27.2026.12.21.09.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:33:30 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfhGL-00000000lxl-1z09;
	Mon, 21 Dec 2026 13:33:29 -0400
Date: Mon, 21 Dec 2026 13:33:29 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jingbo Fan <fanjingbo1@gmail.com>
Cc: Kevin Tian <kevin.tian@intel.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Shuah Khan <shuah@kernel.org>, Nicolin Chen <nicolinc@nvidia.com>,
	iommu@lists.linux.dev, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/2] iommufd: Skip DMABUF areas during dirty tracking
Message-ID: <20261221173329.GD134039@ziepe.ca>
References: <20261221163702.61407-1-fanjingbo1@gmail.com>
 <20261221163702.61407-2-fanjingbo1@gmail.com>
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
In-Reply-To: <20261221163702.61407-2-fanjingbo1@gmail.com>

On Tue, Dec 22, 2026 at 12:37:01AM +0800, Jingbo Fan wrote:

> diff --git a/drivers/iommu/iommufd/io_pagetable.c b/drivers/iommu/iommufd/io_pagetable.c
> index 6118f1d10..40c736904 100644
> --- a/drivers/iommu/iommufd/io_pagetable.c
> +++ b/drivers/iommu/iommufd/io_pagetable.c
> @@ -560,8 +560,20 @@ static int __iommu_read_and_clear_dirty(struct iova_bitmap *bitmap,
>  	int ret;
>  
>  	iopt_for_each_contig_area(&iter, area, arg->iopt, iova, last_iova) {
> -		unsigned long last = min(last_iova, iopt_area_last_iova(area));
> +		unsigned long last;
> +
> +		/*
> +		 * DMABUF areas map revocable VFIO MMIO BARs and are unmapped
> +		 * asynchronously from iopt_revoke_notify() under pages->mutex
> +		 * without holding iova_rwsem. Skip them so dirty tracking
> +		 * neither walks nor clears DMABUF IOPTEs (whether active or
> +		 * revoked); pages->mutex cannot be taken around
> +		 * iova_bitmap_set(), which may acquire mmap_lock.
> +		 */
> +		if (iopt_is_dmabuf(area->pages))
> +			continue;

This is a userspace failure to ask for this, we should report an error
code back to userspace rather than silently malfunction.

Jason
