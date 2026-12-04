Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362975;
	b=4jNbIOlm8DL7nTq2eatYaRxeExjIINtPAK6cOz+fSuaGTQ139aBIYW2qa8lsh0TgcQ9F
	 NQhUF7WbwfqpqdhPDAzlriOoe4KrJ5nTqeqGMS3SBDzWPbeTtfjJzYnHn6Xc+GWNBjGRl
	 3fQg/6KCqdKPj2D0QNYQjLMQ76hhTwkrFAMEHyiAj7uptkl+GeCaumFuP8xAXrgYF1Tqs
	 mglDIheWS67fWfppKiQspmNRT+Wa35o4OQjuDz39iLQNI+/ztMPkeMi8vqTEUbEwbLC9n
	 /xkQMA2Lwk+95Xc8u/udn7KS4XAjyB9d2J5h1EC1Iubx/62uQugi389znwpV7hyQZXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=iUYxlDzHfnynlV+7CCjBxgXCJWi1C+i026LTkb4sTCo=;
	b=ejIk7Vdk3DX/xw1+4La/4CrG+/4/mxFZlfq1Qx1K0XELuDikmZSankOb/60UZC7CxcM9
	 +VW07+KnSpDZ+m7tFHRG1u39XaMK03MA6y2gLdhXihyG6ceKKtuQYbSP2oBtmT23ajr2Q
	 uQ28T5VtRrFZFyltU5Ue+El+qMt5ejkpW9i39PZfVTp2B55YW5rTAKMtixjKjkqayzAsb
	 Idk48HlsfOTHiPS4wUiEGwl0KOmQmC8aSVtOPK8b7yrF1oWkfeeksmls/YhsCG2jplTh1
	 zI/MVLlgZN+iYBLkPn8q+IIKsKUwbJAINn+j+kE0Ie3lIu06EUEGmcPysvAOgOaJWgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJFNHc3C;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3C5606A33B
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 05:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C3C5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJFNHc3C
Received: by mail-pj2-f0.google.com with SMTP id d9443c01a7336-2f15523ca79so980405ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 21:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796362974; x=1796967774; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iUYxlDzHfnynlV+7CCjBxgXCJWi1C+i026LTkb4sTCo=;
        b=KJFNHc3C9CHpy/3lJGP2RQ76iQJPotN73lheekJmHgIzKR7CS76nqhnGtIDNLp71nL
         ErsgQKCUrJeKKaiSnkX4Vit0d9d3BH5Af45HXXmD0Rbw3EUxsH54oq0LbqyTQvpO7Ybb
         4XUNZ17QrSCZ5QY4wMUnwTSN+kcCH5+/GUQGMgCJpDLWbpq8nCDKVkgmq0R6it7K1VEc
         mOuc8E9Z2ignMqSzABiAYJ03D6KlVatdZLjKyIOCFSgb48Q+IC18Ys1sIRQIhiQSXkRn
         rxFspISdmwhTN1SvLNJQee3ssQYcHMkxL17aF9Js8mXoVDcduQyNg29GtWP7qgfuVzYC
         Mjfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362974; x=1796967774;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iUYxlDzHfnynlV+7CCjBxgXCJWi1C+i026LTkb4sTCo=;
        b=vPntX5k0gDsMdNZt37PjhC9jKST84czE8DWj6WWQjgSF7oONKDfPm8hN3aUBiA9IBp
         OLjK+Ypylq8628NDqv/pOQaP0YnftSXWdmLx1206dOlONhl1IXdM2KhWSGno/VuW50jS
         LIchtSjiSSd7k5bDomnAZSXutz/EgPper33SZeVKSouRZUev7WITA9iMl72/rRqPVlsC
         ddz3RQ6KkCnz7rruXANgFKJWfH3TgLFjl4Wtyu6XzZ1VBTz3V9FydwdfkQgrQsr/3NdP
         hToOvm3BznJLWqFO3R54wYcqh1fOmSHSqDNcK+/8NDCIAmNoayTpvakvXUZd6MBPzpGd
         vOww==
X-Forwarded-Encrypted: i=1; AL+hErEzZbMUNK3wXXwIBi2reoxpqbbwONJ237e3W6Yr15HPb2gQ/vXkt9l3Yq9n7/29LP+fxzZJfPFETVUdwVubWxI=@vger.kernel.org
X-Gm-Message-State: APuU4Z87ZfWqZEZ/U0YS85s8n4DlfjJwucgc4wemspWMMyExjdp1cFNZ
	LHgMqnydEwlL2dfpHTFt4XOj87MDAgbc6ynF2y57nBUduvqXVfCtyPL2
X-Gm-Gg: AZFdTZfD2IBkyL4BXSL0m+ejmtnSS3eztMUw9ToeYwowDB7y1YUkZI3DJk0Uvxq1eiJ
	VgYlWKY2Ic8eQ2TW5fVGVcFWkIlwFqujlyOF5Z/sqzv7IW9CGRtTwFQYEg6uSlAuIBQVgI7ybCJ
	4J7rYR61Jl/W6VtdpdU5QLvQJUn5TjXKgIsVspKBFthiCNViSwAmgATDz4vkOlLh17zkh7lz3Jy
	9ymy/6YVT4/PIxkS4X2ILhv0rLb8zMHGWpjeToUasvP3q2uHcuucpfroY3dCsYgc93XkBkvwo3f
	cCTYbTJpz30cUMZqggSyeaXbODGWsKLgut0P24QNqoKy3BZbo9s+dmN0HyqMJ56Ee38N+2sCi1f
	Gq32UwtJYyhJuStG/1Cz0tl8eDRVrn/KxKpAUeXIitYs1BJets3RraIl7oflZ0m/Bkytp7B4Cmt
	LijgvUmbKqeRtMaeFdv/niXH4ncw7L+bgDpBixRECRhpd632r7Qy49uIUzu+Ave2CntxG/p40iR
	wOymc4JD08C3vw+4M5hDKS6u+Q9RVBSJ29cpVjPsvRJmEVQ26sVKaVZmdeuL7qlgECZ0pXLZyMk
	M9ICIHXfeeE/YvNaFr5RaVl2JAMyusbWbksKEXKQ+g31Awz6IdOOtZiTIDM3LZn+O7XwQe58Ca8
	5zVjC0vT7SHZn2P5gFq+ALgD/jGQQpzXJ1G5T0kFu/bJepQzfC2WutuDzKpp+SQ==
X-Received: by 2002:a17:902:db06:b0:2f0:d98e:b8cd with SMTP id d9443c01a7336-2f1ba24e707mr6784705ad.7.1796362974269;
        Thu, 03 Dec 2026 21:42:54 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fac23sm5103865ad.18.2026.12.03.21.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:42:54 -0800 (PST)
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
Subject: Re: [PATCH 2/3] kunit: fix NULL pointer dereference when filtering
 on module
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 04 Dec 2026 16:22:13 +1100
Message-Id: <179636173387.93735.2443520067818924578.b4-reply@b4>
To: Miao Tianzhong <3514767322@qq.com>
Cc: brendan.higgins@linux.dev, david@davidgow.net, 
 kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, raemoar63@gmail.com, 
 stable@vger.kernel.org
In-Reply-To: <tencent_20FF1E9282C0868E226A309E50F70F61D908@qq.com>
References: <cover.1796351229.git.3514767322@qq.com>
 <tencent_20FF1E9282C0868E226A309E50F70F61D908@qq.com>
X-Mailer: b4 0.16.0

Hi Tianzhong,

On Fri, 04 Dec 2026 10:57:21 +0800 Miao Tianzhong wrote:

> A test case that has no module_name (or a suite whose first test case
> has none) produces a NULL attribute value, and attr_string_filter()
> passes it to strcmp(), which dereferences NULL and panics the kernel.

The handshake tests and Rust KUnit tests both leave module_name NULL, so
booting with kunit.filter=module=<name> panics when they are built in.
Maybe worth mentioning in the commit message.

Tests passed on UML with both. Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Tested-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
