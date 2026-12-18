Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583059;
	b=zeJXT1sOp9DM/+QqB3yhdGlUr84Y30qoQOGhfpatrryxd6NjMaPmLfGMbNOj2EzgLapq
	 H/iIlPE/MJirubeN3s+aETOhL+EJgU7/NH2JA/bQTC3nWaHV7AKygKoJtQHYuRyLrQnPq
	 gyP2eCNq3HQ6bLQ9XQQoxczxjuFIu0E2VFz2Hg+XtbJTIeoMmMmDXF0fz/+WzjkjTP6Q+
	 siTX1VV9rAjfeof351A9Vs3baNjsf4oKus88tZEDbHnLuhn5kC8o/mWrVNnTnNz8yrYUu
	 KVM5J5S1re0XPwTuwYeUH2Z7lVOp8+eoAC7NWSI+3hFpYqUOPDCKaTeFOkBM4Xx15ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=GKA4a680JmhBglhQBIvLawaJM9SUpY8TzmY28915FJA=;
	b=q+GVT9olufdnIaIC4ovzDza1hDQk6qichgkAiVM0yFJ7K1RYu7Smm6QAj1NQ63+gX3Vs
	 JRu3MWqURbJ+z233z+iuMCCS13L0nZoIW9BmmNkeawNmkMb01uk/Qlpkm5uvNpkwMzpT7
	 IIFkR0nfChM+TZ/k4jNgVfGkrLdfrpP0VbI3RWrs2SgvBWZVJ20f3t6jk1bVhbJVzO4Yu
	 raJhf4Qr11qKadcRUy/ZIJiaiiu05iogT98Kgv3smsLHztTHVoBeY24EXFaz8gRfh3sZP
	 iMWlFpCRvWn7kTNPrsbdbJeSo+9uEwAPUprJstIXbCX7bM4VhX6onJqyc/ZpIGvMPNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+CpYRvl;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C93606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 08:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C93606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+CpYRvl
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so3225965e9.0
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 00:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797583057; x=1798187857; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GKA4a680JmhBglhQBIvLawaJM9SUpY8TzmY28915FJA=;
        b=s+CpYRvlk6ld09N2xCoDeU5yFNSR3yvuXzinGLq68UjZ+2EgEu5rcDXPms9nzoH2p4
         lXmo/pXTfChnY+gEJgiy9n/NBh2pbXMZcG/USo6dXC6Tp/BRzr8zBD7JNtJ5yiUZ8tWO
         mvR5H7rKQ8RRG2EYAkqYi7J73k8oS3MzqVWh7IPevK2WCz9Rvfocxd6y/lf14ILI3hgF
         yv6odR4OtswhQJPhd5IfA00HqWqTNLz3Qg5z022jpdY/MNOecggTSESwUsqx2jcY6LPW
         bDEr43V2IJ8YRCOS0ctjOqpPpb0xI2SWasEnBNsKdX+Y6f20SefvjGseAXSx6T8BUX6W
         1gVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583057; x=1798187857;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GKA4a680JmhBglhQBIvLawaJM9SUpY8TzmY28915FJA=;
        b=0CGutTMV9VEnxATFPonsdZQwm6SYvy5vNZp+b2fIBS4BYZWb/FqL7NSTjxqCncSqxM
         l7PJp9CYKCrwPAGQ2/QJHdxhX5eJp6J9VfEdtP2bRIckdZ1O3DRN5h16dxRhj8Sr91lw
         IZEcK/N0bUiHQy1FVvHYUmNwriricW9yTee1/LU1RWQ4DuraUV/lIkKv/L5iQydnkIaM
         xZPJ455BCw9dGhMSBudyKv9nDHZT9cq0olB9v+w2NvYn+/u1wkUpaHSgGR+LWitxRONR
         uHIQqFD+yTu/qsOG2/AlP+W0AuU8cXLbW/1mSICmy36XAuHa0zZFve+4t1DlDTP5VuuL
         4MWA==
X-Forwarded-Encrypted: i=1; AL+hErHtCql4JSeDdtc4tWy88PjW0gi+A7DQWFcnrUqR5sYEQ2+xvuSq+Z3Hub/ysPAUA5ERd2ASwYlS7UY9of2PZvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6NbvI4ufcuG6PrArRAlGEus84y2I/gYnY1tVwHkO1jJvAr8Qb
	JjauIemLQ+YhzZldY9djkCGy3nnNy0qAoyRqfNyXcu7t1/sUQ474+V3K
X-Gm-Gg: AZFdTZcg2SfFq5tIyLj4lyNFd1ciesYChdbnqZz2tHjCxNea+Aw/rra3y72mx2eCaKp
	9HuqbMp+C9lDbpXQIKflm4nFgzVHtgYbJcq2g1UuP/VvTq+cbHN2XoLovOGnAC5TR088GyV3EZ8
	n+UGH3VrEOhADWs9yGCTmoZlIvmRuLtsnCIBKfZuCEgQwROS8d/WYuBg+ct7lQBFVz90LGw6hEQ
	JC4rcXRbonXGlmawZrHIJjJbA7k7pSYoIg5kKHiI9cbX9KHUrsxHtga6s+mTggj4Dr954QF56UC
	O3JuU3kxl3ThujO9z8Fx8BaMFEzhgXXCfm9ODhm5w70w2oNq5+ct25tyeEHbfvzRDA/0qssxPSG
	kMM/p0uDAh3nCmfxyapMr4P7LUb6CQGNWy0y3Ifnyi+etyHgtdPnnLiU6kPLdsLU5BG0Ig42q5t
	/sdliklx7+7VF762RvHyLw4zR6S668VCRXrkxli67/r2Q0Hai6G3cR0XM/XBc7+7nBJgNMy4H3m
	cekYb4Yy5cF6J4P4fET3eGvOgpx9o1IOPUEh9HDcgiZXs8nBLXrMyc/+hrGS48ZXuweX9MLoNDs
	/psFLefN1bRRpUcJmXzIYJlF8mEc2IIbA2xMsHX6uJGBXkPpBwX8i2HEh713jktKNg4ZblcnxfQ
	=
X-Received: by 2002:a05:600c:8283:b0:4bd:8348:62c1 with SMTP id 5b1f17b1804b1-4bd9e12966amr71506175e9.15.1797583056744;
        Fri, 18 Dec 2026 00:37:36 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm329636405e9.15.2026.12.18.00.37.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:37:36 -0800 (PST)
Date: Fri, 18 Dec 2026 09:37:31 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/27] landlock: Selftest fixes and cleanups
Message-ID: <20261218.f0698999ef34@gnoack.org>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>

On Thu, Dec 17, 2026 at 06:10:50PM +0100, Günther Noack wrote:
> A collection of Landlock Selftest fixes
> =======================================

Apologies, please ignore this patch set for now.

I missed the feedback from December 4th and that some of these commits
are already in mic/next -- will send a v4 that takes that into
account.

Thanks,
–Günther
