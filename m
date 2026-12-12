Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797104470;
	b=lsCYi6i0VLtQn8LAHvduD6bi9c32M4eSw2yi5NnmlfPRkwrM59znfcLhKPbMgwSPg6f9
	 /O/jEn63GB+UmKNXH2mxwWNMXL+YUeAVIAGTGfd9T+hAXZBfFVgH6cSVEhjKowRHLMQP1
	 lo3XcC0loR12F0sWy8Hr55x5aicPmf2rj/z6e5768O+0Eizcii1DuQiT68Q51ttFb61i1
	 3pqnOpySUe15RjtLzcNuYHAAYzTg/XIAABX82W9kSvhprqn5Mda4CRNb7yLQwEgSaLXOK
	 fjxPlV1tz9Es949ApiUCmU475gcpR3kydUCoqX8u0KL45PnomyZhw+wuIT4HSZEAm7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OAD56Q9TPOMrMcSt8mAKq9kFYVFhgc21yXyJgiman+4=;
	b=GYLv3jIuFLtsO9UQwIYlISt/x6czpcPoiK+04wAfGlEcpDeWmFemTfazNe1B377UClb2
	 r96Pml7PDJQ8merGkmakkNfm7/GD7hcjAsswJrjKXQ73NITIlWvK1imsECGdx+yOkjTHh
	 NHYwsLxJSEtmt+WCxpVpZdiRYLKoJ7d4HsftODyM1doabGLIcWLsVSu/WYhse27NoAKDl
	 h3ddZ8sosj4Agx50h7EbqsjPTwV/9XBmMnHsp0cTJNjLzIum2EgbsxTUodGOWMKSwNBaH
	 YkHeCH0nuZPWjHyEC9mlMKeokpKV3nfNCy39VwoqQoPadIGXVQQd97rkAYM8xis7vww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxHLEuoR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6029D606A31A
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 19:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6029D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxHLEuoR
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db23d8892so1736208d50.2
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 11:41:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797104469; cv=none;
        d=google.com; s=arc-20260327;
        b=leZUHQPc9kfp3pGyQ/8Z7BkalON/GaZKraZ4mK770oWdh3m6nqjeqcP/gtgNhNuf/J
         h92/FZgM7axWhddvY2d0HB0yFCPbYp2E8z8qKtiRk8x2+oEMeZXGjPGPcRYd/0HLbfYI
         q3O3pMhQ0yqCaWVFHmI+V/Yz6yEuLjnPQfaNJanZD58283mHDnj7lFdoe9Ma0W2Gv0gH
         ZGfbzbWXqfz4xBwKxFjM9lA95USiCKAVBKTWuooUtHKSm7y45ptw+sU2cyVXbep6iRbl
         UDOdsTR0ub8AW007+0sh4VDV7+3t3Hvnr35XX5IcLjvQ8PvoPJPtYZHKQtCSUrmpgrHL
         K1IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OAD56Q9TPOMrMcSt8mAKq9kFYVFhgc21yXyJgiman+4=;
        fh=C1so0XnuPQk6tmySoMl/Wydy1p4QV7VZXbhmQ/JcTfA=;
        b=l3PyzfCj5jO88XQM3RAiJvejs7PO3G73eof/9+rGVw9lse8Cc1MJMJ+Jk6Glq/fjLs
         cVXvt8NEXXYrc6MkkQKvIIeClG9h9XTXktfc1HFycyFDq3gWLWmKa52ChKGL+vhr0o/v
         b8094UdqWZgsrJ4eDBMMxvESdDJhU1rTqRfQLxfuEnp1XIApW8BabcHBTEgIG/jUfz5T
         3BgoPkE2K51KYcbCfcR+J3iqzkLe1zUz4du5M1++cqFG/QTiXkpDgKE/XE70cXnMCYFL
         1V1QR8GxCGiVTRMAUBxfoBsIRoY/OnQbNiENjvjOVVivBuwxIiIUVE3Xcn/IGAjTN2eg
         SR7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797104469; x=1797709269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OAD56Q9TPOMrMcSt8mAKq9kFYVFhgc21yXyJgiman+4=;
        b=lxHLEuoRSr8sc7+tt5sHmFKRk4Df2SRW/qEwav/7KprYh7xripgwC0VnmYu0iEU7xN
         YqZev70L02M6w+s03lxxgW6gInLHb4UeqimgGjd5r1ZdkxHGAfTEQ6+XohagSNGQ1mjC
         nt8xRd90acwqtL2sJG+ao/kOYkqF/6jDyD4V0f1UYbXPA1L8n95lQhZb0dCHZ2LWUpM0
         scP/dwBQpeZhIS5a+ex5W57sU5DlfCBW/Fx8J8TgYzJn5XdeJxLkvG0YracHN86vIj9v
         081Qz5fQXq3UbhLcKSjGqM2HFgewzLFSdOjw4rIVy6dZBWmXKRIX2ZY/+c4qcJKOwtMc
         tzFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797104469; x=1797709269;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OAD56Q9TPOMrMcSt8mAKq9kFYVFhgc21yXyJgiman+4=;
        b=Tp7he5u5QgS3JKLegMzozAuyTJxMuiuIqWQMI9kL+MWLPFPk2Pid4uHMhLKo/n2SbT
         hXU9YZbZP9Vo7gksLB7xzdqSV8ymN75KJQHvAL0ELKJvpHwC0RD5K9uNgtnzEOEZA9+q
         dpH8wTFQOcJM8x4pxSz4qOFMcch/d/41gOgG4LqByDYvcQXEAi2jpHkamFgak7gnPP9T
         qAMcey/vN7iFWaqI58ZQh7Y6a3RcZYNP4ebUWWy+9R7EGLAyB2GLUJBMwfXOUm9S3P4T
         hIJ2jy+432QooNO67Job71BHz2iGOPTiQIml5ncYBc+Qqn14+yLkxsfpG0Jvq4Jv/ukM
         PZIg==
X-Forwarded-Encrypted: i=1; AL+hErHqFv5mqCF1xDBdIjMzMfg/XMYF2/bbLjIEBNaewU9Eq5kkchZVTExI+HcQyzCBZWNs88k93vG1VoXEK1a2hho=@vger.kernel.org
X-Gm-Message-State: AB4q+uF82J70a+jOzCLBz7gK+r01yCk2I9cf3cSqf9dQNm7VxQ+rG8oF
	k+S8FTnu+DsSTBkWvNe1LgR6QEb6TMTASUDhLDWT991zhoqQ4mutKeZk0jELVSU7VBANe8Ab8BF
	0rva4ZDOCsRUD9h0iB6Te0FInDyGrvck=
X-Gm-Gg: AZFdTZc9Axgw++kq1xlvDFYnOumd0rxVzm45LRCemaKrMI2aasD9hW0oGgrTkqDjzGO
	81xM4x+yGxz2jON17ymBUGG9Em25HqGlXyZNxN4Vwby4Cjyc2es6qXrMTrZyjzgLxXThKCfHtv+
	+NguM4vPNsZKhVB5lvtJ5pBKvbJqoNxiB4RdXvuZ0XG/DRoqxSvowYoVJ8W7KHDoEqslanLWbgs
	vAis3qFFeWm1uqYCwgcL6j1H2cWcS1kE7r3LLwE2+CMhLEpdi3MuGyQGESKyUR2kOAiDjhVLHCE
	xh9Ccf2eD7jBZdJa9vXRjvNO0x53+Khf5yae+MXdDiETD/IRFfDLONUSb5eY1jY7y+Fp2rCgo5P
	L180MX3LOBvKXkTYuCOGi4FfBIj8DO5Q5gaz0j5enI1Q2s8pNydklmStX6g==
X-Received: by 2002:a05:690e:1341:b0:67d:e4c3:d850 with SMTP id
 956f58d0204a3-680644f86d0mr835604d50.80.1797104469297; Sat, 12 Dec 2026
 11:41:09 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261101194814.188536-1-asiyee994@gmail.com> <0e376ae141a7b8308af63f7c4e3bbdf3.ndokutovich@gmail.com>
In-Reply-To: <0e376ae141a7b8308af63f7c4e3bbdf3.ndokutovich@gmail.com>
From: =?UTF-8?B?TXVoYW1tZWQgU2FyxLF5xLFsZMSxeg==?= <asiyee994@gmail.com>
Date: Sat, 12 Dec 2026 22:40:57 +0300
X-Gm-Features: Aa3M54o1nO-dP0K1zQmGUtmS1Yo6lCfA1ntD6Iablmpj0PALpCLNc9FOdkyiH2s
Message-ID: <CAK77STATw3XRBUDBf-yxQYd=Nvins2ue8HgNGDaXgW=rs+gA=Q@mail.gmail.com>
Subject: Re: [PATCH] selftests/ipc: Use IPC_STAT to get queue information
To: ndokutovich@gmail.com
Cc: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Nikolai,

Thanks for reproducing the issue and testing the patch.

Would you be comfortable with me adding a Tested-by tag for you in v2,
based on your 300-queue test?

Thanks,
Muhammed

<ndokutovich@gmail.com> adresine sahip kullan=C4=B1c=C4=B1 12 Ara 2026 Cmt,
22:26 tarihinde =C5=9Funu yazd=C4=B1:
>
> Hi Muhammed,
>
> I reproduced the failure on 4ec72f133408 (mainline, after v7.4-rc6),
> with the mm-nonmm-stable cleanup applied (the one that makes
> dump_queue() return -ENOSYS and remove the queue before skipping).
> CONFIG_CHECKPOINT_RESTORE was enabled, so the MSG_COPY path runs.
>
> dump_queue() scans MSG_STAT over kernel queue-table indices 0..255.
> With 300 queues already created the queue's index is above that range,
> so the loop keeps the last msqid_ds it saw and the test fails:
>
>   baseline:   not ok 1 Wrong message size: 15 (expected 0)
>               not ok 2 Failed to check and destroy queue: -22
>   + patch:    rc=3D0, no failures
>
> IPC_STAT takes the queue id directly, which removes the failure. Your
> patch still applies cleanly on top of the mm-nonmm-stable cleanup; if
> you resend, this 300-queue setup reproduces the original bug and shows
> the after-result.
>
> Andrew is on Cc because the cleanup touching this function is in his
> mm-nonmm-stable branch.
>
> Thanks,
> Nikolai Dokutovich
