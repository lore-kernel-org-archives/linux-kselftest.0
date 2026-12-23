Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798039079;
	b=xYTRzi1TZ9tN67RdgYoST/kCDGq3uuGsPqrmo6W0ch3Q0CNESxnzcrGTgRxyD+iRppxh
	 Jxi472mZAbgYO3t7gz7yeyyRGak1EiBqiUDRQNAPmorekdCGbe7Pnq/sfcz2ZSOt9QbJk
	 qg2EVgO2Le469AMzqQyRz9mV+6ZSxjGuR2H0pAn3Cdr46iYQoXrBU6HziabobBX3bg/bb
	 ZMTjzX4PRQAG6mnFiJiyCQjHprbXJBSYTWFuEVEMcPxz4Z4Rhpdx9mwwSeAOaGExip3u5
	 9ctGwF5JEyTn+xi1vUzQF2C9X7AOF7IM7fQue9NSwrq+ZclXhonkC/PO4pXq18ZTldQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f2bAKkitKcuLvWKjTIO4bW3UTL4OdIgfhPWNrvMVl8Y=;
	b=pFyL8zOU2UCofpIJKg8Vzyqpe92hdMZSuvPN0bpM/URUp4WX9aAvs0kgjjvyNJOaUIU2
	 E2h4kv2JNXzRfpczTxt1GQk6qX2HJ7nUQJrblaeP/HmSd6RFF9pOVxR0I6VwkOVq2n1H5
	 iDXPtyK6ES3OHmJ7UNzsCrtztEF+5vzWJDSMdHk81L9rVZ2foEbGsif9tIPjAO2XJ96zd
	 g/N1OpAOMuLMS6LfknBoJ0QBisHfdV7n/LLJyZvDFWZ33FspKS+syodikunJvVIStawxd
	 8lufiBBMRsE/0f+75H+tYB7RFFuSPXgOK/3fXajXS/rD4T1tvmZCuJIYP2r//vPRyUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5wHzrQ1;
	arc=fail smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F40D606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 15:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F40D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5wHzrQ1
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b91030a189so17256017b3.3
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 07:17:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798039078; cv=none;
        d=google.com; s=arc-20260327;
        b=EgqGySmfGcP5Qb99RsvnnwbRgQUJQRsF3ilBefQ9XB/IBXbWGopKifa5NFXj5A5QiZ
         alM8DfHnbblKcoKuetLcZjs4JpsWZKrH3RCf+G25+CByZrKZ6VhxYzOgOMnUrwsjSwFv
         KxELqtphVdEPIFLxh+8G2e8On+nkagcJik6GgiaZFZwq0egwwQr3PBxE5V+eu2bgD9FB
         2FLaNArXgdibE4sm2aeMutyPWSS1Zt/9wMiUhYfbXL+jsM/WS58CcHqbXBFmrNjdTk0y
         9+XQLzx6yHGokfDNacMcMD+OvSFCSJVTCMJy2sR41e5pdN7h/bclzzVYd8eiXyGB07x5
         eZ/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f2bAKkitKcuLvWKjTIO4bW3UTL4OdIgfhPWNrvMVl8Y=;
        fh=OzsmUvE2aflGBYcpFnDtGnIOgppI2ROYstgZ38HpGxY=;
        b=EOkK9OWYMFGmE1cjpoNb5+OOnZInybrse9BlgFF9TFbnkR99UIp08orwHEkEPQlFCj
         zeJ4woAnuHzp5+hNCBp1DApvM9EoK/h6xXfhsPt25VoalR9uRsEwwbwLKbWVQboW5zbT
         A9AdEZEOAUibcqLWcaHrUe9samFsdC8uylZghrsCfzegfCvVvQ+qk0X7nOMta1wHf6Xr
         uB9Vskb1c5PdkjcXWTBHvs6yoOao6WanK3BL0wDW0kl8jIj5fOt/E8SWMfO+QQ731eNX
         A8FNurLCUZ1McT9HYwDwPQEaIYZGJMLJQQBpF3xBcY9KI9l0cCXMsNQBYeCz+ZkPg2UE
         H2Eg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798039078; x=1798643878; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f2bAKkitKcuLvWKjTIO4bW3UTL4OdIgfhPWNrvMVl8Y=;
        b=T5wHzrQ1WsfUkRe0PpoacWOcjLtkyLbdAz+1xE+PKY1OVNEMcFiM3+5P1K+RmIGv6i
         36VazX6w6IZTn2VJ/ZCpQsxYmPLALzFzlOs7vtYcI7Mp4lhy4VWwt5rSVTd3ZKHLPt5C
         AFPdKAyHgCSTjEACc10s6Xn0f36SniUvopKVb9jhWTVnSVucyALp/oITTrBbuoA77V7D
         SyNlEVF9dHMBiZKz6qlZGq4byr5zI9uvBKxjBruIFnpHJRBqOQAWdzUFJZ2Wco7FTC4K
         FAqbeZigatK5wxVV99/PgLeWwmJjE45sp8SZRrFP6U+jcv8BXBO0LuaFw9Q8e++B7cS6
         7M8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039078; x=1798643878;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f2bAKkitKcuLvWKjTIO4bW3UTL4OdIgfhPWNrvMVl8Y=;
        b=Dh14kGQ+xyiFlyC9arbNGtJOSTryz5KTvHMXcuJnogMbH0vA+3YbGTPBqeRPM4HO7I
         FUt/cJPyPITdhWTwmcLtn7pUOWOzyjdURqZ36jiNGE3bXsuoltXJ5WZBnamos9jdv//y
         sbMlCE2qDx8eA/dRqk+1qNWRFZdYSf50XLgaJtTeIgr5OZsjOPXKb+HRMGltu5+gdTHR
         BFGE+81+jG4aQ3Vjqy20rfmKm9k63ntzv/nBDquxOJNnmhMm7fi8LRJJtFAYzin0odHF
         6B6jnsb8Pdxg9OfZSyjFqmuAkdKDZMjggKz/Og8p2mFv6RZy/S+NOTIy59Xl+/6XsvnL
         g60A==
X-Forwarded-Encrypted: i=1; AL+hErHs5+N77vKtMP4Es79eBYxP1OrATdYeuB1lxuPqZMSnizuT7wrK8OtfwqnApZre3dKHBnvyw34167iHEmuUwO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHamFJnv9BbJLeYmR4F1xrJUxFBVud4kq+ZXHJDI4S9VZ6Oe3QK
	nkjlcUQMHjt2hZEs61uKEmCBokJODGSc9dH1xtAWHDoGAGrOrspWleYSHyvdISPVbAQK2HUNu+j
	WE2yWRDuZh9wc4RsKPJ731J6C3fy5ab4=
X-Gm-Gg: AZFdTZe4lAwpCG3pYNGM2xSUpwglR7aHpobOkq0jQyfukZOSlPO3SKfv28/j3Hq8APP
	zqX2NPUUK8d/58q+0oYji5U9YcvrKUanhlP6Uyx2joOW+9D/mYmnlz8SRs6KTi2q1/Cc/yqBk//
	0KZ1CJexK9LcbGEINqeK2IW2U8Kz09dQshURZWecVNtHy7naOPCHmMAHhieqtTbTi7XMnFGe9Uo
	MQIPsc1PEiBNdlfUiG2xpiBlPrOUH5abrCELrB0Hj8gcqukQfJvbApCJp4wyjOYJXucSaGUijsH
	gu+Ml4D0MO/P1XZqbrKI5DoRvNO9PasxzQRM4nrSBepcgf8mFzAnw4mv/A22QR7oMbgpgmafaMN
	QfCjILyAGdacq6mu3Zru/M4ySpnqzB+Ll49JGTNs6ZjNKL9n4vm+73EyL1A==
X-Received: by 2002:a05:690c:c191:b0:8b9:14bb:fc2f with SMTP id
 00721157ae682-8b919261bffmr18033307b3.32.1798039078037; Wed, 23 Dec 2026
 07:17:58 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179790647555.33736.13837188157915614869@gmail.com> <179802600280.3646083.1912140611308737449.b4-review@b4>
In-Reply-To: <179802600280.3646083.1912140611308737449.b4-review@b4>
From: =?UTF-8?B?5LiB5rOw5qOL?= <yinshibai114@gmail.com>
Date: Wed, 23 Dec 2026 23:17:42 +0800
X-Gm-Features: Aa3M54oybC_YUvo9aqxD0ozDDLldQAThmq4HUTcG5q75XsBw5PG8fq40WlOBLMY
Message-ID: <CAOhL8pZjPQ1Pq8xSnGOYuH67aHo2ODwNsOBXdMVgYvcbvYtskg@mail.gmail.com>
Subject: Re: [PATCH v2] selftests/run_kselftest.sh: Report failures for
 missing collections
To: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
Cc: Shuah Khan <shuah@kernel.org>, Hangbin Liu <hangbin.liu@linux.dev>, 
	Brendan Jackman <brendan.jackman@linux.dev>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jori,

Thanks for the review.

On Wed, Dec 23, 2026, Jori Koolstra wrote:
> This feels really theoretical, the umask would normally be set so that
> the directory is readable for others, even if it was created as root.
> How did you run into this? Otherwise, no need to complicate the script
> for theoretical situations.

Fair point -- I spotted this by inspecting run_kselftest.sh alongside
runner.sh (which already checks for missing test files) rather than
hitting it in a real deployment.

If maintainers feel this case is too unlikely to warrant the extra
logic in run_kselftest.sh, I'm happy to drop the patch.

> > OpenAI Codex helped investigate this runner failure, implement the
> > fix, draft the changelog and verify the revision against review feedbac=
k.
>
> This is part of a cover letter, don't inline this into a commit message.

Understood, thanks for pointing that out. If a v3 is wanted, I'll move
that note below the --- line (and keep it out of commit messages in
future patches).

Thanks,
Taiqi


On Wed, Dec 23, 2026 at 7:40=E2=80=AFPM Jori Koolstra (CIQ) <jkoolstra@xs4a=
ll.nl> wrote:
>
> > If cd fails, run_kselftest.sh skips run_many() for the collection.
> > None of its tests record a failure, so the runner can return success
> > without running a single test.
> >
> > For example, run ./run_kselftest.sh -c size as an unprivileged user
> > in a readable installation owned by root. With mode 0755 on the size
> > directory, get_size passes. Change just that directory to 0700 and
> > repeat the command. Without removing any files, cd now fails but the
> > runner prints a plan of 1..1, reports no results and exits with status =
0.
>
> This feels really theoretical, the umask would normally be set so that
> the directory is readable for others, even if it was created as root.
> How did you run into this? Otherwise, no need to complicate the script
> for theoretical situations.
>
> >
> > Report a failure for each selected test, as runner.sh does for a
> > missing test file. Distinguish a missing directory from one that cannot
> > be entered and continue with the next collection. This keeps the KTAP
> > results in sync with the plan and honors --no-error-on-fail.
> >
> > Tested with dash and bash, including dry runs, filters, mixed
> > collections and the installed kselftest_harness and size tests.
> >
> > OpenAI Codex helped investigate this runner failure, implement the
> > fix, draft the changelog and verify the revision against review feedbac=
k.
>
> This is part of a cover letter, don't inline this into a commit message.
>
> Thanks,
> Jori.
>
> --
> Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
