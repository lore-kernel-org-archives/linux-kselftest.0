Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377419;
	b=q+5xu7fasod6dNn2wuvvEUMFnuzCRfD8tc1U+VyEurztcqbxn8UXzZ67skiGjuh3xkOG
	 yn8SPJNkIyg9oC1MEZsaAGloJbYi9iCw+XDCcGkYkC8dJGEesj1r2YmGZ5zvl2RMOPLYm
	 gYPprD/3NsOWxl0uW8gWQ+72F1tN5MfYqUBV7FeRLXORB6xwcFDSJnRDJqaBLf3nFKaEh
	 5km7XnnGm3Ffv/8oXjB+3VaroIy00o0KT6IwJ5efjHxe5R1g7+m4DyV3wzvyWveiWo6v+
	 TZ9OisACwALScwdCc7uHE3w0exFzddJh40umyO04OBp3cJWeuHzgQQ2Htoj3/dqgyMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QeAofh/BpQd/QKvt1TWOSnbg3xWGiRpskbRlxSY3NjM=;
	b=e5Wwvz1VHJB8mm6lwJKS060vPU4ZZS0d44B12QftMSQXpTEGSpkSykdKwYiX2rCKlu+G
	 OqMVsrVeWYfmCRRnGzTSxz6w6GY2YWTHiDhE0o8w4FyNhO+qc98YunXaTPW2gqOHIFW0H
	 S+BO0yQwEbi3W23jyTfz+gy96DebcMoB/vO3DtmlHpGIiMkJqgheRGPdVvbatxbuLu0AC
	 kXq+IXCwD1knJf9u848LSFRNb2l2LSFzcUw6Ea2m6N3EDe6C3sjHxz/UEub2Hr3AzT4bt
	 O6Ny/XfF+8SeM0KVVNHH40M+pXwLtuCzI/hIacOEkbtnX94AUqgDzOyuWrnrBEbMBgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBSCjgXx;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0C2606A32C
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 09:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0C2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBSCjgXx
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so2953035e9.2
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 01:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377418; x=1796982218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeAofh/BpQd/QKvt1TWOSnbg3xWGiRpskbRlxSY3NjM=;
        b=xBSCjgXxjJ9FG0gMHm/sGtRlAU6w9gNaXNf+z2zNQ0pDCNJu9SQWSA4fnGSyvsjg6h
         B0K6BdOYuqEA6c8GuhZ13hz3VdT037C6qtpuY3Vom5V7FeaL98YxWtsRCMj0O+ce/xrZ
         B9nrDuxNGC/yRgRfKM3fmVY4wu5exAQHpy56S8CtA5Sib3/VB6cJobBSacOVkz3kR1Ny
         GWO+tVpChPrDUbjvqBrUATw6GnfjHs7f23A2j/hIdtwyibyYSpvdJiUH2H+OR3ZGQZ3D
         r2a0Z+FrUwITKTUAeoUosy7X409132aUi85V0xy0ynbvm8dCwq4u/Fb6kJVFmVoWdPEz
         NC/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377418; x=1796982218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeAofh/BpQd/QKvt1TWOSnbg3xWGiRpskbRlxSY3NjM=;
        b=a0c3SrGt50PMXEJp7QM93KBx4ymttZeOx+qVStPgedhyclV5O6kDul3nsRFUKXdHK5
         GoExr8/3uf80tUL1hujmGprXeHEOAqQbe3r0pVMIbPJD4mRrZrTfTtWMeDLcBOMMRGFt
         S5BhudAfpMEWI3xh/IMKWYAaCDeIm6+XHZ9yW3ZJYIwbjMydHjwPqXr+Q+07GQDm+BdM
         FdrM2A//Q8H6kngHQYtP4mDgbTB0LvDPde3ipAPraCyMfU+EgyB+VKGiYPTc7FlJsw88
         goBWJPcVwP0acrrPNZBRBw5aGY2r9FD0wPouI/eqVWy6o28PCcTLV0VVGDqpDAhlVb6O
         gDeg==
X-Forwarded-Encrypted: i=1; AL+hErE0rTK3xGGSr9rC/jIk+su2MwpXB9JaVsvneZ9Ki3Gm9qnEMbgKWI9KkHHn4GfG0pgJsPesZHzpQBy8KkI1PYs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4EKvdrZ9hVpv/d9LbeVYAiNvXxozXK2gs9sAWuFltgO5vndu/
	Y+R+gMBfK0FkvzQpWwsQ6NS6NRHkfmsCNILX/l0meVOGbNnaI6NqWnKA
X-Gm-Gg: AZFdTZdbPujzW6nWSOTPGxIiSBN09kMDDAfsnFI5O2n0EpzX8IBoJVAnEMFyWlezzIC
	/jXrv74ePNwhco6uayu4mwubOUc8Xb/tAnX0qn3bF6fJVcmWCTRRLO6gOVUmcpw1/qDz/uv3kF7
	FtefUyWpR6kYPHGherG6mbqtFzQ96jAnX0nlkBee0Zo/fhft4RMjAYCl35RNt8bS4DHzCdCNlY7
	TzgkwCtYO2ewf4UoHwXIgwYtJ7OZtzqWd/sMUlQ8xbeJA7PUjLTaAwr8EdaOCofpwc0R8nqQHXK
	7nt7xWB5Sa5/0wthck6PIUlnV8Nr5Hnu/C0ET1m0C7FIdaYU6/N5mPNg3+SvrCMJdTCtQmkhFZh
	cRblaaDiTpOg/GOJ4N0XtivoAOpY9W96f6dFFOvJDGlTPSbaW2NyB1GLMVa14+Q+84DnS/5RCTQ
	nkeRCX2ikOo0NM1REj0+TLfOmtkXMUKJHeN6t93CpbIhbW32A6GjS9LVSuMssg8+JK+oJN1xk9Z
	le/4UJWV+y3GlD7pLs/r1hcsdbG9M7CPKMZKhPDjgDo7iB4yVKsbRbDaHDpK2StpR93vf5CkANI
	Ym2/T/LbIIzDsSCjXDNzbMRUbKAUYg==
X-Received: by 2002:a05:600c:8719:b0:4bb:abe2:bbce with SMTP id 5b1f17b1804b1-4bbeb8ee94bmr24057925e9.29.1796377417800;
        Fri, 04 Dec 2026 01:43:37 -0800 (PST)
Received: from thinkpad ([2a00:1370:81ac:4181:10b1:754b:3cfe:5139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm40904295e9.3.2026.12.04.01.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:43:37 -0800 (PST)
From: Andrey Zakharov <dedemorow@gmail.com>
To: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org
Cc: hpa@zytor.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrey Zakharov <dedemorow@gmail.com>
Subject: Re: [PATCH] selftests/x86: Add a test for ia32_emulation=
Date: Fri,  4 Dec 2026 12:43:22 +0300
Message-ID: <20261204094322.92475-1-dedemorow@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125120226.1120235-1-dedemorow@gmail.com>
References: <20261125120226.1120235-1-dedemorow@gmail.com>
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

Hi,

A gentle question about this patch, sent on 25 November: is there
anything I should change or clarify so that it can be looked at? I am
happy to rebase or resend if that would make it easier.

Thanks,
Andrey
