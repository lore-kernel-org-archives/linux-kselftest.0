Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566972;
	b=IqpGlJ2/ojh7M3nmpMIoJChG4XKX9QdLR4iWoj/YOf6x8aLOJhfNyeJPyujRgZcCwxvF
	 42atrqy8uDzBlyKnLlCxuNGuPqLclqJ6BmJTHYgg4Zbj6YZ9rLsRHHQ+DEPixfL6zCuan
	 J4rbSejiPokMUv/+Cmo+36yGpy5mrUO6RtzbEm+xiaQ8bXqXe+hzaw8dSS2uwTeAAH++k
	 hMXvMMIZtQZ5SVfpbmyBMYIFvhcUh/oznXbqsE3Hy9qp98cR7CUPIjkOw01pw3gkuAA55
	 xA2CGpwJq2VBLaWa1YNnPEVwfyS5d6/SSTtwobhB5JfsON8OPRUoRDsxYE5dFf+KmDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=15qt6beTMF4OG5FhDaz1V7kjbiWiaDpOQfBQ4G88/KY=;
	b=pdIkmCHZ/gWeJ2DddUJqlrSfRYLeZvISW6ncIlSIKiCdkAKamBySTkKD/LzImLIsh1IV
	 7akpievSR6wfkOIefevkARdrrhjgoKbLZH2lBmC8kXastXThPiExod7Pil5xz1c27YpLD
	 BQtgpM39Okz6JPJtND0hw8gRL5Ya0bq1ZkEJQPevBg7s/G7yvgBam1OqcjQjxI3w3uxVO
	 yCD3fXwACdz/wjvP/PByylR+yNXaGfoji2bzqkiEpc5kD6KyZMXQaVoWH2sUBd3rj5Wsb
	 dpOCMy7sBwj++NHeyfEfH7TT+uK6pMfsn48paZX6RSyvq5VY2SsTS7SOQuQpjh9h3qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjlvNONs;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C02606A321
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 14:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C02606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjlvNONs
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9497a167a6aso390017885a.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 06:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566971; x=1797171771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=15qt6beTMF4OG5FhDaz1V7kjbiWiaDpOQfBQ4G88/KY=;
        b=tjlvNONsUFSQTS+bgG2fCmXN0IAn7oS1q0zDiWrkGKkxAlJX+8C7wrRsHk3gLIWTjW
         /BsN6VNSFEY+x5o+HfcDfumMl/Epqlr/e99W7CLS7gQdIEe31ga9KMmPbpO2GQktkd3s
         SPKagIXNaddJ1JVHstjXOPBWYAOPpEURiGJiVqtZtnYoB73atkq7AoEUn2UiaEYkxaIp
         Giy4LR0mQPBZEKO69kLZUgrQonGFMNDJIpTXDRfPI7kaXEL47XHgRbBLNhCuNGQpyoT1
         Eqw2xS/n7WlNabbz/nhEJujDgaaFmdt2wVSLbLZa4EIlwBYM5FsLZFKFHUWL5LMK6Seg
         SwFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566971; x=1797171771;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=15qt6beTMF4OG5FhDaz1V7kjbiWiaDpOQfBQ4G88/KY=;
        b=LbogbwRz2YwZgmCdDCvURZuvN5C72zwkpq2Uwpp4Jdrxilk4r/L1PH6/tNMsOWhAms
         KYvGqs5DpVtx69gGKcqjyqRW0da//hTYWcX3kub5Fs/wQAhXHjAjAmks90huaKNiNrHY
         EUH/EBWWiZ4eTf3icdHOuzVUZfwnzX1Pj+Pj2u2ou5WP6zM6pNkk13MMUA/u9lDUDHgH
         tkth2BPIHFX3wVWE4Y28W5Sd/vnusZfTzIO7nLApXcCfnJhZl1ykZgLSkSy2K9U4Oh21
         911pRztKC3TfJkl4zJyYkSe+llxHzGXLrnVb58ZbU3yM1ups6p2+yn53RsdLcONhREkd
         QzVA==
X-Forwarded-Encrypted: i=1; AL+hErGf9xTxWymZOqq4nLEtAc+gMwGlKrTAjmuxNCbblnLsAdmhsQydLcQlsPqLdqW0MbQQkEwdHshP19l7rMS9dmc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1n3YBZRWNsxt1HQDZDsSNKSf3O4540JJ6UVuoDBwGrGcfoduP
	yR6AzGqGOM99k7HYVSJjQz3DoZc9HSVizehoUgTXhE9qlflO1cV1AEDm
X-Gm-Gg: AZFdTZf0la7Fko4QbE7r+wZWWcpZqhapYePCeBcADxc6kR2Jupp4Ac/9QHkLVALnUpL
	aUZezcuRme/KW8ojeJ1hrHf+XIWJUyw9f2l2Zw94NJUJddyUmMkTm/d1TekGc7cMt1y/gyAaLcC
	RhihTUcHc2Ru24f8V46ybalOpjMauw2eNRpg44UI7VkOEu4im5FjOPfxTdo2xGSUgKK6M/jI/B6
	O7pwEN9QwZHYym+u4kGIZcV07pC5tEy6+DGAegJIusATvu4I5SBoycmiwAqCgEf/f3PQghkUBXF
	rCb7X7tev4bNwxobsHhN7mHFnd6dPwsrRcLodeT2qrI1Jb6Cmo1Kfc4grSlkWWzXafmJW/5hjVR
	kYp0w5oZK7ai6EBod7W5oSeCUfPi9EYc1+1VM9dA6Of3QYffTeZyr6bYXeHKpc4gi4TebdwtFWm
	Le5rA2rqG2xPsVuQFCJ8IeOiFaItZPMpm6scfZIJRQkK078tS8pxzAQUsTssOQD9XHHWbPJj/VE
	LZzy9tJ8j2toZ+5D3TzJD/7ZRCgNp5itfVm5l178bdu9/cZ3ASHQ4d3kLdD2RrKmXpPB3bNu5Zw
	2HqOsDXJuG7L/8vf96uuno4QBqmlm57/74ikdfOBBBrUybKh0q/pp6bpxmI=
X-Received: by 2002:a05:620a:2b8f:b0:93f:5a85:cf9 with SMTP id af79cd13be357-94a7228f91cmr1587614785a.7.1796566970821;
        Sun, 06 Dec 2026 06:22:50 -0800 (PST)
Received: from houminxi ([61.170.224.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f04c7sm697838485a.31.2026.12.06.06.22.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:22:50 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	aconole@redhat.com,
	echaudro@redhat.com,
	i.maximets@ovn.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	dev@openvswitch.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v3 4/4] selftests: openvswitch: suppress pylint complexity warnings
Date: Sun,  6 Dec 2026 09:22:34 -0500
Message-ID: <20261206141541.pylint-v3-reply-2-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <178906092420.219967.14313598876360832725@kernel.org>
References: <20260908171859.1967327-5-houminxi@gmail.com> <178906092420.219967.14313598876360832725@kernel.org>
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
Content-Transfer-Encoding: 8bit

The v4 draft addresses the file-wide suppression issue.

The commit message now describes the actual categories being disabled:
complexity checks, naming checks, unused-argument handling, and broad
exception handling. It no longer describes the error-category checks as
complexity or structural warnings.

The v4 draft also removes the module-wide disables for no-member and
not-callable. Those diagnostics are now suppressed only at the
indirect/runtime-generated call sites that pylint cannot resolve.

The module-wide disables for non-parent-init-called and
super-init-not-called are removed as well. The remaining suppressions are
limited to the classes whose initialization paths intentionally go
through the shared helper.

The redundant inline invalid-name suppression on dec_ttl is removed,
since invalid-name is already handled at the selected scope.

I left the inheritance of ovs_key_ct_tuple_ipv6 unchanged in this
warning-cleanup series. Changing that class hierarchy is a separate
structural change and needs its own behavior review rather than being
bundled into the pylint cleanup.

pw-bot: cr
