Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377430;
	b=bTfudM4Vte7EhCoiSTvDXZpfDhnsxsiAgfsfoo/mQu931/h2ecB5vkXwYPKO8vEYVpMH
	 t9ydldz9qFM9qa2TDuB8SA4rrexti8w0qufBl7XLRF7IChzWN8s46cOquPBtF1dZOFksV
	 S1Vxa77JgoQbrtnhYX3CSoXg6mGcUBwELkjs68Odsg6SOeVKd+xG+CeQdYhQG1LJYwT1t
	 xJDDXI68Eej7Jy8UNMxkKild/c6UANuk8rrnyqsRFz1tXVNea8fs5KiNqHxLBd7LSi6OH
	 R7GmJG3uxIxX3U59I+d/0CqAIB+Hc94R076zUs4pJtsxNZpMx/92KCGrDuzQuLSLUcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IJtziDBjGAD0OE7iJdKqSyMJHm0GUkbgouim0+TzZzA=;
	b=36Rz05FGc3x9CQbIMCwzpzJbK0KWs+hUM5Sa6phPQRwKRvJ5C9qLr34tBypxBbu2JTOg
	 cLDl3HgM521TTEMwbNfkgUA8hY0lZgz9Q1vUGGdzaLz//kbhQ+q90lzUZxsHOixxjFuEV
	 f+uIdNfM7eMFV6NCiQ1eCDbVgQUCefXNAA7/WfyRVjoZPE+x7wda85KSSuncAtSxvxtS5
	 e3vaJhuPCzMCHVTHEmisSi62eMzMZ9H4D4yGtEwWnvzacnXgLd9emctigVkruis7zLNLe
	 4O+dojjLfzX5XnPSr+TF0pUV8dpKdEaHPiDuFwd39H47+VJJMvCAKR2Gs/9SYV1tkIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pdCDbHG9;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7ED606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 09:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE7ED606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pdCDbHG9
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so412152f8f.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 01:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377428; x=1796982228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJtziDBjGAD0OE7iJdKqSyMJHm0GUkbgouim0+TzZzA=;
        b=pdCDbHG9sKYYgImbaP+1qNzJdC3fVDyW4Uai9urAYV8WFWq2xnMdtVQ8Ps1DWzUt3V
         dYs0BBvE+/ytbiPmNTz70uKGyQzAQSKuMXwLfm8FdFAhKyvIPtlp5XMS/aJpxurhxBHd
         tu35Z5sgLX+3iMutNA9FIaR3fgspzLOQshrz9GB7VOV9EOV43vgZ1IfL6/Z8qlfs2nmv
         ihjIcncv/2E9R50VgqS51yAG1buTHO8OYvejujWHBryiSL6CApDtScltXkzpbHqARiT9
         68jrqd/oLAjZtmkWXD1/gOLoUaQgVTUUeUBnWpOip9bOa/5Uxzqr39svIw//T9iPcFOY
         wtEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377428; x=1796982228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJtziDBjGAD0OE7iJdKqSyMJHm0GUkbgouim0+TzZzA=;
        b=fCUgNmoTM8CtP2dvGQ+z4E84vz1Hfz7Va9VGj1BleIeVOjmHULVK35aVCWuqUTeR8B
         CLg2dagFALY+pci8nDxlL98IAjtdiE2LBdRKuJ2P3HlgoKjTbu4RxVhxAovHpFTKp1qf
         cgYYU4buP4WY/umugpH0GzQhgKFhyObKOUse/dBROPQJWm8/fuVGj9on1k5lWuPjjEUk
         PccFwPgWJugvni4VwYXAD57KpT0inmBRaC9AbHg7sIPW/KgiDQIh0OqKTkF0RzjTgODb
         6tBPVdvMIE2iCUOeMwWlCwWXeKgwXax9O0g5kL20SQm2nMohrpPpNXmh3WZFivbkQ9OT
         AM1A==
X-Forwarded-Encrypted: i=1; AL+hErF4A+0buAJigrQ5gd/gEuboC8H36Bm0RLWyOl73JMSuY2RKpmfpPjQ7zUlSvF/dUtom5hXvTgBBvC83Gb2+b+U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qNf56sAqAHggKCzwu27oVrk+UDHXEpH0odH9qI2V82yBaYDmb
	z5FC9MnQ/rnY24pOy7CXVUZTi4pxNLdjLSqHDbd0dZnRP1HTkFA5wAM7ycDS71ZV
X-Gm-Gg: AZFdTZck6VSgK5Ln2qLZkb+s+9okfWKjNIvUy3DuX3l26X82NRG7Bo92cK0xQ+fJAh3
	Edjx8fnwynLAccXNiFlrfzMhHbdTdFhcqTGteZVew0lSH6BrWfcDAXpABZ/9pjziisNjMev2TBS
	WP70FNMo4+J1DH6DsrOx42KjTsLOxfUwzWJrugU03YqIDQpiD3gDRWZ2Xvd9FZROKK4xU0ozsfz
	GOJ9NWPaQobsDzB4yKLfTkl6KXJUOIP76XwYMMdmFkzfbIXMbJ8dsvjl5WRUQ9Fm2caL7fLrS1i
	yOl8Fg2n8cuXF5cJbEyym6zxl8CvP/kAlBX9n9CHFMP8uwip2s/cEabeI6w8n4lwalh/LG2octR
	NodAA4+Mx89kgDRe5PDsbnzGb5zm7QTwJ4WYkk3CAQuEypcvF+EeGUHIaTFRpLxh2voQHp2CJ1s
	oUUWXOXEzWiVgD9QFSFWfX5C7RYj0SzXkK0G2SXrvhK89LFYR/ZF8ocifEXki165CcdP5WcrrMD
	Vr3EjWrieNst+b1lGTe/0XV2KM7m/Z9uMPWZkiMpgPwPRG00r/oyc5UKrO/DTtMi+Fxna80HOYk
	yX89XtAXGrIaIWDADAYfIHkKdHSb/g==
X-Received: by 2002:a05:6000:3107:b0:48c:4f6f:62e3 with SMTP id ffacd0b85a97d-4d1e8611e95mr3290461f8f.18.1796377428313;
        Fri, 04 Dec 2026 01:43:48 -0800 (PST)
Received: from thinkpad ([2a00:1370:81ac:4181:10b1:754b:3cfe:5139])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fbcsm4239277f8f.58.2026.12.04.01.43.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:43:47 -0800 (PST)
From: Andrey Zakharov <dedemorow@gmail.com>
To: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org
Cc: hpa@zytor.com,
	david@davidgow.net,
	raemoar63@gmail.com,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-kernel@vger.kernel.org,
	Andrey Zakharov <dedemorow@gmail.com>
Subject: Re: [PATCH] x86/e820: Add KUnit tests for table sanitizing and range update
Date: Fri,  4 Dec 2026 12:43:38 +0300
Message-ID: <20261204094338.92593-1-dedemorow@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126223400.1549478-1-dedemorow@gmail.com>
References: <20261126223400.1549478-1-dedemorow@gmail.com>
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

A gentle question about this patch, sent on 27 November: David has
given his Reviewed-by in this thread. Is there anything I should
change or add before it could be applied? I am happy to rebase on a
newer base or resend if that would help.

Thanks,
Andrey
