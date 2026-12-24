Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798073910;
	b=OuNHeIHmsmF0RMcA7kGxBhWZwJMljJEsJSCZ78N5CR8BktESeZLf9ANnVq2V1ubxjuxf
	 5SxBw++hsG5Fi4EagXQC2STIdDhs6iJWDYEKPBBoXp1Q8MSIplC8SKnmkQx2ZOIH8CrCE
	 5sRNxoj7LX1OpympN6y+Js/NHhVPYdaUqwUyAMkdsFD9quZ36kXRwQDHHw1NKneYO/Tcx
	 WDxY43F8dO1RlekkZ8UT5TykYfItMmBBhO6/SigKPkz2emC+UaBpN6+u1ODFX8sViRr62
	 5+Tzyc1YvUzcnd8p1xs2gm5XWGaGabGNSDOLz2oXpiEz/5FzTwdm1yIo7UWv9yhlZRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798073910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+R80erCJqKv1CeevRLxyUXJHpx72lW8MmqlAZ8BsBuw=;
	b=kap478NulVsGmKfAzBIvJOlYoqjdjvhBln1nMwvCklUX5hptVSDFDSzVFHbJXcPU9j41
	 lsOTPwUDHHhHdg2zolzv+a8PnNvfMkm3anGK9ot/rQkicR7BG5SjsGDSndQHjfeNEZoK0
	 MBNhwkqkkPN1nuiavz9s7ryRs05N0ybsZ1sHxwj2GhB6nLwT7RAS9WK7ZvaSJAiudJql5
	 oAS7QElZp3+h/MimOcZwNapKiTNrUW3d1dQbjyRbptgLK0QPqeFmNn6+Omb29yHuMP5kp
	 ncBpFIT8OXMAxxa2UWcKpbSFq9sHqD8wyei5jZh5yqUAUyTz4HI7crzYaDzcM9ep40g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XiT5Pr+G;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EC6606A31F
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 00:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XiT5Pr+G
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f761231c6cso151675ad.1
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 16:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798073909; x=1798678709; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+R80erCJqKv1CeevRLxyUXJHpx72lW8MmqlAZ8BsBuw=;
        b=XiT5Pr+GFEjtFpA9mkNlUTnahFtJmtGUTS5Brlq/b60TgyWf88Byvn/4/f9BPZ1Sun
         7MUSDwLpNfw68tlzMLDq4RnP5YJAIJQHnRGyVct010gUvIegeatgzNVR+yOV3uS3rwli
         fO2xMdAiKpbnwJQvGbF9BQInlla9dGCr430PTChANIrkrObHu9911oXhwan2hXKFBn4K
         LtqonbdvzzmwczbXWuRiJRwbkrpl5Z+imu3oFgJvd4ZfpNeJ2z89adWN8h4wgqzvrhIA
         82gAbNC/TSTQ+NtXKveDMKpOX642Wmiu0DD4P1l16qfzbbWn8twEJHhDi/8cjuOMuFzE
         t6AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798073909; x=1798678709;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+R80erCJqKv1CeevRLxyUXJHpx72lW8MmqlAZ8BsBuw=;
        b=bma+1nURA9C76Y5hz4HgdfMyCsn2+0TX9O9oXMUlLaqtT+PxjTW8adeoFRTkwzlroB
         Dks/8h6l4mGvgL2bcQWxYrtnQi4k/4o0fLVMYsxgB/7nI8QtYkS8Aj8IxW/ffsV6VY48
         N4xH3rrt4lTT3EleSzYd/ZnypZ4UVH65iL5imgUM73SCeGZ1r+g5Ww7Pw4U5Di9N2PD7
         DCs9aXZ89e9ae6FuMfuJBC1Z/WLxwQ+iq1G863ECpTJvrEeY0RWBSPadhjJlweMMQVrx
         7KJq28CofCszE6pvAx/AhW7ud5tyN2AefCTlv23HtxlNxuJiK4fk7HroW2uFm6yaauT5
         Io/A==
X-Forwarded-Encrypted: i=1; AL+hErGPzhaiJ8sDuJzFxBBNfoinX+labvSFrAiQIuKySO6rXphRLIs1pbuU/DUmPgzeeD9ktV/CviQiaoTia2tq67Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi/q2oDOkiognPytVjCLepPAnUeYMtWk5EEFpRhW452CJIjGn2
	tM2LIAbCj/voDZ0GqWX8pMc0xpwchks+4uX3+ymqW3pZQ2pJGUkpsplVdH8+c311Xg==
X-Gm-Gg: AZFdTZcKckASHiSDUe5OEmGBGyok5nyBTnB3Dli3cSDbYKS6d7ArUrvxCLtzdLzMNSt
	dcsx3JI+vo7j+RqRQqEGZwbVp1YYn9f1pV9W+vJai6nHO/QtzPozXSdKLmxLakKbzxO7Ey78MB2
	owS9oieXdVY/RnMsHDyhiaCkXek9px1zdPBIOHeJ4s04zX9O1ABEhpRLlQj2j5KLuXy/xFEqJLI
	OmfQ4V4VY6svwm7wLeGqPjBgHG3BG5M2XYoPWL9eD6OiYew6aDuRF208QvRJkkBfWmr1wOWiXe/
	102ANoxKRrzL/qJccCEeqDV/z2QGzlwA8qWWsqf58CB9Of1e+9l7H3XtD5gTiWQYg0cGbK3InZJ
	Wch98Z/8yf2jj+KYdSeBcG2jWrgrZihlMSUtL5RnoMWiohUnkhRYz2dvt4C6p1FJXb1Kqsa5hip
	LTdHbxBMdF7hCwDWsY/TPrJo9T428G4JSIFiz2zH8XNd+nYiBUA+eGnxljrh6KYmqRCqWX0r4EC
	sJ4VK8QJCPbCZXlcbMxUu1H1p5GWdZs7Uo2+fH6JVsHecpaj3J2W9P9QTLs+DKUQQYTHIHhSF5i
	7t+OfhfAvn2VOHs8P0W3fvNvB2GZ8xTjX2D1/HNdEfhvQZTaqz/YM9Sfc/8rE+/ONJJtmKkSEoQ
	W1ETwzPTnYkjsaSswWFeuCrXl7Yfg4e5L
X-Received: by 2002:a17:902:ce0e:b0:2f5:3ac7:deca with SMTP id d9443c01a7336-2f76811b9f6mr6584945ad.13.1798073908712;
        Wed, 23 Dec 2026 16:58:28 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm12204246b3a.35.2026.12.23.16.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:58:27 -0800 (PST)
Date: Wed, 23 Dec 2026 16:58:24 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Subject: Re: [PATCH v5 1/4] vfio: selftests: Add vfio_pci_find_ram_bar()
 helper
Message-ID: <20261224005804.GA1919139.vipinsh@google.com>
References: <20261223002159.724622-1-almasrymina@google.com>
 <20261223002159.724622-2-almasrymina@google.com>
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
In-Reply-To: <20261223002159.724622-2-almasrymina@google.com>

On Wed, 23 Dec 2026 00:21:56 +0000, Mina Almasry wrote:
> +struct vfio_pci_ram_bar {
> +	struct vfio_pci_bar *bar;
> +	void *vaddr;
> +	u64 offset;
> +	u64 size;
> +};

Only vaddr is used in this series. Can we drop bar, offset and size until
a test needs them?

> +struct vfio_pci_ram_bar_desc {
> +	u16 vendor_id;
> +	u16 device_id;
> +	u8 bar_index;
> +	u64 offset;
> +	u64 size;
> +};

offset and size are both 0 for the only device in the table, so the range
handling in vfio_pci_find_ram_bar() has no user yet. I know David's
original suggestion mentioned a range within a BAR. Is there a device you
have in mind which needs it? If not, I would drop both fields for now and
add them along with the first device that needs them.

> +		if (!vfio_pci_bar_is_ram(device, vaddr, size)) {
> +			dev_info(device,
> +				 "BAR %u offset 0x%llx failed RAM check\n",
> +				 desc->bar_index,
> +				 (unsigned long long)desc->offset);
> +			continue;

Why print only for this case? A matching device whose BAR is too small or
isn't mmappable is skipped silently. Either print a reason for those too,
or drop this one and rely on the SKIP() message in the caller.
