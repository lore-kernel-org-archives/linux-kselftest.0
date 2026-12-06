Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596550;
	b=GTslNyeyG0sMrn9C9CReXEsgPx6OLJyEOXj/KNmiARTetWkSvwlGIeuhGz8VVEOL1Obo
	 a+Hm96c9qktUiY7aVvyNa+2C2yaMFpBSCuxyp3teI4iT4hpxWDiY6owyfLsWfkoBTPsA8
	 x+xuZ/wuGhMLOMykdNglY65z66KHeRZZk3i6YEeA8dI8shW6PVGDMMK16RPieeBLrGMT8
	 XEdN49wAQdEez7V+dFwwlW53BE93oA9G6q1exK7EQk8BDkN0YfGlgcRl/riQsXcP8KSoK
	 ivHCtejqBJMT/9t62yviJbw5+F2rQycGLY5amybBARynuS3b/3aPrnFp6ee91fPll6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
	b=pKbEQDybWAdP6eAldfqLNoQ5kjSF9NtBEHQKVHg5hs7+erHKmbN1NKdLM5TgHFwMu2M7
	 AusKeyF62Wm1b8TOF6mls8LuwcBbYtCt1slX4F+6oFq++5sxezMoBxCsYxWMWYztA3+Ss
	 cFoOIrNm8C02ZR7AJT69wvLB6ux0IpF6LpedTT5NOwtOKXOr2tMZxpcaRu0bsc64sY5kD
	 GeKWipCbWo8YuhxgN4xuv30np0ArCAhKfsUxcrNHgg1O0ibAGi+MwE6VHZ53JCAhCUkLS
	 S4oywlbbQT4Su/nNX/2o6VAF5e7oT1st45xtDgjx40xC8Sq+JPCgDrZPuc11c0fhStQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FBKHEIPG;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968F9606A32F
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 22:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 968F9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FBKHEIPG
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b5981c4834so23508907b3.2
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 14:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796596549; x=1797201349; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
        b=FBKHEIPGl7dJbhpG5Q8VChwGn0HfEiOKkpZAKR8gkq3R9+mKHksNoGVmfFhhT53J7r
         roEiUuNlhtMZajO6e34oOPS211cwuJl3pMZ8bE6PYj4Sgmt2aQ5nS6bDfwMoJYUma8TL
         eN76mNMaULtPfS8RZPd/KMQsjcsb4BhvooVO4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596549; x=1797201349;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
        b=pAs2iGlgNCDloa7LfUiYzeZvAByTPWcoYhtAuvIklte/jjUVK1/WW5nFJhBACmEWsv
         hhvV3m/VNbjB14BSMDcMtu68BhMHd6OQ9DiUbM7p+ec8nam/vKPCyfLUDK0DHiF6Bvsu
         ix9QiX3NCYwbVljwkSneH7zkVFOquwScSvzviZbyb/nSmubtWId9HgCqtD2vBjJZyivD
         B4XVj5Zhtp/9jjhl/ImdXnQ4Cfj+MtqtJH4u6LfuGawqSH6Dp2oBWQMAdvFTGq+MD+eH
         zIr42XxqKCniEuvJAU93YsHbGzmvV4vXEO9Lpiw60+T7VT9nDOU5NQB+WiCRwu+kWsjQ
         zaxg==
X-Forwarded-Encrypted: i=1; AL+hErEPMKxuu4hXd9sey0iS7abpl/MGF0tF0G9/45D5xPZyJOw19bAWOtzD3TJaWBWjSSCmB6esEZeNLm51VVjDjrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfdYyiSLi42FVUrpH5RWXMQse51oRO+S786Qe0FF3USIJsCCI/
	t8yUN12Xki5U22pWo2lNWnMER+SdiLWKfBVCsgFLfGjvQXQw9KXOig/nQR3aAMgm1/M=
X-Gm-Gg: AZFdTZetnteK2NA3dib3dP5XLI1OVW99l5uiA+BL7Dslvr35B/UzoCZLpd30wQ5n4f5
	23tv11swWNVr6r2L4hfyo3CP8OGBlrKvoWQ7paUTM3P1hAGbb1p20c3wGHNhKwLVEC6VsFX0p+s
	9zzGkeS5SFLu2DMNTWmz49TBfnwWey1S4uwjmWAxUZ94pTXNV8dwQojygVOhQYvl4bG3dTGNZ5l
	Um5azxKuFHK9ulndwtJ5JFQkYYr/vzgZuq7f4COKZ9/QRQrGceVUxSEP7Ir4CPWbU6gWn2LS3FN
	Yfwrr/8pdaRkWHDL4a4uMDVgR0wMBqffWzlCkO7eUxHo+nrLtAtECxK56HNWPF/BY0XdwgUymb4
	dy1EMOF3xraSECfdtiBFwVxvQq8Y31HDAu8isCF3qun3eQoZQ4dCy8gbsNsm7oAVARc4yBmLZTR
	zMMKBfMKg2Qr4/3A+8pxMhLKJ+btF+NQcv41AHGD6Vh0IcI3x3+oYgNMxy1wcE8gZBhcwH/mxZw
	rfsxrZYmJI/1XOqM3pjcNjQrnv9fOET0Lds8D3sFEI5G2UbeFrExCBRIsQ+nDtz+0xBoqRBsRdZ
	Ys/7qLM3fIOwpMp56BIVHGl0LonJFGIeyEvpwgTv+TVw/oDlw61kG0CbKJSx6niQw5gyrPcFBro
	tze/QbxqFN2JVadQCUKnZDPkDe4evvkPXO4iNdETH8aSdJqVBR2Q6nv4P8d1mIpa8v3bzPUU8jb
	e4Q115Rcqhn0oOVBVdSI4zX8OlZU2wm5Au9pUkjcO0ZUSx8QN1mQOuUSZ7Hkj8gL4MjE9WX25RR
	L8SOxijVvr+LRdBJGYjEMU=
X-Received: by 2002:a05:690c:68d:b0:8b3:4deb:7ce1 with SMTP id 00721157ae682-8b660638d48mr39208757b3.14.1796596549593;
        Sun, 06 Dec 2026 14:35:49 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c087b48sm3756656d50.7.2026.12.06.14.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:35:48 -0800 (PST)
Date: Sun, 06 Dec 2026 14:35:46 -0800
From: Chris Down <chris@chrisdown.name>
To: Sasha Levin <sashal@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>, Shuah Khan <shuah@kernel.org>,
	kexec@lists.infradead.org, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/liveupdate: include <termios.h> for TCGETS
In-Reply-To: <20261204123303.3067471-1-sashal@kernel.org>
References: <20261204123303.3067471-1-sashal@kernel.org>
Message-ID: <axXjQi2uEWQ_QHw_@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Thanks, this looks good.

Reviewed-by: Chris Down <chris@chrisdown.name>
