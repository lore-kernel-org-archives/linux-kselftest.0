Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085634;
	b=fzV2+jthTS105+eav8858NdYtqsYsDo7pL7AIuzKcx0wI4u9fUo5sR1mZ6Jcn04Zkjhk
	 /aKM6pAU8tmhevp6XwxqDa2MwW491BgBN9y37d1+O7+yge+JlAAsMUUHb8MTCRU7O20Pj
	 nfXBfwWk3/mLtaiswLp4tmM89hkQgPVLRjEdLfPokOtD/vNehwAafZuhr/1EtHg6BICRA
	 YGxKQJOm4KsTf1nTK7TFF6A7kN0TNtUjJTy/e/iEUHkW4V01EXpZPcWa8lagw83nzHWFy
	 FkGh8q+TbXMykBeW22n2iInbJ4OfvOweAbemU71QBnSMwKPNrF8SN65HVfBeqXk9afQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MzxWYIDa+jXdzN4LozK2jSPHsAQPHhIzeAmANQDZbCA=;
	b=ll65OpVVU+UHbRqEqSCcyAb5V4dZUYefsGhPrPNUs8xaC7quvxHzG99GbDx52137v4Hp
	 MLiFmwr8zqnglAdA9sOKnydKgXdz9uRyWsst83vPRyBWTlNCMgnCLlKolz5qiRM0hQnZf
	 axHafT4NFAeFPR1AvR2psXUF1clQxIbNn7Xn3ploSXtdaP1PFwjWKDJSou8bNzQbZdA2S
	 geb9wt8oDwXH3KkH/M6XvI3VDf1QJVnnhDRd21QXdFOUyLBJ/bpZAUPWEIJV4APlgqLZH
	 kC69ycmc5nGQZ3SKo5NX3nMx4hdcyCM3DvAC82QxNW/vS9QR65Q1j1TYULGIGvvGerw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k2QKPJv7;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E453E606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 04:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E453E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k2QKPJv7
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f761231c6cso156795ad.1
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 20:13:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798085633; x=1798690433; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MzxWYIDa+jXdzN4LozK2jSPHsAQPHhIzeAmANQDZbCA=;
        b=k2QKPJv70yESfNHSkyqy5zR7fZf5tfZocDDOQ2Ksc/EAS0A7GQIOK+y8LvDoPQE68T
         re5uve14nB8EAnrEz6kBC2zpHdOceAvnKCRCgmEkyR2icCYMAafokM/n6w6gP/8cF+84
         EekV0mS1weLYB5An0wln7glEZTWpUh4gdi5RescrXtHQHrJfsapJdVoHLu9SCAguXqZy
         WGuESzIcdmDqcHiPDGS4WbXvrFxbR34tjbDdpp+ibtfmqNHH8BaC5ly4oJpY+8Tllm3p
         wRTs/mDHYW2HTCwkfsuq6g4LJjNutjS+pvCTDFIk5DzEIB46iCEEa13Q4EVSfiTzPe3h
         v+mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085633; x=1798690433;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MzxWYIDa+jXdzN4LozK2jSPHsAQPHhIzeAmANQDZbCA=;
        b=WJhkKpPdCv565uQ9FXtaHa2WaYJ1le7/iBs1t6UblBZB1vLTgfIHs0iMyCIOxVPdzu
         5KYfh+B7++st5zqzw6a8li11e5W5QSXwOgqVEUT+ZyBEV0ZBFdjZKRZIC4Aj+iyieb42
         0pPq/fzv4GGZGp+5lnOPWEjKz7dyX+5G3VRdIsyjCluCLd0b0R8OvDpPIoUbbxC2VOJt
         IZNHjR/j+sxX0lHg1ASwdt/uPF8Ss9rtKgHkE6CQ4jBfWEtzPemH5cg2aRSIxroJTp/d
         Xd7mw2eSTi+fgvNZmUJVhU1V7q0g1tNN04xpQIqlvPW5nIj3njTOrlL7hVyr9MiuT8A2
         mtjQ==
X-Forwarded-Encrypted: i=1; AL+hErH+2uML9oo/OoADF6jIY0Sf/BBomPAsSOrrvQ0QNZW7I0pwvpcQh8S6PFzYIX2pN3xEirbPmA0g/9B5DMggITQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7tefC+GxWPNeP5w+hDTpfwFp4uPo+qjIwhDcyRPOWR1cpUguE
	mREEl+Wee8XLsxr00I6r2WA1MdtyuzoblKxjanQjF30SIypN081RiOwGjWJTURpLFg==
X-Gm-Gg: AZFdTZeqE+7nKp50EgYIHkrmfWYUS3PXjeo0yBYRaV6V5Gc/BYl0upLgU4uzFRn93s6
	LcBDmAxz9J5v98SAEZYBxoRNzcIETbP1ox2OeUp9YpZxFTEODw5XX/AxALjisbevulrGajTqjkW
	G7Ur2CJEIAxmHDKFGlWuXs6LoB1GWqo3wuKii/4f3mOQJoK/ClmdGo4/8eRwbK0hHpFXl8vR/Jp
	zRkoXe9dDHwrzDWyvwGg1scHH4SEWNPARVjLRz4xB/50/U51tM3FWaa28TsuEjqKJta3Uieks8O
	5PgFTFTKYC0xWzpLU0uuGK2Da67AzRJsUuUHNryZ5waKgtQcBXIlD21wDHLz+Yjv4vwYrGTB91w
	/4Dy2+XHFT+ivkhO4L9xgZWb0yE7dhWfGuLFlngWSm/bQMDn/ixzTmgsoaVg3kcEfMEEKIN391V
	ihRuDTA+/s7iRxhilmteVsY7m9aQiuPk4kmmj+2r6TSu2bKJTebAO6yPYQc7Wv9H7ylbUzXQdVX
	EVxkhPSKLRXKDLkqCeyCYaeySqomxd0JKQ4AcHBt0ikaKt6f9QVYmSZemZRm3pzF4IIpV7ZaI5X
	1Uhfkygw4ETnf9sySEM0fWveYh+NdS+4rBiCU3y0RbFI8ALKT90QeVm8ilhA8xLrcna8foH5Vl0
	FjZqlGSduRg==
X-Received: by 2002:a17:903:b06:b0:2f5:36a1:5c32 with SMTP id d9443c01a7336-2f767e4212dmr7190995ad.5.1798085632518;
        Wed, 23 Dec 2026 20:13:52 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fd41sm11944975b3a.50.2026.12.23.20.13.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:13:51 -0800 (PST)
Date: Wed, 23 Dec 2026 20:13:48 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Subject: Re: [PATCH v5 2/4] vfio: selftests: Add sysfs_hpage_pmd_size_get()
Message-ID: <20261224041307.GA2424706.vipinsh@google.com>
References: <20261223002159.724622-1-almasrymina@google.com>
 <20261223002159.724622-3-almasrymina@google.com>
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
In-Reply-To: <20261223002159.724622-3-almasrymina@google.com>

On Wed, 23 Dec 2026 00:21:57 +0000, Mina Almasry wrote:
> +static int sysfs_path_get_u64(const char *path, u64 *val)

Can we use the existing sysfs_path_get_int() instead of adding this? The
PMD size fits in an int, and it already returns the value directly, or a
negative value if the file can't be opened. sysfs_hpage_pmd_size_get() can
then look like sysfs_kernel_warn_count_get():

int sysfs_hpage_pmd_size_get(void)
{
	return sysfs_path_get_int("/sys/kernel/mm/transparent_hugepage/hpage_pmd_size");
}

and the test can SKIP() if it returns a negative value.
