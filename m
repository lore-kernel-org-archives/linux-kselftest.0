Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251482;
	b=xGGEyDxZfzn2zIX6buNmXtvFHUasKfZv3DF/RWOqRIusrrC9O+vwNx8dm+F3+BhDmx8d
	 nfsacnT8tpArscOG2TB1X9+bBVSh8DroVp0TJgrd/N/h/WLinsKN8L6P63Q7OqIpMGuJN
	 bphhkuIhtuCfbB3SW7PF/dpDOs0cnR6/sk248sUOKX7Q+fAEa3JlWVW7Fp+1mwyoltIao
	 BLYSjS+q0gTmcePifujaIZpC+CUuenGol93TPo2e0hXvd/w78sz0MvPN6gEsj+vPJYN8i
	 9Sxgt5YZndI5165w7ogdlhCu85btGXEBCZ6txOua7x+/acrlkqNc3AFjNxLgfKyaYBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=aXUc3QrEgrFbO6wWchbSEqP+lx3zrfrfjwxOG7P5aFQ=;
	b=0/fGbaAJMA5RYUvL4LszTtAQgcSbMvSJDJaHb2DlZo4Ah5Z5wKet8TptI9uOqHPmtcUr
	 pV0oLaI/cQglSXMsRiEmpWpDrIiBLoncxrmjSNG2rbR0T4Y/InwBNClHWLZ2yb24vBzcd
	 MwHtKJZIRhktkDAzJHdyUBjxOPw/8MD0cKPzRF3CpwsRtqvCKQACqzcENZEONazFL2vNA
	 Rrs/lbS11AkBG4CzdnsOn4w7R+e7mZKEBOcwsXeEEb2JsaoapnSBEjH54p9KOkrJMM1vk
	 aCSspK5mwZZ/D0r2eE0WfrziMqeyDFgNDgZzK7rPctodgGup9Ir/htS3e2DIHyY4YBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=c8hOWJRk;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88087606A32C
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 22:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88087606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=c8hOWJRk
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67a3f0c460cso4441003d50.1
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 14:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251481; x=1796856281; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aXUc3QrEgrFbO6wWchbSEqP+lx3zrfrfjwxOG7P5aFQ=;
        b=c8hOWJRkRIyE/o03aj+QsmmDwFGPbKMcNJpKIVMseE6Z9HJ3icIXYUpigZwlBvxfg1
         9axXKRSz7WUfBNYZfIJZyzS9JcBkYkwvoaonqGzN070FCe+2rLHurpw9xrwfHAqbQSB5
         hJGx5qHqk1B/hao1GyOZ0TADNAp2pZZ6IjMFI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251481; x=1796856281;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aXUc3QrEgrFbO6wWchbSEqP+lx3zrfrfjwxOG7P5aFQ=;
        b=ydNqbrXHQYhh2nKIVehJPaEyyujnMg2Jr2+3F40aUt7gD5+2RLM84beF91xcVDmo89
         QMkLAgNkR2IwkOz4KjxYcSHk5QSqoQbWMxT1f4+sAfFzgGDI+MNpBEFRKzSJ3EZcIPjG
         DeVgfXl4bDNwi7yRbrfyvi1LFZl1yYZpW7XkiSPr0uSj0rBpR6/9wvvPB6Mw+sKNGGAp
         lZ7zfbQO4iRKjTpE2gmRSWZBWc7HZV3KjDOESO8eU1jq3n1M/5nQaryi45p2rEqAQYK+
         hE6JOWuwq52ZRKd6TMCzydITvH+34WOrXdKIHb8Tyrs8CvDkt3w+JesYyUeYXgaA2C/q
         1u2Q==
X-Forwarded-Encrypted: i=1; AL+hErEC6KwdpwMtc/mHNFnVK8yulJ9F3vLXlzNV73BG+Xrpp+LQpLG+lMJPUI08GKSLGkIt4eS8egEquK7PcYXjwsc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PvggTYvIKxpIyS8ZP/X3EEQCHK6uV2yF96NucpBRoy8txbKPb
	nNEOKJyeIwAuSIVSoPScSBsxQak7nUfwVEkTJZFlFr8gX9iB1rWiagbeYdIcdbVcT4A=
X-Gm-Gg: AZFdTZdhRc7V1N3afyJMZ/89cBr5U18v7U0GHr9mE0UJOK1o5WyyvX2R/7ASaBJ674H
	273HmjTB3Md7c2GtODcb2Pml2ePOf5V/R/ntFibrEuuMvHDb6e8fRnTuIIVmxZYt72DyrQVrmBM
	LZN9KgKfbB423d2hrp5Y9chC9o9t24t5NS95FDiEJDj5tTNUQjJilSmYErdLFWotQLycOubpHrq
	3o/upd1A0gSaf5R9rtM20V3569FOhIuIGXjjGIXZOmHU2lOCD8+z96aJrvW8xsHqMEvTBeTWRhv
	WgPLgkAmMMhj2041R4SLn/Xpw9ePvc2I1jYyv0rMvXzaDG9fXH6efhB3+cs00xwi+sKLmp18442
	ktvZMbT4MsrV9zb1fPmKENJ/G8GeV54+KnHV5ID48k5rx1TDq7Sl3ogp+G466fFjQRdwJBKVGZy
	eMGXoIKyYx4QK1lHeIKq91jUZnMvQ8gI/Ft4Lt2xIn1/6+LtYJLquo0HAc5eVwGodBtDRkDqEHX
	GGaj6DEfovlux4TblCNdgi5nTb85tBpD6crFxL1zjXKb+GhE+nGmrezXPULdISDUerPF5/6c65m
	gGc0kWzycWTJeVIdzeNT11wSdhi/Cl17ZNsvPni2q86KvruWXIKC+3tOM3KcSy+vTHXP8feuQiw
	etV4gOPt9e7BswsPW+Y2JHWzJUKtq6Augdpd9be3p3vWRWW3q/eBJFDcl6cpYaoIY6sVtNZqNwD
	kcWfMuyuizT2t+rFvLmUIrnv+klvLYgZoQpg53Jqdg1Mpj55cjEYhegiFe2kTbA5kek5w75yD1e
	IbpNWLHPCCtAsjLle8S3Ok=
X-Received: by 2002:a53:ead2:0:b0:67b:fe2a:42e with SMTP id 956f58d0204a3-67df44c6987mr12589551d50.154.1796251481473;
        Wed, 02 Dec 2026 14:44:41 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df337bfd7sm19375258d50.15.2026.12.02.14.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:44:40 -0800 (PST)
Date: Wed, 02 Dec 2026 14:44:38 -0800
Message-ID: <cover.1796251200.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] liveupdate: Return -ENOTTY for unknown ioctl numbers
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
    sashiko-bot@kernel.org,
    kernel-team@meta.com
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
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

luo_ioctl() and luo_session_ioctl() return -EINVAL for a command number
outside their ops table, but ENOTTY for an in-table number whose full
command does not match. That contradicts the errno contract in
include/uapi/linux/liveupdate.h, and it means a program cannot tell an
ioctl the kernel does not have from a known ioctl with a bad argument.
It also makes isatty() on a LUO fd fail with EINVAL instead of ENOTTY.

Patch 1 returns -ENOIOCTLCMD for out-of-range numbers too. Patch 2 adds
a selftest for it.

v2:

- Name the command numbers the selftest uses, and drop 0x3f on
  /dev/liveupdate, since it tests the same thing as 0xff there (Pratyush)

v1: https://lore.kernel.org/r/cover.1796194107.git.chris@chrisdown.name

Chris Down (2):
  liveupdate: Return -ENOTTY for unknown ioctl numbers
  selftests/liveupdate: Test ENOTTY for unknown ioctl numbers

 kernel/liveupdate/luo_core.c                  |  2 +-
 kernel/liveupdate/luo_session.c               |  2 +-
 .../testing/selftests/liveupdate/liveupdate.c | 39 +++++++++++++++++++
 3 files changed, 41 insertions(+), 2 deletions(-)


base-commit: 073b7942a9a5998875c2e65a4c243212206713c2
-- 
2.56.1

