Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377154;
	b=yj5hMx+Mv8NF6PRJrxECPJoT9tLsMpXpewdCLG0RHjQHaR/dZwrsCNVXc5g4ZU3oFhL/
	 PLxrhBO3e/CLsmK6bC+Rccs9LTw83Q0PivN99euzffozLHWygJTXFPIvlpAgVZYnyy3zS
	 O+zYhidUTU5nnwJk5FI+fpyLWJ2dWmHOzSCxLPrJDSn8idWddX88VXHpb/jeywe+eiB29
	 qXl8+ZtSLJnjSsWUyApXqlSi3mdaSf1YvpM8fXioRVIO+bpwHjlsUmg9HG7FJXbhBRIr5
	 YLoQyCwR33I/YBwBZObxN0Evu8Jq7ymAjKrXzZz1uxZgXivPyYaLFqCCHz6ygOuId8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fcTAFNwI9D/bzvGFgxqJ43r3O7QCzr42aQg52hzCWg8=;
	b=kvB0HmggIyh7MFV6GP0T2IERJ8LL6+RDKdHZ4D232tkdEbgw0M37uEkdRoC5cje7IbrQ
	 2IQlHMl5TBEbLwNhrvEx8RQsD/8hWrELdrTNEHauCrYjJgJVlUgf1C4zx4iYGrMfZyXzf
	 YPoKIPGHULMmAFJhPTyX9XP78b3dmc6nvQwHzbV9u8FLcmzru6vTDPWr27pyqc1uaB5Md
	 FP7hZajqZxQzM3BfkKzXIPvK8u2MQABkM/WBIAogMRHqPcyMIK3KBsldSHsaQbFf2SOfT
	 IYTIfAbY6TvJRhhxks/6B2erecLAvKA9pkjXU8BrByATN8L7MG1xMwbgIjNo+MtEngA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hn3hVsCW;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA789606A32D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 09:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA789606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hn3hVsCW
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so6499795e9.3
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 01:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377152; x=1796981952; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fcTAFNwI9D/bzvGFgxqJ43r3O7QCzr42aQg52hzCWg8=;
        b=hn3hVsCWPmpqJOzsOKeGEFdKq8XhZWcWe3kgIUbeJXuOfQopglJxYrABP79qIC/MwH
         JMT+8wlkRF7RJ4jk0zZmEf9IJpsK+qdcwfNNuq2Wk54rngYc57MFwNTsBKPMAYkQ59cd
         Bg/Vui4DVxZ0vv3+yMn/+6yTsPPs5frJl6c5drPi5jpcotJsHzl5V02wYT5Fh7i7a9Kk
         vvGiyPDAXCIq78rxLtHrNcewpS+sNgTJoEcpTrV87P2n60uoZFf4jj8cms1oVxWxIi9+
         sSheMGbasW0Mtm7mYutoXDxRzDRC+9RtvaaFu2Iz0/XOpGSfLzCgjxc4kMu8ueUwhp2A
         7yNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377152; x=1796981952;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fcTAFNwI9D/bzvGFgxqJ43r3O7QCzr42aQg52hzCWg8=;
        b=w5PTXmFlr+gYxZGurTpChWTD4+NbKxeSsgyheTkchux74C5+Uz0N7gZwgX6sm2jP0t
         cMK2/cMx6SMOrvs3FdeshLhvdREgEwrkJc11iPNQdhxNvT/1UKFBN8d4Itj1bYVPor6Y
         ZXDjslxRrSVGCqBwqGpLu9jYu31FUzaS94FB7QiTEg0/2w3zwI+ycWEuEKqQo36HjMyr
         uMs+CtunH0ucbA500Sr2gU77ebQZcerOcBgO5Ar1VZ+cWi1xraPchjjvssCstyxh02w/
         Lt0I+mqdIr0juVtD4C2QGmC4DeNq8eMf6IsT/byywE9LDyBjiHpUwSLahbbtUQgyX0Ck
         XSlw==
X-Forwarded-Encrypted: i=1; AL+hErFohyPu5T3+jc3M9TA2LhYnuOtKnbM0JLaBeH6EmolXcGO4teVZbEk2KcnJwHAAle1+o1NMCgsV1K2XAeeHHPQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+X1E5+PUq/tUtP2rX4lQa//lNHOy1pWpaUquDkkZ9J6kyVSzSU
	EEfHHviz3WsLyDfQwfnBOxVZe68NxFiqCol2t1hELsO1Th1+f2uRBBUk
X-Gm-Gg: AZFdTZdml6lnu8M3mmLGHddbbSIuDH0WARIrzEVfHYMZ1C3BMDEOgpjyYZwEJjKkZDw
	b5F/aV0O8cytkSaozX+6QJbsYxpkAp3CTdf1eOrmxszAAkTnvwzRjpvLIDdeALkLHt86wf4ebHq
	C83i57SACFkzYTzLT8hB7ZD1m1xyfSqO2FDPXv4HbK96GcMye55zwQo1qCrk9STNAeaViNd2RhN
	2f7koyHkbtSFgC4FNXf0E8k/DjcZjaWqEBFXo7msoDt1KnM+0xRGuyGbq5CEnON2db9rJj4TnV9
	10kE5dBTKkasqwE+fM/rTLT8X/O1A30fL0dILkt7fV4g3uXlik8TY4ucncBsEACt3pigICHRCYn
	R+u6rBwccyed0paG94f9nA8rJM75Jd8KxoIkywOpH6MGdAntjT87MXC9WVTOwnDT4F2Hm66EsEU
	IJwY5vflyXediY6GWh7ssTwuIC77keMw2rIRSnkkPlZPTTwJpdbL7P6JBjTfD5BmsboedqD/tmA
	RQ2VeTn32SnkLSt9FOmJNbOddXYs1oVWtglcP23EaM6MhZKXs8BOd9bF0247KLXGFKnbi77CqWd
	i3SmwQ6Jqoj73b5PfN9nvD3dxZZuQjRF8Z1MZ+mz5fFaZTi13X/07K8=
X-Received: by 2002:a05:600c:4703:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bbeb8bf3efmr27172405e9.7.1796377152201;
        Fri, 04 Dec 2026 01:39:12 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2aa993sm35425105e9.2.2026.12.04.01.39.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:39:11 -0800 (PST)
Message-ID: <ebea07dc-c525-4c72-a56b-dea401fd626f@gmail.com>
Date: Fri, 4 Dec 2026 10:39:10 +0100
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
Subject: Re: [PATCH v2 4/4] selftests/mm: free the test context when
 uffd_test_ctx_init() fails
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
 <20261203-fixes-uffd-sashiko-v2-4-308ce557a7b6@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-4-308ce557a7b6@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 6:15 PM, Mike Rapoport (Microsoft) wrote:
> uffd_test_ctx_init() returns on errors without unmapping the test areas
> it has already allocated, and userfaultfd_open() leaves the userfaultfd
> open when UFFDIO_API fails. uffd-unit-tests then skips the test and goes
> on to the next one in the same process, so everything allocated for the
> failed test stays around until the end of the run.
> 
> For hugetlb, the leaked areas keep their huge pages reserved, and the
> following hugetlb tests can fail to allocate their areas and get skipped
> with a misleading "memory allocation failed".
> 
> Unmap the areas allocated so far when uffd_test_ctx_init() fails and
> close the userfaultfd when userfaultfd_open() fails.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-3a91f55a-ede8-4950-bbda-cd0b03f9076a
> Fixes: 1c8d39fa7b63 ("selftests/mm: call uffd_test_ctx_clear at the end of the test")
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
