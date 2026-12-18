Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576102;
	b=F8XC/EJFv16fLXxPvmhayK/3b2Ej5axki7fbUP0fdzJyV7mZFFq2RyUTHnMhkbqCVRi4
	 Wz8AF9akbByW5UJFwEZ3Nj3zO9o+WDYJOAyzazddrL5sGZuNUg/JarNZjgGN3Tdzh0oDe
	 auKphnkORCFdzCedXH4A+JB+WLDIuTAT+WvOlIlpjJeW8UW9BoSMGrT9fHPAyBCPGfhLQ
	 GArcI28SSrNSlwvjZbB/qne9f56F2hLDxjUmTYc8Vj8YT+zG0b+9u4f+0vf3+DPF+4hDN
	 dDvE/d/rgjDLN9zNWkaDlgvUrCFxU4Oa9eFizxBJpDxWaTyj1Q9QvPeDQTz+6HtzPmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J4kCS6PUTKT6xfEYQcSCMjuaLif506B6d+IyEDf1b44=;
	b=KHdTryPstELE12Ma9V/1jGLCzLFya15ETy7tAMxg3bg1Lmflmrr1dPjN4jM7phaLftgl
	 GOR0LjwUfqoe5b21/pg+JNHem6IfZwz2illuL9txQZ/bB3WNQQRov/F8YYp0HCbQALL0N
	 QPrPzLm3Az8fjt4RwK9+SgH6Cc81MZXfCKkXEOZDTkv2VJXKAA+/fAhdxlf0dPMPdZfz7
	 gr/2dEAJY790X6CUKBd2BiczPnRIRmmT6wwdqnD4yRPQXXGnAXI5OsaTPb8UMRqIjqanM
	 ePKZgs79QvHyyGL+kaibO42r4dP9Uo3VMOwAAtwKZk00tkREp83vrkKSA7m8d13eSAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjGMrKBw;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBD9606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 06:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBD9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjGMrKBw
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b72a042330so4838487b3.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 22:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576101; x=1798180901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J4kCS6PUTKT6xfEYQcSCMjuaLif506B6d+IyEDf1b44=;
        b=WjGMrKBw+VWf4jK40/5NDQvuybtfgnUHQox+bauExqSB3sy9O0DyDAYLu/myKZTpH6
         +IhpqxduMG6v0Jyut7AktRI9cUTVI0Dk7ia3tWhhmGiwn/91GOz6yathf2LZ+OWVsAFp
         LVsz88YXgLFP9ti5ILPsZTdLno6RAgBD6eTuxOBPlxSOjua+y2VzOxuFNE/Zg6a2wYq8
         aPQhIaks1rcuNNwQJzWdNM5GmF6dU8BJ2w9TuVKRDm+GuGi+30xEqiDkDUSRlpS7ZY4x
         vcEN30YI/D6z6iA3eMbDd29917sT8cfFYgqVf1q40iY11Uxi8cBcPF17shxfykpN4tV9
         MZNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576101; x=1798180901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J4kCS6PUTKT6xfEYQcSCMjuaLif506B6d+IyEDf1b44=;
        b=wNhW00QyjbnSlRB8jU/ztbjUAhL+H8TtO12WO3eSq4a+Ls4uHrHWeCJ+tH9WUask7/
         u5IFT6ktapmx4R/SF6j2ZEzKctGxcCwHuENhn3q+K/2mJ/sAatT2aSvueub6B6u+qL6T
         XByYMAKZ6CNYuygnNyZvd2Uiv8mgJvsJsmS8ZNw8lh9KkHN7m9Cf7mG9DVxA122+LzES
         9fa0m13PnXhTXeakSsTy+oirXqZsv7tpu/aUtR5Zf4TIquYZnwigqFkvNsRycJKheJ+X
         vqZ2mf31EF3qwwOrSlZWYhEJZwJY4f7Km9PoYOM4ILDpg/RzVGi+LSN2NR08qAbm2SJb
         0mMA==
X-Forwarded-Encrypted: i=1; AL+hErGxd8I4I4iKexyS5bd7wkHruThYueRuZfFyc/xh8gNOgCpi3GtI59kJYSTubDUGOe8JoPyFu/EJJTnzRH6FCVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrs7VBPQXVVYjTEepFBm/o3eAi53fufhEOELFUna6pWDF4TgMs
	e6ghN7d2cc1fCfqFiS1abAsycekRZzTxieBQrBYj4jzpcH3EyHeLSiM=
X-Gm-Gg: AZFdTZcw2SHNHXJ7n96ZJ1iK1nrI2VmsVfcUk/53PxTU22nt+vXbdRmIwG3WwmKCcrJ
	efGvqqb26LmktgSA9Ae+bFQUEDuYpeZtpDpeUqpLbg3D4xqZKn6fimSJ1GJn9ISboAp11STamA+
	5Vd4G26Uca8QIsUuGTBWE2e+DflOvvoc4uMB2+2wQxDU0uBUuayptEvjtyhU7hAQydZUarIJUl6
	Pfk/FGg/J2fMK7OrtMrVbDaNX8N06JA2TIsi5c2LdzICFux1hXPyoUGElPzfGngXtcavIeGuRzy
	cADeo6sEjvvBVDmnlKOFVJCTMwzEwwwy2iqGt9Wo0T8Oc2fnZNjSUQKz1M1EGJYTHjsy1dNMeuG
	6ESqeFUETNStfEKJQEdypDFNTI10OyaTOfPoMEBWsgvRNLjv9FpucQ4zEiLG1pWAXprmXCdsrKX
	azBvJdpvBljPBUSUKABzOduBrx9XT3YGCBGYPwMUlmw9GGuE8wUJrPpHgAm3l5fhfmC5hBhujRu
	Y8kmuTDx/duOG/SbmgRr0WiE89IVYRTWFdIloR+oRXipSbCg4loC2myTUq1FW265L9StVoD0aLz
	PdNiBeklh++SipEWhYesYhHXVGrzz2KMMYc6jUPEndCzLyqlwxcdCEljAPZlDbqErkhiNpEvqjJ
	EpUczPBDQS3AuLuqJRuKwmj2ues8vRUjw7ahkmMg=
X-Received: by 2002:a05:690c:388:b0:8b4:e2dc:3f2e with SMTP id 00721157ae682-8b7d88cdfa1mr21995697b3.8.1797576100850;
        Thu, 17 Dec 2026 22:41:40 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7c7b3dd97sm30364727b3.37.2026.12.17.22.41.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:40 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/damon: reject empty and inverted report ranges
Date: Thu, 17 Dec 2026 22:41:37 -0800
Message-ID: <20261218064137.52665-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218021620.182725-1-sj@kernel.org>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com> <20261217205845.42772-3-ravis.opensrc@gmail.com> <20261218021620.182725-1-sj@kernel.org>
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

The intention was defensive, to avoid accepting a report with an
empty or inverted range that does not describe a meaningful
interval, yet still consumes queue capacity, can match lookups it
should not, and may overwrite a valid report, with no indication
to the submitter.

I agree sane producers will not submit such ranges, and validating
their inputs is the producer's responsibility rather than something
the queue needs to enforce as ABI. I will drop this patch in v2.

Thanks,
Ravi
