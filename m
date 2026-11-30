Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020989;
	b=Jt8JaoBZIvcdJvRQWQNRFjYoDtAPJUij7iTa6L9ap2EBgsXqc6OqmIPhVcYKCb8Bmu01
	 UB3L9uBJbn8VHcLnJrQXKacChvIkTg7YwWCsPLC8OSIaSmEnEo+juL5y8jzyYsdveXS6k
	 DzyL8sooe7B20E5Mu5GG2o0QKdtxh/jdLE4oQW96TwkTldlYDqlktH6OJ1xwDgpEB0ZUS
	 /Znsk5jcJMre8clE4jxa3EgTh9g1tMSiSPeoZ00mPMms+iEKNVtuJegoxdp/X/SLxhV+j
	 9K9vyHTe/tnA7cq5du8lWF8VdeHZnkf2ndhBEb+hM4XzHF3qOrPlGx0xrzBFLEJp/wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
	b=zsHsHdWnkVdCS9xFyCFN2d/KhNjifPUr8xVt3cvjffNown+sSJP7SYZJMzBRlqoJmPg+
	 2f1PXiTFunlTxAfArodHzbv4dUV6ovJVKkXvFkdBMVA7o+7T2cYWMSJdzyftq1MEHnJQH
	 BJ/9VvEPraO9RtPg4i/9RctvzFgbxH0nVvColEmcb/Wk+gvrR4UgHNSXp0znxqcOaKMyu
	 sXuJkpVVcn+K4zldPVqLT8hOaJvGGSH1I6jxEp2WxDWaN2/V5cjYhVtMGl4XkQuH4E87R
	 RPOgbbSfcrGGbwEyZF8f8ToNy5z5O6iK9NS0nEAAcnVne7lKjdz80nAfQloUrTTvxDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=TA4rcLUI;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6473160A3822
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 06:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6473160A3822
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=TA4rcLUI
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so14901935eec.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 22:43:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796020988; x=1796625788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
        b=TA4rcLUIuoJpVJmj0Val12fSI5qEiV1YNJDTxE9FgEDIbv/CHi+3FKYvHxVxO/xPIk
         fbsl/8yF3Q+gGB1BOd6i1YJlSeFLEkBxaUtHcPsW/cfNaY19lf3VTuZZFVdH19gu//7l
         GtdyDArBkHyKZx+qnw1AGneUsXsuf3IjQ9pXSpl9dGKDXKyQg5PLfwRAzT2OmIVFKi+Q
         ciw32/ScS4dmFzEOnRTIZhC4Dfs/s3y/j+PUcnMaPWEL0i3SyrMiLlm2bmw5lhWujphr
         v9Km6OgPxz6Cg4rfXDHYvX9ngM2vfmHqpbIyJ5roHJ+mFQNwfx300pH4+MxMY4rodRg1
         yomg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020988; x=1796625788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
        b=Az668z9wM+K9wOsWLwpa/QCq9iW7kAbp/E/hMjFr7trlW6Au4pJtFaJRIDjsrFg3ja
         eHucSlfhV2Kr4pJd7pPjiattCoprTzYHAHgvelcFrSqxwFKU5EIhDPiEn9tcN82IaXIP
         mGBzlyfUlv9WCnftfk2HJFP9En8rRStzRVHXyS0HQfaSUOXkt2C7lc0EC3iG4K+fP1Cu
         epE8pSTAzdpmLRitaG9OEUU9LN71UqVGkQ4E4CzZzB3a3lUC9fzSUs1220znY46GWUBV
         lLPSKOFhAOa7sfexmjxKfiyZOQV2+QOkB25HHf+KlTZegwn+NtrG71LEmzIELIs6xa9J
         NfOw==
X-Forwarded-Encrypted: i=1; AL+hErFJF8+NB+rATrh56aTwL8UMuEG8MYMjGHJTY5alV2OpCBjSEYKWppBnv9rEug/4OS98h5ROOTdat1uORtpCluc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MM4eldeq7GDgQSQ+wgUu/jQ8DkJGoVpfYdgSCKgPVd4z1kz53
	8ik037whawRHaoiVTgrLHi0tIVogjf79vlKA1RXz5zbSR/QoEpoM02Hry99P1AuZGNA=
X-Gm-Gg: AZFdTZfVm/8XT3k9ZFUAofFDuIKQqf0xldDLLjsb8NKVgfxxYgo+CtkxfsXo75x560d
	TycRj05pnKo8oRsN07Lem9uGSAyXTYYkWJmb/4RGg3FIvTAj95GUloLKu2mUaUUErK3xEgd0N3d
	02FRFvfMXKxAKfW9cOiQfGzfWKyc8rztaq1RMDFwjlGCxaNC6g6sXU+ZZnpz6YAKWTsKlklpJk8
	dtgXn5E07DVTxFxIzoVNtsnhgWLQaeIEeNGc5LmShlEvsDxiCsYJjmUVibNOnPXwKOtRz8BrRtR
	yhWvFzA2nMXvusk7lR51emWJSGIXht1VT8+Rg3cmNGIyPCrmfGBrHkcMs8F1YFXy6Brw1Sa5OT4
	BPBFq/lstgAYZNSkdGu2QGRBhgVfpdbeofUD8FYUXbS71QdEA5YPxA+K0gMn4iFNkhJ1YMFGPPi
	i1KiHp/scL9qv5E5WnDzROHS1NL+WHFiBo2tw0scJajI481BfSV7mmkoyXsQ47CVbvRMsna+XKd
	o7ZNvHU2wM6G5dLdPFesLlDOC6/nSTLHfIrFJYVoWBIgfxfSMLkq4/WUacaZl+nl0OIuZ3H66sE
	c1rSKM4XgJ2tgoElhOshLmLeP6Yhuo9mByTP9z54eZOrHTCR6E8Zq8ag9tVu0uYO0nqTK7hPeHt
	xnHIYYnmfhVYpbmpazC0BPi0lYMhfKiovNE9I7BxHTp7NPg4C
X-Received: by 2002:a05:7301:d194:b0:35e:f4ac:5f8e with SMTP id 5a478bee46e88-3856925be77mr28510107eec.0.1796020988533;
        Sun, 29 Nov 2026 22:43:08 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm94744995eec.15.2026.11.29.22.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:07 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v5 10/12] MAINTAINERS: amt: cover the amt headers and selftests
Date: Mon, 30 Nov 2026 06:42:47 +0000
Message-ID: <20261130064249.1874523-11-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130064249.1874523-1-omar@blockcast.net>
References: <20261130064249.1874523-1-omar@blockcast.net>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The AMT entry lists only drivers/net/amt.c, so get_maintainer.pl does
not find the AMT maintainer for changes to include/net/amt.h,
include/uapi/linux/amt.h or tools/testing/selftests/net/amt.sh, and this
series touches the first two and adds selftests next to the third. Add
the two headers, and a glob that covers amt.sh and the new amt_*.sh
scripts.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 MAINTAINERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 05b2d9e36..067271943 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1506,6 +1506,9 @@ S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git
 F:	drivers/net/amt.c
+F:	include/net/amt.h
+F:	include/uapi/linux/amt.h
+F:	tools/testing/selftests/net/amt*.sh
 
 ANALOG DEVICES INC AD3530R DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
