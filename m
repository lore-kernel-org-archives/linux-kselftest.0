Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796262057;
	b=J964ALuCEu6lmwDugpJf1XqTEdECUPV58pLvyJ7/eG2FrUGFN3BrgV67xrNSzJ+hczCp
	 iJQQaYWkg2zyXOyBGDluB4082N0h9jrYe2chyoQkCZgXI8bAIF6HsqweMtB76cvLdnJmL
	 BBvIScphPrWApgR3QHvutcEAHvT9NFpQW4h8tuSo+Hr1e5at5Hz1VsnmC1FW/LFL81nes
	 FIHAXj0tOCAQl06/UYTWpQW2FUHd8IcZ33nG9GcEx2SbGpBVVGrmuoLs8gq5OvHCKG00F
	 evYaMmQoK5tRSLD/FHHrTp/6VTkPwikkHcaxCglC1pwxCzfheBR3DzuZy+TGyvaW4gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=h4+iPZtIXXZCNUyFh2r+pRI8mthJn+JPBk2mhunvXI0=;
	b=1uOaju6dcLQwig+NbGZHm6abYsv28Qxne4c5S9pDCG8YtLM6u1AqPiyLBvVlRwMlmxxi
	 RcdeIf/KSrnL7V9unWP5xswd554cLxQ0xMXIVmeVBLfePGo8i2fK02ab0ob0mN6dN2oMH
	 sdfyUR8YEcZg2sUdH0jYMWKpR97BGe2tP0n2QJykuc3ck+yWmY5W+mD7jWe/wbxYTS7FM
	 3cbKbpSSzqcku9emATBx9UZkqSlVf2F3IxnwQ+p/a076e5FurwHEh8h/RBySyyudd+z7R
	 Hhm5bxmswWewDEZw9i5eqEYArwb77dq3XOZPEo3c0QYhKa+vRiG0XLUjYUPmi5Qd5vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=REwJdNLp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4098606A338
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 01:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4098606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=REwJdNLp
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-194d0c31715so3185c88.0
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 17:40:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796262056; cv=none;
        d=google.com; s=arc-20260327;
        b=IyfBjg9W5n4tDZ6tawGPOAy6cgxjsdgOWi3M+h0QHh9AXvelJGdC/grEL+Hc1qXlPR
         qbbFnOKdBMS94m0TLAGw6hS8DYY3tRoXzfjQ0dYI+f+0Nfr3PO2cp+UaSNgqxk9kuHy4
         Evs8hhaFErdyzKtK/rZijIg4t5slj0Vae5WCMEzuWxcaF5Pqh/nAfGVkMdPdlLBblqWu
         K6HdDp/Dl8SUoPCsvcIkLQa4bupIgn4WhK40EBqV33uCAAa+qcnpZYTvMdh9d61eoQJR
         1vIjswjWiXcnJuz3ZzfKS0uoGBadjo/CsyRAOgTY6q8qDrRup1wluGyDqvzz880EJpQc
         w1AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=h4+iPZtIXXZCNUyFh2r+pRI8mthJn+JPBk2mhunvXI0=;
        fh=MeaE2/gem2YFyJv6MRY0oAWJuqSuX53at82qLueR8oA=;
        b=AGPW9LILikuYQELxD0ITx1WVxqhVJMh9ehDD17+kcpWBiLOyYGPw2TiUQX6ut34mt0
         8hEbb9p4USsgSkS8n3hDeNTkmdXsM9suygtiGlACQETbW6Ps19zLmRUJv2KWhlav0i08
         OL0TWERxNunk3xeBDpG/rEsTjQtI03DVDnZ2C9jdDIVBd56wUttnGHoF0CZ9No4uRb2l
         LwbQHvgASyOdCRME0sBoRsxApF2P9vG1q8bznxfbBVfxEsj4BFohFdXicFWuHCe0Smd0
         oZ+a4QmWbuS3AiZmaQgg77OIB6oVtpUETMOMfi+h1UFDTZIUwbDZ39qO8cyDktQ3OirB
         GRGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796262056; x=1796866856; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h4+iPZtIXXZCNUyFh2r+pRI8mthJn+JPBk2mhunvXI0=;
        b=REwJdNLpUSSYf5m0HtJFySqmVj7rd/xqgP8lXEFCOCBK17xwx2YVelWSWOd1YV38Th
         yRK7Gnv5h6h+39Y0kG1kMU8VtFB33WZuGLHrJPA0WTVCjemMpUl5jMSkUyjMl0vXw4et
         9lOSry0kv6Nbvgd1DL//ixtaMSxa/3cY9KTaQCUUo765W7NhJw/LxP+pzhY38sLjlEzV
         Z6OyVsocwWbOG4thH2NYxWtev56yVkrBDuP0hcztX/4sdNOETYPBFTi9YXmH2+6P1d0r
         MEFwewzzfla3n5A+8cKqS7uq4aJJ9W+HBQ74t2jRoHYt18068kuGul/WkIeXAMr0xqFf
         LsJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262056; x=1796866856;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h4+iPZtIXXZCNUyFh2r+pRI8mthJn+JPBk2mhunvXI0=;
        b=ylGe5p+Fp5pYSKK6eNwlmqmMeaBNQYh1wTEyPwcCwAXpSE/9K1+tL+lxAIxcGk3AY3
         QGr965k2kXVuPnPQ/MeVP4vvZo4X00v2bxP2EtIyuTQA0xxzwYoMgYZ3IayjChu8EhMg
         lUfNzYJFncAogIJi3XE4Vce+VR8bO3a9OycC6tbULOofM12rf24UP2CQ2fzt8uekwH+1
         rbATPpHVjItKucCcKR3aIr4bND7RQRvgyRiZPuG2IPoCNn5qYfK0uWowmcak6qq5eM/u
         0TzCauMJonB+RG+8XxhffG1k9NGfaVbEQzoa/o5yTf1oImpMFLCsELkFeBkXUgmWzq+R
         AUTg==
X-Forwarded-Encrypted: i=1; AL+hErEuzEu13R1OQYdi8i5Iytcd/1/D2CCg72rwDEtBF2dV4oVr8s9o1CIZ6+hC9AmBeWkuD86NFwjyCfetmeO3GxI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AMe+XgCIFOXaXMx2qNtJKMb5oqLUfqoU+6+nymj9LTsfi9QYU
	vre0vJBG3VNvTFdZSOlXPqV9KXpzp2a//JucimTp9KTEwaNU8PLILBOuGe28muWOvBWZgqn6F8a
	onoUymxk/dbfRGMJErIqQYleLTeN4ZJFq5XIGNGE=
X-Gm-Gg: AZFdTZd9I/9ZL2bHAcEEkNQc5iBGGoJ7RUP/HMOng+GmsEQx0UrwXRGraMIWqjxEBOl
	GrPs+SiRIgaqVrJ/W/Iikmki7JQxdtF3xGuh++F1Mk/AnCzh0RkpV4jnEeTu/sI6Zfubr3j9aNd
	ngLzPLgP8ZVuWF9VoyOVM9U+Yep3QJnduCUqM/kdyXam0PWnrGL4OpQSYi05OJRSiyPH8C+Mir3
	4zuVlUZpJtuefhOWtIHQaeSkAFm2YoUMN+dG+CIEmGHhLPBBKMEnUq55kGYIJMPCnZ2nBiA01OL
	BKDBbCsQhqtqcykeq2FtOg1BhkT2kVSVWvmzLcZu5uFizsle4LSObL8XtNVU/NkVU5z2Av9cRiy
	S/nP3SIuXCvckpI/MigJ7pg3Y9s/PFcGBM6gu5nwbeFJDaecDZ9W3afNGk9QhMjbnAKxnNe/lVe
	R4kgZhvRK8KJ7IUmVyTj4zuTVFM2opE2IpEJmT8XK2PketpBtbHfg=
X-Received: by 2002:a05:7023:e42:20b0:143:89a6:9e9d with SMTP id
 a92af1059eb24-1b5cfbc264dmr134016c88.5.1796262055052; Wed, 02 Dec 2026
 17:40:55 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124020814.1679635-1-jrhilke@google.com> <DN4PI3EAYYBF.NM3BHJ2OYRDG@google.com>
In-Reply-To: <DN4PI3EAYYBF.NM3BHJ2OYRDG@google.com>
From: Josh Hilke <jrhilke@google.com>
Date: Wed, 2 Dec 2026 17:40:40 -0800
X-Gm-Features: Aa3M54oTrvZut7IPEXBA1NrqykNMkLT3H0-8aqEFPtBvBLpMKSjsccZCNFO5mwc
Message-ID: <CAAdrzjuhXwrs0NTFexN9KvicKKLtHuvK=+rpFYbLtGT6y-8Fiw@mail.gmail.com>
Subject: Re: [PATCH] vfio: selftests: Add NVMe driver
To: David Matlack <dmatlack@google.com>, Josh Hilke <jrhilke@google.com>, 
	Alex Williamson <alex@shazbot.org>
Cc: kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Nov 25, 2026 at 4:12 PM David Matlack <dmatlack@google.com> wrote:
>
> memcpy_start() is supposed to kick off @count memcpy operations, i.e.
> @count DMA reads of @src and @count DMA writes to @dst. This only reads
> @src once. Please do @count writes from @src as well. e.g. keep the
> first write and the wait for it, and then queue the other @count - 1
> writes along with the @count reads. Once the first write completes, the
> blocks already hold @src, and the other writes store the same data, so
> the reads see @src no matter what order the controller runs them in.
>
> Note that max_memcpy_count will need to account for the extra commands
> (2 * @count - 1 in flight instead of @count).
>
> One possible concern with this is SSD wear. memcpy_storm would write
> around max_memcpy_count * max_memcpy_size (several GiB) per run on a real
> SSD, for each IOMMU mode. That's probably fine on datacenter drives, but
> I'm curious what you think.

I'll update the driver to do @count writes in v2.

SSD wear will only be an issue someone's running vfio_pci_driver_test
in a continuous integration loop. It shouldn't be a problem for
occasional manual runs.

- Josh Hilke
