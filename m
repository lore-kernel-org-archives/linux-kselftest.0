Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362993;
	b=lsjKvzva/7dXDy7s8GepWooDLJrekif+3hMat0tXUWTOVfco949R8D7GZz49sJ/9iBmC
	 pwjIzFhyFQmU4Q0Tee1Po8tFKl/BPDRsESrQn3k/k5KovoA3aX2Fa884RhFCgn681RF9f
	 Uw9JoaibVjpXRmiGAjmg39212SVghZleTGp2lyM0doDGd4UULHFLgS/dEw2mA/WumuBpC
	 iqIaomtyUAENBr/umNAobX4q8Yei1RtnG+oFJj5RbeexrzwTqhsPB7sZPxlkuumjqgub7
	 gZI6kNOEW62ykNcgsyYQncFsUfDlYjjvFAAoVT2O+FRsGmVjPQU0T+whU3dtrGcBb9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=ig77tza6VKRYLTsiLpG0mZ7yjPkNF2KcelXMr20yL0U=;
	b=Zg1TlwYJmCytAymzLk5f7p5Jt73d3qwlEJIyOIYf5rS2biJDR/mDL3/pKHbnWgY6yI+Y
	 5P5ZltFFxDFdYnwS+OiVhiOFLg4kUpl0bmvVjxY4ivvpOBCPQgcdlY0OYzmxdhualOdHs
	 mRovNndgUpe63r5MyzjOBBMv0o/+aE62PUOGn+0MI6KXyxFt7koNQ2Ty5H7JIIJ7KalFw
	 RMpBC2gXat/msu/2OL7tPm46PLW10snPOstGztqGb2jZOfrifAneLKwmfznteOwBoFYbV
	 +ps6LIu/iu3nk7nRioRYi4jfM9rDZPLmD/eFEZhkQLUvVM3JnB6azXNrwbQMpUHTWEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4OYOiV8;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA8F606A32C
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 05:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA8F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4OYOiV8
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2efc8c9ba9fso2694865ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 21:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796362993; x=1796967793; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ig77tza6VKRYLTsiLpG0mZ7yjPkNF2KcelXMr20yL0U=;
        b=z4OYOiV8gLnxIgJ5blyXTcbramagEZS7N+PHW3jr6os9ghenw0LCkPOWNd56YGJfZ3
         bPi/nWe32liw/8nC3JPV47PNZBu/AixgMsAlPKWwXosMW7EvfHuuqhzSqkST9v1qp+1r
         hya0WerDHcHoTaipwKsq1yu39BNkBcHhlaoq5FsIzKZ7pDZxQYGOMai3MByqd361N3II
         /SNVtAZsVFyIsWcPQctqvW0M6lD9NMwJTzEKdBdIOCJ92ER1OwT1cBPHnuw24t28VI6B
         v1QotEJR22+82atGx0KeAvLMzSLAjdxm/gzopcbJaeU/SKWVfPJuz8fdAkJJ1g0tdAL/
         5BdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362993; x=1796967793;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ig77tza6VKRYLTsiLpG0mZ7yjPkNF2KcelXMr20yL0U=;
        b=ZUiO7oCWeWrkMQx61TswCuYrKQTjUJFdJURuVx2L1UItacnCxqwtxXvsyEKf1XNGiu
         uIknIyN9AN2mOyqxiYUWPhcCsd0j2hjOW6N1/LJ4UWUl9JvmRH47YQ3MKMm0xKNCpPwg
         5S5oKxkWxFNicYW1L056z81O0RpDcItMDReF+jrYWLNJvXeCG4Ymh9tDCXpYV8UnQKMV
         MtyMSh14Gv1vCIq7F/vZoCKvZYBqxaxS2239oTBnK26eUULyL+Q85fMSWIDcfdJ9iumv
         6kSE1l/+pArvgaTjlPYgHM6TpCkcd20Oddd+5XMU1OTUx2JRxBpPWMZTyFmqHGve/hBa
         KtPQ==
X-Forwarded-Encrypted: i=1; AL+hErHLVAfozBhtIwDuAc2Ub6XH/OvlpChgkFC6MqCLWMUpM7mvs4ABTrQMsMDCxaJud7Gft6v4rsh6IDA/HXC5o38=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1RNH4gAwqEWfQs5euXQD8jRGHv5QBjkBKNGNcDMinI5Dy60qo
	ZHV4xCVrUR3zY/6P6hXE7LEPtXxeIl/PST6R676/W3KD6ADsmHzMTzAC
X-Gm-Gg: AZFdTZcanHD6Hqz14bmkip6Fi7qLy0f582HUPT5iU8sj7sSPAkV13HvZ5vXNz31h4p+
	WLOcIS6EJ01AUc/FvVxx8TeV0SgJAzD6UzmzBqFA41yaVblWpEYX7naWRpOkAHTEifcw5VSsFMb
	7GC7g92eiPCdgdT4B97AosocmiZcV7CKiLhVit2B/SQKOatLDbSLmLy8XyPyH7bumdfDx+dXaVi
	iP0ge+NhaSVJdAnAQwt9vxu6xHqdSQ5u/+BTC62C39iWmf18NLisuv9+VJ9ZSeYOXZwYwbhYWTP
	l8gs0DkYXXYBLVBbAqg2qzJQyfQ7aBeUPHjwgubvkfK/xE1zd7FD7TQaM4anZUuVId6QfmbPwgj
	y4OaeWDnyWNsr7tVnd8cFb33+M9Obf59WQjJYXhAy2ZUrxREPwjVjBJY5seI4OIjpicsoCj6p2j
	rduhtV1nfv+MK55iv3hwc1fX6fBby8idx0Qjz0enaFdKcEN7roBUUwgTwRZ2YbbZ6ENrdBNBj/K
	0DUESNYqOD8WTTqtjdEJOzfwKL0Wp5OdqQswLVprhUuKsHeyyzDfxyEZXAiVAb9T89PDVQR+fY0
	MhcqhkSaNn8zCF4ZOA5dHwXvfhWUKts1+p7Z+KhEvfllw3P9Kakl8IS5DyWRvdfbkVchpLzZ0bK
	BY+5UbQhiSK1yyEgolfTquym6RMGI9NMUD1BQd25OCkgLc2yF8ZDHSNcHEGNtxw==
X-Received: by 2002:a17:903:b0d:b0:2ef:cf88:25e1 with SMTP id d9443c01a7336-2f1ba009a06mr8407375ad.5.1796362992549;
        Thu, 03 Dec 2026 21:43:12 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fac23sm5103865ad.18.2026.12.03.21.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:43:12 -0800 (PST)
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
Subject: Re: [PATCH 0/3] kunit: add attribute API tests and fix two
 filtering bugs
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 04 Dec 2026 16:39:27 +1100
Message-Id: <179636276775.139641.10306192429857607295.b4-reply@b4>
To: Miao Tianzhong <3514767322@qq.com>
Cc: brendan.higgins@linux.dev, david@davidgow.net, 
 kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, raemoar63@gmail.com
In-Reply-To: <tencent_D32781991C87D53E3D2DEED9C25AFE752509@qq.com>
References: <tencent_D32781991C87D53E3D2DEED9C25AFE752509@qq.com>
X-Mailer: b4 0.16.0

Hi Tianzhong,

On Fri, 04 Dec 2026 10:57:19 +0800 Miao Tianzhong wrote:

> This is my first series for KUnit and I am still new to the kernel
> community, so I would really appreciate any feedback on the approach, on
> how the series is split, or on the way the tests are written.

Welcome! I left some comments on the patches.

One more thing, the patches are not threaded under this cover letter. QQ
Mail replaced the Message-ID, so their In-Reply-To points to an ID that
never reached the list. Sending v2 with the b4 web endpoint should avoid
that:

https://b4.docs.kernel.org/en/latest/contributor/send.html

No worries about it though, and looking forward to more patches from you :)

Thanks,
Aveline Noir
